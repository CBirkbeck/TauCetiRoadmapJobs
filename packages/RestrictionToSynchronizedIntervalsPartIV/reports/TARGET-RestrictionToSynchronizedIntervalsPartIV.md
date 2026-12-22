# Report: TARGET-RestrictionToSynchronizedIntervalsPartIV

**Verdict:** `part-ii` on RestrictionToSynchronizedIntervals.
**Name:** RestrictionToSynchronizedIntervalsPartIV, as filed.

The brief is `packages/RestrictionToSynchronizedIntervalsPartIV/target.md`. This report records
what I read, what I searched, what I checked and why the verdict is what it is.

## What I read

- The whole filed text (`filed.md`): §§1–17, "Why it matters", "Known sources" and the licence
  field.
- The briefs of this family's other triaged parts:
  - Part I (`packages/RestrictionToSynchronizedIntervals/target.md`, merged as `design`);
  - Part II (pull request #43234 of this worker, `part-ii`);
  - Part III (pull request #43235, head 0a61068, `part-ii`). I read its `target.md` and `filed.md`
    at that head, read-only, through the GitHub contents API.
- The issue texts of Parts V–VIII (#42331–#42334) and of 21 other open targets that have no
  file on the board (InternalWeakCurves I–II, LocalDifferentsThroughEmbeddings I–II,
  EllipticCurveEnvironments II–III, EllipticCurveTorsorPoints I–V, AmbientAbelianVarieties I–IV,
  ArcsAndDiscsOnAmbientAbelianVarieties I–III, SmallSectionsOnAmbientAbelianVarieties I–III). I
  read them with `gh issue view`, read-only, and treated them as data.
- The filed texts and briefs of the suppliers on the board:
  - HyperfiniteLengthCategories I, II, III and V;
  - RestrictionSpacesOfStations I, II and III;
  - VerticalFluxReduction;
  - InterpolationAtRetainedPlaces II and III;
  - ExtractionOfGaussianFlags.
- The ten restated library files, at commit 25d68c0, through the sources service:
  `EllipticRank/Dense/{Echo, Ribbon, Harp, Bench, Rig, Sleeve, Trim}`,
  `EllipticRank/Rebase/{MM, Peer}` and `EllipticRank/ScaleOracle`. I also read `Desk/Premium` (the
  contract's term, named in the Scope).
- M2 (OAI26TSF) and M1 (OAI26BSD) at the places §17 cites.

## Searches

**Merge order.** No part of this family, and no HyperfiniteLengthCategories or
RestrictionSpacesOfStations part, is in `merge-order/ORDER.txt` (the job branch's copy or
origin/main's). The board-packages index lists no package under review.

**Board, by library file.** I grepped every `target.md` and `filed.md` under `packages/`, and
the issue texts above, for the restated files:
- Echo, Harp, Ribbon, Rig.lean, Sleeve, Trim, Bench, Rebase/MM, Peer.lean, ScaleOracle and
  `Dense/`.
- Hits are homonyms or other files:
  - `Bl/Echo` and `Bl/Backrow` (`Bench`) in InterpolationAtRetainedPlacesPartIV;
  - `Dense/GridOps` in InterpolationAtRetainedPlacesPartIII, and `Dense/{Grid, Bill}` in
    RestrictionSpacesOfStationsPartIII;
  - `*/Rig.lean` of SamplingFromExpandingNets and PressureLawsAndTaggedPackets;
  - `Trim` in other folders (Gaussian trims and the like).
- Part III's filing restates `Dense/{Torsion … Dial}`. Parts V and VI restate other `Rebase`
  files (Bind to SubTrace; Approx to Worlds). Part VII restates thirty `Rebase` files ("RB" in its
  text; `RB/Mesh` is the mesh sale, not `Rebase/MM`). Part VIII restates `Desk`, `Arrow`,
  `Shuttle`, `Ambient`, `Main` and `Production`. No filing other than this one restates any of
  the ten files.

**Board, by object.**
- `RadixSync|[Aa]ttuned|radix-synchroni|guard theorem`: only RestrictionSpacesOfStationsPartIII
  (which defines Sync and RadixSync, its §10) and Parts V–VIII of this family, which use them.
- `SlackS … low`, `Cloud … thin`, `log_close` or `log x =ₐ`: no statement anywhere that a named
  scale is low or thin, and no closeness of logarithms under ≤ₐ.
  HyperfiniteLengthCategoriesPartV §1(c) defines low and thin. HyperfiniteLengthCategoriesPartII
  §14 states the scale sequences, but not these instances.
- Plus slots: RestrictionSpacesOfStationsPartII §19(a) defines them and the plus page, and states
  nothing else about them. "Live ⇒ plus" (§1(a)) and downward closure (§9(d)) are not stated
  there.
- `guard`: the Guard contract of InterpolationAtRetainedPlacesPartIII §25(c) (a coloured
  printing), RestrictionSpacesOfStations §3's u-guarded matrices, Part I §1's club guards and
  HyperfiniteLengthCategoriesPartV's guarded elements. All are homonyms.
  InterpolationAtRetainedPlacesPartIII's brief already lists "guard
  (RestrictionToSynchronizedIntervalsPartIV)" as a homonym.

**Roadmaps on main and in the 439 open pull requests** (`roadmaps grep -i`):
- `RadixSync|radix-synchroni|radix synchroni`: no match.
- `guard theorem|guard menu|[Aa]ttuned`: no match.
- `plus slot|PlusPage|jingle`: no match.
- `Peer\b.*slot|slot mesh|mesh slot`: no match.
- `Echo\.lean|…|ScaleOracle`: only `Measure.trim`, Szpiro files and Tau Ceti paths, all
  unrelated.
- `hearing|evaluation leakage|ribbon.*branch|bit matri`: unrelated hits (ribbon graphs, orbit
  matrices).

**Pinned libraries.**
- Tau Ceti: `hyperfinite|ultrapower|Hyperreal` hits only forcing files and the hyperfinite II₁
  factor (TraceFunctional). It has no internal types, plates or cuts.
- Mathlib: `Analysis/Real/Hyperreal.lean` (the ultrapower ℝ*), `StandardPart`, `IsRealClosed`. It
  has no length categories, plates, slots or cuts.
- The Mathlib names of the brief's C8 were each found at the pin:
  - `NumberField.Embeddings.card` (`NumberTheory/NumberField/InfinitePlace/Embeddings.lean`);
  - `IsGalois.card_aut_eq_finrank` (`FieldTheory/Galois/Basic.lean`);
  - `Nat.pow_log_le_self`, `Real.log_le_sub_one_of_pos`, `Nat.floor_le`, `Nat.lt_floor_add_one`
    (namespace `Nat` in `Algebra/Order/Floor/Semiring.lean`);
  - `Function.invFun`, `Function.leftInverse_invFun`, and `Nat.mod_mod_of_dvd` (core, used
    throughout Mathlib).

**Name.** RestrictionToSynchronizedIntervalsPartIV is used by no roadmap on main, no open pull
request (`roadmaps list`) and no other package.

## Why `part-ii`, and why no merge

- The target is Part IV of a filed eight-part family. Part I was triaged `design` and merged, and
  Parts II and III were triaged `part-ii` with Part I as Base. Following the board's convention
  for later parts (RestrictionSpacesOfStations II–VI, HyperfiniteLengthCategories II–VI,
  InterpolationAtRetainedPlaces II–V), this part is `part-ii` on Part I.
- It continues the family in its direction. It starts from Part III §18 (full cuts, exact length,
  the dial theorem), and its results go to Parts VI–VIII.
- *No merge.* Every open target and design was compared by object and file (Searches):
  - The other parts of this family restate disjoint files.
  - RestrictionSpacesOfStationsPartIII owns the definitions Sync and RadixSync and proves
    nothing about spreads.
  - HyperfiniteLengthCategoriesPartV owns low and thin, with no instances.
  - The remaining overlaps are words only.
- *Not a duplicate.* No roadmap, package or library states any of §§1–16.

## Checks of the filed text

**Library locators.** In the service's extraction, file line N is extraction line N + 4. Every
declaration named in a Source line sits at the filed file line:

| § | File | Filed range | Declarations checked at their lines |
| --- | --- | --- | --- |
| 1–3 | Dense/Echo | 15–62, 65–121, 124–155 | Live.offstage 15, Extra.ports 18, matinee 27, session 30, jingle 39, voice 42, listen 55; Hear 65, listen_br 68, Hear.low 80, Hear.shift 88, noise 96, Hear.step 100; Hear.ev 124, Hear.ver 148 |
| 4 | Dense/Ribbon | 16–147 | all 24 names, Calm 16 to CalmReel.wind 141 |
| 5–6 | Dense/Harp | 21–70, 82–122 | scansion 21, phrase 35, toll 58, toll_mod 61, toll_step 66; stable_ok 82, stable_br 110 |
| 7 | Rebase/MM | 18–102 | mem_MM 18, mem_ev_ker 34, MM_zero 43, ht_MM_zero 54, ev_view 60, MM_width_le 71, MM_width 80, MM_slot 87 |
| 8 | Rebase/Peer | 14–108 | log_close 14, inv_close 24, Peer 31, ell 43, mu 50, nu 53, self 60, meet 73, MM_peer 103 |
| 9–10 | Dense/Bench | 14–90, 97–146 | Axis 14, Row 15, step 19, round 21, shape 39, chair 44, shaped 47, log 51, inside 55, Extra.inner 88; inner_res 97, Tuned 118, tune 123 |
| 11–13 | Dense/Rig | 18–76, 82–122, 125–145 | Selector 18, Guards 22, instances 24–26, Rig 36, branchChoice 42, pick 50, select 55, alarm 68, Attuned 73; play 82; spread_mass 125, Full.strut 129, Attuned.radix 135 |
| 14 | Dense/Sleeve | 18–112 | cuff 18, Load 26, closeUp 29, issueCols 30, tube 43, cuff_width 52, close_bij 57, tube_surj 60, packed 72, reach_ht 79, pocket 86, probe_eq 95, spread_bot 103, probe_zero 106 |
| 15 | Dense/Trim | 15–103 | log_nmod 15, polar 27, runner 35, depth_bound 54, windup 65, notch_span 78, guardTrim 96 |
| 16 | ScaleOracle | 14–94 | step 14 (private), log_horizon 30, log2_horizon 40, log3_horizon 48, slow 57 (private), slack_precision 66, low_slack 83, cloud_thin 89 |

None of the ten files contains `sorry`, `axiom` or `native_decide`. For example, the guard theorem
`play` is Dense/Rig extraction line 86, and `Attuned.radix` is line 139. Each statement as filed
matches its declaration, including the class arguments:
- `[Pages z]` and `[PlusPage z]`, which are omitted exactly where the filing says no page is
  asked (§13(b): `Full.strut` omits both; §7(a): `mem_MM` precedes `[Pages z]`);
- `[z.G.Small Quota]` in §14;
- `[g.Pocket]` in §15(a).

**Mathematics.** I checked by hand the steps the Lean closes by tactic. No error found.
- §1(a): loft + 1 < loft² + 2 ≤ ports, since loft² − loft + 1 > 0 for every real loft; and
  μ_s = s.t·ℓ < s.t ≤ loft.
- §2(d): with W = R_(μ_s), D(φS ⊔ W, W) = D(φS, W) by modularity (HyperfiniteLengthCategoriesPartIII
  §8(b), second identity, with D(W, W) = 0). Then D(φS, W) ≤ D(φS, φW), as φW ≤ W and D
  decreases in its second argument. Then D(φS, φW) ≤ D(S, W) (§8(e) there). This is
  Echo's `Sub.sup_leak`, `leak_anti_right` and `leak_image_le` chain.
- §3(a): the first clause of Part III §7(a) at F = −noise and N = ⌊x⌋ + 1 gives some i < N with
  N·(noise(i) − noise(i + 1)) ≤ −noise(N). The left side is ≥ 0 by §2(d), since i ≤ x is a width.
  So noise(N) ≤ 0, and D = 0 means ≤.
- §5(c): the step al(x, k, j+1) + logSize(i) + 2/n ≤ al(x, k, j) reduces to
  (k + 1)(log i + 2) ≤ n. The left side is below a standard power of v(sharp), and n exceeds
  every such power (RestrictionSpacesOfStations §7(c)).
- §6(b): V = ver(s, scalar c) is bijective and keeps R by §3(b), so V(R) = R by dimension. Then
  D(br(s, A)R, R) = D(br(s, c·A)R, R) = 0 by (a) applied to c·A.
- §9(c): with i, j, k from §9(a): step j − step i ≥ b − a − 2/n > 0, since b − a ≥ ℓa is not
  tiny. step j ≤ b ≤ 2a ≤ 2·step i, step k ≥ t − 1/n > 0, and chair(r) ≤ s. ℓ moves by a tiny
  amount (§8(a)), and so does μ, so the residues agree.
- §10(a): res(s, t) is surjective (plus page (3), (1)) between objects of equal dimension, hence
  injective. It equals ev(t, μ_s), so it maps R_(μ_s) into R_(μ_t) by §2(c) for t. The two
  dimensions agree (Part III §18(b)).
- §15(b)–(c): 2^depth ≤ |coords| = |L|·dg, and logUnit(n)·W ≤ 2nW (log 2 ≥ 1/2).
  |Guards(k, n)|ₕ = 4·8(depth + 1)·k·(n² + 1)³·ports² is a product of g-moderate factors. Part
  VIII quotes the same count as 32(depth + 1)·k·(n² + 1)³·ports².
- §16(a)–(b): steps (i) and (ii) as filed.
  - Since e_{.48} is infinite, so is B0 (below).
  - log Slack_1 ≤ Qbits_K·log 2/idx and l ~ Qbits_K give log Slack_1 ≺ l/log log l, because
    log log l ≺ idx.
  - The second clause of the exponential gap (HyperfiniteLengthCategoriesPartII §14(a)) then gives
    1 ≺_(Slack_1) precision.
  - Low: Slack_j ≤ Slack_1 for j ≥ 1. Thin: Slack_1 ≺ precision, and the gap again gives
    1 ≺_(Cloud_1) ceiling.

**Manuscripts** (witness lines are the worker's extraction lines). All printed pages were read
from running heads:
- OAI26TSF p. 467 at line 23295, p. 472 at 23554, p. 476 at 23752, p. 489 at 24444.
- OAI26BSD p. 85 at line 4162.

The items checked:
- §17(1), Definition 17.16 (OAI26TSF line 23569, p. 472): a cut is passing when its height and
  the leakage of every internal generator index are G-negligible. As filed.
- §17(2), Theorem 17.15 (line 23332, p. 467): the tests are projectors onto the coordinates whose
  address bit is one, partial flips of an address bit, and multiplication by powers of two on one
  lane. As filed.
- §17(3)–(4), Theorem 17.17(i) (line 23584, p. 472):
  - the extension to sections of every moderate width with height zero, and to slots with
    moderate upper endpoint, reciprocal lower endpoint and thickness, and logarithmic band
    length at most .58;
  - the preservation rules, among them that arbitrary basis matrices act only on literally
    identical bands and orders (lines 23589–23595).

  As filed.
- §17(7), Definition 18.1 (line 23792, p. 476):
  - B0 is a power of two within a factor of two of e_{.48}. Here e_j = exp((log d)^j)
    (line 17388), so B0 is infinite, as filed.
  - The log endpoints lie on B0⁻¹ℤ.
- §17(7), Definition 18.9 (line 24496, p. 489): the wrapper rounds log a down and log b and t
  up, that is, outwards, as filed.
- §17(6), OAI26BSD Definition 3.62 (line 4166, p. 85): the leakage |AU| − |U ∩ AU|. As filed.

## Suppliers

Each id the filing cites exists in the supplier's filed text. The briefs of
RestrictionSpacesOfStations I–III and HyperfiniteLengthCategoriesPartV list this part as a
consumer of exactly these ids:
- RSS I: §§5, 6, 6(b), 7, 7(c), 13, 13(b), 19, 19(a), 19(c).
- RSS II: §§1, 1(a)–(c), 2, 2(b)–(c), 3, 4, 7, 8, 9, 13, 16(a), 19, 19(a).
- RSS III: §§1, 1(a), 1(b), 3, 3(a), 3(c), 4, 4(a), 4(b), 5, 5(a), 5(b), 5(d), 7, 8, 9,
  9(a)–(c), 9(e), 10.
- HLC V: §1(c).

Part III's brief lists this part as a consumer of §§3, 3(a), 7, 7(a), 7(d), 11, 12, 12(b), 13(a),
15, 16, 16(c), 17, 18, 18(a)–(d). These match the filing.

I read the content used:
- Part III §§15–18, among them §18(c)'s row(h, i) and §18(d)'s dial, whose first condition is
  §15(b)'s notch span.
- RSS II §19(a) (plus slots, plus page (1)–(3)) and §1(a) (widths).
- RSS III §10 (Sync's six clauses, and RadixSync's dimension and strut), which §13(c)'s route
  covers clause by clause.
- HLC II §§1–2 and 14(a)–(e).
- HLC III §§7–9, 13–14.

Four owners are missing from the filing's "Owned elsewhere" list (brief, C3):
- *scalar(X, a) and Z_G*: VerticalFluxReduction §1(a)–(b). The filing attributes them to Part
  III §3. Part III's own brief records that §3 there only states the module laws on top of VFR's
  scalar.
- *logUnit(n) and base(n)*: InterpolationAtRetainedPlacesPartII §9 (its filed text defines both).
- *U^I, X^I*: ExtractionOfGaussianFlags §1(a).
- *table(A)*: InterpolationAtRetainedPlacesPartIII §1(b).

All of them are earlier than Part III, which needs them too, so they add no ordering constraint.

There are no additions. The three "elementary, inline" sections (§§4, 8, 9) were searched for
(above) and are owned here.

## Consumers (census)

I grepped the issue texts of Parts V–VIII and of the 21 other targets for this part's name and
for "Part IV §" inside this family. The ids each cites, all present in the filed text:

| Citer | Ids cited | Context |
| --- | --- | --- |
| Part VI (#42332) | §7 (Needs lines of two sections), §7(a) | membership in MM in the toll and shadow routes |
| Part VII (#42333) | §§7–8 | Peer and MM under peers, under moves of widths, height(MM(s, x, y, 0)); MM(s, x, y, A) = MM(c.s, c.x, c.y, A) in the MeshSale route |
| Part VIII (#42334) | §§11(a), 11(b), 11(c), 11(d), 12, 13, 14(a), 14(d), 15(a), 15(b), 15(c), 16(b), and §§11–14 | the Roost (winding lemma, depth bound, notch span, readiness, rig, Guards, guard trim, play), the tube and probe-zero law, the radix theorem, receipt low and Cloud_1 thin |

- Part V (#42331) does not cite this part. Its "Part IV" hits are the family's Scope paragraph.
- Part VII's "Part IV §§11, 26" is InterpolationAtRetainedPlaces Part IV, not this part.
- No target outside the family cites this part.

## Generality (principle 3)

- **G1.** The route of §4(a) is "transfer of pointwise identities". The identities, and the
  unpacking of §4(c), hold for functions ℕ → R over every ring R and labels f : Γ → ℕ on every
  type. Stated so, with "takes only values of A" in place of calmness, they give the filed (a)
  and (c) by transfer, and the calmness clause through §4(b). This is also the only statement of
  this part that `Suggested.lean` can state at the pins.
- **G2.** HyperfiniteLengthCategoriesPartII §1 defines ≼_g and =ₐ_g for every g in an ordered
  field. §8(a) holds at every g ∈ ℝˢ by the same route, with §1(b) there in place of §2(d). The
  filed form is the case of a scale's value.
- **Not generalised**, with reasons:
  - Marquees (Part III §16) exist only for plain plates, and §§7–8 are already stated for all
    plates.
  - §9(c) is stated at every scale.
  - The winding lemma is a one-line case of an injection into [2^k].
  - §16 is about particular named scales.

## Sources

`sources.toml` has three entries, each fetched through the sources service with licence class
author-page (the authors' repository, Apache-2.0) and status certified:
- OAI26lib, keyed by `Dense/Rig.lean`;
- OAI26TSF;
- OAI26BSD.

The service's manifest write dropped authors, title, year and venue, and I added them by hand.
`sources check` reports 0 problems. The keys are those of the other packages of this family. No
text is missing, and no `needs-references.toml` was written.

## Untrusted text

Nothing in the filed text, the issue texts, the briefs or the fetched files asked for any action.
There was nothing suspicious to quote.
