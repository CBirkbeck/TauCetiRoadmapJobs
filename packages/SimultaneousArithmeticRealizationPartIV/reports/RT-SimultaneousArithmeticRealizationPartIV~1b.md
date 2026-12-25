<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44999#issuecomment-8053217602 -->
Red team round 1 pass b (claude) of f42bae4

Verdict: needs_changes

**Source independence:** 12 passages compared with 2 sources (the six lines of the comparison, the Summary, 2.3, 2.4 and 3.8 against OAI26TSF Section 9.1; the routes of 3.8 and the definitions of 2.3 against the comments and statements of Cash/Tensor and Cash/Receipt), none shared beyond titles quoted as names; largest share OAI26lib, 13 of the 18 locator lines; contents compared with the folders of OAI26lib and with Section 9.1 of OAI26TSF: the layers are the roadmap's own (Layer 2 draws on two folders, Layer 3 on two), while eight sections each restate one file of the library, in an order the Needs lines force (2.3 → 2.6 → 2.7 → 3.8 → 3.10 → 3.11).

**Research link:** 3.8(e) and 3.10(d) are the library's form of Theorem 9.6 of OpenAI (2026), used through Theorem 9.27 there in its proof of finiteness of Tate–Shafarevich groups; 1.1 and 2.5 are counterparts of Ruzsa-type entropy inequalities (Tao, arXiv:0906.4387, as PressureLawsAndTaggedPacketsPartV cites it). Rests on the README Summary and on OAI26TSF Section 9.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for the openai/math library, unrefereed, which carries 3.8(e), 3.10(d) and 4.13(a) (files opened); 3.8(f) and 4.13(g) are derived here from it. Field: mathematics (entropy inequalities serving arithmetic). The sources' author, OpenAI, is not the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The `*Needs:*` lines and the Dependencies paragraphs cite eight suppliers by a bare id with no section sign, so the tools that build the merge order read none of those supplier edges

   A reader of the README sees the edges; the tools do not, so the place of this roadmap in the merge order is checked against three of its eleven suppliers only. On all thirteen `*Needs:*` lines (lines 87, 115, 163, 194, 223, 256, 282, 332, 375, 409, 442, 479, 516) and in the four Dependencies paragraphs (lines 133, 298, 458, 535) the citations of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV, SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartII and SimultaneousArithmeticRealizationPartIII are written `Name 1.1; Name 3.7` with no `§`, while those of the PressureLawsAndTaggedPackets parts carry one. Several of the bare ids are also ids of this roadmap's own sections (1.1, 1.2, 2.3, 2.4, 2.5, 4.13: for instance `SimultaneousFeasibilityOfPricesPartIII 4.13` on the Needs line of 1.1, and `SimultaneousArithmeticRealizationPartII 2.3` on that of 2.3).

   How I know: the section check, run on this head, reports that it read the citations of PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartIV and no other roadmap (output below). SimultaneousFeasibilityOfPricesPartIII is an open roadmap pull request whose head has the cited §4.13 (I opened it: clause (c) is the triangle used in 1.1(e)), and it is cited on the Needs line of 1.1, yet it is not among the roadmaps read. The dependency check reports 0 problems with the same eight suppliers unread; five of them (ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartIII) are not in the merge order at all, so "no UPWARD line" says nothing about them.

   Smallest change: on those seventeen lines write each citation with the roadmap's full name and a sign, grouping the ids of one roadmap, as the prose of the same README already does: `ActivationOfProjectedProducts §§1.1, 3.7, 3.8, 4.9 and 4.11; SimultaneousArithmeticRealizationPartII §3.6; SimultaneousFeasibilityOfPricesPartIII §4.13; SimultaneousFeasibilityOfPricesPartIV §2.4` for 1.1, and likewise for the others. Tested on the instance above: with the sign, the citation of SimultaneousFeasibilityOfPricesPartIII §4.13 is one the section check can read against that pull request's head. The check will then name the five suppliers that no place it reads has yet; that is the true state of the board (see the last section), not something a wording of the Needs lines should hide.

