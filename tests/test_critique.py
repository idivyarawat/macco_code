from macco.agents.critique import parse_critique


def test_parse_critique_json():
    text = '{"issues":[{"issue":"too early inline","suspected_pass":"inline","suggestion":"move inline later","confidence":0.6}],"edits":[{"action":"move","pass":"inline","before":"instcombine","after":null,"reason":"cleanup last","confidence":0.6}]}'
    note = parse_critique(text, critic="AgentA", target="AgentB")
    assert note.edits
    assert note.edits[0].action == "move"
