# Review of ReductiveGroups (pull request #2450 at 6487559)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 84 changed lines since `8767275`. It checked the new §3A.8 (homogeneous spaces as orbits in projective space), its route, its five Checks and the new downstream-consumer sentence, and every passage they affect. It also checked the seeded sample of §§1.1, 8.1 and 8.2, the direction of every supplier citation (no cycle, none later in the merge order), the automatic text and form checks, and that `Suggested.lean` elaborates with `sorry` as its only warning. §3A.8 is true as stated and its Checks compute correctly. One finding blocks: §3A.8 assumes G smooth, but its conclusions hold for every affine group scheme of finite type over k. Smoothness is a hypothesis of the route's flatness lemma, not of the theorem, and with this restriction the nonsmooth affine case, which GroupSchemesOverABase §4.1 takes from this roadmap, is planned nowhere. There are six small corrections (two of them about untouched text) and one format note. Nothing is left for a human to decide.

## R01 (P2) — §3A.8 assumes G smooth, but each of its conclusions holds for every affine group scheme of finite type over k; smoothness is needed only by the route's flatness lemma

Why it matters. The README's Conventions make the affine group scheme of finite type, μ_p and α_p included, the default generality, and they add smoothness only where a result needs it. GroupSchemesOverABase §4.1 on main states the representability and quasi-projectivity of G/H for every G of finite type over a field and takes the affine case from this roadmap ("For G affine this is ReductiveGroups Layer 3's quotient"). That roadmap consumes this one, so this roadmap cannot cite it back. As written, a nonsmooth affine G with a non-normal H is covered by no target, although §3A.8 is the natural place for it.

How I know. The only input that needs smoothness is `TauCeti.SchemeAction.flat_toOrbit`, whose instance argument is `[GeometricallyReduced G.hom]` (Orbit/Flat.lean at the pin). The theorem itself needs no such hypothesis. Milne, *Algebraic Groups* (2017), Proposition 7.20, p. 144, shows that for every algebraic group acting on a separated scheme X and every o ∈ X(k), the quotient G/G_o exists and G/G_o → X is an immersion. By Proposition 5.25, p. 105, G → G/H is faithfully flat. So the locally closed scheme-theoretic image of G in ℙ(V), which is the orbit scheme, is G/H, and `toOrbit` is the quotient map. The equivariance and ampleness arguments of §3A.8 then go through unchanged.

A computed instance: k of characteristic p, G = μ_{p²} acting on ℙ¹ by t·[x : y] = [x : ty], and m = (1, 1). The stabilizer is trivial. The orbit map lands in the chart x ≠ 0 and is given by k[s] → k[t]/(t^{p²} − 1), s ↦ t. This map is surjective, so the orbit map is a closed immersion, O = μ_{p²}, and `toOrbit` is an isomorphism, although μ_{p²} is not geometrically reduced.

Smallest change. State §3A.8 for every affine group scheme G of finite type over k. Keep the present route for geometrically reduced G, and add the reduction of Milne Proposition 7.20 for general G:

- over a finite purely inseparable extension k′/k over which (G_k̄)_red is defined, the smooth case gives G′/(H_{k′} ∩ G′);
- Lemma 7.24 (p. 144) passes to G_{k′}/H_{k′};
- Lemma 7.21 (p. 144) descends the quotient to k;
- Proposition 5.25 identifies the result with the orbit scheme.

If you would rather keep §3A.8 for smooth G, a further item stating the general case, with that locator and route, would do instead.

## C01 — §3A.8 states a theorem without a source locator

Every other theorem of Layer 3A carries one, and Layer 7 already cites the same result (Milne, Theorem 7.18, p. 143). Cite Milne, Theorem 4.27, p. 94, for the line whose stabilizer is H, and Proposition 7.17, Theorem 7.18 and Example 7.19, p. 143, for the orbit of that line as the quotient, immersed in ℙ(V). Add Proposition 7.20, p. 144, if R01 is taken up.

## C02 — Two untouched passages place the orbit library over an algebraically closed field, while §3A.8 uses it, correctly, over any field

- The contract *Native orbit geometry* says that "over an algebraically closed field" the directory proves, among others, `TauCeti.SchemeAction.orbitScheme`, `orbitι` and `toOrbit`.
- The Layer 3A introduction (line 1808) says the orbit library is "consumed at its own hypotheses: an algebraically closed field k".

