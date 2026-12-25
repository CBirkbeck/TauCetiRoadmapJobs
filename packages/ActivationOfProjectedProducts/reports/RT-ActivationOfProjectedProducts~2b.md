<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45319#issuecomment-8070528656 -->
Red team round 2 pass b (claude) of fe06c9b

Verdict: accepted

**Source independence:** 20 passages compared with 2 sources (the eleven items of 5.14 and the locator sentence of 4.15 against OAI26TSF Section 8.4; eight definitions of 1.1, 1.2, 2.5, 3.6, 3.7, 3.8 and 4.10 against the docstrings of LX/Env.lean, LX/Support.lean and LX/Price.lean), none shared beyond a forced phrase of five words; largest share OAI26lib, 14 of 15 Locators lines; contents compared with OAI26TSF Section 8.4 (the library is a set of files with no table of contents): independent, 5.14 lists eleven differences of organisation, and the `*Needs:*` lines force the order (2.5 on 2.4 on 2.3; 3.7 on 3.6; 4.10 on 4.9; 5.13 on 5.12).

**Research link:** the letter supply is the calculus in which OpenAI (2026), Theorem 8.40 and Proposition 8.43 of OAI26TSF, state and prove the activation inequality used in that collection's proofs on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF Section 8.4.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, Lean, unrefereed, verified in the worker's copies), which carries every headline except the disjoint-sum clause 4.15, stated in OAI26TSF Theorem 8.40(3). Field: mathematics (number theory). No author's name matches the pull request's.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and two format notes, none blocking. Every finding, small correction and format note of round 1 is repaired at this head, and no repair introduced an error. The full pass was run again: every statement, route and Check was recomputed (table below), the library statements behind the clauses of 3.8, 4.9, 4.10, 4.11 and 5.12 were read against the README, every supplier citation was opened at the supplier's open head, and the consumer lists were compared with the consumers' heads, four of which were not readable in round 1.

## Earlier findings at this head

Round 1, pass b:

- **F01 (P2), the generator of stitched tests: repaired.** 2.3(d) (line 137) now reads "contains the one-read test {(d + e, ℓ, f)} whenever X can read (d, ℓ, f) and exact(e, f) ≤ Y, the read (d, ℓ, f) being of either kind (ℓ a probe label, or ℓ the exact kind, when the read is exact(d, f) and the one-read test is exact(d + e, f))". The Conventions bullet on tests (line 36) fixes the notation: "A read is written (d, ℓ, f): its depth d, its map f and its kind ℓ, which is a probe label or the exact kind". Tested on the instance that refuted the original: X = exact(2, f), Y = exact(3, f), cold, starts 0, ent_c(f) = log 2. X can read exact(2, f), exact(3, f) ≤ Y, so the generator gives exact(5, f); both sides of the stitch inequality are 5·log 2 = 3.465736, as the second Check of 2.3 says. The library's generator (OAI26lib LX/Stitch.lean, constructor give of Stitch) takes a band, exact or probe. The route of 3.6(ii) (line 264) now names "the generator of the exact kind of 2.3(d)" and writes λ for the linear depth, so the letter ℓ has one meaning in the file.
- **C01, the letters of the starts in 2.3(a): repaired.** Line 131: "starts g, h (families of reals on the desks of c, unrelated to the shifts)", and "each triple with its own R, a and b"; the route (line 140) has "the rigs at the starts g, h and (1 − s)g + sh form a blend". This is the library's statement (LX/Mix.lean, Q_mix: the mixture and the starts are quantified apart). The routes of (b) and (d) still apply (a) correctly: at the starts x·b, y·b the mixed start is ((1 − s)x + sy)·b; at a/p and wb with s = 1/w it is a + b.
- **C02, the Locators line of 4.9: repaired.** Line 375 names, for (a), Extends, Knows.persist, May.persist, Extends.of_prolog, extends_start, extends_left, extends_right, and for (d) bill_union, Limit.enlarge, Valid.enlarge, Valid.enlarge_q, good_iff, Good.enlarge, Good.enlarge_p, Valid.spectate, Good.spectate. All sixteen are declared in LX/Enlarge.lean at commit 25d68c0; Limit.enlarge takes τ supported, disjoint roots and the two basings, as 4.9(d) does.
- **N01, the needs of 5.12: repaired.** The `*Needs:*` line (line 522) and the Dependencies paragraph (line 590) list PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3; that roadmap's §1.2 defines Good (every size ≥ 0) and its §1.3 the flavours cold, fin(v), arch(σ). The dependency check shows no cycle.
- **N02 (and N01 of pass a), "the target statement of this roadmap": repaired, with one leftover** (N01 below). Lines 22 and 34 now say "The family's numbering gives the sections of this roadmap the numbers §1–§14; other roadmaps cite them by the ids used here." Both sentences are true at the heads: no open roadmap cites a bare minor id of this roadmap, and SimultaneousFeasibilityOfPricesPartII speaks of "the section that family numbers 1, clause (a)".

