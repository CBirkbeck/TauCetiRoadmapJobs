<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45750#issuecomment-8079148269 -->
Review (claude) of 08eb0ae

Verdict: accepted

**Source independence:** 23 passages compared with 2 sources, none shared; largest share OAI26lib, 21 of 34 locator lines (OAI26TSF has 13); contents compared with OAI26lib's files of SAM and with OAI26TSF §11.1: independent.

**Research link:** Supply and Synchrony are tools of the sampling theorem (OAI26TSF Theorem 11.6; OpenAI, 2026), a step of that collection's formal proofs of finiteness of Tate–Shafarevich groups and of rank equal to order of vanishing for elliptic curves; rests on the README's Summary and on OAI26TSF §11.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the three headlines are declarations of the OpenAI collection (Port.supply, synchrony, Zig.bound, read at the manifest's commit). The field is mathematics (combinatorics, nonstandard analysis); no cited author is the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: no statement, Check, example or route was found false, the two supplier additions are sound and elaborate, and `Suggested.lean` rightly states nothing because the universe of its three headline theorems is in neither pinned library. There are two small corrections (some `*Needs:*` lines omit sections their statements use directly; a hypothesis of the synchrony property that always holds is not said to be automatic) and four format notes, none blocking.

## C01 — Some `*Needs:*` lines omit sections that their statements use directly and reach only through other needs

An implementer who schedules 2.15 or 3.17 from its `*Needs:*` line does not see that the statement itself is about expanding nets and prices. Section 2.15(d) assumes "p a net expanding on V at d" (the notion of 1.6(b)) and its line (line 823) lists 1.2, 2.8, 2.9, 2.10, 2.11 and 2.14 but not 1.6; section 3.17(b) assumes "κ expands on V at ω" and states its conclusion with price (2.11(b)), and its line (line 969) lists 1.2, 2.8, 2.9 and 3.16 only; section 1.3 defines beats on ℤˢ and readers on ℝˢ (HyperfiniteLengthCategories §3.7) and lists §§3.6, 4.9 and 4.10 of that roadmap. No order is wrong, since each missing section is a need of a listed one (1.6 of 2.8 and 2.9; 2.11 of 3.16; §3.7 of 1.1), so nothing is scheduled too early.

The smallest change: add 1.6 to the lines of 2.15 and 3.17, 2.11 to that of 3.17 and HyperfiniteLengthCategories 3.7 to that of 1.3, and the same items to the three `### Dependencies` lists.

## C02 — The hypothesis "[N] is small and nonempty" of the synchrony property always holds, and the text does not say so

A reader of 1.7(c) (line 396) takes "if [N] is small and nonempty" for a restriction on the clock, and the Summary and the theorem of 4.21 then seem to state more than 1.7(c) gives. It is no restriction: N = 2^(L·g³) ≥ 1 is moderate at G by the definition of a clock (1.1), so [N] is small by HyperfiniteLengthCategoriesPartII §4.12(a) ("[n] for moderate n"), and 4.19 (line 1080) itself says "Time = [N], which is nonempty and small". The clause is the form of the library's definition (two instance arguments of Synchrony in SAM/Spec.lean) and stays as filed.

The smallest change: one sentence after 1.7(c), for example "The hypothesis on [N] holds for every clock (4.19); it is kept as the collection's form of the property."

## N01 — The citations of the HyperfiniteLengthCategories family on `*Needs:*` lines and in the Dependencies lists carry no section sign

They read "HyperfiniteLengthCategoriesPartII 1.1", where the same lines write "LogVolumesOfLabelledMatricesAndTheirModels §1.1". Every id stands directly after its roadmap's full name, and I confirmed on a copy that the section check reads such an item as that roadmap's section even when this roadmap has a section of the same number (a deliberately wrong "LogVolumesOfLabelledMatricesAndTheirModels 2.9" was reported as that roadmap's missing §2.9, not taken for this roadmap's 2.9). So no edge is lost; writing "HyperfiniteLengthCategoriesPartII §1.1" throughout would match the house form.

## N02 — One line of the module docstring of `Suggested.lean` has 156 characters

Line 36 ("internal types, horizon, … A clock, a beat, a net …") runs past the 100-character limit; break it after "flags."

## N03 — "Clock" could join the list "Words with other meanings" of the Conventions

Two other packages of the same family define a different object by that word: PressureLawsAndTaggedPacketsPartIV (a clock is a map ℕ → ℝ of scales) and SimultaneousFeasibilityOfPrices with its Part II (a clock is a finite type of places with weights). A clause such as "a *clock* (1.1) is neither of these" would spare a reader the confusion.

## N04 — The `version_note` fields of `sources.toml` speak of the process

They mention "the filing", "packages of this collection on the board" and what was "read through the same service". A note on the version (edition, commit, licence, agreement of printed pages with page positions) would say the same without them.

## Verified sound

**Elaboration.** `lake env lean` on `packages/SamplingFromExpandingNets/Suggested.lean` from the content repository: no output (no error, no warning; the file declares nothing). The supplier's `TauCetiRoadmap/SamplingAndDiscreteFourierAnalysis/Suggested.lean` with the declarations of both units appended at its end elaborates with `declaration uses sorry` as the only warning (20 of them: 17 of the supplier, 3 new). The five new declarations carry every binder in their own signatures (no `variable` is in scope where they stand), so no hypothesis can be lost. One-tactic probe on the three new theorems: `simp` fails on each (unsolved goals on `dftEnd_dftEnd`, no progress on the two rank bounds) and `rfl` fails on each; none is padding. No `set_option`, `lemma`, `axiom`, `#eval` or sorried data in any Lean file of the package.

**Headline theorems.** Supply (3.18(e)), Synchrony (4.21) and the tile inequality (3.16(d)): none is statable at the pins, and the module docstring names each with what it lacks. I confirmed the reason: no declaration named horizonN, HPerm, IsHFinite or a length category exists in the pinned Mathlib or Tau Ceti; Mathlib's `Hyperreal` (`Mathlib/Analysis/Real/Hyperreal.lean`) has no internal types. No roadmap on main declares these carriers in its `Suggested.lean` either. Nothing is stated in their place.

**Library declarations opened at the pin.** `tendsto_pow_const_div_const_pow_of_one_lt` (`Mathlib/Analysis/SpecificLimits/Normed.lean`; n^k/r^n → 0 for r > 1); `Fintype.equivOfCardEq` (`Mathlib/Data/Fintype/EquivFin.lean`); `one_add_mul_le_pow` (`Mathlib/Algebra/Order/Ring/Pow.lean`; hypothesis −2 ≤ a, as the contract says); `ZMod.dft` (a ℂ-linear equivalence, kernel stdAddChar(−(j·k))) and `ZMod.dft_dft` (𝓕(𝓕Φ)(j) = N·Φ(−j)) (`Mathlib/Analysis/Fourier/ZMod.lean`); `ZMod.stdAddChar`; `Polynomial.cyclotomic.dvd_X_pow_sub_one` and `Polynomial.X_pow_sub_one_mul_prod_cyclotomic_eq_X_pow_sub_one_of_dvd` (`Mathlib/RingTheory/Polynomial/Cyclotomic/Basic.lean`); `LinearMap.finrank_range_add_finrank_ker`; `Module.length_eq_add_of_exact` (`Mathlib/RingTheory/Length.lean`); `Polynomial.card_roots'`; `Polynomial.eq_zero_of_degree_lt_of_eval_finset_eq_zero` (`Mathlib/LinearAlgebra/Lagrange.lean`). All exist under the names written.

**Sources: the sample.** OAI26TSF, read at every locator the README gives; printed page numbers read from the running heads:

- §11.1 and §11.1.1, p. 294 (OAI26TSF lines 14646–14674): L = log d, e_j = exp(L^j), constants a, A, K ≥ 10, R, C, B, e_3.2 ≤ N ≤ e_3.3, item (1) with graphs on bit strings of each length 0..H and seeds of at most H/L^10 fair bits, multiplication by two invertible, |X| ≤ 10. Supports the Comparison lines of 1.1, 1.3, 1.4, 1.6 and 3.18.
- Definition 11.3, p. 295 (line 14678): masks assign projections, finitely additive, intersections to products; labels y ∈ [−2, 2]^d; untiled and tiled laws with error d^(−B). Supports 1.3 and 1.4.
- Definition 11.4, p. 295 (line 14693): queries with values in {−1, 0, 1} as functions of y. Supports 1.5.
- (11.1), p. 295 (line 14707): E_indep dist² ≤ K²·E_edge dist² + d^(−B). Supports 1.6.
- The rank hypothesis and Theorem 11.6, p. 296 (lines 14723–14736): p|V| − |ΔV| ≤ h under a threshold test; p|X| − E rank M/N ≤ h + d^(−a) for a seed of H fair bits. Supports 1.4 and the five differences of 1.7.
- Definition 11.11, p. 301, with the text before and after it (lines 14980–15008): t = ⌈1000K²WL⌉ rounds (on p. 300), the lazy walk staying or stepping with probability 1/2, the factor 1 − 1/(2K²), Lipschitz constant 50 and error d^(−W). Supports 2.9 and 2.15.
- Theorem 12.9, p. 338 (line 16847); §12.4.2, p. 341 (line 16979); the paragraph "One matrix for all occurrences of a bit", p. 346 (lines 17222–17262): interpolation of the context matrices by a polynomial in a sample point and a triangular rank bound over the samples. Supports 1.7.

OAI26lib, read at the commit of the manifest: the 29 files of SAM named in the Locator lines (Clock, Balance, Turn, Deck, Bits, Rig, Port, Spec, Sampling, Gossip, Price, Marks, Decouple, Walk, Decay, Embed, Unroll, Trace, Cast, DAG, Mix, Zig, Power, Tower, Climb, Supply, Tone, Fourier, Lead, Sync). Every one of the 156 declaration names the Locator lines give is declared in the file named, and none of the files contains `sorry`. Statements compared field by field with the README for the sampled targets: Clock with q, S, M, N, t and Fast (1.1); Beat, Locks, Stable, Screen, Reads (1.3); Rig with its four laws, bare, freq, Laser (1.4); Play, Choir, Stage, eval, run, Menu, Menu.Solves (1.5); Net, variance, edge, Expands with the constant 100, Port with 2^50 ≤ h ≤ q and 2^40·s ≤ h (1.6); Sampling, phaseShift, echo, Synchrony (1.7); Zig.bound with 12 and 4,000,000 (3.16); Block and block_discount with 32,000,000 and 1/48 (3.17); Site, Supply, Port.supply, and the instance arguments of alarm and expands in Climb, which include the testable decks over the dice that 3.18(c)–(d) assume (3.18); the testable trails in walk_step, compare and range_gap that 2.9 assumes; variance_gossip (2.8(c)); price_near at an arbitrary error scale (2.11(b)); Trace with its clause for n = L, Trace.run for n ≼ t, and DAG with its three clauses (2.14); Mild with 1,000,000 and decouple with testable trails and decks and a Lipschitz constant ≼_d 1 (2.15); orthogonal for −N < a < N, a ≠ 0, and fourier_ker (4.19). The README agrees with the library in every hypothesis and constant compared.

**Adversarial pass.** Each row gives the values computed on both sides.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), orders of magnitude | g = 2; N versus v(G) | g = 2: S = 2^(2L) = q², so S ≼_q 1 and 1 ≺_q S fails, as the Check says. N ≤ v(G)^k and N > M^n for all n give v(G) > M^n | true | none |
| 1.1(b) | n ≤ 2^k·q^10 | 2^n ≤ (2^(q^10))^(2^k) ≤ horizonN^(2^k), testable by HyperfiniteLengthCategoriesPartII §1.2(e) | true | none |
| 1.2(a) averaging law | [3] → [2], fibres 2 and 1, f the indicator of 1 | left 1/3, right 1/2: unequal, so "balanced" is needed | Check true | none |
| 1.2(b) refresh | I = [3], J = Bit as in the Check | first law holds at all 6 pairs; second fails at i = 2 (gives 1); left 1/3, right 0 | Check true | none |
| 1.2(c) budgets | [N], [2^q], [2^(q²)], deck of length q over [N] | L·g³ ≤ L⁴ ≤ 2^L; q ≼ q; q² ≤ 2^n·q fails for every n; L·g³·q ≤ L⁴·q ≼ q² | true | none |
| 1.3 beat | w(a) = (−1)^a·id; X = 0; empty A | N/2 = 2^(L·g³−1) even, w(N/2) = id ≠ −id unless X = 0; on 0 all laws hold; all = none forces ⊤ = ⊥ | Checks true | none |
| 1.3(c) reader | two good labels, equal coordinates, θ holds one | equal at time 0; coordinates differ by 0 ≤ 1/P at each step, so equal at time n; last clause fails | Check true | none |
| 1.4 laser | D empty on X = Z = 0, parameters (1, 0, h) | bounds 0 ≤ 1, dim X = 0 ≤ 1, freq = ★(0/0) = 0 ≥ p = 0, reads and loss vacuous: a laser for h = −1; D nonempty: both loss terms ≥ 0 | Check true | none |
| 1.5(c) solving | k = 0; m = 0 | X^0 = 0, kernel dimension 0 ≤ res(m)·h + b·dim X + ε for ε ≥ 0 (h ≥ 0 when m ≥ 1, term 0 when m = 0) | true | none |
| 1.6(b) expansion | one vertex; identity net on Bit; swap net; invariant W; W = {0} in [M] | 0 ≤ 0; variance dim V/2 against edge 0; d²/2 ≤ 100·d²; 2w(1 − w)·dim V against 0; edge = Σ₀/(M(M − 1)) ≥ Σ₀/M², variance ≤ Σ₀/M² + 2(M − 1)·dim V/M² | all four Checks true | none |
| 1.7(b)–(c) | I a point; num(i) = num(j), f_i = −f_j; phases | equality; every echo = v(·)∘(f_i + f_j) = 0; phase(1,0,2) = 2, phase(0,1,2) = 4, phase(1,1,2) = 6 | Checks true; injectivity needed | none |
| 2.8, first inequality | z ≤ x + y; (const_0, const_(1/2), const_1), a = 1 | a·z² ≤ (a·x² + a·z²)/2 + (a²·z² + y²)/2 gives z² ≤ x² + a·z² + y²/a; D ≤ D/4 + D + D/4 true, D ≤ D/2 false | true, middle term needed | none |
| 2.8(a), σ-shift | route | 2gap(A,B) + 2(2gap(B,B∘σ) + 2gap(B∘σ,A∘σ)) = 6gap(A,B) + 4gap(B,B∘σ) | true | none |
| 2.8(c) | F = (const_0, const_1), swap | variance D/2, gap(F, F∘g) = D, gossip constant at const_(1/2): 0 = D/2 − D/2 | equality | none |
| 2.8(d) | const_0, const_1 | shift(Y, 1)_t = ⊤ for t ≤ 1; d² = D exactly | attained | none |
| 2.9(b)(iii)–(iv) | identity seeds; n = 1 | sum of (i): Σ_s edge/2 ≤ var_0 − var_n; both sides 0 for identity seeds; stroll_1 is the identity net | true | none |
| 2.10(a) | f(i) = res(min(i, M))/res(M), n = M | steps 1/res M ≺_d 1; f(M) − f(0) = 1, not ≺_d 1; n = M is not ≼_q 1 | Check true: length bound needed | none |
| 2.10(b) | a = 1/2; a = 1/48, m ≼ L | a^(−m) = 2^m; 1/a ≥ 1 + 2^(−j) gives (1/a)^(2^j) ≥ 2 by `one_add_mul_le_pow`; a^(−m) ≤ 2^(mk) ≤ q^(k·2^r) | true | none |
| 2.11(b) price | swap net and identity net on Bit, F = (const_0, const_1) | D/2 − 100·D and D/2; termwise \|u² − v²\| ≤ \|u − v\|(2u + \|u − v\|) with u² ≤ dim V | true | none |
| 2.12 marks | m = 1; constant marks; k < m in (b) | cuts ⊤, U(1), ⊥; flag = const_1; l = max(0, min(k, m, j)) for k < m (natural subtraction gives 0, the intended bound) | true | none |
| 2.13(a)–(b) | J empty, s = 1 | the only path is nil and the empty sum forces y_nil = 0: game(1, i) = ⊥ although X = ⊤ | Check true: J nonempty needed | none |
| 2.14 sizes | n = L, σ = M | (L·g² + L + 3)·L ≤ 3L²g² = 3t²; (2M′ + 3)^n ≤ 2^((e+n+3)n); start error dim V/res(σ)² ≺_d 1 | true | none |
| 2.15(b), (d) | mild net; S_i = −d(·, Z_i) | var − (var − η)/(2·10⁶) = ρ·var + η/(2·10⁶); (x² + y²)/2 − (x − y)²/4 = ((x + y)/2)² | true | none |
| 3.16(a)–(c), computed tile | U a point, I = Bit, x(0,1) = 1, other values 0 | variance 6/16·D = 3D/8; air 0; land D/4; swap D/2; turn D/2; sky 0; edge of the move D/4 + D/8 = 3D/8; (a) 3D/8 ≤ 35D; (b) 3D/2 = D/2 + D; (c) D/2 ≤ 2D | Check true | none |
| 3.16(d), the tile inequality (headline) | constants; the same tile | 12·600 + 2 = 7,202; 7,202·100 = 720,200 ≤ 10⁶; 4,800 ≤ 2·10⁶; 64 ≤ 10⁶; on the tile 12·avg price = 12·(D/2 − 100D)/2 = −597D and 4·10⁶·3D/8 = 1.5·10⁶·D | true | none |
| 3.17(a) | arithmetic; a lower bound 8·10⁶ instead | 8·10⁶·Ē ≤ V₀/2 from res(k) ≥ 32·10⁶; V₀ ≤ 48R̄ + 32Ē_s; price ≤ 48R̄ − 68Ē_s; with 8·10⁶ only 8·10⁶·Ē ≤ 2V₀ | true | none |
| 3.18(a)–(b) | window sizes; ranks | exponents e_(i+1) = 1 + 2e_i = 2^(i+1) − 1; rank (h − i − 1)(k + 1) + s′ ≤ (h − i)(k + 1) − 1 for s′ < k | true | none |
| 3.18(c) | alarm(0); division by res((1/48)^h) | variance and edge are 0 on a point; c·x ≤ₐ_d 0 with c > 0 and 1 ≼_d c gives x ≤ₐ_d 0 | true | none |
| 3.18(e), Supply (headline) | tickets; height; h₀ = 2^50, n = 3·2^50; n = 0 | 25 + (s + 3)·2^25 ≤ h₀/2^15 + h₀/2^23 ≤ h₀; h ≤ ⌈log₂(n + 1)⌉ ≤ 5L; minimality gives h₀(2^h − 1) < 2n + h₀; h = 2 and 3h₀ = n; h = 0 gives the one-point site | true | none |
| 4.19(b) orthogonality | a = N; N = 6 with u(a) = (−1)^a; N = 4 with J² = −1 | N copies of id; Σ_(z<6) u(2z) = 6·id ≠ 0; 1 + J − 1 − J = 0, 1 − 1 + 1 − 1 = 0, 1 − J − 1 + J = 0 | Checks true: range of a and N a power of 2 needed | none |
| 4.20(a)–(c) | one tap; T = N with a delay 1; lost lanes | res(T)·dim f(U) ≤ res(N)·dim f(U); lane N − 1 wraps to 0; N(x − y) ≤ M²·x and 2L·g² ≤ L·g³ − n·L since g²(g − 2) ≥ n | true | none |
| 4.21, Synchrony (headline) | a = b = 0, n = 1, m = 2, z = 1; I a point | (a − 2nz)m + (b + z)m² + zn² = −4 + 4 + 1 = 1 = z(m − n)²; equality for one context | true | none |
| unit 1.3 (SamplingAndDiscreteFourierAnalysis) | N = 1; N = 2 on ℤ and on ℤ/2; N = 6, ζ = −1 | ζ = 1 and the transform is the identity; (x₀ + x₁, x₀ − x₁), square 2, image {m ≡ n mod 2}; Φ_2(1) = 2 = 0 and the constant 1 has transform 0; Φ_6(−1) = 3, Σ_(z<6) (−1)^(2z) = 6 | true; Φ_N(ζ) = 0 needed | none |
| unit 1.3(iv) | the kernel of `ZMod.dft` | stdAddChar(−(j·k)) is ζ^(jk) for ζ = exp(−2πi/N); 𝓕(𝓕Φ)(j) = N·Φ(−j) is (ii) composed with z ↦ −z | agrees with the library | none |
| unit 2.5(i) | λ = 1, delays 0, 1, T = 2, N = 3; A = s^p − s over 𝔽_p; cyclic N = T = 2, λ = 0; empty index set | C(x₀, x₁) = (x₀, x₀ + x₁, x₁), rank 2 = T·dim A(1)(K); every A(λ) = 0 while ρ = 1 and dim C(K^T) = T; cyclic map (x₀ − x₁, x₁ − x₀) of rank 1 < 2; A(λ) = 0 and the bound reads 0 ≤ 0 (the Lean keeps T ≤ N for this case) | true; non-cyclic times needed | none |
| unit 2.5(ii), (iv) | N = 6, v = u = −1, f = 1, −1 at delays 0, 2, T = 4; A = 1 + s, three points | C is multiplication by 1 − s², rank 4, every R(z) = 1 − (−1)^(2z) = 0, Φ_6(−1) = 3; at most one λ_k is −1, so the sum is ≥ 2 = dim C(K²) | true; Φ_N(v) = 0 needed | none |

