# Review of QuantumHarmonicOscillator (pull request #3033 at bcfd53e)

**Verdict:** accepted

**Summary.** Accepted: the new section 4.0 (polynomial growth of the Schwartz seminorms of the Hermite functions, and convergence of Hermite expansions in Schwartz space) is correct as stated, its three Lean statements say what the README says, and the rewritten step (ii) of 4.2 rests on it correctly. There is one small correction (the route for the third statement of 4.0 appeals to completeness of Schwartz space, which the pinned libraries do not have and the *Needs:* line does not list) and one format note, neither blocking. Three facts are left for the human reviewers, one of them new: the first two targets of 4.0 are already proved in Tau Ceti after the pin.

## C01 — Step (e) of 4.0 uses the completeness of Schwartz space, which is not at the pins and is not among the listed inputs

An implementer following the route for the third statement of 4.0 reaches "Schwartz space is complete and its topology is given by the countable family `p_{k,m}`, so the series is unconditionally convergent there" (route of 4.0, step (e), lines 477–478) and finds nothing to cite: at the pinned Mathlib and Tau Ceti, `CompleteSpace (SchwartzMap ℝ ℝ)` is not synthesised (Mathlib's `Analysis/Distribution/SchwartzSpace/Basic.lean` gives `instIsUniformAddGroup` at line 525 and `instFirstCountableTopology` at line 531, and no completeness instance), and no roadmap on main or open states it as a target. The *Needs:* line of 4.0 does not mention it.

The statement itself is unaffected, and the README already has the argument that avoids completeness: step (iii) of 4.2 defines the sum pointwise, gets smoothness and the termwise derivatives from uniform convergence of every derivative series, and shows that the partial sums converge in every seminorm. The smallest change is to say in step (e) that the limit `g` is built as in step (iii) of 4.2 (or to move that construction to 4.0 and cite it from 4.2); alternatively, name completeness of `𝓢(ℝ, ℝ)` in the *Needs:* line as an input to be proved here.

## N01 — Three sentences describe the state of Tau Ceti after the pin and will be out of date as soon as the pin moves

The parenthesis after the three statements of 4.0 ("After the pins of this roadmap, Tau Ceti proved the first two … once the pin includes them, the first two are discharged by citation and only the third remains", lines 454–458) and the clause of the scope section "4.0 says which of them Tau Ceti has proved since the pins" (line 640) narrate a moment in time, and the name `TauCeti.hermiteFunction_sq_le` and the directory `…/Hermite/Function/Schwartz/` given there do not exist at the pin (there the module is the single file `Schwartz.lean`), so a reader who searches the pinned library finds neither. The claim is true of Tau Ceti's main branch (see the human reviewers' section). The text would be timeless as "(All three proved here.)", with the remark kept in the pull request's description, where it already is.

## Previous findings

- R01 — repaired: unchanged since the previous review: "`y ⊗ hₙ ↦ bⁿ y/√(n!)` is an isometric isomorphism of `ker a ⊗ F` onto `V`" (Layer 1, Examples, line 160); the diff does not touch Layer 1.
- C01 — repaired: unchanged: "Teschl, §8.3, p. 213" (1.1, line 90) and "§8.3, pp. 212–214 (the ladder argument on p. 213); §8.4, Theorem 8.6, pp. 214–215" (References, line 763).
- N01 — repaired: the phrases "checked symbolically", "checked exactly" and "could not be read here" do not occur in the README at this head. (A new sentence of the same kind is N01 above.)

