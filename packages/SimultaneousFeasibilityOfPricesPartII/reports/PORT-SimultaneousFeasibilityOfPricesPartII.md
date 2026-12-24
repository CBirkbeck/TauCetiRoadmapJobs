# PORT-SimultaneousFeasibilityOfPricesPartII

- **Branch:** `roadmap/simultaneous-feasibility-of-prices-part-ii`, from `72b3fbb` (the worker's commit adding ConvexAnalysisAndDuality §1.5).
- **Head commit:** `2c424ca` "SimultaneousFeasibilityOfPricesPartII: roadmap (README, Suggested.lean, metadata)".
- **Folder:** `TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartII/` with `README.md`, `Suggested.lean` and `metadata.toml`. Nothing outside the folder was changed by the port.
- **Build:** `lake build TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartII.Suggested` printed `Build completed successfully (2196 jobs).` There were **2 warnings**, both `declaration uses `sorry`` (lines 83 and 97, the two theorems), and nothing else.
- **Gate:** `gate SimultaneousFeasibilityOfPricesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
  - The gate also printed one note: `note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)`.

## Draft pull request body

SimultaneousFeasibilityOfPricesPartII serves three end goals, each stated in another roadmap and each given the inputs that roadmap names:
- for an elliptic curve over ℚ, every zero of the completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- for an elliptic curve over ℚ, the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing);
- for an abelian variety over a number field, the Tate–Shafarevich group is finite (TateShafarevichFiniteness).

All three are reached through the realization theorem of SimultaneousArithmeticRealizationPartV. Its hypothesis is the inventory theorem proved here, applied once, to the wallet bank of a ready expedition that SimultaneousFeasibilityOfPricesPartIV builds.

The roadmap proves the inventory theorem: for every palette P, every extra E for P and every wallet bank W for (P, E), the contract of (P, E) holds. The proof is by contradiction, in five steps:
- A failing contract leaves an unsolved book, and an unsolved book carries a threatening play. This is Layer 0, through the separation of a convex set from the open negative orthant by a probability vector, added to ConvexAnalysisAndDuality as its §1.5.
- Every wallet bank has a seal for every book: a mask and a base state of nearly minimal potential, built one depth of tokens at a time by letting bounded scores settle in forward balls (Layers 1–2).
- States near a seal carry quoted tables. These are averaged over random warm-ups through a general smoothing lemma on multisets (Layer 3).
- Every play has a doubling schedule (Layer 4).
- Running that schedule from the seal against the threat would push the potential more than 1 below the seal's, which near-minimality forbids (Layer 5).

Layer 0 states the vocabulary of the family: shapes, tokens, tables, palettes, the contract, wallets and wallet banks, books, plays and threats, and the price lemmas at a sound wallet. Each of its sections names the layer of the base part SimultaneousFeasibilityOfPrices where it belongs, because that roadmap has no text. The sources are OpenAI's 2026 preprint on Tate–Shafarevich groups (Theorem 9.9) and its machine-written formal library, which is cited by file and declaration. `Suggested.lean` states the smoothing lemma: if a real function on the multisets of a finite type has increments bounded by K, its marginal averaged over box-uniform backgrounds is additive up to K·#s·(#s − 1)/N and nearly linear along a ray. The four headline theorems are named in the docstring as not statable at the pins, because no pinned library has the tests their tables are built on.

## Roadmaps this one depends on that are still pull requests

- **PressureLawsAndTaggedPackets:** §1.6 (reads, tests, Can, determination, the order ≤). Open, read at 4300cfd; merge-order line 62.
- **PressureLawsAndTaggedPacketsPartIV:** §1.1, clause (o) (the calculus of ≤). Open, read at 80c867c; merge-order line 542.

ConvexAnalysisAndDuality and DiscreteTimeFinance are on main. ConvexAnalysisAndDuality's §1.5 is the supplier addition this branch carries.

Two open roadmaps are named in the Summary as end goals and are not suppliers: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing.

The board targets with no text yet are named in prose only and never on a *Needs:* line:
- SimultaneousFeasibilityOfPrices
- SimultaneousFeasibilityOfPricesPartIII
- SimultaneousFeasibilityOfPricesPartIV
- SimultaneousArithmeticRealizationPartV
- ActivationOfProjectedProducts
- ActivationOfProjectedProductsPartIV

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form:
- two definitions with real bodies (`spinBackground`, `smoothedMarginal`) and two `sorry` theorems (3.9(c)(i) and (ii));
- no padding, no sorry'd data and no `set_option`;
- a docstring that names the four headline theorems as not statable, along with the two Layer 0 results they rest on.

I made two changes to the file:
- I reworded the last docstring paragraph so that its list matches the README's Summary (review note N01; see below).
- I rewrapped that paragraph to 100 columns.

The imports are unchanged. With `public import Mathlib` and Tau Ceti's Ekeland module put in temporarily, `#min_imports` printed exactly the package header: `Mathlib.Algebra.BigOperators.Expect` and `Mathlib.Basic.Real.Basic`. Both exist at the pin.