**Duplication audit.** Searched the open roadmaps and main for the objects (gossip on flags, solving menus and lasers, expanding nets, the tile move, the strolls, the synchrony property, a transform with values in an abelian group, a convolution with linear-map coefficients) and the pinned libraries for the two new carriers of the units: no other statement of any of them. MetricPoincareInequalities, the closest roadmap, owns the inequalities for finite state spaces and itself names this roadmap as the one that states gossip, consensus and expanding nets on flags; LogVolumesOfLabelledMatricesAndTheirModels §1.1 owns balanced maps and is cited, not restated (1.2(a) states only the existence for dividing sizes, the internal forms and the averaging laws). The overlap facts list no other pull request changing this roadmap, no dropped id and no second adder of §1.3 or §2.5 of SamplingAndDiscreteFourierAnalysis. Ownership against open pull requests was checked through the search of their heads.

Overlap check: read MetricPoincareInequalities, PressureLawsAndTaggedPacketsPartII, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartVI, ActivationOfProjectedProducts (the open list by vocabulary; the two other lists are empty); nothing shared.

**Supplier order.** The dependency check printed `depcheck: 138 roadmaps, 684 edges, 0 problem(s)`: no UPWARD and no CYCLE line. The section check printed `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LogVolumesOfLabelledMatricesAndTheirModels` and `sections: 0 finding(s)`. The five roadmaps of the HyperfiniteLengthCategories family that are cited stand earlier in the merge order; each cited section was opened in that roadmap's accepted design on the board, LogVolumesOfLabelledMatricesAndTheirModels §1.1 at the head of its open pull request. No citation is of a later roadmap; SamplingFromExpandingNetsPartII and the other consumers are named in prose and in the list of consumers only. No gap token and no "must provide" line anywhere in the package.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.5 | accepted design on the board | yes | transfer and the quotation ★ |
| 1.1 | HyperfiniteLengthCategories 3.7 | accepted design on the board | yes | ℕˢ, ℤˢ, ℝˢ and their arithmetic |
| 1.1 | HyperfiniteLengthCategories 3.8 | accepted design on the board | yes | horizonN (a) and testable types (b) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | accepted design on the board | yes | ≼_g, ≺_g, ≤ₐ_g, =ₐ_g in an ordered field and their laws (a)–(b) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | accepted design on the board | yes | scales, v(G), moderate and tiny (d); testable iff \|I\|ₕ ≼_H 1 (e) |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | accepted design on the board | yes | R_G; res on moderate elements, 0 elsewhere, monotone and multiplicative (b) |
| 1.2 | HyperfiniteLengthCategories 2.5 | accepted design on the board | yes | transfer and the quotation ★ |
| 1.2 | HyperfiniteLengthCategories 3.6 | accepted design on the board | yes | internal maps, predicates, internal finiteness, \|A\|ₕ |
| 1.2 | HyperfiniteLengthCategories 3.8 | accepted design on the board | yes | horizonN (a) and testable types (b) |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 1.2 | LogVolumesOfLabelledMatricesAndTheirModels §1.1 | open pull request, head | yes | balanced maps and their closure laws (a) |
| 1.3 | HyperfiniteLengthCategories 3.6 | accepted design on the board | yes | internal maps, predicates, internal finiteness, \|A\|ₕ |
| 1.3 | HyperfiniteLengthCategories 4.9 | accepted design on the board | yes | laws, plots and legal elements |
| 1.3 | HyperfiniteLengthCategories 4.10 | accepted design on the board | yes | legality on internal types |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.9 | accepted design on the board | yes | subobjects, dim; U ≤ V with dim V ≤ dim U gives U = V (c) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the board | yes | maps, images, kernels; rank–nullity on subobjects (c) |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | accepted design on the board | yes | R_G; res on moderate elements, 0 elsewhere, monotone and multiplicative (b) |
| 1.5 | HyperfiniteLengthCategoriesPartII 2.7 | accepted design on the board | yes | legal residue families; small types |
| 1.5 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the board | yes | maps, images, kernels; rank–nullity on subobjects (c) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | accepted design on the board | yes | Πₕ, eval, single, pi |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | accepted design on the board | yes | codiag, hyperfinite sums, copi, joins (d) |
| 1.6 | HyperfiniteLengthCategories 3.6 | accepted design on the board | yes | internal maps, predicates, internal finiteness, \|A\|ₕ |
| 1.6 | HyperfiniteLengthCategories 3.8 | accepted design on the board | yes | horizonN (a) and testable types (b) |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.1 | accepted design on the board | yes | ≼_g, ≺_g, ≤ₐ_g, =ₐ_g in an ordered field and their laws (a)–(b) |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 1.6 | HyperfiniteLengthCategoriesPartII 5.14 | accepted design on the board | yes | internal permutations form a group (f) |
| 1.6 | HyperfiniteLengthCategoriesPartIV 1.2 | accepted design on the board | yes | flags, cuts, within [a, b], const_a |
| 1.6 | HyperfiniteLengthCategoriesPartVI 3.10 | accepted design on the board | yes | d of two flags; d² = pair + pair − 2pair (b) |
| 1.7 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 1.7 | HyperfiniteLengthCategoriesPartII 5.14 | accepted design on the board | yes | internal permutations form a group (f) |
| 1.7 | HyperfiniteLengthCategoriesPartIII 4.16 | accepted design on the board | yes | codiag, hyperfinite sums, copi, joins (d) |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 2.8 | HyperfiniteLengthCategoriesPartII 5.14 | accepted design on the board | yes | internal permutations form a group (f) |
| 2.8 | HyperfiniteLengthCategoriesPartIV 3.8 | accepted design on the board | yes | frames and codes; order read on codes at positive mass (c) |
| 2.8 | HyperfiniteLengthCategoriesPartIV 3.9 | accepted design on the board | yes | the joint frame of two flags |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.12 | accepted design on the board | yes | d² on one frame and d² ≤ res(b)²·dim V (d) |
| 2.8 | HyperfiniteLengthCategoriesPartVI 4.13 | accepted design on the board | yes | pseudometric and triangle inequality (a); mid and CN (b) |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.13 | accepted design on the board | yes | telescoping and exact ascent and descent (e) |
| 2.9 | HyperfiniteLengthCategoriesPartII 5.14 | accepted design on the board | yes | internal permutations form a group (f) |
| 2.10 | HyperfiniteLengthCategoriesPartII 1.1 | accepted design on the board | yes | ≼_g, ≺_g, ≤ₐ_g, =ₐ_g in an ordered field and their laws (a)–(b) |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | accepted design on the board | yes | R_G; res on moderate elements, 0 elsewhere, monotone and multiplicative (b) |
| 2.10 | HyperfiniteLengthCategoriesPartII 3.8 | accepted design on the board | yes | maxima attained on nonempty testable types (e) |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.13 | accepted design on the board | yes | telescoping and exact ascent and descent (e) |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the board | yes | maps, images, kernels; rank–nullity on subobjects (c) |
| 2.11 | HyperfiniteLengthCategoriesPartIV 2.6 | accepted design on the board | yes | layer lifts |
| 2.11 | HyperfiniteLengthCategoriesPartIV 3.10 | accepted design on the board | yes | moments and the pairing |
| 2.11 | HyperfiniteLengthCategoriesPartIV 3.11 | accepted design on the board | yes | feed(X, f, Y)_t = f(X_t) ⊔ Y_t (d) |
| 2.11 | HyperfiniteLengthCategoriesPartVI 3.10 | accepted design on the board | yes | d of two flags; d² = pair + pair − 2pair (b) |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 2.12 | HyperfiniteLengthCategoriesPartIV 1.2 | accepted design on the board | yes | flags, cuts, within [a, b], const_a |
| 2.12 | HyperfiniteLengthCategoriesPartIV 1.4 | accepted design on the board | yes | span and its join criterion (a); cuts of X + Y, shift, scale (d) |
| 2.13 | HyperfiniteLengthCategories 3.6 | accepted design on the board | yes | internal maps, predicates, internal finiteness, \|A\|ₕ |
| 2.13 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 2.13 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the board | yes | maps, images, kernels; rank–nullity on subobjects (c) |
| 2.13 | HyperfiniteLengthCategoriesPartIII 4.15 | accepted design on the board | yes | Πₕ, eval, single, pi |
| 2.13 | HyperfiniteLengthCategoriesPartIII 4.16 | accepted design on the board | yes | codiag, hyperfinite sums, copi, joins (d) |
| 2.14 | HyperfiniteLengthCategoriesPartII 4.13 | accepted design on the board | yes | telescoping and exact ascent and descent (e) |
| 2.14 | HyperfiniteLengthCategoriesPartIII 3.9 | accepted design on the board | yes | subobjects, dim; U ≤ V with dim V ≤ dim U gives U = V (c) |
| 2.14 | HyperfiniteLengthCategoriesPartIV 1.4 | accepted design on the board | yes | span and its join criterion (a); cuts of X + Y, shift, scale (d) |
| 2.15 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 2.15 | HyperfiniteLengthCategoriesPartII 4.13 | accepted design on the board | yes | telescoping and exact ascent and descent (e) |
| 3.17 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 4.19 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 4.19 | HyperfiniteLengthCategoriesPartII 5.14 | accepted design on the board | yes | internal permutations form a group (f) |
| 4.19 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the board | yes | maps, images, kernels; rank–nullity on subobjects (c) |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.15 | accepted design on the board | yes | Πₕ, eval, single, pi |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.16 | accepted design on the board | yes | codiag, hyperfinite sums, copi, joins (d) |
| 4.19 | HyperfiniteLengthCategoriesPartIII 4.17 | accepted design on the board | yes | dim Π_i A_i = Σ_i dim A_i (d) |
| 4.19 | HyperfiniteLengthCategoriesPartIII 5.18 | accepted design on the board | yes | sums along internal bijections (d); 2^b copies keep the kernel (e) |
| 4.19 | HyperfiniteLengthCategoriesPartIII 5.19 | accepted design on the board | yes | peeling (b) and triangular rank (c) |
| 4.20 | HyperfiniteLengthCategoriesPartII 2.6 | accepted design on the board | yes | R_G; res on moderate elements, 0 elsewhere, monotone and multiplicative (b) |
| 4.20 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |
| 4.20 | HyperfiniteLengthCategoriesPartIII 3.12 | accepted design on the board | yes | maps, images, kernels; rank–nullity on subobjects (c) |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.15 | accepted design on the board | yes | Πₕ, eval, single, pi |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.16 | accepted design on the board | yes | codiag, hyperfinite sums, copi, joins (d) |
| 4.20 | HyperfiniteLengthCategoriesPartIII 4.17 | accepted design on the board | yes | dim Π_i A_i = Σ_i dim A_i (d) |
| 4.20 | HyperfiniteLengthCategoriesPartIII 5.19 | accepted design on the board | yes | peeling (b) and triangular rank (c) |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.12 | accepted design on the board | yes | [n] small for moderate n (a); sums (b); reindexing (c); avg and its product rule (d) |

