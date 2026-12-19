# Review of ModularRepresentationSemisimplification (pull request #7046 at 2c34eba)
**Verdict:** needs changes

**Summary.** Changes are needed: two findings. The statements of Layers 2–4 are written with `Supervec`, the Deligne product `⊠`, the parity categories `Rep_k(L̃,z)` and `Rep_ℂ(GL(1)×SL(2),(−1,−1))` and a class in `H²(L,ℤ/2)`, and no `*Needs:*` line cites a section that provides any of them; for the product in 4.1 no roadmap provides it at all. One sentence of 3.1 is false for `p = 2, 3`. The three findings of the previous review are repaired (the second and third in part, as recorded below). There are five small corrections and three format notes, none blocking; two questions are left for the human reviewers.

## R01 (P2) — The carriers in which Corollary 2.3, Proposition 3.1 and Theorem 4.1 are stated have no cited provider, and the product in 4.1 has none anywhere

An implementer who reaches 2.1 cannot write `Ver_p ≃ Ver_p⁺ ⊠ Supervec`: the Summary says that "supergroup ... roadmaps supply their general frameworks", but the `*Needs:*` lines of 2.1, 2.2, 2.3, 3.1 and 4.1 cite only QuantumGroupsAtRootsOfUnity §§9.1–9.2, the two Deligne roadmaps, TensorCategorySemisimplificationFunctoriality and this roadmap's own units; 2.2 says "finite group cohomology" in words. Written out clause by clause, the three statements need:

- `⊠` of semisimple tensor categories (2.1, 2.3, 3.1, 4.1). PivotalSpherical §6.4 states it for finite semisimple categories with split simples and FiniteTensorAndExactModuleCategories §0.4 for finite tensor categories; either covers Layers 2–3. Neither covers `Rep_ℂ(S_n) ⊠ Rep_ℂ(GL(1)×SL(2),(−1,−1))` in 4.1, whose second factor has infinitely many simple classes, and a search of the roadmaps on main and at the open heads found no product for such categories.
- `Supervec` with its symmetric structure in characteristic `p > 2`, and the categories `Rep_k(L̃,z)` and `Rep_ℂ(G,ε)` of representations on which a central element acts by parity (2.1–2.3, 3.1, 4.1). TannakianCategories §4.4 introduces `Rep(G, ε)` in its characteristic-zero statement and names super vector spaces; nothing is cited.
- `H²(L, ℤ/2)`, the central extension `L̃` attached to a class, and pullback along `L → ℤ/(p−1)` (2.2, 2.3). Mathlib has `groupCohomology.H2`; CohomologyOfGroups works with the class of a factor set.

Cite, on each `*Needs:*` line, the section that provides each carrier (with the hypothesis under which it does: finite, split, characteristic), and state as a target here whatever no section states: at least the product of 4.1, and `Supervec` and `Rep_k(L̃,z)` over a field of odd characteristic if TannakianCategories §4.4 does not give them at that generality.

## R02 (P2) — In 3.1, "This subgroup is not a Sylow normalizer" is false for `p = 2` and `p = 3`

The sentence is offered as the reason that 1.1 does not apply to `S_n × S_p ⊂ S_(p+n)` (line 262). The Sylow normalizer is `S_n × (ℤ/(p−1) ⋉ ℤ/p)`, as the same unit computes, and `ℤ/(p−1) ⋉ ℤ/p` has order `p(p−1)`, which equals `p!` exactly for `p = 2, 3`: `ℤ/1 ⋉ ℤ/2 = S_2` and `ℤ/2 ⋉ ℤ/3 = S_3`. For `p = 3`, `n = 2` both subgroups of `S_5` have order 12. So for `p ≤ 3` the subgroup is the Sylow normalizer and 1.1 does apply; for `p ≥ 5` it is strictly larger and the index criterion is needed. Write "For `p ≥ 5` this subgroup is strictly larger than the Sylow normalizer"; the rest of the argument stands for every `p`.

## C01 — The module docstring leaves open whether the later headlines can be stated; 1.1 can, and the others lack carriers that the pins do not have

