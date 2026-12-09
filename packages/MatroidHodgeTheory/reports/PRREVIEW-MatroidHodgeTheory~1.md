# Review of MatroidHodgeTheory (pull request #4869 at cbc1a49)

**Verdict:** needs changes

**Summary.** Needs changes, for two reasons. The log-concavity of the characteristic coefficients, which the title names, is statable at the pins with one four-line definition and is not in `Suggested.lean`; and the induction of §2.2 uses the Chow ring of the star of a ray and its tensor decomposition, which neither this roadmap nor the cited supplier section defines. The statements that are in the Lean file (Hard Lefschetz, Hodge–Riemann, the degree inequality) agree with Adiprasito–Huh–Katz at every locator I read, with the signs and degrees recomputed. There are three small corrections and four format notes, none blocking, and two facts for the human reviewers.

## R01 (P2) — The theorem the roadmap is named for, log-concavity of the coefficients of the characteristic polynomial, is statable at the pins and is not stated in `Suggested.lean`

The Lean file states the inequality for the numbers `deg(α^(r−k) β^k)` (`intersection_log_concave`), whose statement never mentions the characteristic polynomial; a finished library could prove all four declarations and still not contain the Heron–Rota–Welsh statement, nor the identity `μ_k(M) = deg(α^(r−k) β^k)` of §3.1 that connects the two. The module docstring calls the comparison a "README target" and names no missing carrier. None is missing: Whitney's form of `χ_M` needs only Mathlib's `Matroid.eRk`, and TuttePolynomialAndArrangements already writes that definition, with a real body, in its own `Suggested.lean` (§2.1). The file already repeats the much heavier Chow quotient as an interface to its supplier, so repeating this one is in its own practice.

I checked that the following elaborates against the PR's file at the pins, with `sorry` the only warning:

```lean
/-- Whitney form of the characteristic polynomial (TuttePolynomialAndArrangements §2.1). -/
def charPoly (M : Matroid E) : Polynomial ℤ := by
  classical
  exact ∑ A ∈ (Finset.univ.filter (fun i => i ∈ M.E)).powerset,
    (-1) ^ A.card * Polynomial.X ^ ((M.eRk M.E).toNat - (M.eRk (A : Set E)).toNat)

theorem charPoly_log_concave (M : Matroid E) (k : ℕ) (hk : 1 ≤ k) :
    |(charPoly M).coeff (k - 1)| * |(charPoly M).coeff (k + 1)| ≤
      (charPoly M).coeff k ^ 2 := by
  sorry
```

This is AHK Theorem 9.9(2), true for every finite matroid (with a loop `χ = 0`; above degree `r+1` the left side is `0`). The smallest change: add the definition and this theorem, and the comparison of §3.1 (for loopless `M` of rank `r+1` and `χ_M = (t − 1)·q`, `intersectionCoeff M r deg i k = (−1)^k · coeff q (r − k)`; that statement elaborated as well), and say in the docstring that the definition repeats the supplier's.

## R02 (P2) — §§1.3 and 2.2 use the Chow ring of the star of a ray and its tensor decomposition, and nothing defines or supplies them

The induction step of §2.2 ("ray stars are products of smaller-rank matroid fans, so §1.3 gives local HR") needs three things: a Chow ring for the star of `e_F`, which is a product fan and not of the form `Σ_(M,P)`; the identification `A*(star(e_F, Σ_(M,P))) ≅ A*(M|F, P|F) ⊗ A*(M/F)` as graded rings with compatible degree maps, so that the tensor theorem and the induction hypothesis apply; and the surjection from it to `A*/ann(x_e)`. An implementer has no object to state the first sentence of the second paragraph of §1.3 about. The `*Needs:*` line of §1.3 (line 127) attributes "PD/star maps" to the supplier, but MatroidZetaFunctions §2.2 at its head constructs the proper-flat ring, the order-filter rings, the pullback `Φ_Z`, the Gysin maps, the decomposition and Poincaré duality; the words star, product and tensor do not occur in it. §1.1 here builds pullbacks to stars and product decompositions for piecewise-linear functions only, that is in degree one. AHK gets all three from the Chow ring of an arbitrary unimodular fan (its §5 and the identification `A*(M,P) ≅ A*(Σ_(M,P))` on p. 28), which this plan hands to no one.

