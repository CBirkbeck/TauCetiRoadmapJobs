# Review of GowersInverseTheorem (pull request #3273 at 0cd5f16)

**Verdict:** needs changes

**Summary.** Changes are needed. The quasi-polynomial bounds are written with `L = log(1/δ)`, which is below `1` near `δ = 1/2`, so the two inverse theorems and the additive-quadruple theorem are false as stated for every large `C` (and the inverse theorem for `s = 1` for every `C`); the Cauchy–Schwarz theorem of 4.3 has its absolute value outside the average over quadruples and is false; three further statements (0.3, 3.1, 3.3) fail in a degenerate case or claim more than the source. There are seven findings, three small corrections and three format notes; the provenance of the Lean development and the arrangement of Layers 4–8 are left to the human reviewers.

## R01 (P1) — With `L = log(1/δ)` the bounds `exp(±C L^C)` and `C L^C` degenerate near `δ = 1/2`, and the inverse theorems are false as stated

Convention 5 (README line 94) sets `L = log(1/δ)` for `0 < δ ≤ 1/2`, and 8.3, 8.4, 3.2, 4.2, 7.3 and the Summary bound dimensions by `C L^C`, complexities by `exp(C L^C)` and correlations below by `exp(−C L^C)`. At `δ = 1/2`, `L = log 2 ≈ 0.693 < 1`, so `C L^C → 0` as `C` grows: the statements get stronger, not weaker, with `C`, and "there is `C`" no longer absorbs constants. Leng–Sah–Sawhney avoid this by a convention the README does not carry over: throughout their paper `log` means `max(log(·), e^e)` (LSS, Remark after Theorem 1.2, line 34 of the arXiv v3 text).

Computed: `C (log 2)^C` is `0.693, 0.961, 0.999, 0.923, 0.256` at `C = 1, 2, 3, 4, 10`, with maximum `1.0037` at `C ≈ 2.73`; it is `≥ 1` only for `2.50 ≤ C ≤ 2.97`.

- `inverse_theorem_interval` and `inverse_theorem_cyclic` (`Suggested.lean` lines 339–357), `C` outside that window: at `δ = 1/2` the dimension bound `⌊C L^C⌋₊` is `0`, so `ψ` is constant. Take `N = 2`, `f(n) = (−1)^n`: every cube product is `(−1)^{2^k x + 2^{k−1} Σ h_i} = 1` for `k = s + 1 ≥ 2`, so the norm is `1 ≥ 1/2`, while `Σ_{n ∈ [2]} f(n) conj ψ = 0 < exp(−C L^C)`.
- `C` inside the window, `s = 1`: the nilsequence has dimension at most `1`, sup norm and Lipschitz constant at most `e^{1.0037} ≈ 2.73`, and the correlation must be at least `e^{−1.0037} ≈ 0.366`. For `f(n) = (e(αn) + e(βn))/2` with `1, α, β` independent over `ℚ`, `‖f‖_{U²[N]} → 8^{−1/4} ≈ 0.595`; a `2.73`-Lipschitz `F` on the circle has Fourier coefficients `|a_k| ≤ 2.73/(2π|k|) ≤ 0.434`, at most one bounded `k` can resonate with `α` or `β`, and the correlation is at most `0.217 + o(1)`. So the statement for `s = 1` fails for every `C`.
- `bracket_linear_of_energy` (lines 322–334), `d = 0`, `δ = 1/2`, `H₀` of density `0.8` in `[N]` and `H₁ = H₂ = H₃ = [N]` with at least `N³/2` additive quadruples: `H' ⊆ H₀` has at most `0.8 N` elements, below `exp(−C L^C) N` once `C (log 2)^C < 0.22`.
- The Corollary of 8.4 needs `C' L^{C'} ≥ 2C² L^C (C L^C + 1)^C`, impossible at `L = log 2` when the right side exceeds `1.0037`.

The smallest repair is in Convention 5 and the Lean bounds: put `L = log(e/δ)` (as AlmostPeriodicityAndBohrSets 5.5 does with `log(e/α)`), or `L = max(log(1/δ), 1)`, so that `L ≥ 1` and every bound is monotone in `C`; in `Suggested.lean` replace `Real.log (1 / δ)` accordingly in the three theorems.

## R02 (P1) — The first theorem of 4.3 takes the absolute value outside the average over additive quadruples; LSS, Lemma 7.2 has it inside, and the outside form is false

