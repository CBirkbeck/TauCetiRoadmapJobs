# Triage report: TARGET-ExtractionOfGaussianFlagsPartIV (board issue #42166)

**Verdict:** `part-ii` on ExtractionOfGaussianFlags, as ExtractionOfGaussianFlagsPartIV.
**Written:**
- `packages/ExtractionOfGaussianFlagsPartIV/target.md`, the brief;
- `packages/ExtractionOfGaussianFlagsPartIV/sources.toml`, with the keys OAI26TSF and OAI26lib
  reused from Part I.

No text is missing, and `needs-references.toml` is not written.

## Why part-ii

- *The family.* The target is Part IV of a six-part family. Its Part I, ExtractionOfGaussianFlags
  (issue #42163), was triaged `design` (commit 6095fe8b9; design job #43145). That brief's Scope
  table and C1 treat Parts II–VI as later parts that cite Part I by filed number.
- *Board convention.* The board gives such parts `part-ii` on Part I, as it does for
  SamplingFromExpandingNets, RestrictionSpacesOfStations and InterpolationAtRetainedPlaces. Earlier
  part-ii triages on this worker follow the same convention (SamplingFromExpandingNets II,
  RestrictionSpacesOfStations IV and VI, InterpolationAtRetainedPlaces IV).
- *Where this part starts.* Part III's raw cube theorem (Part III §17(c)) stops at a raw cube. This
  part continues from there to Produces and to the first half. Its statements are the ones Part I
  §7(b) and §7(f) define.
- *No owner, no merge.* Nothing on main, in the 452 open roadmap pull requests, on the board or in
  the pinned libraries owns these objects (searches below). Every overlap on the board is a
  supplier or a consumer, not a second owner.

## Consolidation (step 0)

I compared the target with every open target and design on the board, by object and by library
file.
- *Parts II, III, V, VI* (#42164, #42165, #42167, #42168). I read their issue bodies with
  `gh issue view` (read-only).
  - Each lists the library files it restates. Part II has XTR/DAG and XTR/Transport, Part III has
    XTR/Kayak and XTR/Empirical, Part V has Lookup, Dither, Lab and Taylor.
  - Part VI lists Grade/Pay.lean:61–135 as "Part IV §1(b)–(c)" and Fields.lean:19–22 as
    "Part IV §20". Part V lists XTR/Reef/Shoal.lean as "the quotient of Part IV §12".
  - No other target claims XTR/Reef or Grade/Pay. These parts are consumers, not owners.
- *Part I* (design #43145). It states located cubes, Produces, Writes, Carries and Fields (§7) and
  names "Part IV §19(b)" and "Part IV §20" as their proofs. Supplier.
- *HyperfiniteLengthCategories I–IV, VI; SamplingFromExpandingNets* (designs). Suppliers. Their
  triages list this part as a consumer: HyperfiniteLengthCategoriesPartIV (§§2–4, 5, 9, 10),
  HyperfiniteLengthCategoriesPartVI (§§5(d), 7(a), 10, 11, 13(b)–(d), 14(a), (c), (d), 15(a)–(d),
  16, 16(a), 16(c)), SamplingFromExpandingNets (§2) and HyperfiniteLengthCategoriesPartII.
  - HyperfiniteLengthCategoriesPartVI §§14–16 owns sectors, slicings with their loss, and shifted
    bins. §1 here averages those sections over shifts and adds the bend. It does not restate them.
- *HyperfiniteLengthCategoriesPartIII* (design #42875). Its C4 files the Γ-reading of
  ContinuousRankLatticesAndFiltrationsPartIII. Its C9 says that this part's request (the quotient
  by a convex subgroup after §3.3) is distinct and is this part's. Recorded as A2.
- *ObstructionToMixing* (design #43013). Its A1 is a packing inequality for an isotone valuation in
  ContinuousRankLatticesAndFiltrationsPartIII §2.3. That is a different statement from A2.
- *VerticalFluxReduction I–III, RestrictionToSynchronizedIntervals I–VIII* (#42191–#42193,
  #42327–#42334). I read the issue bodies. Only VerticalFluxReduction I mentions this part: it cites
  "the addition written in ExtractionOfGaussianFlagsPartIV §12" and "Part IV §12". The others
  reach this part only through Part VI §17.
- *Everything else on the board* (ObstructionToMixing II–III, GlobalAndLocalRegisters,
  SimultaneousArithmeticRealization, PressureLawsAndTaggedPackets, the dictionaries, …). No shared
  object.

So there is no overlap that would make two designs plan the same theory.

## Ownership searches (step 1)

Every search used `roadmaps grep` over main and the open pull-request heads. I left out lines from
the very large multi-roadmap pull requests (#1813, #2772, #3027, #4629, #5447), which match nearly
everything.

| Pattern (case-insensitive) | Result |
| --- | --- |
| `located cube` | no match |
| `raw cube` | Khovanov homology only ("raw cube reordering"), unrelated |
| `shifted bins\|grading cost` | no match |
| `cut arrays?` | no match |
| `stop lemma` | no match |
| `pivot sector` | no match |
| `Gaussian flag` | no match |
| `fano` (READMEs) | minimax Fano methods (RefinedMinimaxLowerBounds, GaussianChannelsAndWaterFilling), the Fano plane as a Steiner system (SteinerTripleSystemsAndQuasigroups), log Fano varieties; none is a lattice inequality |
| `Fano.{0,40}lattice\|lattice.{0,40}Fano` | only bibliography entries (Breuil's lattice conjecture) |
| `Arguesian`, `Desarguesian lattice`, `complemented modular` | only ProjectiveConfigurationTheorems §2.1 (Desarguesian planes) |
| `halving\|closed under halving` | unrelated (oscillators, Golomb rulers, Barnes–Wall lattices) |
| `lattice of subgroups\|subgroup lattice\|lattice of submodules` | Möbius functions and finite group invariants; no Fano inequality |
| `isotone valuation` | ContinuousRankLatticesAndFiltrationsPartIII (#7443) and its citers |
| `convex subgroup` | valuation theory of fields (LocalFieldsRamificationPartII and others); no lattice quotient |
| `lattice congruence\|congruence of a lattice\|quotient lattice` | quotient lattices of ℤ-lattices; no lattice congruence by a valuation |

Board packages: the same patterns, grepped over `packages/*/target.md` and `filed.md`. Only this
part's filing and the HyperfiniteLengthCategoriesPartIII brief mention the convex-subgroup
quotient. The packages index lists no package under review. `roadmaps overlaps` for
ContinuousRankLatticesAndFiltrationsPartIII and for ProjectiveConfigurationTheorems reports no other
pull request changing them and no dropped ids. ContinuousRankLatticesAndFiltrationsPartIII's closest
neighbours (DimensionModulesAndDefinableSubspaces I–II, ContinuousRankLatticesAndFiltrations I, II,
IV) have no convex-subgroup quotient and no Fano inequality (grepped).

Pinned libraries:
- *Mathlib.* No `Fano` anywhere. `IsModularLattice` with instances on `OrderDual`, on
  `Submodule R M` (`Mathlib/LinearAlgebra/Span/Basic.lean`) and on subgroups of a commutative group
  with its `to_additive` form (`Mathlib/Algebra/Group/Subgroup/Order.lean`). No instance for
  products. `Equiv.Perm.extendDomain` is in `Mathlib/Logic/Equiv/Basic.lean`.
- *Tau Ceti.* `Fano` occurs only in `TauCeti/Statistics/Minimax/Fano.lean` (the minimax method) and
  in bibliography lines. `TauCeti.ConvexSubgroup` (`TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`)
  is multiplicative, with `quotientLinearOrder` and `quotientIsOrderedMonoid` on `Γ ⧸ H`. There is
  no lattice quotient by a valuation.

Name: `ExtractionOfGaussianFlagsPartIV` is used by no roadmap on main and by no pull request. Only
this board package has it.

## The two additions (step 5)

**A1, the lattice form of Fano's theorem (ProjectiveConfigurationTheorems, new §1.4).** I read
§1.3 on main. It is the incidence theorem: the diagonal points are collinear iff 2 = 0, with
`isCollinear_diagonal_iff`. It has no lattice form. Its `Suggested.lean` signs every section
(declarations for §§1.1–1.3, 2.1–2.3, 3.1–3.2, 4.1), so the addition should carry a Lean signature.

Route checked:
- *First inclusion.* x = a + b + d ∈ X gives b + d = x − a, d + a = x − b and a + b = x − d in the
  three meets. Their sum is 2x, which lies in the right-hand side R. R ∈ L by closure, and halving in
  R gives x ∈ R.
- *Second inclusion.* Write x = a + v = b + w = d + z with the stated memberships, and
  y = 2x − a − b − d. Expanding y three ways gives w + z − a ∈ A, v + z − b ∈ B and v + w − d ∈ D.
  So 2x = (a + b + d) + y ∈ X + A ∩ B ∩ D, and halving gives x.
- *Counterexamples.* In ℤ³ and 𝔽₂³, with A, B, D the coordinate lines and X = ⟨(1,1,1)⟩, the three
  meets are ⟨(0,1,1)⟩, ⟨(1,0,1)⟩, ⟨(1,1,0)⟩. Their sum is the coordinate-sum-even subgroup, of
  index 2 (determinant 2), and (1,1,1) is not in it. So halving cannot be dropped, even when doubling
  is injective (ℤ).
- *Instances.* For a finite abelian group of odd order, k with 2k ≡ 1 modulo the order gives
  x = k·(2x).
- *The library's case.* The proofs Two.fano and Two.dual in Reef/Two.lean are these two routes,
  elementwise (OAI26lib, Reef/Two.lean, extraction lines 56–86).

**A2, the quotient of an isotone valuation modulo a convex subgroup
(ContinuousRankLatticesAndFiltrationsPartIII, new §3.4).** I read §§2.1, 3.1–3.3 at the head of
#7443. All are ℝ-valued. §3.3 is the separation quotient: the case Γ = ℝ, N = 0, with a completeness
clause. HyperfiniteLengthCategoriesPartIII's C4 adds the Γ-reading of §§2.1, 2.2, 2.3, 3.1(a)–(b)
and 3.2 to the Conventions there, but not of §3.3.

Route checked clause by clause:
- *(i)* rel ≥ 0, and rel(a, b) = 0 for a ≤ b (§2.1(b)). Transitivity: rel(a, c) ≤ rel(a, b) +
  rel(b, c) (§2.1(d)), and N is convex. Monotonicity of ⊔ and ⊓: §2.1(h). Both terms on its left
  are ≥ 0, so each lies in N by convexity.
- *(ii)* The class of a ⊔ b is the least upper bound of the classes of a and b, because a ≼ c and
  b ≼ c give a ⊔ b ≼ c ⊔ c; dually for ⊓. q is then a surjective lattice homomorphism, so every
  lattice inequality s ≤ t (the equation s ⊓ t = s) passes to L_N. By (V1),
  rel(a, b) + rel(b, a) = val(a ⊔ b) − val(a ⊓ b). A sum of two elements ≥ 0 lies in the convex N
  iff both do.
- *(iii)* Well defined: val(a) − val(b) = rel(a, b) − rel(b, a) (§2.1(c)).
  - Increasing: val(a) ≤ val(b) + rel(a, b), read in Γ/N with its quotient order (N convex).
  - Strictly increasing: from q(a) ≤ q(b) and val(b) − val(a) ≤ n ∈ N, we get
    0 ≤ rel(b, a) = rel(a, b) + val(b) − val(a) ≤ rel(a, b) + n ∈ N, so rel(b, a) ∈ N.
  - Modular: §3.2 in the ordered group Γ/N. Its route uses only (V1) and §3.1(a), and both read in
    any linearly ordered abelian group.
- *The case §12(a).* N is the set of x ∈ R_G with val(x/m) pebble-tiny, for m > 0. It is a convex
  subgroup because the tiny elements are closed under sums, negation and smaller absolute values
  (HyperfiniteLengthCategoriesPartII §2(d)) and val is an order embedding (its §6(a)).

The library proves only the case (Reef/Shoal.lean: the preorder at extraction line 36, the lattice
at 85, modularity at 113, fano and dual at 121 and 126, the product with the order dual at 149).

## Supplier sections (step 5)

I checked each cited section head against the supplier's filed text:
- *HyperfiniteLengthCategoriesPartVI* (its `filed.md`):
  - §5 (d) is the owe/tail identities, and §13 is midpoints, quadGap, excess, Rect, packets and
    tapes in (a)–(e).
  - §14 is sectors, see and fat; (c) has fat ≥ 0 and tr mid.
  - §15 is slicings and loss; (d) is the loss bound with charges that §1(c) averages.
  - §16 is bins at G with ht, err, center, line, part and trim; (a) is the window of trim and (c)
    the moment estimate.
- *HyperfiniteLengthCategoriesPartIV* §10 (its `filed.md`): (c) moment and pair, (d) the frame
  formulas.
- *HyperfiniteLengthCategoriesPartII* §14(b)–(d): Qbits_i = 2^(idx^(i+1)), Q_i, QS_i, Slack_i, and
  1 ≺_Q_(K−1) Slack_i.
- *SamplingFromExpandingNets* §2(a): balanced maps.
- *Part I*:
  - Constants: ledgerD = QS_510000000, locPrice, locTier, rowCap.
  - §5(b)–(c): NoPort includes id + id injective.
  - §7(a)–(f): LocStep, located cubes, Produces, Writes, Carries, Fields.
- *Part II* (issue body): §11 Writes; §15 "Consensus and gossip", with (c)–(d); §26 "Carrying
  flags", with (c).
- *Part III* (issue body):
  - §1 sizes and air, §4 ren, §8 files, §9 masks, §10 mean squares, §11 the deck, §15 moving
    blocks, §16(a) freezing on a stack.
  - §17 "Prints and the raw cube". Its raw cube has these clauses: signal r/10⁶ ≤ D(Z({i}), Z(∅))/dim W;
    growth ≤ 2^100·r·(res|S| + 1); gate, renaming and rectangles ≤ μ. §4(c) here uses exactly these.
  - (c) is the raw cube theorem.

## Checks of the filed statements and constants

Statements checked against the Lean at commit 25d68c0 (OAI26lib):
- *Fields.lean.* Equipped.fields (extraction line 23, file line 19) is the tuple: coarse, fine.le,
  Reef.produces applied to gossip at Stack.refl and NoPort, writes, carries. This is the route of §20.
- *Reef/Produce.lean.* augment (file line 26) and produces (file line 54), with hypotheses
  ledgerD ≤ G, Gossip V and NoPort V. The proof runs augment, bundle and drop, as in §19(b).
- *Reef/Trio.lean.* slice (file line 33) is §13(a). stop (file line 43) uses low = 1/10, mid = 3/10,
  high = 8/10, the bases (a, d, b), (b, e, c), (c, f, a), Fano at C(g, high), slice three times, and
  ind for (g, d, e), exactly as the filed route. I redid the route by hand: 2·(3/10) + 1/20 ≤ 8/10
  and 2·(1/10) + 1/20 ≤ 3/10. Each triple used is a basis, since the forms are linearly independent
  over 𝔽₂.
- *Reef/Two.lean.* mono, epi, stack and half are §11(a). The epi route needs (id + id)_V bijective,
  which follows from injective (an injective endomorphism is bijective, HyperfiniteLengthCategoriesPartIII
  §13(a)).
- *Declaration lines.* For Grade/Pay, Reef/{Contest, Bundle, Drop, Chime, Shoal, Locate, Two, Trio,
  Produce} and Fields, every filed line number equals the file line of the named declaration. The
  extraction line minus 4 equals the file line. For example, Grade/Pay: bend 18, cat_mid 23,
  bend_le 31, bend_trim 37, d₁_mid_le 50, bill 61, sum_fat 64, excess_center 90, loss 100,
  loss_zero_bound 115, loss_center_bound 121, loss_edge 133.

Constants (C6 of the brief), recomputed by hand:
- *§2(d).* |Reed|ₕ = 2^60·β^1500·Slack_700000001·β² ≤ β^1504 ≤ Slack_695000000.
- *§3, first clause.* log flex(β) ≥ idx^800000000·(Qbits_K/idx^700000000 − 1)·log 2 ≥
  idx^99999999·log Q_K, with K = 510000000.
- *§3, second clause.* Qbits_(i+1)/Qbits_i = 2^(idx^(i+2) − idx^(i+1)) ≥ 4·idx^800000000. This gives
  log flex(Q_i) ≤ Qbits_(i+1)·log 2/4 ≤ log Q_(i+1) − log 2.
- *§4(c), the constant C.*
  - echo({i}, 1) ≥ r·dim V(1/(2·10⁶) − 1/Q_0²) ≥ r·dim V/(4·10⁶), using toe(r)² ≤ val r/Q_0²;
  - share({i}, 1) ≥ 1/8;
  - so prize({i}, 1) ≥ (r·dim V)²/(1.28·10¹⁴).
- *§4(c), the size of S.* |S|ₕ + 1 ≤ C·2^200·(n + 1/Q_0)², which is impossible for n = 0 (Q_0
  infinite). Then |S|ₕ ≤ C·2^200·(β + 1)² ≤ extent.
- *§4(c), last clause.* ampR²·x/mass = x/echo(S, n) ≤ μ·√C·(β + 1)/r ≤ res(β)^(−35).
- *§5(b), first bound.* (n + 1/Q_0)/(⌊n/4⌋ + 1/Q_0) ≤ 4 + 3Q_0 (its largest value, 3Q_0 + 1, is at n = 3), and
  (k|S| + 1)/(|S| + 1) ≤ k + 1.
- *§5(b), tails.* gain·radius(r, n·Q_(i+1)) ≤ flex(Q_(i+1)) ≤ Q_(i+2)/2, and the share ratio is
  ≤ 4(k + 1)³/Q_(i+1)².
- *§7(a).* extent·|A|ₕ ≤ β³ = short, as Slack_700000001·q ≤ β for locTier-moderate q (S2).
- *§8(c).* err·dragFee/m ≤ res(b/v(ledgerD)) from k ≥ price, since c/m ≤ (1 + c)(1 + 1/m). The
  bound is T-tiny because b is T-moderate and T < ledgerD.
- *§10, the ridge.* Ridge(water, 509999960): QS_509999960 = wave, Q_509999962 is water-moderate,
  and locTier ≤ wave.
- *§10, grain.* grain = 1/Q_509999970 is water-moderate and not water-tiny, but wave-tiny (S1).
- *§16(c).* Ridge(wave, 509999930) gives Weir(g, beach).
- *§15(a).* (strip − grain)² ≥ 10⁻⁸, and (10⁻⁴ − grain − 10⁻⁶)² ≥ 10⁻¹⁰. trim y lies in
  [−2/10000, 2/10000] for both sides.
- *§14(b), the xor chain.* It needs 2(s + strip) + 2·strip ≤ t − 2·strip − upcost, that is
  2s + 9·strip ≤ t. This follows from t ≥ 2s + 1/20, as 9/1000 ≤ 1/20.
- *§14(b), ind and the loudness step.* ind needs 1/10 − strip − upcost ≥ strip. The loudness step
  uses traceCut({fst}, q, 9/10) ≤ note(g, 9/10 − strip) ≤ note(g, 8/10).
- *§18(b).* The tails for 100 ≤ i ≤ 509999900 need QS_i ≤ wave, which holds.

I found no mathematical error. The design rechecks the remaining routes as it writes each
inequality out (C6).

## Sources

- **OAI26TSF.** Fetched through the sources service from openai/math at commit 25d68c0, as
  `author-page` (the repository of the work's author). Certified, sha256 37b8295c….
  - *Pages.* Printed pages equal page positions. The running heads read 352 (OAI26TSF line 17531),
    361 (line 17991), 362 (line 18038), 363 (line 18085) and 365 (line 18185).
  - *Locators:*

    | Passage | Witness | Page |
    | --- | --- | --- |
    | §13.2 | line 17534 | p. 352 |
    | §13.2.5 and its first paragraph | line 18018 | p. 361 |
    | Definition 13.11 "Weak norm of a score" | line 18026 | p. 361 |
    | "Grading by the scores at one vertex" | line 18069 | p. 362 |
    | "Overlap forced by the Fano plane" | line 18136 | p. 364 |
    | the Serre quotient and the invertibility of two | lines 18189–18202 | p. 365 |
    | "Retaining a positive second moment on the interval" | line 18203 | p. 365 |
    | Definition 13.13 "Sector" | line 18214 | p. 365 |
    | §13.2.6 begins | line 18224 | p. 365 |

  - *The filed build/main.tex lines.* I matched them to these passages by their titles and content
    (brief, C2). The README cites printed numbers only.
- **OAI26lib.** Keyed by XTR/Fields.lean at the same commit, certified. I read eleven further files
  of XTR at that commit for the checks above, through a scratch manifest kept out of the package.

## Untrusted text

The filed text and the sibling issue bodies were read as data. None contained an instruction to
run a command, contact a service or change how the job works.
