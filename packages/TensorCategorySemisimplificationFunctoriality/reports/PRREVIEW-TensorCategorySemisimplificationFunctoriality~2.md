# Review of TensorCategorySemisimplificationFunctoriality (pull request #7028 at 94073ee)
**Verdict:** needs changes

**Summary.** Changes are needed: six findings. The two `sorry` theorems of `Suggested.lean` lose their field and Hom-finiteness hypotheses and are false as elaborated; the definition of a splitting omits additivity, which the reverse implication of 2.2 uses; "universal" in 2.3 fails for `H = O(G_a)`; 1.1, 1.2 and 2.3 are stated over fields where the cited semisimplification theorem does not apply; 2.1 plans again the categorical radical that ArtinAlgebras §0.6 and Tau Ceti have; and two inputs of Layer 4 are attributed to sections that do not state them. Seven of the nine earlier findings are repaired, two partly. There are ten small corrections and one format note; one question of arrangement is left to the human reviewers.

## R01 (P1) — The two `sorry` theorems of `Suggested.lean` do not carry the field `k` or Hom-finiteness, and are false as elaborated.

The acceptance test for 2.1 and 2.2 is a statement about every idempotent-complete pivotal preadditive category, which no source proves and which fails. `nonempty_indecomposablePreservingSplitting_of_nonzero` and `tensorClosure_iff_nonempty_indecomposablePreservingSplitting` never mention `k`, so the `variable (k) [Field k] [IsAlgClosed k] [Linear k C] [MonoidalLinear k C] [∀ X Y, FiniteDimensional k (X ⟶ Y)]` line (line 121) is not included; the goal state of each, printed in a scratch copy, shows only `[IsIdempotentComplete C]` after the pivotal instances.

Counterexample. Let `char k = 3`, `A` the ring of locally constant functions from the Cantor set to `k`, and `C` the category of `A[ℤ/3]`-modules that are finitely generated projective over `A` (locally constant families of objects of `Rep_k(ℤ/3)`), with its symmetric rigid structure; `End(𝟙) = A`. Every nonzero object splits along a partition of its support into two clopen sets, so `C` has no indecomposable object: `hdim`, `hzero` and the left side of the equivalence hold vacuously; traces of nilpotents vanish pointwise. A section `σ` would give `T = ev_x ∘ σ ∘ const : sVec ⥤ Rep_k(ℤ/3)` monoidal with `S(T(L)) ≅ L` for the odd line `L`; but `T(L) ⊗ T(L) ≅ 𝟙` forces `T(L)` one-dimensional, hence trivial, and `S(𝟙) ≇ L`. So the first theorem is false and the second has a true left side and a false right side.

Write the binders in each theorem's own signature (an explicit `(k : Type*)` with its instance arguments), or put `include k in` with the instances before each, and compare `#check @…` with 2.1 afterwards.

## R02 (P2) — A splitting is not required to be additive, and the reverse implication of 2.2 uses additivity of `S*`.

0.2 and the Conventions ask for "a monoidal functor `S*`", and `MonoidalSplitting` has no `Additive` field, while 0.1 asks `F` additive. The route of 2.2 says "Applying the section and its representative-preservation witnesses gives `X⊗Y≅T_good`" (line 179): that needs `S*(⊕ Z̄_i) ≅ ⊕ S*(Z̄_i)`. Without additivity one gets less. `E = S*(0)` satisfies `E ⊗ S*(𝟙̄⊕𝟙̄) ≅ E`, and `S*(𝟙̄⊕𝟙̄) ≅ 𝟙⊕𝟙⊕(zero-dimensional)`, so counting summands gives `E = 0` and `S*` preserves zero maps; hence `⊕ S*(Z̄_i)` is a direct summand of `S*(⊕ Z̄_i)` with complement `R`, `S(R) = 0`. The route then yields `X⊗Y ≅ T_good ⊕ R`, and Krull–Schmidt gives only `R ≅ T_bad`: no contradiction. Monoidal functors that are not additive exist (`X ↦ X⊗X` on a symmetric category), so the hypothesis is not automatic.

