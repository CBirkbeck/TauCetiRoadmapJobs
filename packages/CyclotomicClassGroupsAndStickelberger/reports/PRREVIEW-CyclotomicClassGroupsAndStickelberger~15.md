# Review of CyclotomicClassGroupsAndStickelberger (pull request #4687 at 608f067)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `0a7d567`. The three changed passages, all in the README (the §4.4 *Needs:* line for schematic closures and quotients, the §4.4 paragraph on schematic subgroup closure, and the ModularCurves supplier contract), now cite ModularCurves §0.10 beside Layers 0B–0C for the fppf quotient by a closed finite locally free subgroup. That section exists at this head and states the quotient these passages use, the previous review's one small correction is repaired in both places, no layer, heading or Lean declaration changes, and the dependency check and the elaboration are clean. Accepted with no findings, no small corrections and no format notes; one question for the author about untouched text, and nothing for a human to decide.

## Questions for the author

- Untouched text, README §4.4, the paragraph on realising a stable lattice (line 816): "take its finite flat closure in the good-reduction abelian scheme and form the quotient abelian scheme". Which statement supplies the quotient of an abelian scheme over a discrete valuation ring by a finite flat subgroup? §4.3 constructs the projective finite-subgroup quotient over a field, and ModularCurves §0.10 proves representability only for `G` affine over the base. If the construction is meant as part of the good-reduction target of this paragraph, a clause saying so would settle it. I could not decide this from the text: the *Needs:* line names "the finite flat quotient comparisons in this subsection", which are stated for finite flat groups. This lies outside the change and does not bear on the verdict.

## Verified sound

Previous review (at `35b48f9`): C01, that the §4.4 prose and the ModularCurves supplier contract still named only Layer 0C (or 0B–0C) for the finite flat quotient, is repaired. Line 812 now reads "Use ModularCurves Layers 0C and 0.10 for the finite flat fppf quotient"; line 1317 now reads "its Layers 0B–0C and 0.10 supply finite locally free group schemes, Cartier duality, affine finite-flat quotients and the fppf quotient by a closed finite locally free subgroup".

| Statement | Instances tried | Values computed (one side) | Values computed (other side) | Result / change |
|---|---|---|---|---|
| ModularCurves §0.10 (head): fppf quotient by a closed finite locally free subgroup, cited by all three changed passages | `μ_{p²}/μ_p` over any R; `(ℤ/p)²/diagonal` over `ℤ_p[ζ_p]`; trivial subgroup | `R[t]/(t^{p²}−1)` free of rank p over `R[s]/(s^p−1)`, `s=t^p`; kernel `t^p=1` | quotient `μ_p`, rank `p²/p = p`; diagonal quotient `ℤ/p` via `(a,b)↦a−b`; trivial: G itself | Holds; G finite flat is affine, so representability falls under §0.10 via §0.3 item 3 |
| §4.4 (changed paragraph): schematic closure of a generic closed subgroup is finite flat, with that generic fibre | trivial; full; graph of `1↦ζ_p` in `ℤ/p×μ_p` over `ℤ_p[ζ_p]`; R a field | ranks 1, p², p; coordinate ring embeds in its localisation, so torsion free | Raynaud §2.1: closure flat, finite when ambient finite, quotient representable and finite | Holds; DVR-to-Dedekind step by `IsDedekindDomain.flat_iff_torsion_eq_bot` |
| §4.4 quotient compatible with generic fibre (the comparison the 0.10 citation serves) | `(ℤ/p×μ_p)/graph` over `ℤ_p[ζ_p]` | integral quotient `≅ μ_p` via `(a,b)↦b·ζ_p^{−a}`, rank p | generic fibre: `(ℤ/p×μ_p)_L/graph ≅ μ_{p,L}`, rank p; localisation is flat | Agree |
| Supplier contract sentence (line 1317): what 0B–0C and 0.10 supply | ModularCurves §§0.2, 0.3, 0.10 at head | §0.2: group schemes, Cartier duality, "quotient by a closed finite locally free subgroup is §0.10's" | §0.3 item 3: affine equivalence-relation quotient; §0.10: quotient, exactness, representability for affine G | Each named item is where the contract says |
| `herbrand_ribet` (headline that §4.4 serves) | p = 5; p = 37 | p = 5: only even k = 2, `B_2 = 1/6`, 5 ∤ 1 | `h(ℚ(ζ_5)) = 1`, all components zero; p = 37: `37 ∣ num(B_32)`, component `ω^{1−32} = ω^5` | Both sides agree |

