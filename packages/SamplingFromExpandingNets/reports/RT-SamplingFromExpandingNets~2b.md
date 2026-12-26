<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45750#issuecomment-8082043394 -->
Red team round 2 pass b (claude) of 36f2764

Verdict: accepted

**Source independence:** 19 passages compared with 2 sources (the Comparison lines of 1.1, 1.3, 1.4, 1.5, 1.6, 1.7 (two), 2.9, 2.15 and 3.18 and the route of unit 2.5(i) with OAI26TSF pp. 294–296, 300–301 and 346; 1.3(c), 1.4(a), 1.5(c), 1.6(c), 2.9, 2.15(d), 3.16, 3.17(a) and 3.18(c) with the docstrings and structures of SAM/Rig.lean, Port.lean, Walk.lean, Decouple.lean, Zig.lean, Power.lean and Climb.lean), none shared beyond formulas, lists of hypotheses and standard phrases of at most six words; largest share OAI26lib, 21 of 30 section-level locators; contents compared with OAI26lib (a folder of files, no table of contents): 21 sections against 30 files, many to many (Rig.lean serves 1.3–1.5, Price.lean 2.8 and 2.11, Decouple.lean 2.8 and 2.15, Fourier.lean 4.19 and 4.20), the order being the one the needs lines force: independent.

**Research link:** Supply and synchrony are tools of the sampling theorem of OpenAI's 2026 preprint on Tate–Shafarevich groups (OAI26TSF Theorem 11.6) and of its Lean library; their averaging arguments are those of metric Poincaré inequalities and zig-zag iterations, compared through MetricPoincareInequalities and ExpanderConstructions. Rests on the README's Summary and Comparison lines and on OAI26TSF §11.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: supply, synchrony and the tile inequality are Port.supply, synchrony and Zig.bound of openai/math (read at commit 25d68c0, unrefereed). Field: mathematics. The sources' author, OpenAI, is not the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding; one small correction and one format note, none blocking. Every correction and note of round 1 is repaired at this head or settled, and no repair introduced an error. In this round every statement, Check and example of 1.1–4.21 and of the two units added to SamplingAndDiscreteFourierAnalysis was computed again, and, as the class the first round treated most lightly, every theorem was set beside the declaration of the formal library that its Locator line names, hypothesis by hypothesis (the library read as text at commit 25d68c0).

Source independence: 19 passages compared with 2 sources (the Comparison lines of 1.1, 1.3, 1.4, 1.5, 1.6, 1.7 (two), 2.9, 2.15 and 3.18 and the route of unit 2.5(i) with OAI26TSF pp. 294–296, 300–301 and 346; 1.3(c), 1.4(a), 1.5(c), 1.6(c), 2.9, 2.15(d), 3.16, 3.17(a) and 3.18(c) with the docstrings and structures of SAM/Rig.lean, Port.lean, Walk.lean, Decouple.lean, Zig.lean, Power.lean and Climb.lean), none shared beyond formulas, lists of hypotheses and standard phrases of at most six words; largest share OAI26lib, 21 of 30 section-level locators; contents compared with OAI26lib (a folder of files, no table of contents): 21 sections against 30 files, many to many (Rig.lean serves 1.3–1.5, Price.lean 2.8 and 2.11, Decouple.lean 2.8 and 2.15, Fourier.lean 4.19 and 4.20), the order being the one the needs lines force: independent.

Research link: Supply and synchrony are tools of the sampling theorem of OpenAI's 2026 preprint on Tate–Shafarevich groups (OAI26TSF Theorem 11.6) and of its Lean library; their averaging arguments are those of metric Poincaré inequalities and zig-zag iterations, compared through MetricPoincareInequalities and ExpanderConstructions. Rests on the README's Summary and Comparison lines and on OAI26TSF §11.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: supply, synchrony and the tile inequality are Port.supply, synchrony and Zig.bound of openai/math (read at commit 25d68c0, unrefereed). Field: mathematics. The sources' author, OpenAI, is not the pull request's author.

## The corrections and notes of round 1

Neither pass of round 1 had a finding. Their small corrections and format notes, at this head:

- **Pass a, C01 (the Locator line of 1.2): repaired.** The line now reads "SAM/Balance.lean (Balanced and its closure lemmas, the averaging laws, the refresh law ravg_refresh), SAM/Turn.lean (the reorderings of iterated averages)". In the library, Turn.lean has only ravg_last, ravg_first and ravg_blocks, and ravg_refresh is in Balance.lean.
- **Pass a, C02 and pass b, C01 (the needs line of 2.8): repaired.** The line now lists "HyperfiniteLengthCategoriesPartIV 1.4", and so does the entry of 2.8 in the Dependencies of Layer 2; the contract of that roadmap names "the cut criterion of X + Y and shift(X, a)_t = X_(t−a), its (d)", which is what its §1.4(d) states.
- **Pass a, C03 (the Check "One round" of 2.13): repaired.** The Check now has the instance "J a single letter j, r(0, i, j, left) = i₁ and r(0, i, j, right) = i₂ with X(i₁) ≠ ⊥ and X(i₁) ⊓ X(i₂) = ⊥". I computed it from the definition: the only paths of length 1 are the two snoc(nil, j, b), the conditions give y_nil = y(snoc(nil, j, left)) = y(snoc(nil, j, right)) ∈ X(i₁) ⊓ X(i₂) = ⊥, so game(1, i) = ⊥, where a join of the branches would give X(i₁) ⊔ X(i₂) ≠ ⊥. The Check can now fail for a wrong model.
- **Pass a, N01 (a long line of `Suggested.lean`): repaired.** No line of the file exceeds 100 characters.
- **Pass a, N02 (two meanings of "tiny" and "slim"): repaired.** The bullet "Words with other meanings" now says "a *tiny* or *slim* type (1.2(c)) is one of budget q or q⁴, not the tiny elements at a scale of HyperfiniteLengthCategoriesPartII §1.2(d) … and not a slim measure of HyperfiniteLengthCategoriesPartII §4.10(c)". Both locators are right: §1.2(d) defines moderate and tiny elements and §4.10(c) slim measures (the note's §4.12(a) defines light sets; the repair corrected the locator).
- **Pass a, N03 and pass b, N04 (the Dependencies paragraphs of the supplier): settled.** The repair answered that a package carries each addition as the unit alone and that the sentences are added when the units are applied. That reason holds: the package's record of additions has no place for list lines, and the two units' own needs lines are complete (2.5 lists 1.3). Not raised again.
- **Pass a, N04 (two Checks that use a later section): repaired.** The first Check of 1.4 reads "the bound of 1.5(c) (below, used by this Check only)" and the last Check of 1.6 reads "(2.8(d), used by this Check only)".
- **Pass b, C02 (unit 1.3 and FourierDeligneTransform §0.2): repaired, and the added sentence is true.** Clause (iii) now says that for N = p, Γ = W and ζ the multiplication by ψ(1), "the first map is the finite Fourier transform 𝔉_ψ of FourierDeligneTransform §0.2, the second is 𝔉_(ψ⁻¹), and the composite is the inversion stated there". Checked against that roadmap on main: §0.1 defines nondegenerate by ψ(1) − 1 a unit and proves Φ_p(ψ(1)) = 0; §0.2 has (𝔉_ψ t)(w′) = Σ_w t(w)ψ(w′(w)), the inversion 𝔉_ψ(𝔉_ψ t)(w) = |W|·t(−w) and 𝔉_(ψ⁻¹) t = (𝔉_ψ t)∘[−1], so 𝔉_(ψ⁻¹)(𝔉_ψ t)(w) = |W|·t(w), which is the composite of (iii). The instance Λ = ℤ/p, ζ = 1 (Φ_p(1) = p = 0, ψ(1) − 1 = 0 not a unit) is right. Clause (i) names `IsPrimitiveRoot.geom_sum_eq_zero`, which at the pin asks a domain and 1 < k, as the clause says.
- **Pass b, N01 (three places on SamplingAndDiscreteFourierAnalysis): repaired.** The contract reads "§§1.1 and 1.2 in 4.19, and §2.1 … in 4.20", the Comparison of 4.20 names §2.1, and the closing line of the Dependencies of Layer 4 names "§§1.1, 1.2, 1.3, 2.1 and 2.5".
- **Pass b, N02 (the closure rules of legality): repaired.** `HyperfiniteLengthCategories 4.11` is on the needs lines of 1.2, 2.9 and 2.13 and in their Dependencies entries, and the Conventions cite it for families built by evaluation, pairing and cases on internal predicates, which is what its (a)–(c) state.
- **Pass b, N03 ("hyperfinite"): repaired.** 1.7(a) reads "internally finite (hyperfinite) internal types I and D".

## C01 — Clause (b) of 3.17 leaves to the standing convention the testability that clause (a), 2.9, 2.15(d) and 3.18(c)–(d) state, and here it does not follow from the other hypotheses

A reader who takes 3.17(b) by itself reads a statement for every block of every length k with 32,000,000 ≤ res k, while its left side is defined only when the trails of length k over the keys form a testable type: price(stroll_k(move(p, κ)), ·) contains edge(stroll_k(…), ·), an average over the seeds [k] × trails, and 1.6(a) defines edge for testable nonempty seeds. The bullet "Standing data" covers this ("averages are residue averages over testable nonempty internal types, unless said otherwise"), so the clause is not false; but everywhere else the roadmap writes the hypothesis out (2.9: "the trails of length n are assumed testable"; 3.17(a): "trails of length k testable"; 2.15(d); 3.18(c)–(d) for the decks), and in 3.18 it follows from the balanced ticket map on the testable U, whereas in 3.17(b) nothing gives it: at a scale G with v(G) at least log₂ of the horizon H, k = ⌈log₂ H⌉² is moderate, so [k] is small and res k ≥ 32,000,000, while the trails of length k have at least 8^k = 2^(3k) elements, more than every standard power of the horizon. The library states it: the section of Power.lean that holds block_discount assumes the trails of length k over the keys and the decks testable, and [k] small and nonempty. The smallest change is one phrase in 3.17(b), lines 969–970: "If κ expands on V at ω, 32,000,000 ≤ res k, and the decks and the trails of length k over the keys are testable, then …".

## N01 — The needs lines of 3.17 and 2.13 omit sections their statements use: 3.17 is stated with variance, edge and expansion (1.6) and with price (2.11(b)), both reached only through 3.16; 2.13 calls Path_n(J) small when (2|J|ₕ + 1)ⁿ is moderate (HyperfiniteLengthCategoriesPartII §1.2) and builds it by ★ (HyperfiniteLengthCategories §2.5), both reached only through the suppliers' own needs. No order changes; listing them would make the lines complete.

## Verified sound

Counts: 0 declarations of `Suggested.lean` and 5 of the two units read; 21 sections with 57 lettered clauses read; 21 Locator lines checked against the 30 library files they name (the statements of 23 files compared with the README hypothesis by hypothesis; Gossip, Marks, Unroll, Deck, Bits, Balance and Turn checked for the declarations named), and 9 Comparison lines against the manuscript at 8 printed pages; 56 Checks and 8 examples of the README and 8 Checks of the units recomputed; 85 supplier citations on needs lines opened (33 distinct sections of 6 roadmaps); the 18 sections of 4 roadmaps named for comparison only found under their ids, and MetricPoincareInequalities §§2.6(b) and 3.9(c)(iii) and FourierDeligneTransform §§0.1–0.2 read for the constants and identities the README attributes to them.

### Declarations

`Suggested.lean` declares nothing: a module docstring and an empty namespace. Its docstring names the three headlines (3.18(e), 4.21, 3.16(d)) and what each lacks, the universe of the HyperfiniteLengthCategories family. I searched the pinned Tau Ceti for internal types, hyperfinite or length categories and flags and found none (one file uses "hyperfinite" for a von Neumann algebra); the pinned Mathlib has `Hyperreal` in `Mathlib/Analysis/Real/Hyperreal.lean`, imported, and none of the carriers. So none of the three is statable and nothing stands in their place. No `set_option`, no `lemma`, no sorry'd data.

| declaration | context | type as read | README | result |
| --- | --- | --- | --- | --- |
| `dftEnd` (unit 1.3) | `{N} [NeZero N] {A} [AddCommGroup A]`, all in its own signature | `(ζ : AddMonoid.End A) (x : ZMod N → A) (z : ZMod N) : A`, the sum over t of `(ζ ^ (z * t).val) (x t)` | Σ_t ζ^(zt)(x(t)), exponent in ℤ/N | agrees; N = 1 gives the identity |
| `dftEnd_dftEnd` (unit 1.3) | as above, `hζ : aeval ζ (cyclotomic N ℤ) = 0` | ζ^N = 1; Σ_z ζ^((z·a).val) = 0 for a ≠ 0; both composites with ζ^(N−1) equal N • x; injective iff no N-torsion; bijective iff N bijective | (i), (ii) | true: N = 2, ζ = −1 on ℤ gives (x₀ + x₁, x₀ − x₁), square 2; on ℤ/2 the constant 1 has transform 0 |
| `opConv` (unit 2.5) | `[Field K]`, modules X, Z, `[Fintype ι]` in the signature | coordinate n is Σ_r Σ_i (f i)(x r) over r + δ i = n | the map C | agrees |
| `mul_finrank_map_le_finrank_map_opConv` | finite-dimensional X, Z; `1 ≤ T`, `T ≤ N`, `∀ i, T + δ i ≤ N` | T · finrank A(c)(U) ≤ finrank C(U^T), `c ^ δ i` with 0⁰ = 1 | (i) | true: f₀ = f₁ = 1 at delays 0, 1, T = 2, N = 3 gives rank 2 = 2·1 in characteristic ≠ 2 |
| `finrank_map_opConv_le_sum` | the same, `(N : K) ≠ 0`, `aeval v (cyclotomic N K) = 0`, f i ∘ u = v ∘ f i, U.map u ≤ U | finrank C(U^T) ≤ Σ_z finrank R(z)(U) | (ii) | true; with v³ = −1 only (N = 6, v = −1, taps 1, −1 at delays 0, 2, T = 4) the left side is 4 and every R(z) = 0, and the hypothesis excludes it since Φ₆(−1) = 3 |

The units carry fully qualified names and no `variable`, `open` or other command; the supplier's file opens `Polynomial` and has `variable {N : ℕ} [NeZero N]` inside its namespace only, and the units bind N themselves. `dftEnd` and `opConv` occur in no other roadmap's `Suggested.lean` and in neither pinned library.

### README targets, with the values computed

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 clock, (a)–(b) | g = 2; n ≼ q^10; e = L·g², n = L | S = q² so 1 ≺_q S fails; 2ⁿ ≤ (2^(q^10))^(2^k) ≤ H^(2^k); (L·g² + L + 3)·L ≤ 3t² | true; library Clock has the four fields 1 ≺ g, g ≤ L, N moderate, 2^(q^10) ≤ horizonN | none |
| 1.2(a) averaging along a balanced map | [3] → [2] with fibres 2, 1, f the indicator of 1 | 1/3 against 1/2 | Check true | none |
| 1.2(b) refresh | I = [3], J = Bit, the read and write of the Check, f the indicator of 2 | second law fails at i = 2; 1/3 against 0 | Check true | none |
| 1.2(c) budgets | [N]; [2^q]; [2^(q²)]; decks of length n ≼ q⁶ over slim | L·g³ ≤ L⁴ ≤ q; q ≼ q; q² ≤ 2^k·q fails; n·m ≼ q^10 | true | none |
| 1.3(a) beat | w(a) = (−1)^a; X = 0 | N/2 even, w(N/2) = id ≠ −id unless X = 0; on 0 every law holds | Checks true | none |
| 1.3(b) screen | A empty | all = none, ⊤ = ⊥, X = 0 | Check true | none |
| 1.3(c) reader | two good labels with equal coordinates, one in θ; P = 0 | differences 0 ≤ 1/P at every step, equal states to time n, contradiction; with P = 0 the state type is empty, so α is | Check true; the library's Reads has the same three clauses | none |
| 1.4 laser | D empty on X = Z = 0; D nonempty | freq = ★(0/0) = 0 ≥ p = 0, (reads) and (loss) vacuous, any h; first term dim X − dim W ≥ 0 and second ≥ 0, so h ≥ 0 | Check true | none |
| 1.5(c) solving | k = 0, m ≥ 1; m = 0 | X⁰ = 0, kernel 0; a choir row gives a play, so D ≠ ∅ and h ≥ 0; res(0)·h = 0 | Check true; agrees with Menu.Solves | none |
| 1.6 expansion | one vertex; identity net on Bit; invariant W of density w; I = [M] with 0 fixed | 0 = 0; variance D/2, edge 0; 2w(1 − w)·D; edge = Σ₀/(M(M − 1)) ≥ Σ₀/M², variance ≤ Σ₀/M² + 2(M − 1)D/M² | Checks true (D = dim V) | none |
| 1.7(b)–(c) echo, synchrony | I = {j}; num(i) = num(j), f_i = −f_j; phase(1, 0, 2), (0, 1, 2), (1, 1, 2) | dim echo(a, b)(U) = dim f_j(U); echo = 0; 2, 4, 6 | Checks true; agrees with the library's Synchrony and Sampling | none |
| 2.8 two inequalities | z ≤ x + y; const_0, const_(1/2), const_1 at a = 1 | a·z² ≤ (a·x² + a·z²)/2 + (a²z² + y²)/2 gives z² ≤ x² + a·z² + y²/a; D ≤ D/4 + D + D/4, and D ≤ D/2 false | true | none |
| 2.8(a) | a = 1/2; σ a permutation | variance(F) ≤ 2·variance(H) + 16·gap; 2 + 4 = 6 and 4 | true | none |
| 2.8(c)–(d) | Bit with the swap, F = (const_0, const_1) | gossip gives const_(1/2) twice; D/2 − D/2 = 0; d(const_0, const_1)² = D | equality; (d) attained | none |
| 2.9 walk, gossip law | identity seeds; n = 1; order of composition | both sides f(i); stroll_1 the identity net; walk at s + 1 is the step after walk at s (the library's follow uses trans) | (a) and (i)–(iv) rederived; agree with walk_step, drop, compare, range_drop, range_gap | none |
| 2.10(a) | f(i) = res(min(i, M))/res(M) at n = M; a = 0; a = 1/2 | steps 1/res M, f(M) − f(0) = 1; g_n = 1 and g_i = 0 for i < n; 1/8 = res(a³)·f(0) | Check true; decay at a = 0 consistent | none |
| 2.10(b) | a = 1/2; a = 1/48 with m ≼ L | a^(−m) = 2^m; (1/48)^(−m) ≤ 2^(6m) ≼_q 1 | true; the library's geometric has 0 < a < 1, 1 ≼ a, 1 ≼ 1 − a | none |
| 2.11(a) | f = id; t ≤ 0 | feed(F, f, 0)_t = f(F_t) ⊔ 0_t, with 0_t = ⊤ for t ≤ 0 and ⊥ after, as the supplier's §3.11(d) defines feed | true | none |
| 2.11(b) | swap and identity nets on Bit | D/2 − 100·D and D/2 | true; termwise u² − v² with v ≤ u + ε | none |
| 2.12 marks | m = 1; constant marks; splits of k ≤ 2m | cuts ⊤, U(1), ⊥; const_1; l runs over [max(k − m, 0), min(k, m)] as j runs over [M′ + 1] ⊇ [m + 1], and U(0) = ⊤ | true | none |
| 2.13 games | J = {j}; J empty; index of the rule | ⊥ against X(i₁) ⊔ X(i₂); empty sum gives ⊥; target(cons(j, b, p), i) uses r(len p, …), so game(s + 1, ·) uses r(s, ·) as (a) says | true | none |
| 2.14 traces, casts, runs | a = b = id; σ = M at n = L | constant sequence; start error res(1/σ)²·dim V ≺_d 1; sizes as in 1.1 | true; agree with Trace.run, Cast.run, DAG.run (J nonempty only in (c)) | none |
| 2.15(b) | mild g | var − edge/2 ≤ (1 − 1/(2·10⁶))·var + η/(2·10⁶) | true | none |
| 2.15(d) | S_i(X) = −d(X, Z_i); −d² | concave since d(mid, Z)² ≤ ((x + y)/2)²; −d² not Lipschitz at const_a for large moderate a | Check true; the hypotheses are those of the library's decouple | none |
| 3.16(a)–(c) | the computed tile (U a point, I = Bit, x(0, 1) = 1) | variance 3D/8, air 0, land D/4, swap D/2, turn D/2, sky 0; 4·(3D/8) = D/2 + D; D/2 ≤ 2D | Check true | none |
| 3.16(d) | constants; the tile above | 12·600 + 2 = 7,202; 720,200, 64, 4,800 ≤ 10⁶, 2·10⁶; 12·avg price = −597D and 3D/8 ≤ −597D + 1,500,000D | true; agrees with Zig.bound | none |
| 3.17(a) | lower bound 8·10⁶ in place of 32·10⁶ | V₀ ≤ 24R̄ + V₀/2 + 16Ē_s gives V₀ ≤ 48R̄ + 32Ē_s and price ≤ 48R̄ − 68Ē_s; with 8·10⁶ the term is 2V₀ | true; agrees with Wind.discount | none |
| 3.17(b) | v(G) ≥ log₂ of the horizon H, k = ⌈log₂ H⌉² | at least 2^(3k) trails, more than every standard power of the horizon | true under the standing convention | C01 |
| 3.18(a) | i = 0, 1, 2 | 1, u, u³ = u^(2² − 1) | true | none |
| 3.18(b)–(d) | ranks of the three gates; h = 0 | (h − i − 1)(k + 1) + s′ < (h − i)(k + 1) for s′ < k; rank n = h(k + 1) at (0, 0, w); W_0 a point, alarm(0) = 0 | true; agree with the library's link, decline, silent, expands; trails testable follows from the balanced ticket map on testable U | none |
| 3.18(e) | h₀ = 2^50, n = 3·2^50; n = 0; k = 2^25 | h = 2 and 3h₀ ≤ 7h₀; h = 0 and the one-point site; tickets 25 + (s + 3)·2^25 ≤ h₀/2^15 + h₀/2^23 | true; agrees with choose and Port.supply | none |
| 4.19(b)–(c) | N = 4 with J² = −1; N = 6, u = (−1)^a; a = N | 0, 0, 0; Σ u(2z) = 6; N copies of id | true; a = 2^e·o gives s·a = N/2 + N(o − 1)/2 | none |
| 4.20(a)–(c) | one tap; T = N with a delay 1; x < 0 | res(T)·dim f(U) ≤ res(N)·dim f(U); encode(N) = 0 collides; (res(M)²/res N)·x ≤ 0 | true; agree with bound_dim, leading, Clock.lost | none |
| 4.21 | a = b = 0, n = 1, m = 2, z = 1; general identity | 1 = 1; (a − 2nz)m + (b + z)m² + zn² − am − bm² = z(m − n)² | true; agrees with along and synchrony | none |
| unit 1.3(i)–(iv) | N = 1, 2, 4, 6; Λ = ℤ/7, p = 3, ψ(1) = 2 | empty; ℤ and ℤ/2 as above; 1 + i − 1 − i = 0; Φ₆(−1) = 3 and Σ(−1)^(2z) = 6; Φ₃(2) = 7 ≡ 0 | true | none |
| unit 2.5(i)–(v) | the five Checks | rank 2 = 2·1; A = s^p − s has A(λ) = 0, ρ = 1; cyclic rank 1 < 2; N = 6 above; at most one λ_k is −1 | true | none |

Conventions: shift(const_0, 1) has cut ⊤ exactly for t ≤ 1, so it is const_1; d(const_a, const_b)² = (res a − res b)²·dim V by the supplier's frame formula; an average of termwise comparisons is a comparison because the maximum of the errors is attained.

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes | transfer and the quotation ★ |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes (accepted design on the board) | yes | arithmetic of ℕˢ, ℤˢ, ℝˢ; ℝˢ a linearly ordered field |
| 1.1 | HyperfiniteLengthCategories 3.8 | yes (accepted design on the board) | yes | horizonN; testable = internally finite with cardinality ≤ Hⁿ |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted design on the board) | yes | the four relations and their laws, (a)–(b) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted design on the board) | yes | scales, moderate and tiny elements (d), testable as cardinality ≼_H 1 (e) |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted design on the board) | yes | R_G and res: 0 off the moderate elements, monotone, multiplicative, (b) |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes (accepted design on the board) | yes | transfer and the quotation ★ |
| 1.2 | HyperfiniteLengthCategories 3.6 | yes (accepted design on the board) | yes | internal maps and predicates, internal finiteness, [n], the internal cardinality |
| 1.2 | HyperfiniteLengthCategories 3.8 | yes (accepted design on the board) | yes | horizonN; testable = internally finite with cardinality ≤ Hⁿ |
| 1.2 | HyperfiniteLengthCategories 4.11 | yes (accepted design on the board) | yes | closure of legality under evaluation, cases on internal conditions, pairing |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 1.2 | LogVolumesOfLabelledMatricesAndTheirModels 1.1 | yes (open head) | yes | balanced maps and their closure, (a); read at the head of its open pull request |
| 1.3 | HyperfiniteLengthCategories 3.6 | yes (accepted design on the board) | yes | internal maps and predicates, internal finiteness, [n], the internal cardinality |
| 1.3 | HyperfiniteLengthCategories 4.9 | yes (accepted design on the board) | yes | spaces, plots, legal elements |
| 1.3 | HyperfiniteLengthCategories 4.10 | yes (accepted design on the board) | yes | legal maps on testable types are internal; internal predicates are legal |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes | subobjects, dim, and U ≤ V with dim V ≤ dim U gives U = V, (c) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | maps, images, kernels, rank–nullity on every subobject, (c) |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted design on the board) | yes | R_G and res: 0 off the moderate elements, monotone, multiplicative, (b) |
| 1.5 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted design on the board) | yes | small types and their testability, (d) |
| 1.5 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | maps, images, kernels, rank–nullity on every subobject, (c) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | hyperfinite products, eval, products of maps and of subobjects |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted design on the board) | yes | codiagonal, single, hyperfinite sums of maps and joins, (b)–(d) |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes (accepted design on the board) | yes | internal maps and predicates, internal finiteness, [n], the internal cardinality |
| 1.6 | HyperfiniteLengthCategories 3.8 | yes (accepted design on the board) | yes | horizonN; testable = internally finite with cardinality ≤ Hⁿ |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted design on the board) | yes | the four relations and their laws, (a)–(b) |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 1.6 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted design on the board) | yes | internal permutations, (f) |
| 1.6 | HyperfiniteLengthCategoriesPartIV 1.2 | yes (accepted design on the board) | yes | flags, cuts, within [a, b], const_a |
| 1.6 | HyperfiniteLengthCategoriesPartVI 3.10 | yes (accepted design on the board) | yes | d(X, Y) with d² = pair + pair − 2 pair, (b) |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 1.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted design on the board) | yes | internal permutations, (f) |
| 1.7 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted design on the board) | yes | codiagonal, single, hyperfinite sums of maps and joins, (b)–(d) |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 2.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted design on the board) | yes | internal permutations, (f) |
| 2.8 | HyperfiniteLengthCategoriesPartIV 1.4 | yes (accepted design on the board) | yes | span and its join criterion (a); cut criterion of X + Y, shift(X, a)_t = X_(t−a), scale (d) |
| 2.8 | HyperfiniteLengthCategoriesPartIV 3.8 | yes (accepted design on the board) | yes | frames and codes; X ≤ Y iff the codes compare at atoms of positive mass, (c) |
| 2.8 | HyperfiniteLengthCategoriesPartIV 3.9 | yes (accepted design on the board) | yes | the joint frame of two flags |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.12 | yes (accepted design on the board) | yes | d² as a sum over one frame and d² ≤ res(b)²·dim V, (d) |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.13 | yes (accepted design on the board) | yes | pseudometric and triangle inequality (a); mid and the CN inequality (b) |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes (accepted design on the board) | yes | closure of legality under evaluation, cases on internal conditions, pairing |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted design on the board) | yes | exact telescoping and exact ascent and descent over [n], (e) |
| 2.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted design on the board) | yes | internal permutations, (f) |
| 2.10 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted design on the board) | yes | the four relations and their laws, (a)–(b) |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted design on the board) | yes | R_G and res: 0 off the moderate elements, monotone, multiplicative, (b) |
| 2.10 | HyperfiniteLengthCategoriesPartII 3.8 | yes (accepted design on the board) | yes | legal R_G-valued families on nonempty testable types attain max and min, (e) |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted design on the board) | yes | exact telescoping and exact ascent and descent over [n], (e) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | maps, images, kernels, rank–nullity on every subobject, (c) |
| 2.11 | HyperfiniteLengthCategoriesPartIV 2.6 | yes (accepted design on the board) | yes | layer lifts, with the formula on [a, b], (a) |
| 2.11 | HyperfiniteLengthCategoriesPartIV 3.10 | yes (accepted design on the board) | yes | moment and pair as lifts, (c) |
| 2.11 | HyperfiniteLengthCategoriesPartIV 3.11 | yes (accepted design on the board) | yes | feed(X, f, Y)_t = f(X_t) ⊔ Y_t, (d) |
| 2.11 | HyperfiniteLengthCategoriesPartVI 3.10 | yes (accepted design on the board) | yes | d(X, Y) with d² = pair + pair − 2 pair, (b) |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 2.12 | HyperfiniteLengthCategoriesPartIV 1.2 | yes (accepted design on the board) | yes | flags, cuts, within [a, b], const_a |
| 2.12 | HyperfiniteLengthCategoriesPartIV 1.4 | yes (accepted design on the board) | yes | span and its join criterion (a); cut criterion of X + Y, shift(X, a)_t = X_(t−a), scale (d) |
| 2.13 | HyperfiniteLengthCategories 3.6 | yes (accepted design on the board) | yes | internal maps and predicates, internal finiteness, [n], the internal cardinality |
| 2.13 | HyperfiniteLengthCategories 4.11 | yes (accepted design on the board) | yes | closure of legality under evaluation, cases on internal conditions, pairing |
| 2.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 2.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | maps, images, kernels, rank–nullity on every subobject, (c) |
| 2.13 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | hyperfinite products, eval, products of maps and of subobjects |
| 2.13 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted design on the board) | yes | codiagonal, single, hyperfinite sums of maps and joins, (b)–(d) |
| 2.14 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted design on the board) | yes | exact telescoping and exact ascent and descent over [n], (e) |
| 2.14 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted design on the board) | yes | subobjects, dim, and U ≤ V with dim V ≤ dim U gives U = V, (c) |
| 2.14 | HyperfiniteLengthCategoriesPartIV 1.4 | yes (accepted design on the board) | yes | span and its join criterion (a); cut criterion of X + Y, shift(X, a)_t = X_(t−a), scale (d) |
| 2.15 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 2.15 | HyperfiniteLengthCategoriesPartII 4.13 | yes (accepted design on the board) | yes | exact telescoping and exact ascent and descent over [n], (e) |
| 3.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 4.19 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 4.19 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted design on the board) | yes | internal permutations, (f) |
| 4.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | maps, images, kernels, rank–nullity on every subobject, (c) |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | hyperfinite products, eval, products of maps and of subobjects |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted design on the board) | yes | codiagonal, single, hyperfinite sums of maps and joins, (b)–(d) |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted design on the board) | yes | dim Π_i A_i = Σ_i dim A_i, (c)–(d) |
| 4.19 | HyperfiniteLengthCategoriesPartIII 5.18 | yes (accepted design on the board) | yes | reindexing of sums (d); the sum of 2^b copies of f has the kernel of f when ker(id + id) = ⊥ (e) |
| 4.19 | HyperfiniteLengthCategoriesPartIII 5.19 | yes (accepted design on the board) | yes | peeling (b) and triangular rank (c) |
| 4.20 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted design on the board) | yes | R_G and res: 0 off the moderate elements, monotone, multiplicative, (b) |
| 4.20 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |
| 4.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted design on the board) | yes | maps, images, kernels, rank–nullity on every subobject, (c) |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted design on the board) | yes | hyperfinite products, eval, products of maps and of subobjects |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted design on the board) | yes | codiagonal, single, hyperfinite sums of maps and joins, (b)–(d) |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted design on the board) | yes | dim Π_i A_i = Σ_i dim A_i, (c)–(d) |
| 4.20 | HyperfiniteLengthCategoriesPartIII 5.19 | yes (accepted design on the board) | yes | peeling (b) and triangular rank (c) |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted design on the board) | yes | small types and [n] for moderate n (a); residue sums (b), reindexing (c), averages and their laws (d) |

