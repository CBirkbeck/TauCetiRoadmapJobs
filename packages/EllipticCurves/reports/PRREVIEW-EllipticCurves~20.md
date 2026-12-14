# Review of EllipticCurves (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 80 lines changed since `1fc077c`: they are the generated `PROGRESS.md` and `STATUS.md`, brought in by merging `main` and identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, so the sectioning of Layers 3, 4.5a, 4.5b and 8 stands as reviewed. No finding. There are three small corrections and three format notes, none blocking; one correction is new: the pinned Tau Ceti already proves three of the four statements of `Suggested.lean`, which the README and the Lean file call open. The questions for the human reviewers are carried over.

## C01 — Untouched text: `README.md`, Scope and ownership, "Complex uniformisation" (lines 2515–2517), §7.2 (line 2154) and the end of "Continuous cohomology" under From Mathlib (line 2679)

These passages send `ℂ/Λ ≅ E(ℂ)` to "a dedicated complex-analytic roadmap", or "the complex-analytic successor roadmap", so a reader cannot find where it lives. ModularCurvesPartII §1.2 on `main` ("Pointed elliptic uniformization") states it, and EllipticCurvePeriodsAndModularParametrizations takes it from there. A separate pull request would name ModularCurvesPartII §1.2 in these places. Carried over.

## C02 — Untouched text: `README.md`, §3.6 (iii)

The mass identity `p − 1 = 12(s_p − d − e) + 4d + 6e` (line 1028), with the criteria for `j = 0` and `j = 1728`, is the same statement as ModularCurvesPartII §12.1's `Σ_E 1/h_E = (p − 1)/12` with thicknesses 3 and 2 at the exceptional `j`. One identity then has two owners. The statement is untouched here, so the repair belongs in a separate pull request: have one roadmap cite the other. Carried over.

## C03 — Untouched text: the pinned Tau Ceti proves three of the four statements that the README and `Suggested.lean` call unproved

An implementer who takes `Suggested.lean` as the list of what is left would set out to prove three theorems the library has. Scope and ownership says "The headline theorems the pinned Tau Ceti does not prove are Tate's uniformisation … the classical Nagell–Lutz bound … the equality of the `L`-functions of isogenous curves and Cassels' theorem" (line 2620), and From Tau Ceti repeats it (line 2688). At the pin (`f98bd9c`, the same pin the previous review read):

- `TauCeti.tateUniformization_bijective` (`TateCurve/Surjectivity.lean`) and `TauCeti.tateUniformization_mul` (`TateCurve/Homomorphism.lean`), under the same `[NormedField K] [CompleteSpace K] [IsUltrametricDist K]`, are the two halves of `tateUniformization_bijective_and_map_mul`;
- `WeierstrassCurve.lutz_nagell_sharp` (`DivisionPolynomial/ShortNagellLutz.lean`) is `sq_dvd_four_mul_cube_add_of_isOfFinAddOrder` word for word, with `y₀² ∣ 4A³ + 27B²`;
- `TauCeti.Isogeny.LFunction_eq` (`LFunction/Isogeny.lean`) is `LFunction_eq_of_isogeny`, bad places included.

A copy of the three statements with the bodies `⟨TauCeti.tateUniformization_bijective q hq, TauCeti.tateUniformization_mul q hq⟩`, `WeierstrassCurve.lutz_nagell_sharp A B hns htor` and `φ.LFunction_eq` elaborates with no error and no warning. Cassels' theorem is still open: the pin has `bsdQuotient_eq` only for degree one and under a Selmer-ratio hypothesis.

The smallest repair keeps every item and names what realises it: an *In Tau Ceti:* mention of these declarations in the Tate-uniformisation item of Layer 4 (line 1227, which says the library has only the map, its injectivity and its Galois equivariance), the Nagell–Lutz item of Layer 6 (line 1986, "weaker by the factor `16`") and the `L`-function sentence of §7.2 (line 2123, which calls the bad-reduction case a milestone); "the one headline the pinned Tau Ceti does not prove is Cassels' theorem" at lines 2620 and 2688; and the three restatements leave `Suggested.lean`, whose module docstring and the docstring sentences "that it is additive and onto is the open part" then go with them. It does not block, and can be a separate pull request.

## N01 — Untouched text: `README.md`, the heading of §1.3 (line 381)

The heading still ends "and the degree form", while the quadratic form is §1.12. "The standard isogenies, the hom-group, and the degree" would read more truly. An offer; the id stays. Carried over.

## N02 — Untouched text: `README.md`, §1.12, line 695

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, but Layer 3 reserves `a₃` for a Weierstrass coefficient and writes the trace `a_q`. Writing `a_3` would remove the clash. Carried over.

## N03 — Untouched text: `README.md`, Exact supplier contracts

§7.1's *Needs:* line cites ProfiniteCohomology, but the contracts have `### From` subsections only for Mathlib, Tau Ceti and AlgebraicCurves. A `From TauCetiRoadmap.ProfiniteCohomology` subsection would complete the list. Carried over.

## Previous findings

The previous review read `1fc077c` and had no finding (no R item). Its other remarks:

- C01 (complex uniformisation has an owner on `main`): not repaired, untouched. C01 again.
- C02 (the mass identity has two owners): not repaired, untouched. C02 again.
- N01, N02, N03: not repaired, untouched. N01, N02, N03 again.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed text (`STATUS.md`, `PROGRESS.md`): `End(E) ≅ ℤ[i]`, `ℤ[π]` of index two, for `y² = x³ + x` over `𝔽₅` | count points; `π` in `ℤ[i]` | `x = 0, 2, 3` give `y = 0`; `x = 1, 4` give `2, 3`, non-squares: `#E = 4`, `a₅ = 2`; `π = 1 + 2i`, `ℤ[π] = ℤ[2i]`, index 2 | holds; agrees with §3.4's row of the previous review | none |
| Changed text: traces of singular cubics `0, 1, −1` | cusp, split node, nonsplit node over `𝔽_q` | points with the singular one: `q + 1`, `q`, `q + 2`; `q + 1 −` these `= 0, 1, −1` | holds; agrees with Layer 4's local factors | none |
| Changed text: `t_n = qⁿ + 1 − #E(𝔽_(qⁿ))` (§3.5) | `y² = x³ − x` over `𝔽₃`, `n = 2` | `t₂ = 0·0 − 3·2 = −6`; `9 + 1 + 6 = 16` | holds | none |
| `tateUniformization_bijective_and_map_mul` (§4, `Suggested.lean` line 43) | body: pair of two pinned theorems | elaborates, no `sorry`; binders `NormedField`, `CompleteSpace`, `IsUltrametricDist`, `DecidableEq` on both sides | proved at the pin | C03 |
| `sq_dvd_four_mul_cube_add_of_isOfFinAddOrder` (§6, line 65) | body: `lutz_nagell_sharp A B hns htor`; `y² = x³ + 1` | elaborates; `4A³ + 27B² = 27`, `(2, ±3)`: `9 ∣ 27`, while `Δ = −432` | proved at the pin | C03 |
| `LFunction_eq_of_isogeny` (§7.2, line 84) | body: `φ.LFunction_eq`; 11.a2 and 11.a3 at `p = 2` | elaborates; both curves have 5 points mod 2, `a₂ = −2` | proved at the pin | C03 |
| `bsdQuotient_eq_of_isogeny` (§7.2, line 97) | pin searched for `bsdQuotient_eq` | only `…_of_degree_eq_one` and `…_of_card_selmerGroup_and_card_range_shaMap` (conditional) | open, as the README says | none |
| Description, "EllipticCurves: 3 → 6, 4.5a → 7, 4.5b → 6, 8 → 7" | `####` headings at the head | 6, 7, 6, 7 | agrees | none |
| The record | folder against `main` | `README.md`: 153 insertions, 35 deletions, as at `1fc077c`; `PROGRESS.md`, `STATUS.md` equal to `main`'s; 12 layer ids kept | kept | none |

The rows for untouched statements stand as in the previous review, of `1fc077c`.

The changed passages are generated status and progress text: no changed section cites another roadmap, so there is no supplier-citation row to add. The two citations of the previous table (AlgebraicCurves §10.3 and Layer 0, from §1.8) were resolved again on `main`: both headings are there, and neither README differs between this head and `main`.

- Source locators: the change adds none.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`, unchanged since the previous review): `tateUniformization_bijective`, `tateUniformization_mul`, `tateUniformization_injective`, `lutz_nagell_sharp`, `lutz_nagell`, `Isogeny.LFunction_eq`, `bsdQuotient_eq_of_degree_eq_one`, `bsdQuotient_eq_of_card_selmerGroup_and_card_range_shaMap`; eleven further names of "Already in Tau Ceti" located by file.
- Cross-roadmap citations resolved on `main` (`c572064`): AlgebraicCurves §10.3 and Layer 0; ModularCurvesPartII §§1.2 and 12.1.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/EllipticCurves/Suggested.lean`: four `sorry` warnings (lines 43, 65, 84, 97), no error. The four elaborated types agree with §§4, 6 and 7.2; no section binder lost.
- One-tactic probe: three of the four statements close with one library term each (C03); the fourth does not.
- Automatic checks: all passed at this head. No file outside `TauCetiRoadmap/` differs from `main`; the other folders changed are this pull request's own, each with its own review.
- Ownership against open pull requests: #5417 (metadata only, merges cleanly) is the other open pull request changing this folder; no open pull request drops an id this README cites or adds one it adds.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves, EffectiveDiophantineMethods and TameSzpiro; nothing shared with the changed passages. Complex uniformisation is owned by ModularCurvesPartII §1.2 (C01); §3.6's mass identity is shared with ModularCurvesPartII §12.1 (C02).

Source independence: changed passages only. The change is generated status and progress text with links to the library's documentation; it cites Silverman III.6.2, III.3.1(b) and V.3.1 by number and quotes no source, so 0 passages were there to compare and none is shared. The largest share of the README's locators is AEC's, about 50 of about 85, and its text could not be read. No layer is added, removed or reordered, so contents were not compared.

Research link: Layer 3 is Hasse's bound (Hasse 1936) through the degree form; Layer 7 is Cassels' isogeny invariance of the BSD quotient (Cassels 1965; Milne, ADT I.7.3); Layer 8 states Szpiro and abc with the Frey-curve implications. SelmerIwasawaCohomology and EulerSystemsAndKolyvaginSystems consume Layer 7. Rests on the README's overview and references.

## Not verifiable

- AEC and ATAEC (Silverman) are not among the readable sources. The change adds no locator to them in the README.
- "Pinned sources" (Provenance): the external repositories and revisions it names were not opened. The passage is untouched.
- "No schemes": the Mathlib pull requests it links to were not opened. The passage is untouched.
- The description's tree-wide counts ("446 unresolved and 2 cycles" after the merge of `main` of 2026-12-08): the script that produces them is not in this checkout, and this head merges `main` again on 2026-12-14.
- The links of `PROGRESS.md` and `STATUS.md` point to a Tau Ceti later than the pin; the declarations they name beyond the pin were not opened.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (about 50 of about 85) and could not be read, so the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7 carry AEC chapter numbers, for example "(AEC V.1)" on Layer 3. None of the 26 headings this pull request adds names a source.
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision and no stated licence. This change leaves it untouched.
