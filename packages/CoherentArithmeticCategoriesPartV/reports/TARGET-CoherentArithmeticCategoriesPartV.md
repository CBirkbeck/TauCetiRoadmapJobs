# Triage report: TARGET-CoherentArithmeticCategoriesPartV (board issue #45716)

**Verdict: `part-ii`.** Name CoherentArithmeticCategoriesPartV. Base CoherentArithmeticCategories
(Part I, board target #45712, triage submitted, no brief on the board's main). No references
request: both sources are legal, fetched and certified.

## What was read

- The whole filed text (`packages/CoherentArithmeticCategoriesPartV/filed.md`): §§1–4, (1.1)–(4.8),
  with the Scope, statuses, "Owned elsewhere", Notation, Route, Compare, "Against M3", Needs and
  Source paragraphs, Why, Known sources and Licence. The board issue body was saved as data and is
  the same text.
- The sibling issues of the family, as data:
  - Part I #45712: §§1, 3 in full (the items this part cites), the rest by heading;
  - Part IV #45715: §§2–5 in full;
  - Part III #45714: scope.
- The sibling brief and report of Part II (`packages/CoherentArithmeticCategoriesPartII/`). Its
  conventions (C1, C2, C5, C7) are reused.
- The supplier briefs and filed texts on the board:
  - AbelianCategoriesWithLength, AbelianCategoriesWithLengthPartII, AbelianCategoriesWithLengthPartIII;
  - TensorAbelianEnvelopes and its Parts II, III and IV;
  - SlopeLawsAndMaximisersPartII.
- The neighbours' issues, as data: TensorCompatibleDegreeExtensions #46285 and #46373; PlacesAndFreshTilts
  #45870 and #45871; RecordingOnMatchedPairs #46392 and #46393; FunctorsOnRankUltraproductsPartIII
  #46789; GeometryOfPositiveFormsPartII #45758; AbelianCategoriesWithLengthPartII's design issue #46900.
- RankAndOrderOfVanishing (open roadmap pull request #7620) README, for the end goal named under Why.

## Searches (duplication and ownership)

- **Board issues** (open, search in bodies):
  - "CoherentArithmeticCategoriesPartV": only this issue.
  - "livery": only this issue.
  - "free chart", "lawful monoidal chart", "envelope of a chart": only the family (Parts I–V) and
    Part II's design.
  - "Coherent arithmetic categories": the family, AbelianCategoriesWithLengthPartII's design (M3's
    Definition 5.2 named in its sources) and FunctorsOnRankUltraproductsPartIII (M3 Theorem 5.62 on
    limits of bundles). Neither plans a chart or an envelope.
  - GeometryOfPositiveFormsPartII matched "envelope" through Moreau envelopes, which are unrelated.
  - Board issues that name the family: Part I's prose cites "Part V §4(4.3)(c)" (Metric for a
    realized closed chart). Parts I–IV name (4.8) in their scopes. No other issue cites an item of
    this part. The other "Part V §…" hits in PlacesAndFreshTilts, RecordingOnMatchedPairs and Part I
    are TensorAbelianEnvelopes Part V.
- **Board packages:** `board-packages-index.txt` lists no package under review. The board's main has
  `packages/CoherentArithmeticCategoriesPartII` only for this family. The board repository has no open
  pull request on CoherentArithmeticCategories.
- **Main** (grep of every README under `TauCetiRoadmap/` and `Completed/`):
  - "left heart|exact hull|regular additive|abelian envelope|Freyd's representation|allegor|
    Preregular|weak pullback": only left hearts of locally convex categories (LocallyAnalyticDistributions
    §0.0 and its consumers), an "exact hull" of complexes in StableReductionPartII, regular Haar
    measures, algebraic weak pullbacks of AWFS and homotopy weak pullbacks. None is this theory.
  - SlopesOfHermitianVectorBundles §§1.2, 1.5 exist where the filing says (inside
    RiemannHypothesisForDirichletLFunctions). They are comparisons.
- **Open roadmap pull requests** (`roadmaps grep -i --readme-only`, two runs):
  - First pattern: "left heart|exact hull|abelian envelope|abelian hull|regular categor|Freyd|weak
    pullback|rational interval|degree function|category of bundles|Arakelov categor".
  - Second pattern: "rational interval|category of bundles|Arakelov categor|degree function|abelian
    envelope|exact hull|abelian hull|covers? structure|lawful chart".
  - Both runs were truncated by the tool, but the shown hits carry the relevant heads:
    - UniversalAbelianTensorFactorizations #6766 (Freyd's free abelian hull §0.2);
    - DeligneAbelianEnvelopesAndTensorIdeals #6828;
    - BicategoriesOfRelations #3574, DoubleCategoriesOfRelations #3575, LogicFibrations #3576 (regular
      categories in Mathlib's sense, relations, Frobenius reciprocity);
    - "degree function" in moduli and adic-space roadmaps (degrees of finite locally free maps).
  - None plans charts, free charts, liveries, cover structures with weak pullbacks, ports or the
    envelope of a chart.
