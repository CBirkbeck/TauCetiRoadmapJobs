# PORT-RestrictionToSynchronizedIntervalsPartVII

- Branch: `roadmap/restriction-to-synchronized-intervals-part-vii`, from main at `0ae3147`.
- Head commit: `5e421fde3`, "RestrictionToSynchronizedIntervalsPartVII: roadmap (README, Suggested.lean, metadata)". It adds `TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVII/{README.md,Suggested.lean,metadata.toml}` and changes nothing outside that folder.
- Build: `lake build TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartVII.Suggested` printed `Build completed successfully (1264 jobs).`, with **0 warnings**. The file declares nothing, so there is no `sorry` warning either.
- Gate: `gate RestrictionToSynchronizedIntervalsPartVII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

This pull request adds RestrictionToSynchronizedIntervalsPartVII, a supplier roadmap. Its end goal is three arithmetic results that the source collection's formal proofs reach from named inputs:

- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

The first two go through the arrangement theorem and the closing statement that RestrictionToSynchronizedIntervalsPartVIII proves. Part VIII takes from this part the rolling family with its soundness and sound scan, the mesh law, the gain law and the upgrade.

For rooted station plates and a span of two synchronised cuts, this part proves the contracts of rebasing that RestrictionSpacesOfStationsPartIII states:

- The rebased plates on the interval between the two cuts carry a printing of twenty induced maps, built by descent along traces.
- Those plates satisfy the nine pages, 98 clauses in all, and totality, with |cost′(s, p, m)| ≤ a·B².
- Grid actions, boundedness and good cuts descend to the interval.
- The spreads of three complementary spans add up to at most the rank on the whole.
- The price estimates hold: the guard zone, height rules along spelled maps, nets of quotes and the mesh law, the gain law, the mesh sale of a span that mints a quote sheet, and the upgrade from a mesh sale to the price page.
- Layer 5 assembles the rolling family and proves that it is sound and passes the sound scan.

What it builds on:

- RestrictionToSynchronizedIntervalsPartV: traces, the descent of maps and the bindings of a synchronised cut.
- RestrictionToSynchronizedIntervalsPartVI: the stability of those bindings under the operations of the printing, and their lengths.
- RestrictionToSynchronizedIntervalsPartIV: graph masks and peers, used in the upgrade.
- RestrictionToSynchronizedIntervalsPartII: rays, fluency and the sound scan.

None of the headline theorems is statable against the pinned Mathlib and Tau Ceti, because length categories at a scale, plates and traces are not there yet. So `Suggested.lean` states nothing, and its docstring names each headline and the carriers it lacks.

## Dependencies that are still pull requests

These are open roadmap pull requests:

- RestrictionSpacesOfStations
- RestrictionSpacesOfStationsPartII
- RestrictionSpacesOfStationsPartIII
- RestrictionToSynchronizedIntervalsPartIV
- RestrictionToSynchronizedIntervalsPartV

The section check read each of them at the head of its pull request.

The following suppliers are neither on main nor in an open pull request. All of them come before this roadmap in the merge order and exist on the board:

- HyperfiniteLengthCategories, and its Parts II, III and VI: accepted designs.
- VerticalFluxReduction: accepted design.
- RestrictionToSynchronizedIntervalsPartII: accepted design; its package review also accepted it.
- RestrictionToSynchronizedIntervalsPartVI: accepted package.

Following the convention of this family, their *Needs:* lines name them without ids, and each layer's Dependencies paragraph lists their sections with the section sign.

PressureLawsAndTaggedPacketsPartIII and RestrictionToSynchronizedIntervalsPartIII are no longer suppliers. Only the route of the former 0.27(g) cited them, and that route now belongs to RestrictionToSynchronizedIntervalsPartVI.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already declared nothing, and the port keeps it that way. I checked the rule again: each headline needs length categories at a scale, plates, traces and synchronised cuts, and neither pinned library has them. In the pinned Tau Ceti, `grep` for "hyperfinite" and "LengthCategor" finds only an unrelated docstring about hyperfinite von Neumann factors (`TauCeti/RingTheory/TraceFunctional/CommutingSquare.lean`).

The docstring now also names, for each headline, the carriers it lacks from RestrictionToSynchronizedIntervalsPartVI, PartIV and PartII. The import (`public import Mathlib.Order.ModularLattice`) and the `module` header are unchanged.

There is no declaration, so there was nothing to compare in a `#check @name` scratch file: no elaborated signature exists. The library near-match file lists none for the same reason.

