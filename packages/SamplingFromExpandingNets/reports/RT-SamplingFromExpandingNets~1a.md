<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45750#issuecomment-8080210526 -->
Red team round 1 pass a (claude) of 08eb0ae

Verdict: accepted

**Source independence:** 24 passages compared with 2 sources (11 of OAI26TSF, 13 of OAI26lib), none shared beyond single standard phrases of at most 7 words; largest share OAI26lib, 21 of 34 locator citations; contents compared with OAI26lib (the file list of its folder EllipticRank/SAM) and with OAI26TSF §11.1: independent (29 files against 21 sections, five files divided over two or three sections, the order being the one the needs lines force; the manuscript's §11.1 has no supply theorem and no section sequence like Layers 1–4).

**Research link:** The three headlines are steps of the sampling theorem of OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups (OAI26TSF §11.1, Theorem 11.6) and of its Lean library; the README compares them with metric Poincaré inequalities and zig-zag expander iterations through MetricPoincareInequalities and ExpanderConstructions. Rests on the README's Summary and Comparison lines and on OAI26TSF pp. 294–301.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for supply, synchrony and the tile inequality, carried by openai/math, lean/OAI/NumberTheory/EllipticRank/SAM (Port.supply, synchrony, Zig.bound; read at commit 25d68c0, unrefereed). Field: mathematics (expanding permutation nets, hyperfinite methods). The sources' author, OpenAI, is not the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Three small corrections and four format notes, none blocking. Every line of
`packages/SamplingFromExpandingNets/README.md`, of `Suggested.lean` and of the two supplier units
was read; every statement, Check and worked example was recomputed (table below); every cited
supplier section was opened; all 29 library files named on Locator lines were read at the cited
commit, and all nine manuscript locators were opened.

Source independence: 24 passages compared with 2 sources (11 of OAI26TSF, 13 of OAI26lib), none shared beyond single standard phrases of at most 7 words; largest share OAI26lib, 21 of 34 locator citations; contents compared with OAI26lib (the file list of its folder EllipticRank/SAM) and with OAI26TSF §11.1: independent (29 files against 21 sections, five files divided over two or three sections, the order being the one the needs lines force; the manuscript's §11.1 has no supply theorem and no section sequence like Layers 1–4).

Research link: The three headlines are steps of the sampling theorem of OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups (OAI26TSF §11.1, Theorem 11.6) and of its Lean library; the README compares them with metric Poincaré inequalities and zig-zag expander iterations through MetricPoincareInequalities and ExpanderConstructions. Rests on the README's Summary and Comparison lines and on OAI26TSF pp. 294–301.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for supply, synchrony and the tile inequality, carried by openai/math, lean/OAI/NumberTheory/EllipticRank/SAM (Port.supply, synchrony, Zig.bound; read at commit 25d68c0, unrefereed). Field: mathematics (expanding permutation nets, hyperfinite methods). The sources' author, OpenAI, is not the pull request's author.

## C01 — The Locator line of 1.2 says that SAM/Turn.lean holds the refresh law, and that file holds only reorderings of iterated averages

A reader who opens SAM/Turn.lean to find the law of 1.2(b) finds three statements on exchanging the
order of three or four nested residue averages (ravg_last, ravg_first, ravg_blocks) and nothing
about read and write. The general refresh law, for legal read and write with the two laws of
1.2(b), is ravg_refresh in SAM/Balance.lean, and its form for decks is refresh in SAM/Deck.lean (both
opened at commit 25d68c0; the word "refresh" does not occur in Turn.lean). In the Locator line of
1.2 (line 207), write "SAM/Balance.lean (Balanced and its closure lemmas, the averaging laws, the
refresh law ravg_refresh), SAM/Turn.lean (the reorderings of iterated averages)". No statement
changes.

## C02 — 2.8(d) is stated with shift, and the needs line of 2.8 does not list the section that defines it

2.8(d) assumes X ≤ shift(Y, a) and Y ≤ shift(X, a), and its route uses shift(Y, 1)_t = Y_(t−1).
The Conventions take shift from HyperfiniteLengthCategoriesPartIV, where it is defined in §1.4(d)
(shift(X, a) = rescore(X, x ↦ x + a), with shift(X, a)_t = X_(t−a)); the needs line of 2.8 (line
502) lists HyperfiniteLengthCategoriesPartIV 3.8 and 3.9 only, and nothing it lists reaches §1.4
(1.6 needs HyperfiniteLengthCategoriesPartIV 1.2 only). 2.12 and 2.14, which use shift and span,
do list it. Add `HyperfiniteLengthCategoriesPartIV 1.4` to the needs line of 2.8 and to its line
in the Layer 2 Dependencies; no cycle arises, the supplier being earlier.

## C03 — The Check "One round" of 2.13 is clause (a) at s = 0 with game(0, ·) = X substituted, so it cannot fail when (a) holds

An implementer gets no test of the definition of game from it: a model in which the two branches
are joined, or summed, passes it as long as (a) is stated for that model. One that can fail, read
from the definition and not from (a): let J be a point j, dim V = 2, and let the rule send
(0, i, j, left) to i₁ and (0, i, j, right) to i₂ with X(i₁) and X(i₂) two subobjects of dimension 1
meeting in ⊥. A family y for game(1, i) has y_nil = y(j, left) = y(j, right), which lies in
X(i₁) and in X(i₂); so game(1, i) = ⊥, where a join of the two branches would give ⊤. The Check
(line 724) may keep its sentence and add this instance.

## N01 — Line 36 of `Suggested.lean` has 156 characters; the docstring's other lines stay within 100. Break it after "flags."

## N02 — "tiny" has two meanings in the README: tiny elements at a scale (Conventions, line 57, from HyperfiniteLengthCategoriesPartII §1.2(d)) and tiny types of budget q (1.2(c)); "slim" is also the word of HyperfiniteLengthCategoriesPartII §4.12(a) for a measure. The bullet "Words with other meanings" would be the place for a line on both.

## N03 — When the two units are applied, the Dependencies paragraph of Layer 2 of SamplingAndDiscreteFourierAnalysis still reads "Layer 1 (1.1, 1.2)" although the new 2.5 rests on 1.3, and neither Dependencies paragraph names the Mathlib declarations the units need. A sentence at the end of each paragraph, added at the port, would keep those lists true.

## N04 — Two Checks use a later section without saying that only the Check does: the last Check of 1.6 cites 2.8(d), and the first Check of 1.4 cites 1.5(c) (2.8 and 1.5 need 1.6 and 1.4). "(used by this Check only)" after each citation would settle how the needs lines are to be read.

## Verified sound

Counts: 0 declarations in `Suggested.lean` and 5 in the supplier units read; 21 numbered sections
with 57 lettered clauses read; 56 Checks and 8 worked examples recomputed; 9 manuscript locators
and 29 library files opened; 81 supplier citations on needs lines checked, and 31 comparison
citations opened.

### Declarations

| declaration | context | compared with | result |
| --- | --- | --- | --- |
| (none in `Suggested.lean`) | `namespace TauCetiRoadmap.SamplingFromExpandingNets`, empty | the docstring's three headlines against 3.18(e), 4.21 and 3.16(d), clause by clause | agree; no carrier of the three exists at the pins (no length category, horizon, testable type or flag in Mathlib or Tau Ceti; the Tau Ceti files that match those words are sites and almost split sequences) |
| `dftEnd` (unit 1.3) | own binders `{N} [NeZero N] {A} [AddCommGroup A]`; after the supplier's `end` | N = 1: one term, ζ⁰ x = x; N = 2, ζ = −1 on ℤ: (x₀ + x₁, x₀ − x₁) | real body; matches the unit |
| `dftEnd_dftEnd` (unit 1.3) | `hζ : aeval ζ (cyclotomic N ℤ) = 0` | N = 2, ζ = −1 on ℤ: ζ² = 1, Σ_z ζ^z = 0, square of the transform = 2, injective, not onto as 2 is not onto on ℤ; A = ℤ/2, ζ = 1: constant 1 ↦ 0 and 2·1 = 0; N = 1: ζ = 1, all five clauses trivial | true as typed in the instances; each clause is a clause of the unit |
| `opConv` (unit 2.5) | own binders; `LinearMap.pi` | T = 2, N = 3, f₀ = f₁ = 1, δ = (0, 1): (x₀, x₀ + x₁, x₁) | real body; matches the unit |
| `mul_finrank_map_le_finrank_map_opConv` | `[FiniteDimensional K X] [FiniteDimensional K Z]`, `hδ : ∀ i, T + δ i ≤ N` | the instance above with c = 1, char ≠ 2: 2·1 ≤ 2; c = 0 with δ = (0, 1): A(0) = f₀, 2·1 ≤ 2; ι empty: 0 ≤ 0; char 2, c = 1: A(1) = 0, 0 ≤ 2 | true in the instances; the filtration argument of the route was checked step by step |
| `finrank_map_opConv_le_sum` | `hN : (N : K) ≠ 0`, `hv`, `hfu`, `hU` | N = 6, v = −1, f = (1, −1), δ = (0, 2), T = 4: Φ_6(−1) = 3 ≠ 0, so `hv` fails and the instance (4 ≤ 0) is excluded; v = ζ·id with ζ primitive: R(z) = A(ζ^z), bound by values | true in the instances |

The elaboration of the five declarations was not repeated here (this pass runs no Lean): each
Mathlib name they use was opened at the pin (`Polynomial.cyclotomic`, `Polynomial.aeval`,
`Submodule.pi`, `LinearMap.pi`, `Module.finrank`, `AddMonoid.End`), and the supplier's file was read
at its head and tail (its `open` lines stay in force after its `end`, which the units rely on for
nothing: every name in them is fully qualified).

### README targets, with the values computed

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) chain of sizes | g = 2; g infinite | g = 2: S = q², S ≼_q 1; g infinite: N > Mⁿ and N ≤ v(G)^k give v(G) > Mⁿ; res M ≥ 2·res(qⁿ) | true; Check true | none |
| 1.1(b) | n ≤ 2^k·q^10 | 2ⁿ ≤ (2^(q^10))^(2^k) ≤ horizonN^(2^k) | true | none |
| 1.1 Check, junk value of res | q not moderate | res q = 0, s_0 = max(2, 0) = 2, so ≺_0 is ≺ | true | none |
| 1.2(a) averaging | [3] → [2] with fibres 2, 1, f = indicator of 1 | 1/3 against 1/2 | Check true | none |
| 1.2(b) refresh | (i, j) ↦ (write(i, j), read(i)) applied twice; the Check on [3], Bit | (i, j); first law holds at 0, 1, second fails at i = 2; 1/3 against 0 | true; Check true | none |
| 1.2(c) budgets | [N]; [2^q]; [2^(q²)]; a type with \|I\|ₕ ≤ q^k | L·g³ ≤ L⁴ ≤ q; q bits; q² ≼ q fails; n ≤ kL | true | none |
| 1.3 Checks | sign action; X = 0; A empty; two good labels with equal coordinates | N/2 even, w(N/2) = id; 0 = id = −id; ⊤ = σ(all) = σ(none) = ⊥; same state at every time ≤ n by internal induction (\|Q\|ₕ ≥ 1 gives P ≥ 1, so 0 ≤ 1/P) | true | none |
| 1.4 Checks | D nonempty; D empty on X = Z = 0 | both terms of the loss ≥ 0; freq = ★(0/0) = 0, (1, 0, −1) is a laser | true | none |
| 1.5 Check | k = 0; m = 0; m ≥ 1 | X⁰ = 0, kernel 0; res(0)·h = 0; a choir has a play, so D ≠ ∅ and h ≥ 0 | true | none |
| 1.6 Checks | one vertex; identity net on Bit; invariant W; [M] with W = {0} | 0 = 0; D/2 against 0; 2w(1 − w)·D against 0; edge = Σ₀/(res M·res(M − 1)) ≥ Σ₀/res(M)², variance ≤ Σ₀/res(M)² + 2D/res M | true | none |
| 1.7 Checks | I a point; num(i) = num(j), f_i = −f_j; phase | equality; every echo = 0; phase(1, 0, 2) = 2, phase(0, 1, 2) = 4, phase(1, 1, 2) = 6 | true | none |
| Layer 1 examples | deck of length q over [N]; swap net | L·g³·q ≤ L⁴·q ≤ q²; edge = d², variance = d²/2 | true | none |
| 2.8, two inequalities | X, Y, Z = const_0, const_(1/2), const_1, a = 1 | D ≤ D/4 + D + D/4; without the middle term D ≤ D/2, false for D > 0; route: z² ≤ x² + a·z² + y²/a | true | none |
| 2.8(a), σ clause | termwise | 2gap(A, B) + 4gap(B, B∘σ) + 4gap(A, B) | 6 and 4 right | none |
| 2.8(b), (c) | F = (const_0, const_1), swap | variance D/2, gap(F, F∘g) = D, variance after = 0 = D/2 − D/2 | true, equality | none |
| 2.8(d) | X, Y within [0, 1]; a < 0 | shift(Y, 1)_t = ⊤ for t ≤ 1; a < 0 forces no atom of positive mass, 0 ≤ 0 | true | C02 (needs line) |
| 2.9(a) | walk(s + 1) = p(j_s)^(b_s)∘walk(s) | refresh of entry s, bit averaged | true | none |
| 2.9(b)(i)–(iv) | φ(r) of the route; identity seeds; n = 1 | φ(r + 1) ≤ φ(r) by the law, convexity and (a) at s = k − r − 1 < n; 0 ≤ 0; stroll_1 = identity net | true | none |
| 2.10(a) | f(i) = res(min(i, M))/res M at n = M; a = 1/2; a = 0; n = 0 | steps 1/res M ≺_d 1 but f(M) − f(0) = 1; f(3) = 1/8; 0 ≤ₐ f(n); f(0) ≤ₐ f(0) | true; negative control true | none |
| 2.10(b) | a = 1/2; a = 1 − 1/2,000,000; m = 0 | 2^m both ways; (1/a)^(2^j) ≥ 2 by Bernoulli; 1 ≼_2 1 | true | none |
| 2.11(a), (b) | f = id; swap and identity nets on Bit | feed(F, id, 0) = F; prices D/2 − 100D and D/2; \|u² − v²\| ≤ ε(2u + ε) with u² ≤ dim V | true | none |
| 2.12(a), (b) | m = 1; U ≡ ⊤; k > 2m | cuts ⊤, W, ⊥; const_1; l = k − m > m, no role | true | none |
| 2.13(a), (b) | J empty; one fixed letter; J a point with X(i₁) ⊓ X(i₂) = ⊥ | game(1, i) = ⊥ with X = ⊤; the family x on one-letter paths satisfies the three conditions; game(1, i) = ⊥ from the definition | true | C03 (a Check that can fail) |
| 2.14(a)–(c) | n = L (σ = M); a = b = id; rank clause | (L·g² + L + 3)·L ≤ 3L²g² = 3t²; constant sequence; Y(x)(i) of rank r depends on entries below r | true | none |
| 2.15(b) | mild g | variance − edge/2 ≤ (1 − 1/(2·10⁶))·variance + η/(2·10⁶) | true | none |
| 2.15(d) | S_i = −d(·, Z_i) | (x² + y²)/2 − (x − y)²/4 = ((x + y)/2)²; r² ≤ avg variance ≤ₐ res(ρ^t)·dim V ≺_d 1 | true | none |
| 3.16(a)–(d) | U a point, I = Bit, values (0, 1; 0, 0) | variance 3D/8, air 0, land D/4, swap D/2, turn D/2, sky 0, edge(move) 3D/8; (a) 3D/8 ≤ 35D; (b) 3D/2 = 3D/2; (c) D/2 ≤ 2D; (d) 3D/8 ≤ −597D + 1,500,000D | true | none |
| 3.16(d) constants | route | 12·600 + 2 = 7,202; ×100 = 720,200 ≤ 10⁶; 4,800 ≤ 2·10⁶; 64 ≤ 10⁶ | true | none |
| 3.17(a) | route; lower bound 8·10⁶ | V₀ ≤ₐ 24R̄ + V₀/2 + 16Ē_s, so V₀ − 100Ē_s ≤ₐ 48R̄ − 68Ē_s; with 8·10⁶ only 8·10⁶·Ē ≤ 2V₀ | true; negative control true | none |
| 3.18(a) | i = 0, 1, 2 | 1, \|U\|ₕ, \|U\|ₕ³ = \|U\|ₕ^(2² − 1) | true | none |
| 3.18(b) | ranks | (h − i − 1)(k + 1) + s′ < (h − i)(k + 1) for s′ < k; states (0, s + 1, w) rank above the deck length | true | none |
| 3.18(c), (d) | f(r) = alarm(h − r); h = 0; trails of length k | res((1/48)^h)·alarm(h) ≤ₐ alarm(0) = 0 and 1 ≼_d res((1/48)^h); one deck of length 0; k ≼ 1 is standard, so (8·\|J\|ₕ)^k ≼_H 1 and the trails are testable | true | none |
| 3.18(e) | h₀ = 2^50, n = 3·2^50; n = 0 | h = 2, 3h₀ ≤ 7h₀; tickets 25 + (s + 3)·2^25 ≤ h₀/2^15 + h₀/2^23; h = 0, one-point site | true | none |
| 4.19(a)–(c) | N = 4 with J² = −1; N = 6 with (−1)^a; a = N | sums 0, 0, 0; 6·id; N·id with kernel ⊥ | true; controls true | none |
| 4.20(a)–(c) | one tap; T = N with a delay 1; x < 0 | res(T)·dim f(U) ≤ res(N)·dim f(U); encode(N) = 0; x − y ≤ (res(M)²/res N)·x, of absolute value ≺_d 1 | true | none |
| 4.21 | a = b = 0, n = 1, m = 2, z = 1; I a point | 1 = 1; equality | true | none |
| unit 1.3(i)–(iv) | N = 6, a = 2: k = 2, d = 3; Γ = ℤ/2 × ℤ/2 | Ψ = 1 + X² + X⁴ = Φ_3·Φ_6, (X² − 1)Ψ = X⁶ − 1; fibres of size 2, Σ = 2(1 + ζ) = 0 | true | none |
| unit 2.5(i)–(v) | the five Checks; ConvolutionLayersAdjointsAndSpectra §2.1 with p = −δ_i | ranks 2 = 2·1; ρ = 1 with every A(λ) = 0; cyclic rank 1 < 2; dim C = 4 with every R(z) = 0; Σ_k ≥ 2; symbol Σ_i f_i·e(−uδ_i/N) = R(u) | true | none |

