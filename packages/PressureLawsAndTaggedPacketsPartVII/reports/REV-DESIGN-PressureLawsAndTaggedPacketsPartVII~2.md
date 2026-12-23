<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43534#issuecomment-7998879405 -->
Review (claude) of d3e6bb7

Verdict: needs_changes

**Source independence:** 14 passages compared with 6 source texts (OAI26RHE at pp. 246, 247, 249, 259 and 260; Crown.lean of OAI26lib read in full, and the declarations of Tie.lean, Prefix.lean, Lane.lean and Hartley.lean), none shared beyond formulas and declaration names (the two phrases the earlier round noted are reworded); largest share OAI26lib, 12 of the 12 Locators lines; contents compared with OAI26RHE 3.6.4 and 3.6.8: independent (the four layers follow the needs: 2.5 needs 1.2 and 1.3, 3.8 needs 2.5 and 2.6, 4.11 needs 3.10).

**Research link:** the tie, rows, the prefix relation and the seed transaction are the case P = 2 of the power lemma (Lemma 3.118) and of the encoding of initial digits (3.6.8) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed), in the form its Lean library states. Rests on the README and on both sources as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Gate, commit 25d68c0, read as text) carries all four headline targets. Field: number theory. No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "Why t = 1/2" of 1.1 says that off t = 1/2 a rate below lo(r) no longer forces the other rate above hi(r); for every knife with t < 1/2 it still does.

   A reader takes from the last sentence of that Check (line 81: "Off t = 1/2, lo(r) + hi(r) = 2tr ≠ r, and a < lo(r) no longer forces b > hi(r)") that this one implication is what breaks on both sides of 1/2, and would look for the failure of 1.1(c) in the wrong case when t < 1/2. Take the knife d = (0.4, 0.1), which is a knife (0 < 0.1 < 0.4 and 0.5 < 1), and r = 1: lo(1) = 0.3 and hi(1) = 0.5. If a < 0.3 and a + b = 1, then b > 0.7 > 0.5 = hi(1): the implication holds. In general a < lo(r) gives b > (1 − t + η)r, which exceeds hi(r) = (t + η)r exactly when t < 1/2. What fails for t < 1/2 is the other half of the argument of 1.1(c): a = 0.6 > hi(1) gives b = 0.4, which lies in the band [0.3, 0.5] and is not below lo(1). The Check's worked instance, (0.6, 0.1) with rates 0.4 and 0.6, is correct; it is the case t > 1/2.

   The smallest change is to the last sentence: "Off t = 1/2, lo(r) + hi(r) = 2tr ≠ r, and one of the two implications fails: for t > 1/2, a < lo(r) no longer forces b > hi(r); for t < 1/2, a > hi(r) no longer forces b < lo(r)." At (0.4, 0.1) this reads: a = 0.6 > 0.5 and b = 0.4 ≥ 0.3, as computed. Statement 1.1(c) and its route are right as they stand.

2. **F02** (P2) The name Bound(z, b, c) has two owners: this design says it owns it, and the design of PressureLawsAndTaggedPacketsPartVI defines it in its §3.11 and lists it among what it owns.

   An implementer of the family would declare the same predicate twice, and the later parts, which cite the name through this roadmap's Conventions, would not know which is meant. Here: the Conventions define Bound (line 46), "Scope and ownership" lists "the name Bound(z, b, c) (Conventions)" among what this roadmap owns (line 448), and the supplier contract for §3.11(a) calls it "the condition named Bound(z, b, c) here" (line 499). In the design of PressureLawsAndTaggedPacketsPartVI as it is under review on the board (head 375e97e): the opening of its §3.11 reads "A constant c ∈ K is *bounded by b in z*, Bound(z, b, c), if c is admissible in z and abs(σ(c)) ≤ e^b at every active σ"; its Conventions say "3.11 names Bound"; its "Scope and ownership" owns "Width and Bound with their laws … (3.11)"; and its Downstream consumers say that this roadmap takes "widths and Bound (3.11(a))". The two definitions agree word for word in content, so no statement here changes. Part VI is the supplier and comes first, so the single owner is Part VI.

   The smallest change, in three places: in the Conventions bullet, "*Bound(z, b, c)* is that of PressureLawsAndTaggedPacketsPartVI §3.11: c is admissible in z and abs(σ(c)) ≤ e^b at every active σ", keeping the witness; in "Scope and ownership", move the name from the list of what is owned to the list of what is cited ("widths and Bound (PressureLawsAndTaggedPacketsPartVI §3.11)"); in the supplier contract for §3.11(a), drop "here" ("the condition Bound(z, b, c)"). The other parts that look for the name in these Conventions still find it there, as a citation; the plan's consumer entries that name Bound need no change. The filed text (the recalled statement (R5), board issue 40973) gave the name here because Part VI's filed §11(a) had the condition in words only; carried as a citation of its owner, it is still carried.

