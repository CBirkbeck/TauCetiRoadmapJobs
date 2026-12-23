# DESIGN-PressureLawsAndTaggedPacketsPartVI: design report

## What the design covers

The roadmap is Part VI of the PressureLawsAndTaggedPackets family: the calculus on one stage, the binary selector, and cuts, the selector and cut words in a live game. It restates material of the formal library OAI26lib (lean/OAI/NumberTheory/RankCircuits: Sharp/Gate/{Planes, Stage, Rates, Boxes, Form, Track, Knife, Recipe, Game, Scatter, SmallSelector, Width, Selector, CutWord}, Sharp/Zoom.lean, Sharp/Half.lean, one lemma of Sharp/Test/Frozen.lean, and the tandem law of Spectrum/Action.lean). The manuscript OAI26RHE is cited for comparison by printed numbers.

Deliverables: `packages/PressureLawsAndTaggedPacketsPartVI/design/README.md`, `design/plan.json` (13 targets, no gaps), `sources.toml` (two keys, `cited_for` set to README ids), this report. No `Suggested.lean` is written at the design stage, so the README backticks no Lean name of its own; library names are in plain type, Mathlib names are backticked.

**Layers and sections** (minor id = the section number the family cites; the triage's G6):
- Layer 1, the calculus on one stage: 1.1 half-spaces and ceilings; 1.2 admissible sums and ports; 1.3 rates, slabs and markers; 1.4 lines, boxes, slopes and matching; 1.5 linear maps, blades, forms and doubles; 1.6 hues and tracks.
- Layer 2, the binary selector and its realisation by slope cuts: 2.7 knives and the selector kernel; 2.8 recipes.
- Layer 3, cuts, the selector and cut words in a live game: 3.9 integer signals (cuts, scatters, bins); 3.10 the selector on small integer signals; 3.11 widths and digits; 3.12 fuel, one cut and the selector on signals of given width; 3.13 cut words.

**Suppliers.** PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 and 4.8 (its filed §§3, 4, 8; Part V's triage G3 fixes these ids); PressureLawsAndTaggedPackets §1.1 and its Conventions (`Arch K`); Mathlib.

**Consumers.** PressureLawsAndTaggedPacketsPartVII, VIII, IX and X (clauses listed under "Downstream consumers" of the README, taken from their briefs and, for Part VIII, from its submitted design).

**End goal in the Summary.** As filed ("Why it matters"): ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, through the family's packet estimates, the gate step of Part V, and Parts VII–X. Checked that the names exist: TateShafarevichFiniteness is on main; RankAndOrderOfVanishing (#7620) and ZerosOfEllipticLFunctions (#7622) are open roadmap pull requests and in the merge order (`roadmaps list`, ORDER.txt lines 61 and 564).

### Decisions (with reasons)

1. **Citing Part V.** Part V is a triaged target only: no design, no board pull request, not in the merge order (`gh pr list` on the board repository shows no Part V design; ORDER.txt lists only Part I of the family). Its triage (G3) fixes its README ids as the filed numbers: §3 → 2.3, §4 → 2.4, §8 → 4.8, with §3(f) the basic facts (its G2). The README cites those ids with signs, as the submitted design of Part VIII does. Restating Part V's definitions here would make a second owner; moving them down would re-plan Part V. The consequence is the 15 UNRESOLVED lines of the section check (below), which no edit of this README can clear while Part V does not exist. With a stub Part V README carrying those headings the section check gives 0 findings, and a bogus id is caught (below).
2. **G1 (filed §1(a), (d)).** 1.1(a) and the first sentence of 1.1(d) recall Part V §2.3(f) with the citation and the status "cited"; the clause letters stay so that the family's citations resolve. The fork consequence of (d) is proved here (T1).
3. **G2.** cap(n, c) is Part V's set; 1.2(c) proves its port laws.
4. **G3.** No Needs line names Parts VII–XII. The consumer of 1.5(e) is Part X (README "Downstream consumers" and Scope).
5. **G4 (axes and spindle).** J is a fixed set of axes (all stages of a game share it, as lines must be typed by J); the spindle ι ∈ J is a parameter. Sections depending on ι carry a clause naming the family's case J = {0, …, 6}, ι = 6: 1.5(f), 2.7(e), 2.8(d), 3.10(b), 3.12(d).
6. **G5.** 1.5(c) states 0 ≤ a ≤ r with "in particular a ≥ 0"; 3.12(b′) and 3.13(b′) state the cut and the reading for every g ≥ 1 beside the filed g ≥ 32 forms.
7. **G8, with one departure.** p is a point and q the size parameter of 3.10; the operators below(c)/above(c) take one real, the predicate "below (n, c)" names a normal. The triage asked hues to be written h; but h is the horizontal normal (Part V §3(b)), used throughout 1.1–1.3, so hues are written χ here. The Conventions say so.
8. **Bound.** Part VII's brief (G2) and Part IX's brief (G2(b)) point the name Bound(z, b, c) at this part's §11(a) unless Part V states it; Part V's brief does not list it in §8(b). 3.11 therefore names it (a constant admissible in z with abs(σc) ≤ e^b at active σ), with its laws.
9. **Sizes of the overview.** The opening overview is about 530 words, with the per-section guide under "How to read the build"; it carries no Lean names and no section lists.

## Adversarial pass

Notation as in the README. "Point stage": A = K, the point action, one slice s = id, high(l, t) = id if r < r′ and 0 otherwise (README, Layer 1 Examples; every stage law checked there).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) clash (c + d ≤ 0) | point action, c = 1, d = −1; c = d = 1 | below (n, 1) iff c > 0: yes; below (−n, −1): needs −1 > 0, no; so only x = 0 satisfies both. c + d = 2 > 0: 1 below both, no claim | holds | none |
| 1.1(b) transfer along sites | library `Below.cross` uses only the first site | n.site = m.site suffices | holds as filed | none |
| 1.1(c) clash of ceilings | point action, c = d = 0, x = 1 | 1 under (n, 0) and (−n, 0), c + d = 0, 1 ≠ 0 | strict < needed, as filed | Check added |
| 1.1(c) mixing, t ≥ 0 | point action, v ≠ w, c = 0, d = 1, t = −1 | 1 under ((G,v),0), ((G,w),1); not under ((G,v−w),−1) | t ≥ 0 needed | Check added |
| 1.1(c) mixing route | t = 0; t > 0 | t = 0: ⟨z,k⟩ = ⟨v,k⟩ < a < b; interval (d, (b−a+d)/(t+1)) nonempty iff td < b − a, true as a < b − td; (t+1)s < b − a + d < b − a + s gives ts < b − a | holds | none |
| 1.1(d) forks | l = (α;0,1), m = (α;0,2) | sites (t, ray(α,0)) both; negatives (−t, ray(α,1)), (−t, ray(α,2)) | forks give one site, not equivalence | Check added |
| 1.1(e) tilting | d = c; d > c; d < c | d = c: bound b; (d,1) = (c,1) + (d−c)(1,0); (d,1) = (c,1) + (c−d)(−1,0), bound b + (c−d)(−t) = b + (d−c)t | holds | none |
| 1.2(a) Tot laws | finite sum over s = ∅ | Tot(0, 0) | holds | none |
| 1.2(b) meets | empty family | intersection = A = ⊤ | holds | stated |
| 1.2(c) under products | c + d = 0 | under(n, 0) = A, product trivially in A | holds (junk value) | Check added |
| 1.2 scalar ports | point stage over ℚ, P = ℤ | ℤ closed under sums, negatives, Tot (x = f(∗)), slices (id), horizontal cuts (id or 0); 1/2·1 ∉ ℤ | scalar is a real condition; ℤ not an ideal, consistent with (b) | Check added |
| 1.3(a) Lt(c) ⊆ Le(c) | c = 0 | Lt(0) = A; element of rate r > 0 in Ge(r) ∩ Le(0) = {0} | needs c ≠ 0, as filed | Check added |
| 1.3(a) inclusions | point stage | Ge(r) = A (r ≤ 0), {0} (r > 0); Le(r) = A (r ≥ 0), {0} (r < 0); Le(c) ⊆ Lt(d) (c < d): c ≥ 0 gives d > 0, Lt(d) = A; Ge(c) ∩ Le(d) = {0} (d < c) | holds | Example |
| 1.3(b) unique rate | point stage, x ≠ 0 | rate r needs r ≤ 0 and r ≥ 0: r = 0 only | holds | Example |
| 1.3(c) locate | zero slice; point stage a = b = 0; a > b | zero slice: S = ℝ, hypothesis 1 fails for every a (vacuous); point stage: s(1) = 1 ∈ Ge(0) ∩ Le(0), r = 0; a > b: hypotheses inconsistent since route produces r ∈ [a, b] | holds | Check added |
| 1.3(c) route | S nonempty | abs(b) + 1 ∈ S: else abs(b) + 1 ≤ b, false; c ∉ S for c < sInf S by `csInf_le` | holds | none |
| 1.3(d) s_p(1) = 0 | any point | s_p(1) has rate 0 and r_p > 0, Ge(r_p) ∩ Le(0) = {0} | holds | Check ("lies on" ≠ membership) |
| 1.3(d) slab criterion | a ≥ b | nonzero slice of slab(a,b)x would have rate in [a, b] = ∅ (a > b), so all slices 0 | holds | none |
| 1.3(e) marker cut laws (convention) | x of rate 2 in Mark(l, 3), t = 1 | high(l,1)x = x (2 < 3); high(−l,−1)x = 0 (−3 < −2); sum x = split | holds; opposite orientation gives high(l,1)x = 0, excluded | witness in Conventions, Check |
| 1.3(e) clash | a + b > 0 vs = 0 | point stage: Mark(l,a) = A iff a ≤ 0; a + b > 0 forces one of them {0} | holds | none |
| 1.4(a) forks | l = (α;0,1), u = false, true | meet = (α;0,1), (α;0,2); away = (α;1,2), (α;2,1); −meet = (α;1,0), (α;2,0) forked by away | holds | Check added |
| 1.4(c) box marker clause | a = b; a > b, r > 0 | box(l,a,a) = 0; a > b: clash with a·r − b·r > 0 would force every box to 0 | a ≤ b needed, as filed | Check added |
| 1.4(c) box flip | — | (x − high(l,b)x) − (x − high(l,a)x) = high(l,a)x − high(l,b)x | holds | none |
| 1.4(d) separation | a = b = 1, t = 0; a + b = 0 | high(l,0) keeps x, kills y; no t when a + b ≤ 0 | holds | Check added |
| 1.5(a) Mark Hardy off spindle | l with axis ≠ ι | lines on ι have another axis, compatible with l; Mark safe for compatible lines (1.3(e)) | holds | Check (why Hardy) |
| 1.5(c) location with a ≤ r | z of rate r, Ge test | s_i x′ ∈ Ge(c) ∀x′ ⇒ z ∈ Ge(c), z ∈ Le(r), z ≠ 0 ⇒ c ≤ r; so 1.3(c) gives a ∈ [0, r] (library keeps only a ≥ 0) | holds | general form stated (G5(a)) |
| 1.5(c) joins | f(0, ·) = 0 | s_i x = 0 would make z = 0 | holds | none |
| 1.5(e) hue law | joined pair with a = 0 | b = r_p > 0, (j, b) is a point, s_j y ∈ χ | holds | Check |
| 1.6 tracks | hue track; T(k,r) = Ge(r) | hue track: j + k ≥ 1 gives a factor in χ; every T(k,r) is an ideal (T(0,0)·T(k,r) ⊆ T(k,r)), so Ge(r) is a track only if Ge(0) = A | holds; Ge non-example | Checks added |
| 1.6 windows | ε < 0 | no point has abs(log r_p − z) ≤ ε | Window holds for all x | Check |
| 2.7 knife definition | (1/2,1/4), (0.9,0.01), (1/2,1/2), (0.9,0.1) | first two knives; third fails η < t; fourth fails t + η < 1 | holds | Check |
| 2.7(a) grid step | η = 0.01; η = 0.49 | e^0.00125 = 1.0012508 ≤ 1.0025; e^0.06125 = 1.0631647 ≤ 1.1225 | holds | Check |
| 2.7(a) first inequality | (1/2,1/4), r = 1, a = 3/4, k = j = 0; k = 3, j = −2 | 0.75 − 0.2579359 = 0.4920641 > 0 = threshold, margin 0.4375; 0.8237139 − 0.2423083 = 0.5814055 > 0.0794360 | holds | Check |
| 2.7(a) second inequality | a = 1/4, b = 3/4, k = j = 0 | 0.2579359 − 0.75 = −0.4920641 < 0 | holds | Check |
| 2.7(a) wrong threshold t g_k − (1−t) g_(j+1) | same, k = j = 0 | (a − tr)(g_0 − g_1) = 0.25·(1 − 1.0317434) = −0.0079359 | fails, so the threshold's g_j is essential | Check added |
| 2.7(a) algebra of the margins | symbolic | g_k((1−t)a − tb) + g_j((1−t)a − tb − (η/4)b) ≥ ηr g_k + (3/4)ηr g_j; second ≥ (3/4)ηr g_k + ηr g_j | holds | none |
| 2.7(c) regimes at a = lo(r), hi(r) | slice at rate exactly lo(r) | slice decides c = lo(r) ≠ 0: Lt or Gt | trichotomy with non-strict bounds as filed | none |
| 2.7(d) unit at x = 1 | x = 1 | (c): rate 0 < lo(r), select(1, y) = 0; (d): select(1,1) = s_p(1) = 0 | consistent | Check |
| 2.7 lines | four (u, v) at axis ι | north(F) = (ι;0,1), north(T) = (ι;1,0); line = (ι;0,1), (ι;0,2), (ι;1,2), (ι;1,0); south = (ι;1,2), (ι;2,1), (ι;2,0), (ι;0,2); forks check in all four | holds; all six lines of ι occur | Check |
| 2.7 board | N = 0, 2 | ∅; {−2, −1, 0, 1} | holds | Check |
| 2.8(b) theorem | n = 0 | board ∅ forces x = 0; claim Cuts_d(0, y, 0), true as select is a form | holds | Check added |
| 2.8(b) middle case | lo(r) ≤ a ≤ hi(r) | a ≥ lo(r) > 0; b = r − a ≥ r − hi(r) > 0, both points | holds | none |
| 2.8(c) bilinearity | one-point index sets, a = 2, b = 3 | Cuts(2x, 3y, 6z) | holds | Check |
| 3.9(a) sizes | values in {−1,0,1} | 1 − (−1) = 2 ≤ e^1 = 2.718, 2 > e^0 = 1 | +1 needed | Check added |
| 3.9(d) bins | a = 0, b = 2 | f_0 + f_1 = z_0 − z_2 = x; size 64g + 1 ≤ 65g needs g ≥ 1 | holds | Check added |
| 3.10 arithmetic | q = 32 | n = ⌈e^128⌉, 2n ≤ 4e^128 ≤ e^160; e^96/8 = 6.15·10⁴⁰ > 102400; budgets 33 ≤ 64, 34 ≤ 63, 35 ≤ 2878, 36 ≤ 2878, 36 ≤ 31998; size 25600002 ≤ 32000000 | holds | Check added |
| 3.10 tolerance | η = 0.01; η = e^(−40) | e^(−32) = 1.27·10^(−14) ≤ 0.01; e^(−32) > e^(−40), holds from q = 40 | condition real | Check added |
| 3.11(a) Bound vs constant width | Ω empty | every signal on ∅ has every width, while Bound(z, b, c) may fail | the filed-style "exactly when" needs Ω nonempty | corrected in the README wording (Bound gives the width; converse for nonempty Ω); Check |
| 3.11 modes | c = 1/2, focus vs wide | abs(σ(1/2)) = 1/2 = e^(−log 2); 1/2 ∉ O_K | modes differ | Check |
| 3.11 Arch K empty | K of characteristic p | no ring map K → ℂ; active-embedding bounds vacuous; O_K is the algebraic closure of 𝔽_p in K | statements hold vacuously | none |
| 3.11(b) digits | S = {0,1,2,3}, bits b_0, b_1, coefficients 1, 2, costs log 2 | Σ e^(−κ) = 1; weighted 3·2^H ≤ 3e^D iff D ≥ H log 2; combination width H log 2 + log 3 + b = direct bound 3e^(b + H log 2) | holds, sharp | Check added |
| 3.11(a) sums | constant 1 + 1, a = 0 | 2 > e^0 | +1 needed | Check |
| 3.12(a) fuel supply | — | C = 10⁶ + D₀ ≥ 1; C′ = 10⁶ + D′ | holds | none |
| 3.12(b′) g ≥ 1 | g = 1 | cut at budget 1 + κ_i ≥ 1; 32(1 + κ_i) ≤ 32 + 10⁶κ_i; C ≥ 10⁶ + D ≥ 32 + D | holds | general form stated (G5(b)) |
| 3.12(c) g ≥ 2 | g = 1 | needs 10⁶ + D ≥ 10⁶ + 2D, false for D ≥ 1 | g ≥ 32 (filed) suffices; g = 1 fails this route | Check added |
| 3.12 Fuel | C = 10⁶ | 10⁶ + D ≤ 10⁶ false for D ≥ 1 | Fuel forces C > 10⁶ | Check added |
| 3.13(b) width | |u| = |v| = 1 | (g+3) + (g+3) = 2g + 6 = (g+3)·2 | composition bound tight | Check added |
| 3.13(b′) g ≥ 1 | induction | high at g, box at g + 1, composition at g + 1 into g, all ≥ 1 | holds | general form stated |
| 3.13(a) order | high(l,a); box(m,b,c) | act = box(m,b,c) ∘ high(l,a) | holds | Check |
| Context (item 2) | every section | 1.1: K commutative ring; 1.2–2.8: stage over a field; Layer 3: live game over a field (preamble); positivity hypotheses in 1.5(c)–(e), 2.7(d), 2.8(b) stated | in scope | none |
| J = ∅, ι | J empty | no lines; Layer 1 holds vacuously in its line clauses; Layers 2–3 need ι ∈ J, so J nonempty there | consistent | none |

Imported lemmas (item 8): every route step is a section here, Part V §2.3/§2.4/§4.8, Part I §1.1, or a Mathlib declaration checked at the pin (list under Ownership). The one step taken from inside a library proof rather than a stated lemma is the bound a ≤ r of 1.5(c): the library's `input` (Gate/Form.lean) derives it from `locate` and discards it; the route here uses `locate`'s output directly (OAI26lib Gate/Form.lean, extraction lines 226–229).

Duplication by object (item 9): `roadmaps grep` on main and 443 open roadmap pull requests (index 2026-12-23) for "binary selector", "high cut", "cut word", "Hardy port": no match; "slope cut", "admissible sum", "spindle", "knife": only unrelated uses (multi-roadmap PRs, "admissible summand", orbifold spindles, RankGapsOnThickCrosses). Tau Ceti at f98bd9c: no stage calculus; `Stage` in Topology/CWComplex/Classical/Tower/Model.lean is a CW-tower stage (named in "Words with other meanings"). Mathlib: only the generic names cited.

## Notions moved down, proposed Part IIs, gaps

- Notions moved down from later roadmaps: none.
- Proposed Part IIs: none.
- Gaps: none. plan.json has `"gaps": []`. The Part V citations are supplier citations of a planned roadmap whose triage fixes their content and ids, not gaps; see Decision 1 and Risks.

## Ownership

- Against main and open pull requests: checked by object with `roadmaps grep` (above) and `roadmaps resolve` (one lead: Part V not found, expected). `roadmaps overlaps PressureLawsAndTaggedPacketsPartVI`: "No roadmap PressureLawsAndTaggedPacketsPartVI on main or in an open roadmap pull request" (nothing to compare at heads).
- Against the board: Part V's brief (its G1–G2) and this triage agree on the split (§3(f) in Part V). Parts VII–X's briefs cite this part by these ids; Part VIII's submitted design (board pull request head fe6e8b8) cites §§1.3, 1.4, 1.5, 1.6, 2.7, 3.9, 3.13 with the clause contents stated here (checked clause by clause: s_p(1) = 0 in 1.3(d), the location of an input in 1.5(c), select's laws in 2.7(b)–(d), the bins in 3.9(d), cut words in 3.13(a)).
- Mathlib at 9a422c5 (file and line): `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean:659), `Real.one_sub_le_exp_neg` (:667), `Real.exp_one_gt_two` (Analysis/Complex/ExponentialBounds.lean:44), `csInf_le`, `exists_lt_of_csInf_lt` (Order/ConditionallyCompleteLattice/Basic.lean:100, 262, generated by `to_dual`), `exists_between` (Order/Basic.lean:985), `Finset.Ico` (Order/Interval/Finset/Defs.lean:285), `Int.card_Ico` (Data/Int/Interval.lean:102), `Finset.sum_insert` (additive form of `Finset.prod_insert`, Algebra/BigOperators/Group/Finset/Basic.lean:49), `Finset.abs_sum_le_sum_abs` (Algebra/Order/BigOperators/Group/Finset.lean:374), `Nat.le_ceil` (Algebra/Order/Floor/Semiring.lean:179), `Filter.eventually_all` (Order/Filter/Finite.lean:247), `Filter.eventually_ge_atTop` (Order/Filter/AtTopBot/Defs.lean:61), `NumberField.RingOfIntegers` (NumberTheory/NumberField/Basic.lean:106), `IsGalois` (FieldTheory/Galois/Basic.lean:54), `NumberField.IsTotallyComplex` (NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean:219), `norm_mul` (Analysis/Normed/Ring/Basic.lean:774), `norm_add_le` (Analysis/Normed/Group/Basic.lean:101, additive form), `norm_sum_le` (same file :963).
- Part I at #7656 head 4300cfd: Conventions (`Arch K`, README line 52) and §1.1 (cells; half-spaces with nonzero bound are cells; intersections of cells are cells).

## Dependency check

```
candidate: PressureLawsAndTaggedPacketsPartVI is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
depcheck: 79 roadmaps, 317 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The check places the roadmap after Part I because Part V, its real last supplier, is not in the merge order; it belongs right after Part V.

