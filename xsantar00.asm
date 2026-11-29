main:
  la   t0, msg            # pointer to input string
  la   t1, result         # pointer to output buffer
  li   t2, 26             # default key 'z' (shift by 26)
  li   t4, 0x44410440     # MSB-aligned vowel bitmask indexed by (char & 31)
  li   t5, 122            # ASCII constant 'z'

  lbu  t3, 0(t0)          # preload first character
  beq  t3, zero, end      # exit immediately on empty string

loop:
  sll  s0, t4, t3         # shift target vowel bit (char & 31) into MSB
  addi t0, t0, 1          # advance input pointer during branch resolution
  bge  s0, zero, is_cons  # MSB == 0 -> consonant

  # Vowel: cyclic shift by current key
  add  t3, t3, t2
  bge  t5, t3, store      # skip wrap-around if <= 'z'
  addi t3, t3, -26
  j    store

is_cons:
  # Consonant: update key (char - 'a' + 1) and fall through directly to store
  addi t2, t3, -96

store:
  sb   t3, 0(t1)          # store result character
  lbu  t3, 0(t0)          # issue next load early (t0 already incremented)
  addi t1, t1, 1          # cover L1 load-use latency before branch
  bne  t3, zero, loop     # repeat until '\0'

end:
  nop

# Skelet
msg:
  .asciiz "azazelabzula"

result:
  .zero 128