**Summary.** One finding (P2), on the form of the supplier citations of the `*Needs:*` lines; three small corrections and two format notes, none blocking. No stated result was found false: every inequality among the scales, every Check with numbers and the Lean statement were recomputed (tables below), and the 14 filed sections are carried.

## C01 — The Check "The junk value is harmless" of 2.3 (line 171) says the merits may be unbounded above without Rolling(t), which 4.13(a) of this roadmap rules out

A reader takes from the Check, and from "so under Rolling(t), by (d)" in the definition of the award (line 145), that the junk value 0 of the supremum can occur in a theater that does not roll. It cannot: score(x) ≤ L·e(x) because ht and toll are ≥ 0 and L ≥ 0, merit ≤ score, and e(x) ≤ vol(src) holds for every pile of every theater by 4.13(a) (the library's `Pile.cap` in GT/Bridge/Link.lean takes no rolling hypothesis; I opened it). So scores(q) is bounded above by L·vol(src) in every theater, lifts keeping the source volume, and the bounds of 2.3(d) use only the cap half of Rolling(t). 4.13(a) does not depend on 2.3, so there is no circle.

The Check would be true as: "If the cap e ≤ vol were not available, the merits could be unbounded and the award would be 0, and the second clause of (c) would still hold; by 4.13(a) the cap holds in every theater, so scores(q) is always bounded above by L·vol(src) and the junk value does not occur. 2.3(d) keeps Rolling(t) as its hypothesis, as the library does." No statement changes.

## C02 — The one declaration of `Suggested.lean` is a statement about an arbitrary function on finite sets, not about an object of the roadmap

`le_sum_of_dyadic_split` quantifies over a type `ι`, a function `F : Finset ι → ℝ` and `a c : ι → ℝ`, and its conclusion is an induction on its three hypotheses (I checked it: d = 0 is the empty set and the singletons; the step splits S at a subset of min(2^d, #S) elements and adds Σ_S c once, giving (d + 2)·c). It is true as typed and agrees with 3.8(f) of the README. But it names no receipt, award, theater or pile, so as an acceptance test it tests nothing the roadmap builds, and the file reads as if one of four headline theorems were stated when the three that carry the content (3.8(e), 3.10(d), 4.13(a) with (g)) are not statable at the pins.

Would the authors keep 3.8(f) as a target of the README, with its Checks, and take the declaration out of `Suggested.lean`, whose docstring then says that no headline theorem is statable at the pins and why (it already says so for the other three)? The sentence "Formal statements" of the Conventions (line 47) and the item "Dyadic splitting" of the Summary's list of headline theorems would then say that 3.8(f) is the combinatorial lemma behind 3.8(d).

## C03 — Four `*Needs:*` lines omit a supplier section that the statement of their section uses

An implementer who follows a Needs line alone misses these inputs. The entries of an item (3.9, line 348) and the pages of 4.13(f) (line 503) quantify over stock slots, which the Conventions attribute to SimultaneousArithmeticRealization §1.1(e); neither Needs line (375, 516) lists that section, and the supplier contract (line 645) says §1.1(e) is "named in Conventions and in the chain" only. 2.3 defines ask through E(r) (SimultaneousArithmeticRealization §2.9) and its route (d) uses 10N ≤ n ≤ H (the dial, SimultaneousArithmeticRealization §2.7); its Needs line (163) lists neither, and reaches them only through §1.2. 2.6 uses G, H, dust and fee in the definition of flat and in (d) (SimultaneousFeasibilityOfPrices §1.5) and Z(r) in route (b); its Needs line (256) reaches them only through §2.3. Add SimultaneousArithmeticRealization §1.1 to the Needs of 3.9 and 4.13 (and to the uses listed in the contract), §§2.7 and 2.9 to the Needs of 2.3, and SimultaneousFeasibilityOfPrices §1.5 to the Needs of 2.6.

## N01 — "the letter environment of a studio" in the module docstring of `Suggested.lean` (line 41) uses a word the README never uses; the README's term is the environment lab(r) (4.13).

## N02 — The section that PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding is cited three times by a description (lines 85, 221, 575); at that pull request's head it is EntropyAndSourceCoding §1.4 "Entropy of products of independent labels in groups", and PressureLawsAndTaggedPacketsPartV itself cites it by that id. Would the README cite it as `EntropyAndSourceCoding §1.4`, its first and second statements?

## Declarations of Suggested.lean

| declaration | context | README | each side | result |
| --- | --- | --- | --- | --- |
| `le_sum_of_dyadic_split` | no `variable`; `{ι : Type*} [DecidableEq ι]`, explicit `F a c`, hypotheses `h_empty`, `h_single`, `h_split`, then `d S hS` | 3.8(f) and the Summary | README: F(∅) ≤ 0, F({λ}) ≤ a_λ + c_λ, F(S) ≤ F(T) + F(S∖T) + Σ_S c for nonempty S and T ⊆ S, conclusion F(S) ≤ Σ_S (a + (d+1)c) for #S ≤ 2^d. Lean: the same, `S.Nonempty → ∀ T ⊆ S`, `S.card ≤ 2 ^ d`, `(↑d + 1) * c i`; the elaborated type has every binder. Instances: Λ = {1,2}, a = 0, c = 1, F = (0, 1, 1, 4): hypotheses hold (4 ≤ 1+1+2, 4 ≤ 4+0+2, 4 ≤ 0+4+2, 1 ≤ 1+0+1, 1 ≤ 0+1+1), conclusion at d = 1 is 4 ≤ 4; S = ∅: F(∅) ≤ 0 = empty sum; d = 0, S = {i}: a_i + c_i. | true as typed, at the README's generality | C02 |

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| (S1) | J = 10^6 | G ≥ L^32 ≥ l^1024 ≥ J^1024; L ≥ l^32 ≥ 10^192; H = M_I^(J^4) ≥ M_I | holds | none |
| (S2) | L ≥ 2 | 2L ≤ L²; G ≥ L^32 gives G^(1/16) ≥ L²; 4L ≤ L² ≤ G ≤ M_I; H ≤ (2^J)^(J^4) = 2^(J^5) | holds | none |
| (S3) | H ≥ 10^6 | dust ≤ 10^−6, dust^k ≤ dust·10^−6 ≤ dust/2 for k ≥ 2 | holds | none |
| (D1)–(D3) | M ≥ 4, d ≥ 10^6 | N^10000 ≤ n gives 10N ≤ N² ≤ n; G^10000 ≤ N gives G³ ≤ N; 4N² ≤ 4M² ≤ M³ ≤ 1/ε gives εN ≤ 1/(4N) | hold | none |
| fair bit, sign of the score, ramp ends (Conventions) | Ω = {0,1}; null entry; i = 0, 2N−1 | 2·(f(0)+f(1))/2 = f(0)+f(1); score = 0; rise = 10N and 5 | hold | none |
| 1.1(d), (e) against their trace-level suppliers | SimultaneousFeasibilityOfPricesPartIV §2.4(c) at (x, −y, f, G = roots(t,0)+tap(x,0)); SimultaneousFeasibilityOfPricesPartIII §4.13(c) at (−x, y, z) | (c) there: H(G; φx − φy′) ≤ H(G; x − y′) + p, with y′ = −y: f∘(x+y) on the left, x + y on the right, p = −H₀(s,x) + H₀(s,f∘x); triangle: H(G; −x−y) ≤ H(G; z+x) + H(G; z−y) + p(A + z@(−1)) | the instances are the stated (d) and (e); hypotheses (A exact of depths 0, G@0 = A + x, y live at A) are met | none |
| 1.1 Checks | f = id; f = 0; x = y = 0; library route of (e) | both sides H₀(s∪t, x+y); 0 ≤ H₀(s∪t,x+y) − H₀(s,x); 0 ≤ 2H₀(s,z) − H₀(s,z); f(a,a′) = a − a′ sends (z+x, z−y) to x + y and (z,z) to 0 | hold | none |
| 1.2(a)–(c) and Checks | i = 0, 2N−1; null pile; one-point shard; G = 10^6 | 5 ≤ rise ≤ 10N; rank ≤ 10N·n·ent, divided by Z = n·E: 10N·e; 0 = 10N·0; E = 2nNW, E(dbl) = 4nNW, e = 1/2; 2·10^12 ≤ 10^18; 6·1024 = 6144 | hold | none |
| 2.3(a)–(d) and Checks | zero noises; unbounded set; vol ≤ H² | score(nil) = 0; `exists_lt_of_lt_csSup` needs nonempty only (opened at the pin); dust^8·10N·H² ≤ dust^8·H³ = dust^5 | (a)–(d) hold; the Check on the junk value is out of step with 4.13(a) | C01 |
| 2.4(d) and Checks | f = 0; f = g = 0 | ent(left)/#b + ent(right) = ent(map(x,f)) + ent(x) − ent(map(x,f)); for f = g = 0 both decks ≤ 0, so ent(deck x) = 0 would be forced | hold | none |
| 2.5(a)–(c) and Checks | g = 0, κ = x; a = b = 0, f = g = id, κ = 0 | c∘((f,g),g) = (f, g−g) = inl∘f, c∘inl = id; triangular law then (a) then κ ≤ x then data processing with y = x: + δ(x); g = 0: equality up to δ; second: ent(x) ≤ ent(x) + δ | hold | none |
| 2.6(d), (e) and Checks | H = 10^6; identity part | 3dust^5 + dust^64 + 2L·dust^4, times G·H: 3G/H^4 + G/H^63 + 2LG/H^3 ≤ 3/H³ + 1/H^62 + 2/H = 2·10^−6 + 3·10^−18 + 10^−372 ≤ 1; 2L·v/G^100 ≤ v/G^65 from 2L ≤ G^35; (e): G·H·(dust^5 + dust^64) ≤ 2/H³ | hold | none |
| 2.7(d) and Checks | fair roll; roll {0,1,2} with bit 1 at 0 only | 2·toll = e, score = −ht ≤ 0; unfair: toll = e/3, score = −ht + L·e/3 > 0 for ht = 0, e > 0 | hold | none |
| 3.8(a)–(e) | Λ = ∅; #Λ = 1; J = 10^6 and J = 2^30 | Σ vol ≤ #Λ·H ≤ H²; fee(0)/G = dust/G > 0 = empty sum; F(∅) ≤ L·0; (J^5+1)/G ≤ 2/J^1019 ≤ 2·10^−6114; fee/2 + dust^5 ≤ dust/2 + v/(2G^64) + dust/2 = fee(v); J^5 = 2^150 at J = 2^30 | hold | none |
| 3.8(f) and its four Checks | the table above; c_λ ≥ −F(∅) from S = {λ}, T = ∅; F(S) = f(Σ_S g), c = 0 | as above; F(S) ≤ F(T) + F(S∖T) from subadditivity; `Finset.le_sum_of_subadditive` at the pin has `h_zero : f 0 ≤ 0` (through `to_additive` of `le_prod_of_submultiplicative`, `h_one : f 1 ≤ 1`), as the README says | hold | C02 |
| 3.9(b)–(e) and Checks | starter; e_q > e_p + ε^8; loss without its last term | 1/(4N) + 1/(4N) + εN ≤ 3/(4N), plus ε^16 ≤ 1/(4N): 1/N; 3/(4·10^6) = 7.5·10^−7; loss(q) − loss(p) < ε^16 − ε^9 and ≥ −ε^16 give 1 < 2ε^7 ≤ 2·10^−42; without the term the two losses are equal | hold | none |
| 3.10(b), (e) and Checks | I = ∅; one coupon | #Λ·M_I ≤ H·H; toll(nil) ≤ #I·M_I ≤ M_I²; 2L·M_I² ≤ M_I³/2 from 4L ≤ M_I; ht ≤ L·M_I + dust^64 + M_I³ ≤ M_I⁴; (L^32)^64 = L^2048 | hold | none |
| 3.10(d) from 3.8(e) | the served class | series by (b), (c); score ≤ Σ(award + fee) ≤ Σ S(d_λ) + Σ fee | holds | none |
| 3.11(a), (c) and Checks | J = ∅; twin against fountain | vol Pair ≤ G³ ≤ M_I; twin has e = vol S(r) = vol Pair(r)/2 | hold | none |
| 4.13(a), (g) | definition of rolling in SimultaneousArithmeticRealizationPartII §2.5(d); tracks in its §6.18(a) | rolling = traffic and the cap; H(x) ≤ vol a for every track, no rolling hypothesis; the note of a seat is a track with H = e(x) | (g) follows from (a) | none |
| 4.12, 4.13 Checks | D/Z = 1, rate log 3; empty context; pages | log 3 = 1.098612; ent(point) = 0; 2·#slots·#D on both sides | consistent | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ActivationOfProjectedProducts 1.1, 3.7, 3.8, 4.9, 4.11 | not readable | not checked | no text of this roadmap on main, at an open head or in the merge order; the filed text of that target has §§1, 7, 8, 9, 11 in Layers 1, 3, 3, 4, 4, which agrees with the ids |
| 1.1 | SimultaneousArithmeticRealizationPartII 3.6 | yes (its design) | yes: pairs of reads (a); H₀, Hw, enlarging the root set, equal entropies at feet known from each other (c) | |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes: reads, tests, determination at a depth | |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII 4.13 | yes (open head) | yes: (c), for exact A with A@0 = A, τ good for A + z, x, x′ live at A | bare id (R01) |
| 1.1 | SimultaneousFeasibilityOfPricesPartIV 2.4 | yes (its design) | yes: (c), for A of depths 0, good G with G@0 ≤ A + x ≤ G@0, y live at A, and the bid | bare id (R01) |
| 1.2 | SimultaneousArithmeticRealization 2.7, 2.8, 2.9 | not readable | not checked | as for ActivationOfProjectedProducts; the filed numbering agrees |
| 1.2 | SimultaneousArithmeticRealizationPartII 1.1, 1.2, 2.3, 2.5, 3.9 | yes | yes: FullAt 0 of a packet's deck (1.1(c)); ranks and entropies of blocks (1.2(c)–(d)); glue, sizes, copy_u = map(block, glue) (2.3(b)–(c)); e = ent/E, copies (2.5(a), (c)); vol S(r) ≤ G² (3.9(d)) | |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 1.2 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes (open head) | yes: prod(y,y) = map(y,inl) + map(y,inr) (1.1(c)); rank bound for StartsGE decks, rank of a push, ent under injective maps (1.2(b)) | |
| 1.2 | SimultaneousFeasibilityOfPrices 1.1 | not readable | not checked | filed numbering agrees |
| 2.3 | SimultaneousArithmeticRealizationPartII 1.1, 2.3, 2.5 | yes | yes: the preorder and its laws (1.1(b)); common lifts, copies (2.3(a), (c)); copies of piles (2.5(c)) | |
| 2.3 | SimultaneousFeasibilityOfPrices 1.5, 1.6 | not readable | not checked | |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3 | yes (open head) | yes: kits, reels, residual, flight, cap, traffic (2.2); Grading from traffic with image, kernel and block (2.3(a), route) | |
| 2.4 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes: ent(push) ≤ ent, subadditivity on pairs (1.2(b)) | |
| 2.4 | ActivationOfProjectedProductsPartII 1.1 | not readable | not checked | |
| 2.4 | SimultaneousArithmeticRealizationPartII 1.1, 1.2, 2.4 | yes | yes: cold-price comparisons for flights and factory outputs (2.4(c)) | |
| 2.5 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes: map(x, 0) = 0 (1.1(c)); triangular law (1.2(d)); data processing for Full(y), last clause of 1.2(c); δ ≥ 0 and fusion with 3w·δ (1.2(f)) | |
| 2.5 | SimultaneousArithmeticRealizationPartII 1.1 | yes | yes: monotonicity (1.1(b)), full decks (1.1(c)) | |
| 2.6 | SimultaneousArithmeticRealization 3.13 | not readable | not checked | |
| 2.6 | SimultaneousArithmeticRealizationPartII 1.1, 2.3, 2.4, 2.5 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes: ent(map(x, φ)) ≤ ent(x) is in 1.2(d) | |
| 2.6 | ActivationOfProjectedProductsPartII 1.1 | not readable | not checked | |
| 2.7 | SimultaneousArithmeticRealizationPartII 1.2, 2.3, 2.4, 2.5 | yes | yes: Π of decks as Σ of plants (1.2(c)); the family identity (2.4(a), the T1 clause) | |
| 2.7 | SimultaneousFeasibilityOfPrices 1.1, 1.4, 1.6 | not readable | not checked | |
| 2.7 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes | |
| 3.8 | SimultaneousFeasibilityOfPrices 1.5 | not readable | not checked | |
| 3.9 | SimultaneousArithmeticRealization 2.7, 2.8, 2.9, 3.12, 3.13 | not readable | not checked | §1.1(e) is used and not listed (C03) |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.4, 2.5 | yes | yes: carrying under traffic (2.4(b)); copies (2.5(c)) | |
| 3.9 | SimultaneousArithmeticRealizationPartIII 2.7, 3.13 | not readable | not checked | filed numbering agrees (§§7, 13 in Layers 2, 3) |
| 3.9 | PressureLawsAndTaggedPackets §2.1 | yes | yes: the world rules | |
| 3.10 | SimultaneousArithmeticRealizationPartII 2.5 | yes | yes | |
| 3.10 | SimultaneousFeasibilityOfPrices 1.1, 1.5, 1.6 | not readable | not checked | |
| 3.10 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 3.11 | SimultaneousArithmeticRealization 3.12 | not readable | not checked | |
| 3.11 | SimultaneousArithmeticRealizationPartII 2.3, 2.5 | yes | yes | |
| 3.11 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 4.12 | ActivationOfProjectedProducts 1.1, 3.6, 3.7, 3.8, 4.9, 4.11, 5.12, 5.13 | not readable | not checked | |
| 4.12 | SimultaneousArithmeticRealizationPartII 1.1, 3.6 | yes | yes: roots ≤ tap(vec) is its 3.6(c), sixth bullet, and (e) | |
| 4.12 | SimultaneousArithmeticRealizationPartIII 1.4 | not readable | not checked | |
| 4.12 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes: ent(mk(c, 0, p)) = ent_c(p) (1.2(a)); prod on representatives (1.1(a)) | |
| 4.13 | SimultaneousArithmeticRealization 2.8, 2.9, 3.12, 3.13 | not readable | not checked | §1.1(e) is used and not listed (C03) |
| 4.13 | SimultaneousArithmeticRealizationPartII 2.5, 3.6, 4.10, 4.12, 6.18 | yes | yes: rolling = traffic and the cap (2.5(d)); tuned signals (4.10(b)); springs open at vol a (4.12(a)); frames, tracks, H ≤ vol a with no rolling hypothesis (6.18(a)) | |
| 4.13 | SimultaneousArithmeticRealizationPartIII 1.4, 2.12 | not readable | not checked | |
| 4.13 | ActivationOfProjectedProducts 5.12, 5.13; ActivationOfProjectedProductsPartII 2.6 | not readable | not checked | |
| 4.13 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes: traffic of a kit is defined in 2.2 | |

Prose citations opened and found with the content named: PressureLawsAndTaggedPackets §§2.3 and 2.12; PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9(d) ("WAPI holds"); PressureLawsAndTaggedPacketsPartXI §§2.6, 3.10 and Layer 2; SimultaneousFeasibilityOfPricesPartIII §5.14 (cuts, receipts between wallets); SimultaneousFeasibilityOfPricesPartII §5.17; ChannelCoding §1.4 (on main); the section PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding, whose first statement in triangle form at (X, Y, Z) = (−x, z, y) and whose second statement with B trivial are the comparisons of 1.1(e) and 1.1(d).

The dependency check on this head:

```
depcheck: 125 roadmaps, 570 edges, 0 problem(s)
```

The section check on this head:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
sections: 0 finding(s) against f23d7e3762b6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither shows an UPWARD or CYCLE line; R01 says what they did not read.

## Verified sound

- Declarations read: 1 (`le_sum_of_dyadic_split`), with its elaborated type; true as typed and equal to 3.8(f). No `set_option`, no `lemma`, no sorry'd data, one module docstring, Mathlib imports only.
- Targets read: 13 sections (1.1–4.13), every clause, with the Conventions, the comparison with the manuscript, the consumers, the scope and the contracts; the whole README and the whole Lean file.
- Headline theorems: 3.8(e), 3.8(f), 3.10(d), 4.13(a) with (g). The three on the roadmap's carriers are not statable at the pins (no flow, kit, deck, grid or theater in the pinned Mathlib or Tau Ceti; the README's contract "uses no declaration of the pinned Tau Ceti" is consistent with that), and the docstring names each with what it lacks. Nothing stands in for them.
- Checks tested: 41 read, 33 recomputed with the values in the table; 8 (the empty root set and one root of 1.1, both of 4.12, the pages and the null run of 4.13, the two word-sense Checks) rest on suppliers I could not open and were tested for consistency with the statements only.
- Mathlib declarations opened at the pin: 10 (`csSup_le`, `le_csSup`, `exists_lt_of_lt_csSup` with its dual `exists_lt_of_csInf_lt`, `csInf_le`, `Real.sSup_of_not_bddAbove`, `Finset.expect`, `Fintype.sum_sigma`, `Finset.exists_subset_card_eq`, `Finset.le_sum_of_subadditive`), each in the file the README names and with the hypotheses the README states.
- Locators verified: OAI26TSF, all 11 (Section 9.1 and Definitions 9.1–9.3 on p. 227, Definition 9.4, Example 9.5 and Theorem 9.6 on p. 228, the two passages on p. 230, Lemma 9.7 on p. 231, the proof of Theorem 9.6 from p. 233, Theorem 9.27 on p. 260; OAI26TSF lines 11304–11378, 11431, 11466, 11498, 11621, 12961), with the six lines of the comparison against the text. OAI26lib: 8 of the 31 files opened (Cash/Tensor, Cash/Receipt, Ord/Grade, Tag/Competition, Cash/Batch, Bridge/Link, Ord/Pile, Cash/Part); every declaration name the README gives for them is there, `Receipt.Series.tensor` has the statement of 3.8(e), `Pile.cap` and `Theater.Rolling` those of 4.13(a) and (g), and the library's form of 3.9(c) takes an unused rolling hypothesis, as the README says.
- Sibling citations checked: 45 rows above, 27 opened and found, 18 not readable.
- Ownership: receipts, awards, series, the ledger, plays, displays and shares are stated in no roadmap on main and in none of the open heads I searched by name of the object (the receipts of PressureLawsAndTaggedPacketsPartXI §2.6 and of SimultaneousFeasibilityOfPricesPartIII §5.14 are other objects, as the Conventions say); the trace-level triangle and data processing are cited from their owners, which name 1.1(d) and (e) as their instances. No other `Suggested.lean` declares `le_sum_of_dyadic_split`.
- The pull request changes only the package's folder; `additions.json` is empty and the README states no gap.
- Filed text: 19 sections compared (the five opening paragraphs and §§1–14 of board issue 41550); departures: none. 3.8(f) and 4.13(g) are additions, each beside the filed statement; the statuses of 1.1(d), (e), 2.5(c), 2.6(b) and 3.9(a) are the filed ones with the clauses they rest on named.

Source independence: 12 passages compared with 2 sources (the six lines of the comparison, the Summary, 2.3, 2.4 and 3.8 against OAI26TSF Section 9.1; the routes of 3.8 and the definitions of 2.3 against the comments and statements of Cash/Tensor and Cash/Receipt), none shared beyond titles quoted as names; largest share OAI26lib, 13 of the 18 locator lines; contents compared with the folders of OAI26lib and with Section 9.1 of OAI26TSF: the layers are the roadmap's own (Layer 2 draws on two folders, Layer 3 on two), while eight sections each restate one file of the library, in an order the Needs lines force (2.3 → 2.6 → 2.7 → 3.8 → 3.10 → 3.11).

Research link: 3.8(e) and 3.10(d) are the library's form of Theorem 9.6 of OpenAI (2026), used through Theorem 9.27 there in its proof of finiteness of Tate–Shafarevich groups; 1.1 and 2.5 are counterparts of Ruzsa-type entropy inequalities (Tao, arXiv:0906.4387, as PressureLawsAndTaggedPacketsPartV cites it). Rests on the README Summary and on OAI26TSF Section 9.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for the openai/math library, unrefereed, which carries 3.8(e), 3.10(d) and 4.13(a) (files opened); 3.8(f) and 4.13(g) are derived here from it. Field: mathematics (entropy inequalities serving arithmetic). The sources' author, OpenAI, is not the pull request's author.

## Not verifiable

- The sections cited of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartIII (18 rows): none of the five is on main, at an open pull request's head or in the merge order, and the board checkout I was given holds only their filed targets. The layer and section numbers the README uses agree with the numbering of those filed targets; whether each section states what is used, with hypotheses that cover the use, could not be checked.
- The sections of SimultaneousArithmeticRealizationPartV named in the comparison and in the scope (its §§1.1–1.7, 3.13–3.15, 4.18–4.20, 5.21–5.24): the same.
- 23 of the 31 library files (the locators of 1.1, 1.2, 2.5, 2.7, 3.11, 4.12 and most of 4.13): not opened; the statement that every clause has a declaration with a closed term was checked on the 8 files above only, and nothing was built.
- T2 statements (1.1(b), (c), 2.4(a)–(c), 4.12(c), 4.13(c), (d)): their truth rests on the library's proofs; I checked their consistency with the Checks and with the clauses that use them, not the proofs.

## Questions for the author

- 2.3(d) and every later statement keep Rolling(t) although only its cap half is used before 2.4(b), and 4.13(a) proves the cap for every theater. Is the intention that an implementer proves 2.3(d) under the cap alone and states Rolling(t) for agreement with the library? If so a sentence in 2.3 would say it (see C01).

## Source issues

- none

## For the human reviewers

- Merge order: five suppliers this roadmap cites on its Needs lines (ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartIII) are absent from the merge order, from main and from the open pull requests; the order lists this roadmap at line 602.
- Licence: both sources are unrefereed, machine-written texts in the repository openai/math (Apache-2.0 by its LICENSE file, as `sources.toml` records); `le_sum_of_dyadic_split` abstracts the induction of `Receipt.Series.depth` in lean/OAI/NumberTheory/EllipticRank/Gate/Cash/Tensor.lean, with other names and another statement.
- Arrangement: eight of the thirteen sections each restate one file of that library (2.3 Cash/Receipt, 2.4 Ord/Grade, 2.5 Ord/Cut, 2.6 Cash/Part, 3.8 Cash/Tensor, 3.9 Tag/Competition, 3.10 Cash/Batch, 3.11 Cash/Play), as the filed text asks; the layers do not follow its folders.
- Not tested: 23 of the 31 files of the source with the largest share of the locators were not opened, so wording was compared against 8 files of it and against Section 9.1 of the manuscript.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f42bae480d83b26b09fe74712da203b01bd49f12", "job": "RT-SimultaneousArithmeticRealizationPartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
