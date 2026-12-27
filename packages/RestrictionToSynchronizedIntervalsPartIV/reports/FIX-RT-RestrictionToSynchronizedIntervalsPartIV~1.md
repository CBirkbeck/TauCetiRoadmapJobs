# FIX-RT-RestrictionToSynchronizedIntervalsPartIV~1

Repair of red-team round 1 (passes a and b). Pass a raised no finding (C01, N01, N02); pass b raised one finding (F01, P2) and four small corrections (C01–C04). I verified each item and applied all of them. r1a/C01 and r1b/C04 overlap in part and are settled in one section. Every small correction and format note has its own section because the worker's report check needs one per item.

## RT-RestrictionToSynchronizedIntervalsPartIV~1b/F01 (P2) — applied

Old → new: "finite" / "finitely many" → "internally finite" (HyperfiniteLengthCategories §3.6) for the guard menu, the mesh and the cue maps. This covers the Summary, How to read the build, the openings of Layers 1, 3 and 4, the Layer 4 heading and the `Suggested.lean` docstring. The 4.11 Check now says that its count uses standard values.

Evidence that the finding holds:
- RestrictionSpacesOfStationsPartII §1.1(b), at its open head, gives 1 ≺_v(basic) loft. So loft is infinite, and so is ports = ⌈loft²⌉ + 2 (RestrictionToSynchronizedIntervalsPartIII §5.18(c), board design). Ports is therefore infinite.
- A rig asks 1 ≺_v(G) N, so N and Nodes(N) = [N² + 1]³ are infinite.
- The dial asks logUnit(n)·W ≤ 2^k (RestrictionToSynchronizedIntervalsPartIII §5.18(d)). Since logUnit(n) ≥ n and n is infinite, k is infinite too.
- So |Guards(k, N)|ₕ = 4·8(depth + 1)·k·(N² + 1)³·ports² is an infinite hypernatural. The menu is internally finite (HyperfiniteLengthCategories §3.6(c): products of internally finite types and [n]) but has infinitely many maps.

What changed in the Checks and examples:
- The 4.11 Check now ends by saying its values are standard, as the RestrictionToSynchronizedIntervalsPartIII §5.18 Checks say of theirs, and that the menu of a rig has infinite internal cardinality.
- The Layer 4 Examples line no longer says "a menu of 278 784 guard maps". It now gives the count of the formula at standard values.

Same pattern repaired elsewhere: the first Check of 4.14 (loft = 3) and the notch-span Check of 5.15 (n = 10) now also say that they use standard values, since loft and n are infinite for station parameters. I searched the whole README and `Suggested.lean` for "finite" and "finitely": what is left is "internally finite", "hyperfinite", "finite-length abelian categories" (Tau Ceti), "finite types" in the HyperfiniteLengthCategories contract, and the title of OAI26TSF. No statement of 1.1–5.16 changed. `design/plan.json` keeps its Layer 4 title "A finite guard menu forces synchronization; …", because the plan stays as accepted (see the maintainer notes).

## RT-RestrictionToSynchronizedIntervalsPartIV~1a/C01, RT-RestrictionToSynchronizedIntervalsPartIV~1b/C04 (small correction) — applied

Old → new:
- 4.13: the Needs line and the Layer 4 Dependencies "RestrictionSpacesOfStationsPartIII §2.10" → "RestrictionSpacesOfStationsPartIII §§2.7 and 2.10". 4.13(b) and (c) now also cite §2.7(a)–(b) for the integer grid and strut, and §2.7(c) for the grid action.
- 2.6: the Needs line and the Layer 2 Dependencies add "RestrictionToSynchronizedIntervalsPartIII 5.18".

Evidence:
- RestrictionSpacesOfStationsPartIII §2.7, at its open head, defines the integer grid in (a), grid motors with strut in (b) and grid actions in (c). These are exactly what 4.13(b)–(c) use.
- RestrictionToSynchronizedIntervalsPartIII §5.18 (board design) defines reach in (a) and full cuts in (b).

