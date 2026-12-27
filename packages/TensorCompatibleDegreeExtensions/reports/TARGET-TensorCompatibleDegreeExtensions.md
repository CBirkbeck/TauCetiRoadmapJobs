# Triage report: TARGET-TensorCompatibleDegreeExtensions (board issue #46285)

**Verdict: design.** Name TensorCompatibleDegreeExtensions, kept as filed. No base, no owner.

This is Part I of a new family. No roadmap, pull request, board package or library states carpets, their calculus or the extension statement. The open Part II (#46373) continues this part and is not a merge. Every supplier brief on the board already lists this target as its consumer.

I read the whole filed text (`packages/TensorCompatibleDegreeExtensions/filed.md`) and the full body of #46373 as data. Nothing in them asks for an action outside the job, so nothing is suspicious.

## Searches

**Names and vocabulary.** These ran on main and at every open roadmap pull request head through `roadmaps grep`:

- `ArithmeticSystemsOnShiftedLattices`: no match on main or in any open pull request.
- `carpet`: only SelfAffineCarpets (#3909), a homonym (Bedford–McMullen fractals).
- `grid rule`, `extension of the degree`, `tensor compatib`, `slope law`, `right cylinder`, `rank lattice`: no hit on these objects. The hits are unrelated uses: sampling rules, Néron extensions, tensor compatibility of fibre functors, finite-rank ℤ-lattices.
- `convolution of (the )?slope`: no match.
- `tensor product of semistable | semistable.*tensor product | polygon of the tensor | slope of the tensor product | maximal slope of the tensor`: the only hit on these objects is SlopesOfHermitianVectorBundles §4.4 (main, nested under RiemannHypothesisForDirichletLFunctions). It states classical bounds for μ̂_max and μ̂_min of a tensor product of Hermitian vector bundles. That is a comparison for (2.13), not an owner. The other hits are p-adic Hodge theory.

**Board packages.** Searched with `/usr/bin/grep` over `packages/*/filed.md`, `target.md` and `README.md`:

- `carpet` occurs in our filing, in SlopeLawsAndMaximisersPartIII's filing (as a locator, C03/Carpet/Win/Ultra.lean, for Part II material), and in the briefs of CoherentArithmeticCategories (I, II, IV, V), PlacesAndFreshTiltsPartII, PositivePrimitiveCategoriesOfDiagrams, SlopeLawsAndMaximisersPartIII, TensorAbelianEnvelopes and TensorAbelianEnvelopesPartII. Each of those names this target as a neighbour or consumer and plans no carpet.
- `ArithmeticSystemsOnShiftedLattices` occurs in 22 filings and 18 briefs. Every brief that reached it records that it exists nowhere: AbelianCategoriesWithLength C2, SlopeLawsAndMaximisers C2, SlopeLawsAndMaximisersPartII C5, GaussianFamiliesOfFlags C1 (the last read from the board commit 66efd62).

**Pinned Tau Ceti.** No rank lattice with a degree, seed, cylinder action, slope law, convolution order or "carpet". The only declaration the filing uses is `TauCeti.IsSubmodular` (Order/Lattice/Submodular.lean), found.

**Pinned Mathlib.**

- Found and recorded under Suppliers:
  - `SymmetricCategory`;
  - `MonoidalPreadditive` with `tensor_add`, `add_tensor`, `tensor_zero` and `zero_tensor`;
  - the `PreservesFiniteBiproducts` instances for `tensorLeft` and `tensorRight`;
  - `leftDistributor` and `rightDistributor`;
  - `whisker_exchange`, `tensorHom_def`, `braiding_leftUnitor` and `braiding_rightUnitor`;
  - `BinaryBicone`, `BinaryBiproductData` and `isBinaryBilimitOfTotal`;
  - `biprod.braiding`, `biprod.associator` and `Functor.mapBiprod`;
  - `Dilation`, `LipschitzWith.of_dist_le_mul`, `Isometry.of_dist_eq`, `Isometry.injective` and `Real.sSup_empty`.
- Absent: a strict monoidal category class. The only `Strict` class in CategoryTheory is `Bicategory.Strict`.

## Consolidation

I compared the target by mathematical object with every open target and design in the brief's list:

- **TensorCompatibleDegreeExtensionsPartII (#46373).** Its full issue body was read (gh, read-only). It plans trials, tilts, requests, ballots and winners, (K), (X), (Cn), (Pe), limits of ballots along an ultrafilter and lexicographic maxima. It cites Part I and restates none of it. Its citations of Part I by filed number: (1.2) ×3, (1.4) ×5, (2.1), (2.3)–(2.8), (2.11) ×6, (2.13), (2.14) ×4, (2.15), (3.1)–(3.9), (4.2) ×5, (4.3) ×3, (4.4), (4.5), (4.6) ×4, (4.8) ×4, (5.1), (5.2). Its "Owned elsewhere" names Part I (1.1)–(5.4). Hence C1: keep the filed numbers.
- **TensorAbelianEnvelopes I–VIII.** They treat tensor products and products of subobjects on additive categories with cuts. TensorAbelianEnvelopesPartVIII (1.4) is about biproduct diagrams in that setting (M(A), products of subobjects), not seeds. Comparisons only. TensorAbelianEnvelopes' own brief lists this target as a consumer that has "its own rectangles … in lattices with an action".
- **CoherentArithmeticCategoriesPartIV.** Its integrality is pole 0, and its brief's C10 records the parallel notion (2.9) here: "neither part cites the other". The other parts of CoherentArithmeticCategories, FunctorsOnRankUltraproducts I–V, RecordingOnMatchedPairs I–II, PositivePrimitiveCategoriesOfDiagrams, OppositeLengthCategories and PlacesAndFreshTilts I–II: other structures, no carpets.
- **SlopeLawsAndMaximisers I–III, AbelianCategoriesWithLength I–IV, GaussianFamiliesOfFlags, ContinuousRankLatticesAndFiltrations I–IV.** Suppliers or comparisons. Their briefs name this target as the planner of degree extensions.

So there is no overlap that two designs would plan twice. Verdict `design`, not `merge-into`.

## Suppliers, checked where they stand

- **ContinuousRankLatticesAndFiltrationsPartIII** at #7443 (`roadmaps show`). Read in full:
  - 2.1(b), (e) (rel ≥ 0, rel = val(a ⊔ b) − val(b), monotonicity);
  - 2.2(a) (rd = rel + rel), 2.2(b), 2.2(f);
  - 2.3(a) (0 ≤ val ≤ val(⊤));
  - 3.1(a), (b) (equal-length and rel ≤ 0 criteria);
  - 3.2 (modularity);
  - 4.1 (metric lattice with complete metric = real-valued lattice);
  - 5.3(b) (closed sublattices, intervals).

  All match the filed uses.
- **ContinuousRankLatticesAndFiltrations** at #6941: §1.1 `IsContinuousRankLattice`, §1.3(d) (complete lattice), and §1.3(e) (the interval [b, a] with val − val(b) is a continuous rank lattice). The last replaces GaussianFamiliesOfFlags §1(d)(3) in (2.12), since GaussianFamiliesOfFlags' brief marks its own 1.4 "cited" from CRLF §1.3(e) and CRLF III §5.3(b).
- **The source's rank lattice.** HeckeWeil/AR/LatticeDefs.lean, class `RankLat`: a `CompleteLattice` with monotone modular `len`, `len ⊥ = 0`, strict monotonicity, a metric equal to d₁, and completeness. By CRLF III 4.1 with CRLF §1.3(d), that is a continuous rank lattice (C3).
- **Board briefs** (local `packages/*/target.md`):
  - AbelianCategoriesWithLengthPartIII: ids 1.1(a)–(i) = filed §1, and its C3 fixes the setting on Mathlib's `Preadditive`. Its Consumers list this target with §§1(a)–(c), (f), (h), (i), exactly the filed citations.
  - SlopeLawsAndMaximisers: C1, ids 1.N for filed §N with N ≤ 4. Its Consumers list this target with the Conventions, §1(a), (c), (f), (g), §3(a), (d)–(g), exactly the filed citations.
  - SlopeLawsAndMaximisersPartII: C2, §1 → 1.1, §2 → 1.2, §5 → 3.5. Its Consumers list this target with §§1(a), 1(b), 2(a), 2(b), 5(a)–(c), exactly the filed citations.
  - AbelianCategoriesWithLength: Consumers, §4(a), (b). Here that is only a comparison (C4).
  - TensorAbelianEnvelopes, TensorAbelianEnvelopesPartII: comparisons (C4).
- **Merge order.** CRLF at 6, CRLF III at 7, RankAndOrderOfVanishing at 61. AbelianCategoriesWithLength (I, III), SlopeLawsAndMaximisers (I, II), TensorAbelianEnvelopes and GaussianFamiliesOfFlags are not in it.

## Check of the filed mathematics

I followed these routes and found them complete:

- **(2.5).** Support of σ_D in {0} (SlopeLawsAndMaximisersPartII 3.5(c) at t = 0), with mass rk A and moment D(⊤), is exactly "total A = 0 and D ≤ 0 on regular cuts".
- **(3.10).** The lemma: D(r) + D(p^*x) ≤ D(r ⊓ p^*x) + total C, with r ⊔ p^*x = ⊤ by (3.3), gives D(x) ≤ D(r ⊓ p^*x). And r ⊓ Ker q = ⊥ from len(q_*r) = len r. Both applications check, (inl, inr, fst, snd) and (inr, inl, snd, fst), the second because total B = total A ≤ D(Γ_f).
- **(4.1)(c).** rel(⊤, u(f^*y)) = k·rel(f_*⊤, y) = rel(g_*⊤, v(y)) = rel(⊤, g^*v(y)), by (C1) in P and in Q. With u(f^*y) ≤ g^*v(y) and strict monotonicity, the two are equal.
- **(4.8).** The strip and elbow formulas follow from (4.7) on a modular lattice (CRLF III 3.2). total 1 = 0 uses 1 ⊗ 1 = 1, so it needs strictness. That is why G1 adds the axiom (C8) for non-strict bases. M3 Definition 5.30 asks for the same invariance (p. 499).
- **(E) is not vacuous.** Take the skeleton of finite-dimensional ℚ-vector spaces. Its objects are n ∈ ℕ, the tensor product is the Kronecker product with lexicographic indices (strictly associative and unital), and the braiding is by commutation matrices. Put subspace lattices on it with len = dim and D = 0. This is a carpet, and it is an input with N = all objects. All slope laws are point masses at 0, and purity makes the masses match, so it is upper. Hence (E) holds there with Q = P (Risks R3).

## Generality (principle 3)

- **G1.** Carpets over a non-strict Mathlib symmetric monoidal preadditive category, with associators and unitors acting as moves with constant 0. The filed strict form is the special case, where the axiom is automatic by (3.4).
- **G2.** (5.5) needs (E) only at the given S.
- **G3.** Universes are free; the source's `Type 1` is an encoding.

Each is in target.md with its reason and cost. The filed (5.5) stays a final target.

## Sources

- **OAI26RHE.** paper.pdf at commit 25d68c0, fetched through the service (author-page, certified, sha256 295c550c…). The page markers equal printed pages: the running head "500 The Riemann hypothesis …" sits under marker 500, and "… 507" under marker 507. Located by title:
  - Theorem 5.29: OAI26RHE line 25499, p. 499;
  - Definition 5.30: line 25521, pp. 499–500;
  - Definition 5.31 and Proposition 5.32: lines 25534 and 25540, p. 500;
  - Definition 5.38: line 25870, pp. 506–507;
  - the hypotheses and Theorem 5.39: lines 25883–25894, p. 507;
  - Definition 5.40 and the paragraph before it: lines 25903–25909, p. 507.

  The invariance under structural identifications used for G1 is at OAI26RHE line 25526 (p. 499).
- **OAI26lib.** Keyed by C03/Carpet/Defs.lean (sha256 f0027c9c…). Standard, Studio, Map, Block, Cylinder, Grid and Embedding were fetched at the same commit into scratch manifests. Map.lean needed one retry after an HTTP 503.
  - In the extractions, file line = extraction line − 4. Spot checks of the filed file lines:
    - transport at Defs 10–12;
    - `Studio` at 14–54;
    - `CarpetData` and `Carpet` at 68–93;
    - the derived cuts at 102–124;
    - `Split`, `Move`, `Glide`, `Neutral`, `Sym`, `Pure`, `Grid`, `Input` at 126–176;
    - `Upper` at 180–184;
    - `Emb` and `Emb.Better` at 188–205;
    - `Theory` at 208–210;
    - Standard: `Integral`/`Standard` at 43–54 and `Ready` at 58–60;
    - Grid: `strip` at 22, `total_one` at 154, `Input.ready` at 238;
    - Cylinder: `Scales` at 23;
    - Embedding: `extend_ready` at 144–147.

    All match.
  - `sorry`, `admit`, `axiom`, `opaque` and `native_decide` occur in none of the eight files.
- **Already cached and located, not restated.** HeckeWeil/AR/LatticeDefs.lean, C03/Slope/DegDefs.lean and LawDefs.lean, ShaFiniteness/Flags/Interval.lean, Cat/Builder/Seed.lean and PreaddPlus.lean.
- The manifest passes `gates.manifest_text_problems`. No text is missing, so there is no `needs-references.toml`.

## Points the design must not miss

- **C1.** Five layers, sections n.m = filed (n.m). Part II depends on these numbers.
- **C3.** Replace ArithmeticSystemsOnShiftedLattices by CRLF §1.1, §1.3(d) and CRLF III 4.1.
- **C4.** TensorAbelianEnvelopes I/II, GaussianFamiliesOfFlags and AbelianCategoriesWithLength §4 are comparisons, not *Needs*.
- **C7.** No choice in the slope law of an interval.
- **C11.** Most of (1.2)–(1.3) is Mathlib once the base is a Mathlib category.
- **C12.** RankAndOrderOfVanishing §§7, 9, 10(b) do not exist at #7620. The relevant statement is §5.4.

## Consumer census

Searched `packages/*/filed.md` for the full name: no other filing cites this target. `gh search issues "TensorCompatibleDegreeExtensions" --match body` in TauCetiProject/TauCetiRoadmapJobs returns only #46285 and #46373.
