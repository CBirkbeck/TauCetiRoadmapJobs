# PORT-ExtractionOfGaussianFlagsPartII

Branch `roadmap/extraction-of-gaussian-flags-part-ii`, created from main at 2959c83, with one commit on top:
`e8ca0969b64282f52dc4d45f464b23ef4d02bb14`, "ExtractionOfGaussianFlagsPartII: roadmap (README, Suggested.lean, metadata)".
It adds `TauCetiRoadmap/ExtractionOfGaussianFlagsPartII/{README.md,Suggested.lean,metadata.toml}` and changes nothing outside that folder.

The package README was already in the upstream order: Summary, `## How to read the build`, Conventions, Layers 1–5, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No reordering was needed.
`Suggested.lean` and `metadata.toml` are the package's files byte for byte. The README edits are listed under "README edits at the port" below.

## Build

`lake build TauCetiRoadmap.ExtractionOfGaussianFlagsPartII.Suggested`:

    ⚠ [1881/1882] Built TauCetiRoadmap.ExtractionOfGaussianFlagsPartII.Suggested (2.2s)
    warning: TauCetiRoadmap/ExtractionOfGaussianFlagsPartII/Suggested.lean:92:8: declaration uses `sorry`
    Build completed successfully (1882 jobs).

There is one warning, the `sorry` of `MidpointPseudometric.exists_seeds_consensus`, and no error.

## Gate

    gate ExtractionOfGaussianFlagsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee)

Dependency check (`gate --depcheck … --movable`):

    depcheck: 158 roadmaps, 826 edges, 0 problem(s)

It prints no UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee)
    sections: 0 finding(s) against 2959c83e5c5b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

This roadmap serves three arithmetic results that a machine-written source collection proves from named inputs:

- every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

Their proofs pass through VerticalFluxReduction, which applies the extraction theorem for Gaussian flags stated in ExtractionOfGaussianFlags. ExtractionOfGaussianFlagsPartIV proves the first half of that theorem from the three properties proved here and the raw cube of ExtractionOfGaussianFlagsPartIII, and ExtractionOfGaussianFlagsPartVI proves the second half and the theorem.

The roadmap works along a vertical arrow from an object V of a length category at a scale H to an object O at a smaller scale G. It reads integral flags of O by lists of tight sectors, adds flags by merging lists and runs list programs on a depth complete source. From these it proves three properties:

- exact prefix sums of legal families of integral flags (Writes);
- midpoint iteration to any precision, with one fair coin per round and one seed per time and vertex (Gossip);
- a vertical channel, found as a plateau of a logarithmic cost over a forest of shallow lattice moves, that carries legal families of integral flags to an object satisfying a recipient, with lengths controlled by the factor Q_0 at every tier from QS_100 to QS_509999900 (Carries).

It also states, against the pinned Mathlib, the consensus theorem in any pseudometric space with values in a linearly ordered field and a midpoint map that is nonexpanding at midpoints: one seed per time and vertex turns averaged midpoint errors at most r into pointwise errors at most (1 + 4n)·r. This is the general form of the consensus step on which Gossip rests, and it is the one statement of the Lean file.

## Dependencies that are still pull requests or board designs

- **Still an open pull request:** GlobalAndLocalRegisters. Its §4.11 (depth completeness) was read at the head of its pull request, e7d3cee.
- **Board-only suppliers:** ExtractionOfGaussianFlags, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII, HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartVI.
  - Each is an accepted design on the board and earlier than this roadmap in the merge order.
  - None is on main or in an open pull request, so `roadmaps resolve` lists their six roadmap names as "found nowhere". That is expected.
  - Each cited id was checked against `packages/<Name>/design/README.md`; the results are under "Supplier citations" below.
  - None of these designs has changed since the accepting review: the HyperfiniteLengthCategories designs date from 2026-12-25 and ExtractionOfGaussianFlags from 16:46 on 2026-12-26.
  - Following the package's device (Conventions, "Needs lines and Dependencies"), their sections are cited, with signs, in each layer's `### Dependencies`. The *Needs:* lines name these roadmaps only in a closing clause, because the section check would otherwise report UNRESOLVED for them.
  - When those roadmaps reach the content repository, the closing clauses can be replaced by signed citations.

