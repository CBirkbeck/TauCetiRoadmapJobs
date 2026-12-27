<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47462#issuecomment-8117214814 -->
Review (claude) of 20eaaee

Verdict: needs_changes

**Source independence:** 20 passages compared with 3 sources, none shared; largest share OAI26lib, 22 of 22 Locator lines; contents compared with the module layout of OAI26lib and with Sections 17–18 of OAI26TSF: independent, the order of the layers being forced by their Needs lines.

**Research link:** 5.20 and 5.21 are the assembly that OpenAI (2026), formal library, ER/Desk/Finale.lean and ER/Production.lean, uses toward its statements on zeros and ranks of elliptic L-functions and finiteness of Ш; OAI26TSF §§17–18 and OAI26BSD Theorems 3.65–3.82 are the manuscripts' counterparts. Rests on the README Summary and those texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: all three sources are unrefereed texts of the OpenAI mathematics collection, whose library carries every headline (files read). Field: mathematics (length categories, number theory). Fit: the lowest rungs are the family's supplier designs.

1. **F01** (P1) The closing statement 5.21 rests on four sections of two roadmaps that have no accepted design and are not in the merge order

   Re-raised: F01

   An implementer of 5.21, and anyone who schedules this roadmap, is told that Audience, Hospitality, the uniform fees with P(1/2), and an unconditional delivery are supplied by SimultaneousArithmeticRealization §§3.15(e), 4.16(b), 4.17(c) and GlobalAndLocalRegistersPartV §6.16(d). These citations stand in steps 1, 2, 3 and 5 of the route of 5.21 (lines 724–728), on its Needs line (line 736), in Layer 5's Dependencies (line 752) and in the two supplier contracts (lines 855–857 and 903–905). Neither roadmap is on the roadmap repository's main branch, neither is an open roadmap pull request, and neither name is in the merge order, at the head under review (650 lines) or at the board's main branch (664 lines). On the board's main branch each of the two package folders holds its filed text, its target, its manifest and its review reports, and no design.

   I did open the texts the repair report points to, and its factual claims are right:

   - The design submission of SimultaneousArithmeticRealization at head 82ffd1f has §3.15(e) (Audience, a proposition defined under WAPI), §4.16(b) (modular prices of the star scene give Hospitality, the section assuming WAPI throughout) and §4.17(c) (under PrismAPI and WAPI, Hospitality gives some K0 ≥ 10^12 with Uniform(K0), and P(1/2)). The two competing submissions at heads d96a925 and 0a2018a carry the same three clauses under the same ids.
   - The design submission of GlobalAndLocalRegistersPartV at head c267291 has §6.16(d): a delivery is constructed, with no hypothesis.
   - InterpolationAtRetainedPlacesPartV §5.27(c), an open roadmap pull request, takes its hypotheses (ii)–(iv) from the same three sections of SimultaneousArithmeticRealization, and GlobalAndLocalRegisters §5.15 assigns the construction of a delivery to GlobalAndLocalRegistersPartV.
   - The filed text (board issue 42334, §21) cites exactly these four sections.

   So the owners are the filed ones, the statements are the ones the route uses, and re-pointing, restating or making 5.21 conditional would each be a departure. On all of that I agree with the repair.

   Its reason nevertheless does not settle the finding, for three reasons.

   1. "Planned by the designs" presupposes a design. SimultaneousArithmeticRealization has three competing submissions, which differ from one another (the first two differ from line 40 on), and its last two reviews ask for changes. GlobalAndLocalRegistersPartV's last review re-raised a finding of exactly this kind, because it in turn rests on GlobalAndLocalRegistersPartII and GlobalAndLocalRegistersPartIV, which have neither a design nor a place in the merge order. The ids and clauses cited here can still move.
   2. "No edit here can make it" says who must act. It does not make the citations resolve. An acceptance is a statement that every cross-roadmap citation was resolved against a roadmap on main, a roadmap earlier in the merge order, or an open pull request that adds one. A submission under review is none of these, and no acceptance may be conditional on what another package will later contain.
   3. Acceptance would misplace the roadmap. The dependency check places it "after InterpolationAtRetainedPlacesPartV", because the two absent names constrain nothing. Inserted there, it stands ahead of two suppliers, and the edge turns upward as soon as they enter the order.

   The smallest change is outside this package, and it is the one the repair report itself names: a maintainer sequences the two supplier designs first. Once SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV are accepted and in the merge order, the four citations are resolved against the accepted texts (they need no edit if §§3.15(e), 4.16(b), 4.17(c) and 6.16(d) keep their ids and clauses) and this roadmap is inserted after them. The filed form and the proved status of 5.21(a) stay as they are. I do not ask this package to restate the four statements or to weaken 5.21. Tested on the instance that raised the finding: with the two submissions read as if accepted, steps 1–3 and 5 each find their clause, as listed above.

**Summary.** The design is not accepted: one finding stands, re-raised from the previous round, and it needs a maintainer's decision, not another repair of this package. The closing statement 5.21 uses four sections of SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV, two roadmaps that have no accepted design and no place in the merge order, so the citations cannot be resolved against a text this roadmap is allowed to consume. Everything else I checked holds: the fifteen sampled sections agree with the formal library, the filed text is carried without departure, and the mathematics recomputes. There is one format note and no small correction.

## N01 — The planned addition to PotentialGamesAndPriceOfAnarchy bounds the length of δ-improvement paths, beside a scope sentence there that excludes convergence rates

That roadmap's Scope and ownership says it does not treat better-response dynamics "as procedures, and their convergence rates". The planned §1.4(a)(i), k·δ < 2L, is a statement about paths and fits its Layer 1 (it owns improvement paths), but a reader may take it for such a rate. When the package writes the unit, a clause saying that it bounds paths and describes no procedure would prevent that. Wording only.

## Verified sound

### The earlier finding and what the repair changed

| earlier remark | status | evidence |
| --- | --- | --- |
| Round 4, F01 (the four supplier sections of 5.21) | not repaired; marked not actionable in this package | The repair changed no file of the package: the README, the plan and the manifest are byte-identical to the head the previous round reviewed. The passage stands as before, for example line 726: "From Hospitality, under PrismAPI and WAPI, some K0 ≥ 10^12 with Uniform(K0), and P(1/2) (SimultaneousArithmeticRealization §4.17(c))". Re-raised as R01. |

No passage was changed or added, so there is no repaired pattern to look for elsewhere. The previous round's adversarial table carries computed values for every section. I rely on it for the sections outside the sample (1.2, 2.5, 2.6, 3.10) and recomputed the sampled sections, the headlines and 1.23 below.

### Source sample (15 seeded targets, the headlines, and the manuscripts)

The design flags no locator as unverified. Each file below was read in the worker's copy of OAI26lib at commit 25d68c0, under lean/OAI/NumberTheory/EllipticRank; I cite file and declaration.

