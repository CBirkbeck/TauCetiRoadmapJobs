<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39930#issuecomment-7877828406 -->
Review (claude) of 7a0f64d

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: lattice theory and measure theory. The meet-of-joins formula, the sorting inequality of exponent 2, the convergence theorems and the square defect are carried only by LSABC26, an unrefereed GitHub Lean repository. Checked again against maintainers' decision 1: it names another repository, which LSABC26 says it rewrites; the 814 texts of that release held here contain none of these notions. The Lovász extension is refereed (cited through MatroidOptimization §4.2; venue not verified here). The author matches no source author.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 30 passages compared with 1 source (5 files of it), none copied; largest share LSABC26, 16 of 16 source notes; contents compared with the section headings of its files Basic.lean, Lovasz.lean, Metric.lean and Sum.lean: independent.

**Research link:** 5.3 recovers the Lovász extension of a set function as MatroidOptimization §4.2 states it after Bach's monograph; the other headlines are the calculus of filtrations that LSABC26 (Sernau after Alpöge et al., 2026) uses for filtrations of modules with a real rank. Rests on the README, MatroidOptimization §4.2 and the docstrings of LSABC26, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline but the Lovász extension is carried only by an unrefereed Lean repository that no maintainers' decision names. The design is accepted: the one finding of the first round and its three small corrections and two format notes are repaired, and a fresh pass over all sixteen sections, with every statement and Check recomputed and every cited source declaration, supplier section and Mathlib declaration opened, found no false statement and no unsupported one. There are three small corrections and two format notes, none blocking; the package stage applies them.

## Repairs of the first round

