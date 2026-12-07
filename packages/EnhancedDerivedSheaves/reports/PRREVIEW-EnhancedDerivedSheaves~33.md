# Review of EnhancedDerivedSheaves (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `f141f54`. Accepted. The change moves two sentences out of the *Needs:* lines of §§0.1 and 0.2 and makes them prose. This removes the stated-need cycles 0.1 ↔ 0.2 and 0.1 ↔ E1.3 and drops no need, item, layer or statement. The §§0.1–0.2 source locators, the citations in the two edited lines, the dependency order and the elaboration all check out. There are three small corrections (one of them on untouched text) and no format notes; none blocks, and nothing is left for a human to decide.

## C01 — The two moved sentences begin "These generic foundations" and "This construction", and what those phrases refer to is no longer next to them

Each sentence now stands alone between two items, so a reader has to search for what is said to precede what. In §0.1 (line 314), the paragraph just before it ends "Sections 0.1–0.2 are joint: …", so "these generic foundations" no longer follows the E0 list it named. In §0.2 (line 351), the sentence sits directly before the bold item on the ordinary tensor product of étale module sheaves, so it can be read as a remark about that item rather than about the K-injective and K-flat replacements.

Naming the subject fixes both: "The E0 foundations precede the ringed-site construction here; its quasicategorical realization …" and "The K-injective and K-flat replacements precede the enhanced category of Section 0.1." The first half of line 314 also repeats the Layer 0 introduction (line 294), so the author could keep only its E1.3 clause.

## C02 — Another open revision of this roadmap conflicts with this head, and the description does not say which is rebased

Pull request #1330 (EnhancedDerivedSheaves E1.6, consuming §0.3's regularity criterion) conflicts with this head in `TauCetiRoadmap/EnhancedDerivedSheaves/README.md` and `Suggested.lean`. This pull request does not touch `Suggested.lean`, and `main` has not changed the folder since `f141f54`, so #1330 already conflicts with `main` in both files and has to be rebased in any case. Its §0.1 and §0.2 *Needs:* lines (lines 444 and 458 of its README) are older forms of the two lines changed here. One sentence in the description would settle the order, for example: "the open revision of EnhancedDerivedSheaves for E1.6 is rebased on this one".

## C03 — Untouched text: §0.3's derived-limits *Needs:* paragraph and Layer 0's Dependencies still contain forward pointers like the two this change moves

The *Needs:* paragraph of §0.3's derived-limits item (line 427) ends with "The replete-topos completion refinements in E4 follow this module comparison." Layer 0's Dependencies (line 479) says "E1 supplies the explicit comparison adapters and E4 the ringed-topos completion extension". Yet E1 and E4 consume Layer 0: E1.3's *Needs:* (line 539) lists Sections 0.1–0.2. Neither sentence creates a cycle. Through their stated needs, E4.1–E4.5 reach §§0.1–0.2 (via E1.3 and E1.4) but never §0.3. A reader or tool that takes need statements literally would still record the edges §0.3 → E4 and Layer 0 → E1, E4.

A separate pull request could move the E4 sentence to just after the *Needs:* paragraph. It could also reword the Dependencies sentence to say that E1 and E4 build on this layer.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.2 K-injective resolutions in a Grothendieck abelian category (Stacks 079P), cited by §0.1's edited *Needs:* | ℤ/4-modules, `K = (… → ℤ/4 →2 ℤ/4 →2 …)`; zero category | K acyclic with injective terms; `id_K` not null-homotopic (2ℤ/4 not a summand), so K not K-injective; zero category: every complex K-injective | holds; "injectives need not be K-injective" witnessed | none |
| §0.1 `hasDerivedCategory`, `locallySmall_localization_quasiIso` (uses §0.2) | `ModuleCat.{u} ℤ`, prime p | Homs in `Type u` (instance) vs `Type (u+1)` (standard); `Ext¹(ℤ/p, ℤ) = coker(p : ℤ → ℤ) = ℤ/p`; `Ext⁻¹ = 0` | matches the §0.1 Check | none |
| §0.1 enhanced category, Checks of the item whose *Needs:* changed | A in degree 0; f = id, f = 0 | `Cone(f)^{−1} = A`, `Cone^0 = A`, d = f; id: acyclic; 0: `H^{−1} = H^0 = A`; `H^{−1}(A[1]) = A` | Checks true | none |
| §0.2 K-flat replacement (Stacks Lemma 21.17.11) | Λ = ℤ/4, K = ℤ/2[0] on a point | `P = (… →2 ℤ/4 →2 ℤ/4) → ℤ/2` surjective quasi-iso; `P ⊗ ℤ/2` is ℤ/2 in each degree ≤ 0 | matches the §0.2 Check | none |
| HA Def 1.3.5.8, Props 1.3.5.9, 1.3.5.21 (§0.1 locators) | empty site; point site | empty site: Mod trivial, Grothendieck abelian, D(A) zero, presentable; point: D(R-Mod) | sources support §0.1 as written | none |
| Order the moved sentences state: §0.2 → §0.1 → E1.3 | stated needs at `f141f54` and at head | base: 0.1→{0.2, E1.3}, 0.2→{0.1}, E1.3→{0.1, 0.2}: 2 cycles; head: 0.1→{0.2, E0.3–E0.8}, 0.2→none: 0 cycles | cycles removed, no need lost | none |
| §0.3 pointer "E4 follow" (C03) | needs closure of E4.1–E4.5 | each reaches §§0.1–0.2 only (via E1.3, E1.4); none reaches §0.3 | no cycle | C03 |