All 81 citations resolve to a section that exists and states what the citing section uses. The comparison-only citations were opened as well: MetricPoincareInequalities §§1.1(a), 1.3(a), 2.4, 2.5, 2.6 (with its (b), (c), (f)), 2.7, 3.8, 3.9(c)(iii) (K′ and k ≥ 8K′ as the Comparison of 3.17 says), 4.11 (the balanced replacement product) and 4.12 at the head of its open pull request; ExpanderConstructions §§2.2, 3.1, 3.2 and 4.1, ConvolutionLayersAdjointsAndSpectra §2.1 and SamplingAndDiscreteFourierAnalysis Conventions and §§1.1, 1.2 and 2.1 on main.

**The two supplier additions.** SamplingAndDiscreteFourierAnalysis is on main; its Layer 1 ends with §1.2 and its Layer 2 with §2.4, so the units take the next free ids 1.3 and 2.5, as `additions.json` records, and the supplier's README cites neither id after a bare section sign (its only "1.3" is a lemma number of a source). Each unit has the form of the supplier's units (a `###` heading, statement, Route, Checks, `*Needs:*`), is stated at the supplier's generality (any N ≥ 1 and any abelian group with Φ_N(ζ) = 0; any field, any λ, and modules of finite length), carries no record line, no gap and no source line, and derives its statement from the Mathlib declarations its needs line names (all opened, above) and, for §2.5(ii), from §1.3(ii). I recomputed every Check of both units (rows above). The five declarations elaborate at the end of the supplier's file and change none of its lines. Neither statement is in Mathlib, Tau Ceti or another roadmap: Mathlib's `ZMod.dft` is for complex vector spaces only, and §1.3(iv) says how the unit specialises to it.

