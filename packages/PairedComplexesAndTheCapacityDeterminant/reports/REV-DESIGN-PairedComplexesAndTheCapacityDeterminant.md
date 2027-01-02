<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50435#issuecomment-8310417312 -->
Review (claude) of 657ffbe

Verdict: needs_changes

**Source independence:** 11 passages compared with 3 sources, none shared; largest share OAI26lib, 36 of 41 locators; contents compared with the file list of OAI26lib (a Lean development, no table of contents): independent.

**Research link:** the README's motivation gives the Birch and Swinnerton-Dyer rank and leading-term formula for abelian varieties as the end goal, through planned roadmaps of the family; the general statements rest on the Stacks project (Homological Algebra) and Bar-Natan (2007), Lemma 4.2. The link to the end goal rests on the README and the filed text alone.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): paired complexes and all headline targets are carried by the Lean files of github.com/openai/math (read at commit a2bbc6f), unrefereed; it meets the published, personal and importance tests. Field: homological algebra. Background: Stacks project; Bar-Natan, arXiv math/0606318 (journal venue not verified from the text).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The planned section on representations of a quiver with relations in a preadditive category is placed in a layer whose subject is integer multisegments, so it does not belong where the plan puts it

   A reader of QuiverRepresentationsPartII would find, at the end of a layer on intervals and multisets of intervals, a section of general category theory that nothing in that roadmap uses; and a later quiver roadmap would have no reason to look there before stating the same notion again.

   The plan's entry `quiver-relations-preadditive` names the layer "Layer 0: integer multisegments and maximal peeling". On main that layer has three sections: 0.1 Integral intervals, 0.2 Multisegments and right truncation, 0.3 Canonical maximal decomposition. The Conventions of that roadmap say that all its operator geometry is over `ℂ`, and its Scope describes it as "the integer-grading and commuting-operator continuation" of QuiverRepresentations. No layer of it treats representations of a quiver in a category. The subject does have an owner on main: QuiverRepresentations Layer 1, "representations and the module equivalence", whose §1.1 takes representations as functors on the path category (Tau Ceti `TauCeti.QuiverRep`, the functor category `CategoryTheory.Paths Q ⥤ ModuleCat k`), and whose §3.2 owns admissible presentations and bound quiver algebras. The triage of this roadmap already recorded that QuiverRepresentationsPartII "does not fit", and the design report repeats the doubt.

   The smallest change: plan the section at the end of QuiverRepresentations Layer 1 instead (same statement, same generality), and let the plan's `gaps` entry and `suppliers`, the three `*Needs:*` lines (2.3, 2.8, 4.2), the Dependencies paragraphs of Layers 2 and 4, the first bullet of "It leaves to others", the heading and text under "From TauCetiRoadmap.QuiverRepresentationsPartII", and the Summary sentence follow. The filed text, §4 (board issue 50368), names QuiverRepresentationsPartII; the row for that section then reads `corrected: R01`. If the maintainers prefer to keep the filed home, the statement still needs a layer of that roadmap whose subject it is, and there is none; the alternative the triage names is to state the notion in this roadmap, in a section of its own before 2.3.

2. **F02** (P2) Section 1.2 asks for proofs of two facts that the pinned Tau Ceti already has

   An implementer would prove again, under new names, what the library states for the same object, and the `*Needs:*` line of 1.2 does not lead to it.

   In 1.2 (first bullet, line 155) the README asks to prove that `A_j` is a zero object for `j ∉ S` when `Σ_{j∈S} π_j·ι_j = 1_P` over a finite `S`, and (third bullet, line 161) that `P` is a coproduct of the `A_j` and `Q` a product of the `B_k`. At the pin, `TauCeti/CategoryTheory/Limits/Shapes/Biproduct/FiniteSupport.lean` has `CategoryTheory.Limits.Bicone.isZero_of_total_of_notMem` (a bicone with `∑ j ∈ S, b.π j ≫ b.ι j = 𝟙 b.pt` over a `Finset S` has `IsZero (f j)` for `j ∉ S`) and `CategoryTheory.Limits.isBilimitOfTotalFinset` (such a bicone is a bilimit, the index type possibly infinite), by the very argument the README's parenthesis gives. The README cites only Mathlib's `isBilimitOfTotal`, which needs a finite index type. For the case `Q = P` with all summands equal, `CategoryTheory.Limits.Bicone.IsBilimit.endRingEquivMatrix` in `TauCeti/CategoryTheory/Preadditive/BiproductEnd.lean` is the matrix bijection for a given bilimit bicone, as a ring isomorphism.

   The smallest change: in 1.2 cite the two declarations for the first bullet and for the coproduct and product clause, add them to the `*Needs:*` line and to "From Tau Ceti", and name `endRingEquivMatrix` as the library's case of the bijection. The rest of 1.2 (the bijection for two different bicones, the composition and Kronecker formulas, lifts and descents) stays a target. The filed §1(b) is then carried as a citation where the library states it.