The docstring says of 1.1 that the trace definition "may be available at the pins; its declaration path and elaboration remain to be audited", and of all the later headlines that they are "missing from this acceptance file, not claims that the pinned libraries cannot state them". A reader cannot tell a missing carrier from an omitted statement. I added this to a copy of the file (with `import Mathlib.LinearAlgebra.Trace`); it elaborates, `sorry` the only warning:

    def IsNegligible {X Y : FDRep k G} (f : X ⟶ Y) : Prop :=
      ∀ g : Y ⟶ X, LinearMap.trace k X (g.hom.hom.hom ∘ₗ f.hom.hom.hom) = 0
    theorem res_negligible [Finite G] (p : ℕ) [Fact p.Prime] [CharP k p] [IsAlgClosed k]
        (P : Sylow p G) {X Y : FDRep k G} (f : X ⟶ Y) (hf : IsNegligible f) :
        IsNegligible ((sylowNormalizerRestriction (k := k) P).map f) := by sorry

State it, or say that it is omitted by choice. For 1.2, 2.3, 3.1 and 4.1 the docstring can say plainly what is absent at the pins: neither library has the negligible ideal of `FDRep k G` (so `TauCeti.MonoidalQuotient` has nothing to be applied to), a Verlinde category, super vector spaces, an equivariantization or a Deligne category (searched by object in both).

## C02 — The equivalence of `Rep̄_k(ℤ/p)` with the tilting-module model is cited to places that do not state it

In 2.1 the symmetric tensor equivalence with the tilting model of QuantumGroupsAtRootsOfUnity §9.2 carries the locator "[EO] Example 2.7(2), Corollary 4.9" (line 190). Example 2.7(2) only names the Verlinde category and refers to Ostrik; Corollary 4.9 is about `G`. The comparison is in [O] §4.3.2 (the quotient of the tilting modules of `SL_2` is equivalent to `Ver_p` as a symmetric fusion category, for `p` above the Coxeter number, by the universal functor of [O] Theorem 1.5 and a Frobenius–Perron argument given in §4.3.1). Cite that, and note that it leaves `p = 2` to be done directly (`Ver_2 = Vec`).

## C03 — `green_existence_unique`, `green_injective` and `green_surjective` assume `[IsAlgClosed k]`, which the Green correspondence does not use

0.4 is proved by Mackey decomposition and the Krull–Schmidt theorem, which hold over every field, and `vertex_conjugacy` is already stated without the hypothesis, as 0.2 says ("allows any characteristic-p field"). Only 0.3 uses absolute indecomposability. Dropping the binder from the three Green statements, and saying in 0.4 that the unit holds over any field of characteristic `p`, would give the general statement; if the restriction is kept, say in 0.4 that it is a choice.

## C04 — "use its noninvertibility" in 3.2 does not say where `Λ^i V_(p−1)` fails to be invertible

Its image in `Rep̄_k(S_p)` is `χ^i`, which is invertible (the dimension `C(p−1,i) ≡ (−1)^i` is `±1`). What the argument uses is that for `0 < i < p−1` the module is indecomposable of dimension greater than one, hence isomorphic neither to the trivial nor to the sign module, so that `χ^i ≠ 𝟙, χ^(p−1)`. Say that (line 289).

## C05 — The description presents the pull request as a repair and does not say that it adds the roadmap

"Repairs the modular-representation semisimplification roadmap in response to the original review" reads as a revision of a roadmap on main; the roadmap is not on main and the pull request adds the folder (two files and the metadata, 536 lines). A first sentence such as "Adds the roadmap ModularRepresentationSemisimplification (13 units in five layers; `Suggested.lean` states the five Layer 0 theorems)" would be right; the repair history can follow it.

## N01 — Process wording in the README and the Lean docstrings

"no theorem stating them was located in that [O] snapshot; their proofs and exact primary locators remain local obligations" (2.1), "This is a target Check, not a completed verification" (2.2), "a locator or TODO is not proof" (closing section), "The proposition contracts are replaced by these theorem statements" (last section), and "unfinished theorem target ... admitted proof" in each docstring describe the state of the work, not the mathematics. For 2.1 the timeless form is: both facts are targets of this unit, asserted without proof in [EO] §4.3, p. 18.

## N02 — Page numbers

Proposition 4.5 and Definition 4.6 of [EO] are on p. 16 (not "pp.15–16"); the proof of Proposition 4.7 runs over pp. 16–17.

## N03 — 1.2 uses 0.3 ("Use §§0.3--0.4") but its `*Needs:*` line lists only §§0.4 and 1.1.

## Verified sound