| target | file and declarations read | what was checked |
| --- | --- | --- |
| 1.1 Cables | Shuttle/Cable.lean: Cable, zip, zip_bot, zip_sup, zip_inf, mono, equal_weight, dim_zip, ht_zip, prod, plain, pow, zip_pow | The retraction is asked on every pin at ⊤; zip_inf is the one lattice law whose proof uses it; dimensions and heights compare at the scale of the lower input; the power needs I small at the lower scale and a legal family. |
| 1.3 Spelled isomorphisms and relays | Shuttle/Fold.lean: Fold, weight, refl, trans, combine, prod, pow, prodPow, powSwap; Shuttle/Relay.lean: Relay, send, patch, run, run_add, lift_run, send_pow, send_probe, Runs.copi, Runs.inverse | The weight law needs both objects lucid; combine asks both one-sided inverses on elements at ⊤; the inverse rule has exactly the hypotheses f∘f′ = id_Y and g′∘g = id_x. |
| 2.4 The roost and its guards | Desk/Roost.lean: Roost, notches, rowCount, marquee, log_volume, degree, depth_mod, slot_bound, ports_mod, pocket, ribbon, rig, Guards, guards_small, guard, shadow, play | Four fields; SlackN 630000000 and EjN 18; the five numerics of (a) and the pocket; the guard index small at EjS 18; play asks height 0 and invariance under every shadow. |
| 2.7 Carried residues | Desk/Carry.lean: Carry and its eleven laws | No order between the scales in the definition; res asks G ≤ H and r moderate at G; transit asks L ≤ G; div asks only b ≠ 0. |
| 2.8 Tolls and their transfer | Desk/Charge.lean: total, duct, toll, toll_floor, enter, toll_corr, toll_cash, transfer_cash | (a) holds for every cart and a client; (b) and both halves of (c) ask a filled cart; the comparison is at the scale of M. |
| 3.9 The regime and the pool | Ambient/Pool.lean: regime, rollSmall, pool, paint, read_paint | lock = 0, src = trap = the pair wire, out = pick 0 × pick 0; the roll count is an equality with EjN 30; the horizon gap at index 680000000. |
| 3.11 The request | Desk/Request.lean: ask, bareV, bareLoad, dimV, dimTotal, price, numerics, target_ok, top_bound | Rate and target are residues at the scale of H of the floor and of M's target; the five conjuncts of (c); 10000 in the mesh law against 1000 in the statement. |
| 3.12 Synchronized cuts and validity | Desk/Threshold.lean: dim_enter, leak_enter, enter_attuned, extend, extend_radix, dim_extend, toll_carry, target_carry, span, amount_carry, gain_carry, price_mono, mint, Dressed, valid | Synchronization is assumed exactly where (b)–(e) assume it; minting asks 1 ≤ dim Y′ − dim Y and the factor 10; Dressed has four clauses; valid fills every field from sections 2.4, 3.11 and 3.12. |
| 3.13 Paint recipes | Desk/Dress.lean: Dress, spell, id, meet, comp, twin, copair, neg, inverse, block, copi; Desk/Curtain.lean: velvet, velvetEv, velvetBr, velvetVx, velvetAlarm; Desk/Box.lean: velvetTube, robe, dressed, valid_ask | The dress of ev asks a plus slot and a width x; that of br a live slot and CheapB; that of vx Pass; valid_ask is valid applied to dressed. |
| 3.14 Jams and restricted actions | Arrow/Jam.lean: Jam, first, live_ev, vx | The ev field takes a slot that is live or plus and both widths x and μ_s; br takes a live slot and CheapB; vx needs the section page. |
| 3.15 The setup | Arrow/Activate.lean: double, opener, start; Arrow/SetList.lean: Premiere.setup; Desk/Style.lean: link_copair, link_neg, link_copi, link_eval, link_id, link_inv, link_alarm, baseLine, link_tube, base_clean, good, setup | double holds for plates plain or not, with the section page; start has tolerance 1/Ej 20 and conclusion tiny at EjS 8; the setup takes L′ = Ej 20; link_inv asks a bijection. |
| 4.16 The hit and the seats | Desk/Hit.lean: extend_inf, reb_v, reb_restrict_lo, reb_restrict_hi, reb_restrict_inf, reb_restrict_dim, reb_dim, Hit, hit, mint, pass, menu, amountCarry, seat, seat_inf, seat_dim | The meet law asks L ≤ U′ and L ≤ U″; the dimension law L ≤ U′ ≤ U; the eight fields of a hit with the constants 10 and 100. |
| 4.17 The ask | Desk/Ask.lean: lane_bound, room, discount, scope, cuts, axis, file, good_menu, meshSale | The ask takes the rate clause (discount) and the compiler clause (room); the lane bound is not one of its fields. |
| 4.18 Redemption | Desk/Redeem.lean: low_dim, cut, matches_cut, ratio, forwards, price, dock, album, history, redeemed | The ratio divides by dim obj(σ); history takes lane_bound, the sound scan and Gauges; the contract is applied once, to the trial ask at a pocket scale. |
| 5.20 The arrangement | Desk/Finale.lean: at_roost, at_playhouse, arranges (OAI26lib lines 31–54); Desk/Result.lean: Arranges | The four variables are the flux theorem, the stackable test, the contract and RebaseDone, and Delivered is the argument; k is taken from Delivered before the filing; the square root of −1 comes from the filing's field. |