## Supplier replacements and duplication removals

### Layer 0 is replaced by citations of its owners

The package wrote four sections, 0.26–0.29, in place of statements owned by other parts of the family. The plan's `gaps` entries allowed this only "if that part has not entered the merge order before this roadmap". When the package was written, Parts II, IV and VI were not in the merge order. They are now, ahead of this roadmap (lines 656, 659 and 661 of `merge-order/ORDER.txt`, against 662 for this roadmap), and each states the content:

| Removed section | Owner that states it | Status of the owner |
| --- | --- | --- |
| 0.26 Graph masks and peers | RestrictionToSynchronizedIntervalsPartIV §§3.7 (graph masks) and 3.8 (peers) | open pull request; read at its head |
| 0.27 Rows, shadows, winding, flights and the sky | RestrictionToSynchronizedIntervalsPartVI §§1.1 (relation maps rel, rel₂ and the row identities), 1.2 (shadow₂ and its push), 1.3 (wind₂ and the air of vertical families), 1.6(c) (ver₂ keeps K₂), 1.10(d) (flight calculus), 1.11 (liftBill, the sky, local covariance) | accepted package |
| 0.28 Saturation, spreads, joints, lens bindings, power costs and the wind gap | RestrictionToSynchronizedIntervalsPartVI §§2.12(b), 2.13(b), 2.14(c)–(d), 2.15 (Definition, (a), (e)), 2.16(b) and (d), 2.17(b) | accepted package |
| 0.29 Rays, fluency and the sound scan | RestrictionToSynchronizedIntervalsPartII §4.12(a)–(b) | accepted design and package |

The filed text asks for this. Its "Owned elsewhere" paragraph names Part II §12, Part IV §§7–8 and Part VI §§1–2, 11, 13 and 15–16 as owners. Its §§1, 3, 5, 18, 19, 23, 24 and 25 cite those sections. The principles say the same: what another roadmap plans is imported, not planned again.

I compared each owner section with the clause of Layer 0 it replaces:

- **0.26 against Part IV.** 0.26(a)–(e) is the same as RestrictionToSynchronizedIntervalsPartIV §3.7(a), (b), (d) and §3.8(b), (c), with the same hypotheses: plates plain or not, the pages, a live slot.
- **0.27 and 0.28 against Part VI.** Part VI states these for every air with the air page, so the "every air" form of 0.27 is preserved.
- **0.29 against Part II.** It is RestrictionToSynchronizedIntervalsPartII §4.12 word for word in content.

One clause of Layer 0 was more general than its owner. The first sentence of 0.27(g) says that liftBill is a Seat "for any station parameters". RestrictionToSynchronizedIntervalsPartVI §1.11 states that only for rooted z, while 2.12(a) uses it at the settings of z_b. The three-line argument (formerly the route of 0.27(g)) is now written into the route of 2.12(a), citing the facts it uses from the three RestrictionSpacesOfStations roadmaps:

- RestrictionSpacesOfStationsPartIII §1.6(d)–(e) and §1.2(d);
- RestrictionSpacesOfStationsPartII §§1.1(c), 1.2 and 1.6(b);
- RestrictionSpacesOfStations §§1.5(b) and 1.7(c).

I read each of these at the heads of their pull requests (§1.6(e): "For s live, p in the menu and m, m′ valid, load(gapBill(s, p, m, m′)) is moderate at d", for station parameters). The 2.12 needs line gained these ids.

Names. The README keeps the filed names row, row₂, shadow and spread_b. The Conventions say that RestrictionToSynchronizedIntervalsPartVI writes them rel, rel₂, shadow₂ and spr_b. Peer(s, t) and SoundScan(r) are defined as notation for the predicates of RestrictionToSynchronizedIntervalsPartIV §3.8(b) and RestrictionToSynchronizedIntervalsPartII §4.12(b). The toll is no longer used and its row in the table of homonyms is gone. Scope and ownership records the deferral (the only place that does).