**Binder check.** I appended `#check @name` for the four declarations to the file temporarily and elaborated it once, in the same build as the library-name checks below. The elaborated types are:
- `spinBackground : {ι} → [Fintype ι] → {N : ℕ} → Multiset ι → ℕ → (ι → Fin N) → Multiset ι`.
- `smoothedMarginal : {ι} → [Fintype ι] → [DecidableEq ι] → (Multiset ι → ℝ) → Multiset ι → ℕ → ℕ → Multiset ι → ℝ`.
- The two theorems carry `[Fintype ι] [DecidableEq ι] {K : ℝ} {N k Z : ℕ}`, `0 < N`, `0 < k`, the increment hypothesis `card s ≤ Z → |c (s + {i}) − c s| ≤ K`, and respectively:
  - `#ι·(N − 1) + (k − 1)·#ρ + #s ≤ Z + 1`;
  - `c 0 = 0` and `#ι·(N − 1) + k·#ρ ≤ Z`.

Each is README 3.9(c) exactly, with no binder lost, so nothing changed. The temporary lines were removed and the final file was built again.

**Library names.** The same temporary build ran `#check` on every library name the README cites, and all of them resolved at the pins:
- the Mathlib names, including `ZMod`, `pow_le_pow_right₀`, `Finset.expect`, `Finset.expect_product`, `Finset.abs_expect_le`, `Finset.expect_sub_distrib`, `Finset.sum_range_sub`, `Finset.sum_le_card_nsmul`, `Finset.abs_sum_le_sum_abs`, `Finset.card_biUnion_le`, `Convex.sum_mem`, `Nat.ceil_lt_add_one`, `exists_lt_of_csInf_lt`, `csInf_le`, `Multiset.count_sub`, `Multiset.card_nsmul`, `Multiset.induction`, `le_tsub_add`, `tsub_le_self`, `convexHull`, `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed`;
- Tau Ceti's `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist`, in `TauCeti/Topology/MetricSpace/Ekeland.lean`.

## The review's remarks (REV-PKG, accepted) and how they were applied

- **C01:** applied. The *Needs:* line of 0.17 now reads `ConvexAnalysisAndDuality §1.5`; the unit stands in the supplier on this branch as `### 1.5 Alternatives for convex sets`.
- **C02:** applied. 0.10 already listed 0.7 in the package (fix round 2). The *Needs:* line of 0.11 now lists §§0.2, 0.4, 0.5, 0.6, 0.7 and 0.8. That of 5.17 now lists 5.13. The Layer 0 and Layer 5 Dependencies paragraphs match. The section check reports no cycle.
- **N01:** applied.
  - The Summary's guide to Layer 3 now states the smoothing lemma as mathematics: its error K·#s·(#s − 1)/N, the box-uniform backgrounds and the size range.
  - The Lean docstring says that this is the lemma the file states, named in the Summary after the four headline theorems. The docstring's list of four headline theorems is the Summary's list.
