# Review of PresentationsOfMonoidalCategories (pull request #7930 at 20513a0)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 211 changed lines since `83e3e2c`. Accepted: I recomputed every statement and Check of the new sections 3.5–3.8, read their source locators in Kitaev and EGNO and the three cited sections of ClassicalArithmeticCompletion on `main`, and read the new text against the sections 1.5, 2.5, 2.6, 4.5–4.8 and Layer 7 that `main` gained since the previous review; I found no finding. There are two small corrections and one format note, none blocking: the Dependencies paragraph of Layer 4 no longer covers what 4.5 and 4.8 take from Layer 3, and one sentence of the description is out of date. Nothing is left for a human to decide beyond the final approval.

## C01 — The Dependencies paragraph of Layer 4 no longer covers what 4.5 and 4.8 need from Layer 3

The change replaces "Layers 1 and 3; 4.2 also needs Layer 2; 4.4 needs 1.4" by "Layer 1; 4.2 also needs Layer 2; 4.3 needs 3.1, 3.2 and 3.3; 4.4 needs 1.4" (line 979). The sections 4.5–4.8, which `main` gained after this sentence was written, also use Layer 3: the *Needs:* line of 4.5 lists §3.1 (line 863) and that of 4.8 lists §3.1 (line 959). The old wording "Layers 1 and 3" covered both; the new one names Layer 3 for 4.3 only, so a reader of the paragraph concludes that 4.5 and 4.8 can be done without the gauge group. The *Needs:* lines themselves are right, so no schedule is wrong.

The smallest change: "…; 4.3 needs 3.1, 3.2 and 3.3; 4.5 and 4.8 need 3.1; 4.4 needs 1.4; …". The paragraph would also be complete if it named what 4.5 and 4.8 take from Layers 0 and 2 (§2.5 for 4.5; §§0.2 and 2.3 for 4.8), which the text on `main` already left out.

## C02 — The description's sentence on the other revision of this roadmap is out of date

The description says "https://github.com/TauCetiProject/TauCetiRoadmap/pull/7890 changes other sections of the same file and the neighbouring line of the overview." That revision is on `main` now, and this head contains it by a merge: 1.5, 2.5, 2.6, 4.5–4.8 and Layer 7 are in the README this pull request changes. The sentence would be right as "This branch contains `main` with the sections 1.5, 2.5, 2.6, 4.5–4.8 and Layer 7; the change adds 3.5–3.8 beside them and touches none of them except the Dependencies paragraph of Layer 4."

## N01 — 3.5 (c) does not repeat the hypotheses of (b)

Part (c) (line 600) speaks of "a set of nonzero entries" and of the columns of `A`, which exist only in the setting of (b): multiplicities at most one, and entries zero or units, so that the entries of `S` are units. Over a ring that is not a field a nonzero entry need not be a unit, and then it cannot be gauged to 1. "Under the hypotheses of (b)" at the start of (c) would say it.

## Verified sound