## Section check

`gate --sections` against content main (9491941) gives 15 findings, all of one kind:

```
UNRESOLVED: …/README.md:74: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name
UNRESOLVED: …/README.md:101, 138, 169, 207, 229, 285, 323: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name
UNRESOLVED: …/README.md:365, 396: PressureLawsAndTaggedPacketsPartV §2.4: no roadmap has that name
UNRESOLVED: …/README.md:418: PressureLawsAndTaggedPacketsPartV §4.8: no roadmap has that name
UNRESOLVED: …/README.md:449: PressureLawsAndTaggedPacketsPartV §2.4 and §4.8: no roadmap has that name
UNRESOLVED: …/README.md:476: PressureLawsAndTaggedPacketsPartV §2.3 and §2.4: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 15 finding(s) against 9491941c7f9f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

(The 15 lines are condensed here by README line; the tool prints one line per citation.) There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and the citations of Part I (§1.1) resolve against #7656.

These findings cannot be cleared by an edit of this README: Part V exists only as a triaged board target (no design, no pull request, no place in the merge order). Writing the ids unsigned would hide real prerequisites, so I did not.

**Evidence that the Needs lines are otherwise sound.**
- Scratch clone of content at 9491941 with a stub `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md` carrying the headings Part V's triage fixes (1.1, 1.2, 2.3–2.5, 3.6, 3.7, 4.8, 4.9): `gate --sections` gives `0 finding(s) against c3d36b076f46`.
- Negative control: changing one cited id to `PressureLawsAndTaggedPacketsPartV §2.97` gives `UNRESOLVED: …:359: PressureLawsAndTaggedPacketsPartV §2.97: not in the README`.
- `signs --own PressureLawsAndTaggedPacketsPartVI`: 0 problems. `sources check sources.toml`: 0 problems. `roadmaps resolve`: one lead (Part V not found), no Lean name found nowhere.
- README scans: no LaTeX delimiters, no `^{`/`_{`, no process words, no pull-request numbers, no machine paths.

## Sources

- OAI26RHE and OAI26lib, both already in `sources.toml` and certified; read from the worker's cache (OAI26lib per-file extractions located in the cache for all 19 modules used). Manuscript locators re-checked by printed page: 3.6.3 and Definition 3.114 on p. 244 (OAI26RHE lines 12469, 12482); "Frequency and slope on a fine grid", Definition 3.115, "Binning and sign choices" on p. 245 (12504, 12521, 12542); "Uniform formulas and costs", 3.6.4, Definition 3.116, Lemma 3.118 on p. 246 (12559, 12571, 12574, 12584); 3.6.5, Definition 3.120, Lemma 3.121 on p. 250 (12771, 12776, 12780); Lemma 3.122 and "Selecting one fraction" on p. 251 (12806, 12849); Definition 3.123 and "Two slots" on p. 252 (12881, 12894). Page markers equal printed pages (line 12455 "244 …", 12503 "… 245").
- Comparison claims checked in the text: h = η/100 (12850), the seventh axis and t ∈ [.1, .9] (12855–12856), octave bins of relative precision h/10 (12861–12862), Definition 3.116 by integral-basis coordinates (12574–12576), Definition 3.120 Single at p = 2 and Global (12776–12779), "Reduction to bits" in the proof of Lemma 3.122 (12826–12829, 12843–12844). DispersiveHarmonicAnalysis §2.2 read on main (README line 305).
- `sources.toml`: `cited_for` changed to README ids; the OAI26RHE locator now lists exactly the places the README cites. No source was fetched, none is missing, and no `needs-references.toml` was written.
- Classical literature: the only classical facts used are Mathlib's (infima, the exponential inequality, the triangle inequality, filters), cited by declaration. Everything else (stages, ports, rates, markers, forms and doubles, knives, the selector, recipes, games, widths, fuel, cut words) I take to be new with the source collection (OAI26RHE/OAI26lib), which are the only entries of References.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Preamble: scope, the twelve parts | Summary; Scope and ownership (boundaries) | reworded |
| Preamble: the prime 2 and the operations | Scope and ownership, boundaries (prime 2, O_K[1/2], the manuscript's general-P calculus named by locators); the tie and triform named as the later parts' | reworded; the triform identity on signs is Part VIII's and is not stated here |
| Preamble: what the statuses mean | Conventions, "Sources and status" | reworded |
| Preamble: owned elsewhere | Scope and ownership; Exact supplier contracts (Part V §§2.3, 2.4, 4.8; Part I Conventions and §1.1; Mathlib) | moved; Part V's ids are its triage's (§3 → 2.3, §4 → 2.4, §8 → 4.8) |
| Preamble: notation and conventions | Conventions (stages, axes, lines, markers, letters) | reworded: lines (α; r, r′), hues χ, size parameter q |
| §1 Half-spaces and ceilings | 1.1 | (a) cited: PressureLawsAndTaggedPacketsPartV §2.3(f)(i)–(iii) (and §2.3(b) for the horizontal normals); (b), (c), (e) reworded; (d) first sentence cited: PressureLawsAndTaggedPacketsPartV §2.3(f)(iv), fork consequence reworded |
| §2 Admissible sums and ports | 1.2 | reworded |
| §3 Rates, slabs and markers | 1.3 | reworded |
| §4 Lines, boxes, slopes and matching | 1.4 | reworded |
| §5 Linear maps, blades, forms and doubles | 1.5 | reworded; the spindle is a parameter ι, with the filed case as 1.5(f); (c) states a ≤ r beside the filed a ≥ 0 |
| §6 Hues and tracks | 1.6 | reworded (hues written χ) |
| §7 Knives and the selector kernel | 2.7 | reworded; spindle ι with the filed case as 2.7(e); the DispersiveHarmonicAnalysis comparison kept as locator prose |
| §8 Recipes | 2.8 | reworded; filed case as 2.8(d); index sets of (c) renamed I′, J′ |
| §9 Integer signals: cuts, scatters, bins | 3.9 | reworded |
| §10 The selector on small integer signals | 3.10(a) | reworded: size parameter p renamed q; filed case as 3.10(b) |
| §11 Widths and digits | 3.11 | reworded; the condition on constants named Bound; "a constant c admissible … has width b" kept as one direction, with the converse for nonempty Ω |
| §12 Fuel, one cut and the selector | 3.12 | (a), (b), (c) reworded; (b′) added for every g ≥ 1; filed case of (c) as 3.12(d) |
| §13 Cut words | 3.13 | (a), (b) reworded; (b′) added for every g ≥ 1 |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References; locators by printed number (no lines of build/main.tex) | reworded |

## Beyond the filed text

- The spindle as a parameter ι ∈ J and tripods on any fixed J (triage G4), with the named clauses 1.5(f), 2.7(e), 2.8(d), 3.10(b), 3.12(d) for the family's case.
- 1.5(c) with the bound a ≤ r; 3.12(b′) and 3.13(b′) for every g ≥ 1 (triage G5).
- The name Bound(z, b, c) in 3.11, with its laws (from Width.const and Width.bound of OAI26lib), for Parts VII, IX and X.
- The point action and the point stage as degenerate examples, and every Check in the README (none is filed).
- Conventions: the markers in coordinates with a computed witness; junk values of under(n, 0); words with other meanings (Part I's Gates and Hue_K, Tau Ceti's CW-tower stages, OAI26lib's two uses of "Cuts").
- The consequence in 1.1(d) that forks transfer "below" and ceilings, used by 1.3(e).
- Downstream consumers with the clauses each later part takes.

## Doubts about the filed text

- None about truth. Every filed route was checked against the library and by hand (adversarial pass). One wording made precise: filed §11(a) says that a constant admissible in z with abs(σ(c)) ≤ e^b "has width b", which is true; the README also states the converse, which needs Ω nonempty, and says so.
- Plain slips: none found.
- The filed §5 consumer remark ("Part V §6(a)") is stale after Part V's triage moved the still functions to Part X; the README names Part X (triage G3).

## Risks and notes for the maintainers

- **Sequencing (triage R1).** Part V is the main supplier and has no design. The 15 UNRESOLVED lines will resolve once Part V is a content pull request with the ids its brief fixes (2.3, 2.4, 4.8, and clause (f) of 2.3). If Part V's design renumbers, these citations must follow.
- **Hue letter.** This README writes hues χ, Parts VII–IX write h; the meaning is the same (Part V §2.3(e)).
- **Bound.** If Part V's design states Bound with the other definitions of Sharp/Zoom.lean, 3.11 should cite it instead of naming it.
- **Lean.** Not run (no `Suggested.lean` at the design stage).

## Untrusted text

None of the filed text, sibling briefs, library files or manuscript pages contained instructions to the agent.