### Supplier citations

Depcheck: `depcheck: 139 roadmaps, 690 edges, 0 problem(s)` (no UPWARD, CYCLE or `moved:` line).
Section check: `sections: 0 finding(s) against d72692a4c207 (CYCLE, UNRESOLVED and HELD, NO-NEEDS
and UNSECTIONED (a roadmap new to main) block)`, with LogVolumesOfLabelledMatricesAndTheirModels read
at the head of the open pull request that adds it.

HyperfiniteLengthCategories and its Parts II, III, IV and VI are accepted designs on the board,
earlier in the merge order; each cited section was opened in the design. The ids 1.3 and 2.5 are
free in SamplingAndDiscreteFourierAnalysis on main (its Layers 1 and 2 end at 1.2 and 2.4, and its
README cites neither id after a bare section sign).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes | yes: transfer | |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes | yes: hyper arithmetic, powers | |
| 1.1 | HyperfiniteLengthCategories 3.8 | yes | yes: horizonN, testable types | |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes: the four relations with s_g = max(2, \|g\|) and their laws | |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes: moderate elements; (e) testable iff \|I\|ₕ ≼_H 1 | |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes: res monotone and multiplicative on moderate elements, 0 elsewhere | |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 1.2 | HyperfiniteLengthCategories 3.6 | yes | yes: internal maps, products, \|A\|ₕ | |
| 1.2 | HyperfiniteLengthCategories 3.8 | yes | yes | |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes: (d) averages, legal bijections, products | |
| 1.2 | LogVolumesOfLabelledMatricesAndTheirModels §1.1 | yes, at its open head | yes: the definition by I ≅ J × K and (a) | same definition as SAM/Balance.lean |
| 1.3 | HyperfiniteLengthCategories 3.6 | yes | yes: internal predicates, internally finite types | |
| 1.3 | HyperfiniteLengthCategories 4.9 | yes | yes: legal elements and families | |
| 1.3 | HyperfiniteLengthCategories 4.10 | yes | yes | |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes: Sub X, ⊓, ⊔, dim | |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes: maps, sums of maps, images, kernels | |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes: res | |
| 1.5 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes: (d) small types | |
| 1.5 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes: [n] small for moderate n | |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes: Πₕ, eval, single | |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes: copi | |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes | yes | |
| 1.6 | HyperfiniteLengthCategories 3.8 | yes | yes | |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes: ≤ₐ_ω in an ordered field | |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |
| 1.6 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes: (f) internal permutations | |
| 1.6 | HyperfiniteLengthCategoriesPartIV 1.2 | yes | yes: flags, within [a, b], const_a | |
| 1.6 | HyperfiniteLengthCategoriesPartVI 3.10 | yes | yes: d of two flags, (b) d² by pairings | |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |
| 1.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | |
| 1.7 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes: Σ of maps over a small type | |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |
| 2.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | |
| 2.8 | HyperfiniteLengthCategoriesPartIV 3.8 | yes | yes: (c) codes compare at atoms of positive mass | |
| 2.8 | HyperfiniteLengthCategoriesPartIV 3.9 | yes | yes: the joint frame | |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.12 | yes | yes: (d) the frame formula and the bound res(b)²·dim V | |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.13 | yes | yes: (a) triangle inequality, (b) mid and CN | shift needs Part IV 1.4 as well: C02 |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes: (e) telescoping and the exact descent for moderate n | |
| 2.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartII 3.8 | yes | yes: (e) maxima attained on nonempty testable types | |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes: f(U ⊓ f⁻¹V) = f(U) ⊓ V, rank–nullity | |
| 2.11 | HyperfiniteLengthCategoriesPartIV 2.6 | yes | yes: layer lifts | |
| 2.11 | HyperfiniteLengthCategoriesPartIV 3.10 | yes | yes: moments and the pairing | |
| 2.11 | HyperfiniteLengthCategoriesPartIV 3.11 | yes | yes: (d) feed(X, f, Y)_t = f(X_t) ⊔ Y_t | |
| 2.11 | HyperfiniteLengthCategoriesPartVI 3.10 | yes | yes | |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |
| 2.12 | HyperfiniteLengthCategoriesPartIV 1.2 | yes | yes | |
| 2.12 | HyperfiniteLengthCategoriesPartIV 1.4 | yes | yes: (a) span and its criterion (⋁u = ⊤ holds, as U(0) = ⊤), (d) the cuts of X + Y, shift, scale | |
| 2.13 | HyperfiniteLengthCategories 3.6 | yes | yes | |
| 2.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |
| 2.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | |
| 2.13 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | |
| 2.13 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes | |
| 2.14 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes: (e) | |
| 2.14 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes: (c) U ≤ V with dim V ≤ dim U gives U = V | |
| 2.14 | HyperfiniteLengthCategoriesPartIV 1.4 | yes | yes | |
| 2.15 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |
| 2.15 | HyperfiniteLengthCategoriesPartII 4.13 | yes | yes: (e) | |
| 3.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |
| 4.19 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |
| 4.19 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | |
| 4.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes | |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes: (c) dim ΠU = Σ dim U_i | |
| 4.19 | HyperfiniteLengthCategoriesPartIII 5.18 | yes | yes: (d) reindexing, (e) 2^b copies | |
| 4.19 | HyperfiniteLengthCategoriesPartIII 5.19 | yes | yes: (c) triangular rank | |
| 4.20 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | |
| 4.20 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |
| 4.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes | |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | |
| 4.20 | HyperfiniteLengthCategoriesPartIII 5.19 | yes | yes: (b) peeling | |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | |

Compared only, each opened and found to state what the Comparison line says:
MetricPoincareInequalities §§1.1(a), 1.3(a), 2.4, 2.5(a)–(c), 2.6(b), (c), (f), 2.7(b)–(d),
3.8(c)–(d), 3.9(c)(iii) (k ≥ 8K′, conclusion with 16·E(S_k; f)), 4.11(c), 4.12 and its Conventions
(S_k, 𝒜_1 = I, ordered fields); ExpanderConstructions §§2.2, 3.1, 3.2, 4.1;
ConvolutionLayersAdjointsAndSpectra §2.1; SamplingAndDiscreteFourierAnalysis Conventions and
§§1.1, 1.2, 2.1. The unit 2.5 cites 1.3 of its own roadmap, which the same package adds, and it
uses its (ii).

### The supplier units

Both belong to their layers, are stated at the supplier's generality (any abelian group with an
endomorphism killed by Φ_N; any field, and modules of finite length), follow the form of the
supplier's units (heading level, "Route:", "**Checks.**", "*Needs:*"), carry no record line, no gap
and no source line, and derive their statements in their routes from Mathlib declarations, all of
which exist at the pin (`Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd`,
`Polynomial.cyclotomic.dvd_X_pow_sub_one`, `LinearMap.finrank_range_add_finrank_ker`,
`Module.length_eq_add_of_exact`, `Polynomial.card_roots'`,
`Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero`, `ZMod.dft`, `ZMod.dft_dft`,
`ZMod.stdAddChar`). Not stated already: no roadmap on main or at an open head and neither pinned
library declares a transform with values in an abelian group or a convolution with linear-map
coefficients (searched by object and by the names `dftEnd`, `opConv`). ConvolutionLayersAdjointsAndSpectra
names SamplingAndDiscreteFourierAnalysis as a neighbour and not as a supplier, so the comparison
in 2.5(v) closes no cycle.

