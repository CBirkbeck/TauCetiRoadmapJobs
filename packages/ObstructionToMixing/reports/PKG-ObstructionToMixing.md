# PKG-ObstructionToMixing: package report

The package expands the accepted design (REV-DESIGN-ObstructionToMixing~2, accepted, 0 findings) into `packages/ObstructionToMixing/README.md`, `Suggested.lean`, `metadata.toml` and `additions.json`, and updates one locator in `sources.toml`. `design/plan.json` is unchanged: neither `gaps` entry turned out to be stated elsewhere (below).

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| The cube obstruction: for every scale, signature, length category at that scale, object and internal stage, there is no cube | 2.12(c) | not statable at the pins: it needs internal types, transfer and legality (HyperfiniteLengthCategories), scales with the residue field R_G and residue sums (HyperfiniteLengthCategoriesPartII), and length categories at a scale with subobject lattices, dimension in R_G, leakage and hyperfinite products (HyperfiniteLengthCategoriesPartIII). Neither pinned library has these carriers. Named in the module docstring. |
| The stencil inequality behind it, 1744·σ ≤ 184631443·δ | 2.12(d) | not statable at the pins, for the same reason |
| Packing by relative rank, in a lattice with ⊥ valued in a linearly ordered abelian group (the general form of the counting step of 2.12) | 0.29 | stated: `packing_by_relative_rank` (both forms) |
| Exact price reciprocity P(t)B(s) − q(k)P(s)B(t) = x(k)·defect(erase_i s) | 1.3(d) | stated: `CountShape.IsMove.dial_reciprocity` |
| The price ratio (1 − toll)^d(1 − tax)^8, toll and tax in [0, 1], price non-increasing | 1.5(a) | stated: `CountShape.IsMove.price_ratio_eq` |
| The fog drop, \|1 − price/unit − signal·count\| ≤ N^(−43) at a full fog | 1.6(c) | stated: `CountShape.fog_drop` |
| The one-bit step is injective, with at most s^80000·I final states | 3.17(c) | stated: `OneBitRise.assign_tail_injective`, `OneBitRise.ncard_tails_le` |
| The lane count #Lanes(s) = 2^(bits(s) + 4cat) for every medium and board | 5.26(d), (e) | stated: `TapeMedium.card_lanes` |

These are the four headlines of the Summary, with the general packing inequality behind the first and the price ratio and fog drop that the second names. The definitions in the file are the ones these statements need: stages and their constants, hues and capacities, shapes, moves and erase, chips and dials, lanes, prices, tolls, taxes, clear, unit, signal, count, glyphs, Compat, boards, the rise and its box sizes, the coder, blocks, blank and media. Every definition has a real body on native carriers; nothing is sorried data. The medium is a parameter of the lane count.

**Departure from the design's convention list.** The design's "Formal statements" convention also named 3.16(d), 4.20(a), 4.22(c)–(d), 5.23 and 5.27(c)–(d) for the companion file. I did not state them:
- They are the steps toward the headlines: the one-step injectivity behind 3.17(c), the sampled suites and the selection used by ObstructionToMixingPartIII, classical splitting algebra, and the fibre description.
- None is a result the roadmap is named by.
- The brief forbids padding the acceptance file.

The README convention now names exactly what the file states, and the README keeps every one of those sections with its Checks.

**Mechanical check of the signatures.** I put `#check @name` for all 82 declarations in one scratch file and elaborated it once. Each elaborated type matches its README statement. No declaration uses `variable`; every binder is in its own signature.

One change came out of a separate scratch check. My first `HueCompat` tested `{i, j} = {red, mark}` as a Finset equality. It now tests the disjunction `(i = red ∧ j = mark) ∨ (i = mark ∧ j = red)`, which is the same mathematics. A scratch Lean proof shows it equals the case table of README 2.8 on all 16 hue pairs.

## What the README could not support

Layer 2 has no Lean statement: its objects live in length categories at a scale (above). Everything else the README states is in the README. The Lean file is the acceptance test, not a mirror of it.