Previous review (at `9b8dc5c`): accepted with no finding, small correction or format note, so there is nothing to recheck; the text the pull request adds is word for word the text it read, except that the overview's guide sentence was fitted to the wording of `main`.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.5 (a) substitution and solvability | `x∘A = c`, `A = P⁻¹DQ⁻¹`; `A = (1 1)`; `A = 0` | `y = x∘P⁻¹`: `y∘D = c∘Q`, `(c∘Q)_j = ∏_k c_k^{Q_{kj}}`; `Q = [[1,−1],[0,1]]`: `AQ = (1 0)`, `c'_2 = 1⁻¹·(−1) = −1`; `r = 0`: all `c_j = 1` | True | none |
| 3.5 (a) torsor | `x² = 1` in `ℝˣ`, characteristic 2; `x² = −1` in `ℝˣ`, `ℂˣ` | `M[2] = {±1}`, `{1}`; none, `±i`; `Hom(⊕ℤ/d_i ⊕ ℤ^{t−r}, M) = ∏M[d_i] × M^{t−r}` | True | none |
| 3.5 (b) gauge test | diagonal `G_L`, `G_R`; `ℤ/2` entry `F^{111}_1` | `F'[x,y] = G_L[x]F[x,y]G_R[y]⁻¹`; left `g^{11}_0 g^{01}_1`, right `g^{11}_0 g^{10}_1`: exponent 0, so `1 ~ −1` iff `1 = −1` | True; agrees with 3.2, 4.3 and the gauge of the Conventions | none |
| 3.5 (c) normal forms | `A_S` with `r = |S|`, `d_i = 1` | every `c'_j` is a first power, no `j > r`; two normal forms differ by `Hom(coker A_S, Rˣ)` | True under (b)'s hypotheses | N01 |
| 3.5 `C₂ × C₂` Check | `t = x(g)y(h)` | `δt = 2x(g)y(l)(x(h) − y(h))`; exponents at `(g,g,h), (g,h,g), (h,g,g)`: `1, 0, 0`; on `δβ`: `(β(g,h)/β(h,g))²` | True | none |
| 3.5 Fibonacci Check | block `[[a,a],[1,−a]]` | entry `[1,τ]` times `m = g_1 g_τ⁻²`, `[τ,1]` times `m⁻¹`; symmetric iff `m² = a⁻¹ = φ` | True | none |
| 3.6 (a) | Fibonacci block; `F = 1`, `G_L = [[1,1],[1,2]]` | `F² = 1`; row `(a², a)`, sum 1; `G_L⁻¹ = [[2,−1],[−1,1]]`, `p[1,1]`: 1, then 2 | True | none |
| 3.6 (b) | `[[1,1],[1,2]]`, `[[1,1],[1,3]]`; necessity for general `G`, `H` | walk product `F[1,1]F[2,1]⁻¹F[2,2]F[1,2]⁻¹`: 2 and 3; `g_{x_i}h_{y_i}⁻¹·h_{y_i}g_{x_{i+1}}⁻¹` telescopes | True | none |
| 3.7 (a) | labels `u, a, b` with `a² = b`, `ba = a`, `ab = b² = 0` | `(aa)a = a`, `a(aa) = 0`; diagonal of `N_a`: `0,0,0`; of `N_b`: `0,1,0` | True; `Aut(N)` trivial | none |
| 3.7 (b) and `ℤ/5` Check | `m = 2`, `m = −1` on `H³(ℤ/5, Rˣ) = Rˣ[5]` | `m` acts by `m²`: 4, 1; `4[ω] ≠ [ω]` since `3[ω] ≠ 0` | True; EGNO (2.31), Prop. 2.6.1 (iii) | none |
| 3.7 Checks, `Aut(N)` | Fibonacci; `(ℤ/2)²` | trivial; `GL₂(𝔽₂)`, order 6 | True | none |
| 3.8 (a) | gauge `g` | `F'H'_R F'^* = G_L F G_R⁻¹·G_R H_R G_R^*·(G_R^*)⁻¹F^*G_L^* = G_L H_L G_L^* = H'_L` | True | none |
| 3.8 (b) | `ℚ(i)`, `ℚ`; `diag(2,2)`, `diag(3,3)` | `2 = (1+i)(1−i)`; `hhᵀ = diag(2,2)` for `h = [[1,1],[1,−1]]`; `3 ≠ p² + q²` over `ℚ` | True | none |
| 3.8 (c) | positive definite Hermitian `H`; `ℚ(√2)` | pivots are ratios of leading minors, fixed by `*`, positive under `ε`; both embeddings real, so no `ε` | True | none |
| 3.8 (d) | unitary `F`; associator built from `F`, inverse from `F̄` (1.2) | `F̄ = F^*`, so the associator's inverse is its conjugate transpose | True | none |
| 3.8 Fibonacci, Yang–Lee Checks | block `τττ → τ`, `H_L = H_R = diag(h_1, h_τ²)` | `F H_R Fᵀ`: `a²(h_1 + h_τ²)`, `ah_1 − a²h_τ²`, `h_1 + a²h_τ²`; all give `h_1 = ah_τ²` (using `a² + a = 1`); `N(φ⁻¹) = −1`; `−φ < 0` | True | none |
| 3.8 `ℤ/4` Check | `t(3) = −1` | `H_L = t(a)t(b)t(c)/t(d) = H_R`; entries `1` at `(1,1)`, `−1` at `(1,2)` | True | none |
| Layer 4 Dependencies | *Needs:* of 4.1–4.8 | 4.3: 3.3; 4.5: 2.5, 3.1, 4.2; 4.7: 4.3, 4.5; 4.8: 0.2, 1.3, 1.5, 2.3, 3.1, 4.1, 4.2, 4.6 | 3.1 for 4.5 and 4.8 not covered | C01 |
| Sample 3.5 (gauge) | Kitaev §E.6.1 | (239)–(242) on printed p. 90, the sentence after (242) on p. 91 (Kitaev2006 lines 5190–5235) | Locator holds | none |
| 3.7 locators | EGNO §2.6 | (2.31) and start of Prop. 2.6.1 on p. 33; (iii) and Ex. 2.6.4 on p. 34 (EGNO2015 lines 2064–2111) | Locator holds | none |
| 3.8 locator | EGNO Remark 9.4.7 | begins p. 283, ends p. 284 (EGNO2015 lines 14309–14320); `k = ℂ` | Locator holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.5 | ClassicalArithmeticCompletion §3.40 | yes, main | yes | any `m × n` integer matrix, `P ∈ GL_m(ℤ)`, `Q ∈ GL_n(ℤ)`, positive chain; no square or nonsingularity hypothesis |
| 3.5 | ClassicalArithmeticCompletion §3.22 | yes, main | yes | `r` and the invariant factors do not depend on the decomposition |
| 3.5 | ClassicalArithmeticCompletion §3.24 | yes, main | yes | `ℤᵐ/Aℤⁿ ≅ ⊕ ℤ/d_i ⊕ ℤ^{m−r}`, induced by `P`; gives `Hom(coker A, M)` |

