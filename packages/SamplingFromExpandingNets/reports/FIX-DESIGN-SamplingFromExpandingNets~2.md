# FIX-DESIGN-SamplingFromExpandingNets~2: repair of the design, round 2

One review: REV-DESIGN-SamplingFromExpandingNets (one finding F01, five small corrections C01–C05,
one format note N01). Every item was checked against the sources named below and applied. Edited:
`packages/SamplingFromExpandingNets/design/README.md` and `packages/SamplingFromExpandingNets/design/plan.json`.
`sources.toml` is unchanged.

## REV-DESIGN-SamplingFromExpandingNets/F01 (P2) — applied

Old (1.6, third Check): "p does not expand on V at d when w is neither 0 nor 1 and dim V is not
≺_d 1". New: "… when w(1 − w)·dim V is not ≺_d 1". Added a Check after it, *A negligible invariant
subset*: the reviewer's net on [M], which has W = {0} invariant with w = 1/res M, still expands on V
at d whenever dim V ≼_d 1.

Verification. The finding is right. Take I = [M] and J = [M − 1], and let p(j) fix 0 and move the
other M − 1 vertices cyclically by j steps. W = {0} is invariant, w = 1/res M, and 1 ≺_d res M by
1.1(a), so w is neither 0 nor 1. Let S be the residue sum of d(F(i), F(i′))² over i, i′ ≠ 0. For a
fixed i ≠ 0, j ↦ p(j)(i) is a bijection of [M − 1] onto [M] ∖ {0}. So
edge(p, F) = S/(res M·res(M − 1)) ≥ S/res(M)².

The variance is (S + 2·Σ_(i′≠0) d(F(0), F(i′))²)/res(M)². Each term of the second sum is at most
dim V for flags within [0, 1] (2.8(d)), so variance(F) ≤ edge(p, F) + 2·dim V/res M. For dim V = 1
the error 2/res M is ≺_d 1, so p expands at d, although dim V = 1 is not ≺_d 1. The old sentence
therefore claimed non-expansion for a net that expands.

The repaired condition is correct. If w(1 − w)·dim V is not ≺_d 1, then the family (const_0 on W,
const_1 off W) has edge 0 and variance 2·w(1 − w)·dim V. That variance is not ≺_d 1, so
variance ≤ₐ_d 100·0 fails.

Pattern. I searched the README for other non-expansion or "fails as soon as" claims: 1.6 *Identity
nets do not expand*, 1.7 *Injectivity is needed*, 2.11 *A price* and the Examples of Layer 1. Each
already states its condition on the computed quantity, so none needed a change. The plan's 1.6 test
"invariant subset" now carries the corrected condition, and a test "negligible invariant subset" was
added.

## REV-DESIGN-SamplingFromExpandingNets/C01 (small correction) — applied

Old: the base roadmap and Parts III, IV and VI were cited by family short numbers (§5, §§9–12,
§§15–16, …). The Conventions said only Part II uses L.N. New: every citation uses the heading ids
of the family designs, and the Conventions sentence says so. The same change was made in the
supplier contracts and in the plan's `suppliers` and `prerequisites`.

Verification. The latest design texts on the board number their sections L.N, and their own
Conventions map the short form onto those ids:

| Roadmap | Board commit | Where the mapping is stated |
| --- | --- | --- |
| HyperfiniteLengthCategories | b8bf133 | Conventions, "Section numbers": §n means §k.n |
| HyperfiniteLengthCategoriesPartIII | 67ae22b | Conventions, "Numbering" |
| HyperfiniteLengthCategoriesPartIV | 900c3ec | Conventions, "Numbering" |
| HyperfiniteLengthCategoriesPartVI | 31a8338 | Conventions, "Numbering" |