Same pattern repaired elsewhere. I scanned the statement of every section for supplier notions missing from its Needs line (live slots and widths, plus slots, marquees, full cuts and reaches, the pages). Each item below is added to the Needs line and to the layer's Dependencies:
- 2.5(b) is stated on the reach R_(μ_s): RestrictionToSynchronizedIntervalsPartIII 5.18.
- 1.2, 2.5 and 2.6 are stated for live slots: RestrictionSpacesOfStationsPartII §1.1.
- 4.11(c) uses live slots, plus slots and the marquee m: RestrictionSpacesOfStationsPartII §§1.1 and 5.19, and RestrictionToSynchronizedIntervalsPartIII 5.16.

Each of these was already reached through an earlier section. No supplier edge is new: each roadmap was already a supplier.

## RT-RestrictionToSynchronizedIntervalsPartIV~1b/C01 (small correction) — applied

No edit, as the correction asks. This roadmap is the owner of the masks and peers of 3.7 and 3.8, earlier in the merge order. Part VII's section 0.26, in its board design, restates them and says they belong to Layer 3 here. Its package should cite 3.7 and 3.8 instead (see the maintainer notes). The consumer line for Part VII stays as written.

## RT-RestrictionToSynchronizedIntervalsPartIV~1b/C02 (small correction) — applied

Old → new: in the Statuses paragraph, "emitCols issueCols" → "the emitCols of a quote issueCols".

Evidence: in OAI26lib, Dense/Sleeve.lean (OAI26lib-Sleeve line 34), issueCols is an abbreviation of emitCols at a quote c, namely emitCols(c.s, c.x, c.y, f). emitCols itself is defined in Dense/Bill.lean (OAI26lib-Bill line 23).

## RT-RestrictionToSynchronizedIntervalsPartIV~1b/C03 (small correction) — applied

Old → new: the first Check of 4.14 said "μ_s + cuff = 11 holds exactly, which is what makes link(μ_s, cuff, ports) a bijection … not only up to a tiny error". It now says the equality holds by the definition cuff(c) = ports − μ_s, and that the section page asks only μ_s + cuff ≈ ports for the link to be bijective.

Evidence: RestrictionToSynchronizedIntervalsPartIII §5.17(b) (board design) makes link(x, y, w) bijective for widths with x + y =ₐ_v(sharp) w. The Check also now says that loft = 3 is a standard value (pattern of F01).

## RT-RestrictionToSynchronizedIntervalsPartIV~1a/N01 (format note) — applied

Old → new:
- 3.9(b): "and a fixed slot otherwise" → "and otherwise the fixed slot with band (1, 2) and thickness 1".
- Junk values: same wording change.
- The fourth Check of 3.9 now reads the fixed slot from (b).
- The 3.9 Locator, the OAI26lib entry of References and the `sources.toml` locator now name RankCircuits/Square/Stamp.lean.

Evidence: Bench.shape falls back to `default` (OAI26lib-Bench lines 43–45). The `Inhabited Stamp` instance in RankCircuits/Square/Stamp.lean at the same commit (OAI26lib-Stamp line 28) is the band (1, 2) with thickness 1.

## RT-RestrictionToSynchronizedIntervalsPartIV~1a/N02 (format note) — applied

Old → new: I removed the Downstream-consumers item "Through 2.4(a′) and (c′), every later use of binary labellings of a finite type with values in a ring". It named no roadmap and was a sweeping claim, which the house rules exclude. The filed text did not contain it.

## Checks

**Elaboration.** I ran `lake env lean packages/RestrictionToSynchronizedIntervalsPartIV/Suggested.lean` from the content checkout. It exited 0 with no output. The file declares nothing (only the module docstring changed), so the mechanical `#check @` comparison has no declaration to compare. No `TauCeti.*` import, so nothing had to be built first.

