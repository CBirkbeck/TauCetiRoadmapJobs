<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45750#issuecomment-8080280061 -->
Red team round 1 pass b (claude) of 08eb0ae

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (the Comparison lines of 1.1, 1.3, 1.4, 1.5, 1.6, 1.7 and 2.15 with OAI26TSF pp. 294–301 and 346; 1.3–1.7 and the route of 3.18(e) with SAM/Rig.lean, Port.lean, Spec.lean, Supply.lean; the route of unit 2.5(i) with OAI26TSF lines 17252–17259), none shared beyond formulas, hypothesis lists and one paragraph title of nine words quoted as a locator; largest share OAI26lib, 21 of 30 section-level locators; contents compared with OAI26lib (a folder of files, no table of contents): 21 sections against 30 files, many to many (Rig.lean serves 1.3–1.5, Marks.lean 2.8 and 2.12, Price.lean 2.8 and 2.11, Fourier.lean 4.19 and 4.20), the order forced by the needs lines: independent.

**Research link:** Supply and synchrony are tools of the sampling theorem (OpenAI 2026, OAI26TSF Theorem 11.6), which the collection's formal proofs of its statements on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups use; the averaging arguments are those of metric Poincaré inequalities (MetricPoincareInequalities). Rests on the README's Summary and on OAI26TSF §11.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the three headlines are declarations of the OpenAI collection (SAM/Supply.lean, Sync.lean, Zig.lean, opened at commit 25d68c0; unrefereed). Field: mathematics (expanding permutation families, nonstandard analysis). The sources' author, OpenAI, is not the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding; two small corrections and four format notes, none blocking. Every statement, Check and worked example of 1.1–4.21 and of the two units added to SamplingAndDiscreteFourierAnalysis was recomputed (table under "Verified sound"); every cross-roadmap citation was opened; every Locator line was checked against the files of the formal library, which I read at the cited commit, and every page of the manuscript against its text.

## C01 — The needs line of 2.8 does not list the section that defines the shift its clause (d) is stated with

Clause (d) of 2.8 is stated with shift(Y, a) and shift(X, a), and the Conventions' bullet on flags gives the cut formula shift(Y, a)_t = Y_(t−a). That formula is HyperfiniteLengthCategoriesPartIV §1.4(d) (in its design, "shift(X, a)_t = X_(t−a)"), and the needs line of 2.8 (line 502) lists §§3.8 and 3.9 of that roadmap only; within this roadmap §1.4 is first listed at 2.12. A reader who schedules 2.8 from its needs line does not see where shift comes from. Add `HyperfiniteLengthCategoriesPartIV 1.4` to the needs line of 2.8 and to its entry in the Dependencies of Layer 2. No cycle arises: the supplier is earlier in the merge order and is already a supplier of 2.8.

## C02 — The unit added as SamplingAndDiscreteFourierAnalysis §1.3 does not say how it meets the finite Fourier transform that FourierDeligneTransform §0.2 owns

Clause (iii) of the new unit, with clause (ii), gives for N = p prime, Γ a finite-dimensional vector space over the field of p elements, A a commutative ring Λ and ζ = ψ(1) the inversion that FourierDeligneTransform §0.2 states (transforming twice is multiplication by |W| after w ↦ −w). The two hypotheses differ: §0.2 asks that ψ(1) − 1 be a unit of Λ, which with ψ(1)^p = 1 gives Φ_p(ψ(1)) = 0, the hypothesis of the unit; the converse fails (Λ = ℤ/p, ζ = 1 has Φ_p(1) = p = 0 and ζ − 1 = 0). So the unit is the more general statement and is not a second copy, but a reader of the supplier finds two inversions with no sentence relating them, while the supplier's own scope section already relates its 1.1 and 1.2 to §0.2 in exactly this way. A sentence in clause (iii) of the unit would settle it: for N = p and Γ a vector space over the field of p elements, a nondegenerate character of FourierDeligneTransform §0.2 gives ζ = ψ(1) with Φ_p(ζ) = 0, and the composite of (iii) is the inversion stated there. The same sentence could name Mathlib's `IsPrimitiveRoot.geom_sum_eq_zero` (`Mathlib/RingTheory/RootsOfUnity/PrimitiveRoots.lean`), the case of (i) at a = 1 for a primitive root in a domain.

## N01 — Under "From TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis" the contracts say that §§1.1, 1.2 and 2.1 are compared "in 4.19 and 4.20", but 4.20 names no §2.1 of that roadmap (only its §2.5), and the closing line of the Dependencies of Layer 4 omits the §§1.1–1.2 that 4.19 names. Make the three places agree.

