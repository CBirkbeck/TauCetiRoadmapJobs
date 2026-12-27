# FIX-RT-RestrictionToSynchronizedIntervalsPartVII~1

Repair of red-team round 1 (passes a and b). Each review had one finding. Both findings are right, and both are applied in the README. The small corrections and format notes of both reviews are applied too. Nothing is disputed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-RestrictionToSynchronizedIntervalsPartVII~1a/F01 (P2) — applied

**What the finding says, and why it holds.** The route of 0.26(c) used vx(x, x′, 1) and ColdPage (7) assuming only x ≲_G x′. Both facts need Pass(x, x′, 1) (RestrictionSpacesOfStationsPartIII §1.3(a); RestrictionSpacesOfStationsPartII §3.9 (7)). Pass needs x + ht(A) ≲ y at v(sharp) (RestrictionSpacesOfStationsPartII §1.2(b), and its Standing notation for ≲ against ≲_G). The README's Notation of z agrees. 4.24(d) applies 0.26(c) at G = SlackS_600000000 < sharp = EjS_54. There, x′ = x − 1/quoteMesh has x ≈_G x′, but Pass(x, x′, 1) fails. The statement itself is true. The library proves it with this split by order: OAI26lib RB/MM.lean, ev_view (`wlog h : x ≤ y`, OAI26lib line 67) and MM_width_le. RestrictionSpacesOfStationsPartIII §1.3(c) splits its route the same way.

**Change (route of 0.26(c)).**
- Old: "vx(x, x′, 1) acts on views … ev(s, x′)∘vx(x, x′, 1) = ev(s, x)".
- New: a pin a of v(x) lies in v(x′) (RestrictionSpacesOfStationsPartIII §1.3(c)).
  - If x ≤ x′: Pass(x, x′, 1) holds and ev(s, x′)∘vx(x, x′, 1) = ev(s, x).
  - If x′ < x: Pass(x′, x, 1) holds and ev(s, x)∘vx(x′, x, 1) = ev(s, x′).
  - In both cases the two views of a take the same value, and the same holds for y.
- The needs line of 0.26 gains RestrictionSpacesOfStationsPartII §1.2, which gives "widths x ≲ y give Pass(x, y, 1)".

**Same pattern elsewhere.** I searched the README for every vx(·, ·, 1) and ev∘vx step. The other occurrences already have Pass, or x ≤ y in a pass:
- 0.27(d), under Pass(x, x′, 1);
- 2.7(c), for widths x ≤ y;
- 4.19(b) and (e), under Pass.

The only use of 0.26(c) is 4.24(d), which needs no change now that the route covers x′ < x.

## RT-RestrictionToSynchronizedIntervalsPartVII~1b/F01 (P2) — applied

**What the finding says, and why it holds.** Layer 0 has a standing hypothesis that z is rooted in 0.27. So 0.27(g) gave "liftBill(s, p, m, m′) is a Seat" only for rooted z, where d = bigger. 2.12(a) needs a Seat of z_b, where d = basic (Conventions, "The span and the rebased plates"). Moderate at bigger does not give moderate at basic: j = ⌈loft·n⌉ has load in [loft, loft + 1/n], and 1 ≺_v(basic) loft (RestrictionSpacesOfStationsPartII §1.1(b)). The Seat of z_b is used later: in 2.12(d) for twist(m′, e) valid for z_b, and in 2.13(d)–(e).

The general claim is the library's own. In OAI26lib RB/Sky.lean, seat_liftBill is stated in `namespace Params` for any station parameters with Live s, Has p, Valid m and Valid n (OAI26lib lines 18–27). RB/Tide.lean, raise, applies it at the settings of the rebased plates (`b.paper.seat_liftBill`, OAI26lib line 29). The planned owner, RestrictionToSynchronizedIntervalsPartVI, states it in the same generality in its filed §11, before its "Rooted z" clause.

**Change.**
- **Definition of liftBill (0.27).** It is now made "for station parameters, so for the settings of any plates", citing RestrictionSpacesOfStationsPartIII §1.6(d)–(e).
- **0.27(g), first claim.** It now reads: for any station parameters, a live s, p in the menu and modes m, m′ valid for them, liftBill(s, p, m, m′) is a Seat for them, at their scale d. The other two claims stay under the standing hypotheses.
- **Route of 0.27(g), Seat part.** It now says that no plates are used. It gives the bound load(sepBill(s, p)) ≤ 2(s.t + 1/n)(diff(p)/log p + 1), from RestrictionSpacesOfStationsPartIII §1.6(d), and shows that this is moderate at d. The inputs:
  - s.t is moderate at d for live s (RestrictionSpacesOfStationsPartII §1.1(c));
  - diff(p) is moderate at u (RestrictionSpacesOfStationsPartIII §1.2(d));
  - log p ≥ 1/2 (RestrictionSpacesOfStations §1.5(b)).
