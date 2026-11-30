# Review of NewtonianPotentialAndKelvinTransform (pull request #3343 at b790a6c)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the false reason in the first Check of 2.1) is repaired with a true one, and the four small corrections and two format notes were all applied without introducing an error. Two small corrections remain, both about text that the new citation of SpecialFunctionsLegendre 2.2 leaves behind (one sentence of the scope section, one of the pull request's description); neither blocks. Kellogg's text is still unread, and that, with the textbook character of the subject, is left to the human reviewers.

## C01 — The scope section still says 5.1 uses SpecialFunctionsLegendre 2.1 and 2.3 only

The `*Needs:*` line of 5.1 (line 468), the Dependencies of Layer 5 (line 479) and the supplier contracts (line 618) now list 2.2, the bound `|Pₗ| ≤ 1`, but the SpecialFunctionsLegendre bullet of the scope section (line 506) still reads "5.1 uses 2.1 and 2.3", so the README names two different sets of consumed sections. "5.1 uses 2.1, 2.2 and 2.3" makes them agree.

## C02 — The description lists SpecialFunctionsLegendre 2.1 and 2.3 as the input of 5.1, without 2.2

The description's opening paragraph says the roadmap rests "on SpecialFunctionsLegendre 2.1 and 2.3 for the multipole expansion", and the "Builds on" bullet says the bound of 2.2 "is used with its short proof written into the route". At this head 2.2 is a cited input of 5.1 and the inline proof is an alternative route. Text that would be right: "on SpecialFunctionsLegendre 2.1, 2.2 and 2.3", and "its README-only bound `|Pₙ| ≤ 1` (2.2) is cited; a short proof is given in the route as an alternative".

## Previous findings

- R01 — repaired: "(it is unbounded near `0`, while a harmonic extension would be continuous there; also its average over `ball 0 r` is `(n/2) r^(2 − n)`, which depends on `r`)"; both reasons are true.
- C01 — repaired: "no statement depends on that value except 4.1 at `x = 0`, `R = 0`, where both sides are `0`".
- C02 — repaired (the clause was chosen): "the hypothesis that `ρ` is `C¹` is that of this pinned lemma, and the rest of the route uses only that `ρ` is integrable with compact support"; true of the Fubini and differentiation steps.
- C03 — repaired: 2.2 is in the `*Needs:*` line of 5.1, in the Dependencies of Layer 5 and in the supplier contracts; the inline argument is kept "as an alternative route". One sentence of the scope section was left behind (C01 above).
- C04 — repaired: "the last step of the proof of 3.9 (p. 54)".
- N01 — repaired: "on a ball `Ω` about `a` not containing `a′`".
- N02 — repaired: the two names carry `MeasureTheory.Measure.` at all seven places.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.1 Check 1, new reason | `n = 3`, `r = 1`; general `n ≥ 3` | `∫_{ball 0 r}‖x‖^(2−n) = nωₙr²/2`; divided by `ωₙrⁿ`: `(n/2)r^(2−n)`; `3/2` at `n=3,r=1`, `3/4` at `r=2`: not constant in `r`; `u → ∞` at `0` | true | none |
| Conventions, `Gₙ(0) = 0` | 4.1 at `(x,R) = (0,0)`; 4.1 at `‖x‖ = R > 0`; 4.2 at `y = x` | `σ(S)·0 = 0 = 0^(2−n)/(n−2)` (rpow, `2−n ≠ 0`); the other two meet `Gₙ(0)` on a null set only | sentence true | none |
| 4.3 route, new clause | `ρ` integrable, compact support, `u` given `C¹` | Fubini bound `∫|ρ(y)|·R^(2−n)/(n−2) dy < ∞`; Lipschitz constant `(n−2)(R/2)^(1−n)` times `|ρ|` integrable; `m′(R) = −R^(1−n)∫_{ball c R}ρ` | clause true | none |
| 5.1 route, `|Pₗ| ≤ 1` cited from 2.2 | `l = 1, 2` at `t = ±1, 0` | `P₁ = t`: `±1, 0`; `P₂ = (3t²−1)/2`: `1, 1, −½`; supplier 2.2 states `|Pₙ(x)| ≤ 1` on `[−1, 1]` | holds, citation resolves | C01 (scope sentence) |
| Layer 2 example | `Ω = ball a r`, `r < ‖a − a′‖` | `‖x−a′‖^(2−n)` harmonic on `Ω` since `a′ ∉ Ω`; `u > 0`; `b = 1`, `v = ‖x−a′‖^(2−n)` | holds | none |