**Completeness.** Each of the 21 sections has its hypotheses in the statement, a `*Needs:*` line, a Status and a Locator; each layer ends with Examples and Dependencies. Every Check was evaluated (the rows above cover the sampled sections, the headlines and the rest of the layers) and each one distinguishes the statement from a named wrong variant. The organisation is the roadmap's own: objects and contracts, the calculus on flags, the supply theorem, synchrony, and the order inside each layer is forced by the needs (2.9 needs 2.8; 2.14 needs 2.12 and 2.13; 2.15 needs 2.9–2.11 and 2.14; 3.17 needs 3.16; 3.18 needs 3.17; 4.20 needs 4.19; 4.21 needs 4.20). No machine path, pull-request number, date or hand-off note in the README, the units or the Lean files. `metadata.toml` has topic math.CO with `core = true`, which fits a roadmap of combinatorics (expanding families of permutations).

Downstream use: Supply (3.18(e); the statement SamplingFromExpandingNetsPartII and ExtractionOfGaussianFlags take from this roadmap), 7 clauses: fast clock → 1.1; object V of a length category with dim V ≼_d 1 → HyperfiniteLengthCategoriesPartIII §3.9 and HyperfiniteLengthCategoriesPartII §1.1; Port(c, V) → 1.6(c); slim type A → 1.2(c); site (slim vertices, tiny seeds) → 3.18(e) with 1.2(c); expanding at d → 1.6(b) with HyperfiniteLengthCategoriesPartVI §3.10; balanced internal map → 1.2(a) with LogVolumesOfLabelledMatricesAndTheirModels §1.1.

