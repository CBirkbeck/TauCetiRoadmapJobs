# Review of ModularRepresentationSemisimplification (pull request #7046 at df38987)
**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The roadmap states its results over any field of characteristic `p`, but its description of the simple objects, Green's indecomposability theorem as stated in 0.3, and both semisimplification suppliers need `k` algebraically closed (counterexamples over `𝔽_2` below). `Suggested.lean` states none of the headline theorems, although vertex conjugacy, the Sylow-vertex theorem and the Green correspondence elaborate at the pins. Several inputs of Layers 2–4 (the Verlinde-category facts, Harman's ultraproduct theorem, the restriction functor of 4.1) have no owner. There are three small corrections and three format notes; two questions are left for the human reviewers.

## R01 (P2) — The standing hypothesis "`k` has characteristic `p>0`" is too weak: the roadmap's statements need `k` algebraically closed

An implementer who takes the Summary and Conventions at their word works over an arbitrary field of characteristic `p`, and there three things the text asserts fail.

First, the Conventions say that simple objects of a semisimplification "use the nonzero-dimensional indecomposable representatives supplied by the general semisimplification theorem" (line 36). Take `k = 𝔽_2`, `G = ℤ/3` and `X` the 2-dimensional irreducible module, with `End(X) = 𝔽_4`. Then `dim X = 2 = 0` in `k`, but `Tr(ω · id_X) = ω + ω² = 1 ≠ 0` for a generator `ω` of `𝔽_4`, so `id_X` is not negligible and `X` is a nonzero simple object of `Rep̄_k(G)` of dimension zero. The route of 1.2, which runs over "every simple object represented by a nonzero-dimensional indecomposable", misses it.

Second, 0.3 asks to prove that "induction from a subnormal subgroup of a finite `p`-group sends an indecomposable module to an indecomposable module". Over `𝔽_2` take `P = D_8`, `H = ℤ/2 × ℤ/2 = ⟨x, y⟩` of index 2, and `V` the 4-dimensional `H`-module obtained from the 2-dimensional `𝔽_4`-module `V_ω` (`(x−1)e₁ = e₂`, `(y−1)e₁ = ωe₂`). `V` is indecomposable (`End(V)/rad = 𝔽_4`), and `V ⊗ 𝔽_4 = V_ω ⊕ V_ω²`. The element of `D_8` swapping `x` and `y` sends the parameter `ω` to `ω⁻¹ = ω²`, so `Ind V_ω² ≅ Ind V_ω` and `(Ind_H^P V) ⊗ 𝔽_4 ≅ (Ind V_ω)²`; hence `Ind_H^P V ≅ W ⊕ W` over `𝔽_2` and is decomposable.

Third, the suppliers carry the hypothesis: QuantumGroupsAtRootsOfUnity §9.1 assumes that indecomposables have local endomorphism rings with residue field `k` (false for `X` above), TensorCategorySemisimplificationFunctoriality §4.3 is stated over an algebraically closed field, and Etingof–Ostrik fix an algebraically closed `k` in §2.1 and in Corollary 3.23 (pp. 4 and 15).

The smallest change: add "algebraically closed" to the first sentence of the Summary and to the Conventions. If arbitrary fields are wanted, the Conventions must instead describe the simple objects as the indecomposables with an endomorphism of nonzero trace, and 0.3 must state Green's theorem for absolutely indecomposable modules; either instance above would then serve as a negative-control Check.

## R02 (P2) — `Suggested.lean` states no headline theorem, although the three theorems of Layer 0 are statable at the pins with the definitions the file already makes

The file is the acceptance test, and as it stands it tests nothing: it has three definitions and one proved transport fact. Its docstring says that Green correspondence and the equivalence "are roadmap targets", not that they cannot be stated, and names no missing carrier.