## Notions moved down

As in the accepted design, unchanged:

- **0.28, environments and the logarithmic comparisons Up and Close.** The filed text takes these from SimultaneousArithmeticRealization §§1(a) and 3. That roadmap is a board design only: not on main, not in an open roadmap pull request, not in the merge order. Its design numbers them §§1.1(a) and 1.3 (read at board commit 82ffd1fd1), which is what the 0.28 "belongs with" sentence says.
- **0.29, the packing inequality.** The filed text asks for an addition to ContinuousRankLatticesAndFiltrationsPartIII §2.3, "written here". That roadmap is an open pull request, not on main, so an addition to it cannot be made.

Both are `additions.json` records with this roadmap as supplier, and no unit file. `additions.package_problems` returns `[]`.

## Duplication sweep

- **Removed in this package:** nothing. The design already cited Mathlib's density laws, Bernoulli's inequality, the exponential inequalities, the idempotent decomposition of a module, natural cardinality and `Nat.ModEq.eq_of_abs_lt`. It also cited the supplier roadmaps for the relative-rank laws, knots, the sampling theorem and Davenport's estimate.
- **Mathlib at the pin.** There is no product formula for `Finset.dens` over `Fintype.piFinset` (grep of the pin), so 1.7(a) keeps it. All 44 Mathlib names the README backticks elaborate at the pin (scratch `#check` file). The one that did not, `IsIdempotentElem.isCompl`, is `LinearMap.IsIdempotentElem.isCompl` at the pin (`Mathlib/LinearAlgebra/Projection.lean`, inside `namespace LinearMap`). It is corrected in 5.23's route, in its *Needs:* line and in the contracts.
- **Tau Ceti at the pin.** Nothing on densities of products, idempotent masses or isotone valuations; no declaration is used.
- **Roadmaps, on main and at the 520 open heads, searched by object** (`roadmaps grep -i`):
  - no match at all: cube obstruction, two-register, register schedule, regular suite, the reciprocity formula, tape space, decoding automaton, packing with relative rank, Up(…)/Close(…), finite_peel / stencil, lanes(s) = 2^, 49-slot;
  - hits that are other objects: "idempotent splitting" (derived and stable-homotopy splittings in PotentialAutomorphyInfrastructure, BordismFormalGroups, GradedCentresAndHQFTComparison); mass(p) (the masks of SamplingFromExpandingNetsPartII); "packing inequality" (matroids, MatroidOptimization); `Finset.dens` (used by BooleanFunctionAnalysis, which states no product formula); knot_n (ActivationOfProjectedProductsPartV, which uses the knots of ActivationOfProjectedProductsPartII §4.14(e), as this roadmap does).
- **Ownership against open pull requests** was checked with those searches over the 520 heads the tools index. No other open roadmap owns an object this roadmap owns. The overlap report lists no other pull request that changes this roadmap and no dropped id.

## Review notes applied

- **C01:** 2.8's Locators line now names push_self and push_glyph_off (OAI26lib FW/Board.lean lines 129 and 119).
- **C02:** 3.16's Locators line now reads "OAI26TSF §12.4.2 (p. 341) realises each step by the design rule of its Theorem 11.23 (p. 315) and that theorem's proof, whose outline reverses the relation between output and input intervals one axis at a time (§11.3.1, p. 317)". The References entry and the manifest locator now carry "§11.3.1 (p. 317)". Witness:
  - OAI26TSF lines 16979–16981 (p. 341): §12.4.2 uses "the design rule of Theorem 11.23 and its proof";
  - line 15770: §11.3.1 opens on p. 316;
  - lines 15776–15777: the reversal one axis at a time is on p. 317.
- **N01: not yet applicable.** The three length-category roadmaps are still board designs only, in no open pull request.
  - A scratch copy with all 81 such ids signed gave 40 findings, each `UNRESOLVED: … no roadmap has that name`.
  - The bare form gives 0.
  - The Conventions item explaining the form stays until those roadmaps can be read.