Round 1, pass a:

- **C01, a second owner of stitching: repaired.** The last bullet of the Boundaries (line 629) states the ownership of 2.3(d) at the generality of tests on any type. At its present head SimultaneousFeasibilityOfPrices §1.21 no longer claims the object: it says that its section belongs in Layer 2 of this roadmap, names 2.3(d), and states only the wider case of a second test that need not be exact.
- **N02, the left sides of 5.13(c): repaired.** Line 545 writes p_(τ+{root y})(C + exact(t, sym_y)) = p_τ(C) + t·rate(d) and q_(τ+{root y})(v, T + exact(t, sym_y)) = q_τ(v, T) + t·rate(d). At τ = start(∅), C = 0, t = 2, rate(d) = log 2 the first gives 2·log 2 = 1.386294, the value of the first clause of (c).

No repair introduced an error. The pointers that a repair could have shifted were recounted: "third clause" and "second clause" of PressureLawsAndTaggedPacketsPartIV §1.1(d) (lines 185, 335, 658), "the last two clauses of Probing" (lines 135, 612, 615), and "First … Fourth" in the route of 4.11(b) against its four clauses.

## C01 — Two lines of the consumer list no longer match the consumers' heads

Under "Downstream consumers" (lines 595 and 600) a reader is told which sections each roadmap uses, and two of the lists differ from what those roadmaps cite at their open heads, both of which became readable after round 1. The line for SimultaneousArithmeticRealizationPartIII gives "1.2, 4.9, 4.11, 5.12 and 5.13"; its head lists `ActivationOfProjectedProducts §§1.1, 1.2, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11 and 5.13` and also cites §§2.4(h), 2.5, 3.6(i), 3.6(v), 3.7(a), 3.7(b), 3.8(d), 4.10(a), 5.12(c) and 5.14. The line for ActivationOfProjectedProductsPartII gives "4.9–4.11"; its head lists `§§1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.11 and 5.12` and cites 4.10 nowhere.

The lines are commentary and no statement rests on them. The smallest change: for Part III of SimultaneousArithmeticRealization write "1.1, 1.2, 2.4, 2.5, 3.6–3.8, 4.9–4.11, 5.12 and 5.13", and for ActivationOfProjectedProductsPartII "4.9, 4.11" in place of "4.9–4.11". The other lines agree with the heads (ActivationOfProjectedProductsPartV, SimultaneousFeasibilityOfPricesPartIII and PartIV, SimultaneousArithmeticRealizationPartII and PartIV).

## N01 — The column head "Cited as" contradicts the sentence above it

In the numbering table (line 24) the first column, which holds the family's numbers §§1–14, is headed "Cited as", while line 22 now says that other roadmaps cite the sections by the ids used here. "Family's number" would agree with the sentence.

## N02 — Two Checks use a section their `*Needs:*` line does not show

