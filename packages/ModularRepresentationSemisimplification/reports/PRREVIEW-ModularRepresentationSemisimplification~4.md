# Review of ModularRepresentationSemisimplification (pull request #7046 at 0d8c3ed)
**Verdict:** needs changes

**Summary.** Changes are needed: three findings, each a matter of who supplies what. Unit 2.2 plans to construct the factor-set model of `H²`, the extension of a cocycle and its pullback, all of which the pinned Tau Ceti already proves; the symmetric structure on the product `⊠` used in Layers 2–3 has no provider in characteristic `p`; and 3.2 uses blocks and defect without citing the roadmap on main that defines them. The two findings of the previous review are repaired. There are two small corrections and two format notes, none blocking; two questions are left for the human reviewers.

## R01 (P2) — Unit 2.2 plans as its own construction the factor-set model of `H²`, the extension of a cocycle and its pullback, which the pinned Tau Ceti already has

An implementer of 2.2 would build a second copy of a finished library. The unit says "This unit constructs the normalized factor-set model of `H²(L,ℤ/2)` with trivial coefficient action and its comparison with `groupCohomology.H2`", then the group law on `ℤ/2×L`, the change of coordinates for cohomologous cocycles, and "pullback along `L→ℤ/(p−1)` on cocycles and on extensions"; its `*Needs:*` line lists "the normalized factor-set and central-extension construction of this unit".

At the pinned Tau Ceti, `TauCeti/GroupTheory/GroupExtension/Of/FactorSet.lean` has `TauCeti.FactorSet` (normalized multiplicative 2-cocycles of `G` in a `G`-module `M`), the group `FactorSet.Extension` with its `Group` instance, `FactorSet.comap` and `FactorSet.comapExtension`; `TauCeti/GroupTheory/GroupExtension/Cohomology.lean` has `FactorSet.cohomologyClass` in `groupCohomology.H2`, `FactorSet.cohomologyClass_eq_iff`, the bijection `FactorSet.cohomologyClassEquiv` from factor sets modulo coboundaries to `H²`, and `GroupExtension.nonempty_equiv_iff_cohomologyClass_factorSet_eq`; `Cohomology/Comap.lean` has `FactorSet.cohomologyClass_comap`, and `Pullback.lean` the pullback of an extension. With `M = Multiplicative (ZMod 2)` and the trivial action this is every statement of that paragraph.

Replace the paragraph by a citation of these declarations (in the unit and under a `### From Tau Ceti` heading of the supplier contracts), drop the construction from the `*Needs:*` lines of 2.2 and from the list of locally owned constructions in "Scope and ownership", and keep as targets of 2.2 what is new: the classification of the actions on `Supervec` by `H²(L,ℤ/2)`, the canonical class and its nontriviality. The pull request's description ("explicitly owns the ... factor-set and central-extension construction") changes with it.

## R02 (P2) — The symmetric structure on `⊠` that 2.1, 2.3 and 3.1 use is supplied by nothing in characteristic `p`

2.1 asks to "prove the symmetric tensor decomposition `Ver_p≃Ver_p⁺⊠Supervec`", and 2.3 and 3.1 state their products with the Koszul symmetry of the parity factor. The provider cited for `⊠` is PivotalSpherical §6.4, which gives the product of finite split semisimple categories, its universal property and, for monoidal factors, the componentwise tensor product; it states no braiding. The only braided product on main is a target of BraidedFusionAndModularData §0.2, whose Layer 0 works over an algebraically closed field of characteristic zero. So the statement of 2.1 cannot be written against its suppliers: the right-hand side is a monoidal category with no symmetry.

4.1 already does the right thing for its own products ("prove the bilinear universal property, componentwise tensor product, rigidity and symmetry"). Do the same in 2.1: add to the constructions that unit owns the componentwise symmetry on the product of PivotalSpherical §6.4 for two symmetric factors over the standing field, with its hexagon and naturality, and list it on the `*Needs:*` lines of 2.3 and 3.1 as a part of §2.1.

## R03 (P2) — 3.2 is stated with blocks, the principal block and defect, and cites no section that defines them

The unit proves that "the principal block is the unique nonsemisimple block, has defect one" and that the other blocks "have defect zero, all their indecomposable modules have dimension zero in `k`", and refers twice to "the general block supplier" without naming it; its `*Needs:*` line is "§3.1; the specific block and exterior-power targets of this unit". The notions are owned on main by RepresentationTheory/ModularCharactersAndBlocks: the block partition in §4.2, the principal block in §4.3, defect groups and the defect in §6.2, where the defect-zero bullet (over a field that splits `G`, such a block is a matrix algebra and its simple module is projective) is exactly the step from "defect zero" to "dimension zero in `k`". As written, the supplier edge is absent from the lines the merge order is built from, and a reader cannot tell which definition of defect is meant.