**Summary.** Changes are needed, for two small reasons: a sentence in the Check "Why t = 1/2" of 1.1 is false for knives with t < 1/2 (R01), and the name Bound, which this design says it owns, is now also defined and owned by the design of PressureLawsAndTaggedPacketsPartVI (R02). The earlier finding on the level of the outputs of a row is repaired; the earlier finding on the missing texts of Parts V and VI was answered as not actionable here, and I do not raise it again: both parts now have designs under review on the board, and every one of the ten cited sections exists there under the cited id and states what is used. There is one small correction and no format note.

Source independence: 14 passages compared with 6 source texts (OAI26RHE at pp. 246, 247, 249, 259 and 260; Crown.lean of OAI26lib read in full, and the declarations of Tie.lean, Prefix.lean, Lane.lean and Hartley.lean), none shared beyond formulas and declaration names (the two phrases the earlier round noted are reworded); largest share OAI26lib, 12 of the 12 Locators lines; contents compared with OAI26RHE 3.6.4 and 3.6.8: independent (the four layers follow the needs: 2.5 needs 1.2 and 1.3, 3.8 needs 2.5 and 2.6, 4.11 needs 3.10).

Research link: the tie, rows, the prefix relation and the seed transaction are the case P = 2 of the power lemma (Lemma 3.118) and of the encoding of initial digits (3.6.8) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed), in the form its Lean library states. Rests on the README and on both sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Gate, commit 25d68c0, read as text) carries all four headline targets. Field: number theory. No source author matches the pull request's author.

## C01 — The prefix code 3.10 is stated over any field K, while the Conventions take modes from a section that defines them for number fields.

3.10(a) begins "Let G be a live game over a field K, Fuel(wide, C)" (line 316), and the Conventions bullet "Modes, widths and Bound" refers for modes, admissible elements and active embeddings to PressureLawsAndTaggedPacketsPartV §4.8(b), which defines "a mode of a number field K". The reading for an arbitrary field (O_K the integral closure of ℤ in K) is given in the opening of PressureLawsAndTaggedPacketsPartVI §3.11, which 3.10 already lists on its `*Needs:*` line. One clause in the Conventions bullet would say so: "for a field K that is not a number field, modes are read as in PressureLawsAndTaggedPacketsPartVI §3.11".

## Questions for the author

- The design of PressureLawsAndTaggedPacketsPartV on the board says in its Downstream consumers that this roadmap uses its 2.3, 2.4, 2.5 and 4.8. No section here cites 2.5 (the germ stage), and the Conventions say no ultrafilter enters. Is that line of Part V to be corrected there, or is a use of 2.5 intended here?

## The earlier findings, one by one