- **N02:** "Words with other meanings" now distinguishes this environment from ActivationOfProjectedProducts §1.1(a), read at its open head: a number field with a scene, costs, a kit and units of depth and price.
- **N03: not applied.** The brief makes `design/plan.json` an input that the package does not edit, except to remove a gap entry stated elsewhere. The README is consistent: 2.12(d) reaches 0.29 through 2.12(a), as its route says, and 2.12's *Needs:* line names 0.29.
- **N04:** the Check is now titled "*The hypothesis on 2-torsion is needed.*"

## Adversarial pass

Every statement I wrote or changed, with the values computed. The computations are in scratch `tools/adv.py`, a pure-Python transcription of the Lean definitions.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.29, `packing_by_relative_rank` | 20000 random configurations in the 16 subspaces of 𝔽₂³ (v = dim), n ≤ 4; 20000 in the pentagon 0 < a < c < 1, b, with values 0, 1, 1, 1, 2 (V1 checked at all 25 pairs) | failures 0 and 0 for both forms; without the e-term 967 and 271 failures; equality with n ≥ 2 in 941 and 2549 cases | holds on a non-modular lattice too; the e-term is needed | none |
| 0.29, degenerate and non-archimedean cases | n = 0; n = 1; chain in ℤ × ℤ lexicographic; three lines of K² | n = 0: 0 ≤ v(D) − v(⊥); n = 1: n choose 2 = 0, r ≤ v(D) − v(⊥); chain (1, −1) ≤ (1, 0); lines 0 ≤ 2, −6 ≤ 2, and 3 ≤ 2 false without e | holds | none |
| 0.29, the hypothesis e ≥ 0 | n = 1, e = −1, r = v(D) − v(⊥) | first form r ≤ v(D) − v(⊥) holds; second form r + 1 ≤ v(D) − v(⊥) fails | e ≥ 0 is needed for the second form and is in the signature | none |
| 1.3(d), `CountShape.IsMove.dial_reciprocity` | 20000 random moves, d from 1 to 40, capacities ≤ 6, offsets in [−0.3, 0.3], erase as defined, k = 0 included; the exact witness P(e) = 21/10, B(e) = 19/10, q(s_i) = 3/2, q(k) = 5/4 | max \|lhs − rhs\| = 2.27·10^(−13); witness 1/400 = 1/400; without q(k) 1121/1200 | an identity for every d; q(k) is needed | none |
| 1.5(a), `CountShape.IsMove.price_ratio_eq` | the same 20000 moves; k = 0 | max relative gap between 2^k(B(t)/B(s))^d(P(s)/P(t))^(d+8) and (1 − toll)^d(1 − tax)^8 is 1.44·10^(−14); at k = 0 toll = tax = 0 and the ratio is 1 | holds; the sign clauses use P, B ∈ [3/2, 5/2], from 1.3(c) at n ≥ 2^40, a field of the stage | none |
| 1.6(b) behind 1.6(c), `CountShape.fog_drop` | exact arithmetic in ℚ with log 2 replaced by 7/10, N = 3, 5, 8, counts terminal, (w, 0, 0), (0, 0, marker), (w/2, 3, 7) | d·path(spec)·pair/4 = signal·count in all 12 cases; count 48, 1, 0; truncated subtraction would give 1 | the identity holds for every N; 1.6(c) rests on the route bounds at N ≥ 2^40 | none |
| `MixingStage` | least stage n = 2^40, L = A^10000; n = 2^40 + 1; n = 2^39 | log₂ L = 2·10^8 against log₂ e^n = 2^40/ln 2 ≈ 1.59·10^12; the second fails the power-of-two field, the third the lower bound | fields as README 1.1 | none |
| `CountShape`, `CountShape.eraseAt`, `CountShape.IsMove` | the zero count; the base shape with erase_red; a move with k = 0 | zero count: no non-fog hue full (every capacity ≥ w > 0), not a shape; erase_red at base returns base (no full non-fog hue would remain); k = 0 gives equal counts | as README 1.2 and its Checks | none |
| `HueCompat` against README 2.8 | all 16 hue pairs (Lean proof in scratch); witnesses | Compat(red, (0,0,0), mark, (0,0,1)) holds (cross 2); with (0,1,1) it fails (cross 1); (red, a, red, a) fails; (fog, ·, fog, ·) fails; (fog, ·, red, ·) holds | agrees | Finset condition replaced by an explicit disjunction |
| `GlyphTriple.agreement`, default glyph | cross from (0,0,0) against all 4096 glyphs; `default` | 3375, 675, 45, 1; 3420 orthogonal partners; `default = (0, 0, 0)` by `rfl` | matches the Checks of 2.8 | README 2.8 now says the default glyph is (0, 0, 0) |
| `GlyphBoard`, `MixingStage.blankBoard` | blank; pair(red, (0,0,0), mark, (0,1,1)) | blank has no pending hue, so compat is vacuous; the pair has cross 1 and is not a board | as stated | none |
| 3.16–3.17, the coder and `OneBitRise.assign_tail_injective` | 837 parameter sets: A ∈ {3, 4, 5}, K ∈ 5–9, K/T ∈ [11/20, 11/10], bypass ∈ {1, 3, 5}, d ≤ 3 | 0 injectivity failures; widths in [A, 4A] in every set; no emit at rate ≤ 1, no take at rate ≥ 1 | holds | none |
| 3.16 Check, floor in place of ceiling | K = 7, T = 9, width 4 | floor gives 3 buckets with divby 28/9, and tickets 0 and 3 share stamp 0 and digit 0; the ceiling gives 4 buckets with digits 0, 1, 2, 3 | the Check is right | none |
| `OneBitRise.ncard_tails_le` | the 837 sets; junk values; size | #tails ≤ width(d)·depth(d) in all; the set is the image of a finite type, so its ncard is its size, not the junk value 0; s^80000·I ≥ s^(−20000) > 1 because I ≥ s^(−100000) (3.13(c)) | holds; not vacuous | none |
| `OneBitRise.yCount`, `rateOf`, `sendOf` | junk values | target ≥ K·(10/11) ≥ 2 (3.14(b)), so T ≥ 1: rate is not K/0 = 0 and T − 1 does not truncate | none | none |
| `TapeMedium`, `TapeMedium.IsOn`, `TapeMedium.card_lanes` | blank; one step at cat = 3, s_i = 2; a product medium as the plausible wrong model | blank: On at every tape, #Lanes = #tapes = lanes(blank); cylinder m = 32 to 64 = 2·32; Π_i [0, rank_i) has 2^(4cat + Σ full) tapes, 2^w times lanes(blank) = 2^(4cat + Σ full − w), so the cardinality field excludes it | holds for every medium; the route uses only the fields | none |
| Formal-statements convention | each declaration it names | gate `readme-ids-missing=0`; all 82 declarations elaborate | agrees | rewritten |
| 0.28, a spot check of the carried section | the valid-environment Check; the constant of (e) | d²s = 10^6·10^(−6) = 1 and εM^10 = 1; a = 1, x = 1/2: \|x − y\| = 1/2 = (a/2)·y, and Close(1, 1/2, 1) holds as 1 ≤ e/2 ≈ 1.36; x = 0 fails | holds | none |
| 5.23's Mathlib name | `#check` at the pin | `IsIdempotentElem.isCompl` unknown; `LinearMap.IsIdempotentElem.isCompl : IsIdempotentElem f → IsCompl f.range f.ker` | corrected | three occurrences |