### Sources

- OAI26TSF: §11.1.1 (p. 294, constants and item (1)), Definitions 11.3 and 11.4 and (11.1)
  (p. 295), the rank hypothesis and Theorem 11.6 (p. 296), Definition 11.11 with the factor
  1 − 1/(2K²), the Lipschitz constant 50 and the error d^(−W) (p. 301; the number of rounds on
  p. 300), Theorem 12.9 (p. 338), §12.4.2 (p. 341) and its paragraph on one matrix (p. 346): each
  Comparison line says what the text at the locator says. Printed page numbers equal the page
  positions there.
- OAI26lib: the 29 files of SAM named on Locator lines contain no `sorry` and no `axiom`; every
  declaration named exists in its file. Compared in full with the README: Clock, Beat, Locks,
  Stable, Screen, Reads, Rig, Laser, Play, Choir, Menu, Menu.Solves, Net, variance, edge, Expands,
  Port, Sampling, phaseShift, echo, Synchrony, Zig.move, bound, Wind.discount, Block,
  block_discount, the gates of Tower.lean, alarm, silent, expands, Site, Supply, Port.supply, T,
  encode, early, leading. The statuses as filed bear out: Port.supply, synchrony and sampling are
  theorems with proofs in files without `sorry`.
- Policy: no `lemma`, no `set_option`, no pull-request number, no process narrative, no machine
  path, no algorithm; the change is the folder and the two units.