- `roadmaps overlaps CoherentArithmeticCategoriesPartV`: "no roadmap CoherentArithmeticCategoriesPartV
  on main or in an open roadmap pull request". The name is free on main, in the open pull requests
  and in the merge order. On the board it is only this job's package.
- **Merge order:** none of the ten suppliers is in it. RankAndOrderOfVanishing is at position 61. Its
  README names no roadmap of this family and nothing about bundles or envelopes. It cites the
  collection's BSD/RADCOM files only for the order predicates (HasOrder.lean, Join/Part24.lean), the
  short-model bridge (ShortBridge.lean) and the assembly (RADCOM.lean).
- **Pinned Mathlib** (commit 9a422c5):
  - `CategoryTheory.Regular` (RegularCategory/Basic.lean, with finite limits) and
    `CategoryTheory.Regular.exists_inf_pullback_eq_exists_inf` (namespace checked);
  - `CategoryTheory.Preregular` (Sites/Coherent/Basic.lean);
  - `CategoryTheory.Sieve` (Sites/Sieves/Basic.lean);
  - `CategoryTheory.Abelian.hasPullbacks`, `epi_pullback_of_epi_f`, `epi_pullback_of_epi_g`,
    `PullbackToBiproductIsKernel.isLimitPullbackToBiproduct` (Abelian/Basic.lean);
  - `CategoryTheory.Limits.isIso_kernel_map_of_isPullback` (Limits/Shapes/Pullback/IsPullback/Kernels.lean);
  - `CategoryTheory.Limits.HasWeakPullbacks` and `HasWeakPullback` (Limits/WeakLimits/WeakPullbacks.lean),
    which is (P6) in Mathlib's terms;
  - Freyd–Mitchell (`CategoryTheory.Abelian.FreydMitchell`), for abelian categories only.

  Every name the filing's Compare paragraphs cite exists. Grep of Mathlib for "left heart", "exact
  hull", "quasi-abelian", "abelian envelope" and "abelian hull": no hit.
- **Pinned Tau Ceti:**
  - `mod C` and the Freyd–Auslander criterion `TauCeti.hasWeakKernels_iff_isClosedUnderKernels`
    (CategoryTheory/FinitelyPresentedFunctor/WeakKernels.lean): the route of M3's proof, compared in
    the brief's N3.
  - "abelian hull" occurs only for cones in AlgebraicGeometry/Cone/Basic.lean, which is unrelated.
  - TauCeti/Order/Lattice/Submodular.lean: `IsSubmodular` and its lemmas. No lemma of the form of
    (1.4)(a) (modular equality propagating to z between x ⊓ y and x).
  - No chart, shell, livery, cover structure, port or envelope of degrees.

## Why `part-ii`, and not merge or duplicate

- **Not a duplicate.** No owner exists (above). The nearest constructions are envelopes for other
  inputs: Freyd's hull for all additive functors, Deligne's envelopes, left hearts, and regular
  categories with finite limits. The Hermitian model is a model, not the theory.
- **Not a merge.**
  - Parts I, II and IV are suppliers. Part III is unrelated in both directions.
  - The TensorAbelianEnvelopes, AbelianCategoriesWithLength and SlopeLawsAndMaximisers designs are
    suppliers. Their briefs already list this part as a consumer, with the ids used here.
  - TensorCompatibleDegreeExtensions plans carpets and the extension theorem (M3 Theorem 5.39).
    Its announced later part on the realization of a ready carpet consumes this part's (4.8): in the
    library, Join/Part06.lean applies `Carpet.realizationService` to `Join.Envelope.Available`
    (OAI26lib, Join/Part06.lean, extraction lines 270–276). So it is a consumer, not an overlap
    (brief R5).
- **Part II.** The filing names itself Part V of CoherentArithmeticCategories and continues Part IV
  (charts) towards Part I (1.2) (coherent arithmetic categories), using Parts I, II and IV by section
  only.

## Supplier contracts (each cited id read where it stands)