- Source locators checked against the text: 1 in the changed paragraph, Raynaud §2.1, pp.259–260 (raynaud lines 675–691): closure defined by contracting the ideal, torsion free hence flat, a closed subgroup, finite when the ambient scheme is, fppf quotient representable and finite. It supports the paragraph; Raynaud works over a discrete valuation ring and the README's Dedekind form uses the Mathlib lemma it names.
- Seeded sample: none of the fifteen targets lies in the changed or affected text (the change alters no statement; §4.5 uses the local splitting of §4.4, which is unchanged), so none was due in a review of the change.
- Library declarations opened at the pins: Mathlib `IsDedekindDomain.flat_iff_torsion_eq_bot` (`Mathlib/RingTheory/Flat/TorsionFree.lean`); Tau Ceti `CommHopfAlgCat.fppfQuotientSheaf`, `fppfQuotientProjection` (`TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Basic.lean`), `isLocallySurjective_fppfQuotientProjection` (`…/Projection.lean`), `isLimitFppfQuotientKernel` (`…/Exact.lean`), `isPullback_fppfQuotientTorsor` (`…/Torsor.lean`), `isKernelPair_affineCoequalizerπ`, `isColimitFppfYonedaAffineCoequalizerCofork` (`TauCeti/AlgebraicGeometry/Quotient/EquivalenceRelation.lean`): 8, all present.
- Cross-roadmap citations resolved: 4 (ModularCurves §0.10 at this head; Layers 0B, 0C and 7E PD-2 through its table of former labels, 0B → 0.2, 0C → 0.3, 7E → 7.1). The other ModularCurves citations of this README (lines 684, 788, 794, 818) ask Layers 0B–0C for group schemes, Cartier duality and the equivalence-relation quotient, which stay there.
- Record kept: 9 layers at the merge base and 9 at the head, same ids and titles; 0 headings and 0 Lean declarations removed or added.
- Dependency check: `depcheck: 45 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line. ModularCurves is on main and §0.10 arrives in this same pull request.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` exits 0 with 21 `declaration uses sorry` warnings and nothing else; the file is unchanged since the merge base.
- Pull request text: the description's sentence on this roadmap ("citations of ModularCurves Layers 0B–0C add §0.10, where the fppf quotient now is") matches the head. No file outside the pull request's own folders is changed.
- Downstream use: the clause of the Herbrand–Ribet converse that V̄ splits at p, 4 clauses: closure flatness → §4.4 with Mathlib `IsDedekindDomain.flat_iff_torsion_eq_bot`; finite flat quotient → ModularCurves §0.10 (head), representability by §0.3 item 3; model uniqueness → §4.4 (Raynaud 3.3.3); connected–étale sequence → ModularCurves 7E PD-2 (§7.1).

Overlap check: read IntegralIwasawaTheory, ArithmeticKTheory, EulerSystemsCyclotomicMainConjecture; nothing shared with the changed passages. The fppf quotient they cite has one owner, ModularCurves §0.10; schematic closure stays this roadmap's §4.4. No open pull request drops an id this README cites, and none conflicts with this head in this folder (the conflicts of three other open pull requests are in LFunctions and ModularCurves files).

Source independence: changed passages only; 3 passages compared with 1 source (Raynaud §2.1), none shared: the changed words are section citations, and the surrounding paragraph follows the same argument in its own English against a French source. Largest share sharifi, about 46 of roughly 108 locators; no layer added, removed or reordered, so contents not compared.

Research link: the headline Herbrand–Ribet converse is Ribet 1976 (Inventiones 34); its local splitting at p, the §4.4 text touched here, rests on Raynaud 1974 and Tate 1967; Layer 8's inverse-character vanishing serves the Eisenstein-ideal work of Mazur 1977. Rests on the README's summary and references and on raynaud §2.1, read here.

## Not verifiable

- Tate, "p-Divisible Groups", §1.4, pp.159–160, cited in the changed §4.4 paragraph for the finite connected–étale comparison: settled as uncertified, no text in the sources cache.

## Source issues

- none

## For the human reviewers

- none
