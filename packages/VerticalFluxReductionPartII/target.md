Verdict: part-ii
Name: VerticalFluxReductionPartII
Base: VerticalFluxReduction
Owner: none

# Vertical flux reduction, Part II: requests and the flux theorem (statement); charge, quotes and the prediction of heights; scores along moves; peaks at every tilt through comparator sweeps and saturation; bands and the band theorem

This target was filed as board issue #42192. The filed text (`packages/VerticalFluxReductionPartII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C12 and the general statements G1–G3 below. The report
(`reports/TARGET-VerticalFluxReductionPartII.md`) records the searches and the checks.

The most important items:
- **C1.** Other filed targets cite this part by its filed numbers: VerticalFluxReductionPartIII (about
  thirty ids, §§1–3 to §19(e)), RestrictionToSynchronizedIntervalsPartII (§3(b)) and
  RestrictionToSynchronizedIntervals (§12). The numbers and clause letters stay readable.
- **C3.** The flux theorem (§3(b)) is *stated* here. It is proved in VerticalFluxReductionPartIII §18, a
  consumer. Every pointer to Part III stays in prose, never on a Needs line.
- **C4.** The filing uses one word for several objects, inside this part (test, score, tick, D, B,
  probe) and against its suppliers and sister parts (charge and layout against Part I; band, Cert and
  trial against ExtractionOfGaussianFlags; shade, wheel and Solo against InterpolationAtRetainedPlaces;
  rotor and seat against ObstructionToMixingPartIII; and others). The design gives each object its own
  name in prose.
- **A1, C11.** The filing asks GraphConnectivityAndFlows §4.1 for one general addition (tilted
  maximisers of a supermodular function, their order across tilts, invariant minimisers). The board
  target RestrictionToSynchronizedIntervals (#42327) asks the same section for "Monotone minimisers".
  That addition contains the error-free case of clause (ii) here and has an order clause beside
  clause (iii). The two must be written as one unit (C11).
- **G2, C10.** §12(d) has errors "≤ₐ[EjS_10]", which are external. The addition's ε-form does not
  apply to them literally. The addition gains a form with errors in a convex subgroup, and §12(d)
  applies that form.
- **R1.** Every object of the part rests on board designs not yet written (HyperfiniteLengthCategories
  I–VI, GlobalAndLocalRegisters, InterpolationAtRetainedPlaces, SimultaneousFeasibilityOfPrices and
  others) and on Part I, which another run is triaging. At the pins, `Suggested.lean` can state only
  the standard-level forms G3.

## Scope

**The family.** VerticalFluxReduction is a new family of three parts. This target is Part II.

| Part | Roadmap | Target | Subject |
| --- | --- | --- | --- |
| I | VerticalFluxReduction | #42191 (claimed by another run) | integer matrix actions on powers; spellings, distances, splicing, tails, sector operations, weights; plates; the strictification theorem (its §7(c), proved in its §13) |
| II | VerticalFluxReductionPartII | #42192 (this) | requests, setups, answers and the flux theorem (statement); charge, quotes, the global predictor; scores, seats and moves; peaks at every tilt; bands and the band theorem |
| III | VerticalFluxReductionPartIII | #42193 | tight strata, the compiled action, delivery and mixing over menus; the vertical flux reduction (its §18) |

The family restates the collection's Lean form of the "vertical flux" step of M2 (Theorem 12.3,
p. 329), with M2 Proposition 18.3 (p. 477) and Theorem 18.5 (p. 484) and M1 Theorem 3.65 (p. 88).
Its headline, the vertical flux reduction, is proved in Part III §18. That proof derives the flux
theorem (§3(b) here) from the strictification theorem (Part I §7(c)) and the extraction theorem for
Gaussian flags (ExtractionOfGaussianFlags §8, proved in ExtractionOfGaussianFlagsPartVI §17). This
part's own headlines are:
- the flux theorem, stated with every definition (§§1–3);
- its first conjunct, the prediction of heights, proved here with no hypothesis (§8);
- the band theorem (§19(e)): under a regime, every menu of tests of a job has a band.

**Why `part-ii`.** VerticalFluxReduction (Part I) is a real supplier of this part, so this part
continues it in the same direction.
- *Supply.* The Needs lines of §§4, 6, 7, 9, 10, 11, 12, 13, 14, 15 and 18 cite Part I §§1, 1(c)–(d),
  3, 4(a)–(c), 5(a) and 6(a)–(b): spellings, travel, splice, sorting, fragments and tails, mass and tl,
  weights and residue representatives, Mat_D, act and pick. The route of §3 also names Part I §7(c).
- *Direction.* Part I names this part only in its Scope (§§1(a), 2, 3(a), 3(b) and 8, in prose). The
  supply runs in one direction.
- *No roadmap yet.* No VerticalFluxReduction roadmap exists on main or in an open pull request. Part I
  is a board target. By the board's convention for families filed together (ExtractionOfGaussianFlags,
  InterpolationAtRetainedPlaces, ObstructionToMixing), Parts II and III are `part-ii` on Part I.

