# Review of ReductiveGroups (pull request #2450 at ca60629)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 233 changed lines since `8767275`. It checked the rewritten §3A.8 (homogeneous spaces of every affine group of finite type as orbits in projective space), its two routes, its six Checks, the new supplier-contract paragraphs, the reworded passages of the scope, of Layers 3A and 7 and of "How to read the build", the seeded sample of §§1.1, 8.1 and 8.2, the direction of every supplier citation and the elaboration of `Suggested.lean`. The previous round's finding is repaired: §3A.8 is now stated for every affine group scheme of finite type, with the reduction of the non-reduced case, and it is true as stated. No finding remains: accepted, with four small corrections (two of them about untouched text) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The reworded passages on the pinned orbit library still place local closedness of orbits, and the closedness and dimension bound of the boundary, over an algebraically closed field only

A reader of the three reworded passages concludes that over a field that is not algebraically closed the library has the orbit scheme but not the local closedness of the orbit, which the orbit scheme is built from. The passages are the scope paragraph (line 159: "The pinned orbit theorems are stated over an algebraically closed field, except the orbit scheme, its immersion and the projection onto it"), the contract *Native orbit geometry* (lines 734–741, which list `TauCeti.SchemeAction.isLocallyClosed_orbit`, `isClosed_orbitBoundary` and `topologicalKrullDim_orbitBoundary_lt` after "Over an algebraically closed field `k`"), and the introduction of Layer 3A (line 1862).

At the pin, GroupAction/LocallyClosed.lean proves these three, with `isOpen_orbitClosure_preimage_orbit` and `topologicalKrullDim_orbitClosure`, in its section over any `[Field k]`, for `G` and `X` locally of finite type with quasi-compact spaces; only `orbit_inter_closedPoints` and the transitivity statements sit in the section with `[IsAlgClosed k]`. Orbit/Scheme.lean defines `orbitScheme` as the locally closed image given by `isLocallyClosed_orbit`, which is how it exists over every field.

Smallest change: move the three names into the "over every field" sentence of the contract, and add "local closedness of the orbit and the closedness and dimension bound of its boundary" to the exceptions named in the other two passages. C03 below is the consequence for §3A.2, which this pull request does not touch.

## C02 — The description states no order with the open pull request "Order sections whose stated needs formed a cycle" (#4172), which rewrites the same lines of Layer 7

This pull request rewrites, in Layer 7, the sentence on the representability of `G/P` (line 3166), the *Needs:* line of the parabolic item and the layer's Dependencies paragraph (line 3324). The other pull request's diff changes the same three places: "as for `G/B` above" becomes "as for `G/B` in §7.1", "the Borel theory above" becomes "§7.1's Borel theory", and the Dependencies paragraph is rewritten. The two heads therefore conflict in the README, and the merge-order paragraph names only the CartesianFibrations pull request. Seven further tree-wide pull requests by the same author are reported to conflict as well; I read the diff of #4172 only.

Add a sentence to the description saying that whichever of the two merges second is rebased on the other, keeping §3A.8's wording of the three passages together with the §7.1 numbering.

## C03 — Untouched text: §3A.2 and its headline in `Suggested.lean` restate a theorem that the pinned Tau Ceti proves over every field

`TauCeti.SchemeAction.isLocallyClosed_orbit` holds over any field (C01), so the target of §3A.2 is pinned and `StructureAcceptance.orbit_locallyClosed` asks an implementer for nothing. On a scratch copy the headline closes with `exact TauCeti.SchemeAction.isLocallyClosed_orbit G x` after the two compactness instances are obtained from quasi-compactness over `Spec k`. Its docstring and the module docstring both call the pinned theorem "the case of an algebraically closed `k`".

Following the README's practice for the record: name the declaration in §3A.2 on an *In Tau Ceti:* line, take the restatement out of `Suggested.lean`, and correct the two docstrings. This belongs in a separate pull request.

## C04 — Untouched text: `TauCeti.UniversalEnvelopingAlgebra.kostantToralSchemePointMulEquiv` is not in the pinned Tau Ceti

The supplier contracts (line 1061) and §9B (line 4765) cite it as pinned; the name occurs nowhere in the library at the pin. Name the declaration that realises the comparison of convolution points with scheme points, or state the comparison as a target. This belongs in a separate pull request.

## N01 — The third input of §3A.8's reduction does not repeat that `k′/k` is finite and purely inseparable