## N02 — The Conventions and the contracts list HyperfiniteLengthCategories §§4.11 and 4.12 (closure rules of legality; packing), and no needs line names either. Add them where legality of a constructed family is first used (1.3), or drop them from the two lists.

## N03 — 1.1(b), 1.2(c), 1.3(c), 1.7(a) and 2.13 say "internally finite" where the filed text says "hyperfinite"; SamplingFromExpandingNetsPartII, at its open head, says in its Conventions that "hyperfinite" is the word 1.7(a) uses. Writing "internally finite (hyperfinite)" once in 1.7(a) keeps that sentence true.

## N04 — Once the unit 2.5 stands in SamplingAndDiscreteFourierAnalysis, the Dependencies paragraph of its Layer 2 still reads "Layer 1 (1.1, 1.2)", while 2.5 needs 1.3. A sentence appended to that paragraph when the unit is applied ("2.5 uses 1.3") keeps the supplier's record complete.

## Verified sound

Counts: 0 declarations of `Suggested.lean` and 5 declarations of the two units read; 21 sections of the README (1.1–4.21) with every clause read; 2 added units read whole; 36 source locators verified (21 Locator lines against 30 files of the formal library, 15 citations of the manuscript against 7 pages); 72 Checks and worked examples recomputed (56 Checks and 8 worked examples in the README, 8 Checks in the units); 81 needs citations of other roadmaps opened, and the sections named for comparison in MetricPoincareInequalities, ExpanderConstructions, ConvolutionLayersAdjointsAndSpectra and SamplingAndDiscreteFourierAnalysis; 14 Mathlib declarations opened at the pin.

**Declarations and their context.**

| declaration | file | context | values tried |
| --- | --- | --- | --- |
| (none) | `Suggested.lean` | `module`, one import (`Mathlib.Analysis.Real.Hyperreal`, which exists at the pin), an empty namespace | the docstring names Supply, Synchrony and the tile inequality as not statable; the carriers they lack (internal types, horizon, legal families, scales, length categories, flags) are found neither in the pinned Mathlib nor in the pinned Tau Ceti (searched by object: hyperfinite, internal type, testable, legal family) |
| `dftEnd` | unit 1.3 | fully qualified, no section variable; `[NeZero N]`, `[AddCommGroup A]`, `ζ : AddMonoid.End A` | N = 1: one term, ζ⁰ = id, the identity. N = 2, ζ = −1 on ℤ: (x₀ + x₁, x₀ − x₁) |
| `dftEnd_dftEnd` | unit 1.3 | `aeval ζ (cyclotomic N ℤ) = 0` in the ring `AddMonoid.End A` | N = 1: ζ = 1, all five conjuncts read id = 1 • id or are empty. N = 2, A = ℤ: square = 2, injective, not onto (image m ≡ n mod 2), as 2 is injective and not bijective on ℤ. A = ℤ/2, ζ = 1: constant 1 ↦ 0, and 2 • 1 = 0. N = 6, ζ = −1: Φ₆(−1) = 3 ≠ 0, so the hypothesis fails where the conclusion does (∑ ζ^(2z) = 6) |
| `opConv` | unit 2.5 | real body (`LinearMap.pi`), `[Field K]`, `[Fintype ι]` | f₀ = f₁ = 1, δ = (0, 1), T = 2, N = 3: (x₀, x₀ + x₁, x₁). ι empty: 0 |
| `mul_finrank_map_le_finrank_map_opConv` | unit 2.5 | `[FiniteDimensional K Z]` present (without it a finrank 0 on the right could face a positive left side); `hTN`, `hδ` give N ≥ T + max δ with max ∅ = 0 | λ = 1 in the instance above: 2·1 ≤ 2. λ = 0, f = (1, −1), δ = (0, 1), T = 2, N = 3: A(0) = 1, C = (x₀, x₁ − x₀, −x₁) of rank 2, 2 ≤ 2. A = s^p − s over the field of p elements: every A(λ) = 0, 0 ≤ T |
| `finrank_map_opConv_le_sum` | unit 2.5 | `(N : K) ≠ 0`, `aeval v (cyclotomic N K) = 0`, `(f i).comp u = v.comp (f i)`, `U.map u ≤ U` | N = 2, char ≠ 2, v = u = −1, f = 1 at δ = 0, T = 1: 1 ≤ 1 + 1. N = 6, v = −1: Φ₆(v) = 3 ≠ 0 in characteristic ≠ 3, so the instance with dim C = 4 and all R(z) = 0 is excluded by the hypothesis |

I ran no Lean (this pass has no Lean command); the types above were read, not elaborated.

