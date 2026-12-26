<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45750#issuecomment-8081867404 -->
Red team round 2 pass a (claude) of 36f2764

Verdict: accepted

**Source independence:** 18 passages compared with 2 sources (the Comparison lines of 1.1, 1.3, 1.4, 1.5, 1.6, 1.7, 2.9, 2.15 and 3.18 with OAI26TSF pp. 294–296, 300–301 and 346; 1.1, 1.3, 1.4, 1.5, 1.6, 1.7, 3.16, 3.17 and 3.18(e) with the files Clock, Rig, Port, Spec, Zig, Power and Supply of OAI26lib), none shared beyond formulas, lists of hypotheses and one paragraph title quoted as a locator; largest share OAI26lib, 21 of 34 locators; contents compared with OAI26lib (a folder of files with no table of contents; 21 sections against about 30 files, several files divided over two or three sections) and with OAI26TSF §11.1: independent, the order of the sections being the one their needs lines force.

**Research link:** Supply, synchrony and the tile inequality are tools of, or beside, the sampling theorem of OpenAI's 2026 preprint on Tate–Shafarevich groups (OAI26TSF Theorem 11.6, §12.4.2) and of its Lean library; the README compares them with metric Poincaré inequalities and zig-zag iterations (MetricPoincareInequalities, ExpanderConstructions). Rests on the README's Summary and Comparison lines and on OAI26TSF pp. 294–301 and 346.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for supply, synchrony and the tile inequality, carried by openai/math, lean/OAI/NumberTheory/EllipticRank/SAM (Port.supply, synchrony, Zig.bound; read at commit 25d68c0, unrefereed). Field: mathematics (expanding permutation nets, hyperfinite methods). The sources' author, OpenAI, is not the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. One small correction and one format note, none blocking. Round 2: each of
the eleven remarks of the two passes of round 1 was checked at this head (section "Earlier remarks at
this head"), the repairs introduced no error, and the whole pass was run again: every line of
`packages/SamplingFromExpandingNets/README.md`, of `Suggested.lean` and of the two supplier units was
read, every statement and Check recomputed, every cited supplier section opened, the manuscript
opened at every locator, and the formal library read at the definitions and headline theorems.

Source independence: 18 passages compared with 2 sources (the Comparison lines of 1.1, 1.3, 1.4, 1.5, 1.6, 1.7, 2.9, 2.15 and 3.18 with OAI26TSF pp. 294–296, 300–301 and 346; 1.1, 1.3, 1.4, 1.5, 1.6, 1.7, 3.16, 3.17 and 3.18(e) with the files Clock, Rig, Port, Spec, Zig, Power and Supply of OAI26lib), none shared beyond formulas, lists of hypotheses and one paragraph title quoted as a locator; largest share OAI26lib, 21 of 34 locators; contents compared with OAI26lib (a folder of files with no table of contents; 21 sections against about 30 files, several files divided over two or three sections) and with OAI26TSF §11.1: independent, the order of the sections being the one their needs lines force.

Research link: Supply, synchrony and the tile inequality are tools of, or beside, the sampling theorem of OpenAI's 2026 preprint on Tate–Shafarevich groups (OAI26TSF Theorem 11.6, §12.4.2) and of its Lean library; the README compares them with metric Poincaré inequalities and zig-zag iterations (MetricPoincareInequalities, ExpanderConstructions). Rests on the README's Summary and Comparison lines and on OAI26TSF pp. 294–301 and 346.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for supply, synchrony and the tile inequality, carried by openai/math, lean/OAI/NumberTheory/EllipticRank/SAM (Port.supply, synchrony, Zig.bound; read at commit 25d68c0, unrefereed). Field: mathematics (expanding permutation nets, hyperfinite methods). The sources' author, OpenAI, is not the pull request's author.

## Earlier remarks at this head

Round 1 had no finding; its small corrections and format notes are settled as follows.

| remark of round 1 | status | witness at this head |
| --- | --- | --- |
| pass a C01 (the Locator line of 1.2 placed the refresh law in SAM/Turn.lean) | repaired | line 212–213: "SAM/Balance.lean (Balanced and its closure lemmas, the averaging laws, the refresh law ravg_refresh), SAM/Turn.lean (the reorderings of iterated averages)" |
| pass a C02 and pass b C01 (2.8 uses shift without naming its section) | repaired | needs line of 2.8, line 510: "HyperfiniteLengthCategoriesPartIV 1.4"; the same in the Layer 2 Dependencies, line 871; that section's (d) has shift(X, a)_t = X_(t−a) |
| pass a C03 (the Check "One round" of 2.13 could not fail) | repaired | lines 731–736 add the instance with one letter, X(i₁) ≠ ⊥ and X(i₁) ⊓ X(i₂) = ⊥; recomputed from the definition: y_nil = y(snoc(nil, j, left)) = y(snoc(nil, j, right)) ∈ X(i₁) ⊓ X(i₂), so game(1, i) = ⊥, while a join gives X(i₁) ⊔ X(i₂) ≠ ⊥ |
| pass a N01 (a docstring line of 156 characters) | repaired | the longest line of `Suggested.lean` has 98 characters |
| pass a N02 (two meanings of "tiny" and "slim") | repaired | lines 100–103; HyperfiniteLengthCategoriesPartII §1.2(d) defines tiny elements and its §4.10(c) slim measures, as the new clause says (the repair's correction of the note's section number is right) |
| pass a N03 and pass b N04 (lines for the supplier's own Dependencies) | settled as not actionable in the package | the reason holds: a package carries each addition as the unit alone, and the lines of the supplier's lists are written when the unit is applied; the units' own needs lines are complete (2.5 names 1.3) |
| pass a N04 (two Checks use a later section) | repaired | line 295 "(below, used by this Check only)"; line 378 "(2.8(d), used by this Check only)" |
| pass b C02 (unit 1.3 and the transform of FourierDeligneTransform §0.2) | repaired | clause (iii) of the unit; checked against FourierDeligneTransform §0.1 (nondegenerate means ψ(1) − 1 a unit, and it proves Φ_p(ψ(1)) = 0) and §0.2 (inversion |W|·t(−w), and 𝔉_(ψ⁻¹) t = (𝔉_ψ t)∘[−1]); clause (i) names `IsPrimitiveRoot.geom_sum_eq_zero`, which at the pin asks `[IsDomain R]` and `1 < k`, as the clause says |
| pass b N01 (three places disagreed on what is compared in 4.19 and 4.20) | repaired | contracts, lines 1367–1369; Comparison of 4.20, lines 1182–1184; closing line of the Layer 4 Dependencies, lines 1241–1242 |
| pass b N02 (HyperfiniteLengthCategories §§4.11 and 4.12 listed and on no needs line) | repaired for §4.11 | needs lines of 1.2, 2.9 and 2.13 and the sentence of the Conventions, lines 77–79, which §4.11(a)–(c) bears out (evaluation of internal maps, cases on a condition that is a plot, pairing); §4.12 stays in the two lists as the filed notation has it |
| pass b N03 ("hyperfinite" in 1.7(a)) | repaired | line 395: "internally finite (hyperfinite) internal types I and D" |

No repair introduced an error: each changed passage was recomputed (the rows marked "repair" in the table under "Verified sound").

## C01 — The Summary and the list of consumers say that the second part uses synchrony, and it uses only the transform of a beat and the short convolutions

A reader who plans the two parts from this text would schedule the synchrony theorem 4.21 before
the sampling theorem, and would not learn from the Summary which roadmap synchrony is for. The
Summary (lines 8–9) says that SamplingFromExpandingNetsPartII proves the sampling theorem "from the
expanding nets, gossip and synchrony built here", and the first bullet of "Downstream consumers"
(line 1248) says that it uses "4.19–4.21". At its open head, SamplingFromExpandingNetsPartII names
4.19 and 4.20 on its needs lines and never 4.21; its list "From
TauCetiRoadmap.SamplingFromExpandingNets" ends at §4.20 (Time; lanes, responses, the Fourier bound
and the lost-lanes bound), and its section "Scope and ownership" says that synchrony (§4.21 here) is
not restated there. The formal library agrees: among the files of its folder SAM, only Spec.lean and
Sync.lean name Synchrony or synchrony, and Sampling.lean imports Spec, March and Start. The second
bullet of the same list already gives the consumer of 4.21 (ObstructionToMixingPartIII).

The smallest change: in the first bullet of "Downstream consumers" write "4.19 and 4.20" for
"4.19–4.21"; in the Summary write, for example, "proves from the expanding nets and gossip built
here, with the transform of a beat and the short convolutions of Layer 4", synchrony being named in
the Summary's own list of headline theorems just below. The sentence of the filed "Why it matters"
that calls synchrony a tool of the sampling theorem is motivation, not a filed statement; no
statement or status changes.

## N01 — 1.7 says that the sampling property is "stated in the second part" and gives no section, where the filed text names the section (now 4.19(b) of SamplingFromExpandingNetsPartII), and that roadmap says that this one names 4.19(b) in prose. If the tools read a consumer's section in prose without an edge, name it in the sentence after 1.7(c) or in the first bullet of "Downstream consumers".

## Verified sound

Counts: 0 declarations of `Suggested.lean` and 5 declarations of the two units read; 21 numbered
sections (1.1–4.21) with every clause read, and the 2 units read whole; 34 locators verified (21
Locator lines against the library, 13 citations of the manuscript against 7 pages); 56 Checks and 8
worked examples of the README and 8 Checks of the units recomputed; 85 citations of other roadmaps on
needs lines opened, and the sections named for comparison; 14 Mathlib declarations opened at the pin.

### Declarations

| declaration | section, variable and instance context | values computed | result |
| --- | --- | --- | --- |
| (none in `Suggested.lean`) | `module`; one import, `Mathlib.Analysis.Real.Hyperreal`, which exists at the pin; an empty `namespace TauCetiRoadmap.SamplingFromExpandingNets` | the docstring's three headlines against 3.18(e), 4.21 and 3.16(d): 2^h vertices and h/2^40 seed bits; a·num(i) + b·num(i)²; 12 and 4,000,000 | agree; the carriers (internal types, horizon, testable types, legal families, scales, length categories, flags) are in neither pinned library (searched Tau Ceti for hyperfinite, length category, testable: nothing) |
| `dftEnd` (unit 1.3) | own binders `{N} [NeZero N] {A} [AddCommGroup A]`, `ζ : AddMonoid.End A`; appended after the supplier's `end`, where no `variable` of the supplier is in scope and its `open` lines (Polynomial among them) still are: every binder (`X`, `T`) is bound locally and every library name is fully qualified | N = 1: one term ζ⁰(x) = x; N = 2, ζ = −1 on ℤ: (x₀ + x₁, x₀ − x₁) | real body; matches the unit |
| `dftEnd_dftEnd` (unit 1.3) | `hζ : aeval ζ (cyclotomic N ℤ) = 0` in the ring `AddMonoid.End A` | N = 2 on ℤ: ζ² = 1; Σ_z ζ^z = 0; the two composites are 2; injective (2 is injective on ℤ), not bijective (image m ≡ n mod 2); A = ℤ/2, ζ = 1: the constant 1 has transform (0, 0) and 2·1 = 0; N = 1: no nonzero a, ζ = 1, every clause reads x = 1·x | true in the instances; `(z * a).val` and z.val·a.val give the same power since ζ^N = 1 |
| `opConv` (unit 2.5) | own binders; real body by `LinearMap.pi` | f₀ = f₁ = 1, δ = (0, 1), T = 2, N = 3: (x₀, x₀ + x₁, x₁); ι empty: 0 | matches the unit |
| `mul_finrank_map_le_finrank_map_opConv` | `[FiniteDimensional K X] [FiniteDimensional K Z]`, `hT`, `hTN`, `hδ : ∀ i, T + δ i ≤ N` | the instance above at c = 1, characteristic ≠ 2: 2·1 ≤ 2; characteristic 2: A(1) = 0, 0 ≤ 2; c = 0: A(0) = f₀, 2 ≤ 2; ι empty: 0 ≤ 0; route: W_m ⊇ W_(m+1), the coefficient of (s − λ)^m maps W_m onto A(λ)(U), T steps | true |
| `finrank_map_opConv_le_sum` | `hN : (N : K) ≠ 0`, `hv`, `hfu`, `hU` | N = 1: v = 1, δ = 0, both sides dim (Σf_i)(U); N = 6, v = u = −1, f = (1, −1), δ = (0, 2), T = 4: Φ₆(−1) = 3 ≠ 0, so the instance 4 ≤ 0 is excluded by `hv`; N = 2 in characteristic 2, v = u = 1, f = (1, 1), δ = (0, 1), T = 1: C(x) = (x, x) of rank 1 and R(z) = 0, excluded by `hN` | true; both hypotheses are needed |

No Lean was run in this pass (it has no Lean command). The types were read against the pinned
Mathlib: `Polynomial.cyclotomic`, `Polynomial.aeval`, `LinearMap.pi`, `LinearMap.proj`,
`Submodule.pi`, `Module.finrank`, `AddMonoid.End` exist there; the repair of round 1 reports that
`Suggested.lean` elaborates and that the units did not change.

### README targets, with the values computed

D is dim V; "=" means that both sides were computed and agree.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) | g = 2; g infinite | g = 2: S = 2^(2L) = q², so S ≼_q 1; g infinite: N > Mⁿ and N ≤ v(G)^k give v(G) > M^(n/k) | true with 1 ≺ g; Check true | none |
| 1.1(b) | n ≤ 2^k·q^10 | 2ⁿ ≤ (2^(q^10))^(2^k) ≤ horizonN^(2^k) | true | none |
| 1.1 Check, junk value of res | q not moderate | res q = 0 and the base of ≺_0 is 2 | true | none |
| 1.2(a) | [3] → [2] with fibres 2 and 1, f the indicator of 1 | 1/3 against 1/2 | Check true | none |
| 1.2(b) | the Check's read and write on [3] and Bit | first law at all six pairs; second fails only at i = 2 (value 1); left side 1/3, right side 0 | true, second law needed | none |
| 1.2(c) | [N]; [2^q]; [2^(q²)]; \|I\|ₕ ≤ q^k | L·g³ ≤ L⁴ ≤ 2^L; q bits; q² ≼ q fails; n ≤ kL ≼ q | true | none |
| 1.3 Checks | w(a) = (−1)^a; X = 0; A empty; two good labels with equal coordinates | N/2 = 2^(L·g³−1) is even, w(N/2) = id; 0 = id = −id; ⊤ = σ(all) = σ(none) = ⊥; difference 0 ≤ 1/P at every step, one state at time n | true | none |
| 1.4 Checks | D nonempty; D empty on X = Z = 0 | both terms of the loss ≥ 0; coverage 0 ≤ ★(0/0) = 0, dim X = 0 ≤ res 1, reads and loss over the empty D, so (1, 0, −1) is a laser | true | none |
| 1.5 Check | k = 0 with m = 0 and with m ≥ 1 | X⁰ = 0, kernel of dimension 0; res(0)·h = 0; for m ≥ 1 a seed gives a choir, a play and an element of D, so h ≥ 0 | true | none |
| 1.6 Checks | one vertex; identity net on Bit; invariant W; [M] with seeds [M − 1] | 0 = 0; D/2 against 0; 2w(1 − w)D against 0; edge = Σ₀/(M(M − 1)) ≥ Σ₀/M², variance ≤ Σ₀/M² + 2(M − 1)D/M² ≤ Σ₀/M² + 2D/M | true; the last net expands when D ≼_d 1 | none |
| 1.7 Checks | I a point; num(i) = num(j), f_i = −f_j; the phase | equality; every echo is 0; 2, 4, 6 | true | none |
| Layer 1 examples | deck of length q over [N]; swap net on Bit | L·g³·q ≤ L⁴·q ≼ q²; edge = d², variance = d²/2 | true | none |
| 2.8, the two inequalities | x = d(Y, Z), y = d(X, Y), z ≤ x + y; const_0, const_(1/2), const_1 at a = 1 | a·z²/2 ≤ a·x²/2 + a²z²/2 + y²/2, so z² ≤ x² + a·z² + y²/a; D ≤ D/4 + D + D/4, and D ≤ D/2 without the middle term | true; Check true | none |
| 2.8(a) | constants | 2a⁻¹·(2 gap) = 4a⁻¹ gap; 2 + 4 = 6 and 4 | true | none |
| 2.8(b), (c) | Bit with the swap, F = (const_0, const_1) | variance D/2, gap(F, F∘g) = D, variance after one round 0 = D/2 − D/2 | true, with equality | none |
| 2.8(d) (repair: needs line) | const_0, const_1, a = 1 | shift(Y, 1)_t = Y_(t−1) = ⊤ for t ≤ 1; d² = D = res(1)²·D | true, attained | none |
| 2.9(a) | walk(s + 1) = p(j_s) or id, after walk(s) | refresh of entry s, bit averaged: (f(w) + f(p(j)(w)))/2 | true | none |
| 2.9(b)(i)–(iv) | φ(r) of the route; identity seeds; n = 1 | φ(r + 1) ≤ φ(r) by the law, convexity and (a) at s = k − r − 1 < n; φ(k) and φ(0) are the two sides of (ii); 0 ≤ 0; stroll_1 has the one seed (0, x), the identity | true | none |
| 2.10(a) | f(i) = res(min(i, M))/res M at n = M; a = 1/2, n = 3; a = 0 | steps 1/res M ≺_d 1 and f(M) − f(0) = 1; 1/8 = 1/8; g_n = 1, g_i = 0 for i < n | true with n ≼_q 1 | none |
| 2.10(b) | a = 1/2; a = 1/48; a = 1 − 1/2,000,000 | 2^m both ways; 48^(−h) ≥ q^(−6·2^c) for h ≤ 2^c·L; (1/a)^(2^j) ≥ 1 + 2^j·2^(−j) = 2 | true | none |
| 2.11(a), (b) | f = id; swap and identity nets on Bit | feed(F, id, 0)_t = F_t ⊔ 0_t = F_t; D/2 − 100D and D/2; \|u² − v²\| ≤ ε(2u + ε) with u² ≤ D ≼_ω 1 | true | none |
| 2.12(a), (b) | m = 1; U ≡ ⊤; k < m and k > 2m | cuts ⊤, W, ⊥; const_1; X_t = U(⌈tm⌉); l runs over max(k − m, 0), …, min(k, m), and the join over l + (k − l) = ⌈2tm⌉ is the cut of mid(X, Y) | true | none |
| 2.13(a), (b) (repair: Check) | J one letter with X(i₁) ⊓ X(i₂) = ⊥; J empty; the count of paths | game(1, i) = ⊥ against X(i₁) ⊔ X(i₂) ≠ ⊥ for a join; ⊥ with X = ⊤; Σ_(k≤n) aᵏ ≤ (a + 1)ⁿ for a = 2\|J\|ₕ | true | none |
| 2.14(a)–(c) | n = L (σ = M); n ≼ t (σ = S); a = b = id; (b) at write(x, s, j) | (L·g² + L + 3)·L ≤ 3L²g²; (t + n + 3)·n ≼ t²; l(k) and k − l(k) are monotone in k and 0 at k = 0; cap(write(x, s, j), s + 1) has cap at s equal to cap(x, s) | true | none |
| 2.15(b) | mild g | variance − edge/2 ≤ (1 − 1/(2·10⁶))·variance + η/(2·10⁶) | true | none |
| 2.15(d) | S_i = −d(·, Z_i); route | (x² + y²)/2 − (x − y)²/4 = ((x + y)/2)²; r² ≤ avg variance ≤ₐ res(ρ^t)·D ≺_d 1 and ℓ·r ≺_d 1 | true | none |
| 3.16(a)–(c) | route; U a point, I = Bit, x = (0, 1; 0, 0) | 2·(2 land + 2(2 land + 16 swap)) + 2 air = 12 land + 64 swap + 2 air; variance 3D/8, air 0, land D/4, swap D/2, turn D/2, sky 0; (a) 3D/8 ≤ 35D; (b) 3D/2 = 3D/2; (c) D/2 ≤ 2D | true | none |
| 3.16(d) | constants; the same tile | 12·600 + 2 = 7,202; ×100 = 720,200 ≤ 10⁶; 4,800 ≤ 2·10⁶; 64 ≤ 10⁶; 3D/8 ≤ −597D + 1,500,000D | true | none |
| 3.17(a) | route; lower bound 8·10⁶ | V₀ ≤ₐ 24R̄ + V₀/2 + 16Ē_s, so V₀ − 100Ē_s ≤ₐ 48R̄ − 68Ē_s; with 8·10⁶ only 8·10⁶·Ē ≤ 2V₀ | true; negative control true | none |
| 3.18(a), (b) | i = 0, 1, 2; ranks | 1, \|U\|ₕ, \|U\|ₕ³; (h − i − 1)(k + 1) + s′ < (h − i)(k + 1) for s′ < k; the state (i, 0, w) is written at entry (h − i − 1)(k + 1) + k | true | none |
| 3.18(c), (d) | f(r) = alarm(h − r); h = 0 | res((1/48)^h)·alarm(h) ≤ₐ alarm(0) = 0 − 100·0 and 1 ≼_d res((1/48)^h); alarm(0) = 0 | true; the testable decks of (d) are an instance argument of the library's `expands` | none |
| 3.18(e) | h₀ = 2^50, n = 3·2^50; n = 0 | h = 2, 3h₀ ≤ 7h₀; h = 0; tickets 25 + (s + 3)·2^25 ≤ h₀/2^15 + h₀/2^23 ≤ h₀; agrees with `Zig.choose` and `Port.supply` (OAI26lib lines 60–131) | true | none |
| 4.19(a)–(c) | N = 4 with J² = −1; N = 6 with (−1)^a; a = N | 0, 0, 0; 6·id, and 2·(3·id) = 0 forces 3·id = 0; N·id with kernel ⊥; s·a = N/2 + N·(o − 1)/2 | true; controls true | none |
| 4.20(a)–(c) (repair: Comparison) | one tap; T = N with a delay 1; x < 0; N = T = 2, X = Z = ℂ, f = (a, b) at delays (0, 1), cyclic | res(T)·dim f(U) ≤ res(N)·dim f(U); encode(N) = 0; x − y ≤ (res(M)²/res N)·x; R(0) = a + b, R(1) = a − b, the eigenvalues of the circulant matrix | true | none |
| 4.21 | a = b = 0, n = 1, m = 2, z = 1; general | −4 + 4 + 1 = 1 = (2 − 1)²; (a − 2nz)m + (b + z)m² + zn² = am + bm² + z(m − n)² | true | none |
| unit 1.3(i)–(iv) (repair: (i), (iii)) | N = 6, a = 2; Γ = ℤ/2 × ℤ/2; p = 3, Λ = ℤ/7, ψ(1) = 2; Λ = ℤ/3, ζ = 1 | k = 2, d = 3, Ψ = 1 + X² + X⁴ = Φ₃Φ₆; fibres of size 2 and 2(1 + ζ) = 0; Φ₃(2) = 7 = 0, 1 + 2 + 4 = 0; Φ₃(1) = 3 = 0 and ψ(1) − 1 = 0 not a unit | true | none |
| unit 2.5(i)–(v) | the five Checks; (iii) over a ring | ranks 2 = 2·1; ρ = 1 with every A(λ) = 0; cyclic rank 1 < 2; dim C = 4 with every R(z) = 0 and Φ₆(v) = 3; Σ_k ≥ 2; the change to powers of s − λ is unitriangular with entries in the ring | true | none |
| Conventions (repair: closure of legality; words) | HyperfiniteLengthCategories §4.11(a)–(c); Bit and 1/q | evaluation, cases on a plot condition, pairing are its three rules; Bit has 1 bit (a tiny type), 1/q ≺_(v(G)) 1 (a tiny element) | true | none |

