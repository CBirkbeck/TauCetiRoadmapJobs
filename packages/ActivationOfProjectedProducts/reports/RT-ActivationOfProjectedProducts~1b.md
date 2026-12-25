<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45319#issuecomment-8068993967 -->
Red team round 1 pass b (claude) of 3468cce

Verdict: needs_changes

**Source independence:** 16 passages compared with 2 sources (11 items of 5.14, the locator sentence of 4.15 and the Summary against OAI26TSF Section 8.4; the definitions of 1.1, 1.2 and 3.6 against the docstrings of LX/Env.lean, LX/Support.lean and LX/Price.lean), none shared beyond what the mathematics forces; largest share OAI26lib, 14 of 15 Locators lines; contents compared with OAI26TSF Section 8.4 (the library is a set of files with no table of contents): independent, 5.14 lists eleven differences of organisation, and the order of the layers is forced by the `*Needs:*` lines (2.5 on 2.4 on 2.3; 3.7 on 3.6; 4.10 on 4.9; 5.13 on 5.12).

**Research link:** the letter supply is the calculus in which OpenAI (2026), Theorem 8.40 and Proposition 8.43 of OAI26TSF, state and prove the activation inequality used in that collection's proofs on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF Section 8.4.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, Lean, unrefereed, verified in the worker's copies), which carries every headline except the disjoint-sum clause 4.15, stated in OAI26TSF Theorem 8.40(3). Field: mathematics (number theory). No author's name matches the pull request's.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The generator of the stitched tests in 2.3(d) is written with a triple (d, ℓ, f) that the Conventions introduce only for probe reads, so the class as defined contains no exact read of a non-constant signal, and the Check of the same section and the routes that stitch exact tests do not follow from it

   A reader who takes the definition as written gets a smaller class than the one every later section uses, and an implementer cannot tell which is meant. In 2.3(d) (README line 137) the stitched tests are the least class that "contains {(d + e, ℓ, f)} whenever X can read (d, ℓ, f) and exact(e, f) ≤ Y", contains 0 and is closed under sums and smaller tests. The only place that says what a triple (d, ℓ, f) is, the Conventions bullet on tests (line 36), writes it for a probe read with label ℓ ("solid(T) replaces each probe read (d, ℓ, g) by exact(d, g)"), and PressureLawsAndTaggedPackets §1.6 also writes the triple for probes only. With ℓ a probe label, every generator is a probe read. A sum of probe reads has no exact read, so by the definition of ≤ in PressureLawsAndTaggedPackets §1.6 it determines only constant maps, and the class contains exact(s, f) for constant f alone. On that reading:

   - the second Check of 2.3 (line 156), "exact(d + e, f) is stitched from exact(d, f) and exact(e, f)", is false for every non-constant f;
   - the route of 3.6(ii) (line 264), which stitches prolog(κ + y), a sum of exact reads, from prolog(κ) and prolog(y), has no generator to use, and with it 3.7(b), 3.8(a) and 4.10(b) ("(a + t)∗A is stitched from a∗A and t∗A" for an exact A).

   The intended object has a generator for reads of both kinds. In OAI26lib, LX/Stitch.lean, the constructor `give` of `Stitch` (extraction lines 21–26) takes a band, which is the exact kind or a probe label, and `Stitch.tap` (lines 59–62) is the exact case that the Check uses. SimultaneousFeasibilityOfPrices §1.21 at its head words the same generator as "the read (d, ℓ, f) of the map f, exact or with probe label ℓ". The route of 3.7(b) here already uses the triple for an arbitrary read of T.

   The smallest repair is one clause in 2.3(d): "contains the one-read test (d + e, ℓ, f) whenever X can read (d, ℓ, f) and exact(e, f) ≤ Y, where (d, ℓ, f) is a read of either kind (ℓ a probe label, or the exact kind, for which the read is exact(d, f))". Tested on the instance above: with X = exact(d, f) and Y = exact(e, f), X can read exact(d, f), exact(e, f) ≤ Y, so the generator is exact(d + e, f), and at cold with starts 0 both sides of the stitch inequality are (d + e)·ent_c(f), as the Check says. This states the filed section 3(d) (board issue 41530) precisely where it is informal; it is no departure.

**Summary.** One finding (P2), on the definition of stitched tests in 2.3(d); two small corrections and two format notes, none blocking. Every other statement, Check, supplier citation and locator that I could test holds. `Suggested.lean` declares nothing, and no headline is statable at the pins.