- **Needs line of 0.27.** It gains RestrictionSpacesOfStations §1.5 and RestrictionSpacesOfStationsPartII §1.1. The RestrictionSpacesOfStations contract lists §1.5(b).
- **Route of 2.12(a).** It now says four things:
  - liftBill is the same for z and z_b, since z_b keeps the settings of z except roomy and sharp (RestrictionSpacesOfStationsPartIII §2.12(e));
  - it is a Seat of z_b by the first claim of 0.27(g), applied at z_b's settings;
  - the climb is the last claim of 0.27(g), applied to z;
  - m and m′ are valid for z too (RestrictionToSynchronizedIntervalsPartV §2.6(d)).
- **Needs and Dependencies of 2.12.** The needs line gains RestrictionSpacesOfStationsPartIII §2.12, and the Layer 2 Dependencies sentence for 2.12 gains RestrictionToSynchronizedIntervalsPartV §2.6.

**Same pattern elsewhere.** I checked every later use of a Layer 0 clause stated for rooted z:
- 2.8 and 2.9 use 0.28(e) and 0.27(f) with Seats and modes of z_b. These are also Seats and valid modes of z (Sit and Board), so they go the right way.
- 2.14(c) proves its Seat of z_b directly.
- 4.19(f) works in z.

No other use goes from z to z_b.

## Small corrections and format notes (all applied)

- **~1a/C01.** In 2.7(d), clause (2), "2.6(a), (b) and (c)" → "2.6(a) and clauses (b) and (c) above". These are the four hypotheses of RestrictionToSynchronizedIntervalsPartV §1.5(b): the dimension of V′(x), the two identities of 2.7(c), and the surjectivity of 2.7(b).
- **~1a/N01 and ~1b/C03.** Both concern the same place in the route of 2.16(a), settled once. It now reads "1 ≺_v(u) floorWide for the scale u of the settings, RestrictionSpacesOfStations §1.7(c)", and the needs line of 2.16 gains RestrictionSpacesOfStations §1.7. The relation itself stays cited to RestrictionSpacesOfStationsPartII §1.1(b), which is on that needs line.
- **~1b/C01.**
  - The needs line of 2.13 and the Layer 2 Dependencies sentence for 2.13 gain 2.6 and 2.7. The shadow push of 0.27(d) is applied to z_b and needs its ColdPage, SectionPage and TrayPage. OAI26lib RB/Emits.lean, muted, calls `b.paper.shadow_push` (OAI26lib line 47).
  - The Dependencies paragraph adds "the Check of 2.12 uses 2.11".
  - No cycle: 2.6 and 2.7 come before 2.13 and do not use it.
- **~1b/C02.** The design of VerticalFluxReduction §2.3 does not list inr, so 4.20(e) now spells inr as the pairing ⟨0, id⟩ of two spelled maps. The contract now reads "pairings (hence inr = ⟨0, id⟩)" and no longer lists inr as a closure property of its own.
- **~1b/N01.** In 4.19(f), the leakage under ey₂(s, q, y) is now cited to HyperfiniteLengthCategoriesPartIII §3.14(b), the form for subobjects and maps. The Layer 4 Dependencies sentence for 4.19 gains HyperfiniteLengthCategoriesPartIII §3.14.

## Checks

- **`lake env lean packages/RestrictionToSynchronizedIntervalsPartVII/Suggested.lean`**, run from the content checkout: exit 0, no output. The file is unchanged and declares nothing, so there was no `#check @name` comparison to make and no elaborated type to compare.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 173 roadmaps, 1011 edges, 0 problem(s)`. There was no UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections`):
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)`
  - `sections: 0 finding(s) against d42a74f04bcc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
  - The baseline before the edits was also 0 findings.
