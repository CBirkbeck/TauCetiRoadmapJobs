# FIX-RT-RestrictionToSynchronizedIntervalsPartIV~2

This repair answers red-team round 2, passes a and b. Pass a raised one finding (F01, P2) and two small corrections (C01, C02). Pass b raised no finding and three small corrections (C01–C03). r2a/F01 and r2b/C02 are the same remark, so one section settles both. I verified every item and applied all of them. Each small correction has its own section because the worker's report check needs one per item.

## RT-RestrictionToSynchronizedIntervalsPartIV~2a/F01, RT-RestrictionToSynchronizedIntervalsPartIV~2b/C02 (P2) — applied

Old → new: on the 11 needs lines and in the 5 Dependencies paragraphs that cite these two roadmaps, "RestrictionToSynchronizedIntervalsPartIII 5.16 and RestrictionToSynchronizedIntervalsPartIII 5.18" → "RestrictionToSynchronizedIntervalsPartIII §§5.16 and 5.18" (and so on), and "RestrictionToSynchronizedIntervals 4.12" → "RestrictionToSynchronizedIntervals §4.12". In the Conventions sentence on citation form, the two names are taken out and the example now uses HyperfiniteLengthCategoriesPartIII 3.14.

Evidence that the finding holds:
- `roadmaps list` shows #9483 adding RestrictionToSynchronizedIntervalsPartIII (head 538a9fc) and #9486 adding RestrictionToSynchronizedIntervals (head 25ea784). Both are in the job's open-pull-requests list.
- Every cited id has a heading at those heads: Part III §§1.3, 1.7, 2.11, 3.12, 3.13, 4.15, 5.16, 5.17 and 5.18; RestrictionToSynchronizedIntervals §4.12, whose clause (a) defines pocket scales.
- After the change, the section check reads both roadmaps at their open heads and reports 0 findings (output below).
- Control on a scratch copy: I changed "§§1.7 and 5.18" on the needs line of 1.3 to "§§9.99 and 5.18", and "§4.12" on that of 5.15 to "§9.98". The check then gives two blocking `UNRESOLVED … not in the README` lines, so the signed citations really are read.

