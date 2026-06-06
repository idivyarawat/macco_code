#include <stdio.h>

int main() {
    volatile int s = 0;
    for (int i = 0; i < 200000000; i++) s += (i * 3) % 7;
    printf("%d\\n", s);
    return 0;
}