## Elaboration

`lake env lean packages/ObstructionToMixing/Suggested.lean` was run from the content checkout and exits 0. The output is exactly 7 warnings `declaration uses `sorry``, at lines 50, 185, 209, 237, 429, 436 and 495, one per stated theorem, and no other message.

Imports: `Mathlib.Analysis.SpecialFunctions.Log.Basic` (from `#min_imports`), `Mathlib.Data.Set.Card` and `Mathlib.Tactic.DeriveFintype`. There is no `set_option` and no Tau Ceti import.

## Checks of the worker

    depcheck: 149 roadmaps, 767 edges, 0 problem(s)

The edge count moves with the index of open pull requests; an earlier run of the same text gave 148 and 762. There is no UPWARD, CYCLE or moved line: the merge order already lists ObstructionToMixing right after ActivationOfProjectedProductsPartII.

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
    sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Full gate on a scratch clone of content main with the folder added (`gate --base <main> --supplier-gaps add`):

    gate ObstructionToMixing: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Other checks:
- `sources check`: 0 problems.
- `roadmaps resolve` lists four expected leads, all prose: HyperfiniteLengthCategoriesPartII §2.6 (line 42), HyperfiniteLengthCategories §0.14 and HyperfiniteLengthCategoriesPartIII §2.4 (line 49, the board-only suppliers), and SimultaneousArithmeticRealization §§1.1 (line 74, the "belongs with" sentence of 0.28). No Lean name was flagged.