**No merge, not a duplicate.** I compared the target by mathematical object and by library file
with every open target and design on the board (report, "Consolidation").
- *VerticalFluxReduction I and III* (#42191, #42193) restate disjoint files: Part I restates `HX/*`
  and `PlateBuild/*`, and Part III restates 26 other `Flux/*` files. The only shared file is
  `Flux/Main.lean`. It holds the term of Part III §18, which this part only names. They are the
  supplier and the consumer, not second owners.
- *Suppliers that are board designs* own the objects this part cites by section:
  - HyperfiniteLengthCategories I, II, III, V, VI;
  - GlobalAndLocalRegisters (frames, inputs, registers, bundles, depth completeness, mills);
  - InterpolationAtRetainedPlaces §§20–21 (RichAt, pools, paints, read, Prediction);
  - SimultaneousFeasibilityOfPrices §§1, 4–7 (shapes, bundles, scales, coupons, accept, Blanket,
    Prices);
  - ObstructionToMixingPartII §1 and PartIII §21; SimultaneousArithmeticRealization §§1–2;
  - RestrictionSpacesOfStations §17 (gauges); SimultaneousNearMinimizers §17 (the shelf queue);
  - ActivationOfProjectedProductsPartII §14; SamplingFromExpandingNets §6;
  - ExtractionOfGaussianFlags §§1, 8, 9(a).

  None of them restates a file of this part. Each lists this part among its consumers (gaps noted
  under Consumers).
  - *IRP-I.* InterpolationAtRetainedPlaces §21 *defines* Prediction(m, r). This part *proves* it
    (§8). That is supply, not overlap.
- *NonstandardExtensionsAndTransfer* (#42755) owns saturation along good ultrafilters (its §8). §16(b)
  here is the collection's own saturation in its universe, and NET §8 is named as a relation only.
- *RestrictionToSynchronizedIntervals* (#42327) writes an addition to the same section of
  GraphConnectivityAndFlows as this part (C11). The two additions overlap, but the two targets do not:
  that target owns proximal points in arenas of flags, stations and portals.
- *ExtractionOfGaussianFlags* (#43145, design) restates `Flux/Solver` and `Flux/Template`. This part
  cites them as EGF-I §§8, 9(a).
- *On main.*
  - GraphConnectivityAndFlows §4.1 owns submodularity on lattices and the sublattice of minimisers.
    MatroidOptimization's "Scope and ownership" says so.
  - ComparisonSortingAndSelection §4.1 owns comparator networks.
  - SlopesOfHermitianVectorBundles §3.1 owns Harder–Narasimhan steps of Hermitian bundles as largest
    maximisers of deĝ − θ·dim, non-increasing in θ. The route of its §3.5 shows the Galois invariance
    of such a largest maximiser.

  These are comparisons. None states the lattice statements of A1 (Suppliers).
- *Libraries.* Neither pinned library has length categories, mills, pools, requests, seats or
  sectors.
  - Tau Ceti has `TauCeti.IsSubmodular` with `TauCeti.IsSubmodular.isMinOn_sup_inf` (exact uncrossing)
    and `TauCeti.IsSubmodular.isSublattice_minimizers`, and the Harder–Narasimhan theory
    `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/`).
  - Neither library has ε-maximisers of w − θ·μ, their order across tilts, or invariant minimisers
    (report, "Searches").

**What this part owns.** The nineteen filed sections in five layers, with the filed numbers (C1).
Most filed titles are mathematical. A few use library words (the ink, wheels, invoices, the quiver,
the layout). The design names layers and sections by their mathematics (C7). Recommended titles:

| Layer | § | Recommended title | Status |
| --- | --- | --- | --- |
| 1. Requests and the flux theorem (statement) | 1 | Regimes; charge, bare and clean; requests, probes, prices and synchronized cuts | definitions |
| | 2 | Valid requests and setups | definitions |
| | 3 | Answers to a template; the flux theorem | stated; route Part III §18 |
| 2. Charge, quotes and the prediction of heights | 4 | The calculus of charge and clean maps | T1 |
| | 5 | Posted bids from richness; the sandwich bound of a tender | T2 |
| | 6 | The dimension of a sheared image; a three-tender estimate of mean distance plus height | T1 |
| | 7 | Operations on paints; shades and canvases; approval of a family of subobjects | T1 |
| | 8 | The prediction of heights by a global predictor | T1 |
| 3. Scores along moves | 9 | Jobs, seats and moves | definitions; T1 |
| | 10 | Scores: splicing, retractions, packings and embeddings | T1 |
| | 11 | Prices, leakage and security; menus of tests; rated seats | T1 |
| 4. Peaks at every tilt | 12 | Tilted potentials on sectors and their peaks | T1 |
| | 13 | Molds, folds and offers; a tray offering the tariff | T1 |
| | 14 | Comparator sweeps; a fixed cut no costlier than the mean | T1 |
| | 15 | Signed shift systems on 𝔽₂-vector spaces; cuts fixed by every swing are products | T1 |
| | 16 | Saturation for continuum families on tiny internal types; choice on browsable types | (b) T2; the rest T1 |
| | 17 | Free energy of pairs and quoted invoices; peaks at every tilt chosen jointly | T1 |
| 5. Bands | 18 | Guarded and anchored sectors; a band from a drop of credit | T1 |
| | 19 | A mesh of tilts; the band theorem | T1 |

**Boundaries.**
- *Not here:* the proof of the flux theorem's second conjunct (A). It is Part III §18. Also not here:
  the plate of a band (Part III §6), the application of the strictification and extraction theorems
  to it (Part III §13), and mixing over menus (Part III §§14–17).
- *Compared only, not stated:*
  - every manuscript statement the filing names (C8);
  - NET §8 (for §16(b));
  - ComparisonSortingAndSelection §4.1 (for §14);
  - SlopesOfHermitianVectorBundles §§3.1, 3.5 and `TauCeti.RankDegree` (for A1).
- *Imported by name and section:* every object listed under Suppliers.
- *Owned by a supplier on main, through an addition:* A1 (GraphConnectivityAndFlows §4.1).
- *General tools placed here as filed:* §4 (charge of a weight), §10 (scores along moves), §14
  (comparator sweeps), §15 (signed shift systems) and §16 (saturation and browsable choice). These
  are tools of the hyperfinite framework, not special to flux. They stay here as filed: Part III cites
  them here (C1), and no supplier design restates their files. In particular, HyperfiniteLengthCategories
  §13 states countable saturation only, and §16(b) is its continuum strengthening on tiny types.

### Conventions binding on the design

**C1. Section ids.** Keep §§1–19 and every clause letter. New clauses take the next free letter or a
prime. Filed targets that cite this part:

| Target | Ids cited |
| --- | --- |
| VerticalFluxReductionPartIII (#42193) | §§1–3, 1(a), 1(d), 2(a), 2(b), 3(a), 3(b), 8, 9, 9(a), 9(c), 10, 10(d), 10(f), 11, 11(a)–(d), 12, 12(a), 12(b), 12(e), 16, 16(a), 16(c), 16(d), 18, 18(a), 19, 19(e) |
| RestrictionToSynchronizedIntervalsPartII (#42328) | §3(b) (the flux theorem, a hypothesis of its arrangement) |
| RestrictionToSynchronizedIntervals (#42327) | §12 (its addition's relation to A1, in prose) |
| VerticalFluxReduction (#42191) | §§1(a), 2, 3(a), 3(b), 8, in its Scope only |

**C2. Citations of the sources.**
- *Manuscripts.* Cite by printed number and printed page, never by the `build/main.tex` lines the
  filing gives. Printed pages equal page positions in both PDFs; I checked the running heads.
  - OAI26TSF (M2):
    - Definitions 10.2, 10.3, 10.4 and §10.1.2, p. 273; the paragraph "Estimating height by
      optimization" of §10.1.2 and Theorem 10.7, p. 274; §10.1.3, p. 275;
    - §§12.1, 12.1.1, p. 328; Theorem 12.3, p. 329; §12.2, p. 330, with its paragraphs "Nested
      pairs maximizing the perturbed degree" and "Choosing the boundaries of the graded pieces",
      p. 331; Definition 12.5, p. 333;
    - Proposition 18.3, p. 477; Theorem 18.5, p. 484.
  - OAI26BSD (M1): Theorem 3.65, p. 88. Its proof cites M2 Theorem 18.5.
  - The filing gives §10.1.2 the title "Estimating height by optimization". That is a paragraph
    heading inside §10.1.2, which M2 titles "Optimizing a score in several variables". Cite it as a
    paragraph of §10.1.2.
- *Formal library.* OAI26lib, commit 25d68c0. Cite it by file and declaration name, never by line.
  The filed "Source" ranges are file lines, and the design turns each into its declarations. I
  checked these: `Flux/Target` (Request.Setup, Request.Answer, Theorem), `Flux/Main` (reduction),
  `Flux/Predict` (white, predict, prediction), `Flux/Stamp` (dim_throw, ink, mist, Aware, aware),
  `Flux/Band` (Band, Anchored, Peak.anchor, select, chain), `Flux/Mesh` (band), `Flux/Potential`
  (left, right, pot, Peak) and `RankCircuits/NSA/StrongSat` (strong_sat, shelf_cover, squeeze,
  standard_book). None of the fetched files has a `sorry` or an axiom.
- *Abbreviations.* As filed: ER = `lean/OAI/NumberTheory/EllipticRank`, F = ER/Flux, RC =
  `lean/OAI/NumberTheory/RankCircuits`. Library names are written in plain type, so that the gate does
  not read them as pinned-library names.

**C3. One direction of supply; forward pointers in prose.**
- *The flux theorem.* §3(b) is "stated here; route and status: Part III §18". The README never calls
  it proved in this part. Only its conjunct (P) is proved here (§8).
- *Prose only.* Part III §§6, 13–18 and ExtractionOfGaussianFlagsPartVI §17 appear only in Scope and
  in §3's route and status line, never on a Needs line.
- *The reduction's hypotheses.* Part I §7(c) and EGF-I §8 are hypotheses of the reduction. They are
  not inputs of anything proved here: §§8 and 19 use neither.

**C4. One word, one object.** The design names each object below differently in prose. The library
name stays as the declaration name.
- Inside this part:
  - *test*: the type of tests of a request (§1(c)); the maps test_t : a × b → c of a quote (§5);
    test_i = throw(f_i, g_i) of §6(b); the cut test_j(U) = tube_j⁻¹(U^K) of a seat (§11(a));
  - *score*: score(y, test, U, ρ) of a quote (§5(c)) against the scores v along moves (§10);
  - *tick*: the comparator round tick_k (§14(a)) against the mesh point tick(j, k) (§19(a));
  - *D*: the leakage D(U, V) (HyperfiniteLengthCategoriesPartIII §8, Part I §4); the price score
    D (§11(c)); the depth D of a sweep or rotor (§§14(a), 15(a)); the scale D ≤ G of Mat_D (§9(c));
    D_V = dim V (§18);
  - *B*: the security score B (§11(c)) against registers B (§§3(b), 7(a));
  - *probe*: probe_j(Y) (§1(d)) and probe(W′) (§13(e)) against the probes of
    HyperfiniteLengthCategories §9, used in §16 and in Part I §7;
  - *rate*: rate_j of a test against the rate Σ_i rate(d_i) of a menu (§11(c));
  - *cost*: cost_N and cost1_N (§§7(c), 14(b)) against cost x of a bundle (GlobalAndLocalRegisters
    §9).
- Against suppliers and sister parts:
  - *charge* (§1(b)) against charge(g) of the motor of a plate (Part I §12);
  - *layout* (§13(e)) against Part I §8's layout;
  - *band* (§18(a)) against the submodular bands of EGF-I §3;
  - *Cert* (§5(a)) against ray certificates (EGF-I §6); *trial* (§13(e)) against EGF-I §12;
  - *book* (§16(b)) against a pool's book (IRP-I §21) and EGF-I §9's books;
  - *shade* (§7(b)), *wheel* (§15) and *Solo* (§13(d)) against IRP-I §§2, 13 and 17;
  - *rotor* (§15(a)) and *seat* (§9(b)) against ObstructionToMixingPartIII §§3, 13;
  - *quote* (§5) against RestrictionSpacesOfStations §15;
  - *offers* (§13(b)) against HyperfiniteLengthCategoriesPartV §5;
  - *ask* (§17(b)) against SimultaneousFeasibilityOfPrices §6(b) and GlobalAndLocalRegisters
    §13(vi);
  - *menu* (§11(c)) against SimultaneousFeasibilityOfPrices §7(a), HyperfiniteLengthCategoriesPartVI
    §13(e) and SamplingFromExpandingNets §5;
  - *deck* (§9(b)) against SamplingFromExpandingNets §2;
  - *guard* (§1(c)) against RestrictionSpacesOfStations §3;
  - *Lanes* (§17(c)) against the constant lanes of EGF-I and the lanes of
    HyperfiniteLengthCategoriesPartVI §13(e).
  - mass and tl are Part I §5(a)'s, used here as there.

**C5. Statuses.**
- §3(b): C3.
- §§8 and 19(e) are T1 and proved in the collection's Lean development:
  - §8 needs no regime. In `Flux/Predict`, prediction takes only a mill and a pool.
  - §19(e) is under a regime. `Flux/Band` and `Flux/Mesh` carry the Regime instance.
- §5 is T2, with the side conditions the Lean's, as filed. §16(b) is T2.
- Every other statement is T1 or a definition, as filed.

**C6. The constants.** The Lean closes every comparison of constants by one tactic. The design writes
out each inequality on a route and names which scale facts it uses: (E1)–(E2) as filed, from
HyperfiniteLengthCategoriesPartII §14(b), (d), (e) and GlobalAndLocalRegisters §5. I checked these:
- §18(c) (credit_u(s) ≤ (7/8)(D_V/100 + 10ε) + (2/5)·D_V < (3/4)·D_V);
- §19(a) (tick ≤ (tier_6 + 1/2)/(10·tier_6) ≤ 1/5; tick(EjN_6, k) ≥ 1/10; the two step bounds);
- §11(b) (charge ≤ Ej_14^n·Ej_19/Ej_21).

Each constant (Big, Page, Repeat, tier_n and the scales EjS_i used) is stated once, with its index,
in a table in the README's conventions.

**C7. Titles by mathematics.** Layers and sections take the recommended titles above, or others named
by their mathematics. Library words (ink, mist, echo, tender, bid, white, canvas, tray, tariff,
invoice, heat, quiver, wheel, credit, itinerary) may stay as the names of the objects they denote, but
never as titles.

**C8. The manuscripts are comparisons.** The filed "Manuscript" and "Differences" paragraphs of §§3, 8,
17 and 19 stay as comparisons with printed numbers (C2). They are not statements of this roadmap.
M2 Theorems 10.7, 12.3, 18.5, Proposition 18.3 and M1 Theorem 3.65 are not stated.

**C9. The acceptance test.** See R1–R2. `Suggested.lean` states G3 at the pins and records the
headlines (§§3(b), 8, 19(e)) as not statable until their suppliers exist, as the supplier parts
record theirs.

**C10. How §12 uses the addition.** §12(c) with f = id is clause (i) of A1, on the lattice of sectors of
a.X, at K = R_G, w = pot_0 and μ = mass:
- pot_0 is supermodular (§12(a));
- mass is modular, monotone and strictly monotone (Part I §5(a); dim is strict on subobjects).

The errors of §12(d) are external (≤ₐ[EjS_10]), with no single ε ∈ R_G. The design therefore applies
clause (ii′) of A1 (G2), with J the elements of R_G of EjS_10-tiny value. That J is a convex
subgroup, since val is an ordered ring inclusion (HyperfiniteLengthCategoriesPartII §6). The
alternative is to replay the argument of (ii) with ≤ₐ. The design must not cite the ε-form (ii) as
if it applied.

**C11. One unit at GraphConnectivityAndFlows §4.1, with RestrictionToSynchronizedIntervals.** That
target's addition A2 ("Monotone minimisers") overlaps A1 here:
- *A2 there.* For f : L × Θ → K over a preordered Θ, with f(a ⊓ b, θ) + f(a ⊔ b, θ′) ≤ f(a, θ) +
  f(b, θ′) for θ ≤ θ′: meets and joins of exact minimisers at θ ≤ θ′ are minimisers. A unique
  minimiser lies below every minimiser at θ′.
- *How they meet.* At f(a, θ) = θ·μ(a) − w(a), with Θ ordered downwards, its first clause is the
  error-free case of the first two conclusions of (ii) here. Its filing says so.
- *The unit.* Both designs deliver one unit at §4.1, in this order:
  1. the parametric uncrossing for exact minimisers over an ordered cancellative commutative monoid
     (A2 there);
  2. the same with errors ε, ε′, and with errors in a convex subgroup J, over an ordered abelian
     group (new; it covers (ii) and (ii′) here);
  3. the tilted inequality (i) and the bound (t − s)(μ(a ⊔ b) − μ(b)) ≤ ε + ε′ (here);
  4. the two order clauses: the unique-minimiser clause (there) and the strictly-monotone clause (iii)
     here;
  5. invariant minimisers (iv) (here).
- *Who writes it.* The design that delivers first writes the shared clauses, and the other cites
  them. Neither restates them.

**C12. Library objects that are suppliers' classes.**
- Readiness and the veto in a setup are SimultaneousArithmeticRealization §2's Ready and
  ObstructionToMixingPartIII §21(b)'s Veto, cited and not restated.
- The filed sentence on ActivationOfProjectedProductsPartII §14 and SamplingFromExpandingNets §6 is
  prose about what those definitions quantify over.

## Final targets

Notation, constants and suppliers' objects as filed. **(H)** marks a headline. Library locators are
files under `lean/OAI/NumberTheory` at commit 25d68c0 (C2).

1. **(H) §3(b), the flux theorem (statement).** The conjunction of two parts.
   - (P) For every input z, mill m of z and pool r of z: Prediction(m, r) (InterpolationAtRetainedPlaces
     §21).
   - (A) Let z be an input with a regime (§1(a)), m a mill, r a pool and a a request on m (§1(c)). If
     a is valid for r (§2(a)) and has a setup (§2(b)), then Answer(a, t) (§3(a)) holds for every
     template t of the cold category of m (EGF-I §9(a)).

   Status: stated here. (P) is proved in §8. The conjunction is proved in VerticalFluxReductionPartIII
   §18 from Part I §7(c) and EGF-I §8. Library: ER/Flux/Target (Request.Setup, Request.Answer,
   Theorem); the term ER/Flux/Main (reduction) is Part III's. Comparison: M2 Theorem 12.3 (p. 329),
   Proposition 18.3 (p. 477), Theorem 18.5 (p. 484); M1 Theorem 3.65 (p. 88).
2. **(H) §8, the prediction of heights.** For every input z, mill m and pool r, with no regime:
   Prediction(m, r). The predictor is p = ★predict, the half-sum of two bids minus a third. For every
   register B and paint d of r into B, a = ★p(B, d) is G-moderate and ht(read d) ≤ res a ≤ (1 + δ)·ht(read d).
   Status T1. Library: F/Predict (white, predict, prediction). Comparison: M2 Definitions 10.2–10.4
   (p. 273) and §10.1.2 (pp. 273–274).
3. **(H) §19(e), the band theorem.** Let z be an input with a regime, m a mill, p a job on m (§9(a))
   and d a menu of p (§11(c)). Then d has a band (§18(a)): sectors s ≤ n of V and a tilt t ∈ [0, 1]
   with
   - n a peak at t on base;
   - pot_t(n) − pot_t(s) ≤ₐ[EjS_10] (mass n − mass s)/tier_6;
   - (mass n − mass s)/8 + dim V/(40·tier_6) ≤ left_t(n.lo) − left_t(s.lo);
   - n and s guarded.

   Status T1. Library: F/Band (Band, Anchored, select, chain), F/Mesh (tick, schedule, itinerary,
   band). Comparison: M2 §12.1.1 (p. 328), §12.2 (pp. 330–331), Definition 12.5 (p. 333).
4. **§17(c), the quiver: peaks at every tilt chosen jointly** (T1). For T internally finite with
   |T|ₕ ≤ tinyHorizon and legal τ : T → R_G with 0 ≤ τ_t ≤ 1, some legal family x_t of sectors of V
   has x_t a peak at τ_t on base for every t. Library: F/Quiver. Comparison: M2 Theorem 10.7 (p. 274),
   §10.1.3 (p. 275).
5. **§16(b), saturation, selection and the book** (T2), and **§16(d), choice on browsable types** (T1),
   as filed. Library: RC/NSA/StrongSat (strong_sat, shelf_cover, squeeze, standard_book), F/Atlas.
6. **§§1, 2, 3(a)** (definitions): regimes, bare, charge, clean, pigmented, plain, spill; requests,
   tubePow, probe, price, synchronized, good, total; valid requests; setups; Answer.
7. **§4(a)–(c)** (T1): the charge calculus and the closure properties of clean maps and of
   charge-zero subobjects (G1 states them for every weight).
8. **§5(a)–(c)** (T2): Posted(S) from RichAt; the bid; Sandwich(tender(y, test)) for fine eligible y.
9. **§6(a)–(b)** (T1): the dimension of throw(U × N); the ink is G-moderate and Aware(mist, res ink).
10. **§7(a)–(c)** (T1): legal paint operations; shades and canvases; Approved(N, approval(d)) on bare X.
11. **§9** (definitions; T1): jobs, seats, a^I, deck_I, moves and their closure.
12. **§10(a)–(f)** (T1): scores along moves, retractions, fragments, packings, embeddings, packing decks.
13. **§11(a)–(d)** (T1): prices and leaks are scores; security and safe cuts; menus; rated seats.
14. **§12(a)–(e)** (T1): potentials, peaks, the two-tilt splice, joins of peaks across tilts, peaks on
    rated seats (C10).
15. **§13(a)–(e)** (T1): folds, offers, graph travel, Solo and Board, the layout of the tray.
16. **§14(a)–(d)** (T1): sweeps, submodularity of cost1_N, the orbit statement, Board from a sweep.
17. **§15(a)–(c)** (T1): rotors; the rotor on 𝔽₂^D; rows and swings; cuts fixed by every swing are products.
18. **§16(a), (c)** (T1): tinyHorizon and the shelf grid; browsable types and their closure.
19. **§17(a)–(b)** (T1): free energy, invoices, Numbers, Quoted; a quoted invoice gives a peak.
20. **§18(a)–(e)** (T1): guarded, bands, anchors; credit; Select; Chain.
21. **§19(a)–(d)** (T1): the tick mesh; Schedule; Quiet; Itinerary.

**General statements (item 3 of the brief).**
- **G1, charge of every weight** (final target beside §4, which stays as filed). Let w be a weight on
  the zones of C (HyperfiniteLengthCategoriesPartIII §17), charge_w(U) = w(zone U), with w-bare and
  w-clean defined as in §1(b) with w for ht. Then §4(a)–(c) hold verbatim, except the Lipschitz
  clause. That clause holds for every c ≥ 0 with w(U) ≤ w(V) + c·travel(U, V) for zones of one wire.
  - *Proof.* The filed route of §4 uses only the weight axioms and, for the one Lipschitz clause, the
    gauge's Lipschitz bound (RestrictionSpacesOfStations §17(b)).
  - *Relation.* Part I §6(a) states the weight inequalities for every weight. §4 at w = ht, c = lip
    is the filed statement.
- **G2, the addition's error forms** (part of A1; see C10, C11). Let J be a convex subgroup of K. Call
  a a J-maximiser of w_θ if for every c some j ∈ J has w_θ(c) ≤ w_θ(a) + j.
  - *(ii′).* For s ≤ t, a a J-maximiser of w_t and b a J-maximiser of w_s: a ⊔ b is a J-maximiser of
    w_s, a ⊓ b is a J-maximiser of w_t, and (t − s)(μ(a ⊔ b) − μ(b)) ∈ J.
  - *Route.* The route of (ii), with sums of two elements of J. The last claim uses that
    (t − s)(μ(a ⊔ b) − μ(b)) is ≥ 0 and bounded by an element of J.
  - *Hypotheses.* (i) holds in every linearly ordered commutative ring. (ii) in the division-free
    form (t − s)(μ(a ⊔ b) − μ(b)) ≤ ε + ε′ does too. The quotient form needs the field. μ monotone is
    used only in (ii)–(iii). (iv) needs only a finite orbit of the given minimiser.
- **G3, standard-level forms** (final targets of this part, statable at the pins with Mathlib's
  `Submodule`, `LinearMap.graph` and `ZMod 2`):
  - *(a) The sheared image.* For finite-dimensional vector spaces A, B, D over a field, subspaces
    U ≤ A, N ≤ B and linear f : B → A, g : B → D, with throw(u, n) = (u + f n, g n) and
    travel(U, W) = 2·dim(U ⊔ W) − dim U − dim W:
    2·dim throw(U × N) = travel(U, f(N ⊓ ker g)) + dim U + dim g(N) + dim (f, g)(N)
    (§6(a); route by `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker`).
  - *(b) Graph travel.* For U ≤ X, V ≤ Y and linear f : X → Y:
    travel(U × V, graph f) = dim U + dim V − 2·dim(U ⊓ f⁻¹V) + dim X; = travel(U, f⁻¹V) + dim Y for
    surjective f; and travel(U × U, graph g) = 2·(dim(g(U) ⊔ U) − dim U) + dim X for g : X → X
    (§13(c)).
  - *(c) The rotor on 𝔽₂^D.* For naturals n, D with 2 + 2n ≤ D, the data of §15(b) on Ω = 𝔽₂^D, I = 𝔽₂^n
    satisfy every law of §15(a). The proof is computation over 𝔽₂.
  - *(d) The tick mesh.* For naturals N, M ≥ 1, tick(j, k) = (min(j, N) + min(k, M)/(2M))/(10N)
    satisfies the five bounds of §19(a) over ℝ.

  If Part I states (a) or (b) in its standard forms, they are cited from there and not restated.

## Suppliers

**The base, a board target.** VerticalFluxReduction (#42191, claimed; no brief yet). Its §§1, 1(c)–(d)
(moderate integers, Mat_D, pick, act), §3 (spellings), §4(a)–(c) (travel, sorting, splice, powers,
tails, fragments), §5(a) (sector operations, mass, tl), §6(a)–(b) (weight inequalities, residue
representatives), §7(c) (the strictification theorem, in §3's route only) and §13 (in Scope only).
I checked every one of these heads and clauses in its filed text.

**On the board (designs; none yet in the merge order; this part follows all of them).** I checked every
cited section head, and the clauses the routes name, in each filed text (report):
- HyperfiniteLengthCategories (#42849): §§1–6, 7(c), 8 (8(d)), 9–13; rootCount in §3(c).
- HyperfiniteLengthCategoriesPartII (#42868): §§2, 6–8 (8(e), 8(f)), 12 (12(a)–(c)), 13 (13(a)–(e)),
  14 (14(b), (d), (e); Ej_j, EjS_i, EjN_i, Slack_i, Cloud_i).
- HyperfiniteLengthCategoriesPartIII (#42875): §§6–9, 11–17 (17(a)–(b): weights).
- HyperfiniteLengthCategoriesPartV (#42890): §§1–4 (forms supported on worlds, the master oracle).
- HyperfiniteLengthCategoriesPartVI (#42895): §14 (sectors, obj, up).
- GlobalAndLocalRegisters (#42955): §§3 (3(a)–(c)), 5, 7, 8, 9 (9(b)), 11, 13 (13(ii), (iii), (v),
  (vi)).
- InterpolationAtRetainedPlaces (#43077): §20 (RichAt), §21 (pools, paints, read, Prediction).
- SimultaneousFeasibilityOfPrices (#42751): §§1, 4, 5, 6 (6(b)–(c)), 7 (7(b) Blanket, 7(c) Prices).
- ObstructionToMixingPartII (#43028): §1. ObstructionToMixingPartIII (#43029): §21 (21(b) Veto).
- SimultaneousArithmeticRealization (#42823): §§1, 2 (2(a), Ready in 2(e)).
- RestrictionSpacesOfStations (#42910): §17 (17(b) gauges: ht a weight, the Lipschitz bound).
- SimultaneousNearMinimizers (#43012): §17 (17(d), the shelf queue and capacity).
- ActivationOfProjectedProductsPartII (#42698): §14. SamplingFromExpandingNets (#42916): §6.
- ExtractionOfGaussianFlags (#43145): §§1(a), 1(c), 1(d), 8, 9(a).
- NonstandardExtensionsAndTransfer (#42755): §8, a relation only (§16).

**On main.**
- GraphConnectivityAndFlows §4.1, with addition A1.
- ComparisonSortingAndSelection §4.1 (comparator networks): a relation only (§14).
- SlopesOfHermitianVectorBundles §3.1 (under RiemannHypothesisForDirichletLFunctions; largest
  maximisers of deĝ − θ·dim, non-increasing in θ) and the route of its §3.5 (a group action
  preserving g_θ preserves its largest maximiser): comparisons for A1 (iii)–(iv).

**Addition** (searched as the report records; it states what is new).
- **A1. To GraphConnectivityAndFlows §4.1, "Tilted maximisers of a supermodular function; invariant
  minimisers".** The filed clauses (i)–(iv), with G2's (ii′) and its hypothesis refinements. Already
  stated, and cited in A1 rather than restated:
  - the sublattice of minimisers of a submodular function (`TauCeti.IsSubmodular.isSublattice_minimizers`),
    the clause "the maximisers of one w_θ form a sublattice" of (iii) and the first step of (iv);
  - exact uncrossing (`TauCeti.IsSubmodular.isMinOn_sup_inf`, applied to −w_t), which is (ii) at
    s = t with ε = ε′ = 0.

  The rest is new: no roadmap on main, in an open pull request or on the board, and neither library,
  states ε- or J-maximisers of w − θ·μ, the tilted inequality (i), the order of maximisers across
  tilts (iii), or the invariant minimiser of a finite orbit (iv).
  - *Routes checked.* (i)–(iv) as filed, and (ii′) (report).
  - *Placement.* MatroidOptimization's "Scope and ownership" assigns submodularity on lattices to
    GraphConnectivityAndFlows §4.1.
  - *Coordination.* C11 (RestrictionToSynchronizedIntervals A2).
  - *Comparison only.* `TauCeti.RankDegree` (Harder–Narasimhan series for a strictly monotone modular
    ℕ-rank).

**Mathlib names the routes and G3 cite** (each checked at the pin): `convexHull` (§5),
`ZMod` (§15), `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker`,
`LinearMap.graph` (G3).

## Consumers

- **VerticalFluxReductionPartIII** (#42193): the reduction takes §3(b) as its goal and builds on
  §§1–3, 8–12, 16, 18–19 (C1).
- **RestrictionToSynchronizedIntervalsPartII** (#42328): the flux theorem (§3(b)) is one of the five
  hypotheses of its arrangement.
- **RestrictionToSynchronizedIntervals** (#42327): names §12's addition (C11).
- **Through Part III, the end goals the filing names:** TateShafarevichFiniteness (main),
  RankAndOrderOfVanishing (#7620) and ZerosOfEllipticLFunctions (#7622).
- **Through A1:** any later user of parametric submodular optimisation on lattices.
- **Gaps in other briefs.**
  - ActivationOfProjectedProductsPartII's consumer list omits this part (§14 on §2's Needs line).
  - GlobalAndLocalRegisters's entry for this part omits §8 (on §7's Needs line) and §13(vi) (cash,
    in §5's route).

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition (M2) | Definitions 10.2–10.4 (p. 273); §10.1.2 (pp. 273–274); Theorem 10.7 (p. 274); §10.1.3 (p. 275); §§12.1, 12.1.1 (p. 328); Theorem 12.3 (p. 329); §12.2 (pp. 330–331); Definition 12.5 (p. 333); Proposition 18.3 (p. 477); Theorem 18.5 (p. 484) | openai/math at commit 25d68c0, `paper.pdf`; the authors' repository, Apache-2.0; `author-page`, certified |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, preprint, December 19, 2026 edition (M1) | Theorem 3.65 (p. 88) | same repository and commit; `author-page`, certified |
| OAI26lib | OpenAI, formal library accompanying the preprints, `lean/OAI` | the files of the manifest's locator, by declaration (C2) | same repository and commit; `author-page`, certified |

Both manuscripts are machine-written and not refereed. The library is consulted as text; nothing
was built. No text is missing: `needs-references.toml` is not written. A1, G1 and G3 are elementary
and need no further source.

## Risks

- **R1. Foundations far above the library.** Every object of the part is defined in board designs
  that are not yet written and not in the merge order: HyperfiniteLengthCategories I–VI,
  GlobalAndLocalRegisters, InterpolationAtRetainedPlaces, SimultaneousFeasibilityOfPrices,
  ObstructionToMixingPartII–III, SimultaneousArithmeticRealization, RestrictionSpacesOfStations,
  SimultaneousNearMinimizers, ActivationOfProjectedProductsPartII, SamplingFromExpandingNets and
  ExtractionOfGaussianFlags. Part I itself is still at triage. This part can be designed now against
  their filed numbers, but it merges only after them. If one of them renumbers, the design follows
  that supplier's table from filed ids to its sections.
- **R2. The acceptance test.** Length categories, mills, pools, R_G, legality and sectors are in
  neither pinned library. At the pins, `Suggested.lean` can state G3 (finite-dimensional linear
  algebra, `ZMod 2` vectors, real arithmetic). It uses no sorry'd data and no `set_option`. The
  headlines (§§3(b), 8, 19(e)) are recorded as not statable until their suppliers exist.
- **R3. The addition.** A1 goes to a roadmap on main through the board's additions mechanism, as one
  unit with RestrictionToSynchronizedIntervals's A2 (C11). If A1 is not taken, §12 is unaffected:
  §12(c) is proved directly by the splice of §12(a), and §12(d) by replaying (ii)'s argument (C10).
- **R4. Unrefereed source.** Everything rests on a machine-written manuscript and library. Triage
  checked by hand:
  - the statements of §§6(a), 6(b), 8, 12(d), 13(c), 15(b), 18(c) and 19(a);
  - the routes of A1, including (ii′);
  - the library declarations of C2 against the filed lines.

  It found no mathematical error. It found the homonyms of C4, the external errors of §12(d) (C10),
  and one mis-titled locator (C2).
- **R5. Size and hidden arithmetic.** Nineteen sections over 47 library files. Layers 3–5 are a long
  proof whose comparisons of constants the Lean hides in one tactic. The design writes each out (C6).
- **R6. Forward status.** §3(b)'s status depends on Part III §18. If Part III renumbers, the pointer is
  updated in prose (C3).
