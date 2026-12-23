# Review of TensorCategorySemisimplificationFunctoriality (pull request #7028 at 377428b)
**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both in the new section 4.4. It plans again the category of finite-dimensional modules over a Hopf algebra with its tensor, dual and pivotal structures, which QuantumGroups §8.5 owns and the pinned Tau Ceti has, and says that neither does (the previous review said the same, wrongly); and its claim that restriction to a Hopf subalgebra preserves the pivotal structures fails when the pivot is not in the subalgebra. All six findings of the previous review are repaired. There are five small corrections and one format note; one question of arrangement is left to the human reviewers.

## R01 (P2) — 4.4 plans again the representation category of a Hopf algebra with its pivotal structure, which QuantumGroups §8.5 owns and Tau Ceti has, and says that no roadmap and no library has it.

An implementer of 4.4 would build a second carrier beside the library's, and the dimension formula of 4.4 is the opposite of the library's. The section says "No roadmap on main states these facts, and the pinned libraries do not have them" (4.4, lines 375–376). The previous review said this too, in its R06; that was wrong, and this section was written to answer it.

At the pin, `TauCeti/Algebra/Category/FiniteHopfModuleCat/` has `TauCeti.FiniteHopfModuleCat k H` for a Hopf algebra over a field, its monoidal `k`-linear structure, `rigidCategory` (bijective antipode), `pivotalCategory` for a group-like unit `g` with `S²(a) = g a g⁻¹`, the trace and dimension formulas `leftDim_eq_smul`, `rightDim_eq_smul`, `sphericalCategory_iff`, and, for cocommutative `H`, `trivialSphericalCategory` with the ordinary dimension. QuantumGroups §8.5, on main, states all of this ("For any Hopf algebra H over a field k, the finite Hopf-module category …"). There `leftDim M = tr_M(g⁻¹)` and `rightDim M = tr_M(g)`; 4.4 has "`dim^L X=Tr_X(g)` and `dim^R X=Tr_X(g⁻¹)`", the convention of [EO] Remark 2.9(1). On the one-dimensional module of `U_q(sl₂)` with `K = 2`, `g = K⁻¹` (a Check of QuantumGroups §8.5), the library's `leftDim` is `2` and 4.4's formula gives `1/2`. Every other statement of this roadmap uses the library's `leftDim`.

Cite QuantumGroups §8.5 with the Tau Ceti names for the carrier, the tensor product, the duals, the pivotal structure of a group-like `g` and its traces, written in the library's convention, and delete the quoted sentence. Keep as 4.4's own what neither has: that the category is a finite tensor category, sphericity for involutive `H` that is not cocommutative (one step from `sphericalCategory_iff` at `g = 1`), the restriction functor to a Hopf subalgebra and its right adjoint. The contracts' sentence "It has no Hopf representation carrier; §4.4 here owns `Rep(H)` with its pivotal structure" and the module docstring's reasons for 4.3 and 4.4 ("the representation category of a finite-dimensional Hopf algebra", "finite tensor categories of Hopf modules with their pivotal structure") change with it: what the pins lack is the restriction functor, coinduction and finiteness.

## R02 (P2) — Restriction to a Hopf subalgebra preserves the pivotal structure of a group-like `g` only when `g` lies in the subalgebra.

4.4 asks, for a general group-like `g` with `gxg⁻¹=S²(x)` and any Hopf subalgebra `K≤H`, to "prove that restriction `Rep(H)⥤Rep(K)` is an exact monoidal functor preserving these pivotal structures" (lines 373–375). No structure on `Rep(K)` is named, and for `g ∉ K` none works. Take `H = ℂ[C₂]` with generator `u`, `g = u` (group-like, `S² = id = Ad(u)`) and `K = ℂ·1`: the sign module has dimension `tr(u) = −1` in `Rep(H)`, and its restriction has dimension `1` in `Rep(K) = Vec`, whose only pivot is `1`. A pivotal functor preserves dimensions, so restriction is not pivotal.