**Dependency check** (`gate --depcheck … --movable`):

    depcheck: 168 roadmaps, 981 edges, 0 problem(s)

(The first run, before the last Needs additions, printed `172 roadmaps, 1005 edges, 0 problem(s)`. The roadmap and edge counts differ between the runs; both runs report 0 problems.)

**Section check** (`gate --sections …`). I quote the output with "#" removed before the pull-request numbers:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (9330 at 33b19a5); InterpolationAtRetainedPlacesPartII (9347 at a2333eb); RestrictionSpacesOfStations (9131 at cbeab32); RestrictionSpacesOfStationsPartII (9230 at c369113); RestrictionSpacesOfStationsPartIII (9112 at cd41dea); InterpolationAtRetainedPlacesPartIII (9349 at b7018da)
    sections: 0 finding(s) against 4803355920fc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No gate failures were listed for this round.

## The adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.9(b) shape, fallback named | (1.05, 2.1, 1); (1.0, 2.1, 1); (1, 1.5, 0); (0, 1, 1) | in case: band (1.05, 2.1); 2.1 > 2·1.0, so fallback (1, 2), t = 1; t = 0, so fallback; a = 0, so fallback | as stated; fallback standard (★ of a standard default) | wording only |
| 3.9 Check 4 (residue zero) | band (1, 1 + 1/(2N)), t = 1, N = 10 and N infinite | spacing 1/N > 1/(2N), so at most one tick in [a, b]; fallback b = 2 > 1 + 1/(2N); μ_s = log(1 + 1/(2N)) ≤ 1/(2N) | no mesh slot below s; res μ_s = 0 | wording only |
| 4.11 Check count | depth 2, k 3, N 1, ports 11 | 4·24 = 96; ·3 = 288; ·8 = 2304; ·121 = 278 784 | count right | clause: standard values |
| 4.11 standard-value clause | loft = 3 against RSS-II §1.1(b); n = 10 in the dial | ports = ⌈9⌉ + 2 = 11, but loft is infinite, so ports > every standard m; logUnit(10)·W ≥ 14 > 10 = n; 2^k ≥ n, so k is infinite for infinite n | every claim of the clause holds | added |
| "internally finite" (Layers 1, 3, 4; Summary) | Ports = [ports]; Nodes(N) = [N² + 1]³; Guards = [4] × paddles × [k] × Nodes(N) × Ports²; k = 0 | each [m] is ★Fin m, internally finite; products stay so (HLC §3.6(c)); at k = 0, [0] is empty and the menu is empty, still internally finite | holds at every k, N | wording only |
| 4.14 Check 1 | loft 3, μ_s = log 2 | ports 11; cuff = 11 − 0.693147 = 10.306853 ≥ 1; μ_s + cuff = 11 by definition; §5.17(b) asks only x + y =ₐ w | reason corrected | rewritten |
| 5.15 notch-span Check | n = 10, E = 3 | ⌊10/0.693147⌋ = ⌊14.427⌋ = 14; 14·3 = 42 ≤ 64 = 2⁶; log 60 = 4.0943, /log 2 = 5.907 | arithmetic right; n infinite for station parameters | clause added |
| 4.13(b)–(c) citations | U = ⊥; U = V(1) | Z = den, mass 0 = dim ⊥, dim Z = 0 = res W·0; dim Z = res W·unit, mass = unit | statement unchanged | citations only |
| 1.2, 2.5, 2.6, 4.11 Needs | 2.5(b) on the subobject R_(μ_s); 2.6 with U full; live slots in 1.2, 2.5, 2.6, 4.11(c); plus slots and m in 4.11(c) | reach and full are RSI-III §5.18(a)–(b); live is RSS-II §1.1(a); plus slots RSS-II §5.19(a); marquees RSI-III §5.16 | Needs now names them | Needs only |

## Supplier citations of the changed sections