- **F01 (P2), the route of 1.4(b) at the point (−A, −A): repaired.** The route now reads "For abs(a) ≤ A it vanishes at every b other than b = a = −A, as x_a and (x^A)_b are then comparable in the right order; at that single point it is val(⊤) − val(x_(−A)), which may be positive, so its integral over b is 0." I recomputed it on the subspaces of K² with three lines: over 45 two-step filtrations, A ∈ {0, 1/2, 1} and a on a quarter-integer grid, the gap is nonzero for abs(a) ≤ A at 42 grid points, every one of them a = b = −A, and `∫ G_(x,x^A)(a, b) db = (abs(a) − A)⁺·τ_x(a)` in all 2295 cases.
- **C01, the squeeze in the route of 1.2(b): repaired.** It now ends "So the measurable function abs(a)·τ_s(a) is at most abs(a)·(τ_x(a) + τ_y(a)) for almost every a, and the latter is integrable by (a) for x and y; hence abs(a)·τ_s(a) is integrable (Mathlib `MeasureTheory.Integrable.mono'`)", and the exponential case names w(a) = a, g(a) = abs(a)·e^(C − abs(a)) and R = 0.
- **C02, the Needs line of 4.2: repaired**, and the same omission repaired in 1.1 and 2.3. The line of 4.2 reads "ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.2, 3.3, 7.1, 7.2 and 8.1", that of 1.1 has §3.1, that of 2.3 has §§5.1 and 5.3; the Dependencies paragraphs and the plan agree with them (I compared the sixteen Needs lines with the plan's prerequisites: no difference). The pattern is not exhausted: see C02 below.
- **C03, the flag example of 5.1: repaired.** It reads "equal to 𝔽₂² for a ≤ 1, to a line for 1 < a ≤ 4 and to 0 after has ID_val = 1·2 + 3·1 = 5"; the source's docstring has the levels 2 and 5 and the mean 7 (LSABC26, RealFiltration/Basic.lean, the structure RealFiltration). 5.1(a) gives 1·2 + (4 − 1)·1 = 5 and the rank measure (mass 1 at 1 and at 4) gives 1 + 4 = 5.
- **N01, the route of 1.3(b): repaired.** It reads "at most rd(x_c, y_c) ≤ τ_x(c) + τ_y(c), which is integrable by 1.2(c)".
- **N02, 5.1(b) holds by unfolding: nothing to change at this stage**; it stays a README rule and is carried forward as N02 below.
- The sentence of the Downstream consumers that the repair rewrote ("the steps of its outline from the Gaussian model to the Witt vanishing theorem") agrees with the source: its file on filtrations of a rank module says steps 3 to 8, and the outline of its README has the Gaussian model as step 3 and the Witt vanishing theorem as step 8.

## C01 — "The first moment as rank" names as the rank of the shift lattice what is its val

In the Summary ("with the levelwise order and the first moment as rank", line 12) and again under Scope and ownership (line 479), the shift lattice of filtrations is described with the first moment as its rank. In this README's own Conventions a shift lattice has "a real rank" with `val(shift_s a) = val(a) + s·rank`, and the route of 3.2 uses `rank^(1/2)·d(F_n, o)`. In LatticeSystemsWithRealScalingAndPlaces §2.4 the first moment is the val of that lattice and its rank is the total rank c = val(⊤): for const_e, val = c·e while rank = c. A reader who takes the sentence with the Conventions gets a wrong constant in 3.2.

Smallest change, in both places: "with the levelwise order, the first moment as val and val(⊤) as rank".

## C02 — Three Needs lines omit the supplier sections that define objects named in their statements

The repair added §5.1 to the Needs of 2.3 because its statement names the distance d. The same holds elsewhere. The statement of 5.3(a) names m and M, defined in ContinuousRankLatticesAndFiltrations §4.3, and the convolution of its §7.1; its Needs line (line 439) has neither. The statements of 3.1 and 3.3 name d, and their Needs lines (lines 228 and 267) lack §5.1. No scheduling edge is lost, since 4.2, 1.4 and 3.2 carry these sections, so this is a matter of the lines saying what the statements use.

Smallest change: add §§4.3 and 7.1 to the Needs of 5.3, and §5.1 to those of 3.1 and 3.3, with the matching words in the Dependencies of Layers 3 and 5 and in the plan.

## C03 — The source note of 5.1 calls the source's maps lattice maps, and they are order maps

The note after 5.1 (line 400) says that in the source "maps are 1-Lipschitz bounded lattice maps". The source's construction takes a bounded order homomorphism, that is a monotone map preserving ⊤ and ⊥, with a 1-Lipschitz hypothesis; it does not ask for ⊔ or ⊓ to be preserved (LSABC26, RealFiltration/Basic.lean, RealFiltration.mapLipschitz and RealFiltration.lovasz_mapLipschitz). The difference matters to a reader comparing 5.1(b) with the source: 5.1(b) is stated for any map with f(⊤) = ⊤ and f(⊥) = ⊥, which is wider than the source's class, not narrower than a class of lattice maps.

Smallest change: "maps are monotone 1-Lipschitz maps preserving ⊤ and ⊥".

## N01 — The convention on formal statements does not say how 5.3(b) is stated

The Conventions list three roadmaps whose definitions the Lean file restates. 5.3(b) also needs the Lovász extension, which MatroidOptimization declares in its own Lean file as a function of `Finset α → ℝ`; neither the pinned Tau Ceti nor the pinned Mathlib has it. And `Finset α` has no complete-lattice instance at the pin (Mathlib `Fintype.toCompleteLattice`, in `Data/Fintype/Order.lean`, is an abbreviation and not an instance). At the package stage, add MatroidOptimization to that sentence and say which carrier the subsets of α take.

## N02 — 5.1(b) holds by unfolding the two definitions

Carried forward from the first round: the two integrands of 5.1(b) agree term by term once f(⊤) = ⊤, so it stays in the README as a rule of the calculus and is not stated in the Lean file.

## Supplier citations

CRLF = ContinuousRankLatticesAndFiltrations, read at the head of its open new-roadmap pull request; CRLF3 = ContinuousRankLatticesAndFiltrationsPartIII, read in its accepted package on the board; LS = LatticeSystemsWithRealScalingAndPlaces, read at the head of its open new-roadmap pull request; MatroidOptimization is on main. All were opened again this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CRLF §1.1 | yes | yes | (ii) strict monotonicity; val ≥ 0 |
| 1.1 | CRLF §1.2 | yes | yes | (b) rd is a metric, so limits are unique |
| 1.1 | CRLF §1.3 | yes | yes | (b) meets of codirected sets, val the infimum |
| 1.1 | CRLF §3.1 | yes | yes | condition (2) |
| 1.1 | CRLF3 §2.2 | yes | yes | (a) rd of comparable elements; (g) convergence through val |
| 1.2 | CRLF §1.1 | yes | yes | val(⊥) = 0, strict monotonicity |
| 1.2 | CRLF §1.3 | yes | yes | (b) |
| 1.2 | CRLF §3.1 | yes | yes | conditions (1)–(6) as numbered there |
| 1.2 | CRLF3 §2.3 | yes | yes | (b) val(a ⊔ b) ≤ val(a) + val(b) when val(⊥) = 0 |
| 1.3 | CRLF §1.2 | yes | yes | (a) rel moves by at most rd; (b) triangle inequality |
| 1.3 | CRLF §5.1 | yes | yes | I(x, y, r) at r = 0 |
| 1.3 | CRLF §5.2 | yes | yes | ∫ rd(x_a, y_a) da ≤ val(⊤)^(1/2)·d(x, y) |
| 1.3 | CRLF3 §2.1 | yes | yes | (e) |
| 1.4 | CRLF §1.2 | yes | yes | (a) |
| 1.4 | CRLF §3.3 | yes | yes | (b) the truncation, with the same three ranges |
| 1.4 | CRLF §5.1 | yes | yes | the definition of d through I; (b) |
| 2.1 | CRLF3 §1.1 | yes | yes | (a) at (x, x ⊔ y, y, y) gives d(x ⊓ y, y) ≤ d(x, x ⊔ y) |
| 2.2 | LS §1.1 | yes | yes | shifts preserve ⊓, ⊔ and rel |
| 2.2 | LS §1.2 | yes | yes | (b) ρ_FG integrable on (0, ∞) |
| 2.2 | LS §1.4 | yes | yes | d² = 2∫_0^∞ (ρ_FG + ρ_GF) |
| 2.2 | LS §1.5 | yes | yes | (a); its inequality is the case F′ = G′ |
| 2.2 | CRLF §1.1 | yes | yes | (i), (ii) |
| 2.2 | CRLF3 §2.1 | yes | yes | (h), arguments in the order (a, a′, b, b′) |
| 2.3 | LS §2.4 | yes | yes | (a) pointwise order and operations; (b) L² points are 𝔉(L), distance d |
| 2.3 | CRLF3 §1.1 | yes | yes | (a), (b) |
| 2.3 | CRLF §5.1 | yes | yes | d |
| 2.3 | CRLF §5.3 | yes | yes | d is a metric |
| 3.1 | CRLF §1.2 | yes | yes | (a) continuity of rel; (c) the order is closed |
| 3.1 | CRLF3 §2.1 | yes | yes | (e) |
| 3.1 | LS §1.5 | yes | yes | (a) |
| 3.1 | LS §2.4 | yes | yes | (a), (b) |
| 3.2 | LS §1.1 | yes | yes | val(base) = 0; shifts are order automorphisms preserving rd |
| 3.2 | LS §1.2 | yes | yes | definition of L² points; (b) |
| 3.2 | LS §1.4 | yes | yes | (d) rd ≤ rank^(1/2)·d |
| 3.2 | CRLF §1.1 | yes | yes | (iii), (iv) |
| 3.2 | CRLF §1.2 | yes | yes | (a) |
| 3.2 | CRLF §1.3 | yes | yes | (a) |
| 3.3 | LS §2.4 | yes | yes | the elements of the shift lattice, base const_0, val = m, rank = val(⊤) |
| 3.3 | CRLF §1.3 | yes | yes | (d) |
| 3.3 | CRLF §3.1 | yes | yes | condition (2) |
| 4.1 | CRLF §1.2 | yes | yes | (b) |
| 4.1 | CRLF §3.3 | yes | yes | (b) shift_c = (s ↦ s + c)∘x |
| 4.1 | CRLF §4.3 | yes | yes | (a); the definitions of m and M |
| 4.1 | CRLF §4.4 | yes | yes | image measures |
| 4.1 | CRLF §5.1 | yes | yes | (c) |
| 4.1 | CRLF3 §2.2 | yes | yes | (a) |
| 4.2 | CRLF §1.3 | yes | yes | (d) joins distribute over codirected meets |
| 4.2 | CRLF §3.1 | yes | yes | condition (2) |
| 4.2 | CRLF §3.2 | yes | yes | shift_c(x) is an L² filtration |
| 4.2 | CRLF §3.3 | yes | yes | (b) (t·x)_a = x_(a/t) |
| 4.2 | CRLF §7.1 | yes | yes | the formula of the convolution |
| 4.2 | CRLF §7.2 | yes | yes | (b); (c) for the remark |
| 4.2 | CRLF §8.1 | yes | yes | (d) |
| 4.2 | CRLF3 §2.2 | yes | yes | (c), with the hypothesis (a ⊔ c) ⊓ b ≤ c ≤ a ⊔ b |
| 4.3 | CRLF §3.1 | yes | yes | condition (2) |
| 4.3 | CRLF §7.1 | yes | yes | the formula |
| 5.1 | CRLF Layer 8 | yes | yes | ID_deg is defined in the layer's opening text, in no section |
| 5.1 | CRLF §3.2 | yes | yes | finite-step filtrations with levels and values |
| 5.1 | CRLF §3.3 | yes | yes | (b) |
| 5.1 | CRLF §3.4 | yes | yes | images under maps of controlled rank |
| 5.2 | CRLF Layer 8 | yes | yes | ID_deg |
| 5.3 | CRLF §1.1 | yes | yes | definition |
| 5.3 | CRLF §1.4 | yes | yes | (b) |
| 5.3 | CRLF §3.1 | yes | yes | conditions (2)–(4) |
| 5.3 | CRLF §3.2 | yes | yes | finite-step filtrations, 1_S, shifts |
| 5.3 | CRLF §3.3 | yes | yes | dilations |
| 5.3 | CRLF §4.2 | yes | yes | uniqueness of ν |
| 5.3 | CRLF §5.1 | yes | yes | (b) |
| 5.3 | MatroidOptimization §4.2 | yes, on main | yes | the same sum over the values of w, and the rules for indicators, w + c, c·w and f |

No section relies on a result named only in prose, and no supplier gap is declared or hidden. 2.2 and 3.2, which belong to the theory of shift lattices, are stated here with a sentence naming LatticeSystemsWithRealScalingAndPlaces Layers 1 and 2 as their place, which is the rule for a supplier that is still a pull request.

## Verified sound

**Principles.** No route-specific shortcut (2.1 holds in any lattice with a pseudometric, 2.2 and 3.2 in every shift lattice, Layer 5 for arbitrary functions). Nothing is planned again. Supply runs one way. No algorithm, no copied passage, no machine path, no pull-request number, no gap in the README or the plan.

**Sources: the sample (all fifteen targets) and 3.3.** I read the four cited files of LSABC26 at the commit of the manifest, and the file named under the downstream consumers. Each of the 62 declarations cited by name is in the file the README names, and the instances cited by description are there (the sorting instance of exponent 2 and the completeness instance in Metric.lean, the lattice of filtrations in Basic.lean, the sum in Sum.lean). Hypotheses compared: the structure of filtrations has the fields of 1.2(a); the integrability criterion has the continuous weight, the integrable bound and the radius; the squeeze is assumed there at every level, and the README's almost-everywhere form is proved by its own route; Markov has b ≤ a; the truncation formula and the bound 4·exp(C − R) are as in 1.4; the three rules of 2.1 are stated there for metric spaces, as the README says; dominated convergence there is the particular case of 3.1; monotone convergence assumes a bounded range; the six-term identity has the two shears of 4.1(a); the sum is defined there by the meet of joins and bounded through the dilations by 2; leastness is proved there by means, as the README says; the shift rule assumes integrability; monotonicity in the function assumes agreement at ⊥ and ⊤. The source's remark that the sum is not associative supports the convention on convolution. No locator was flagged as unverified.

**Adversarial table.** Values computed this round; v = val(⊤). "K², three lines" is the lattice {0, ℓ₁, ℓ₂, ℓ₃, K²} with the dimension, on which I ran exact rational computations over the 45 filtrations with one line and two jumps in {−1, −1/2, 0, 1/2, 1}.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a)–(d) | chain [0, 1], s = 1, 1/2, 0 for a < 0, = 0, > 0; level sets | ⨅_(b<0) s_b = 1 ≠ 1/2; limits [X ≥ a] and [X > a] at distance P(X = a) | hold; (d) fails without left-continuity | none |
| 1.2(a) | two-element lattice, const_c; the constant family ⊤ | ∫ abs(a)·τ = v·c²/2, at c = 2: 2v, and 2·2v = 4v = v·2²; constant ⊤ has τ = v on (0, ∞) | holds; conditions (3), (4) follow | none |
| 1.2(b), (c) | subsets of {1, 2, 3}, w = (1, 2, 3), X = (3/2, −2, 1/2); modularity for a ≤ 0 | 9/4 + 8 + 3/4 = 11 on both sides; v − val(x ⊓ y) ≤ (v − val x) + (v − val y) since val(x ⊔ y) ≤ v | hold | none |
| 1.3(a) | χ = val, const_c and const_0; χ = u^(1/3), x_a = a^(−5/2) | c·v; abs(c)·v = v^(1/2)·abs(c)·v^(1/2); a^(−5/6) not integrable | hold | none |
| 1.3(b) | const_1, const_0, b → 0 and b = 0 | v·(1 − b) → v = ∫ rel; 0 at b = 0 | holds, sharp | none |
| 1.4(a) | const_1, const_0; K², three lines, all 2025 pairs | G = v on 0 < b < a ≤ 1, 2∫G = v; 2∫G = ∫ (s − t)² dν in 2025 of 2025 pairs | holds; orientation pinned | none |
| 1.4(b) | K², three lines, A ∈ {0, 1/2, 1} | 2295 of 2295 cases equal; 42 nonzero gaps with abs(a) ≤ A, all at a = b = −A | holds; repaired route true | none |
| 1.4 Check | C = 7/10, A = 13/10 | ∫ (abs(a) − A)⁺·e^(C − abs(a)) da = 2e^(−3/5) = 1.09762 | holds | none |
| 2.1(a), (b) | quadruples (x, z, y, y), (x, x, y, x), (x, x ⊓ y, x ⊓ y, y); subsets of {1, 2} | 1 + 1 = 2 against 4 for the count; 1 + 1 = 2 for its square root | hold | none |
| 2.1(c) | projection of ℝ² onto the diagonal at (1, 0), (0, 1) | φ(x ⊔ y) = (1, 1), φx ⊔ φy = (1/2, 1/2), d(φx, φy) = 0 < √2 | hypothesis needed | none |
| 2.2 | ℝ with f = 0, g = 3, f′ = 2, g′ = 1; F′ = G′; rank 0 | 1 + 1 ≤ 4 + 4; reduces to LS §1.5(a); one L² point | holds | none |
| 2.3 | K², three lines, 600 random quadruples; two lines with normalised dimension | 0 violations of the inequality, 0 failures of Pythagoras; 1/2 + 1/2 = 1; 1 ≤ 2^(1 − p/2) fails for p > 2 | holds; exponent sharp | none |
| 3.1 | X_n = n·1_([0, 1/n²]); truncations | E[X_n²] = 1; E[(sup X_n)²] = Σ (2n + 1)/(n + 1)² = ∞; x^A between const_0 ⊓ x and const_0 ⊔ x at every level | holds; domination needed | none |
| 3.2 | ℝ with F_n = n; min(X, n) with P(X ≥ a) = a^(−2); decreasing case | d = n; val = 2 − 1/n, d² = 1 + 2·log n; val(F_n) ≥ −rank^(1/2)·d and F ≤ ⨅ shift_s(F_n) = shift_s(F) | holds; both hypotheses needed | none |
| 3.3 | const_(−1/n); the squeeze between x_0 and the bound of 3.2 | levelwise join ⊤ on a < 0, ⊥ on a ≥ 0; regularised value at 0 is ⊤ | holds; regularisation needed | none |
| 4.1(a) | K², three lines: 400 random triples on a quarter-integer grid; 300 triples integrated | identity at 115600 of 115600 points, T never negative; Q = ∫T in 300 of 300, e.g. 3 = 3 | holds at every point | none |
| 4.1(b), (c) | algebra of M; 200 triples and t ∈ {−1/2, 1/2, 1} | both sides of (b) expand to the same six terms; (c) in 600 of 600 cases | hold | none |
| 4.2 | K², three lines: all 2025 pairs at 25 levels; T at z = x ∗ y on 150 pairs; two lines; one line twice; X and −X | meet of joins equals the base's formula in 50625 of 50625 cases; T = 0 at 43350 of 43350 points; K², K², 0 at c = 1/2, 1, 5/4; ℓ, ℓ, 0 at c = 1, 2, 9/4; ⊤ at c = 0 | holds on a non-distributive lattice | none |
| 4.3(a)–(d) | x = y = const_0 with const_1 and const_(−1); f collapsing the lines of K² | const_1 fails the upper inclusion at level 1, const_(−1) the lower at a = b = 0; f((x ∗ y)_1) = K², (u ∗ v)_1 = ℓ₁ | hold; hypotheses needed | none |
| 5.1(a)–(d) | levels 1 < 4 in 𝔽₂²; levels −1 < 1 with deg(K²) = 1, deg(ℓ) = 2; inclusion [0, 1] → [0, 2] | 1·2 + 3·1 = 5; −1 + 4 = 3 = 2 + 1; 1 against a divergent integral of −1 | hold | none |
| 5.2(a)–(c) | deg′ = 1 off ⊥ at const_(−1); spikes on the uniform variable | 0 against −1; n·(1/n) = 1 with deg_n → 0 pointwise | hold | none |
| 5.3(a) | w = (1, 2), X = (0, 1), Y = (2, 0); the meet over a of {a ≤ X_i} ∪ {c − a ≤ Y_i}; α empty | 4 + 2 = 6; i is excluded exactly when X_i < c − Y_i; one function, one filtration | holds | none |
| 5.3(b) | {1, 2}, χ = 1 on singletons, at (2, 0), (1, 1), (−1, 3); constant χ; summation by parts | 2, 0, 4 on both sides; 0; t_m·deg(U_m) + Σ_(j<m) (t_j − t_(j+1))·deg(U_j) = Σ_j t_j·(deg U_j − deg U_(j−1)) | holds | none |
| Conventions | tails of 1_S; direction of shifts; rank and val of the shift lattice of filtrations | 2∫ abs(a)·τ = val(S); m(shift_c x) = m(x) + c·v; const_e has val c·e and rank c | witnesses hold | C01 |