Add the hypothesis: `g ∈ K`, with `Rep(K)` given the pivotal structure of the same `g` (which then satisfies `gxg⁻¹=S²(x)` on `K`). The use in 4.3, involutive `H` with `g = 1`, is covered.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1, 1.1, 2.1, 2.2, 3.1, 3.2, 4.2, 4.5 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes | negligible ideal, quotient, simples; nilpotent-trace vanishing is its hypothesis, now supplied by 4.5 |
| 1.3 | QuantumGroupsAtRootsOfUnity §10.5 | yes, main | yes | `Rep(SL₂)` in characteristic zero |
| 1.1, 1.2 | TannakianCategories §§1.2, 2.2 | yes, main | yes | points from the fibre functor; Deligne's theorem |
| 1.1 | NonsymmetricTannakaReconstruction §§1.1, 2.1–2.3 | yes, main | yes | coend, bialgebra, antipode |
| 2.3 | NonsymmetricTannakaReconstruction §§0.1–0.2, 1.1–1.2, 2.1–2.4 | yes, main | yes | comodules, reconstruction, duals |
| 4.3 | NonsymmetricTannakaReconstruction §1.3 | yes, main | yes | finite case |
| 1.3 | NilpotentOrbits §2.1 | yes, main | yes | Jacobson–Morozov in the group, over `ℂ` |
| Conventions | ArtinAlgebras §0.6 | yes, main (nested under RepresentationTheory) | yes | `jacobsonRadicalIdeal` |
| 2.1 | ArtinAlgebras §§0.2–0.3, 0.6 | yes, main (nested under RepresentationTheory) | yes | Krull–Schmidt, uniqueness, the radical with its matrix description |
| 2.2 | ArtinAlgebras §§0.2–0.3 | yes, main (nested under RepresentationTheory) | yes | Krull–Schmidt, uniqueness |
| 3.1, 3.2 | TensorGroupActionsAndEquivariantization §§1.1–1.2 | yes, main | §1.1 yes; §1.2 adapted, as 3.2 says | stabilizer cocycles |
| 3.3 | TensorGroupActionsAndEquivariantization §1.1b | yes, main | yes | finite normal extensions |
| 3.2 | CohomologyOfGroups Layer 6 | yes, main | yes | factor sets |
| 3.2 | InductionRestriction Layer 7 | yes, main (nested under RepresentationTheory) | yes | projective representations |
| 4.1, 4.2, 4.3 | FiniteTensorAndExactModuleCategories §§0.3, 0.5 | yes, main | yes | adjoints; over an algebraically closed field |
| 4.4 | FiniteTensorAndExactModuleCategories §§0.1, 0.3 | yes, main | yes, over an algebraically closed field | 4.4 says "over a field" (C03); carrier owned by QuantumGroups §8.5, not cited (R01) |
| 4.5 | FiniteTensorAndExactModuleCategories §0.1 | yes, main | not used by the statement | C02 |

## C01 — The deduction in 4.5 needs the functor to be injective on `End(𝟙)`.

"a category admitting a pivotal monoidal functor to such a category satisfies the nilpotent-trace hypothesis" (lines 387–389): from `F(Tr(h)) = Tr(F(h)) = 0` one gets `Tr(h) = 0` only if `F` is injective on `End(𝟙)`. As written the zero category is a target for every `C`, and the Karoubian Deligne category `Rep(S_t)` in characteristic `p` with `t ∉ 𝔽_p` fails the hypothesis ([EO], footnote to §2.3). Say "`k`-linear, with `End(𝟙_C) = k` and nonzero target", which holds in every use made of it.

## C02 — 1.1 and 2.3 use the nilpotent-trace hypothesis of 2.1 without listing 4.5, and 4.5 lists a section it does not use.

2.1 assumes vanishing of the left trace on nilpotent endomorphisms; 1.1 applies it to `Rep_k(G)` and 2.3 to `Corep(H)`, and 4.5 is the section that supplies it (it names `Rep_k(G)` itself). Add 4.5 to the needs of 1.1 and 2.3. The kernel-filtration argument of 4.5 uses nothing of FiniteTensorAndExactModuleCategories §0.1 (the progenerator model), so an implementer of 4.5 need not wait for it.

## C03 — 4.4 says "over a field `k`", but a finite tensor category is defined by its supplier only over an algebraically closed field.

FiniteTensorAndExactModuleCategories works over an algebraically closed field throughout. Say which clauses of 4.4 hold over any field (the pivotal structure, restriction, its adjoint) and state "is a finite tensor category" over an algebraically closed one.