Downstream use: Synchrony (4.21; used by ObstructionToMixingPartIII and SamplingFromExpandingNetsPartII), 8 clauses: clock and N → 1.1; beats u, v → 1.3(a); small I and legal f → HyperfiniteLengthCategoriesPartII §2.7 and HyperfiniteLengthCategories §4.10; locking and u-stable U → 1.3(a); injective internal num with values ≼_q 1 → HyperfiniteLengthCategories §3.6 and HyperfiniteLengthCategoriesPartII §1.1; echo and phase → 1.7(b); residue averages over [N] → HyperfiniteLengthCategoriesPartII §4.12; ≤ₐ_d → HyperfiniteLengthCategoriesPartII §1.1.

Downstream use: the sampling property (1.7(a), the definition that SamplingFromExpandingNetsPartII proves), 6 clauses: fast clock, Port, dim V ≼_d 1 → 1.1, 1.6; I and D of power-of-2 cardinality ≼_q 1 → HyperfiniteLengthCategories §3.6; P and ε → HyperfiniteLengthCategoriesPartII §§1.1 and 2.6; [q^a] small → HyperfiniteLengthCategoriesPartII §4.12; menu → 1.5(b); solves → 1.5(c) with rigs and lasers of 1.4 and readers of 1.3(c).

In Lean, none of the three can be written at the pins (the carriers are absent, as above), so no trial statement could be written; the module docstring's reason is correct against the suppliers as they are now, none of which is in a library.