Filed text: 23 sections compared (the notation paragraph, §§1–21 and the two additions to SamplingAndDiscreteFourierAnalysis, of board issue 41558); departures: none. §18(d) is carried as corrected by the design review's finding F01 (the testable decks, which the library's `expands` assumes); §18(c) names the same decks, which its average over decks already presupposed by the filed convention on averages; §2(a) is carried as the citation of LogVolumesOfLabelledMatricesAndTheirModels §1.1, the same definition; the citations of MetricPoincareInequalities stand on Comparison lines, as the filed text says no section of it is applied.

## Not verifiable

- That the proofs in the library are complete beyond the 29 files read: they import the
  collection's own foundations (its universe, length categories and flags), which this pass did
  not open, and nothing was built.
- The elaboration of the five declarations of the units and of `Suggested.lean`: this pass runs
  no Lean. The names and binders were read against the pinned Mathlib.
- The downstream uses listed for ObstructionToMixingPartIII, the ExtractionOfGaussianFlags parts
  and VerticalFluxReductionPartII: these are filed targets on the board with no design yet, so the
  section lists of that paragraph could be compared with SamplingFromExpandingNetsPartII only
  (they agree with its open head).

## Source issues

- none

## For the human reviewers

- Licence: both sources are in the repository openai/math, whose licence file is Apache-2.0 with the copyright placeholder unfilled; the library files carry no copyright line. The README restates their definitions in prose and names files and declarations.
- Licence: the README's definitions of beats, screens, readers, rigs and lasers follow the fields of the library's structures in SAM/Rig.lean one for one (as the filed text asks); whether that restatement needs an attribution notice under the licence is a human's reading.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "08eb0ae1d9b487434147c974e406a2ade28df49f", "job": "RT-SamplingFromExpandingNets~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
