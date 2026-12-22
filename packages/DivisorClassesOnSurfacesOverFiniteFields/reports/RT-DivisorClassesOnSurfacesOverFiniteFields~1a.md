<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42846#issuecomment-7958325349 -->
Red team round 1 pass a (claude) of f3e4003

Verdict: needs_changes

**Source independence:** 9 passages compared with 4 sources (OAI26TCD Definitions 2.3 and 2.18, Theorems 1.2, 2.7, 3.11 and 5.1, Lemma 13.1 and Proposition 13.2; MOR19 Corollary 1.5; MIL86 Lemma 9.1; KAH23 Théorème 1), none copied; §§8.4 and 8.5 follow the clauses of OAI26TCD Theorems 3.11 and 5.1 in the order of those statements, longest shared run 13 words with symbols counted (see the human reviewers); largest share OAI26TCD, 26 of 115 mentions of a source key; contents compared with OAI26TCD (Parts I–III, §§1–14): independent, the roadmap runs consequences first (Layers 1–5 against its §§13–14) and the joints after (Layers 6–9 against its §§2–12), and the order 7 → 8 → 9 is forced by the needs of §§8.2, 8.4, 8.5 and 9.1.

**Research link:** Layers 1–5 prove, given the surface statement, results of Tate (1966), Milne (1975, 1986, 1988), Kato–Trihan (2003), Morrow (2019), Ambrosi (2018), Kahn (2023) and Geisser–Suzuki (2020); Layers 6–10 state the deduction of OAI26TCD (2026). Rests on the README's sources, opened at their locators, except KT03.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for Layers 6–10, carried by the unrefereed openai/math manuscript and statement files. Field: arithmetic geometry. Layers 1–5 rest on refereed sources (Séminaire Bourbaki 1966 and Compositio 1988 read on Numdam; others as the README gives them). No cited author is the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) §3.3 (c) speaks of the generalized eigenspace of `HQ(X)` for a root of unity `ζ` and puts it in a `ℚ_ℓ`-span, which has no meaning, or is false, when `ζ` does not lie in `ℚ_ℓ`

   An implementer has to decide what "the generalized eigenspace of `HQ(X)` for `ζ`" is when `ζ ∉ ℚ_ℓ` (part (c) of §3.3, line 553). If it is a subspace of the `ℚ_ℓ`-space `HQ(X)`, it is not defined for such `ζ`, and (c) then says nothing about the part of `HQ(X)` on which Frobenius has those eigenvalues. If it is taken after extending scalars to `ℚ_ℓ(ζ)`, the second clause is false: the eigenspace does not lie in the `ℚ_ℓ`-span of classes of line bundles. Take `q` odd, `ℓ = 2` and `X = ℙ¹` over `𝔽_(q³)` viewed over `k = 𝔽_q`, a connected smooth projective `k`-curve. Then `HQ(X) = ℚ_2³`, Frob permutes the coordinates cyclically, and its characteristic polynomial is `T³ − 1 = (T − 1)(T² + T + 1)` with `T² + T + 1` irreducible over `ℚ_2` (it is irreducible modulo `2`). For a primitive cube root `ω`, no nonzero vector of `ℚ_2³` is a generalized `ω`-eigenvector; over `ℚ_2(ω)` the eigenline is spanned by `(1, ω², ω)` up to the order of the coordinates, which is not in `ℚ_2³`, the `ℚ_2`-span of the three classes of `O(1)` on the components of `X_(k_3)`. The route proves the right statement (the space `W` on which `Fⁿ = 1`), and the Check "Other roots of unity" only tries `ζ = −1 ∈ ℚ_ℓ`, so it does not see this. The smallest repair is to state (c) on `W`: for every `n ≥ 1`, the generalized eigenspace of `Frobⁿ` on `HQ(X)` for the eigenvalue `1` is the `Frobⁿ`-fixed space, it is the `ℚ_ℓ`-span of the classes of line bundles on `X_(k_n)`, and Frob is semisimple on it; consequently, for every root of unity `ζ ∈ ℚ̄_ℓ` of order `n`, Frob is semisimple on the generalized `ζ`-eigenspace of `HQ(X) ⊗ ℚ_ℓ(ζ)`, which lies in the `ℚ_ℓ(ζ)`-span of those classes. On the example, `n = 3` gives `W = ℚ_2³` with `F³ = 1`, spanned by the three classes, and the `ω`-eigenline lies in their `ℚ_2(ω)`-span. The example would serve as a further Check. The one-line summary of this result in the module docstring of `Suggested.lean` ("for roots of unity") needs no change.

**Summary.** One finding (P2): the semisimplicity statement §3.3 (c) is misstated for roots of unity outside `ℚ_ℓ`. Three small corrections and two format notes, none blocking. The 42 targets, the two supplier additions and `Suggested.lean` (which states no theorem and says why) were read in full; every cross-roadmap citation resolves, and the dependency and section checks report nothing.

Source independence: 9 passages compared with 4 sources (OAI26TCD Definitions 2.3 and 2.18, Theorems 1.2, 2.7, 3.11 and 5.1, Lemma 13.1 and Proposition 13.2; MOR19 Corollary 1.5; MIL86 Lemma 9.1; KAH23 Théorème 1), none copied; §§8.4 and 8.5 follow the clauses of OAI26TCD Theorems 3.11 and 5.1 in the order of those statements, longest shared run 13 words with symbols counted (see the human reviewers); largest share OAI26TCD, 26 of 115 mentions of a source key; contents compared with OAI26TCD (Parts I–III, §§1–14): independent, the roadmap runs consequences first (Layers 1–5 against its §§13–14) and the joints after (Layers 6–9 against its §§2–12), and the order 7 → 8 → 9 is forced by the needs of §§8.2, 8.4, 8.5 and 9.1.