Previous findings at this head. R01 (algebraically closed field): repaired — "Let `k` be algebraically closed of characteristic `p>0`" (Summary), "sends an absolutely indecomposable module to an absolutely indecomposable module" (0.3). R02 (no headline in Lean): repaired for Layer 0 (five theorems); partly for the later headlines (C01). R03 (unowned inputs of Layers 2–4): the theorem inputs are now targets of 2.1, 2.2, 3.2 and 4.1; the carriers remain uncited (R01 above). C01, C02, C03, N01, N02, N03 of that review: repaired.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 relative projectivity ([EO] Def. 4.4) | `H=1`; `H=G`; `M=0` | `H=1`: projective modules; `H=G`: every `M`; `0` is `H`-projective for all `H` | agrees with source and Lean body | none |
| 0.2 vertices ([EO] Prop. 4.5, Def. 4.6) | `p∤|G|`; `M=0`; non-closed `k` | vertex trivial; `0` excluded by `Indecomposable`; Krull–Schmidt holds over any field | true as stated; Lean has no closedness binder | N02 |
| 0.3 Sylow vertex ([EO] Prop. 4.7) | `V_4`, `p=2`, `V_λ`, `λ∉𝔽_2`; `p∤|G|` | `V_λ`: vertex `V_4`, dim `2=0`, so converse fails as README says; Sylow trivial = vertex | true; converse correctly disclaimed | none |
| 0.4 Green correspondence ([EO] Thm 4.8) | `S₃`, `p=2`, `H=1` vs `H=P`; `p∤|G|` | `H=1`: 2 classes for `G`, 1 for `N=C₂`; `N∩P^x=P` iff `x∈N`; `p∤|G|`: `Y=X`, `R=0` | README's Sylow-vertex form true; source form false | C03 |
| Lean `vertex_conjugacy`, `sylow_vertex`, `green_*` | one-tactic probes (`simp`, `simp_all`, `exact?`) | none closes; elaborated binders `[Finite G]`, `[CharP k p]`, `Indecomposable` present | not padding; agree with 0.2–0.4 | C03 |
| 1.1 descent ([EO] Prop. 4.1, Cor. 3.23) | `G=ℤ/p`, `H=1` | `id` of `k[ℤ/p]`: trace `p=0` in `Rep`, nonzero in `Vec` | negative control true; statable in Lean | C01 |
| 1.2 equivalence ([EO] Thm 4.2) | `S₃`: `p=3` (`N=G`), `p=2` (`N=C₂`) | `p=3`: identity; `p=2`: one nonzero-dimensional indecomposable each side | consistent | N03 |
| 1.3 `Rep̄_k(G)≃Rep̄_k(P)^L` ([EO] Cor. 4.3) | `|L|` | divides `[G:P]`, prime to `p` | supplier §§3.2–3.3 hypotheses met | none |
| 2.1 Verlinde ([EO] Cor. 4.9; [O] Def. 3.1, Prop. 3.3) | `p=2,3,5` | `Ver_2=Vec`; `Ver_3=Supervec`, `Ver_3⁺=Vec`; `Ver_5⁺`: `L_3²=L_1⊕L_3`, no grading | matches sources; `p=3` outside [O] Prop. 3.3, as README says | R01, C02 |
| 2.2 cocycle ([EO] Prop. 4.10) and its Check | `S₃`, `p=3` | dims `1,1,2,2,3,3`; `X⊗X≅k_−≠𝟙`, so order 4; `H²(ℤ/(p−1),ℤ/2)=ℤ/2` | Check true, tells `ℤ/4` from `ℤ/2×ℤ/2` | R01 |
| 2.3 ([EO] Cor. 4.11) | `S₃`, `p=3` | `Vec ⊠ Rep(ℤ/4,z)`: 4 simples = 4 surviving indecomposables | consistent | R01 |
| 3.1 ([EO] Prop. 4.12) | `p=2,3,5`; `n=0,1,2` | `|ℤ/(p−1)⋉ℤ/p|=p(p−1)=p!` iff `p≤3`; `C(p+n,n)≡1`; invertibles `ℤ/2×ℤ/2(p−1)` for `2≤n<p` | one sentence false for `p≤3` | R02 |
| 3.2 ([EO] Prop. 4.13) | `p=3`; general `i` | `C(p−2,i)≡(−1)^i(i+1)`: even `i` gives `dim L_(i+1)`, odd `i` gives `−(i+1)=dim L_(p−1−i)`; `χ^(p−1)(z)=1`; `(p−1)²=4` | formulas consistent in dimension and parity | C04 |
| 4.1 ([EO] Thm 4.14; [Ha] Thm 1.1(b)) | `t_i=p_i+n` | `t_i≡n` in `𝔽_(p_i)`, so `t=n`; `t_i→∞`; (b) uses subquotients, (a) summands | matches sources; kept over `ℂ` | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | InductionRestriction §3.1 | yes, main | yes | cited in the README as RepresentationTheory/InductionRestriction §3.1; Mackey biproduct over `K\G/H`, any commutative ring |
| 1.1 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes | needs residue field `k`: met over closed `k` |
| 1.1 | TensorCategorySemisimplificationFunctoriality §4.3 | yes, open head | yes | involutive Hopf subalgebra, rank `d≠0`, closed field |
| 1.3 | TensorGroupActionsAndEquivariantization §1.1b | yes, main | yes | extension action with coherence, no splitting assumed |
| 1.3 | TensorCategorySemisimplificationFunctoriality §§3.2–3.3 | yes, open head | yes | closed field, `|L|≠0` |
| 2.1 | QuantumGroupsAtRootsOfUnity §§9.1–9.2 | yes, main | yes | §9.2: `q=1`, characteristic `p`, tilting model of `Ver_p` |
| 3.1 | TensorCategorySemisimplificationFunctoriality §4.3 | yes, open head | yes | index `C(p+n,n)≠0` |
| 4.1 | DeligneInterpolationCategories §4.1 | yes, open head | yes | quotient equivalence with `Rep_k(S_n)`, characteristic 0 |
| 4.1 | DeligneAbelianEnvelopesAndTensorIdeals §§0.3 and 4.4 | yes, open head | yes | §0.3 consumes the quotient equivalence; §4.4 identifies the heart with `Rep^ab(S_d)` |
| 2.1–2.3, 3.1, 4.1 | (none) for `⊠`, `Supervec`, `Rep(G,z)`, `H²` | — | — | R01 |

