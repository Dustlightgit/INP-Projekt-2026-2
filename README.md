# Návrh počítačových systémů 2026 - projekt 2

**Název:** Souhláskově modulovaná samohlásková šifra na architektuře
RISC-V\
**Bodové hodnocení:** max. 10b\
**Datum odevzdání:** první část 30.11., druhá část 7.12.2026\
**Dotazy:** Marcela Zachariášová, L339, zachariasova@fit.vut.cz

## Cíl projektu

Vyzkoušet si programování v assembleru RISC-V a pomocí simulátoru
([RISC-V Simulator](https://sc-nas.fit.vutbr.cz:11443)) sledovat vliv různých implementací na počet
vykonaných instrukcí, počet cyklů a IPC. Link na [Github repo](https://github.com/Sekky61/riscv-sim)

## Implementace šifry

V assembleru RISC-V implementujte šifru podle níže uvedeného algoritmu.

Šifrovány jsou pouze samohlásky: a, e, i, o, u, y

Souhlásky zůstávají beze změny.

Každá samohláska se posune v abecedě o počet odpovídající pozici
poslední předcházející souhlásky od začátku abecedy. Posun je cyklický.
Například:

-   před a je d → posun o 4,
-   před e je z → posun o 26,
-   dvě po sobě jdoucí samohlásky používají stejný klíč.

Pokud se na začátku řetězce nenachází žádná předcházející souhláska,
použijte jako klíč z.

**Příklad:** zpráva: marcelazachariasova

**Postup šifrování:**

    zpráva: m a r c e l a z a c h a r i a s o v a
    klíč:      m      c    l    z      h    r r     s    v
    posun:    +13    +3   +12 +26     +8   +18+18 +19 +22
    -------------------------------------------------
             m n r c h l m z a c h i r a s s h v w

**Zašifrovaný text:** `mnrchlmzachirasshvw`

## Testy

Zašifrujte své jméno a příjmení, bez diakritiky a mezer. Otestujte
program také na řetězci: `azazelabzula`. Řetězec je zvolen tak, aby
otestoval počáteční samohlásky, několik po sobě jdoucích samohlásek,
změny klíče a cyklický posun.

## Měření výkonu

Pomocí RISC-V simulátoru změřte celkový počet cyklů, celkový počet
vykonaných instrukcí, IPC. Při měření uvažujte vstupní řetězec
`azazelabzula`.

Nastavení RISC-V simulátoru uvažujte podle pokynů z demonstračních
cvičení.

## Odevzdání první části projektu

Do 30.11.2026 odevzdejte:

-   `<login>.asm` -- implementace programu
-   `<login>_sifra.txt`
    -   výslednou šifru pro vaše jméno (1b)
    -   výslednou šifru pro `azazelabzula` (1b)

**Poznámka:** Odevzdání první části projektu je podmínkou pro možnost
pokračování s druhou částí. Samostatně se první část nehodnotí. Jakékoli
body (za první i druhou část) získáte až po odevzdání druhé části
projektu.

**Pozor!** Kdo neodevzdá první část, má za celý projekt automaticky 0
bodů.

## Porovnání s partnerem

Po odevzdání řešení Vám bude přiděleno řešení od jednoho ze spolužáků
(pokyny emailem). Vytvoříte si společný testovací řetězec bez diakritiky
(v případě více jmen můžete do řetězce zahrnout všechna jména a
příjmení):

`jmeno1jmeno2prijmeni1prijmeni2`

Zpracujete tento stejný řetězec svým a partnerovým programem, při
stejném nastavení simulátoru. Porovnáte výsledky simulací a změříte
výkon podle sekce „Měření výkonu".

## Odevzdání druhé části projektu

Do 7.12.2026 odevzdejte:

-   `<login>.asm` -- implementace vašeho programu
-   `<login2>.asm` -- implementace programu od partnera, případně
    modifikovaná verze programu (jenom v případě, že je vaše a
    partnerovo řešení výkonově stejné)
-   `<login>_analyza.pdf`
    -   Celkový počet cyklů, počet instrukcí a IPC obou řešení. (1b)
    -   Svůj a partnerův screenshot ze simulátoru, ve kterých označíte
        alespoň jeden konkrétní rozdíl v chování simulace, který může
        souviset s rozdílným výkonem. V případě výkonově stejných řešení
        najděte takovou modifikaci programu, která se výkonově projeví
        (k lepšímu nebo horšímu). (5b)
    -   Stručné vysvětlení rozdílů mezi řešeními, maximálně 400 znaků
        (2b)

Vysvětlení musí uvést konkrétní rozdíl mezi řešeními, který může
ovlivnit naměřený výkon. Například: „Moje řešení načítá hodnotu klíče
pouze jednou mimo hlavní smyčku. Partner ji načítá opakovaně, proto
vykonává více instrukcí."

**Označování v screenshotu:** Screenshot bez jakéhokoli označení
relevantních částí je za 0 bodů. Využívejte krokování programu, při
hledání rozdílů se zaměřte například na Fetch / Decode, ALU Issue
Window, Load Buffer / Store Buffer, Memory, Register File, případně
další části simulátoru, pokud jejich chování souvisí s rozdílem ve
výkonu.