SamplingAndDiscreteFourierAnalysis, MetricPoincareInequalities, ExpanderConstructions and ConvolutionLayersAdjointsAndSpectra stand on Comparison lines only; the sections named exist (the first, third and fourth on main, the second at its open head), and §§1.3 and 2.5 of the first are the two units of this package. The comparison of 3.17(a) is exact: MetricPoincareInequalities §3.9(c)(iii) has k ≥ 8K′ and Var(f) ≤ (4/k)Σ R_t + 16·E(S_k; f), which with R_t = 12·R(t, ·) is 48R̄ + 16·E against the 48R̄ + 32Ē_s reached here; its §2.6(b) has the factor 1 − 1/(2K), the ρ of 2.15 at K = 10⁶. Unit 2.5 cites 1.3 of its own roadmap, the other unit, which states the injectivity that its clause (ii) uses.

### The supplier units

Both go to a roadmap on main. Its Layer 1 ends at 1.2 and its Layer 2 at 2.4, so 1.3 and 2.5 are the next free ids, and no sentence of its README cites either number. Each unit is a `###` heading like the last unit of its layer, has a statement, a route, Checks and a needs line, no record line and no source line; each statement is derived in its route from the Mathlib declarations its needs line names, all found at the pin (`Polynomial.cyclotomic.dvd_X_pow_sub_one`, `Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd`, `IsPrimitiveRoot.isRoot_cyclotomic`, `IsPrimitiveRoot.geom_sum_eq_zero`, `ZMod.dft`, `ZMod.dft_dft`, `ZMod.stdAddChar`, `LinearMap.finrank_range_add_finrank_ker`, `Module.length_eq_add_of_exact`, `Polynomial.card_roots'`, `Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero`). Neither is shaped by this roadmap: 1.3 is for any abelian group and any N ≥ 1, 2.5 for any field, any delays and any λ. Neither is stated elsewhere: Mathlib has the transform for complex vector spaces and orthogonality for a primitive root in a domain, FourierDeligneTransform §0.2 the case of a nondegenerate character, which 1.3(iii) relates to itself.

