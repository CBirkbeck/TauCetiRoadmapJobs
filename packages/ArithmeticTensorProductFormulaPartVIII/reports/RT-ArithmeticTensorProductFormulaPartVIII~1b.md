<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43298#issuecomment-7973430386 -->
Red team round 1 pass b (claude) of a44ecbb

Verdict: needs_changes

**Source independence:** 14 passages compared with 3 sources (ATG, OAI26, OAI26lib), none shared; largest share OAI26lib, 38 of about 50 locators (each of the 38 sections has a Locators line; ATG about 10, OAI26 2); contents compared with the file tree of OAI26lib under HeckeWeil/Flats: independent (the folder Speed/Radix feeds Layers 5, 6 and 7, Speed/Assemble feeds Layers 1, 3, 4, 11, 12 and 13, and the order of the layers is forced by the needs lines 4.2 → 7.4 → 7.5 → 12.1 → 14.1 and 8.2 → 10.2 → 14.2). Fifteen of the library files cited were not in the worker's cache (listed under `## Not verifiable`).

**Research link:** the speed class (14.2) is one of four inputs of the induction on the dimension that gives flats over ℚ (OpenAI 2026, ATG Section 9 and Theorem 9.1, with the formal library OAI26lib, Goal.lean SpeedAPI); ArithmeticTensorProductFormulaPartIII derives arithmetic statements from a flat. Rests on the README's Summary and on ATG Section 9 and the library files opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats, files opened in the cache), which carries all four headlines; ATG and OAI26 are unrefereed preprints of the same repository. Field: mathematics (combinatorics of circuits, tensor prices). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Eight of the nine sections of Layer 0 are stated a second time, with the same definitions, by ArithmeticTensorProductFormulaPartIV at its open head, and each of the two texts says it owns them

   A reader of the two roadmaps finds scales, closeness, balance certificates, encodings and calls,
   paid functions, the objects at a scale, fast forms with Speed and the speed class, and stamps,
   planned twice, with no citation in either direction; an implementer would build the same carriers
   under two namespaces.

   How I know. This README calls ArithmeticTensorProductFormulaPartIV "planned" (Conventions, "The
   planned parts", line 36), gives it as the "planned home" of each notion (0.1 line 64, 0.2 line 92,
   0.3 line 122, 0.4 line 140, 0.5 line 170, 0.6 line 192, 0.8 line 239, 0.9 line 261), and claims the
   objects under `## Scope and ownership` (line 1016: "it states them once; the family's later parts
   are to cite these sections"). But ArithmeticTensorProductFormulaPartIV is no longer only planned: an
   open pull request adds its folder (head 20ddbb38, in the list of open roadmaps given to this pass),
   and its README states, under its own `## Scope and ownership` ("This roadmap owns: scales and
   largeness (Layer 1); closeness of rationals … and balance certificates (Layer 2); encodings and gate
   counts …, sign sums, permutation calls and tagged functions (Layer 3); paid functions (Layer 5); the
   objects at a scale and the predicates Feedback, Speed and Trip (Layers 6 and 7); the statements of
   the four classes (Layer 8); … the stamp class (Layer 10)"), the same things, and it cites nothing of
   this roadmap's Layer 0: it cites this roadmap only as §14.2(c), in the Status line of its 8.1 and
   in its `## Downstream consumers`, where it lists this roadmap as a consumer of its own Layers 1–7,
   8.1(S), 9 and 10.3. So each text expects the other to cite it. I put the texts side by side:

   | here | ArithmeticTensorProductFormulaPartIV (open head) | compared |
   | --- | --- | --- |
   | 0.1 | §§1.1, 1.2 | the same tower, g = 10^18, the same four nested eventualities, (i), (ii) and the same five derived inequalities |
   | 0.2 | §2.1 | the same relation and rules (i)–(vii), word for word in the statements; its route goes through ArithmeticTensorPrices §3.6, a section that pull request adds, where 0.2 proves the rules directly |
   | 0.3 | §2.2 | the same two clauses and (i)–(vii), the same route |
   | 0.4 | §§3.1, 3.2 | the same encodings, Gates, Checks, calls, validity tgt(dst(i)) = src(i), Tagged |
   | 0.5 | §5.1 | the same eight rules with the same constants (8·k·r in mix), the same (i) and both Checks |
   | 0.6 | §§6.1, 7.1, 7.2 | pages, slots, sockets, settings, workers, Taggable, partitions, socket and rail views, return rail |
   | 0.8 | §§7.1, 7.3, 8.1(S) | fast forms (there "fast functions"), Speed with its three clauses, the speed class for k ≥ 2 |
   | 0.9 | §§10.1–10.3 | markets, requests, quotes, keys, forms, Sound, Offers, the stamp class (which its §10.4 also proves) |

   0.7 (frames, validity, the orientation class) has no second owner that I could read:
   ArithmeticTensorProductFormulaPartV is neither on main nor an open pull request.

   Why it happened. The filed text (preamble, "Owned elsewhere and not restated", board issue 40870)
   cites these notions as Part IV §§1–3, 5–7, 8(S) and 10; the package stated them here because the
   merge order lists this roadmap before ArithmeticTensorProductFormulaPartIV. That choice is
   defensible, but it was made before the other text existed, and the result now is two owners. It is
   also the one departure from the filed text that I record (the citations of Part IV are carried as
   restatements).

   The smallest repair has two forms, and the author or the board must pick one; both leave the
   mathematics untouched.
   - *This roadmap owns Layer 0* (what the merge order says today). Then the sentences above are
     changed to say so without handing the notions away: ArithmeticTensorProductFormulaPartIV is "open",
     not "planned"; the "planned home" sentences say that it cites these sections; and the report to the
     board says that its §§1.1–1.2, 2.1–2.2, 3.1–3.2, 5.1, 6.1, 7.1–7.3, 8.1(S) and 10.1–10.3 must
     become citations of 0.1–0.6, 0.8 and 0.9 before either merges. 0.2 should then also be compared
     with ArithmeticTensorPrices §3.6 as that pull request adds it, of which its rules (ii)–(vi) are the
     rational case.
   - *ArithmeticTensorProductFormulaPartIV owns them* (what the filed text says). Then 0.1–0.6, 0.8
     and 0.9 become citations of the sections in the table, 0.7 stays, and this roadmap moves after it
     in the merge order. No needs line of ArithmeticTensorProductFormulaPartIV cites this roadmap, so no
     cycle arises.

**Summary.** One finding (P2), three small corrections and three format notes. The mathematics of
Layers 0–14 and of the three supplier additions was recomputed and stands; the finding is about
ownership: the nine sections of Layer 0 other than 0.7 are also stated, with the same definitions and
largely the same routes, by ArithmeticTensorProductFormulaPartIV at the head of the open pull
request that adds it, and each text names itself the owner.

Source independence: 14 passages compared with 3 sources (ATG, OAI26, OAI26lib), none shared; largest share OAI26lib, 38 of about 50 locators (each of the 38 sections has a Locators line; ATG about 10, OAI26 2); contents compared with the file tree of OAI26lib under HeckeWeil/Flats: independent (the folder Speed/Radix feeds Layers 5, 6 and 7, Speed/Assemble feeds Layers 1, 3, 4, 11, 12 and 13, and the order of the layers is forced by the needs lines 4.2 → 7.4 → 7.5 → 12.1 → 14.1 and 8.2 → 10.2 → 14.2). Fifteen of the library files cited were not in the worker's cache (listed under `## Not verifiable`).

Research link: the speed class (14.2) is one of four inputs of the induction on the dimension that gives flats over ℚ (OpenAI 2026, ATG Section 9 and Theorem 9.1, with the formal library OAI26lib, Goal.lean SpeedAPI); ArithmeticTensorProductFormulaPartIII derives arithmetic statements from a flat. Rests on the README's Summary and on ATG Section 9 and the library files opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats, files opened in the cache), which carries all four headlines; ATG and OAI26 are unrefereed preprints of the same repository. Field: mathematics (combinatorics of circuits, tensor prices). No cited author matches the pull request's author.

## C01 — The parameters of the manuscript are fixed in ATG Section 9.1 on p. 35, not at "Section 9, p. 34"

In the comparison paragraph of 0.1 (line 64) the README says the manuscript fixes its parameters "at
the start of the proof of its acceleration theorem (ATG Section 9, p. 34)". Section 9 begins on
p. 34, but V = 2^h, T, H and P are set in Section 9.1 ("Replicating a computation"), on p. 35 (ATG
lines 1752–1754, after the page marker 35), before Theorem 9.1 is stated and not inside its proof,
which is on p. 68. Write "ATG Section 9.1, p. 35".

## C02 — In the route of 9.2(ii) the step clause of a chain holds with distance 0, not because of the moves of cost at most ς

The route (line 758) justifies that the rows j and j + 1 form a chain by "(moves of cost at most ς
inside a row, closing links of cost 1)". With r_i = row i and s_i = row i + 1, the step clause of 0.7
asks d(s_i a, r_(i+1) a) ≤ ς, and s_i and r_(i+1) are the same row, so the distance is d_p(x, x) = 0
(ArithmeticTensorPricesPartII §8.4(a): a tensor with all legs at one site costs 0); 10.1 says exactly
this ("s_i = r_(i+1)"). A reader looks for a use of the self-moves that is not there. Say that the
step clause holds because consecutive pairs share a row, and keep the closing links for the last
clause.

## C03 — The unit added to ExpanderGraphsPartII Layer 2 describes its multigraph through §3.1 of the next layer, which its needs line does not list

The unit "2.1 Unique neighbours and peeling" says its multigraph is "as the graphs of 3.1 with the
right part enlarged to [m]", while its needs line reads "Layers 1 and 2". The sentence is true, but
a section of Layer 2 then leans on Layer 3 for its description. The definition E : [n] × [r] → [m]
stands on its own; drop the clause, or let 3.3 (which needs 2.1 and 3.1) carry the comparison, as it
already does.

## N01 — The needs lines of 5.1, 5.2 and 7.2 cite a layer "which this roadmap adds"

Lines 478, 498 and 604 cite "ExpanderGraphsPartII Layer 2 (its section on unique neighbours and
peeling, which this roadmap adds)" and the like, while the routes, the Status lines and the
Dependencies paragraphs cite §§2.1, 3.3 and 5.3. Once the units are in the suppliers the needs lines
should read `ExpanderGraphsPartII §2.1`, `ExpanderGraphsPartII §3.3` and
`ChernoffBoundsForBoundedSums §5.3`; "which this roadmap adds" and the Summary's "in sections stated
there for this use" describe the making of the text.