**Copyright, licences and scope.** The README's Comparison lines were set beside the manuscript at each of the 9 locators above, and its definitions and commentary beside the library's docstrings and declarations in 14 places (Clock, Beat, Screen, Reads, Rig, Laser, Menu, Menu.Solves, Expands, Port, Sampling, Synchrony, Zig.bound, Block). The README shares with them the formulas, the constants and the standard names, and no run of prose: the library's docstrings are short notes in another register, and the manuscript's sentences are not followed clause by clause. The route of unit §2.5(i) uses the triangular filtration that the manuscript's paragraph on p. 346 also uses, written here with images W_m and in its own words; an argument is nobody's property. Arrangement: the library has no table of contents; its 29 files do not map one to one onto the 21 sections (Rig feeds three sections, Price, Marks, Decouple and Fourier two each, four sections draw on three or more files), and the manuscript's §11.1 is not followed (its order is lower bound, families, proof; the layers here are objects, calculus, supply, synchrony). No table, figure or list is taken over. `Suggested.lean` declares nothing, and the five declarations of the units have no counterpart in the library read.

Source independence: 23 passages compared with 2 sources, none shared; largest share OAI26lib, 21 of 34 locator lines (OAI26TSF has 13); contents compared with OAI26lib's files of SAM and with OAI26TSF §11.1: independent.

