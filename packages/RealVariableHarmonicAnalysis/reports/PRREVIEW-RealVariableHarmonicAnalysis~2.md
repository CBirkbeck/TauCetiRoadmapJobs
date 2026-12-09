# Review of RealVariableHarmonicAnalysis (pull request #4810 at 81111e9)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no false statement. The Whitney decomposition now has one stated owner (§3.1), and the tent-space pairing, the area-integral description of `H¹` and the accretive `T(b)` theorem are stated in `Suggested.lean`; I recomputed each new statement on its degenerate cases, and the file elaborates with `sorry` as its only warning. There are two small corrections and three format notes, none blocking. Left for a human: most cited papers could not be read, and the other roadmap that states a Whitney decomposition has not yet been changed to cite this one.

## C01 — Most results are still cited by paper and year only

A reader cannot find a statement in a long article from "(Coifman–Weiss (1977))". This head adds the locators for the small-boundary property (Christ (1990), Theorem 11) and for the finite atomic decompositions (Meda–Sjögren–Vallarino (2008), Theorem 3.1 (i), (ii) and Corollary 3.4); the other citations at claims are as before, for example "(Fefferman–Stein (1972))" in §4.2 and §4.3, "(McIntosh (1986))" in §11.1 and §11.2, "(McIntosh–Meyer (1985))" in §9.1, and §4.1 (John–Nirenberg on `X`), §5.3 (the equivalences) and §9.4 cite nothing. The description still says the numbers were not checked against the sources. Add the theorem or section number at each claim as the sources are read.

## C02 — The module docstring says only Layers 11–13 are headline theorems left to the README, but two more are, and one of them is statable

The summary of the README lists among the headline theorems "the duality and atomic decomposition of the tent spaces" and the operators on `ℝⁿ` with kernels `Ω(θ)F((h(x) − h(y))/|x − y|)|x − y|^{−n}` (§9.4). After this change the docstring (lines 58–64 and 67–71 of `Suggested.lean`) lists `T^∞₂` as the dual of `T¹₂`, the atoms of `T¹₂` and the kernels of §9.4 under "Stated in the README only", and then says "Of the headline theorems, these are in the README only … : Layers 11–13 apart from von Neumann's inequality". The description repeats that sentence. A reader concludes that every other headline theorem is in the file.

§9.4 is statable in the form §9.2 and §9.3 already use, as a uniform bound for the truncations; this elaborates against the module under the default options (`sorry` the only warning):

```lean
theorem exists_rotation_truncation_le (n : ℕ) (L : ℝ≥0) (U : Set ℂ) (hU : IsOpen U)
    (hLU : ∀ q : ℝ, |q| ≤ L → (q : ℂ) ∈ U) (F : ℂ → ℂ) (hF : DifferentiableOn ℂ F U) :
    ∃ C : ℝ≥0, ∀ (h : EuclideanSpace ℝ (Fin n) → ℝ) (Ω : EuclideanSpace ℝ (Fin n) → ℂ),
      LipschitzWith L h → Measurable Ω → (∀ θ, ‖Ω θ‖ ≤ 1) →
      ((∀ θ, Ω (-θ) = -Ω θ) ∧ (∀ q : ℝ, F (-q) = F q) ∨
        (∀ θ, Ω (-θ) = Ω θ) ∧ (∀ q : ℝ, F (-q) = -F q)) →
      ∀ η : ℝ, 0 < η → ∀ f : EuclideanSpace ℝ (Fin n) → ℂ, MemLp f 2 →
        eLpNorm (fun x => ∫ y in {y | η < dist x y},
            Ω (‖x - y‖⁻¹ • (x - y)) * F (((h x - h y) / ‖x - y‖ : ℝ)) *
              (((‖x - y‖ ^ n)⁻¹ : ℝ) : ℂ) * f y) 2 volume ≤ C * eLpNorm f 2 volume := by
  sorry
```

