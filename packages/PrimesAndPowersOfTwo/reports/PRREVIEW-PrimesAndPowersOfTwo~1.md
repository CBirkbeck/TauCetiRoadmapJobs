# Review of PrimesAndPowersOfTwo (pull request #10539 at 519ce94)
**Verdict:** accepted

**Summary.** Accepted: no statement was found false, unsupported or unowned. Every Check and every finite statement was recomputed (Erdős's progression, the covering system, the singular-series values, the mean value of 3.6, the representation counts), and the statements of Layers 0 and 3 to 5 were read against Gallagher's two papers and Montgomery–Vaughan at their locators. There are five small corrections and one format note, none blocking; the main one is that the pinned Tau Ceti already defines the exponential sum over primes that `Suggested.lean` copies. Two points are left for the human reviewers: Nathanson's book could not be read, and the Lean file was compared with the author's public repository in one file only.

## C01 — The pinned Tau Ceti already defines the exponential sum over primes, so the local copy and the reason given for it should go

The supplier contracts say that `Suggested.lean` "keeps a local copy of `primeExpSum` with the same arguments and body, because it is not importable at the pins" (README line 742), and the module docstring repeats it (lines 27–28). A reader concludes that the library has no such function. It has: `TauCeti.primeExpSum`, in `TauCeti/NumberTheory/CircleMethod/PrimeExpSum.lean` at the pin, is `∑ n ∈ Icc 1 N, (Λ n : ℂ) * expTwoPiI (n * α)`, the body of the local definition at line 318, and the same file proves Parseval's identity as `TauCeti.integral_norm_sq_primeExpSum`. The paragraph "Already in Mathlib or Tau Ceti and therefore not targets" (line 679) does not list it either.

In a scratch copy of the file I added `public import TauCeti.NumberTheory.CircleMethod.PrimeExpSum`, deleted the local definition and wrote `open TauCeti (primeExpSum)` after the `namespace` line: it elaborates with the same 48 `sorry` warnings and no statement's text changes. The repair is that change, with the sentence at line 742 and the last bullet of the docstring replaced by the library name, `TauCeti.primeExpSum` and `TauCeti.integral_norm_sq_primeExpSum` added under "From Tau Ceti", and the function named in the paragraph at line 679.

## C02 — The divisor bound used in 3.6 and 5.1 is a Tau Ceti declaration that no *Needs* line names

The route of 3.6 truncates the singular series at `R = 2^(L/k)` "by 3.5 and the divisor bound" (line 388), and 5.1 sums the term `τ(|n|) log N/N^θ` of 4.4 over the differences. Both need `τ(n) ≤ C_ε n^ε` with `ε` of the order `1/k`; the bound `τ(n) ≤ 2√n` is not enough, since `R` is only `N^(1/k)`. The *Needs* line of 3.6 gives Mathlib `Nat.divisors`, which is the set of divisors, and that of 5.1 gives nothing for it, so an implementer does not learn where the bound comes from. It is `TauCeti.exists_pos_card_divisors_le_rpow` in `TauCeti/NumberTheory/ArithmeticFunction/DivisorBounds.lean` (for every `ε > 0` there is `C > 0` with `#n.divisors ≤ C n^ε`). Name it on the two *Needs* lines and under "From Tau Ceti".

## C03 — CircleMethodThreePrimes §4.2 states the arcs only for `Q = (log N)^B`; what Layers 4 and 5 use at `P = N^θ` are the Tau Ceti declarations

The *Needs* lines of 4.4 and 5.1 cite CircleMethodThreePrimes §4.2, and the supplier contracts list "the arcs (§4.2)". That section fixes `Q = (log N)^B` and proves disjointness and the approximation on the minor arcs for that `Q`. Here the arcs have `P = N^θ`. The statements that cover this are the ones the same lines already name: `TauCeti.pairwiseDisjoint_majorArc` (under `2Q³ < N`) and `TauCeti.exists_abs_sub_div_le_of_mem_minorArcs` (under `1 ≤ Q` and `2Q² ≤ N`), both for an arbitrary real `Q`. Nothing is unsupported, but the citation of §4.2 credits a section with more than it states and adds a scheduling edge that is not needed. Either drop §4.2 from the two lines and the contract, or say in the contract that only the Tau Ceti declarations are used beyond `Q = (log N)^B`. The condition `2P³ < N` also forces `θ < 1/3`; it would help to say so where `θ₀` is introduced in 4.4.

## C04 — The coefficient `m_χ(n)` of 4.2 is defined through "an exceptional zero" and is determined only when that zero is unique

Section 4.2 sets `m_χ(n) = −n^(β−1)` "if `β` is an exceptional zero of `χ` for `κ` and `P`" (line 437), and `mainCoeff` takes `h.choose` of the existence statement (line 354). For `κ` above the `κ₀` of 4.1 a real character may have two real zeros in `[1 − κ/log P, 1)`, and the definition then depends on a choice. No stated result is affected: `sum_primitive_shortInterval_le` quantifies over `κ ≤ κ₀` with `κ₀` existential, so it can be taken below the `κ₀` of 4.1, where the zero is unique. The README should say that `m_χ` is used only for such `κ`; in Lean, the largest exceptional zero (`sSup {β | IsExceptionalAt κ P χ β}`) gives the same function there without a choice.

## C05 — Section 4.1 adds a third exceptional-zero predicate without saying how it relates to the two the suppliers define

AnalyticNumberTheoryPartI §0.1 defines a `c`-exceptional zero by `1 − c/log N < β < 1` with `N` the conductor, and ZerosOfLFunctions §6.3 defines *IsExceptionalZero* through the analytic conductor. `IsExceptionalAt κ P χ β` uses `1 − κ/log P ≤ β` with `q ≤ P`. Since `log q ≤ log P`, it implies the predicate of §0.1 at every width `c > κ`; one clause saying so in 4.1 lets a reader pass between them. It is also worth stating its consequence: §0.1 says that its predicate holds for no character at widths `c ≤ c_LS` (by AnalyticNumberTheoryPartI §0.34), so with that supplier the term `E` of 4.4 is absent for `κ < c_LS`. The statements here remain true as they stand, since they only allow for the term.

## N01 — Three small points of form

The docstrings of Layer 0 and its section comment in `Suggested.lean` say "exponent of `a` modulo `d`" where the README says "order"; one word for it would help. `dvd_pow_sub_one_iff_orderOf_dvd` follows from `orderOf_dvd_iff_pow_eq_one` by one rewrite (with `ZMod.natCast_eq_natCast_iff`, `Nat.ModEq.comm` and `Nat.modEq_iff_dvd'`), so it could be marked as a sanity check. In 2.3 the sentence "The progression is Erdős's" has no locator of its own beside the sequence number.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 0.1 divisibility and order | `d = 0`; `d = 1`; `a = 2, d = 4, k = 0` and `k = 1` | `d = 0`: both sides are `a = 1 ∨ k = 0`; `d = 4`: `orderOf = 0`, both true at `k = 0`, both false at `k = 1` | holds; proved in a scratch file by one rewrite |
| 0.1 `d < a^e`, count of exponents | `a = 2, d = 7`; `d = 1`; `a = 0, d = 1` | `e₂(7) = 3`, `7 < 8`; `e(1) = 1`, `1 < a`; count `≤ ⌊(K−1)/e⌋ + 1 ≤ K/e + 1` | holds |
| 0.2 Romanov's series | `a = 2, x = 2`; Euler factor ratio | `q ∈ {1, 3}`, sum `1 + 3/4`; `(1 + p/(p−1)²)/(p/(p−1)) = 1 + 1/(p(p−1))`; `D ≤ a^(x²)` | holds; Gallagher Lemma 4, p. 133 |
| 1.1 second moment | `K = 1`; `N = 0, 1`; `r₂(4), r₂(5), r₂(21), r₂(127)` | `π(X)` solutions; sums `0`; `1, 1, 4, 0` | holds |
| 1.2 first moment | `N = 3, a = 2` | `r₂(1) + r₂(2) + r₂(3) = 0` | holds; threshold needed |
| 1.3 Romanov | Cauchy–Schwarz with 1.1, 1.2 | `(cN)² ≤ #· C N` | holds |
| 2.1 covering systems | residues mod 24; system without `23 mod 24`; empty system | all 24 covered; `23` uncovered; `∑ 1/m = 32/24 = 4/3` | holds |
| 2.2 obstruction, progression | `k < r i` (negative multiple of `m i`); `p i ∈ {0, 1}`; `a = 0` | `a` is a unit mod `p i` since `a^(m i) ≡ 1`; `p i = 0` forces `a = 1, n = 1`; `k > l`: `n − 2^k ≡ 1 mod 2^(l+1)` | holds |
| 2.3 Erdős's progression | residues; `n − 2^k = p i` mod `5592405`, `k` mod 24; `t < 200` directly | `11184810 = 2·3·5·7·13·17·241`; residues `1,1,2,8,11,121 = 2^0,2^0,2^1,2^3,2^7,2^23`; `2^24 ≡ 1`; no bad pair `(p, k)`; no representation for `t < 200` | holds |
| 2.4 densities | `N < 7629217`; count of terms | left side negative; `⌊(N − 7629217)/11184810⌋ + 1 ≥ N/11184810 − 1`; `127, 149, 251` not `p + 2^k` | holds |
| 3.1 large values of `G` | `α = 0, 1/2`; `L = 0, 1, 2`; `η = 0` | `|G| = L`; digits of `1/2`: `1, 0, 0, …`; `L = 2` with a change: `|G| ≤ √2`, `η ≥ 0.29`; `0 · log(e/0) = 0` in Lean | holds; Gallagher Lemmas 1, 2, pp. 132–133 |
| 3.2 rational points | `q = 3`, `L = 8`; `q = 1, 2` | `G(1/3) = −4`; `|G(0)| = |G(1/2)| = L` | holds; Lemma 3, p. 133 |
| 3.3 differences | `L = 3`: `r₂,₂(0)`, `r₁,₁(6)`; `k = 1`; `q = 1` | `15 ≤ 18`; `1`; `r₁,₁(0) = L`; sum `L^(2k) ≤ L^(2k) + L^(2k−1)` | holds; Lemma 5, p. 134 |
| 3.4 mean of `n/φ(n)` | `L = 0, 1`; weight at `f = r₀` | empty sums; `(r/φ(r))²/log r` and `(r/φ(r))²/L` with `r ≤ 2^L` | holds; Lemmas 7, 8, 10, pp. 135–137 |
| 3.5 singular series | Euler factors; `n = 2, 6, 30`; `n` odd; `n = 0` | `1 + 1/(p−1)`, `1 − 1/(p−1)²`; `1.32032`, ratios `2`, `8/3`; factor `0` at `p = 2`; divergent | holds |
| 3.6 mean of `𝔖₂` | `k = 2`, `L = 6, 10`; parse of the Lean sum | `0.92353`, `0.99970`; the subtraction is outside the sum | holds; Lemma 6, pp. 134–135 |
| 4.1 exceptional character | `κ ≤ 0`; `q = 1`; two characters | no `β`; only `χ = 1`; `log(N₁N₂) ≤ 2 log P` in §0.17 | holds |
| 4.2 short intervals | `N = 0, 1`; `P = N^θ`; smaller `κ` | vacuous; `1/2 ≤ C`; `C exp(−c/θ)`; a zero left out contributes `≤ exp(−κ(1/θ − 1))` | holds; Gallagher 1970 Theorem 7, p. 337; Montgomery–Vaughan Lemma 4.3 |
| 4.3 character sums | `m = 0`; `q = 1`; principal character; `r = 4r₀, 8r₀` in the real case | `q₁ = 1`, `c = φ(q)` or `0`; `c = 1`; `|c_q(m)| = φ(q)/φ(q₁)`; `1/φ(r/g) ≤ 2φ(g)/φ(r)` | holds; Montgomery–Vaughan Lemmas 5.4, 5.5 |
| 4.4 major arcs | `|n| ≥ N`; odd `n`; `θ` against `2P³ < N` | main term `0`; `𝔖₂ = 0`; needs `θ < 1/3` | holds; Gallagher Theorem 3, p. 127 |
| 5.1 mean square of `S G^k` | `N = 0, 1`; exponents | `0 ≤ 0`; minor arcs `N^(1+ε−θ) = N^(1−ε)`; `(1 − (log k)/k)^(2k−2) ≈ k^(−2)` | holds; Lemmas 12, 13, pp. 138–139 |
| 5.2 moments of `r'_k` | `k = 0`; `r'₁(21)`, `r'₂(8)`; small primes | PNT; `4`, `2`; `L^(2k−2) · O(N/L)` by Cauchy–Schwarz and 1.1 | holds; Lemma 14, p. 139 |
| 5.3 Gallagher's theorem | expansion of the square | `2(1+δ) − 4 + 2 = 2δ` times `N L^(2k)/log² N` | holds; Theorem 1, p. 125 |
| 5.4 almost all odd integers | `k = 1` | each exception contributes `(2L^k/log N)²` | holds |
| 5.5 two primes and `k` powers | `r''₁(6)`, `r''₂(8)`, `r''₁(11)`; odd `N` | `1, 1, 4`; `r'' ≤ 2L^k` | holds; Theorem 2, p. 125 |
| 5.6 Linnik's theorem | `C (log k)²/k < 1` | `r''_k(N) > 0` | holds |
| C01 `primeExpSum` | scratch copy importing the Tau Ceti module | same body; 48 `sorry` warnings, no error | copy is redundant |
| C02 divisor bound | `R = N^(1/k)` against `τ(n) ≤ 2√n` | `√(kN)/N^(1/k)` unbounded | library bound needed |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | AnalyticNumberTheoryPartI §0.17 | yes | yes | distinct real primitive characters, conductors `> 1` |
| 4.1 | ZerosOfLFunctions §§6.3, 6.4 | yes | yes | at most one zero, real and simple, real character only |
| 4.2 | RieszSumsOverPrimesAndExceptionalZeros §1.4g | yes | yes, part (a) | conductor `≥ 3`, `2 ≤ T ≤ X` |
| 4.2 | AnalyticNumberTheoryPartI §§1.4d, 1.7 | yes | yes | `Q, T ≥ 2`, `1/2 ≤ σ ≤ 1`, log-free |
| 4.2 | ZerosOfLFunctions §§6.3, 6.4, 8.3 | yes | yes | 8.3 at `K = ℚ` for the character modulo `1` |
| 4.4 | ExplicitZetaBounds §6.3 | yes | yes | Gallagher's lemma with `π² T²` |
| 4.4 | CircleMethodThreePrimes §§2.1, 4.2 | yes | 2.1 yes; 4.2 for `Q = (log N)^B` only | C03 |
| 5.1 | CircleMethodThreePrimes §§2.1, 2.2, 4.2 | yes | 2.1, 2.2 yes; 4.2 as above | C03 |

- Source locators checked against the text: 26 of Gallagher 1975, 6 of Montgomery–Vaughan, 2 of Gallagher 1970; all agree. 8 of Nathanson and the sequence number not read.
- Library declarations opened at the pin: 11 of Mathlib (among them `Chebyshev.pi_ge_of_four_le`, `DirichletCharacter.norm_gaussSum_stdAddChar`, `gaussSum_mulShift_of_isPrimitive`) and 12 of Tau Ceti (the Selberg bound for prime pairs, the totient bound, the arcs, Ramanujan sums, `primeExpSum`, the divisor bound).
- Cross-roadmap citations resolved: 8 rows above, all on main; the dependency check prints `depcheck: 165 roadmaps, 1144 edges, 0 problem(s)` and the section check `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with 48 `sorry` warnings and nothing else; the 62 elaborated signatures were compared with the README, no binder lost. One-tactic probe: none of the 48 statements closes.
- Downstream use: Romanov's theorem (1.3), 4 clauses: prime → Mathlib `Nat.Prime`; `a^k`, `k ≥ 1` → stated; count up to `N` → `Finset`; `c`, `N₀` → 1.1, 1.2.
- Downstream use: Gallagher's mean square theorem (5.3), 5 clauses: `r'_k` → 5.2 `primePowCount`; `L` → `Nat.log 2 N`; odd `n` → stated; constant before `k` → stated; bound → 5.1, 5.2.
- Downstream use: Linnik's theorem (5.6), 4 clauses: two primes → Mathlib; `k` powers with exponents `≥ 1` → 3.3 `powTwoSum`; even `N ≥ N₀(k)` → stated; existence → 5.5.
- Filed text: none found.

Overlap check: read CircleMethodThreePrimes, SchnirelmannDensityAndAdditiveBases, RieszSumsOverPrimesAndExceptionalZeros, QuadraticTwistSelectionOverPrimes, DigitalFunctionsAndPrimes and AnalyticNumberTheoryPartI; nothing shared. CircleMethodThreePrimes owns the exponential sum over primes and the three-primes singular series (`φ(q)³`); RieszSumsOverPrimesAndExceptionalZeros §1.7b owns Gallagher's theorem for one modulus; this roadmap owns the average over all primitive characters (4.2) and the singular series with `φ(q)²`. No roadmap on main or open states Romanov's theorem or covering congruences.

Source independence: 22 passages compared with 3 sources, none shared beyond formulas and one clause of nine words; largest share Gallagher 1975, 26 of 42 locators; contents compared with Gallagher 1975: independent (Layers 3, 4, 5 draw on its §2, §1, §3 in another order, with Lemma 4 in Layer 0 and Lemma 9 in 4.1). Nathanson's book could not be read.

Research link: Layers 3 to 5 are Gallagher's 1975 proof of Linnik's theorem on two primes and boundedly many powers of two; Layer 4 uses the enlarged major arcs of Montgomery and Vaughan (1975), which rest on Gallagher's 1970 density estimate. This rests on the introductions of the two 1975 papers, which I read.

Scope: mainstream mathematics — Gallagher, Inventiones Mathematicae 29 (1975), 125–142, and 11 (1970), 329–339, and Montgomery–Vaughan, Acta Arithmetica 27 (1975), 353–370, read in the Göttingen and Warsaw library scans; Romanov's and Erdős's theorems in Math. Ann. (1934) and Summa Brasil. Math. 2 (1950), as Gallagher's references give them. Nathanson (Springer) not read.

## Not verifiable

- Nathanson, *Additive Number Theory: The Classical Bases*: Lemmas 7.8 to 7.11, Theorems 7.11 and 7.12, Section 7.7 and Exercise 6 at the pages given (sections 0.2, 1.1 to 1.3, 2.1, 2.2). The book is behind the publisher's paywall and no legal copy was found; the statements were checked by computation instead.
- The On-Line Encyclopedia of Integer Sequences, A080340, and the attribution of the progression of 2.3 to Erdős: the page could not be fetched through the sources service.
- The papers of Romanoff, Erdős and Linnik, which the README cites through Nathanson and Gallagher: not looked for.

## Source issues

- **Misprint** in Gallagher 1975 at References, item 10, printed page 141: the source says the paper of Montgomery and Vaughan is titled "On the exceptional set in Goldbach's problem"; it should be "The exceptional set in Goldbach's problem", as printed at Acta Arithmetica 27, p. 353; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- Licence: the README credits `github.com/sthubbar/goldbach-lean` (Apache-2.0, owned by the pull request's author). Its `entries/gallagher1975/ChallengeGallagher1975.lean` defines `tuples` and `pow2sum` with the bodies of `powTuples` and `powTwoSum` here; no other file was compared.
- Not tested: Nathanson's book (8 of 42 locators, Layers 1 and 2) could not be read, so the wording of those layers and their arrangement against its Sections 7.6 and 7.7 were not compared.