Name the roadmap in the prose and add `RepresentationTheory/ModularCharactersAndBlocks §§4.2, 4.3 and 6.2` to the `*Needs:*` line of 3.2 (and a `### From` entry in the supplier contracts); the `S_p`-specific facts stay targets of the unit, as they are.

## C01 — The quotient `overline(Rep̲(S_n))≃Rep_k(S_n)` is attributed to a section that consumes it

4.1 opens "Consume ... the Karoubian quotient ... from `DeligneAbelianEnvelopesAndTensorIdeals` §0.3", and the supplier contracts say that §§0.3 and 4.4 of that roadmap "provide the Karoubian quotient". At its open head §0.3 says that DeligneInterpolationCategories §4.1 "owns the ideal and quotient-equivalence theorem" and consumes it; what §0.3 adds is the identification of the surviving objects with the ordinary irreducibles. DeligneInterpolationCategories §4.1 is already on the `*Needs:*` line, so only the two sentences need the owner's name.

## C02 — `res_negligible` assumes `[IsAlgClosed k]`, which the statement does not use

For `h : Res Y → Res X` an `N`-map, `T(h) = Σ_{g∈G/N} g h g⁻¹` is a `G`-map and `trace(T(h)∘f) = [G:N]·trace(h∘f)`, because `f` commutes with `G`; so `trace(h∘f) = 0` whenever `[G:N]` is invertible in `k`, over any field. The binder comes from the route through TensorCategorySemisimplificationFunctoriality §4.3, not from the statement. Dropping it gives the general statement; if it is kept as a scope choice, as for the Green statements, 1.1 could say so.

## N01 — A line of the module docstring of `Suggested.lean` begins with the word `theorem` ("theorem statements. Their field, ..."), and tools that list declarations read a declaration named `statements` there. Reflow the sentence so that no docstring line starts with a declaration keyword.

## N02 — In 3.1, "the index criterion of TensorCategorySemisimplificationFunctoriality §4.3 ([EO] Corollary 3.22)" pairs the section with the wrong corollary: §4.3 is [EO] Corollary 3.23 (restriction to a Hopf subalgebra of nonzero index); Corollary 3.22 is the abstract criterion of §4.2, which [EO] cites in the proof of Proposition 4.12.

## Verified sound