Also read: Desk/Exit.lean (rebase_done gives the one family roll z with both properties), Production.lean (production has the contract as its only hypothesis and concludes the effective prime count together with Arranges; the six arguments of its performance step are the six hypotheses of step 5), Main.lean (arithmetic applies production to luxury), Desk/Premium.lean (luxury).

Manuscripts: OAI26TSF Definition 17.16 and Theorem 17.17 stand on printed p. 472 (OAI26TSF lines 23569 and 23584), Definition 18.1 on p. 476, Definition 18.2 and Proposition 18.3 on p. 477, Theorem 18.5 on p. 484. OAI26BSD Theorems 3.65, 3.75, 3.80 and 3.82 stand on pp. 88, 96, 102 and 107, and the scales of item 6 are in the proof of Theorem 3.82 (OAI26BSD line 5286).

### Adversarial pass

Vector-space computations test the lattice and linear-algebra law named; they do not model a whole roost.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(b) | first projection k² → k with U = k(1,0), V = k(1,1); inclusion k → k² with its retraction | Projection: out(U ⊓ V) = 0 against out U ⊓ out V = k; dim out(k²) = 1 against 2. Inclusion: both meets agree, dimensions 0 → 0 and 1 → 1. | the retraction is what excludes the wrong model | none |
| 1.3(b)(2), (5) | E = [2], variant patch f × id; P = Q, f = g = id, f′ = 0, g′ = id | (id + id) × id against 2·(id × id): second factor id against 2·id, difference −id. Inverse control: g′∘g = id holds, f∘f′ = 0 ≠ id, run(0) = 0 ≠ id on x ≠ 0. | both Checks true | none |
| 1.23 | a = b = diag(1,2), f = diag(1,0), b′ = diag(2,1); f(u) = (u,0), h(u,w) = u + w; scalars 1 and 2 | f a(1,0) = (1,0), b′ f(1,0) = (2,0). h b(0,1) = 1, a h(0,1) = 0. [f,g](a × c)(u,w) = u + 2w against u + w and 2u + 2w. | each hypothesis is needed | none |
| 2.4(a), (c) | log sizes 3 and 1; depth 2, k = 3, N = 1, ports = 11 | (3 + 1)/log 2 = 5.7708 ≤ 8. 4·24·3·8·121 = 278 784. | counts agree | none |
| 2.7 | x = 3 + ε, a = 3, y = 2 + ε′, b = 2; y = res(1/Ej_20) carried to 0 | xy − ab = 2ε + 3ε′ + εε′, tiny; the route's identity (x − a)y + a(y − b) = xy − ab. With b = 0: x/y represents Ej_20, a/b = 0. | product law and the b ≠ 0 control hold | none |
| 2.8 | four copies with cost 3 each; the top | 4·3 = 12 against 3 for a toll without the power; the pullback of ⊤ is the whole bare power, charge 0. | the chorus factor enters once | none |
| 3.9 | Ej_j = 2^(e^(j+1)) at j = 30; lock = 0 against lock = id | bits + 1 = e^31 gives 2^(e^31) = Ej_30. Kernel of (U, 0) is U; kernel of (U, id) is ⊥. | exact count; (c) depends on lock = 0 | none |
| 3.11(d) | R = 4, s = 1, c = 3, r = 2, t = 1000; R = −1 with c = 3 and with c = 2, s = 0 | 12 − 1 − 8 = 3 ≤ 4. R = −1, c = 3: −2 ≤ −1. R = −1, c = 2, s = 0: 0 ≤ −1 is false. | R ≥ 0 is needed and present | none |
| 3.12(d), (e) | x = 3, y = 2, g = −1/2 and g = 1; F = 10, a = 4, b = 1, r = 2, x = 1, y = 3; t = 2, amount 4, gain 80 | 1 ≤ 1/2 + 1/2; 1 ≤ 2 + 0; without the last term 1 ≤ 1/2 is false. Gain identity: both sides −1. 80/4 = 20 ≤ 10·2 = 20 ≤ 50·2. | both error terms needed; constants agree | none |
| 3.13 | f = id on X | The graph of id is the image of ⊤ under (id, id), a subobject of X × X; a coating of ⊤ in X alone does not live there. | the target canvas is needed | none |
| 3.14(a) | op = id and op = 0; band (1, 2) with thickness loft and with thickness 1 | f∘id = id∘f and f∘0 = 0∘f. μ_s = loft·log 2 ≥ loft/2 (log 2 = 0.6931), not moderate at basic; thickness 1 gives μ_s = 0.6931. | the width of μ_s is a real hypothesis | none |
| 3.15(a), (b) | characteristic 2; e = 10, n = 5 | In characteristic 2, id + id = 0 has the whole space as kernel. Exponents 10 − 10^21 against −5·10^9. log 2 ≤ 1 gives logSize(2) ≤ 1/n. | injectivity comes from the section map | none |
| 4.16(a) | k² with v = k(1,0), L = k(0,1), U′ = k(1,1), U = k²; then L = 0 | (U ⊓ v) ⊔ L = k², so the left side is U′; (U′ ⊓ v) ⊔ L = L. With L = 0 both sides are 0. Mathlib's law at x = L, y = U ⊓ v, z = U′ gives the route's identity. | L ≤ U′ is needed and assumed | none |
| 4.17 | the chain of scales | Q_400000000 ≤ Q_509999999 < Slack_600000000 ≤ Q_510000000 = Ej_0 < Ej_17 < Ej_50; a scope at EjS_50 would need EjS_50 ≤ EjS_17. | order as stated | none |
| 4.18(b) | dim obj(σ) = 4 with dim T = 2, 4, 0 | 2/4 = 1/2, 4/4 = 1, 0/4 = 0, all at most the rendered dimension 1; without the division 2 and 4 exceed 1. | the ratio is the normalized one | none |
| 5.19 | one family against two families | The source's witness is the one family roll z with both properties; (sound, scan) = (1, 0) and (0, 1) for two families give no witness. | ∀z ∃r with both conjuncts | none |
| 5.20 | k = 10^12 | 10^12 ≤ 10^12; the source fixes k before the filing, so the order is ∃k ∀z ∀p ∃d. | quantifiers as in the source | none |
| 5.21 | y = 1, y = 2; x = log y in the library's form | 1 ≤ C. 2 − 0.6931 = 1.3069 ≤ 1.4142·(1.6931)²·C = 4.0541·C. The library's bound C·exp(x/2)·(1 + x)² at x = log y is C·y^(1/2)·(1 + log y)². | the Check is true and P(1/2) is the library's statement; four inputs of the route have no accepted provider | R01 |
| planned PotentialGamesAndPriceOfAnarchy §1.4 | one player, Φ(0) = 1, Φ(1) = −1, L = 1, δ = 3, 3/2, 1; Φ(a) = −a on ℕ | δ = 3: 2 < 3 and −1 ≥ −2. δ = 3/2: one improving step, 1·(3/2) < 2. δ = 1: the hypothesis 2 < 1 fails, and so does the conclusion at o = 0. On ℕ the drop ⌈δ⌉ + 1 exceeds δ. | telescoping and the edge of (ii) hold | N01 |

### Library declarations opened at the pins

- Mathlib/Order/ModularLattice.lean: `sup_inf_assoc_of_le` reads (x ⊔ y) ⊓ z = x ⊔ y ⊓ z under x ≤ z, as the contract says.
- Mathlib/Algebra/Order/GroupWithZero/Basic.lean: `pow_lt_pow_right₀` asks 1 < a and m < n.
- Neither pinned library has a length category at a scale, a chute, a cable, a roost or an exact potential of a game (searched by structure and by object). The plan's pins equal the content repository's manifest.

### Duplication and ownership

No roadmap on main or in an open pull request states cables, shuttles, relays, carried residues or roosts. InterpolationAtRetainedPlacesPartIII §2.4 states the link relation with composition, products and tuples, and none of the copair, evaluation or inverse rules of 1.23, so the planned section 1.23 duplicates nothing; its owner is in an open pull request, and the README says where the section belongs, as the rule for such an entry asks. PotentialGamesAndPriceOfAnarchy on main has §§1.1–1.3 in its Layer 1, defines exact potentials for arbitrary strategy sets, proves its theorems on improvement paths for finite strategy sets only, and mentions no id 1.4. The planned §1.4 is therefore new, general, placed at the end of the right layer, and listed under that supplier as a section the package adds. No search of the open roadmaps finds a statement on δ-improvement paths. The filed text places this addition "at §1.2"; the end of the layer is where an addition goes.

Overlap check: read InterpolationAtRetainedPlacesPartIII, RestrictionSpacesOfStationsPartIII, RestrictionToSynchronizedIntervalsPartIII, VerticalFluxReductionPartII and InterpolationAtRetainedPlacesPartV (the other two closest-roadmap lists are empty). Shared objects and owners: links, repetitions and pullbacks of actions, Delivered as a statement: InterpolationAtRetainedPlacesPartIII; carts, spans, rolling families and the mesh law: RestrictionSpacesOfStationsPartIII; marquees and spreads: RestrictionToSynchronizedIntervalsPartIII; requests, validity, setups and the flux theorem: VerticalFluxReductionPartII; Delivered from its six hypotheses: InterpolationAtRetainedPlacesPartV. This roadmap cites each and owns none of them.

### Supplier order

Dependency check:

```text
candidate: RestrictionToSynchronizedIntervalsPartVIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
note: supplier VerticalFluxReductionPartIII of RestrictionToSynchronizedIntervalsPartVIII is not in the merge order; it must be inserted before RestrictionToSynchronizedIntervalsPartVIII
depcheck: 175 roadmaps, 1052 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The note concerns the merge order of the branch under review; at the board's main branch VerticalFluxReductionPartIII is in the order. The placement "after InterpolationAtRetainedPlacesPartV" is the third reason of R01.

Section check: 82 lines, all UNRESOLVED with "no roadmap has that name"; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Its last line:

```text
sections: 82 finding(s) against 2a6e76cc4d6b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

| supplier named | lines | what I found |
| --- | ---: | --- |
| HyperfiniteLengthCategories and its Parts II, III, V, VI | 4, 16, 21, 2, 1 | accepted designs at the board's main branch, in the merge order |
| VerticalFluxReduction, VerticalFluxReductionPartIII | 4, 1 | accepted designs at the board's main branch, in the merge order |
| RestrictionToSynchronizedIntervalsPartII, PartIV, PartVII | 9, 16, 4 | accepted designs at the board's main branch, in the merge order |
| SimultaneousArithmeticRealization | 3 | no accepted design, not in the merge order: R01 |
| GlobalAndLocalRegistersPartV | 1 | no accepted design, not in the merge order: R01 |

The citations of 5.21, resolved now:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.21 | SimultaneousArithmeticRealization §§3.15, 4.16 and 4.17 | only in three unaccepted submissions | yes, in each of the three | R01 |
| 5.21 | GlobalAndLocalRegistersPartV §6.16 | only in one unaccepted submission | yes | R01 |
| 5.21 | SimultaneousArithmeticRealizationPartV §5.24 | open pull request | yes: (c), Audience under WAPI and PrismAPI | it cites the definition of §3.15(e) too |
| 5.21 | InterpolationAtRetainedPlacesPartV §5.27 | open pull request | yes: (c), six hypotheses give Delivered under PrismAPI and WAPI | hypotheses (ii)–(iv) and (vi) are those of R01 |
| 5.21 | VerticalFluxReductionPartIII §4.18 | accepted design | yes: strictification and extraction give clauses (P) and (A) | clause (A) is what 5.20 applies |
| 5.21 | RankAndOrderOfVanishing §4.1 | open pull request | yes: P(σ) with one constant on [1, ∞) | (b) is the implication from the Riemann hypothesis |
| 5.19 | RestrictionToSynchronizedIntervalsPartVII §5.25 | accepted design | yes: roll(z), sound, sound scan | |
| 3.13–3.15 | RestrictionToSynchronizedIntervalsPartIV §1.1 | accepted design | yes: with a marquee, μ_s is a width for every plus slot; every live slot is a plus slot | |
| 1.1, 5.21 | GlobalAndLocalRegisters §5.15 | open pull request | yes: (d) defines a delivery, and the section names GlobalAndLocalRegistersPartV as the owner of its construction | |

The remaining citations were resolved in the previous round against the same heads; I re-opened those above.

### Headline theorems and the Lean file

The Summary's headlines are transport along a chute (Layer 1), validity and setup of the request (3.13 and 3.15), RebaseDone (5.19), the arrangement (5.20) and the closing statement (5.21). The design has no Lean file and plans one that states no theorem, every headline needing carriers (length categories, chutes, plates, requests) that neither pinned library has. That is right at the pins. There is nothing to probe for padding. Elaboration: not available (this lane does not elaborate).

Downstream use: RebaseDone, 4 clauses: rooted plain plates → RestrictionSpacesOfStationsPartIII §2.12(b); a rolling family → its §2.13(a); sound → its §2.13(b) with RestrictionToSynchronizedIntervalsPartVII §5.25(b); the sound scan of the same family → RestrictionToSynchronizedIntervalsPartII §4.12(b) with RestrictionToSynchronizedIntervalsPartVII §5.25(c).

Downstream use: Arranges from (i)–(v), 7 clauses: a real k ≥ 10^12 → Delivered, InterpolationAtRetainedPlacesPartIII §3.11(f); a filing with K0 = ★k and its stage → RestrictionToSynchronizedIntervalsPartII §§3.10 and 4.13; a roost with a valid request and a setup → 2.4, 3.13, 3.15; an answer and a hit → VerticalFluxReductionPartII §1.3(b) and 4.16(c); a sound family with the scan → 5.19; a dock on the filing's parameters → 4.18(f) with RestrictionToSynchronizedIntervals §6.17; album and history → RestrictionToSynchronizedIntervals §6.18 and RestrictionToSynchronizedIntervalsPartII §4.14(a).

Downstream use: the closing statement, 6 clauses: the rendering contract → RestrictionToSynchronizedIntervals §6.17; PrismAPI and WAPI → PressureLawsAndTaggedPacketsPartIII §§3.7–3.8 and 4.9 with PressureLawsAndTaggedPackets §2.1; Audience → SimultaneousArithmeticRealizationPartV §5.24(c), its definition having no accepted provider (R01); Hospitality, Uniform(K0) and P(1/2) → no accepted provider (R01); a delivery → no accepted provider (R01); Delivered, the flux theorem, the stackable test, RebaseDone → InterpolationAtRetainedPlacesPartV §5.27(c), VerticalFluxReductionPartIII §4.18, ExtractionOfGaussianFlags §3.14(e), 5.19.

### Filed text

Compared with the filed text of board issue 42334, section by section. The filed short numbers follow the family's text to the ids of the suppliers' headings.

