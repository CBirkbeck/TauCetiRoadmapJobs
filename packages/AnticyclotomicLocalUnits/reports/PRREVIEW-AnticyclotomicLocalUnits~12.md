# Review of AnticyclotomicLocalUnits (pull request #5059 at b60c94b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `55cb48f`, and a check of the pull request's title and description against this head. The change withdraws the last of the three contracts this pull request addressed: §5.2 now takes c_E∈ℤ_p× from GrossZagierAndArithmeticHeights §3.7, whose hypotheses (an X₀(N)-optimal parametrization, a semistable prime p>2) cover §5.2's (optimal E, p≥5, p∤N), and the scope bullet, the two contract paragraphs and the Layer 5 Dependencies agree with it. The title and description describe the folder's change correctly, including the order against the three open pull requests that rewrite the same lines. Accepted with one small correction and three format notes, none blocking; nothing is left for a human to decide.

## C01 — Six contracts to other roadmaps remain declared as on `main`

The README still asks six suppliers for statements they do not make, so six targets rest on text that exists nowhere: the compact coefficient duality (PadicMeasuresIwasawaAlgebras §5.2; used in §§0.2, 1.3, 2.3, 2.4), the general unit norm control (IntegralIwasawaTheory §7.2; §0.3), the quadratic coefficient coordinates (SelmerIwasawaCohomology §3.0; §0.6), the class-number upper bound (ImaginaryQuadraticClassNumber H2.3; §4.1), the supersingular trace classes (EllipticCurves Layer 3; §§5.1, 5.4) and the formal-point completion realization (LubinTateFormalModulesAndQuasiCanonicalLifts LT.4; §5.9). All six are on `main` already and this change touches none of them, so they do not block it.

The repair is the one this pull request applied to the other three: state each in its supplier as a new section at the end of the named layer and cite it, or state it in this roadmap where it is special to it.

## N01 — The added citations repeat §9.11, which the route on points does not use

Unchanged since the previous review: the *Needs* line of §6.3 (line 852) cites ModularCurvesPartII §9.11 inside "§§9.9–9.11" and again in "§§9.11, 17.11", the *Needs* line of §6.4 (line 866) cites it, and the Layer 6 Dependencies (line 888) carry "ModularCurvesPartII §§9.11, 17.11" twice. §9.11 is the integral coherent Hecke trace; the characteristic-zero route of §§6.3–6.4 uses §17.11. "§17.11" alone would do in the added items.

## N02 — The contract for GrossZagierAndArithmeticHeights §3.7 stands under a heading that names other roadmaps

The new paragraph at line 1160 is the last one under "From TauCetiRoadmap.ModularCurves, TauCetiRoadmap.ModularCurvesPartII and TauCetiRoadmap.ModularForms", so a reader who looks for what is taken from GrossZagierAndArithmeticHeights finds no heading for it. A heading of its own, "From TauCetiRoadmap.GrossZagierAndArithmeticHeights", above that paragraph would settle it.

## N03 — The source line of §5.2 ends with two line numbers of a text extraction

"AU96 line 49; AU96 line 322" (line 647) point into a file a reader does not hold. They are Theorem A, p.269, and the proof of Theorem A, p.279, which the same line already cites; the two items can go.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 — repaired: §5.2's route applies "the Manin-unit theorem of GrossZagierAndArithmeticHeights §3.7", its *Needs* line and the Layer 5 Dependencies cite §3.7, the contract at line 1160 is a "Use … §3.7" sentence, and line 1168 says "taken from".
- C02 — repaired: the scope bullet at line 1077 lists "§§3.2, 3.9, 5.2–5.3, 5.22, 9.9–9.11, 13.2, 13.7, 16.5 and 17.11".
- C03 — repaired: the description names the three lines that #4628 and #4629 also rewrite and states which is merged or rebased on which; the same for #4811.
- N01 — not repaired: lines 852, 866 and 888 as before; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed (README side / supplier or source side) | Result |
|---|---|---|---|
| §5.2, c_E∈ℤ_p× via GrossZagierAndArithmeticHeights §3.7 | p=5, N=27 | 5∤27: good reduction, so semistable; 5>2; §3.7 gives 5∤c_φ for optimal φ | covered |
| same | p=7, N=32; p=11, N=27 | 7∤32, 11∤27, both >2; §3.7 applies | covered |
| same, hypotheses not dropped | p=3, N=27; p=2, N odd | 9∣27, not semistable, §3.7 silent; p=2 outside §3.7 (AU96 Theorem A covers it); both excluded by p≥5 | no overclaim |
| same, optimality | X₀(11)→11a3, p=5 | c=5, 5∤11: unit claim fails for a nonoptimal parametrization; README lines 1160, 1168 keep "optimal" | hypothesis needed and present |
| §5.2, "(AU96 Theorem A)" | the statement at AU96 line 49, proof at line 322 | AU96: strong Weil curve, p∤N ⇒ p∤c_E (p.269; proof p.279); agrees with §3.7 for p≥5, p∤N | consistent |
| §5.2, nonzero reduction and separability | f=q+…, c_E unit; t↦t+t²; t↦t^p | first q-coefficient of c_E·f is c_E≢0 mod p; derivative 1+2t=1 at 0; derivative p·t^(p−1)≡0 | route and Check hold |
| Contract sentence, line 1160 | §3.7's first two sentences | "integer up to sign"; "optimal and p>2 semistable ⇒ p∤c_φ"; p≥5, p∤N is a special case | true to the supplier |