- **F01 (P1), the sections of Parts V and VI exist in no roadmap text: answered "not actionable in this package"; settled, not raised again.** The reason given (no edit of this README can make another roadmap's README exist; the order of the family's designs is not this package's to decide) is right. The one edit made is sound: line 34 now reads "are cited by the ids that the family's common numbering gives them, the minor id being the common number", and no longer asserts what another README contains. The facts have moved since: both parts now have designs under review on the board (Part V at head 8eb8fb7, Part VI at head 375e97e), neither accepted, neither in the merge order. I read both and resolved every citation against them (the table below): all ten section ids exist with the cited subjects, and each clause states what is used. The section check cannot see board designs and still prints its 41 lines (output below).
- **F02 (P2), the Summary gave every output of a row the level property: repaired.** Line 9 now reads "y_m is an iterated tie of m factors x and L − m factors p, and the level of y_0 on any layers is L times that of p", which is the clause pure of 2.6(a). No other sentence of the README or the plan claims a level for y_m with m ≥ 1.
- **C01, C02, N01–N04: applied.** Line 11 carries "m ≤ L with L a power of 2"; line 499 states the constant law in words (see R02 for the word "here"); line 49 cites "the prime-count statement P(σ) of RankAndOrderOfVanishing §4.1", which exists at the head of that roadmap's open pull request ("4.1 The prime count with one constant on [1, ∞)"); line 46 says that Fuel gives C ≥ 10⁶ + 1 and the routes use C ≥ 1; "the filed text" no longer occurs; the two phrases close to the manuscript are reworded; "tokens" is gone from 2.6.

Adversarial pass on what the repair changed or added: the rows marked "repair" in the table. The repaired patterns elsewhere: no other level claim (above); no other hypothesis missing from a Summary bullet (the four bullets set beside 1.3, 2.7, 3.9(c) and 4.12(c)).

## Citations of Parts V and VI, resolved against their designs on the board

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1–1.3, 2.5, 3.8, 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes, "2.3 Tripods, normals and stages" | yes: (d) stages with a commutative K-algebra, Tot, slices; (e) ports, All, ideal, Ge, Le, rate, positive, point (r > 0), "lies on", hue = All ideal port | |
| 1.4, 2.7, 3.10, 4.11, 4.12 | PressureLawsAndTaggedPacketsPartV §2.4 | yes, "2.4 Watches and games" | yes: (a) watch values positive (and rooted), Win, Get(g) = Win(e^(−g)); (c) Win of a predicate that always holds at c ≥ 0, weakening, composition with a + b ≤ c, finite families, Get(a), Get(b) with c + 1 ≤ a, b | |
| 3.10, 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes, "4.8 The three premises" | yes: (b) modes, admissible, active, for a number field; (c) tint(ϖ, m, j) = 1 for j < m, ϖ for j ≥ m | C01 |
| 1.2, 1.3, 2.6 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes: (b) finite sums, a port containing every s_i x contains x, ⊤ and ⊥ All ideals | |
| 1.1–1.3, 2.5, 2.6, 3.8, 3.9 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes: (a) below, above, Lt, Gt and their laws, Ge and Le scalar, products; (c) a nonzero s_i x in Ge(a) ∩ Le(b) puts slice i at a rate in [a, b]; (d) slab laws, s_p(1) = 0, closure of "lies on", the slab criterion in both directions | |
| 1.1–1.3 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes: opening (forms and the form property on Hardy ports); (a) All ports are Hardy, s_i a blade; (b) multiplication, flips, differences, a blade after a form; (d) Double and its port clause over joined pairs a, b ≥ 0, a + b = r | |
| 2.6, 3.8, 3.9 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes: Like, tracks with T(j, a)·T(k, b) ⊆ T(j + k, a + b), On ⇒ every window, a window passes to a smaller radius, sums and scalars | hues are written χ there |
| 1.1, 1.3, 1.4, 2.7 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes: knives, lo, hi, select_(N,p) a form of rate r_p; (c) s_p(xy) for rate above hi(r), 0 below lo(r), s_p(scan_N) in the band; Cuts_d with "for all large N" | |
| 1.4, 2.7, 3.10, 4.11 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes: (a) monotone, products add, difference a + 1, Bound gives b + a to cx, a sum of n signals when n ≤ e^(b − a); Width asks finite range | R02 |
| 1.4, 2.7, 3.10, 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes: Fuel(z, C): C ≥ 1 and D ≥ 1 with 10⁶ + D ≤ C; (c) g ≥ 32, e^(−g) ≤ η, widths a, b give Get(g) of v of width a + b + Cg with Cuts_d | |
| 4.11, 4.12 | PressureLawsAndTaggedPackets §§1.10, 2.9 (head of its open pull request) | yes | yes: §2.9 Scale and Cube of y ∈ O_K; §1.10 a cube at w bounds abs(σ(y)) by e^w/2 through the coordinates at σ and σ̄ | 4.12 uses the weaker e^w |

## Adversarial table

Values recomputed by me. "lib" is OAI26lib at commit 25d68c0.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(c) near legs, and the Check "Why t = 1/2" | (1/2, 0.1), r = 1, a = 0.3; (0.6, 0.1), a = 0.4; (0.4, 0.1), a = 0.2 and a = 0.6 | t = 1/2: lo + hi = 0.4 + 0.6 = 1, b = 0.7 > 0.6, tie = s_p(xy) − 0 − s_p(yx) = 0. t = 0.6: lo = 0.5, hi = 0.7, b = 0.6 in the band. t = 0.4: lo = 0.3, hi = 0.5; a = 0.2 gives b = 0.8 > 0.5 (forced); a = 0.6 gives b = 0.4 ≥ 0.3 (not forced) | (c) holds; the Check's last sentence is false for t < 1/2 | R01 |
| 1.1 Checks "Near at r ≤ 0", "The unit" | r = 0, r = −1 with (1/2, 0.1); x = y = 1 | lo(0) = hi(0) = 0; lo(−1) = −0.4 > −0.6 = hi(−1); s_p(1) = 0 and rate 0 < lo(r_p) gives 0 − 0 − 0 | true | none |
| 1.2(c), (d) | a = b = 2; ports (P, A, P) and (A, P, P) | tie(2x, 2y) = 4·tie(x, y); tie(x − x′, y) + tie(x′, y − y′) = tie(x, y) − tie(x′, y′) | as stated | none |
| 1.3 diagonal lemma (headline) | route at c = b then c = a; ℤ, ϖ = 2, k = 1, x = 4 and 2; ϖ = 4, k = 0, x = 2 | tie(x, x) − 2·tie(u, v) = tie(u, u) + tie(v, v), in Lt(2c) and Gt(2c), 2c ≠ 0; s_p(y²) = tie(y, y) + 2·select(y, y); rates of y² in [2a, 2b]; 16 ∈ 8ℤ and 4 ∈ 4ℤ; 4 ∉ 8ℤ; 4 ∈ 4ℤ, 2 ∉ 4ℤ | as stated; lib Knife.diagonal has the same hypotheses | none |
| 1.4 ties in a live game | C = 1, g = 32; C = 10⁶ + 1, g = 32; g = 2 | width a + b + C(g + 1) + 2 ≤ a + b + 2Cg iff C + 2 ≤ Cg: 35 ≤ 64; 33000035 ≤ 64000064; at C = 1, g = 2: 5 > 4; Get rule with c = g, a = b = g + 1 | as stated | none |
| 2.5 layers, Pure, 2.5(c) | B_n = A, B_n = {0}; 3^nℤ₃; diagonal with (B_Ln, B_2Ln, B_(2Ln+1), B_(Ln+1)) | all four laws hold for A and {0}; 2 ∉ 3ℤ₃; twice at 2Ln gives B_(2Ln+1), strict at Ln gives B_(Ln+1) | as stated; lib Layers, Pure, Pure.tie agree clause by clause | none |
| 2.6(c), (d) rows | η = 1/8, r = 1, a = 3/8 and 5/8; (1/2, 0.45), a = 0.05; L = 1, 2 | r ≤ (8/3)a ≤ 4a; abs(log 0.75) = 0.288 and log 1.25 = 0.223 ≤ 0.5; log 10 = 2.303 > 1.8; 4η + ε − 8ηL ≤ ε − 4ηL iff L ≥ 1 | as stated; lib log_near, Row.double | none |
| 2.7 power lemma at 2 (headline), and the repaired Summary bullet | L = 1, 2, 4, 8; outputs at L = 1 and 2; 2-adic levels p = 2, x = 1 | 4L + 2L + 1 = 7, 13, 25 ≤ 8, 16, 32; width 2(Lw + (L − 1)2Cg) + 2Cg = 2Lw + (2L − 1)2Cg; ties 2L − 2 + k = 3, 8; L = 1: y_0 = p, y_1 = x; L = 2: (0, 0), (1, 0), (1, 1); Pure(1, p, p) gives level 1 for y_0 = p, while y_1 = x has level 0 | statement holds; Summary now claims the level for y_0 only (repair) | none |
| 3.8 prefix relation | L = 4, m = 2, tint = (1, 1, ϖ, ϖ); L = 1, g = 32, η = e^(−256) | c = (1, ϖ, 1, ϖ) gives 1, ϖ, ϖ², ϖ³; 4e^(−256) ≤ e^(−128); row window at centre log r_o of radius e^(−4g) − 4ηL ≥ 0 | as stated; lib Prefix, of_rows | none |
| 3.9 decoding and recovery (headline) | indices i < L, j < i, j > i; 2^nℤ₂ with ϖ = 2, 4, 1; (u_0, u_1) = (1, −1), (4, 4), (4, 1) | L(n + 1) ≥ Ln + 1 + i iff i ≤ L − 1; L(n + 1) + j ≥ Ln + 1 + i; Ln + j ≥ Ln + 1 + i; ϖ = 4: 4 ∈ 4ℤ₂, 1 ∉ 2ℤ₂; ϖ = 1: 1 ∉ 2ℤ₂; sums −1 (level 0), 12 (level 2), 6 (level 1) | as stated; lib Decode, recover | none |
| 3.10 prefix code | g = 32, L = 1, 2, 4; C = 1, W = 0 | 4L²e^(−t) = 4L^(−6)e^(−8g); log cost −254.61 (L = 1), −262.93 (L = 4), both ≤ −33; 4ηL = 4L^(−7)e^(−8g) ≤ e^(−4g); slack 544 (L = 1), 588.48 (L = 2) ≥ log L; β(1, 0) = 17 | as stated; lib budget = 16C + W + 1, code | C01 |
| 4.11 integral signals, prefix fuel | ℚ(√2), (√2 − 1)^n; ℚ(i), ϖ = 1 + i; (m, L) = (1, 4); L = 4, m = 2 | 0.414^n and 2.414^n; √2 ≤ e and √2 = e^(0.347); abs(σϖ)^n ≤ e^(nW) ≤ e^(LW); Scale(1, 4, a) fails as 4 > 2; exponents (0, 1, 0, 1) | as stated; `NumberField.Embeddings.finite_of_norm_le` is for integral x with every K →+* A bounded | none |
| 4.12 seed transaction (headline), and the repaired Summary bullet | ε = 1, e^(−1), 10^(−3), e^10; L = 1, 4; z = 1 + i | g = 32, 33, 38.91, 22; e^(−128) = 2.6·10^(−56) ≤ 0.01; 34 ≤ 69.31; 42.29 ≤ 898.72; e^(−33) = 4.66·10^(−15) ≤ 0.9; (2² + 0²)/2 = 2 = abs(1 + i)²; 2e^X ≤ e^(X+2)/2 as 4 ≤ 7.39; t_i = 1 with n = i ≤ L | as stated; the Summary carries m ≤ L, L a power of 2 (repair) | none |
| Conventions: Bound | ℚ(i), c = 1 + i and (1 + i)/2 | √2 ≤ e; (1 + i)/2 has norm 1/2, not integral | true; owned twice | R02 |
| Conventions: Fuel gives C ≥ 10⁶ + 1 (repair) | D = 1 | 10⁶ + 1 ≤ C | true, agrees with Part VI §3.12 | none |
| Conventions: P(σ) of RankAndOrderOfVanishing §4.1 does not occur (repair) | search of the README for θ, zeta, P(σ) | one hit, the negation itself | true | none |

## Checks run

The dependency check:

```
candidate: PressureLawsAndTaggedPacketsPartVII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
depcheck: 96 roadmaps, 413 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The check cannot see Parts V and VI, so the place it names is too early: this roadmap goes after both.

The section check, 41 lines of one form (the same 41 as in the earlier round, on lines 73, 103, 121, 137, 184, 215, 234, 275, 302, 324, 366 and 393), then its summary (a line saying that the citations of PressureLawsAndTaggedPackets were read at the head of its open pull request, and):

```
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVII/README.md:366: PressureLawsAndTaggedPacketsPartVI §3.12: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVII/README.md:393: PressureLawsAndTaggedPacketsPartV §2.4: no roadmap has that name
sections: 41 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. All 41 are citations of Parts V and VI (the settled F01); they disappear when those two roadmaps reach the content repository.

No Lean file exists at the design stage: this lane does not elaborate, and nothing was elaborated.

## Verified sound

- **Sampled targets (all twelve sections).** Crown.lean read in full against 2.5–2.7: Layers (All, antitone, product, twice, strict), Level, Pure (quiet, level, next), Pure.refl, Pure.tie, Row (pure, specialize, track with radius ε − 4ηL), Row.single (η ≥ 0), log_near (t = 1/2, η ≤ 1/8, r > 0), Row.double (L ≥ 1, positivity, i, j ≤ L with i + j = m) and make (cost 4L·e^(−g), width Lw + (L − 1)·2Cg, indices min(i, L) and i − L, 2L + 1 ties) agree with the README clause by clause. For 1.1–1.4, 3.8–3.10 and 4.11–4.12, every declaration named on the Locators lines is in Tie.lean, Prefix.lean and Lane.lean (among them Near.pos, split_diag as a private lemma, Knife.diagonal, Game.tie; Prefix, of_rows, quiet, Decode, transfer, raise, power, unpower, recover, budget, code; B, budget_ok, big, integral, tint_factor, seedPrecision, seed_big, seed_small, seed with cost 0.9·(L·ε)); Hartley.lean has norm_le_har and abs_har_le (abs(har) ≤ 2·norm). The routes were recomputed (table above).
- **Manuscript locators (7 places).** Definitions 3.116 and 3.117 and Lemma 3.118 on p. 246 (ε < 1/10, 0 < δ ≤ 1, width Pw + C·log(2/(εδ)), level(S) = P·level(x)); Example 3.119 and "Selecting frequencies above the mean" on p. 247; "Exact divisibility" on p. 249; 3.6.8 "Multiplying the order at a prime P" on p. 259; "Encoding the initial digits" on pp. 259–260 (multipliers π^i, min_i(P·l_i + i), 0 < β < 1/10, cost Lβ, width Lw + C·L·log(2/β)). Page numbers read from the running heads. The seven differences of the comparison section agree with the text.
- **Mathlib at the pin (5 declarations opened).** `NumberField.Embeddings.finite_of_norm_le` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean; K a number field, A an algebraically closed normed field with a normed ℚ-algebra structure, as the contract says); `Real.log_le_sub_one_of_pos` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean); `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean); `AddValuation.map_add_of_distinct_val` (Mathlib/RingTheory/Valuation/Basic.lean, with the minimum); `Filter.atTop`.
- **Citations resolved.** Parts V and VI against their designs on the board, and PressureLawsAndTaggedPackets and RankAndOrderOfVanishing at the heads of their open pull requests (table above). The roadmaps named for comparison only (PDE §7.3, DispersiveHarmonicAnalysis §2.2, EntropyAndSourceCoding §2.1, TypeTwoComputability §0.2) and TateShafarevichFiniteness are on main, as the earlier round verified with their sections.
- **Supplier order.** No `*Needs:*` line names a later part; every list of another roadmap's sections carries the roadmap's full name and `§§`. The plan declares no gap, and the README has no "must provide" line.
- **Duplication.** The design of Part VI assigns the tie and the power lemma at 2 to this roadmap and states none of Near, Tied, Pure, Row, Prefix, Decode or prefix fuel; the design of Part V names the seed transaction only as this roadmap's. The one shared object is Bound (R02). The pinned Tau Ceti has no stage calculus (the contract "From Tau Ceti: no declaration is consumed" is right). Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVI (no roadmap on main is listed as close), and the board designs of PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI; shared: Bound, owner PressureLawsAndTaggedPacketsPartVI §3.11 (R02); PressureLawsAndTaggedPackets §2.9 owns SeedGate and this roadmap the lane transaction it is built from.
- **Organisation and completeness.** Four layers named by their mathematics, twelve numbered sections each with hypotheses, a locator, a status and a `*Needs:*` line; no sentence says the roadmap follows a source. 33 of the 34 Checks are true and test something; the exception is R01.
- Downstream use: the seed transaction 4.12(b) (the lane task of the seed gate of PressureLawsAndTaggedPackets §2.9; taken from the Downstream consumers and the filed "Why it matters"), 9 clauses: number field and O_K → Mathlib; prefix fuel and B → 4.11(b); Fuel(wide, C) → PressureLawsAndTaggedPacketsPartVI §3.12 (board design); live game, Win, watch → PressureLawsAndTaggedPacketsPartV §2.4 (board design); Scale, Cube → PressureLawsAndTaggedPackets §2.9; Prefix → 3.8(a); Pure → 2.5(b); stage, hue, track, point → PressureLawsAndTaggedPacketsPartV §2.3 and PressureLawsAndTaggedPacketsPartVI §1.6 (board designs); g_ε → 4.12.
- Downstream use: decoding of a prefix relation 3.9(d) (the recovery Part X applies on radios), 6 clauses: layers → 2.5(a); Decode → 3.9(a); Prefix → 3.8(a); congruence modulo a hue → PressureLawsAndTaggedPacketsPartVI §1.6; Level → 2.5(a); hue → PressureLawsAndTaggedPacketsPartV §2.3.
- Downstream use: the integral prefix code with tint, 4.11(c)–(d) (the prefix of the perturbation gate of Part IX), 7 clauses: prefix fuel → 4.11(b); live game, Get → PressureLawsAndTaggedPacketsPartV §2.4; Scale → PressureLawsAndTaggedPackets §2.9; bounds at Arch K → Mathlib and PressureLawsAndTaggedPackets, Conventions; tint → PressureLawsAndTaggedPacketsPartV §4.8(c); Prefix → 3.8(a); the exponent n ≤ L → 4.11(d).
- Filed text: 13 sections compared (§§1–13, with the preamble, the recalled statements (R1)–(R5) and "Why it matters", board issue 40973); departures: none. The repair changed no statement: §§6, 7, 8, 9, 11 and 12 reread against 2.6, 2.7, 3.8, 3.9, 4.11 and 4.12, same hypotheses and constants (B ≥ 17000 is stated where the filed route says B ≥ 1000; both follow from β ≥ 17). R02 asks for (R5)'s name Bound to be carried as a citation of Part VI §3.11, which is carried, not a departure.

## Beyond the filed text

3.10(b), 4.11(e) and 4.12(c), each beside the filed clause and implying it; the Conventions' witness for Bound and the sentence on C ≥ 10⁶ + 1; 34 Checks, of which the last sentence of one is false (R01).

## Not verifiable

- The designs of Parts V and VI are under review and not accepted: their ids and clauses can still move, and the citations were resolved against the heads named above, not against accepted texts.
- "Near(l, ε, a, x) of PressureLawsAndTaggedPacketsPartVIII" and "the layer structures at 2 of PressureLawsAndTaggedPacketsPartIII" (the Conventions' "Words with other meanings"), and what Parts IX, X and XII take: those parts have filed texts only. Part VIII's filed text does define a Near(l, ε, a, x).
- That a tie can be nonzero off the band when t ≠ 1/2: no stage was built; the Check claims only that no law forces it to vanish.
- The library was read as text and not built.
- Automatic checks set aside as false positives: none. The 41 UNRESOLVED lines are true of the content repository and are the settled F01.

## Source issues

- none

## For the human reviewers

- Order: this design cannot pass the section check until PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI are accepted and placed before it; both designs are under review on the board, and its 41 citations match them at their present heads.
- Licence: the four layers restate, declaration by declaration, four files of openai/math (lean/OAI/NumberTheory/RankCircuits/Sharp/Gate: Tie, Crown, Prefix, Lane; Apache-2.0 per the manifest); routes are in prose and no Lean is quoted.
- Licence: both sources are machine-written and unrefereed (`sources.toml` says so); the scope rests on the maintainers' decision 1 alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d3e6bb7275bdc87abb3a11c8549f080024c81023", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartVII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