The smallest change: add to §1.3 a target that defines the star ring (either the Chow ring of a finite unimodular fan with its product formula, or directly the tensor product of the two supplied rings with the map from `A*(M,P)` that kills `ann(x_F)`), states the isomorphism and the degree compatibility with their hypotheses, and gives the locator (AHK Proposition 3.5, §5.1–5.2, Proposition 7.13); and correct the `*Needs:*` line so that the supplier is cited only for what it constructs.

## C01 — `alpha_beta_independent` holds by unfolding the definition of the ideal

The difference `coordinateSum M i − coordinateSum M j` is a listed generator of `chowIdeal`, so the first half closes with the single term `Ideal.Quotient.eq.mpr (Ideal.subset_span (Or.inr ⟨i, hi, j, hj, rfl⟩))` (I elaborated it), and the second half is the first subtracted from `Σ_F x_F`. As a target it asks an implementer for nothing. If it is kept as a sanity check that `α` and `β` are well defined, its docstring could say so; the statement that carries content about `α, β` is the comparison of R01.

## C02 — Three locators in Layers 2 and 3 point beside the statement they are cited for

In §3.2 (line 215) "the matroid truncation comparison in AHK Proposition 9.8": Proposition 9.8 is the inequality `μ_(k−1) μ_(k+1) ≤ μ_k²` itself; the comparison `μ_k(M) = μ_k(tr M)` for `k < r` is in §9.1, p. 57, before Lemma 9.3, and the proof of 9.8 uses it. In §3.1 the flag expansion of `β^k` is Lemma 9.4, p. 57, which the source list omits (it cites 9.3 and 9.5). In §2.1 "Definitions 8.3–8.6" includes Proposition 8.5 (the signature of `Q_− ⊕ Q_Z`); "Definitions 8.3, 8.4, 8.6 and Proposition 8.5".

## C03 — The inequality of §3.2 assumes `ℓ1` nef, which neither the source nor the README's own argument uses

"For any nef ℓ1,ℓ2 and r≥2" (line 207): AHK Lemma 9.6, p. 58, takes `ℓ1` arbitrary in `A¹(M)_R` and only `ℓ2` nef, and the argument given here (Hodge–Riemann in degree one for `ℓ2`, then a limit in `ℓ2`) never touches `ℓ1`. State it for arbitrary `ℓ1`; the use with `ℓ1 = α`, `ℓ2 = β` is unchanged.

## N01 — Pull-request numbers and process narrative in the README

"#4817" stands for the supplier in the table and in six `*Needs:*` and prose lines; cite "MatroidZetaFunctions §2.2" alone. Sentences such as "The focused statements and proofs … were read", "No full-book or completed Lean proof is claimed", "the roadmap does not assert that Lean already proves them" and the "review repair" credit describe how the text was made, not the mathematics. The opening "The proof follows Adiprasito–Huh–Katz" would read better as an attribution of the theorem.

## N02 — Formulas outside code spans

Expressions such as `A*(M)=Z[x_F]/(…)`, `R*`, `A*_+=im Φ_Z⊕G*_Z` are in running text, where the asterisks can pair up as emphasis; code spans would keep them literal.

## N03 — Lean names and docstrings

`FlatPolynomial`, `Chow` and the `Fintype` instance have no docstring, and the README names none of the four theorems, so a prose statement cannot be matched to its formal one by name.

## N04 — A Check that would pin the sign of `ℓ(c)`