Research link: Layers 1–5 prove, given the surface statement, results of Tate (1966), Milne (1975, 1986, 1988), Kato–Trihan (2003), Morrow (2019), Ambrosi (2018), Kahn (2023) and Geisser–Suzuki (2020); Layers 6–10 state the deduction of OAI26TCD (2026). Rests on the README's sources, opened at their locators, except KT03.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for Layers 6–10, carried by the unrefereed openai/math manuscript and statement files. Field: arithmetic geometry. Layers 1–5 rest on refereed sources (Séminaire Bourbaki 1966 and Compositio 1988 read on Numdam; others as the README gives them). No cited author is the pull request's author.

## C01 — §10.7 lists (b) under "Prove:" although its route says none is written and the scope section puts its proof outside the roadmap, and the scope section also puts outside the proof of (a), which §10.7 gives

A reader cannot tell whether §10.7 (b) is a target or a named input. Its statement stands under "Prove:" (line 1811); the route says "No route to (b) is written here" (line 1825); the Conventions call the statements of §10.7 joint statements that later statements take as hypotheses; and "Outside this roadmap" (line 1978) lists "the two joints of §10.7 (a) and (b)", while the route of §10.7 derives (a) from (c) and §5.3. Say of (b) what §§7.3, 8.4 and 8.5 say of J6–J8 ("It is a named input: no statement here asserts it"), and in the scope sentence name only the proof of §10.7 (b), since (a) is proved through (c).

## C02 — §6.1 identifies its wire with the wire `E_xy(2)` of SpectralPointsOfPlacedTensors, and its spectral points with those of that roadmap's Conventions, without a section and without an entry on its needs line

The identification is used: the route of §6.2 evaluates `w_xy` through ArithmeticTensorPrices §9.2 (b), which is a statement about `E_ab(q)`. The wire is defined in SpectralPointsOfPlacedTensors §1.2 (labels and wires), which the supplier contracts already list for §6.3. Name §1.2 in the sentence of §6.1 (line 1111) and add `SpectralPointsOfPlacedTensors §1.2` to the needs line of §6.1 and to the Layer 6 Dependencies.

## C03 — Three open roadmap pull requests each add a unit numbered §2.26 to SchemeAndStackFoundations, the number this package's addition carries

At their heads, TwistedBundlesAndHermitianPencils (earlier in the merge order) adds a §2.26 on the `ℓ`-adic Kummer sequence and the Tate module of the cohomological Brauer group, and two later roadmaps add a §2.26 on direct images along integral morphisms and one on a two-lattice sequence; none is the universe comparison. The second to merge renumbers its addition and its citations (here lines 1558, 1877, 1975 and 2068, and the id in `additions.json`).

## N01 — "(c) is the form in which the headline was posed" (route of §10.3, line 1599) describes how the roadmap came about; "(c) is the headline with the planar input and the joints as hypotheses" says the mathematics.

## N02 — In §4.3 the route of (c) passes from the trace formula for all powers of Frobenius to a product of determinants without naming the identity that does it; WeilConjectures §1.4 names it (DeligneWeightsAndPurity §0.10), and one clause citing it would close the step.

## The pass: statements and computed values