In 4.3 (README lines 441–445) the conclusion reads `|𝔼_{h₁+h₂=h₃+h₄} 𝔼_n Q_h(n) e(Θn)| ≥ c δ^C`. The source's conclusion is `𝔼_{h₁+h₂=h₃+h₄} |𝔼_n Q_h(n) e(Θn)| ≥ δ^{O(1)}` (LSS, Lemma 7.2, lines 1413–1415, and the last display of its proof, line 1463). The hypothesis is unchanged when each `χ_h` is multiplied by a unimodular constant `c_h`, but the README's left side is not, so it cannot follow. Instance: `f₁ = f₂ = 1`, `χ_h = c_h ∈ {±1}` chosen at random. The hypothesis is `𝔼_h (N − h)/N ≈ 0.51`; the largest value of the README's left side over `‖Θ‖ ≤ 2/N` is `0.118, 0.079, 0.026` for `N = 20, 40, 80` (only the `O(N²)` degenerate quadruples survive), while the source's quantity stays at `0.75`.

Move the absolute value inside the average over quadruples. The second theorem of 4.3 (membership in `Corr_{s−2}` for many quadruples) is already in that form.

## R03 (P2) — The residue-partition bullet of 0.3 is false when `εN < 1`, and its count `q(⌈1/ε⌉ + 1)` is too small in general

README lines 151–154 assert that `[N]` is a disjoint union of at most `q(⌈1/ε⌉ + 1)` progressions of difference `q` and length at most `εN`. For `N = 1`, `ε = 1/2` the pieces would have length at most `1/2`, so none covers the point. For `N = 5`, `ε = 0.39`, `q = 1`: `εN = 1.95`, the pieces are singletons, five are needed, and the bound is `⌈2.56⌉ + 1 = 4`. 5.3 consumes this bullet.

A statement that holds: for `εN ≥ 1`, cut each residue class into blocks of length `⌊εN⌋` with one shorter remainder; there are at most `q + 2/ε` pieces, the full blocks have length at least `εN/2`, and the at most `q` remainders shorter than `εηN/(4q)` have total size below `εηN/4 ≤ ηN/2`, which gives the second half of the bullet as written.

## R04 (P2) — 3.1 fails when `S` contains no nonzero frequency

README lines 359–364 state the bracket-linear form for every `S ⊆ ZMod N'`. For `S = ∅` or `S = {0}` the Bohr set `B(S, ρ)` and the smaller one (`|S|^{−2|S|} = 1`) are all of `ZMod N'`, and `φ(n) = n/N'` is a homomorphism to `ℝ/ℤ`, hence a Freiman homomorphism, but `Σ_{α ∈ S} a_α {αn/N'} + γ` is constant. LSS, Lemma A.6 has the same gap (its proof needs the vectors `({α ℓ_i})_{α ∈ S}` linearly independent, which fails for `S = {0}`); AlmostPeriodicityAndBohrSets 7.2, on which the route rests, assumes rank `d ≥ 1`.

Add the hypothesis that `S` contains a nonzero element, and in the route of 3.2 adjoin one nonzero frequency when Bogolyubov–Ruzsa returns none.

## R05 (P2) — 3.3 keeps the rank bound `d' ≤ C L^C` of 3.2, but the source and the route give `d' ≤ C (d + L)^C`

3.3 (README lines 393–396) says "the same conclusion holds" with two changes, the error `C ε_j` and the size `exp(−C (d + L)^C) N`; a reader takes the rank `d' ≤ C L^C` to be unchanged. The route applies 3.2 with `11^{−d} δ N³` quadruples, which gives `d' ≤ C (L + d log 11)^C`, and LSS, Lemma A.1 (line 3660) states `d' ≤ (d log(1/δ))^{O(1)}`. State `d' ≤ C (d + L)^C` in 3.3.

## R06 (P2) — `weightedFiltration` in `Suggested.lean` is a definition with `sorry` in its body

At `Suggested.lean` lines 126–129 the field `antitone := sorry` sits inside a `def` on which `IsNilsequence`, `IsNilseqLE`, `IsNilcharLE` and all nine theorems depend, and the module docstring (lines 13–14) says every definition has its real body. The field is provable; this elaborates at the pin:

    antitone := by
      intro i j hij
      by_cases hi : i = 0
      · simp [hi]
      · have hj : j ≠ 0 := by omega
        simp only [hi, hj, ite_false]
        exact AddSubgroup.closure_mono fun x ⟨a, ha, hx⟩ => ⟨a, hij.trans ha, hx⟩

## R07 (P2) — 1.1 and 1.3 restate closure facts that NilmanifoldsAndNilsequences 5.2 and 5.4 own, with a different bound