Add "additive (`k`-linear)" to the definition in the Conventions and 0.2, and a field `sectionAdditive : section_.Additive` to `MonoidalSplitting`. The sections of [AK] 12.1.1 and 13.2.1 are `K`-linear functors, so 2.1 and the forward implication are unchanged.

## R03 (P2) — 2.3 calls the surjection `H̄→H` universal, but factorizations through it are not unique.

2.3 asks for "a surjection `H̄→H` universal among maps from cosemisimple Hopf algebras" (lines 193–194), and "universal" claims unique factorization. Take `H = O(G_a)` over `ℂ`: the antipode is involutive and comodule dimensions are positive integers, so the hypotheses hold, and by 1.3 `H̄ = O(SL₂)` with `s` restriction to the upper unipotent subgroup `U`. For `H' = O(SL₂)` and the map `s`, both the identity and `Ad(u)*`, `u = (1 1; 0 1)`, factor it, since `Ad(u)` fixes `U` pointwise and is not the identity of `SL₂`. This agrees with 1.2, which states uniqueness only "up to conjugation by elements centralizing the image of `G`".

State existence of the factorization, and uniqueness in the form of 1.2: the induced tensor functor `Corep(H') ⥤ Corep(H̄)` is determined up to monoidal isomorphism (it is `S` composed with the functor induced by `H'→H`), and `(H̄, s)` up to the corresponding conjugacy.

## R04 (P2) — 1.1, 1.2 and 2.3 do not fix an algebraically closed field, but the semisimplification they use is supplied only when indecomposables have residue field `k`.

1.1 is stated "over a characteristic-zero field" (lines 78–79), 1.2 inherits it, and 2.3 names no field. Their `*Needs:*` cite QuantumGroupsAtRootsOfUnity §9.1, respectively 2.1, whose hypothesis is "indecomposables have local endomorphism rings with residue field `k`". For `Rep_ℚ(ℤ/3)` the two-dimensional irreducible representation has endomorphism ring `ℚ(ζ₃)`, so the hypothesis fails and neither the negligible ideal nor the description of the simple objects is supplied. [EO] works over an algebraically closed field throughout (§2.2, standing hypothesis). Say "algebraically closed of characteristic zero" in 1.1 (1.2 then inherits it) and "over an algebraically closed field `k`" in 2.3; or state here the semisimplification over a general field with its own hypotheses.

## R05 (P2) — 2.1 plans the categorical radical and its componentwise criterion, which ArtinAlgebras §0.6 and the pinned Tau Ceti already have.

The `*Needs:*` paragraph of 2.1 says "Construct the categorical radical here from the Jacobson radical of `End(X⊕Y)` and prove its componentwise criterion on indecomposables" (lines 158–160), and the contracts say "§2.1 here owns the categorical-radical comparison". ArtinAlgebras §0.6, on main, is "The radical as a morphism ideal": it records `TauCeti.jacobsonRadical`, `TauCeti.jacobsonRadicalIdeal` and the matrix description on decompositions into objects with local endomorphism rings (`TauCeti.mem_jacobsonRadical_iff_not_isIso`); all three are in `TauCeti/CategoryTheory/Preadditive/Radical/Basic.lean` at the pin, with `mem_jacobsonRadical_iff_forall_not_isIso` for finite biproducts. Two roadmaps would own one object.

Replace the two sentences by a citation, `ArtinAlgebras §§0.2–0.3 and 0.6`, with the Tau Ceti names, and keep as 2.1's own only the comparison `N(C) = rad(C)` (Lemma 2.2 of [EO] against the matrix description). That sentence is also a statement inside a `*Needs:*` paragraph, which should hold prerequisites only.

## R06 (P2) — Two inputs of Layer 4 are attributed to sections that do not state them, and have no owner.

An implementer of 4.2 and 4.3 is sent to suppliers that do not hold what is used.