## N02 — A suggested Check for the unit added to ExpanderGraphsPartII Layer 2

The supplier's own `isBipartiteVertexExpander` asks for equal sides (2n vertices). A Check that at
m = n the new `IsLeftExpander E K A` says the same as that predicate for the graph of E would tie
the new carrier to the old one.

## N03 — The mixing permutation is statable at the pins

7.3 mentions only permutations of I × [b], monotone maps and rearrangements. It is not among the
four headlines, so its absence from `Suggested.lean` is no defect; if the author counts it as one of
the deep results, it can be stated with two one-line definitions.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (read whole) and 9 in `additions/` (3 definitions, 6
theorems, read whole, not elaborated here); 38 README sections with every statement and Check read;
3 addition units read; 16 manuscript locators verified (15 hold, C01); 47 Checks of the README and 8
of the units recomputed; 24 sibling citations checked; 26 library files opened.

**Headline theorems.** Colour pairing (4.1, 6.3(d)), exact radix reduction (7.1, 7.5(e)), speed at
a scale (14.1(a)), the speed class in every positive dimension (14.2(c), (e)). None is statable at
the pins: I found no Boolean circuit with a gate count in the pinned Mathlib or Tau Ceti, and views,
dual-test prices and flats exist only in roadmaps that are still pull requests. The module docstring
names each with what it lacks. No padding: the file declares nothing.