I added the following to a copy of the file (with `import Mathlib.RepresentationTheory.FDRep` and the binary-biproducts module); it elaborates with `sorry` the only warning:

    theorem vertex_conj [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p] (M : FDRep k G)
        (hM : Indecomposable M) : (∃ P, IsVertex M P) ∧
        (∀ P Q, IsVertex M P → IsVertex M Q → ∃ g : G, Q = P.map (MulAut.conj g).toMonoidHom)
        ∧ ∀ P, IsVertex M P → IsPGroup p P := sorry
    theorem sylow_vertex [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p] [IsAlgClosed k]
        (M : FDRep k G) (hM : Indecomposable M) (hd : (Module.finrank k M : k) ≠ 0)
        (P : Subgroup G) (hP : IsVertex M P) : ∃ Q : Sylow p G, (Q : Subgroup G) = P := sorry
    theorem green [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p] [IsAlgClosed k] (P : Sylow p G)
        (X : FDRep k G) (hX : Indecomposable X) (hv : IsVertex X (P : Subgroup G)) :
        ∃ Y R : FDRep k (Subgroup.normalizer (P : Set G)), Indecomposable Y ∧
          IsVertex Y ((P : Subgroup G).subgroupOf _) ∧
          Nonempty ((sylowNormalizerRestriction P).obj X ≅ Y ⊞ R) ∧
          ∀ Z, Indecomposable Z → ∀ i : Z ⟶ R, Nonempty (SplitMono i) →
            ¬ IsVertex Z ((P : Subgroup G).subgroupOf _) := sorry

State 0.2, 0.3 and 0.4 in this or a better form (0.4 with its uniqueness clause). For each later headline (1.2, 2.3, 3.1, 4.1) either state it or say in the module docstring which carrier it lacks at the pins; for 1.1, negligibility of a morphism of `FDRep k G` may be definable directly from `LinearMap.trace`, which would make Proposition 4.1 statable too.

## R03 (P2) — Layers 2–4 rest on results that no target, supplier section or pinned declaration provides

An implementer reaching 2.1 or 4.1 finds a `*Needs:*` line that points at nothing they can open.

- 2.1 needs "the Verlinde-category supplier" (line 164). No roadmap on main or in an open pull request states the facts used: that `Rep̄_k(ℤ/p)` is the category QuantumGroupsAtRootsOfUnity §9.2 calls `Ver_p` (that section defines it through tilting modules of `SL₂`), the decomposition `Ver_p = Ver_p⁺ ⊠ Supervec`, the absence of nontrivial symmetric tensor autoequivalences of `Ver_p` (Etingof–Ostrik cite Ostrik for it; the reference is not in the Sources), and the triviality of tensor automorphisms of the identity of `Ver_p⁺`. A search of all roadmaps for `Ver_p⁺` and `Supervec` finds only this README.
- 2.2 needs "finite group cohomology and supervector spaces": the classification of `L`-actions on `Supervec` by `H²(L, ℤ/2)` is stated nowhere.
- 3.2 needs "the modular-block supplier" for facts about `S_p` (one block of defect one with simple modules `Λ^i V_(p−2)`, defect-zero blocks of dimension zero) that RepresentationTheory/ModularCharactersAndBlocks does not state.
- 4.1 uses Harman's Theorem 1.1(b) and "restriction to `Rep_ℂ(S_n) ⊠ Rep̲^ab(S_0)`". The theorem is neither a target here nor in DeligneInterpolationCategories or DeligneAbelianEnvelopesAndTensorIdeals, and no section constructs that restriction functor (DeligneInterpolationCategories §4.2 restricts from `S_t` to `S_(t−1)` only).

For each: cite the section that provides it by roadmap and `§`, or state it here as a target with its hypotheses and locator (a Layer 2 unit for the `Ver_p` facts and the action classification; a unit of Layer 4 for the ultraproduct realisation and the restriction functor).

## C01 — `IsRelativelyProjective.of_iso` is proved in three lines and asks an implementer for nothing

It follows by composing the split monomorphism with the isomorphism (`simp` closes the one remaining goal). If it is kept as a sanity check that the definition is transport-stable, say so in a docstring; the README already carries the statement in 0.1.

## C02 — The description names #6828 but not the other two pull requests the roadmap depends on

The README cites TensorCategorySemisimplificationFunctoriality §§3.2–3.3 and 4.3 and DeligneInterpolationCategories §4.1, which exist only at the heads of #7028 and #6419. The description speaks of "the open Deligne suppliers" and "the #6828 supplier" only. Add a sentence: "Depends on #7028 (TensorCategorySemisimplificationFunctoriality), #6419 (DeligneInterpolationCategories) and #6828 (DeligneAbelianEnvelopesAndTensorIdeals), which must merge first."

## C03 — 3.1 uses a descended restriction functor to `S_n × S_p` that its `*Needs:*` line does not supply