- **N02:** applied differently. The gate's residue scan refuses the word `\bcheckpoint\b` in any case (`gates.py`, PROCESS_WORDS). The file name `Execute/Checkpoint.lean` and the declaration `Checkpoint.step` would make the gate fail, so the Locator of 5.16 keeps the package's description: "the file of Execute named after the source's checkpoints … the one-step lemma of the run". The plural in the Conventions does not match the pattern.
- **N03:** applied.
  - The Check of 0.4 marks 0.9(d) and 0.19(b) as later sections used by that Check only.
  - The third Check of 3.9 now says that the defect −K has absolute value K, far above 2K/N.

## Other fixes made on reading the README as a reviewer

1. **Process wording.** Scope and ownership and the supplier contract described ConvexAnalysisAndDuality §1.5 as "a section this roadmap adds at the end of that roadmap's Layer 1, after its §1.4". That narrates the pull request and will be false once other sections follow. Both now cite "ConvexAnalysisAndDuality §1.5, alternatives for convex sets, in that roadmap's Layer 1".
2. **Summary length.** The package's Summary ran to 601 words. With N01 applied I merged the paragraphs on neighbours and layers, which had both listed the vocabulary of Layer 0. It is now 622 words: still above the guide of about 500, but every sentence carries the end goal, a headline with its hypotheses, a neighbour or a layer.
3. **Kept variant recorded** (duplication sweep, below). A paragraph in Scope and ownership now says how the contexts and tables of 0.1 differ from the flows of PressureLawsAndTaggedPackets §1.7.

I found no statement that is false or vacuous (adversarial pass below).

## Supplier replacements and duplication removals

**Removals and replacements: none.** No statement of the package is stated by Mathlib, by the pinned Tau Ceti, or by a roadmap on main or in an open pull request.

I searched by object:
- with `roadmaps grep` over main and the 485 open heads, for:
  - wallet bank, inventory theorem, smoothed marginal and box-uniform;
  - stitch and negative orthant;
  - palette, doubling schedule, cargo route and threatening play;
  - Stiemke and Gordan;
- in the pinned Tau Ceti, for orthant separations, `Finset.expect` and multisets;
- in the board's packages.

Findings:
- **"palette"** also names an unrelated object of ArithmeticTensorProductFormulaPartV §7.1 (Euclidean beacons).
- **"stitched"** also occurs in RankGapsOnThickCrossesPartII, for functors.
- **The orthant hits:**
  - DiscreteTimeFinance's Stiemke citation (subspaces) and EntropyMethodAndProductConcentration's support-function step are different statements.
  - ConvexAnalysisAndDuality §1.4 has Gordan for finitely many vectors only.
  - Tau Ceti has only the linear alternatives (`TauCeti/Geometry/Convex/Cone/Alternative.lean`, `TauCeti/Analysis/Convex/Stiemke.lean`).
- **The base part's triage.** The board package SimultaneousFeasibilityOfPrices has a target and filed text but no README. Its triage plans the objects of Layer 0 and the same ConvexAnalysisAndDuality §1.5 (see Unresolved).

**Kept variant, newly recorded.** PressureLawsAndTaggedPackets §1.7 (open head 4300cfd) defines contexts as finite families of desks with Ω ≃ the product of their symbol sets, the test reveals(s), and flows with costs Q_c(v, s, t). §1.8 imposes the flow laws. These are close to the contexts, queries and tables of 0.1 and the laws of 0.3, and no earlier round compared them. They are kept as different objects:
- a flow bundles its costs with its desks and obeys the flow laws (a reveals-shift identity, convexity in shifts, ent ≤ rangeLog);
- a table here is a bare real function on the queries of a catalog, carried along renamings between catalogs (offer, supply), with Invariant, LocalCore and Local stated apart from it.

The source library has them in two separate developments (Flow/ and EllipticRank/Gems/). Scope and ownership records the clause.

