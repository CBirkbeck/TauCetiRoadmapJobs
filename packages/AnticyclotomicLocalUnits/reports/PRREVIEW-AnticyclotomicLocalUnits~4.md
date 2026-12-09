# Review of AnticyclotomicLocalUnits (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `7d85c93`. The change turns two declared supplier gaps into citations: the class-number upper bound of §4.1 now cites ImaginaryQuadraticClassNumber §2.3, and the finite-field inputs of §§5.1 and 5.4 now cite AbelianVarietiesOverFiniteFields §4.6 and the two EllipticCurves units on supersingular curves over `𝔽_(p²)` (Layers 3 and 5). Each cited section was opened and states what is taken from it, and the numerical values in the surrounding Checks were recomputed and agree. Accepted, with no small correction and two format notes (one on untouched text); nothing is left for a human to decide.

## N01 — §4.1 calls one supplier section by two labels

The route of §4.1 (line 538) and the contract (line 1174) cite ImaginaryQuadraticClassNumber “§2.3”, while the *Needs:* line (line 547) and the Layer 4 Dependencies line (line 623) say “H1.3, H2.1–H2.3”. Both resolve through that roadmap's “Former numbering” convention, so nothing is broken; its present numbers (§1.3, §§2.1–2.3) in all four places would read as one citation.

## N02 — Untouched text: README, throughout: locators into a text extraction

Forty-nine locators of the form “BKO21 line 339” (for example §4.1, line 536; §5.4, line 673) stand beside the theorem and printed-page locators. A reader holding the published article cannot resolve them; the theorem and page locators already there suffice, and the `line N` parts could go in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.1 route (line 538): h(d)<p for p≥53 from ImaginaryQuadraticClassNumber §2.3 | p=53; p=3 | p=53: a=2, k=1, a+kp=55, d=−55≡1 (8), \|d\|<424; √55(1+log 55)/π≈11.82<53. p=3: a=1, k=2, d=−7 | true | none |
| Contract line 1174: 2+log bound follows from §2.3's 1+log bound | \|d\|=424 on both forms; d=−3, −4 | √424(1+log 424)/π≈46.207 ≤ √424(2+log 424)/π≈52.761<53; (2+log x)/√x has derivative −log x/(2x^(3/2))<0; −3≡5, −4≡4 (8), so w=2 | true | none |
| §4.1 statement and `exists_auxiliaryQuadraticField` | elaborated type against README; p=2; squarefree part | binders p, hp, hp2 present; odd squares ≡1 (8) keep d≡1 (8); p∤a+kp keeps (d/p)=(−a/p)=−1; p=2: split and inert incompatible | Lean equals README | none |
| §5.1 route (line 635): trace-zero curve over 𝔽_p from AbelianVarietiesOverFiniteFields §4.6 | q=p (a₀=1); q=p², p≡1 (4); p=5, 11, 7 | a₀ odd admits a=0 for every p; q=p², p≡1 (4) excludes it (route uses 𝔽_p only); #E(𝔽₅)=6, #E(𝔽₁₁)=12 for y²+y=x³; 8 for y²=x³−x over 𝔽₇ | true | none |
| §5.4 (line 671) and contract line 1150: twist counts from EllipticCurves Layer 5 | p=5, 7, 47 | p=5: (11+4−3)/12=1, N(±5)=2, N(0)=0; p=7: (13−4+3)/12=1, 0, 2; p=47: (53+4+3)/12=5, 2, 2; m+d+e=5 | agrees with supplier unit and 5.4 Check | none |
| §5.4: scalar-Frobenius representative above each invariant | supplier unit's clause for generic j, j=0, j=1728 | each supersingular j₀ has exactly one class with Frobenius [p] and one with [−p]; p=5: six classes over j=0, traces ±10, ±5, ±5 | supplier states it | none |
| Contract line 1148: p²-trace of a trace-zero curve | p=5 | a²−2p=−10; count 25+1+10=36=(p+1)² | true | none |
| Scope bullet (line 1078): owners | each named owner opened | EllipticCurves Layer 3 unit: (i) j^(p²)=j, (ii) π_F=[p]∘u; Layer 5 unit: N(t); AbelianVarietiesOverFiniteFields §4.6: a=0; ModularCurvesPartII §12.1: mass | each states what it is credited with | none |

- Earlier remarks: the previous review had no finding. Its small correction (no stated order against the two open tree-wide revisions that rewrite four of the changed lines) is met by the description, which now says “whichever merges second is rebased on the other”. Its two format notes stand as N01 and N02.
- Source locators checked against BKO21: 4 (Lemma 3.1 and the opening of its proof, p.950, BKO21 line 339; §5.0.1, p.955, BKO21 line 554; Lemma 5.2 and the proof of (ii)–(iii), pp.956–957, BKO21 lines 590–623; Lemma 5.1(ii) proof, BKO21 line 586). Printed pages read from the running heads. No target of the seeded sample lies in a changed or affected passage.
- Cross-roadmap citations resolved at this head: ImaginaryQuadraticClassNumber §2.3 (the `log` bound and its class-number form) and its Former-numbering convention; AbelianVarietiesOverFiniteFields §4.6; EllipticCurves Layer 3 unit “Supersingular invariants and the Frobenius over `𝔽_(p²)`” and Layer 5 unit “Supersingular twist classes over `𝔽_(p²)`”; `TauCeti.Iwasawa.exists_completedCoordinate` is declared in `TauCetiRoadmap/PadicMeasuresIwasawaAlgebras/Suggested.lean` (untouched citation, resolves).
- Record: no layer or item of the README at the merge base is removed or retitled; one contract heading gains a second supplier's name and is linked from no other roadmap.
- Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; nothing shared (none states trace-zero existence, the supersingular twist counts or a class-number upper bound).
- Dependency check, run as prescribed: `depcheck: 48 roadmaps, 188 edges, 0 problem(s)`; no UPWARD or CYCLE line. AbelianVarietiesOverFiniteFields is on main, so the new edge is allowed for a revision. The description names this new edge.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` the only warning. The single declaration is the §4.1 headline; it is not closed by one tactic (it needs the class-number bound), and its elaborated type was compared with the README statement.
- Board bookkeeping, no change asked: the design plan still lists `supersingular-trace-classes` and `quadratic-class-number-upper-bound`, which the README no longer declares.

Source independence: changed passages only; 8 changed passages compared with 1 source (BKO21: proof of Lemma 3.1, §5.0.1, proof of Lemma 5.2), none shared beyond the forced N(t) formulas; largest share BKO21; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap's end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); InertAnticyclotomicCMMainConjecture on main builds on it. Rests on the README's Summary and BKO21 §§3, 5.

## Not verifiable

- Wiles78 and Kato93: settled as uncertified; the change does not touch passages citing them.
- The seven gaps that remain declared are contracts; this review certifies nothing about them.

## Source issues

- none

## For the human reviewers

- none