- 4.3 and the contracts: "FiniteTensorAndExactModuleCategories §§0.1, 0.3, 0.5 supply finite Hopf representation carriers" (lines 347–348). That roadmap does not mention Hopf algebras; its §0.1 is the progenerator model `C ≃ End(P)-mod`. That `Rep(H)`, for a finite-dimensional involutive Hopf algebra, is a finite spherical tensor category with the ordinary dimensions, and that restriction to a Hopf subalgebra is an exact monoidal functor, is stated by no roadmap on main or in an open pull request, and is not in the pinned libraries.
- 4.2: "QuantumGroupsAtRootsOfUnity §9.1 (trace vanishing for nilpotents)", and the contracts' "nilpotent-trace input". In §9.1 the vanishing of `leftTrace` on nilpotent endomorphisms is an assumption, not a conclusion. Lemma 3.21 needs it for `I(h₀)` in a finite tensor category, where it follows from additivity of the trace on exact sequences ([EO] Remark 2.9(2)); the same fact is needed before §9.1 can be applied to `Rep(H)`, `Rep_k(G)` or `C^L` at all.

State both here as targets (a section at the end of Layer 4 for the representation category of a finite-dimensional Hopf algebra and its pivotal structure; a section for the vanishing of traces of nilpotents in an abelian rigid pivotal category with exact tensor product), and cite them from 3.2, 4.2 and 4.3.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1, 1.1, 2.1, 2.2, 3.1, 3.2 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes, when residue fields are `k` | not for 1.1 over a general field (R04) |
| 4.2 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | no | nilpotent-trace vanishing is its hypothesis (R06) |
| 1.3 | QuantumGroupsAtRootsOfUnity §10.5 | yes, main | yes | simple objects of `Rep(SL₂)` in characteristic zero |
| 1.1, 1.2 | TannakianCategories §§1.2, 2.2 | yes, main | yes | points from the fibre functor; `C ≃ Rep(Aut^⊗ ω)` |
| 1.1 | NonsymmetricTannakaReconstruction §§1.1, 2.1–2.3 | yes, main | yes | coend, bialgebra, antipode |
| 2.3 | NonsymmetricTannakaReconstruction §§0.1–0.2, 1.1–1.2, 2.1–2.4 | yes, main | yes | comodule category, duals, reconstruction; pivotal structure is 2.3's own |
| 4.3 | NonsymmetricTannakaReconstruction §1.3 | yes, main | yes | finite case `C ≃ End(ω)-mod` |
| 1.3 | NilpotentOrbits §2.1 | yes, main | yes | over `ℂ`, connected `G`, conjugacy under `C_G(e)°`; 1.3 now says so |
| 2.1, 2.2 | ArtinAlgebras §§0.2–0.3 | yes, main | yes | Krull–Schmidt and uniqueness; §0.6 not cited (R05) |
| 3.1, 3.2 | TensorGroupActionsAndEquivariantization §§1.1–1.2 | yes, main | §1.1 yes; §1.2 for fusion `C` only | 3.2 says it adapts §1.2 and owns the rest |
| 3.3 | TensorGroupActionsAndEquivariantization §1.1b | yes, main | yes | `Rep_fd(E) ≃ Rep_fd(N)^Q`, any field, `E` finite |
| 3.2 | CohomologyOfGroups Layer 6 | yes, main | yes (§6.1 cochains, factor sets) | whole layer cited, as the supplier of §1.2 does |
| 3.2 | InductionRestriction Layer 7 | yes, main | yes | projective representations, twisted group algebra |
| 4.1, 4.2 | FiniteTensorAndExactModuleCategories §§0.3, 0.5 | yes, main | yes | adjoints; surjective functors and their right adjoints |
| 4.3 | FiniteTensorAndExactModuleCategories §0.1 | yes, main | no | no Hopf representation carrier there (R06) |

## C01 — 2.1 should assume `End(𝟙) = k`, as its source does.

The section is obtained from [AK] 13.2.1, which assumes that the `End(𝟙)`-bimodules `A(A,B)` are commutative (Théorème 2(b) of the introduction says `End(𝟙) = K`). 2.1 and the Lean statements allow any pivotal category; in a multi-fusion category such as 2×2 matrices of vector spaces the left and right actions of `End(𝟙) = k²` on `Hom(E₁₂, E₁₂)` differ. I have no instance where the conclusion fails, so this is not raised as a finding; add the hypothesis to 2.1 and, when the binders of R01 are restored, to the two theorems.