I opened every renumbered section and checked that it says what this roadmap uses:
- Base: 2.4 internal types; 2.5 transfer and ★; 3.6 internal maps, predicates and finiteness; 3.7 hyper arithmetic; 3.8 testable types; 4.9–4.12 legality.
- Part III: 3.9 subobjects and dim; 3.12 maps and rank–nullity; 4.15–4.16 Πₕ, sums and joins; 4.17(d) dim of a product; 5.18(d)–(e) reindexing and sums of 2^b copies; 5.19(b)–(c) peeling and triangular rank.
- Part IV: 1.2 flags and "within"; 1.4(a) span and 1.4(d) the cut criterion of + and shift; 2.6 layer lifts; 3.8 frames and codes; 3.9 joint frame; 3.10 moment and pair; 3.11(d) feed.
- Part VI: 3.10(b) d² through pair; 4.12(d) d² in a frame; 4.13(a)–(b) pseudometric, mid and the CN inequality; 4.13(e) its menus, named in "Words with other meanings".

Mapping used:
- HyperfiniteLengthCategories: §§4–12 → §§2.4, 2.5, 3.6, 3.7, 3.8, 4.9–4.12.
- PartIII: §§9, 12, 15–19 → §§3.9, 3.12, 4.15, 4.16, 4.17, 5.18, 5.19.
- PartIV: §§2, 4, 6, 8–11 → §§1.2, 1.4, 2.6, 3.8–3.11.
- PartVI: §§10, 12, 13 → §§3.10, 4.12, 4.13.

The citations were renumbered by a script that maps each listed number and checks the result. They
appear in 60 places: every *Needs:* line, every Dependencies paragraph and every route citation.
The Conventions, the supplier contracts and "Words with other meanings" were edited by hand. No
short form of these four roadmaps is left in the README or the plan. No citation was moved to
another roadmap: each one follows its own text to the id that text now has.

Mechanical proof. I made a scratch clone of content main with the five family design READMEs copied
into their folders, and ran `gate --sections`:
- the repaired README gives 0 findings;
- the pre-repair README gives 44 UNRESOLVED lines, for the short forms;
- a negative control (PartIV §3.97 written into 1.6) gives exactly 1.

## REV-DESIGN-SamplingFromExpandingNets/C02 (small correction) — applied

Old → new:
- 2.8 *Needs:* `1.2; …` → `1.2 and 1.6; …`.
- 2.9 *Needs:* `1.2 and 2.8; HyperfiniteLengthCategoriesPartII §§4.12 and 4.13` → `1.2, 1.6 and 2.8; HyperfiniteLengthCategoriesPartII §§4.12, 4.13 and 5.14`.
- 4.19 *Needs:* gains `HyperfiniteLengthCategoriesPartII §§4.12 and 5.14`.

The Dependencies paragraphs and the plan's `prerequisites` were changed to match.

Verification. variance, edge and nets are defined in 1.6(a). 2.8 states inequalities for
variance(F), and 2.9 for nets, edge(p, ·) and variance. Neither listed 1.6, and 1.6 was not
reachable from either. 4.19 defines jump_n(a) ∈ HPerm([n]), which is HyperfiniteLengthCategoriesPartII
§5.14. It also uses that Time = [N] is small, which is that roadmap's §4.12(a) ([n] small for
moderate n). No cycle arises: the depcheck and the simulated section check both pass.

Pattern: the same omission elsewhere, now added.
- 1.6 *Needs:* gains 1.1. Port(c, V) in 1.6(c) uses the clock's q and d = res q, and 1.1 was not
  reachable from 1.6.
- 2.9 also gains HyperfiniteLengthCategoriesPartII §5.14, because walk(p, x, s) ∈ HPerm(I).
- These sections state smallness hypotheses or use residue sums over a small [n], and now cite
  HyperfiniteLengthCategoriesPartII §4.12:
  - 1.5: [k] and [m] small;
  - 2.10: the route bounds a sum over the small [n] by res(n) times its maximum;
  - 2.12: [M′ + 1] small;
  - 2.13: J and Path_n(J) small, and the smallness criterion for Path_n(J);
  - 3.17(a): [k] small, and residue averages.

Every other section either lists the sections whose definitions its statement uses or reaches them
through a section of this roadmap that it lists. For example, 2.15 reaches 1.6 through 2.11, and
3.17 reaches price (2.11(b)) through 3.16.

## REV-DESIGN-SamplingFromExpandingNets/C03 (small correction) — applied