## C01 — In 2.3(a) the letters a, b stand both for the real shifts of the triples of a mixture and for the starts of the inequality

In 2.3(a) (line 131) an s-mixture is a sum of triples (R shifted by a, R shifted by b, R shifted by (1 − s)a + sb) with a, b real, and the next sentence gives the inequality "for starts a, b". The two pairs are unrelated: each triple has its own shifts, and the starts are families indexed by the desks. The uses confirm it (2.3(b) takes the shifts xt, yt with the starts x·b, y·b; the first Check takes the shifts x, y with the starts 0; OAI26lib LX/Mix.lean, `Q_mix`, quantifies the starts separately). A reader can take the statement to be only for starts equal to the shifts. Other letters for the starts (say starts g, h) remove the doubt.

## C02 — The Locators line of 4.9 names no declaration for clause (d), though the file is readable and has them

The line (line 375) cites LX/Enlarge.lean only for "the extension of traces and its criterion". Clause (d) is that file's `bill_union`, `Limit.enlarge`, `Valid.enlarge`, `Valid.enlarge_q`, `good_iff`, `Good.enlarge`, `Good.enlarge_p`, `Valid.spectate` and `Good.spectate` (I read their statements in the worker's copy; they agree with (d) clause by clause). As it stands a reader looks for (d) in LX/Start.lean, where it is not. Would name them.

## N01 — The route of 5.12(c) speaks of good configurations and flavours, and the `*Needs:*` line of 5.12 lists neither PressureLawsAndTaggedPacketsPartII §1.2 nor §1.3

They reach 5.12 only through PressureLawsAndTaggedPacketsPartIV §2.2. Listing PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3, as 4.10 does, would match the route; it creates no cycle.

## N02 — The numbering bullet of the Conventions speaks of "the target statement of this roadmap"

A reader of the roadmap repository has no such document. "Other parts of the family number these sections §1–§14" (the wording PressureLawsAndTaggedPacketsPartIV uses for its own table) says the same without it.

## The adversarial pass