The Check of 3.7 (line 309) takes its values from 4.9(b), a later section that cannot be listed without a cycle; a note "4.9(b), used by the Check only" on the `*Needs:*` line would say so. The second Check of 4.15 (line 488) computes with 2.4(g), and 2.4 is not on the `*Needs:*` line of 4.15 (line 479); it can be added, marked as used by the Check only.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (the file declares nothing; its docstring read whole); 15 sections read whole (14 with statements, 1 comparison), with the Conventions, scope, consumers and contracts; 16 manuscript locators and 440 library declaration names in 44 files verified; 23 Checks recomputed; 26 supplier citations opened at the suppliers' heads; the citations of this roadmap at 10 consumer heads compared with the consumer list.

**Headline theorems.** Neutrality (2.5(b)); convergence (3.7(b)); savings and steps (4.10(b), (d)); entropy at a foot (4.11(a)–(c), 4.15(e), 5.13(b)). Each is a statement about the prices of a kit; the pinned Tau Ceti has no scene, reel, lab or kit (searched for those structures: no hit), so none is statable, and the module docstring names each with the carriers it lacks. Nothing is stated in their place, nothing is padding, there is no `set_option` and no sorry'd data. With no declaration there is no signature to compare with the README. The two imported Mathlib modules exist at the pin.