**The adversarial pass.** One row per statement; "=" means both sides computed and equal, D is dim V.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) orders of magnitude | g = 2 (finite); g infinite | g = 2: S = 2^(2L) = q², so S ≼_q 1 and the claim 1 ≺_q S fails, as the Check says; g infinite: S = q^g > qⁿ for all standard n | true with 1 ≺ g | none |
| 1.1(b) testability | n = 2^k·q^10 | 2ⁿ ≤ (2^(q^10))^(2^k) ≤ horizonN^(2^k) | true | none |
| 1.1 Check, junk value of res | q not moderate | res q = 0 and s₀ = 2, so ≺_d is ≺ | true | none |
| 1.2(a) balanced maps exist | \|J\| = 0; [3] → [2] | \|J\| = 0 divides \|I\| only for \|I\| = 0, the empty map is balanced; [3] → [2]: averages 1/3 against 1/2 | true | none |
| 1.2(b) refresh | the Check's write and read on [3] × Bit | first law holds at all 6 pairs; second fails at i = 2 (write(write(2, j), true) = 1); left side 1/3, right side 0 | true, hypothesis needed | none |
| 1.2(c) budgets | [N]; [2^q]; [2^(q²)]; deck of length q over [N] | L·g³ ≤ L⁴ ≤ q; q ≼ q; q² ≼ q fails; L·g³·q ≤ L⁴·q ≤ q² ≼ q⁴ | true | none |
| 1.3(a) beats | w(a) = (−1)^a; X = 0 | N/2 = 2^(L·g³ − 1) is even, w(N/2) = id ≠ −id unless X = 0; on X = 0, ker(id + id) = ⊤ = ⊥ | true | none |
| 1.3(b) screens | A empty | all = none, ⊤ = ⊥, X = 0 | true | none |
| 1.3(c) readers | two good labels with equal coordinates, one in θ | difference 0 ≤ 1/P at every step, one state at time n, contradiction | true | none |
| 1.4 lasers | D empty on X = Z = 0; D nonempty | D empty: coverage 0 ≤ ★(0/0) = 0, reads and loss vacuous, h = −1 allowed; D nonempty: h ≥ (dim X − dim W) + dim(·) ≥ 0 | true | none |
| 1.5(c) solving | k = 0; m = 0 | X⁰ = 0, kernel 0 ≤ res(m)·h + b·dim X + ε with h ≥ 0 for m ≥ 1 (a choir has a play, so D is nonempty) and res(m)·h = 0 for m = 0 | true | none |
| 1.6 variance, edge, expansion | one vertex; Bit with identity; Bit with swap; invariant W; [M] with a fixed point | 0 = 0; D/2 against 0; D/2 against D; 2w(1 − w)D against 0; edge = Σ₀/(M(M − 1)), variance ≤ Σ₀/M² + 2D/M | true; the last net expands although {0} is invariant | none |
| 1.6(c) ports | h = 2^50 | s ≤ 2^10, I has 2^(2^50) elements, testable as h ≤ q ≼ q^10 | consistent | none |
| 1.7(b)–(c) | one context; num(i) = num(j), f_i = −f_j; phase at (1, 0, 2), (0, 1, 2), (1, 1, 2) | equality; all echoes 0; 2, 4, 6 | true, injectivity needed | none |
| 2.8 first inequality | X, Y, Z = const_0, const_(1/2), const_1 at a = 1 | D ≤ D/4 + D + D/4; without the middle term D ≤ D/2 fails for D > 0; derivation: a·z² ≤ (a·x² + a·z²)/2 + (a²z² + y²)/2 gives z² ≤ x² + a·z² + y²/a | true | none |
| 2.8(a) | constants recomputed | 2a⁻¹(gap + gap) = 4a⁻¹·gap; 2 + 4 = 6 and 4 | true | none |
| 2.8(b), (c) | Bit with swap, F = (const_0, const_1) | variance D/2, gap(F, F∘g) = D, gossip = (const_(1/2), const_(1/2)), 0 = D/2 − D/2 | true, equality | none |
| 2.8(d) | const_0, const_1 | shift(Y, 1)_t = Y_(t−1) = ⊤ for t ≤ 1; d² = D | true, attained | none |
| 2.9(a), (b) | identity seeds; n = 1 | both sides f(i); gap(Y_s, Y_0) = 0 = edge(stroll); stroll_1 is the identity net | true | none |
| 2.9(b)(iii), (iv) | derivation | Σ_(s<n) edge_s/2 ≤ var_0 − var_n ≤ var_0; (ii) at C = d(F₀(i), ·)², k = s, averaged | true | none |
| 2.10(a) | f(i) = res(min(i, M))/res M at n = M; a = 1/2, n = 3; a = 0 | steps 1/res M ≺_d 1, f(M) = 1, f(0) = 0: fails at n = M, not ≼_q 1; 1/8 = 1/8; g_(n−1) = 0 = g_n·0 | true with n ≼_q 1 | none |
| 2.10(b) | a = 1/2; m = 0; m = t; m ≼ L | 2^m = 2^m; 1 ≼ 1; a^t ≤ S^(−1/2^j) ≺_d 1; a^(−m) ≤ q^(k·2^c) | true | none |
| 2.11(a) | f = id | feed(F, id, 0)_t = F_t ⊔ 0_t = F_t as F_t = ⊤ for t ≤ 0 | true | none |
| 2.11(b) | Bit, swap and identity nets | D/2 − 100D < 0; D/2 > 0; termwise \|u² − v²\| ≤ ε(2u + ε) with u² ≤ D ≼_ω 1 | true | none |
| 2.12 | m = 1; constant marks; k < m, k > 2m in (b) | cuts ⊤, W, ⊥; const_1; l = max(0, min(k, m, j)) by truncated subtraction, l ranges over max(k − m, 0)..min(k, m); k > 2m is not read by a flag of denominator 2m | true | none |
| 2.13 | s = 1; J empty | ⋁_j X(r(0, i, j, left)) ⊓ X(r(0, i, j, right)); empty sum forces y_nil = 0, game(1, i) = ⊥ with X = ⊤ | true, J nonempty needed in (b) | none |
| 2.14 | a = b = id; n = L; e = t | Y_(s+1) = mid(Y_s, Y_s) = Y_s; (L·g² + L + 3)·L ≤ 3L²g² = 3t²; (t + n + 3)·n ≼ t² for n ≼ t | true | none |
| 2.15(b) | rate | (1 − 1/(2·10⁶))·var + η/(2·10⁶) with η ≺_d 1 | true | none |
| 2.15(d) | S_i = −d(·, Z_i) | 1-Lipschitz; d(mid, Z)² ≤ (x² + y²)/2 − (x − y)²/4 = ((x + y)/2)²; route: r² ≤ avg variance ≺_d 1, ℓ·r ≺_d 1 | true | none |
| 3.16(a)–(c) | U a point, I = Bit, swap, x = (0, 1; 0, 0) | variance 3D/8, air 0, land D/4, swap D/2, turn D/2, sky 0; (a) 3D/8 ≤ 35D; (b) 4·(3D/8) = D/2 + D; (c) D/2 ≤ 2D | true | none |
| 3.16(d) | constants; the same tile | 12·600 + 2 = 7,202, ×100 = 720,200 ≤ 10⁶, 4,800 ≤ 2·10⁶, 64 ≤ 10⁶; 3D/8 ≤ −597D + 1,500,000D | true | none |
| 3.17(a) | arithmetic; k = 2^25 | V₀ ≤ 24R̄ + V₀/2 + 16Ē_s gives V₀ − 100Ē_s ≤ 48R̄ − 68Ē_s; 33,554,432 ≥ 32,000,000 | true | none |
| 3.18(a) | i = 0, 1, 2 | 1, \|U\|, \|U\|³ = \|U\|^(2² − 1); 1 + 2(2^i − 1) = 2^(i+1) − 1 | true | none |
| 3.18(b) ranks | gates | (h − i − 1)(k + 1) + s′ < (h − i)(k + 1) for s′ ≤ k; entries (h − i − 1)(k + 1) + s and + k | true | none |
| 3.18(c)–(d) | h = 0; trails of length k | alarm(0) = 0 − 100·0; res((1/48)^h)·alarm(h) ≤ₐ 0 and 1 ≼_d res((1/48)^h); with k ≼ 1 and J testable the trails over keys are testable, so (d) needs no further hypothesis | true | none |
| 3.18(e) | h₀ = 2^50, n = 3·2^50; n = 0 | h = 2, 3h₀ ≤ 7h₀; h = 0, a one-point site; tickets 25 + (s + 3)·2^25 ≤ h₀/2^15 + h₀/2^23 ≤ h₀ | true; agrees with SAM/Supply.lean (`Zig.choose`, `Port.supply`) | none |
| 4.19(a)–(b) | N = 4 with J² = −1; N = 6 with (−1)^a; a = N | 0, 0, 0 for a = 1, 2, 3; 6·id ≠ 0; N·id with kernel ⊥ | true, N a power of 2 and \|a\| < N needed | none |
| 4.19(c) | t = v; t ≠ v | N copies of id; 0 | true | none |
| 4.20(a)–(b) | one tap; T = N with δ = 1 | res(T)·dim f(U) ≤ res(N)·dim f(U); encode(N) = 0 collides with lane 0 | true | none |
| 4.20(c) | x < 0; x ≼_d 1 | res(N)(x − y) ≤ res(M)²·x, and res(M)²/res(N) ≺_d 1 since 2L·g² ≤ L·g³ − n·L | true | none |
| 4.21 | a = b = 0, n = 1, m = 2, z = 1; general | 1 = 1; (a − 2nz)m + (b + z)m² + zn² = am + bm² + z(m − n)²; tuned(z) = v(z·n²)∘echo(A_z, B_z) | true | none |
| unit 1.3 (i)–(iv) | N = 1, 2, 6; a with gcd(a, N) = k | (N/d)·Ψ(ζ) with (X^k − 1)Ψ = X^N − 1 and Φ_N dividing Ψ as N ∤ k; composite at (t, v): N for v = t, 0 otherwise; `ZMod.dft_dft` gives N·f(−j) = dftEnd ζ⁻¹ ∘ dftEnd ζ after z ↦ −z | true | none |
| unit 2.5 (i)–(v) | the five Checks; cyclic N = T = 2 | rank 2 = 2·1; ρ = 1 > 0; rank 1 < 2; dim 4 > 0 with Φ₆(v) = 3; ≥ 2; kernel at p = Σ of the f_i with δ_i ≡ −p and blocks Σ_i e(−zδ_i/N)·f_i = R(z) against ConvolutionLayersAdjointsAndSpectra §2.1 | true | none |
| Summary and the docstring of `Suggested.lean` | against 3.18(e), 4.21, 3.16(d) | 2^50 ≤ h ≤ q, h/2^40 seed bits, n ≼ q⁴, m ≼ q⁴, s ≼ q; a·num(i) + b·num(i)²; 12 and 4,000,000 | agree | none |