### Every re-pointed citation

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionToSynchronizedIntervalsPartVI §2.15 | yes (package) | yes: its Definition, glaze legal and monotone in U under Pairing | used only where Pairs holds |
| 1.3 | RestrictionToSynchronizedIntervalsPartVI §1.11(d) | yes | yes: Sync(z, U), valid m, m′ and Flies give fly(K_m(U)) ≤ K_m′(U) | Shines gives Pairing, so s is live and p in the menu |
| 1.5 | RestrictionToSynchronizedIntervalsPartVI §§1.6(c), 1.11(d), 2.15(e) | yes | yes: ver₂ keeps K₂ for OK A; covariance of fly; hi(K_t(U)) = glaze | guards Board(m) imply validity for z |
| 2.8 | RestrictionToSynchronizedIntervalsPartVI §§1.10(d), 2.12(b), 2.16(b) | yes | yes: Sub(twist(m, e), m); saturation for c < β; Im_(B/2) ≤ range changeY under Sub | |
| 2.9 | RestrictionToSynchronizedIntervalsPartVI §§1.10(d), 2.16(d) | yes | yes: range powY = range changeY; power cost for valid m and Seat e | a Seat of z_b is a Seat of z |
| 2.10 | RestrictionToSynchronizedIntervalsPartVI §§2.12(b), 2.16(b) | yes | yes | |
| 2.12 | RestrictionToSynchronizedIntervalsPartVI §§1.10(d), 1.11 | yes | yes: liftBill, Sky, the climb (a), verY maps K_m onto K_twist (c); the Seat at z_b's settings is argued in the route | see above |
| 2.13 | RestrictionToSynchronizedIntervalsPartVI §§1.1(c)–(d), 1.2, 1.10(d), 1.11 | yes | yes: row and row₂ identities for wide x, y and CheapB (with FliesB); the shadow push for passes and CheapB | |
| 2.14 | RestrictionToSynchronizedIntervalsPartVI §§2.14(d), 2.15(a), 2.15(e) | yes | yes: joint image; restriction identity for s′ ≤ s with Pairing (a slot w ≤ s with the band of s satisfies Pairing(w, t, p, k)); hi and dim glaze | |
| 2.15 | RestrictionToSynchronizedIntervalsPartVI §2.14(c) | yes | yes: Slim x and SliceOK (an arc of RestrictionToSynchronizedIntervalsPartV §2.6) | |
| 3.18 | RestrictionToSynchronizedIntervalsPartII §4.12(a); RestrictionToSynchronizedIntervalsPartVI §2.13(b) | yes | yes: fluency for plates plain or not (so for z_b); spr_b | |
| 4.19 | RestrictionToSynchronizedIntervalsPartVI §§1.3, 2.17(b) | yes | yes: wind gap for a span, live s, p in the menu and a Seat e | e = step(q, y − μ_s) |
| 4.23 | RestrictionToSynchronizedIntervalsPartVI §1.1(b)–(c) | yes | yes: (b) holds for plates plain or not and widths, so for z_b in (f); (c) for a width, a wide width and CheapB | |
| 4.24 | RestrictionToSynchronizedIntervalsPartIV §§3.7(b), 3.7(d), 3.8(b), 3.8(c) | yes (open pull request head) | yes: Pages, live slot, widths, CheapB | |
| 5.25 | RestrictionToSynchronizedIntervalsPartII §4.12(b) | yes | yes: the same scan | |

`checkids` (a scratch script) compared every id cited from the seven board-only suppliers with their headings in the board texts. Nothing is missing: HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 4.12, 5.14; HyperfiniteLengthCategoriesPartIII §§2.4–2.8, 3.9–3.14, 4.15–4.17; HyperfiniteLengthCategoriesPartVI §4.14; VerticalFluxReduction §2.3; RestrictionToSynchronizedIntervalsPartII §4.12; and RestrictionToSynchronizedIntervalsPartVI §§1.1, 1.2, 1.3, 1.6, 1.10, 1.11 and 2.12–2.17.

### Part V and Part IV ids are now on the needs lines

RestrictionToSynchronizedIntervalsPartV is now an open pull request. Its section ids moved from the Dependencies paragraphs onto the *Needs:* lines with the section sign. The new RestrictionToSynchronizedIntervalsPartIV citation of 4.24 is written there the same way. The section check now reads both at the heads of their pull requests and finds every id. The Conventions sentence on the citation form was updated to match.

