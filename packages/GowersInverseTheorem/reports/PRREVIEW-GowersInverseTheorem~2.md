# Review of GowersInverseTheorem (pull request #3273 at ab46108)

**Verdict:** needs changes

**Summary.** Changes are needed. The seven findings of the previous review are repaired, but the full reading found three more: the bound on Taylor coefficients of bounded sequences (5.2) is false when `N ≤ s`; the symmetrisation step (8.2) is located in two sources that both assume `s ≥ 3`, so the `U^3` case of the inverse theorem, the base of the induction, has no located proof; and the route of 3.3 counts `11^d` residues where there can be more. There is one small correction and two format notes; the provenance of the Lean development and the arrangement of Layers 4–8 are left to the human reviewers.

## R01 (P2) — The Taylor-coefficient bound of 5.2 is false for `N ≤ s`: a lower bound on `N` is missing

In 5.2 (README lines 498–500) a polynomial sequence `ε` with `d(1, ε(n)) ≤ M` for `n ∈ [N]` is said to have `|Taylor_i(ε)|_{X_i} ≤ M^{C d^C} N^{−i}` for `1 ≤ i ≤ s`, for every `N`. Boundedness on `N` points cannot control a coefficient of order `i ≥ N`. Take `G = ℝ`, `Γ = ℤ`, with `G_{(j,1)} = ℝ` for `j ≤ i` and trivial beyond, and `ε(n) = t · binom(n, i)` with `N ≤ i`: `ε` vanishes on `[N] = {0, …, N − 1}`, so the hypothesis holds with any `M ≥ 2`, while `Taylor_i(ε) = ∂_1^i ε = t` is arbitrary. For `s = 1`, `N = 1`, `ε(n) = tn`: left side `|t|`, right side `M^C`. The route has the same limit: its spacing `⌊N/(2i)⌋` is `0` for `N < 2i`. LSS, Lemma 8.2 (LSS line 1646, p. 35) has no lower bound on `N` either, and its proof evaluates at `t⌊N/(2j)⌋ + 1` (LSS line 1673).

Add the hypothesis `N ≥ 2s` to 5.2 (it keeps the route as written; `N > s` suffices with spacing `⌊(N − 1)/i⌋`). The consumer 5.3 has `N ≥ (M D/ρ)^{C d^C}`, so nothing downstream changes.

## R02 (P2) — The symmetrisation theorem 8.2 is used for `s = 2`, but both sources it is located in assume `s ≥ 3`

Layers 4–8 are announced for `s ≥ 2` (line 422), and the route of 8.3 reads "For `s ≥ 2`, 7.3 and 8.1–8.2" (line 645); 8.2 gives as its source and route "LSS, §12; GTZ, Theorem 7.4". LSS begin that proof with the reduction to `s ≥ 3` and take `s = 2` from Sanders through Leng, arXiv:2212.09635, Theorem 8 (LSS lines 3217–3218, p. 66); they use `s ≥ 3` where `ψ_{h+y}(n + x)` is compared with `ψ_{h+y}(n)` modulo degree `s − 3` (LSS line 3247), degree `s − 3` recurs through the argument (LSS lines 3278, 3356, 3383), and they note that the `s = 2` case of Lemma 9.1 "is not used in the proof of Theorem 1.2" (LSS line 2047). GTZ assume `s ≥ 3` from the start of their §7 (GTZ line 1489). So the degree-2 inverse theorem, which is the induction hypothesis for `s = 3`, rests on an argument neither source gives, and an implementer who opens the locator finds the case excluded.

