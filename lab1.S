.global lab1
.syntax unified

// Значення змінних
#define A 10
#define B 4
#define C 3

lab1:
    push {lr}

    // Завантажуємо значення a, b, c в регістри
    mov r0, #A          // r0 = a = 10
    mov r1, #B          // r1 = b = 4
    mov r2, #C          // r2 = c = 3

    // Крок 1: r3 = a - b = 10 - 4 = 6
    sub r3, r0, r1

    // Крок 2: r3 = (a - b) * 3 = 6 * 3 = 18
    mov r4, #3
    mul r3, r3, r4

    // Крок 3: r5 = 2^c = 2^3 = 8
    // Використовуємо логічний зсув вліво: 1 << c = 2^c
    mov r5, #1
    lsl r5, r5, r2      // r5 = 1 << 3 = 8

    // Крок 4: r0 = (a-b)*3 + 2^c = 18 + 8 = 26
    add r0, r3, r5

    pop {pc}
