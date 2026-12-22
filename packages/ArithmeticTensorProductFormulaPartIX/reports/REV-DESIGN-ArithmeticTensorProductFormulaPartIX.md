<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42516#issuecomment-7954732909 -->
Review (claude) of f36aa42

Verdict: needs_changes

**Source independence:** 15 passages compared with 3 sources (seven docstrings of the library files named above; ATG Proposition 5.7, Theorem 5.8, Corollary 5.9, Sections 9 and 15.4; OAI26RHE Theorem 3.5, Theorem 3.27, Definitions 3.22, 3.28 and 3.53), none copied; longest shared runs 8 words, in attributed reports of what Definition 3.28 and Theorem 3.5 assert (N03 for Definition 3.22); largest share OAI26lib, 21 of 25 locator lines; contents compared with ATG (table of contents) and with the module list of OAI26lib, which has no order of chapters: independent.

**Research link:** Layers 1–2 close the induction on the dimension of a flat of OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8; Layer 3 is the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both are unrefereed preprints; rests on the README and those texts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, files opened; manuscripts unrefereed) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics. Authors: OpenAI, no match with the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Statement 1.3(ii) is false for a large guess set Γ: the library's compilation lemma bounds the number of guesses per lane, and the README drops that bound

   An implementer who states 1.3(ii) as written states something false, and 1.4, which compiles by it, inherits the gap. In 1.3(ii) (README line 90) Γ is "a finite set" with no bound. A prepared network of ArithmeticTensorProductFormulaPartIV 6.3 has at most `E·s^400/H` rows, hence at most `2^(6·E·s^400)` cablings (six bits per cell, H lanes), and each term of `coeff_g` is a product of signs; so `|coeff_g(υ, x, j)| ≤ 2^(6·E·s^400)`. Take Γ with `|Γ| > 6·E·s^400/H` and φ the constant sign 1, which a lane derivation of no step derives. Then `Σ_a Π_l φ((x, j, a), l)` is the number of guesses, `2^(H·|Γ|) > 2^(6·E·s^400)`, and no prepared network has that coefficient.

   The library has the hypothesis: its lemma `compile` (OAI26lib HeckeWeil/Flats/Diag/Compile.lean; OAI26lib line 91 of that file's extraction) takes `Nat.card G ≤ budget c` for the guess set and `Nat.card R ≤ budget c` for the rows through which the exterior enters, with `budget c = E/H·s^360`, and `test_graph` in Dispatch.lean discharges both.

   Smallest change: in 1.3(ii) add "with `|Γ| ≤ (E/H)·s^360`" and say that the exterior bits enter through an injection of the exterior pairs into `R × slices` with `|R| ≤ (E/H)·s^360`; in step 5 of the route of 1.4 add that the guess set and the rows of the dispatch map meet these bounds. With the bound the instance above disappears: `2^(H·|Γ|) ≤ 2^(E·s^360)`, below the capacity of a network.

2. **F02** (P2) The Conventions say the arithmetic statements of 3.1 are not statable at the pins; their first statement is statable with the carriers ArithmeticTensorProductFormulaPartIII already writes

   The sentence (Conventions, "Formal statements", line 33) plans a Lean file without the roadmap's third headline, and its reason does not apply to it. It says 2.2, 2.3 and 3.1 are not statable "for the reason ArithmeticTensorProductFormulaPartIII gives: dual-test prices are not in Mathlib, Tau Ceti or any roadmap's Lean file". That holds for the flats of 2.2 and 2.3. The first statement of 3.1 names no dual-test price: a number field, a finite-dimensional real inner product space, an exact price, a family dense at infinity and a thermal family. The Lean file of ArithmeticTensorProductFormulaPartIII, at the head of its open pull request, declares `IsExactPrice`, `CoeffFamily`, `CoeffFamily.DenseAtInfinity` and `IsThermalFamily` and states `exists_isExactPrice_isThermalFamily_of_finrank_le_two`, whose conclusion is word for word that of 3.1, under `1 ≤ finrank` and `finrank ≤ 2`. The statement of 3.1 is that theorem without the second hypothesis.

   Smallest change: in "Formal statements" say that the Lean file states the first statement of 3.1 for every `dim E ≥ 1`, restating the definitions of ArithmeticTensorProductFormulaPartIII §§1.1–1.3 it needs, as that roadmap restates those of ArithmeticTensorProductFormula; keep 2.2 and 2.3 as not statable for the reason given. This lane does not elaborate, so I did not write the statement in Lean; the witness is the supplier's declaration.

3. **F03** (P2) The citations of Parts IV–VIII carry no section sign, so the section check and the dependency check read none of the five suppliers of Layers 1 and 2

   The merge order is built from the `*Needs:*` lines. Thirty-nine citations on eleven `*Needs:*` lines (1.1–1.5, 2.1, 2.2), and the matching Dependencies sentences, are written `ArithmeticTensorProductFormulaPartIV 6.4`, `ArithmeticTensorProductFormulaPartV 10.1` and so on, without `§`. The dependency check therefore places this roadmap "after BooleanCircuitsAndBitArithmetic", with no edge to Parts IV–VIII, although 1.5 and 2.2(c) rest on them. I tested the signed form on a copy (`ArithmeticTensorProductFormulaPartIV §6.4`, 41 lines changed): the section check then reports 39 lines of the form "UNRESOLVED: … ArithmeticTensorProductFormulaPartIV §1.1: no roadmap has that name", for 26 distinct sections; the bare form reports nothing because it is not read.

   The underlying fact is that Parts IV, V, VI, VII and VIII are designs under review on the board, in no merge order and no pull request. I read each at its submitted head: every cited section exists there and states what is used (table below), so the mathematics is supplied; the supply is not yet visible to any tool.

   Smallest change: write each citation with the roadmap's full name and a sign (`ArithmeticTensorProductFormulaPartIV §§1.1, 3.1, 3.3 and 6.2`), and say in the report that this roadmap is ordered after Parts IV–VIII. The check will list these citations as unresolved until those parts are in the merge order; that is the true state, and whether this design waits for them is a question of sequencing (see the last section).

**Summary.** The design needs three changes before it is accepted. The compilation statement 1.3(ii) lacks the bound on the guess set that the library's lemma has, and is false without it; the Conventions say the arithmetic statements of 3.1 cannot be stated in Lean, although ArithmeticTensorProductFormulaPartIII already states their planar case with the same carriers; and every citation of Parts IV–VIII is written without a section sign, so that no check reads the five suppliers on which Layers 1 and 2 rest. Everything else I recomputed or opened holds: the fifteen sampled sections agree with the library files and the manuscripts at their locators, and every Check I evaluated is true. There are five small corrections and three format notes, none blocking.

## C01 — A lane rule system gives a rule to every variable, start variables included, which 1.3(i) does not intend

In 1.3 (line 86) a lane rule system "assigns to each v ∈ V" a rule, and (i) speaks of a system "on the start variables and n further variables" whose obeying assignments agreeing with the start signals are unique. As defined, the start variables also need rules; the statement is still true (give each start variable the rule `b(v, l) = b(v, l)`), but then the first Check, "a rule must not read itself at its own lane", reads as if it excluded that rule. Say that the rules are assigned to the n further variables only, the start variables being free.

## C02 — 1.1 fixes "an injective placement" of the display, but the trial of 1.4 needs the library's placement by lanes

1.1 (line 42) lets the placement of the display bits be any injection, and loading holds for any. The route of 1.4 (step 2, "the lane's share of the instruction on its batch of ticks") uses that the fields of a tick lie on the lane of that tick: in OAI26lib HeckeWeil/Flats/Diag/Machine.lean, `stripe` is a bijection of ticks with batches × lanes, the control bits sit on lane 0 (`firstCol`) and the fields of tick t on the lane of `stripe t` (`location`). Say in 1.1 that the placement is this one, so that the machine of 1.4 is the one whose trial is local to lanes.

## C03 — 1.2 never says how many strips a lane has

1.2 (line 63) puts `m = |Strips| − |Chip|` and describes the strips in words. The count is needed for (i) and is one line: per tip and per lane there are `(P/q/T)·(n_ex·q/H)` strips, one bit each (OAI26lib HeckeWeil/Flats/Diag/Plant.lean, Strip and length_bound), so that `|Strips|·H = E − E/r^1000`, the exterior bits of a tip. Then (i) reads `n = E − E/r^1000 − |Chip|·H`, and the bound is that `|Chip|·H + E/r^1000 ≤ E/r^900`.

## C04 — The section planned for ArithmeticTensorPrices is cited under an id that the roadmap on main does not take next, and its `*Needs:*` line cites it differently from the route

On main, Layer 8 of ArithmeticTensorPrices ends at 8.5 and its README mentions no 8.6, 8.7 or 8.8; the pull request of ArithmeticTensorProductFormula adds 8.6 and 8.7 (its package records both). So the next id on main is 8.6, and 8.8 is right only once that pull request has merged: the second to merge renumbers its addition and its citations. The route of 5.3 and the Dependencies of Layer 5 cite `ArithmeticTensorPrices §8.8`, while the `*Needs:*` line of 5.3 (line 463) cites "ArithmeticTensorPrices Layer 8 (soft maxima; the section this roadmap adds at the end of that layer)", a layer with a remark in parentheses. Use one form, and name the order with ArithmeticTensorProductFormula's pull request where the id is fixed.

## C05 — Parts IV–VIII and X are described as texts a reader can open, and "Not here" gives ownership to Part X, which has only a filing

The Summary ("three of which ArithmeticTensorProductFormulaPartV, ArithmeticTensorProductFormulaPartVII and ArithmeticTensorProductFormulaPartVIII prove"), 2.2(c), the Scope ("Owned elsewhere and not restated") and "Not here" (line 738: modular comparison … "(ArithmeticTensorProductFormulaPartX)") speak in the present tense. Parts IV–VIII are designs on the board; Part X is a filing with no design. Say that these are the planned parts of the family, and for Part X that the listed subjects are outside this roadmap and planned there.

## N01 — Words of the process in the text

"The filer searched the text … and reports" (8.4), "Section the package adds" (line 834), "because that roadmap is not yet on main" (Conventions and Scope), "A search of the tree finds no other section" (1.5, 2.2), "is to state" (Formal statements), and the status lines that say which files were read ("Close.lean read in full"). State the facts; T2 already says how far a route was read.

## N02 — "The family's specification of this part" names a text a reader cannot open

In the Conventions ("Clause labels", line 20). Saying that the other parts cite this one by the labels listed there is enough.

## N03 — The description of Definition 3.22 in 8.4 runs close to the manuscript's sentence

"a fixed choice of the functionals and averages of its Theorem 3.5 and of ultrafilters" shares a run of seven words with OAI26RHE line 6163. It is one short definition and is attributed; rewording it ("it fixes, once for all configurations, the data of its Theorem 3.5 and the ultrafilters of its limits") removes the question.

## Questions for the author

- The second-to-last bullet of "Downstream consumers" says that, with 2.3, E-flats in the sense of GaussianModelsFromPlanarPrices exist on every real inner product space over every field of characteristic 0. No section states this. I could not open GaussianModelsFromPlanarPrices (it is in the merge order but neither on main nor in an open pull request), so I could not check that its E-flats are defined beyond finite dimension. Is the sentence meant as a target (then it needs a section), or as a remark on what 2.3 supplies?
- 2.1 lists the contents of the law class (L) as if complete; the filed text says "seventeen statements …, among them". Is the list meant to be exhaustive?

## Supplier citations

"Design" means the design submitted on the board, read at its head; "open" the head of the roadmap's open pull request; "main" the roadmap repository's main branch.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 1.3, 1.5 | ArithmeticTensorProductFormulaPartIV 1.1 | design | yes | scales, the tower, exact divisions; R03 |
| 1.5, 2.1, 2.2 | ArithmeticTensorProductFormulaPartIV 1.2 | design | yes | Large_k, (i) conjunction, (ii) a scale for k ≥ 1; R03 |
| 1.5 | ArithmeticTensorProductFormulaPartIV 2.1 | design | yes | (i)–(iii), (v), (vii) as used; R03 |
| 1.1, 1.3 | ArithmeticTensorProductFormulaPartIV 3.1 | design | yes | encodings, Gates; R03 |
| 1.4 | ArithmeticTensorProductFormulaPartIV 3.2 | design | yes | sign sums with guesses; R03 |
| 1.1, 1.4 | ArithmeticTensorProductFormulaPartIV 3.3 | design | yes | cost rules (1)–(11); R03 |
| 1.4 | ArithmeticTensorProductFormulaPartIV 4.2 | design | yes | (ii) stable sorting, (iv) batched lookup; R03 |
| 1.5 | ArithmeticTensorProductFormulaPartIV 5.1 | design | yes | Paid, (pull), (mix) with 8·k·r·⌈log₂⌉, (i); R03 |
| 1.2 | ArithmeticTensorProductFormulaPartIV 6.1 | design | yes | pages, exteriors, scratches, fetch; R03 |
| 1.1 | ArithmeticTensorProductFormulaPartIV 6.2 | design | yes | commands with e ∈ ℤ(r³·E), plans with Gates(p_cmd, E/J⁶); R03 |
| 1.2, 1.3, 1.4 | ArithmeticTensorProductFormulaPartIV 6.3 | design | yes | lanes, unlanings, prepared networks, coeff_g; R03 |
| 1.5 | ArithmeticTensorProductFormulaPartIV 6.4 | design | yes | Feedback at precision 10·r·E; R03 |
| 1.2, 1.4 | ArithmeticTensorProductFormulaPartIV 7.1 | design | yes | partitions, fast functions; says "a partition exists", not that the scale fixes one; R03 |
| 1.2, 1.5 | ArithmeticTensorProductFormulaPartIV 7.2 | design | yes | socket and rail views, ret; R03 |
| 1.5 | ArithmeticTensorProductFormulaPartIV 7.3, 7.4 | design | yes | Speed (r⁵·E, 2^(E·s^400), 2k·E − E/r^100), Trip (r·E, 2^(E·s^500), 2k·E − E/r^500); R03 |
| 1.5, 2.1, 2.2 | ArithmeticTensorProductFormulaPartIV 8.1 | design | yes | (F), (S), (D), (B) with k ≥ 1, 2, 2, 2; R03 |
| 2.2 | ArithmeticTensorProductFormulaPartIV 9.4, 10.4 | design | yes | Deploy at every scale; "the stamp class holds" (the class is defined in its 10.3); R03 |
| 2.2 | ArithmeticTensorProductFormulaPartV 6.4, 7.3, 10.1 | design | yes | (e) meshes where no flat; (iii) valid frames; no trip given (F_k), from PartIII §7.2(b) and §14.1; R03 |
| 2.2 | ArithmeticTensorProductFormulaPartVI 3.8, 7.4 | design | yes | (f) the strategy class; (iv′) its conclusion under meshes; Remark of 7.1; R03 |
| 2.2 | ArithmeticTensorProductFormulaPartVII 11.1 | design | yes | (i) the feedback class given strategy, stamp, deployment; R03 |
| 2.2 | ArithmeticTensorProductFormulaPartVIII 14.2 | design | yes | (c) the speed class given the box class 8.2(c); 10.2(b), 6.3(d), 7.5(e) exist; R03 |
| 1.1 | BooleanCircuitsAndBitArithmetic §3.2 | open | yes | solutions correspond to inputs |
| 1.3 | BooleanCircuitsAndBitArithmetic §§1.5, 3.1 | open | yes | derivations (moves named as absent); unique solution |
| 1.4 | BooleanCircuitsAndBitArithmetic §§8.3, 8.4, 10.1 | open | yes | bitonic merge, sorting network, batched lookup |
| 2.1, 2.2, 2.3 | ArithmeticTensorProductFormulaPartIII §2.1 | open | yes | flats, (F_E), (i) pull-back along isometries |
| 2.2 | ArithmeticTensorProductFormulaPartIII §§7.2, 14.1 | open | yes | anchors from flats; thermal families from an anchor |
| 3.1, 5.2, 6.2, 7.1, 7.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open | yes | coefficient fields, three families, density at infinity |
| 5.2, 6.2, 7.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open | yes | (c) compatible prices |
| 3.1, 6.1, 6.2, 7.1, 7.2, 8.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open | yes | (d) thermal families, clause 6; (e) (AP), (BAP) |
| 3.1 | ArithmeticTensorProductFormulaPartIII §§15.1, 15.2 | open | yes | (a) given (F_E), every K, dim E ≥ 1; (c) dimension by dimension |
| 8.3 | ArithmeticTensorProductFormulaPartIII §§16.1, 16.2 | open | yes | the two comparisons, given a flat |
| 2.2, 2.3 | ArithmeticTensorPricesPartII §8.4 | open | yes | (c) compactness for every D on any set of sites, change of field; (d) the plane in characteristic 0 |
| 4.1 | ArithmeticTensorPricesPartII §§1.1, 1.2, 1.3 | open | yes | convexity on a normed space with pair values ‖a − b‖; translation; near end on ℝ² |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.4 | open | yes | the inputs, "stated once for both readings" |
| 2.3 | PlanarPricesInPositiveCharacteristic §1.2 | open | yes | pull-backs along any map of sites, with multiples |
| 4.1, 6.2, 7.3 | ArithmeticTensorProductFormula §1.3 | open | yes | laws of the width |
| 4.2, 4.3, 5.2, 8.2 | ArithmeticTensorProductFormula §§2.1–2.4 | open | yes | tariffs, layouts, laws (1)–(6), exact prices, the dictionary (d) |
| 5.2; 4.2–7.1 | ArithmeticTensorProductFormula §§3.2, 3.3 | open | yes | scores; scored prices |
| 4.3, 4.4, 5.1, 5.2, 5.4, 6.2, 7.3, 8.2 | ArithmeticTensorProductFormula §§4.1–4.6 | open | yes, at full tariffs | (b), (d), (e), (f), (g), (h), (i), (j) exist; its Conventions say fullness is used only in the atom formula, as 5.1 says |
| 4.2–7.1 | ArithmeticTensorProductFormula §§5.1–5.4 | open | yes | generators, hub prices, laws, good laws, the unit; it leaves the strip theorem to a later part |
| 5.3, 6.2, 7.3 | ArithmeticTensorProductFormula §6.2 | open | yes | rules of comparison |
| 4.4, 5.1, 5.3, 5.4, 6.2, 7.2, 7.3 | ArithmeticTensorProductFormula §§7.1–7.5 | open | yes, at full tariffs | (a)–(c); 7.3(j) the collapse |
| 7.3 | ArithmeticTensorProductFormula §§8.1, 8.2 | open | yes | fee rules |
| 4.1, 4.3, 5.3 | ArithmeticTensorPrices §8.1 | main | yes | bounds, shift, homogeneity; no Hölder inequality |
| 4.1 | ArithmeticTensorPrices §§8.4, 9.1, 9.2 | main | yes | local prices; the value at one site; (c) a moved leg costs W·log₂ q |
| 6.2 | ArithmeticTensorPrices §2.2 | main | yes | Σ_(w|v) n_w·log|x|_w = n_v·log|x|_v, whence the weights above p sum to 1 |
| 5.3 | ArithmeticTensorPrices Layer 8 (planned §8.8) | not yet | — | the roadmap's own planned section; C04 |
| 5.3 | OnlineConvexOptimization §3.2 | main | yes | the Gibbs variational inequality, of which the two-point bound is a case |
| 6.2 | LargeDeviations §6.1 | main | yes | finite alphabets, types |
| 6.2 | BooleanFunctionAnalysis §1.1 | main | yes | Walsh characters |

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 loading | b = 0 with no command; b = 1 with one command; width of a display against the grid | M = 0; M = w′(m), and 2 for w′ ≡ 1 without the flag; width ≈ E/J⁸ + 4k·dT·E·p²⁰/J¹⁰ < E/J⁵ < E/J⁴ | holds | none |
| 1.2(i) | bits of one tip | (P/q/T)·(T² − T²/r^1000)·q = E − E/r^1000; program ≈ (E/J⁴)·2h bits ≤ E/J³ ≤ E/r^900 − E/r^1000 | holds | C03 |
| 1.3(i) | G = 0; a start variable with the rule b = b | one obeying assignment; the trivial self-rule is satisfied by all | holds | C01 |
| 1.3(ii) | φ ≡ 1, |Γ| > 6·E·s^400/H | left side 2^(H·|Γ|); |coeff_g| ≤ 2^(6·E·s^400) | false as stated | R01 |
| 1.4 | a = 0 with no instruction | ω_f = 0, g = ε_υ | holds, given R01 | none |
| 1.5 precisions | shift, sum, transitivity | r²E + r³E ≤ r⁵E; 10rE + E/r^1000 ≤ r²E; rE < 10rE | holds | none |
| 1.5 payment | number of summands; mix at radius 1 | ⌈log₂⌉ ≤ E/J⁶ + 2k·E/r^2000 ≤ E/r^1000; E/r^500 + 8k·E/r^1000 ≤ E/r^100 | holds | none |
| 1.5 direct payment | ret itself | 2k·n ≥ 2k·E − 2k·E/r^900 > 2k·E − E/r^500 as 2k < r^400 | holds | none |
| 2.1(a′) | k = 0; k = 1 | Large_0(false) holds, no scale; at k ≥ 1 four eventualities meet at one scale | holds for k ≥ 1 | none |
| 2.2(b) | k = 0, 1; x ↦ (2x₁, 0) | zero price; wire 3·log₂ q between 0 and 3; 2·|a − b| for the dilation | holds | none |
| 2.3 | V the first axis of ℝ², a = 0, b = (3, 4); F = {0} without the bound | 3 ≤ 5; d_p((0,0),(0,1)) = c unbounded | holds; bound needed | none |
| 2.3 route | Z compact, closed conditions, finite intersections | ArithmeticTensorPricesPartII §8.4(c) for D = distance on the set E; value at E_ab(2) a coordinate | holds | none |
| 3.1 | ℚ(√2), ℚ(i), d = 1 | completions dense for every K; ℂ-family dense iff totally complex; d ≥ 2 used as d ≥ 1 | holds | R02 |
| 4.1 | T = diag(1, 3), |·|₃, distance 1 | quotient log₂(1 + 3^(−1/a)): 0.01770, 0.41504, 0.99210 at a = 1/4, 1, 100; limits 0 and 1 | holds | none |
| 4.1(iii) | 3T | F − log₂ 3 against F⁺ unchanged; F = F(0·x) + q(1) ≤ F(0·x) + sup q | holds | none |
| 4.4 | scalar c at one point; tariff |·|₂ on (ℚ, |·|₃) | λ·ln|c| ≤ 0 iff |c| ≤ 1; rate of 3 is 0 while 3̄ = 0 | holds; hypotheses needed | none |
| 5.1 | ℝ with the flag on; 3e₁ and (3, 4) | not full; norms 3 = 3 and 5 ≠ 4 | holds | none |
| 5.2(a) | A = c at a point; A = identity; A = 0 | equality; Q ≥ 0; −∞ ≤ −∞ | holds | none |
| 5.3 | G = [[1,0],[1,1]], H = diag(2, 3); O, B or D empty | ln 12 on both sides; each case is the product rule | holds | none |
| 5.4 | r = 1, s = {(1, 0)} | unit = 1 + 3·0 | holds | none |
| 6.1 | cone of bounded functions ≥ 0 a.e.; point mass | constants dominate, so the extension exists; f(P₀) | holds | none |
| 6.2 | d = t = 1; ℚ(i); w ≡ 0 | 0.111572 ≤ 0.346574; t/2 − t + t²/d; quotient 0 | holds | none |
| 7.1 | scalar at a finite place; clause by clause against the library's structure | t·ln|c|_v ≤ 0 iff |c|_v ≤ 1; nine fields, same hypotheses | holds | none |
| 7.2, 7.3 | wire_0 at an infinite place; E = Site | 0 − 0 ≤ 0; dim 3 ≥ 2 | holds | none |
| planned §8.8 | c = c′ = (0, 0); c = (1, 0), c′ = (0, 1); w = 0; c ≡ −∞ | 2 = 2; 3 < 3.169925; max(c + c′) ≤ max c + soft; −∞ = −∞ | holds | C04 |

## Verified sound

- Principles: no route-specific shortcut (2.1(a′), 2.3, 4.1, 4.4(iii) and 5.1 are the general forms), no algorithm, no copied passage, single direction of supply (Parts IV–VIII name this part in prose only; no cycle).
- Fifteen sampled sections against the texts: 1.1 (Machine.lean: rows, Display, location, machine, load_plan), 1.3 (Slide.lean, Compile.lean; R01), 1.4 (Dispatch.lean: test_graph, the statement as written), 1.5 (Close.lean, read whole: diagonal, observe_price, observe_two, samples, with the constants of the route), 2.1 (Induction.lean: step, each class at k), 2.3 (own route, against the two supplier sections and six Mathlib declarations), 3.1 (Arithmetic.lean, Proof.lean), 4.1 (own route against ArithmeticTensorPricesPartII §§1.1–1.3 and ArithmeticTensorPrices §§9.1, 9.2), 4.4 (ReductionAPI.lean: Lower, Upper, the two existence clauses with their hypotheses; Limit.lean: Quench), 5.1 (no tariff-fullness hypothesis in Score/Base, Product, Direct, Flux, Transfer, Volume/Transport, Law, Determinant, Mean; only generators are full), 5.2 (Backing/Defs.lean: Backing, Make.lean: backing_nonarch), 7.1 (System.lean, field by field), 7.3 (Proof.lean), 8.3 (ACT Theorem A.1, p. 6; OAI26RHE Theorem 3.27, p. 125), 8.4 (OAI26RHE Definitions 3.22, p. 121, 3.28, p. 125, 3.53, p. 175; Sections 3.2.1.2, p. 126, 3.2.2, p. 141, 3.10, p. 301; Definition 3.151 and Lemma 3.152, p. 304; Section 4.47, p. 462).
- Also 6.2 (Bridge/PF.lean: pf, the inequality term by term), 8.1 (ATG Definition 5.1, Proposition 5.7, Theorem 5.8, Corollaries 5.9 and 8.5, Sections 9 and 15.4 at the pages given) and 8.2 (OAI26RHE Definition 3.1, p. 113, Theorem 3.5, p. 114).
- Library names at the pins, each opened: `ConvexOn.monotoneOn_slope_gt` (Mathlib/Analysis/Convex/Deriv.lean), `riesz_extension` (Analysis/Convex/Cone/Extension.lean), `Real.cosh_le_exp_half_sq`, `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`, `Submodule.starProjection_norm_le`, `Submodule.HasOrthogonalProjection.ofCompleteSpace`, `FiniteDimensional.completeSpace`, `IsCompact.inter_iInter_nonempty`, `Rat.castHom`, `NormedField.valuation`, `MeasureTheory.Measure.support`, `MeasureTheory.Measure.support_mem_ae_of_regular`; `TauCeti.softMaximum` (TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean), `TauCeti.GlobalNumberFields.Place` (TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean).
- Duplication: no roadmap on main or at an open head states a strip inequality, a backing, an upper reduction, lane derivations or Hölder's inequality for soft maxima; ArithmeticTensorProductFormula §5.4 leaves the strip theorem to this part. The near end on ℝ² (ArithmeticTensorPricesPartII §1.3) is cited, and 4.1 says how it differs.

Overlap check: read ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII (open) and ArithmeticTensorPrices (main); flats and thermal families: ArithmeticTensorProductFormulaPartIII, cited; dual-test prices and residue prices on the plane: ArithmeticTensorPricesPartII, cited; good laws and volume rules at full tariffs: ArithmeticTensorProductFormula, cited; soft maxima: ArithmeticTensorPrices, cited, with one planned section; nothing owned twice.

- Completeness: every section has a `*Needs:*` line and a status; every theorem its hypotheses and a locator (2.3 says it has none in the library and gives a complete route); no layer is named after a source's chapter, and the order of the layers is forced by 1 → 2 → 3, 4 → 5, {3, 5, 6} → 7, 8 last.
- Headline theorems (a design; no Lean file yet): the diagonal step 1.5, flats 2.2(c) and 2.3, the arithmetic statements 3.1, the strip theorem 5.4(d)–(e). The planned Lean file states 4.1, 4.4 and 5.3; 3.1 is R02.
- Downstream use: flats over ℚ on every ℝ^k (2.2(c), for the planned Part X), 3 clauses: dual-test price over ℚ → ArithmeticTensorPricesPartII §8.4; ℝ^k → Mathlib `EuclideanSpace`; wire pseudometric = distance → ArithmeticTensorProductFormulaPartIII §2.1, proved from 1.5, the plane (ArithmeticTensorPricesPartII §8.4(d)) and the designs of Parts V, VII and VIII (R03).
- Downstream use: the arithmetic statement (3.1), 6 clauses: number field → Mathlib; E with dim E ≥ 1 → Mathlib; exact price → ArithmeticTensorProductFormula §2.3; family dense at infinity → ArithmeticTensorProductFormulaPartIII §1.1; thermal family → its §1.3(d); existence → 2.2(c) with its §15.1(a).
- Downstream use: every law at a nonarchimedean tariff is good (5.4(e)(i), used by the collection's Birch and Swinnerton-Dyer development), 4 clauses: tariff → ArithmeticTensorProductFormula §2.1; law on Site → its §5.4(c); good → its §5.4(c); proof → 5.4(d) with 5.2(b)(i), 4.3 and its §4.4(h).

Source independence: 15 passages compared with 3 sources (seven docstrings of the library files named above; ATG Proposition 5.7, Theorem 5.8, Corollary 5.9, Sections 9 and 15.4; OAI26RHE Theorem 3.5, Theorem 3.27, Definitions 3.22, 3.28 and 3.53), none copied; longest shared runs 8 words, in attributed reports of what Definition 3.28 and Theorem 3.5 assert (N03 for Definition 3.22); largest share OAI26lib, 21 of 25 locator lines; contents compared with ATG (table of contents) and with the module list of OAI26lib, which has no order of chapters: independent.

Research link: Layers 1–2 close the induction on the dimension of a flat of OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8; Layer 3 is the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both are unrefereed preprints; rests on the README and those texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, files opened; manuscripts unrefereed) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics. Authors: OpenAI, no match with the pull request's author.

Filed text: 8 sections compared; departures: none. The filed "status T3" of the planar inputs is not carried because PlanarPricesInPositiveCharacteristic, where the board placed that text (its 2.4), gives no such status; the filed counts of import closures are a description of the library and no statement.

Checks of direction and of sections, on the design as submitted:

```text
candidate: ArithmeticTensorProductFormulaPartIX is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 297 edges, 0 problem(s)
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Both results leave out Parts IV–VIII (R03): with the sign written in a copy, the section check gives 39 UNRESOLVED lines, all "no roadmap has that name".

## Not verifiable

- Elaboration: this lane does not elaborate, and a design has no Lean file; R02 rests on reading the supplier's Lean file.
- Parts IV–VIII were read as designs at their submitted heads. Each has a review asking for changes, so the cited ids and statements can still move; they are to be resolved again at the package stage.
- GaussianModelsFromPlanarPrices could not be opened (first question above).
- The proofs beneath the T2 routes that the README itself says were read by statement only (Trial.lean, Clauses.lean, Net.lean, the files of T/Strip and T/Bridge other than those named) were not read here either; OAI26lib T/Strip/Teleport.lean is not in the cache.
- In 8.4, that Section 3.2.1.2 of OAI26RHE takes both limits of a width quotient of a polytope, and the reported absence of the words "backing" and "Walsh" from its chapter 3, were not rechecked.
- Automatic checks set aside as false positives: the lead "ArithmeticTensorPrices has no 8.8" is the planned section (C04), not a missing citation.

## Source issues

- none

## For the human reviewers

- Sequencing: this design rests on Parts IV, V, VI, VII and VIII, which are designs under repair on the board and in no merge order (README 1.5 and 2.2(c)); whether it is accepted before they are ordered is not the author's to settle.
- Scope: 2.3 (flats on every real inner product space, over every field of characteristic 0) is the design's own corollary of 2.2(c); the library has no declaration for it (README line 239), and its nearest printed form is ATG Corollary 5.9, unrefereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f36aa42c5006f51f29c03e04305e6c7083e097b0", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartIX", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