- Source locators checked against the text: 16 in [EO] (Cor. 3.22, 3.23, Example 2.7(2), Prop. 4.1 – Thm 4.14; EO lines 594–838), 3 in [O] (§3.1, Def. 3.1, Prop. 3.3; §4.3.2 found for C02), 1 in [Ha] (Thm 1.1, p. 4). [O] contains no statement on autoequivalences of `Ver_p` (searched), as the README says.
- Library declarations opened at the pin: `TauCeti.indFDRep` (`TauCeti/RepresentationTheory/Induction/FiniteDimensional/Basic.lean`), `CategoryTheory.Indecomposable`, `Action.res`, `LinearMap.trace`. No relative projectivity, module vertex, negligible morphism, Verlinde or super-vector-space declaration at either pin.
- Cross-roadmap citations resolved: 9 (table). Dependency check: `depcheck: 49 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else. `#check @name` on the eight declarations with statements: no binder lost; each compared with 0.1–0.4. The probe of C01 elaborates.
- Automatic checks: two flagged; one is N01, one set aside (below).
- Downstream use: Theorem 1.2, 8 clauses: closed `k` → Conventions; `G`, `P`, `N` → Mathlib `Sylow`, `Subgroup.normalizer`; `Rep̄` → QuantumGroupsAtRootsOfUnity §9.1; descent → 1.1 with TensorCategorySemisimplificationFunctoriality §4.3; simples → §9.1; Sylow vertex → 0.3; correspondent → 0.4; equivalence → 1.2.
- Downstream use: Corollary 2.3, 6 clauses: `Rep̄_k(P)^L` → 1.3; `Ver_p` → QuantumGroupsAtRootsOfUnity §9.2 and 2.1; `Ver_p⁺`, autoequivalence facts → 2.1; `⊠`, `Supervec` → none (R01); class in `H²` → 2.2, carrier none (R01); `Rep_k(L̃,z)` → none (R01).
- Downstream use: Theorem 4.1, 6 clauses: `k=ℂ` → stated; abelian envelope → DeligneAbelianEnvelopesAndTensorIdeals §4.4; ultraproduct realisation, restriction functor, quotient compatibility → 4.1; modular input → 3.1, 3.2; `Rep_ℂ(GL(1)×SL(2),(−1,−1))` → none (R01); `⊠` with infinitely many simples → none (R01).