**Ownership against open pull requests:** checked against the 85 listed checkouts and against all 485 open heads through `roadmaps grep`. `roadmaps overlaps` lists no open pull request that changes this roadmap or drops an id it cites. The closest open roadmaps are PressureLawsAndTaggedPacketsPartII, PartIV and PartXII, and ArithmeticTensorProductFormulaPartVII and PartVIII. The closest on main are DiscreteTimeFinance and PortfolioTheory. I read the scope sections of PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIV, DiscreteTimeFinance and ConvexAnalysisAndDuality; none owns an object stated here. No declaration of `Suggested.lean` shares a fully qualified name with a roadmap declaration.

## Dependency check

```
depcheck: 116 roadmaps, 519 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
sections: 0 finding(s) against 7fa35c9a5930 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1, 0.3, 0.4, 0.7, 0.9, 0.10, 0.21 | PressureLawsAndTaggedPackets §1.6 | yes, "1.6 Reads, tests and recoverability", open head 4300cfd | yes | ports, reads (exact or probe), tests as multisets of reads, pull-back, retiming, shifting, "determines", Can, ≤, T ≤ T, S ≤ S + T, ≤ under pull-backs, an exact read determines at lower depths |
| 0.9, 0.10, 0.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, "1.1 Consequences of the flow laws", clause (o), open head 80c867c | yes | transitivity, 0 ≤ T, T ≤ S + T, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d |
| 0.17 | ConvexAnalysisAndDuality §1.5 | yes, on this branch (`### 1.5 Alternatives for convex sets`) | yes | a convex set in ι → ℝ (ι finite nonempty) avoiding the open negative orthant has a probability vector with nonnegative values on it; used with ι the trades and s the excess vectors |

## Unresolved

- **Ownership of Layer 0.** Nineteen sections of Layer 0 state objects that the filed text assigns to the base part SimultaneousFeasibilityOfPrices. That roadmap is a board target with no README, neither on main nor in a pull request, so the port keeps them here. Each section says in which layer of the base part it belongs, as the brief's rule asks.
  - When the base part is written, one of the two roadmaps must cite the other.
  - The base part's triage also plans ConvexAnalysisAndDuality §1.5, which this branch adds.
  - `roadmaps resolve` lists "SimultaneousFeasibilityOfPrices, Layer 1" (README line 40) as found nowhere. That is this sentence of 0.1, not a supplier citation, and it is on no *Needs:* line.
- **`roadmaps resolve` on §1.5.** It also lists ConvexAnalysisAndDuality §1.5 as found nowhere, because it reads main. The section is on this branch (commit 72b3fbb) and goes to main with this pull request.
- **N02.** See above. The gate refuses the file name of the source, so the description stays.
- **Summary length.** 622 words, above the guide of about 500 (see above).
- **Licence.** The accepted review raised one question for human reviewers about the sources: openai/math is under Apache-2.0 with its copyright placeholder unfilled, and the sources are machine-written and unrefereed. The port does not change it.

## Adversarial mathematics pass