Either state in 8.2 what replaces the degree-`(s − 3)` steps when `s = 2` (the `ψ̃_h` are then degree-0 nilcharacters, constant unit vectors, so the shift step is an identity; the later steps need the same check), with the statement that this case is derived here; or restrict 8.2 to `s ≥ 3` and give `s = 2` in 8.3 its own route with a locator (Green–Tao's `U^3` symmetry argument, already in the references, applied to the bracket-linear output of Layers 3 and 6).

## R03 (P2) — In the route of 3.3 the rounded differences do not take at most `11^d` values modulo `ℤ^d` unless each `1/ε_j` is an integer

The route (lines 413–415) rounds to the lattice `Π ε_j ℤ` and says "the rounded differences take at most `11^d` values near `ℤ^d`, so one value `w` is attained by `11^{−d} δN³` quadruples". The shift by `w` must make the rounded sum lie in `ℤ^d` exactly, so the values are counted modulo `ℤ^d`, and `ε_j ℤ + ℤ` is not `ε_j ℤ`. Instance: `d = 1`, `ε = 0.07`. The residues of `0.07k` modulo `1` within `0.07` of `0` are the 15 classes `−0.07, −0.06, …, 0.07` (all occur, since `7` is invertible modulo `100`); within the `5ε` of the source there are 71. With `f₂ = f₃ = f₄ = 0` and `f₁` taking these 15 values equally often, no residue is attained by more than `1/15` of the quadruples. For irrational `ε` the residues are not bounded at all. LSS's proof of Lemma A.1 counts lattice points near the origin and has the same gap (LSS lines 3677–3686, p. 76). The theorem of 3.3 is not affected.

Insert one step: replace each `ε_j ≤ 1` by `1/⌈1/ε_j⌉ ∈ [ε_j/2, ε_j]` before rounding (coordinates with `ε_j ≥ 1/2` carry no condition). Then `ℤ ⊆ ε_j ℤ`, the rounded sums are within `4ε_j` of `ℤ`, and there are at most `9` residues per coordinate.

## C01 — 1.5 says "equivalent of degree `k − 1`" for what 1.4 calls equivalence of degree `k`

1.4 (lines 269–272) defines equivalence of nilcharacters of degree `s` as agreement up to nilsequences of degree `< s`, so the degree named is that of the nilcharacters. 1.5 (lines 310 and 314) uses LSS's convention, where the degree named is that of the error: "equivalent of degree `k − 1`" and "of degree `|s| − 1`". Read with 1.4's definition these give errors of degree `< k − 1`, one less than LSS, Lemmas C.4 and C.5 prove. Write "equivalent up to nilsequences of degree `k − 1`" (respectively `|s| − 1`) in 1.5.

## N01 — `L` has two meanings

Convention 5 fixes `L = log(e/δ)`; in 1.2 (line 234) `L` is the number of terms of the splitting. Another letter in 1.2 would avoid the clash.

## N02 — The bracket example of the worked examples is in LSS §4.3

`e(d n² [e n])` as the model of degree–rank `(3, 2)` (line 680) is in LSS §4.3 (LSS lines 799 and 806); §4.4, the locator given, has `e(a n [b n²])`.

## Questions for the author

- For `s = 2` and `N ≤ exp(C L^C)`, how does 0.2 give Theorem 6.4 (7.3, line 604)? Its conclusion asks for a multidegree `(1, 1)` nilcharacter `χ(h, n)` with `Δ_h f ⊗ χ(h, ·)` correlating with a constant, and 0.2 produces a nilsequence in `n` alone. A two-variable interpolation on `ℝ²/ℤ²` followed by the embedding of 1.3 looks sufficient, but it is not written, and LSS only say "Fourier analysis" (LSS line 1364).
- In 3.1, when `S` contains `0` together with nonzero frequencies, does Green–Tao's Proposition 10.5 still give generators whose phase vectors are linearly independent in `ℝ^S`? I did not open that paper.

## Earlier findings

- R01 (the `log` convention): repaired. Convention 5 now reads "`L = log(e/δ) = 1 + log(1/δ)`", and the three Lean theorems use `Real.log (Real.exp 1 / δ)`.
- R02 (absolute value in 4.3): repaired. Line 460 has `𝔼_{h₁ + h₂ = h₃ + h₄, h_i ∈ [N]} |𝔼_{n ∈ [N]} Q_{h}(n) e(Θn)| ≥ c δ^C`, as LSS, Lemma 7.2.
- R03 (residue partitions): repaired. Lines 157–162 assume `εN ≥ 1` and give `q + 2/ε` pieces; recomputed below.
- R04 (3.1 for `S ⊆ {0}`): repaired. Line 372 has "`S ⊆ ZMod N'` containing a nonzero element", and the route of 3.2 adjoins a frequency.
- R05 (rank in 3.3): repaired. Line 412 has `d' ≤ C (d + L)^C`.
- R06 (`sorry` in `weightedFiltration`): repaired; the field is proved and the file has nine `sorry` warnings, all theorems.
- R07 (closure facts owned by NilmanifoldsAndNilsequences): repaired. 1.1 and 1.3 cite its 5.2 and 5.4 and keep only the multidegree and block-map additions.
- C01–C03 and N01–N03: repaired (one name for the small-scale theorem; the description lists ScatteringDiagrams §0.4 and Tau Ceti and states the three readings of LSS; `|s|` in 1.4; the Lean names appear in Conventions 1 and 3 and in 1.4; "located in" replaces "is").

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 0.1 cube counts, Check | `[2]`, `k = 1, 2` | `4`, `6` (3 + 3 by `x`); upper bound `4`, `8` | holds | none |
| 0.1 derivatives, many `h` | 1-bounded `f` | `𝔼_h X_h ≥ δ^{2^{k+1}}/C`, `X_h ≤ C_k`; proportion `c δ^{2^{k+1}}` | holds | none |
| 0.2 small scales (Lean and README) | `N = 1`; general `N` | slope `≤ 4N`, closing slope `≤ 4`; `1 + 4N ≤ 8N`; circle presentation height `1` | holds | none |
| 0.3 cutoffs | `q` large, `εN < 1` | transition `min(εq/4, 1/4)`; points lost `≤ 2 · εN/2`; Lipschitz `≤ Cq/ε` | holds | none |
| 0.3 residue partitions | `εN ≥ 1`; `N = 5, ε = 0.39, q = 1` | blocks `⌊εN⌋ ≥ εN/2`, count `≤ q + 2/ε` (`1`: `6.1 ≥ 5`); short pieces `< εηN/4`; long mass `> 3ηN/4` | holds | none |
| 0.3 major arcs | LSS Lemma 7.1 | `q ≤ 1/δ` from length `δN`; `‖qΘ‖ ≤ Cδ^{−C}/N` both sides | matches | none |
| 0.4 Freiman transfer, cutting | `|I| < N/2`; window `⌈ηN⌉` | `a+b−c−d ∈ (−N, N)`; `ℓ¹ ≤ (|I|/⌈ηN⌉)^{1/2} ≤ η^{−1/2}`; error `(2⌈ηN⌉/N)^{1/2^k} ≤ (4η)^{1/2^k}` | holds | none |
| 0.4 cyclic from interval | `|ψ| ≤ M`, accuracy `η/(2M)` | error `≤ (η/2M) · M = η/2` | holds | none |
| 1.1 Splitting-adjacent facts | LSS Lemma C.2 | freezing `(M^{C d^C}, d)`; linear pullback `(M, d)`; total degree `(M, d)` | matches | none |
| 1.2 Splitting | LSS Lemma C.6 | `L ≤ (M/ε)^{C d^C}`, complexity `((M/ε)^{C d^C}, C d^C)`, `ε < 1/2` | matches | N01 |
| 1.3 embedding | `K ≥ ‖F‖_∞` | `|F/2K|² + (1 − |F/2K|²) = 1`; `1 − |F/2K|² ≥ 3/4` | holds | none |
| 1.4 definition, Lean `NilcharEquiv` | LSS Def. 7.3; GTZ Def. 6.22 | lower degree `s − 1` both; output dimensions `≤ D` | matches (own indexing) | C01 |
| 1.4 reflexivity (Lean) | `d = 0`; `d ≥ 1` | `d = 0`: one constant of modulus `≤ 1`; `d ≥ 1`: `2M ≤ M^C` | holds | none |
| 1.4 transitivity (Lean) | LSS Lemma C.1 | terms `D M² ≤ (MD)^C`; Lipschitz `2M² ≤ M³`; dimension `2d ≤ ⌈C⌉d` | holds | none |
| 1.4 transfer (Lean) | LSS Lemma 7.4 | `ρ/D` after trace, `ρ/(MD)` after pigeonhole; `C = 1` | holds | none |
| 1.4 symbol calculus, Checks | LSS Lemma C.3; GTZ Lemma E.8 (iii)–(vii) | dilation `q^{|s|}`: `e(4αn²) = χ⁴`, `2² = 4`; `e(−αn²)` not almost periodic | matches | none |
| 1.5 | LSS Lemmas C.4, C.5 | error degree `k − 1`, `|s| − 1` in LSS's indexing | matches LSS | C01 |
| 2.1 Leibman square | `s = 1` | `G^□ = Δ(G)`, product `|c|² e(ξ g_lin(h))` constant in `n`; supplier 2.6: `M^{C d^E}` | holds | none |
| 2.2 converse (README and Lean) | `s = 0`; `N = 1`; LSS Lemma B.5 | `‖f‖_{U¹} = |𝔼f| ≥ ε/M ≥ (ε/M)^{C(d+1)^C}`; source exponent `O(d^{O(1)})` | holds | none |
| 2.2 on `ℤ/N` | `f(x) = e(x.val/(2N))` | `|f̂(k)| ≈ 1/(π|k − ½|)`; `‖f‖_{U²}⁴ ≈ 0.333`, norm `≈ 0.76` | consistent | none |
| 3.1 | LSS Lemma A.6; `S = {0, 1}` | `ρ' = ρ|S|^{−2|S|}`; interval case `φ = aN'{n/N'} + γ` | matches, with nonzero frequency | question |
| 3.2 (README and Lean) | LSS Lemma A.2; `d = 0`; `N = 1` | `d = 0`: `#H₀ ≥ δN ≥ exp(−L)N·e`; `N = 1`: `H' = {0}`, `d' = 0` | holds | none |
| 3.3 statement | LSS Lemma A.1 | rank `(d log(1/δ))^{O(1)}` vs `C(d + L)^C`; error `ε_j` vs `Cε_j` | holds | none |
| 3.3 route | `d = 1`, `ε = 0.07` | residues: 15 (within `ε`), 71 (within `5ε`); claimed `11` | false sentence | R03 |
| 4.1, 4.2 | LSS Def. 6.1, Lemma 6.2 | five data items; `(s − 1, s − 1)`, `exp(C L^C)`, `C L^C` | matches | none |
| 4.3 | LSS Lemmas 7.2, 7.5, Remark 7.6 | absolute value inside; `(MD/ρ)^{−C d^C} N³`, `s ≥ 3`; phase for `s = 2` | matches | none |
| 5.1 | LSS Def. 8.1, Remark after Lemma 8.3 | height `≤ Q`; multilinear into `G_{(s−1, r)}` | matches | none |
| 5.2 | `N ≤ i`, `ε(n) = t · binom(n, i)` on `ℝ` | hypothesis `0 ≤ M`; `Taylor_i = t`; bound `M^{C} N^{−i}` | false for `N ≤ s` | R01 |
| 5.3 | LSS Lemma 8.3 | `ρ'^{−1} ≤ (MD/ρ)^{C d^C}`, `M' ≤ CM`, `D' = D`, `d' ≤ Cd`, two entries in `Dep` | matches | none |
| Layer 6 | LSS Lemma 9.1 | `ρ'^{−1} ≤ exp(C(d log)^C)`; one petal or two `Lin` entries | matches | none |
| 7.1 | LSS Def. 10.3, Lemma 10.4, Def. 10.7 | relations `> s − 1`, `= s − 1` with `r > r*`; `Pet` once or (`Lin` or `Pet`) twice | matches | none |
| 7.3 | LSS Lemma 6.3, Theorem 6.4 | `exp(C(d log(MD/ρ))^C)`; `(s − 1, 0)` gives degree `s − 2` | matches | question |
| 8.1 | LSS Lemma 12.1, `s ≥ 2` | same data; "periodic" unused | matches | none |
| 8.2 | LSS §12; GTZ Thm 7.4 | both `s ≥ 3`; README `s ≥ 2` | source hypothesis dropped | R02 |
| 8.3, 8.4 (README and Lean) | `δ = 1/2`: `L = 1.693`; `N = 1`; `s = 1` | `C L^C` increasing in `C`; `N = 1`: constant `ψ`, dimension `0`; `s = 1`: `|f̂| ≥ cδ²` | holds | R02 for `s = 2` |
| 8.4 Corollary | `ε = exp(−CL^C)`, `M = exp(CL^C)`, `d = CL^C` | exponent `2CL^C · C₂(CL^C + 1)^{C₂} ≤ C'L^{C'}` since `L ≥ 1` | holds | none |

- Source locators read at the text: 34 in LSS (arXiv v3), 13 in GTZ (arXiv v5).
- Library declarations opened at the pin: Mathlib `Nat.exists_prime_lt_and_le_two_mul` (`Mathlib/NumberTheory/Bertrand.lean` line 225), `IsAddFreimanIso` (`Mathlib/Combinatorics/Additive/FreimanHom.lean` line 101), `Finset.addEnergy`, `fourierCoeff` (`Mathlib/Analysis/Fourier/AddCircle.lean` line 297), `Height.mulHeight₁` (`Mathlib/NumberTheory/Height/Basic.lean` line 110); Tau Ceti `ZLattice.successiveMin` and `prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume` (`TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean` line 626). No Gowers norm, nilsequence or nilcharacter in either pinned library.
- Cross-roadmap citations resolved: every cited section of the six open suppliers at their heads, ProbabilisticAndMetricNumberTheory §2.5a at the head of its open revision (which the description names), ScatteringDiagrams §0.4 on main; all supplier declaration names of the contracts found in the suppliers' Lean files; the prototypes copied into `Suggested.lean` agree with the suppliers' definitions.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/GowersInverseTheorem/Suggested.lean` at the pins (Mathlib `1b1ccf4b`, Tau Ceti `2fd255d9`): passes, nine `sorry` warnings, all theorems. Elaborated types compared with the README: no needed binder lost (`chainCost` does not use the topology).
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on the nine theorems: none closes. Headlines 2.2, 8.3, 8.4 are stated; the multidegree and degree–rank results are named in the module docstring as not statable.
- No change outside the roadmap folder; no process words, pull-request numbers or LaTeX delimiters in the two files.
- Overlap check: read NilmanifoldsAndNilsequences, GowersUniformityNorms, NilsequenceEquidistribution; nothing shared (each hands equivalence and symbols, the converse and the inverse theorems to this roadmap, and this roadmap cites their 5.2, 5.4, 6.1–6.3 and 2.4, 2.6 for the closure, transport and Leibman-square facts).

Source independence: 30 passages compared with 2 sources, none shared beyond formulas and lists of hypotheses; largest share LSS, 55 of 74 locators; contents compared with LSS: Layers 0–3 are the roadmap's own; Layers 4–8 run parallel to LSS §§6–12 with §§6–7 and §§10–11 merged, an order forced by the dependencies 4.3 → 5.3 → Layer 6 → 7.2 → 7.3 → 8.1 → 8.2.

Research link: 8.3 is the inverse theorem of Leng, Sah and Sawhney (2024), quantifying Green, Tao and Ziegler (2012); it is the input to Leng–Sah–Sawhney's bound for sets without `k`-term progressions (LSS, Theorem 1.3) and to counts of linear patterns in primes. Rests on the README's Downstream consumers and LSS §1.

## Not verifiable

- Green–Tao, `U^3` paper, Propositions 10.5 and 10.8: cited through LSS, Lemma A.6; not opened.
- Green–Tao–Ziegler, `U^4` paper, and Green–Tao, *Linear equations in primes*, §11: cited only as the sources cite them; not opened.
- Sanders 2012: input to a supplier, not to a statement here; not opened.
- openai/math at `adc7f124` (Provenance): not read, so the Lean declarations were not compared with it.

Automatic checks set aside as false positives: the report that a code-font name of the README is not declared in the Lean file, for the Freiman-invariance theorem of GowersUniformityNorms, which the README lists among that supplier's names (it exists in that roadmap's Lean file) and which shares a prefix with a definition restated here.

## Source issues

- **Gap** in LSS at Lemma 8.2, p. 35: the source says boundedness of a polynomial sequence on `[N]` bounds its `i`-th Taylor coefficient by a multiple of `N^{−i}` for every `N`; it should assume `N` at least a multiple of the degree, since the proof samples at spacing `⌊N/(2j)⌋`; affects a stated result.
- **Gap** in LSS at the proof of Lemma A.1, p. 76: the source says the rounded sums, which are near integers, take at most `11^d` values because few lattice points lie near the origin; it should first replace each `ε_j` by the reciprocal of an integer; affects the proof.
- **Misprint** in LSS at Lemma 7.1, p. 29: the source says an average of 1-bounded terms over `[N]` is at least `δ^{O(1)} N`; it should be at least `δ^{O(1)}`; affects nothing.
- **Misprint** in LSS at the proof of Lemma A.1, p. 76: the source says the rounded relation holds for `δN⁴`, then `11^{−d} δN⁴`, additive tuples; it should be `δN³` and `11^{−d} δN³`; affects nothing.
- **Misprint** in LSS at Lemma A.2, p. 75: the source says the four functions are defined on a single set `H`; it should be `f_i` on `H_i`, as in Lemma A.1; affects nothing.
- **Gap** in LSS at Lemma A.6, p. 76: the source says the bracket-linear form holds for every frequency set `S`; it should assume `S` contains a nonzero frequency, since `n ↦ n/N` on the whole group is a counterexample otherwise; affects a stated result.
- **Misprint** in LSS at Lemma 12.1, p. 65: the source says the multidegree `(1, s − 1)` nilcharacter is periodic, a word it does not define and its proof does not use; it should be omitted; affects nothing.

## For the human reviewers

- **Licence.** The Provenance section (README lines 821–824) says the roadmap was extracted from a Lean development partly derived from openai/math (Apache-2.0, commit `adc7f124`); that repository was not read, so `Suggested.lean` was not compared with it.
- **Scope.** Layers 4–8 run parallel to LSS §§6–12 (two pairs of sections merged); the order is the one the proof's dependencies force. LSS is an arXiv preprint (v3, 2024); GTZ is Ann. of Math. 2012.
- **Not tested.** Green–Tao's `U^3` paper (Propositions 10.5, 10.8), on which 3.1 rests through LSS, was not opened.