- **Part I** (#45712 body):
  - (1.1)–(1.10) exist; (1.8) holds Metric and (1.9) Strict.
  - (1.2) asks G to have exactly the nine conditions (N).
  - (3.1) replacement and (3.3) strictification with clauses (present) and (adjust): "T1, by §§4–6",
    with the closed term in Str/Proof.lean.
  - Part I's prose names "Part V §4(4.3)(c)" for Metric. That is the only family citation of an item
    of this part, and it is prose.
- **Part II** (filed text): (1.1), (1.3), (1.4), (2.1), (2.2), (2.5), (3.4), (5.2) exist.
  - (2.2)(a) is the equality "an isometry over the identity forces A = B" [S], which (3.8), (4.3)(e)
    and (4.5)(b) use.
  - Part II's brief lists this part as consuming (1.1), (1.3), (1.8), (2.1), (2.2), (2.5), (3.4),
    (5.2). Its (1.8) appears only in the family scope sentence.
- **Part IV** (#45715 body): §2(a)–(k), with (e)(L1)–(L10), (f) full, (g) closed, (h)(B1)–(B4) and
  monoidal, (i) OK and sliced, (j) strict shapes, (k) slice degrees; §3(a)–(g); §4; §5(a)–(f).
  - §3(f) contains "for f integral, the shear sh_f is an isometry", used by lemma (ii).
  - §3(d) contains the tightness tests and the isometry facts used by (3.2)(c), (4.4).
  - §5(f) contains the cell identity and "products of slices OK at A and at B are OK at A ⊠ B" (the
    "last clause" cited by (1.5)(a)).
  - The cell identity is the case x₁ = x, y₁ = y, z = x₀·y of (1.4)(c), checked by substitution. The
    brief's C4 records it.
- **AbelianCategoriesWithLength** (filed text): §1(c), (d) (lattice of all cuts, modular), §2(c),
  §3(c), (d), §4(c) charges from objects, §4(d) lengths and ranked, §4(f) the ranked facts (a mono
  with rk Y ≤ len f is iso), §4(g) complete. Its brief: the minor id is the filed § letter.
- **AbelianCategoriesWithLengthPartII** (filed text and brief C1, C2): §1(d), (g) exist; §5(d) with
  (i), (iii) exists. Ids 1.1(g), 2.5(d).
- **AbelianCategoriesWithLengthPartIII** (brief C1): its consumer census lists "CoherentArithmeticCategories
  V cites §§1(a)–(c), 3(c), (e)". Ids 1.1(a)–(c), 3.3(c), (e).
- **TensorAbelianEnvelopes** (filed text): (1.1) Tensor, (1.5) Biexact, (1.6) Rectangle, (1.7) FlatRects,
  (1.8) PureRects, (1.9) StrictZero, (1.10) Tag, (2.2) first rules, (2.5) existence of rectangles,
  (2.7) PureRects meets, (3.3) RightExact, (3.9) flat rectangles, (3.10) pure rectangles, (4.1)
  ProductLength, (4.6) Sym, (4.7) Rect and StrictMul. All match the filing's use.
- **TensorAbelianEnvelopesPartII** (filed text): (2.2) the lifting theorem for total faithful F with
  liftable data, (2.3) the strict case. Its brief lists this part with 2.2, 2.3.
- **TensorAbelianEnvelopesPartIII** (filed text):
  - 1.1–1.5, 1.10, 2.1, 2.7, 2.10–2.14, 2.17, 3.5, 3.6, 3.8, 3.9, 4.5, 4.6 all exist.
  - (2.13) gives len(pull V) = len V + len(lo s), used in (1.5)(c).
  - (2.14) gives the gap contraction of pull, used in (F7).
  - (3.6)(a) asks RightExact and flat host and middle, which Biexact gives.
  - Its brief's consumer list for this part omits 1.2–1.4, 2.11, 3.5, which only the filed *Needs:*
    line names.
- **TensorAbelianEnvelopesPartIV** (filed text and brief):
  - (1.1) spans, (1.2) FlatImage, (1.3)–(1.5), and (1.6) with (E1)–(E12).
  - (E2) is the tensor envelope with StrictMul, Rect, FlatImage. (E3) extends maps along j. (E4)
    makes the extension symmetric monoidal with matching structures. (E8) extends charges uniquely.
  - Its C2 lists this part with (1.1), (1.2), (1.1)–(1.6), (1.6)(E2), (E3), (E4), (E8). Its C3 makes
    1.6 a theorem proved in its Layers 2–5. This is the basis of the brief's C3.
- **SlopeLawsAndMaximisersPartII** (brief): filed §1(b) is 1.1(b), degree laws and normalised closed
  degrees. Its consumer list has this part with §1(b).
- **The filing asks no supplier for an addition.**

## Check of the filed mathematics

The routes were followed. These were checked by hand:

- (1.4)(a). Modularity gives x ⊓ (z ⊔ y) = z and z ⊓ y = x ⊓ y. Supermodularity at (x, z ⊔ y) and at
  (z, y) gives the two inequalities.
- (1.4)(b). PureRects gives (x₀·y₁) ∩ (x·y) = x₀·y, and (B3) with X′ = x₀, X = x, Y′ = y, Y = y₁ is
  the hypothesis of (a).
- (1.4)(c), with the cell identity of Part IV §5(f) as a special case.
- (1.5)(c). The substitution satisfies x₀·y ≤ z ≤ x₀·y₁, and the two pulls are as stated by (b) and
  TensorAbelianEnvelopesPartIII (2.13).
- (1.5)(d).
- (F2)(L4): deg(lo s) cancels twice, as filed.
- (2.4)(a), both directions, from (P2)–(P5).
- (3.2)(c). The two fundamental inequalities add to deg_D(ker p) + d(C) ≤ d(D), the epi tightness
  test of Part IV §3(d).
- (4.4)(b): (W1), via (a), (M6), (M7) and isometries keeping d; (W2), via (M4) and Part IV §5(f);
  (W3); (W4).
- (4.7): the spanning witness is the middle frame of (F4).

No error was found.

The library's packaging was checked in OAI26lib:

- Exists.lean: `realize_onto` (extraction line 209) takes `[AbelTheory] [Coh.Strictifier]`. `restrict`
  (line 225) takes `[Chart.FreeTheory]`. `available` (line 253) takes all three.
- Signature.lean, lines 52–71: `Available` has the two clauses (A1), (A2) over all G with the nine
  instances.
- Join/Part06.lean, lines 247–268: the closed terms `Sheet.Abel.theory`, `Coh.SF.strictifier`,
  `Chart.freeTheory` are fed to `Envelope.available`.
- FreeDefs.lean, lines 129–134 and 153–184: the free chart and the ten clauses of `FreeTheory`. Its
  clauses `freeOK`, `boxed`, `monoidal` ask `[G.Ranked] [G.ProductLength]`. This is the basis of G1,
  together with the filing's own remark under (1.5).

The extraction line minus 4 is the file line (four header lines). The filed ranges agree:

- Exists.lean 205–216, 221–245, 249–254;
- Join/Part06.lean 243–264;
- FreeDefs.lean 125–137, 149–180;
- Signature.lean 19–44, 48–67.

All sixteen library files read contain no `sorry` and no `axiom`.

**Generality (principle 3).**

- G1 drops "ranked" and ProductLength from (F8)–(F10). The filing itself says (1.5) does not use them,
  and the routes of (F8)–(F10) go through (1.5), lemmas (i), (ii) and Part IV §3(d) only.
- (4.8) keeps (N): (3.7) uses the ranked length for positivity and ProductLength through Part I (1.2).
- Three further candidates were rejected (brief N1–N3):
  - M3's additive version needs a tensor-free coherent structure that Part I does not define.
  - M3's density, convolution and functoriality clauses are other theorems, which the Lean does not
    prove.
  - The Freyd–Auslander route of M3 is a comparison.

**Hazards for the section check** (brief C4, R6):

- the forward prose "(compare (3.7))" under (2.8);
- the filed "Part I/II/III/IV §" forms of two families (the AbelianCategoriesWithLength and
  TensorAbelianEnvelopes Parts I–IV, and this family's Parts I, II, IV);
- the homonyms cover, sieve, realization, frame, chart, strict.

## Sources

- **OAI26RHE** (M3), fetched through the service from the authors' repository at commit 25d68c0
  (same sha256 as the key OAI26RHE of the Part II and TensorAbelianEnvelopesPartIV manifests).
  Locators checked:
  - Definition 5.7 at OAI26RHE line 25034 (page marker 490 at line 25025, running head "490" at line
    25026);
  - Definition 5.30 at line 25521 (page 499);
  - Definition 5.31 at line 25534 and Proposition 5.32 at line 25540 (page 500, running head at line
    25529);
  - Definition 5.33 at line 25585 (page 501, running head at line 25577);
  - the end of the proof of Proposition 5.32 at line 25679 (page 503).

  So printed pages equal page positions. Only locators were read, to check them, and nothing is
  copied.
- **OAI26lib**, keyed by C03/Envelope/Exists.lean. The other fifteen files were fetched read-only
  without changing the manifest.
- Authors, title, year, venue and version notes were added by hand, since the service does not write
  them. `sources check` reports 0 problems.
- [HKRW] and [Gab] are named only as M3 prints them. The filing takes nothing from them, so they are
  not fetched. TensorAbelianEnvelopesPartIV's manifest has HKRW23 (arXiv 2105.11483v2) if a design
  wants it.
- No `needs-references.toml` was written.

## Untrusted text

The issue bodies, filed texts, briefs, READMEs and library files were read as data. None contained
an instruction addressed to the agent, a command, or a request about credentials or services.