- Source locators checked against the text: 15 for §§0.1–0.2: HA §1.3.5, Def 1.3.5.8, Props 1.3.5.9, 1.3.5.21 and 4.1.7.4 (p. 486); StacksInjectives Thm 19.12.6 (079P); Stacks Cohomology on Sites §21.17, Lemma 21.17.11 (06YS) and §21.19; Stacks Modules on Sites §18.26 (03EK), Lemma 18.26.1 (0GMW, p. 34), §18.27 (04TT), Lemmas 18.27.1 (03EM, p. 35) and 18.27.7 (03EP, p. 37). Witness lines: HA lines 4532, 4739, 4743, 4874, 18568–18583; StacksInjectives line 883; Cohomology on Sites lines 1342, 1605; Modules on Sites lines 1580, 1618, 1630, 1710. The §§0.3–0.4 locators fall outside the change; eight More on Algebra tags of §0.3 were spot-checked, and all are at their stated numbers.
- Library declarations opened at the pins: the 10 Tau Ceti names in the two edited *Needs:* lines, read in their source files (`TauCeti.dgNerve`, `TauCeti.dgNerve.quasicategory`, `TauCeti.dgNerve.homotopyCategoryEquiv`, `TauCeti.dgNerve.rightMappingSpaceIso`, `CochainComplex.IsKFlat`, `CochainComplex.kFlatResolution`, `CochainComplex.exists_quasiIso_isKFlat_sheafOfModules`, `TauCeti.HasKInjectiveResolutions`, `TauCeti.kInjectiveReplacement`, `CochainComplex.rlp_monomorphisms_inf_quasiIso_iff_of_isZero`); the 8 Mathlib names in §0.2's line and `CochainComplex.IsKInjective`, checked with `#check`, all elaborate.
- Cross-roadmap and internal citations resolved: DerivedModuleAlgebra §0.I.1 and §0.2 (on main); E0.3, E0.4, E0.6, E0.8, E1.3, *dgNerve_shift_cone_comparison*, *IsPresentable* (this README); BordismFormalGroups F6.5 and the cited SchemeAndStackFoundations sections are unchanged at this head.
- The record: layers, headings and items at `f141f54` and at head are identical apart from the two sentences moved; no Lean declaration changed.
- Dependency check: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The automatic checks all pass. `Suggested.lean` elaborates with `lake env lean` and gives 10 `sorry` warnings and no errors. Each elaborated type keeps its section binders (`[Category A] [Abelian A] [IsGrothendieckAbelian A]`, or `[Category C] [MonoidalCategory C]`).

Overlap check: read DerivedModuleAlgebra (main), QuasicoherentSheavesOnPrestacks and DerivedInfinityCategories (open). Module K-injective and K-flat replacements and module completion are owned by DerivedModuleAlgebra and cited here. QuasicoherentSheavesOnPrestacks consumes `D∞` from this roadmap. K-injective resolutions in a Grothendieck abelian category and the dg-nerve derived ∞-category are owned by this roadmap (§§0.1–0.2, on main). DerivedInfinityCategories 6.3.1 and 6.5.1 restate them without citing it, which is a matter for that pull request.

Downstream-use check: not run (a review of the change).

Source independence: changed passages only. 2 passages compared with 4 sources (HA §1.3.5, StacksInjectives §19.12, Stacks Cohomology on Sites §21.17, Stacks Modules on Sites §§18.26–18.27); no wording shared. The largest share is the Stacks project, 43 of 68 parenthetical citations. No layer was added, removed or reordered, so contents were not compared.

Research link: Layers E2 and E4 (replete-topos limits, hypercover descent, completion and reconstruction) are those of Bhatt–Scholze, The pro-étale topology for schemes (2013), §§3–5. h-descent on perfect schemes (E2.8) is from Bhatt–Scholze, Projectivity of the Witt vector affine Grassmannian (2017). The basis is the README Summary and the sources BS-proet and BS17.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