**Declarations (additions).**

| declaration | context | compared with its unit |
| --- | --- | --- |
| `leftNeighbours`, `IsLeftExpander`, `nonuniqueCore` | fully qualified, no section variables; E : Fin n × Fin r → Fin m, K : ℕ, A : ℝ | real bodies; `nonuniqueCore` is "every edge of i shares its end with another edge of S × [r]", as the unit's S′ |
| `card_nonuniqueCore_le` | expansion, #S ≤ K | 2.1(1), any real A |
| `iterate_nonuniqueCore_eq_empty` | 0 < A, 2r ≤ 3A, expansion, #S ≤ K | 2.1(2); #S = 0, 1 give `Nat.log` = 0 and one round, which suffices |
| `injOn_of_peel` | S_J = ∅, the picked edge the only edge of S_j × [r] at its end | 2.1(2) |
| `unbalanced_bipartite_expanders_exist` | 1 ≤ K ≤ n, 1 ≤ m, 2 ≤ r, 1 ≤ A < r − 1, real powers | 3.3 |
| `mgf_sum_sub_le_sampleWithoutReplacement` | `Fintype ι`, `Fintype κ`, `Nonempty κ`, measurable singletons, ι ↪ κ | 5.3(1); the sum binds tighter than the subtraction, so the centring is outside the sum |
| `exists_perm_forall_mul_sum_sub_le` | `Nonempty I`, #K ≤ e^v | 5.3(2); K empty is trivial |