The previous report, of `09527e1`, raised no finding, small correction or format note of its own.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.0 step (a): `hₙ(x)² ≤ 2(n + 1)` | general `n`; `n = 0` | `hₙ² ≤ ‖hₙ‖₂² + ‖hₙ′‖₂² ≤ 1 + (2n + 1) = 2n + 2`; `n = 0`: `π^(−1/2) ≈ 0.564 < 2` | holds | none |
| 4.0 step (b): composing with `x` or `d/dx` raises the degree by one | degree `N`, constant `C`; `n = 0` | `(1 + n)(C nᴺ + C(2 + n)ᴺ) ≤ C(1 + 2ᴺ)(1 + n)ᴺ⁺¹`; `√(n/2), √((n+1)/2) ≤ 1 + n`; at `n = 0` only the `h₁` term | holds | none |
| Ladder identities quoted in (b) | against `TauCeti.mul_hermiteFunction`, `TauCeti.deriv_hermiteFunction` (`Ladder.lean` 108, 184) | `x hₙ = √((n+1)/2) hₙ₊₁ + √(n/2) hₙ₋₁`; `hₙ′ = √(n/2) hₙ₋₁ − √((n+1)/2) hₙ₊₁`: same signs and constants | agrees | none |
| `exists_seminorm_hermiteSchwartzMap_le` (first statement, Lean and README) | `k = m = 0`; `(k, m) = (1, 0)`, `n = 0` | degree `1 + k + m`; `(0,0)`: `√2 (1 + n)`; `p_{1,0}(h₀) = π^(−1/4) e^(−1/2) ≈ 0.456` at `x = ±1`; Lean: `C * (1 + ↑n) ^ N`, `0 ≤ C`, same quantifier order | holds; Lean = README | none |
| `exists_hermiteSchwartzMap_le_of_continuous` | `p = p_{k,m}`; `p = 0` | `p ≤ C₀ · sup` over a finite set (`Seminorm.bound_of_continuous`, `WithSeminorms.lean` 993), sup ≤ sum, exponent the maximum; `p = 0`: `C = 0` | holds; Lean = README | none |
| `hasSum_hermiteSchwartzMap_expansion` | `f = h₃`; `f = 0`; general `f` | `cₙ = δ_{n3}`, sum `h₃`; zero series; `|cₙ| ≤ ‖(N+1)ʲf‖₂ (n+1)^(−j)` against growth `(1+n)^(1+k+m)`: take `j = k + m + 3` | holds; Lean = README (`HasSum` over `ℕ` is unconditional) | C01 (route input only) |
| 4.0 step (e): `‖u‖₂ ≤ (π/2)^(1/2) sup |(1 + x²)u|` | — | `∫ (1 + x²)^(−2) dx = π/2` | holds | none |
| 4.0 second Check: no bound uniform in `n` | general `n` | `‖x hₙ‖₂² = n/2 + (n+1)/2 = n + ½`; `sup |(1+x²) x hₙ| ≤ p_{1,0} + p_{3,0}`, so the sum is `≥ (2/π)^(1/2)(n + ½)^(1/2)` | holds | none |
| 4.0 third Check: Cramér's bound | DLMF 18.14.9 read on the page | DLMF: `(2ⁿ n!)^(−1/2) e^(−x²/2) |Hₙ(x)| ≤ 1`; times `π^(−1/4)` gives `|hₙ| ≤ π^(−1/4) ≈ 0.751 < √2` | agrees | none |
| 4.2 route, complex `hₙ` and step (ii) | `SchwartzMap.postcompCLM Complex.ofRealCLM` | `ofReal` is an isometry, so `‖(ofReal ∘ f)⁽ᵐ⁾(x)‖ = |f⁽ᵐ⁾(x)|` (`LinearIsometry.norm_iteratedFDeriv_comp_left`); class in `L2` is `hermiteFunctionLp ℂ n` (cast by `algebraMap ℝ ℂ`, `Lp.lean` 48) | holds | none |
| 4.2 remark on `TauCeti.twoPiHermiteSchwartzMap` | definition at `Fourier/HilbertBasis.lean` 276 | it is `(2π)^(1/4)` times the dilate by `√(2π)` of the same complexification: a different scaling | agrees | none |

The rows for the untouched statements (1.1, 1.2, 2.1, 3.1, 3.2, 4.1, the statement of 4.2 and the conventions) stand as in the previous review, of `09527e1`.

