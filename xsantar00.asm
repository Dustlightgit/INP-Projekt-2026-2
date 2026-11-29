.data
msg:
  .asciiz "azazelabzula"

result:
  .zero 128

.text
main:
  la   t0, msg          # ukazatel na vstupni retezec
  la   t1, result       # ukazatel na vystupni buffer
  addi t2, zero, 26     # vychozi klic 'z' (posun o 26)

loop:
  lbu  t3, 0(t0)        # nacteni znaku
  beq  t3, zero, end    # konec retezce ('\0')

  # Kontrola samohlasek: a, e, i, o, u, y
  addi t4, zero, 97     # 'a'
  beq  t3, t4, is_vowel
  addi t4, zero, 101    # 'e'
  beq  t3, t4, is_vowel
  addi t4, zero, 105    # 'i'
  beq  t3, t4, is_vowel
  addi t4, zero, 111    # 'o'
  beq  t3, t4, is_vowel
  addi t4, zero, 117    # 'u'
  beq  t3, t4, is_vowel
  addi t4, zero, 121    # 'y'
  beq  t3, t4, is_vowel

  # Souhlaska: aktualizace klice (znak - 'a' + 1)
  addi t2, t3, -96
  j    store

is_vowel:
  # Samohlaska: cyklicky posun o aktualni klic
  add  t3, t3, t2
  addi t4, zero, 122    # 'z'
  bge  t4, t3, store    # bez preteceni za 'z'
  addi t3, t3, -26      # korekce cyklickeho posunu

store:
  sb   t3, 0(t1)        # ulozeni vysledku
  addi t0, t0, 1
  addi t1, t1, 1
  j    loop

end:
  nop