At the pin, Orbit/Scheme.lean and Orbit/Flat.lean declare these objects, `locallyOfFiniteType_toOrbit`, `locallyOfFinitePresentation_toOrbit` and `flat_toOrbit` over any `[Field k]`. That is how §3A.8 uses them. A reader following the contract would conclude that §3A.8 applies them outside their hypotheses. Say in both places that the orbit scheme, its immersion, the projection and its flatness (for geometrically reduced G) hold over every field. §3A.8 also relies on §3A.6's action and `O(1)`-linearization over an arbitrary field. One clause in §3A.6 saying that its construction is made over any field would settle that as well.

## C03 — Three untouched passages describe the planning of quotient representability as it stood before §3A.8

- "How to read the build" (line 1293): "Quotient representability is proved separately with the hypotheses stated at each group-specific application". §3A.8 now proves it for every closed subgroup of a smooth affine group.
- The Layer 3A introduction (line 1816) lists its targets as "§§3A.5–3A.7".
- Layer 7's item on parabolic subgroups (lines 3073–3075) credits the representability of G/P for smooth affine G to "the quotient sheaf of Layer 3", with Milne Theorem 7.18. Layer 3 does not state that representability; §3A.8 does.

Name §3A.8 in these three places, and add it to Layer 7's *Needs:*.

## C04 — The pull request's title and description do not say that the pull request revises ReductiveGroups

The title, "QuasicoherentSheavesOnPrestacks: roadmap", and the description name only the new roadmap's folder ("Roadmap folder `TauCetiRoadmap/QuasicoherentSheavesOnPrestacks` (README, `Suggested.lean`, `metadata.toml`)"). The description also says that the pull request changes no file outside that folder. The head adds §3A.8 to ReductiveGroups, which is on main, together with a downstream-consumer sentence: 84 added lines, nothing removed. A sentence such as the following would make the text right:

> It also revises ReductiveGroups on main, adding §3A.8, homogeneous spaces of smooth affine groups as orbits in the projective space of a representation with a G-linearized ample O(1), which §8.4 consumes, and naming §8.4 among its downstream consumers.

## C05 — Untouched text: §3A.2 and its headline in `Suggested.lean` restate a theorem that the pinned Tau Ceti proves over every field

`TauCeti.SchemeAction.isLocallyClosed_orbit` (GroupAction/LocallyClosed.lean, section `Field`) holds over any field, for G and X locally of finite type with quasi-compact underlying spaces. So the target of §3A.2, "the same statement over every field k", is pinned, and the headline `StructureAcceptance.orbit_locallyClosed` asks an implementer for nothing. A scratch copy closes it with one `exact` of that lemma, with the two compactness instances taken from quasi-compactness over `Spec k`.

The module docstring of `Suggested.lean` likewise lists `isLocallyClosed_orbit` and `orbitScheme` among the results proved "over an algebraically closed field". Following the README's practice for the record: name the declaration in §3A.2 on an *In Tau Ceti:* line, take the restatement out of `Suggested.lean`, and correct the docstring. This belongs in a separate pull request.

## C06 — Untouched text: `TauCeti.UniversalEnvelopingAlgebra.kostantToralSchemePointMulEquiv` is not in the pinned Tau Ceti

It is cited as pinned in the supplier contracts (line 1019) and in §9B (line 4672). The file named, `ToralClosure/Points.lean`, has `kostantToralPointsSubgroup`, `kostantToralRootSubgroupPoints` and `kostantToralWeightTorusPoints`, but no comparison of convolution points with scheme points. Name the declaration that realises it, or state the comparison as a target. This belongs in a separate pull request.

## N01 — The supplier contracts and Layer 3A's Dependencies do not list what §3A.8 consumes