## C04 — The module docstring lists 4.5 among the statements whose carriers the pins lack; it can be stated.

"abelian rigid pivotal categories with exact tensor product" are available: this elaborated in a probe file against the pins, `sorry` the only warning.

```lean
theorem probe {C : Type*} [Category C] [Abelian C] [MonoidalCategory C]
    [MonoidalPreadditive C] [RigidCategory C] [PivotalCategory C] {X : C}
    (f : X ⟶ X) (h : IsNilpotent (End.of f)) : leftTrace f = 0 := by
  sorry
```

Either state it, or drop 4.5 from that list (it is an input, not a headline).

## C05 — The description says "a new fourteen-section roadmap"; the README has sixteen numbered sections.

4.4 and 4.5 were added after that sentence was written. "sixteen-section" is right.

## N01 — Three `*Needs:*` paragraphs carry sentences that are not prerequisites.

3.1 and 3.3 open the paragraph mid-sentence after a remark, 4.3 lists "the Nichols–Zoeller freeness target of this section" among its own needs, and most end with a "Source:" sentence. A line of prerequisites only, with the source on a line of its own, reads unambiguously.

## Earlier findings

- R01 (binders lost): repaired. Both theorems now take `(k : Type*) [Field k] [IsAlgClosed k] [Linear k C] [MonoidalLinear k C] [IsIdempotentComplete C] [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]` in their own signatures; the elaborated types show them.
- R02 (additivity): repaired. "an additive (`k`-linear) monoidal functor `S*:C̄⥤C`"; `sectionAdditive : section_.Additive`.
- R03 (universal in 2.3): repaired. "the factorization is unique in the form of §1.2 … The factorizing map itself is not unique".
- R04 (field): repaired. 1.1: "an algebraically closed field `k` of characteristic zero"; 2.3: "over an algebraically closed field `k`".
- R05 (radical planned again): repaired. "it is the morphism ideal `TauCeti.jacobsonRadicalIdeal` of RepresentationTheory/ArtinAlgebras §0.6"; 2.1 "owns only the comparison `N(C)=rad(C)`".
- R06 (unowned inputs of Layer 4): repaired as raised, by 4.4 and 4.5; its statement that the libraries lack the Hopf representation category was wrong (R01 above).
- C01–C08, C10, N01: repaired. C09: partly (C05 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 descent | `F = 𝟭`; `G ≅ F` | identity preserved; `G(f) = α⁻¹F(f)α ∈ J` | sound; proved in the file | none |
| 0.2 splitting | `X ↦ X⊗X`; semisimple `C` | monoidal, `(A⊕B)^{⊗2} ≠ A^{⊗2}⊕B^{⊗2}`; `S* = S⁻¹` | additivity now in the definition | none |
| 1.1 Tannakian splitting | `G_a`; `ℤ/p`, `p ≥ 5`; `Rep_ℚ(ℤ/3)` | `U ⊂ SL₂`; `Ver_p` has `2cos(π/p) ∉ ℤ`; `End = ℚ(ζ₃)` excluded | matches [EO] 3.1 | C02 |
| 1.2 reductive envelope | `G = G_a`, `L = SL₂` | factorizations `id`, `Ad(u)`, conjugate by centralizer | matches [EO] 3.2–3.8, [AK] Thm 3, 4 | none |
| 1.3 `G_a` adapter | `u = exp(e)` | `J_n ↦ V_{n−1}`; `C(u) = C(e)` | matches Example 3.5, Prop. 3.6 | none |
| 2.1 radical criterion | `Rep_k(ℤ/2)`, char 2; `End(𝟙)=k` | regular rep has dimension 0, `N ≠ rad`; [AK] 13.2.1 bimodule condition holds | matches [EO] 3.10, [AK] Thm 2(b) | none |
| 2.2 closure criterion | `Rep_k(ℤ/3)`; route both ways | `J₂⊗J₂ = J₁⊕J₃`, (1) fails; `X⊗Y ≅ S*(S(T_good)) ≅ T_good` with additive `S*` | sound | none |
| 2.3 Hopf envelope | `H = O(G_a)`, `H' = O(SL₂)` | two factorizations of `s`; induced functor `S∘Φ` unique | uniqueness now up to conjugacy | C02 |
| 3.1 descent of the action | spherical-preserving action | `Tr(γ(f)∘g) = Tr(f∘γ⁻¹(g))` | sound | none |
| 3.2 equivalence | `Vec_k`, trivial `ℤ/p` | trace on `k[ℤ/p]` of `Σa_g g` is `p·a_e = 0`; `Tr(E₁₁) = 1` | Check true | none |
| 3.3 extension corollary | `N = 1`; `C₂ ⊂ C₄`, char ≠ 2 | `Rep(L)` both sides; four characters both sides | matches Lemma 3.14, Cor. 3.16 | none |
| 4.1 index | `Vec_{ℤ/2}`, two structures | `d = 1`; odd line `1` against `−1` | sound | none |
| 4.2 trace scaling | same, char ≠ 2 and char 2 | `Tr(I(id_g)) = 1`, `d·Tr(id_g) = −1`; equal in char 2 | Check now says char ≠ 2 | none |
| 4.3 Hopf restriction | `K = k`; `K = H`; `ℤ/p ≤ ℤ/p²`, char `p` | `d = dim H`; `d = 1`; `d = p = 0`, excluded | matches Cor. 3.23 | R01 |
| 4.4 `Rep(H)` | `ℂ[C₂]`, `g = u`, `K = ℂ`; `U_q(sl₂)`, `K = 2` | sign module: `−1` against `1`; library `leftDim = 2`, 4.4's formula `1/2` | restriction claim false for `g ∉ K`; carrier in the library | R01, R02, C03 |
| 4.5 nilpotent traces | kernel filtration; zero target; `Rep(S_t)`, `t ∉ 𝔽_p` | graded pieces carry the zero map; `Tr(1−σ) = t^p − t ≠ 0` | first claim sound; deduction needs injectivity on `End(𝟙)` | C01, C04 |
| `nonempty_indecomposablePreservingSplitting_of_nonzero` | elaborated type | `k`, `IsAlgClosed`, Hom-finite, `finrank End(𝟙) = 1` present | equals 2.1 | none |
| `tensorClosure_iff_…` | elaborated type; `Rep_k(ℤ/3)` | same binders; both sides false | equals 2.2 | none |
| `free_of_isHopfSubalgebra` | `K = k`; `K = H` | free of rank `dim H`; rank 1 | left freeness of 4.3 | none |

- Source locators checked against the text: 27 into [EO] arXiv v4 (§§2.1–2.3, Remark 2.9, Theorem 3.1 to Corollary 3.23), 5 into [AK] (Théorèmes 2, 3, 4 of the introduction, 12.1.1, 13.2.1), 1 into [EGNO] (Proposition 4.7.5); all found.
- Library declarations opened at the pin: `TauCeti.FiniteHopfModuleCat` with `rigidCategory`, `pivotalCategory`, `leftDim_eq_smul`, `rightDim_eq_smul`, `sphericalCategory_iff`, `trivialSphericalCategory` (`TauCeti/Algebra/Category/FiniteHopfModuleCat/`); `jacobsonRadicalIdeal`, `mem_jacobsonRadical_iff_not_isIso`, `mem_jacobsonRadical_iff_forall_not_isIso` (`TauCeti/CategoryTheory/Preadditive/Radical/Basic.lean`); `CategoryTheory.Functor.kerIdeal`, `MorphismIdeal.quotientFunctor_map_eq_zero_iff` (`…/Preadditive/MorphismIdeal/Basic.lean`); `CategoryTheory.Quotient.liftMonoidal` (`TauCeti/CategoryTheory/Quotient/Monoidal.lean`); `leftTrace`, `leftDim`, `rightDim` (`…/Monoidal/Pivotal/Trace.lean`); `SphericalCategory`; `Subalgebra.IsHopfSubalgebra`.
- Cross-roadmap citations resolved: 15 rows (table under R02), every section found on main; QuantumGroups §8.5 read for R01.
- Dependency check: `depcheck: 103 roadmaps, 448 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. The worker's automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (three declarations). Elaborated types of all ten declarations compared with 0.1, 0.2, 2.1, 2.2, 4.3: they agree. One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact Module.Free.of_divisionRing _ _`) closes no `sorry`.
- Changes outside the folder: none. Filed text: none found.
- Downstream use: restriction functor of 4.3 (consumed by the open ModularRepresentationSemisimplification), 7 clauses: Hopf subalgebra → `Subalgebra.IsHopfSubalgebra`; `Rep(H)`, `Rep(K)` with pivot `1` → QuantumGroups §8.5 and `TauCeti.FiniteHopfModuleCat` (4.4 restates it, R01); finite, restriction, adjoint → 4.4; freeness of rank `d` → 4.3; coinduction scales by `d` → 4.3; negligible preserved → 4.2 with 4.5; descended functor → 0.1.
- Downstream use: `overline(Rep_k(G)) ≃ overline(Rep_k(N))^L` of 3.3, 4 clauses: `Rep_k(G) ≃ Rep_k(N)^L` → TensorGroupActionsAndEquivariantization §1.1b; action descends → 3.1; comparison an equivalence for `|L| ≠ 0` → 3.2 with 4.5; passage to quotients → 0.1.

