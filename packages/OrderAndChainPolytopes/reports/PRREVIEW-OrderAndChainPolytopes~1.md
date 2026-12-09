# Review of OrderAndChainPolytopes (pull request #4813 at 63f439d)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both repairable by small edits. Section 2.3 plans again the Euler-number recurrence and the `sec + tan` generating function that ClassicalArithmeticCompletion on main already owns, and `Suggested.lean` omits the lattice-count and volume theorems although they can be stated at the pins (the statements below elaborate). Every statement I could compute is true on the instances tried; there are five small corrections and one format note. Stanley's 1986 paper, which carries 12 of the 13 locators, could not be read from a legal copy, so its locators are unverified and that is left to the human reviewers.

## R01 (P2) — Section 2.3 plans the alternating-permutation recurrence and the `sec(z)+tan(z)` series a second time; ClassicalArithmeticCompletion on main owns them

Two roadmaps would own one object, and an implementer of 2.3 would rebuild a theory that has an owner. In 2.3 (README lines 104–107): "Construct the alternating-permutation recurrence used here; prove its formal differential equation and identify the solution with `sec(z)+tan(z)`. The analytic/formal series adapter is explicit." On main, ClassicalArithmeticCompletion §2.4 defines the Euler zigzag numbers by their recurrence, §2.29 proves that `E_n` counts the alternating permutations of `{1, …, n}`, §2.30 proves `∑ E_n Xⁿ/n! = sec X + tan X` in `A⟦X⟧` for every ℚ-algebra `A` together with `2y′ = y² + 1`, and §2.31 is the passage from a formal identity to an analytic one.

The smallest change: keep in 2.3 only what is new here, namely that the linear extensions of the fence `F_n` are in bijection with the alternating permutations of `{1, …, n}` (so `e(F_n) = E_n`) and hence `vol(C(F_n)) = E_n/n!`; replace the three sentences quoted above by a citation of ClassicalArithmeticCompletion §§2.4, 2.29, 2.30 (and §2.31 if the analytic reading is wanted), add that roadmap to the *Needs:* line of 2.3 and to the ownership section.

## R02 (P2) — The lattice-count and volume theorems are statable at the pins and are absent from `Suggested.lean`

The file states only the transfer bijection and its integrality, so the acceptance test does not test Layer 2, which holds the results the README's opening names (lattice-point counts and the linear-extension volume formula). The module docstring says these targets "additionally require the finite linear-extension/triangulation comparisons described in the README"; that is what their proofs need, not a carrier their statements lack. Appended to a copy of the file, the following elaborate with `sorry` as the only warning (no new definition is needed):

```lean
theorem latticeCount_order (m : ℕ) :
    {h : P → ℤ | ∃ f ∈ (orderPolytope : Set (P → ℝ)), ∀ x, (h x : ℝ) = m * f x}.ncard
      = Nat.card (P →o Fin (m + 1)) := by sorry
theorem volume_orderPolytope :
    MeasureTheory.volume (orderPolytope : Set (P → ℝ)) = ENNReal.ofReal
      ((Nat.card {e : P ≃ Fin (Fintype.card P) // Monotone e} : ℝ) / (Fintype.card P).factorial) := by sorry
theorem volume_chainPolytope :
    MeasureTheory.volume (chainPolytope : Set (P → ℝ)) =
      MeasureTheory.volume (orderPolytope : Set (P → ℝ)) := by sorry
```

The same count with `chainPolytope` elaborates too, and so does the comparability statement of 2.3 (two partial orders on one type with the same comparable pairs have equal `chainPolytope`). Values: for `m = 0` the count is 1 on both sides; for a one-point poset it is `m + 1`; for the empty poset the volume is `1 = 1/0!`. The smallest change: add the lattice count for both polytopes and the volume formula (in this or an equivalent form), and let the docstring name only what is really not statable (if the descent generating function of 2.1 is left out, say so there and why).

## C01 — The citation of the Kuhn cells in 2.2 does not say how the unit cube is obtained from them

TopologicalCombinatorics §1.1 defines `kuhnCells n N` as cells of the scaled standard simplex, with integer vertices in `Fin (n + 1) → ℤ` of coordinate sum `N`, and there are `Nⁿ` of them: one cell for `N = 1`, where the cube `[0,1]ⁿ` needs `n!`. The cube's cells do occur, but only after an adapter: in the partial-sum coordinates `z`, the translate `∏ [i, i+1]` lies in `0 ≤ z₀ ≤ ⋯ ≤ z_(n−1) ≤ n`, and its `n!` cells are those of `kuhnCells n n` with base point `(0, 1, …, n−1)`. Say in 2.2 which `N`, base point and identification `P ≃ Fin n` are used, or state the cover of `[0,1]^P` by the `n!` sets `{f : f ∘ w monotone}` as a target of 2.2 itself (sorting coordinates proves it) and keep the citation as a comparison. The volume `1/n!` and the null overlaps are in any case this roadmap's own: the supplier's cells are finite sets of integer points.

