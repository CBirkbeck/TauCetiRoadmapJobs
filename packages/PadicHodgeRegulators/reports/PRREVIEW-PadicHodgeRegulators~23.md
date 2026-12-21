# Review of PadicHodgeRegulators (pull request #7290 at 56452b5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `ead5979`. The change touches §1.5 only: the dimension formula for `H¹_f(K,V)` is no longer stated there but taken from NoncommutativeAndEquivariantIwasawa §F.6, where this pull request states it, and the *Needs* line names §F.6 beside §F.3. I checked the supplied formula against the three Checks of §1.5 and against Benois2014 Proposition 2.8.2(i), the remaining formulas of §1.5 on `ℚₚ`, `ℚₚ(1)` and `ℚₚ(2)`, both supplier citations, the dependency and section checks and the elaboration. Accepted: no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review of this folder (on another pull request, at `89ade74`) had no finding. Its one small correction concerned that pull request's description and does not apply here.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5 | NoncommutativeAndEquivariantIwasawa §F.6 (dimension of `H¹_f`) | yes, at this head: paragraph "Rational dimension over a finite base" under `### F.6`, added by this pull request | yes: finite `K/ℚₚ`, de Rham `V`, `dim_{ℚₚ} H¹_f = dim_{ℚₚ} t_V + dim_{ℚₚ} H⁰(K,V)`, `t_V = D_dR/Fil⁰`; same hypotheses as §1.5 | the formula §1.5 had at the merge base, word for word in content; not on `main` yet, supplied in the same pull request |
| §1.5 | NoncommutativeAndEquivariantIwasawa §F.3 (local Euler characteristic) | yes, `### F.3 Continuous arithmetic cochains and duality` | yes: transports the finite-coefficient local Euler characteristic at `K/ℚₚ` through compact limits and scalar extension, with local duality for `L`-representations | citation unchanged in content; only its punctuation changed |

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| §F.6 formula as §1.5 now uses it: `dim H¹_f = dim_{ℚₚ} t_V + dim H⁰` | `K=ℚₚ`: `V=ℚₚ`, `ℚₚ(1)`, `ℚₚ(2)`, `ℚₚ(−1)`; general finite `K`, `V=ℚₚ(1)` | `ℚₚ`: 0+1=1 (unramified line). `ℚₚ(1)`: `[K:ℚₚ]`+0 (unit Kummer classes). `ℚₚ(2)`: 1+0=1. `ℚₚ(−1)`: 0+0=0 | holds; equals the three Checks of §1.5 (1; `[K:ℚₚ]`; 1) |
| §F.6 exact sequence `0→H⁰→D_cris→D_cris⊕t_V→H¹_f→0` giving the formula | Euler characteristic over `ℚₚ`; `V=ℚₚ` where `1−φ=0` | `dim H⁰ − d + (d + dim t_V) − dim H¹_f = 0`, `d=dim_{ℚₚ}D_cris` finite; `ℚₚ`: 1−1+1−1=0 | holds without inverting `1−φ`; no parity or `p=2` restriction enters |
| §1.5, `dim H¹_f/H¹_e = dim D_cris(V)^{φ=1}` | `ℚₚ`; `ℚₚ(1)`; `V=ℚₚ` over unramified `K` of degree 2 | `ℚₚ`: 1−0=1, `φ=1`. `ℚₚ(1)`: 1−1=0, `φ=p⁻¹`. Degree 2: `H¹_f` dim 1, `H¹_e`=0, `K₀^{φ=1}=ℚₚ` dim 1 | holds |
| §1.5, `dim H¹_g = dim H¹_f + dim D_cris(V*(1))^{φ=1}` | `ℚₚ`; `ℚₚ(1)` over finite `K` | `ℚₚ`: 1+0=1. `ℚₚ(1)`: `[K:ℚₚ]`+1 = `dim H¹` | holds; agrees with the Check of §1.4 that `H¹_g=H¹≠H¹_f` for `ℚₚ(1)` |
| §1.5, `dim H¹ = [K:ℚₚ]·dim V + dim H⁰(V) + dim H⁰(V*(1))` | `K=ℚₚ`: `ℚₚ`, `ℚₚ(1)`, `ℚₚ(2)` | 1+1+0=2; 1+0+1=2; 1+0+0=1 | holds; `ℚₚ(2)`: `H¹_f=H¹`, as the first Check says |
| §1.6 (untouched; cites §F.6 and rests on the same counts) | `V=ℚₚ`, `K=ℚₚ` | `dim H¹_f(ℚₚ)+dim H¹_f(ℚₚ(1)) = 1+1 = 2 = dim H¹`; `dim H¹_e(ℚₚ(1))+dim H¹_g(ℚₚ) = 1+1 = 2` | consistent with exact annihilators; the change does not alter it |