The pullback bullet of 1.1 (README lines 206–207, degree filtration) and its translate-and-dilate bullet (lines 216–217) are the reparametrisation bullet of NilmanifoldsAndNilsequences 5.2 (pull request #3270, its README line 623: linear maps are the case `k = 1`; translates and dilates "keep degree, dimension and complexity"). The first bullet of 1.3 (lines 241–243) is the second bullet of its 5.4 (its README line 657: tensor products and conjugates of nilcharacters, frequencies adding, pullbacks). The two texts also disagree: 1.1 gives complexity `M^{C(q) d^C}` for translates and dilates where 5.2 gives the same complexity. An implementer has two owners and two bounds for one fact.

Cite NilmanifoldsAndNilsequences 5.2 and 5.4 for these facts and keep here only what is new: block maps for the multidegree filtration, freezing, the total-degree and additive-triple bullets, and the multiplicativity of output dimensions if 5.4 does not state it.

## C01 — The small-scale theorem has one name in the README and another in the Lean file

README 0.2 (line 132) names `exists_isNilseqLE_eq_on_range`; `Suggested.lean` line 252 declares `exists_isNilseqLE_eq_on_interval`. Use one name.

## C02 — The description's list of what the roadmap consumes omits ScatteringDiagrams §0.4 and the Tau Ceti successive minima

The description's "This roadmap consumes:" list names seven roadmaps; the README's supplier contracts also take the BCH group of ScatteringDiagrams §0.4 (for 7.1) and `ZLattice.successiveMin` with Minkowski's second theorem from Tau Ceti (for 3.1). Add: "ScatteringDiagrams §0.4 (on main): the BCH group; Tau Ceti: successive minima and Minkowski's second theorem".

## C03 — The description says locators were checked, but three README statements differ from the located text

"Locators were checked against Leng–Sah–Sawhney (arXiv:2402.17994v3)" stands beside R01 (the `log` convention), R02 (Lemma 7.2) and R05 (Lemma A.1). After the repairs the sentence is true; it also should say that LSS, Lemma 12.1 is used without its word "periodic" and Lemma 7.1 with `δ^{O(1)}` in place of the printed `δ^{O(1)} N`.

## N01 — `q^{|J|}` in 1.4

In the symbol calculus (line 275) and its Check (line 290), `|J|` is used for a downset `J`; the sources have `|s| = s₁ + ⋯ + s_k` for the multidegree `(s₁, …, s_k)` (LSS, Lemma C.3; GTZ, Lemma E.8 (v)). Say "the total degree of the top multidegree".

## N02 — Lean names absent from the README

`nilcharEquiv_refl`, `nilcharEquiv_trans`, `exists_corr_of_nilcharEquiv`, `IsNilseqLE`, `IsNilseqSumLE`, `IsNilcharLE`, `IsCyclicNilseqLE`, `interval` and `PresentedNilmanifold` are declared in `Suggested.lean` and not named at the corresponding README statements (1.4, Convention 3, Convention 1).

## N03 — Three sentences describe layers as a source's appendix

"This layer is LSS, Appendix A" (line 354), "This layer is the quantitative calculus of Green–Tao–Ziegler, Appendix E, in the form of LSS, Appendix C" (line 195) and "This roadmap instead follows Leng–Sah–Sawhney on `[N]`" (Provenance, line 806). The layers are stated by their mathematics elsewhere; these sentences would read better as "The results of this layer are located in …".

## Questions for the author

- In the cutting bullet of 0.4, the constants `η^{−1/2}` and `(2η)^{1/2^k}` come out exactly only when `ηN` is an integer: with a window of `⌊ηN⌋` points the `ℓ¹` bound is `(N/⌊ηN⌋)^{1/2} ≤ (2/η)^{1/2}`. Is the inequality meant up to an absolute constant? I did not find an instance that violates it as printed.
- Does Green–Tao's `U^3` paper, Proposition 10.5, carry further hypotheses on `S` beyond the one in R04? I did not open that paper.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 0.1 cube counts and Check | `[2]`, `k = 1, 2` | `#cubes = 4, 6`; upper bound `2², 2³ = 4, 8` | holds | none |
| 0.1 domination, derivatives, many `h` | 1-bounded `f`, general `k` | `‖f‖^{2^k} ≤ 𝔼|f|/c_k`; ratio `#cubes_k/#cubes_{k+1} ≤ 1/(cN)` | holds; LSS line 1271–1276 | none |
| 0.2 small scales | `N ≥ 1` | slope `≤ 2/(1/(2N)) = 4N`; `1 + 4N ≤ 8N`; mul. law `X₀+X₁`, height `1` | holds | C01 (name) |
| 0.3 cutoffs | `εN < 1`, `q` large | transition width `εq/4`, Lipschitz `≤ Cq/ε`; `2N ≤ 2/ε` when `εN < 1` | holds | none |
| 0.3 residue partitions | `N=5, ε=0.39, q=1`; `N=1, ε=1/2` | needs `5` pieces, bound `4`; no cover | false | R03 |
| 0.3 major arcs | against LSS Lemma 7.1 | README `c δ^C`; source prints `δ^{O(1)} N` | README right, source misprint | none |
| 0.4 Freiman transfer, cutting | `|I| < N/2`; `ℓ¹` norm | `|a+b−c−d| < N`; `(|I|/N)^{1/2} (1/η)^{1/2} ≤ η^{−1/2}`; error set `2ηN` | holds for `ηN ∈ ℤ` | question |
| 1.1 freezing, pullback, total degree | LSS Lemma C.2 | `(M^{C d^C}, d)`, `(M, d)`, `(M, d)` both sides | matches | R07 (owner) |
| 1.3 embedding | `K ≥ ‖F‖_∞` | `|F/2K|² + |F_η|²(1 − |F/2K|²) = 1`; frequency `η` both coordinates | holds; LSS line 1329 | none |
| 1.4 definition, transitivity, transfer | LSS Def. 7.3, Lemmas C.1, 7.4; `d = 0`, `s = 1` | count `D M²  ≤ (MD)^C`; transfer `≥ ρ/(MD)`, `C = 1` works | holds | none |
| 1.4 Checks | `e(αn²)` vs `e(αn²+βn)`, `e(2αn²)` | quotient `e(−βn)` degree 1; `e(−αn²)` not almost periodic | hold | N01 |
| 2.1 Leibman square | `s = 1` | `G^□/Δ(G₁)` trivial, product `= e(ξ g(h))|F|²` constant | agrees with NilsequenceEquidistribution 2.6 | none |
| 2.2 converse | `s = 0`, `d = 0`; Check `e(x.val²/2N)` | `‖f‖_{U¹} = |𝔼f| ≥ ε/M`; `f = q·(−1)^{val}`, `|ĝ((N±1)/2)| ≈ 2/π` | holds; LSS Lemma B.5 | none |
| 3.1 Freiman homs on Bohr sets | `S = ∅`, `{0}`, `{1}` | `φ(n) = n/N'` vs constant; `{1}`: `a = cN'` works | false for `S ⊆ {0}` | R04 |
| 3.2 bracket-linear | `d = 0`, `δ = 1/2`, density `0.8` | `#H' ≤ 0.8N < exp(−C L^C)N` for large `C` | false for large `C` | R01 |
| 3.3 rounding | LSS Lemma A.1 | source `d' ≤ (d log(1/δ))^{O(1)}`; `11^d` lattice points | rank overclaimed | R05 |
| 4.1 correlation structure | LSS Def. 6.1 | six data items both sides | matches | none |
| 4.3 Cauchy–Schwarz | `χ_h = ±1` random, `N = 20, 40, 80` | outside-abs `0.118, 0.079, 0.026`; inside-abs `0.75`; hypothesis `0.51` | false as written | R02 |
| 4.3 many quadruples | LSS Lemma 7.5, Remark 7.6 | `(MD/ρ)^{−C d^C} N³`, `s ≥ 3`; phase for `s = 2` | matches | none |
| 7.1 universal nilmanifold | LSS Def. 10.3, Lemma 10.4, Def. 10.7 | relations `> s−1`, `= s−1` with `r > r*`; ideal by petal/linear count | matches | none |
| 7.3 rank lowering, Theorem 6.4 | LSS Lemma 6.3, Theorem 6.4 | `exp(C(d log(MD/ρ))^C)` both sides | matches | none |
| 8.1 multilinear model | LSS Lemma 12.1 | same data; source adds undefined "periodic" | matches without that word | C03 |
| 8.3, 8.4 inverse theorems | `δ = 1/2`, `N = 2`, `f = (−1)^n`; two-frequency `f` | norm `1`, correlation `0`; `0.217 < 0.366` | false as stated | R01 |
| `weightedFiltration` | elaboration | `antitone := sorry`; six-line proof elaborates | sorry in a def | R06 |

- Source locators read at the text: 31 in LSS (arXiv v3), 14 in GTZ (arXiv v5).
- Library declarations opened at the pin: 7 Mathlib (`Nat.exists_prime_lt_and_le_two_mul`, `IsAddFreimanHom`, `IsAddFreimanIso`, `Finset.addEnergy`, `fourierCoeff`, `Finset.expect`, `Height.mulHeight₁`), 3 Tau Ceti (`TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean` lines 111, 407; `TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean` line 626).
- Cross-roadmap citations resolved: all sections cited of the seven open suppliers at their heads and of ScatteringDiagrams §0.4 on main; the 44 supplier declaration names of the contracts found in the suppliers' Lean files; ProbabilisticAndMetricNumberTheory §2.5a exists only at the head of #3267, which the description names.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pin: passes, 10 `sorry` warnings (nine theorems and `weightedFiltration`), no other message. Elaborated types of the 36 declarations compared with the README: no needed binder lost (`chainCost` does not use the topology).
- One-tactic probe: none of the nine theorems restates a definition; `exists_corr_of_nilcharEquiv` holds with `C = 1` by the trace identity and the triangle inequality, as in the source's proof.
- No change outside the roadmap folder; no pinned-library declaration on Gowers norms, nilsequences or nilcharacters.
- Overlap check: read NilmanifoldsAndNilsequences, NilsequenceEquidistribution, GowersUniformityNorms (also PolynomialOrbitsAndCubeGroups, NilpotentLieHeightsAndFiltrations); closure of nilsequences and nilcharacters under pullback, translation, dilation, tensor product and conjugation is shared with NilmanifoldsAndNilsequences 5.2 and 5.4, owner NilmanifoldsAndNilsequences (R07); equivalence, symbols, the converse and the inverse theorem are handed to this roadmap by all three.

Source independence: 45 passages compared with 2 sources, none shared; largest share LSS, 64 of 87 locators; contents compared with LSS: Layers 0–3 are the roadmap's own; Layers 4–8 run parallel to LSS §§6–12 with §§6–7 and §§10–11 merged, an order forced by the dependencies 4.3 → 5.3 → Layer 6 → 7.3 → 8.1.

Research link: 8.3 is the inverse theorem of Leng, Sah and Sawhney (2024), quantifying Green, Tao and Ziegler (2012); it is the input to Leng–Sah–Sawhney's bound for sets without `k`-term progressions (LSS, Theorem 1.3) and to linear patterns in primes. Rests on the README's Downstream consumers and LSS §1.

## Not verifiable

- Green–Tao, `U^3` paper, Propositions 10.5 and 10.8: cited only through LSS, Lemma A.6; not opened.
- Green–Tao–Ziegler, `U^4` paper, and Green–Tao, *Linear equations in primes*, §11: cited only as the sources cite them; not opened.
- Sanders 2012: input to a supplier, not to a statement here; not opened.
- openai/math at `adc7f124` (Provenance): not read, so the Lean declarations were not compared with it.

Automatic checks set aside as false positives: the report that a code-font name of the README is not declared in the Lean file, for the Freiman-invariance theorem of GowersUniformityNorms, which the README lists among that supplier's names and which only shares a prefix with a definition restated here.

## Source issues

- **Misprint** in LSS (arXiv:2402.17994v3) at Lemma 7.1, p. 29: the source says an average of 1-bounded terms over `[N]` is at least `δ^{O(1)} N`; it should be at least `δ^{O(1)}`; affects nothing.
- **Misprint** in LSS (arXiv:2402.17994v3) at the proof of Lemma A.1, p. 76: the source says the rounded relation holds for `δN⁴`, then `11^{−d} δN⁴`, additive tuples; it should be `δN³` and `11^{−d} δN³`; affects nothing.
- **Misprint** in LSS (arXiv:2402.17994v3) at Lemma A.2, p. 75: the source says the four functions are defined on a single set `H`; it should be `f_i` on `H_i`, as in Lemma A.1; affects nothing.
- **Gap** in LSS (arXiv:2402.17994v3) at Lemma A.6, p. 76: the source says the bracket-linear form holds for every frequency set `S`; it should assume `S` contains a nonzero frequency, since `n ↦ n/N` on the whole group is a counterexample otherwise; affects a stated result.
- **Misprint** in LSS (arXiv:2402.17994v3) at Lemma 12.1, p. 65: the source says the multidegree `(1, s − 1)` nilcharacter is periodic, a word it does not define and its proof does not use; it should be omitted; affects nothing.

## For the human reviewers

- **Licence.** The Provenance section says the roadmap was extracted from a Lean development partly derived from openai/math (Apache-2.0, commit `adc7f124`); I could not read that repository, so `Suggested.lean` was not compared with it.
- **Scope.** The arrangement of Layers 4–8 runs parallel to LSS §§6–12 (two pairs of sections merged); I judged the order forced by the proof's dependencies. LSS is an arXiv preprint (v3, 2024); GTZ is Ann. of Math. 2012.
- **Not tested.** Green–Tao's `U^3` paper (Propositions 10.5, 10.8), on which 3.1 rests through LSS, was not opened.