`S_n × S_p` is not a Sylow normalizer, so 1.1 does not give the descent; it comes from the index criterion, since `[S_(p+n) : S_n × S_p] = C(p+n, n) ≡ 1 (mod p)` for `n < p` (Etingof–Ostrik use their Corollary 3.22 here). Say so in 3.1 and add TensorCategorySemisimplificationFunctoriality §4.3 to its `*Needs:*`.

## N01 — Supplier citations to open roadmaps stand outside the `*Needs:*` lines, with pull-request numbers and process wording

In 1.1, 1.3, 4.1 and the closing section (lines 119–121, 148–150, 258–261, 271–272) the text says "in live PR #7028, which must land before this dependency is discharged" and the like. A reader a year on cannot use this, and the dependency is not on the line where an implementer looks. Write them on the `*Needs:*` lines as `TensorCategorySemisimplificationFunctoriality §4.3`, `TensorCategorySemisimplificationFunctoriality §§3.2–3.3`, `DeligneInterpolationCategories §4.1`, `DeligneAbelianEnvelopesAndTensorIdeals §§0.3 and 4.4`, and drop the numbers.

## N02 — The "Authorship and sources" paragraph (lines 22–24) is process narrative with an e-mail address

Credit belongs in the pull request and the commit; the README is timeless.

## N03 — Names and a suggested Check

`IsVertex` and `sylowNormalizerRestriction` are declared in the Lean file but not named in the README; `TauCeti.indFDRep`, the carrier of 0.1, is not named either (RepresentationTheory/InductionRestriction §0.1 is induction in stages, which 0.2 uses rather than 0.1). `of_iso` has no docstring. A Check that would pin the cocycle of 2.2: for `G = S₃`, `p = 3`, the four nonzero-dimensional indecomposables have dimensions 1, 1, 2, 2 and the invertible objects of `Rep̄_k(S₃)` form `ℤ/4`, generated by the class of `V_2`; a trivial cocycle would give `ℤ/2 × ℤ/2`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: simples = nonzero-dim indecomposables | `k=𝔽_2`, `G=ℤ/3`, 2-dim irreducible | `dim=0` in `k`; `Tr(ω)=ω+ω²=1≠0` | false over non-closed `k` | R01 |
| 0.1 relative projectivity ([EO] Def. 4.4) | `M=0`; `H` Sylow; `H=1` | `0` is `H`-projective for all `H`; `H=1` gives projective modules | matches source and Lean def | none |
| 0.2 vertices ([EO] Prop. 4.5, Def. 4.6) | `M=0`; decomposable `M` | vertex of `0` is trivial group; statement restricted to indecomposables | matches source | R02 (state it) |
| 0.3 Mackey, Green indecomposability ([EO] Prop. 4.7) | `D_8 ⊃ V_4` over `𝔽_2`, `V` of dim 4 | `(Ind V)⊗𝔽_4 ≅ (Ind V_ω)²`, so `Ind V ≅ W⊕W` | indecomposability false over `𝔽_2`; true as in source for closed `k` | R01 |
| 0.4 Green correspondence ([EO] Thm 4.8) | `G=S₃`, `p=2`, `H=1` vs `H=P` | `H=1`: 2 projective indecomposables of `G`, 1 of `N=ℤ/2`; README restricts to `H=P` | README correct; source misstated | source issue |
| 1.1 descent ([EO] Prop. 4.1, Cor. 3.23) | `G=ℤ/p`, `H=1` | `id` of `k[ℤ/p]` negligible (`dim=p=0`), not negligible in `Vec` | negative control true | none |
| 1.2 equivalence ([EO] Thm 4.2) | `G=S₃`, `p=3` (`N=G`); `p=2` (`N=ℤ/2`) | `p=3`: identity; `p=2`: one nonzero-dim indecomposable on each side | consistent | R01, R02 |
| 1.3 `Rep̄_k(G) ≃ Rep̄_k(P)^L` ([EO] Cor. 4.3) | `|L|` | `|L|` divides `[G:P]`, prime to `p` | matches source; suppliers state both steps | none |
| 2.1 Verlinde ([EO] Cor. 4.9) | `p=2`; `p=3` | `Rep̄(ℤ/2)=Vec` (dims 1, 2→0); `Rep̄(ℤ/3)`: 2 simples `=Supervec`, `Ver_3⁺=Vec` | matches source | R03 |
| 2.2 cocycle ([EO] Prop. 4.10) | `p=3`, `L=ℤ/2` | `H²(ℤ/2,ℤ/2)=ℤ/2`; nontrivial class gives `L̃=ℤ/4` | matches source | N03 Check |
| 2.3 ([EO] Cor. 4.11) | `G=S₃`, `p=3` | `Ver_3⁺ ⊠ Rep(ℤ/4,z)`: 4 simples = 4 indecomposables of dims 1,1,2,2 | consistent | none |
| 3.1 ([EO] Prop. 4.12, §4.4) | `p=3,n=2`; `p=2,n=0,1`; index | `N_{S_5}(P)` order `12=2·6`; `S_2,S_3`: `Vec`; `C(p+n,n)≡1`; invertibles `ℤ/2×ℤ/2(p−1)` | matches source | C03 |
| 3.2 ([EO] Prop. 4.13) | `p=3`; `i=0`, `i=p−2` | `(p−1)²=4`; `i=0`: `L_1`; `i=p−2`: `L_1⊗χ^(p−1)`= sign | matches source | R03 |
| 4.1 ([EO] Thm 4.14; [Ha] Thm 1.1(b)) | `k=ℂ`; `t_k=n+p_k` | Harman (b) gives abelian envelope for `t_n,p_n→∞`; README keeps `k=ℂ` | matches sources | R03 |
| Lean `IsRelativelyProjective`, `IsVertex`, `sylowNormalizerRestriction` | elaborated types vs README | binders `[S.FiniteIndex]`, `[Finite G]` present; bodies real | agree with 0.1, 0.2 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | InductionRestriction §0.1 | yes, main | partly | induction in stages; the induction carrier is `TauCeti.indFDRep` (N03); cited as RepresentationTheory/InductionRestriction |
| 0.3 | InductionRestriction §3.1 | yes, main | yes | Mackey biproduct over `K\G/H`, any commutative ring; cited as RepresentationTheory/InductionRestriction |
| 1.1 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes | assumes residue field `k` (R01) |
| 1.1 | TensorCategorySemisimplificationFunctoriality §4.3 | yes, open head | yes | algebraically closed field (R01) |
| 1.3 | TensorGroupActionsAndEquivariantization §1.1b | yes, main | yes | `Rep_fd(E) ≃ Rep_fd(N)^Q`, any field |
| 1.3 | TensorCategorySemisimplificationFunctoriality §§3.2–3.3 | yes, open head | yes | `|L|≠0` in `k` |
| 4.1 | DeligneInterpolationCategories §4.1 | yes, open head | yes | quotient equivalence with `Rep_k(S_n)`, characteristic 0 |
| 4.1 | DeligneAbelianEnvelopesAndTensorIdeals §§0.3, 4.4 | yes, open head | yes | §4.4 identifies the heart with `Rep^ab(S_d)` |