## What moved from the Lean to the README

Nothing moved. `Suggested.lean` already met the Lean form:

- it states one headline (4.27), with the one structure that headline needs, `MidpointPseudometric`, which extends Mathlib's `PseudoMetric`;
- it has one proved `example`, the real line as an instance, which shows the structure is not vacuous;
- it has no padding, no sorry'd data and no `set_option`;
- its module docstring names the three headlines that are not statable at the pins (3.11, 4.15(c)–(d), 5.26(c)) and the carriers each one lacks.

All imports exist at the pins: `Mathlib.Algebra.BigOperators.Group.Finset.Defs`, `Mathlib.Algebra.Field.Defs`, `Mathlib.Algebra.Order.Ring.Defs`, `Mathlib.Data.Fintype.Card`, `Mathlib.Topology.MetricSpace.BundledFun`, `Mathlib.Basic.Real.Basic` and `Mathlib.Tactic.Ring.RingNF`.

Signature check: I put `#check @` for `MidpointPseudometric`, `MidpointPseudometric.mk`, `MidpointPseudometric.d_mid` and `MidpointPseudometric.exists_seeds_consensus` in one scratch file and elaborated it once. The elaborated theorem carries every binder in its own signature:

- `K` with `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`;
- `M` and `P`;
- `S` with `[Fintype S] [Nonempty S]`;
- `I`, `n : ℕ`, `r : K`, `a b`, `x₀`, `Y`, `hY₀` and `hY`.

Its conclusion is `∃ σ, ∀ t < n, ∀ i, d(Y (t+1) i (σ (t+1) i), μ(Y t (a t i) (σ t (a t i)), Y t (b t i) (σ t (b t i)))) ≤ (1 + 4 * ↑n) * r`. That is README 4.27 word for word, in the same generality. Nothing changed.

## Supplier replacements and duplication removals

At the port, none. The one replacement was already made in the package: following review remark C01, `MidpointPseudometric` extends Mathlib's `PseudoMetric` instead of restating its three laws.

Duplication sweep by object, after the edits:

- **Midpoint pseudometric, Busemann convexity at midpoints.**
  - Mathlib at the pin has no structure or class for a midpoint map; a grep for `Busemann`, `class … Midpoint` and `IsMidpoint` finds nothing. It has `dist_midpoint_midpoint_le` (`Mathlib/Analysis/Normed/Affine/AddTorsor.lean:299`), which is the instance the first Check of 4.27 names.
  - Tau Ceti at the pin has `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean:62`), which the comparison cites. It also has Busemann functions (`TauCeti/Topology/MetricSpace/Busemann.lean`), which are a different object.
  - Among the roadmaps: MetricPoincareInequalities (open) declares `IsCNMidpoint`, the CN inequality, which is a different and stronger law; 4.27 compares the two.
  - ArithmeticTensorPricesPartII (open) defines `IsBusemannConvex` for a real function of pairs, quantified over all points at fraction t. It has no midpoint map, so it is a different object, and no name is shared.
  - `roadmaps grep 'MidpointPseudometric|exists_seeds_consensus|midpoint pseudometric'` finds no match on main or at the open heads. The only board package that has the names is this one.
- **Consensus, seed selection.**
  - SamplingFromExpandingNets §2.15 covers gossip runs along nets.
  - MetricPoincareInequalities §2.7(d) and SamplingFromExpandingNets §2.15(d) cover the cost of consensus along a lazy walk.
  - None of them states a choice of one seed per time and vertex. They are compared in 4.15 as before.
- **Tight sectors, lists, merges, trails, forests, guards, plateaus, windows.** These exist only in this family. The closure of tight sectors under ⊓ and ⊔ stays cited from ExtractionOfGaussianFlags §2.3(d).