The rows for the untouched statements stand as in the previous review, of `50f446b`.

- Source locators checked against the text: none new; the changed pointer in 2.2 (last step of the proof of Theorem 3.9, p. 54) is the one the previous review read in AxlerBourdonRamey2001.
- Library declarations opened at the pin: `MeasureTheory.Measure.toSphere_real_apply_univ` (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:93`) and `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd` (same file, line 143), both inside `namespace MeasureTheory` / `namespace Measure` (lines 42, 47).
- Cross-roadmap citations resolved on main: SpecialFunctionsLegendre 2.2 (heading at line 379, "The bound" at line 391, `|Pₙ(x)| ≤ 1` for `−1 ≤ x ≤ 1`).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged since `50f446b`): 11 `sorry` warnings, nothing else. No file changed outside the folder.
- Overlap check: read HardyAndRellichInequalitiesInSeveralVariables, PDE (main and its open revision), BoundaryIntegralEquationsAndBoundaryElements, ComplexHessianEquations, SpecialFunctionsLegendre, as in the previous review; nothing shared; the change adds no object and one citation (SpecialFunctionsLegendre 2.2, owner SpecialFunctionsLegendre).

Source independence: changed passages only; 7 changed passages compared with 1 source (AxlerBourdonRamey2001, as read by the previous review), none shared; largest share AxlerBourdonRamey2001, 14 of about 20 locators; no layer added, removed or reordered, so the arrangement was not compared again (previous result: independent). Kellogg1929 could not be read.

Research link: Layers 1–2 are the Euclidean Kelvin-transform and removable-singularity inputs that PositiveMass §§1.4 and 3.2 apply on asymptotically flat ends (Lee–Parker, Theorem 9.2, cited there); 5.1 is the classical case of the multipole expansion in Hyperfunctions' harmonic Runge step. Rests on the README's scope section and those two READMEs; the headline theorems themselves are classical.

## Not verifiable

- Kellogg, *Foundations of Potential Theory*: Ch. I §4 (4.1, 4.2), Ch. II §7 (4.3), Ch. V §§2, 7 (5.1), Ch. IX §2 (1.1): paywalled publisher page; the archive.org scan the README names is not a place this review may read from. Unchanged since the previous review.
- The "Prior formalization" paragraph: the outside repositories were not opened.

## Source issues

- **Misprint** in AxlerBourdonRamey2001 at the proof of Theorem 3.9, p. 54: the source says that for `n = 2` the logarithm should be replaced by the power `|x|^(2−n)`; it should be the reverse, the power replaced by `log(1/|x|)`; affects nothing.

## For the human reviewers

- **Scope.** Every headline theorem is a textbook result (a 2001 graduate text and a 1929 monograph are the only sources); no research article is cited. The link to later theory is through PositiveMass and Hyperfunctions on main.
- **Licence.** `README.md` References points to an archive.org scan of Kellogg (Springer 1929, Ungar and Dover reprints); the status of that copy was not settled and it was not read.
- **Not tested.** Wording and arrangement of Layers 4–5 against Kellogg; `Suggested.lean` 4.1 against PDEAtlas `NewtonShell.lean` (Apache-2.0), which the README credits for the case `n = 3` off the shell.