**Supplier citations** (every item of a needs line that cites another roadmap; the five roadmaps of the hyperfinite family are accepted designs on the board, earlier in the merge order, and were read there; LogVolumesOfLabelledMatricesAndTheirModels was read at its open head).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation ★ |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes, accepted design on the board | yes | hyper arithmetic (ℕˢ, ℤˢ, ℝˢ) |
| 1.1 | HyperfiniteLengthCategories 3.8 | yes, accepted design on the board | yes | (a) horizonN; (b) testable: internally finite with cardinality ≤ Hⁿ; (c) closure under products |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations with base s_g; (b) their laws, among them cx ≤ₐ cy for c ≥ 0, c ≼ 1 |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | scales, moderate and tiny elements; (e) testable iff internal cardinality ≼_H 1 |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) the residue field; (b) res, 0 off the moderate elements, compatible with sums, products, powers and order |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | transfer and the quotation ★ |
| 1.2 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps, predicates, internal finiteness, [n], internal cardinality |
| 1.2 | HyperfiniteLengthCategories 3.8 | yes, accepted design on the board | yes | (a) horizonN; (b) testable: internally finite with cardinality ≤ Hⁿ; (c) closure under products |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 1.2 | LogVolumesOfLabelledMatricesAndTheirModels 1.1 | yes, open head of the roadmap | yes | the definition by a bijection onto β × γ; (a) bijections, projections, composites, products |
| 1.3 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps, predicates, internal finiteness, [n], internal cardinality |
| 1.3 | HyperfiniteLengthCategories 4.9 | yes, accepted design on the board | yes | spaces, laws, plots and legal elements |
| 1.3 | HyperfiniteLengthCategories 4.10 | yes, accepted design on the board | yes | legality on internal types; legal maps on testable types are internal |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (b) subobjects; (c) dim, and U ≤ V with dim V ≤ dim U gives U = V |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (a) maps; (b) images, kernels; (c) dim(U ⊓ ker f) + dim f(U) = dim U |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) the residue field; (b) res, 0 off the moderate elements, compatible with sums, products, powers and order |
| 1.5 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes | (d) small: internally finite of moderate cardinality |
| 1.5 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (a) maps; (b) images, kernels; (c) dim(U ⊓ ker f) + dim f(U) = dim U |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | hyperfinite products with eval, single and the map into a product |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (b) codiagonal and sums of elements; (c) sums of maps; (d) joins |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps, predicates, internal finiteness, [n], internal cardinality |
| 1.6 | HyperfiniteLengthCategories 3.8 | yes, accepted design on the board | yes | (a) horizonN; (b) testable: internally finite with cardinality ≤ Hⁿ; (c) closure under products |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations with base s_g; (b) their laws, among them cx ≤ₐ cy for c ≥ 0, c ≼ 1 |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 1.6 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | (f) internal permutations |
| 1.6 | HyperfiniteLengthCategoriesPartIV 1.2 | yes, accepted design on the board | yes | flags, cuts, within [a, b], const_a (cut ⊤ exactly for t ≤ a), the order of flags |
| 1.6 | HyperfiniteLengthCategoriesPartVI 3.10 | yes, accepted design on the board | yes | (b) the distance of flags and d² = pair(X, X) + pair(Y, Y) − 2pair(X, Y) |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 1.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | (f) internal permutations |
| 1.7 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (b) codiagonal and sums of elements; (c) sums of maps; (d) joins |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 2.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | (f) internal permutations |
| 2.8 | HyperfiniteLengthCategoriesPartIV 3.8 | yes, accepted design on the board | yes | (c) codes: X ≤ Y iff the codes compare at atoms of positive mass |
| 2.8 | HyperfiniteLengthCategoriesPartIV 3.9 | yes, accepted design on the board | yes | a common frame of two flags with codes |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.12 | yes, accepted design on the board | yes | (d) the frame formula for d² and the bound res(b)²·dim V |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, accepted design on the board | yes | (a) pseudometric with the triangle inequality; (b) mid and the CN inequality |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) exact telescoping over [n] for small [n] |
| 2.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | (f) internal permutations |
| 2.10 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes | (a) the four relations with base s_g; (b) their laws, among them cx ≤ₐ cy for c ≥ 0, c ≼ 1 |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) the residue field; (b) res, 0 off the moderate elements, compatible with sums, products, powers and order |
| 2.10 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes | (e) a legal family on a nonempty testable type attains its maximum |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) exact telescoping over [n] for small [n] |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (a) maps; (b) images, kernels; (c) dim(U ⊓ ker f) + dim f(U) = dim U |
| 2.11 | HyperfiniteLengthCategoriesPartIV 2.6 | yes, accepted design on the board | yes | layer lifts |
| 2.11 | HyperfiniteLengthCategoriesPartIV 3.10 | yes, accepted design on the board | yes | (c) moment and pair as lifts |
| 2.11 | HyperfiniteLengthCategoriesPartIV 3.11 | yes, accepted design on the board | yes | (d) feed(X, f, Y)_t = f(X_t) ⊔ Y_t, so feed(F, f, 0) has the cuts 2.11(a) gives |
| 2.11 | HyperfiniteLengthCategoriesPartVI 3.10 | yes, accepted design on the board | yes | (b) the distance of flags and d² = pair(X, X) + pair(Y, Y) − 2pair(X, Y) |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 2.12 | HyperfiniteLengthCategoriesPartIV 1.2 | yes, accepted design on the board | yes | flags, cuts, within [a, b], const_a (cut ⊤ exactly for t ≤ a), the order of flags |
| 2.12 | HyperfiniteLengthCategoriesPartIV 1.4 | yes, accepted design on the board | yes | (a) span with its join criterion; (d) +, shift(X, a)_t = X_(t−a), scale, the cut criterion of X + Y |
| 2.13 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes | internal maps, predicates, internal finiteness, [n], internal cardinality |
| 2.13 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 2.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (a) maps; (b) images, kernels; (c) dim(U ⊓ ker f) + dim f(U) = dim U |
| 2.13 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | hyperfinite products with eval, single and the map into a product |
| 2.13 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (b) codiagonal and sums of elements; (c) sums of maps; (d) joins |
| 2.14 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) exact telescoping over [n] for small [n] |
| 2.14 | HyperfiniteLengthCategoriesPartIII 3.9 | yes, accepted design on the board | yes | (b) subobjects; (c) dim, and U ≤ V with dim V ≤ dim U gives U = V |
| 2.14 | HyperfiniteLengthCategoriesPartIV 1.4 | yes, accepted design on the board | yes | (a) span with its join criterion; (d) +, shift(X, a)_t = X_(t−a), scale, the cut criterion of X + Y |
| 2.15 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 2.15 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes | (e) exact telescoping over [n] for small [n] |
| 3.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 4.19 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 4.19 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes | (f) internal permutations |
| 4.19 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (a) maps; (b) images, kernels; (c) dim(U ⊓ ker f) + dim f(U) = dim U |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | hyperfinite products with eval, single and the map into a product |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (b) codiagonal and sums of elements; (c) sums of maps; (d) joins |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | (d) the dimension of a product is the residue sum of the dimensions |
| 4.19 | HyperfiniteLengthCategoriesPartIII 5.18 | yes, accepted design on the board | yes | (d) sums along internal bijections; (e) 2^b copies of f have the kernel of f when ker(id + id) = ⊥ |
| 4.19 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, accepted design on the board | yes | (b) peeling; (c) triangular rank |
| 4.20 | HyperfiniteLengthCategoriesPartII 2.6 | yes, accepted design on the board | yes | (a) the residue field; (b) res, 0 off the moderate elements, compatible with sums, products, powers and order |
| 4.20 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |
| 4.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes, accepted design on the board | yes | (a) maps; (b) images, kernels; (c) dim(U ⊓ ker f) + dim f(U) = dim U |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.15 | yes, accepted design on the board | yes | hyperfinite products with eval, single and the map into a product |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.16 | yes, accepted design on the board | yes | (b) codiagonal and sums of elements; (c) sums of maps; (d) joins |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.17 | yes, accepted design on the board | yes | (d) the dimension of a product is the residue sum of the dimensions |
| 4.20 | HyperfiniteLengthCategoriesPartIII 5.19 | yes, accepted design on the board | yes | (b) peeling; (c) triangular rank |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes | (a) small types; (b) residue sums; (c) reindexing; (d) normalisation and averages |