**Adversarial pass.** One row per statement; the values are those I computed.

| statement | instances | values | result |
| --- | --- | --- | --- |
| 0.1(ii) | M ≥ max(k, 2g), then g·M, g·R0, g·R | S = 2^dS ≥ dS² ≥ g·dS; S² ≥ g·M·S as S ≥ g³·M; S⁴ ≥ g·S²; h ≥ 2^S ≥ S⁵ | holds |
| 0.1 Checks | k = 0; Q = [dS ≥ 2^R0] with R = g·R0, dS = g²·R0 | no scale; g²·R0 < 2^R0 for R0 ≥ 10^36 | hold |
| 0.2(ii)–(vi) | errors |I|·2^(−z), 2^(|i|−z), 2^(k−z), 2^(−m) + 2^(−n), 2^(m−|i|) | each ≤ 2^(−z′) (resp. 2^(−r), 2^(−n)); multiples of 2^z lie in 2^(z′)ℤ | hold |
| 0.2 Checks | x − y arbitrary at z = 0; 0, 2^(−z), 2^(1−z) | error ≤ 1/2 ≤ 1; d ≠ 0 leaves ≥ 2^z − 2^(1−z) ≥ 1 > 2^(−z) | hold |
| 0.3(i) | t = [l > b], c = −(z + m); t = [l ≤ b < u], c = z + L·m | tail ≤ 2^(−z); mixed part in 2^z·ℤ | holds |
| 0.3(iii)–(vii) | one term x; t = ±2^(L·l); t = 2^(−H·u) at one pair | 2^(c+m), 2^(c−L·m)ℤ; both directions of (vii) | hold |
| 0.3 Check | f = 1, lo = 5, hi = 0, L = 1 | m ≥ 5; b = 4 forces z = 0; |1 − 2d| ≥ 1 > 1/2 | holds |
| 0.4 Checks | n = 2, w = 1; dst a 3-cycle, src = (0, 0, 1) | 8 of 64; tgt = (1, 0, 0) against (0, 1, 0) | hold |
| 0.5 Checks | each rule with a negative total; wire with |Y| = 2^E, q = −p | a negative premise in every case; 2E | hold |
| 0.7 Check | zero price, k ≥ 1; k = 0 | 0 ≤ 4k·h_F·M_F − k·L + η; no tip, and a pair exists on a one-point set | holds |
| 0.9 Check | D = ∅, μ = 0 | ticket 1, charge 0, mass 0, 1 ∈ 2^0·ℤ | holds |
| 1.1(c), Checks | slot 0 disabled, slot 1 invalid, resize to 1 | product 1 against 0 | hypothesis needed |
| 2.1 Check | |Y| = 1, 3 | fee 0; 2·‖p − q‖ | holds |
| 3.1(b′) | the four conditions | 10^9 > 5·10^8; 1.5001·10^9 < 3·10^9; boost·m ≤ r^(10^5 + 5·10^8)(b + 1) | holds |
| 3.2 Check | r0 = 2, hop = 10 | −4, −10, −14 | holds |
| 4.1, 4.2 Checks | a = (0, 0, 1), b = (1, 0, 0) | π(2) = 0, two permutations; compact(2) = 0; squeeze_1 gives 0 | hold |
| 5.1(a) | r = 16, A = 13, K ≤ n/2^256, m ≥ n/2^101 | log₂(e^14·2197) = 31.30; 2^(−480.7)·n³ ≤ 2^(−304.6)·n³ | holds |
| 5.1(b) | S′ of 3 vertices pairing their edges among 8 | 104 = 13·8 images but S′ alone has 8 per vertex, so the expansion of S′ is what gives 3/13 and not 3/8 | holds, by §2.1(1) |
| 5.2 | R = ⌈log₂|I|⌉ + 1 | 2^R ≥ 2|I| > |a| | holds |
| 6.1 | miss probability | exp(−2^(−512)·2^520·|I|) = e^(−256|I|); 4^|I| < e^(256|I|) | holds |
| 7.1 Check, 7.5 | w ≥ 2^(10^9); k = 128(D − 1) | d ≥ 10^15; t^k·b = b^D; 2^20·D ≥ 256(D − 1) + 1; 2 000 009 at D = 1 | hold |
| 7.2(b), (b⁺) | e^(−t) − 1 + t ≤ t²/2; I = {0, 1}, x = z = {0}, t = 1, v = 0 | 1/2 > 1/4 for the identity, −1/2 for the swap; bound 1 for (b) | hold |
| 7.4 | 2B + t·(2k − 1)·t^(k−1) | (2k + 1)·t^k | holds |
| 9.2(i)–(iv) | bill ≤ 2·credit, h ≥ h_F; Σ_a C_K(a)·m·lot | payload + h·bill ≤ rate₁ + k·y; ≤ k·v + k·excess; 2w + 12w/P^95 ≤ 3w; 3w + 2w + 2w = 7w | hold |
| 10.1 | k = 1, L = M_F = 1, ρ = √2 | chain: η ≥ 0.414; edge: η ≥ 0.586; in general 1 ≤ 2η | holds |
| 10.2 Check | factor = 8(h + m·h_F)·D_M | both sides 16·k·M_F·(h + m·h_F)·D_M·b·w | holds |
| 11.2 | three savings | 2 more bits, 16k less gap | holds |
| 12.1 step 1, Check | (g, d, D, n, b, w) = (src.d, dst.d, D_M, …) | the nine hypotheses of 7.1 hold at a scale; deal (1, 1, 2, 5): 12 ≤ 19 | hold |
| 13.1, 13.2 | calls at d = h, t = 1; i = 0 and i = S | G/s^108 ≥ s^32; 10000·dp; 2^S | hold |
| 14.1(b), 14.2 | R0 ≥ Φ(D_M) | 2^R0 > R0; (d) ⇔ (e) by 10.1 and margin ≤ 1/4 | hold |
| addition 3.3 | n = K = 1, m = 16, r = 4, A = 2 | 4e³ = 80.3 ≤ 85.3; union bound 0.314; true 2^(−12) | holds |
| addition 5.3 | population (1, 0), one draw, t = 1 | cosh(1/2) = 1.1276 ≤ e^(1/8) = 1.1331 | holds |