Overlap check: read ModularRepresentationSemisimplification, ExactSequencesOfTensorCategories, EquivariantizationFiberFunctors (open); searched the other listed roadmaps for the Nichols–Zoeller theorem, reductive envelopes and dimension-scaling adjoints: nothing shared with them. Shared with a roadmap on main: the finite-dimensional module category of a Hopf algebra with its pivotal structure, owner QuantumGroups §8.5 (R01).

Source independence: 20 passages compared with 3 sources (EO, AK, EGNO), none shared beyond formulas, definitions and hypothesis lists; largest share EO, 25 of 36 locators; contents compared with EO §3: Layers 1–2 ↔ §3.1, Layer 3 ↔ §3.2, Layer 4 ↔ §3.3, in the source's order but not one to one (Layer 0, 4.4 and 4.5 are the roadmap's own; §3.1 is split in two). NZ not read.

Research link: The targets are §3 of Etingof–Ostrik (2022), which that paper uses for its theorem on semisimplifications of modular representation categories (its §4); Layers 1–2 are the splitting and reductive-envelope theorems of André–Kahn (2002). Rests on the sources read; the open ModularRepresentationSemisimplification roadmap consumes §§3.2–3.3 and 4.3.

Scope: mainstream mathematics — tensor categories. Etingof–Ostrik, in Representation Theory and Algebraic Geometry, Trends in Mathematics, Springer/Birkhäuser 2022, pp. 3–35 (Crossref record of the chapter's DOI); André–Kahn, Rend. Sem. Mat. Univ. Padova 108 (2002); Nichols–Zoeller, Amer. J. Math. 111 (1989), by its DOI. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [NZ]: no legal copy found (the DOI resolves to a paywalled page); the freeness statement of 4.3 and the pages 381–385 were not checked against the text.
- [EGNO] §§6.1–6.3 (cited in the references for finite tensor categories and surjective functors): not opened; §4.15 and Proposition 4.7.5 were.

## Source issues

- **Misprint** in EO at Remark 3.9(1), p. 11: the source says the exterior power of degree n−1 of the image of the vector representation of GL(n|1) vanishes; it should be degree n, since that image is even of dimension n−1; affects nothing.
- **Gap** in EO at Corollary 3.11, proof of (ii) ⇒ (i), p. 12: the source applies the splitting to an isomorphism in the quotient and recovers the original objects; it should first show the splitting is additive and returns each nonzero-dimensional indecomposable; affects the proof.
- **Gap** in EO at Proposition 3.15, proof, pp. 13–14: the source describes equivariant simple objects by an irreducible representation of the stabilizer; it should be an irreducible projective representation for the stabilizer's cocycle; affects the proof.
- **Error** in EO at Proposition 3.12, p. 12: the source says a map from a cosemisimple Hopf algebra factors uniquely through the envelope; it should be unique up to the conjugacy of Theorem 3.3, as O(G_a) and SL(2) show; affects a stated result.

## For the human reviewers

- Arrangement: every numbered section of Layers 1–3 and 4.1–4.3 is a result of [EO] §3, and Layers 1–2, 3, 4 follow its §§3.1, 3.2, 3.3 in order; not one to one, so not raised as a finding. The description says the roadmap follows that section.