The citations named for comparison only were opened as well: MetricPoincareInequalities §§1.1(a), 1.3(a), 2.4, 2.5(a)–(c), 2.6(b), (c), (f), 2.7(b)–(d), 3.8(c)–(d), 3.9(c)(iii), 4.11(c) and 4.12 at its open head (3.9(c)(iii) with K′ = 4,000,000 and R_t = 12·R gives 48R̄ + 16·E(S_k; f), against 48R̄ + 32Ē_s here, as the Comparison of 3.17 says; 2.6(b) with K = 1,000,000 gives the factor 1 − 1/2,000,000 of 2.15); ExpanderConstructions §§2.2, 3.1, 3.2, 4.1 and ConvolutionLayersAdjointsAndSpectra §2.1 on main; SamplingAndDiscreteFourierAnalysis on main, whose Layer 1 ends at 1.2 and Layer 2 at 2.4, so that the units take 1.3 and 2.5, ids that its README cites nowhere after a bare section sign.

**Supplier additions.** Both units stand in the form of the last unit of their layer (a `###` heading, "Prove", "Route:", `**Checks.**`, a `*Needs:*` line), carry no record line and no gap, and derive their statements from Mathlib and, for 2.5, from 1.3; the routes were followed step by step (table above). Neither statement is in the supplier, in another roadmap, in Mathlib or in Tau Ceti at the pins (the nearest are named in C02). The consumers the README names (SamplingFromExpandingNetsPartII at its open head; ObstructionToMixingPartIII, ExtractionOfGaussianFlags and its Parts III and IV, VerticalFluxReductionPartII as packages on the board) exist, and the sections of this roadmap that SamplingFromExpandingNetsPartII lists under its supplier contracts (1.1–1.7(a), 2.8, 2.9, 2.10(b), 2.11(a), 2.14, 2.15, 3.18(e), 4.19, 4.20) exist here with the statements it describes. No other roadmap on main or open states a clock, a beat, a rig, a net with its expansion, a port or the synchrony property (searched by object).