§3A.8's *Needs:* line names, among others, the Chevalley exterior-line theorem, the coset criterion, `flat_toOrbit`, the recognition theorem `CommHopfAlgCat.fppfHomogeneousQuotientIsoPointsSheaf`, `CommHopfAlgCat.representedQuotientModObj`, the line-bundle ampleness lemmas and Mathlib's `AlgebraicGeometry.Scheme.IsQuasiAffine.of_isImmersion`. None of these is in *Exact supplier contracts*. Layer 3A's Dependencies still name only "Layer 3's group-object vocabulary", whereas §3A.8 also uses Layer 3's homogeneous quotient.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3A.8, existence of V, m (Chevalley) | G = GL₂, H = B; G = 𝔾_m, H = μ_p | Pinned theorem: any field, needs a finitely generated ideal (automatic, finite type); stabilizers B and μ_p | holds | none |
| §3A.8 bullet 1: orbit map is `projectiveOrbitMap`, factorization | ℙ(V) = Proj Sym(V*), §3A.6 applied to V* | Dual of dual action: (g·v)(ℓ) = ℓ(ρ(g)v), so g·[m] = [ρ(g)m]; `toOrbit_ι` pinned | holds | none |
| §3A.8 bullet 2: G/H ≅ points of O | smooth G; μ_{p²} in char p | Smooth case: `flat_toOrbit`, LFP, coset fibres; μ_{p²}: closed immersion, toOrbit iso, G/1 ≅ O | holds; also beyond smooth G | R01 |
| §3A.8 bullet 3: equivariance, ample O(1)\|_O | O = 𝔾_m ⊂ ℙ¹; O = ℙ¹ | O(1) on affine 𝔾_m ample; on ℙ¹ ample; quasi-affine preimages, Stacks 01PR, `of_pow` | holds | none |
| §3A.8, closed-field case pinned | k̄, reduced O(G) | Pinned hypotheses: `IsAlgClosed k`, `Algebra.FiniteType`, `IsReduced H` | matches text | none |
| Check GL₂/B | g = [[a, b], [c, d]] | g·e₁ = (a, c) ∈ A·e₁ iff c = 0, then a is a unit; orbit ℙ¹, closed | true | none |
| Check 𝔾_m on k² | t·(1, 1) = (1, t) | Line fixed iff t = 1; orbit {[1 : t]} = ℙ¹ minus [1 : 0], [0 : 1]; open, not closed | true | none |
| Check μ_p | char p, t·(x, y) = (x, tᵖy) | Stabilizer tᵖ = 1; k[t^±] free over k[tᵖ, t^−p] with basis 1, …, t^{p−1}; d(tᵖ) = 0 | true | none |
| Check H = G | V = k trivial, m = 1 | Proj k[x] = Spec k; stabilizer G | true | none |
| Check real quadratic forms | [x² + y²], [x² − y²] over ℝ | Orbit = discriminant ≠ 0 in ℙ²; GL₂(ℝ)·[m] definite only; [x² − y²] real, not hit | true | none |
| Downstream-consumer sentence | QuasicoherentSheavesOnPrestacks §8.4 at head | §8.4 cites §3A.8 for GLₙ/G, equivariant immersion, linearized ample O(1); GLₙ smooth | consistent | none |
| Seeded §1.1 | Jantzen 1985, §2.8 pp. 36–39, §2.10(1)–(2) p. 41 | §2.8 starts p. 36, its remark ends p. 39; §2.10(1) fixed points, (2) universal point, p. 41 | verified | none |
| Seeded §8.1 | Conrad, Definition 5.1.1, p. 136 | p. 136: T ≅ D_S(M), roots in M, root spaces free of rank 1, coroots in M∨ | verified | none |
| Seeded §8.2 | Conrad, Definition 6.1.1, Remark 6.1.2, pp. 186–187 | Both on p. 186; p. 187 opens with isomorphisms of pinned groups | verified | none |
| `StructureAcceptance.orbit_locallyClosed` | one-tactic probe on a scratch copy | One `exact` of pinned `isLocallyClosed_orbit` with compactness from quasi-compactness elaborates | asks nothing | C05 |

