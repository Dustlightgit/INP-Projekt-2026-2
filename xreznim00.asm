# INP project 2 - vowel cipher (xreznim00)
# t0 = msg pointer, t1 = result pointer, t2 = current char,
# t3 = temp constant, t4 = key (1..26, starts at 26 = 'z')

msg:
  .asciiz "azazelabzula"
  # .asciiz "michalreznicek"

result:
  .zero 128

    la t0, msg
    la t1, result
    li t4, 26           # key = 26 ('z')

loop:
    lb t2, 0(t0)        # load byte from msg
    beq t2, zero, done  # if t2 == 0, done

    # vowel check: a e i o u y -> vowel, otherwise consonant
    li t3, 97           # 'a'
    beq t2, t3, vowel
    li t3, 101          # 'e'
    beq t2, t3, vowel
    li t3, 105          # 'i'
    beq t2, t3, vowel
    li t3, 111          # 'o'
    beq t2, t3, vowel
    li t3, 117          # 'u'
    beq t2, t3, vowel
    li t3, 121          # 'y'
    beq t2, t3, vowel

consonant:
    addi t4, t2, -96    # t4 = t2 - 'a' + 1
    j store

vowel:
    addi t2, t2, -97    # t2 = t2 - 'a'
    add t2, t2, t4      # t2 = t2 + t4
    li t3, 26
    blt t2, t3, no_wrap
    addi t2, t2, -26    # wrap around if t2 >= 26

no_wrap:
    addi t2, t2, 97     # t2 = t2 + 'a'

store:
    sb t2, 0(t1)        # store byte to result
    addi t0, t0, 1      # increment msg pointer
    addi t1, t1, 1      # increment result pointer
    j loop

done:
