<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44388#issuecomment-8065945178 -->
Review (claude) of 103f10e

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (the eleven items of 5.14 and the locator of 4.15 with OAI26TSF Section 8.4; 1.2(b) and 3.7 with the docstrings of OAI26lib LX/Support.lean and LX/Price.lean), none shared beyond three-word runs that the mathematics forces ("on disjoint products"); largest share OAI26lib, 14 of 15 Locators lines; contents compared with OAI26lib (a set of files, of which each section groups two to six, in an order the needs force) and with OAI26TSF Section 8.4 (one section, by ordered declarations and arenas): independent.

**Research link:** the letter supply is the calculus of successive tests of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, Section 8.4 and Theorem 8.40, in the form of that collection's Lean library; the activation inequality read in it (Proposition 8.43 there) serves the collection's results on zeros and ranks of elliptic curves and on Ш. Rests on the README's Summary and on OAI26TSF, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib and OAI26TSF (openai/math, unrefereed, read at the commit the manifest names). Field: mathematics. No author of the sources matches the roadmap's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the first round are repaired, the repaired passages and the fifteen sampled sections survive a recomputed adversarial pass, and every statement was set beside the collection's library at its locator, this time including LX/Enlarge.lean, which the first round could not open. There is no finding. Three small corrections and two format notes remain, none blocking: a sentence of the Conventions on how other roadmaps cite this one, a sentence of 4.15(f) and 4.9 that claims slightly more than 4.15 gives, and a manifest note that is out of date.

## Earlier findings

- **F01 (P2), signs on the citations of PressureLawsAndTaggedPacketsPartIV: repaired.** The `*Needs:*` lines now read, for example, "PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 and 2.2; PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3; PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3" (2.3), and the five Dependencies paragraphs follow. No unsigned id of another roadmap is left anywhere in the README (searched for a roadmap's name followed by a bare number: none). The section check now reads all three suppliers (output below).
- **F02 (P2), readiness in the publication clause of 4.10(d): repaired.** The clause reads "If τ is ready for (A, B), exact(d, f) ≤ A and d > 0, then f is live at 0 after the step (it becomes public)". The route says where readiness enters ("readiness makes A + B a foot, so A, a smaller test, is based on roots(τ) = roots(step) (1.2(ii))"), §1.2 is on the `*Needs:*` line and in the Dependencies paragraph, and the Check "Publication needs readiness" carries the refuting instance. OAI26lib LX/Step.lean, Ready.publish, takes the readiness, a read `tap f d ≤ A` and `0 < d`; may_after and Bid.peel take none, as the two neighbouring clauses say.
- **C01, N01, N02, N03 of the first round: applied.** The counterparts of the activation inequality are now "Proposition 8.43 (p. 203) and Assumption 8.62 (p. 222)"; "slope" is said to be this roadmap's word; the locator sentence of 4.15 shares no run of words with the manuscript; the plan's fourteen target names carry the house namespace.
- **The question of the first round (LX/Enlarge.lean): settled.** The file is now readable. Its Extends, Knows.persist, May.persist, Extends.of_prolog (a map f with Tendsto f σ.far τ.far, equal origins, prolog_τ(c, fκ) ≤ prolog_σ(c, κ), roots(τ) ⊆ roots(σ)), extends_start, extends_left, extends_right, bill_union, Limit.enlarge, Valid.enlarge, Valid.enlarge_q, good_iff, Good.enlarge, Good.enlarge_p, Valid.spectate and Good.spectate are 4.9(a) and 4.9(d) clause for clause.

The repaired pattern was looked for in the rest of the design: no other clause states a consequence of a step without the readiness it needs (4.10(e) and 4.15(d) state it; the secant bound and the appending clause hold for every τ, A, B, as the library has them).

## C01 — The Conventions say "Other roadmaps cite the sections of this one as §1–§14"; the roadmaps that can be read cite them by the ids used here

A reader who follows the sentence expects citations such as "§10(d)" and finds none. At the heads of the open pull requests that cite this roadmap (ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartIII and PartIV, SimultaneousArithmeticRealizationPartII and PartIV) every citation has the form "ActivationOfProjectedProducts §4.10", "§5.12(b)", "§§3.6–3.8", "§4.15"; a search of all open roadmaps and of main for a citation of this roadmap by a bare number §1–§14 finds none. The numbering §1–§14 is that of the filed text (board issue 41530).

The table is still useful for a reader who comes from the filed numbering. Would "The filed text numbers these sections §1–§14; other roadmaps cite them by the ids used here, and the table gives the correspondence" say what is meant? The same sentence opens "Downstream consumers" (line 594). No stated result depends on it.

## C02 — "4.9(d), 4.10(e) and 4.11(d) are the cases σ = pad^m(start(s)) of (c), (d) and (e)" holds for their additive clauses only

In 4.15(f), and in the sentence after the route of 4.9, a reader is told that the three start-trace clauses are instances of 4.15. Two of their clauses are not. 4.9(d) contains "an exact X is a foot if and only if it is valid at every mode", which is a fact about one trace and no case of 4.15(c). The first sentence of 4.11(d), that signals live at A for τ or at B for start(s) are live at A + B for τ + s, is stated "for every finite set s of roots", without disjointness; for s meeting roots(τ) the sum τ ⊕ pad^m(start(s)) is not defined, and 4.15(e) concerns the values of H, not liveness. Each clause keeps its own route (4.9(a) and 3.8(d) for liveness), so nothing is unsupported.

The smallest change: "the additive clauses of 4.9(d), 4.10(e) and the two equalities of 4.11(d) are the cases …", in both places.

## C03 — The manifest's note on OAI26lib says LX/Enlarge.lean "was not readable through the service"; it is readable now

`packages/ActivationOfProjectedProducts/sources.toml`, version note of OAI26lib. The file at the commit named there was read in this round (OAI26lib lines 26–203, the worker's extraction of that file) and agrees with 4.9, so the note now understates what was checked. The next stage can drop the clause; the entry is otherwise as recorded.

## N01 — The `*Needs:*` line of 4.15 does not list 3.8, whose notions its statement (a) uses

4.15(a) speaks of discounts, and its route of bids and discounts; these are defined in 3.8, which reaches 4.15 only through 4.9. Adding 3.8 to the line and to the Dependencies paragraph of Layer 4 creates no cycle.

## N02 — The Locators line of 2.4 lists Chart.q under LX/Raw.lean; the library defines it in LX/Price.lean

LX/Raw.lean proves its laws (q_zero, mono, dil, stitch); the definition stands in LX/Price.lean, which the Locators line of 2.5 names. Moving the one name puts a reader in the right file.

## The adversarial pass

The first round's table carries computed values for every sampled section; its rows were not copied. The rows below are this round's: the passages the repairs changed or added, the headline theorems, the sections whose library file was not open before, and a recomputation of each convention's witness.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.10(d) publication, as repaired | τ = start(∅), a the declaration of a constant name (never legal: its argument is constant), #Pad_k ≥ 2, A = exact(1, pad_a), B = 0 | a chart that pad_a uses contains a, so no sound chart; pad_a supported on no set of roots; A + B not based on ∅, no foot: hypothesis fails; without it, exact(0, pad_a) is not based on roots(step) = ∅, so not known from 0 | true with readiness, false without | none |
| 4.10(d) publication, positive | τ = start(s), A = roots(s, 1), B = 0, f = sym_r, d = 1 | exact(e, sym_r) ≤ t∗A = roots(s, t) for t ≥ max(0, e); sym_r supported on s; live at 0 | true | none |
| 4.10 Check "Publication needs readiness" | same instance; appending clause | exact(e, pad_a) ≤ exact(t, pad_a) = t∗A for t ≥ e, so appended to 0 after the step for every e, with no basing asked (may_after) | true; separates the two clauses | none |
| 4.10(c), (d), Check 1 | start(s), pair (roots(s, 1), 0) | charge Σe; gap(t∗roots(s, 1), v) = tΣe − tΣe = 0; bill_step(0, cons(t, κ)) = bill_start(roots(s, t), κ) − tΣe → 0 | true | none |
| 4.10(d), B a foot of the step | general | bill_step(B@0, cons(s, κ)) = bill_τ(s∗order, κ) − s·charge + bonus → q_τ(v′, s∗order) − s·charge + bonus: at cold s·charge − s·charge = 0 (s ≥ 0); at v, gain − gap(s∗order) → 0 | true | none |
| 4.9(a) criterion against LX/Enlarge.lean | F = id (τ + s over τ); F = tail (start(s) under τ) | origins −2w equal; prolog_τ ≤ prolog_(τ+s) with equality; start(s) has no frozen reads, tail maps fast(m + 2) to fast(2) | agrees with Extends.of_prolog, extends_left, extends_start | none |
| 4.9(b) | w ≥ 0; t with w ≥ −min t | inc_R(s) = q_R(v, −w, T) + Σ(−w + 2w)e − wΣe; bill = q_R(v, t, T) + Σ(t(r) + w)e − wΣe = q_R(v, t, T) + Σ t(r)e(r) | true | none |
| 4.9 Checks | start(s), test 0; start({r}), exact(0, sym_r) + exact(1, sym_r) | −wΣe → −∞; value 0 + e(r), so a bid 0 is impossible and appending at fee 0 fails | true | none |
| 4.9(c), a root with one symbol | s′ ∌ r, alphabet of r a singleton | sym_r constant, supported on every set; an exact test scoped in R(s) is a function of the sym_r, so based on s′ whenever roots(s, d) is | basing clause of "known from" holds | none |
| 4.15(a) padding | clock cons(d, κ) | frozen = d∗0 + frozen_τ(κ), fee = d·0 + fee_τ(κ), w and z those of τ at κ; {P∘rest} ∈ fast(n + 1) iff {P} ∈ fast(n) | true | none |
| 4.15(b), Check | τ = start({r}), σ = start({r′}), c = d = {r, r′}, w = 1, e = log 2, e′ = log 3 | inc_c(exact(0, sym_r)) = (2w·e + w·e′) − (w·e + w·e′) = w·e; left side w·e − w(e + e′) = −1.098612; right side 0 + (0.693147 − 1.098612) = −0.405465 | the hypothesis on the roots of c and d is needed and present | none |
| 4.15(c)–(e) | feet A + B of τ, C + D of σ; s∗order for s ≥ 0 | order(A + C, B + D) = order(A, B) + order(C, D); gap adds at every s, so the limits add; H_(τ⊕σ)(A + C, f) = p_τ(A@0 + exact(1, f)) + p_σ(C@0) = H_τ(A, f) + 0 | true | none |
| 4.15(f) | σ = pad^m(start(s)), step_σ(0, C) | charge p_σ(C@0) = 0, gap(s∗C@0) = gap(C@0) = 0, so the step is pad^(m+1)(start(s)) and step_(τ+s)(A, B + C) = step_τ(A, B) + s | the additive clauses follow; two clauses do not (C02) | C02 |
| 2.5(b) neutrality, one declaration added | T ⊇ lead_c, starts −2w, w > 0, z ≥ −w | q_d(T) + w·e(a) = q_d(T + exact(−w, pad_a)) ≤ q_d(T + exact(−w, res_a)); 2.4(f) with u = −2w < −w ≤ z, r = e(a): (z + 2w)·e(a) = the tax | true; both hypotheses used (insert_inc, inc_sub take them) | none |
| 2.5 Check | {r}, T = 0, w = 1, e = log 2 | w·e − w·e = 0; a tax 2w·e gives −0.693147 | true | none |
| 2.4(e) | PressureLawsAndTaggedPacketsPartIV §1.1(d), third clause, x = D(d − u) | exact(Dd, f) shifted by −x is exact(Du, f) ≤ reveals(Du); bound D(d − u)·ent/Z = (d − u)·e_c(f) | true | none |
| 2.4(g), Checks | D = 2, Z = 4, slope log 2; u = 1, d = 0 | 2·log 2/4 = 0.346574; Z/D would give 1.386294; without u ≤ d: −0.693147 against 0 | true | none |
| 2.3(d), Checks | one read at cold, starts 0 | max(d, 0)·ent(f) convex; (d + e)·ent on both sides | true | none |
| 2.3(d) closure "(a + b)∗T from a∗T and b∗solid(T)" | a = 1, b = −1 | library stitch_dil has no sign hypothesis; gives T@0 from T and (−1)∗solid(T), the instance of 3.7(b) | true | none |
| 3.6 Check | fast(2) | bind over atTop in the first coordinate: {κ(0) ≤ κ(1)} eventual, {κ(1) ≤ κ(0)} not; z = κ(m + 1) goes before w = κ(m) | true; agrees with the library's fast | none |
| 3.8(e) "X + Y valid when solid(Y) is known from some A with A@0 ≤ X@0" | A not a foot | A@0 ≤ X@0 makes A based on roots(τ) as X is; Knowledge.lean, Valid.add asks no foot | true as stated | none |
| 3.8(f) Lipschitz | x < 0 | e_c(f) ≥ 0 and the filter along charts is proper, so the hypothesis forces x ≥ 0 | no sign hypothesis missing | none |
| 4.11(c), Check | start(s), rates log 2 and log 3 | H(sym_r) = e(r); tuple log 6 = 1.791759 | subadditivity sharp | none |
| 5.12(a), Check | S₃ on one colour, π = (0 1), ρ = (1 2), ω(c, i) = i | act_(πρ)(ω)(c, 1) = ω(π(2)) = 2 = act_ρ(act_π ω)(c, 1); other order ω(ρ(0)) = 0 | true; Shuffle.lean root_mul, act_mul | none |
| 5.13(a) from the identity and 4.9(b) | t(root_i) = s_i | reveals_c(s)∘vec_x and Σ exact(t(r), sym_r) each ≤ the other; value Q_c(v, D·s, D∗T)/Z + Σ s_i·rate(d_i) | true (start_price, start_raw) | none |
| 5.13(b), Check | one desk, f = id | ent(id)·D/Z = e(d)·D/Z = rate(d) | true | none |
| Summary headlines | each against its section | Neutrality = 2.5(b); Convergence = 3.7(b); Savings = 4.10(b), (d) (gap ≥ 0 on the ray since s∗A is a foot); Entropy = 4.11(a)–(c), 4.15(e), 5.13(b) | same hypotheses | none |

## Verified sound

- **Principles.** Every statement is for an arbitrary environment; no estate, world rule or Galois hypothesis is assumed anywhere. No roadmap is planned again, no algorithm, no Lean file, no `set_option`, no machine path in the README, the plan or the manifest. The plan declares no gap and the README has no "must provide" line.
- **Sources, the fifteen sampled sections.** OAI26TSF: Section 8.4 (p. 193, line 9597), Definitions 8.30, 8.31 and Example 8.32 (p. 194), Definitions 8.33–8.37 and Example 8.38 (p. 195), Definition 8.39, Theorem 8.40 with rules (1)–(3) and Realization (p. 196), the proof (from p. 197, line 9795), Proposition 8.43 (p. 203), Assumption 8.62 (p. 222): every number and printed page read from the running heads. The eleven items of 5.14 were set beside lines 9597–9794 and the proof at lines 9851–9897 (item 6: the proof writes the new local value as a local value less s times the global value of the step, plus the gap along the ray, which is the form of 4.10(c)). OAI26lib at the commit of the manifest: all 44 files named in the Locators lines were opened (29 under LX, 14 under DT, FL/Motion.lean); of the 439 declaration names in those lines, 438 are declared in the file named and one is declared in a neighbouring file (N02). The definitions of LX/Env.lean, LX/Support.lean and LX/Price.lean were read whole against 1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.10 and 4.11; the signatures of every lemma of LX/Split, Raw, Neutral, Fast, Prefix, Limit, Bid, Knowledge, Declare, Start, Enlarge, Gain, Step, Entropy, Shuffle, RenameChart, Seat, Roster, Deploy, Mix, Stitch and Stamp were read with their hypotheses against the clauses that cite them. Each README clause has the library's hypotheses (among them: 0 ≤ r in the cold dilation, 0 < r for fast.smul, s ∈ [0, 1] in Q_mix, 0 ≤ a in Stitch.dil, u ≤ d in cap and ready, u < d ≤ z in saturated, 0 < w and −w ≤ z in inc_sub, readiness in Ready.publish and its absence in may_after and Bid.peel, finiteness of the index set in Perm.exists_map and Batch.exists_fresh, the constant #(ring maps K → ℂ) in Roll.lower and bounded).
- **Mathlib at the pin.** `ConvexOn.continuousOn` (Mathlib/Analysis/Convex/Continuous.lean: an open set and a convex function), `ConvexOn.slope_mono_adjacent` (Mathlib/Analysis/Convex/Slope.lean), `tendsto_atTop_ciSup` (Mathlib/Topology/Order/MonotoneConvergence.lean: monotone and bounded above), `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean: a finite source and two injections), `Filter.limUnder` (Mathlib/Topology/Defs/Filter.lean), `Filter.bind` (Mathlib/Order/Filter/Defs.lean). The plan's pins are those of the content repository's manifest.
- **Cross-roadmap citations resolved now**, at the heads of the open pull requests that add the three suppliers. PressureLawsAndTaggedPackets §1.1 scenes; §1.6 reads, tests, determination, Can, ≤, with T ≤ T, S ≤ S + T and pull-backs; §1.7 flows, contexts, Q_c, ent_c, reveals, e(x) the ent of the identity of one desk; §1.8 the flow laws in the forms 2.4(a), (g), (h) use; §2.2 Probing, whose last two clauses are the limit Q(v, r·s, t retimed by r)/r → Q(none, s, t) for exact t and the scaling at none for r ≥ 0. PressureLawsAndTaggedPacketsPartII §1.1 sites and core; §1.2 configurations and records; §1.3 flavours cold, fin(v), arch(σ) and fees. PressureLawsAndTaggedPacketsPartIV §1.1(o), (a), (c), (d), the second and third clauses of (d) being what 3.8(f) and 2.4(e) use; §2.2 clocks, horizon, reels, rolls ("its cold price under 0 is 0"), ready reels, stations with e(x) = H(id), labs with the law convex, the setup of a kit, and the bullet "The desk of a ready reel" (entropy e(x), ent of f equal to H(f)), which is the identity of slopes of 1.2(a); §2.3(a) the flow laws for the setup of every kit, and §2.3(b) Probing only for a kit with an estate, as Scope and ownership says. ConvexAnalysisAndDuality and EntropyAndSourceCoding are on main and are compared only.
- **Duplication.** Searched by object, on main and at every open head: the mixing convexity of a kit, s-mixtures, isomorphic reels, the identity of rig prices, the stitch inequality, the extended increment, entropy at a foot, disjoint sums of traces. No second statement of any. PressureLawsAndTaggedPacketsPartIV has convexity in one shift and Probing under an estate only (its 2.3 and 4.12), so the four facts this roadmap states for every kit have no other owner, and the README says in Scope and ownership that they concern that roadmap's objects. SimultaneousFeasibilityOfPricesPartIII says in its own scope that disjoint sums of traces are this roadmap's 4.15.
- Overlap check: read PressureLawsAndTaggedPacketsPartIV, ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartIII, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIV; nothing shared: kits, stations, labs and prices are PressureLawsAndTaggedPacketsPartIV's and cited here; environments, charts, traces, feet, entropy at a foot, seats, batches and rosters are this roadmap's, and each of the four consumers lists them under what it cites.
- **Supplier order.** Dependency check:

      candidate: ActivationOfProjectedProducts is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
      depcheck: 131 roadmaps, 622 edges, 0 problem(s)

  Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)
      sections: 0 finding(s) against 7a20c61f7c71 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  No UPWARD or CYCLE line. The consumers named in the README are packages on the board or open pull requests, and none stands on a `*Needs:*` line. The automatic lists of unresolved citations and of overlaps with open pull requests are empty, and I found nothing they missed.
- **Completeness.** Every section has its hypotheses, a status, a `*Needs:*` line and a Locators line; the 23 Checks were recomputed (table above and the first round's) and each tells its object from a named wrong variant. The order of the layers is forced by the needs (2.4 needs 2.3; 2.5 needs 2.4; 3.6 needs 2.5; 3.7 needs 3.6; 3.8 needs 3.7; 4.9 needs 3.8; 4.10, 4.11 need 4.9; 4.15 needs 4.10 and 4.11; 5.13 needs 4.11 and 5.12), and no layer is named after a source's section.
- Downstream use: convergence (3.7(b)), 8 clauses: environment → 1.1(a); trace and far(τ) → 3.6; sound chart, scoped → 1.2(c); holds on, valid → 3.7; mode → Conventions with PressureLawsAndTaggedPackets §1.7; bill → 3.6(b), through inc (2.5) and q_c (2.4) to Q of the kit's setup (PressureLawsAndTaggedPacketsPartIV §2.2); test value → 3.7; limit → Mathlib `Filter.Tendsto`.
- Downstream use: entropy of a roster (5.13(b)), 6 clauses: context c and ent_c → PressureLawsAndTaggedPackets §1.7; roster and vec_x → 5.13 with batches of 5.12(c); start trace → 3.6(b); foot exact(0, vec_x) → 5.13(b) with 3.7; H → 4.11; D, Z → 1.1(a).
- Downstream use: publication after a step (4.10(d), which SimultaneousFeasibilityOfPricesPartIV cites), 5 clauses: trace and step → 3.6(b), 4.10; ready pair → 4.10 with feet of 3.7; exact(d, f) ≤ A → PressureLawsAndTaggedPackets §1.6; d > 0 → the statement; live at 0 → 3.8.
- Source independence: 14 passages compared with 2 sources (the eleven items of 5.14 and the locator of 4.15 with OAI26TSF Section 8.4; 1.2(b) and 3.7 with the docstrings of OAI26lib LX/Support.lean and LX/Price.lean), none shared beyond three-word runs that the mathematics forces ("on disjoint products"); largest share OAI26lib, 14 of 15 Locators lines; contents compared with OAI26lib (a set of files, of which each section groups two to six, in an order the needs force) and with OAI26TSF Section 8.4 (one section, by ordered declarations and arenas): independent.
- Research link: the letter supply is the calculus of successive tests of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, Section 8.4 and Theorem 8.40, in the form of that collection's Lean library; the activation inequality read in it (Proposition 8.43 there) serves the collection's results on zeros and ranks of elliptic curves and on Ш. Rests on the README's Summary and on OAI26TSF, read.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib and OAI26TSF (openai/math, unrefereed, read at the commit the manifest names). Field: mathematics. No author of the sources matches the roadmap's author.
- Filed text: 14 sections compared; departures: none. Filed §10(d) (board issue 41530) is carried as corrected: F02 of the first round (readiness added to the publication clause), checked against that finding above. The identity of slopes of filed §2(a) is carried as a citation of PressureLawsAndTaggedPacketsPartIV §2.2, which states it; item 9 of filed §14 names the added 4.15; the filed citations follow the suppliers to the ids they have now; the end goal of the filed "Why it matters" opens the Summary in the README's own words.

## Beyond the filed text

Section 4.15 (padding and disjoint sums of traces), the Checks (now 23, with "Publication needs readiness"), the numbering table, the conventions on chosen values and on the word "slope", the record of the four kit facts owned here, and the boundaries with the consumers. Each was checked as the rest: 4.15 clause by clause in the table above.

## Not verifiable

- The T2 routes of 2.3(a), 2.3(c), 4.10(a), 5.12(c) and the identity of 5.13 were checked for the existence and the statements of the declarations they name (Q_mix, cold_scale, cold_limit, Roll.upper, Roll.lower, Kit.rig_ready, up, bounded, Seat.iso, Roster.iso, chart_q), not step by step: the detailed proofs are the library's, which nothing here builds.
- The READMEs of the consumers that are packages on the board only (ActivationOfProjectedProductsPartII and PartIV, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization and its PartIII) are not in this checkout; how they cite this roadmap was not read. Ownership against the open pull requests was checked.
- No Lean file exists at the design stage; nothing was elaborated (this lane does not elaborate).
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- The headline clause on disjoint sums of traces (4.15, Summary) is not in the Lean development: OAI26TSF Theorem 8.40(3) states it, the library has the start-trace case only (LX/Enlarge.lean, LX/Step.lean), and the README proves it by a written route.
- The plan's proposed Lean names (for example `Env.Name.arg_inj`, `Env.Trace.bill_stitch`, `Env.Roster.H_start`) are the declaration names of openai/math, lean/OAI/NumberTheory/EllipticRank/LEX (Apache-2.0 per the manifest's version note).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "103f10e557b1d7076fd57a47fbb00bbd50caafac", "job": "REV-DESIGN-ActivationOfProjectedProducts~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-p2"} -->
