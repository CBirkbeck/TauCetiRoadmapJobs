# Review of GowersInverseTheorem (pull request #3273 at 3f4338f)

**Verdict:** needs changes

**Summary.** Changes are needed, on three points. The roadmap states every bound as `M^{C d^C}` with `C` depending only on `s`, but takes its Lipschitz, partition-of-unity, vertical-frequency and nilcharacter-existence bounds from sections of NilmanifoldsAndNilsequences whose exponents depend on the dimension `d` in an unspecified way, so the quasi-polynomial conclusion does not follow from what is cited. The embedding bullet of 1.3 is false as stated (its bound ignores the height of the vertical frequency). And the `*Needs:*` lines list supplier sections in a form from which the repository's tools drop 15 of the 127 citations, among them Leng's theorem in 5.3 and Layer 6. There are also two small corrections and three format notes; the provenance of the Lean development is left to the human reviewers.

## R01 (P2) — The bounds `M^{C d^C}`, with `C` depending only on `s`, are taken from sections of NilmanifoldsAndNilsequences that only give exponents depending on `d`

Convention 5 says constants "depend only on `s` … and are uniform in everything else", and Layer 1 opens with "every bound is of the form `M' ≤ M^{C d^C}`, `d' ≤ C d^C`". This uniformity in `d` is what makes 8.3 quasi-polynomial: with `d ≤ C L^C` and `M ≤ exp(C L^C)`, a bound `M^{E(d)}` is `exp(C L^C)` only if `E` is polynomial in `d`. The supplier does not give that. NilmanifoldsAndNilsequences, Convention 6, defines its bounds `C M^E` with "natural numbers `C`, `E` depending only on `d`, `s`", and its sections are stated so: 3.4 gives `(C M^E/ρ)^d` pieces "with … an exponent depending on `d`", 4.2 gives `‖F'‖_Lip ≤ C M^E ‖F‖_Lip`, 5.2 `C max(M_i)^E`, 5.3 `(C M K/ε)^E`, 5.4 output dimension `(C M)^E` and `‖F‖_Lip ≤ (C M (1 + K))^E`, 6.3 `(C M/ε)^E`. NilsequenceEquidistribution says the same of them (its 2.4: "the efficient form of NilmanifoldsAndNilsequences 5.3, which is stated for `H = G_s` with constants depending on `d`"; its 2.3 likewise of 2.4) and re-proves the forms it needs.

So the following are written as if supplied and are not: the freezing bound `(M^{C d^C}, d)` of 1.1 (from 4.2 and 2.5); the splitting bound of 1.2 (from 3.4); `(η/M)^{C d^C}` and `((M/η)^{C d^C}, C d)` in 1.3 (from 5.3–5.4); the count of presentations, the locally constant pieces and the embedded nilcharacter in 4.2 (from 2.4, 6.3, 5.3–5.4; 2.4 states no count at all); the comparison of coordinates in 5.2 (from 3.2, 4.1); the cyclic nilsequence of 0.4 (from 5.2). In 2.2 the route offers "NilmanifoldsAndNilsequences 5.3, or the efficient vertical expansion of NilsequenceEquidistribution 2.4": only the second gives `(ε/M)^{C (d+1)^C}`.

The smallest repair: where NilsequenceEquidistribution already states the efficient form, cite it (its 2.3 for the comparison of complexities, its 2.4 for basepoint normalisation and the vertical expansion, its 2.6 as 2.1 already does). For what no roadmap states with exponents polynomial in `d`, state it here as targets with the locators the README already has in its references: partitions of unity with count `(1/ε)^{C d^C}` and Lipschitz constant `(M/ε)^{C d^C}` (LSS, Lemma B.3), nilcharacters of a given frequency of height at most `M` with output dimension `2^{C d^C}` and Lipschitz constant `M^{C d^C}` (LSS, Lemma B.4), quotients (LSS, Lemma 3.10), products, and the count of presentations, with a sentence that they belong in NilmanifoldsAndNilsequences Layers 2, 3 and 5. A sentence in Convention 5 saying which form is used would then be true.

## R02 (P2) — The embedding bullet of 1.3 is false: its complexity bound depends neither on the height of the vertical frequency nor on a lower bound for `K`

