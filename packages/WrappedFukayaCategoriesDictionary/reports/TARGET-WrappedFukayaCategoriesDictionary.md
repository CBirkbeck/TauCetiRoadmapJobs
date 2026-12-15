# TARGET-WrappedFukayaCategoriesDictionary: triage report

Job issue: TauCetiProject/TauCetiRoadmapJobs#34603, "[Target] Dictionary: Liouville sectors, stops and partially wrapped Fukaya categories".

**Verdict: design.** New roadmap `WrappedFukayaCategoriesDictionary`, no base, no owner. The brief is `packages/WrappedFukayaCategoriesDictionary/target.md`: 10 layers and 39 sections. It covers the 21 filed definitions plus 18 foundational sections that the filed "no gaps" rule forces, because no roadmap and neither library owns them. The cited works are in `packages/WrappedFukayaCategoriesDictionary/sources.toml` (16 entries: 15 certified arXiv texts, 1 uncertified). No `needs-references.toml` is filed.

## What was searched

- **The filed text.** The brief's copy is truncated, so I read the full issue body. It has 21 definitions in 12 layers, plus four rules: one place per notion, no gaps, a Needs line per section, and Suggested.lean.
- **Roadmaps on main and in open roadmap pull requests.** I ran `roadmaps grep` for these phrases:
  - Liouville sector, stopped Liouville, partially wrapped, wrapped Fukaya, wrapped, Liouville domain, Liouville manifold, Liouville skeleton, skeleton of, ideal boundary, ideal contact boundary;
  - linear at infinity, positive isotop, continuation element, cylindrical Lagrangian, linking dis, mostly Lagrangian, Weinstein, cocore, Lefschetz fibration, Fukaya.Seidel, thimble, Viterbo, symplectic cohomology;
  - microsupport, micro-support, singular support, microstalk, microlocal, Kashiwara.Schapira stack, perverse microsheaf, Fourier.Sato.

  I also searched for the three units that the filed text calls "planned units" of FukayaTheory: relative Pin, stable polarization and grading of Lagrangians.
- **Roadmaps the filed Needs lines name.** I ran `roadmaps show` on each. The filed Needs "WrappedFukayaCategories (stopped Liouville manifolds, skeleton, ideal contact boundary)" and "WrappedFukayaCategories (Weinstein manifolds, cylindrical Lagrangians, completion)" name a roadmap that does not exist on main or in any open roadmap pull request. They point at this target itself.
- **Supplier sections read:**
  - DGFloer §§6.0, 6.2;
  - SymplecticGeometry/ContactGeometry §§3.2, 4.1, 4.3, 4.4, 5.3, 5.6, 6.4;
  - SymplecticGeometry/CotangentLagrangian §§1.2, 2.2, 2.3, 4.7;
  - HeegaardFloer §§4.1, 5.1, 5.2;
  - FukayaTheory FK1.1, FK2.1, FK2.1a, FK9 and its Conventions;
  - HamiltonianFloerOperations §2.2;
  - DGAInfinity §§2.3–2.4, 5.2, 7.1–7.3;
  - EnhancedDerivedSheaves §0.1, E0.5, E1.3–E1.4, E5:presentability.3;
  - Hyperfunctions §§3a.1–3a.3;
  - EtaleDualityAndPerverseSheaves Layer 2 and §3.5;
  - GeometricTopology §§1.3, 1.3.1; CerfTheory §3.2;
  - SchemeAndStackFoundations §1.18.
- **Open roadmap pull requests.**
  - #2270 (the InfinityCategoryTheory family): I read the InfinityTopoi and HypercompletenessAndCoherence READMEs with `roadmaps show --pr`.
  - #3788 (LocalizationOfDGCategories): I read its README.
  - I checked `merge-order/ORDER.txt` for both.
- **Board.** I read the packages under review, the list of open-PR packages, and the sibling target issues #34602 and #34604–#34611. I also read the EmbeddedContactHomologyDictionary target (#34737), which shares suppliers.
- **Libraries.**
  - Tau Ceti at the pin: `TauCeti/Geometry/Symplectic/Liouville/*`, `…/Lagrangian/*`, `TauCeti/Geometry/Contact/*`, `TauCeti/CategoryTheory/Enriched/*`.
  - Mathlib: `Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`, manifolds with corners, `TopologicalSpace.Opens`.