The bullet at line 2325 reads as a statement about any `k′`; Milne's Lemma 7.21 assumes a finite purely inseparable extension, and the bullet relies on the `k′` of the first bullet. Adding "for `k′/k` finite and purely inseparable" makes it readable alone.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3A.8 statement, every affine G of finite type | G = μ_{p²}, H = 1; G = GL₂, H = B; G = 𝔾_m, H = μ_p | Orbit schemes: Spec k[s]/((s−1)^{p²}); ℙ¹; 𝔾_m. Each represents G/H, locally closed | holds | none |
| §3A.8 existence of V, m | pinned Chevalley theorem | Hypotheses: any field, defining ideal finitely generated (automatic in finite type); stabilizer on A-points for all A | matches text | none |
| §3A.8 convention ℙ(V) = Proj Sym(V*) | 3A.6 applied to V* | 3A.6 gives H⁰(P(V*), O(1)) ≅ V, so P(V**) = Proj Sym(V*), lines of V; pinned orbit map lands there | consistent | none |
| Route, geometrically reduced G | fibre theorem and coset criterion at the pin | Both sides: ∃ unit c with h(c_{φ,m}) = c·g(c_{φ,m}) for all φ; fibres are left cosets of H(A) | holds | none |
| Route, ampleness of O(1) on O | O = 𝔾_m ⊂ ℙ¹; O a fat point | O ∩ affine open quasi-compact, quasi-affine; 1·O(n) ample for large n; positive power gives O(1) | holds | none |
| Route, G not geometrically reduced | G = μ_{p²}: G′ = 1, H′ = 1 over k′ = k | G′/H′ = Spec k; nilpotent ideals (t − 1); Q = μ_{p²}; q the identity, flat; O ≅ Q | holds | none |
| Input 1 (smooth G′ over k′) | Milne 1.59, p. 23; Corollary 1.39, p. 18 | Source: (G over perfect closure)_red smooth, defined over a finite subextension | matches | none |
| Input 2 (nilpotent thickening) | Milne Lemma 7.24, p. 144 | Source: G′ ⊂ G, H′ ⊂ H by nilpotent ideals, H′ ⊂ G′; G/H exists if G′/H′ does | matches | none |
| Input 3 (descent along k′/k) | Milne Lemma 7.21, p. 144 | Source assumes K/k finite purely inseparable; bullet uses k′ of input 1 | matches | N01 |
| Identification O ≅ Q | pinned image-uniqueness declaration | Needs quasi-compact f, p surjective and scheme-theoretically dominant, i an immersion; q faithfully flat gives both | applies | none |
| Check μ_{p²} | t·(1, 1) = (1, t) | Stabilizer t = 1; kernel of s ↦ t is (s^{p²} − 1) = ((s − 1)^{p²}); surjective | true | none |
| Check μ_p | t·(1, 1) = (1, tᵖ) | Stabilizer tᵖ = 1; k[t^±] free of rank p over k[t^{±p}]; d(tᵖ) = 0 | true | none |
| Check 𝔾_m, trivial stabilizer | t·(1, 1) = (1, t) | Orbit {[1 : t], t ≠ 0} = ℙ¹ minus two points, open and not closed | true | none |
| Check GL₂/B | g·e₁ = (g₁₁, g₂₁) | In A·e₁ iff g₂₁ = 0; orbit all of ℙ¹ | true | none |
| Check H = G | V = k, m = 1 | Proj k[x] = Spec k; stabilizer G | true | none |
| Check real quadratic forms | m = x² + y², x² − y² | Orbit: discriminant ≠ 0 in ℙ²; GL₂(ℝ)·[m] definite classes only; x² − y² not reached | true | none |
| Reworded orbit-library passages | pinned LocallyClosed.lean, Orbit/Scheme.lean, Orbit/Flat.lean | `orbitScheme`, `toOrbit`, LFP: any field; flat: geometrically reduced G; local closedness and boundary: any field too | partly accurate | C01 |
| Layer 7, G/B and G/P by §3A.8 | G smooth affine, P closed | §3A.8 gives quasi-projective, hence separated; agrees with Milne Theorem 7.18, p. 143 | consistent | none |
| Seeded §1.1 | Jantzen 1985, §2.8 pp. 36–39, §2.10 p. 41 | §2.8 opens on printed p. 36; fixed-point functor of §2.10 on p. 41 | verified | none |
| Seeded §8.1 | Conrad, Definition 5.1.1, p. 136 | p. 136: T ≅ D_S(M), roots from M, root spaces free of rank 1, coroots from M∨ | verified | none |
| Seeded §8.2 | Conrad, Definition 6.1.1, Remark 6.1.2, pp. 186–187 | Both begin on p. 186; the remark runs onto p. 187 | verified | none |
| `StructureAcceptance.orbit_locallyClosed` | one-tactic probe on a scratch copy | One `exact` of the pinned lemma elaborates; the other 12 `sorry` warnings unchanged | asks nothing | C03 |