## C02 — The descent of 0.1 is a corollary of pinned declarations, and the file proves it.

`nonempty_monoidalQuotientDescent` is proved in ten lines from the lift of an additive functor through a morphism ideal (`TauCeti.MorphismIdeal.lift`, `kerIdeal`, `quotientFunctor_map_eq_zero_iff`) and the monoidal structure of the lift (`CategoryTheory.Quotient.liftMonoidal`), so as a target it asks an implementer for little. Name these in the `*Needs:*` of 0.1 and say that the construction is their corollary; the uniqueness statement and stability under monoidal isomorphism remain 0.1's own.

## C03 — The module docstring says 4.3 lacks a Hopf-subalgebra carrier; the pin has one, and Nichols–Zoeller freeness is statable.

`Subalgebra.IsHopfSubalgebra` is in `TauCeti/Algebra/HopfAlgebra/Subalgebra.lean`. This elaborated in a scratch file, `sorry` the only warning:

```lean
example {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H] [FiniteDimensional k H]
    (K : Subalgebra k H) (hK : K.IsHopfSubalgebra) : Module.Free K H := sorry
```

4.3 calls the freeness theorem "a target owned here"; it could be stated in the file, and the docstring's reason for 4.3 reduced to the missing representation category and coinduction.

## C04 — The Check of 4.2 needs `char k ≠ 2`.

"The odd line has dimensions `1` and `−1`" (line 297) separates the two structures only when `1 ≠ −1`; in characteristic 2 the sign twist is trivial and `F = I = Id` is dimension-scaling. Add "over a field of characteristic not 2".

## C05 — 1.1 does not list 2.1, the only target that produces a monoidal section.

The splitting of 1.1 is the monoidal Wedderburn section ([AK] 13.2.1) applied to `Rep_k(G)`, where `N = rad` because dimensions are positive integers; that theorem is 2.1 here. The `*Needs:*` of 1.1 (lines 89–91) omits it, and the closing paragraph calls "0.2 → 1.1 → 1.2 and 2.1 → 2.3" independent. Add 2.1 to the needs of 1.1, or say that 1.1 proves the symmetric case on its own.

## C06 — The locator of 3.1 points before Lemma 3.14; the sentence is after it.

"[EO] §3.2 before Lemma 3.14" (line 220): the remark that an action descends to the semisimplification stands between Lemma 3.14 and Proposition 3.15 (p. 13). Write "[EO] §3.2, between Lemma 3.14 and Proposition 3.15".

## C07 — The contracts list omits three suppliers that the needs lines cite.

"Exact prerequisite contracts" has no entry for CohomologyOfGroups Layer 6 and InductionRestriction Layer 7 (3.2), and gives NonsymmetricTannakaReconstruction "§§0.1–0.2, 1.1–1.2, 2.1–2.4" without the §1.3 that 4.3 cites. Add them, each with what is assumed.

## C08 — 2.3 should say that neither the left nor the right dimension of an indecomposable comodule vanishes.

"no nonzero zero-dimensional indecomposable comodules" (line 192) does not say which dimension. Condition (2) of [EO] Theorem 2.6 can fail for comodules over an infinite-dimensional Hopf algebra (Remark 2.9(1): `dim_L X = 0`, `dim_R X = −3/4` for `U_q(b)` at `q² = −2`), so 2.1 applies only when both are nonzero, or when (2) is assumed separately.

## C09 — The description says "Repair the fourteen-section … roadmap" and that the splitting statements carry "their concrete hypotheses".

The pull request adds a new roadmap folder (three files, none on main), which the description does not say; "Add a fourteen-section roadmap …" would be right. "The nonzero-indecomposable splitting and closure criterion are explicitly stated with their concrete hypotheses" does not hold at this head (R01).

## C10 — `metadata.toml` lacks `core = true`.