3. **F03** (P2) The filed clause that additive functors carry a bicone with a finite total identity to such a bicone is carried only for two summands

   The filed text, §1(b) (board issue 50368), states this in its general paragraph, for families `(A_j)` with `Σ_{j∈S} π_j·ι_j = 1_P`, before it passes to the binary instance. The README's 1.3 (line 192) states it for binary biproduct data only, and 1.2, which carries the rest of the general paragraph, has no clause on functors; a search of the README for "family" finds the change of summands in 1.4(c) and nothing on images. So the general statement was narrowed to its instance.

   The statement holds as filed: an additive functor preserves the bicone identities and finite sums, so `Σ_{j∈S} F(π_j)·F(ι_j) = 1_{F P}` (tested on `S = ∅`: `1_P = 0` gives `1_{F P} = 0`). The smallest change: add to 1.2 (or to 1.3, before the binary case) the sentence that an additive `F` carries a bicone over `(A_j)` with a total identity over a finite `S` to one over `(F A_j)` with the same `S` (Mathlib `Functor.mapBicone`), and that it carries the matrix of a map entrywise; 1.3's binary statement follows from it.

4. **F04** (P2) The second Check of 2.6 is false when `1 = 0` in a nonzero index group

   The Check (line 401) says: "If `1 = 0`, `K(x, σ)` is a single object `σ_0` with an endomorphism of square zero". The Conventions allow `1 = 0` and `I = 0` separately ("`1 = 0` and `I = 0` are allowed"), and the Lean carrier is `[AddCommGroup I] [One I]`. Take `I = ℤ/2` with distinguished element `0`: the shape relates each degree to itself, and `K(x, σ)` has two objects, `σ_0` and `σ_1`, each with its own square-zero endomorphism `d_0`, `d_1`. The first clause of the Check holds only for `I = 0`; the second clause (exactness at `0` is "kernel of `d_0` equals its image") holds in both cases.

   The smallest change: "If `1 = 0`, every `σ_j` carries the endomorphism `d_j` of square zero, and `K(x, σ)` is exact at `j` exactly when the kernel of `d_j` equals its image; for `I = 0` there is the single object `σ_0`." The Check of 2.5, the Check of 6.1 and the third Example of Layer 2 already say `I = 0` or speak degree by degree and need no change.

**Summary.** The design needs changes: four findings, all P2. The mathematics of the 39 sections was recomputed and stands; every cited library name exists at the pins and every cited declaration of the formal source exists in its file. The findings are the home of the planned supplier section (a layer on integer multisegments), two clauses of 1.2 that the pinned Tau Ceti already proves, one filed clause that was narrowed from families to the binary case, and one Check that is false when `1 = 0` in a nonzero `I`. There are three small corrections and two format notes, none blocking.

## C01 — Three library relatives of 4.6 and 4.7 are not cited, and the Scope reads as if the library had only the `ℤ`-indexed contraction

`TauCeti/Algebra/Homology/Homotopy.lean` at the pin has, for every complex shape, `HomotopyEquiv.ofKernel` (the kernel of a null-homotopic idempotent `p` is a deformation retract, with inverse `1 − p`) and `Homotopy.acyclic` (a complex whose identity is null-homotopic is acyclic). The "if" direction of 4.7 is `ofKernel` for `p = 1_K − r·i`, once `L` is identified with the kernel of `p` through `i`; 4.7 differs in taking the splitting as data, needing no chosen kernel, and in the converse. The last step of 4.6 ("exact in every degree where it has homology") is `Homotopy.acyclic` when every degree has homology. And `LinearMap.blockEliminationContraction` (`TauCeti/Algebra/Homology/Contraction/Linear/BlockElimination.lean`) is a simultaneous elimination for a square-zero endomorphism of a free module, a different carrier from 4.6(a).