- **Sources.** I fetched 15 texts through the sources service, all from arXiv. KS90 is a paywalled book with no legal open copy. It is cited by locator only, and the locators were checked against the quotations in Gui23 and CKNS (see below).

## What was found

### Ownership: nobody owns any filed notion

- Every phrase above returned no match on main or in an open roadmap pull request, with these exceptions:
  - "Weinstein" hits Scholze–Weinstein only.
  - "Lefschetz fibration" hits FourManifolds, whose fibrations are topological and 4-dimensional.
  - "cocore" hits smooth handles in GeometricTopology, FourManifolds and SkeinLasagnaModules.
  - "linking dis" hits only the unrelated phrase "graphs linking distinct completions" in #3027.
  - "singular support" hits unrelated uses in #2772, #4352 and #4629.
- Tau Ceti has these, at the pin:
  - Liouville domains and completions (`TauCeti.IsLiouvilleDomain`, `TauCeti.IsLiouvilleCompletion`);
  - affine functions linear at infinity with constant slope (`TauCeti.IsLinearAtInfinity`, which is narrower than §1.3);
  - Lagrangian, exact Lagrangian and Legendrian embeddings;
  - real polarizations, which are involutive, so narrower than §5.3;
  - the Maslov index of totally real loops.

  It has no sector, stop, skeleton, Weinstein structure, microsupport or Fukaya category.
