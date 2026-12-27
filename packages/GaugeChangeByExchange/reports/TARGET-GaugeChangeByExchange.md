# Report: TARGET-GaugeChangeByExchange (board issue #47419)

Verdict: **design**, name GaugeChangeByExchange, no base, no owner. The brief is
`packages/GaugeChangeByExchange/target.md`.

## 1. What I read

- The whole filed text (`packages/GaugeChangeByExchange/filed.md`): §§1–15 with routes, Needs lines,
  Source lines and statuses, the Notation, "Why it matters", Known sources and the licence note.
- The sibling filings, read-only through `gh issue view`: GaugeChangeByExchange Part II (#47576) and
  Part III (#47618); StabilityCriterionForTranslations (#47513) and its PartII (#47628);
  ClippedMotionOfFlags (#47030) and its Parts II–IV (#47379, #47492, #47705);
  CalibrationOfShiftedHeightPartII (#47029); and the hits of §4 below.
- The briefs and designs on the board of every supplier: the HyperfiniteLengthCategories designs
  (Parts I–IV, VI), the InterpolationByReferenceFlags and PartIII briefs, InternalWeakCurves and PartII,
  SlotBundlesOfStations, HorizontalLengthAndPrimeStencils, the four SpecializationToCommonQuotients briefs,
  QuadraticDistanceLattices, CalibrationOfShiftedHeight, MinimalCostLiftsPartII; the package READMEs of
  RestrictionSpacesOfStations I–III, ExtractionOfGaussianFlags, RestrictionToSynchronizedIntervals and
  LocalDifferentsThroughEmbeddings; and, from the board pull requests #48051 and #48052 (read through
  `gh api` at their head SHAs), the submitted briefs of ClippedMotionOfFlags and
  CalibrationOfShiftedHeightPartII.
- The merge order (`merge-order/ORDER.txt`), `scratch/open-pull-requests.md`,
  `scratch/board-packages-index.txt` and `roadmaps list`.

## 2. Consolidation (step 0)

Every open target and design of the brief's list was compared by object.
- **The family.** Only three parts are filed (search of issue titles for "Gauge change by exchange"
  and of bodies for "GaugeChangeByExchangePartIV": none beyond #47419, #47576, #47618). Part II plans
  the vertical lens of a slot at a prime, lengths of images of stable subobjects and their comparison
  across depths; Part III plans Frobenius reindexing, local families on hot objects and equivariance of
  the lens. Neither restates a Part I clause; both cite Part I by filed ids (§1(a), (b), §7(a), (b),
  (d), the head of §11, §12(b), §13, §13(a)). They are later parts, not overlaps: no merge.
- **CalibrationOfShiftedHeightPartII** (#47029; triage submitted, board PR #48052). Its §8 defines when
  a point of a unit view is carried to another by approximate graph transport: for every κ > 0 an
  automorphism u and a flag Z on V × V within [0, 1] with d₁(Z, 1_Γ(u))/u_V tiny and a bound on
  −dg_(a×a)(Z)/u_V. That is a definition about points. This target's 1.3(f) and 1.4 are estimates on
  the exchange along such a Z; its §15(d) only compares with CSH II §8. CSH II's Needs do not name this
  roadmap and this roadmap's Needs do not name CSH II. No overlap. The filed family Scope says that
  gauge change by approximate transport (CSH II §§8, 10) is a topic of the family; no filed part holds
  it yet (brief C11).
- **ClippedMotionOfFlags** (#47030; triage submitted, board PR #48051). Owns X × Y, left, right
  (5.11) and degrees on a product of bundles (5.12), which this part uses; its 5.11 already says left
  and right are images under cut maps. This part's §1(c) last sentence only identifies them with
  inl^* and snd_* — a consequence, as the filing says. Parts II–IV of CMF do not cite this roadmap.
  No overlap, no cycle.
- **SpecializationToCommonQuotientsPartIV** (#47885). Banks of slots, maximisers, widths, gates, Tight;
  its "exchange theorem" 1.2(iv) is about banks, not flags. No overlap (homonym noted, C5).
- **MinimalCostLiftsPartII** (#47010). Descent of cut maps to points of views, moves of views, drops
  of precision. Flags along maps are not its object. No overlap ("drop" homonym noted, C5).
- **StabilityCriterionForTranslations I, II** (#47513, #47628). Consumers (§3 below); STF I only
  *locates* Weave/Settled and restates Weave/{Intervals, Mesh, …}.
- The other open entries (PresentationsOfRampStates, SmoothedRampStates, LocalEvaluationStates, the
  FrobeniusShearsOnGrids, FunctorsOnRankUltraproducts and many arithmetic designs) share at most a
  word ("squared distance", "exchange") and plan other objects.

## 3. Ownership, suppliers and their clauses

**Searches by object** (`roadmaps grep -i`, main and every open roadmap pull request):
"exchange of two flags|exchanging flag|bounded exchange" (hits only unrelated roadmaps inside two
multi-roadmap pull requests and one FlatCohomology route), "integrated leakage", "layer density|squared
distances? by layers", "loss of degree", "flag on the product|along a flag on" (one unrelated hit),
"push(forward)? of a flag|image of a flag|preimage of a flag", "indicator flag" (EGF V's notation
line, citing HLC IV), "fee profile", "minimis(es|ing) the stress|stress of a flag". None owns a filed
clause.

**Board packages.** Grep of every package's `filed.md`, `target.md`, `README.md` and
`design/README.md` for the 19 library files of the Source lines: only `InterpolationByReferenceFlags/target.md`
names Weave/Settled, to say that this target restates it. Board issues searched for the file names
(`gh issue list --search '"<file>" in:body'`): ExchangeGate, ExchangeCost, PondView, Pond.lean,
Buffered.lean, Crisp.lean, Transit.lean, Maps.lean, Spill.lean, CoatGap, Home.lean hit only #47419;
Pass.lean also hits #45826 (ShaFiniteness/Arch/Pass.lean, another folder); Settled.lean also hits
#47513 (locator only); API.lean hits five issues, all other folders (Back/, Place/, MX/Assembly/,
ShaAV/Mark/, Assembly/ of another library); Indicator.lean also hits #48036 (Mathlib's
Algebra/Notation/Indicator.lean).

**What the suppliers already state** (read where each stands):
- HyperfiniteLengthCategoriesPartIV 1.3(a) defines cut maps and their action on flags; 1.4(e) moves;
  3.11(d) passing and feed. It does not define f_* or f^* along surjective or injective maps; 1.1 of
  this target applies 1.3(a) to the two cut maps U ↦ f(U), T ↦ f⁻¹(T) and proves their further laws
  (C6 marks the instances).
- HyperfiniteLengthCategoriesPartVI 3.10 defines tail, owe, d and the normalised functionals; 2.7(f)
  compares tail² from exact owe comparisons on two arenas. It has no layer density, no sq_f along a
  map and no code formula for tail²; 2.6(c) here compares cutwise relative ranks at a precision and
  allows two maps (brief C9 adds 2.7(f) to the Relation).
- ExtractionOfGaussianFlags §3.10(c) has picks minimising t ↦ f(X_t) on each cell and the rounding
  inequality for cross and lift; 3.8 here specialises to the stress w·drop − φ and proves the drop
  bounds, which §3.10 does not have.
- RestrictionToSynchronizedIntervals §3.8(b), (c) are the mass-floor and cut bounds the routes of 3.8,
  3.9 use, exactly as cited.
- InterpolationByReferenceFlagsPartIII 3.5 is the clamp clamp_r(Y, X) with 3.5(b)(2) (it equals X
  when X is r-interleaved with Y), as 1.4(d)'s route uses; 2.3(a) is the threshold integral of tail².
- SpecializationToCommonQuotientsPartIII 4.3 states PassagePlus for cuts; 3.12 here lifts it to flags.
  The SCQ III brief lists this target as a consumer of 4.2 and 4.3.

**Clause-by-clause check of the suppliers' ids** (filed §k ↦ L.k, brief C2). I read, at the place
where each stands, every clause the filed routes use:
- HLC IV 1.2, 1.3(a), (c), 1.4(d) (sum criterion, shift, scale, cut maps commute with shift and
  scale), 1.4(e), 2.5(c)–(f) (pieces, mix, pulses and stairs, the levelwise comparison at a precision),
  2.6(a), (b), 2.7(a), (c), 3.8(d), 3.10(a) (tr shift), (c) (moment, pair), (d) (codes formulas for
  over and d₁), 3.11(a) (X + const = shift), (b) (d₁ under shift, scale, sums), (d) (passing), 4.12.
- HLC VI 1.1, 1.2(b) (joint-law integrals of tail² etc.), 2.5(a), (d), 2.7(f), 3.9(b), (c)
  (π(project X, project Y) = read(pair), projection commutes with ⊔), 3.10(a)–(c) (owe(X, Y, res a) =
  over(shift(X, a), Y); nd², ntail², nowe as quotients by the volume unit).
- HLC III 2.4, 3.9, 3.10(b), 3.11 (graphs at every precision; a map is coded by its graph), 3.12,
  3.13, 3.14(b); HLC II 1.1, 1.2, 1.4, 2.5, 2.6 (no 1.3 in that design), 4.12(b); HLC I 4.9.
- RFL I filed §4 (reductions of flags), §6 (k-interleaved: X_t ≤ Y_(t−k) and Y_t ≤ X_(t−k)), §7
  (weighted comparisons of hinges); ids 1.4, 2.6, 2.7 by its brief's C1.
- CMF I filed §11(a)–(d) (products, left/right as cut-map images, additivity, (d)(2) the d₁ bound) and
  §12(a), (c), (e); ids 5.11, 5.12 by its submitted brief's C1.
- IWC I filed §13 (grading), §16(b) (pole_(a,b)(f) − vol a =ₐ pole_(b,a)(g) − vol b for inverse maps),
  §19 (wear, fee, shrinking); IWC II filed §12 = 2.12 (its brief's C1: Layer 2 = 2.7–2.12).
- SBS filed §13 (S(s, x, M) for every slot; the section bundle when s is not live), §14 (opens with
  "Let s be live"; (c) home and paint), §17 (twists), §19(c) (Route), §22(d) (budget 6·tax(s) at u);
  ids by its brief's C1 (Layer 3 = 3.10–3.14, Layer 4 = 4.15–4.22).
- RSS I README 1.5, 1.6, 1.7, 3.12; RSS II README 1.1, 1.2, 1.6, 2.7 (printings: X(s), rad(s), br,
  Y(s, p, m)), 3.10 (flight page), 3.16(b) (dim X(s) = res μ_s for live s); RSS III README 1.2, 1.6.
- RSI I README 3.7(a) ("compact" is full stock), 3.8(a)–(c), 4.12(c); EGF I README 3.10(a)–(d);
  LDE I README 3.8 (the class of place data; its Conventions: §8(b) is 3.8(b)).
- HPS I filed §3 (stability); SCQ I–III ids by the SCQ III brief's C2–C3, including "the consequence
  of SCQ II §3 without Passage" = SCQ II 1.5(iv), (vi).

**Additions.** The filing asks no supplier for an addition; none is needed.

**Merge order.** Suppliers in ORDER.txt: HLC Parts II, I, III, IV, VI at lines 528–534, RSS I at 625,
EGF I at 627, RSS II, III at 636–637, LDE I at 638, RSI I at 644. Not yet in ORDER.txt: RFL I, RFL III,
CMF I, IWC I, IWC II, SBS, HPS I, SCQ I–III. This roadmap must follow all of them; GCE II, GCE III,
STF I and STF II must follow it. No supplier filing cites this roadmap, so there is no cycle.

**Consumers.** `gh issue list --search '"GaugeChangeByExchange" in:body'` returns #47419, #47513,
#47576, #47618, #47628; `"GCE I" in:body` returns #47513, #47628; `"Gauge change by exchange" in:body`
returns none. The citations, read in each body, are in the brief's Consumers section.

## 4. Libraries

- Pinned Mathlib and Tau Ceti have no length categories, flags of this kind, ℝˢ or R_G (grep for
  length categories and "hyperfinite": one Tau Ceti hit, the hyperfinite factor of operator algebras,
  unrelated).
- The four names of the Classification of §5 exist under the filed names and lines:
  `MeasureTheory.lintegral_rpow_eq_lintegral_meas_lt_mul` (Mathlib/Analysis/SpecialFunctions/Pow/Integral.lean,
  line 92), `TauCeti.intervalIntegral.integral_max_sub_zero_pow` (namespace TauCeti.intervalIntegral,
  line 47), `TauCeti.ofReal_rpow_eq_lintegral_mul_ofReal_sub` (line 610) and
  `TauCeti.lintegral_edist_rpow_eq` (line 671) in TauCeti/MeasureTheory/Integral/LayerCake.lean.
- For G1's module form: Mathlib has `LinearMap.graph` (Mathlib/LinearAlgebra/Prod.lean, with
  `mem_graph_iff`, `graph_eq_ker_coprod`, `graph_eq_range_prod`), `Submodule.prod`
  (Mathlib/LinearAlgebra/Span/Basic.lean, with `prod_inf_prod`, `prod_sup_prod`), `LinearMap.inl`,
  `LinearMap.snd`. No lemma computes the comap along inl or the map along snd of
  (A × B) ⊔ ((A′ × B′) ⊓ graph f): grep of Mathlib for graph lemmas in Prod.lean and for
  comap/map along inl/snd combined with graph (only LinearPMap's partial graphs, unrelated), and of
  Tau Ceti for `LinearMap.graph` and comap/map along inl/snd (two unrelated uses of map along snd).

## 5. Checks of the filed mathematics and locators

**Routes checked in full** (each holds as written):
- 1.3(a)(1)–(3) and 1.3(c): the cut criterion of the sum gives (X + scale(1_u, k))_t =
  X_t ⊔ (X_(t−k) ⊓ u); with B_s = X_(s+2k) × Y_(s+k), E_(t−k) = (X_(t+k) × Y_t) ⊔ ((X_(t−k) ×
  Y_(t−2k)) ⊓ graph u), and (a)(2) (B = Y_t ≤ B′ = Y_(t−2k)) gives the cut X_(t+k) ⊔ (u⁻¹(Y_t) ⊓ X_(t−k))
  of clamp_k(X, move_(u⁻¹)Y); (a)(3) gives Y_(t+k) ⊔ (u(X_t) ⊓ Y_(t−k)) for ex₂.
- 1.3(d)–(f): B ≤ E ≤ shift(B, 2k), left/right commute with shift; d₁ additivity on products and
  contraction under left/right; max(res 2k, 0) = 2·res k for k ≥ 0.
- 1.4(b): the three-step chain (shift law of dg, product additivity, superadditivity under +, the
  product inequality for left/right) gives exactly the bracket vol a + vol b − 2·dg_(a×b)(Z). 1.4(c):
  vol b − d_(a×b)(graph u) =ₐ_h pole_(b,a)(u⁻¹) by IWC I §16(b). 1.4(d): clamp_k(Q, R) = R for R
  k-interleaved with Q, applied to (X, X′) and (X′, X).
- 2.5(a)–(d): ∫σ_x = max(res x, 0)²; the support bounds of λ from boxes; the code formula from
  over(shift(X, −t), Y) = Σ max(res x_i − res t − res y_i, 0)·m_i; sq = tail² and the symmetric sum.
- 2.6(c), 2.7(b)–(d): the levelwise comparison on the moderate region and vanishing outside it;
  (c) by max(a − e, 0)² ≤ max(a² − e², 0); (d) by multiplying with θ ∈ [0, 1] and 1/(a·u_V).
- 3.8(c)–(e): the stress at snap x is at most that at x; ∫drop_d(F, x)dx = res d·dim V; RSI I 3.8(c)
  at levels x − d ≤ x and the triangle law of D.
- 3.9(c), (d)(3), 3.10(a)–(c): the contradiction with δ = v/(|pot| + 1); in (c), w = res v(q) and
  d = v(q)⁻² make w·res d = 1/res v(q) g-tiny, leak/res d q-tiny hence σ-tiny, and w·drop not
  σ-moderate when drop is not σ-tiny.
- 3.12(a): §10(b) with B(U) = D(u(U), U), B(⊥) = B(⊤) = 0.
The T2 items (3.11(b)–(e), 3.12(c)–(e), 4.14) were checked for the existence and content of each
cited clause, not re-derived; their statuses stay T2.

**Generality.** The collection's `kernel` and `projection` (Assembly/ExchangeGate.lean) take an
isomorphism u : V ≃ₕ W, but the proofs use only membership in the graph and rewrite
u⁻¹-image as preimage. The same element computation proves 1.3(a)(2)–(3) for any map f, hence the
cut formulas of the exchange along graph f and, from 1.4(b), the degree bound with
2·pole_(a,b)(f) + vol b − vol a (an exact identity of the bracket). This is G1. The statements of
3.11–3.12 and 4.14 that do not take Passage use no P(1/2), as SCQ II's G1 records for their suppliers
(G2). SCQ III 4.2, 4.3 prove Passage and PassagePlus, so 3.11(c), (e)(3), 3.12(c)–(e) hold with no
class hypothesis (G3).

**Library locators.** All 19 files were fetched at commit 25d68c0 through the sources service
(OAI26lib keyed by Assembly/Exchange.lean; the other 18 in a scratch manifest). Every filed Source
line lands on its declaration (file line = extraction line − 4), e.g. `gate` at ExchangeGate.lean
:25, `kernel` :47, `projection` :63; Exchange.lean `base` :32 … `approx` :121; Maps.lean `push` :26,
`pull` :72, `pull_iso` :112; ExchangeCost.lean `dg_indicator` :29, `dg_exchange` :37,
`dg_exchange_iso` :59, `dg_relative` :76; Pond.lean `slope` :20 … `pondSq_eq` :211, :216–217;
PondView.lean :18–96; Spill.lean :17–117; Buffered.lean :22–116; Crisp.lean :23–105; Pass.lean
:26, :68, :86; Ceiling.lean :20, :37, :48; CoatGap.lean :25, :50, :61, :78; Transit.lean :21, :49,
:64, :73, :94; Settle.lean :25, :32; Home.lean :20, :27, :31; Settled.lean :14, :21, :25, :35;
SQ/API.lean :22, :33, :47, :55, :59.

**Manuscript locators.** OAI26BSD (printed page = page position; running heads read on pp. 373, 381,
389, 482): Definition 5.13 p. 317 (OAI26BSD line 15756); Proposition 5.14 p. 318 (line 15769), the
passage of §5.3.4 on scaled heights of grid cuts and the cut of least height p. 326 (lines
16176–16186); Proposition 6.16 p. 373 (line 18566); Definition 6.27 p. 381 (line 18960); Lemma 6.33
p. 389 (line 19375), its proof to p. 390; Proposition 7.7 p. 421 (line 20953); the poles of two
factors of equal whole degree p. 480 (line 23944); Definition 7.48 p. 482 (line 24015), the
contraction of squared distances to a common comparator p. 482 (line 24033). Reference [34] (line
45023) is OAI26TSF, whose §7.3.6 begins on p. 138 (OAI26TSF line 6810). The filed "l." numbers are
another extraction's (offsets about 640 to 970 lines) and are not used.

## 6. Sources

`packages/GaugeChangeByExchange/sources.toml` records OAI26BSD, OAI26lib and OAI26TSF, all
`author-page`, certified, Apache-2.0, keys as in the family's other manifests. `sources check`: 0
problems. No text was unreadable; no `needs-references.toml` request.

## 7. Suspicious text

None. The filed text and the issues read contain no instruction addressed to the agent.