### Supplier citations

Every item of a needs line that cites another roadmap. The five roadmaps of the hyperfinite family
are accepted designs on the board, earlier in the merge order, and were opened there;
LogVolumesOfLabelledMatricesAndTheirModels was opened at the head of its open pull request.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer, and the quotation ★ in (e) |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes, accepted design on the board | yes | the arithmetic of ℕˢ, ℤˢ, ℝˢ by ★, powers, casts |
| 1.1 | HyperfiniteLengthCategories 3.8 | yes, accepted design on the board | yes | (a) horizonN; (b) testable: internally finite with cardinality ≤ Hⁿ; (c) closure under ×ᵢ |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations with base s_g; (b) their laws |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (d) moderate and tiny elements; (e) testable iff the internal cardinality is ≼_H 1 |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) R_G; (b) res, 0 off the moderate elements |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer, and the quotation ★ in (e) |
| 1.2 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps and products, internal predicates, internal finiteness, [n], the internal cardinality |
| 1.2 | HyperfiniteLengthCategories 3.8 | yes, accepted design on the board | yes | (a) horizonN; (b) testable: internally finite with cardinality ≤ Hⁿ; (c) closure under ×ᵢ |
| 1.2 | HyperfiniteLengthCategories 4.11 | yes, accepted design on the board | yes | (a) evaluation of internal maps, (b) cases on a condition that is a plot, (c) pairing |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 1.2 | LogVolumesOfLabelledMatricesAndTheirModels §1.1 | yes, head of its open pull request | yes | the definition by a bijection onto β × γ with first coordinate f; (a) bijections, projections, composites, products |
| 1.3 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps and products, internal predicates, internal finiteness, [n], the internal cardinality |
| 1.3 | HyperfiniteLengthCategories 4.9 | yes, accepted design on the board | yes | spaces, plots, laws, legal elements |
| 1.3 | HyperfiniteLengthCategories 4.10 | yes, accepted design on the board | yes | (b) plots over probes are the internal families; (c) legal maps on testable types are internal |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | subobjects, dim; U ≤ V with dim V ≤ dim U gives U = V |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps, images, kernels; dim(U ⊓ ker f) + dim f(U) = dim U |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) R_G; (b) res, 0 off the moderate elements |
| 1.5 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | (d) small types |
| 1.5 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps, images, kernels; dim(U ⊓ ker f) + dim f(U) = dim U |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | Πₕ with eval and single |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | copi, sums of maps, joins |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps and products, internal predicates, internal finiteness, [n], the internal cardinality |
| 1.6 | HyperfiniteLengthCategories 3.8 | yes, accepted design on the board | yes | (a) horizonN; (b) testable: internally finite with cardinality ≤ Hⁿ; (c) closure under ×ᵢ |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations with base s_g; (b) their laws |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 1.6 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | internal permutations HPerm, a group |
| 1.6 | HyperfiniteLengthCategoriesPartIV 1.2 | yes, accepted design on the board | yes | flags, cuts, within [a, b], const_a |
| 1.6 | HyperfiniteLengthCategoriesPartVI 3.10 | yes, accepted design on the board | yes | (b) d of two flags and d² = pair(X, X) + pair(Y, Y) − 2pair(X, Y) |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 1.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | internal permutations HPerm, a group |
| 1.7 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | copi, sums of maps, joins |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 2.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | internal permutations HPerm, a group |
| 2.8 | HyperfiniteLengthCategoriesPartIV 1.4 | yes, accepted design on the board | yes | (a) span over a nonempty small type with ⋁u = ⊤ and its join criterion; (d) the cut criterion of X + Y, shift(X, a)_t = X_(t−a), scale |
| 2.8 | HyperfiniteLengthCategoriesPartIV 3.8 | yes, accepted design on the board | yes | (c) codes; X ≤ Y iff the codes compare at atoms of positive mass |
| 2.8 | HyperfiniteLengthCategoriesPartIV 3.9 | yes, accepted design on the board | yes | a common frame of two flags |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.12 | yes, accepted design on the board | yes | (d) the frame formula for d² and d² ≤ res(b)²·dim V |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, accepted design on the board | yes | (a) pseudometric, triangle inequality; (b) mid and the CN inequality |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes, accepted design on the board | yes | (a) evaluation of internal maps, (b) cases on a condition that is a plot, (c) pairing |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) exact telescoping, ascent and descent over [n] |
| 2.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | internal permutations HPerm, a group |
| 2.10 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations with base s_g; (b) their laws |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) R_G; (b) res, 0 off the moderate elements |
| 2.10 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (e) a legal family on a nonempty testable type attains its maximum |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) exact telescoping, ascent and descent over [n] |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps, images, kernels; dim(U ⊓ ker f) + dim f(U) = dim U |
| 2.11 | HyperfiniteLengthCategoriesPartIV 2.6 | yes, accepted design on the board | yes | lift as the integral of h(X_t) − h(0_t) |
| 2.11 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, accepted design on the board | yes | (c) moment and pair as lifts |
| 2.11 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, accepted design on the board | yes | (d) feed(X, f, Y)_t = f(X_t) ⊔ Y_t |
| 2.11 | HyperfiniteLengthCategoriesPartVI 3.10 | yes, accepted design on the board | yes | (b) d of two flags and d² = pair(X, X) + pair(Y, Y) − 2pair(X, Y) |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 2.12 | HyperfiniteLengthCategoriesPartIV 1.2 | yes, accepted design on the board | yes | flags, cuts, within [a, b], const_a |
| 2.12 | HyperfiniteLengthCategoriesPartIV 1.4 | yes, accepted design on the board | yes | (a) span over a nonempty small type with ⋁u = ⊤ and its join criterion; (d) the cut criterion of X + Y, shift(X, a)_t = X_(t−a), scale |
| 2.13 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps and products, internal predicates, internal finiteness, [n], the internal cardinality |
| 2.13 | HyperfiniteLengthCategories 4.11 | yes, accepted design on the board | yes | (a) evaluation of internal maps, (b) cases on a condition that is a plot, (c) pairing |
| 2.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 2.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps, images, kernels; dim(U ⊓ ker f) + dim f(U) = dim U |
| 2.13 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | Πₕ with eval and single |
| 2.13 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | copi, sums of maps, joins |
| 2.14 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) exact telescoping, ascent and descent over [n] |
| 2.14 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | subobjects, dim; U ≤ V with dim V ≤ dim U gives U = V |
| 2.14 | HyperfiniteLengthCategoriesPartIV 1.4 | yes, accepted design on the board | yes | (a) span over a nonempty small type with ⋁u = ⊤ and its join criterion; (d) the cut criterion of X + Y, shift(X, a)_t = X_(t−a), scale |
| 2.15 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 2.15 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) exact telescoping, ascent and descent over [n] |
| 3.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 4.19 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 4.19 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | internal permutations HPerm, a group |
| 4.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps, images, kernels; dim(U ⊓ ker f) + dim f(U) = dim U |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | Πₕ with eval and single |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | copi, sums of maps, joins |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | (c) dim ΠU = Σ dim U_i; (d) dim ΠA = Σ dim A_i |
| 4.19 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, accepted design on the board | yes | (d) sums along internal bijections; (e) 2^b copies of f have the kernel of f when ker(id + id) = ⊥ and [2^b] is small |
| 4.19 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, accepted design on the board | yes | (b) peeling with a score; (c) triangular rank |
| 4.20 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) R_G; (b) res, 0 off the moderate elements |
| 4.20 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |
| 4.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | maps, images, kernels; dim(U ⊓ ker f) + dim f(U) = dim U |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | Πₕ with eval and single |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | copi, sums of maps, joins |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | (c) dim ΠU = Σ dim U_i; (d) dim ΠA = Σ dim A_i |
| 4.20 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, accepted design on the board | yes | (b) peeling with a score; (c) triangular rank |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types, [n] for moderate n; (b) residue sums; (c) reindexing; (d) averages |