Old (2.13 Locator): `… game_mono, game_top`. New: `… game_mono, game_stable, game_full`.

Verification. OAI26lib SAM/Unroll.lean has no `game_top`. The last clause of 2.13(b) is
`game_full`: [Nonempty J], t ≤ n, and X(target p i) = ⊤ on paths of length t give game = ⊤ (OAI26lib
line 252 of the worker's extraction). The clause on endomorphisms is `game_stable` (line 236). The
plan's locator for 2.13 now names the same declarations.

## REV-DESIGN-SamplingFromExpandingNets/C04 (small correction) — applied

Old (Downstream consumers, first bullet): "…, and the λ = 1 clause of the section this roadmap adds
to SamplingAndDiscreteFourierAnalysis Layer 2". New: "…, and compares its 1.5 with the λ = 1 clause
of …". The plan's `consumers` entry and the `detail` of the gap `sdfa-convolution-operator-coefficients`
were changed the same way ("compares its 1.5 with its λ = 1 clause").

Verification. In the design of SamplingFromExpandingNetsPartII (board commit c8cd628), the clause
appears in two places:
- the Comparison paragraph of its 1.5;
- its supplier list, under "Compared, not used".

No *Needs:* line of that design cites it.

## REV-DESIGN-SamplingFromExpandingNets/C05 (small correction) — applied

Old (Summary, Synchrony bullet): "f_i : X → Z a legal family of maps intertwining them". New: "… a
legal family of maps indexed by a small type I and intertwining them".

Verification. 1.7(b)–(c) define echo and Synchrony only for a small I. The other hypothesis of
1.7(c), that [N] is small and nonempty, holds for every clock, so the Summary need not state it:
- N = 2^(L·g³) is moderate by the definition of a clock;
- [n] is small for moderate n (HyperfiniteLengthCategoriesPartII §4.12(a));
- 4.19 states it ("Time = [N], which is nonempty and small").

## REV-DESIGN-SamplingFromExpandingNets/N01 (format note) — applied

Each of the three Checks now says that it needs dim V > 0:
- 2.8, *The term a·d(X, Z)² is needed*: "which is false" → "which is false when dim V > 0".
- 2.11, *A price*: opens with "Let dim V > 0."
- 2.15, *A score*: "is not Lipschitz on all flags" → "when dim V > 0, is not Lipschitz on all flags".

At dim V = 0 the three Checks become, respectively, 0 ≤ 0 (true), two prices of 0, and a constant
score. The plan's 2.8 test "middle term needed" carries the same qualifier. No other Check of the
README assumes dim V > 0 silently. The tile Check of 3.16 and the Examples of Layer 3 hold at D = 0.

## Checks

**Dependency check** (command of the brief), exit 0:

    candidate: SamplingFromExpandingNets is not in the merge order yet; checked as if placed after MetricPoincareInequalities (the intake inserts it when its design is accepted)
    depcheck: 138 roadmaps, 678 edges, 0 problem(s)

No UPWARD or CYCLE line.

**Section check** (command of the brief, against content main ef641917ab37), exit 1:

    sections: 79 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

All 79 lines are `UNRESOLVED: … no roadmap has that name`. There is no CYCLE, HELD, NO-NEEDS or
UNSECTIONED line, and no other kind of UNRESOLVED.

| Supplier | Lines |
| --- | --- |
| HyperfiniteLengthCategories | 12 |
| HyperfiniteLengthCategoriesPartII | 32 |
| HyperfiniteLengthCategoriesPartIII | 22 |
| HyperfiniteLengthCategoriesPartIV | 9 |
| HyperfiniteLengthCategoriesPartVI | 4 |

The review counted 71 lines. The 8 new ones are the HyperfiniteLengthCategoriesPartII citations
that C02 and its pattern added:
- 1.5, 2.10, 2.12, 2.13 and 3.17: one each;
- 2.9: §5.14;
- 4.19: two.

These five suppliers are designs on the board, not yet roadmap pull requests. With their design
READMEs placed in a scratch clone of content, the section check gives 0 findings, and the negative
control gives 1 (C01).

**Worker checks run locally.**
- `lanes.design.validate_plan` on plan.json: no problems before or after the repair.
- `design_summary`: "4 layers, 21 targets, 56 tests, 2 gaps (2 for suppliers)". There is one test
  more than before, the new 1.6 test.
- `depgraph.sign_problems` on the README: none, both on the changed lines and on the whole file.
- `gates.scan_process_residue`, `scan_latex`, `scan_private_paths`, `scan_pr_numbers`,
  `scan_tex_residue`, `scan_long_fences`, `scan_target_ids` and `scan_layer_ids`: no hits.

**Lean.** A design has no `Suggested.lean`, so no `#check` run applies. No proposed Lean name of
the plan changed.

**Ownership.** The repair adds no construction, so there is no new ownership question. The
closest-roadmaps list is unchanged (MetricPoincareInequalities and four with no shared object, as
the review found).

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.6 Check *An invariant subset* (repaired) | identity net on Bit with W = {0}; the fixed-point net of F01 with dim V = 1; dim V = 0 | w = 1/2: variance 2·(1/2)(1/2)·D = D/2, the same as the second Check, and D/4 not ≺_d 1 iff D not ≺_d 1; w = 1/res M: w(1 − w)·1 = (res M − 1)/res(M)² ≺_d 1, so no claim; D = 0: w(1 − w)·0 = 0, so no claim | true in every case | the condition is now w(1 − w)·dim V not ≺_d 1 |
| 1.6 Check *A negligible invariant subset* (new) | the general bound; M = 4 with F = (0, 1, 1, 1); M = 4 with F = (0, 1, 0, 0) (values of const_·) | general: variance − edge ≤ 2(M − 1)·D/M² ≤ 2D/M. (0,1,1,1): S = 0, edge 0, variance 2·3·D/16 = 3D/8 ≤ 0 + D/2. (0,1,0,0): S = 4D, edge 4D/12 = D/3 ≥ S/16 = D/4; variance 6D/16 = 3D/8 ≤ D/4 + D/2 | true; with dim V ≼_d 1, 2·dim V/res M ≺_d 1 because 1 ≺_d res M | new Check, and a plan test |
| Summary, Synchrony bullet (C05) | I = {j}; [N] small and nonempty | I = {j}: every dim echo(a, b)(U) = dim f_j(U), so the bound holds with equality (1.7 Check); [N] small and nonempty is automatic for a clock | the bullet now carries every hypothesis of 1.7(c) that is not automatic | "indexed by a small type I" |
| 2.8 Check (N01) | D = 0; D = 1 | D = 0: the bound without the middle term reads 0 ≤ 0, true; D = 1: 1 ≤ 1/2, false | the qualifier is needed | "false when dim V > 0" |
| 2.11 Check (N01) | D = 0; D = 1 | D = 0: both prices 0; D = 1: 1/2 − 100 = −99.5 < 0 and 1/2 > 0 | the qualifier is needed | "Let dim V > 0" |
| 2.15 Check (N01) | D = 0; D > 0 with X = const_a, Y = const_(a+1), Z = const_0 | D = 0: −d² ≡ 0 is Lipschitz. D > 0: S(X) − S(Y) = (2a + 1)·D against ℓ·d(X, Y) = ℓ·√D; the ratio (2a + 1)·√D is unbounded as res a grows | the qualifier is needed | "when dim V > 0" |
| Needs additions (C02 and its pattern) | reachability and cycles | 1.1 needs only suppliers, so 1.6 → 1.1 closes no cycle; 1.6 needs no section of this roadmap except 1.1, so 2.8, 2.9 → 1.6 close none; depcheck 0 problems; simulated section check 0 | sound | listed under C02 |
| 2.13 Locator (C03) | the file | `game_stable`: g preserves every X(j), so g preserves game(t, i). `game_full`: [Nonempty J], t ≤ n, and leaves = ⊤ give game = ⊤. These match the second and third clauses of 2.13(b) | true | game_top → game_full, game_stable |

## For the maintainer

- The README now cites HyperfiniteLengthCategories and its Parts III, IV and VI by the L.N ids of
  their designs (board commits b8bf133, 67ae22b, 900c3ec, 31a8338), as it already cited Part II
  (c84f4eb). If one of those designs renumbers a cited section before it reaches the content
  repository, the citations here follow it.
- The five family suppliers are still board designs, not in ORDER.txt. The intake must place this
  roadmap after all five, as the review notes for the human reviewers. The section check's 79
  UNRESOLVED lines clear only when they become roadmap pull requests.
- No name another roadmap cites changed. This roadmap's own ids (1.1–4.21, and the family's §1–§21
  through the Numbering convention) are unchanged. SamplingFromExpandingNetsPartII's design cites
  them in the short form, which the Conventions map.