Would the author name the first two in 4.7 and 4.6 (with one clause each on the difference) and the third beside EquivariantGlNLinkHomology §1.5 in the Scope? No statement changes.

## C02 — The Summary says that roadmaps state and stand where none exists yet

The opening (lines 6–9) says that LeadingTermsOfLFunctionsOfAbelianVarieties "states that formula given named inputs" and that DyadicGermsAndRelativeTorsion, PropagationAndResidueComplexesPartII and RestrictionOfPairedComplexesAtFixedGrowth "stand between". None of these names is on main, among the open roadmap pull requests, among the board's packages or in the merge order (each was searched in all four); the only other member of the family on the board is PairedComplexesAndTheCapacityDeterminantPartVII, which has a target and no design. The names are the filed ones and stay; the sentences should say that these roadmaps are planned ("is to state", "are planned to stand between"), in the Summary and in the first bullet of "Downstream consumers".

## C03 — Two asides rest on sections that the `*Needs:*` lines do not list

In 3.4 (line 603) "Through 2.8, the abelian structure is also an instance of 3.5" uses 2.8, the later section 3.5 and the equivalence with additive functors of the planned supplier section; none is on the `*Needs:*` line of 3.4. In 3.2(a) (line 549) the reading "through 2.8" uses 2.8, also unlisted. Both are the filed deductions and neither is the route (the Status lines give lanewise routes). Mark each as a remark that no route uses, so that a scheduler does not read 3.4 as waiting for 3.5, or list the sections.

## N01 — "the filing names among them" (Downstream consumers, line 1110) is a process word; "among them" says the same.