**Sources.** In the 30 files of lean/OAI/NumberTheory/EllipticRank/SAM that the Locator lines name, read at commit 25d68c0, every declaration named is present, and none of the files contains `sorry` or `axiom`. Definitions compared with the README clause by clause: Clock and Fast (1.1), Beat, Screen, Reads, Rig, Laser, Play, Choir, Menu, Menu.Solves (1.3–1.5), Net, variance, edge, Expands, Port (1.6), Sampling, phaseShift, echo, Synchrony (1.7), DAG (2.14(c)), Zig.bound (3.16(d)), Block (3.17(b)), Climb.expands with its instance arguments (3.18(d), and the row `corrected` of the earlier report, finding F01 of the second review of the design, which the library bears out: `expands` is stated under an instance of testability of the decks), Site, Supply, Zig.choose, Port.supply (3.18(e)), synchrony (4.21). Manuscript: §11.1 and §11.1.1 on p. 294 (OAI26TSF lines 14648, 14655–14675), Definitions 11.3, 11.4 and (11.1) on p. 295 (lines 14678–14707), the rank hypothesis and Theorem 11.6 on p. 296 (lines 14724–14736), Definition 11.11 on p. 301 (lines 14988–15015; the number of rounds is fixed on p. 300, line 14980, which "the text around it" covers), Theorem 12.9 on p. 338 (line 16847), §12.4.2 on p. 341 (line 16979) and its paragraph on p. 346 (lines 17222–17262); printed page numbers read from the running heads. Each Comparison line states what the manuscript says there.