- Source locators checked against the text: 7 (Kitaev §E.6.1 with (239)–(242); EGNO (2.31), Prop. 2.6.1 with part (iii), Ex. 2.6.4, Remark 9.4.7). Of the seeded sample only 3.5 lies in changed text; the other sampled sections are untouched and the change does not affect them.
- Library declarations opened at the pin: Mathlib `Matrix.PosDef` (`LinearAlgebra/Matrix/PosDef.lean`), `Matrix.IsHermitian` (`LinearAlgebra/Matrix/Hermitian.lean`), `Matrix.conjTranspose` (`LinearAlgebra/Matrix/ConjTranspose.lean`), `StarRing` (`Algebra/Star/Basic.lean`). The pinned Tau Ceti `CategoryTheory/Monoidal/FSymbols/` has no gauge test, `Aut(N)` or Hermitian data.
- Record of the roadmap: no layer or item of the README at the merge base is removed, renumbered or retitled; five headings are added (3.5–3.8 and the supplier entry). The new sections contradict nothing in 1.5, 2.5, 2.6, 4.5–4.8 or Layer 7; the R-symbol gauge of 3.5 (b) is the one 4.5 and 4.7 use.
- Automatic checks: all passed. Dependency check: `depcheck: 157 roadmaps, 1024 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 83e3e2c0d9d9 (CYCLE, UNRESOLVED and HELD block)`. Nothing changes outside the folder but the pull request's own fingerprint record.
- Lean: `Suggested.lean` is unchanged by the pull request and elaborates with `sorry` warnings only (six). The change adds no headline with a statement over existing carriers: the gauge action, `Aut(N)` and form families are README targets with no carrier at the pins.
- Fingerprints: 44 units, all recorded `editorial`. Their text changes only through the overview's guide sentence and the Dependencies paragraphs of Layers 3 and 4; no *Needs:* line, hypothesis or conclusion of an existing section changes, so the kind is right. `metadata.toml` has `core = true`.
- Pull request text: title and description agree with this head except for the sentence of C02.
- Filed text: none found.

Overlap check: read OcneanuRigidity, PivotalSpherical, BraidedFusionAndModularData; nothing shared. OcneanuRigidity uses gauge equivalence of lifts and leaves unitary structures to CategoricalOperatorAlgebras; PivotalSpherical's pseudo-unitarity is another notion and agrees with the Yang–Lee Check of 3.8. The other open pull request that changes this roadmap adds none of the ids 3.5–3.8, and the two heads merge.

Source independence: changed passages only; 5 passages compared with 2 sources (3.5 (b) and the gauge with Kitaev (239)–(242); the `ℤ/5` Check of 3.7 with EGNO (2.31), Prop. 2.6.1 and Ex. 2.6.4; the opening of 3.8 with EGNO Remark 9.4.7), none shared beyond a four-word run of standard terms; largest share Kitaev, 19 of 34 bracketed citations; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: 3.5–3.7 turn the classification up to gauge and relabeling (Kitaev 2006, §E.6.1; EGNO 2015, §4.10 and Proposition 2.6.1) into explicit tests and say which fusion-rule symmetries are realized (EGNO, Example 2.6.4); 3.8 gives coordinates for unitary fusion categories (EGNO, Remark 9.4.7). Rests on the README and the sources read.

Scope: mainstream mathematics — the additions rest on Kitaev, Annals of Physics 321 (2006) 2–111 (verified on the arXiv abstract page), and EGNO, AMS Mathematical Surveys and Monographs 205 (2015) (verified in the text), with the Smith normal form from ClassicalArithmeticCompletion; no cited work is the author's.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