| filed section | in the design | result |
| --- | --- | --- |
| §§1–3 | 1.1–1.3 | reworded; every clause, including both hypotheses of the inverse rule |
| §4 | 2.4 | reworded; the rig is stated for every ribbon that fits k, of which the filed chosen ribbon is one |
| §5 | 2.5 | reworded |
| §6 | 2.6 | corrected: F07 of an earlier round (the width of μ_s) |
| §§7–8 | 2.7, 2.8 | reworded; same hypotheses and constants |
| §9 | 3.9 | reworded; the regime clauses are given by the values that satisfy them (scale EjS_50, l = Ej_15) |
| §10 | 3.10 and the planned PotentialGamesAndPriceOfAnarchy §1.4(b) | reworded; the filed single-function form is kept beside the general one; the filed text names §1.2 as the place, the plan the end of that layer |
| §§11–12 | 3.11, 3.12 | reworded; 1000, 10, EjS_5, EjS_14, EjS_10 as filed |
| §13 | 3.13 | corrected: F08 of an earlier round |
| §14 | 3.14 | corrected: F01 of an earlier round (both widths in the evaluation clause) |
| §15 | 3.15, with 1.23 | reworded |
| §16 | 4.16 | reworded |
| §17 | 4.17 | corrected: C01 of an earlier round (two of the three clauses are fields of the ask) |
| §18 | 4.18 | reworded |
| §19 | 5.19 | reworded; status as filed |
| §20 | 5.20 | reworded; five hypotheses and status as filed |
| §21 | 5.21(a) | reworded; one hypothesis, status and every citation as filed, including the four of R01 |
| §22 | What the manuscripts state | moved; six items |

Filed text: 22 sections compared; departures: none.

The end goal of the filed "Why it matters for the library" opens the Summary, in the README's own words, with the three roadmaps named.

### Copyright, licences and scope

Wording: the fifteen sampled statements were set beside the library's declarations and docstrings, and five further passages (the Comparison of 2.7, the Check on the regime in 3.9, the route of 5.20, and items 2 and 6 of What the manuscripts state) beside OAI26lib, OAI26TSF line 23569 and OAI26BSD line 5286. Nothing shared beyond formulas and names of objects. Arrangement: the library has a module graph and no table of contents; the layers follow the Needs lines (2.5–2.8 need Layer 1; 3.11 needs 2.4, 2.8, 3.10; 4.16–4.18 need 3.11 and 3.12; 5.20 needs 3.13, 3.15, 4.16, 4.18), and files of three folders are mixed in Layer 3. Reuse: none.

Source independence: 20 passages compared with 3 sources, none shared; largest share OAI26lib, 22 of 22 Locator lines; contents compared with the module layout of OAI26lib and with Sections 17–18 of OAI26TSF: independent, the order of the layers being forced by their Needs lines.

Research link: 5.20 and 5.21 are the assembly that OpenAI (2026), formal library, ER/Desk/Finale.lean and ER/Production.lean, uses toward its statements on zeros and ranks of elliptic L-functions and finiteness of Ш; OAI26TSF §§17–18 and OAI26BSD Theorems 3.65–3.82 are the manuscripts' counterparts. Rests on the README Summary and those texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: all three sources are unrefereed texts of the OpenAI mathematics collection, whose library carries every headline (files read). Field: mathematics (length categories, number theory). Fit: the lowest rungs are the family's supplier designs.

## Beyond the filed text

Section 1.23 (the link rules the filed route of §15(d) uses, with a sum clause), clause 5.21(b), the general clauses (a) and (c) of the planned PotentialGamesAndPriceOfAnarchy §1.4, the Checks, the table of words with two meanings, and the supplier contracts.

## Not verifiable

- The four sections of R01 against an accepted text: there is none. I read them in unaccepted submissions only.
- Lean elaboration: not available in this lane, and the design has no Lean file. The formal library was read as text; nothing was built, so "no sorry" was not checked beyond the files read.
- Automatic checks set aside as false positives: the 78 UNRESOLVED lines that name the ten suppliers with accepted designs at the board's main branch. The four lines for SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV are not set aside.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "20eaaeeee05a5791bf8d083b1aee70c7812bba7d", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartVIII~5", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