### Other removals and the duplication sweep

- **Removed because only Layer 0 used them:**
  - from the supplier contracts: Mathlib `Real.log_le_sub_one_of_pos`, HyperfiniteLengthCategoriesPartII §4.13, RestrictionSpacesOfStations §1.4 and §5.18, RestrictionToSynchronizedIntervalsPartV §2.6(a) and §2.10(a)–(b), and the subsections for PressureLawsAndTaggedPacketsPartIII and RestrictionToSynchronizedIntervalsPartIII;
  - the Downstream consumers bullet that named RestrictionToSynchronizedIntervalsPartVI, which is now a supplier and not a consumer.
- **Contracts added** for RestrictionToSynchronizedIntervalsPartII, PartIV and PartVI.
- **Duplication sweep, after the edits.** I ran `roadmaps grep` over main and the open heads for the objects this roadmap owns: rebased plates and printing, rolling families, mesh sale, gain law, mesh law, sound scan, upgrade, guard zone, helms, sector quotients and nets of quotes. The only relevant hits are:
  - RestrictionSpacesOfStationsPartIII, which says "The gain law, the mesh law and the upgrade are propositions here, not theorems of this roadmap" (it states the contracts and this roadmap proves them);
  - RestrictionToSynchronizedIntervalsPartV, whose consumer note names this part.

  The other hits are homonyms ("upgrade", "helm" in Helmholtz, "tablet" inside "stable"). Nothing has two owners.
- **Ownership against open pull requests** was checked with `roadmaps grep` on the heads of the 176 listed open roadmap pull requests and on main. `Suggested.lean` declares nothing, so no declaration takes another roadmap's name.

## Unresolved

- **The package's `additions.json` and `design/plan.json` still list the four gap entries as sections 0.26–0.29 of this roadmap.** The port removed those sections because their statements are now stated by their owners, step 1 of "Writing an addition". The brief does not let the port edit package files. The worker may want to drop those entries, and the `gap:` prerequisites that name them, from the plan. The gate (`gaps=0`) and the section check do not object.
- **Seven suppliers are only on the board:** HyperfiniteLengthCategories and its Parts II, III and VI, VerticalFluxReduction, RestrictionToSynchronizedIntervalsPartII and RestrictionToSynchronizedIntervalsPartVI. `roadmaps resolve` lists their citations as "found nowhere", but all exist on the board (above). When they reach main or open pull requests, their ids can move onto the *Needs:* lines, and the Conventions sentence on the citation form can then be shortened.
- **Two of these come just before this roadmap in the merge order.** RestrictionToSynchronizedIntervalsPartVI is the merge-order line right before this one, and RestrictionToSynchronizedIntervalsPartII is a few lines earlier. Both must merge first.

## Checks of the direction and the sections

Dependency check (`gate --depcheck … --movable`):

```
depcheck: 176 roadmaps, 1056 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

Section check (`gate --sections … --base origin/main`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionToSynchronizedIntervalsPartV (#9491 at 24c3386); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionToSynchronizedIntervalsPartIV (#9534 at 2c081b8)
sections: 0 finding(s) against 0ae314757956 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`signs`: 0 problem(s).

`roadmaps overlaps` (scratch): no open pull request changes this roadmap, no cited id is dropped, and there is no second copy.

## Library declarations checked at the pins

All exist at the pinned Mathlib and Tau Ceti:

- Mathlib:
  - `Nat.floor_le` (Mathlib/Algebra/Order/Floor/Semiring.lean line 47);
  - `Int.natCast_floor_eq_floor` and `Int.abs_sub_lt_one_of_floor_eq_floor` (Mathlib/Algebra/Order/Floor/Ring.lean lines 950 and 244, in `namespace Int`);
  - `Real.log_two_gt_d9` (Mathlib/Analysis/Complex/ExponentialBounds.lean line 86);
  - `Submodule.mapQ`, `Submodule.ker_mapQ` and `Submodule.range_mapQ` (Mathlib/LinearAlgebra/Quotient/Basic.lean lines 170, 226 and 239);
  - `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean line 173);
  - `Module.length_eq_add_of_exact` (Mathlib/RingTheory/Length.lean).
