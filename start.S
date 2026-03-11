.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global reset_handler

/* Таблиця векторів: SP і reset */
.type vtable, %object
vtable:
  .word __stack_start // верхня межа стеку
  .word __hard_reset__+1 // адреса Reset у Thumb-режимі
.size vtable, .-vtable

__hard_reset__:
  ldr r0, =__stack_start // завантаження адреси вершини стеку
  mov sp, r0 // ініціалізація SP
  b __hard_reset__ // нескінченний цикл
