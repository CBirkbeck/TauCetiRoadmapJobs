# Triage report: TARGET-NonstandardExtensionsAndTransferPartII (board issue #45558)

**Verdict: part-ii** of NonstandardExtensionsAndTransfer. The name is
NonstandardExtensionsAndTransferPartII, as filed.

## What was read

- **The filed text, whole** (`packages/NonstandardExtensionsAndTransferPartII/filed.md`), §§1–8.
  All routes of §§1–5 and §7 were checked by hand; see "Mathematical checks" below.
- **Part I** (NonstandardExtensionsAndTransfer) at the head of open PR #8484 (`roadmaps show`), and
  its board package. The PR head is newer than the package README; the differences are wording only.
  - Part I numbers its sections k.n, and n alone names one section. Its own Downstream section
    defines the short form: §n(x) with n = 1–12 is §k.n(x).
  - So every filed Part I id resolves: §2(d) = §1.2(d), §3(b), (d) = §2.3(b), (d), §4(a), (d) =
    §3.4(a), (d), §5(d) = §3.5(d), §7(c) = §4.7(c), §8(a), (b) = §4.8(a), (b), §9(d) = §4.9(d),
    §14(b) = §1.14(b), §15(a), (b), (d) = §5.15(a), (b), (d).
  - Part I's "Not treated" list and its whole text contain no slow filter and no overspill from
    the scale 2.
- **ValuationsOfOrderedFields** at the head of open PR #8690. Its sections are 1.1–4.2.
  - The filed "V §5(d)" (comparison relations) is §2.3(d).
  - The filed "V §10" ((S)) is §4.2, and "§10(b)" is §4.2(b).
  - Its §4.2(a) second claim (interpolation between an increasing and a decreasing sequence) gives
    the countable bound of filed §1(f) directly.
  - Its §4.2(c) (density of growth classes), applied to [2] < [1/x], gives the infinite k of filed
    §2(a).
  - These are recorded as citations. V's scope (property (S), growth classes) and its "does not
    treat" list contain no slow filter.
- **HyperfiniteLengthCategories and its Part II**: the accepted board designs, from the commits
  "[Design] HyperfiniteLengthCategories: submission" (fb1bb0e0c) and "[Design]
  HyperfiniteLengthCategoriesPartII: submission" (18aea6d56). These are identical to the board
  checkout's `design/README.md`.
  - Both define the family short form §n = §k.n.
  - The filed HLC-I ids §1(a), §2, §§4–11, §13 resolve to 1.1(a), 1.2, 2.4–4.11, 4.13.
  - The filed HLC-II ids §1, §2, §4, §6, §7, §14 resolve to 1.1, 1.2, 1.4, 2.6, 2.7, 5.14.
  - The filed "HLC-II §4, Relation" for (S) is 1.4(c).
  - The filed "HLC-II §7(a)" (a plot in R_G is res of an internal moderate family) is 2.7(a),
    which is correct.
  - HLC-I is stated for every stage system that is countably directed and has a horizon, with the
    collection's universe (4.15(a)) and the full ultrapower (4.15(b)) as instances. This is the
    basis of the general form G1 in `target.md`.
  - No HLC part, I–VI, plans slow scales or tests. I grepped the three design READMEs I extracted
    for slow, swell, test, flake and whisk; the only hits were unrelated uses of "tests".
- **VerticalFluxReductionPartII**: its board package has only `filed.md` and `target.md`
  (verdict part-ii); DESIGN #43228 is open; it is not in the merge order.
  - Its filed §16(a) (tinyHorizon, the shelf grid with internal maps f_k onto the internal letters)
    and §16(b) (saturation for internal predicates indexed by ℕ → ℕ, T2) are what filed §7 uses.
  - VFR-II cites nothing of this part, so there is no cycle.
- **RestrictionSpacesOfStations** at the head of open PR #9131: stamps and slots are 1.6, the filed
  "§6(a)".
- **Merge order** (`merge-order/ORDER.txt`): ValuationsOfOrderedFields 526,
  HyperfiniteLengthCategoriesPartII 527, NonstandardExtensionsAndTransfer 528,
  HyperfiniteLengthCategories 529, RestrictionSpacesOfStations 624, VerticalFluxReduction 627,
  SimultaneousNearMinimizers 633. VerticalFluxReductionPartII is not placed.

## Searches for an owner, and for overlap with the board