- Changed passages reviewed: the new section 4.0, the route and *Needs:* line of 4.2, the Layer 4 introduction and Dependencies, the scope paragraph, the Mathlib supplier bullet; three new theorems and one new import in `Suggested.lean`.
- Source locators checked against the text: 1 (DLMF 18.14.9, the one source the changed text relies on); 4.0 is proved here and cites no other source.
- Library declarations opened at the pin: `Seminorm.bound_of_continuous`, `schwartz_withSeminorms`, `SchwartzMap.seminorm`, `SchwartzMap.postcompCLM`, `Complex.ofRealCLM`, `TauCeti.hermiteSchwartzMap`, `TauCeti.twoPiHermiteSchwartzMap`, `TauCeti.hermiteFunctionLp`, `TauCeti.hasSum_hermiteFunctionLp_expansion`, `TauCeti.mul_hermiteFunction`, `TauCeti.deriv_hermiteFunction`, `TauCeti.hermiteFunction_oscillator` (12, all present); `CompleteSpace (SchwartzMap ℝ ℝ)` is not synthesised; the two Tau Ceti names of the 4.0 parenthesis are absent at the pin, as the README says.
- Duplication by object: no Hermite seminorm bound or Schwartz-topology Hermite expansion in the pinned Mathlib or Tau Ceti; ThetaKernelsForUnitaryDualPairs §3.45 uses the expansion inside a route and does not state it; FractionalFourierTransform cites 4.0 as a consumer.
- One-tactic probe of the three new theorems (`simp`, `aesop`, `exact?`): none closes. Elaborated types compared with the README statements: equal; no section variable is involved.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (10 theorems). Automatic checks: all passed.
- Dependency check: `depcheck: 45 roadmaps, 388 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- The pull request's title and description agree with this head: the description states 4.0, the new import, 10 theorems and 11 definitions, and that Tau Ceti has the first two statements after the pin.

Overlap check: read FractionalFourierTransform (scope and supplier contract), ThetaKernelsForUnitaryDualPairs §3.45, and OrnsteinUhlenbeckSemigroup, QuantumFoundations, UnboundedOperators as in the previous review; the new object (Hermite functions in Schwartz space: seminorm growth and expansion) is owned here, FractionalFourierTransform cites it from 4.0; the other owners stand as before; nothing else shared.

Source independence: changed passages only; 4 passages compared with 1 source (DLMF 18.14), none shared: the route and Checks of 4.0 are the roadmap's own and have no source counterpart; largest share Dixmier, 5 of 12 locators; no layer added, removed or reordered (4.0 is a new subsection of Layer 4), so the arrangement was not compared again.

Research link: Layer 2 is the uniqueness theorem of Dixmier (1958), sharpening Rellich (1946), for the canonical commutation relation; Layers 3–4 are Mehler's formula (DLMF 18.18.28) for the oscillator semigroup and group, tied to the Ornstein–Uhlenbeck semigroup and, in 4.2, to the metaplectic action of rotations. Rests on the README and on Dixmier's text.

## Not verifiable

- Teschl, 2nd ed., and Rellich (1946): not opened this round; the change does not touch the passages that cite them.
- The physlib development named in the scope section was not compared with `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Duplication after the pin: Tau Ceti's main branch proves the first two statements of 4.0 under the same names (`TauCeti/Analysis/SpecialFunctions/Hermite/Function/Schwartz/Seminorm.lean`, lines 222 and 238); the pin (`2fd255d`) does not. There `Schwartz.lean` is a directory, so the new import changes with the pin.
- Licence: the README (scope section, "Related formal work") names the physlib library's oscillator development and says nothing is taken from it; the declarations of `Suggested.lean` were not compared with that repository.
- Scope: five of the seven original targets (1.1, 1.2, 3.1, 4.1, 4.2) and the new 4.0 are marked "Proved here" and carry no refereed locator for the statement itself; the cited sources are Dixmier (Compositio Math., 1958), Teschl (AMS, 2014) and DLMF.