Ownership against open work: I checked by object with `roadmaps grep` and `roadmaps show` over main and the open roadmap pull requests (the tool's index of 534, which includes the 160 listed for this job), and over the board packages. This roadmap owns 2.3–5.26 and 4.27, as its Scope and ownership says.

- `MidpointPseudometric` is a new structure with no other owner.
- No declaration of `Suggested.lean` takes the fully qualified name of a declaration in another roadmap.
- `roadmaps overlaps`: no open pull request changes this roadmap, drops a cited id or adds the same id. The closest roadmaps (SamplingFromExpandingNets and its Part II, GlobalAndLocalRegisters, RestrictionSpacesOfStations, ObstructionToMixing) own nothing this roadmap owns; GlobalAndLocalRegisters §4.11 is cited.

## README edits at the port

1. **Summary, sentence 2 (timeless; the end goal and the chain).**
   - Old: "… stated in ExtractionOfGaussianFlags and applied by VerticalFluxReduction; … ExtractionOfGaussianFlagsPartVI is planned to complete it."
   - New: "Their proofs pass through VerticalFluxReduction, which applies the extraction theorem for Gaussian flags stated in ExtractionOfGaussianFlags; ExtractionOfGaussianFlagsPartIV proves the first half … and ExtractionOfGaussianFlagsPartVI proves the second half and the theorem."
   - Checked against the accepted design of ExtractionOfGaussianFlagsPartVI, whose Summary says this.
2. **Summary, length.** I tightened the setting sentence, the consensus headline and the neighbours sentence, without changing any hypothesis.
   - The consensus headline now says "start at x₀(i)" (it said "starts at x₀"), matching Y(0, i, s) = x₀(i) in 4.27.
   - The Summary falls from 675 to 637 words. That is still above the guide of about 500, because of the four headline statements with their full hypotheses; see "Unresolved".
3. **Downstream consumers, ExtractionOfGaussianFlagsPartVI.**
   - Old: "plans to use Writes and Carries as fields of the first half, through ExtractionOfGaussianFlagsPartIV".
   - New: it "takes Writes and Carries as hypotheses where it builds decks of rays, and Fields(O, P), of which they are two conditions (ExtractionOfGaussianFlags §2.7(f)), as the hypothesis of the second half".
   - This was checked against that design, whose 3.10(d)–(e) take Writes(O) and Carries(O, P) as hypotheses, and against its Scope.
   - The old line was wrong in one respect: Part VI takes Writes and Carries directly, not through Part IV.
4. **Conventions, "Formal statements".**
   - "whose carriers are planned in HyperfiniteLengthCategories and its Parts II–VI" became "whose carriers are targets of HyperfiniteLengthCategories and its Parts II, III, IV and VI". The old range included Part V, which is no supplier.
   - I dropped the closing sentence "It declares no sorry'd data and sets no option", which is about the form of the Lean file and not mathematics.
5. **Conventions, "Words with other meanings" (review remark N01, applied).** I added: the toll toll(x) = max(slack x, 0) of a sector (2.3(a)) is neither the toll_y(p) of a predicate in SamplingFromExpandingNetsPartII §1.4(c) nor the toll of a move of shapes in ObstructionToMixing §1.5. I checked both at their open heads (§1.4(c) "Crossings and tolls"; §1.5 "Prices, tolls and taxes").
6. **Two mixed citations made unambiguous.** In each, an id of this roadmap followed a signed citation of another roadmap, where a reader (and the tools) could take it for a section of that roadmap:
   - 5.17 route: "HyperfiniteLengthCategoriesPartII §4.12(a) and 3.9(a)" became "3.9(a) and HyperfiniteLengthCategoriesPartII §4.12(a)";
   - 5.26 route: "(HyperfiniteLengthCategoriesPartVI §4.12(a), 5.24(b))" became "(5.24(b) and HyperfiniteLengthCategoriesPartVI §4.12(a))".

The review's remarks C01 (`PseudoMetric`) and C02 (§4.13(a)–(b) in the HyperfiniteLengthCategoriesPartVI contract; the attribution of iterCap in the docstring) were already applied in the package and are kept.

## Supplier citations

Each cited id was checked by script against the cited text: the board designs for ExtractionOfGaussianFlags and HyperfiniteLengthCategories with Parts II, III, IV and VI; the open heads for GlobalAndLocalRegisters, SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, MetricPoincareInequalities and ObstructionToMixing; main for GraphConnectivityAndFlows and CATZeroSpaces.

- The script found 54 distinct (roadmap, id) pairs, all resolving to an existing heading. Its one apparent miss was the ambiguous "5.24(b)" in edit 6, which is this roadmap's own.
- I read the content of the rows that carry the headline contracts myself; they are marked "re-read" in the table below.
- The other rows were verified section by section by the accepting review, against the same unchanged texts.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.11 | ExtractionOfGaussianFlags §2.7 | yes | yes | re-read: (c) Writes, with n ≤ iterCap, G-moderate r ≥ 0, box [−nr, nr], is 3.11(b) |
| 5.26 | ExtractionOfGaussianFlags §2.7 | yes | yes | re-read: (e) Carries, with \|I\|ₕ ≤ Cloud_685000000, ledgerD-moderate r, factor Q_0, locPrice ≤ T ≤ locTier, is 5.26(c) |
| 5.25 | ExtractionOfGaussianFlags §2.7 | yes | yes | re-read: (d) apart and bad; bad's third term is dim V − dim(a′ ⊔ (a ⊓ b′) ⊔ (a ⊓ b ⊓ c)), as in 5.25(c) |
| 2.3, 2.4, 2.6, 5.16, 5.24, 5.26 | ExtractionOfGaussianFlags §2.3 | yes | yes | bands, arrows with bound and width, windows, (d) closure |
| 2.4, 3.11, 4.15, 5.26 | ExtractionOfGaussianFlags §§2.4, 2.5 | yes | yes | stacks; equipment and the Conventions (C2), (C4) |
| 2.4, 3.9, 3.10, 3.11, 4.13, 4.14, 4.15, 5.17, 5.20, 5.26 | GlobalAndLocalRegisters §4.11 | yes | yes | re-read at e7d3cee: programs (reads, constants, ⊓, ⊔, joins over small types), depth complete at D for t < D, reindexing, cases, substitution |
| 4.12, 4.14, 4.15 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | re-read: (a) pseudometric, sums, d(scale(X, a), scale(Y, a)) = max(res a, 0)·d(X, Y); (b) mid = scale(X + Y, 1/2) |
| 2.4, 5.24 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | re-read: (a) up(down U) = (U ⊓ hi) ⊔ lo, dim obj(through(a, b)) = D(b.lo, a.hi) |
| 1.2, 2.5, 2.6, 2.7, 3.9, 3.10, 3.11, 4.12, 4.14, 4.15, 5.26 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | ZSeg, integral flags, floors, d through codes |
| 1.1, 1.2, 2.3, 2.5, 4.14, 4.15, 5.16, 5.17, 5.18, 5.19, 5.20, 5.24 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 3.8, 4.10–4.13, 5.14 | yes | yes | headings present; content per the accepting review |
| 2.3, 2.4, 3.9, 5.16, 5.24 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9, 3.13, 3.14, 4.16 | yes | yes | headings present |
| 2.7, 3.11, 4.12, 4.15 | HyperfiniteLengthCategoriesPartIV §§1.4, 3.8, 3.9, 3.11 | yes | yes | headings present |
| 2.3, 4.13, 5.17, 5.19 | HyperfiniteLengthCategories §§2.5, 4.10 | yes | yes | headings present |

Comparisons and homonyms resolve as follows:

- GraphConnectivityAndFlows §4.1, CATZeroSpaces §2.1 and MatroidOptimization Layer 4 are on main. The "section that HyperfiniteLengthCategoriesPartIV adds at the end of MatroidOptimization Layer 4" is that design's planned §4.7 and is cited by layer and description.
- MetricPoincareInequalities §§2.4 and 2.7, SamplingFromExpandingNets §§2.14 and 2.15, SamplingFromExpandingNetsPartII §1.4 and ObstructionToMixing §1.5 are at their open heads.
- The homonyms in the HyperfiniteLengthCategories family are in the designs:
  - Part V uses "ready";
  - Part VI has §2.6, §4.14(d) (charge) and §4.15 (gradings and loss);
  - Part IV has §1.4(e) (moves), §3.8 (mass of an atom) and §3.10 (pairing);
  - Part III has §2.22.

Library declarations, checked at the pins (Mathlib 9a422c5b43, TauCeti f98bd9c3c20):

- `PseudoMetric` (`Mathlib/Topology/MetricSpace/BundledFun.lean:39`, for `[Zero R] [Add R] [LE R]`).
- `PseudoMetric.nonneg` (same file, line 133, for `[AddCommMonoid R] [LinearOrder R] [AddLeftStrictMono R]`).
- `Finite.exists_min` (`Mathlib/Data/Fintype/Lattice.lean:59`).
- `Finset.sum_comm` (the additive form of `Finset.prod_comm`, `Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean`).
- `Real.log_le_sub_one_of_pos` (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:309`).
- `dist_midpoint_midpoint_le` (`Mathlib/Analysis/Normed/Affine/AddTorsor.lean:299`, under `[SeminormedAddCommGroup V] [NormedSpace ℝ V]`).
- `TauCeti.IsSubmodular.isSublattice_minimizers` (`TauCeti/Order/Lattice/Submodular.lean:133`).
- `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean:62`, for t ∈ [0, 1]).

Each is as the supplier contracts describe it.

## Adversarial pass

Values were computed by me at the port. I gave the most attention to 4.27, the one formal statement. For the hyperfinite sections I recomputed every Check.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.27 route | general t < n | G(t,i) = avg_{s,u} d(Y(t,i,s), Y(t,i,u)); G(0,i) = 0 since Y(0,i,s) = x₀(i); G(t+1,i) ≤ 2r + (G(t,a(t,i)) + G(t,b(t,i)))/2 gives G ≤ 2t·r for all i at once; min_s g ≤ G; error ≤ 2(t+1)r + r + 2t·r = (4t+3)r | (4t+3) ≤ 4n − 1 < 4n + 1 for t < n; r ≥ 0 is forced by the hypothesis whenever some t < n and some i exist | none |
| 4.27, degenerate cases | n = 0; I = ∅; r = −1 with n = 1 and I ≠ ∅; S = ∅ | n = 0 or I = ∅: the conclusion is vacuous; r = −1: avg ≥ 0 > −1, so the hypothesis fails; S = ∅: no σ exists when I ≠ ∅, and (∑ over ∅)/0 = 0 | the statement holds without 0 ≤ r; `[Nonempty S]` is needed | none |
| 4.27 Check "a common seed" | S = I = {1..10}, n = 1, a = b = id, x₀ = 0, Y(1,i,s) = 10·[s = i] | avg error 10/10 = 1 = r; the common seed s₀ has error 10 > 5 = (1+4)·1 at i = s₀; g(1,i,i) = 90/10 = 9, g(1,i,s≠i) = 10/10 = 1 | σ(1,i) ≠ i with error 0: true | none |
| 4.27 Check "factor 1/2" | μ = x + y on ℝ at x = 1, y = a = b = 0; recursion with factor 1 | 1 > 1/2; G(1) = 2r, G(2) = 6r, G(3) = 14r = (2^(t+1) − 2)r | true | none |
| 4.27 Check "μ constant" | μ ≡ c | d(c, c) = 0 ≤ (d(x,a) + d(y,b))/2 | true; the theorem still holds (the route uses only d_mid) | none |
| 4.27 comparison: CN implies midpoint | CN at z = m(x,y) for (x,b), bounded by CN at x and at b for (x,y) | d(m(x,y), m(x,b))² ≤ [d(x,y)²/4 + (d(b,x)² + d(b,y)²)/2 − d(x,y)²/4]/2 − d(x,b)²/4 = d(y,b)²/4 | true | none |
| 4.27 comparison: converse fails | ℓ¹ on ℝ², a = (1,0), b = (0,1), z = 0 | d(0, (1/2,1/2)) = 1; right side (1 + 1)/2 − 2²/4 = 0 | 1 ≤ 0 fails, so the converse fails | none |
| 4.27 Lean context | `#check @` of the theorem | all binders explicit, no section `variable`; the hypothesis divides by `Fintype.card S`, as avg does | the generality equals the README | none |
| 2.3 Checks | empty I; pair(⊤, ⊥) | join(∅) = pair(⊥, ⊥) = (⊥ ⊓ ⊥, ⊥) = (⊥, ⊥); pair(⊤, ⊥) = (⊤ ⊓ ⊥, ⊥) = (⊥, ⊥) | true | none |
| 2.5 Check "size bound" | identity arrow; x = (⊤,⊤) for i ≤ N, (⊥,⊤) at N + 1, (⊥,⊥) after | ready of size N + 1 (antitone componentwise); bill(x, N+1) = Σ_{0<j≤N} (dim ⊤ − dim ⊤) = 0; slack(⊥,⊤) = dim V | not clean, and n = N + 1 > N: the bound n ≤ N is needed | none |
| 2.6 Checks | nil at (0,0); the shifted convention; form(1, z) | pass nil(0) = ⊤, pass nil(1) = ⊥ gives 0; shifted: X_{−1} = ⊤, X_0 = ⊥, which is const_(−1); form(1,z)(1) = join(south, (z₁ ⊓ north) ⊔ south) = trim z₁ | true | none |
| 2.7 Check "1 + 1 = 2" | x north at i ≤ 1 | weave_1(k) = x(0) ⊓ x(k) ⊔ x(1) ⊓ x(k−1) = x(k) ⊔ x(k−1) = x(k−1), north iff k ≤ 2 | reads const_2 at (2,0) | none |
| 3.11 Check | F = const_r, l | X(i,t) = const_(tr); X(i,l) = const_(lr) has cut ⊤ at lr | on [−lr, lr], within no [c, e] with e < lr when dim O > 0 | none |
| 4.12 Check | m = 1, x = nil, y north at i ≤ 1 | weave_1(k) = (north ⊓ y(k)) ⊔ (south ⊓ y(k−1)) = y(k); y(2k) north iff k ≤ 0 (const_0); y(2k−1) north iff k ≤ 1 (const_1); d(const_c, const_(1/2)) = (1/2)√(dim O) | within √(dim O) | none |
| 4.13 Check | n = 2 | keep_1(1,1) = (1,0); flip_0(1,0) = (0,0); keep_0(0,0) = (0,0) = keep_0(1,0) | true | none |
| 4.14 Check (a) | S = [2], f = (1, −1) | avg = 0; [not ok] averaging to 0 on [2] forces ok at both seeds; f(i,0) = 1 | f ≥ 0 is needed | none |
| 4.15 Check (a) sharp | X = A = B = const_0, Y = const_2 | mid(X,Y) = const_1, mid(A,B) = const_0: d = √(dim O); right side (0 + 2√(dim O))/2 = √(dim O) | equality | none |
| 5.16 Checks | identity arrow, h = (u,u), l = (w,w); arguments exchanged | raw = D(u,w) = dim(u ⊔ w) − dim w ≥ dim u − dim w, equality iff w ≤ u; exchanged: D(w,u) = 0 for w < u | true | none |
| 5.17 Check | \|J\| = 1 | K₀ = 2, K₁ = 8, K₂ = 128, K₃ = 2^15, K₄ = 2^31, K₅ = 2^63; closed form 2^(2^(d+1)−1)·\|J\|^(2^d) at d = 1: 8\|J\|² = 2(2\|J\|)² | true | none |
| 5.18 Check | d = 4, 5, 8 | 16/1000 < 1; 32/1000 ≤ 1/4; 256/1000 > 1/4 | true | none |
| 5.19 Checks | x = 0, 1/1000, 2, 5; the node at the cap | 0; fineRate·(5000 − 1)/10^6; 6·fineRate; 0 < 5·fineRate; tariff − fineRate·x = fineRate·x(4 − x); nodeBill(iterCap) = res(iterCap)·fineRate/res(iterCap) = fineRate | true | none |
| 5.21 Checks | the numbers; the tariff identity | mass h ≥ 0.999, mass l ≤ 0.001, F ≥ 0.998; slope(x)(y − x) − (tariff y − tariff x) = fineRate(y − x)[(5 − 2x) − (5 − x − y)] = fineRate(y − x)² | true | none |
| 5.22 Check | three lines of a plane | masses 1/2 each; a ⊓ b: 0; (a ⊔ b) ⊓ c: 1/2; a ⊔ b ⊔ c: 1; both sides of (iv) are 3A/2 + 3B/2; right side B/2 + 6·rent | true | none |
| 5.23 Check | F = 1/2, 0.998 | coef = 3; 1 + 1/0.998 = 2.002004 < 2.003 | true | none |
| 5.24 Check | x = south, north; the variant (h ⊔ x) | up(image south) = (south.lo ⊓ (h.lo ⊔ l.hi)) ⊔ l.hi = l.hi = up ⊥; up(image north) = h.lo ⊔ l.hi = up ⊤; the variant sends south to down(h.lo) = ⊤ | true | none |
| 5.25 Checks | x = 1, y = −1, z = 1; two lines of a plane | (x + y)/z = 0 while x/z = 1; complementary lines: apart = 0 + 2 − 2 = 0; a line with itself: apart = 1 + (2 − 1) = 2, first part 1/2 | true | none |
| Summary headlines vs layers | each of the four bullets against 3.11(a)–(b), 4.15(c)–(d), 5.26(c) and 4.27 | hypotheses compared clause by clause (testable I, G-moderate l ≤ d, r ≥ 0; ledgerD ≤ G, depth complete at iterCap, n ≤ iterCap, ε > 0; \|I\|ₕ ≤ Cloud_685000000, ledgerD-moderate r, dim W not ledgerD-tiny; finite nonempty S) | equal | Summary wording only |

## Unresolved

- **Summary length.** The Summary has 637 words, against a guide of about 500 for a long roadmap. The excess is the four headline statements, which carry their full hypotheses as the Summary rule asks. Shortening further would drop hypotheses, so I left it there.
- **Scope, for the human reviewers.** This is carried from the accepted review and is not a finding. The fourth headline, 4.27 with `MidpointPseudometric`, is the roadmap's own: no source and not the collection's Lean development. The other three are declarations of the unrefereed collection at commit 25d68c0.
- **Board-only suppliers.** Six suppliers have no content pull request yet (see "Dependencies that are still pull requests or board designs"). The `*Needs:*` closing clauses that point at the Dependencies paragraphs keep the section check green until those roadmaps reach the content repository.

## Filed text

There is one target (board issue #42164), with 26 numbered sections. The following is common to every row:

- Family citations follow the suppliers' ids: Part I §§3, 4, 5, 7 become ExtractionOfGaussianFlags §§2.3, 2.4, 2.5, 2.7; "HLC n §k" becomes the section with minor id k of that Part; GLR §11 becomes GlobalAndLocalRegisters §4.11.
- The citations of the board-only suppliers stand signed in each layer's Dependencies, with a pointer clause on the *Needs:* line.
- The manuscript is cited by printed page.
- The filed "Difference", "Manuscript" and "Classification" lines are Comparison paragraphs, and "Source" lines are Locator lines.
- The status T1 "proved in the collection's Lean development" is carried as filed.
- No row's statement was changed at the port.

| Filed | Here | Status |
| --- | --- | --- |
| §1 Named sizes | 1.1 | reworded |
| §2 Descent over moderate ranges | 1.2 | reworded |
| §3 Tolls, tight sectors and joins | 2.3 | reworded; the closure of tight sectors in (a) is cited: ExtractionOfGaussianFlags §2.3(d); the filed GraphConnectivityAndFlows §4.1 is kept as a Comparison |
| §4 Focus onto stacks | 2.4 | reworded |
| §5 Lists and their bill | 2.5 | reworded |
| §6 Reading and encoding integral flags | 2.6 | reworded |
| §7 Weaves, merges and flag addition | 2.7 | reworded |
| §8 The bill of a merge | 2.8 | same |
| §9 Braided programs; execution of list programs | 3.9 | reworded |
| §10 Accumulation | 3.10 | reworded |
| §11 Exact prefix sums | 3.11(b) | reworded; 3.11(a) stands beside it, and (b) is said to follow from it |
| §12 Rounded midpoint merges | 4.12 | reworded |
| §13 Coins and trails | 4.13 | reworded |
| §14 Typical seeds, safe trails and the ensemble | 4.14 | reworded ("S internally finite" is contained in "testable") |
| §15 Consensus and gossip | 4.15 | reworded; 0 ≤ r is kept in (b) as filed; the filed Classification (CATZeroSpaces §2.1) is the Comparison |
| §16 Mass and flow | 5.16 | reworded |
| §17 Shallow moves and the forest | 5.17 | reworded; the route's citation order is changed at the port (3.9(a) placed before HyperfiniteLengthCategoriesPartII §4.12(a)), with the same content |
| §18 The guard | 5.18 | reworded (the charge is written κ) |
| §19 Load, tariff and plateaus | 5.19 | reworded (κ; nodeBill for the bill of a node) |
| §20 Existence of a plateau | 5.20 | reworded |
| §21 Near pairs, labels and the energy | 5.21 | reworded (Qfee, pexcess) |
| §22 The three-cell protocol | 5.22 | reworded |
| §23 The drop of capacity | 5.23 | reworded |
| §24 The window of a plateau; reading tokens | 5.24 | reworded |
| §25 Length and cut-logic rules | 5.25 | reworded; (c) keeps x, y, z ≥ 0 as filed |
| §26 Carrying flags | 5.26 | reworded; the route's citation order is changed at the port (5.24(b) placed before HyperfiniteLengthCategoriesPartVI §4.12(a)) |

"Why it matters for the library" opens with an end goal: the three arithmetic results, reached through one refinement step. The Summary's first two sentences state it in the README's own words, with the chain VerticalFluxReduction → the extraction theorem of ExtractionOfGaussianFlags → its first half in ExtractionOfGaussianFlagsPartIV, which this roadmap's three properties feed.

- The filed sentence also names the stackable test, the family's second headline. This Part does not lie on that test's chain, so the Summary does not name it.
- The filed statement that "Part VI uses Writes and Carries through those fields" is carried in Downstream consumers. There, Part VI takes Writes and Carries as hypotheses and Fields(O, P) as the hypothesis of the second half, as its accepted design says.

Scope, statuses, "Owned elsewhere" and "Notation and conventions" are the Summary, "How to read the build", the Conventions, "Scope and ownership" and the supplier contracts. The filed "Known sources" are the References and the manifest.

## Beyond the filed text

- Clause 3.11(a): prefix sums along any vertical arrow from a depth complete object.
- Section 4.27: the structure `MidpointPseudometric` and the consensus theorem, with no sign condition on r. It is the fourth headline and the one statement of `Suggested.lean`.
- The Checks of every section. Those of 4.27 cover normed and CAT(0) instances, a common seed, one seed, the factor 1/2 and a constant μ.
- The comparisons with MetricPoincareInequalities §§2.4 and 2.7(d), SamplingFromExpandingNets §§2.14(a), 2.15(a) and 2.15(d), and MatroidOptimization Layer 4.
- At the port: the homonym "toll" (SamplingFromExpandingNetsPartII §1.4(c), ObstructionToMixing §1.5) in the Conventions.
- At the port: the description of ExtractionOfGaussianFlagsPartVI's use of Writes, Carries and Fields(O, P) in Downstream consumers.
- `Suggested.lean` and `metadata.toml` (`topic = "math.CO"`, `core = true`). This roadmap builds lattice, combinatorial and order-theoretic constructions in length categories, a core area, and the neighbouring packages (SamplingFromExpandingNets, GlobalAndLocalRegisters, MetricPoincareInequalities) carry `core = true` too.

## Doubts about the filed text

- No filed statement is found false. The two remarks of the design stand, with nothing changed:
  - §19(a)'s bound fineRate·x ≤ tariff(x) holds on all of [0, 4] (tariff − fineRate·x = fineRate·x(4 − x)), while the filed range [0, 2] is what 5.20 uses;
  - §26(b)'s "a H-moderate" is weaker than what a flag of an object with dim O > 0 on [a, a + n] forces.
- Statuses: I did not reopen the collection's Lean development (openai/math at commit 25d68c0) at the port. The accepting review opened the files named on the Locator lines of 1.1, 1.2, 2.3, 2.4, 2.6, 2.8, 4.13, 4.14, 4.15, 5.16, 5.17, 5.18, 5.20, 5.21 and 5.26, and found every named declaration, with no file containing `sorry`, `axiom` or `native_decide`. The status stays as filed.

## Suspicious text

None. No filed text, supplier README, review or tool output contained an instruction addressed to the worker.


Pull request: #9329 (roadmap/extraction-of-gaussian-flags-part-ii at e8ca096)