- No gate failures were listed for this round.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.26 | RestrictionSpacesOfStationsPartII §1.2 | yes (head of its open pull request) | yes: (c) "widths x ≲ y give Pass(x, y, 1)" | used in both cases of the route of (c) |
| 0.26 | RestrictionSpacesOfStationsPartIII §1.3 | yes | yes: (a) vx is the descent of track(A) under Pass; (c) x ≲_G y gives v(x) ≤ v(y) | already on the needs line |
| 0.27 | RestrictionSpacesOfStations §1.5 | yes | yes: (b) 1/2 ≤ log p for internal primes | new on the needs line |
| 0.27 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes: (c) for live s, s.t is moderate at d | new on the needs line |
| 0.27 | RestrictionSpacesOfStationsPartIII §1.6 | yes | yes: (d) bound on fare(p, sepBill(s, p)); (e) load(gapBill) moderate at d for station parameters | (d) and (e) are stated for station parameters |
| 0.27 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes: (d) every diff(p) is moderate at u | already on the needs line |
| 2.12 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes: (e) the rebased sheets keep the settings of z except roomy = false and sharp = EjS_54 | new on the needs line |
| 2.12 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes | yes: (d) the conditions of z_b imply the guards, which imply those of z (Board ⇒ valid for z) | listed in the Layer 2 Dependencies |
| 2.16 | RestrictionSpacesOfStations §1.7 | yes | yes: (c) the scale u of the settings | new on the needs line |
| 4.19 | HyperfiniteLengthCategoriesPartIII §3.14 | yes (board design) | yes: (b) D(f(U), f(V)) ≤ D(U, V) and D(f⁻¹U, f⁻¹V) ≤ D(U, V) | listed in the Layer 4 Dependencies |
| 4.20 | VerticalFluxReduction §2.3 | yes (board design) | yes: id, 0 and pairings of spelled maps | inr = ⟨0, id⟩ |

## Adversarial pass (changed statements and routes)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.26(c), route | (i) x = x′; (ii) x < x′; (iii) the instance of 4.24(d): G = SlackS_600000000, sharp = EjS_54, x′ = x − 1/quoteMesh; (iv) G = sharp; (v) A = 0 against 0.26(b) | (i) Pass(x, x, 1), as x + ht 1 = x. (ii) Pass(x, x′, 1). (iii) x − x′ = 1/Slack_590000000 is not tiny at v(EjS_54), so Pass(x, x′, 1) fails; but x′ + 0 ≤ x, so Pass(x′, x, 1) holds and ev(s, x)(view_x a) = ev(s, x′)(view_x′ a). (iv) ≲_G is ≲, and both cases are passes. (v) The left side is v(x) × kerzone(y); the right side is v(x′) × kerzone(y′), with v(x) ≤ v(x′) by RestrictionSpacesOfStationsPartIII §1.3(c) and kerzone(y) ≤ kerzone(y′) by the agreement of the two views | the statement holds and the new route covers (iii) | route split by order; needs gains RestrictionSpacesOfStationsPartII §1.2 |
| liftBill for station parameters | rooted z; z_b | It is defined from ord(s) = ⌈n·s.t⌉, diff(p), toll(s, p) and the fares of the shifts. z_b keeps n, the field, the menu and the lanes, and changes only roomy and sharp (RestrictionSpacesOfStationsPartIII §2.12(e)). So the value is the same at z and z_b, matching `b.paper.seat_liftBill` and `z.climb` sharing one witness in raise | same object | definition sentence only |
| 0.27(g), Seat for any station parameters | (i) roomy false, d = basic; (ii) the toll Check of RestrictionSpacesOfStationsPartIII §1.6: n = 10, s.t = 1/4, p = 2 in ℚ(i); (iii) negative control: a slot with s.t not moderate at d | (i) load(sepBill) ≤ 2(slotCap + 1)(2·rd + 1), with slotCap the value of a scale below basic and rd moderate at u < basic, so it is moderate at basic; load(gapBill) is moderate at basic by §1.6(e). (ii) sepBill = 2·3·1 = 6 and load(6) = 6/10 = 0.6 ≤ 2(0.25 + 0.1)(1 + 1) = 1.4. (iii) load(sepBill) ≥ 2·ord(s)/n ≥ 2·s.t is not moderate, so this is not a Seat; liveness is needed | true | statement generalised to station parameters |
| wrong variant: a Seat of z is a Seat of z_b | j = ⌈loft·n⌉ | load(j) ∈ [loft, loft + 1/n]; it is moderate at bigger and not at basic (1 ≺_v(basic) loft) | false, which is why (g) states the Seat at each set of parameters | none (it is the reason for the change) |
| 2.12(a), route | (i) generic span; (ii) L = U, a = 0 | (i) e is a Seat of z_b; m, m′ valid for z_b give Board, hence valid for z; the climb gives Sky(s, p, vertical(p, powMat(p, e))·A) in z. (ii) The same e exists, and every clause of z_b has both sides 0 | holds | route rewritten; needs gains RestrictionSpacesOfStationsPartIII §2.12 |
| 2.7(d)(2), wording | hypotheses of RestrictionToSynchronizedIntervalsPartV §1.5(b) | four hypotheses, matched to 2.6(a) (widths of z_b are slim by 2.6(b) (2)), 2.7(c) twice, and 2.7(b) | correct | wording only |
| 2.16(a), floorWide ≥ 2 | v(u) ≥ 2 | 1 ≺_v(u) floorWide gives floorWide > v(u)^1 ≥ 2, so 2·floorWide ≤ floorWide² | holds | locator for u |
| 2.13, needs | is there a cycle? | 2.6 uses 1.2 and 1.5; 2.7 uses 1.2, 1.5 and 2.6; neither uses 2.13 | no cycle | needs and Dependencies |
| 4.20(e), inr | y ↦ ⟨0, id⟩(y) | (0(y), id(y)) = (0, y) = inr(y); 0, id and pairings are spelled (VerticalFluxReduction §2.3) | holds | spelling stated |
| 4.19(f), leakage | f = ey₂(s, q, y) on subobjects | HyperfiniteLengthCategoriesPartIII §3.14(b) gives D(f(U), f(V)) ≤ D(U, V) for maps of objects; §2.8 is the form for zones and arrows | the cited form is now the one used | locator |