**Library declarations opened at the pin (15 of 15).** `Antitone.countable_not_continuousAt` (Topology/Order/Monotone.lean), `MeasureTheory.StronglyMeasurable.of_countable_not_continuousAt` (MeasureTheory/Function/StronglyMeasurable/Basic.lean; second-countable source or target, pseudometrisable target), `MeasureTheory.Measure.dense_of_ae` (MeasureTheory/Measure/OpenPos.lean), `Antitone.measurable` (MeasureTheory/Constructions/BorelSpace/Order.lean), `MeasureTheory.Integrable.mono'` (MeasureTheory/Function/L1Space/Integrable.lean), `MeasureTheory.lintegral_prod` and `MeasureTheory.Measure.measurePreserving_swap` (MeasureTheory/Measure/Prod.lean), `MeasureTheory.integral_prod` (MeasureTheory/Integral/Prod.lean), `MeasureTheory.measurePreserving_prod_add` and `MeasureTheory.measurePreserving_add_prod` (MeasureTheory/Group/Prod.lean, additive forms), `MeasureTheory.tendsto_integral_of_dominated_convergence` (MeasureTheory/Integral/DominatedConvergence.lean), `MeasureTheory.lintegral_liminf_le` (MeasureTheory/Integral/Lebesgue/Add.lean), `MeasureTheory.integral_comp_mul_left_Ioi` (MeasureTheory/Integral/IntegralEqImproper.lean), `integral_comp_neg_Iic` (MeasureTheory/Measure/Lebesgue/Integral.lean), `LipschitzWith` (Topology/EMetricSpace/Lipschitz.lean).

