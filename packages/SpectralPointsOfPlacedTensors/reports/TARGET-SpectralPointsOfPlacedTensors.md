# TARGET-SpectralPointsOfPlacedTensors: triage report

**Verdict: design.** Name SpectralPointsOfPlacedTensors; no base; no owner. Brief: `packages/SpectralPointsOfPlacedTensors/target.md`. Manifest: `packages/SpectralPointsOfPlacedTensors/sources.toml`, ten entries, all certified; `sources check` reports 0 problems. Nothing is requested from the operator, so there is no needs-references file.

## What was read

- **The filed target.** The job brief truncates the filed text, so I read the whole filing, board issue #35955 in TauCetiProject/TauCetiRoadmapJobs (about 98 KB). It has:
  - 13 sections in 5 layers;
  - eight proposed supplier sections (U1)–(U8);
  - a list of what is owned elsewhere;
  - a list of what is "not in this roadmap", and a suggested name.
- **The two neighbouring filings**, #35956 (ArithmeticTensorPrices) and #35957 (ArithmeticTensorPricesPartII), to decide whether to merge.
- **Supplier READMEs on main:** AsymptoticSpectra, BilinearComplexityAndBorderRank, IntegralGeometryOfConvexBodies, MeanWidthAndCauchyFormulas, MatroidOptimization, CATZeroSpaces, SidonSetsAndLinearEquations, AxiomaticCharacterizationsOfEntropy.
- **One open pull request README:** #3129 (GroupTheoreticMatrixMultiplication).
- **Pinned libraries:**
  - Tau Ceti: LinearAlgebra/CoordTensor/{Basic,BorderRank}.lean, the asymptotic-spectrum files, Order/Lattice/Submodular.lean, GroupTheory/LambdaTree/ZeroHyperbolic.lean.
  - Mathlib: Topology/MetricSpace/GromovProduct.lean, LinearAlgebra/TensorPower/Symmetric.lean.
- **The cited sources** listed below, plus four files of the source's formal library, read as data.

## Searches and findings

**Roadmap text.** `roadmaps grep` over main and every open roadmap pull request (39 open), case-insensitive:

| term | result |
|---|---|
| price system, upper price, placed tensor, crossing tensor, intersecting submodular, intersecting-submodular, moment polytope | no match anywhere |
| support functional | AsymptoticSpectra (in its not-treated list); BanachSpaceTheory and ConvexAnalysisAndDuality in the unrelated Banach-space sense |
| quantum functional | AsymptoticSpectra not-treated list only |
| subrank | AsymptoticSpectra only (abstract subrank; tensor subrank not treated) |
| Strassen preorder | AsymptoticSpectra, BilinearComplexityAndBorderRank, #3129 |
| spectral point | AsymptoticSpectra in this sense; other hits (TropicalAndBerkovichArithmetic, SelfAdjointSpectralTheory, …) use unrelated senses |
| border rank | BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation (numerical, tensor approximation) |
| Positivstellensatz | real-algebraic roadmaps (PositivstellensatzAndHilbertSeventeenth, MultivariateMomentProblems…, …) and AsymptoticSpectra's not-treated list |
| Fritz | Baez–Fritz–Leinster (AxiomaticCharacterizationsOfEntropy §2.4) and Fritz John conditions (NonlinearProgrammingOptimality, #4756): unrelated |
| Behrend | SidonSetsAndLinearEquations §4.2 is the relevant owner; other hits are unrelated |

**#3129 (GroupTheoreticMatrixMultiplication)** treats the Cohn–Umans group-theoretic bounds on ω on top of AsymptoticSpectra 3.3. Its bound does not rest on border rank (it leaves that to BilinearComplexityAndBorderRank 2.4), and it has no placements, prices or wires: no overlap.

**Board packages.** All 1667 package folders searched for the terms above (target.md, READMEs, manifests, Lean files). Hits only in AsymptoticSpectra, GroupTheoreticMatrixMultiplication and this package. The two arithmetic neighbours are open target issues without packages yet.

**Neighbouring filings.** Neither #35956 nor #35957 plans placed tensors, prices, price systems, the upper price or the crossing tensor. Both list them as owned elsewhere, citing this filing's §§1, 4, 5, 7, 12, its Notation and (U7). They are consumers. A merge would undo the supply direction their authors chose, and would put arithmetic prices (valued and number fields) into a roadmap that works over an arbitrary field. So: no merge.

**Libraries.**

- Tau Ceti carries the tensor side:
  - `TauCeti.CoordTensor` with `restrictLE`, `tensorRank`, `HasDecomposition`, `HasBorderDecomposition`, `borderRank`;
  - `TauCeti.IsStrassenPreorder` and `.Classes`, `TauCeti.asympLE`, `TauCeti.asymptoticSpectrum`;
  - `TauCeti.IsSubmodular`.

  It has no intersecting-submodular predicate and nothing on placements, prices or wires.
- Mathlib has `Metric.gromovProduct`, `SymmetricPower`, `MvPolynomial.funext` and `SeparationQuotient`. It has no four-point predicate, and no asymptotic spectrum.
- All supplier declaration names quoted in the brief's Suppliers section were checked against the supplier READMEs on main.

**Why design, and not the other verdicts.**

- *Not a duplicate.* No roadmap, pull request, board package or library owns any of the main objects or theorems.
- *Not a Part II of AsymptoticSpectra.* The target introduces a new kind of object over the restriction preorder, rather than extending AsymptoticSpectra's results in its own direction. AsymptoticSpectra's declared scope ends at the tensor instance, flattening ranks and ω, and it excludes the Positivstellensätze, support and quantum functionals, and degeneration. The pieces of those that are needed here are short and are first needed here, so they are owned here (S2, S3, T3(b)). No one else's plan is re-opened.
- *Not merge-into.* See the neighbouring filings above.

## Supplier gaps (U1)–(U8): decisions

The filing proposes eight new sections in four roadmaps on main. Adding them would re-open AsymptoticSpectra, BilinearComplexityAndBorderRank, IntegralGeometryOfConvexBodies and MatroidOptimization. I checked each against its proposed host:

- (U1) grouping and padding: AsymptoticSpectra 3.1 fixes one party type and has no maps of party sets. Owned here (S1).
- (U2) strict comparison: published for every Strassen preorder (below). AsymptoticSpectra excludes Fritz's Positivstellensatz by name. Owned here (S2).
- (U3) the triangle restriction: AsymptoticSpectra lists tensor subrank as not treated. Owned here (S3), with two routes. The Behrend route was checked: kept pairs force equal steps, each kept triple is determined by any of its pairs, and indices stay in range. The weight route is Str87 below.
- (U4) quantum functionals: needs moment polytopes and Kronecker coefficients, CVZ23 Corollary 3.31 (CVZ23 line 1322). No roadmap plans them, and they are far above the libraries. Only §13(c) uses them, so §13(c) is deferred to the later roadmap the filing already describes. §13(b) is purely numeric and is kept.
- (U5) degeneration: a degeneration over K[X] puts the target in the Zariski closure over K(X) of the restrictions of the source, so §3(b) covers it. Border rank needs only BilinearComplexityAndBorderRank 2.1. Absorbed into T3.
- (U6), (U7), (U8): a definition with three lemmas; a definition with corollaries of IntegralGeometryOfConvexBodies 1.3–1.4, 2.1, 5.2–5.4 and MeanWidthAndCauchyFormulas §§1.1, 3.1; a density lemma with a classical route. Owned here (S6–S8).

Result: the brief proposes **zero plan gaps**. It warns the design that it may still choose gaps instead, but must then justify re-opening those roadmaps.

## Mathematical checks

Witness lines are in the extracted texts of the sources service.

- **§2(b) is published.** The filing calls this "the one exception" resting on the unrefereed manuscript.
  - Fri21 Corollary 2.18, final assertion (Fri21 lines 320–353): f(x) > f(y) for every monotone homomorphism gives zx + w ≥ zy + w with nonzero z, w. Its hypotheses are Definition 2.4 (Fri21 line 214), which tensors with at least two parties satisfy.
  - The Archimedean absorption and the induction on powers are the closing lines of OAI26 Lemma 2.2 (OAI26 lines 388–428). I re-derived them: they give X^m ≤ R(c′)·Y^m.
  - Str88 Theorem 2.4 (Str88 line 476) and Corollary 2.6 (Str88 line 494) give the classical duality.
- **§3(a) holds over every field.** CHNVZ25 Theorem 2.2 (CHNVZ25 line 368) and Corollary 2.4 (line 470); the arbitrary field is stated at line 323. OAI26 Lemma 2.1 is at OAI26 line 360.
- **§3(b).** I checked the profile expansion: profile tensors are 0/1-restrictions of S^⊗n over K, there are polynomially many of them, and the descent from an E-span to a K-span works.
- **§10(d) without Behrend.** Str87 Lemma 6.5 (Str87 line 1262), Theorem 6.6 (line 1290) and Corollary 6.7 (line 1314) give ⌈3h²/4⌉ ≤ Q̲(⟨h,h,h⟩) by combinatorial degeneration, which §3(b) turns into a bound at every spectral point. The triangle bound in OAI26 is at OAI26 lines 1102–1120; Proposition 5.2 is at lines 1051–1101.
- **§4 normalisation.** The route was checked. The blocks of (T ⊕ U)^⊗n are disjoint, so a balanced tree of sums of depth ⌈log₂(n+1)⌉ applies, and the factor (n+1)^c is lost after n-th roots. Price laws: OAI26 Section 2.2, lines 280–359.
- **§6 slice inequality.** The slices of T^(C→u) ⊗ T^(B→u) are column-times-row products, so they span V_B ⊗ V_C, which contains every slice of T.
- **§9.** The telescoping identity behind the acceptance weights was checked.
- **§11.**
  - Equilateral triangle with centre: the star tree with legs 1/2, 1/2, 1/2, 1/√3 − 1/2 reproduces all six distances. It gives 1 + 1/√3 ≈ 1.577 on the four points, while W = 3/2. So joint convexity cannot be dropped.
  - Regular tetrahedron of side 1: intersecting submodularity plus the triangle bound give only δ ≤ 2, while W = 6(π − arccos(1/3))/(2π) ≈ 1.8245. The upper bound genuinely uses joint convexity (step 7).
  - I went through steps 2–7 and found them sound in outline.
  - Every step lives in the affine span of the finite set, so the theorem holds in any real inner product space. The brief states that form.
  - Locators: OAI26 Theorem 5.3 at OAI26 lines 1139–1196 and Lemma 5.4 at lines 1200–1219; SS07 lines 45–48, 90–96, 121–129 for the triangle theorem and the support-function criterion.
- **§12.**
  - The binor identity was checked on all 16 coordinates. Flattening-rank counts: X_w has 4^w, 4^w, 1 across the three cuts; a square term has 4^v, 4^u.
  - The converse direction was checked through T2(b).
  - The Check "least number 3 or 4" is a computational claim the filing does not settle. The brief tells the design to compute it or drop it.
- **§13(a)–(b).** The tripod decomposition holds, and the simplex vector exists exactly when the half perimeter is 1.
- **Square example** (OAI26 lines 86–100): √2 on each binary wire; 3 versus 2√2 on the sum.
- **Background:** CVZ23 Remarks 1.2 and 1.3 (CVZ23 lines 272, 288); CVZ19 Theorem 1.1.8 (CVZ19 line 278); Str91 Theorems 2.8, 3.5, 4.4 (Str91 lines 569, 688, 850).

## Sources: fetches and failures

- **Fetched and recorded:** OAI26, OAI26lib, Str87, Str88, Str91, Fri21, CHNVZ25, CVZ23, CVZ19, SS07.
- **The openai/math repository.** The preprint is in the authors' own repository under Apache-2.0. The service refused it without a licence class, both from raw.githubusercontent.com and from github.com. It was fetched as author-page, as an earlier job had recorded this repository. The Lean files were read as data only.
- **Strassen's Crelle papers.** The DOI fetches failed: the publisher host has no licence class, and arXiv returned 429 and 503 at the time. They were fetched from GDZ, with the PPN found through the Numdam/Geodesic index and the LOG id through the METS file. Page locators were read off the printed running heads of the OCR text.
- **Not cited directly** (the supplier roadmaps state what is used, so nothing is requested):
  - Bläser's survey: the theoryofcomputing.org host has no licence class.
  - Zuiddam's thesis: the eprints.illc.uva.nl host has no licence class.
  - Behrend 1946: pnas.org returned 403.
  - The Wigderson–Zuiddam survey was fetched into scratch but is not cited, so it is not recorded.
- **Authors and titles** of the arXiv entries were filled in by hand, since the service left them empty.

## Suspicious content

None. Nothing in the filed issue, the neighbouring issues, the pull request READMEs, the fetched sources or the formal-library files asked for a command, a file change outside the job, a credential or a change of method.