- Source locators checked against the text: 15 in [EO] (Cor. 3.23, Prop. 4.1 – Thm 4.14, arXiv v4 pp. 15–21), 1 in [Ha] (Thm 1.1, p. 4).
- Library declarations opened at the pin: `TauCeti.indFDRep` (`TauCeti/RepresentationTheory/Induction/FiniteDimensional/Basic.lean`), `CategoryTheory.Indecomposable` (`Mathlib/CategoryTheory/Limits/Shapes/BinaryBiproducts.lean`), `TauCeti.MonoidalIdeal`, `TauCeti.MonoidalQuotient`. No relative projectivity, vertex or negligible-morphism declaration at either pin.
- Cross-roadmap citations resolved: 8 (table above). Dependency check output: `depcheck: 43 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with no warning (it contains no `sorry`); the probe of R02 elaborates with three `sorry` warnings. `#check`-level comparison of the four elaborated types with the README: no binder lost.
- Automatic checks: one failed (pull-request numbers in the README, real, N01). No change outside the folder.
- Downstream use: Theorem 1.2 (`Rep̄_k(G) ≃ Rep̄_k(N_G(P))`), 8 clauses: `k` algebraically closed → none (R01); finite `G`, Sylow `P`, normalizer → Mathlib `Sylow`, `Subgroup.normalizer`; `Rep̄` → QuantumGroupsAtRootsOfUnity §9.1; descended functor → 1.1 with TensorCategorySemisimplificationFunctoriality §4.3; simples → QuantumGroupsAtRootsOfUnity §9.1; Sylow vertex → 0.3; correspondent → 0.4; equivalence → 1.2.
- Downstream use: Corollary 2.3 (`Rep̄_k(G) ≃ Ver_p⁺ ⊠ Rep_k(L̃,z)`), 6 clauses: `Rep̄_k(P)^L` → 1.3; `Ver_p` and `Rep̄_k(ℤ/p)` → none (R03); `Ver_p⁺ ⊠ Supervec` and autoequivalence facts → none (R03); actions on `Supervec` → none (R03); class `c̄` → 2.2; `L̃` → 2.3.
- Downstream use: Theorem 4.1 (semisimplification of `Rep̲^ab(S_n)`), 5 clauses: abelian envelope → DeligneAbelianEnvelopesAndTensorIdeals §4.4; ultraproduct realisation → none (R03); restriction functor → none (R03); modular input → 3.1, 3.2; `k=ℂ` → stated.