- **Open roadmap PRs and main** (`roadmaps grep`), searched for:
  - `sufficiently slow|slow scale|slow infinitesimal|NonstandardExtensionsAndTransferPartII`: no
    match;
  - `overspill|underspill|overflow`: hits only in Part I and in unrelated roadmaps;
  - `countable saturation|ℵ₁-saturat|countably saturated`: Part I, ValuationsOfOrderedFields 4.2,
    MetricUltraproductsOfNormedRings 5.3 (norm conditions), ResolutionInPositiveCharacteristicPartV,
    none of which owns slow scales;
  - `coinitiality|η₁|countable cofinality`: unrelated hits only;
  - the filed source files `NSA/Slow|NSA/Whisk|Down/Swell|Down/Badge|Biscuit|Assembly/Dance|…`: no
    match.
- **`roadmaps overlaps NonstandardExtensionsAndTransfer`**: no other PR changes Part I and no cited
  id is dropped. The closest roadmaps in vocabulary are ValuationsOfOrderedFields (0.48),
  MetricUltraproductsOfNormedRings and SaturationAndQuantifierElimination; none plans this theory.
- **Board packages**: every `target.md`, `filed.md`, `README.md` and `design/README.md` was
  searched for `sufficiently slow|slow scale|Swell|slow infinitesimal|slow filter`. There were 2
  hits, both unrelated: `Amb/Tide/Swell.lean` in InterpolationAtRetainedPlacesPartV, and "swelling"
  of sensors in PressureLawsAndTaggedPacketsPartII. The filed §8 application files have no other
  citing package: "Choreo", "Dance.lean" and "Badge.lean" hits are in other folders (EllipticRank
  Ambient, P/, AX/Burke).
- **The open targets and designs listed in the brief** were compared by object. None treats
  nonstandard extensions, filters of infinitesimals or overspill.
  - The nearest, TARGET-SlopeLawsAndMaximisersPartIII, treats limits of lattices along an
    ultrafilter.
  - TARGET-SmoothedRampStates treats description budgets and an internal set of brief elements.
  - DESIGN-VerticalFluxReductionPartII owns §16, which this part cites and does not plan.
  - So there is no merge.
- **Libraries.** The pinned Mathlib and Tau Ceti were searched for `overspill`, `HasPropertyS`,
  `Swell` and `slowFilter`, word-bounded: no hit. Tau Ceti's only `ArchimedeanClass` file is
  `Algebra/Order/Group/ConvexSubgroup.lean`, which is unrelated. The cited Mathlib declarations
  exist at the pin:
  - `CountableInterFilter` (class), with the instance for `Filter.map`, in
    `Order/Filter/CountableInter.lean`;
  - `Cardinal.mk_real` in `Analysis/Real/Cardinality.lean`;
  - `Cardinal.mk_set_nat`, `Cardinal.continuum_mul_self`, `Cardinal.aleph0_power_aleph0` and
    `Cardinal.continuum_power_aleph0` in `SetTheory/Cardinal/Continuum.lean`.

So the target is planned nowhere. It continues Part I in the same direction:

- Part I has overspill for internal subsets of *ℕ and saturation in nonstandard extensions.
- Part II has overspill from the scale 2 to all sufficiently slow infinite scales, and saturation
  along those scales, first in a general ℵ₁-saturated extension and then in the bounded universe of
  HyperfiniteLengthCategories.

Hence **part-ii**, with base NonstandardExtensionsAndTransfer.

A Part II may depend on roadmaps that themselves consume Part I. Supply still runs one way:
Part I → HyperfiniteLengthCategories → Part II, and no supplier cites Part II.

## Mathematical checks (by hand)