Compared only, each opened and found to state what the Comparison line says:
MetricPoincareInequalities §§1.1, 1.3, 2.4–2.7, 3.8, 3.9, 4.11 and 4.12 at its open head;
ExpanderConstructions §§2.2, 3.1, 3.2 and 4.1, ConvolutionLayersAdjointsAndSpectra §2.1 and
SamplingAndDiscreteFourierAnalysis (Conventions, §§1.1, 1.2 and 2.1) on main;
FourierDeligneTransform §§0.1 and 0.2 on main, which the unit 1.3 names in its clause (iii). The
other roadmaps named under "Words with other meanings" hold the notions as described:
HyperfiniteLengthCategoriesPartVI §4.13(e) (menus, internal finite sets of internal permutations of
packets), ActivationOfProjectedProductsPartII (a rig), SamplingAndDiscreteFourierAnalysis Layer 6
(its 6.3, the Whittaker–Shannon theorem).

### The supplier units

SamplingAndDiscreteFourierAnalysis is on main; its Layer 1 ends at 1.2 and its Layer 2 at 2.4, each
before its `### Examples`, so the units take the ids 1.3 and 2.5, which its README cites nowhere
after a bare section sign; `additions.json` names the two layer headings as the supplier writes
them. Each unit has the form of the last unit of its layer (a `###` heading, "Prove", "Route:",
`**Checks.**`, a `*Needs:*` line), carries no record line, no gap and no source line, and derives its
statement in its route from Mathlib declarations and, for 2.5, from 1.3(ii). Every Mathlib name on
the two needs lines and in the routes exists at the pin (`Polynomial.cyclotomic.dvd_X_pow_sub_one`,
`Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd`,
`IsPrimitiveRoot.geom_sum_eq_zero`, `LinearMap.finrank_range_add_finrank_ker`,
`Module.length_eq_add_of_exact`, `Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero`,
`ZMod.dft`, `ZMod.dft_dft`). Neither statement is in the supplier, in another roadmap on main or at
an open head, in Mathlib or in Tau Ceti (searched by object and by the names `dftEnd` and `opConv`);
the nearest are FourierDeligneTransform §0.2, a special case with a stronger hypothesis that the
unit now relates itself to, and ConvolutionLayersAdjointsAndSpectra §2.1, compared in 2.5(v). The
overlap list names no other open pull request or package that adds these ids. The units are stated
at the supplier's generality (any abelian group with an endomorphism killed by Φ_N; any field, and
modules of finite length), not at this roadmap's special case (N a power of 2, a length category).