- Mathlib has the signature of a real quadratic form (`sigPos`, `sigNeg`), and nothing else relevant.
- The three filed "planned units" of FukayaTheory (grading of a Lagrangian, relative Pin structure, stable polarization) are planned nowhere. FukayaTheory FK1.1 has only compact oriented branes with relative spin structures.
- Sheafification of presheaves of ∞-categories on a topological space has no owner on main.
  - InfinityTopoi §8.2.2 (open PR #2270) states `𝒞`-valued sheaves on a site, but not sheafification in `Cat∞`.
  - SchemeAndStackFoundations §1.18 stackifies groupoid-valued fppf stacks only.

  So §10.1 is stated in this roadmap, with #2270 as an optional supplier.

### Consolidation: no overlap with sibling targets

- **EmbeddedContactHomologyDictionary (#34737)** shares suppliers (ContactGeometry, Tau Ceti Liouville carriers) and the phrase "open book". It states no sector, stop or Fukaya category. Its own triage records the same split.
- **DonaldsonThomasDictionary (#34608)** shares the source GS26. It owns d-critical loci and the DT perverse sheaf, which are different objects from the perverse microsheaves of §10.5.
- **TriangulatedGenerationAndDecompositionsDictionary (#34611)** owns generation of an `A∞`-category. That notion came from GPS24a. This roadmap states no generation notion: generation by cocores and linking disks, and by thimbles, is a cited theorem here.
- No other sibling (#34602, #34604–#34607, #34609, #34610) mentions Liouville, Fukaya or microsheaf notions.

### Where each filed definition goes

| Filed definition | Section |
|---|---|
| Liouville sector | §3.1 |
| Stopped Liouville manifold | §4.1 |
| Product of stopped Liouville manifolds | §4.3 |
| Partially wrapped Fukaya category | §6.5 |
| Linking disk | §6.6 |
| Kashiwara–Schapira stack (and its polarized version) | §10.2 (§10.3) |
| Microsupport | §9.1 |
| Microstalk | §9.4 |
| Perverse microsheaf | §10.5 |
| Sheaf category with prescribed microsupport | §9.2 |
| Relative skeleton | §4.2 |
| Cocore disk | §2.2 |
| Hamiltonian linear at infinity | §1.3 |
| Convex completion | §3.4 |
| Continuation element | §6.3 |
| Fukaya–Seidel category | §8.2 |
| Mostly Lagrangian subset | §1.5 |
| Inclusion of Liouville sectors | §3.3 (stopped part in §4.1) |
| Pushforward functor | §6.7 |
| Künneth functor | §7.2 |
| Lefschetz fibration | §8.1 |

The 18 added sections are §§1.1, 1.2, 1.4, 2.1, 2.3, 3.2, 3.5, 5.1–5.3, 6.1, 6.2, 6.4, 7.1, 9.3, 10.1, 10.3 and 10.4. Each one states a notion that a filed Needs line uses and that has no owner.

## Why the verdict is design

- Nothing is owned elsewhere, so the verdict cannot be `extend` or `duplicate`.
- The notions form one coherent dictionary on one geometric setting (Liouville manifolds and their microlocal sheaf categories). It is consumed by four census papers: GPS24a, GPS24b, GS26 and HS26.
- The filed scope needs corrections, listed below. None of them changes the subject of the roadmap.
- Splitting off the sheaf strand (Layers 9–10) was considered. The two strands share only §1.5 (mostly Legendrian subsets) and §5.3 (stable polarizations), and the filed "one place per notion" rule keeps those in one roadmap. The design may still split the strands if the census consumers do.

## Catches in the filed text

Witnesses are given as `<source id> line N` in the cached texts read.

1. **Liouville sector, Check 2 is false.** It says `N = [0, ∞)` gives the half-plane. But `T*N` with its tautological form is a Liouville manifold only for compact `N`.
   - GPS20 line 373 (Example 2.3) is stated for a compact base.
   - The sector example needs a compact manifold with boundary: GPS20 line 470 (Example 2.7).
   - The half-plane is a sector with the radial Liouville field: GPS20 line 827 (Example 2.27).
2. **Liouville sector, Check 3 is wrong.** It pulls `I` back from the first factor of `X × Y`. That function is not linear at infinity on the product, and a product of sectors needs corner smoothing: GPS20 lines 637–660 (Lemma 2.21 and its proof) and line 546 (Remark 2.12).
3. **Convex completion, Check 2 is false.** It says `T*[0, ∞)` completes to `T*ℝ = ℂ`.
   - Convex completion uses the radial form, `α = ½`: GPS20 lines 855–857.
   - The `α = 1` completion attaches a cotangent end and gives an open sector, not a convex one (`T*Bⁿ` becomes `T*ℝⁿ`): GPS20 lines 868–877 (Remark 2.30).
   - `T*[0, ∞)` is not a sector in the first place (catch 1).
4. **Stopped Liouville manifold, Check 3 needs `M` closed**, for the same reason as catch 1.
5. **Product stop.** GPS24a defines the product stop for stopped Liouville manifolds: GPS24a line 299, (1.5). The filed half-plane formula is not in any source read, and I could not derive it, so it is dropped. The design may restore it as a Check.
6. **The Kashiwara–Schapira stack is ∞-categorical in the papers.**
   - Gui23 line 6280 (Definition 10.1.1) stackifies 1-categories, and Gui23 line 6297 (Remark 10.1.3) notes that the triangulated structure is lost.
   - NS20 line 1105 (§6) sheafifies in `Cat∞`. NS20 lines 1127–1160 (Remark 6.1) explain why the sheafification is taken in `Cat∞`.
   - This is why §10.1 exists.
7. **Perverse microsheaves are defined through microstalks**, not through local perverse sheaves.
   - The definitions are CKNS line 1384 (Definition 6.12) and line 1435 (Definition 6.16).
   - That they form a t-structure is CKNS line 1390 (Theorem 6.13).
   - Local representation by perverse sheaves is the comparison in CKNS line 1356 (Theorem 6.11) with line 1328 (Proposition 6.9).
   - The microstalk used is CKNS line 109 (Corollary 1.3).
   - So the definition needs no analytic perverse t-structure. No roadmap owns one: EtaleDualityAndPerverseSheaves §3.5 is algebraic only.
8. **Lefschetz fibrations come in two models.**
   - GPS24a lines 566–575 (footnotes 4–5) define the Fukaya–Seidel category through the handle model: GiP17 line 99 (Definition 1.9) and line 881 (Definition 6.3).
   - Seidel uses exact Morse fibrations: Sei01 line 92 (§(2b)).
   - §8.1 states both models and cites their comparison.
9. **Theorems inside the filed definitions.** These filed clauses are theorems, now cited as remarks:
   - "the thimbles generate" the Fukaya–Seidel category;
   - "independent of the choices up to isomorphism" for linking disks (GPS24a lines 2580–2601);
   - "these become invertible in the wrapped category is a theorem" for continuation maps.

   The theorems cited instead are GPS24a line 409 (Theorem 1.10, the wrapping exact triangle), line 475 (Theorem 1.13, generation) and line 594 (Theorem 1.20, stop removal).
10. **Microstalk normalization.** The filed shift "by the index of the Lagrangian triple" fixes the shift only up to a constant depending on the point. Gui23 line 999 (1.4.3) defines the index, and line 1003 (Proposition 1.4.1) compares test functions. GPS24b line 1077 (§4.4) fixes the constant only "using the index". §9.4 fixes it so that the microstalk at a zero-section point is the stalk. I checked this by hand with `ω = dλ = dξ ∧ dx` on `T*ℝ`:
    - `k_ℝ` at `(0, 0)` gives the stalk `k` for both `φ = ±x²/2` (index `∓1`, shift cancels `RΓ` in degree 1 or 0);
    - `k_{[0,∞)}` at `(0, ξ > 0)` gives `k` with index `0`.

    The design must confirm this against KS90 §7.5, which was not read.
11. **No tensor product of `A∞`-categories.**
    - GPS24a line 319 (footnote 1) reads `W(X) ⊗ W(Y) → W(X × Y)` as an `A∞`-bilinear functor in the sense of reference [53].
    - Reference [53] is Lyubashenko, GPS24a line 5956.
    - The notion is Lyu15 line 526 (§0.25).
    - The filed Need "DGAInfinity (tensor products of `A∞`-categories)" names something DGAInfinity does not state. Its §2.1 builds the tensor product of two `A∞`-algebras only for a chosen diagonal of the associahedra, and it has no tensor product of `A∞`-categories and only one-entry functors (`roadmaps show DGAInfinity`, §§2.1, 2.3). GPS24a needs no tensor product, so the Need is replaced by §7.1.
12. **The filed "planned units" of FukayaTheory are unplanned** (see Ownership). This is why §§5.1–5.3 exist.

**Sign convention.** GPS use `ω(X_H, ·) = −dH` (GPS20 line 385, (2.1)), opposite to Tau Ceti and DGFloer. §3.1 states the sector condition through the oriented characteristic foliation, which uses `ω` only. The orientation Check there was worked out in both conventions.

**Linking disk.** §6.6 gives two equivalent descriptions:
- the front picture, GPS24a lines 2561–2569 and Figure 9 (line 2558);
- the cotangent fibre over a zero of a cancelling pair of coupled Weinstein handles, GPS24a lines 2570–2601.

## Self-corrections before submission

My first draft of target.md had errors that I fixed on re-reading the sources:
- the sign of `X_I` in the §3.1 orientation Check;
- a false Check in §5.2: a `ℤ`-graded Lagrangian is orientable, so the `ℝP²` example was wrong;
- a doubtful unit Check in §7.1;
- a wrong claim in §6.6 that the linking disk is a compact brane;
- the theorem numbers 1.10 and 1.20 in GPS24a;
- an HS26 locator (§3.8: HS26 line 876);
- a GPS20 lemma wrongly attributed to GPS24a: §6.5 now cites GPS24a Lemma 2.16.

## Suppliers, including open pull requests

Every supplier and its sections are listed in target.md under "Suppliers". Two are in open roadmap pull requests that are not in `merge-order/ORDER.txt`. Both are optional:
- **LocalizationOfDGCategories** §4, open PR #3788: only for comparing `W(X, 𝔣)` with Toën localization. Without it, §6.5 uses DGAInfinity §7.3.
- **InfinityCategoryTheory/InfinityTopoi** §8.2.2, open PR #2270: `𝒞`-valued sheaves for §10.1. Without it, §10.1 states the sheaf condition itself.

No supplier is on the board only. There are no gaps: every unowned notion is a section here.

## Sources

- **Certified.** 15 works, all read in their arXiv versions through the sources service: GPS20, GPS24a, GPS24b, Gui23, NS20, CKNS, GS26, HS26, Eli18, GiP17, Sei00, Sei01, Syl19, AS10 and Lyu15.
- **Published versions.**
  - The DOIs of GPS24a, GPS24b and HS26 are the ones the filed target gives.
  - The DOIs of GPS20, CKNS, GS26, GiP17, AS10 and Syl19 come from the sources service.
  - The venues of Eli18 and Sei01 are not recorded by the service and are marked unchecked.
- **KS90 is uncertified.** It is paywalled, has no legal open copy, and is cited by locator only. Its five locators are as quoted:
  - Definition 5.1.2: Gui23 line 486;
  - §A.3: Gui23 line 995;
  - Proposition 7.5.3: Gui23 line 1003;
  - Definition 7.5.4: Gui23 line 1008;
  - Definition 10.3.7: CKNS line 1320.

  Every definition that cites KS90 also has an open locator.
- `sources check` on the manifest reports 0 problems.

## Untrusted text

No text in the issue, the pull requests read, the board packages or the fetched sources contained instructions addressed to the worker.
