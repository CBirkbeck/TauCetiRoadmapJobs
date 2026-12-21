# Review of LocalFieldsRamificationPartII (pull request #7662 at d4f4a66)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 110 changed lines since `8c9484b`. The new §4.6 (a henselian field of height one is separably closed in its completion, and restriction `G_K̂ → G_K` is an isomorphism) was recomputed with its route, its four Checks and its two Lean statements, and read against Gitin–Koenigsmann–Stock, Proposition 2.34; the statements are true as written, the route's repair of the source's last step is right, and the file elaborates. Accepted with no finding; two small corrections and no format note, none blocking. One question is left for the human reviewers: the only source cited for §4.6 is an arXiv preprint.

## C01 — The first statement of §4.6 is the height-one case of a statement DefectOfValuedFields §4.1 already makes, and neither text says so

A reader who meets both cannot tell that one theorem is meant, and an implementer may prove it twice. DefectOfValuedFields §4.1 on `main` (fourth bullet, line 781 of its README) states, for a henselian valued field of any height, that `K̂` is henselian and `K` is separable-algebraically closed in `K̂`, by the same route (Krasner's lemma with an approximation from `K`); its fifth bullet (line 786) is the equal-splitting-field step that the surjectivity half of §4.6 uses. That roadmap rests on §4.1 here, so it cannot be a supplier of §4.6, and the height-one statement is rightly owned here, since PadicallyClosedFields and GaloisCharacterizationOfPadicallyClosedFields need it below DefectOfValuedFields. For Krasner's lemma the same pair of statements is tied together by a clause in DefectOfValuedFields §4.1 ("In height one this is LocalFieldsRamificationPartII §4.1's …").

The smallest change would be one sentence of the same kind: either under "Left to other roadmaps and the libraries" in the scope section here, saying that separable closedness in the completion for henselian fields of arbitrary height is DefectOfValuedFields §4.1, which builds on §4.1 of this roadmap; or a clause in the fourth bullet of DefectOfValuedFields §4.1 naming §4.6 as its height-one case. Neither may become a `*Needs:*` item of §4.6.

## C02 — Untouched text: `README.md`, §§1.5, 3.5 and the supplier contracts (lines 593, 1035–1067, 1898–1967) still carry three supplier gaps

The pull request did not write them and a repair of this review leaves them alone. The README asks SchemeAndStackFoundations for the two source-side descent statements (EGA IV 17.7.5(iv) and 17.7.7) and ProfiniteCohomology for `H²(G_F, ℤ/p) = 0` in characteristic `p`, as "must provide" contracts. In a separate pull request each would be stated in its supplier as a new section at the end of the layer whose subject it is (SchemeAndStackFoundations Layer 1; ProfiniteCohomology Layer 9) and cited by its id, or stated in this roadmap if the supplier is not the right home.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.6, `K` separably closed in `K̂` | `K` complete; `ℚ` at 7 (not henselian); `x` with no other conjugate; char `p` | complete: `K̂ = K`; `ℚ`: `√2 ∈ ℚ_7∖ℚ`, `3² = 9 ≡ 2`; one conjugate: separable degree 1, `x ∈ K`; char `p`: `s ∉ K`, `s^p ∈ K` | true; henselian hypothesis needed; "separable" needed | none |
| §4.6 route, first half | Krasner over henselian `K` with `y ∈ K`, `|x−y| < min |x−x′|` | `K(x) ⊆ K(y) = K`; norm on `Kᵃ` is the unique extension, so restriction of the spectral norm of `K̂ᵃ` | sound; uses §4.1 as stated | none |
| §4.6, `E ↦ E·K̂` bijective, `Gal(E·K̂/K̂) ≅ Gal(E/K)` | `E = K`; non-Galois `M = E(z) ⊆ E·K̂ ∩ Kˢ` | `E∩K̂ = K`; minimal polynomial of a primitive element of `M` over `K̂` has coefficients separable over `K`, so `[M·K̂:K̂] = [M:K]`, `M = E` | true; `E = E·K̂ ∩ Kˢ` holds | none |
| §4.6 route, surjectivity | `n = 1`; `n ≥ 2` with tolerance `ε`, `kras(f) < ε ≤ ε_{f,g}` | `n = 1`: `F = K̂`; `n ≥ 2`: `v(β−α) ≥ ε > kras(f)`, `K̂(α) ⊆ K̂(β)`, `deg β ≤ n` so equal; `g` irreducible over `K̂`, roots in `F` | sound; splitting field of `g` is Galois with `E·K̂ = F` | none |
| §4.6, `G_K̂ → G_K` isomorphism of profinite groups | imperfect `K` (Mathlib's group is `Aut(Kᵃ/K)`); `ℚ` at 7 | `Aut(K̂ᵃ/K̂) ≅ Gal(K̂ˢ/K̂) ≅ Gal(Kˢ/K) ≅ Aut(Kᵃ/K)`; `ℚ`: infinitely many index-2 open subgroups against 3 | true; continuous bijection of compact Hausdorff groups | none |
| Check: `ℚ_7` has three quadratic extensions | `ℚ_7^×/(ℚ_7^×)²` | order 4 (`p` odd), so 3 nontrivial classes | true | none |
| Check: `H_p` | `H_p` countable, `ℚ_p` uncountable | `ℚ_p/H_p` transcendental; `H_p` henselian, completion `ℚ_p` | true | none |
| Check: char `p`, `K` = separable closure of `𝔽_p(t, s^p)` in `𝔽_p((t))` | Hensel root `a` of monic `h` with simple residual root | `h′(a) ≠ 0`, so `a` separable over `K`, hence over `𝔽_p(t,s^p)`, `a ∈ K`; `[𝔽_p(t,s):𝔽_p(t,s^p)] = p` purely inseparable | true: `K` henselian, `K̂ = 𝔽_p((t))`, `s ∉ K` | none |
| `mem_range_algebraMap_completion_of_isSeparable` | one-tactic probe (`simp`, `simp_all`, `exact?`); binders against README | goal left open as `∃ y, algebraMap y = x`; binders: nontrivial ultrametric norm, henselian valuation subring, `IsSeparable K x` | not padding; same generality as §4.6 and as `isKrasner_of_henselianLocalRing` | none |
| `nonempty_absoluteGaloisGroup_completion_equiv` | probe (`infer_instance`, `simp`, `exact?`); direction of the equivalence | not closed; `G_K̂ ≃ₜ* G_K`, the direction of restriction; docstring refers the map to the README | not padding; statable headline stated | none |
| §4.1 (text gains a forward pointer only) | diff of the section | statement, hypotheses, locators identical; one clause "and §4.6 uses …" added to the lead sentence | unchanged; `editorial` is right | none |
| Layer 4 Examples, added sentence | `G_{ℚ_p} → G_ℚ` | injective, not surjective (three against infinitely many quadratic characters) | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | no other roadmap (its `*Needs:*` is §4.1 and Mathlib) | — | — | PadicallyClosedFields Layer 7 and GaloisCharacterizationOfPadicallyClosedFields Layer 5 are named as consumers, in prose outside the `*Needs:*` line |

- Source locators checked against the text: 3 (gks26 Lemma 2.33, p. 18; Proposition 2.34, pp. 18–19; the proof's last step, p. 19), at gks26 lines 634–671; of the seeded sample only §4.6 falls in the change.
- Library declarations opened at the pin: `IsKrasner.of_completeSpace` (`Mathlib/Analysis/Normed/Field/Krasner.lean`), `AlgEquiv.restrictNormalHom` (`Mathlib/FieldTheory/Normal/Defs.lean`), `spectralNorm` (`Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean`), the `NormedField` instance of the completion (`Mathlib/Analysis/Normed/Module/Completion.lean`), `Field.absoluteGaloisGroup` (`Mathlib/FieldTheory/AbsoluteGaloisGroup.lean`); no comparison of `G_K` with `G_K̂` in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 0 supplier citations in the change; the consumer mentions resolve at this head (PadicallyClosedFields lines 485, 497; GaloisCharacterizationOfPadicallyClosedFields lines 691, 708).
- Dependency check: `depcheck: 69 roadmaps, 252 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c9484b1fba1`. No file changed outside the three roadmap folders and the fingerprint record.
- Elaboration of `Suggested.lean`: `sorry` warnings only (11); the two new declarations' elaborated types keep every binder; no `set_option`, no sorried data.
- Record at the merge base: 7 layers, none removed or retitled; one heading added (§4.6), none removed. Fingerprints: Layer 4 `strengthened` (gains §4.6), §§4.1–4.5 and n1 `editorial` (pointer and layer text only): each read at both ends and right.
- Downstream use: `G_K̂ ≅ G_K` for `K` henselian of height one, 4 clauses: height-one henselian field → `NontriviallyNormedField`, `IsUltrametricDist`, `HenselianLocalRing` of `NormedField.valuation.valuationSubring` (as §4.1); completion → Mathlib `UniformSpace.Completion`; absolute Galois group → Mathlib `Field.absoluteGaloisGroup`; restriction isomorphism → §4.6, `ContinuousMulEquiv`.
- Filed text: none found.

Overlap check: read DefectOfValuedFields, RamificationOfCompleteDiscretelyValuedFields, GaloisCharacterizationOfPadicallyClosedFields, PadicallyClosedFields; separable closedness in the completion: height one owned here (§4.6), arbitrary height by DefectOfValuedFields §4.1 (C01); `G_K ≅ G_K̂`: owned here, the other two cite it at this head; the other open pull request changing this roadmap (the higher local class field theory one) merges cleanly with this head.

Source independence: changed passages only; 6 passages compared with 1 source (gks26: statement, both halves of the route, two docstrings, the source note), none shared; largest share of the change's locators gks26, 3 of 3; contents not compared (no layer added, removed or reordered).

Research link: §4.6 is the completion step in the Galois characterisation of `p`-adically closed fields (Efrat and Koenigsmann 1995, as retold by Gitin–Koenigsmann–Stock 2026, read); the roadmap itself develops Temkin's (2017) and Kuhlmann–Pank–Roquette's (1986) ramification theory of general valued fields, per the README's summary.

Scope: mainstream mathematics — the change adds one classical statement of valuation theory, needed by two roadmaps on main; its cited source gks26 is an arXiv preprint (2602.08095v2, read, unrefereed), counted together with the refereed sources the README already cites for Krasner's lemma and continuity of roots; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- That the two halves of §4.6 are Warner, *Topological Fields* (1989), Theorems 32.19 and 32.20, as DefectOfValuedFields §4.1 cites them: that book was not opened.

## Source issues

- **Gap** in gks26 at Proposition 2.34, proof, p. 19: the source says the finite Galois extension `F = K̂(β)` of the completion corresponds to `K(β)`; it should be the splitting field of `g` over `K`, since `K(β)/K` need not be Galois; affects the proof.

## For the human reviewers

- Licence/scope: the only source cited for §4.6 is the arXiv preprint 2602.08095v2 (Gitin–Koenigsmann–Stock, 2026), not a refereed publication; the statement is classical. `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, References, entry gks26.