`Suggested.lean` has no declaration (86 lines read: eight imports, one module docstring, an empty namespace), so its table is empty; its claims about the pins are in "Verified sound".

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 `HZ`, `cl`, Frob | `ℙ¹`; `Spec k′`; geometric against arithmetic Frobenius | `HZ(ℙ¹) = ℤ_ℓ`, Frob trivial on `H²(1)`, `q` on untwisted `H²` (MotivesAndAlgebraicCycles §2.7, Checks: `q`, `q⁻¹`, `1`); `HZ(Spec k′) = 0` | holds; the twist is pinned | none |
| §1.2 (a)–(c) | `ℙ²`; Enriques, `ℓ = 2`; `Spec k ⊔ Spec k`; a Frob-fixed `x/ℓ^m` | `ℤ_ℓ` spanned by a line; torsion `ℤ/2 = ⟨cl ω⟩`; `0 = 0`; `ℓ^N x` fixed | holds | none |
| §1.3 (a)–(c) | `ℙ¹_(𝔽_(q²))` over `𝔽_q` | `HQ = ℚ_ℓ²`, swap, fixed part the diagonal, `cl O(1) = (1, 1)`; projection to one factor is onto `ℤ_ℓ` | holds | none |
| §1.4 | curve with points of degrees 2 and 3 only | divisor of degree `3 − 2 = 1`, `cl` onto `ℤ_ℓ` | holds; FunctionFieldArithmetic §0.2 gives the divisor | none |
| §2.1 (b) | `ℙ²`; `ℙ¹ × ℙ¹`; `E × E` ordinary; `ℙ²_(𝔽_(q²))` over `𝔽_q`; a Jordan block | `P_2 = 1 − qT`, `ρ = 1`; `(1 − qT)²`, `ρ = 2`; eigenvalues `q, q, α², q, q, ᾱ²`, multiplicity 4 `= 2 + 2`; `1 − q²T²`, root `q` simple, `ρ = 1` (not `ρ(Y_k̄) = 2`); `c = (F − 1)u` is orthogonal to `C′`, so `c = 0` | holds in both directions | none |
| §2.2 | `ℙ²`; `Spec 𝔽_q`; `E × E′`, `a ≠ b` | `0`; `Br(𝔽_q) = 0`; `(a − b)²` | holds | none |
| §2.3 Artin–Tate | `ℙ²`; `E × E′`; `E₀ × ℙ¹`; `q^α` on the wrong side | `1 = 1·1/(q⁰·1)`; left `Res/q² = q(a − b)²/q² = (a − b)²/q`, `α = 0 − 1 + 2 = 1`, `#Br = (a − b)²`; left `1`, `α = 0`, `#Br = 1`; numerator would give `(a − b)²/q²` | holds; exponent in the denominator | none |
| §2.4 (a)–(d) | `ℙ¹`; `Spec k`; `Spec k ⊔ Spec k` | `F h = p h`, multiplicity `1 = ρ`; `k^×/(k^×)^(pⁿ) = 0 = H⁰(W_nΩ¹_log)`; `H¹ = (ℤ/p)²`, trace `b₁ + b₂`, pairing `a₁b₁ + a₂b₂` perfect | holds; (a) is right only with the sum of traces, as stated | none |
| §3.1 | `d = 3` against `d ≥ 4`; `ℙ³` with a quadric | weak Lefschetz on `H²`: injective for `dim S = 2`, bijective for `dim S ≥ 3` (CrystallineCohomology §CR.3.5: `j < d − 1`); plane restricts to the sum of the rulings | holds | none |
| §3.2 (a), (b) | squaring map of `ℙ¹`, `ℓ = 2`; `𝔾_m × 𝔾_m` | pullback then trace `= 2`, inverted in `ℚ_2` only; `H²(1) = ℚ_ℓ(−1)`, no invariants, `Pic = 0` | holds with `ℚ_ℓ` | none |
| §3.3 (b) | `𝔾_m`; Enriques | `H¹(1) = ℤ_ℓ` trivial action, `E = ℤ_ℓ`, `P = 0`, both sides of (b) zero but `E/P ≠ 0`: properness is used through weight 1 | holds for smooth proper | none |
| §3.3 (c) | quadric with swapped rulings; `ℙ¹_(𝔽_(q³))` over `𝔽_q`, `ℓ = 2` | eigenvalues `±1`, eigenvectors `(1, ±1)`; `T³ − 1`, `ω ∉ ℚ_2`, eigenvector `(1, ω², ω) ∉ ℚ_2³` | misstated for `ζ ∉ ℚ_ℓ` | R01 |
| §3.4 | `e = 2`; `ℙ³`; `ℙ² ⊔ ℙ¹` | `η⁰ = id`; `H⁴(2) = ℚ_ℓ·[line]`; one-cycles give `ℚ_ℓ ⊕ 0` in `H²(1) = ℚ_ℓ²` | holds; pure dimension needed | none |
| §3.5 (a)–(c) | line in `ℙ²`; conics `x² + y² − 2z²`, `x² + 2y² − 3z²` over `𝔽₅`; theta divisor in genus 3 | restriction of `O(1)`; intersection `y² = z²`, `x² = z²`: four points `(±1, ±1, 1)`, `1 + 2 − 3 = 0`, `Pic` of the blow-up of rank 5, ratio `1/4`; `h⁰(O(Θ)) = 1`, no pencil, `n = 3` (or `4` for `p = 3`) | holds; route (b) checked: zero scheme of `w` on `Ỹ` is `B ∩ Y`, reduced | none |
| §4.2 `Ш` | `A = 0`; constant curve | `0`; `Br(E₀ × ℙ¹) = 0` | holds | none |
| §4.3 `L(A, s)` | `A = 0`; constant curve; split multiplicative place | `1`; `(1 − α/q)(1 − ᾱ/q) = N₀/q`, `(1 − α)(1 − ᾱ) = N₀`, `L(A, 1) = q/N₀²`, `1/2` for `q = 2`, `a = 1`; `1 − T` (geometric) against `1 − qT` | holds; convention pinned | none |
| §4.4 regulator | rank 0; elliptic curve | `1`; `⟨P, φ(P)⟩ = (log q)·2ĥ`; factor `(log q)^r` between `(s − 1)^r` and `(1 − q^(1−s))^r` | agrees with GS20, Corollary 4.5 | none |
| §4.5 BSD(A) | `A = 0`; constant curve; `q^(−χ)` | `1 = 1`; `q/N₀² = #Ш·1·q¹·1/N₀²`, `#Ш = 1`; would force `#Ш = q²` | holds; sign of `χ` pinned | none |
| §5.1, §5.2 | `E₀ × ℙ¹`; `g = 1` | `Br = 0 = Ш`; `Γ = A^∨`, `J = A` | holds | none |
| §5.3 (a), (b) | `U = ℙ¹`; `U = 𝔸¹` with `ω₀`, with `tω₀`; `U = 𝔾_m`; `O` and `O(−2∞)` on `ℙ¹`; split torus, additive fibre | `vol = q = 1·q·1`; `vol = (N₀/q)/q⁻¹ = N₀ = q·N₀/q`, `L(U, A, 1) = 1/N₀` on both sides of (a); `qN₀ ≠ N₀`, excluded; `N₀²/q`; `q⁻¹` twice (`q^(−1)·1` and `q^(+1)·q⁻²`); `#𝔾_m(κ) = q − 1 = q(1 − 1/q)`, `#𝔾_a(κ) = q = q·1` | holds; `#𝒜⁰(κ(v)) = q_v^g P_v(q_v⁻¹)`, not `P_v(1)` | none |
| §6.1 `(P′)_p` | two points; three non-collinear points | rank, `a = ‖x − y‖`; flattening rank gives `a, a, 0` | holds; `a ≥ diam S` | none |
| §6.2 | unit square | `V₁ = 2`, `Φ(side) = √2`, `Φ(diagonal) = 2^(√2/2) ≈ 1.633 ≤ 2` | holds | none |
| §6.3 (i), (ii) | `m = 0`; `Q = {e₁}` over `𝔽₂`; `w_aa`; `π = 0` | one packet `(1, z)`, `1 ≤ 2^(εn)`; `e₁` passes, `e₂` fails; `π(1) = 2π(1) = 0`; fails only the wire law | agrees with ArithmeticTensorPricesPartII §8.4 at its head (`m ≥ 1` there) | none |
| §7.1 | blocks on `κ^32`; `π_j ⊗ π_k` | rank distance `(3 + 2)/32`; `jk/256` | holds | none |
| §7.2 | `n = 27`, `H_t` of order 3 | `24` charged values, `ξ = 9` unconstrained | holds | none |
| §8.2 | `1 + xE₂₁ + xyE₁₂`, `d = 2` | `u₁₁ = E₁₂` invisible on both reduced branches | holds | none |
| §9.1 | `q = 4`, `A = C = 1`; `t = 1, 2, 3` | `qAR < q²A t^13 ≤ t^14` for `t ≥ q²A`; `Cs/R < 2C t^(−11) ≤ t^(−10)` for `t ≥ 2C`; `s = 1, 4, 16`; `log dim W = O(log t)` | holds; hypotheses of J6, J7, J8 all met by the choice | none |
| §10.1 | `O(1)` on `ℙ¹`, both readings of `g_ij`; identity pullback; `ζ` of order `ℓ²` | `g_(∞η) = x₀/x₁`, order `1` at `∞`, degree `log q`; the other reading gives `−log q`; `pullZ(id) = id`; coefficient map `ζ ↦ ζ` | holds; direction pinned and consistent with §10.2 (b) (`e_j = g_ij e_i`) | none |
| §10.2 | zero transition maps | excluded by the transition relation for `n + 1 ≥ 2` | holds | none |
| §10.3 | empty `X`; dimension 0 and 1 | `0 = 0`; §1.4 | agrees with the statement file's two theorems (OAI26CC lines 331–350) | none |
| §10.4 | `A = Spec K`; `(num, den) = (0, 1)`; non-flat models | order `0`, formula `1`; excluded by `L(s) ≠ 0`; a section from the integral `X` lands in the closure of the generic fibre, so it exists and is unique | holds | none |
| §10.6 | `X` smooth, `a = O_X`; curves | `Y = X`, empty family of equations; normalisation | holds | none |
| §10.7, §10.8 | `A = Spec K` | `Ш = 0`, (1)–(9) with order `0`, `c = 1` | holds; presentation of (b): C01 | C01 |
| addition §E.8 | `g = 1`; `E₁ × E₂`; Koszul degrees | biduality; `h⁰ ≥ 5`, `Γ² ≥ 10`, genus `≥ 6`; vanishing needed only for `H^j(M(−jH))`, `H^(j−1)(M(−jH))`, `1 ≤ j ≤ g − 1`, all in degrees `< g` | holds | none |
| addition §2.26 | degree 0; a separably closed field | sections of the lift; both sides `0` in positive degrees | holds; not already in SchemeAndStackFoundations (§2.9a defines the lift, not the comparison) | none |