### Sources

- OAI26TSF: §11.1.1 with its constants, item (1), the invertibility of 2 and \|X\| ≤ 10 on p. 294
  (OAI26TSF lines 14655–14675); Definitions 11.3 and 11.4 and (11.1) on p. 295 (lines 14678, 14693,
  14707); the rank hypothesis and Theorem 11.6 on p. 296 (lines 14724–14736); the number of rounds on
  p. 300 (line 14976) and Definition 11.11 with the factor 1 − 1/(2K²), the Lipschitz constant 50
  and the error d^(−W) on p. 301 (lines 14988–15008); Theorem 12.9 on p. 338 (line 16847); §12.4.2
  on p. 341 (line 16979) and its paragraph on p. 346 (line 17222). Each Comparison line says what
  the text says there; printed page numbers were read from the running heads.
- OAI26lib: read in full against the README: Clock and Fast (1.1); Beat, Locks, Stable, Screen,
  Reads, Rig, bare, freq, Laser, Play, Choir, Stage, eval, run, Menu, Menu.Solves (1.3–1.5); Net,
  variance, edge, Expands, Port (1.6); Sampling, phaseShift, echo, Synchrony (1.7); Tile, Key, move,
  air, land, swap, turn, sky, split, bound (3.16); Wind.discount, Seat, Block, block_discount (3.17);
  Site, Supply, Zig.choose, Port.supply (3.18(e)). Every clause, constant and direction of an
  inequality agrees. The statuses as filed bear out: Port.supply (OAI26lib line 90) is a theorem with
  a proof; `sampling` and `synchrony` stand in Sampling.lean and Sync.lean. The other files named on
  Locator lines were read for the declarations named, which exist.