The five suppliers that exist only as accepted designs on the board stay unsigned: HyperfiniteLengthCategories and its Parts II, III and V, and VerticalFluxReduction. `roadmaps list` shows no open pull request for any of them (VerticalFluxReductionPartII, #9487, is a different roadmap). Pass b's scratch test, with a sign on two of them, gave 17 `UNRESOLVED … no roadmap has that name` lines.

## RT-RestrictionToSynchronizedIntervalsPartIV~2a/C01 (small correction) — applied

Old → new: each needs line, and the matching sentence of its layer's Dependencies, now names the RestrictionSpacesOfStationsPartII section that defines an operation or size its statement names:
- 1.2: §§1.2 and 2.7 added.
- 1.3, 2.6: §2.7 added.
- 3.8: §§1.2 and 3.13 added.
- 3.10: §§1.2 and 2.7 added.

Evidence: ev, br, ver and resX are operations of the printing (RestrictionSpacesOfStationsPartII §2.7(a)–(b) at #9230). Branch families, natMat, OK, ht, htB and CheapB are defined in §1.2(a)–(b). MM is defined in §3.13. 1.2(a) uses br and a branch family, 1.2(b) uses ver and natMat, 1.3 uses ev and ver, 2.6 uses br, 3.8(c) uses MM and CheapB, and 3.10 uses resX, br and CheapB.

The same pattern is repaired everywhere. A scratch script compared each statement (not the routes or Checks) with its needs line, for the symbols of RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.13, 3.16 and 5.19 and of HyperfiniteLengthCategoriesPartII 1.1, 1.2 and 2.6. It also added:
- RestrictionSpacesOfStationsPartII §1.4 (V(x), X(s), the height of zones) to 1.1, 2.5, 4.11, 4.12 and 4.14.
- RestrictionSpacesOfStationsPartII §1.2 to 3.7 (CheapB in 3.7(e)) and 4.11 (natMat in 4.11(c)).
- RestrictionSpacesOfStationsPartII §1.1 to 2.4 ("moderate at d" in 2.4(d)).
- HyperfiniteLengthCategoriesPartII 1.1 (≲_G, ≺_v(G)) to 3.7, 3.9, 3.10 and 4.11.
- HyperfiniteLengthCategoriesPartII 1.2 (moderate, v(G)) to 1.1 (for the route below), 2.4, 2.6 and 4.11.
- HyperfiniteLengthCategoriesPartII 2.6 (R_G, res) to 1.2 and 3.10.

Each section added is already a supplier of the roadmap, so no edge between roadmaps changes; the depcheck counts 1022 edges as before. The contract of RestrictionSpacesOfStationsPartII §1.4 now also names the height of zones, which 4.12 uses. After the edits, the script reports nothing missing for any of the 16 sections.

## RT-RestrictionToSynchronizedIntervalsPartIV~2a/C02 (small correction) — applied

Old → new: the end of the first Check of 4.11, "and has infinitely many maps" → "and has infinitely many indices".

Evidence: only the indices are shown to be infinite. Their internal cardinality 4·8(depth + 1)·k·(N² + 1)³·ports² is infinite for a rig. guard is not injective on indices: at tag 1, pick gives the notch map whatever the paddle, node and port of the selector (4.11(c)). So nothing shows that there are infinitely many distinct maps.

## RT-RestrictionToSynchronizedIntervalsPartIV~2b/C01 (small correction) — applied

Old → new, route of 1.1(a): "For a marquee, ports is a width (RestrictionToSynchronizedIntervalsPartIII §5.18(c))" → the derivation without a page. The marquee sets roomy (Part III §5.16), so d = bigger (RestrictionSpacesOfStationsPartII §1.1(a)). loft < v(bigger) (§1.1(b)), so loft is moderate at d, and so is 0 ≤ ports ≤ loft² + 3 (HyperfiniteLengthCategoriesPartII §1.2(d)). The route still cites §5.18(c) for the definition of ports, which involves loft alone. The needs of 1.1 add HyperfiniteLengthCategoriesPartII 1.2. The third Check of 4.11 now says that ports, ad(e) and the notch maps need no page.

Evidence:
- RestrictionToSynchronizedIntervalsPartIII §5.18 opens "Let m be a marquee of z under SectionPage" at #9483. So the claim "ports is a width", cited from there, carried a hypothesis that 1.1(a) does not make.
- In OAI26lib, ER/Dense/Dial.lean, `ports`, `ports_bounds` and `ports_width (roomy)` are stated in namespace Params, and `Marquee.stage` comes before `variable [SectionPage z]` (OAI26lib Dial line 54–77). `notch_pass` is in Params. `legal_ad` is stated under `omit [SectionPage z]` and applies `m.ad`, so ad needs no page (Dial lines 103–111). Echo's `matinee` and `session` use `m.stage` and carry no page (OAI26lib Echo lines 27–35).
- Witness for the new derivation: by HyperfiniteLengthCategoriesPartII §1.1(a), x ≺_g y means that y ≼_g x fails. So 1 ≺_loft v(bigger) says that v(bigger) ≤ loft^m fails for every standard m; at m = 1, v(bigger) > loft. At loft = 3, ports = 11 lies in [loft² + 2, loft² + 3] = [11, 12].

## RT-RestrictionToSynchronizedIntervalsPartIV~2b/C03 (small correction) — applied

Old → new: route of 2.4(a), "the finite type Gal" → "the internally finite type Gal". Gal is internally finite (RestrictionSpacesOfStations §1.5), and dg may be infinite.

The same slip occurred once more: Scope and ownership said "the finite types [n]". It now says "the internally finite types [n]", since [n] = ★(Fin n) is internally finite with |[n]|ₕ = n (HyperfiniteLengthCategories §3.6(c), board design). I searched the README and `Suggested.lean` for "finite" again. Every other occurrence is "internally finite", "infinite", "hyperfinite", the title of OAI26TSF, "finite identities" (transfer of standard facts), "a finite Galois extension" (Mathlib), "finite types" in the HyperfiniteLengthCategories contract (standard types), or the finite-length categories of Tau Ceti. All of these are right.

## Checks

Elaboration, from the content checkout: `lake env lean packages/RestrictionToSynchronizedIntervalsPartIV/Suggested.lean` printed nothing and exited with 0. The file is unchanged: a module docstring and an empty namespace with no declarations. So the `#check @name` comparison has nothing to compare, and nothing changed there.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionToSynchronizedIntervalsPartIII (#9483 at 538a9fc); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da); RestrictionToSynchronizedIntervals (#9486 at 25ea784)
    sections: 0 finding(s) against d7fc9bad331a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Dependency check (`--movable`):

    depcheck: 174 roadmaps, 1022 edges, 0 problem(s)

No UPWARD and no CYCLE line. `sources check` on `sources.toml`: 0 problems. `roadmaps resolve` lists the same five leads as before the repair, all of them the board-only designs (HyperfiniteLengthCategories and its Parts II, III and V, VerticalFluxReduction). It lists no Lean name.

No gate failures were listed for this round.

## The adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) route: ports is a width for a marquee, no page | loft = 3; loft = 2.5; d = basic (not roomy) | ports = 11 ∈ [11, 12] and 9 ∈ [8.25, 9.25]. 1 ≺_loft v(bigger) at m = 1 gives v(bigger) > loft, so loft ≤ v(bigger)¹ is moderate at bigger. loft² + 3 is moderate by closure under products and sums. With d = basic, 1 ≺_v(basic) loft says loft is not moderate at basic, so ports is not a width | holds with roomy (which a marquee sets); fails without it, as the 4.13 Check says | route rewritten |
| 1.1(a) third sentence, against the library | Echo matinee and session; Dial ports_width and stage | matinee : Extra s → Width μ_s using m.stage; stage := ports_width m.roomy, stated before `variable [SectionPage z]` | same hypotheses as the README: plain plates, a marquee, a plus slot, no page | none |
| 4.11 Check 1, "infinitely many indices" | depth 2, k 3, N 1 (standard); a rig (N, k infinite) | 4·24·3·8·121 = 278 784 at standard values; for a rig, (N² + 1)³ ≥ N² + 1 > every standard natural. An internally finite type of infinite internal cardinality contains [m] for every standard m, so it has infinitely many elements | indices: true; maps: not shown (tag 1 gives the same notch map for every paddle, node and port) | "maps" → "indices" |
| 4.11 Check 3, select needs no page | Dial ad, legal_ad, notch_pass | legal_ad, stated under `omit [SectionPage z]`, applies m.ad, which therefore takes no SectionPage. notch_pass (Params) asks a width w ≥ 2 and gives Pass(1, w, natMat(notch j)). ports ≥ loft² + 2 ≥ 2 | the claim holds; parcel(ports)⁻¹ still needs the page, as the Check says | clause added |
| 2.4(a) route, "internally finite type Gal" | dg = 4 (standard); dg infinite | |Gal|ₕ = dg by the transfer of `IsGalois.card_aut_eq_finrank`; dg infinite gives an internally finite Gal with infinitely many elements | "finite" is false for infinite dg; "internally finite" is right | word added |
| Scope, "internally finite types [n]" | n = 3; n infinite | |[3]|ₕ = 3; [n] for infinite n is internally finite, with all standard k < n as elements | "finite" is false for infinite n | word added |
| Needs additions (16 lines) | each added id against its supplier at #9230, or the HyperfiniteLengthCategoriesPartII design | RSS II §1.4 defines V(x) = (W, v(x), den), X(s) = V(μ_s) and the chassis height. §1.2 defines natMat, branch families and CheapB. §2.7 defines ev, br, resX and ver = br∘vert. §3.13 defines MM. §1.1 defines d. HLC II §1.1(a) has the four relations, §1.2(d) moderate and tiny, §2.6 R_G and res | each section states what the line uses | ids added |
| Signed citations | bogus §9.99 and §9.98 (control) | 2 UNRESOLVED lines with the bogus ids; 0 findings with the real ids | the check reads both suppliers | signs added |

## Supplier citations of the changed sections

One row per citation that this repair added or changed on a needs line (signed, or newly added). "#N" is the open pull request whose head I read; "design" is the accepted board design.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes, #9483 | yes | marquees (roomy set), hub, enter, spread |
| 1.1 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, #9483 | yes | (a) parcel and the membership rule (used under the pages in 1.1(c)); (c) cues, and the definition of ports, which is all 1.1(a) takes |
| 1.1 | RestrictionSpacesOfStationsPartII §1.4 | yes, #9230 | yes | (b) V(1), V(ports), X(s) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, design | yes | (d) closure of moderate elements under sums and products |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes, #9483 | yes | (c) spread ⊥ = ⊥ |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII §5.17 | yes, #9483 | yes | (a) cursor(1) = base and the Pass rules |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, #9483 | yes | (b) full cuts and the splice; (c) cues |
| 1.2 | RestrictionSpacesOfStationsPartII §1.2 | yes, #9230 | yes | (a) branch families, natMat |
| 1.2 | RestrictionSpacesOfStationsPartII §2.7 | yes, #9230 | yes | (a)–(b) ev, br, ver |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.6 | yes, design | yes | R_G, the codomain of spill |
| 1.3 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, #9483 | yes | (a) the discrete mean value |
| 1.3 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, #9483 | yes | (a)–(b) reaches, fullness |
| 1.3 | RestrictionSpacesOfStationsPartII §2.7 | yes, #9230 | yes | ev, ver |
| 2.4 | RestrictionSpacesOfStationsPartII §1.1 | yes, #9230 | yes | (a) the scale d |
| 2.4 | HyperfiniteLengthCategoriesPartII 1.2 | yes, design | yes | (d) moderate at d |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §1.3 | yes, #9483 | yes | (a) the action of Z_G commutes with maps |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §3.12 | yes, #9483 | yes | forks, samples(k) = 4k + 4 |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §3.13 | yes, #9483 | yes | (a) legal ℤˢ-module structures are scalar(X, ·) |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §4.15 | yes, #9483 | yes | (b) x ↦ act(x·1) |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes, #9483 | yes | wheel, enter injective |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §5.17 | yes, #9483 | yes | (a) logSize ≈ 0 on G-moderate naturals; (c) enter∘vx = wheel∘enter |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, #9483 | yes | the marquee's reaches R_(μ_s) |
| 2.5 | RestrictionSpacesOfStationsPartII §1.4 | yes, #9230 | yes | X(s) = V(μ_s) |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §3.12 | yes, #9483 | yes | (b) the descent along forks |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §5.17 | yes, #9483 | yes | (d) torsion-free sections |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, #9483 | yes | (b) full cuts |
| 2.6 | RestrictionSpacesOfStationsPartII §2.7 | yes, #9230 | yes | br |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes, design | yes | (d) moderate at d |
| 3.7 | RestrictionSpacesOfStationsPartII §1.2 | yes, #9230 | yes | (b) CheapB, branch families |
| 3.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design | yes | (a) ≤ₐ and =ₐ, written ≲_G and ≈_G at v(G) |
| 3.8 | RestrictionSpacesOfStationsPartII §1.2 | yes, #9230 | yes | (b) CheapB |
| 3.8 | RestrictionSpacesOfStationsPartII §3.13 | yes, #9230 | yes | MM |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design | yes | (a) 1 ≺_v(G) N |
| 3.10 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, #9483 | yes | (b) dim reach(U, x) = res(x)·dim U |
| 3.10 | RestrictionSpacesOfStationsPartII §1.2 | yes, #9230 | yes | (b) CheapB |
| 3.10 | RestrictionSpacesOfStationsPartII §2.7 | yes, #9230 | yes | resX, br |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design | yes | (a) 1 ≺_v(G) N |
| 3.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes, design | yes | res μ |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII §4.15 | yes, #9483 | yes | (a) depth and the 8(depth + 1) paddles |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes, #9483 | yes | marquees |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, #9483 | yes | (c) ad(e), notch, rows; (d) the dial |
| 4.11 | RestrictionSpacesOfStationsPartII §1.2 | yes, #9230 | yes | (a) natMat |
| 4.11 | RestrictionSpacesOfStationsPartII §1.4 | yes, #9230 | yes | V(1), V(ports), X(s) |
| 4.11 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design | yes | (a) 1 ≺_v(G) N |
| 4.11 | HyperfiniteLengthCategoriesPartII 1.2 | yes, design | yes | (b) v(G) |
| 4.12 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, #9483 | yes | (c) rows; (d) the dial theorem |
| 4.12 | RestrictionSpacesOfStationsPartII §1.4 | yes, #9230 | yes | (a) height(U) = ht(U) of the chassis |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes, #9483 | yes | (c) height and dimension of spread |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, #9483 | yes | (a) reach(U, 1) = U; (b) the splice |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII §5.16 | yes, #9483 | yes | (c) spread ⊥ = ⊥ |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII §5.17 | yes, #9483 | yes | (b) links bijective |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, #9483 | yes | (a) parcel bijective; (b) the splice |
| 4.14 | RestrictionSpacesOfStationsPartII §1.4 | yes, #9230 | yes | V(c.x), V(c.y), V(cuff c) |
| 5.15 | RestrictionToSynchronizedIntervals §4.12 | yes, #9486 | yes | (a) pocket scale: 1 ≺_v(G) log H |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, #9483 | yes | (d) testable function types at a pocket scale |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII §2.11 | yes, #9483 | yes | b_k, w_k, shots, coins, steps(k); ready at G |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII §3.12 | yes, #9483 | yes | (b) fork-ready at G |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII §4.15 | yes, #9483 | yes | (a) depth |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII §5.18 | yes, #9483 | yes | (d) the dial |

## Ownership and sources

No new object is stated, so ownership is unchanged; the round 1 reports record the searches. OAI26lib, Dense/Dial.lean, is now named in a Check of 4.11. I read it through the sources service at commit 25d68c0, the same commit as the other files. The OAI26lib entry of `sources.toml` (locator and version note) and its References entry now name it; the manifest key is unchanged. No text was asked for, and `needs-references.toml` was not written.

## Beyond the filed text

- The derivation in the route of 1.1(a) that ports is a width for every marquee with no page.
- The clause of the third Check of 4.11 on the definitions without a page.
- The supplier sections added to sixteen needs lines and to the Dependencies paragraphs (listed above).
- The section sign on the citations of RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartIII.

## Notes for the maintainer

- No name that other roadmaps cite changed, and no section, id or heading of this roadmap changed.
- The needs lines now carry signed ids of RestrictionToSynchronizedIntervals and its Part III. They are checked against #9486 and #9483: if either renumbers a cited section before this roadmap merges, the section check will report it.
- The five board-only designs stay unsigned until each has a pull request in the roadmap repository. Then their citations take the sign, as these two did now.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 | 1.1 | same: statement unchanged; the route derives "ports is a width" without the page, and the needs add RestrictionSpacesOfStationsPartII §1.4 and HyperfiniteLengthCategoriesPartII 1.2 |
| §2 | 1.2 | same (needs add RestrictionSpacesOfStationsPartII §§1.2 and 2.7, HyperfiniteLengthCategoriesPartII 2.6) |
| §3 | 1.3 | same (needs add RestrictionSpacesOfStationsPartII §2.7) |
| §4 | 2.4 | same ("internally finite type Gal" in the route; needs add RestrictionSpacesOfStationsPartII §1.1 and HyperfiniteLengthCategoriesPartII 1.2) |
| §5 | 2.5 | same (needs add RestrictionSpacesOfStationsPartII §1.4) |
| §6 | 2.6 | same (needs add RestrictionSpacesOfStationsPartII §2.7 and HyperfiniteLengthCategoriesPartII 1.2) |
| §7 | 3.7 | same (needs add RestrictionSpacesOfStationsPartII §1.2 and HyperfiniteLengthCategoriesPartII 1.1) |
| §8 | 3.8 | same (needs add RestrictionSpacesOfStationsPartII §§1.2 and 3.13) |
| §9 | 3.9 | reworded, as after round 1 (the fixed slot named); needs add HyperfiniteLengthCategoriesPartII 1.1 |
| §10 | 3.10 | same (needs add RestrictionSpacesOfStationsPartII §§1.2 and 2.7, HyperfiniteLengthCategoriesPartII 1.1 and 2.6) |
| §11 | 4.11 | same (first Check "indices"; third Check clause added; needs add RestrictionSpacesOfStationsPartII §§1.2 and 1.4, HyperfiniteLengthCategoriesPartII 1.1 and 1.2) |
| §12 | 4.12 | same (needs add RestrictionSpacesOfStationsPartII §1.4) |
| §13 | 4.13 | same (citations of RestrictionToSynchronizedIntervalsPartIII signed only) |
| §14 | 4.14 | same (needs add RestrictionSpacesOfStationsPartII §1.4) |
| §15 | 5.15 | same (citations of RestrictionToSynchronizedIntervals and its Part III signed only) |
| Owned elsewhere ("internal types, transfer, [n]") | Scope and ownership | same ("the internally finite types [n]") |
| Statement or topic, Scope paragraph; Why it matters | Summary; How to read the build; Layers 3 and 4 openings | corrected: RT-RestrictionToSynchronizedIntervalsPartIV~1b/F01, unchanged in this round |

The citations of RestrictionToSynchronizedIntervalsPartIII and RestrictionToSynchronizedIntervals in §§1–3, 5, 6 and 10–15 keep the same sections; only their form (the sign) changed.