Overlap check: read TensorCategorySemisimplificationFunctoriality, DeligneAbelianEnvelopesAndTensorIdeals, QuantumGroupsAtRootsOfUnity (the lists of closest roadmaps by results is empty); nothing shared. Relative projectivity of group modules, vertices and Green correspondence are stated in no other roadmap (RepresentationTheory/ModularCharactersAndBlocks disclaims them in its scope); the extension equivalence and the commutation with equivariantization are cited, not restated. FusionExtensionsAndBrauerPicard, ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras and QuantumGroupModularData were covered by object searches only.

Source independence: 10 passages compared with 3 sources ([EO] for 0.1, 0.3, 0.4, 1.2, 2.2, 3.1, 3.2, 4.1; [O] for 2.1; [Ha] for 4.1), none shared beyond formulas and phrases of at most five words; largest share EO, about 20 of 27 locators; contents compared with EO §4: Layers 0 and 1 invert §§4.2 and 4.1, Layers 2, 3, 4 have the scope of §§4.3, 4.4, 4.5 in the order the dependency lines 1.3→2.1, 2.3→3.1, 3.2→4.1 force. [A] and [G] could not be read.

Research link: The headline targets are Theorem 4.2 and Corollaries 4.3–4.14 of Etingof–Ostrik (arXiv 2018), which compute semisimplifications of modular representation categories by Green correspondence (Green 1959; Alperin 1986) and apply them to Deligne's categories through Harman (2016) and to Ostrik's Verlinde category (2015); rests on the README's sources and on EO §4, [O] §3 as read.

Scope: mainstream mathematics — headline targets are in Etingof–Ostrik, "On Semisimplification of Tensor Categories", in Representation Theory and Algebraic Geometry, Trends in Mathematics, Springer/Birkhäuser (Crossref DOI 10.1007/978-3-030-82007-7_1, verified); Layer 0 is in Green, Math. Z. 70 (1959) and Alperin, CUP (venues as cited; texts not read). Authors differ from the pull request's author.

## Not verifiable

- [A] Alperin, *Local Representation Theory*, Chapter III (§§8–9): no legal copy found; its locators were checked only as Etingof–Ostrik relay them.
- [G] Green 1959, Theorem 9: paywalled; checked only as Etingof–Ostrik attribute it at Proposition 4.7.
- The two facts of 2.1 on autoequivalences of `Ver_p` and automorphisms of the identity of `Ver_p⁺`: asserted in [EO] §4.3 without proof; no primary statement found in [O]. They are targets of 2.1, so nothing rests on a locator.

Automatic checks set aside as false positives: the rule against a theorem concluding `Nonempty (X ≅ X')` flagged `green_injective`; the statement is injectivity on isomorphism classes, for which no canonical map exists, so `Nonempty` is the mathematics.

## Source issues

- **Error** in EO at Theorem 4.8, p. 17: the source says the correspondence holds for every `p`-subgroup `H` of `N_G(P)`, between modules of `G` and of `N_G(P)` with vertex `H`; it should be for `H = P`, or with `N_G(H)` inside `N_G(P)` (for `S₃`, `p = 2`, `H = 1` the sides have 2 and 1 classes); affects nothing.
- **Gap** in EO at Proposition 4.7, proof, p. 17: the source says induction from a subnormal subgroup of a `p`-group preserves indecomposability, in a paragraph opened over a field of characteristic `p`; it should be for absolutely indecomposable modules, or `k` algebraically closed; affects nothing.
- **Misprint** in O at Example 3.2(ii), p. 9: the source says the category with index 2 is equivalent to super vector spaces; it should be the category with index 3; affects nothing.
- **Misprint** in O at §4.3.2, p. 14: the source says the tilting quotient for `SL_2` is equivalent to the Grothendieck ring of the Verlinde category; it should be equivalent to the Verlinde category itself; affects nothing.

## For the human reviewers

- Arrangement: about 20 of 27 locators are in §4 of one article and Layers 2–4 have the scope of its §§4.3–4.5 (`TauCetiRoadmap/ModularRepresentationSemisimplification/README.md`); I judged the order forced by the dependencies and raised no finding. Confirm or not.
- Licence: the description says "historical extraction-license questions remain for human review"; the previous round recorded that an earlier head was checked against a third-party copy of the arXiv source. This review read arXiv directly; that copy's status was not examined.