## Supplier citations verified

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.29 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes, open head #7443 | yes: (b) rel(a, b) = val(a ⊔ b) − val(b), (d) triangle inequality, (e) monotonicity | read in Γ |
| 0.29 | HyperfiniteLengthCategoriesPartIII 0.21 | yes, board design (commit 9c06a14ee) | yes: CRLF III §§2.1–2.3 read in a linearly ordered abelian group | bare form |
| 1.7 | SieveMethodsAndPrimePatterns §0.11a | yes, main | yes: Davenport's estimate, n = 1, H = 1 | |
| 1.7, 3.18, 4.22 | ActivationOfProjectedProductsPartII §4.14(e) | yes, open head #8982 | yes: bound, cover, gap w/n, uniqueness | |
| 4.20 | ApproximateNashEquilibria §3.1 | yes, main | yes: log \|J\| < 2kε² gives a k-uniform x′ with x·f − ε ≤ x′·f | |
| 2.9–2.12 | HyperfiniteLengthCategories, Parts II and III | yes, board designs (fb1bb0e0c, 18aea6d56, 9c06a14ee) | yes; ids as in the design (§§2.4, 2.5, 3.6, 3.7, 4.9–4.11; §§1.1, 1.2, 2.6, 2.7, 4.12; §§1.2, 2.4, 2.7, 2.8, 3.9, 3.12–3.14, 4.15, 4.17, 5.19, 5.20) | bare form; unchanged since the review |

## Sources

No new source was fetched: OAI26TSF and OAI26lib are the two keys, both in the worker's cache, and there is no `needs-references.toml`. The References list only the collection's texts. The classical facts the routes use come through Mathlib declarations or through supplier roadmaps that cite their own sources:
- Lipton–Young through ApproximateNashEquilibria §3.1;
- Davenport through SieveMethodsAndPrimePatterns §0.11a;
- the relative-rank laws through ContinuousRankLatticesAndFiltrationsPartIII §2.1.

Statements I take to be new with the collection:
- everything of Layers 1–5 except 5.23 (classical linear algebra through Mathlib) and the elementary frequency and grid-count laws of 1.7;
- 0.28, the collection's calculus;
- 0.29, an elementary consequence of the relative-rank laws, written here.

## metadata.toml

