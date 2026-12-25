<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44999#issuecomment-8055404383 -->
Red team round 2 pass b (claude) of 7bdcc1e

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (the six lines of the comparison, the Summary and the definitions of 2.3 against OAI26TSF Section 9.1, Definition 9.4, Example 9.5 and Theorem 9.6; the statements and prose of 1.1, 1.2, 2.5, 2.7(d), 3.11, 4.12(c), 4.13(c)–(f) against the docstrings and statements of Lesson/DPI, Lesson/Triangle, Ord/Ramp, Ord/Double, Ord/Cut, Cash/Pad, Cash/Play, Bridge/Share, Bridge/Release, Bridge/Rise, Bridge/Screen, Tag/Line), none shared beyond formulas, declaration names and quoted titles; largest share OAI26lib, 13 of the 13 Locators lines (OAI26TSF appears on 3 of them and in the closing comparison); contents compared with the folders of OAI26lib and with Section 9.1 of OAI26TSF: independent (Layer 1 draws on Lesson and Ord, Layer 2 on Cash and Ord, Layer 3 on Cash and Tag, Layer 4 on Bridge, Stock and Tag; the order 1.2 → 2.3 → 2.6 → 2.7 → 3.8 → 3.10 → 3.11 and 4.12 → 4.13 is forced by the Needs lines).

**Research link:** 3.8(e) and 3.10(d) are the formal library's form of Theorem 9.6 (tensorization of optimal scores) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, used through its Theorem 9.27 in that collection's assemblies on zeros of elliptic L-functions, rank and Ш. Rests on the README Summary and on OAI26TSF pp. 227–228 and 260, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for the openai/math library, unrefereed, which carries 3.8(e), 3.10(d) and 4.13(a) (files opened); 3.8(f) and 4.13(g) are derived here from it. Field: mathematics (entropy inequalities serving arithmetic). The sources' author, OpenAI, is not the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second round. Every finding and correction of the first round is repaired at this head or settled with a reason that I tested and that still holds; no repair introduced an error. The full pass was run again, this time against the texts the first pass b could not open: the five suppliers that exist only as design submissions (read at their current heads), and 15 files of the formal library that the first pass b had not opened. No stated result, Check, route or comparison was found false; the 242 library declaration names of the Locators lines are all present in the 30 files they name; the filed text is carried without departure. Accepted; two small corrections and one format note, none blocking, and four facts for the human reviewers.

Source independence: 16 passages compared with 2 sources (the six lines of the comparison, the Summary and the definitions of 2.3 against OAI26TSF Section 9.1, Definition 9.4, Example 9.5 and Theorem 9.6; the statements and prose of 1.1, 1.2, 2.5, 2.7(d), 3.11, 4.12(c), 4.13(c)–(f) against the docstrings and statements of Lesson/DPI, Lesson/Triangle, Ord/Ramp, Ord/Double, Ord/Cut, Cash/Pad, Cash/Play, Bridge/Share, Bridge/Release, Bridge/Rise, Bridge/Screen, Tag/Line), none shared beyond formulas, declaration names and quoted titles; largest share OAI26lib, 13 of the 13 Locators lines (OAI26TSF appears on 3 of them and in the closing comparison); contents compared with the folders of OAI26lib and with Section 9.1 of OAI26TSF: independent (Layer 1 draws on Lesson and Ord, Layer 2 on Cash and Ord, Layer 3 on Cash and Tag, Layer 4 on Bridge, Stock and Tag; the order 1.2 → 2.3 → 2.6 → 2.7 → 3.8 → 3.10 → 3.11 and 4.12 → 4.13 is forced by the Needs lines).

Research link: 3.8(e) and 3.10(d) are the formal library's form of Theorem 9.6 (tensorization of optimal scores) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, used through its Theorem 9.27 in that collection's assemblies on zeros of elliptic L-functions, rank and Ш. Rests on the README Summary and on OAI26TSF pp. 227–228 and 260, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for the openai/math library, unrefereed, which carries 3.8(e), 3.10(d) and 4.13(a) (files opened); 3.8(f) and 4.13(g) are derived here from it. Field: mathematics (entropy inequalities serving arithmetic). The sources' author, OpenAI, is not the pull request's author.

## The findings of round 1, one by one

