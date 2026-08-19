.text
.globl main

main:
    
    li x11, 5   # int a = 5
    li x12, 0   # int b = 0+0


    addi x11, x12, 32 # a = b + 32
    add x14, x11, x12 # d = (a + b)
    addi x14, x14, -5 # d = (a + b) - 5
    sub x15, x11, x14 #     (a - d)
    sub x16, x12, x11 #     (b - a)
    add x17, x15, x16 # e = (a - d) + (b - a)
    add x17, x17, x14 # e = (((a - d) + (b - a)) + d)
    add x18, x11, x12 # temp = a + b
    add x18, x18, x14 # temp = temp + d
    add x17, x18, x17 # e = temp + e

end:
    j end
 