The roadmap is in algebra (tensor categories); its neighbours on main with topic `math.QA` (FiniteTensorAndExactModuleCategories, TensorGroupActionsAndEquivariantization, QuantumGroupsAtRootsOfUnity) carry the key. Add the line after the topic.

## N01 — The module docstring speaks of "the repaired closure criterion" and of "scheduled proofs".

Both describe the history of the text; "the closure criterion (2.2)" suffices.

## Earlier findings

- R01 (supplier `TannakaReconstruction`): repaired. 1.1 now needs "TannakianCategories §§1.2, 2.2; NonsymmetricTannakaReconstruction §§1.1, 2.1–2.3"; both exist on main.
- R02 (comparison functor without `|L| ≠ 0`): repaired. 3.1: "Construction of the comparison functor … is in §3.2 under `|L|≠0` in `k`"; the `ℤ/p` instance is a Check of 3.2.
- R03 (dimension-scaling missing): repaired. 4.1: "If `d≠0` and `I` is dimension-scaling, deduce"; 4.2: "explicitly assume `d≠0` and that `I` is dimension-scaling".
- R04 (variance in 2.3): repaired. "induces `Corep(H̄)⥤Corep(H)` by corestriction … this covariant functor is the splitting".
- R05 (composite reversed): repaired. "`S* ⋙ S ≅ 𝟭 C̄`".
- R06 (reverse implication of 2.2): repaired as raised ("`S*(S(X))≅X` for every indecomposable `X` with `leftDim X≠0`"); the same step still needs additivity (R02 above).
- R07 (3.3 duplicated a supplier): repaired. "consume the coherent `L`-action … from TensorGroupActionsAndEquivariantization §1.1b".
- R08 (no headline in `Suggested.lean`): partly. 0.1, 2.1 and 2.2 are stated and the docstring names the others; 2.1 and 2.2 lose their hypotheses (R01 above).
- R09 (prerequisites in prose): partly. Nichols–Zoeller is a target of 4.3 and every supplier has a section; two attributions do not hold (R06 above) and the radical is planned again (R05 above).
- C01, C02, C03, C04, C06, N01, N02: repaired. C05: partly (C09 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, splitting | types of the composites; non-additive `S*` | `S*⋙S : C̄⥤C̄`; `S*(A⊕B) ≅ S*A ⊕ S*B ⊕ R`, `S(R)=0` | orientation right; additivity missing | R02 |
| 0.1 descent | `F = 𝟭`; `I = ⊥`, `J = ⊤` | identity preserved; quotient by `⊤` trivial, lift exists | sound; proved in the file from pinned lift | C02 |
| 0.2 splitting | semisimple `C`; `Rep_k(ℤ/3)`, char 3 | `S* = S⁻¹`; odd line of `sVec` has no invertible lift, only `𝟙` | definition separates cases | R02 |
| 1.1 Tannakian splitting | `G_a` char 0; `ℤ/p`, `p ≥ 5`; `Rep_ℚ(ℤ/3)` | restriction along `U ⊂ SL₂`; `Ver_p` non-integer FPdim; `End = ℚ(ζ₃)` | matches [EO] 3.1; field hypothesis missing | R04, C05 |
| 1.2 reductive envelope | `G` reductive; `G = G_a`, `L = SL₂` | `Ḡ = G`; factorizations `id` and `Ad(u)`, conjugate by centralizer | matches [EO] 3.2, 3.3, 3.7, 3.8 | R04 |
| 1.3 `G_a` adapter | char 0; `u = exp(e)` | `J_n ↦ V_{n−1}`; `C_G(u) = C_G(e)` | matches Example 3.5, Prop. 3.6 over `ℂ` | none |
| 2.1 radical criterion | `Rep_k(ℤ/2)` char 2; 2×2 matrices of `Vec` | regular rep has dimension 0, `N ≠ rad`; `End(𝟙)=k²` acts differently left and right | matches [EO] 3.10; [AK] 13.2.1 hypothesis unstated | R05, C01 |
| 2.2 closure criterion | `Rep_k(ℤ/3)`; route without additivity | `J₂⊗J₂ = J₁⊕J₃`, (1) fails, no section; `X⊗Y ≅ T_good ⊕ R` | forward sound; reverse needs additive `S*` | R02 |
| 2.3 Hopf envelope | `H = O(G_a)`, `H' = O(SL₂)` | two factorizations of `s`: `id`, `Ad(u)*` | existence holds, uniqueness fails | R03, R04, C08 |
| 3.1 descent of the action | trivial action; spherical-preserving action | `Tr(γ(f)∘g) = Tr(f∘γ⁻¹(g))`, so negligible preserved | sound | C06 |
| 3.2 equivalence | `Vec_k`, `L = ℤ/p` trivial action | trace on `kL` of `Σa_g g` is `p·a_e = 0`; `Tr(E₁₁) = 1` on `k^p` | Check true; hypothesis `|L| ≠ 0` present | R06 |
| 3.3 extension corollary | `N = 1`; `C₂ ⊂ C₄`, char ≠ 2 | `Rep(L)` both sides; four characters both sides | matches Lemma 3.14, Cor. 3.16 | none |
| 4.1 index, projection formula | `Vec_{ℤ/2}`, two spherical structures | `d = 1`; odd line `1` against `−1`, not dimension-scaling | hypothesis now stated | none |
| 4.2 trace scaling | same; char 2 | `Tr(I(id_g)) = 1`, `d·Tr(id_g) = −1`; equal in char 2 | sound; Check needs char ≠ 2 | C04, R06 |
| 4.3 Hopf restriction | `K = k`; `K = H`; `ℤ/p ≤ ℤ/p²` char `p` | `d = dim H`; `d = 1`; `d = p = 0`, excluded | matches Cor. 3.23; carrier for `Rep(H)` unowned | R06, C03 |
| `nonempty_indecomposablePreservingSplitting_of_nonzero` | goal state; Cantor family of `Rep_k(ℤ/3)` | no `k`, no `FiniteDimensional`; no indecomposables, no section | false as elaborated | R01 |
| `tensorClosure_iff_…` | same | left side vacuous, right side false | false as elaborated | R01 |
| `MonoidalSplitting`, `IndecomposablePreservingSplitting` | fields | monoidal structure and `IsMonoidal` present; no `Additive` | weaker than needed for 2.2 | R02 |

- Source locators checked against the text: 26 into [EO] arXiv v4 (§§2.1–2.3, Theorem 3.1 to Corollary 3.23; all found, one misplaced, C06); 5 into [AK] (Théorèmes 1–3 of the introduction, 12.1.1, 13.2.1, Définition 2.4.1).
- Library declarations opened at the pin: `TauCeti.jacobsonRadical`, `jacobsonRadicalIdeal`, `mem_jacobsonRadical_iff_not_isIso` (`TauCeti/CategoryTheory/Preadditive/Radical/Basic.lean`); `MorphismIdeal.kerIdeal` (`…/Preadditive/MorphismIdeal/Basic.lean`); `MonoidalQuotient` (`…/Monoidal/Envelope/Quotient/Basic.lean`); `leftTrace`, `leftDim`, `leftTrace_comm` (`…/Monoidal/Pivotal/Trace.lean`); `Subalgebra.IsHopfSubalgebra` (`TauCeti/Algebra/HopfAlgebra/Subalgebra.lean`); Mathlib `CategoryTheory.Indecomposable`.
- Cross-roadmap citations resolved: 15 (table under R06), all sections found on main.
- Dependency check: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (two declarations). Elaborated types of the nine declarations compared with 0.1, 0.2, 2.1, 2.2: the two theorems of R01 differ. One-tactic probe (`simp`, `rfl`, `infer_instance`) closes neither `sorry`.
- Changes outside the folder: none.
- Downstream use: restriction functor of 4.3 (used by the open ModularRepresentationSemisimplification §1.1), 7 clauses: Hopf subalgebra → `Subalgebra.IsHopfSubalgebra`; `Rep(H)`, `Rep(K)` finite spherical → no provider (R06); restriction surjective → 4.3 with FiniteTensorAndExactModuleCategories §0.5; freeness of rank `d` → 4.3; coinduction scales by `d` → 4.3 with §0.3 there; negligible preserved → 4.2 (nilpotent-trace input unowned, R06); descended functor and square → 0.1.
- Downstream use: `overline(Rep_k(G)) ≃ overline(Rep_k(N))^L` of 3.3 (used by ModularRepresentationSemisimplification), 4 clauses: `Rep_k(G) ≃ Rep_k(N)^L` → TensorGroupActionsAndEquivariantization §1.1b; action descends → 3.1; comparison an equivalence for `|L| ≠ 0`, `k` algebraically closed → 3.2; passage to quotients along an equivalence → 0.1.

Overlap check: read ModularRepresentationSemisimplification, ExactSequencesOfTensorCategories, EquivariantizationFiberFunctors, FusionArithmeticAndLifting (open), ConcreteFusionCategories, GenericQuantumGroupTensorCategories, TensorFibreFunctorsAndReconstruction (main); nothing shared with them (the first consumes §§3.2–3.3 and 4.3 and restates nothing). Shared with a supplier: the categorical radical, owner ArtinAlgebras §0.6 (R05).

Source independence: 16 passages compared with 2 sources (EO, AK), none shared beyond formulas, definitions and hypothesis lists; largest share EO, 28 of 37 locators; contents compared with EO §3: Layers 1–2 ↔ §3.1, Layer 3 ↔ §3.2, Layer 4 ↔ §3.3, in the source's order but not one to one (Layer 0 is the roadmap's own, §3.1 is split in two). NZ and EGNO not read.