- Lean core: `Nat.mod_eq_of_lt` (Init/Data/Nat/Div/Basic.lean line 186).
- Tau Ceti:
  - `TauCeti.SubquotientPresentation` (structure at line 118), with `MapsTo` and `mapInduced` documented in its file;
  - `CategoryTheory.length_eq_add_of_shortExact` (TauCeti/CategoryTheory/Abelian/Length.lean line 75).

All of these are comparisons or inputs to routes for numbers only. None is restated.

## Adversarial pass

The port changed no statement of Layers 1–5. It changed where their routes get their inputs. The table covers the re-pointed inputs, where the question is whether the cited statement covers the use, and the statements whose values can be computed, recomputed here with exact rationals.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.12(a), Seat of liftBill at z_b's settings | z_b keeps all settings but roomy and sharp, so d = basic; RestrictionToSynchronizedIntervalsPartVI §1.11 is stated for rooted z (d = bigger) | load(sepBill) ≤ 2(s.t + 1/n)(diff(p)/log p + 1): with s.t moderate at basic, diff(p) ≤ rd moderate at u < basic, log p ≥ 1/2 and n ≥ 1, the bound is ≤ 2(s.t + 1)(2·rd + 1), moderate at basic; load(gapBill) moderate at basic by RestrictionSpacesOfStationsPartIII §1.6(e) for valid modes of z_b | Part VI's statement does not cover z_b; the route now proves it | route of 2.12(a) |
| 1.5(a), fly′ inclusions | condition Board(m), Board(m′), Flies; Part VI §1.11(d) needs m, m′ valid for z | Board(m) ⇒ |load(shift m)| ≤ ledge ⇒ m valid for z (guards, RestrictionToSynchronizedIntervalsPartV §2.6(d)) | covered | citation |
| 4.23(f), zone of ker row′ for z_b (not plain) | RestrictionToSynchronizedIntervalsPartVI §1.1(b) is for plates plain or not with widths; c.x, c.y wide for z_b | widths of z_b are slim, so widths of z_b | covered | citation |
| Conventions: zone of ker row | x, y arbitrary versus widths | Layer 0 stated it with no width hypothesis; Part VI §1.1(b) asks for widths; every use (2.13(b), 4.23(f)) has wide widths | covered | "for widths x and y" added |
| 2.14(b), restriction identity | w ≤ s with the band of s, Pairing(s, t, p, k); Part VI §2.15(a) asks Pairing(w, t, p, k) | w.a = s.a and w.b = s.b, so t.a = p^k·w.a and t.b = p^k·w.b; w is live as w ≤ s | covered | citation |
| 2.15(d)(6), arc images | arcs of p versus SliceOK(p, a, b) | RestrictionToSynchronizedIntervalsPartV §2.6: "SliceOK(p, a, b) holds if 0 < a ≤ b ≤ a·num p, and then (a, b) is an arc of p" | same notion | citation |
| 4.24(c)–(d), peers | bands (1, 2) and (1 + ε, 2), thickness 1; bands (1, 1 + ε) and (1 + 2ε, 1 + 3ε) | μ: log 2 against log 2 − log(1 + ε), gap ≤ ε; second pair: max a = 1 + 2ε > 1 + ε = min b, no common lower slot, μ = log(1 + ε) tiny | Part IV §3.8(b) has the same lower bound 1 ≼ μ_s and the same Checks | citation |
| 2.16(c) | (a, μ, B, T) = (1, 1, 1, 0); (1, 1, 2, 0); (1, 1, 2, 4); (2, 1/2, 1, 2); (0, 1, 2, 0); (1, 1/2, 1, 0); (1, 1/2, 1, 1) | lhs/rhs: 3/2 > 1 (2μ = 2 > B, excluded); 3 ≤ 4; 1 ≤ 4; 1/2 ≤ 2; 0 ≤ 0; 3/4 ≤ 1; 1/4 ≤ 1 | holds when 2μ ≤ B; the hypothesis is needed | none |
| 4.21(f) | (N, M, x, y) = (2, 5, 0.3, 0.45); (2, 5, 1.2, 1.49); (2, 4, 0, 2); (3, 10, 2.9, 2.95) | floors mod M: 0, 0 with \|x − y\| = 0.15 < 0.5; 2, 2 with 0.29 < 0.5; 0, 0 with 2 > 0.5 (M = N², excluded); 8, 8 with 0.05 < 1/3 | holds for M > N², fails at M = N² | none |
| 4.21(g) | N = 2, 63, 64, 100 | 6250 > 2048; 1 972 343 392 351 400 000 ≤ 62 050 608 388 552 823 487; 2 308 659 133 705 920 514 ≤ 73 786 976 294 838 206 464; 2.001·10²⁰ ≤ 10²² | holds from 64 on (also at 63; not sharp), fails at 2 | none |
| 4.21(h), 4.21(d) | (t, ν, ℓ) = (1, 0.5, log 2); (3, 0.7, 10⁻⁶); (3, 0.7, 0.1); (0, 1, 0.3) | 0.3466 ≤ 1.0597; 2.1·10⁻⁶ ≤ 60.94; 0.21 ≤ 12.58; 0 ≤ 0 | holds; the client slot (1, 2) gives μν = 0.3466 ≤ 2·self = 1.0597 | none |
| 4.24(e) | N = 100, x = 1, u = 1.01, α + γ = 1/2, y = 1.51, v = 1.58, ε = 1/100; without the shift: x = y, u = x + 1/N, v = y − 1/N, ε = 1/N | u + α + γ + ε = 38/25 ≤ 79/50 = v; without the shift u + ε = 51/50 > 99/100 = v | holds; the shift 8/N is needed | none |
| 1.4, the factor 3/4 | B = 2, a = 1, res μ_s = 1 | dim Im_(B/2)(Y₂′) = (2B − B/2)·aμ = 3 = (3/4)·2Baμ, so cost′(canon) = 0; with 1/2 the value is 1 = (B/2)·aμ | 3/4 normalises | none |
| 3.18(c), amounts | mass L = 2/7, mass U = 5/7, unit 1; L = U | 2/7 + 3/7 + 2/7 = 1; at L = U, a = 0 | telescopes | none |
| 2.9(b), sign of the calibration | Seat e ≥ 0 at canon | cost′(twist(canon, e)) = −a·res(fare(p, e)·ν_s) ≤ 0; the opposite sign gives a range of dimension B·aμ + a·res(fare·ν) > dim Y′ | sign fixed | none |