Previous findings at this head. R01 (carriers of Layers 2–4 uncited): repaired for the carriers — "PivotalSpherical §6.4 for the finite split semisimple product; the odd-characteristic Supervec construction of this unit" (2.1), "This unit constructs `Rep_k(L̃,z)`" (2.3), "This unit also constructs the product carriers needed here beyond finite tensor categories" (4.1), "TannakianCategories §4.4 for characteristic-zero parity representations"; what the repair left or introduced is R01 and R02 above. R02 (3.1 false for `p = 2, 3`): repaired — "For p=2 or p=3, this subgroup is the Sylow normalizer ... For p≥5 it is strictly larger". C01: repaired (`IsNegligible`, `res_negligible` stated; docstring names the missing constructions per headline). C02: repaired ("[O] §4.3.2, using §4.3.1 and Theorem 1.5, for p>2. For p=2, construct the comparison directly"). C03: kept as a stated choice ("retain algebraic closedness as an explicit scope choice"). C04: repaired ("its vector-space dimension is greater than one ... Its semisimplified image is nevertheless invertible"). C05: repaired ("Adds ModularRepresentationSemisimplification: thirteen units in five layers"). N01–N03: repaired.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 relative projectivity ([EO] Def. 4.4, p. 16) | `H=1`, `H=G`, `M=0` | projective modules; every `M` (`M ≅ Ind_G^G M`); `0` relatively `H`-projective for all `H` | agrees with source and Lean body | none |
| 0.2 vertices ([EO] Prop. 4.5, Def. 4.6, p. 16); `vertex_conjugacy` | `p∤|G|`; `M=0`; non-closed `k` | vertex `1`; `0` excluded by `Indecomposable`; Krull–Schmidt needs no closedness | true; Lean has no `IsAlgClosed` | none |
| 0.3 Sylow vertex ([EO] Prop. 4.7, pp. 16–17); `sylow_vertex` | `V_4`, `p=2`, 2-dimensional `V_λ`; `p∤|G|` | vertex `V_4`, dimension `2=0`: converse fails, as disclaimed; trivial Sylow = vertex | true | none |
| 0.4 Green ([EO] Thm 4.8, p. 17); `GreenDecomposition`, `green_*` | `S₃`, `p=2`, `H=1`; `x∉N` | 2 classes for `G` against 1 for `N=C₂`; `N∩P^x=P` forces `x∈N` | Sylow-vertex form true; source form false | none |
| 1.1 ([EO] Prop. 4.1, Cor. 3.23); `res_negligible` | `G=ℤ/p`, `H=1`; transfer `T(h)` | `id` of `k[ℤ/p]`: trace `p=0` over `G`, `≠0` in `Vec`; `trace(T(h)f)=[G:N]trace(hf)` | true over any field with `[G:N]≠0` | C02 |
| 1.2 ([EO] Thm 4.2) | `S₃`: `p=3` (`N=G`), `p=2` (`N=C₂`) | identity; one nonzero-dimensional indecomposable on each side | consistent | none |
| 1.3 ([EO] Cor. 4.3) | `|L|` | divides `[G:P]`, prime to `p`; hypotheses of the supplier's §§3.2–3.3 met | consistent | none |
| 2.1 ([EO] Cor. 4.9, p. 17; [O] Def. 3.1, Prop. 3.3, §4.3.2) | `p=2,3,5` | `Ver_2=Vec`, `Vec^L=Rep(L)`; `Ver_3=Supervec`; `Ver_5⁺`: `L_3²=L_1⊕L_3`; `(p−1)/2` odd labels | matches sources; `⊠` has no symmetry from its supplier | R02 |
| 2.2 ([EO] Prop. 4.10, p. 18) and its Check | `S₃`, `p=3`; `C_2⊂C_(p−1)` | dims `1,1,2,2,3,3`; `X⊗X≅k_−`, order 4; class of `C_(2(p−1))` restricts to `C_4`, nonzero | Check true; factor-set model already at the pin | R01 |
| 2.3 ([EO] Cor. 4.11) | `S₃`, `p=3` | `Vec⊠Rep(ℤ/4,z)`: 4 simples; `|L̃|=2|L|` prime to `p` | consistent | R02 |
| 3.1 ([EO] Prop. 4.12, p. 19) | `p=2,3,5`; `n=0,1,2` | `p(p−1)=p!` iff `p≤3`; `C(p+n,n)≡1`; `L̃=S_n×ℤ/2(p−1)`; invertibles `ℤ/2×ℤ/2(p−1)` | true at this head | N02 |
| 3.2 ([EO] Prop. 4.13, pp. 19–20) | general `i`; `p=3` | `C(p−2,i)≡(−1)^i(i+1)`: `i+1` (even), `−(i+1)=p−1−i` (odd); `(χ^p)²=χ²`; `(p−1)/2·2(p−1)=(p−1)²` | formulas consistent; block notions uncited | R03 |
| 4.1 ([EO] Thm 4.14, pp. 20–21; [Ha] Thm 1.1(b); [EGNO] 1.11.1–1.11.2, pp. 15–16) | `t_i=p_i+n`; `n=0` | `t=n` in `ℂ`; `dim V_(−1)=−1`, `dim V_(−2)=−2`; (b) subquotients, (a) summands | matches sources | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | InductionRestriction §3.1 | yes, main | yes | nested roadmap RepresentationTheory/InductionRestriction; Mackey decomposition as a finite biproduct |
| 1.1 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes | negligible ideal and semisimplification; residue field `k` met over closed `k` |
| 1.1 | TensorCategorySemisimplificationFunctoriality §4.3 | yes, open head | yes | involutive Hopf subalgebra, rank `d≠0`, closed field |
| 1.3 | TensorGroupActionsAndEquivariantization §1.1b | yes, main | yes | extension action with coherence, no splitting assumed |
| 1.3 | TensorCategorySemisimplificationFunctoriality §§3.2–3.3 | yes, open head | yes | closed field, `|L|≠0` |
| 2.1 | QuantumGroupsAtRootsOfUnity §§9.1–9.2 | yes, main | yes | §9.2: `q=1`, characteristic `p ≥ h`, tilting model of `Ver_p` |
| 2.1, 2.3, 3.1 | PivotalSpherical §6.4 | yes, main | partly | product and componentwise tensor product; no symmetry (R02) |
| 3.1 | TensorCategorySemisimplificationFunctoriality §4.3 | yes, open head | yes | index `C(p+n,n)≠0` |
| 3.2 | (none) for blocks, principal block, defect | — | — | R03: RepresentationTheory/ModularCharactersAndBlocks §§4.2, 4.3, 6.2 |
| 4.1 | DeligneInterpolationCategories §4.1 | yes, main | yes | negligible ideal, quotient equivalence with `Rep_k(S_n)`, characteristic 0 |
| 4.1 | DeligneAbelianEnvelopesAndTensorIdeals §§0.3 and 4.4 | yes, open head | yes | §0.3 consumes the quotient (C01); §4.4 identifies the heart with `Rep^ab(S_d)` |
| 4.1 | TannakianCategories §4.4 | yes, main | yes | `Rep(G, ε)` with `ε` acting by parity, characteristic 0 |