**Duplication audit.** In the pinned Mathlib and Tau Ceti there is no sorting inequality, no filtration of a lattice indexed by ℝ and no Lovász extension. Among the roadmaps on main and at the open heads, "sorting inequality" and "Choquet integral" occur in no README; the Lovász extension is owned by MatroidOptimization §4.2 on main and is cited, not restated. The one roadmap that has "meet of joins" (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§1.1, 1.2) states a finite grid formula for the convolution of grid filtrations, a join of meets, and not 4.2. The base's §2.1 is the finite staircase identity; its §6.3 concerns limits of sequences of filtrations and is not 1.1(d); its §6.2 is completeness, of which 3.3 gives a second proof and says so. LatticeSystemsWithRealScalingAndPlaces §2.2(a) is completeness of the L² points, not the monotone convergence of 3.2, and its §1.5(a) is the case F′ = G′ of 2.2. ContinuousRankLatticesAndFiltrationsPartII §8.1(e) states that truncations converge; here that is a Check of 3.1 and 1.4(b) is the exact formula. Its §§7.2, 7.3, 8.1 and 8.2 say what the Scope section attributes to them. The overlap facts: no open pull request changes this roadmap, drops an id it cites or defines one only in a revision; nothing here is a second copy.

Overlap check: read ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces, ContinuousRankLatticesAndFiltrationsPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII and ArithmeticGaussianGeometriesPartII (their scope sections; no roadmap on main is in the lists); L² filtrations, d, m, M, convolution and ID_deg: ContinuousRankLatticesAndFiltrations; shift lattices, L² points and the levelwise lattice of filtrations: LatticeSystemsWithRealScalingAndPlaces; the cone, superadditivity for all filtrations and the functional calculus: ContinuousRankLatticesAndFiltrationsPartII; grid filtrations: ArakelovDegreesOnArithmeticGaussianGeometriesPartII; nothing this roadmap owns is owned elsewhere.