**The adversarial pass.** e, e′ are rates; Σe is the sum over the roots of s; "lib" is OAI26lib at commit 25d68c0, read in the worker's copies.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(i)–(iii) | constant f at levels 0 and 1; c = ∅; u ∩ v | the constant name has argument f at both levels, so "same level" is needed; f uses ∅ iff constant (Ω nonempty: lib gives every alphabet Nonempty); the point equal to x on u and y elsewhere agrees with x on u, y on v | holds; lib First asks ∃ x y, f x ≠ f y and minimal level over names of the same kind | none |
| 1.2(b) legality | units of capacity | lib Key.Legal.capacity: ent of the residual ≤ the pad's slope, both raw; 2.5 uses e_d(res_a) = ent·D/Z ≤ slope·D/Z = e(a) | consistent | none |
| 1.2(i)–(iii) and Checks | {a} alone; illegal a with #Pad ≥ 2; a root with one letter | arg_a would use ∅, so constant, against legality; two points differing at a only have different pads, so a ∈ every chart pad_a uses; a one-letter root symbol is constant, supported on every s | holds | none |
| 2.3(a) | s = 1/2, R = exact(0, f), shifts 0 and 2, cold, starts 0, ent = log 2 | Q(cold, 0, exact(1, f)) = 0.693147 ≤ (0 + 2·log 2)/2 = 0.693147 | holds, equality | none |
| 2.3(c) | w = 0; mode cold | 0 = 0·Q; at cold the quotient is constant in w > 0; lib cold_scale, cold_limit take any kit and any context, no estate | holds | none |
| 2.3(d) | w = 4, p = 3/4; a = 1, b = −1 on T | depths (3/4)(d/(3/4)) + (1/4)(4e) = d + e, starts likewise a + b; T@0 from T and (−1)∗solid(T); r = 0: 0∗T from 0∗X and 0∗Y since reads at depth 0 determine at depth 0 | holds | none |
| 2.3 Checks | d = −1, 2; d = 2, e = 3 | cost 0 and 2·ent; both sides 5·ent | hold | none |
| 2.4(e), (f) | u = d; z = d; z > d | bound 0 with equality; slope on [u, d] ≥ r, hence on [d, z]; upper bound from (e) and e_c(f) ≤ r | holds | none |
| 2.4(g), (h) and Checks | D = 2, Z = 4, slope log 2; u = 1, d = 0; c = ∅ | 2·log 2/4 = 0.346574 against 1.386294 for Z/D; cost 0 against −0.693147; no desk | hold | none |
| 2.5(b) | ∅ ⊆ {r}; one declaration added to c | inc_{r}(0) = w·e(r) − w·e(r) = 0; q_d(T) + w·e(a) = q_d(T + exact(−w, pad_a)) ≤ q_d(T + exact(−w, res_a)), then 2.4(f) with u = −2w < −w ≤ z gives (z + 2w)·e(a), the tax | holds; w > 0 is used for u < d | none |
| 3.6(a) and Check | fast(2); map rest | {κ(0) ≤ κ(1)} eventual, {κ(1) ≤ κ(0)} not; rest maps fast(n + 1) onto fast(n) since atTop on ℝ is proper; lib fast is ⊤ and atTop.bind of the images under cons | holds | none |
| 3.6(i)–(v) | κ + y; row order | w, z, fees, taxes additive; credit(cold) = 0; lib tapsAt gives the newest row the scale κ(0), w = κ(m), z = κ(m + 1) | hold | none |
| 3.7(b), (c), (d) | T@0, solid(T)@0; r = 0 | bill(T@0, κ) ≤ bill(T, κ) + β; bill(T, κ) ≤ bill(T, y) + o(1); the infimum is finite by properness; 0∗X = X@0 of value 0 | holds | none |
| 3.8(a)–(f) | the lemmas of validity in lib LX/Knowledge.lean (sandwich, contains, valid_add, valid_pull, solid_valid, equivalent, add, stitch) and those of LX/Declare.lean | hypotheses equal to those of (e) and (f) clause by clause; "X + Y valid" asks only an exact A, not a foot, as the README says | holds | none |
| 4.9(b) and Checks | start({r}), t(r) = 1; test 0 | value 0 + e(r); bill of 0 is −w·e(r) → −∞; fee 0 would bid 0 < e(r), fee e(r) by the Lipschitz rule | hold | none |
| 4.10(a)–(e) and Checks | start(s), A = roots(s, 1), B = 0; illegal a on start(∅) | charge Σe, gaps 0, bill of 0 after the step t·Σe − t·Σe → 0; A not based on ∅, so not ready; lib Ready.publish takes readiness, may_after does not | holds as corrected | none |
| 4.11(a)–(d) | d = 0; constant f; roots of rates log 2, log 3 | 0; 0; log 6 = 1.791759, equality in subadditivity; lib Bid.furnish, preserve, extend, addH, H_frame, H_left, H_right have the hypotheses of (b)–(d) | holds | none |
| 4.15(a) | pad(start(s)) at (d, w, z, …), d < 0 | frozen d∗0 = 0, fee d·0 + w·Σe; lib q is the epsilon of the Limit predicate, and the two predicates are equal, so chosen values agree where no limit exists | holds | none |
| 4.15(b) and Check | c = d = {r, r′}, X = Y = exact(0, sym_r), w = 1, log 2, log 3 | left −w·e(r′) = −1.098612; right w·e(r) − w·e(r′) = −0.405465 | the hypothesis on the roots of c, d is needed and is stated | none |
| 4.15(c)–(e) | criterion of 4.9(a) with F the identity; the two steps | prolog_τ ≤ prolog_(τ⊕σ), same w and z; rows (A + C, charge_τ + charge_σ), earnings the sums; H = H_τ(A, f) + p_σ(C@0) = H_τ(A, f) | holds | none |
| 4.15(f) | σ = pad^m(start(s)), pair (0, C); m = 0 | charge p_σ(C@0) = 0, gap(s∗C@0) = 0, step = pad^(m+1)(start(s)); rows (A_j + 0, fee_j + 0) | holds | none |
| 5.12(a), (b) and Checks | π = (0 1), ρ = (1 2), ω(c, i) = i; p ∉ c | act_(πρ)(ω)(c, 1) = 2 = act_ρ(act_π ω)(c, 1), act_π(act_ρ ω)(c, 1) = 0; the default symbol at πp is that at p (lib emb fills with a choice depending on the alphabet's type) | holds | none |
| 5.12(c), (d) | lib Code, Seat, Batch; the pinned lemma | a code is a colour with two bijections and an isomorphism of reels; `Equiv.Perm.exists_extending_pair` asks only a finite index type, so it applies to index maps into ℕ | holds | none |
| 5.13 and Check | s = 0; one desk, f = id | Q_c(cold, 0, exact(D, f))/Z = ent_c(f)·D/Z; rate(d) | holds | none |
| 5.14 items 1–11 | OAI26TSF Definitions 8.30–8.39, Theorem 8.40 | one parameter S with 2SC subtracted; nonzero-depth reads in both terms; ultrafilter for t and a separate one for the scales; height bound in (2); simultaneous steps and permutations in (3) | true of the source | none |

**Supplier citations.** Each cited section opened at the supplier's open head (the heads are those of round 1).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scenes |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | costs over (S, K); flavours cold, fin(v), arch(σ) |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | kits; a station is a ready reel on a finite nonempty set with port to α |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | yes | yes | reads of either kind, Can, ≤ |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes | yes | contexts, Q_c, ent_c, reveals, e of a desk |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | the desk of a ready reel: entropy e(x), ent of f equal to H(f) |
| 2.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | Can and ≤ |
| 2.3 | PressureLawsAndTaggedPackets §1.7 | yes | yes | Q_c, ent_c |
| 2.3 | PressureLawsAndTaggedPackets §1.8 | yes | yes | the law mono |
| 2.3 | PressureLawsAndTaggedPackets §2.2 | yes | yes | the last two clauses of Probing are the cold limit and the cold scaling |
| 2.3 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | configurations, goodness |
| 2.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | fees |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (a): a test below the reveals costs 0 |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | the lab law convex, the lab's price, the setup's cost, "a lab at none (the cold flavour)" |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | (a) flow laws for every kit; (b) Probing only for a kit with an estate |
| 2.4 | PressureLawsAndTaggedPackets §1.8 | yes | yes | empty, mono, prod, reindex, ready |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (d), third clause, with x = D(d − u) |
| 3.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | clocks, cons, rest, slow finer than atTop, the horizon with tick(h) = h |
| 3.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (d), second clause, with x = D(b − a) |
| 4.10 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes | core(r) = (r, 0); record(p, f), goodness; fees |
| 4.10 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 | yes | yes | (c) shift invariance; prices of rolls |
| 5.12 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reindex |
| 5.12 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3 | yes | yes | good configurations; flavours |
| 5.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | reels, ready reels, stations, slope and height |
| 5.13 | PressureLawsAndTaggedPackets §1.7 | yes | yes | reveals, ent_c |
| 5.13 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.2 | yes | yes | (a) reads below the reveals are absorbed; the rig |

ConvexAnalysisAndDuality §2.4 and EntropyAndSourceCoding §1.1 are on main and stand on no `*Needs:*` line. The Boundaries were checked at the heads that are now readable: SimultaneousArithmeticRealizationPartIII states the realization of a live signal and the height bound, and names items 8 and 10 of 5.14 as what this roadmap leaves out; SimultaneousFeasibilityOfPricesPartIII cites §4.15 for disjoint sums and uses start traces only.

**Ownership.** Searched by object, in the 136 open heads and on main, for disjoint sums of traces, stitched tests, the extended increment, sound charts, entropy at a foot, rosters, knowledge, the filters fast(n), s-mixtures and isomorphic reels. No roadmap states an object this one owns, except the wider stitching of SimultaneousFeasibilityOfPrices §1.21 (and its recall in SimultaneousFeasibilityOfPricesPartII §0.21), which names 2.3(d) as the owner of the exact case. The library has no sum of two traces (its files Multi, Graft, Pairing, Parquet and Mirror under LX concern attachments of reels, clocks and rosters), so "written here" in 4.15 stands.

**Mathlib at the pin.** `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean: `[Finite α]`, two injective maps α → β, a permutation of β); `ConvexOn.continuousOn`, `ConvexOn.slope_mono_adjacent`, `tendsto_atTop_ciSup`, `Filter.limUnder`, `Filter.bind`: present, as the contracts describe them.

**Sources.** OAI26TSF: Section 8.4 on p. 193 (OAI26TSF line 9597); Definitions 8.30, 8.31 and Example 8.32 on p. 194 (lines 9642–9656); Definitions 8.33–8.37 and Example 8.38 on p. 195 (lines 9669–9718); Definition 8.39, Theorem 8.40 with (1)–(3) and Realization on p. 196 (lines 9730–9769); the proof from p. 197 (line 9795); Proposition 8.43 on p. 203 (line 10117); Assumption 8.62 on p. 222 (line 11094); page numbers from the running heads. OAI26lib: all 44 files named are in the worker's cache at commit 25d68c0 and each of the 440 names on the Locators lines is declared in its file (by script); the definitions of LX/Env.lean, LX/Support.lean and LX/Price.lean were read whole against 1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.10 and 4.11, and the statements of LX/Enlarge.lean, LX/Knowledge.lean, LX/Declare.lean, LX/Entropy.lean, LX/Step.lean, LX/Seat.lean, LX/Mix.lean and DT/Current.lean against the clauses they are cited for.

**Policy.** The pull request changes only the package folder; `additions.json` is empty and the plan declares no supplier statement; no gap, no "must provide", no pull-request number, no machine path, no `lemma`, no `set_option`, no algorithm; every section has a `*Needs:*` line and a locator; every list of another roadmap's sections carries the roadmap's name and `§§`.

**Dependency check** (output): `depcheck: 134 roadmaps, 646 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

**Section check** (output): it read the citations of PressureLawsAndTaggedPackets (at 4300cfd), PressureLawsAndTaggedPacketsPartII (at b8bf580) and PressureLawsAndTaggedPacketsPartIV (at 9924448) against the heads of the open pull requests that add them, and ends `sections: 0 finding(s) against c298bc8b5225`: no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

**Roadmap as a record.** The roadmap is new: nothing on main to compare.

Filed text: 14 sections compared; departures: none

The scope, status, notation and "Why it matters" paragraphs of the filed text (board issue 41530) were compared too. Section 2(a)'s identity of slopes is carried as the citation of PressureLawsAndTaggedPacketsPartIV §2.2, which states it. Section 10(d) is carried as corrected by F02 of the first design review (the publication clause asks readiness, the hypothesis of the library's lemma). Sections 3(a), 3(d), 6 and 13(c) carry the rewordings of round 1 and state the filed statements. Item 9 of section 14 also names 4.15. Beyond the filed text: 4.15, the Checks, the numbering table, the conventions on reads and on chosen values, and the Boundaries sentence on stitching; each was reviewed above.