For `U_(2,3)`, strict submodularity gives `c₁+c₂ > c₁₂` and `c₁₂+c₃ > 0`, so `ℓ(c) = (c₁+c₂+c₃)·H` with `deg ℓ(c) > 0`; the opposite (supermodular) convention gives a negative degree and fails Hodge–Riemann at `q = 0`. Would be a useful negative control beside the existing Checks.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 fans and stars | `P=∅`; `F={i}∈P`; Def 3.1–3.2, Prop 3.5 read | `P=∅` reduced: all `|I|≤r`, ring `R[x]/(x^(r+1))`; `{i}∈P` makes `P/{i}` full, both star formulas agree | agrees with source | none |
| 1.1 strict submodular ⇒ ample | `c(I)=|I||E∖I|`; `U_(2,2)`, `U_(2,3)` | `ℓ=(Σc_i)H`, `Σc_i>0` in both | agrees (AHK p. 15, Thm 8.8) | N04 |
| 1.2 forms and signature | Boolean rank 3, `q=1` | `dim A¹=6−2=4`; signature `−1+(4−1)=2`, i.e. (3,1) | agrees with Prop 7.6 | none |
| 1.2 HR ⇒ HL | `a∈ker L^q` | `a` primitive, `Q(a,a)=0`, so `a=0`; PD gives equal dimensions | holds | none |
| 1.3 Hankel determinant | `(a,b,q)=(1,1,1)`, `(1,2,1)` | `A=[[0,1],[1,0]]`, `[[1,1],[1,0]]`: `det=−1`, `(−1)^(q(q+1)/2) det=+1`; `Q=−A` has signature 0 | agrees with Lemma 7.8 | none |
| 1.3 LGV endpoints | general `i<i'` hooks | step count `N=a+b−2q`, north steps `a−q+i−j`; hooks at `y=−i`, `x=b−q+i` disjoint; reversal sign `(−1)^(q(q+1)/2)` | holds | none |
| 1.3 star ring | search of supplier §2.2 for star, product, tensor | 0 occurrences | no provider | R02 |
| 2.1 flip | `z=1`, `z=2` | `z=1`: no Gysin summand, `Φ_Z` iso (Prop 6.7); `z=2`: `T=R⊗A*(M/Z)`, degree `1↦1`; scaling `t^(p−z/2)` as in source | agrees | C02 |
| 2.2 HL (`hard_lefschetz`) | rank 1; `U_(2,m)`, `q=0` | rank 1: `ℓ^0=1` on `R`; `U_(2,m)`: `1↦(Σc_i)H≠0` | true | none |
| 2.2 HR (`hodge_riemann`) | rank 1; `U_(2,m)`; `2q=r` | `deg(a²)=λ²>0`; `deg ℓ=Σc_i>0`; kernel is `ker(ℓ·)` | true | none |
| `NormalizedDegree` | `r=0`; uniqueness | empty flag gives `deg 1=1`; graded pieces span, top piece one-dimensional | determines `deg` | none |
| 3.1 `μ_k=deg(α^(r−k)β^k)` | `U_(2,m)`, `U_(3,4)`, Boolean 3, rank 1 | `(1,m−1)`, `(1,3,3)`, `(1,2,1)`, `(1)` from `χ/(t−1)`; `α=H`, `β=(m−1)H` | Checks true | R01 |
| 3.2 degree inequality | `ℓ1` not nef | proof uses HR for `ℓ2` only | holds without `ℓ1` nef | C03 |
| 3.2 `intersection_log_concave` | `U_(3,4)` `k=1`; Boolean 3 `k=1` | `1·3≤9`; `1·1≤4` | true | none |
| `alpha_beta_independent` | one-term probe | first half closes by `Ideal.subset_span` | by definition | C01 |
| `charPoly_log_concave` (scratch) | loop; empty matroid; `k=r+1` | `χ=0`; `χ=1`, `0≤0`; top coefficient side `0` | elaborates, true | R01 |