## Maintainer notes

- **No Lean names and no ids changed.** No section, clause or Check was renumbered or deleted.
- **The first claim of 0.27(g) is now more general:** it holds for any station parameters. This 0.27 belongs in RestrictionToSynchronizedIntervalsPartVI, Layer 1, and the filed §11 of that part already states liftBill and its Seat in this generality. So the port of 0.27 into Part VI now matches the owner's form. The plan entry `rtsi6-rows-flights-sky` is unchanged.
- **Citing 0.26(c) and 0.27(g).** Consumers of 0.26(c) (4.24(d) here) are unaffected: the statement is unchanged. Consumers of 0.27(g) are not weakened: its last two claims are unchanged.
- **Ownership against open pull requests** was checked for what changed, using the sibling checkouts of RestrictionSpacesOfStations Parts I–III and the board's RestrictionToSynchronizedIntervalsPartVI filed text. No new construction was introduced.

## Filed text

| Filed section | Here | Result |
| --- | --- | --- |
| §7 | 2.7 | same: statement unchanged; the route of (d)(2) is reworded (~1a/C01) |
| §12 | 2.12 | same: statement unchanged. The filed route of (a), "e = liftBill(s, p, m, n), a Seat, and the climb rule (Part VI §§10–11)", now says at which parameters each claim of 0.27(g) is applied (~1b/F01) |
| §13 | 2.13 | same: statement unchanged; the needs line gains 2.6 and 2.7 (~1b/C01) |
| §16 | 2.16 | same: statement unchanged; the route of (a) adds a locator for u (~1a/N01, ~1b/C03) |
| §19 | 4.19 | same: statement unchanged; one locator in the route of (f) (~1b/N01) |
| §20 | 4.20 | same: statement unchanged; the route of (e) spells inr (~1b/C02) |

0.26 and 0.27 are not filed sections of this roadmap. They are the Layer 0 sections that the accepted plan writes for RestrictionToSynchronizedIntervalsPartIV and RestrictionToSynchronizedIntervalsPartVI. Their changes are listed above.

## Beyond the filed text

- The case split in the route of 0.26(c).
- The general form of the first claim of 0.27(g), with the explicit load bound for sepBill in its route.
- The new needs-line entries: RestrictionSpacesOfStationsPartII §1.2 at 0.26; RestrictionSpacesOfStations §1.5 and RestrictionSpacesOfStationsPartII §1.1 at 0.27; RestrictionSpacesOfStationsPartIII §2.12 at 2.12; 2.6 and 2.7 at 2.13; RestrictionSpacesOfStations §1.7 at 2.16.
- The additions to the Dependencies paragraphs of Layers 2 and 4, and to the RestrictionSpacesOfStations and VerticalFluxReduction contracts.

## Doubts about the filed text

None new.