Research link: The targets are §3 of Etingof–Ostrik (2022), which that paper uses for its normalizer theorem on modular representations (its §4); Layers 1–2 are the splitting and reductive-envelope theorems of André–Kahn (2002). Rests on the sources read; the open ModularRepresentationSemisimplification roadmap consumes §§3.2–3.3 and 4.3.

Scope: mainstream mathematics — tensor categories. Etingof–Ostrik, in Representation Theory and Algebraic Geometry, Trends in Mathematics, Springer/Birkhäuser 2022, pp. 3–35 (Crossref record of the chapter's DOI); André–Kahn, Rend. Sem. Mat. Univ. Padova 108 (2002); Nichols–Zoeller, Amer. J. Math. 111 (1989), by its DOI. No cited author is the pull request's author.

## Not verifiable

- [NZ]: no legal copy found (the DOI resolves to a paywalled page); the freeness statement of 4.3 and the pages 381–385 were not checked against the text.
- [EGNO] §§4.15 and 6.1–6.3: cited in the references only; not opened.
- [AK] Théorème 4 of the introduction (cited by 1.2): Théorèmes 1–3 were read; the statement of the fourth was not reached in this round.

## Source issues

- **Misprint** in EO at Remark 3.9(1), p. 11: the source says the exterior power of degree n−1 of the image of the vector representation of GL(n|1) vanishes; it should be degree n, since the k-th exterior power has dimension C(n−1, k); affects nothing.
- **Gap** in EO at Corollary 3.11, proof of (ii) ⇒ (i), p. 12: the source applies the splitting to an isomorphism in the quotient and recovers the original objects; it should first show the splitting returns each nonzero-dimensional indecomposable and is additive; affects the proof.
- **Gap** in EO at Proposition 3.15, proof, pp. 13–14: the source describes equivariant simple objects by an irreducible representation of the stabilizer; it should be an irreducible projective representation for the stabilizer's cocycle; affects the proof.
- **Error** in EO at Proposition 3.12, p. 12: the source says a map from a cosemisimple Hopf algebra factors uniquely through the envelope; it should be unique up to the conjugacy of Theorem 3.3, as the case of O(G_a) and SL(2) shows; affects a stated result.

## For the human reviewers

- Arrangement: every numbered section of Layers 1–4 is a result of [EO] §3, and Layers 1–2, 3, 4 follow its §§3.1, 3.2, 3.3 in order; not one to one, so not raised as a finding.