| round 1 remark | state at this head | witness |
| --- | --- | --- |
| pass a F01, pass b F01 (P2): the supplier citations of the Needs lines are bare ids, and five suppliers stand in no merge order | settled as "not actionable in this package"; the reason holds, so it is not raised again. Partly repaired where it could be | The one supplier with a content pull request is now signed: the Needs line of 1.1 reads "SimultaneousFeasibilityOfPricesPartIII §4.13" (line 86, and twice in the Layer 1 Dependencies, line 132), and the section check now lists that roadmap among the heads it read (output below). The Conventions (line 34) now say which seven roadmaps are written bare and that "such an id always names a section of the roadmap written before it, never a section of this roadmap". I tested the reason again today: none of the seven has an open roadmap pull request today; on a test copy of the README in which only the citations of the two suppliers that are accepted designs (SimultaneousFeasibilityOfPricesPartIV, SimultaneousArithmeticRealizationPartII) carry the sign, the section check gives 39 lines "UNRESOLVED … no roadmap has that name" where the README as it stands gives 0. A sign therefore makes the package refuse, and no wording of this README places it after suppliers that are in no merge order. What a human can do is under "For the human reviewers" |
| pass a C01, pass b C01: the Check on the junk value of 2.3 described a case 4.13(a) excludes | repaired | Line 170, "The junk value does not occur": "It does not occur in any theater: every pile on a shape a has e ≤ vol(a), with no hypothesis on the theater (4.13(a), which this Check alone uses; 2.3 does not need 4.13)". Recomputed: merit ≤ score ≤ L·e ≤ L·vol(src), since ht, toll, ramp ≥ 0. The forward reference is marked as the Check's only, and 4.13(a) does not use 2.3 (only 4.13(e) does) |
| pass a C02: the route of 3.8(d) identified products over nested index sets | repaired | Line 326: induction on d "for all finite families in P with at most H members at once", the hypothesis applied to "the subfamilies q\|π and q\|¬π themselves, each indexed by its own subtype of Λ", recombined by `Fintype.sum_subtype_add_sum_subtype` (present at the pin, `Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`, through `to_additive` of `Fintype.prod_subtype_mul_prod_subtype`). Recomputed at d = 0 (∅ and one element), #Λ = 2, #Λ = 3: the factor is d + 1 each time (table below). This is the filed route of §8(d) |
| pass a C03, pass b C02: the one Lean declaration was a statement on free variables | repaired | `Suggested.lean` declares nothing; its docstring names 3.8(e), 3.10(d), 4.13(a) with (g) and what each lacks, and says why 3.8(f) is not stated. README line 46 and the Summary (line 8, "Its combinatorial core is a lemma on set functions") agree with it |
| pass a C04, pass b C03: Needs lines omitted sections their statements use | repaired, with one item of the same kind left (C01 below) | 2.6 now lists ActivationOfProjectedProductsPartII 1.2 and SimultaneousFeasibilityOfPrices 1.5 (line 255); 4.13 lists §2.3 and SimultaneousArithmeticRealization 1.1 (line 515); 3.9 lists SimultaneousArithmeticRealization 1.1 (line 374); 2.3 lists SimultaneousArithmeticRealization 2.7 and 2.9 (line 162). The four Dependencies paragraphs agree with the Needs lines item for item |
| pass a N01: "lanes" for D and for D ⊔ D | repaired | 4.13(f), line 502: "Let D be the set of lanes of the stage (SimultaneousArithmeticRealization §2.8), not the unit of D/Z … λ running over D ⊔ D". The library's page map is on `t.Lane → t.R` with the two halves `inl`, `inr` (Tag/Line.lean, `Stage.pages`), which is this |
| pass b N01: "studio" in the docstring | repaired | The docstring reads "the letter environment `lab r` of a shard" |
| pass b N02: cite EntropyAndSourceCoding §1.4 by id | disputed by the repair, and rightly | Two open pull requests each add a §1.4 to EntropyAndSourceCoding, with different titles ("Entropy of products of independent labels in groups" and "The equality case of relabelling"; both heads opened); on main its Layer 1 ends at 1.3. The description names the section whatever id it takes |
| pass a, question on "exactly the constants" in the Check on the empty root set | answered in the Check | Line 93. I checked the three clauses it cites in the design of ActivationOfProjectedProducts: §3.8(d) ("f is supported on roots(τ) when B is based on roots(τ)"), §1.2(i) ("A nonempty sound chart contains a root"), §4.9(c) ("f supported on s is live at roots(s, d)"). The argument is complete |

## C01 — The statement of 2.5 is about "a flow satisfying the flow laws", and no line of the README says where flows and the flow laws are stated

An implementer who starts 2.5 from its Needs line (line 222: §2.4, PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2, SimultaneousArithmeticRealizationPartII 1.1) finds decks and the preorder but not the two notions its first sentence quantifies over (line 205, and again in its second Check, line 230). They are PressureLawsAndTaggedPackets §1.7 ("Flows, contexts, dominance and rebates") and §1.8 ("The flow laws") at that roadmap's open head; the README cites that roadmap only for §§1.6, 2.1, 2.3 and 2.12, and neither the Notation bullet, the list "It leaves" nor the contract "From TauCetiRoadmap.PressureLawsAndTaggedPackets" names flows. They are reached today only through PressureLawsAndTaggedPacketsPartV §1.1, whose own Needs line cites §1.7. The same holds for "the kit's flow" of 2.3 and 2.4.