Earlier findings at this head: R01 (§3A.8 assumed G smooth) repaired, "`G` an affine group scheme of finite type over `k` (Conventions), smooth or not", with the reduction for `G` not geometrically reduced; C01 (no locator) repaired, Milne Theorem 4.27 and Propositions 7.17–7.20 cited; C02 (orbit library placed over a closed field) partly repaired, see C01; C03 (three passages predating §3A.8) repaired; C04 (description silent on this roadmap) repaired, the description now has a paragraph on ReductiveGroups; C05 and C06 (untouched text) not repaired, kept as C03 and C04; N01 (contracts omitted §3A.8's inputs) repaired.

- Source locators checked against the text: 16. Milne Corollary 1.39 (milne line 1134), 1.59 (1314), Proposition 5.25 (4571), Proposition 7.17, Theorem 7.18, Example 7.19 (6096–6117), Proposition 7.20 and Lemmas 7.21–7.24 (6123–6163); Conrad Definition 5.1.1 (conrad-rgs line 5651), Definition 6.1.1 and Remark 6.1.2 (7725–7740); Jantzen §2.8 and §2.10 (jantzen-1985 lines 1100, 1228). Milne Theorem 4.27 was read at the previous head and its citation is unchanged.
- Library declarations opened at the pin: 17 in Tau Ceti (`isLocallyClosed_orbit` and the boundary theorems, `orbitScheme`, `orbitι`, `range_orbitι`, `toOrbit` with its surjectivity and dominance, `locallyOfFinitePresentation_toOrbit`, `flat_toOrbit`, `locallyClosedImageIsoOfFactorization`, `projectiveOrbitMap`, the two matrix-coefficient criteria, the Chevalley theorem, `exists_fppfHomogeneousQuotient_iso_projectiveOrbitPoints`, `fppfHomogeneousQuotientIsoPointsSheaf`, `representedQuotientModObj`, `isAmple_twistingSheaf`, `isRelativelyAmple_one_iff`, `eventually_isAmple_mul_pullback_pow`, `IsAmple.of_pow`) and Mathlib's `IsQuasiAffine.of_isImmersion`.
- Cross-roadmap citations resolved: QuasicoherentSheavesOnPrestacks §8.4 and its contract (this head); GroupSchemesOverABase §4.1 and its ownership paragraph (main); FlagVarieties (main, a consumer of the pinned closed-field theorem).
- Overlap check: read GroupSchemesOverABase, FlagVarieties, ClassicalGroupsPartII, NilpotentOrbits, ChevalleyGroups. Shared object: representability and quasi-projectivity of `G/H`. GroupSchemesOverABase §4.1 owns groups of finite type and takes the affine case from ReductiveGroups, the owner here; FlagVarieties and NilpotentOrbits only consume. Nothing else shared. No id this README cites is dropped by an open pull request, and this pull request drops none; the conflict with #4172 is C02.
- Record: the README at the merge base and at this head have the same 25 layers; no heading, layer or item is removed or retitled, and `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 30 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the pull request's three roadmap folders the diff against main is empty.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else; the elaborated signatures show no lost binder.
- Downstream use: QuasicoherentSheavesOnPrestacks §8.4's use of §3A.8, 4 clauses: k a field → §3A.8; H ⊂ GLₙ by a closed immersion → §3A.8's first sentence with Layer 3; GLₙ/H quasi-projective → §3A.8 second bullet; GLₙ-linearized ample O(1) on it → §3A.8 third bullet with §3A.6.

Source independence: changed passages only; 6 passages compared with 2 sources (milne at 1.59, Propositions 5.25 and 7.20 with its proof, Lemmas 7.21 and 7.24; the Tau Ceti module docstrings of the quotient-recognition and projective-orbit files), none shared beyond forced terms such as "finite purely inseparable extension"; largest share milne, about 100 of about 140 author-attributed locators by a pattern count; contents not compared, since the change adds, removes or reorders no layer.

Research link: §3A.8 is Chevalley's theorem on homogeneous spaces in the form of Milne 2017, Theorem 7.18 and Proposition 7.20, which QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of `[X/G]` in characteristic zero (2010). Resting on the README's downstream-consumer sentence and that roadmap's supplier contract.

## Not verifiable

- The reported conflicts with seven further open pull requests that change this roadmap (other than #4172): their diffs were not read.

## Source issues

- **Misprint** in milne at Lemma 7.23, p. 144: the source says the conclusion concerns the quotient of G by R, though the lemma's scheme is S; it should be the quotient S/R; affects nothing.
- **Misprint** in milne at Lemma 7.24, p. 144: the source says "an algebraic group G′, H, and H′ subgroups", with the conjunction missing; it should be "an algebraic group and G′, H, H′ subgroups"; affects nothing.
- **Misprint** in conrad-rgs at Remark 6.1.2, p. 186: the source says the expectation "it not true", with the verb missing; it should be "is not true"; affects nothing.

## For the human reviewers

- none