Source independence: 20 passages compared with 2 sources (the eleven items of 5.14 and the locator sentence of 4.15 against OAI26TSF Section 8.4; eight definitions of 1.1, 1.2, 2.5, 3.6, 3.7, 3.8 and 4.10 against the docstrings of LX/Env.lean, LX/Support.lean and LX/Price.lean), none shared beyond a forced phrase of five words; largest share OAI26lib, 14 of 15 Locators lines; contents compared with OAI26TSF Section 8.4 (the library is a set of files with no table of contents): independent, 5.14 lists eleven differences of organisation, and the `*Needs:*` lines force the order (2.5 on 2.4 on 2.3; 3.7 on 3.6; 4.10 on 4.9; 5.13 on 5.12).

Research link: the letter supply is the calculus in which OpenAI (2026), Theorem 8.40 and Proposition 8.43 of OAI26TSF, state and prove the activation inequality used in that collection's proofs on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF Section 8.4.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, Lean, unrefereed, verified in the worker's copies), which carries every headline except the disjoint-sum clause 4.15, stated in OAI26TSF Theorem 8.40(3). Field: mathematics (number theory). No author's name matches the pull request's.

## Not verifiable

- The proofs behind the T2 clauses (2.3(a), (c), 4.10(a), 5.12(c), the identity of rig prices of 5.13) are the library's. The statements of the declarations named were read; the library was not built.
- The consumer lines for ActivationOfProjectedProductsPartIV and SimultaneousArithmeticRealization: their texts are board packages on other branches and were not given to this pass.

## Source issues

- none

## For the human reviewers

- The headline clause on disjoint sums of traces (4.15(e), Summary) is not in the Lean development: OAI26TSF Theorem 8.40(3) states it, the library has the start-trace case only, and README 4.15 proves it by a written route.
- Licence: both sources are machine-written and unrefereed, in openai/math at commit 25d68c0 (Apache-2.0 per the manifest's version note); the README restates the library's definitions in its own words and `Suggested.lean` declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fe06c9b33f6d6b1207e175a8fc36a5839febdead", "job": "RT-ActivationOfProjectedProducts~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