Add PressureLawsAndTaggedPackets §§1.7 and 1.8 to the Needs line of 2.5 (and to the Dependencies paragraph of Layer 2), and one entry to that roadmap's contract: "§§1.7 and 1.8: flows and the flow laws (2.3–2.5)". No order changes: that roadmap is already a supplier.

## C02 — "Downstream consumers" says that SimultaneousArithmeticRealization names 3.8(e), 3.10(d) and 3.11; its newest design does not

The second bullet of "Downstream consumers" (line 549) says that SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII name 3.8(e), 3.10(d) and 3.11 in their account of the chain. For SimultaneousArithmeticRealizationPartII this is so (its Scope names "SimultaneousArithmeticRealizationPartIV §3.11" and "§§3.8(e) and 3.10(d)"). The base roadmap has three open design submissions; the newest, the one the repair read, names this part only as a consumer of its §§2.7–2.9, 3.12(b)–(d), 3.13(a)–(b), 1.1(e) and 3.15(d), and cites no section of this part; of the two older ones, one names 3.8(e) and 3.10(d) in its chain and the other names this part by its subject only. A sentence true of all three: "SimultaneousArithmeticRealizationPartII names 3.8(e), 3.10(d) and 3.11 in its account of the chain to the realization theorem; SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartIII name this part in prose only."

## N01 — The Conventions give the numbers held by the layers of SimultaneousArithmeticRealizationPartIII as 1–4, 5–12 and 13–16 (line 34); its design also has 3.17, a Layer 0 (0.18, 0.19) and 2.20. Nothing cited here is affected; "1–4, 5–12 and 13–17" would match.

## Declarations of Suggested.lean

| declaration | context | README | each side | result |
| --- | --- | --- | --- | --- |
| none (the file holds the module docstring and an empty namespace `TauCetiRoadmap.SimultaneousArithmeticRealizationPartIV`) | `module`; one import, `Mathlib.Basic.Real.Basic`, which exists at the pin | Conventions "Formal statements" (line 46): "The roadmap's Lean file states nothing" | Docstring: three headlines not statable, each with its missing carriers. Pins: no structure `Kit`, `Deck`, `Shard`, `Theater` or `Receipt` in the pinned Mathlib or Tau Ceti; the only `Flow` structures are Mathlib's dynamical `Flow` (`Mathlib/Dynamics/Flow.lean`) and Tau Ceti's network `Flow` (`TauCeti/Combinatorics/Network/Flow.lean`), neither the flow of a setup | the docstring's claims hold; nothing stands in for a headline; no `set_option`, no `sorry`, no `lemma` |