The smallest change: add this statement (or the author's own form of it), and in the sentence on headline theorems name the duality `(T¹₂)* = T^∞₂` and the atomic decomposition of `T¹₂` with the reason they are left to the README (the pairing inequality is stated; the representation of functionals and the convergence of the atomic series need the spaces as normed spaces).

## N01 — `Suggested.lean` still imports another roadmap's module for one comparison

`exists_czOperator_of_calderonZygmundOperator` is stated against a structure that lives only in PDE's target file. The comparison could be stated against the hypotheses of Tau Ceti's Euclidean theorem (`ContinuousLinearMap.exists_eLpNorm_le_of_norm_sub_le_mul_rpow`, `TauCeti/MeasureTheory/Integral/CalderonZygmund/InnerProductSpace.lean`), or kept in the README alone.

## N02 — `IsAtom` and `poissonKernel` are also root names of Mathlib, and the docstring of `poissonKernel` does not name the library kernel

A file that opens this roadmap's namespace gets an ambiguity for both names. The Conventions now identify `P_t` with `TauCeti.halfSpacePoissonKernel`; one line in the docstring of `poissonKernel` saying the same would let a reader of the Lean file see it.

## N03 — Two section comments of `Suggested.lean` no longer name what their sections state

`## Layer 7: Carleson measures` now holds the tent-space statements and `## Layer 9: the Cauchy integral and Calderón's commutators` the `T(b)` theorem; the README's layer titles are "Carleson measures and tent spaces" and "`T(b)`, the Cauchy integral and Calderón's commutators".

## Questions for the author

- `eLpNorm_one_le_atomicNorm`, `atomicNorm_anti`, `atomicNorm_le_of_ball`, `integral_eq_zero_of_atomicNorm_lt_top` and `enorm_integral_mul_le_bmoSeminorm` carry none of the standing hypotheses (doubling, local finiteness, positivity on open sets). Is that deliberate? The first four hold for every measure (checked on balls of measure `0` and `∞`). For the last, on a space that is not second countable `LocallyIntegrable b μ` does not give almost-everywhere measurability of `b` on a ball, and I could not decide the statement there.

## Previous findings

- R01 — repaired: the scope section now reads "§3.1 owns it: its closed cubes have `2 diam Q_j ≤ dist(Q_j, ℝⁿ ∖ O) ≤ 6 diam Q_j` and `ε₀ = 1/8`, and §6.1 there can cite it", and identifies `ϑ` with Stein's `ψ`.
- R02 — repaired: `exists_tent_pairing_le`, `exists_atomicNorm_le_areaFunctional` and `exists_Tb` are stated, with `areaFunctional`, `carlesonFunctional`, `dilateConv` and `PairingBMO`; the docstring's sentence on headline theorems is now incomplete (C02).
- C01 (locators) — partly repaired: three locators added; written again as C01.
- C02 (module name in the description) — repaired: "imports `TauCetiRoadmap.PDE.Suggested` for the structure `CalderonZygmundOperator`".
- C03 (`T^α` and the calculus) — repaired: "For injective `T` and `λ > 0`, `(z^α(λ + z)^{−1})(T) = T^α(λ + T)^{−1}`", with `s = min(α, 1 − α)`; it covers the use in §11.3.
- C04 (tempered case) — repaired: §8.3 and §9.1 say that the Lean statement is the tempered case.
- C05 (Poisson kernel of Tau Ceti) — repaired: cited in the Conventions, §3.2 and the supplier contracts.
- N01 (import), N03 (root names) — not changed; written again as N01 and N02. N02 (pull-request link, run-together bullets) — repaired.
- The question on §5.3, item 2 ⇒ item 1 on `X`, is answered by the new paragraph of §5.3, which I checked (table below).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `areaFunctional`, `carlesonFunctional` (§7.3) | `n = 0`; `r ≤ 0`; `G = 0` | point: `A(F) = (∫_0^∞\|F\|²dt/t)^{1/2}`, `C(G)` the same; empty ball contributes nothing; `C(G)(x) = 0` forces `G = 0` a.e. | the README's objects | none |
| `exists_tent_pairing_le` | `n = 0`; `0·∞` in `ℝ≥0∞`; unbounded `F, G` | Cauchy–Schwarz, `C = 1`; `A(F) = 0` on a positive set with `F ≠ 0` gives right side `∞`; truncation and monotone convergence | true | none |
| `dilateConv`, `exists_atomicNorm_le_areaFunctional` | `n = 0`; `n = 1`; `f ∉ H¹` | `∫ψ = 0` forces `ψ = 0`, vacuous; radial = even; `∫_0^∞ 𝓕ψ(tξ)² dt/t` constant in `ξ ≠ 0`, positive, finite; both sides `∞` | true; agrees with §7.3 | none |
| `PairingBMO` | `b₁ = b₂ = 1`; two cutoffs `η, η′` | reduces to `PairingOneBMO` term by term; the difference of the two values is `∫K(x₀, y)b₁(η − η′)·∫b₂g = 0` | well defined | none |
| `exists_Tb` | `b_i = 1`; `n = 0`; flip | `exists_T1` with factor `3^k`; `S = c/(b₁b₂)`, `\|S\| ≤ C_W δ₁⁻¹δ₂⁻¹`, `k = 2`; flipped kernel `b₁(x)K(y, x)b₂(y)`, arguments `b₂ b₁` | true as §9.1 states it | none |
| §5.3, item 2 on cubes | `E ⊆ Q` | `μ(E ∩ B_Q) ≤ αC⁻¹μ(Q) ≤ αμ(B_Q)`; `w(Q ∖ E) ≥ (1 − β)C_w⁻¹w(Q)`; `β′ = 1 − (1 − β)/C_w ∈ [β, 1)` | true | none |
| §11.1, `(z^α(λ + z)^{−1})(T)` | `z → 0`, `z → ∞`; §11.3's use | `\|z\|^α/λ` and `\|z\|^{α−1}`, so `s = min(α, 1 − α)`; `ψ(t²T)T^{1/2} = t⁻¹T(t⁻² + T)⁻¹ = tT(1 + t²T)⁻¹` | true | none |
| Scope bullet on Whitney cubes and `ϑ` | constants; `√2ω` | `2√nℓ = 2 diam`, `6√nℓ = 6 diam`, `9/8 = 1 + 1/8`; `√2e^{−iπ/4} = 1 − i`, `Im e^{−(1−i)v} = e^{−v} sin v` | true; the other README read at its head | none |
| Poisson kernel citations (Conventions, §3.2) | declarations opened | data real, bounded, a.e. strongly measurable; limit at points of continuity; `log(2 + \|y\|)` is outside the lemmas, as the text says | true | N02 |
| §9.4 (C02) | `n = 0`; `L = 0` | empty domain, integral `0`; odd homogeneous kernel `Ω(θ)F(0)\|x − y\|^{−n}` or `0` | statable; elaborates | C02 |

Statements the change does not touch stand as in the previous review, of `3452098`.

- Source locators checked against the text: none new (the two added for Meda–Sjögren–Vallarino were read in the previous round; Christ (1990) could not be read).
- Library declarations opened at the pin: 6 of Tau Ceti (`halfSpacePoissonKernel` in `TauCeti/Analysis/PDE/GreenFunction/HalfSpace.lean`; `integral_halfSpacePoissonKernel`, `halfSpacePoissonIntegral`, `halfSpacePoissonIntegral_nonneg`, `tendsto_halfSpacePoissonIntegral`, `harmonicOnNhd_halfSpacePoissonIntegral` in `TauCeti/Analysis/PDE/PoissonIntegral/HalfSpace.lean`), all present with the hypotheses the README gives.
- Cross-roadmap citations resolved: FunctionSpacesOnDomainsAndBoundaries §6.1 and §6.2 at its open head (constants and Stein's `ψ` as quoted); GeometricWaveEquations §11.1 exists at its open head.
- Duplication by object for the new definitions (area and Carleson functionals, tent pairing, accretive `T(b)`): nothing in the pinned Mathlib or Tau Ceti, nor in another roadmap.
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`. No file changed outside the folder.
- Elaboration of `Suggested.lean`: exit 0, 53 `sorry` warnings, nothing else; 53 theorems, 30 definitions and one structure, as the description says. `#check @name` for the seven new declarations: each carries its own binders (`{n : ℕ}` only from the section) and agrees with the README.
- One-tactic probe (`rfl`, `simp`, `simp` with the new definitions unfolded) on the three new theorems and the nine after them: none closes.
- Automatic checks: one about form (the import of PDE's module, N01); no other failed.

Overlap check: read PDE, DispersiveHarmonicAnalysis, DiracScatteringAndNonlinearFourierTransform (main) and FunctionSpacesOnDomainsAndBoundaries (open); the Whitney decomposition is shared with FunctionSpacesOnDomainsAndBoundaries and this README now names §3.1 as its owner; the Euclidean maximal function, Calderón–Zygmund class, `BMO(ℝⁿ)` and Sobolev–Poincaré inequality are PDE's and are cited; bilinear operators are DispersiveHarmonicAnalysis's; nothing shared with DiracScatteringAndNonlinearFourierTransform.

Source independence: changed passages only; 3 passages compared with 2 texts (the two Meda–Sjögren–Vallarino locators, and the formula for `ϑ` against the statement of Stein's function in FunctionSpacesOnDomainsAndBoundaries §6.2), none shared; no layer added, removed or reordered, so the arrangement was not compared again; largest share Fefferman–Stein (1972), whose text could not be read.

Research link: Layers 12–13 are the proof of Kato's conjecture by Auscher–Hofmann–Lacey–McIntosh–Tchamitchian (2002); Layers 8–9 are David–Journé (1984), McIntosh–Meyer (1985) and Coifman–McIntosh–Meyer (1982); Layer 10 is Coifman–Lions–Meyer–Semmes (1993). Rests on the README's references.

## Not verifiable

- Christ (1990), Theorem 11, the locator now given for the small-boundary property: the text could not be read legally in the previous round and was not asked for again.
- McIntosh–Meyer (1985) and David–Journé–Semmes (1985), for the linear and polynomial dependence of the constant in `exists_Tb`: not readable; the Lean statement was compared with §9.1 and computed on the cases above.
- McIntosh (1986), for the new sentence of §11.1: not readable; checked by computation.
- The other items of the previous report stand.

## Source issues

- none

## For the human reviewers

- **Not tested.** Fefferman–Stein (1972) has the largest share of the locators (6 of 44); its text could not be read, so wording and arrangement were not compared with it. Only 2 of 32 cited works were readable.
- **Licence.** The scope section names the Carleson project (van Doorn–Thiele) as a prior formalization of doubling metric measure spaces and says Layer 1 is independent of it; the Lean declarations were not compared with that repository.
- **Scope.** The description states that the theorem and section numbers cited were not checked against the sources by the author.
- **Ownership.** This README now says §3.1 owns the Whitney decomposition; FunctionSpacesOnDomainsAndBoundaries (open pull request) still lists it in its own scope and states it in its §6.1 with other constants, without citing this roadmap.
