# Review of AbelianSchemesAndArithmeticModuli (pull request #9838 at 2fbda04)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 27 changed lines since `ece7efb`. The change adds one section, §A6.44: a monic polynomial over `ℚ_p` is determined among monic polynomials of the same degree by a one-sided bound `|Res(P, F)|_p ≤ |Res(Q, F)|_p` against integer tests `F`. I checked its route step by step, computed its Checks, and confirmed that its equal-degree hypothesis cannot be dropped. I also checked its Mathlib names at the pin, its duplication against A6.9, AbelianSchemesAndArithmeticModuliPartII Layer F2 and Tau Ceti, the consumer's use of it, and the automatic checks. There is no finding, so the folder is accepted. Two small corrections remain (the needs line names A6.9, which the route does not use; the roadmap's lists do not record A6.44) and one format note. For a human there is one factual note on where the statement and route come from. The previous report was of another pull request (#9835), and none of its remarks applies to this head.

## C01 — The needs line of A6.44 lists A6.9, which neither its statement nor its route uses

As written, the needs line (line 4229) schedules A6.44 after A6.9. A6.9 also holds the unrelated lemma on multiplicative polynomial laws, so an implementer of A6.44 is made to wait for it, and nothing in A6.44 calls for that. The route uses only Mathlib: product formulas for resultants, `resultant_mul_left`, minimal polynomials, density of `ℤ` in `ℤ_p` and continuity. A6.9 appears only in the comparison sentence ("The first lemma of A6.9 assumes equality …").

In fact the implication runs the other way. Take `ℓ = p`: equality of `|∏ F(a_i)|_p` and `|∏ F(b_i)|_p` for every `F ∈ ℤ[T]` gives the inequality at every test with `∏ F(b_i) ≠ 0`, so the first lemma of A6.9 follows from A6.44.

The fix is to drop "A6.9;" from the needs line and keep the comparison sentence as prose. If wanted, that sentence could add that the first lemma of A6.9, for `ℓ = p`, follows from A6.44.

## C02 — The roadmap's lists do not record A6.44, its Mathlib inputs or its consumer

Two lists miss A6.44, so a reader who goes by them misses one consumer and four library inputs:

- `## Downstream consumers` (lines 4759–4819) has no entry for CrystalsAndSyntomicWindowsPartV, whose §0.4 uses A6.44 (its line 257).
- `### From Mathlib (pinned)` (line 5085) names `Padic` and `PadicAlgCl`. It does not name `Polynomial.resultant`, `Polynomial.resultant_mul_left`, `Polynomial.resultant_eq_prod_eval` or `minpoly`, which the needs line of A6.44 cites.

All four declarations exist at the pinned Mathlib (`Mathlib/RingTheory/Polynomial/Resultant/Basic.lean` has the first three). The rule for supplier additions allows a new entry in both lists. Suggested texts:

- A consumer bullet: "**CrystalsAndSyntomicWindowsPartV** uses the one-sided resultant recognition (A6.44) in its §0.4, kernels of isogenies as torsors (A3.1) in its §1.1, and the product form of determinants (A6.9), Tate modules, degrees and characteristic polynomials (A4.1, A6.1, A6.10–A6.11) in its §2.2."
- A Mathlib line: "Resultants: `Polynomial.resultant`, `Polynomial.resultant_eq_prod_eval`, `Polynomial.resultant_mul_left` and `minpoly`, in A6.44."

## N01 — A6.44 has no Check showing that its equal-degree hypothesis is needed

