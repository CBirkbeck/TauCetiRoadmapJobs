# Review of SymbolicMethodAndCombinatorialClasses (pull request #6060 at abb8baf)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `d091f12`. Accepted: no finding. The one statement the change adds, the item "Arbitrary `Q`" of 2.1 with its Lean form `PowerSeries.coeff_mul_mk_eq_zero_iff`, was recomputed on eight instances (zero and constant `Q`, `Q(0) = 0`, a non-domain, the zero ring) and is true, agrees with the item above it and with the Checks of 2.1, and elaborates. There are three small corrections and two format notes, none blocking; one correction and one note concern untouched text and are for a separate pull request. Nothing new is left for a human to decide beyond the points of the earlier review.

## C01 — The new item cites Stanley's recurrence (4.2) for a form that (4.2) does not have

In the item "Arbitrary `Q`" of 2.1 (README line 253) and in the docstring of `PowerSeries.coeff_mul_mk_eq_zero_iff`, the recurrence `Q₀ f(n + d) + Q₁ f(n + d − 1) + ⋯ + Q_d f(n) = 0` is followed by "(Stanley EC1, recurrence (4.2))", and the docstring opens "The general form (Stanley EC1, recurrence (4.2))". A reader who opens the source finds (4.2) inside Theorem 4.1.1 with leading coefficient `1`: `f(n + d) + α₁ f(n + d − 1) + ⋯ + α_d f(n) = 0`, for complex `αᵢ` with `α_d ≠ 0` (p. 535 of the author's version of 15 July 2011). The statement with a free `Q₀`, over every commutative ring, is this roadmap's own; it is true (the table below), and it is not in the source.

The smallest change: say so at the locator, as the item above already does for its own generality, for instance "(Stanley EC1, recurrence (4.2), is the case `Q₀ = 1` over `ℂ`)", and the same in the docstring.

## C02 — The description files this folder's change under "citations of the new sections"

"**SymbolicMethodAndCombinatorialClasses** §2.1 (Thm 4.1.1 without `Q(0) = 1`), **TensorProductCombinatorics** §1.5 and **FiniteGroupInvariants** §5.1: citations of the new sections." For this folder the head cites no new section: the change adds a statement to 2.1 and a declaration, `PowerSeries.coeff_mul_mk_eq_zero_iff`, to `Suggested.lean`. The text that would be right: "SymbolicMethodAndCombinatorialClasses §2.1: a new item and Lean statement, the equivalence of Thm 4.1.1 (i) ⇔ (ii) for every `Q` over every commutative ring, with the vanishing of the coefficients of `xᵐ`, `m ≥ deg Q`, in place of `deg P < deg Q`."

## C03 — Untouched text: README 2.3 and `PowerSeries.eval_one_eq_factorial_mul_leadingCoeff` ask for a field of characteristic `0` where every commutative ring will do

The value `P(1) = d! · lead p` (README lines 305–306, and the Lean statement) holds over every commutative ring by the route the README gives: `P(1)` is the coefficient of `x^d` in `(1 − x)^d ∑ p(n)xⁿ`, that is `Δ^d p(0)`, and Mathlib's `Polynomial.fwdDiff_iter_degree_eq_factorial` is stated over a commutative ring. Over `ℤ/2`, `p = n`: `(1 − x)² ∑ n xⁿ = x`, `P(1) = 1 = 1! · 1`. The change does not touch this; it is a remark for a separate pull request, and the narrower statement can stay if it is meant to follow Corollary 4.3.1.

## N01 — The module docstring of `Suggested.lean` lists the headline theorems of Layer 2 as `PowerSeries.exists_mul_mk_eq_iff`, `PowerSeries.exists_eq_eval_iff`, `PowerSeries.eval_one_eq_factorial_mul_leadingCoeff` (lines 19–20); the declaration the change adds is not in the list, which says it names them all.

## N02 — Untouched text: in the exact-degree corollary of 2.3 (README line 308), "degree exactly `d`" fails for `f = 0`, `d = 0` if degree is read as `natDegree` (`P = 0`, `P(1) = 0`); a Check "`f = 0`: `P = 0`, and `0` has no degree" would pin the convention.

## Verified sound

Previous findings: the previous review of this folder (of the pull request that brought the roadmap to `main`) was an acceptance with no finding. Its C02 and N01 lie in untouched text the change does not affect and are C03 and N02 above; its C01 concerned that pull request's description.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 "Arbitrary `Q`", `coeff_mul_mk_eq_zero_iff` | `Q = 1 − x − x²`, Fibonacci | product `x`, coefficients `m ≥ 2` zero; `f(n+2) − f(n+1) − f(n) = 0`: both sides hold | true | none |
| same, `Q(0) ≠ 1` | `Q = 2 − x` over `ℚ`, `f ≡ 1` and `f = 2⁻ⁿ` | `f ≡ 1`: coefficients `2,1,1,…`, `2f(n+1) − f(n) = 1`: both fail; `2⁻ⁿ`: product `2`, sum `0`: both hold | true | none |
| same, `Q(0) = 0` | `Q = x`; `Q = 2x` over `ℤ/4` | `d = 1`: left `f(m−1) = 0`, right `0·f(n+1) + f(n) = 0`; `ℤ/4`: both `2f(n) = 0` | true | none |
| same, degenerate | `Q = 0`; `Q = c`; zero ring | `natDegree 0 = 0`, both sides `0 = 0`; `d = 0`: both `c f(n) = 0`; zero ring: both hold | true | none |
| same, index convention and subtraction | `Q = 1 − 2x`, `f = 2ⁿ`; range of `i` | stated: `f(n+1) − 2f(n) = 0`; unreversed `Q₀f(n) + Q₁f(n+1) = 2ⁿ − 2ⁿ⁺² ≠ 0`; `i ≤ d`, so `n + d − i` is exact | true | none |
| "The item above is the case `Q(0) = 1`" | `Q(0) = 1`, `R` nontrivial | `deg Q = d`, so `deg P < deg Q` is vanishing for `m ≥ d`; `Q₀ = 1` gives `ofMonic Q.reverse` with coefficients `−α_{d−i}` | true | none |
| 2.1 Check, negative control for `Q(0) = 1`, against the new item | `Q = 2 − x`, `f ≡ 1` | `ofMonic` recurrence `u(n+1) = u(n)` holds; general recurrence `2 − 1 = 1 ≠ 0`, product not a polynomial: consistent | true | none |
| locator (4.2) | Stanley EC1, Theorem 4.1.1 (ii) | source: leading coefficient `1`, `αᵢ ∈ ℂ`, `α_d ≠ 0`; README: free `Q₀`, any commutative ring | locator narrower | C01 |
| 2.3 `P(1) = d! · lead p` (untouched) | `ℤ/2`, `p = n` | `(1 − x)² ∑ n xⁿ = x`, `P(1) = 1 = 1!·1` | true beyond stated generality | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ClassicalArithmeticCompletion 2.27 | yes, on main | yes: `LinearRecurrence.ofMonic p` for every `p` over a commutative ring, coefficients `−p.coeff i` | used by the last sentence of the new item |

- Source locators checked against the text: 1 (Stanley EC1, Theorem 4.1.1 with (4.1) and (4.2), stanley-ec1 lines 24821–24829, p. 535 of the author's version of 15 July 2011). None of the seeded sample's targets lies in changed or affected text.
- Library declarations opened at the pins: Mathlib `PowerSeries.coeff_mul` (`Mathlib/RingTheory/PowerSeries/Basic.lean`), `PowerSeries.coeff_subst'` (`Mathlib/RingTheory/PowerSeries/Substitution.lean`); Tau Ceti `PowerSeries.coeff_coe_mul_eq_sum` (`TauCeti/RingTheory/PowerSeries/Trunc.lean`), the nearest library statement: it expands one coefficient of a polynomial times a series and does not state the equivalence, so no duplication.
- Cross-roadmap citations resolved: 1 (above); QuasipolynomialsAndEhrhartTheory §§1.2–1.4 of this pull request read as the consumer of the recurrence of an arbitrary `Q`.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder are the pull request's own other roadmap folders only.
- Elaboration: `Suggested.lean` elaborates against the pins with 32 `sorry` warnings and no error; no `set_option`, no sorried data; the elaborated type of the new declaration equals the README item (`CommRing R` only, no `Nontrivial`).
- One-tactic probe on a separate copy of the new statement: `simp`, `simp` with `PowerSeries.coeff_mul` and `PowerSeries.coeff_coe_mul_eq_sum`, `rfl` and `aesop` all leave it open.
- Record: the head keeps every layer, heading and declaration of the README and Lean file at the merge base (15 insertions, no deletion).

Overlap check: read ExponentialFormulaAndLabelledStructures, StirlingLahAndBellNumbers, FormalLagrangeInversion (no rational series or linear recurrence in any of them), and for the changed object ClassicalArithmeticCompletion 2.27 and 2.59, HadamardProductsAndDFiniteSeries 2.1 and QuasipolynomialsAndEhrhartTheory 1.2; shared: Stanley's Theorem 4.1.1, owned over `ℂ` by ClassicalArithmeticCompletion 2.59 with the ring form here, as before; HadamardProductsAndDFiniteSeries 2.1 owns rationality with an arbitrary nonzero denominator over a field, a different statement from the coefficient equivalence added here; nothing else shared. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only: 2 passages (the README item and the docstring) compared with 1 source (Stanley EC1 at Theorem 4.1.1), nothing shared beyond the formula; largest share flajolet-sedgewick, 19 of 57 locators (the earlier count and the one locator the change adds, to Stanley EC1); contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 3–5 are the exact translations (Flajolet–Sedgewick 2009, Theorems I.1 and II.1; Otter's formula) from which the singularity analysis of tree classes starts; Layer 2 is the rational-series theory of Stanley 2012, §§4.1–4.3, used by the Ehrhart and quasipolynomial theory. Rests on the README and on Stanley EC1 as read.

## Not verifiable

- Stanley, *Enumerative Combinatorics 1*, 2nd ed., 2012 print: the printed pages the README gives for Theorem 4.1.1 (pp. 464–465) could not be read; the author's version of 15 July 2011 has the same numbering and other pages (p. 535).
- The description's statements about the other folders of the pull request were not checked here.

Automatic checks set aside as false positives: a Mathlib declaration whose name ends in an apostrophe (`PowerSeries.coeff_subst'`, cited in 4.4) was read as a name of this roadmap's own that the Lean file fails to declare.

## Source issues

- none

## For the human reviewers

- none