## C02 — `transfer_integral` assumes `0 < m`, and the statement holds for `m = 0`

At `m = 0` both sides read `∀ x, ∃ z : ℤ, 0 = z`, which is true (checked by elaboration). The hypothesis is not needed by the statement; the README's "Handle `m=0` separately when counting dilates" concerns the count of 2.1, not this equivalence. Would drop `hm`, or say in 1.3 that the hypothesis is kept to match the source.

## C03 — `IsChainSubset` restates Mathlib's `IsChain`

For a finset `s`, `IsChainSubset s ↔ IsChain (· ≤ ·) (s : Set P)` (proved in five lines on a copy of the file; the only difference is the trivially true case `a = b`). Use `IsChain (· ≤ ·) (s : Set P)` from `Mathlib.Order.Preorder.Chain` in `chainPolytope` and `inverseTransfer`, so that the library's chain lemmas apply; the name `IsChainSubset` also appears nowhere in the README.

## C04 — "The bounded specialization of main SymmetricFunctions §5.2" is not a term of that section

SymmetricFunctions §5.2 defines `(P, γ)`-partitions as maps `P → ℕ`, and `K_(P,γ)` "by its components for f with values below d"; it names neither an order polynomial nor a bounded specialization, so a reader looking for one finds nothing. In 2.1, say what is meant: for a natural labelling `γ`, `Ω(P, m)` is the number of `(P, γ)`-partitions with values below `m`, and the fundamental theorem of §5.2 splits that set over the linear extensions.

## C05 — The description says the roadmap consumes "generic Ehrhart theory"; the README names no such supplier

The description's first paragraph ends "Consume existing P-partitions, Kuhn cells and generic Ehrhart theory." The README consumes SymmetricFunctions §5.2 and TopologicalCombinatorics §1.1 only, and says of 2.2 that it is "not another general triangulation or general Ehrhart theorem". The sentence that would be right: "Consume existing P-partitions and Kuhn cells" (and, after R01, the Euler-number sections of ClassicalArithmeticCompletion).

## N01 — Wording

"Main SymmetricFunctions", "main TopologicalCombinatorics", "the native file" and "None is reproposed" describe the state of a repository rather than mathematics; the roadmap's name and section suffice. The module docstring of `Suggested.lean` would be easier to place with the usual opening ("Order and chain polytopes: target signatures"). A Check worth adding to 2.3: for the fence `a < b > c`, `vol(C) = ∫₀¹ (1−t)² dt = 1/3 = E₃/3!`.

## Questions for the author

- Section 1.2 says that the minimum in the printed Definition 3.1 "has no value at a minimal element unless that endpoint convention is made explicit". Does Stanley's definition leave the minimal case unstated, or does the paper give the convention itself? I could not read the paper from a legal copy; if it states the convention, the sentence should say that the roadmap adopts it.
- Is the fence computation Example 4.3 of the paper, and are the page numbers (pp. 10–13, 14, 15, 15–16) the printed ones? Same obstacle.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 vertices and facets | 2-chain `x<y` | O: vertices (0,0),(0,1),(1,1) = 3 filters; C: (0,0),(1,0),(0,1) = 3 antichains; facets 3 and 3 | agrees | none |
| 1.1 empty poset | `P = ∅` | each polytope is the one point of `ℝ^∅` | agrees | none |
| 1.2 `transfer`, `inverseTransfer` | 2-chain, `f=(a,b)`; antichain | `φ f=(a,b−a)`, `ψ(φ f)=(a,b)`; `ψ g=(g_x,g_x+g_y)`, `φ(ψ g)=g`; antichain: identity | agrees | none |
| 1.2 minimal element in Lean | `x` minimal | `sSup (insert 0 ∅) = 0`, so `transfer f x = f x`; also `sSup ∅ = 0` in ℝ | agrees | none |
| `transfer_mem` | chain `y₁<…<y_k` | sum of `φ f(yᵢ) ≤` telescoping sum `= f(y_k) ≤ 1`; each term `≥ 0` by monotonicity | true | none |
| `inverseTransfer_mem` | `x ≤ x′` | chain ending at `x` extends by `x′`, sum grows by `g(x′) ≥ 0`; value in `[g x, 1]` | true | none |
| `transfer_integral` (1.3) | `f=(½,½)`, `m=2`; `m=0` | `2f=(1,1)`, `2φ f=(1,0)`; at `m=0` both sides true | true; `hm` unused | C02 |
| 2.1 lattice count | point; `m=0`; `P=∅` | point: `m+1 = Ω(P,m+1)`; `m=0`: 1 = 1; empty: 1 = 1 | agrees | R02 |
| 2.1 generating function | point, 2-chain, 2-antichain, `∅` | `1/(1−z)²`; `1/(1−z)³`; `Σ(m+1)²zᵐ=(1+z)/(1−z)³` (des 0,1); `1/(1−z)` | agrees | none |
| 2.1 against Gessel (2.3) | shift by one | Gessel: `Σ Ω(m)tᵐ = Σ t^(1+des)/(1−t)^(p+1)`; README: `Ω(m+1)`, numerator `z^des` | agrees | none |
| 2.2 volume | 2-antichain, 2-chain, `∅` | `2/2! = 1` (unit square); `1/2` (triangle); `1/0! = 1` | agrees | R02 |
| 2.2 Kuhn cells | `N=1`; `N=n` | `kuhnCells n 1`: 1 cell; cube needs `n!`; found in `kuhnCells n n` at base `(0,…,n−1)` | adapter unstated | C01 |
| 2.3 comparability | 2-chain and its dual | same inequalities `g ≥ 0`, `g_x+g_y ≤ 1` | agrees | none |
| 2.3 fence series | `n = 0,1,2,3` | `1, 1, 1/2, 1/3` = coefficients of `sec z + tan z`; `E₃/3! = 2/6` | agrees; owner on main | R01 |
| `IsChainSubset` | finset `s` | equivalent to `IsChain (· ≤ ·) ↑s` (proved) | duplicate | C03 |