`topic = "math.CO"` and `core = true`. What the roadmap builds is finite combinatorics (boards, a 49-slot code, a register coder, tiles), real inequalities and lattices with valuations, like its sibling SamplingFromExpandingNets (math.CO). Its siblings serving the same arithmetic end goal use math.NT. Both readings make it core.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Statement: Scope paragraph | Summary; Downstream consumers; Scope and ownership | reworded. Filed "HyperfiniteLengthCategoriesPartII §14(e)" is followed to §5.14(e) and "SamplingFromExpandingNetsPartII §19(b)" to §4.19(b); both confirmed now (the board design; the open head #9109). |
| What the statuses mean | Conventions, Sources and statuses | reworded; statuses as filed |
| Owned elsewhere: HLC-I, II, III | *Needs:* lines, routes, Scope, contracts | cited at the design ids, in the bare form on *Needs:* lines and in Dependencies (the signed form gives 40 section-check findings) |
| Owned elsewhere: SAR-I §1(a), §3 | 0.28 | moved: SimultaneousArithmeticRealization is not on main, not in an open pull request and not in the merge order. 0.28 says it belongs with that roadmap's §§1.1(a) and 1.3. |
| Owned elsewhere: APP-II §14(e) | 1.7, 3.18, 4.22; Conventions | cited: ActivationOfProjectedProductsPartII §4.14(e) |
| Owned elsewhere: Mathlib | contracts | cited; freq is `Finset.dens` (the average of an indicator is the density of its set) |
| Notation | Conventions | reworded; printed numbers and pages for the manuscript |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 1.6 | reworded |
| §7 | 1.7 | (a) cited (Mathlib density laws), product formula stated; (b), (c) reworded; SieveMethodsAndPrimePatterns §0.11a as filed |
| §8 | 2.8 | reworded; the default glyph named as (0, 0, 0); locator names push_self and push_glyph_off added |
| §9 | 2.9 | reworded |
| §10 | 2.10 | reworded |
| §11 | 2.11 | reworded |
| §12 | 2.12, 0.29 | (a)–(c) reworded, (d) added; the filed addition to ContinuousRankLatticesAndFiltrationsPartIII §2.3 moved to 0.29 (that roadmap is not on main); a Check retitled |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded |
| §15 | 3.15 | reworded |
| §16 | 3.16 | reworded; the manuscript comparison now locates the axis-by-axis reversal at §11.3.1, p. 317 |
| §17 | 3.17 | reworded |
| §18 | 3.18 | reworded |
| §19 | 4.19 | reworded |
| §20 | 4.20 | reworded; ApproximateNashEquilibria §3.1 as filed |
| §21 | 4.21 | reworded |
| §22 | 4.22 | reworded; (d) added |
| §23 | 5.23 | reworded; the filed Mathlib name `IsIdempotentElem.isCompl` corrected to the pinned `LinearMap.IsIdempotentElem.isCompl` (a plain slip in the name) |
| §24 | 5.24 | reworded |
| §25 | 5.25 | reworded |
| §26 | 5.26 | reworded; (e) added |
| §27 | 5.27 | reworded; (d) added |
| Why it matters for the library | Summary (end goal and chain in its first two sentences); Downstream consumers | reworded |
| Known sources | References; sources.toml | carried |

## Beyond the filed text

- From the design, unchanged:
  - Layer 0 with 0.28 and 0.29;
  - the general clauses 2.12(d), 4.22(d), 5.26(e) and 5.27(d);
  - the Checks, the Conventions with witnesses, Downstream consumers, Scope and the contracts.
- New in this package:
  - `Suggested.lean`: seven theorem statements and the definitions they need;
  - the "Lean:" lines naming them in the README;
  - the sentence fixing the default glyph;
  - the homonym line on environments;
  - `metadata.toml`.

## Doubts about the filed text

- A plain slip, corrected: the filed §23 names Mathlib `IsIdempotentElem.isCompl`. At the pin the declaration is `LinearMap.IsIdempotentElem.isCompl` (same statement: range and kernel of an idempotent linear map are complementary).
- Kept as filed (from the design report): the bound (2 + 96)(log 2)²N^(−180) in §4(a) and (10^8 + 10^4)N^(−200) in §4(b) are looser than needed.
- No other doubt.

## Untrusted text

The filed text, the supplier READMEs and designs, the cached library files and the manuscript extraction contain no instruction to the worker. Nothing is quoted as suspicious.
