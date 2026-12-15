# Review of VectorValuedModularFunctions (pull request #5705 at ad4e97e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `001ea55`. The one finding of the previous review is repaired: the three statements for §1.5 and §3.3 now write `(Real.pi : ℂ)` in the exponential, their elaborated types carry no extra binder, and with the real π they say what the README says. No finding remains; one format note, not blocking. The Knopp–Mason 2003 text is still unreadable from the publisher's host, which a human should know.

## N01 — One changed line of `Suggested.lean` exceeds 100 characters

In `nonneg_weight_zero_is_invariant_constant` the line holding the exponential (line 141) is 102 characters long; breaking it after `Complex.exp` brings it under the limit.

## Previous findings

- R01 — repaired: lines 109, 127, 141 read `Complex.exp (2 * (Real.pi : ℂ) * Complex.I * n * τ / N j)`; the three elaborated types begin `∀ {d : ℕ}` and contain `↑Real.pi`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| binding of π in the three statements | `#check @name` on each | types begin `∀ {d : ℕ}`; exponential is `2 * ↑Real.pi * Complex.I * ↑n * ↑τ / ↑(N j)`; no `{π : ℂ}` | repaired | none |
| sign and normalisation of the exponential | τ = iy, n = 1, N j = 1; τ ↦ τ + N j | modulus exp(−2πy) < 1, decaying as y → ∞; exp(2πi n(τ+N)/N) = exp(2πi nτ/N), period N j as README line 276 | agrees with §3.3 | none |
| `nonneg_cuspidal_vanishes` | previous counterexample F = 1, a = δ₁ with real π; Δ; E₄ | ∑ δ₁(n) q^n = q ≠ 1, hypothesis fails; Δ has τ(2) = −24 < 0; E₄ has a(0) = 1 ≠ 0 | no counterexample; consistent with §3.3 | none |
| `nonneg_cuspidal_vanishes`, route | F(iy) under S, any k | F(i/y) = (±i y)^k ρ(S)F(iy) → 0 as y → ∞ (a(0)=0 gives exponential decay); F_j(iy′) ≥ 0 is monotone as y′ ↓ 0, so F_j(iy) = 0, all a = 0 | true | none |
| `representation_dependent_coefficient_growth` | previous counterexample (F = 0, a(0) = −1, a(n) = 1/(n(n+1))) with real π; ρ = 1 with Δ, E₄ | series is a nonconstant power series in q, not 0, hypothesis fails; τ(n) = O(n⁶) ≤ n^(6+A); σ₃(n) ≤ n⁴·ζ(3) ≤ O(n^(4+2A)) | consistent with §1.5 | none |
| `nonneg_weight_zero_is_invariant_constant` | F = 1, ρ = 1; d = 0 | a = δ₀, v = 1, ρ(γ)v = v; Fin 0: F = v = empty vector | consistent with §3.3 | none |

The rows for the untouched statements stand as in the previous review, of `001ea55`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.3 | QSeriesPartitionsAndMockModularForms §8.4a | yes, on main | yes | the README is unchanged; the row is carried for the section whose Lean statements changed |

- Source locators checked against the text: 0 (the change is to Lean only; the source §§1.5 and 3.3 cite, Knopp–Mason 2003, is unreadable; see below).
- Library declarations opened at the pin: `Real.pi`, `Complex.exp`, `HasSum`, `SlashAction.map`, `Asymptotics.IsBigO` resolve in the elaborated types.
- `#check @name` on the five declarations: the two older types are unchanged; the three changed ones lost the binder `{π : ℂ}` and nothing else; no section binder is lost.
- Cross-roadmap citations resolved: none found nowhere; no changed passage adds one.
- Seeded sample: only §1.5 and §3.3 fall in the change (their Lean statements); the other ten targets are untouched.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: five `sorry` warnings, nothing else. No file outside the folder changed; 4 layers at the merge base, 0 removed or retitled.
- Dependency check: `depcheck: 32 roadmaps, 125 edges, 0 problem(s)`.
- Pull request text: agrees with the head (five `sorry` declarations, three added signatures whose printed types contain `Real.pi` and no auto-bound π, two added sections named in the interface table).
- Overlap check: read PrincipalPartsOfVectorValuedModularForms, ModularCovariantDifferentialEquations, ModularFormsPartII; nothing shared. The one other open pull request changing this folder merges cleanly with this head.

Source independence: changed passages only; 3 changed lines (Lean expressions, no prose) compared with 1 source (arXiv:0910.3976v1 §4), none shared; Knopp–Mason 2003 could not be read, so nothing was compared with it; arrangement not compared (no layer added, removed or reordered).

Research link: §1.5 and §3.3 specialise Knopp–Mason (2003); Knopp–Mason (2009, arXiv:0910.3976v1, introduction and Theorem 4.1) extend those bounds to logarithmic forms and report applications to rational vertex operator algebras. Rests on the README's references and that text.

## Not verifiable

- Knopp–Mason, Acta Arith. 110.2 (2003): the coefficient theorem (p.118), its proof (pp.121–123), Lemma 4.1 (p.123), Lemma 4.2 (pp.123–124). Not readable from the publisher's host in the earlier rounds and no arXiv version exists; the change of this round does not touch these locators.

## Source issues

- **Misprint** in Knopp–Mason, *Logarithmic vector-valued modular forms* (arXiv:0910.3976v1) at References, entry [KM1], p.21: the source says the 2003 Acta Arithmetica paper occupies pages 117-122; it should be 117–124, as the DOI's record gives; affects nothing.

## For the human reviewers

- Not tested: Knopp–Mason 2003 (DOI 10.4064/aa110-2-2), the only source §§1.5 and 3.3 cite, could not be read; their wording and its four locators were not compared with it.