**Library locators.** Opened in the worker's cache and compared with the README: Scale, Near,
Balance, CheckSpec, Paid, FeedbackSpec, SpeedSpec, TripSpec, StampSpec, Goal, Euc/Frame,
Speed/Common, Speed/BoxSpec, Speed/RadixSpec, Speed/Twin, Speed/Compact, Speed/Assemble.lean,
Assemble/{Level, Advance, Finish, Aggregate}, Radix/{Expand, Potential, Mixer, Proof}, Box/Market.
Every constant and quantifier I compared agrees (for instance SpeedAPI at 2 ≤ k, FrameAPI at 1 ≤ k,
the eight constructors of Paid, the clauses of Sound, the five rates of Twin, the bounds of Level).

**Manuscript locators.** ATG Theorem 9.1 (p. 35), Section 9.2 (p. 37), Lemma 5.10 and Corollary 5.11
(p. 17), Lemmas 10.2 and 10.3 (p. 50), Section 11 (p. 50), Theorem 12.1 (p. 55), Lemma 13.1 (p. 57)
and the step of its proof on p. 64, Lemma 14.1 and "Distributing the calls" (p. 65), "Using the
original rails" (p. 66); OAI26 Lemma 10.2 (p. 47), Lemma 14.2 (p. 71). All hold except C01.

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.2 | ArithmeticTensorPrices §3.1 | yes, main | yes | symmetry, monotonicity, the real case |
| 0.4 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2, 7.3 | yes, open head | yes | derivations and their first bullet; offset code; encodings; options |
| 0.5, 0.6, 2.1, 8.2 | ArithmeticTensorProductFormula §3.1 | yes, open head | yes | views, products, push-forward, pull-back, atoms |
| 0.7, 0.8, 8.2, 10.1, 10.2, 14.2 | ArithmeticTensorProductFormulaPartIII §2.1 | yes, open head | yes | flats, (F_d) |
| 0.7, 0.9, 9.2, 10.1, 10.2, 14.2 | ArithmeticTensorPricesPartII §8.4 | yes, open head | yes | the definition admits the zero price; (a) laws; (d) the plane over ℚ |
| 1.1, 3.2, 4.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 | yes, open head | yes | gate counts add |
| 4.2 | BooleanCircuitsAndBitArithmetic §2.1 | yes, open head | yes | every function of n bits |
| 5.1, 5.2 | ExpanderGraphsPartII Layer 2 (§2.1, added) | layer on main; unit in the package | yes | 2.1 is the first unit of a layer without units |
| 5.1 | ExpanderGraphsPartII Layer 3 (§3.3, added) | layer on main; unit in the package | yes | after 3.2 |
| 7.2 | ChernoffBoundsForBoundedSums §5.2 | yes, main | yes | the lower Poisson bound, for t ≤ 0 there |
| 7.2 | ChernoffBoundsForBoundedSums Layer 5 (§5.3, added) | layer on main; unit in the package | yes | after 5.2, before the layer's Examples |
| 7.4, 12.1, 13.1 | BooleanCircuitsAndBitArithmetic §§9.1, 9.2 | yes, open head | yes | `Tuple.sort` of the keys |
| addition 2.1 | ExpanderGraphsPartII Layers 1 and 2 | yes, main | yes | see C03 |
| addition 3.3 | ExpanderGraphsPartII §§2.1, 3.1 | 3.1 on main; 2.1 in the package | yes | 3.1 has K = n/(e³r⁴), A = r − 2, proportion 2/3, as its second Check says |
| addition 5.3 | ChernoffBoundsForBoundedSums §5.1 | yes, main | yes | convex comparison |

