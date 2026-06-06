from __future__ import annotations
from dataclasses import dataclass
import logging
import os
import re
import subprocess
from pathlib import Path

from macco.llvm.passes import build_typed_pipeline, canonicalize_passes


logger = logging.getLogger(__name__)


_VERSION_RE = re.compile(r"\bversion\s+([0-9]+(?:\.[0-9]+)+)")


def parse_tool_version(output: str) -> str | None:
    if not output:
        return None
    match = _VERSION_RE.search(output)
    if match:
        return match.group(1)
    return None


def combine_llvm_versions(clang_version: str | None, opt_version: str | None) -> str | None:
    if clang_version and opt_version:
        if clang_version == opt_version:
            return clang_version
        return f"clang-{clang_version};opt-{opt_version}"
    return opt_version or clang_version


def format_command(cmd: list[str]) -> str:
    parts = []
    for arg in cmd:
        text = str(arg)
        needs_quotes = any(ch.isspace() for ch in text)
        if os.name == "nt" and any(ch in text for ch in (",", ";", "(", ")")):
            needs_quotes = True
        if needs_quotes:
            text = text.replace('"', '\"')
            text = f"\"{text}\""
        parts.append(text)
    return " ".join(parts)


def opt_supports_newpm(version: str | None) -> bool:
    if not version:
        return True
    try:
        major = int(str(version).split(".")[0])
    except (ValueError, IndexError):
        return True
    return major >= 10


def opt_requires_newpm_flag(version: str | None) -> bool:
    if not version:
        return False
    try:
        major = int(str(version).split(".")[0])
    except (ValueError, IndexError):
        return False
    return major < 13


def _pipeline_has_verify(pipeline: str) -> bool:
    if not pipeline:
        return False
    depth = 0
    token: list[str] = []
    for ch in pipeline:
        if ch == "(":
            depth += 1
        elif ch == ")":
            depth = max(depth - 1, 0)
        if depth == 0 and ch == ",":
            if "".join(token).strip() == "verify":
                return True
            token = []
            continue
        token.append(ch)
    return "".join(token).strip() == "verify"

def _append_verify_pass(pipeline: str, verify: bool) -> str:
    if not verify:
        return pipeline
    if not pipeline:
        return "verify"
    if _pipeline_has_verify(pipeline):
        return pipeline
    return f"{pipeline},verify"


def build_opt_command(
    opt: str,
    ir_in: Path,
    ir_out: Path | None,
    passes: list[str],
    extra_opt_flags: list[str] | None = None,
    verify: bool = False,
    disable_output: bool = False,
    pass_kinds: dict[str, str] | None = None,
    use_newpm: bool | None = None,
    opt_version: str | None = None,
) -> list[str]:
    # Default to the new pass manager pipeline syntax and keep the pipeline as a single argument.
    use_newpm = True if use_newpm is None else bool(use_newpm)
    pipeline = build_typed_pipeline(canonicalize_passes(passes, dedupe=True), pass_kinds=pass_kinds)
    pipeline = _append_verify_pass(pipeline, verify)
    cmd = [opt]
    if disable_output:
        cmd.append("-disable-output")
    else:
        cmd.append("-S")
    if pipeline:
        cmd.append(f"-passes={pipeline}")
    cmd.append(str(ir_in))
    if not disable_output:
        cmd.extend(["-o", str(ir_out)])
    if use_newpm and opt_requires_newpm_flag(opt_version):
        cmd.insert(1, "-enable-new-pm=1")
    if extra_opt_flags:
        cmd.extend(extra_opt_flags)
    return cmd


def validate_pipeline_with_opt(
    toolchain: LLVMToolchain,
    pipeline: str,
    ir_path: Path,
    verify: bool = True,
    use_newpm: bool = True,
) -> tuple[subprocess.CompletedProcess, list[str]]:
    pipeline = _append_verify_pass(pipeline, verify)
    cmd = [str(toolchain.opt), "-disable-output"]
    if pipeline:
        cmd.append(f"-passes={pipeline}")
    cmd.append(str(ir_path))
    if use_newpm and opt_requires_newpm_flag(toolchain.opt_version):
        cmd.insert(1, "-enable-new-pm=1")
    cp = toolchain.run(cmd)
    return cp, cmd


@dataclass
class LLVMToolchain:
    clang: str
    opt: str | None = None
    llc: str | None = None
    llvm_mca: str | None = None
    llvm_config: str | None = None
    timeout_s: int = 20
    clang_version: str | None = None
    opt_version: str | None = None
    llc_version: str | None = None
    llvm_mca_version: str | None = None
    llvm_version: str | None = None
    opt_supports_newpm: bool | None = None

    def run(
        self,
        cmd,
        cwd: Path | None = None,
        stdin: str | None = None,
        env: dict[str, str] | None = None,
        capture_output: bool = True,
        timeout_s: float | None = None,
    ):
        if isinstance(cmd, (str, Path)):
            return subprocess.CompletedProcess(
                [str(cmd)],
                1,
                stdout="",
                stderr="Command must be a list of arguments, not a single string.",
            )
        cmd = [str(x) for x in cmd]
        if not cmd or cmd[0] in {"", "None"}:
            return subprocess.CompletedProcess(cmd, 127, stdout="", stderr="Missing executable in command.")
        stdout = subprocess.PIPE if capture_output else subprocess.DEVNULL
        stderr = subprocess.PIPE if capture_output else subprocess.DEVNULL
        merged_env = None
        if env is not None:
            merged_env = dict(os.environ)
            merged_env.update(env)
        opt_name = os.path.basename(str(self.opt)).lower() if self.opt else ""
        cmd_name = os.path.basename(str(cmd[0])).lower()
        if opt_name and cmd_name == opt_name:
            logger.info("OPT ARGV: %r", cmd)
        try:
            return subprocess.run(
                cmd,
                cwd=str(cwd) if cwd else None,
                stdout=stdout,
                stderr=stderr,
                text=True,
                timeout=self.timeout_s if timeout_s is None else float(timeout_s),
                check=False,
                input=stdin,
                env=merged_env,
                shell=False,
            )
        except FileNotFoundError as exc:
            return subprocess.CompletedProcess(cmd, 127, stdout="", stderr=str(exc))
        except Exception as exc:
            return subprocess.CompletedProcess(cmd, 1, stdout="", stderr=str(exc))