1.3 (lines 257–259) says that if `F` has vertical frequency `η` and `‖F‖_∞ ≤ K`, then `F/(2K)` is a coordinate of the nilcharacter `(F/(2K), F_η · (1 − |F/(2K)|²)^{1/2})` "of complexity `((M K)^{C d^C}, d)`". By Convention 3 that complexity bounds the Lipschitz constant and the height of the frequency. Take the circle of degree `1` (`d = 1`), `F(x) = e(kx)/k` and `K = 1`: `‖F‖_Lip = 1/k + 2π < 8 = M`, so the bound is `8^C`; but the frequency has height `k`, and `F_η` is `e(kx)` times a constant unit vector, so the second coordinate has Lipschitz constant at least `2πk (1 − 1/(4k²))^{1/2} > 5k`. For `k > 8^C` the statement fails. It also fails for small `K`: on `ℝ²` with `G_2 = {0} × ℝ`, `F(x, z) = K (1 + ½ sin(2πmx)) e(z)` with `m ≈ M/(4K)` has `‖F‖_Lip ≤ M` and `‖F‖_∞ ≤ 3K/2`, while `F/(3K)` has Lipschitz constant about `M/(12K)`, unbounded as `K → 0`.

LSS, Lemma B.4, on which the construction rests, assumes the frequency has height at most `M`, and the supplier's existence statement has `(C M (1 + K))^E` with `K` the size of the frequency. Add the hypotheses "`η` of height at most `K`" and "`K ≥ 1`" (or put `max(K, 1/K)` and the height in the bound). The three uses are unaffected: in 1.3's last bullet and in 4.2 the frequency comes from the vertical decomposition with height at most `(M/η)^{C d^C}`, and in 7.3 the frequency is trivial and `K = 1`.

## R03 (P2) — The `*Needs:*` lines cite supplier sections as bare lists after the roadmap's name, and the repository's tools drop every listed number that is also a section of this roadmap