The worker's check counts 1.2, 2.5, 2.6, 3.9, 4.11, 4.12, 4.13, 4.14 and 5.15 as changed units. Below is every citation on their Needs lines.
- "Open head": I opened the section at the head of the open pull request named by the section check, read its heading, and searched it for the term used.
- "Board design": the supplier has only an accepted design on the board. Following the Conventions, it is cited without a section sign.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, board design | yes | spread ⊥ = ⊥ (Check), marquee |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes, board design | yes | (a) cursor(1) = base and the Pass rules; (b) links |
| 1.2 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, board design | yes | (b) full cuts and the splice; (c) cues |
| 1.2 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live slots and widths in (a)–(d); new on this line |
| 1.2 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (7) |
| 1.2 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages |
| 1.2 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | PlusPage (2) |
| 1.2 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) ver(s, 1) = id |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.8 | yes, board design | yes | (a)–(b) the laws of D |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (c) D = 0 iff ≤ |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (b) maps do not raise D |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 1.3 | yes, board design | yes | (a) the action of Z_G commutes with maps |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 3.12 | yes, board design | yes | forks, samples(k) = 4k + 4 |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 3.13 | yes, board design | yes | (a) legal ℤˢ-module structures are scalar(X, ·) on Z_G |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 4.15 | yes, board design | yes | (b) x ↦ act(x·1) |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, board design | yes | enter injective, wheel |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes, board design | yes | (a) logSize ≈ 0 on G-moderate naturals; (c) enter∘vx |
| 2.5 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, board design | yes | (a) reach(U, x), for the subobject R_(μ_s) of (b); new on this line |
| 2.5 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | §1.7 Roofs and the parameters of a station: n, G ≤ sharp, T |
| 2.5 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live slots (the slot s); new on this line |
| 2.5 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | Pass(x, y, A), CheapB, ht natMat(i) ≤ logSize(i) |
| 2.5 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | ver(s, A) = br(s, vert A) |
| 2.5 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (3)–(5), (7) |
| 2.5 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages |
| 2.5 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) br(s, 0) = 0 |
| 2.5 | VerticalFluxReduction 1.1 | yes, board design | yes | (b) scalar(X, a) |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | (d) moderate elements closed under sums |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII 3.12 | yes, board design | yes | (b) the descent along forks, fork-ready |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes, board design | yes | (d) torsion-free sections |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, board design | yes | (b) full cuts, which the hypothesis "U full" names; new on this line |
| 2.6 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live slots (the slot s); new on this line |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | OkB, htB, priceB, CheapB and their laws |
| 2.6 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages |
| 2.6 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | PlusPage |
| 2.6 | RestrictionSpacesOfStationsPartIII §1.1 | yes, open head | yes | (a)–(b) scalar(c), home(c)/n, clearing denominators |
| 2.6 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (b) br(s, b·A) = ver(s, scalar(b))∘br(s, A), bijective for b ≠ 0 |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, board design | yes | (c) D = 0 iff ≤; equality by dimension |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective and dimensions |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.14 | yes, board design | yes | (b) injective maps keep D |
| 3.9 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | §1.6 Stamps, slots and cells: slots, ℓ, Mod_g |
| 3.9 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live slots, slotCap, loft |
| 3.9 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots |
| 3.9 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer |
| 3.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | scales, moderate and tiny |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (b) res |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII 4.15 | yes, board design | yes | (a) depth and the 8(depth + 1) paddles |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, board design | yes | marquees, the m of the statement; new on this line |
| 4.11 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, board design | yes | (c) ports, rows, ad, notch; (d) the dial |
| 4.11 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | live slots in (c); (b) 1 ≺_v(basic) loft, cited by the new Check clause; new on this line |
| 4.11 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | vx, ev, br |
| 4.11 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages |
| 4.11 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | (a) plus slots in (c); new on this line |
| 4.11 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) X^I, U^I, f^I |
| 4.11 | HyperfiniteLengthCategories 3.6 | yes, board design | yes | (c) internally finite types, [n]; standard finite types; cited by the new Check clause too |
| 4.11 | HyperfiniteLengthCategories 4.9 | yes, board design | yes | legal families |
| 4.11 | HyperfiniteLengthCategories 4.11 | yes, board design | yes | closure of legality |
| 4.12 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, board design | yes | (c) rows and cues; (d) the dial theorem |
| 4.12 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage |
| 4.12 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages |
| 4.12 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | PlusPage |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, board design | yes | marquee, table clause, spread (c) |
| 4.13 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, board design | yes | (a) reach(U, 1) = U; (b) full, dim reach = res(x)·dim U |
| 4.13 | RestrictionSpacesOfStations §3.13 | yes, open head | yes | (b) byMap and zone images |
| 4.13 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | loft moderate at bigger, roomy |
| 4.13 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages |
| 4.13 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | PlusPage |
| 4.13 | RestrictionSpacesOfStationsPartIII §2.7 | yes, open head | yes | (a) integer grid; (b) strut; (c) grid actions; new on this line |
| 4.13 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync, RadixSync(g, W, U) |
| 4.13 | InterpolationAtRetainedPlacesPartIII §1.1 | yes, open head | yes | table(A) |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII 5.16 | yes, board design | yes | spread, (c) height 0 |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII 5.17 | yes, board design | yes | (b) link bijective for x + y =ₐ_v(sharp) w; cited by the rewritten Check |
| 4.14 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, board design | yes | (a) parcel; (b) splice |
| 4.14 | RestrictionSpacesOfStations §5.19 | yes, open head | yes | (a) heights add on U × V; (c) height 0 kept by meets and joins |
| 4.14 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | (b) 1 ≺_v(basic) loft, cited by the new Check clause; (c) μ_s < floorWide |
| 4.14 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | ev, vx |
| 4.14 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (4), (5) |
| 4.14 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (1), (7) |
| 4.14 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages |
| 4.14 | RestrictionSpacesOfStationsPartIII §1.4 | yes, open head | yes | (a) ver(s, 1) = id |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.8 | yes, open head | yes | emitCols, maskCols, bill |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.9 | yes, open head | yes | Quota, clients, carts, costCart, (e) |
| 4.14 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | the hull of a zone, restrict |
| 4.14 | ExtractionOfGaussianFlags §1.1 | yes, open head | yes | (a) U^I |
| 4.14 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, board design | yes | (b) preimages of composites |
| 4.14 | HyperfiniteLengthCategoriesPartIII 3.13 | yes, board design | yes | (a) injective maps |
| 5.15 | RestrictionToSynchronizedIntervals 4.12 | yes, board design | yes | (a) pocket scales |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 1.7 | yes, board design | yes | (d) function types at a pocket scale |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 2.11 | yes, board design | yes | ready at G |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 3.12 | yes, board design | yes | (b) fork-ready |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 4.15 | yes, board design | yes | (a) depth |
| 5.15 | RestrictionToSynchronizedIntervalsPartIII 5.18 | yes, board design | yes | (d) the dial logUnit(n)·W ≤ 2^k, cited by the notch-span Check |
| 5.15 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | station fields Galois, Gal, dg |
| 5.15 | RestrictionSpacesOfStations §1.7 | yes, open head | yes | n, the parameters of a station |
| 5.15 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | (a) coords = L × arch(K) |
| 5.15 | InterpolationAtRetainedPlacesPartII §1.9 | yes, open head | yes | logUnit(n) = ★⌊n/log 2⌋, base(n) |
| 5.15 | HyperfiniteLengthCategories 2.5 | yes, board design | yes | transfer |
| 5.15 | HyperfiniteLengthCategoriesPartII 1.2 | yes, board design | yes | closure of moderate elements |
| 5.15 | HyperfiniteLengthCategoriesPartII 2.7 | yes, board design | yes | (d) small at g |
| 5.15 | HyperfiniteLengthCategoriesPartII 5.14 | yes, board design | yes | (a) 1/2 ≤ log 2 ≤ 1 |