- Downstream use: transfer bijection `O(P) → C(P)` with integrality, 4 clauses: finite poset → Mathlib `PartialOrder`, `Fintype`; polytopes → 1.1; `φ`, `ψ` → 1.2; denominators → 1.3. In `Suggested.lean`.
- Downstream use: `L_O(m) = L_C(m) = Ω(P, m+1)`, 3 clauses: lattice `ℤ^P` → Conventions; `Ω` → Conventions and SymmetricFunctions §5.2 (C04); bijection → 1.3. Statable, absent (R02).
- Downstream use: `vol O(P) = vol C(P) = e(P)/n!`, 4 clauses: product Lebesgue measure → Mathlib; `e(P)` → Conventions; cells → 2.2 with TopologicalCombinatorics §1.1 (C01); unimodularity on cells → 1.2. Statable, absent (R02).
- Source locators checked against the text: 1 of 13 (Gessel §2, equations (2.1)–(2.3), and its weakly decreasing convention); the 12 into Stanley 1986 not readable.
- Library declarations opened at the pin: `IsChain` (`Mathlib/Order/Preorder/Chain.lean`); no order polytope, Ehrhart count or Euler zigzag number found in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: SymmetricFunctions §§5.1–5.3 (present; §5.2 weakly increasing, as the Conventions say), TopologicalCombinatorics §1.1 (present), SymbolicMethodAndCombinatorialClasses (present); ClassicalArithmeticCompletion §§2.4, 2.29–2.31 read for R01.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: five `sorry` warnings, nothing else. One-tactic probe (`simp` with the definitions unfolded) closes none of the five theorems. `#check` types compared with the README: the five definitions do not carry `[Fintype P]` and do not need it; the five theorems carry it.
- No other change outside the roadmap folder in the pull request.
- Overlap check: read UnimodularTriangulationsAndKnudsenMumfordWaterman, EulerianPosetsAndCdIndex, MacdonaldPolynomials, MobiusFunctionsOfLattices (open) and SymmetricFunctions (main); shared: Kuhn cells, owner TopologicalCombinatorics; P-partitions and linear extensions, owner SymmetricFunctions; Euler numbers and their series, owner ClassicalArithmeticCompletion (R01). No other roadmap owns order or chain polytopes.
- Source independence: 6 passages compared with 1 source (Gessel), none shared; largest share Stanley 1986, 12 of 13 locators; its text and contents could not be read, so wording and arrangement were not compared with it.
- Research link: the targets are the theorems of Stanley, *Two poset polytopes* (1986), with the descent generating function from Stanley's P-partition theory as surveyed by Gessel (arXiv 2015, §2); rests on the README's references and on Gessel §2. The README names no later consumer.

## Not verifiable

- Stanley, *Two poset polytopes* (1986): no legal copy readable (the publisher's page is paywalled; the copy on the author's page was not accepted by the sources service). Unverified: Definitions 1.1, 2.1, 3.1, Corollary 1.3, Theorems 2.2, 3.2, 4.1, Corollary 4.2, Example 4.3, Corollaries 4.4–4.5, and all page numbers. This covers every sampled target (1.1–2.3); their mathematics was checked by computation only.

## Source issues

- none

## For the human reviewers

- Not tested: Stanley 1986 carries 12 of the README's 13 locators and could not be read legally; its locators, the wording comparison and the comparison of arrangement were not done against it. A text was requested.
- Scope: the README states no later theory that uses these results and names no downstream consumer; its sources are one refereed article (Stanley 1986) and one survey (Gessel, arXiv:1506.03508).