On a `*Needs:*` line the content repository's citation reader (`.github/scripts/gen_umbrella.py`, `drop_ambiguous`) treats an id with no sign of its own, after a bare opener, as possibly this roadmap's own and discards it when this README has a section of that number. This README has sections `0.1`–`8.4`, and its lines have the form "NilsequenceEquidistribution 2.2, 3.1, 4.1, 4.5". Running that reader on the README: 15 of 127 citations are dropped. They are: in 5.3, NilsequenceEquidistribution 3.1 and 4.1 (Leng's theorem and the factorisation, the two inputs the step exists for); in Layer 6, its 1.2 and 3.1; in 1.1, NilmanifoldsAndNilsequences 4.2 and 5.2; in 4.2, its 4.2 and 5.3; in 5.2, its 4.1; in 3.1, AlmostPeriodicityAndBohrSets 7.1; in 5.1 and 7.1, NilpotentLieHeightsAndFiltrations 4.2; in 0.4, GowersUniformityNorms 4.1 (line 202, and in prose at line 194); and PolynomialOrbitsAndCubeGroups 4.1 in the prose of 2.1 (line 330). The supplier edges are lost without a trace, so the dependency graph built from these lines is wrong.

Write each with the roadmap's name and a sign: `NilsequenceEquidistribution §§2.2, 3.1, 4.1 and 4.5`, `NilmanifoldsAndNilsequences §§0.2–0.3, 2.5, 4.2 and 5.2`, `NilpotentLieHeightsAndFiltrations §§5.4 and 4.2`, `GowersUniformityNorms §§3.2, 4.1 and 6.2–6.3`, `NilpotentLieHeightsAndFiltrations Layer 8`, and so on for all 24 lines (a section added here later would otherwise silently drop more).

## C01 — The definition of a correlation structure (4.1) does not say that `F` is a nilcharacter

4.1 asks of `F` only a vertical frequency, a Lipschitz constant and an output dimension, and then sets `χ_h(n) = F(g_h(n)Γ)`. LSS, Definition 6.1, asks for nilcharacters `χ_h`, that is `‖F‖₂ = 1` pointwise, and 4.3, 7.2 and 8.1 use it (the trace of `χ ⊗ conj χ` is `1` in every transfer of correlation; 7.2 says "a nilcharacter `χ_h` of a correlation structure"). Add "with `‖F(x)‖₂ = 1`" to the definition.

## C02 — The symbol group *Symb_J* is defined for every downset `J`, but a nilcharacter of multidegree `J` is defined only when `J` has one maximal element

1.4 speaks of "nilcharacters `χ, χ'` of multidegree `J`" and of *Symb_J(ℤ^k)*. A nilcharacter needs a top layer for its vertical frequency (NilmanifoldsAndNilsequences 5.4: "the top layer of the respective filtration"; GTZ, Definition 6.22, takes a single index `d`), and for a downset with several maximal elements there is none. LSS, Definition 7.3, uses `J` for the multidegree of the error, which is where the general downset comes from. Say in the definition that `J` is the downset of one multidegree, as the symbol-calculus bullet already does for dilations.

## N01 — Sections 3.2, 4.1 and 7.2 have no `*Needs:*` line

The line after 3.3 lists what 3.2's route uses, and the line after 7.3 lists 7.1–7.2, so an implementer of 3.2 or 7.2 alone cannot read off its inputs. A line each would do (3.2: 3.1 and the two sections of AlmostPeriodicityAndBohrSets; 7.2: Layer 6, 7.1, 1.2).

## N02 — Two references that are hard to read

In 1.1, "(the case `k = 1`)" refers to the degree `k` of the supplier's reparametrisation statement, two lines after `k` is the number of variables of `T : ℤ^ℓ → ℤ^k`. In Downstream consumers, "GowersUniformityNorms 5" is its Layer 5.

## N03 — Sanders' paper is listed twice in the References

Lines 894–895 and 900–901 are the same entry with two glosses.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | GowersUniformityNorms 3.2 | yes, on main | yes | nesting, 1-bounded bound |
| 0.1 | GowersUniformityNorms 6.1–6.3 | yes | yes | cubes, derivative formula (an identity), Freiman invariance |
| 0.2 | NilmanifoldsAndNilsequences 5.1–5.2 | yes, at its open head | yes | definition; raising the degree |
| 0.3 | NilmanifoldsAndNilsequences 5.1–5.2 | yes | yes | circle and torus nilsequences |
| 0.3 | ProbabilisticAndMetricNumberTheory §2.5a | yes, on main | yes | `weyl_sum_linear_inverse`, geometric-sum bound |
| 0.4 | GowersUniformityNorms 3.2, 4.1, 6.2–6.3 | yes | yes | phase invariance for characters at `k ≥ 2`, ambient comparison |
| 0.4 | NilmanifoldsAndNilsequences 5.2 | yes | no | product complexity `C max(M_i)^E`, exponent depending on `d` (R01) |
| 0.4 | NilmanifoldsAndNilsequences 6.1 | yes | yes | nilsequences on `ZMod N` through `val` |
| 1.1 | NilmanifoldsAndNilsequences 0.2–0.3 | yes | yes | polynomial maps, cube groups |
| 1.1 | NilmanifoldsAndNilsequences 2.5, 4.2 | yes | no | `C M^E` with `E` depending on `d` (R01) |
| 1.1 | NilmanifoldsAndNilsequences 5.2 | yes | yes | reparametrisation keeps degree, dimension, complexity |
| 1.2 | NilpotentLieHeightsAndFiltrations 5.3–5.4 | yes, on main | yes | free multidegree model, universal property |
| 1.2 | NilmanifoldsAndNilsequences 3.4 | yes | no | count `(C M^E/ρ)^d`, exponent depending on `d` (R01) |
| 1.3 | NilmanifoldsAndNilsequences 5.3–5.4 | yes | no | `(C M K/ε)^E`, `(C M (1+K))^E` (R01, R02) |
| 1.4 | NilmanifoldsAndNilsequences 5.2 | yes | yes | lowering the degree of a `G_s`-invariant function (its bound: R01) |
| 1.5 | NilpotentLieHeightsAndFiltrations 6.1–6.2 | yes | yes | squarefree algebra, polarisation, block symmetry |
| 2.1 | NilsequenceEquidistribution 2.6 | yes, at its open head | yes | `M^{C d^E}`, derivative sequences |
| 2.1 | NilmanifoldsAndNilsequences 4.2 | yes | yes | the normalisation; the efficient bound is in NilsequenceEquidistribution 2.4 |
| 2.1 (prose) | PolynomialOrbitsAndCubeGroups 0.4, 4.1 | yes, at its open head | yes | Leibman square, its lattice and quotient by `Δ(G_s)` |
| 2.2 | NilmanifoldsAndNilsequences 5.3, 6.1 | yes | 5.3 no (R01); 6.1 yes | |
| 2.2 | NilsequenceEquidistribution 2.4 | yes | yes | efficient vertical expansion |
| 3.1 | AlmostPeriodicityAndBohrSets 5.4, 7.1–7.2 | yes, on main | yes | chord sets; 7.2 gives the upper inclusion and size, the lower inclusion is 3.1's own |
| 3.2 (route), 3.3 | AlmostPeriodicityAndBohrSets 3.4, 5.5 | yes | yes | rank `≤ C L⁴`, widths `≥ e^{−C L}`, chord set in `2A − 2A` |
| 4.2 | NilmanifoldsAndNilsequences 2.4, 4.2, 5.3–5.4, 6.3 | yes | no | exponents depending on `d`; 2.4 states no count (R01) |
| 4.2 | NilpotentLieHeightsAndFiltrations 4.2 | yes | yes | canonical degree–rank filtration, `exists_canonicalDegreeRank` |
| 5.1 | NilpotentLieHeightsAndFiltrations 1.2–1.4, 4.2 | yes | yes | explicit Cramer bounds `r! Mʳ` |
| 5.1 | NilmanifoldsAndNilsequences 0.5 | yes | yes | horizontal Taylor coefficients |
| 5.2 | NilmanifoldsAndNilsequences 3.2, 4.1 | yes | no | metric comparisons with exponent depending on `d` (R01) |
| 5.2 | NilpotentLieHeightsAndFiltrations Layer 8 | yes | yes | coordinates of the second kind |
| 5.3 | NilsequenceEquidistribution 2.2, 3.1, 4.1, 4.5 | yes | yes | periodicity of rational sequences, Leng's theorem, factorisation, transfer |
| Layer 6 | NilsequenceEquidistribution 0.2, 1.2, 2.5, 3.1, 4.5 | yes | yes | many-shifts lemma is the second bullet of 0.2 |
| 7.1 | NilpotentLieHeightsAndFiltrations 5.4, 4.2 | yes | yes | free degree–rank model |
| 7.1 | NilmanifoldsAndNilsequences 1.2, 2.5 | yes | 1.2 yes; 2.5 no (R01) | quotient complexity |
| 7.1 | ScatteringDiagrams §0.4 | yes, on main | yes | *BCHGroup* over a commutative `ℚ`-algebra |
| 8.2 | NilsequenceEquidistribution 3.1, 4.5 | yes | yes | |
| 8.3 | GowersUniformityNorms 4.1, 6.3 | yes | yes | `U^2` inverse statement |
| 8.3 | AlmostPeriodicityAndBohrSets 3.4, 5.4–5.5, 6.1 | yes | yes | regular Bohr sets in 6.1 |

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 0.1 cube counts, Check | `[2]`, `k = 1, 2` | `4`; `2 + 4 + 0 = 6`; upper bounds `4`, `8` | holds | none |
| 0.1 derivatives | 1-bounded `f`, norm `≥ δ` | identity of cube sums; proportion and threshold `δ^{2^{k+1}}/(2C)`, so `‖Δ_h f‖ ≥ c δ²` | holds | none |
| 0.2 (README and Lean) | `N = 1`; general `N` | slopes `≤ 4N`, closing slope `≤ 4`; `‖F‖_∞ ≤ 1`; circle presentation of height `1`; `𝔼|f|² ≥ c δ^{2^{s+2}}` | holds | none |
| 0.3 cutoffs, partitions | `εN < 4`; `εN ≥ 1` | transition narrower than `1` needs Lipschitz `2N ≤ 4q/ε`; blocks `≤ 2/ε`, remainders `≤ q`, short mass `< εηN/4`, some `P` with mean `≥ 3η/4` | holds | none |
| 0.3 major arcs | LSS, Lemma 7.1 | source prints `δ^{O(1)} N` for an average; `‖qΘ‖ ≤ δ^{−O(1)}/N` both | matches as read | none |
| 0.4 | `I` shorter than `N/2`; window `⌈ηN⌉` | `a + b − c − d ∈ (−N, N)`; `ℓ¹ ≤ (#I/#J)^{1/2} ≤ η^{−1/2}`; error `(2⌈ηN⌉/N)^{1/2^k}`; `η = 1/N` gives `φ = 1_I` | holds | none |
| 1.1 | LSS, Lemma C.2 | `(M^{O(d^{O(1)})}, d)`; `(M, d)`; `(M, d)` | matches | R01 for the supplier |
| 1.2 | LSS, Lemma C.6 | `R ≤ (M/ε)^{O(d^{O(1)})}`, `ε < 1/2` | matches | R01 |
| 1.3 embedding | circle, `F = e(kx)/k`, `K = 1`, `M = 8` | claimed `8^C`; Lipschitz `> 5k`, height `k` | false as stated | R02 |
| 1.4 definition, `NilcharEquiv` | LSS, Def. 7.3; GTZ, Def. 6.22 | error degree `< s` both; output dimensions `≤ D` | matches | C02 |
| `nilcharEquiv_refl` | `d = 0`; `s = 1`; `d ≥ 1` | `M^0 = 1`, one constant of modulus `≤ 1`; constant; quotient by `G_s` drops weight-`s` coordinates, Lipschitz `2M` | holds | none |
| `nilcharEquiv_trans` | LSS, Lemma C.1 | `≤ D M²` terms, bound `2M²`, dimension `2d ≤ ⌈C⌉d` | holds | none |
| `exists_corr_of_nilcharEquiv` | LSS, Lemma 7.4 | `≤ D₂ ⌊M⌋` terms sum to `𝔼 f χ_i`; one is `≥ ρ/(MD)`; `C = 1` | holds | none |
| 1.4 Checks | `e(αn²)`, `α ∉ ℚ`; `q = 2` | quotient `e(−βn)`; `e(−αn²)` has zero Bohr coefficients and mean square `1`; `e(4αn²) = χ⁴` | hold | none |
| 2.1 | `s = 1` | `G^□ = Δ(G)`, product constant in `n` | holds | none |
| 2.2, `converse_interval` | `s = 0`; `d = 0` | `‖f‖_{U^1} = |𝔼 f| ≥ ε/M ≥ (ε/M)^{C}`; degree-0 presentation forces `d' = 0` | holds | none |
| `converse_cyclic` | route through 0.4 | piece of mass `ε/K`; cutting with `η ≈ (X/2)^{2^k}/4` or `η = 1/N` | holds | none |
| 2.2 Check | `e(n²/(2N))`, `N` odd | shift by `N` multiplies by `e(n + N/2) = −1` | holds | none |
| 3.1 | `S = {0}`; `S = {1}` | `n ↦ n/N'` not constant; interval gives `aN'{n/N'} + γ`; Green–Tao, Cor. 10.5: `B(S, d^{−2d}ρ) ⊆ P ⊆ B(S, ρ)` | matches, with a nonzero frequency | none |
| 3.2, `bracket_linear_of_energy` | LSS, Lemma A.2; `d = 0` | `#H₁ ≥ δN`; supplier rank `C L⁴`, width `e^{−CL}` | holds | N01 |
| 3.3 | `ε = 0.07`; `ε' = 1/⌈1/ε⌉` | 15 classes; `ε' ≥ 2ε/3`, error `4ε'`, 9 classes, `L' ≤ C(d + L)` | holds | none |
| 4.1 | LSS, Def. 6.1 | five data items; source has nilcharacters `χ_h` | unit norm omitted | C01 |
| 4.2, 4.3 | LSS, Lemmas 6.2, 7.2, 7.5, Remark 7.6 | `(s − 1, s − 1)`; modulus inside; `(MD/ρ)^{−O(d^{O(1)})} N³`, `s ≥ 3` | matches | R01 for 4.2's route |
| 5.2 | `t · binom(n, i)`, `N ≤ i` | vanishes on `[N]`, `Taylor_i = t` | holds with `N ≥ 2s` | none |
| 5.3, Layer 6 | LSS, Lemmas 8.3, 9.1 | `ρ'^{−1}`, `M' ≤ O(M)`, `D' = D`, `d' ≤ O(d)`; two `Dep` entries; one `Pet` or two `Lin` | matches | R03 |
| 7.1 | LSS, Def. 10.3, Lemma 10.4, Def. 10.7; GTZ, Def. 9.1 | weight `> s − 1`, or `= s − 1` with `r > r*`; `Pet` once or two beyond `D*` | matches | none |
| 7.3 | LSS, Lemma 6.3, Theorem 6.4; small `N` | `𝔼|Δ_h f| ≥ c δ^{2^{s+1}}`; first coordinate mean `≥ c δ^{2^{s+2}}`; multidegree `(1, 1) ≤ (1, s − 1)` | holds | none |
| 8.1, 8.2 | LSS, Lemma 12.1 and §12; GTZ, §7 | "periodic" unused in the proof; both sources `s ≥ 3` | matches | none |
| 8.3, `inverse_theorem_interval` | `N = 1`; `s = 1`; `δ = 1/2` | `ψ = 1`, value `|f(0)| ≥ δ`; `max|f̂| ≥ ‖f̃‖²_{U^2} ≥ cδ²`; `L = 1.69` | holds | R01 for the bounds |
| 8.4, `inverse_theorem_cyclic`, Corollary | accuracy `η/(2M)` | loss `≤ η/2`; exponent `2CL^C · C(CL^C + 1)^C ≤ C'L^{C'}` | holds | none |

- Downstream use: inverse theorem on `[N]` (8.3; Summary and LSS, Theorem 1.2), 5 clauses: 1-bounded `f` on `[N]` → Convention 1, `interval`; `U^{s+1}[N]` norm → GowersUniformityNorms 6.2; nilsequence of degree `s` and complexity `(M, d)` → NilmanifoldsAndNilsequences 5.1, `IsNilseqLE`; `L`, `C` → Convention 5; correlation → Mathlib sums.
- Downstream use: converse (2.2), same 5 clauses, same providers. Downstream use: inverse theorem on `ℤ/N` (8.4), 5 clauses: as above with `IsCyclicNilseqLE` → NilmanifoldsAndNilsequences 6.1 and the norm → `relGowersNorm k Finset.univ`. All three are stated in `Suggested.lean`.
- Source locators read at the text: 31 in LSS (arXiv v3), 12 in GTZ (arXiv v5), 5 in Green–Tao's `U^3` paper (arXiv v4), Leng arXiv:2212.09635 Theorem 8.
- Library declarations opened at the pinned commits: Mathlib `Nat.exists_prime_lt_and_le_two_mul` (`Mathlib/NumberTheory/Bertrand.lean`), `IsAddFreimanIso` (`Mathlib/Combinatorics/Additive/FreimanHom.lean`), `fourierCoeff` (`Mathlib/Analysis/Fourier/AddCircle.lean`); Tau Ceti `ZLattice.successiveMin`, `exists_linearIndependent_gauge_eq_successiveMin`, `prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume`. No Gowers norm or nilsequence in Tau Ceti at the pinned `2fd255d` (the newer Tau Ceti pinned on main has begun `TauCeti/Combinatorics/Additive/GowersNorm/`).
- Cross-roadmap citations resolved: the 37 rows above, at main and at the open heads of NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups and NilsequenceEquidistribution; all 45 supplier declaration names of the contracts found; the prototypes in `Suggested.lean` agree with the suppliers' definitions.
- Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: the automatic targeted build of this head passed. My own run at the branch's pins was not possible (see Not verifiable); the file elaborated at main's pins with nine `sorry` warnings, all theorems, and a one-tactic probe (`rfl`, `simp`, `infer_instance`) closed none. Elaborated types compared with the README: no needed binder lost. Nothing changed outside the folder.
- Overlap check: read NilmanifoldsAndNilsequences, NilsequenceEquidistribution, GowersUniformityNorms; nothing shared (each names this roadmap as owner of the inverse theorems, the converse, equivalence and symbols; this roadmap cites their sections for everything else).

Source independence: 49 passages compared with 4 sources, none shared beyond formulas and lists of hypotheses; largest share LSS, 56 of 85 locators; contents compared with LSS: Layers 0–3 are the roadmap's own; Layer 4 ↔ §§6–7, Layer 5 ↔ §8, Layer 6 ↔ §9, Layer 7 ↔ §§10–11 with Lemma 6.3 and Theorem 6.4, Layer 8 ↔ §12, an order forced by 4.3 → 5.3 → Layer 6 → 7.2 → 7.3 → 8.1 → 8.2.

Research link: 8.3 is the inverse theorem of Leng, Sah and Sawhney (2024), which quantifies Green, Tao and Ziegler (2012); it is the input to their bound for sets without `k`-term progressions (LSS, Theorem 1.3) and to counts of linear patterns in the primes. Rests on the README's Downstream consumers and LSS §1.

Scope: mainstream mathematics — Green–Tao–Ziegler, Ann. of Math. 176 (2012), venue verified through Crossref, states the inverse theorem and the nilcharacter calculus; the quasi-polynomial bounds are Leng–Sah–Sawhney, arXiv:2402.17994v3, a preprint with no journal reference on arXiv or Crossref, counted together with it.

## Not verifiable

- Elaboration at the branch's own pins (Mathlib `1b1ccf4b`, Tau Ceti `2fd255d`): the package cache for these pins was no longer present when I ran it; I rely on the automatic build of this head and on a run at main's pins.
- Green–Tao's `U^3` paper was read in its arXiv version (v4), whose numbering I did not compare with the printed one; its venue was not verified.
- Green–Tao–Ziegler's `U^4` paper, Green–Tao's *Linear equations in primes* §11 and Sanders 2012: cited only as the sources or a supplier cite them; not opened.
- openai/math at `adc7f124` (Provenance): not read, so `Suggested.lean` was not compared with it.

Automatic checks set aside as false positives: the report that a code-font name of the README is not declared in the Lean file, for the Freiman-invariance theorem of GowersUniformityNorms, which the README lists among that supplier's names and which exists in that roadmap's Lean file.

## Source issues

- **Misprint** in LSS at Lemma 7.1, p. 29: the source says an average of 1-bounded terms over `[N]` is at least `δ^{O(1)} N`; it should be at least `δ^{O(1)}`; affects nothing.
- **Gap** in LSS at Lemma 8.2, p. 35: the source says boundedness of a polynomial sequence on `[N]` bounds its `i`-th Taylor coefficient by a multiple of `N^{−i}` for every `N`; it should assume `N` at least a multiple of the degree; affects a stated result.
- **Gap** in LSS at the proof of Lemma A.1, p. 76: the source says the rounded sums take at most `11^d` values because few lattice points lie near the origin; it should first replace each `ε_j` by the reciprocal of an integer; affects the proof.
- **Misprint** in LSS at the proof of Lemma A.1, p. 76: the source says the rounded relation holds for `δN⁴` additive tuples; it should be `δN³`; affects nothing.
- **Misprint** in LSS at Lemma A.2, p. 75: the source says the four functions are defined on a single set `H`; it should be `f_i` on `H_i`, as in Lemma A.1; affects nothing.
- **Gap** in LSS at Lemma A.6, p. 76: the source says the bracket-linear form holds for every frequency set `S`; it should assume `S` contains a nonzero frequency, since `n ↦ n/N` on the whole group is a counterexample otherwise; affects a stated result.
- **Misprint** in LSS at Lemma 12.1, p. 65: the source says the multidegree `(1, s − 1)` nilcharacter is periodic, a word its proof does not use; it should be omitted; affects nothing.

## For the human reviewers

- **Licence.** The Provenance section of the README says the roadmap was extracted from a Lean development partly derived from openai/math (Apache-2.0, commit `adc7f124`); that repository was not read, so `Suggested.lean` was not compared with it.
- **Not tested.** Green–Tao's `U^3` paper, on which 3.1 and the `s = 2` case of 8.3 rest, was read only in its arXiv version (v4).