## Ownership and sources

**Ownership.** The repairs add no construction, so no new ownership question arises. The masks and peers (r1b/C01) were already owned here.

**Sources.** I added no new source. RankCircuits/Square/Stamp.lean is a file of the folder lean/OAI/NumberTheory, at the commit that the OAI26lib entry records. It was already in the worker's sources cache, read through the sources service. Its `sources.toml` locator and version note now name that file.

## Beyond the filed text

- The standard-value clauses in the Checks of 4.11, 4.14 and 5.15, and the reworded Layer 4 Examples line.
- The citations of RestrictionSpacesOfStationsPartIII §2.7 in 4.13 (statement, Needs and Dependencies).
- RestrictionToSynchronizedIntervalsPartIII 5.18 on the Needs lines of 2.5 and 2.6; RestrictionSpacesOfStationsPartII §1.1 on those of 1.2, 2.5, 2.6 and 4.11; RestrictionSpacesOfStationsPartII §5.19 and RestrictionToSynchronizedIntervalsPartIII 5.16 on that of 4.11.
- The default stamp named in 3.9(b), with its locator.
- The removal of the unfiled consumer line on 2.4(a′) and (c′).

## Notes for the maintainer

- `design/plan.json` keeps the Layer 4 title "A finite guard menu forces synchronization; the probe law of a quote", because this round may change the plan only in its `gaps`. The README heading now reads "An internally finite guard menu …". No roadmap or package outside this folder links the old heading anchor; I searched the board and content main.
- r1b/C01: RestrictionToSynchronizedIntervalsPartVII section 0.26 (board design) restates 3.7(b), 3.7(d) and 3.8(b)–(c) of this roadmap. When Part VII's package is written, that section should become a citation of RestrictionToSynchronizedIntervalsPartIV §§3.7 and 3.8.
- No name, section id or Lean declaration that other roadmaps cite has changed. `Suggested.lean` still declares nothing.