## N02 — Five library names of the filed Needs lines are absent from the README: `biproduct.mapIso`, `IsLimit.conePointUniqueUpToIso`, `Functor.mapBiproduct`, `NatIso.isIso_app_of_isIso`, `Functor.map_smul`. The README uses their binary or neighbouring forms (`biprod.mapIso`, `Functor.mapBiprod`); with R03 applied the family forms have a use again and could be named.

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no algorithm, no Lean file at this stage (so no `sorry`'d data and no `set_option`). The design elaborates nothing and this lane does not elaborate.

**Sources, the seeded sample.** All eleven files of OAI26lib were read in the worker's cache. A script checked every declaration named on a Status line against its file: all exist (the unnamed instances of 2.7, 2.9, 2.10, 3.2, 3.4 were read in the files). The fifteen sampled targets, each against the declarations' statements:

| target | read in OAI26lib | agrees |
|---|---|---|
| 2.2 | Blocks.lean: `Blocks.map`, `map_add`, `map_smul`, `IsDiff.map`, `isDiff_map_iff` (`F.Additive`, `F.Faithful`), `Inter.map`, `inter_map_iff` (`F.Faithful`); Sandwich.lean `map_basic` | yes |
| 2.4 | Blocks.lean: `Sums` (data of `(R (j − 1), R j)`), `std`, `block`, `block'`, `d`, `add_d`, `smul_d`; `mat t a b c d` lists `A→X, B→X, A→Y, B→Y`, so `block = mat (a i) (p (i+1)) (b i) (c (i+1))` is the README's `a, b, p, c` in its own listing | yes |
| 2.5 | `block'_sq_iff` (the four expressions at `i` and `j`), `isDiff_iff`, `block'_inter_iff`, `inter_iff` | yes |
| 2.9 | Pair.lean: `map`, `mapHom`, `mapFunctor`, `mapNatTrans`, `mapNatIso`; instances Additive, Linear, Faithful, Full (`[F.Full] [F.Faithful]`) | yes |
| 3.1 | Pair/Limits.lean: `preservesLimit_of_eval`, `preservesColimit_of_eval`, `isZero_iff` (preadditive `C` only, no zero object) | yes |
| 4.2 | instance: Sandwich.lean `compress`, `compress_i`, `compress_r`, `compress_isDiff`, `compressRetract` | yes |
| 4.4 | Sandwich.lean: `expand`, `expand_i`, `expand_r`, `expand_complement`, `expand_isDiff`, `compress_expand`, `Pair.expand`, `expandRetract` | yes |
| 4.5 | Homotopy.lean: `off`, `backward`, `backward_formula`, `backwardMap`, `boundary`, `nullHomotopy`, `boundary_f` | yes |
| 4.7 | Homotopy.lean `retractEquiv` (`homotopyInvHomId` by `Homotopy.ofEq`, the other through `Homotopy.equivSubZero`) | yes |
| 4.8 | `boundary_eq`, `retractEquiv`, `expandEquiv`, `compressEquiv` with the hypotheses of (a)–(d) | yes |
| 5.4 | Step.lean: `shiftMap_naturality`, `shiftHomotopy_naturality`, `shiftIter_naturality`, `shiftIterHomotopy_naturality` | yes |
| 5.6 | Cover.lean: `ontoTerm`, `cancelTerm`, `step`, `chain`, `Cover.shiftIter` (`0 < n`), `chainMap` | yes |
| 6.1 | Flip.lean: `exactAt_succ_iff`, `acyclic_iff`, for any `I` | yes |
| 6.3 | general statement; the source has the signed flip only (`flipNeg`, `flipSign`, `flipNegIso`) | yes, as the Status line says |
| 6.4 | Flip.lean: `flip`, `flipNeg`, `flipSign` (`1` at place `0`, `−1` at place `1`), `flipNegIso`, `acyclic_flip_iff` (`HasBinaryBiproducts C`) | yes |

Stacks: Tag 0103 is Remark 3.6 (Stacks line 111), Tags 09SG and 09SH are Definition 4.1 and Lemma 4.2 (lines 254, 259), Tag 0112 is Lemma 13.7 (line 1646), Tag 0113 is Definition 13.8 (line 1653); each says what the README cites it for (0112 and 0113 are stated for additive categories, and line 1643 notes that the notions make sense in a preadditive one). BarNatan07: Lemma 4.2 is the Gaussian elimination lemma (BarNatan07 line 206). No locator was flagged as unverified by the author.

**Library names.** Every backticked name of the README (128, and the six written with arguments) was opened or located at the pins. Those made by attributes: `coprod.map_epi` (dual of `prod.map_mono`), `cancel_mono`, `ComplexShape.prev_eq'`, `CochainComplex.of`, `CochainComplex.ofHom`, `evaluationJointlyReflectsColimits`. Hypotheses read: `JointlyReflectIsomorphisms.isZero_iff` and `exact_iff` need `HasZeroObject` (the README says so in 3.1(b)); `shortExact_iff` needs abelian source and targets with finite limits and colimits preserved; `mono_iff` needs preservation of monomorphisms; `CochainComplex.of` needs `DecidableEq` (Conventions say so); the abelian instance of `Mathlib/CategoryTheory/Abelian/Subcategory.lean` needs `ContainsZero`, closure under kernels, cokernels and finite products, all of which `TauCeti/CategoryTheory/Preadditive/AdditiveFunctor/Basic.lean` provides for `additiveFunctor`; `TauCeti.Contraction` is for `CochainComplex C ℤ`; `CategoryTheory.Free` is in `Mathlib/Algebra/Category/ModuleCat/Adjunctions.lean`.

**Adversarial pass** (row vectors, `f·g` first `f`; values recomputed by hand).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions witness, 2.4 | `I = ℤ`, `R_0 = ℤ`, `p_0 = 2` | `d_0 : 0 ⊕ ℤ → ℤ ⊕ 0` has the single component `p_0 = 2`; `H¹ = ℤ/2`, `H⁰ = 0` | holds | none |
| 1.1 product formula | `u = (1,0,0,0)`, `v = (0,1,0,0)`; `M(1,1,0,1)·M(1,−1,0,1)` | `w₁₂ = u₁₁v₁₂ = 1`, reversed product `0`; `w = (1,0,0,1)` | holds | none |
| 1.1 comparison | exchanged legs on `ℤ²` | `π₁·ι'₁ + π₂·ι'₂ : (x, y) ↦ (y, x)` | swap | none |
| 1.2 | `J = ∅`; `J = {1,2}`, `S = {1}` | `1_P = 0`; `ι₂ = ι₂·π₁·ι₁ = 0` | holds; two clauses are in Tau Ceti | R02 |
| 1.2, 1.3 under functors | `S = ∅`, additive `F` | `1_{F P} = F(0) = 0` | family form holds, not carried | R03 |
| 2.1 identities | `(a,b,c,p) = (1,1,−1,−1)`; `(1,0,1,0)`; `a=b=c=0` | `1−1, 1−1, −1+1, −1+1`; first identity `1`; all `0` | holds | none |
| 2.3(3) | `V → 0` | components epic, `0` satisfies `ρ`, `V` need not | hypothesis needed | none |
| 2.5(a) | two consecutive matrices `[[a_i,b_i],[p_j,c_j]]·[[a_j,b_j],[p_k,c_k]]` | entries `a_i a_j + b_i p_k`, `a_i b_j + b_i c_k`, `p_j a_j + c_j p_k`, `p_j b_j + c_j c_k` | the four identities | none |
| 2.5 Check | `(1,1,−1,−1)` | `d(u,v) = (au + pv, bu + cv) = (u−v, u−v)`, `d² = 0`, kernel = image = diagonal | holds | none |
| 2.6 Check | `I = ℤ/2` with `1 = 0` | objects `σ_0`, `σ_1`, two endomorphisms | first clause false | R04 |
| 2.7, 6.3 Checks | `I = 0`, `ℚ`: `(1,−1,−1,1)` and twist `(−1,−1,1,1)` | identities `1−1, −1+1, 1−1, −1+1` and `1−1, 1−1, −1+1, −1+1`; `λ·(−1) = 1·λ ⇒ λ = 0` | holds | none |
| 2.10 not full | `β_R`, lanes `ℤ` | `d(u,v) = (v,0)`; `φ_{j+1}(v,0) = (α_{j+1}v, 0) = d(φ_j(u,v))` for any `γ_j` | chain map not of the form `K(f)` | none |
| 3.1(b) | zero functor on `Ab`, `X = ℤ` | `E(ℤ) = 0`, `ℤ ≠ 0` | faithfulness needed | none |
| 3.2 Check | terminal `T` in a preadditive category | `End(T) = {1} = {0}`, so every `1_{R_i} = 0` | holds without a zero object in `C` | none |
| 4.3 Check | lanes `ℤ²`, the stated blocks | on `e₁`: `e₁ − e₁`, `e₂ − e₂`, `0`, `0`; on `e₂`: `0`, `0`, `−e₁ + e₁`, `−e₂ + e₂`; compression `(1,0,0,0)` has first identity `1` | holds | none |
| 4.4 | general | `i·(1 − ri + rpi) = pi`; `(1 − ri + rpi)·r = rp`; `(1 − ri + rpi)(1 − ri) = 1 − ri`; `u·r = 0 = u·(1 − ri) ⇒ u = u·r·i = 0` | holds | none |
| 4.5 components | general | `d_j·k_{j+1} = [[0, a_{j−1}h_j],[0, p_j h_j]]`, `k_j·d_{j−1} = [[h_{j−1}p'_{j−1}, h_{j−1}c'_{j−1}],[0,0]]` | the stated four components | none |
| 4.6(a) | general; `1 = 0` | sum `[[1, α_jφ_j⁻¹ + φ_{j−1}⁻¹δ_{j−1}],[0,1]]`; from `φ_{j−1}α_j + δ_{j−1}φ_j = 0` the corner is `0` | holds | C01 |
| 4.6 Check | `I = 0`, `ℚ`, `(1,−1,−1,1)` | `d(u,v) = (u+v, −u−v)`, kernel = image | holds | none |
| 4.8(a) | general | `e a = e p a = −e c p = −c e p = −c e = −e c`, so `o(e) = e(a + c) = 0`; `p e = e p = e` | holds | none |
| 4.8(c) | general | `(1 − ri)(1 − ri + rpi) = (1 − ri) + (r − rir)pi = 1 − ri` | holds | none |
| 5.2 | `β_R`; `(1,1,−1,−1)` | `θ = 0`; `1 − p = 2`, `−(a + c) = 0` | holds | none |
| 5.5 | `(r, 1)`; `(i, ri)`; `p = e = 0`; `p = 0, e = 1` | (1)–(4) hold for the first two; (4), resp. (2), fails | as stated | none |
| 5.5(a)(ii), (b) | general | (2) with `f = e`, `g = 1`; `p u = 0`, `(1 − e)u = 0 ⇒ e u = 0 ⇒ u = 0` | holds | none |
| 5.6(c) | general | both sides `ē`-fixed (`ē d(y) = d(y) ē`); `p̄ g δ = f δ = d(x) f = d(x) p̄ g = p̄ d(y) g` | holds | none |
| 6.1 | `1 = 0` | previous and next of `j` are `j` | holds degree by degree | none |
| 6.2 | witness, `t = 1` | lane `−1`, cohomology in degree `0 = 1 − 1` | holds | none |
| 6.3 | `1` of odd order `n` | `ε(i) = ε(i + n·1) = (−1)ⁿε(i)` | no `ε` | none |
| 6.4(a) | signs `(1, −1)` | `ε_i·a = (−a)·ε_{i+1}` at `i = 0, 1`; `b`, `p` with `ε_{i+2} = ε_i` | intertwines | none |
| 6.4(b) extension | `j ↦ j + 1` on `ℤ/2` | `(K.extend e)_j = K_{j−1} = K_{j+1}` | agrees with the flip | none |

**Duplication audit.** By object, in the pinned Mathlib and Tau Ceti: given-bicone calculus (R02), retract criterion and contraction (C01), quiver relations (Mathlib has `Paths`, `CategoryTheory.Free`, `Quotient.preadditive`, `Quotient.linear` and no statement of the relation-satisfying subcategory; Tau Ceti's quiver files are over a field), `BinaryBiproductData` (no Tau Ceti file uses it), exactness in `A ⥤+ 𝒞` (only `ShortComplex.exact_iff_evaluation` for the whole functor category, and `Abelian (ModCat C)` by instance inference). In the roadmaps: EquivariantGlNLinkHomology §1.5 (single elimination, packaged as `TauCeti.Contraction`) and GlNLinkHomologyFunctoriality §1.3 (cites it) state a different result from 4.6(a); NoncommutativeFlatness §0.1 is `Mod C`; QuiverRepresentations §§1.1 and 3.2 exist and are over a field; no roadmap on main or at an open head names this roadmap or states paired complexes. The overlap report lists no shared roadmap, dropped id or second copy.

Overlap check: read BoundedTensorHomotopyCategories, FiniteTensorAndExactModuleCategories, SpectralSequencesAndConvergencePartII, NoncommutativeFlatness; nothing shared.

**Supplier order.** Output of the dependency check:

```
candidate: PairedComplexesAndTheCapacityDeterminant is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 158 roadmaps, 1111 edges, 0 problem(s)
```

Output of the section check:

```
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The one supplier edge (2.3, 2.8, 4.2) is the planned section, cited by layer and description and listed under its supplier as a section the package adds; the plan declares it as a `gaps` entry with the three `gap:` prerequisites. The entry is general, is stated nowhere already, and its supplier is on main; its layer is R01. Every section has a `*Needs:*` line; 39 were read against their statements and routes (C03 for two asides).

**Completeness and organisation.** Every theorem has hypotheses and a locator or a stated status; every layer has Dependencies. The six layers are the roadmap's own: they do not map one to one onto the eleven source files (Layer 2 draws on four files, Layers 4 and 5 on two each), and 1.2, 1.5, 2.3, 2.8, 3.1, 3.5, 4.2, 4.7, 5.3, 6.2, 6.3 have no file of their own.

**Downstream use.** Statements taken from the filed "Why it matters" and the plan's consumers.

- Downstream use: expansion is a homotopy equivalence (4.8(c)), 9 clauses: preadditive `C` → Mathlib `Preadditive`; `I` with `1` → Conventions; paired complex → 2.7; lanewise retracts → Mathlib `Retract`; expansion → 4.4; choices `τ`, `σ` → 2.4 with Mathlib `BinaryBiproductData`; `K(·,·)` → 2.6; `K(r)`, `K(i)` → 2.10; homotopy equivalence → Mathlib `HomotopyEquiv`.
- Downstream use: the shift map and its powers are homotopic to the identity, naturally (5.2–5.4), 7 clauses: `X` → 2.7; `σ` → 2.4; `K(X, σ)` → 2.6; `∂(1)` → 4.5; `θ`, `H` → 5.2; powers and `H_n` → 5.3 with Tau Ceti `Homotopy.idPow`; naturality in `f` → 2.10 and 5.4.
- Downstream use: `K(flip X)` is acyclic if and only if `K(X)` is (6.4(b)), 6 clauses: `I = ℤ/2` → Mathlib `ZMod 2`; binary biproducts in `C` → Mathlib `HasBinaryBiproducts`; `X` → 2.7; flip → 6.4(a); `K` with the standard choice → 2.6; acyclic → Mathlib `HomologicalComplex.Acyclic`.

No Lean statement was written: the design has no `Suggested.lean` and this lane does not elaborate.

**Copyright, licences and scope.** Eleven passages compared: the docstrings of `Blocks`, `Inter`, `Cover`, `shiftMap`, `retractEquiv`, `expandEquiv`, `Pair.expand`, `limBlocks` with 2.1, 5.5, 5.2, 4.8, 4.4, 3.2 and the Summary; Stacks Remark 3.6 with 1.1, Lemma 4.2 with 4.2, Definition 13.8 with 4.7; Bar-Natan's Lemma 4.2 with 4.6. No run of shared wording beyond standard terms; the source's vocabulary (lanes, blocks, pivot, basic) is defined in the Conventions. No table, figure or list is taken over.

Source independence: 11 passages compared with 3 sources, none shared; largest share OAI26lib, 36 of 41 locators; contents compared with the file list of OAI26lib (a Lean development, no table of contents): independent.

Research link: the README's motivation gives the Birch and Swinnerton-Dyer rank and leading-term formula for abelian varieties as the end goal, through planned roadmaps of the family; the general statements rest on the Stacks project (Homological Algebra) and Bar-Natan (2007), Lemma 4.2. The link to the end goal rests on the README and the filed text alone.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): paired complexes and all headline targets are carried by the Lean files of github.com/openai/math (read at commit a2bbc6f), unrefereed; it meets the published, personal and importance tests. Field: homological algebra. Background: Stacks project; Bar-Natan, arXiv math/0606318 (journal venue not verified from the text).

Filed text: 11 numbered sections and the unnumbered paragraphs compared; departures: R03 (§1(b), the family form under additive functors). R01 concerns the home the filed §4 names; N02 lists five library names of the filed Needs lines. Everything else is carried as the design report's table says, which was checked row by row: statuses T1/T2, "general statement" and "deduction" are as filed; filed §5's smallness hypothesis is kept and said to be unused.

## Not verifiable

- The journal reference of BarNatan07 (J. Knot Theory Ramifications 16 (2007), 243–255): only the arXiv version 1 is in the cache; the lemma number was checked there.
- Whether the source's proofs compile: nothing was built, here or by the author; the files were read as text and contain no `sorry`.
- The end goal's roadmaps: they exist nowhere yet, so what they will take from this roadmap could not be checked against them.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: the source files lie in `lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD` of github.com/openai/math; decision 1 was applied because the repository is the one it names. No refereed source states paired complexes.
- Home of the addition: the filed text names QuiverRepresentationsPartII; R01 asks for QuiverRepresentations Layer 1 (or a section of this roadmap). The triage and the design report record the same doubt.
- Licence: the filed text reports Apache License 2.0 for the repository, with the copyright placeholder unfilled; the LICENSE file itself was not opened in this review. No Lean file is written at this stage.
- Library past the pin: opened `TauCeti/CategoryTheory/Preadditive/SchurComplement.lean` and `TauCeti/Algebra/Homology/HomologicalComplex/TriangularDecomposition.lean` on the library's main branch; neither states a target of this roadmap.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "657ffbee1d7df2954e45ae8a5e6b12c110d3ff08", "job": "REV-DESIGN-PairedComplexesAndTheCapacityDeterminant", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