## Filed text

The filed sections whose text in the roadmap this repair touched. No filed statement changed.

| filed section | where | status |
| --- | --- | --- |
| "Owned elsewhere; notation" (HLC-I, HLC-III, HLC-IV, HLC-VI citations) | Conventions, "The universe"; Exact supplier contracts | cited: the same sections, followed to the L.N ids the family designs now give them (HLC-I §§4–7, 8 and 9–12 → §§2.4, 2.5, 3.6, 3.7, then 3.8, then 4.9–4.12; HLC-III §§9, 12, 15–16, 17, 18(e), 19 → §§3.9, 3.12, 4.15–4.16, 4.17, 5.18, 5.19; HLC-IV §§2–11 → §§1.2, 1.4, 2.6, 3.8–3.11; HLC-VI §§10(b), 12(d), 13(a)–(b) → §§3.10, 4.12, 4.13) |
| §1 | 1.1 | same; its HLC-I citations follow the L.N ids |
| §2 | 1.2 | same; its HLC-I citations follow the L.N ids |
| §3 | 1.3 | same; its HLC-I and HLC-III citations follow the L.N ids |
| §5 | 1.5 | same; HLC-III citations follow the L.N ids; *Needs:* gains HyperfiniteLengthCategoriesPartII §4.12 |
| §6 | 1.6 | same statement; *Needs:* gains 1.1, and HLC-I/IV/VI ids follow the L.N form; the design's own Check corrected (F01) and one Check added |
| §7 | 1.7 | same; HLC-III §16 → §4.16 |
| §8 | 2.8 | same statement; *Needs:* gains 1.6; HLC-IV/VI ids follow the L.N form; one Check qualified (N01) |
| §9 | 2.9 | same; *Needs:* gains 1.6 and HyperfiniteLengthCategoriesPartII §5.14 |
| §10 | 2.10 | same; *Needs:* gains HyperfiniteLengthCategoriesPartII §4.12 |
| §11 | 2.11 | same; HLC-III/IV/VI ids follow the L.N form; one Check qualified (N01) |
| §12 | 2.12 | same; HLC-IV ids follow the L.N form; *Needs:* gains HyperfiniteLengthCategoriesPartII §4.12 |
| §13 | 2.13 | same; HLC-I/III ids follow the L.N form; *Needs:* gains HyperfiniteLengthCategoriesPartII §4.12; Locator names `game_stable` and `game_full` (C03) |
| §14 | 2.14 | same; HLC-III/IV ids follow the L.N form |
| §15 | 2.15 | same; one Check qualified (N01) |
| §17 | 3.17 | same; *Needs:* gains HyperfiniteLengthCategoriesPartII §4.12 |
| §19 | 4.19 | same; HLC-III ids follow the L.N form; *Needs:* gains HyperfiniteLengthCategoriesPartII §§4.12 and 5.14 |
| §20 | 4.20 | same; HLC-III ids follow the L.N form |
| §21 | 4.21; Summary | same; the Summary's statement of it now names the small index type (C05) |

## Beyond the filed text

- 1.6: the Check *A negligible invariant subset*.
- *Needs:* items the filed Needs lines do not list:
  - 1.6: §1;
  - 2.8: §6;
  - 2.9: §6 and HLC-II §14;
  - 4.19: HLC-II §§12 and 14;
  - 1.5, 2.10, 2.12, 2.13 and 3.17: HLC-II §12.

## Doubts about the filed text

None new.