**Supplier order.** Output of the dependency check:

    candidate: ContinuousRankLatticesAndFiltrationsPartIV is not in the merge order yet; checked as if placed after LatticeSystemsWithRealScalingAndPlaces (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 181 edges, 0 problem(s)

No UPWARD and no CYCLE line. ContinuousRankLatticesAndFiltrationsPartII is named only under Scope, never as a supplier, and no route uses it.

Output of the section check: 68 lines of the one form, and its closing line,

    UNRESOLVED: TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIV/README.md:<line>: <Roadmap> §<id>: no roadmap has that name
    sections: 68 finding(s) against 2cb3f73ccca6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

48 for ContinuousRankLatticesAndFiltrations, 9 for ContinuousRankLatticesAndFiltrationsPartIII, 11 for LatticeSystemsWithRealScalingAndPlaces; none for MatroidOptimization; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. They are the 68 rows of the table above that cite a roadmap not yet on main, and each cited section exists where the table says.

**Completeness.** Every section has its hypotheses, a Needs line and a source note or the words "this roadmap's". Every layer has Examples and Dependencies agreeing with the Needs lines. All 49 Check bullets are true and each pins a value or excludes a named wrong variant. The Lean form is not available (this lane does not elaborate; a design has no Lean file).

**Headline theorems.** (1) the meet-of-joins formula with its extremal properties and the square defect as an integral (4.1–4.3); (2) the sorting inequality of exponent 2 for L² points and for 𝔉(L), with Pythagoras (2.1–2.3); (3) monotone and dominated convergence (3.1–3.3); (4) the Lovász extension (5.3). Each sentence of the Summary is made by a section with the same hypotheses. All four are statable once the suppliers' definitions are restated (N01 for the fourth).

Downstream use: `(x ∗ y)_c = ⨅_a (x_a ⊔ y_(c−a))` (4.2; from the Summary and the Downstream consumers), 5 clauses: L a continuous rank lattice → CRLF §1.1; its complete-lattice structure → CRLF §1.3(d); x, y ∈ 𝔉(L) → CRLF §3.1; x ∗ y → CRLF §7.1; every real c → no hypothesis.
Downstream use: the sorting inequality of exponent 2 on 𝔉(L) (2.3), 4 clauses: 𝔉(L) → CRLF §3.1; levelwise ⊓ and ⊔ stay in 𝔉(L) → LS §§1.5(a), 2.4; d → CRLF §5.1; the shape of the inequality → CRLF3 Conventions.
Downstream use: `ID_(χ−χ(∅))(x^X)` is the Lovász extension of χ at X (5.3(b)), 5 clauses: weighted subsets as a continuous rank lattice → 5.3 with CRLF §1.1; x^X ∈ 𝔉(L) → 5.3(a); ID_deg → CRLF Layer 8; convergence → 5.1(a); the Lovász extension → MatroidOptimization §4.2.

**Copyright.** Wording: I set the 16 source notes and 14 further passages beside the docstrings and comments of the source at their declarations (the conventions on tails and level gaps; the routes of 1.1(c), 2.1(c), 3.2 and 4.2; the statements of 1.3(b), 3.1 and 4.3(b); the Checks of 4.1 and 5.1; the opening of Layer 5; the remark on associativity; the downstream sentence). None reproduces a sentence. What is shared is formulas, the letters u, v, m, M in 2.1(c), and statements of about a dozen words that the mathematics forces (the greatest z with `z_(a+b) ≤ x_a ⊔ y_b` for all a, b). Arrangement: the layers do not follow the files. Layer 1 draws on the first third of Basic.lean and the middle of Metric.lean; Layer 2 on the top and the middle of Metric.lean; Layer 3 on its end; Layer 4 on the middle of Metric.lean and on Sum.lean; Layer 5 on the middle of Basic.lean and on Lovasz.lean, which the source places before the metric. The order is forced where it is fixed (3.1 and 4.1 need 1.4; 4.2 needs 1.2 and 4.1; 5.2 needs 1.3; 5.3 needs 4.2), and Layer 2 needs no earlier layer. Reuse: none.

Source independence: 30 passages compared with 1 source (5 files of it), none copied; largest share LSABC26, 16 of 16 source notes; contents compared with the section headings of its files Basic.lean, Lovasz.lean, Metric.lean and Sum.lean: independent.

Research link: 5.3 recovers the Lovász extension of a set function as MatroidOptimization §4.2 states it after Bach's monograph; the other headlines are the calculus of filtrations that LSABC26 (Sernau after Alpöge et al., 2026) uses for filtrations of modules with a real rank. Rests on the README, MatroidOptimization §4.2 and the docstrings of LSABC26, which I read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: lattice theory and measure theory. The meet-of-joins formula, the sorting inequality of exponent 2, the convergence theorems and the square defect are carried only by LSABC26, an unrefereed GitHub Lean repository. Checked again against maintainers' decision 1: it names another repository, which LSABC26 says it rewrites; the 814 texts of that release held here contain none of these notions. The Lovász extension is refereed (cited through MatroidOptimization §4.2; venue not verified here). The author matches no source author.

## Not verifiable

- The Lean form: there is no Lean file at the design stage, and this lane does not elaborate.
- That the cited source files compile: they are machine-written and I read them as text; every statement taken from them was recomputed here.
- ContinuousRankLatticesAndFiltrationsPartIII is read in its accepted package on the board, not on main or in an open pull request; its section numbers can still move when it is ported.
- The release that LSABC26 rewrites was searched only in the 814 of its texts held here.

Automatic checks set aside as false positives: the 68 UNRESOLVED lines of the section check and the one cross-roadmap citation reported as found nowhere (ContinuousRankLatticesAndFiltrationsPartIII §2.2); the cited roadmaps are open new-roadmap pull requests or an accepted board package, earlier in the merge order, and each cited section exists there.

## Source issues

- none

## For the human reviewers

- Scope: all sixteen sections cite only LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, machine-written, unrefereed); maintainers' decision 1 names the release it rewrites, whose 814 texts held here contain none of the headline notions.
- Scope: "Downstream consumers" (README line 461) names no roadmap of the repository, the plan lists no consumer, and three of the four supplier roadmaps are not on main.
- Licence: the README of LSABC26 states "Copyright 2026 Anthropic PBC", Apache License 2.0 (its License section); sources.toml records it as an author page of the repository owner.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7a0f64d269eb50f6075c7f9776306cb384c269a3", "job": "REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartIV~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