**Policy.** The pull request changes only the package folder, with the two units; no pull-request number, process narrative, `lemma`, `set_option` or machine path in the README, the Lean file or the units; every section has a Locator line and a needs line.

**Headlines and padding.** The three headlines (Supply 3.18(e), Synchrony 4.21, the tile inequality 3.16(d)) are named in the module docstring as not statable, with the missing carriers; nothing stands in for them, and the file holds no declaration, so there is no padding. The two classical statements that are statable are stated where they are owned, as units of SamplingAndDiscreteFourierAnalysis.

**Dependency check.**

```
depcheck: 139 roadmaps, 690 edges, 0 problem(s)
```

**Sections check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LogVolumesOfLabelledMatricesAndTheirModels (#7653 at 384ed7d)
sections: 0 finding(s) against d72692a4c207 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Filed text: 21 sections compared, with the notation paragraph, the two additions, "Why it matters for the library" and "Known sources" (board issue 41558); departures: none. Three places where the README differs in wording were checked and are carried: §7(a) of the filed text gives its route as §19(b) of the second part, and 1.7 names the second part and the library's `sampling` without that section number, the second part being later in the merge order; §18(c) names the testable decks that its average presupposes; the trial counts of the filed Checks of §§16 and 20 are replaced by computed instances.

## Not verifiable

- That each theorem of 1.1–4.21 is proved in the formal library "by a declaration with a closed proof term": I read the 30 files as text and found the declarations with no `sorry` or `axiom`, but built nothing, and did not read the files they import outside the SAM folder.
- The supplier sections of the five roadmaps of the hyperfinite family were read in their accepted designs on the board; their packages may renumber or restate a clause. HyperfiniteLengthCategoriesPartII §4.12(d) was read by its title and first sentence only (the product rule for averages that 1.2 uses was not read to its end).
- The sections that the consumers still at the target stage will use (ObstructionToMixingPartIII, ExtractionOfGaussianFlags and its Parts III and IV, VerticalFluxReductionPartII): their filed targets cite this roadmap by the family's short numbers, consistently with the list under "Downstream consumers", but they have no roadmap text yet.
- The elaboration of the two units' declarations: no Lean was run in this pass; the types were read against the pinned Mathlib.

## Copyright, licences and scope

Source independence: 14 passages compared with 2 sources (the Comparison lines of 1.1, 1.3, 1.4, 1.5, 1.6, 1.7 and 2.15 with OAI26TSF pp. 294–301 and 346; 1.3–1.7 and the route of 3.18(e) with SAM/Rig.lean, Port.lean, Spec.lean, Supply.lean; the route of unit 2.5(i) with OAI26TSF lines 17252–17259), none shared beyond formulas, hypothesis lists and one paragraph title of nine words quoted as a locator; largest share OAI26lib, 21 of 30 section-level locators; contents compared with OAI26lib (a folder of files, no table of contents): 21 sections against 30 files, many to many (Rig.lean serves 1.3–1.5, Marks.lean 2.8 and 2.12, Price.lean 2.8 and 2.11, Fourier.lean 4.19 and 4.20), the order forced by the needs lines: independent.

Research link: Supply and synchrony are tools of the sampling theorem (OpenAI 2026, OAI26TSF Theorem 11.6), which the collection's formal proofs of its statements on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups use; the averaging arguments are those of metric Poincaré inequalities (MetricPoincareInequalities). Rests on the README's Summary and on OAI26TSF §11.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the three headlines are declarations of the OpenAI collection (SAM/Supply.lean, Sync.lean, Zig.lean, opened at commit 25d68c0; unrefereed). Field: mathematics (expanding permutation families, nonstandard analysis). The sources' author, OpenAI, is not the pull request's author.

## Source issues

- none

## For the human reviewers

- **Licence.** Both sources are in the repository openai/math, which the filed text describes as Apache-2.0 with the copyright placeholder unfilled; I did not open its LICENSE file. The README restates the library's definitions in prose (1.3–1.7 against SAM/Rig.lean, Port.lean, Spec.lean).
- **Wording of the end goals.** The Summary (README lines 3–9) names as end goals, "stated given named inputs", statements on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups; their only source is the unrefereed, machine-written collection.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "08eb0ae1d9b487434147c974e406a2ade28df49f", "job": "RT-SamplingFromExpandingNets~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
