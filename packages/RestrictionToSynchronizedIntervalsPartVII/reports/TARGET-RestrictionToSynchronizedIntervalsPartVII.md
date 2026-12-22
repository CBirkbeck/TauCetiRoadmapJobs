# Triage report: TARGET-RestrictionToSynchronizedIntervalsPartVII (board issue #42333)

**Verdict: `part-ii`, Base RestrictionToSynchronizedIntervals, name RestrictionToSynchronizedIntervalsPartVII.**

The target is Part VII of an eight-part family whose Part I was triaged `design` (#42327). It proves,
for rooted plates z and a span b = (L, U), the contracts of rebasing that
RestrictionSpacesOfStationsPartIII §§12–13 state as definitions: the printing on U/L with the nine
pages and totality, grid actions and good cuts, ranks after rebasing, the price laws, and the rolling
family. Nothing on main, in an open roadmap pull request, on the board or in the pinned libraries
states these objects. It continues the family in its own direction, resting on Parts II, IV, V and VI,
so it is a Part II roadmap on Part I by the family convention, not a merge and not a duplicate.

## Searches

**Board targets and designs (consolidation).** I read the filed text whole and compared it by object
with every open target and design the brief lists. The ones that share objects:
- RestrictionSpacesOfStationsPartIII (design #42932, brief `packages/RestrictionSpacesOfStationsPartIII/target.md`):
  states Rooted, spans, amount, the rebased sheets (its §12(e)), rolling families, soundness, the gain
  law, the mesh law and the upgrade (its §13) as definitions, proves none, and names this part as the
  one that proves them (its Scope and its consumer table). Supplier, no overlap.
- RestrictionSpacesOfStationsPartII (#42933) owns the nine classes (its §16(a)); RSS VI (#42956) proves
  them for fair boats; IARP III–IV (#43091, #43089) prove SectionPage, ColdPage, PlusPage for plain raw
  plates. This part proves them for z_b (not plain). Different instances of the same classes; their
  briefs say so.
- RTSI Parts II, IV, V, VI, VIII (#42328, #42330–#42332, #42334): no file on the board. I read their
  issue bodies read-only (`gh issue view`) and checked, section by section, the ids this filing cites
  and the ids they cite from it (Citation census). Part V (traces, frames, descent, bindings) is the
  nearest; see "Ownership of the general rules".
- InternalWeakCurves I–II (#42777–#42778): their issue bodies cite no id of this part.
- Board packages index: no package is under review. Merge order: no part of the family is in
  `merge-order/ORDER.txt`.

**Main and open roadmap pull requests** (`roadmaps grep`, case-insensitive): `rolling famil`,
`mesh sale|MeshSale`, `gain law|GainLaw`, `RebaseDone|rebase_done`, `Rebase/`,
`synchroni[sz]ed cut|Sync\(z`, `quoteMesh|quote sheet`, `rebased (sheets|plates|trial|printing)|sector quotient`:
no match. `rebased` alone: only git-history prose ("#21067 was rebased …") in two multi-roadmap pull
requests. `descended map`: one hit in OrthogonalFactorization (a categorical filler; unrelated).
`roadmaps overlaps RestrictionToSynchronizedIntervalsPartVII`: no such roadmap yet.

**Restated files elsewhere.** I grepped every board `target.md` and `filed.md` and the sibling issue
bodies for the thirty file names under `Rebase/` (Tablet, Slit, …, Roll): only this filing names
them. The files they import (Glaze, Spread, Shadow, Sky, Ratio, CropGap; Stitch, Port, Hatch, Bind,
Many, Hem, Reed, PrefixSplit, ThroughPre, ThroughImage, Couple, Duo, Shrink; Peer; Fluency,
SoundScan; Budget, Contract; HX/Spell; QBar/Flat) are named in the filings of Parts VI, V, IV, II,
RSS II–III, VerticalFluxReduction and RSS I respectively: the direction of supply is clean.

**Libraries.**
- Mathlib: the floor lemmas for G1 (`Int.abs_sub_lt_one_of_floor_eq_floor` in
  `Algebra/Order/Floor/Ring.lean`, `Int.natCast_floor_eq_floor`, `Nat.mod_eq_of_lt`); module
  counterparts of the general rules: `Submodule.mapQ`, `Submodule.ker_mapQ` (ker of the induced map
  = (comap f q).map p.mkQ, the module form of §23(e)), `Submodule.range_mapQ`, `Submodule.ker_liftQ`,
  `LinearMap.finrank_range_add_finrank_ker`, `Module.length_eq_add_of_exact`,
  `Submodule.quotientQuotientEquivQuotient`.
- Tau Ceti: `TauCeti.SubquotientPresentation` (`CategoryTheory/Abelian/SubquotientPresentation.lean`:
  presentations B ≤ Z with π, `mapInduced`, `MapsTo`, the correspondence `orderIso`), the abelian
  analogue of Part V's frames; `CategoryTheory.length_eq_add_of_shortExact`,
  `CategoryTheory.isIso_of_mono_of_length_eq` (`CategoryTheory/Abelian/Length.lean`). Searched also
  for `Rebase`, `subquotient`, rolling, quotes and nets: nothing else. Neither library has length
  categories at a scale, plates, pages, traces or synchronised cuts.

## Ownership of the general rules (C4)

The filing's Classification names §§7(a), 8(a), 14(a), 18(a), 23(e) as length-category rules; §23(a)
is a further general identity on products. I compared each with Part V's filed §§1–4 (traces, frames,
descent of maps, restriction, couples, many targets, stitches, ports), with RSS II §§12, 20 (mounts,
drips, wraps) and with HLC III's filed §§12, 14, 15 (maps, quotients, products):
- §23(e) ker f′ = down_r(f⁻¹K) needs only Sends(r, s, f, f′) and Frames(s, K, V). Part V §2(b) has
  the same conclusion only under f(L) = K (its preimage clause at D = ⊥), and ker f′ = down_r(ker f)
  under f(U) ⊓ K ≤ f(L). Part V §2(a) gives only down_r(f⁻¹D) ≤ f′⁻¹(down_s D). So §23(e) is new.
  (Proof checked: x′ is matched by some x; f(x) ~ f′(x′); f′(x′) = 0 iff f(x) ∈ ker s = K, by
  single-valuedness of s.)
- §14(a) is the relative form (any D) of one inclusion of Part V §2(b)'s kernel clause (D = U gives
  it back). New.
- §18(a) follows from Part V §1(c) (dim X′ − dim down_r(D) = D(U, D) − D(L, D)) and
  r(ker f) ≤ ker f′; not stated there. New.
- §7(a) (radial views descend, with the slice dimension) uses Part V §2(c)'s projector rule; not
  stated there.
- §8(a) (dim Z − dim range g = dim T − dim S under Mounts(id, g, π, π′) for wraps of one length) is
  in neither Part V §4 nor RSS II §§12, 20.
- §23(a) (unplug and plugOff) is not in HLC III §15 (which owns eval, single, Π, copi).
- §13(a) is Part V §2(a) at 0 − f: a corollary (C5), not a seventh rule.

Hence C4: stated here at full generality unless Part V's design states one first.

## Citation census

**Ids this filing cites, checked against the suppliers' filed texts** (all exist):
- Part II §12 (ray, fluency, SoundScan; (a)–(b)).
- Part IV §7(a)–(e), §8(a)–(c) (MM, peers).
- Part V §1(a)–(c), §2(a)–(d), §3(a)–(d), §4(a)–(b), §5(a)–(b), §6(c)–(d), §7 (opening monotonicity,
  Definition, (a)–(b)), §8(f), §9 (opening, Definition, (a)–(e)), §10(c)–(d).
- Part VI §1(a)–(d), §2, §3, §6(c), §10(d), §11 (liftBill, Sky, (a)–(d)), §12(b), §13(b), §14(b)–(d),
  §15(a), (e), §16(b), (d), §17(b). Part VI's own filing says "Part VII uses §§1–3, 6 and 10–17".
- RSS I §§9, 10, 17(a)–(b), 19(a)–(c); RSS II §§1(b)–(c), 2, 4(c), 7, 10, 12, 13, 16(a), 19(a)–(c),
  20(b); RSS III §§1, 4, 5, 6(e)–(f), 7–13 with 12(b)(2), (3), (8), 12(e), 13(a)–(e); HLC I §5;
  HLC II §§1–2, 6, 7(d), 12, 14(d)–(e); HLC III §§4–15, 17; HLC VI §14; VerticalFluxReduction §3.
  The supplier briefs (RSS I–III, HLC II, HLC VI, VFR I) list this part as a consumer of these ids.
- IARP III §25(b), IARP IV §§11, 26 and Part I §17: in the Scope only.

**Ids other targets cite from this part.** Part VIII (#42334, issue body): §21(e) in its §10, §22(b) in
its §12, §24(d) in its §18, §25 in its §19 (twice: "the rolling family of Part VII §25, sound and with
SoundScan by the two theorems there", i.e. §25(b)–(c)). All exist. No other target cites a number of
this part; RSS III, RSS II, RSS VI, IARP III–IV, RTSI I and RTSI VI name it in prose.

## Checks

**Source ranges.** I fetched the thirty files at commit 25d68c0 through the sources service (the
manifest keeps one `OAI26lib` key, Roll.lean; the others went to a separate working manifest) and listed their
declarations (file line = extraction line − 4). Every filed range covers exactly the declarations of
its section: Tablet 24–109 (`tablet` … `fl` at 105), Slit 23–81, Sight 17–73, Basin 20–67, Etch
21–243 (`fx_mu`, the twenty `etch_*`), Print 19–204 (`printing`, `paper`, twenty `sends_*`, `port` at
199), Sections 23–77, Frost 24–105, Invoice 28–150, Calibration 19–109, Suffix 21–54, Ember 20–77,
Spout 19–71, Tide 22–87, Shade 22–73, Emits 25–77, Glass 23–130, FullRead 24–89, Datum 18–55, Total
19–71, Strata 20–126, Current 23–78, BillBase 20–124, Segment 21–86, Mesh 16–156, Gain 16–38, Replace
20–125, Value 22–54, Upgrade 19–127, Roll 22–42. No `sorry`, `axiom`, `admit` or `native_decide`
occurs in any of the thirty files. The library's general lemmas sit in Part V's namespaces
(`Sends.neg`, `Sends.kernel_within`, `Sends.porthole`, `Frames.shade`, `Frames.rank_stripe`,
`Mounts.cost`), which supports C4.

**Manuscript locators** (printed page = page position; running heads read):
- M2 (`OAI26TSF`): Definition 16.12 at `OAI26TSF` line 22089 and Theorem 16.13 at line 22096, both
  p. 443; Definition 18.2 line 23806 and Proposition 18.3 line 23822, p. 477; Definition 18.9 line
  24496, p. 489; Theorem 18.10 line 24504, p. 490. The filed descriptions agree: the natural pair of
  cuts and slicing on the interval; the normalized increment and the mean bound per distribution; the
  wrapper slot and passage to real parameters.
- M1 (`OAI26BSD`): Definition 3.39 line 2739 and Theorem 3.40 line 2746, p. 56; block elimination in
  the proof of Theorem 3.40, line 2797, p. 57; Theorem 3.80 line 5046, p. 102, and the restriction of
  a predicate W to U/D′ as ((W ∩ U) + D′)/D′ in its proof, line 5093, p. 103; Definition 3.81 line
  5155, p. 104. The filed comparisons agree.

**Mathematics checked by hand** (no error found):
- §1(d): knot(L) ≤ knot(U) by monotonicity in the cut (Part V §9 Definition), so the sector exists
  and tab frames.
- §2(a): with D = L and N = v′(x), zone restrict(U, x) ⊓ L = U ⊓ v(x) ⊓ L = L ⊓ v(x) (L ≤ U) =
  zone restrict(L, x), and v′(x) = (U ⊓ v(x)) ⊔ L for slim x: Part V §3(d)'s anchor conditions.
- §6(a): Part V §1(c) and Sync (3): (mass U − mass L)·res x.
- §8(a): ker π′ ≤ S ≤ T, so dim range g = dim S − dim ker π′ and dim Z = dim T − dim ker π′.
- §16(a): 0 ≤ dim tray′ ≤ 2B·a·μ, so −(3B/2)aμ ≤ cost′ ≤ (B/2)aμ; and 2μ ≤ B gives 2Baμ ≤ aB².
- §17(b)–(d): the six clauses of Bounded and eight of GoodCut from Sync, RadixSync and the modular
  law T ⊓ ((U ⊓ v(x)) ⊔ L) = (T ⊓ v(x)) ⊔ L for L ≤ T ≤ U.
- §18(a): rank f′ = dim X′ − dim ker f′ ≤ dim X′ − dim r(ker f) = D(U, ker f) − D(L, ker f).
- §18(c): the amounts of (⊥, L), (L, U), (U, V) telescope to mass V = unit; the spreads telescope to
  D(knot(V), D) − D(knot(⊥), D) ≤ D(⊤, ker f) = rank f.
- §20(b): i(B) ⊔ g⁻¹L = g⁻¹U (≥ via g⁻¹(g(i(B))) = i(B) ⊔ ker g and ker g ≤ g⁻¹L), then (a) for i;
  §20(c): (b) at (w ≤ L, f⁻¹L) and at (U ≤ ⊤, ⊤), using f surjective, then add. Both use only (a)
  and lattice identities, which is what G2 needs.
- §21(b): the Lean proof (`prox_std`, RB/Mesh.lean file line 49) is the route of G1; the strict
  inequality holds. §21(c): 2(N² + 1)⁵ ≤ 64·N¹⁰ ≤ N¹¹ for N ≥ 64. §21(d): ℓ ≤ log 2 < 1 and
  log(2/ℓ) ≥ log 2 ≥ 1/2.
- §22(b): gain ≥ h − φ by §20(e); if φ > h, §19(f) gives φ − h ≤ δh ≤ δφ.
- §24(b): u + α + γ + 1/Ej_0 ≤ y + 3/m ≤ v − 4/m.

## Homonyms found

B (res(bar); a subobject in §20(b)–(c), §23(c); local families in §3; a branch family in §24(a)); D
(the leak; subobjects in §§14(a), 18, 19(b), both in one formula of §19(b)); d (the scale basic; a
roll length in §10; a span in §§18(c), 25(c); a quote in §24(c)); c, e, m, q (spans, quoteMesh and
quote sheets against quotes, Seats, modes and the prime z.q); Wraps against wraps of length B; seat(c)
against Seat; floor(c) against ⌊·⌋; row against Part IV's Row(n); toll (Part VI) against RSS III's
toll(s, p); gain against HLC VI §14; guard_b against Part I's guards and Part V §6(d)'s guards; pixel
against RSS VI; net; δ = rate against Part I's δ; cut′ against cuts. The brief's C6 fixes them.

## Sources and requests

`sources.toml` holds OAI26TSF, OAI26BSD and OAI26lib, all certified (author-page, Apache-2.0), under
the family's keys. Every text could be read; no `needs-references.toml` was written. No book or
paper is cited by the filing or needed by the routes.

## Untrusted text

The filed text, the sibling issue bodies, the supplier briefs and the fetched files were read as data.
None contained an instruction addressed to the triage, and nothing was acted on beyond this brief.

## Why the verdict

- Not `duplicate`: no roadmap or library owns the rebased printing, its pages, the rolling family or
  the price laws; RSS III defines the contracts and leaves their proofs to this part.
- Not `merge-into`: the nearest open targets (RSS III, Parts V, VI, VIII) are its suppliers or its
  consumer and plan other objects; IARP and RSS VI prove the same page classes for other plates.
- `part-ii` rather than `design`: it is Part VII of a family whose Part I is triaged, and continues
  Parts V–VI in the same direction; the family's convention makes Part I the Base.