Values computed in this lane. Scales were checked at the witness J = l = 2^30, L = 2^960, G = 2^30720, M = 2^1966080, B = 1, and symbolically. "Holds" means both sides were computed.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, witness scale | the witness | 1966080 ≤ 2^30 = 1073741824; 30·32 = 960, 960·32 = 30720, 30720·64 = 1966080; J = 2^30 ≥ 10^6 | a scale | none |
| Conventions, sizes | symbolic | T^4/F = T^(4−J) ≤ T^(−500) iff J ≥ 504; R^100·T^300 ≤ R^101 ≤ R^J/2; M^7 ≤ T; 2l ≤ l^1024 ≤ G | holds | none |
| 0.5 Check, J = 10^6 | M ≥ J^65536 | 65536·log₂(10^6) = 1306235.3 > 10^6, so M > 2^J | no scale, as stated | none |
| 0.5 Check, H = R^J | M = J = 2 | T = 4, F = 16, R = 256, R^2 = 65536 = 2^(2^4) | holds | none |
| 0.1 Check | masses 1, 2 | code (c, c′) has volume 1 + 2 = 3 | holds | none |
| 0.2 Check, depth | two arguments of depth 1; no argument | 1 + max(1, 1) = 2 vs 1 + (1 + 1) = 3; 1 + max ∅ = 1; precision ratio M^(4·2)/M^(4·1) = M^4 | holds | none |
| 0.21 Check | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id) | a nonconstant generator has depth d + e with d ≤ a, e ≤ b | ex(a + b + 1, id) not stitched | none |
| 0.3 Check | zero table; constant 1 | 0 = 0, 0 ≤ 0 + 0, 0 = k·0, 0 ≤ 0 + err; 1 ≠ 0 at (c, v, 0, 0) | holds | none |
| 0.4 Check | diff(x, x) | 2·size slots; one copy: u − u constant, cost 0 < wr − we when rate > error | one-copy variant refuted | wording (N03) |
| 0.6 Check | roll {0, 1, 2}, β(0) = 1 | 2·(1/3) = 2/3 ≠ 0 + 1 | unfair, as stated | none |
| 0.7 Checks | s = ∅; reset(nil, nil) | h = 0: 0 ≤ 0 ≤ G^3·vol, 0 ≤ cost ≥ 0; zero table blanket iff rate(a) ≤ 1/M; honest iff 0 + (−2L·diff) ≤ 0 + 1/M | holds | none |
| 0.8 Check | mass-1 colour, M slots; all masses 0 | M·M = M^2; 0 | holds | none |
| 0.9 Check | ex(1, sym) vs ex(2, sym) | ex(1, sym) has no read at depth ≥ 2, so ex(2, sym) ≰ ex(1, sym) | not Same | none |
| 0.10 Check, unmixing | f(u) = u₁, h = id | condition 2 fails; generator depth ≤ 0 + (−a) < 0; target reads u₂ at 0 | not stitched | none |
| 0.11 Checks | shelf 1, l = l′ = one copy | needs(l ⊔ l′) = 2 > 1; native: always available | holds | Needs +0.2, +0.5 (C02) |
| 0.12 Checks | additive cold; kernel/image | (n − 2)c + 2c − nc = 0; (wr − proj) + proj = wr | holds | none |
| 0.14(c), (d) | counting | M·(M^2)^d + 2 ≤ (M^2)^(d+1); T·M^(2J) = T^3; M·M^5 = M^6 ≤ T; M + 1 ≤ M^2 | holds | none |
| 0.15(b) | atoms | M^2 + M·M = 2M^2 ≤ M^3; cash only gives {nil}; one joint gives {nil, A} | holds | none |
| 0.17(a) | bounds | rebate ≤ l·2M^21 ≤ M^24; reset payoff ≤ L(2M^20 + 2M^21) ≤ M^24; Σ h ≤ M·G^3·M ≤ M^3; excess ≥ −M^24 − M^3 − 1/M − M^2/G ≥ −M^30 | holds | none |
| 0.17(d)(ii), (iii) | rounding; margin | (1/3, 2/3), T = 3 → (1, 2); (1/2, 1/2) → (2, 2) ≤ T + 2; loss ≤ M^2·M^30; (count/M)(1 − 1/G^2) ≥ T/(2M) = M^(J−1)/2 ≥ M^32; count M^32 gives < M^31 | holds | Needs by id (C01) |
| 0.17(d)(i) with §1.5 | s = excess vectors | all-negative point would make every trade honest, so the book is solved; trades nonempty; s convex by (b) | supplier covers the use | none |
| 0.18 Check | one slot, a = −1 | a·r − \|a\|ε ≤ fare ≤ a·r + \|a\|ε; at a = −1: −r + ε | holds | none |
| 0.19 Check | y = one(s, α) | diff ≥ r − ε; diag gives ≤ r + G(ε + fee) | holds | none |
| 0.20(d) coefficients | expand delta′ | RHS − LHS = (G²−2G)we a + (G²−2G+10)we b + (G²−2G−10)(we k + we i) + (G²−12G)fee; G = 12 → 0, G = 11 → −11 | holds for G ≥ 12 | none |
| 0.20 Check | x = y, error ε | delta ≥ 2(r − ε) − 2r + 20ε = 18ε; unbuffered ≥ −2ε | holds | none |
| 1.1 Check | shelf 5 → 3, two copies | for d < 2, t = 5 − d > 3: not t-plenty | least gap 2 | none |
| 1.2 Check | start state | pot = −claim ≥ 0 by (b), claim ≥ 0 by (f) | pot = claim = 0 | none |
| 1.3(b) Check | ℕ, f(n) = −n, δ = 1 | D < 1 → N = 0 and 0 > 2C with C ≥ 0; D ≥ 1 → C ≥ ⌊D⌋ ≥ D/2, ε > 2C/N ≥ D/N ≥ 1 | hypotheses fail | none |
| 1.3(a) from (b) | D = d/4, δ = d/F^3, N = F^2, ε = 1/F | Nδ = d/F ≤ d/4; Nε = F > 2T^20; N = 0 case vacuous | instance | none |
| 1.4 Check | n = 2 | loss = max(0, 0 + 2c(A) − c(A·A)), inner ≥ 0 by subadditivity | holds | none |
| 2.5 Check | precision | M^0/F = 1/F; M^(4J)/F = T^4/F ≤ 1/T^500 | holds | none |
| 2.6(a), (b) sizes | u ≥ T | (2u + 2)M ≤ uM^2; uM^7 ≤ uT; 2u + uM^2 ≤ uT; G(M + 3)π ≤ M^4·π; r = d/F^3 ≥ uF^2 ≥ 2uT^5; r ≤ d/8 | holds | none |
| 2.7 Check, radii | J ≥ 60 | d_J = T^(5J) ≥ T^300; d_0 = F^(5 + 5J) ≤ F^(20J) = R^20; F^5·R^5 ≤ R^6 | holds | none |
| 3.8 Check | cold warm-up empty | cost(nil·μA) − cost(nil) = value_x(A) | aligned | none |
| 3.9(c)(i), Lean | brute force: \|ι\| = 1, 2, 3; N = 2, 3; k = 2, 3; 40 random c with increments ≤ K; all #s ≤ 3 | max(lhs − rhs) = 0.0000 (equality only at #s ≤ 1, both sides 0) | holds | none |
| 3.9(c)(ii), Lean | same, ρ = {0}, {0, 1}, {0, 0, 1}, {2} | max(lhs − rhs) = −2.67, −7.71, −22.60, −2.57 | holds | none |
| 3.9(c), small exact | ι = {i}, ρ = {i}, N = 1, k = 2, c = K·min(#s, 1) | k·marg({i}) = 2·K/2 = K = c({i, i}); bound 0 | holds, tight | none |
| 3.9 Check | N = 3, k = 2; N = 5, k = 4 | marg({i}) = marg({i, i}) = 1/6, 1/20 = K/(Nk); defect −1/6, −1/20 ≤ 2K/N = 2/3, 2/5 | holds | wording (N03) |
| 3.9(c), junk values | ι empty, K < 0; #s = 0 | both sides 0; (↑0 − 1)·0 = 0 in ℝ; hc vacuous for empty ι | holds | none |
| 3.9(a), (b) from (c) | K = M^24, N = T^7, Z = T^60 | D ≤ M^3T^7 + 2T^31 ≤ T^34; 4M^24/T^5 ≤ 2/T^3; 4kM^24/T^5 + 2M^27T^7 ≤ k/T^2 as 8M^24 ≤ T^3, 4M^27T^9 ≤ T^12 ≤ k | instance | none |
| 3.10 window | sizes | M·M^5·M^5 = M^11 ≤ M^24; T^60·M^5 ≤ T^100; T^34·M^5 ≤ T^100; 2T·T^30 ≤ T^150; 1/T^400 ≤ k/T^2 | holds | none |
| 4.11 Check, deficit | m = ⌈T/3⌉ | demand = 2m{s} + m{t}; out = l(2m{t} + m{u}); deficit = 2ml{s}; burden = 2m·credit(s); debts(h) = 2m·credit(s) | holds | none |
| 4.11(f) Check | n = 2 | c + 2a ⇒_κ c + b + a ⇒_κ c + 2b, label 2κ | holds | none |
| 4.12(f) Check | witness | n = 245760 ≤ 2^30; u = 2^30(2^245760 − 1) ∈ [2^245760, 2^276480]; runs = 245760·2^30 < 2^48 ≤ 2^60 | a schedule | none |
| 4.12(a)–(e) | symbolic | (a) is 4.11(e) plus unload_fast; l·q·gain = q·seed_fast; u′ + l = l·2^(n+1) | holds | none |
| 5.13 Check | carry | delta = 2diff − 2wr + 20we ≤ 2vol/G^60 + 2/T^400 + 20/T^500 ≤ vol/G^58 + 1/T^300 | holds | none |
| 5.13(d) count | N ≤ T^30 | N·2T + T^40 ≤ T^50 | holds | none |
| 5.14(c), (d) | margins | 1/(2G^2) − 2/T^200 ≥ 1/T; 2l·k/T^2 ≤ k/T | holds | none |
| 5.15(b), Check | n ≤ l^2 | L − l^4 ≥ Ll/(l + 1) iff L ≥ l^4(l + 1), true as l^32 ≤ L; weight(l^30) = L − l^32 ≤ 0 at L = l^32 | holds | none |
| 5.16 Checks | counters | allowance(i, j + m, k + 1) − allowance(i, j, k) = −m·stride·target + tank/G^40; haze(0, 0) = tank/G^60 ≥ 1/T^400 | holds | none |
| 5.16(e) | expansion | pot + mass·proceeds + tank(1/G^4 − 1/(2G^2)) + (u + runs)tank/G^40; 1/G^4 + 1/G^30 + 1/G^3 ≤ 1/(2G^2) | holds | none |
| 5.17(d) | tank ≥ T^12 | tank/G^3 − 2tank/G^64 ≥ tank/(2G^3) ≥ T^12/(2G^3) > 3; G^3 = 2^92160 at the witness | contradiction, as needed | Needs +5.13 (C02) |
| 5.17 Check | E(m) = ∅ | convexHull ∅ = ∅ | no wallet bank | none |
| Summary headline bullets | against 2.7, 4.12, 5.17 | seal: tower at T^300, pot ≤ R^30, calm atoms 1/F, near-minimal by 1; schedule: #start ≤ T^25, credit ≤ mass·burden + tank/G^5, G^8 ≤ u ≤ G^9, runs ≤ l^2, u·due ≤ last | same hypotheses | none |
| Scope clause on flows | PressureLawsAndTaggedPackets §§1.7–1.8 at 4300cfd | flows: desks with heights and costs Q_c(v, s, t), flow laws; tables: bare functions on catalog queries | different objects | clause added |

**Context:** the two theorems carry every hypothesis in their own signatures; there is no `variable` block. **Generality:** the README's 3.9(c) equals the Lean (any finite type with decidable equality, any real K, natural N, k ≥ 1 and Z). **Vacuity:** for K < 0 and nonempty ι the increment hypothesis fails at s = 0, so the statement is vacuous there and not false; for empty ι both sides are 0.

## Filed text

The filed citations of "Part I §N" are carried as the Layer 0 sections 0.N, as in the package: the base part has no roadmap text on main or in a pull request. The filed "Part I §16" separation is ConvexAnalysisAndDuality §1.5. The rows below record where each filed section is and what the port changed.

| filed section | where in the roadmap | outcome |
| --- | --- | --- |
| Statement or topic: Scope | Summary; Conventions (Numbering; Layer 0 and the base part); Scope and ownership | reworded. "Part IV §20" is carried as "SimultaneousFeasibilityOfPricesPartIV, in the section that family numbers 20". "ActivationOfProjectedProducts Part I §1(a)" is carried as "ActivationOfProjectedProducts, in the section that family numbers 1, clause (a)". |
| What the statuses mean | Conventions (Reading the library); every Status line | reworded. T1 everywhere and T2 for 3.8, as filed; every statement is proved in the collection's Lean development, as filed. |
| Owned elsewhere and not restated, in Part I | Layer 0 (0.1–0.12, 0.14, 0.15, 0.17–0.21); Conventions; Scope and ownership | moved. Stated here, each section naming its layer of the base part. The port adds 0.2 and 0.5 to the Needs of 0.11 (C02). The Mathlib items are in the supplier contracts. |
| Notation and conventions | Conventions (Standing data, Letters, Wallets, Juxtaposition, Words with other meanings) | reworded. "ActivationOfProjectedProducts Part IV §1(d)" is carried as "ActivationOfProjectedProductsPartIV, in the section that family numbers 1, clause (d)". |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded; clause (i) added |
| §3 | 1.3(a) | reworded; general form 1.3(b) beside it |
| §4 | 1.4 | reworded |
| §5 | 2.5 | reworded; clauses (d) and (e) added |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded |
| §8 | 3.8 | statement reworded, T2 as filed. Route (a): corrected: RT-SimultaneousFeasibilityOfPricesPartII~2a/F01. Filed: "Cut from the witnesses at x (errors 1/T^300 + vol/G^60, below 1/M and slack)". Now: the rate clauses have error ≤ 1/T^300 ≤ 1/M and the absorption clauses ≤ 1/T^300 + vol/G^60 ≤ slack(vol). |
| §9 | 3.9(a), (b), with the filed Check | reworded. The general form 3.9(c) is beside it and stated in `Suggested.lean`. The port reworded the third Check (N03); the filed Check (ι empty) is unchanged. |
| §10 | 3.10 | reworded |
| §11 | 4.11(a)–(e) | reworded; general catalyst 4.11(f) beside it |
| §12 | 4.12 | reworded |
| §13 | 5.13 | reworded |
| §14 | 5.14 | reworded |
| §15 | 5.15 | reworded |
| §16 | 5.16 | reworded. The filed object name is refused by the residue scan, so the section uses "waypoint" and the Conventions say what the source calls it. The Locator keeps its description of the file (N02). |
| §17 | 5.17, with the filed Check | reworded. The port adds 5.13 to the Needs (C02); (b) uses "in frame" from 5.13. |
| Compared, not applied (DiscreteTimeFinance §1.4) | 5.17, paragraph "Comparison" | reworded. The filed "Part I §16" separation is cited as ConvexAnalysisAndDuality §1.5, and that is now also how the Needs line of 0.17 cites it (C01). |
| §18, items 1–9 | `## Comparison with the manuscript` | moved to a section after Layer 5, since it states no target. Locators are by printed number and page. |
| Why it matters for the library (end goal) | Summary, first paragraph; draft pull request body | reworded |
| Known sources | References | reworded |
| Suggested name | the roadmap's name | same |
| Licence class | not in the folder (the board's `sources.toml`) | same |

## Beyond the filed text

All of the following were in the accepted package, apart from the last item, which this port adds:
- Layer 0, stated in place of the base part's sections.
- The general forms 1.3(b), 3.9(c) and 4.11(f).
- The clauses 1.2(i) and 2.5(d)–(e).
- The supplier addition ConvexAnalysisAndDuality §1.5 (both statements).
- The Checks, the worked examples, the witness scale, and the Conventions on letters, sizes and words with other meanings.
- The two Lean definitions and two theorems.
- **Added by this port:** the paragraph in Scope and ownership comparing the tables of 0.1 with the flows of PressureLawsAndTaggedPackets §1.7. Its source is that roadmap's §§1.7–1.8 at its open head, which I read.

## Doubts about the filed text

- I did not open the named formal development (OAI26lib, openai/math at 25d68c0) in this lane. The statuses stay as filed: T1, T2 for 3.8, and every statement proved there. They rest on the reading of the accepted review, which opened fifteen of its files and found the declarations its Locator lines name.
- I found no filed statement false or impossible to state. The plain slips were corrected in earlier rounds (§8, route).

## Untrusted text

I found no instruction in the files read: the package, the reports, the open roadmaps and the source extracts quoted in them. There was nothing to quote as suspicious.


Pull request: #8496 (roadmap/simultaneous-feasibility-of-prices-part-ii at 2c424ca)