Pinned names opened: `Real.one_sub_le_exp_neg`, `Nat.le_pow_clog`, `Nat.choose_le_pow_div`,
`ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `ProbabilityTheory.iIndepFun.mgf_sum`,
`ProbabilityTheory.iIndepFun_pi`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort`,
`TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`,
`TauCeti.Probability.sampleWithoutReplacement`, and the two Tau Ceti lemmas on sampling with
replacement that 5.3 names. No unique-neighbour statement, unbalanced expander or sub-Gaussian bound
without replacement exists in the pinned libraries or in another roadmap I could search.

**Additions.** Both suppliers are on main under `TauCetiRoadmap/`; the ids 2.1, 3.3 and 5.3 are the
next free ones; each unit has the form of its layer's last unit and a needs line; none carries a
record line or a gap. The package changes nothing else outside its folder.

**Dependency check.** `depcheck: 85 roadmaps, 341 edges, 0 problem(s)`.

**Section check.** `sections: 0 finding(s) against 48ef728b06c1 (CYCLE, UNRESOLVED and HELD,
NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; the citations of the four roadmaps not on
main were read against their open heads.

**Ownership against open work.** Checked against main, the open heads listed for this pass and the
pinned libraries. Result: R01; nothing else has a second owner.

Filed text: 15 sections compared (the preamble and §§1–14 of board issue 40870); departures: R01
(the preamble's "owned elsewhere and not restated" citations of Part IV are carried as restatements
in Layer 0; every other statement, status and addition is carried as filed, and 14.2(e) and 7.2(b⁺)
are added beside the filed forms).

## Not verifiable

- The library's predicate that 7.1 renders as "w = 0 or a power of two" (its `Binary`): its
  definition is in no cached file. The hypotheses of 7.1 force w ≥ 2^(10^9), so the reading does not
  affect the truth of the statement.
- Library files cited and not in the cache, so their locators were not opened: Speed/Radix/Step;
  Speed/Box/{Machine, Seal, Pins, Panel, Letters, Post, Sparse, Courier, Rotation, Control, Faces};
  Speed/Assemble/{Paths, GridView, Tickets}. They carry steps of the T2 outlines of 7.4, 10.2 and
  12.1 only.
- The gate counts and scale inequalities marked T2: the library closes them by its own tactic, and
  no computation is displayed to check.
- Elaboration of the six theorems and three definitions under `additions/`: no Lean was run in this
  pass; the signatures were read against the pinned declarations they use.

## Source issues

- none

## For the human reviewers

- **Licence.** The three sources are in one repository under Apache-2.0 whose copyright placeholder is unfilled; its README calls the manuscripts machine-produced raw research data (`sources.toml`, version notes; filed text, "Licence class").
- **Licence.** The README keeps eight predicate names of the formal library (Near, Balance, Paid, Side, Twin, Contract, Boxed, Speed; Conventions, "Words"); `Suggested.lean` declares nothing, so no signature is adapted from it.
- **Not tested.** Fifteen files of OAI26lib, the source with the largest share of locators, were not in the cache (listed above); wording and locators were not compared against them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a44ecbb4dc3a063def707bfd655d1ac2eadbbfe3", "job": "RT-ArithmeticTensorProductFormulaPartVIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