Suggested Check: `P = X²` and `Q = X` satisfy the inequality at every test, because `F(0) ∈ ℤ` gives `|F(0)|_p² ≤ |F(0)|_p` whenever `F(0) ≠ 0`, yet `P ≠ Q`. The three Checks given all have `deg P = deg Q`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A6.44, degree 1 | `P = X − a`, `Q = X − 1/p`; tests `F = pT − 1 + p^N` | `|F(1/p)| = p^{−N}`; `|pa − 1 + p^N| ≤ p^{−N}` for all `N` forces `a = 1/p` | holds, non-integral `Q` included | none |
| A6.44, repeated root | `P = (X−1)²`, `Q = (X−1)(X−1−p)`, `F = T−1−p+p^N`, `N ≥ 2` | left `|−p+p^N|² = p^{−2}`; right `p^{−1}·p^{−N}`; `p^{−2} > p^{−1−N}` | hypothesis fails, as `P ≠ Q` requires | none |
| A6.44, equal degree | `P = X²`, `Q = X` | `|F(0)|² ≤ |F(0)| ≤ 1` for all `F(0) ∈ ℤ∖0`: hypothesis holds, `P ≠ Q` | hypothesis necessary, and present | N01 |
| A6.44, extension step | `F + p^N`, roots `b_i` | each `b_i` has `F(b_i) = −p^N` for at most one `N`: at most `deg Q` bad `N`; limit as `p^N → 0` | holds, `p = 2` too | none |
| A6.44, common root | `cQ ∈ ℤ_p[X]`, `c = p^e`, `F_N → cQ` | `∏F_N(b_i) → 0`, so `|∏F_N(a_i)| → 0`, so `cQ(a_i) = 0` for some `i` | holds | none |
| A6.44, cancellation | `P = dP₁`, `Q = dQ₁`, `Res(Q,F) ≠ 0` | `Res(d,F) ∣ Res(Q,F)`, so `Res(d,F) ≠ 0`; Mathlib `resultant_mul_left` at `deg d + deg P₁`; extension reruns with `Q`'s roots | holds | none |
| A6.44, resultant = product | Mathlib `resultant_eq_prod_eval`, `P` monic, split over `PadicAlgCl p` | `Res(P,F) = 1^n·∏F(a_i)`, `n = natDegree F` (preserved by `ℤ → ℚ_p`) | holds | none |
| Check 1 | `deg = 0` | `P = Q = 1`, both products `1` | true | none |
| Check 2 | `P = X+p`, `Q = X`, `F = T+p²`; `p = 2` | `|p²−p| = p^{−1}` vs `|p²| = p^{−2}`; `p=2`: `1/2` vs `1/4` | hypothesis fails; true | none |
| Check 3 | `P = X`, `Q = X−1`, `F = T−1+p`; `p = 2` | `|p−1| = 1` vs `|p| = p^{−1}`; `p=2`: `1` vs `1/2` | hypothesis fails; true | none |
| A6.9 first lemma (cited) | Milne 2008 Lemma 10.21, p. 51 | two-sided equality over `ℚ_ℓ`, as A6.44 says; follows from A6.44 at `ℓ = p` | consistent | C01 |
| Tau Ceti comparison (cited) | `Polynomial.Monic.eq_of_forall_valuation_resultant_eq` | `P, Q ∈ ℤ_[p][X]` monic, monic `ψ ∈ ℤ[X]`, equal valuations where both nonzero: two-sided | as A6.44 says | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 (CrystalsAndSyntomicWindowsPartV) | AbelianSchemesAndArithmeticModuli §A6.44 | yes, at this head | yes | `P₀` monic over `ℤ_p ⊂ ℚ_p`, `Q` monic over `ℚ`, same degree; exception set `Res(Q,F) ≠ 0` matches A6.44's |

A6.44 itself cites no other roadmap: its needs line names A6.9 of this roadmap and Mathlib.

Downstream use: CrystalsAndSyntomicWindowsPartV §0.4's step `P₀ = Q`, 5 clauses: `p` prime → A6.44; `P₀` monic in `ℚ_p[X]` → A6.44 via `ℤ_p ⊂ ℚ_p`; `Q ∈ ℚ[X]` monic → A6.44 via `ℚ ⊂ ℚ_p`; equal degree → §0.4's hypothesis; `|Res(P₀,F)|_p ≤ |Res(Q,F)|_p` at every `F ∈ ℤ[X]` with `Res(Q,F) ≠ 0` → A6.44's hypothesis, with `Res` = product by Mathlib `Polynomial.resultant_eq_prod_eval`.