The rows of earlier reviews for untouched statements stand.

- Change since `ead5979`: 4 lines added and 2 removed in `TauCetiRoadmap/PadicHodgeRegulators/README.md`, all in §1.5; no heading, locator, target or Lean declaration changed. Nothing outside the pull request's own folders and its fingerprint record.
- Record: 10 layers at the merge base, none removed, retitled or added. §1.5 keeps its id, title, hypotheses, Checks and three of its four formulas; the fourth is now cited from the roadmap that states it, so one owner states it.
- Source locators checked against the text: 1 (Benois2014 Proposition 2.8.2(i), printed p. 44, Benois2014 line 1731: the same dimension formula, there for potentially semistable (φ,Γ)-modules). None of the seeded sample targets lies in the changed passage; §1.6 is the nearest and its row is above. The README flags no locator as unverified.
- Cross-roadmap citations resolved: 2 (rows above), §F.6 at this head, §F.3 on `main` and at this head.
- Library declarations opened: none (no Lean change). Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean`: `sorry` warnings at lines 48, 86 and 107 only.
- Automatic checks at this head: all pass. Dependency check: `depcheck: 55 roadmaps, 212 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprint record: unit 1.5 classed editorial. The new text requires nothing more, changes no hypothesis and no conclusion of the three formulas it keeps, and the id names the same section; a completion recorded for the old unit proves everything the new one asks. Editorial is right.
- The description's sentence on this folder ("`PadicHodgeRegulators` §1.5 and `SelmerIwasawaCohomology` §4.9 cite that formula") agrees with the head.

Overlap check: read NoncommutativeAndEquivariantIwasawa (§§F.3, F.6), SelmerIwasawaCohomology (§4.9 and its citations of §F.6) and PadicHodgeTheory (scope, as in earlier reviews); the rational dimension formula for `H¹_f` is NoncommutativeAndEquivariantIwasawa's (§F.6) and is cited from §1.5 here and from SelmerIwasawaCohomology §4.9; nothing else shared. One other open pull request changes this roadmap (a revision by the same author of Coleman power-series citations); the two heads merge cleanly.

Source independence: changed passages only; 2 passages (the new sentence and the *Needs* line) compared with 1 source (Benois2014; BK1990 has no readable text), none shared; largest share LLZ2011 as counted in earlier reviews; no layer added, removed or reordered, contents not compared.

Research link: The Bloch–Kato exponential and Kato's dual exponential (Bloch–Kato 1990; Kato 1993) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulators of Lei–Loeffler–Zerbes 2011 and Loeffler–Zerbes 2014; README summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Huber–Kings, J. Inst. Math. Jussieu 10 (2011); Besser–de Jeu, Ann. Sci. ENS 36 (2003); Lei–Loeffler–Zerbes, Algebra & Number Theory 5 (2011), read on the version of record; the first two venues from the README's references, texts read as arXiv preprints.

## Not verifiable

- BK1990 Corollary 3.8.4 and equation (3.8.5), pp. 355–356 (the locator §1.5 and §F.6 give for the dimension formula): no readable text; cited by its locator alone. The formula was checked by computation and against Benois2014 instead.

## Source issues

- none

## For the human reviewers

- none