## Doubts about the filed text

None new. The filed Scope paragraph says "a finite guard menu" and the filed "Why it matters" says "a finite mesh of slots". Taken externally, both are false for a rig. They are corrected below, not doubted.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Statement or topic, Scope paragraph ("a cut of height zero kept by every map of a finite guard menu is attuned (§12)") | Summary; Layer 4 heading and opening; Suggested.lean docstring | corrected: RT-RestrictionToSynchronizedIntervalsPartIV~1b/F01 ("finite guard menu" → "internally finite menu") |
| Why it matters ("transport of stability from a finite mesh of slots") | How to read the build; Layer 3 opening | corrected: RT-RestrictionToSynchronizedIntervalsPartIV~1b/F01 ("finite mesh" → "internally finite mesh") |
| §2 | 1.2 | same (Needs line adds RestrictionSpacesOfStationsPartII §1.1) |
| §5 | 2.5 | same (Needs line adds RestrictionToSynchronizedIntervalsPartIII 5.18 and RestrictionSpacesOfStationsPartII §1.1) |
| §6 | 2.6 | same (Needs line adds RestrictionToSynchronizedIntervalsPartIII 5.18 and RestrictionSpacesOfStationsPartII §1.1) |
| §9 | 3.9 | reworded: "a fixed default slot" is named as the slot with band (1, 2) and thickness 1, the library's default |
| §11 | 4.11 | same (Check clause added; Needs line adds RestrictionSpacesOfStationsPartII §§1.1 and 5.19 and RestrictionToSynchronizedIntervalsPartIII 5.16) |
| §13 | 4.13 | same (RestrictionSpacesOfStationsPartIII §2.7 cited in (b), (c) and on the Needs line) |
| §14 | 4.14 | same (first Check reworded) |
| §15 | 5.15 | same (Check clause added) |