## Supplier citations

Every cited section was opened in the cited roadmap (on main, or at the head of its open pull request for SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII). Where a note stands, the sentence that is used was located; elsewhere the opening statement of the section was read against the use.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | EtaleCohomologyFoundations §0.9 | main | yes |  |
| §1.1 | EtaleCohomologyFoundations §F.3 | main | yes | finiteness of the finite levels |
| §1.1 | EtaleCohomologyFoundations §F.4.2 | main | yes |  |
| §1.1 | EtaleCohomologyFoundations §F.4.4 | main | yes |  |
| §1.1 | EtaleCohomologyFoundations §F.4.5 | main | yes |  |
| §1.1 | EtaleCohomologyFoundations §F.4.6 | main | yes |  |
| §1.1 | SchemeAndStackFoundations §3.4 | main | yes |  |
| §1.2 | MotivesAndAlgebraicCycles §2.4 | main | yes |  |
| §1.2 | MotivesAndAlgebraicCycles §2.7 | main | yes |  |
| §1.2 | MotivesAndAlgebraicCycles §7.2 | main | yes | predicate, finite-extension norm, and "rational divisor Tate implies integral" as a target there |
| §1.2 | SchemeAndStackFoundations §3.4 | main | yes |  |
| §1.2 | SchemeAndStackFoundations §5.1 | main | yes |  |
| §1.2 | PurityForFlatCohomology §7.4 | main | yes |  |
| §1.2 | EtaleCohomologyFoundations §F.3 | main | yes | finiteness of the finite levels |
| §1.2 | EtaleCohomologyFoundations §F.4.2 | main | yes |  |
| §1.2 | EtaleCohomologyFoundations §F.4.4 | main | yes |  |
| §1.2 | EtaleCohomologyFoundations §F.4.6 | main | yes |  |
| §1.3 | MotivesAndAlgebraicCycles §7.2 | main | yes | predicate, finite-extension norm, and "rational divisor Tate implies integral" as a target there |
| §1.4 | EtaleCohomologyFoundations §0.11 | main | yes |  |
| §1.4 | MotivesAndAlgebraicCycles §2.7 | main | yes |  |
| §1.4 | FunctionFieldArithmetic §0.2 | main | yes |  |
| §2.1 | MotivesAndAlgebraicCycles §2.2 | main | yes |  |
| §2.1 | MotivesAndAlgebraicCycles §2.7 | main | yes |  |
| §2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | main | yes |  |
| §2.1 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | main | yes |  |
| §2.1 | WeilConjectures §1.4 | main | yes |  |
| §2.1 | WeilConjectures §3.2 | main | yes |  |
| §2.2 | SchemeAndStackFoundations §2.11 | main | yes |  |
| §2.2 | SchemeAndStackFoundations §2.15 | main | yes |  |
| §2.2 | SchemeAndStackFoundations §2.22 | main | yes |  |
| §2.2 | EtaleCohomologyFoundations §F.3 | main | yes | finiteness of the finite levels |
| §2.3 | MotivesAndAlgebraicCycles §0.4 | main | yes |  |
| §2.3 | SchemeAndStackFoundations §2.11 | main | yes |  |
| §2.3 | SchemeAndStackFoundations §5.10 | main | yes |  |
| §2.3 | ReductiveGroupsPartII §RG2.3.7 | main | yes |  |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | main | yes |  |
| §2.3 | WeilConjectures §3.2 | main | yes |  |
| §2.4 | CrystallineCohomology §CR.4.7 | main | yes |  |
| §2.4 | CrystallineCohomology §CR.4.8 | main | yes |  |
| §2.4 | SchemeAndStackFoundations §2.10 | main | yes |  |
| §2.4 | SchemeAndStackFoundations §2.11 | main | yes |  |
| §2.4 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | main | yes |  |
| §2.4 | MotivesAndAlgebraicCycles §2.9 | main | yes |  |
| §3.1 | LefschetzPencilsAndVanishingCycles §3.4 | main | yes |  |
| §3.1 | LefschetzPencilsAndVanishingCycles §3.5 | main | yes |  |
| §3.1 | LefschetzPencilsAndVanishingCycles §5.11 | main | yes | the gcd lemma and Weil II 4.5.1, with the hard Lefschetz decomposition as hypothesis (DeligneWeightsAndPurity §9.12) |
| §3.1 | DeligneWeightsAndPurity §9.12 | main | yes |  |
| §3.1 | EtaleCohomologyFoundations §F.7 | main | yes |  |
| §3.1 | CrystallineCohomology §CR.3.5 | main | yes |  |
| §3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | main | yes |  |
| §3.1 | MotivesAndAlgebraicCycles §2.9 | main | yes |  |
| §3.2 | MotivesAndAlgebraicCycles §7.2 | main | yes | predicate, finite-extension norm, and "rational divisor Tate implies integral" as a target there |
| §3.2 | SchemeAndStackFoundations §0.9 | main | yes |  |
| §3.2 | SchemeAndStackFoundations §3.5 | main | yes |  |
| §3.2 | SchemeAndStackFoundations §4.12 | main | yes |  |
| §3.2 | SchemeAndStackFoundations §4.13 | main | yes |  |
| §3.2 | SchemeAndStackFoundations §4.16 | main | yes |  |
| §3.2 | SchemeAndStackFoundations §4.19 | main | yes |  |
| §3.2 | EtaleCohomologyFoundations §0.8 | main | yes | "Algebraic finite traces": rank after the unit, norm description on Kummer classes |
| §3.2 | EtaleCohomologyFoundations §F.0.4 | main | yes |  |
| §3.2 | EtaleCohomologyFoundations §F.6 | main | yes |  |
| §3.2 | EtaleCohomologyFoundations §G.2 | main | yes |  |
| §3.2 | DeligneWeightsAndPurity §7.12 | main | yes |  |
| §3.2 | DeligneWeightsAndPurity §8.3 | main | yes |  |
| §3.2 | DeligneWeightsAndPurity §9.6 | main | yes | over an algebraically closed field, equivariant for a model; carried to `K^s` in the route |
| §3.3 | EtaleCohomologyFoundations §0.9 | main | yes |  |
| §3.3 | EtaleCohomologyFoundations §F.4.2 | main | yes |  |
| §3.3 | EtaleCohomologyFoundations §F.4.4 | main | yes |  |
| §3.3 | EtaleCohomologyFoundations §F.4.6 | main | yes |  |
| §3.3 | SchemeAndStackFoundations §2.11 | main | yes |  |
| §3.3 | SchemeAndStackFoundations §2.15 | main | yes |  |
| §3.3 | DeligneWeightsAndPurity §7.15 | main | yes |  |
| §3.4 | DeligneWeightsAndPurity §9.6 | main | yes | over an algebraically closed field, equivariant for a model; carried to `K^s` in the route |
| §3.4 | EtaleCohomologyFoundations §F.0.4 | main | yes |  |
| §3.4 | MotivesAndAlgebraicCycles §2.7 | main | yes |  |
| §3.5 | MotivesAndAlgebraicCycles §2.9 | main | yes |  |
| §3.5 | CrystallineCohomology §CR.3.2 | main | yes |  |
| §3.5 | CrystallineCohomology §CR.3.3 | main | yes |  |
| §3.5 | CrystallineCohomology §CR.3.4 | main | yes |  |
| §3.5 | EtaleCohomologyFoundations §F.7 | main | yes |  |
| §3.5 | SchemeAndStackFoundations §0.12 | main | yes |  |
| §3.5 | SchemeAndStackFoundations §0.14 | main | yes |  |
| §3.5 | SchemeAndStackFoundations §0.15 | main | yes |  |
| §3.5 | SchemeAndStackFoundations §3.5 | main | yes |  |
| §3.5 | SchemeAndStackFoundations §4.13 | main | yes |  |
| §3.5 | SchemeAndStackFoundations §4.19 | main | yes |  |
| §3.5 | SchemeAndStackFoundations §5.1 | main | yes |  |
| §3.5 | SchemeAndStackFoundations §5.7 | main | yes | `chow_blowup_formula` is stated inside §5.7, whose title is about `K_0` and `G_0` |
| §4.1 | HeightsRationalPointsAndObstructions §1.0a | main | yes |  |
| §4.1 | JacobianChallenge §E.3 | main | yes |  |
| §4.1 | JacobianChallenge §E.4 | main | yes |  |
| §4.1 | NeronModelsAndSemistableAbelianVarieties §1.1 | main | yes |  |
| §4.1 | NeronModelsAndSemistableAbelianVarieties §1.9 | main | yes | global existence is the `DedekindExistence` statement of that section |
| §4.2 | SchemeAndStackFoundations §0.14 | main | yes |  |
| §4.2 | SchemeAndStackFoundations §0.15 | main | yes |  |
| §4.2 | SchemeAndStackFoundations §0.31 | main | yes | stated for the henselization of a pair `(R, I)` with `R` of finite type over `ℤ`; used with `I` a maximal ideal of an affine chart of `B` |
| §4.2 | SchemeAndStackFoundations §2.10 | main | yes |  |
| §4.2 | SchemeAndStackFoundations §2.15 | main | yes |  |
| §4.3 | ArithmeticGaloisRepresentations §6.3 | main | yes | the paragraph "Local Euler factors", for a nonarchimedean local field of residue characteristic `≠ ℓ` |
| §4.3 | NeronModelsAndSemistableAbelianVarieties §5.6 | main | yes |  |
| §4.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | main | yes |  |
| §4.3 | EtaleCohomologyFoundations §F.4.5 | main | yes |  |
| §4.4 | HeightsRationalPointsAndObstructions §0.10 | main | yes | needs the constant field algebraically closed in `K`, as in the Conventions |
| §4.4 | HeightsRationalPointsAndObstructions §0.19 | main | yes |  |
| §4.4 | HeightsRationalPointsAndObstructions §0.21 | main | yes |  |
| §4.4 | HeightsRationalPointsAndObstructions §1.10 | main | yes |  |
| §4.4 | HeightsRationalPointsAndObstructions §1.11 | main | yes |  |
| §4.4 | JacobianChallenge §E.3 | main | yes |  |
| §4.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | main | yes | global existence is the `DedekindExistence` statement of that section |
| §4.5 | NeronModelsAndSemistableAbelianVarieties §1.11 | main | yes |  |
| §4.5 | NeronModelsAndSemistableAbelianVarieties §2.2 | main | yes |  |
| §4.5 | SchemeAndStackFoundations §2.6 | main | yes |  |
| §5.1 | AdicCoefficientsAndComparisonsPartII §0.11 | main | yes |  |
| §5.1 | JacobianChallenge §D.8 | main | yes |  |
| §5.1 | SchemeAndStackFoundations §2.1 | main | yes |  |
| §5.1 | SchemeAndStackFoundations §2.2 | main | yes |  |
| §5.1 | SchemeAndStackFoundations §2.22 | main | yes |  |
| §5.1 | SchemeAndStackFoundations §4.13 | main | yes |  |
| §5.2 | JacobianChallenge §E.3 | main | yes |  |
| §5.2 | JacobianChallenge Layer E (the addition §E.8) | in the package's additions; not on main | yes | cited by layer and title on this line and as §E.8 in the route and Dependencies |
| E.8 | SchemeAndStackFoundations §2.6 | main | yes | the addition; `ample_serre_vanishing` there, applied to `O(jH) ⊗ ω` after the translation that removes `M` |
| E.8 | SchemeAndStackFoundations §2.20 | main | yes | the addition; `cm_serre_duality` there, for locally free sheaves on a proper Cohen–Macaulay scheme over a field |
| E.8 | SchemeAndStackFoundations §4.13 | main | yes | the addition; `bertini_smoothness` there is for a system whose morphism is an immersion, so it gives the members through `0` smooth away from `0`; smoothness at the base point `0` is the open condition on differentials at `0`, which the route leaves unsaid |
| §5.2 | AbelianSchemesAndArithmeticModuli §A6.3 | main | yes |  |
| §5.2 | AbelianSchemesAndArithmeticModuli §A6.5 | main | yes |  |
| §5.3 | NeronModelsAndSemistableAbelianVarieties §1.11 | main | yes |  |
| §5.3 | NeronModelsAndSemistableAbelianVarieties §2.2 | main | yes |  |
| §5.3 | NeronModelsAndSemistableAbelianVarieties §2.3 | main | yes |  |
| §5.3 | ReductiveGroupsPartII §RG2.3.7 | main | yes |  |
| §5.3 | SchemeAndStackFoundations §2.6 | main | yes |  |
| §5.3 | SchemeAndStackFoundations §2.7 | main | yes |  |
| §6.1 | AsymptoticSpectra §1.2 | main | yes |  |
| §6.1 | AsymptoticSpectra §3.1 | main | yes |  |
| §6.2 | ArithmeticTensorPrices §8.5 | main | yes |  |
| §6.2 | ArithmeticTensorPrices §9.2 | main | yes |  |
| §6.2 | ArithmeticTensorPrices §9.3 | main | yes |  |
| §6.3 | SpectralPointsOfPlacedTensors §1.1 | open head | yes | read at the head of its open pull request |
| §6.3 | SpectralPointsOfPlacedTensors §1.2 | open head | yes | read at the head of its open pull request |
| §6.3 | SpectralPointsOfPlacedTensors §1.3 | open head | yes | read at the head of its open pull request |
| §6.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes | read at the head of its open pull request; `m ≥ 1` there, the case `m = 0` handled in §6.3 |
| §8.1 | AlgebraicModuliForArithmeticGeometry §4.1 | main | yes |  |
| §8.1 | AlgebraicModuliForArithmeticGeometry §4.2 | main | yes |  |
| §8.1 | AlgebraicModuliForArithmeticGeometry §4.3 | main | yes |  |
| §8.3 | SchemeAndStackFoundations §1.21 | main | yes |  |
| §9.1 | ArithmeticTensorPrices §8.5 | main | yes |  |
| §10.2 | EtaleCohomologyFoundations §0.9 | main | yes |  |
| §10.2 | SchemeAndStackFoundations §2.1 | main | yes |  |
| §10.2 | SchemeAndStackFoundations Layer 2 (the addition §2.26) | in the package's additions; not on main | yes | cited by layer and title on this line and as §2.26 in the route and Dependencies |
| §10.3 | ArithmeticTensorPrices §8.5 | main | yes |  |
| §10.4 | NeronModelsAndSemistableAbelianVarieties §1.1 | main | yes |  |
| §10.4 | NeronModelsAndSemistableAbelianVarieties §2.2 | main | yes |  |
| §10.5 | NeronModelsAndSemistableAbelianVarieties §1.9 | main | yes | global existence is the `DedekindExistence` statement of that section |
| §10.6 | SchemeAndStackFoundations §4.13 | main | yes |  |
| §10.6 | StableReduction §4.1 | main | yes |  |
| §10.7 | NeronModelsAndSemistableAbelianVarieties §1.9 | main | yes | global existence is the `DedekindExistence` statement of that section |