Overlap check: read TensorCategorySemisimplificationFunctoriality, DeligneAbelianEnvelopesAndTensorIdeals, RepresentationTheory/ModularCharactersAndBlocks; nothing shared (the third list of closest roadmaps is empty; ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras and IsocategoricalFiniteGroups were covered only by the object searches, not read). ModularCharactersAndBlocks disclaims relative projectivity, vertices and Green correspondence in its scope paragraph, and the group-extension equivalence of 1.3 is cited from TensorCategorySemisimplificationFunctoriality §3.3, not restated. Ownership against the other open pull requests was checked by search over their heads.

Source independence: 9 passages compared with 2 sources ([EO] §4 for 0.1, 0.3, 0.4, 1.2, 2.2, 3.1, 3.2, 4.1; [Ha] Thm 1.1), none shared beyond formulas and four-word phrases; largest share EO, 15 of 19 locators; contents compared with EO §4: Layers 0 and 1 invert §§4.2 and 4.1, Layers 2, 3, 4 have the scope of §§4.3, 4.4, 4.5, in the chain the dependency lines force (1.3→2.1, 2.3→3.1, 3.2→4.1). [A] and [G] could not be read.

Research link: The headline targets are Theorem 4.2 and Corollaries 4.3–4.14 of Etingof–Ostrik (2018, published 2021–22), which compute semisimplifications of modular representation categories via Green correspondence (Green 1959; Alperin 1986) and apply them to Deligne's categories through Harman (2016); rests on the README's sources and on EO §§1 and 4 as read.

Scope: mainstream mathematics — headline targets are in Etingof–Ostrik, "On Semisimplification of Tensor Categories", in Representation Theory and Algebraic Geometry, Trends in Mathematics, Springer/Birkhäuser (Crossref DOI 10.1007/978-3-030-82007-7_1, verified); Layer 0 is in Green, Math. Z. 70 (1959) and Alperin, CUP (venues as cited; texts not read). Authors differ from the pull request's author.

## Not verifiable

- [A] Alperin, *Local Representation Theory*, Chapter III (§§8–9): no legal copy; the publisher's page is not open. Its locators were checked only as Etingof–Ostrik relay them (III.8 Lemmas 4 and 7, Theorem 8; §9).
- [G] Green 1959, Theorem 9: paywalled; the attribution was checked only as Etingof–Ostrik give it at Proposition 4.7.
- Whether Alperin's and Green's statements assume `k` algebraically closed: not read (the counterexample of R01 is independent of them).

## Source issues

- **Error** in EO at Theorem 4.8, p. 17: the source says the correspondence holds for every `p`-subgroup `H` of `N_G(P)`, between modules of `G` and of `N_G(P)` with vertex `H`; it should be for `H = P`, or with `N_G(H) ⊂ N_G(P)` (for `G = S₃`, `p = 2`, `H = 1` the two sides have 2 and 1 elements); affects nothing.

## For the human reviewers

- Arrangement: 15 of 19 locators are in §4 of one article, and Layers 2–4 have the scope of its §§4.3–4.5; I judged the order forced by the dependencies and raised no finding. Confirm or not.
- Licence: the description says the source was checked against an extraction of the arXiv source held in a third-party GitHub repository (`litlfred/qou`); its status was not examined. The review read arXiv v4 directly.