Headline theorems of the README: 3.8(e), 3.10(d), 4.13(a) with (g). None is statable at the pins; each is named in the docstring. 3.8(f) is statable from Mathlib but is a lemma on an arbitrary real function of finite sets, and both passes of round 1 asked for its removal; its absence is no defect.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Scales (S1)–(S3) against SimultaneousFeasibilityOfPrices §1.5 (design) | the inequalities of §1.5(a) | 10^6 ≤ J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M ≤ 2^J, H = M^(J^4), fee(v) = dust + v/G^64: the README's scale, with M written M_I. G ≥ L^32 ≥ l^1024; 4L ≤ L² ≤ G^(1/16); H ≤ 2^(J·J^4) | hold | none |
| Dial (D1)–(D3) against SimultaneousArithmeticRealization §2.7 (design) | the clauses of §2.7 | G^10000 ≤ N, N^10000 ≤ n ≤ H, H^10000 ≤ 1/s, s^(−1000) ≤ zmin ≤ M, M^(100000d) ≤ 1/ε, 10^6 ≤ d: as the README has them. 1/s ≤ s^(−1000) as 1/s ≥ 1; 4N² ≤ 4M² ≤ M³ for M ≥ 4; εN ≤ N/(4N²) | hold | none |
| Units, 1.2 and its Checks against SimultaneousArithmeticRealization §§2.8, 2.9 | one-point shard; dbl(r) | E(r) = n·#(r × rows)·W = 2nNW; E(dbl r) = 4nNW; vol S(r) = ρ·width ≤ G·G; vol Pair = 2 vol S ≤ 2G² ≤ G³ for G ≥ 2 | hold | none |
| 1.2(a) | i = 0, i = 2N − 1; null pile | rise = 10N and 5; library `Stage.rise` = 5·(2N − i); rank ≤ 10N·n·ent, over Z = n·E: 10N·e; 0 = 10N·0 | holds | none |
| 1.1(d) from SimultaneousFeasibilityOfPricesPartIV §2.4(c) (design) | (x, −y, f), A = roots(t, 0), G = A + tap(x, 0) | clause: H(G; φ∘x − φ∘y′) ≤ H(G; x − y′) + p for G@0 ≤ A + x ≤ G@0, y′ live at A, Bid(A + x@(−1) + (φ∘x)@0; p). With y′ = −y: left f∘(x + y), right x + y, p = −H₀(s, x) + H₀(s, f∘x) from 1.1(c), a bid lowered to a smaller test | the stated (d); library `Over.dpi` has the same statement | none |
| 1.1(e) from SimultaneousFeasibilityOfPricesPartIII §4.13(c) (open head) | (−x, y, z), A = roots(t, 0) | clause: H(G; x − x′) ≤ H(G; z − x) + H(G; z − x′) + p(A + z@(−1)), G = A + z. Substituted: −x − y; z + x; z − y; p = 0 − Σ_s e(ρ) | the stated (e); library `Over.triangle` reads H₀ t (x + y) ≤ H₀ (s ∪ t) (z + x) + H₀ (s ∪ t) (z + −y) − H₀ s z | none |
| 1.1 Checks | f = id; f = 0; x = y = 0; s = ∅ | both sides H₀(s ∪ t, x + y); 0 ≤ H₀(s ∪ t, x + y) − H₀(s, x); 0 ≤ 2H₀(s, z) − H₀(s, z) = Σ e; constants only (the three clauses of the supplier, above) | hold | none |
| 2.3(c), (d) and the repaired Check | unbounded set; null entry; vol ≤ H² | `exists_lt_of_lt_csSup` and `csSup_le` ask nonemptiness only (opened at the pin); merit ≤ L·vol(src) in every theater; dust^8·10N·H² ≤ dust^8·H³ = dust^5 | hold | none |
| 2.4(d) | f = 0; f = g = 0 | ent(left)/#b + ent(right) = ent(map(x, f)) + ent(x) − ent(map(x, f)); for f = g = 0 both decks ≤ 0, forcing ent(deck x) = 0. rate_x: library `rate hx f = (hx.residual f).cap − hx.cap`, the README's sign | hold | none |
| 2.5(a)–(c) against Ord/Cut.lean | c((p₁, p₂), β) = (p₁, p₂ − β); g = 0, κ = x; a = b = 0, f = g = id, κ = 0 | c∘((f, g), g) = (f, g − g) = inl∘f, c∘inl = id (library: c = fst − inr∘snd); (c) is (b) with the roles (q∘g, p∘f; b, a), needing ent(map(κ, p∘f)) ≤ ent(map(κ, f)) = 0; g = 0: equality up to δ(x); second Check: ent(x) ≤ ent(x) + δ(x) | hold | none (C01 on its Needs line) |
| 2.6(b)–(e) | H = 10^6; identity part | e(y) + e(z) = ent(left)/(#b·E) + ent(right)/E = e(x); 3dust^5 + dust^64 + 2L·dust^4, times G·H, ≤ 3/H³ + 1/H^62 + 2/H = 2·10^(−6) + 3·10^(−18) + 10^(−372); 2L·v/G^100 ≤ v/G^65 from 2L ≤ G^35; (e): G·H·(dust^5 + dust^64) ≤ 2/H³ | hold | none |
| 2.7(d) against Cash/Pad.lean | fair roll; roll {0, 1, 2}, bit 1 at 0 only | ask = e or 0 by the bit, 2·toll = e, score = −ht ≤ 0; unfair: toll = e/3, score = −ht + L·e/3 > 0 at ht = 0, e > 0 | hold | none |
| 3.8(d), repaired route | Λ = ∅; #Λ = 1; #Λ = 2 at d = 1; #Λ = 3 at d = 2 with π true on 2; π true everywhere | ∅: award ≤ 0; one: award(q_λ) + fee(v_λ)/G; two: Σ(award + fee/G) + fee(v₁ + v₂)/G ≤ Σ(award + 2fee/G), using fee(Σv) ≤ Σ fee(v) for a nonempty family; three: Σ(award + 2fee/G) + Σ fee/G = Σ(award + 3fee/G); everywhere: the empty side adds ≤ 0 | holds with factor d + 1 | none |
| 3.8(e) | Λ = ∅; J = 10^6 | −ht ≤ 0; (J^5 + 1)/G ≤ 2J^5/J^1024 ≤ 2·10^(−6114) ≤ 1/2; fee/2 + dust^5 ≤ fee/2 + dust/2 ≤ fee | holds | none |
| 3.8(f) and its Checks | Λ = {1, 2}, a = 0, c = 1, F = (0, 1, 1, 4); S = {λ}, T = ∅; F(S) = f(Σ_S g), c = 0 | 4 ≤ 1 + 1 + 2, 4 ≤ 4 + 0 + 2, 1 ≤ 0 + 1 + 1; conclusion at d = 1: 4 ≤ 4, and 4 > 2; c_λ ≥ −F(∅) ≥ 0; `Finset.le_sum_of_subadditive` at the pin asks `f 0 ≤ 0` (`h_one : f 1 ≤ 1` before `to_additive`) | hold | none |
| 3.9(c), (e) against SimultaneousArithmeticRealizationPartIII §3.13 (design) | starter; e_q > e_p + ε^8; loss without its last term | starter: ht ≤ h_A + 1/(4N), e ≥ e_A − 1/(4N), widths N^10/4 ≤ room(0, i), s^5/4 ≤ trim(i), room(b, i) ≤ N^10 for b ≤ 1: as the README uses them; loss ≤ 3/(4N) + ε^16 ≤ 1/N; loss(q) − loss(p) < ε^16 − ε^9 and ≥ −ε^16 give 1 < 2ε^7; without the term the two losses are equal | hold | none |
| 3.10(b), (d), (e) | I = ∅; one coupon | #Λ·M_I ≤ H²; toll(nil) ≤ #I·M_I ≤ M_I²; 2L·M_I² ≤ M_I³/2; ht ≤ L·M_I + dust^64 + M_I³ ≤ M_I⁴; one coupon: dust^5 ≤ fee(v) | hold | none |
| 3.11 against SimultaneousArithmeticRealization §3.12(c), (d) and Cash/Play.lean | J = ∅; twin against fountain | demand: shapes of g(one), noise keys in U ⊔ {none}, all bounds M_I; library `Mist` has `all`, `rate`, `cost`, `set`, `home`, `best`; twin has e = vol S(r) = vol Pair(r)/2 | hold | none |
| 4.12(c), 4.13(c)–(f) against Bridge/Share, Release, Rise, Screen and Tag/Line | the hypotheses of each library statement | `Share.joint` and `Matched.fee` take `Disjoint τ.roots s`, as the README's "s ∩ roots(τ) = ∅"; `Matched.run` is from `Share τ (tap z) z p.packet`; `Screen.price` needs `v.root ∉ w.roots`; `pages` is a bijection onto `Page r → Lane → R` | the README has each hypothesis | none |
| 4.13(a), (g) against SimultaneousArithmeticRealizationPartII §§2.5(d), 6.18(a) (design) | definition of rolling; tracks | rolling = traffic and the cap; H(x) ≤ vol a for every track, with no rolling hypothesis; the note of a seat is a track with H = e(x) | (g) follows from (a) | none |
| Comparison with the manuscript, lines 1–6 | OAI26TSF Definition 9.4, Example 9.5, Theorem 9.6 | score −h + L·e(x) − 2L·𝔼e(output) (OAI26TSF line 11349); S a mean of tier suprema (lines 11347–11352); maximum zero (line 11356); within v/E_65 + δ_8, height E_27·v + δ_8, a second round (lines 11361–11366); joint bound and converse (lines 11367–11379) | each line says what the manuscript says | none |

## Supplier citations

The five suppliers marked "design" were read at the heads of their open design submissions on the board (SimultaneousArithmeticRealization at the newest of its three); SimultaneousArithmeticRealizationPartII and SimultaneousFeasibilityOfPricesPartIV at their accepted designs; the others at the heads of their open roadmap pull requests.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ActivationOfProjectedProducts 1.1, 3.7, 3.8, 4.9, 4.11 | yes (design) | yes: environments (1.1); feet and cold values (3.7); bids pass to smaller tests, known and live signals, feet known from each other (3.8(a), (d), (e)); roots(s, d) a foot of value d·Σe, live signals supported on s, feet over disjoint roots (4.9(b)–(d)); entropy at a foot, pairs, constants (4.11(b), (c)) | |
| 1.1 | SimultaneousArithmeticRealizationPartII 3.6 | yes (design) | yes: H₀, Hw and their laws | |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes ("Reads, tests and recoverability") | |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §4.13 | yes | yes: clause (c), quoted in the table above; that roadmap names this instance | signed in the repair |
| 1.1 | SimultaneousFeasibilityOfPricesPartIV 2.4 | yes (design) | yes: clause (c), with the hypotheses the route checks | |
| 1.2 | SimultaneousArithmeticRealization 2.7, 2.8, 2.9, 3.13 | yes (design) | yes: dials; shards, rows, S(r), Pair(r), adjust; E(r), Z(r); tone (3.13(b)) | |
| 1.2 | SimultaneousArithmeticRealizationPartII 1.1, 1.2, 2.3, 2.5, 3.9 | yes (design) | yes: FullAt 0; blocks; glue and copies; e = ent/E(r), copies of piles; "vol S(r) ≤ G²" (3.9) | |
| 1.2 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes ("Decks"; "Rank, entropy, data processing and the Ruzsa inequality") | |
| 1.2 | SimultaneousFeasibilityOfPrices 1.1, 1.5 | yes (design) | yes: volumes of products; the scale | the same sections stand at SimultaneousFeasibilityOfPricesPartII §§0.1 and 0.5 (see the last section) |
| 2.3 | §1.2; SimultaneousArithmeticRealization 2.7, 2.8, 2.9 | yes (design) | yes: 10N ≤ n ≤ H from the dial; E(r) | |
| 2.3 | SimultaneousArithmeticRealizationPartII 1.1, 2.3, 2.5 | yes (design) | yes: the preorder; common lifts and copies; copies of piles, ht ≥ 0 | |
| 2.3 | SimultaneousFeasibilityOfPrices 1.1, 1.5, 1.6 | yes (design) | yes: shapes; dust; rolls with a fair bit (1.6(a)) | |
| 2.3 | PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes: kits; decks and ent | flows themselves are PressureLawsAndTaggedPackets §1.7 (C01) |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3 | yes | yes: reels, residual, flight, credit, traffic (2.2); "The setup of every kit with traffic has Grading" (2.3(a)) and its route (image, kernel, block) | |
| 2.4 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes | |
| 2.4 | ActivationOfProjectedProductsPartII 1.1 | yes (design) | yes ("Booths, solo prices and offers") | |
| 2.4 | SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealizationPartII 1.1, 1.2, 2.4 | yes (design) | yes: shards; packets; blocks; cold-price comparisons | |
| 2.5 | §2.4; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2; SimultaneousArithmeticRealizationPartII 1.1 | yes | yes: map by 0, the triangular law, data processing for full decks, the defect; monotonicity | the flow laws are not listed (C01) |
| 2.6 | §§2.3, 2.4, 2.5; SimultaneousArithmeticRealization 2.8, 2.9, 3.13 | yes (design) | yes: sites; E(r), Z(r); tone | |
| 2.6 | SimultaneousArithmeticRealizationPartII 1.1, 2.3, 2.4, 2.5 | yes (design) | yes: repeat(r, b), glue; rolling gives traffic (2.5(d)) | |
| 2.6 | SimultaneousFeasibilityOfPrices 1.1, 1.5 | yes (design) | yes | |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes | |
| 2.6 | ActivationOfProjectedProductsPartII 1.1, 1.2 | yes (design) | yes: solo prices; "Sector types on stations" | |
| 2.7 | §§2.3, 2.6; SimultaneousArithmeticRealization 2.9; SimultaneousArithmeticRealizationPartII 1.2, 2.3, 2.4, 2.5 | yes (design) | yes | |
| 2.7 | SimultaneousFeasibilityOfPrices 1.1, 1.4, 1.6 | yes (design) | yes: Hom, catalogs; bundles; coupons with "S summed", pad(α) with the empty fog, the first projection when the bit is 1, S = 0 | |
| 2.7 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes | |
| 3.8 | §§2.3, 2.6, 2.7; SimultaneousArithmeticRealization 2.8, 2.9; SimultaneousArithmeticRealizationPartII 2.3, 2.5; SimultaneousFeasibilityOfPrices 1.1, 1.5, 1.6 | yes (design) | yes | |
| 3.9 | §1.2; SimultaneousArithmeticRealization 1.1, 2.7, 2.8, 2.9, 3.12, 3.13 | yes (design) | yes: stocks with slots (1.1(e)); items with h and e (3.12(b)); lift and tuning with Fit(N^10, s^5, …) (3.13(a), (b)) | |
| 3.9 | SimultaneousArithmeticRealizationPartII 2.3, 2.4, 2.5 | yes (design) | yes | |
| 3.9 | SimultaneousArithmeticRealizationPartIII 2.7, 3.13 | yes (design) | yes: costumes; starters, initial supply, room and trim with the bounds used | |
| 3.9 | SimultaneousFeasibilityOfPrices 1.1, 1.5; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes ("The world rules") | |
| 3.10 | §§2.3, 2.6, 2.7, 3.8, 3.9; SimultaneousArithmeticRealization 2.8, 2.9, 3.12; SimultaneousArithmeticRealizationPartII 2.3, 2.5; SimultaneousArithmeticRealizationPartIII 3.13 | yes (design) | yes | |
| 3.10 | SimultaneousFeasibilityOfPrices 1.1, 1.5, 1.6; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes: the value S of a coupon and of a product | |
| 3.11 | §§1.2, 2.3, 2.7, 3.9, 3.10; SimultaneousArithmeticRealization 2.8, 3.12 | yes (design) | yes: demands with bounds M_I (3.12(c)); scripts with U, a roll and J (3.12(d)) | |
| 3.11 | SimultaneousArithmeticRealizationPartII 2.3, 2.5; SimultaneousArithmeticRealizationPartIII 3.13; SimultaneousFeasibilityOfPrices 1.1, 1.5, 1.6; PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 4.12 | ActivationOfProjectedProducts 1.1, 3.6, 3.7, 3.8, 4.9, 4.11, 5.12, 5.13 | yes (design) | yes: earnings of a trace (3.6); codes, seats, fresh batches (5.12); rosters (5.13) | |
| 4.12 | SimultaneousArithmeticRealizationPartII 1.1, 3.6; SimultaneousArithmeticRealizationPartIII 1.4 | yes (design) | yes: "Realizations of a live signal" | |
| 4.12 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes | |
| 4.13 | §§1.1, 1.2, 2.3, 2.7, 4.12; SimultaneousArithmeticRealization 1.1, 2.8, 2.9, 3.12, 3.13 | yes (design) | yes: lab(r) with D/Z = 1/E(r) (2.9); Pe and Ph (3.12(b)); line and the lanes D ⊔ D (3.13(a)) | |
| 4.13 | SimultaneousArithmeticRealizationPartII 2.4, 2.5, 3.6, 4.10, 4.12, 6.18 | yes (design) | yes: rolling (2.5(d)); tuned signals; springs; frames, tracks and "H(x) ≤ vol a" (6.18(a)) | |
| 4.13 | SimultaneousArithmeticRealizationPartIII 1.4, 2.12 | yes (design) | yes ("Types along stations; minting; seats") | |
| 4.13 | ActivationOfProjectedProducts 1.1, 3.7, 3.8, 4.9, 5.12, 5.13; ActivationOfProjectedProductsPartII 1.2, 2.6 | yes (design) | yes ("Studios and typed signals") | |
| 4.13 | SimultaneousFeasibilityOfPrices 1.1; PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §2.2; PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes | yes | |

Prose citations opened and found: PressureLawsAndTaggedPackets §§2.3 and 2.12; PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9; PressureLawsAndTaggedPacketsPartXI §§2.6 and 3.10; SimultaneousFeasibilityOfPricesPartIII §5.14; SimultaneousFeasibilityOfPricesPartII §5.17; SimultaneousFeasibilityOfPricesPartIV §5.20; ChannelCoding §1.4 on main ("Memoryless use and tensorization"); SimultaneousArithmeticRealization §3.15; SimultaneousArithmeticRealizationPartIII §3.16; and every section of SimultaneousArithmeticRealizationPartV named in the comparison and the scope (its §§1.1–1.7, 3.13–3.15, 4.18–4.20, 5.21–5.24, with 5.24(b), (c)), whose own contract cites this part by the ids it has here (1.1(a), (d), (e), 1.2, 2.3, 2.6, 2.7, 3.8(e), 3.9–3.11, 4.12(b), 4.13(a)–(g)).

The dependency check on this head:

```
depcheck: 125 roadmaps, 570 edges, 0 problem(s)
```

The section check on this head (the pull-request numbers it prints are left out):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (at 4300cfd); SimultaneousFeasibilityOfPricesPartIII (at cd8f9a2); PressureLawsAndTaggedPacketsPartV (at aa68aba); PressureLawsAndTaggedPacketsPartIV (at 80c867c)
sections: 0 finding(s) against 66e72da51174 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. As in round 1, neither check reads the edges to the seven suppliers written bare; the first row of the table of round-1 findings says why that cannot be changed here.

## Verified sound

- Declarations read: 0 (the file declares none); the module docstring and its three claims of non-statability were checked at the pins.
- Targets read: 13 sections (1.1–4.13), every clause, with the Summary, the Conventions, the comparison, the consumers, the scope and the contracts: the whole README and the whole Lean file.
- Checks tested: 41 read; 34 recomputed (values in the table), among them the two that the first pass b could not test for want of the supplier's text (the empty root set, the pages); 7 (one root and the one-seat display with their logarithms, the empty display, the null run, the sharp cap, and the two on the twin and the fountain) were tested for consistency with the statements and with log 2 ≈ 0.693147, log 3 ≈ 1.098612.
- Mathlib declarations opened at the pin: 12 (`csSup_le`, `le_csSup`, `exists_lt_of_lt_csSup`, `csInf_le`, `exists_lt_of_csInf_lt` by `to_dual`, `Real.sSup_of_not_bddAbove`, `Finset.expect`, `Fintype.sum_sigma`, `Finset.exists_subset_card_eq`, `Fintype.sum_subtype_add_sum_subtype`, `Finset.le_sum_of_subadditive`, and the import `Mathlib.Basic.Real.Basic`), each in the file the README names.
- Locators verified: OAI26TSF, all 11 (Section 9.1 and Definitions 9.1–9.3 on p. 227, Definition 9.4, Example 9.5 and Theorem 9.6 on p. 228, the two passages on p. 230, Lemma 9.7 on p. 231, the proof of Theorem 9.6 from p. 233, Theorem 9.27 on p. 260; OAI26TSF lines 11304–11378, 11431, 11466, 11498, 11621, 12961). OAI26lib: all 242 declaration names of the 13 Locators lines searched in the 30 files they name, at commit 25d68c0: all present. 16 files read statement by statement this round (Lesson/DPI, Lesson/Triangle, Ord/Ramp, Ord/Double, Ord/Pool, Ord/Cut, Ord/Grade, Cash/Pad, Cash/Play, Bridge/Share, Bridge/Display, Bridge/Release, Bridge/Rise, Bridge/Screen, Stock, Tag/Line), 15 of which the first pass b had not opened, with the definition of the rate of a ready reel in RankCircuits/DeskTheory; each agrees with its section, hypotheses included.
- Sibling citations checked: 43 rows above, all found with the content used, and the prose citations listed under the table.
- Ownership: receipts, awards, series, the ledger, plays, displays and shares are stated in no roadmap on main and at no open head; the designs of the family hand them to this part (SimultaneousArithmeticRealizationPartIII: "Receipts, awards and the tensorization of optimal scores: SimultaneousArithmeticRealizationPartIV"); the triangle and data processing for trace prices are cited from their owners. The file declares no name, so no fully qualified name collides.
- The pull request changes only the package's folder; `additions.json` is empty; the README states no gap and no "must provide" line; no pull-request number, date or process word in the README or the docstring; no local path.
- Filed text: 14 sections and the opening paragraphs compared (board issue 41550); departures: none. The repairs of round 1 touched §8(d) (its route is again the filed induction), §13(f) (lanes written D ⊔ D, a rewording) and Needs lines; 3.8(f), 4.13(g) and the routes of 1.1(d), (e) through the trace-level clauses stand beside the filed statements and statuses, which are carried (1.1(d) keeps the library's route as T2, 1.1(e) the filed "T1 given (b), (d)" with (a) added; 3.9(c) keeps the remark on the unused rolling hypothesis). Filed citations follow their texts to the ids these have now (the world rules §4 → PressureLawsAndTaggedPackets §2.1; tests §2(a) → §1.6; "it holds" §9(d) → PressureLawsAndTaggedPacketsPartIII §4.9(d)).

## Not verifiable

- T2 statements (1.1(b), (c), 2.4(a)–(c), 4.12(c), 4.13(c), (d)): their truth rests on the library's proofs. I compared each statement with its library declaration and with the clauses that use it; the library was read as text and nothing was built.
- The five design-stage suppliers and SimultaneousArithmeticRealizationPartV are submissions under review; their ids and clauses were found today at the heads read and can still move. SimultaneousArithmeticRealization has three competing open submissions; I read the newest for the table and the two others only for C02 and for the presence of the cited headings (all present in each).
- Bridge/Roster, Bridge/Link, Cash/Receipt, Cash/Part, Cash/Pi, Cash/Bill, Cash/Invoice, Cash/Tensor, Cash/Batch, Tag/Competition and the files cited for single steps (Ord/Pile, Hinge/Triad, LEX/Roster, LEX/Cash) were not read again statement by statement this round (round 1 read the first ten); their declaration names were searched and found.
- Elaboration of `Suggested.lean` was not run in this pass (no Lean build is allowed here); the file has no declaration, and its import exists at the pin.

## Source issues

- none

## For the human reviewers

- Merge order: five suppliers cited on the Needs lines (ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices, SimultaneousArithmeticRealization, SimultaneousArithmeticRealizationPartIII) are open design submissions, in no merge order; this roadmap is the last line of `merge-order/ORDER.txt`. Unchanged since round 1.
- Merge order: the sections cited as SimultaneousFeasibilityOfPrices 1.1, 1.4, 1.5, 1.6 are also stated as §§0.1, 0.4, 0.5, 0.6 of SimultaneousFeasibilityOfPricesPartII (0.5 and 0.6 compared clause by clause: the same statements), an open pull request earlier in the merge order, which says they belong in the base part; the newest design of SimultaneousArithmeticRealization cites them there. The filed text cites the base part.
- Scope: 3.8(f) and 4.13(g) are declarations of neither formal development and of no refereed source; (f) abstracts the induction of the library's `Receipt.Series.depth`, (g) combines `Theater.Rolling` with `Pile.cap`. Both are proved in the README.
- Licence: both sources are unrefereed, machine-written texts in openai/math, recorded as Apache-2.0 in `sources.toml`; the filed text notes that the licence's copyright placeholder is not filled in and that the Lean files carry no copyright line. `Suggested.lean` now declares nothing, so no declaration is adapted from that library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7bdcc1edfa045b21a9798e6f3f10581ae5a80c72", "job": "RT-SimultaneousArithmeticRealizationPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