- Policy: no `lemma`, no `set_option`, no pull-request number, no process narrative, no machine
  path, no gap, no algorithm; every section has a needs line, a Status and a Locator; the pull
  request changes the package folder only (README, `Suggested.lean`, `additions.json`, the four
  files of the two units, `metadata.toml` and two reports).

### Headline theorems and padding

The headline theorems are Supply (3.18(e)), Synchrony (4.21) and the tile inequality (3.16(d)). None
is statable at the pins, and the module docstring names each with the carriers it lacks; nothing
stands in for them, and the file declares nothing, so nothing is padding. The two classical
statements that are statable are stated where they are owned, as the units of
SamplingAndDiscreteFourierAnalysis.

### Dependency and section checks

```
depcheck: 140 roadmaps, 697 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LogVolumesOfLabelledMatricesAndTheirModels (#7653 at 384ed7d)
sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No needs line or Dependencies paragraph lists another roadmap's sections after a singular or bare
opener: each supplier id on a needs line stands after its roadmap's full name, and the comparison
lines write `§§` before their lists. Ownership against the open pull requests was checked with the
search over their heads and over main: no other roadmap states a clock, a beat, a rig, a laser, a
net with its expansion, a port, the tile move or the synchrony property; the overlap list names
SamplingFromExpandingNetsPartII and MetricPoincareInequalities as the closest, the first a consumer
and the second compared section by section.

Filed text: 21 sections compared, with the notation paragraph and the two additions to SamplingAndDiscreteFourierAnalysis (board issue 41558); departures: none. §18(d) is carried as corrected by finding F01 of the second review of the design (the testable decks, an instance argument of the library's `expands`), as the earlier reports' rows `corrected` say; §2(a) is carried as the citation of LogVolumesOfLabelledMatricesAndTheirModels §1.1, the same definition; the filed route of §7(a) through the second part is carried by that roadmap's name (N01); the citations of MetricPoincareInequalities stand on Comparison lines, as the filed text says that no section of it is applied.

## Not verifiable

- That the library's proofs are complete: its files were read as text and nothing was built; they
  import the collection's own foundations outside the folder SAM, which this pass did not open.
- The elaboration of `Suggested.lean` and of the five declarations of the units: this pass runs no
  Lean; the types were read against the pinned Mathlib and the supplier's file.
- The uses listed under "Downstream consumers" for ObstructionToMixingPartIII, the parts of
  ExtractionOfGaussianFlags and VerticalFluxReductionPartII: these are packages on the board with
  no accepted roadmap text; only the bullet on SamplingFromExpandingNetsPartII could be compared
  with a text (C01).
- The supplier sections of the hyperfinite family were read in their accepted designs; their
  packages may still renumber a clause.

## Source issues

- none

## For the human reviewers

- Licence: both sources are in the repository openai/math, which the filed text describes as Apache-2.0 with the copyright placeholder unfilled; the library files read carry no copyright line. The README restates their definitions in prose and names files and declarations.
- Licence: 1.3–1.7 follow the fields of the library's structures in SAM/Rig.lean, Port.lean and Spec.lean one for one, as the filed text asks; whether that restatement needs an attribution notice is a human's reading.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "36f27640ec3cf43abf1f06001056289932e38a52", "job": "RT-SamplingFromExpandingNets~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