The other statements and Checks of Layers 1–5 are unchanged from the accepted package. I read them all again for this port, and nothing I recomputed contradicts a theorem of the same roadmap.

## Upstream read

I read the whole README as an upstream reviewer would. The fixes, besides the Layer 0 replacement above:

1. **Zone of ker row.** The Conventions now say that the zone of the kernel of row is MM for widths x and y. Without that hypothesis it is not what the owner states, and every use has widths.
2. **Homonyms.** The table entry for row no longer points to "Row(n), a row of the slot mesh of RestrictionToSynchronizedIntervalsPartIV": Part IV's text has no such object, only a library name in a locator. The toll entry is gone with the toll.
3. **Summary.** The neighbours paragraph names five roadmaps: RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, RestrictionToSynchronizedIntervalsPartV, RestrictionToSynchronizedIntervalsPartVI and RestrictionToSynchronizedIntervalsPartVIII. Its sentence about Layer 0 is gone.
4. **Notation of z.** n now enters 3.17 and the Seat argument of 2.12, no longer the winding maps of Layer 0.

No filed statement changed.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Statement: Scope | Summary, How to read the build, Scope and ownership | reworded |
| Statement: Pages of the rebased trial | Layer 2 introduction, 2.6–2.15, Scope and ownership | reworded |
| Statement: No deep term occurs | Conventions, Standing hypotheses | reworded |
| Statement: Statuses and Classification | Conventions, Statuses and Classification | same; README ids |
| Statement: Owned elsewhere | Conventions, Scope and ownership, Exact supplier contracts | cited: RestrictionToSynchronizedIntervalsPartII §4.12 (Part II §12), RestrictionToSynchronizedIntervalsPartIV §§3.7–3.8 (Part IV §§7–8), RestrictionToSynchronizedIntervalsPartV Layers 1–2 (Part V), and RestrictionToSynchronizedIntervalsPartVI §§1.1, 1.2, 1.11, 2.13, 2.15 and 2.16 (Part VI §§1–2, 11, 13, 15–16), with the HyperfiniteLengthCategories parts, RestrictionSpacesOfStations parts and VerticalFluxReduction §2.3. The citations of Parts II, IV and VI, which the package carried as own sections 0.26–0.29, are now carried as filed. The filed "row₂ through the chosen air" is carried for every air with the air page, as Part VI states it; the chosen air is an instance |
| Statement: Notation | Conventions | reworded; homonyms renamed; n added |
| §1 | 1.1 | same; its citation of Part VI §15 is now RestrictionToSynchronizedIntervalsPartVI §2.15 |
| §2 | 1.2 | same |
| §3 | 1.3 | same; Part VI §11(d) is now RestrictionToSynchronizedIntervalsPartVI §1.11(d) |
| §4 | 1.4 | same |
| §5 | 1.5 | same; Part VI §§6, 11, 15(e) are now RestrictionToSynchronizedIntervalsPartVI §§1.6(c), 1.11(d), 2.15(e) |
| §6–§11 | 2.6–2.11 | same; 2.8–2.10 cite RestrictionToSynchronizedIntervalsPartVI §§1.10(d), 2.12(b), 2.16(b) and (d) for the inputs Layer 0 held |
| §12 | 2.12 | reworded as in the package (the air a parameter ω); route of (a) re-pointed as above |
| §13 | 2.13 | reworded as in the package; row, row₂ and shadow are the relation maps and the shadow₂ of RestrictionToSynchronizedIntervalsPartVI §§1.1–1.2 |
| §14, §15 | 2.14, 2.15 | same; joint, lens and arc inputs cited from RestrictionToSynchronizedIntervalsPartVI §§2.14–2.15 |
| §16 | 2.16(a)–(b) | same; 2.16(c) beside it |
| §17 | 3.17 | same |
| §18 | 3.18 | same; Part VI §13(b) is now RestrictionToSynchronizedIntervalsPartVI §2.13(b), and fluency is RestrictionToSynchronizedIntervalsPartII §4.12(a) |
| §19 | 4.19 | same; Part VI §17(b) is now RestrictionToSynchronizedIntervalsPartVI §2.17(b) |
| §20 | 4.20(a)–(e) | same; 4.20(f) beside it |
| §21 | 4.21(a)–(e) | (a) cited: RestrictionSpacesOfStationsPartIII §2.9, its Check that clients exist (as in the package, same content); (b)–(e) same; (f)–(h) beside it |
| §22 | 4.22 | same |
| §23 | 4.23 | same; Part VI §1 is now RestrictionToSynchronizedIntervalsPartVI §1.1(b)–(c) |
| §24 | 4.24(a)–(d) | same; Part IV §§7–8 are now RestrictionToSynchronizedIntervalsPartIV §§3.7–3.8; 4.24(e) beside it |
| §25 | 5.25 | same; Part II §12 is now RestrictionToSynchronizedIntervalsPartII §4.12(b) |
| The manuscripts paragraph, first comparison | What the manuscripts state, item 1 | corrected: F03. Filed: "the module hypotheses give the one-sided hypotheses on the interval between a natural pair of cuts". Now: "derive from the module hypotheses, when the primes of the menu are uniformly moderate, the one-sided hypotheses …" |
| The manuscripts, other comparisons | What the manuscripts state, items 2–6 | moved; reworded, printed pages |
| Why it matters (end goal) | Summary, first paragraph; draft pull request body | reworded |
| Known sources | References | reworded |

## Beyond the filed text

- The route of 2.12(a) now proves the Seat at the settings of z_b. Part VI's statement is only for rooted z. The argument is the package's former 0.27(g) route.
- The Conventions definitions of row, row₂, shadow, spread_b, Peer and SoundScan as the owners' objects, under the filed names.
- The supplier contracts for RestrictionToSynchronizedIntervalsPartII, PartIV and PartVI.
- Kept from the package: the general clauses 2.16(c), 4.20(f), 4.21(f)–(h) and 4.24(e), every Check, the Examples and Dependencies, and the convention tables.

## Doubts about the filed text

None new. The filed statuses (T1/T2, proved in the collection's Lean development) stay as filed. This port opened no new file of that development.

## Suspicious text

None found in the package, the reports, the filed text or the supplier texts read.


Pull request: #9545 (roadmap/restriction-to-synchronized-intervals-part-vii at 5e421fd)