### Sources and policy

- Mathlib contracts at the pin: `tendsto_pow_const_div_const_pow_of_one_lt` in `Mathlib/Analysis/SpecificLimits/Normed.lean`, `Fintype.equivOfCardEq` in `Mathlib/Data/Fintype/EquivFin.lean`, `one_add_mul_le_pow` (for −2 ≤ a) in `Mathlib/Algebra/Order/Ring/Pow.lean`, `ZMod.dft` and `ZMod.dft_dft` in `Mathlib/Analysis/Fourier/ZMod.lean`: all there, with the hypotheses the README gives.
- OAI26TSF: §11.1 and §11.1.1 on printed p. 294 (the constants a, A, K ≥ 10, R, C, B, e_j = exp(L^j) with L = log d, e_3.2 ≤ N ≤ e_3.3, multiplication by two invertible, |X| ≤ 10, seeds of at most H/L^10 fair bits for each length 0, …, H); Definitions 11.3 and 11.4 and (11.1) on p. 295; the rank hypothesis and Theorem 11.6 on p. 296; Definition 11.11 on p. 301, with ⌈1000K²WL⌉ fixed in the paragraph before it and the factor 1 − 1/(2K²), the Lipschitz constant 50 and the error d^(−W) after it; Theorem 12.9 on p. 338; §12.4.2 on p. 341 and its paragraph on one matrix for all occurrences of a bit on p. 346. Each Comparison line says what its page says.
- OAI26lib: every declaration named on the 21 Locator lines is in the file named (the descriptive entries, such as "the one-round inequalities", were not matched name by name); Port.supply, synchrony and sampling stand at the lines the manifest records.
- The Words bullet: ActivationOfProjectedProductsPartII, at its open head, defines the rig of a context and says it is not a rig of this roadmap; HyperfiniteLengthCategoriesPartVI §4.13(e) defines menus as internal finite sets of internal permutations.
- Policy: no `lemma`, no `set_option`, no pull-request number, no process narrative, no machine path, no algorithm; the change is the folder and the two units.