- Source locators checked against the text: 31 in AHK arXiv v2 (Theorem 1.4; Proposition 2.4; Definitions 3.1–3.2, Propositions 3.3–3.5; Definitions 4.1–4.2, Propositions 4.3–4.5, 4.7–4.8; Definitions 7.1, 7.3–7.4, Propositions 7.2, 7.5–7.7, Lemmas 7.8, 7.11, Propositions 7.13, 7.15–7.16; Lemma 8.1, Proposition 8.2, 8.3–8.7, Theorems 8.8–8.9; Lemmas 9.3, 9.6–9.7, Propositions 9.5, 9.8, Theorem 9.9), pages as printed.
- Library declarations opened at the pin: `Matroid.IsFlat` (Mathlib/Combinatorics/Matroid/Closure.lean), `Matroid.IsLoop` (…/Loop.lean), `Matroid.eRank`, `Matroid.eRk` (…/Rank/ENat.lean); no matroid characteristic polynomial and no matroid Chow ring in Mathlib or Tau Ceti; `TauCeti/LinearAlgebra/QuadraticForm/Witt/Signature.lean` and `TauCeti/Geometry/Toric/Algebraic` exist.
- Cross-roadmap citations resolved: 7 (MatroidZetaFunctions §2.2 at its open head; MatroidOptimization §§4.1–4.4, TuttePolynomialAndArrangements §§2.1–2.2 with the largest-element convention, NonintersectingPathsAndLGV §§1.1–1.2, QuadraticFormInvariants Layer 4, on main; AnalyticToricGeometry Layer 0, completed; ConeComplexesAndSubdivisions at its open head). NonintersectingPathsAndLGV §2.2 (`det C(a_i,b_j)`) is not the determinant of §1.3 (constant upper index), so no duplication.
- Dependency check: `depcheck: 47 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings and nothing else; no `set_option`, no sorry'd data. `#check`-level comparison of the 17 signatures: `ProperFlat`, `FlatPolynomial`, `StrictSubmodular` do not carry `[Fintype E]`, which their types do not need; nothing a statement needs was lost.
- Automatic checks: one failed (a pull-request number in the README), real, taken as N01.
- Downstream use: Theorem 1.4 of AHK (HL and HR for `A*(M)_R`), 8 clauses: finite matroid → Mathlib `Matroid`; loopless → `Matroid.IsLoop`; rank `r+1` → `Matroid.eRank`; Chow ring → MatroidZetaFunctions §2.2, `Chow`; strictly submodular `c` → conventions, `StrictSubmodular`; `ℓ(c)` → `ampleClass`; degree map → supplier §2.2, `NormalizedDegree`; graded pieces → `piece`.
- Downstream use: Heron–Rota–Welsh (AHK Theorem 9.9(2)), 4 clauses: `χ_M` → TuttePolynomialAndArrangements §2.1, absent from the Lean file (R01); `μ_k = deg` → §3.1; inequality → §3.2; passage from `χ̄` to `χ` → §3.2.

Overlap check: read MatroidZetaFunctions, MatroidOptimization, TuttePolynomialAndArrangements (and the scope of ToricWeakFactorization's supplier ConeComplexesAndSubdivisions); the Chow ring, Poincaré duality and flip decomposition are owned by MatroidZetaFunctions §2.2, the characteristic polynomial by TuttePolynomialAndArrangements §2.1, submodularity by MatroidOptimization Layer 4; nothing is owned twice. No other roadmap, open or on main, plans Bergman fans beyond MatroidZetaFunctions §1.

Source independence: 9 passages compared with 1 source (AHK Theorem 1.4, Definitions 3.2, 4.1, 7.3–7.4, Proposition 3.5, Lemma 7.8, §8.1, proof of Theorem 8.8, proof of Lemma 9.6), none shared beyond formulas; largest share AHK, every locator of the README (it is the only source); contents compared with AHK: sections pair as 1.1 ↔ §§2–4, 1.2 ↔ §7.1, 1.3 ↔ §§7.2–7.3, 2.1 ↔ §8.1, 2.2 ↔ §8.2, 3.1 ↔ §9.1, 3.2 ↔ §9.2, with §§5–6 left to the supplier; the three layers merge source sections and the order 1.2 → 1.3 → 2.1 → 2.2 → 3.2 is forced by the `*Needs:*` lines, so not raised as a finding and reported to the human reviewers.

Research link: The headline targets are the main theorems of Adiprasito–Huh–Katz (Annals of Mathematics 2018): Hard Lefschetz and Hodge–Riemann for matroid Chow rings (Theorems 1.4, 8.8) and the Heron–Rota–Welsh log-concavity conjecture (Theorem 9.9). Rests on the README's source section and the arXiv v2 text read.

## Not verifiable

- The description's statements about an external build job, its hashes, and the count of open pull requests audited: no record of them is in the repository.
- Ewald's book, to which AHK Proposition 2.4 delegates truncations of polytopes: not opened; the README does not cite it for a statement of its own.

## Source issues

- none

## For the human reviewers

- Scope/arrangement: the roadmap has a single source, AHK (arXiv:1511.02888v2), and its seven sections pair in order with AHK §§2–4, 7.1, 7.2–7.3, 8.1, 8.2, 9.1, 9.2; the order is dependency-forced. Whether that is independent enough is yours to judge.
- Credit: the README's last paragraph credits "sol 6.1 for the original roadmap campaign" and "AI-assisted extension and review repair" (README lines 262–265); whether such a credit belongs in a roadmap is a project decision.