- Source locators: A6.44 has none. Read: Milne 2008 Lemma 10.21 (p. 51) and its proof; Milne 2022 Lemma 12.10 (p. 23), two-sided over `ℚ_ℓ`, citing Lang 1959 VII §1 Lemma 1. Also OAI26lib `FrobeniusPolynomials/Recover.lean`: `recovery` is A6.44's statement, over `ℚ_[p]`, and `frobenius_recovery` is the consumer's §0.4. The seeded sample lies outside the changed and affected text.
- Library at the pins: Mathlib `Polynomial.resultant` (`RingTheory/Polynomial/Resultant/Basic.lean:131`), `resultant_eq_prod_eval` (:474), `resultant_mul_left` (:577), `PadicAlgCl` (`NumberTheory/Padics/Complex.lean`). Tau Ceti `Polynomial.Monic.eq_of_forall_valuation_resultant_eq` (`NumberTheory/Padics/ResultantRecognition.lean:46`) and `Polynomial.Monic.eq_of_forall_addVal_resultant_eq` (`RingTheory/Polynomial/Resultant/Recognition.lean:223`); neither pin has a one-sided form.
- Cross-roadmap citations resolved: 4. CrystalsAndSyntomicWindowsPartV §0.4 and its A6.44 contract (head); AbelianSchemesAndArithmeticModuliPartII §§F2.2–F2.3 (main), two-sided over a DVR or `ℤ_p` with monic tests, a different statement.
- Dependency check: `depcheck: 166 roadmaps, 1128 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head. The live head `513efd4` differs from the reviewed one only in CrystalsAndSyntomicWindowsPartV's README (2 lines).
- Elaboration: `Suggested.lean`, unchanged by the pull request, gives 21 `sorry` warnings and nothing else. A6.44 is not a headline, and the file states none of A6.9's polynomial lemmas either.
- Previous report: the review of #9835 (its §A4.15: C01–C03, N01). This head does not contain that section, so none of those remarks applies here.
- Filed text: none found.

Overlap check: read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory (main): none mentions resultants, so nothing is shared. Also read AbelianSchemesAndArithmeticModuliPartII Layer F2 (main). It is two-sided recognition over a DVR, owned there, and is distinct from A6.44: monic tests only, against all tests with `Res(Q, F) ≠ 0` here. No open pull request adds an §A6.44 or a one-sided form. Owner of A6.44: this roadmap.

Source independence: changed passages only. Three passages of A6.44 (statement, route, Checks) were compared with 3 sources: Milne 2008 Lemma 10.21 and its proof, Milne 2022 Lemma 12.10, and the module docstring and statement of OAI26lib `recovery`. No wording is shared. The route follows the formal proof's plan (cancel a common factor, approximate by integer polynomials) in its own words. A6.44 carries no locator. The diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: A6.44 is a one-sided strengthening of the polynomial lemma (Milne 1986, Lemma 12.10, after Lang 1959) that identifies characteristic polynomials of endomorphisms on Tate modules. CrystalsAndSyntomicWindowsPartV uses it to recover Frobenius polynomials from crystalline determinants, toward the function-field Birch–Swinnerton-Dyer theorem. Rests on Milne 2022 §12 and the consumer's README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for A6.44. The OpenAI collection's `recovery` (FrobeniusPolynomials/Recover.lean) carries it, and no refereed source states the one-sided form. Its two-sided form is Milne, Abelian Varieties, Lemma 12.10, in Arithmetic Geometry, Springer 1986 (venue read in the 2022 revision). Field: number theory. No cited author matches CBirkbeck.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- A6.44 (README lines 4212–4230) states `recovery` of the OpenAI collection (github.com/openai/math, `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/FrobeniusPolynomials/Recover.lean`; no licence header in the file) and follows its plan. A6.44 does not name it; CrystalsAndSyntomicWindowsPartV's README does (line 745).