- Source locators checked against the text: 17 in [EO] (Cor. 3.22, 3.23, Def. 4.4 – Thm 4.14; EO lines 594–838), 6 in [O] (Examples 1.1(i),(iii), Thm 1.5, §3.1, Def. 3.1, Prop. 3.3, §4.3.2), 1 in [Ha] (Thm 1.1; Ha line 141), 2 in [EGNO] (Def. 1.11.1, Prop. 1.11.2, printed pp. 15–16).
- Library declarations opened at the pin: `TauCeti.indFDRep`; `TauCeti.FactorSet`, `FactorSet.Extension`, `FactorSet.comap`, `FactorSet.comapExtension` (`TauCeti/GroupTheory/GroupExtension/Of/FactorSet.lean`), `FactorSet.cohomologyClass`, `cohomologyClassEquiv`, `nonempty_equiv_iff_cohomologyClass_factorSet_eq` (`Cohomology.lean`), `cohomologyClass_comap` (`Cohomology/Comap.lean`); Mathlib `groupCohomology.H2`. No relative projectivity, module vertex, negligible morphism, Verlinde or braided-product declaration at either pin.
- Cross-roadmap citations resolved: 12 (table). Dependency check: `depcheck: 66 roadmaps, 234 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder; `metadata.toml` has `core = true`.
- Section check output: `UNRESOLVED: TauCetiRoadmap/ModularRepresentationSemisimplification/README.md:456: DeligneInterpolationCategories §4.1: no roadmap has that name`; `sections: 1 finding(s) against 416961bb7958` (set aside below).
- Elaboration: the targeted build passed in the automatic run; elaborated types of the 12 declarations compared with 0.1–0.4 and 1.1, no binder lost. One-tactic probe (`simp_all` with the definitions unfolded, `rfl`, `infer_instance`, `exact?`) on a copy: none of the six sorried theorems closes.
- Downstream use: Theorem 1.2, 8 clauses: closed `k` → Conventions; `G`, `P`, `N` → Mathlib `Sylow`, `Subgroup.normalizer`; `Rep̄` → QuantumGroupsAtRootsOfUnity §9.1; descent → 1.1 with TensorCategorySemisimplificationFunctoriality §4.3; simples → §9.1; Sylow vertex → 0.3; correspondent → 0.4; equivalence → 1.2.
- Downstream use: Corollary 2.3, 7 clauses: `Rep̄_k(P)^L` → 1.3; `Ver_p` → QuantumGroupsAtRootsOfUnity §9.2 and 2.1; `Ver_p⁺`, `Supervec`, autoequivalence facts → 2.1; `⊠` → PivotalSpherical §6.4; its symmetry → none (R02); class in `H²`, `L̃` → pinned Tau Ceti (R01) and 2.2; `Rep_k(L̃,z)` → 2.3.
- Downstream use: Theorem 4.1, 6 clauses: `k=ℂ` → stated; abelian envelope → DeligneAbelianEnvelopesAndTensorIdeals §4.4; ultraproduct realisation, restriction, quotient compatibility → 4.1; modular input → 3.1, 3.2; `Rep_ℂ(GL(1)×SL(2),(−1,−1))` → 4.1 with TannakianCategories §4.4; products with infinitely many simples → 4.1.
- Filed text: none found.

Overlap check: read TensorCategorySemisimplificationFunctoriality, DeligneAbelianEnvelopesAndTensorIdeals, DeligneInterpolationCategories, TensorGroupActionsAndEquivariantization (the list of closest roadmaps by results is empty); nothing shared: index descent, equivariantization compatibility, the extension equivalence and the quotient of `Rep̲(S_n)` are cited, not restated. Relative projectivity, vertices and Green correspondence are stated in no other roadmap (RepresentationTheory/ModularCharactersAndBlocks disclaims them in its scope); the classification of actions by `H²` is not in TensorGroupActionsAndEquivariantization. ExactSequencesOfTensorCategories, FusionArithmeticAndLifting, ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras and QuantumGroupModularData were covered by object searches only.

Source independence: 11 passages compared with 4 sources ([EO] for 0.1, 0.3, 0.4, 1.2, 2.2, 3.1, 3.2, 4.1; [O] for 2.1; [Ha] and [EGNO] for 4.1), none shared beyond formulas and phrases of at most five words; largest share EO, 23 of 41 bracketed citations; contents compared with EO §4: Layers 0 and 1 invert §§4.2 and 4.1, Layers 2, 3, 4 have the scope of §§4.3, 4.4, 4.5 in the order the dependency lines 1.3→2.1, 2.3→3.1, 3.2→4.1 force. [A] and [G] could not be read.

Research link: The headline targets are Theorem 4.2 and Corollaries 4.3–4.14 of Etingof–Ostrik (arXiv 2018), which compute semisimplifications of modular representation categories by Green correspondence (Green 1959; Alperin 1986) and apply them to Deligne's categories through Harman (2016) and to Ostrik's Verlinde category (2015); rests on the README's sources and on EO §4, [O] §3 as read.

Scope: mainstream mathematics — headline targets are in Etingof–Ostrik, "On Semisimplification of Tensor Categories", in Representation Theory and Algebraic Geometry, Trends in Mathematics, Springer/Birkhäuser (Crossref DOI 10.1007/978-3-030-82007-7_1, verified); Layer 0 is in Green, Math. Z. 70 (1959) and Alperin, CUP (venues as cited; texts not read). Authors differ from the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [A] Alperin, *Local Representation Theory*, Chapter III (§§8–9): no legal copy found; its locators were checked only as Etingof–Ostrik relay them.
- [G] Green 1959, Theorem 9: paywalled; checked only as Etingof–Ostrik attribute it at Proposition 4.7.
- The two facts of 2.1 on autoequivalences of `Ver_p` and automorphisms of the identity of `Ver_p⁺`: asserted in [EO] §4.3, p. 18, without proof; no primary statement found in [O]. They are targets of 2.1, so nothing rests on a locator.

Automatic checks set aside as false positives: the section check reported the citation of DeligneInterpolationCategories §4.1 in the `*Needs:*` line of 4.1 as naming no roadmap; the roadmap is on main with a heading "4.1 Integer and super specializations" that states the quotient equivalence, and the check read the tree at the branch's merge base, which predates it, so the line clears when main is merged into the branch. The rule against a theorem concluding `Nonempty (X ≅ X')` flagged `green_injective`; the statement is injectivity on isomorphism classes, for which no canonical map exists, so `Nonempty` is the mathematics.

## Source issues

- **Error** in EO at Theorem 4.8, p. 17: the source says the correspondence holds for every `p`-subgroup `H` of `N_G(P)`, between modules of `G` and of `N_G(P)` with vertex `H`; it should be for `H = P`, or with `N_G(H)` inside `N_G(P)` (for `S₃`, `p = 2`, `H = 1` the sides have 2 and 1 classes); affects nothing.
- **Gap** in EO at Proposition 4.7, proof, p. 17: the source says induction from a subnormal subgroup of a `p`-group preserves indecomposability, in a paragraph opened over a field of characteristic `p`; it should be for absolutely indecomposable modules, or `k` algebraically closed; affects nothing.
- **Misprint** in O at Example 3.2(ii), p. 9: the source says the category with index 2 is equivalent to super vector spaces; it should be the category with index 3; affects nothing.
- **Misprint** in O at §4.3.2, p. 14: the source says the tilting quotient for `SL_2` is equivalent to the Grothendieck ring of the Verlinde category; it should be equivalent to the Verlinde category itself; affects nothing.

## For the human reviewers

- Arrangement: 23 of 41 bracketed citations are of one article and Layers 2–4 have the scope of its §§4.3–4.5 (`TauCetiRoadmap/ModularRepresentationSemisimplification/README.md`); I judged the order forced by the dependencies and raised no finding. Confirm or not.
- Licence: the description says a "historical third-party extraction-license question" remains for human review; this review read the arXiv texts and the author's copy of [EGNO] directly, and did not examine that earlier copy's status.