Research link: Supply and Synchrony are tools of the sampling theorem (OAI26TSF Theorem 11.6; OpenAI, 2026), a step of that collection's formal proofs of finiteness of Tate–Shafarevich groups and of rank equal to order of vanishing for elliptic curves; rests on the README's Summary and on OAI26TSF §11.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the three headlines are declarations of the OpenAI collection (Port.supply, synchrony, Zig.bound, read at the manifest's commit). The field is mathematics (combinatorics, nonstandard analysis); no cited author is the pull request's author.

Filed text: 21 sections compared, with the notation paragraph, the two additions, "Why it matters for the library" and "Known sources" (board issue 41558); departures: none. Section 18(d) of the filed text is carried as corrected by finding F01 of the second design review: the added hypothesis, testable decks of length h(k + 1) over the dice, is an instance argument of `expands` in SAM/Climb.lean, which I read, and the same hypothesis in (c) is what its average presupposes. The testable trails of 2.9 make explicit the filed standing convention that averages are over testable nonempty types. The filed counts of random trials (sections 16 and 20) are not restated, their worked instances are (the computed tile; A = s^p − s; the case N = 6); the filed mentions of MetricPoincareInequalities, SamplingAndDiscreteFourierAnalysis and ExpanderConstructions on Needs lines are carried as Comparison lines, as the filed text itself says no section of them is applied. The filed citations of the HyperfiniteLengthCategories family follow that family's section ids (section N of layer L is L.N), as the Conventions say.

## Not verifiable

- The READMEs of the HyperfiniteLengthCategories family at the package stage: none is in this checkout and none is listed as a package under review, so the 80 citations of the family were resolved against the accepted designs on the board. Their section ids are the ones the family publishes; a later change of an id there would have to be followed here.
- The 21 sections were compared with the library's text, not with a build: nothing of the library was compiled here, and "none of the files named contains sorry" was checked by reading the 29 files of SAM, not their imports.
- Statements of the library were compared field by field for the declarations listed under the sample; for the other declarations of the Locator lines (among them those of Balance, Deck, Bits, Marks, Unroll, Cast, Tower, Lead and Sync) only the names and the absence of `sorry` were checked, and the mathematics was recomputed from the README.

Automatic checks set aside as false positives: the five leads "no roadmap HyperfiniteLengthCategories… on main or in an open pull request" (the roadmaps are accepted designs on the board, earlier in the merge order) and the lead "SamplingAndDiscreteFourierAnalysis has no 2.5" (§2.5 is the unit this package adds).

## Source issues

- none

## For the human reviewers

- Licence: the roadmap restates, in its own words, definitions and statements of the Lean library of openai/math (Apache-2.0; the filed text records that the licence's copyright placeholder is not filled in and that the Lean files carry no copyright line). See `sources.toml`, OAI26lib.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "08eb0ae1d9b487434147c974e406a2ade28df49f", "job": "REV-PKG-SamplingFromExpandingNets", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