`Suggested.lean` has no declaration, so the table has README targets only. Values are in the README's notation; "lib" is OAI26lib at commit 25d68c0, read in the worker's copies.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(i) names of one level | level n and n + 1 with a constant map; two first names | constant name at both levels has the same argument; Ω → Levels(n) is onto (every alphabet nonempty), so equal arguments give equal names; lib `First` quantifies over names of the same kind | holds; "same level" needed | none |
| 1.1(ii) | c = ∅; c of roots only | f uses ∅ iff constant, level-0 constant name; Levels(0) is the root symbols | holds | none |
| 1.1(iii) intersections | u, v, point equal to x on u and y elsewhere | agrees with x on u, with y on v | holds | none |
| 1.2(i) | {a} alone; ∅; two sound charts with roots in disjoint sets | arg_a would use {a} ∩ (level ≤ n) = ∅, so constant, illegal; intersection sound with no root, so empty | holds | none |
| 1.2 Check, finite use is not support | illegal a, #Pad ≥ 2 | two points differing at a only have different pads, so every chart pad_a uses contains a | holds | none |
| 2.3(a)–(d) | route of (d): w > 1, p = 1 − 1/w | (1 − 1/w)(d/p) + (1/w)(we) = d + e; starts (1 − 1/w)(a/p) + (1/w)(wb) = a + b; lib `Q_mix`, `mix_stitch`, `limit_widen`, `Q_stitch` have these hypotheses | holds, given R01's reading of the generator | R01, C01 |
| 2.3 Check 1 | d ≤ 0; d ≥ 0 | exact(d, f) ≤ reveals(0), cost 0; cold scaling gives d·ent | max(d, 0)·ent, convex | none |
| 2.3 Check 2 | cold, starts 0 | left (d + e)·ent, right d·ent + e·ent | equal; false if ℓ is a probe label only | R01 |
| 2.4(e) | PressureLawsAndTaggedPacketsPartIV §1.1(d), third clause, u := exact(Dd, f∘emb), x = D(d − u) | shifted by −x it is exact(Du, ·) ≤ reveals(Du); bound D(d − u)·ent/Z = (d − u)·e_c(f) | holds | none |
| 2.4(f) | z = d; z > d | "≤" needs z − u ≥ 0 and e_c(f) ≤ r; slope on [u, d] ≥ r, so on [d, z] | holds | none |
| 2.4(g) | c = ∅; u = 1 > d = 0 at one spot; D = 2, Z = 4, slope log 2 | no desk; exact(0, ·) ≤ reveals(D), value 0 against (0 − 1)·e(p) = −0.693147; 2·(log 2)/4 = 0.346574 against 1.386294 | Checks hold | none |
| 2.5(b) neutrality | ∅ ⊆ {r}, w ≥ 0 | q = (−w + 2w)·e(r) = w·e(r), inc = 0 = inc_∅; with tax 2w·e(r): −w·e(r) | holds; lib `inc_sub` has 0 < w, −w ≤ z, T scoped in c | none |
| 3.6(a) fast(n) | n = 2, the sets κ(0) ≤ κ(1) and κ(1) ≤ κ(0); horizon ≤ fast(n) by induction with tick(h) = h | first eventually true, second not; a set of fast(n + 1) has its sections in fast(n) ⊆ horizon for all large d, so slow-most d | holds; lib `fast` is ⊤ and `atTop.bind` of the images under cons | none |
| 3.6(i)–(v) | step trace row order | r_0 at κ(0) outermost, w = κ(m), z = κ(m + 1) innermost; lib `tapsAt`, `Trace.w`, `Trace.z` | holds | none |
| 3.7(b) | β at the clock 0; infimum argument | bill(T@0, κ) ≤ bill(T, κ) + β; bill(T, κ) ≤ bill(T, y) + o(1) | holds; lib `converge_bill` | none |
| 3.7 Check, 4.9(b) | start(s), roots(s, d); start(∅) | inc_R(s) = q_R(s)(v, −w, T); bill constant q_R(v, t, T) + Σ t(r)e(r) once w ≥ −min t; value d·Σe(r); for s = ∅ the test 0 is a foot (lib `good_nil`) | holds | none |
| 3.8(b) sums over a common Y | X, Y against Z | bill(X + Y + T) ≤ bill(Z + Y + T) + x ≤ bill(Z + Z + T) + x + y, and Z + Z ≤ Z | holds | none |
| 4.9 Checks | start(s), Σe(r) > 0, test 0; start({r}), exact(1, sym_r) from exact(0, sym_r) | bill = −w·Σe(r) → −∞; value of exact(0) + exact(1) is 0 + e(r); Lipschitz fee (1 − 0)·e(r) | hold | none |
| 4.10(a) | constant b | (#(K → ℂ)·fees + P_v(0))/Z; lib `bounded` uses card (Arch K), and Arch K is the set of ring maps K → ℂ | holds | none |
| 4.10(b) | 0 ≤ a ≤ a + t | gap((a + t)∗A) ≥ (a + t)p(A) − q(v, a∗A) − t·p(A) = gap(a∗A) | holds | none |
| 4.10(c), (d) | start(s), A = roots(s, 1), B = 0; illegal a, τ = start(∅), A = exact(1, pad_a) | charge Σe(r), gaps 0, bill_step(0, cons(t, κ)) → 0; A not based on ∅, so not ready, pad_a not live at 0; lib `Ready.publish` takes readiness, `may_after` does not | holds as corrected | none |
| 4.11(a)–(d) | d = 0; constant f; start(s) with t = indicator of r; t ≡ 1 | p(A@0) = 0; H = 0; H(sym_r) = e(r); tuple Σe(r) (the two tests are ≤ each other), log 2 + log 3 = log 6 = 1.791759 | holds | none |
| 4.15(a) padding | cons(d, κ) | frozen d∗0 + frozen_τ(κ), w = κ(m), fee + d·0; a set {P∘rest} is in fast(n + 1) iff P is in fast(n) | holds | none |
| 4.15(b) bills add | τ = start({r}), σ = start({r′}), c = d = {r, r′}, X = Y = exact(0, sym_r) | left −w·e(r′) = −1.098612, right w·e(r) − w·e(r′) = −0.405465 at w = 1, log 2, log 3 | the hypothesis on the roots of c, d is needed | none |
| 4.15(d) | rows, charge, earnings of both sides | row (A + C, charge_τ + charge_σ); earnings earned_τ + earned_σ + gain_τ + gain_σ | equal entry by entry | none |
| 4.15(f) | m = 0; σ = pad^m(start(s)), pair (0, C) | pad^0 = start(s); charge p(C@0) = 0, gaps 0, step_σ(0, C) = pad^(m+1)(start(s)) | holds | none |
| 5.12(a) action | π = (0 1), ρ = (1 2), ω(c, i) = i, at (c, 1) | act_(πρ) gives 2, act_ρ∘act_π gives 2, act_π∘act_ρ gives 0; lib `act_mul` | holds | none |
| 5.12(b) | act_π∘emb_(πc) at p ∈ c | x_(πp) on both sides | holds | none |
| 5.12(d) | x, y avoiding s | lib `Perm.exists_map_avoiding`; Mathlib `Equiv.Perm.exists_extending_pair` takes two injections from a finite type | holds | none |
| 5.13 identity, (a)–(d) | one desk, f = id; s = 0 | H = ent(id)·D/Z = rate(d); lib `Roster.atQ`, `start_price`, `H_start` have these forms | holds | none |
| 5.14 items 1–11 | OAI26TSF Section 8.4 | each item read against Definitions 8.30–8.39, Theorem 8.40 and the opening of 8.4 (ultrafilter for t, a separate one for the ordered scales: OAI26TSF line 9604) | true of the source | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, open head | yes | scenes |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, open head | yes | costs over (S, K), flavours cold, fin(v), arch(σ), fees |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | yes | kits of C, stations, ready reels |
| 1.2 | PressureLawsAndTaggedPackets §§1.6 and 1.7 | yes | yes | Can and ≤ through determination; contexts, Q_c, ent_c, e |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | API "the desk of a ready reel": entropy e(x), ent of f equal to H(f) (the identity of slopes) |
| 2.3 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 and 2.2 | yes | yes | flow law mono; the last two clauses of Probing are the cold limit and the cold scaling |
| 2.3 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3 | yes | yes | configurations, Mix_t, goodness; costs |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 | yes | yes | lab law convex, mounted price, lab's price; 2.3(a) for every kit, 2.3(b) only with an estate |
| 2.4 | PressureLawsAndTaggedPackets §1.8 | yes | yes | empty, mono, prod, reindex, ready |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (d), third clause, with x = D(d − u) |
| 3.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | clocks, cons, horizon with tick(h) = h, slow finer than atTop |
| 3.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (d), second clause, with x = D(b − a) |
| 4.10 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes | core(r) = (r, 0); record(p, f), goodness (sizes ≥ 0, so a configuration of records is good); fees total over sensors |
| 4.10 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 | yes | yes | (c) shift invariance; prices of rolls, cold price under 0 is 0 |
| 5.12 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reindex |
| 5.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | reels, ports, shots, ready reels, stations |
| 5.13 | PressureLawsAndTaggedPackets §1.7 | yes | yes | reveals, ent_c |
| 5.13 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 | yes | yes | (a) reads below reveals cost nothing; the rig |

The comparisons ConvexAnalysisAndDuality §2.4 (Recession functions) and EntropyAndSourceCoding §1.1 are on main under those numbers; neither is on a `*Needs:*` line.

## Checks run

Dependency check: 132 roadmaps, 632 edges, 0 problems; no UPWARD, CYCLE or `moved:` line. The merge order has ActivationOfProjectedProducts directly after PressureLawsAndTaggedPacketsPartIV, its last supplier.

Section check: it read PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIV at the heads of the open pull requests that add them, and reports 0 findings (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line).

## Verified sound

- Declarations read: 0 (the file declares nothing); its module docstring read whole. Headlines listed from the Summary: neutrality (2.5(b)), convergence (3.7(b)), savings and steps (4.10(b), (d)), entropy at a foot (4.11(a)–(c), 4.15(e), 5.13(b)). None is statable at the pins: neither library has scenes, costs over a scene, reels, labs, kits or tests (I searched the pinned Tau Ceti for reels, kits and stations: only probability files on stationarity match). The docstring names each with the carriers it lacks. No padding, no `set_option`, no sorry'd data. The four Mathlib names the routes use exist at the pin: `ConvexOn.continuousOn` (Analysis/Convex/Continuous.lean), `ConvexOn.slope_mono_adjacent` (Analysis/Convex/Slope.lean), `tendsto_atTop_ciSup` (Topology/Order/MonotoneConvergence.lean), `Equiv.Perm.exists_extending_pair` (Logic/Equiv/Fintype.lean), and `Filter.limUnder` (Topology/Defs/Filter.lean).
- Targets read: 15 sections, every line (1.1–5.14 and 4.15), with the Conventions, Scope, consumers and contracts.
- Checks tested: 23 recomputed (table above); all hold, the second Check of 2.3 on the intended reading of R01.
- Locators verified: OAI26TSF, all 16 printed locators (Section 8.4 on p. 193; Definitions 8.30, 8.31 and Example 8.32 on p. 194; Definitions 8.33–8.37 and Example 8.38 on p. 195; Definition 8.39, Theorem 8.40 and Realization on p. 196; the proof from p. 197; Proposition 8.43 on p. 203; Assumption 8.62 on p. 222), page numbers read from the running heads. OAI26lib: every file named is in the worker's cache at commit 25d68c0, and each of the roughly 330 declaration names of the Locators lines is declared in the file it is cited for (checked by script, then the statements of LX/Env, Support, Price, Stitch, Raw, Neutral, Fast, Limit, Bid, Tap, Enlarge, Start, Gain, Step, Entropy, Seat and Roster read against the README).
- Sibling citations checked: 18 rows above, each clause opened at the supplier's head. Consumers: the citations of this roadmap at the heads of ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartIII and PartIV, SimultaneousArithmeticRealizationPartII and PartIV all name sections that exist here.
- Policy: the pull request changes only the package folder; no addition (`additions.json` is empty and the plan declares no gap); no `gap:` token, no "must provide"; no pull-request number, machine path or `lemma` in the README or the Lean file; every section has a `*Needs:*` line and a locator.
- Filed text: 14 sections compared, with the scope, status, ownership and notation paragraphs; departures: none. Section 2(a)'s identity of slopes is carried as the citation of PressureLawsAndTaggedPacketsPartIV §2.2, which states it; section 10(d) is carried as corrected (the row `corrected: F02` of the earlier repair, which I checked against OAI26lib LX/Step.lean, `Ready.publish`); section 14 item 9 also names 4.15. Added beyond the filed text: 4.15, the Checks, the numbering table and the conventions on chosen values; each is tested above.

Source independence: 16 passages compared with 2 sources (11 items of 5.14, the locator sentence of 4.15 and the Summary against OAI26TSF Section 8.4; the definitions of 1.1, 1.2 and 3.6 against the docstrings of LX/Env.lean, LX/Support.lean and LX/Price.lean), none shared beyond what the mathematics forces; largest share OAI26lib, 14 of 15 Locators lines; contents compared with OAI26TSF Section 8.4 (the library is a set of files with no table of contents): independent, 5.14 lists eleven differences of organisation, and the order of the layers is forced by the `*Needs:*` lines (2.5 on 2.4 on 2.3; 3.7 on 3.6; 4.10 on 4.9; 5.13 on 5.12).

Research link: the letter supply is the calculus in which OpenAI (2026), Theorem 8.40 and Proposition 8.43 of OAI26TSF, state and prove the activation inequality used in that collection's proofs on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF Section 8.4.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, Lean, unrefereed, verified in the worker's copies), which carries every headline except the disjoint-sum clause 4.15, stated in OAI26TSF Theorem 8.40(3). Field: mathematics (number theory). No author's name matches the pull request's.

## Not verifiable

- The proofs behind the T2 clauses (2.3(a), (c), 4.10(a), 5.12(c), the identity of rig prices of 5.13) are the library's; I read the statements of the declarations named and did not build the library.
- The sections that ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIV and SimultaneousArithmeticRealizationPartIII use, as the consumer list gives them, rest on board designs, not on roadmap pull requests; I read the first and third designs' citations and did not compare the lists item by item.

## Source issues

- none

## For the human reviewers

- Stitching of tests has three statements: 2.3(d) here, SimultaneousFeasibilityOfPrices §1.21 (open, later in the merge order) and SimultaneousFeasibilityOfPricesPartII §0.21. The later two would cite 2.3(d); this package cannot cite them.
- The headline clause on disjoint sums of traces (4.15(e), Summary) is not in the Lean development: OAI26TSF Theorem 8.40(3) states it, the library has the start-trace case only, and the README proves it by a written route.
- Licence: both sources are machine-written and unrefereed, in openai/math at commit 25d68c0 (Apache-2.0 per the manifest's version note); the README restates the library's definitions in its own words.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3468cce8bf0f49452b3f9f0137d38c07fc9eb4f0", "job": "RT-ActivationOfProjectedProducts~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