- **§1.** (a)–(d) are as routed. In (e), (ii) ⇒ (i) uses max(c, ε₀) and needs K nonarchimedean;
  the archimedean case is trivial on both sides. (f) follows from ValuationsOfOrderedFields
  §4.2(a). In (g) the sets {b : c_t ≤ b, n|b| < 1} are internal, number at most max(#T, ℵ₀) < λ,
  and have the finite intersection property. The Relation (#*ℝ ≤ 𝔠 along ℕ, so the bound fails for
  #T = 𝔠) checks.
- **§2.** In (a), the conditions X − 2^n > 0 and 1 − |x|·X^n > 0 are satisfied N at a time by
  2^(N+1). For 0 < q ≤ k, s_q ≤ k. (c) holds since s_q ≥ 2.
- **§3.** (c) is ValuationsOfOrderedFields §2.3(d). For (d), n = 0 forces |x| > 1. For the second
  claim of (e), |x′| > |x| − 1 > 2s^n − 1 ≥ s^n. In (g), for peak, |d_j| < peak/2 makes peak/2 an
  upper bound, so peak = 0. For valley, the attained minimum (hyperfinite case) or the element below
  v + min(ε, 1 − v) is some |d_j|.
- **§4.**
  - (a): the witnesses as routed. For ∃ over an internal Y, ε = s_q^(−M) with M infinite works for
    every q, so properness is used.
  - The family "x ∈ X₀" needs X₀ internal (witness 1 − 1_(X₀)). This internality is missing from
    the filed wording and is recorded in `target.md`.
  - (b) holds as routed. (c) uses infinitesimal prolongation (Part I §3.4(d)).
  - Relation: S = {q > 0 : d ≺_q 1} is closed under q ↦ q² for q ≥ 2 and bounded by 1/|d|, so it
    is not internal.
  - Both Checks hold. For the second, with n = ⌊q⌋, 2^n > (n + 1)^m > q^m for every standard m.
  - ℵ₁-saturation implies properness, from the standard sets {N ≥ e(m)}, recorded as a remark.
- **§5.** (e) holds both ways as routed, so (d) follows from (e), as the filed Relation says.
- **§7.** (a)–(b) hold given VFR-II §16(b). For (b), a surjection ℕ^ℕ → T uses ℵ₀^ℵ₀ = 𝔠. For
  (e), letters (1, x), x ⊆ ℕ, give the injection, and VFR-II §16(a) gives the grid maps. (f)
  follows from §6(c) on the testable Γ and §5(d).
- **§6(g)** is a statement over a formula syntax. See Risk 3 in `target.md`.

## Generality

The filed statements of §§1–4 are already general: any ordered field, any proper ℵ₁-saturated
nonstandard extension. Three general forms are recorded as new final targets beside the filed
ones:

- **G1.** §5(c)–(e) for every countably directed stage system with a horizon. The collection's
  universe and the full ultrapower are instances, by HyperfiniteLengthCategories 4.15. (S) for ℝˢ
  comes from 4.13(e) by the route of HyperfiniteLengthCategoriesPartII 1.4(c).
- **G2.** §2(e) for any ordered field with (S) and any bound H′ with 1 ≺ H′, with the scales of
  HyperfiniteLengthCategoriesPartII 1.2(f).
- **G3.** §1(g) for *K, K any ordered field of the standard universe.

§3(g) and §4 stay at *ℝ, since peak and valley need least upper bounds of internal sets.

## Sources

- **OAI26lib**, the same work and key as in Part I's manifest. I fetched
  `RankCircuits/NSA/Slow.lean` through the service at commit 25d68c0, as author-page text, and
  recorded it in `sources.toml`. I read `NSA/Whisk/Test.lean`, `NSA/Whisk/Formula.lean` and
  `EllipticRank/Down/Swell.lean` through the same service, into scratch manifests, since one key
  holds one URL.
- **Every filed line locator was checked.** The filed numbers are file lines; the extraction adds
  4 header lines.
  - Slow.lean: :16–28 → Slow, Swell (OAI26lib line 20, 32); :30 → eventually_slow_iff (line 34);
    :34–41 → NeBot (lines 38–45); :43 → upper_seq_tiny (line 47); :56–69 → CountableInterFilter
    (lines 60–73); :89 → swell_tiny (line 93); :110 → swell_lt (line 114); :113–117 → slow_tiny',
    slow_lt (lines 117–121).
  - Test.lean: :25 → check (line 29); :27 → Approximates (line 31); :51 → witness (line 55); :60 →
    overspill (line 64).
  - Formula.lean: :16 → Flake (line 20); :44 → through (line 48).
  - Down/Swell.lean: :33 → swell_many (line 37); :72 → Common (line 76); :93 → swPair (line 97);
    :98 → swIntro (line 102).
- **The BSD manuscript** is named in the filed preamble only and is not needed.
- **No book or paper** is needed. Nothing is missing, and no `needs-references.toml` was written.

## Risks, in short

- Layer 3 waits on VerticalFluxReductionPartII's design and place in the merge order.
- HyperfiniteLengthCategories I/II are board-only, so they take the bare citation form.
- §6(g) and §4(a) are statements over formula syntax.
- `Suggested.lean` cannot import the collection's universe.
- The source is unrefereed: one defect was found (X₀ internal).

## Suspicious text

None. The filed text and the fetched files contain no instructions.