## Verified sound

- **Read in full:** the README (2231 lines, 42 targets in 10 layers), `Suggested.lean` (86 lines, 0 declarations), both supplier additions and `additions.json`, and the filed text (14 numbered sections).
- **Checks:** all 72 Check bullets of the README and the 4 of the additions were read and recomputed where they compute something (the table above gives the values); none is false and none is vacuous. One gap in coverage: the Check of §3.3 (c) uses only `ζ = −1` (R01).
- **Locators verified against the texts** (about 75, listed here): MIL86 (Theorem 0.2, p. 299; Proposition 0.3, p. 300; Theorem 1.11; Corollary 1.12, p. 309; Theorem 1.14 (a) and Proposition 1.15, p. 310; Lemmas 6.1, 6.2, Proposition 6.3, p. 333, Corollary 6.4; Remark 8.5, p. 347; Remark 8.7, p. 348; Lemma 9.1, p. 349; Proposition 9.2, p. 350); MIL88 (Proposition 6.4 and Remark 6.5, p. 94; Remark 6.7, p. 95; §8, p. 100); MIL75 (Theorem 4.1, p. 525; Theorem 6.1, p. 528); TAT66 (Theorem 3.1, p. 424; Conjecture (C), p. 426; Theorem 5.2, p. 436); MOR19 (Theorem 0.2 = 1.4, Corollary 1.5 with its proof on pp. 8–9, Theorem 2.6, Corollary 3.4, Proposition 4.1, Lemma 4.2, Theorem 4.3); KAH23 (Lemme 3, Proposition 2 (a), (b) and the end of its proof, Théorème 1, Proposition 3, Théorème 2, Remarque 1); AMB18 (Corollaries 1.2.2, 1.2.3); CTS09 (Remarques 2.2, 3, p. 5); GEI21 (Theorem 1.1 and formula (1), pp. 1–2; Corollary 5.4, pp. 21–22); GS20 (Conjectures 2.1, 2.2, Propositions 3.2, 4.1–4.4, Corollary 4.5, the definition of `vol`); MILJV (Theorem 10.1, p. 198); OAI26TCD (Main Theorem and Theorem 1.1, p. 1; Theorem 1.2 and (1.1), p. 2; Definitions 2.1–2.3, p. 8; 2.5, Theorem 2.7, p. 9; Lemma 2.12, p. 10; Definition 2.18 and Theorem 2.20, p. 15; Lemma 3.1, p. 18; Definitions 3.2–3.6, p. 19; 3.7, p. 20; 3.8–3.10 and Theorem 3.11, p. 21; §3.5.1, p. 22; Theorem 5.1, p. 25; §12.4, p. 61; Lemma 13.1 and Proposition 13.2, p. 62; §13.2, p. 63; Corollary 14.1, p. 74); OAI26CC (the two theorems of TateDivisorsSurface.lean and its definitions of `Projective`, `galMap`, `geometric`, `cycleZ`, `cycleQ`).
- **Sibling citations checked, 152** (the table above): all resolve; 150 on main or at an open head, 2 to the package's own additions. All suppliers are on main or earlier in the merge order (SpectralPointsOfPlacedTensors, ArithmeticTensorPrices and ArithmeticTensorPricesPartII stand just before this roadmap).
- **Library names at the pins:** `ContinuousCohomology.tateShafarevich`, `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`, `AlgebraicGeometry.Scheme.ord`, `AlgebraicGeometry.Scheme.AffineEtale`, `Scheme.EllAdicCohomology` (Mathlib); `LineBundleClass`, `AbelianVariety`, `IsFunctionField`, `Place`, `Place.degree`, `Place.Completion`, `CoordTensor`, `CoordTensor.restrictLE`, `asymptoticSpectrum`, `subsingleton_brauerGroup_of_finite`, `IdealSheafData.blowup`, `Scheme.GmEtale`, `Scheme.muEtale`, `Scheme.kummerSequence` (big site only), `Pseudofunctor.IsGerbe`, the sheafification instance named in the §2.26 addition (Tau Ceti). All exist in the files the README names.
- **`Suggested.lean`:** the claim that no headline is statable holds at the pins: no Kummer sequence or Kummer class on the small étale site, no comparison of line-bundle classes with `H¹` of `GmEtale`, no Galois module of points of an abelian variety, no dual abelian variety; the module docstring names each missing carrier. No padding, no `set_option`, no sorry'd data. The statement-file headlines are statable only through the statement file's own definitions (about 300 lines for the divisor headline alone), which the docstring declines to copy.
- **Ownership:** no roadmap on main or open states the Artin–Tate formula, the theorem of Kato and Trihan, Morrow's variational theorem, `Ш` or the Birch–Swinnerton-Dyer formula over function fields, or Gabber's torsion theorem (searched by object). The overlap with the arithmetic equivalences that MotivesAndAlgebraicCycles §7.2 records is described accurately in the scope section. The §E.8 addition is not NeronModelsAndSemistableAbelianVarieties §3.10 (an isogeny factor, not a closed immersion); the §2.26 addition is not in SchemeAndStackFoundations §2.9a.
- **Consumers:** the five roadmaps named under "Downstream consumers" name this roadmap at their heads, at the sections given.
- **Merge order and sections.** The dependency check printed `depcheck: 80 roadmaps, 313 edges, 0 problem(s)`. The section check printed `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED), reading ArithmeticTensorPricesPartII and SpectralPointsOfPlacedTensors at the heads of their open pull requests.
- **Policy:** nothing outside the folder but the two additions; no pull-request numbers, machine paths or line locators of extractions in the README, the Lean file or the additions; `sources.toml` holds no local path.
- **Arrangement:** compared with the contents of OAI26TCD; independent (the line `Source independence:` above).
Filed text: 14 sections compared; departures: none

- Where the filed sections stand: (filed §§1–3 are §§10.1, 10.2 and 10.4; §4 is §§6.1–6.3; §5 is §10.6; §§6–8 are §§7.1–8.5; §9 is §9.1 with the universe lemma moved to the §2.26 addition; §10 is §1.2; §11 is §10.3; §12 is §10.7, to which (c) is added; §13 is §10.8; §14 is carried, with routes, by §§2.1–2.3, 3.3, 3.4 and Layer 5. Statuses are as filed or stronger; the filed text is that of board issue 40539.)

## Not verifiable

- KT03 (uncertified) and GAB83 (waived): cited by locator; their texts were not read. §5.3 (a) and the theorem of Gabber in §2.2 rest on them.
- OAI26CC, FunctionFieldBSD.lean, and every locator into OAI26lib other than Comparator.lean (the class `Prices.Existence`, `SupportedLogResolution`, `Resolution.Available`, `KatoTrihan`, `MinSha` and the files named in §§6.3, 10.6 and 10.7): the texts held are TateDivisorsSurface.lean and Comparator.lean only. The definitions of §10.4, the statements (P_L), (R), (R₀) and the two transcriptions of §10.7 were compared with the filed text (§§3, 4 (d), 5 and 12, board issue 40539), with which they agree, not with the Lean.
- The sentences about what OAI26lib "supplies by a term of its own" (§§6.3, 10.6, Provenance): not checked, for the same reason.
- The §2.26 addition has no Lean signature; whether SchemeAndStackFoundations expects one for this unit was not settled, and nothing was elaborated (no build is run in this pass).

## Questions for the author

- §2.2 states Gabber's theorem "as part of this section" with no route and no needs of its own. Is the intention that this roadmap owns its proof (which goes through Lefschetz pencils and weights), or that it is taken from the source as the theorem of Kato and Trihan is in §5.3 (a)? The text was not available to compare.
- §5.1 (b) cites GEI21, formula (1), for an isomorphism; the formula gives the equality of orders, and the isomorphism is TAT66, Theorem 3.1, with `Br(B) = 0`. Is GEI21 meant only for the henselian form of the local fields?

## Source issues

- **Gap** in MOR19 at Corollary 1.5, proof, pp. 8–9: the source says the smooth ample divisor is put in a pencil inside its own linear system and the blown-up Picard group has one exceptional class; it should be a pencil in a multiple of the divisor, since an ample divisor may move in no pencil, with one exceptional class for each component of the base locus; affects the proof.

## For the human reviewers

- **Licence.** §§8.4 and 8.5 restate OAI26TCD Theorems 3.11 and 5.1 clause by clause (README lines 1371–1405; OAI26TCD lines 1105–1130 and 1315–1324), longest shared run 13 words. The filed text reports an Apache 2.0 licence with an unfilled copyright line.
- **Licence.** §§10.1 and 10.4 restate in prose every definition of the two statement files (OAI26CC, copyright line of OpenAI, Apache 2.0 by reference); `Suggested.lean` copies none of them.
- **Not tested.** FunctionFieldBSD.lean and the OAI26lib files other than Comparator.lean were not available: §§10.4, 10.6 and 10.7 were compared with the filed text only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f3e4003fcfb88857291367766273fd352bca7dc9", "job": "RT-DivisorClassesOnSurfacesOverFiniteFields~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
