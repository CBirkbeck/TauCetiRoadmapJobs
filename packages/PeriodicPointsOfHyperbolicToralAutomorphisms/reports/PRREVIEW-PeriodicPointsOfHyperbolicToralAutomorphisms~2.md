# Review of PeriodicPointsOfHyperbolicToralAutomorphisms (pull request #3363 at 243ad4e)

**Verdict:** accepted

**Summary.** Accepted: the two false sentences of the previous review (the zeta function of `!![-3, 1; -1, 0]` in the Checks of 2.2 and the claim that the cat matrix is the square of the golden map) are corrected, and both corrections were recomputed. No finding remains; one small correction and one format note are carried over from the previous review, neither blocking. Two points stay with the human reviewers: Layer 1 rests on Tau Ceti declarations newer than the pinned commit, and the Adler–Palais paper could not be read.

## C01 — Three of the headline theorems still carry no source locator at the generality stated

2.1 (growth rate equal to the logarithmic Mahler measure) cites no source; 4.1 cites one two-dimensional example, now correctly described as such (line 341); 4.2 (line 378) names the Adler–Palais paper by its pages, without the theorem. Each has a complete route in the README, so nothing is unsupported, but a reader cannot place the statements in the literature. For 4.1, [LSV, §3] refers the general theory of the homoclinic group of an expansive algebraic action to its reference [12]; a locator there, a standard reference for the growth rate, and the theorem number in Adler–Palais would close this.

## N01 — Several sentences describe the state of the libraries at a moment in time

"after the pinned commit (at c1e702b)" (lines 117, 457, 530) and "which gives a second route once it reaches the pin" (line 251) will read as stale once the pin moves. The statements of 1.1 and 1.2 with the names of the declarations that realise them say the same thing timelessly.

## Previous findings

- R01 — repaired: the Check of 2.2 now reads "`ζ(t) = (1 + t)²/(1 − 3t + t²) = 1 + 5t + 15t² + ⋯`" (line 260); recomputed, see the table.
- R02 — repaired: "`P` is conjugate, by the swap of the two coordinates, to the square `!![1, 1; 1, 2]` of the golden map `!![0, 1; 1, 1]`" (lines 99–100); both products recomputed.
- C01 (small correction) — repaired: "`A = !![2, 0; 0, 3]` (`det A = 6`), `m = 2`" (line 309).
- C02 (small correction) — repaired: "for the golden automorphism of `𝕋²` it is the description in [LSV, Example 4.1]" (line 341); agrees with LSV lines 489–509.
- C03 (small correction) — not repaired: 2.1, 4.1 and 4.2 are cited as before; written again as C01 above.
- N01 (format note) — not repaired: the sentences are unchanged; written again as N01 above.
- N02 (format note) — repaired: the scope section names `TauCeti.det_catMap`, `TauCeti.charpolyRev_catMap`, `TauCeti.det_one_sub_catMap_pow_neg` (lines 445–446).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 zeta in dimension two, Check for `!![-3, 1; -1, 0]` | `N_m`, `m = 1…5`; `exp(Σ N_m t^m/m)`; the printed rational function | `N = 5, 5, 20, 45, 125`; exponential `1, 5, 15, 40, 105, 275`; `(1+t)²/(1−3t+t²)` gives `1, 5, 15, 40, 105, 275` | sound; theorem gives `σ = −1`, `δ = 1`, denominator `1 − 3t + t²` | none |
| Layer 0 Examples, cat map and golden map | swap conjugate of `P`; square of `!![0,1;1,1]`; [BRW, Table 1] | `S P S = !![1,1;1,2]`; square `= !![1,1;1,2]`; `a_2,…,a_14 = 1,5,16,45,121,320,841` (BRW line 390) | sound | none |
| 3.1 least period, Check for `diag(2, 3)` | determinant; `m = 2` | `det A = 6`; `|det(A−1)| = 2`, `|det(A²−1)| = 3·8 = 24`, `24 − 2 = 22`, `11` orbits | sound | none |
| 4.1 homoclinic group, attribution | LSV Example 4.1 | Polynomial `u² − u − 1`, companion matrix the golden map; group is the intersection of the stable and unstable eigenlines (LSV lines 489–509) | attribution sound | none |
| Scope section, cat-map data | three declarations at the pin | `det_catMap : catMap.det = 1`; `charpolyRev_catMap = 1 − 3X + X²`; `det_one_sub_catMap_pow_neg : n ≠ 0 → (1 − catMap^n).det < 0` | names and statements agree | none |

The rows for the untouched statements (0.1–0.5, 1.1–1.3, 2.1, the theorem of 2.2, the theorem of 3.1, the theorem and route of 4.1 and 4.2) stand as in the previous review, of `59e42ab`; the diff changes no theorem statement and no line of `Suggested.lean`.

- Source locators checked against the text: 3 (BRW Example 2, lines 370–386; BRW Table 1, lines 389–392; LSV Example 4.1, lines 489–509).
- Library declarations opened at the pin: 3 Tau Ceti (`TauCeti/Dynamics/CatMap.lean`, lines 56, 61, 73).
- Cross-roadmap citations in the changed passages: none new; TaubesGromov §11.2 in the scope sentence is unchanged from the previous review.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings (lines 59, 74, 83, 101, 118, 127), nothing else; the file is unchanged since `59e42ab`.
- Automatic checks: all passed on this head; no file is changed outside the roadmap folder.
- Pull request text: the title and description were read against this head; the 18 changed lines alter nothing they state (same six targets, same suppliers, same ten declarations).

Overlap check: read CircleHomeomorphismsAndDenjoy, HyperbolicDynamicsAndThermodynamicFormalism, ClassicalErgodicTheory, ArithmeticDynamics; `toralEndomorphism` is owned by ClassicalErgodicTheory §0.3 and cited; nothing else shared. The change adds no object and no supplier.

Source independence: changed passages only; 4 passages compared with 2 sources (BRW, LSV), none shared beyond formulas and table values quoted as a Check; largest share BRW, 9 of 12 locators; no layer added, removed or reordered, so the arrangement was not compared again. Adler–Palais could not be read.

Research link: 2.2 and 3.1 are the global orbit statistics of Baake–Roberts–Weiss (2008); 4.1 is the homoclinic group used by Lind–Schmidt–Verbitskiy (arXiv:1108.4989); 4.2 extends Adler–Palais (1965). Rests on the README's references and the two arXiv texts read.

## Not verifiable

- Adler–Palais, Proc. Amer. Math. Soc. 16 (1965): not read (as in the previous review); the attribution in 4.2 was not compared with the paper. The change does not touch it.
- The Tau Ceti declarations newer than the pin (1.1, 1.2) were not re-read in this round; the change does not touch them.

## Source issues

- none

## For the human reviewers

- **Pin.** Layer 1 takes its fixed-point counts from `Matrix.natCard_ker_smulVecHom`, `Matrix.infinite_ker_smulVecHom`, `TauCeti.toralEndomorphism_apply`, `TauCeti.toralEndomorphism_mul`, absent at the pinned Tau Ceti and present on its main; README 1.1, lines 117–126.
- **Not tested.** The Adler–Palais paper (README 4.2, line 378) could not be read; it is cited by pages only and 4.2 has its own complete route.