The dependency check:

```
depcheck: 140 roadmaps, 697 edges, 0 problem(s)
```

The section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LogVolumesOfLabelledMatricesAndTheirModels (#7653 at 384ed7d)
sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Ownership against open work: the objects of 1.1–4.21 were searched by object in the roadmaps on main and at the open heads given to this pass. SamplingFromExpandingNetsPartII, at its open head, cites sections 1.1–4.20 of this roadmap by the ids they carry here; MetricPoincareInequalities owns the finite-state forms and is compared; LogVolumesOfLabelledMatricesAndTheirModels §1.1 owns balanced maps and is cited. No second owner found.

Filed text: 23 sections compared (the notation paragraph, §§1–21 and the two additions to SamplingAndDiscreteFourierAnalysis, board issue 41558); departures: none. §18(d) is carried as corrected (by finding F01 of the second review of the design, recorded as a `corrected:` row in the package's report: the testable decks, which the library's expands assumes); the sections of SamplingAndDiscreteFourierAnalysis, ConvolutionLayersAdjointsAndSpectra, MetricPoincareInequalities and ExpanderConstructions that the filed §§6, 8, 9, 11, 15–20 name are carried, by roadmap and section, on Comparison lines, the filed text saying that each route is complete without them; the statuses (T1, definitions, proved in the collection's Lean development for 3.18(e), 4.21 and the sampling theorem) are as filed.

## Not verifiable

- That the library's proofs are complete: the 29 files were read as text and hold no `sorry` or `axiom`, but nothing was built, and the collection's own foundations that they import were not opened.
- The elaboration of the five declarations of the units: this pass runs no Lean. Names, binders and instance arguments were read against the pinned Mathlib.
- The sections of the five roadmaps of the HyperfiniteLengthCategories family were read in their accepted designs on the board, which are not yet on main or in an open pull request; their packages may restate a clause.
- The uses listed under "Downstream consumers" for ObstructionToMixingPartIII, the ExtractionOfGaussianFlags parts and VerticalFluxReductionPartII: these have no roadmap text yet.

## Source issues

- none

## For the human reviewers

- **Licence.** Both sources are in the repository openai/math; the manifest records Apache-2.0, and I did not open its licence file. 1.3–1.7 restate the fields of the structures of SAM/Rig.lean, Port.lean and Spec.lean in prose, as the filed text asks.
- **End goals.** The Summary (README lines 3–9) names statements on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups as end goals "stated given named inputs"; their only source is the unrefereed collection.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "36f27640ec3cf43abf1f06001056289932e38a52", "job": "RT-SamplingFromExpandingNets~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