The rows for untouched statements stand as in the previous review, of `55cb48f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.2 | GrossZagierAndArithmeticHeights §3.7 | yes, on `main`; untouched by this pull request | yes: p∤c_φ for optimal φ at semistable p>2 | new citation; supplier at 373, this roadmap at 382 in the merge order |
| §5.2 | EllipticCurveModularity R29.5 | yes | yes: the modular parametrisation | unchanged item |
| §5.2 | ModularCurvesPartII §§9.9–9.11, 13.2, 16.5 | yes | yes: correspondences, Jacobian Hecke operators, the quotient of J₀(N) | unchanged item |
| §5.2 | ModularCurves Layer 9 | yes | yes: Γ₀(N) structures | unchanged item |
| §5.2 | ModularCurvesPartII §§5.2–5.3, 13.7 | yes | yes: integral coarse curves, base change, integral q-expansion of differentials | the gap token is gone; §13.7 is used for the q-expansion only |

- Source locators checked against the text: 2, both AU96 (Theorem A at line 49, p.269; its proof at line 322, p.279). No target of the seeded sample falls in the changed passages.
- Library declarations opened: none; no Lean statement changed. Elaboration of `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: one warning, `declaration uses sorry` at line 62.
- Cross-roadmap citations resolved: 10 sections (the rows above), at this head; §3.7 of GrossZagierAndArithmeticHeights is identical at this head and on `main`.
- Dependency check: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record check: no heading, layer or Lean declaration removed or retitled against the merge base `b1afaa5`; the folder's change is 13 lines replaced.
- Pull request text: the sentences on this folder were read against the head. Three declarations closed here (ModularCurvesPartII §§5.22 and 17.11, GrossZagierAndArithmeticHeights §3.7); "§5.2 cites it, and its route uses none of those comparisons" holds; GrossZagierAndArithmeticHeights is cited by this roadmap for the first time and does not cite it; 23 README files changed, no Lean file; the lines shared with #4628 and #4629 are exactly 783, 852 and 888, and with #4811 line 783. No sentence contradicted, no change left unstated.
- Automatic checks: all passed at this head; the pull request's other changes lie in the roadmap folders named as its own.
- Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; nothing shared in the changed passages. The good-prime Manin-unit theorem has one owner, GrossZagierAndArithmeticHeights §3.7, which §5.2 now cites.

Source independence: changed passages only; 2 passages compared with 1 source (AU96 pp.269, 279) and with GrossZagierAndArithmeticHeights §3.7, none shared beyond forced terms; largest share BKO21 (the article whose main theorem the roadmap plans); the arrangement was not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap plans Burungale–Kobayashi–Ota's proof (2021) of Rubin's conjecture (Rubin 1987) on the signed decomposition of anticyclotomic local units at inert primes. The changed citations feed Layers 5–6, the modular construction of the optimal system of local points in BKO21 §5. Rests on the README summary and BKO21 §5.

## Not verifiable

- none in the changed passages. Wiles78 and Kato93 are recorded as uncertified and are cited only in untouched text.
- The description's totals for the whole pull request (26 declarations, 24 new units, 14 consumers) were not recounted; only its statements about this folder were checked.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