- Source locators checked against the text: 12. Jantzen 1985 §§2.8, 2.10 (jantzen-1985 lines 1100–1232); Conrad Definition 5.1.1 (conrad-rgs line 5651), Definition 6.1.1 and Remark 6.1.2 (lines 7725–7751); Milne Theorem 4.27 (milne line 4189), Proposition 5.25 (4571), Propositions 7.11, 7.17, Theorem 7.18, Example 7.19 (6036–6117), Proposition 7.20 and Lemmas 7.21–7.24 (6123–6163).
- Library declarations opened at the pin: 18 Tau Ceti declarations and one file (`exists_finite_subcomodule_exteriorPower_line_stabilizer` Character.lean:98, `fppfHomogeneousQuotient` Homogeneous/Basic.lean:181, `coset_eq_iff_exists_units_matrixCoefficient` LineFibers.lean:81, `projectiveOrbitMap` Basic.lean:113, `projectiveOrbitMap_SpecMap_eq_iff_…` Fibers.lean:55, `orbitScheme`/`orbitι`/`toOrbit` Orbit/Scheme.lean:58–88, `flat_toOrbit` and `locallyOfFinitePresentation_toOrbit` Orbit/Flat.lean:62–80, `fppfHomogeneousQuotientIsoPointsSheaf` Scheme/Basic.lean:291, `representedQuotientModObj` Equivariant.lean:232, `isAmple_twistingSheaf` Ample.lean:87, `isRelativelyAmple_one_iff` RelativelyAmple.lean:184, `eventually_isAmple_mul_pullback_pow` :293, `IsAmple.of_pow` Ample.lean:165, `exists_fppfHomogeneousQuotient_iso_projectiveOrbitPoints` Quotient.lean:267, `isLocallyClosed_orbit` LocallyClosed.lean:215, ToralClosure/Points.lean); Mathlib `IsQuasiAffine.of_isImmersion` QuasiAffine.lean:52.
- Cross-roadmap citations resolved: QuasicoherentSheavesOnPrestacks §8.4 and its contract (head); GroupSchemesOverABase §4.1 (main); NilpotentOrbits (main, a consumer of the pinned closed-field theorem); SchemeAndStackFoundations §1.27 (head; twists, no G/H).
- Overlap check: read GroupSchemesOverABase (main and its open revisions), ClassicalGroupsPartII, NilpotentOrbits, CohomologyOfGroupSchemesAndCurrentAlgebras, ChevalleyGroups. Shared object: representability of G/H. GroupSchemesOverABase §4.1 owns the finite-type case and assigns the affine case to ReductiveGroups, the owner here; NilpotentOrbits only consumes. No other object shared. The ten open pull requests that change this roadmap merge cleanly with this one; none drops an id this README cites.
- Dependency check: `depcheck: 33 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the worker's run passed every check. A run by hand passed every check except outside-folder, which listed only the pull request's two other roadmap folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else. The file is unchanged by the pull request, and the worker's elaborated signatures show no lost binder.
- Downstream use: QuasicoherentSheavesOnPrestacks §8.4's use of §3A.8, 4 clauses: k a field → §3A.8; H ⊂ GLₙ by a closed immersion → Layer 3, pinned `hopfIdealOrderIsoClosedSubgroup`; GLₙ/H quasi-projective → §3A.8 bullet 2; GLₙ-linearized ample O(1) → §3A.8 bullet 3 with §3A.6.

Source independence: changed passages only; 5 passages compared with 2 sources (milne at Theorems 4.27 and 7.18, Proposition 7.17 and its proof, Example 7.19; the Tau Ceti docstring of ProjectiveOrbit/Quotient.lean). None is shared beyond the term "faithfully flat, finitely presented extension". Largest share milne, about 95 of about 135 author-attributed locators by a pattern count; contents not compared, since the change adds, removes or reorders no layer.

Research link: §3A.8 is the homogeneous-space form of Chevalley's theorem (Milne 2017, Theorem 7.18), which QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of BG and [X/G] in characteristic zero (2010, Corollary 3.22). Resting on the README's downstream-consumer sentence and that roadmap's supplier contract.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder, run by hand, listed the two other roadmap folders that this pull request carries as its own (QuasicoherentSheavesOnPrestacks and SchemeAndStackFoundations), which are not changes outside it.

## Source issues

- **Misprint** in conrad-rgs at Remark 6.1.2, p. 186: the source says the expectation "it not true", with the verb missing; it should be "is not true"; affects nothing.
- **Misprint** in milne at Lemma 7.23, p. 144: the conclusion concerns the quotient of G by R, but the lemma's scheme is S; it should be the quotient S/R; affects nothing.

## For the human reviewers

- none
