# Review of SiegelWeilAndRallisFormulasOnUnitaryGroups (pull request #3298 at ec29acc)
Folder: `TauCetiRoadmap/ShortGRH/SiegelWeilAndRallisFormulasOnUnitaryGroups/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 25 lines changed since `b61272b`, and of the pull request's title and description against this head. The three changed passages (the overview's list of the roadmaps Layer 7 cites, the paragraph *In standard terms* of 6.8, and 7.1 (a)) repair the four small corrections of the previous review, each verified against the sources and supplier sections concerned, and introduce no new problem; the description now states the suppliers this roadmap gains, and no sentence of it about this roadmap is contradicted by the head. There are no findings, no small corrections and two format notes, carried over and not blocking. One fact about scope is recorded for the human reviewers.

## N01 — The *Origin* lines of 7.1, 7.2 and 7.5 name works with no theorem, section or page

Weil (1965); Rallis (1987) and Li (1992); Siegel (1935), Braun (1941) and Gan, Hanke and Yu (2001) (lines 1674, 1743, 1962). One locator in each would let a reader find the comparison in the literature.

## N02 — The module docstring of `Suggested.lean` lists what cannot be stated at the pins for 1.2–6.9 and does not mention the standard forms of Layer 7 (7.1–7.5)

One bullet saying what these lack (Siegel Eisenstein series and Siegel–Weil sections on the Schwartz–Bruhat model, Hecke L-functions of base changes of characters of `U(1)`, masses of hermitian lattices) would keep the file in step with the README.

## Previous findings

The previous review had no findings (R); its small corrections and format notes are accounted for here.

- C01 — repaired: 6.8 now credits the two-term formula to `ThetaKernelsForUnitaryDualPairs §5.7c` and says that for the lift of a cusp form "only the first term remains … this is the tower property of Rallis (1984) … Theorem I.1.1, and … Wu (2013) … Proposition 3.1".
- C02 — repaired: "where §5.7c does not apply, and, for `z₀ ≥ 1 + r_∞`, for every Schwartz vector at the real places (§5.7c (i) asks for data finite under a maximal compact subgroup there)".
- C03 — repaired: "obtained by normalised induction from the character `g ↦ υ^m(det a)·|det a|^s` of `𝒫`, whose sections transform by `υ^m(det a)·|det a|^{s + p/2}`, the modulus of `𝒫` being `|det a|^p`".
- C04 — repaired: the overview lists `ThetaKernelsForUnitaryDualPairs`, drops `AdelicAlgebraicGroups`, and adds "for strong approximation and the ratio of masses (7.3, 7.5), `HermitianFormsAndLattices`".
- C05 — repaired: the description now has "SiegelWeilAndRallisFormulasOnUnitaryGroups gains three suppliers, all on main and named only by its Layer 7 and the passages that refer to it …", with the sections; checked against the head below.
- N01 — not repaired: the Origin lines of 7.1, 7.2, 7.5 are unchanged; written again as N01.
- N02 — not repaired: `Suggested.lean` is unchanged; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 7.1 (a), rewritten sentence on normalised induction | modulus `|det a|^p`, `s₀ = (m − p)/2` | inducing character `υ^m|det a|^s` times `δ^{1/2} = |det a|^{p/2}` gives `|det a|^{s+p/2}`; at `s₀`: `|det a|^{m/2}`, the stated law of `sw_f` | holds; agrees with MetaplecticAutomorphicForms §6.2 (`δ_P^{1/2}|det|^s`) |
| 6.8 *In standard terms*, attribution of the one-term case | Wu2013 Prop. 3.1 (3.2); Rallis1984Howe Thm I.1.1 and its proof | Wu2013 line 406–409: cuspidal `π`, constant term equals the lift at `φ(·, 0)`; Rallis1984Howe line 469: other terms vanish because `f` is cuspidal | supports the sentence as written |
| 6.8 *In standard terms*, the two-term formula and its ranges | ThetaKernelsForUnitaryDualPairs §5.7c (i), (ii) on main; `X = V′`, `W = W′` | (i): `z₀ ≥ 1 + r_∞`, `Φ` finite under `K_X` at real places, sum `A₀ + A₁`; (ii): `1 − z₀ ≥ 2`, regular at a finite split place, no real condition; `z₀ = (rk V + 2) − (n + 2)/2` | ranges and the new clause on real Schwartz vectors agree |
| 6.8, new sentence: second term vanishes for a cusp form | pair of §5.7c | second term is a theta integral of the smaller pair `(W, V)` at a Tate integral, reached through the constant term of the form on `U(V′)`; zero for a cusp form | consistent with Wu2013 (3.2) |
| Overview, list of roadmaps Layer 7 cites | *Needs:* lines of 7.1–7.5 | ThetaKernelsForUnitaryDualPairs on those of 7.1, 7.2 (§§6.4a, 6.13a); HermitianFormsAndLattices on 7.3, 7.5 (§§2.5 (d), 6.4 (b)); AdelicAlgebraicGroups §4.2 only named in 7.3's route as not sufficing | list right |
| Description, entry for this roadmap | head and README at the merge base | new names at head only: MetaplecticAutomorphicForms (lines 311, 554, Layer 7), AutomorphicLFunctionsAndLocalFactorsPartII (953, Layer 7), GeometryOfNumbersAndQuadraticArithmetic (708, Layer 7); base has HermitianFormsAndLattices §1.1 (b) as its only need there; six headings added, none removed | no sentence contradicted |

The rows of the previous review for the untouched statements stand as in that review, of `b61272b`.

- Source locators read at the text (2): Wu2013 Proposition 3.1 (line 406); Rallis1984Howe Theorem I.1.1 (line 435, with line 469). The seeded sample falls in the changed text only at 7.1 (rewritten sentence of (a)), checked above; its other targets are in untouched lines.
- Supplier sections opened (3): ThetaKernelsForUnitaryDualPairs §5.7c (i), (ii) on main; MetaplecticAutomorphicForms §6.2 (normalised induction) on main; the *Needs:* lines of 7.1–7.5 of this README.
- Record: the diff since `b61272b` touches three passages of the README, removes no heading, layer or item; against the merge base the six layers keep their ids and Layer 7 is new. No file outside the family's folders changes.
- Dependency check: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `lake env lean` of `Suggested.lean` exits 0 with no messages; the file is unchanged and declares nothing (a docstring only), so there is no declaration to probe with one tactic and no signature to compare.
- Pull request's text: the title, the bullet for this roadmap under "Automorphic forms and theta lifts" (7.1–7.5) and the paragraph on the suppliers it gains were read in full against the head; the changes since `b61272b` alter nothing they describe.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, ThetaLiftsForDefiniteUnitaryGroups, HermitianFormsAndLattices, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains (as in the previous review; the change adds no object); the constant-term formula along an isotropic line is owned by ThetaKernelsForUnitaryDualPairs §5.7c and cited here, not owned again. No open pull request changes this roadmap or drops an id it cites.
- Source independence: changed passages only; 2 passages compared with 2 sources (the rewritten paragraph of 6.8 with Wu2013 and Rallis1984Howe), none shared; largest share [ShortProof], 46 of about 106 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again: independent as in the previous review.
- Research link: Layer 7 states the route's results as cases of Weil's Siegel–Weil formula (Weil 1965), the doubling method and Rallis inner product formula (Rallis 1984, 1987; Li 1992), Hecke's functional equation (Tate 1950) and the mass formula (Siegel 1935; Gan–Hanke–Yu 2001); rests on the README's Origins and References.

## Not verifiable

- Tate (1950), Platonov and Rapinchuk (1994), Freitag (1991), and the works cited in the Origins of 7.1, 7.2, 7.5 without a locator: not read, as in the previous review; none stands in a changed passage.
- The [ShortProof] locators of the sampled sections other than 7.1 stand in untouched lines and were not opened again in this round.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof], a Lean repository (lsernau/grh-lean at a fixed commit), not a refereed publication; Layer 7 relates its statements to refereed literature (Weil 1965, Rallis 1984 and 1987, Tate 1950, Gan–Hanke–Yu 2001).
