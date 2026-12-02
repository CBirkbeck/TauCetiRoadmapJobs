# Review of PadicPeriodRings (pull request #3429 at 62d7d92)

**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed since `f7cdf3f`: the References entry for Caruso's notes, which no passage of the README cited, is deleted, which settles the format note of the previous report. No statement, locator, supplier or Lean declaration is touched, and no passage of the folder mentions that text any longer. No finding, no small correction and no format note. Nothing is left for a human to decide.

## Previous findings

- N01 — repaired: the References list (`TauCetiRoadmap/PadicPeriodRings/README.md`, lines 612–622) no longer has the Caruso entry, and neither the README nor `Suggested.lean` mentions it; every remaining entry is unchanged. (The previous report had no finding and no small correction.)

## Verified sound

| Statement | Instances | Left side computed | Right side computed | Result / change |
| --- | --- | --- | --- | --- |
| §4.1, Frobenius injectivity: `I^n⊆x^(n−1)A_max+pA_max`, used with `n=pm+1` (the passage whose reference list the diff changes) | `p=2,m=1,n=3`; `p=3,m=1,n=4` | mod 2: `π³=π·2x≡0`, `π²x≡0`, leaving `πx²`, `x³`; mod 3: `π⁴=π·3x≡0`, leaving `π²x³`, `x⁴` | `(x²)=(x^(pm))`; `(x³)=(x^(pm))` | Agree; the passage rests on Brinon alone and needs no other reference |

Rows for the untouched statements stand as in the previous review, of `f7cdf3f`.

- Source locators checked against the text: none new; the diff adds no locator and removes an entry that carried none. The seeded sample (§§0.1–4.3) does not fall in the changed passage.
- Library declarations opened: none; the diff names none and changes no Lean statement.
- Cross-roadmap citations: the diff adds or removes none. The sibling folders of the pull request are unchanged since `f7cdf3f` (the commit touches this README only); their own mentions of Caruso's notes are in ShortGRH/CrystallineRepresentationsAndKisinModules and do not rely on this roadmap's reference list.
- Record: no heading, layer or item removed or renumbered.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The pull request changes nothing outside the roadmap folders named as its own.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else. The one-tactic probe and the `#check @name` comparison were not rerun: the Lean file is unchanged.
- Pull-request text: read against this head; no sentence contradicted. It does not mention Caruso's notes for this roadmap, so the deletion leaves nothing unstated that a reader must know.

Overlap check: read PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory and RamificationOfCompleteDiscretelyValuedFields (and ShortGRH/CrystallineRepresentationsAndKisinModules for its references); nothing shared by the changed passage; ownership stands as in the previous review (Frobenius injectivity on `B_max`: PadicPeriodRings §4.1).

Source independence: changed passages only: the diff adds no prose (one reference entry deleted), so 0 passages were compared with 0 sources; locator shares not recounted and contents not compared, since no layer is added, removed or reordered.

Research link: the period rings of Fontaine (Astérisque 223, 1994) and the fundamental sequence of Colmez–Fontaine (2000), as in the README's sources; `B_max` is the variant Colmez (1998, 2002) uses in place of `B_cris`, with the same crystalline periods (Colmez98 lines 1245–1259). Rests on the README's references and the two texts read.

## Not verifiable

- The printed version of Brinon's note (Proceedings of the AMS 150, pp. 75–78): behind a paywall and not opened; the README attributes its locators to the HAL manuscript only.
- The untouched locators of §§0.1–4.3 were not reread in this re-review; they stand as in the earlier reviews.

## Source issues

- **Error** in Brinon22 at Proposition 1 (proof), manuscript p. 2: the source says the `pm`-th power of the ideal of Lemma 3 lies in `x^(pm)A_max+pA_max`; it should be `x^(pm−1)A_max+pA_max` (witness `[(p^♭)^(1/p)]^(p−1)x^(pm−1)`), and the intersection is still zero; affects the proof.

## For the human reviewers

- none
