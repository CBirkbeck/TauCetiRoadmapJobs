# Review of RieszPotentialTheory (pull request #5420 at 90c5486)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the domination principle, which the Summary names among the headline theorems, is statable at the pins but is not stated in `Suggested.lean`, and the definition of α-superharmonic functions declared there is used by no statement. Every formula, constant and Check that could be recomputed was recomputed and agrees; no false statement was found. There are five small corrections and two format notes, none blocking. Landkof's book, which carries 83 of the 87 locators, could not be read, so its locators are unverified against the text and that is left to the human reviewers.

## R01 (P2) — The domination principle is a headline, is statable at the pins, and is absent from `Suggested.lean`; `IsAlphaSuperharmonic` is declared there and used by no statement

The Summary lists "the first and second **maximum principles**, the principle of domination and **α-superharmonic functions**" as headline theorems, and the Downstream consumers paragraph names §4.2's domination principle as consumed. `Suggested.lean` declares `IsAlphaSuperharmonic` (lines 303–308) and then states only the second maximum principle, whose statement does not mention it; the module docstring lists "the minorant and domination principles (§4.2)" among the targets not stated, without saying that a carrier is missing. So the acceptance test does not test the definition it introduces: a wrong `IsAlphaSuperharmonic` (the convolution inequality reversed, say) would pass unnoticed.

Nothing is missing to state it. Appended to a copy of the file, this elaborates with `sorry` as its only warning:

```lean
theorem IsAlphaSuperharmonic.rieszPotential_le {α : ℝ} (hn : 2 ≤ n) (hα : 0 < α) (hα2 : α < 2)
    {μ : Measure 𝔼} [IsLocallyFiniteMeasure μ] {f : 𝔼 → ℝ≥0∞} (hf : IsAlphaSuperharmonic α f)
    (hfin : ∀ᵐ y ∂μ, rieszPot α μ y < ∞) (h : ∀ᵐ y ∂μ, rieszPot α μ y ≤ f y) (x : 𝔼) :
    rieszPot α μ x ≤ f x := by
  sorry
```

The smallest change is to add this statement (§4.2, [L, Theorem 1.29]) and drop the domination principle from the docstring's list. The companion statement that `rieszPot α μ` is α-superharmonic for α-tempered `μ ≠ 0` elaborates in the same way and would tie the definition to the sweeping measure; it is offered, not required.

## C01 — The Summary says the roadmap is built "following Landkof's *Foundations of Modern Potential Theory*"

A roadmap's organisation is its own and it does not say that it follows a source (README, Summary, line 4). The layers in fact do not follow the book's order: by the README's own locators the Kelvin transform (pp. 260–262) is in Layer 1, and Theorems 1.4 and 1.10 (pp. 66, 71) are in Layer 4 after the capacity theory (pp. 131–163). Saying what is true would do: "the results are cited from Landkof's *Foundations of Modern Potential Theory*".

## C02 — Two pointers into Tau Ceti do not describe the pinned library

`TauCeti.energy`, `TauCeti.capacity` and the five lemmas `capacity_ne_zero_iff`, `capacity_eq_zero_iff`, `capacity_mono`, `energy_cond_le`, `capacity_eq_iSup_isCompact` are listed under "From Tau Ceti" with the file `TauCeti/MeasureTheory/Measure/RieszCapacity.lean` (lines 658–661), and the Conventions and the Needs lines of §§3.1–3.2 cite them as present. That file is not in the pinned Tau Ceti (it is on Tau Ceti's main branch, where the two definitions agree word for word with the copies in `Suggested.lean`). The module docstring of `Suggested.lean` says so; the README does not, and a reader who opens the pin finds nothing. One clause in "From Tau Ceti" would repair it: that the file is newer than the pin, and that the facts are those of ProjectionsSlicesAndKakeya §1.1, which states each of them.

In the same list and in the Conventions (line 52), `TauCeti/MeasureTheory/Measure/Vague.lean` is described as giving "lower bounds on compact sets" of vague limits. The file proves the opposite inequality for the approximating masses, `limsup μᵢ(K) ≤ μ(K)` for compact `K`, and that a mass bound on an open neighbourhood of `K` passes to `μ(K)`. "Bounds for the masses of compact sets under vague convergence" is accurate.

## C03 — `rieszMutualEnergy_self` holds by unfolding the definitions

With its `sorry` replaced by `simp [rieszMutualEnergy, energy, edist_eq_enorm_sub]` the statement closes, so as a target it asks an implementer for nothing. It records that the local `rieszMutualEnergy α μ μ` is the copied `energy (n − α) μ`; marking it in its docstring as a sanity check of the two definitions (or proving it in one line, since the proof is that short) would say what it is.

## C04 — In the route of capacitability (§3.2), the passage from bounded to unbounded sets needs Lemma 2.10, not countable subadditivity

The route ends "exhaust `E` by balls and use countable subadditivity" (line 432). Subadditivity gives `C*_α(A) ≤ ∑ C*_α(A ∩ shell)`, and the sum of the capacities of the pieces is not bounded by `C_α(A)` (capacity is strictly subadditive on two distant balls). What gives `C*_α(A) ≤ C_α(A)` is the continuity along increasing sequences that the same section states: `C*_α(A) = sup_R C*_α(A ∩ B̄(0, R)) = sup_R C_α(A ∩ B̄(0, R)) ≤ C_α(A)`. Replace "countable subadditivity" by "§3.2's increasing-sequence item ([L, Lemma 2.10])".

## C05 — Serfaty's Lemma 2.1 covers only `α ≤ 2`

The route of §2.1 ends "Serfaty proves the same positivity by Gaussian mollification ([S, Lemma 2.1])" (lines 267–268). That lemma is stated for `d − 2 ≤ s < d`, that is `0 < α ≤ 2`, and for probability measures `μ±` (Serfaty2024 lines 1057–1062), while §2.1 is for every `0 < α < n`. Add "for `α ≤ 2`".

## N01 — Proposed names in code font that are declared nowhere

Seven names of this roadmap's own stand in code font without a declaration or a mention in `Suggested.lean`: `rieszEnergyDiff_eq_integral_fourier`, `rieszEnergyDiff_eq_integral_sq` (§2.1), `capacity_iUnion_le`, `capacity_continuousWithinAt` (§3.1), `rieszOuterCapacity_setOf_le` (§3.2), `IsAlphaSuperharmonic.le_of_le_on`, `IsAlphaSuperharmonic.rieszPotential_le` (§4.2). A reader cannot tell them from declared ones. Name them in the docstring's list of targets not stated, or write them in prose (R01 declares the last).

## N02 — "Lemmas 1.3 and 1.17" in the route of §2.2

Line 313: by the items above it, 1.17 is a theorem ("Lemma 1.3 and Theorem 1.17").

## Questions for the author

- The Conventions say Layers 1–3 hold for `n = 1` "although Landkof assumes `p ≥ 2` (no proof below uses it)", and most routes are "Landkof's". For which of his proofs was `p = 1` checked, in particular the construction of Theorem 1.17 (pp. 84–88) and Lemma 2.10? The statements I could recompute at `n = 1` hold (the ball integral and the capacity of `[−R, R]` at `α = 1/2`); the book could not be read.
- §3.2 states `C*_α({U^ν ≥ m}) ≤ ‖ν‖²_α/m²` for signed `ν ∈ ℰ_α` with the outer capacity. The equilibrium-measure argument gives the bound for compact subsets of the set, hence for the inner capacity; for the outer capacity of the level set of a signed potential something more is needed (the set is not open). Is Lemma 2.7 stated for signed `ν` and outer capacity, and without the quasi-continuity that the Scope leaves out? The book could not be read.
- §1.1 cites "[L, Lemma 1.0], p. 63" for monotone limits of potentials. Is that the book's number?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: `A(n, α)`, `c_{n,α}` | general; `n=3, α=1`; `n=3, α=2`; `α=2` general | `π^{−(n−α)/2}Γ((n−α)/2)/(π^{−α/2}Γ(α/2)) = A`; `A(3,1)=1/π`, `A(3,2)=π`; `A(n,2)=4π²/((n−2)σ_{n−1})`; `A/(2π)^α = Γ((n−α)/2)/(2^α π^{n/2}Γ(α/2))` | agree | none |
| 1.1 semicontinuity, descent, bound off the support | `δ₀`; atomic `∑2^{−k}δ_{x_k}`; trivial filter; `μ = 0`; non-tempered `μ` | `U^{δ₀}=|x|^{α−n}`; `U(0)=∑2^{−k/2}<∞`, `U(x_k)=∞`; `liminf` over `⊥` is `⊤`; `|y−y₀| ≤ 2|y−x|` gives factor `2^{n−α}` | true as stated in Lean (any filter, any measure) | none |
| 1.1 Check, sphere potential | `n=3, α=3/2`; `n=5, α=3`; `α=2`; `n=3` general | direct `n=3`: `2^{α−2}/(α−1)` = formula; `√2`; `3/4`; `1` | agree | none |
| 1.2 Fourier transform of the kernel | parity of `φ`; subordination | `∫ k_α 𝓕g = ∫ |ξ|^{−α} g`, `g = 𝓕φ` gives the stated side; `t`-integral `= A⁻¹|ξ|^{−α}` | agree | none |
| 1.2 composition | `n=3, α=β=1` | `A(3,2)/A(3,1)² = π³`; integral `π³/|x|` | agree | none |
| 1.2 potentials of smooth functions | `α = 2` | `ψ̂ = A|ξ|^α f̂`; density `−Δf/((n−2)σ_{n−1})` | agree | none |
| 1.3 uniqueness | both non-tempered; shell and `δ₀` | both potentials `≡ ∞` with `μ₁ ≠ μ₂`: temperedness needed; shell equals `δ₀` only outside | hypotheses needed, present | none |
| 1.4 Kelvin transform | `ν = δ_y`; general | `|x*−y*|^{α−n}|y−x₀|^{α−n} = |x−x₀|^{n−α}|x−y|^{α−n}`; `ν*(E)=U^ν(x₀)`; weights cancel in `(ν*)*`; `I(ν*)=I(ν)` | agree; Lean identity holds in `[0,∞]` without temperedness (hypothesis unused, harmless) | none |
| 2.1 energy principle | `δ_a−δ_b`; uniform on `[0,1]`, `n=1`; `μ₁=μ₂` | `−2|a−b|^{α−n}<0` with infinite energies; `2/(α(1+α))` = `2/((1−s)(2−s))`; `I−2I+I=0` | agree; finite energy needed, present | none |
| 2.1 square form | constant | `∫|x−z|^{α/2−n}|z−y|^{α/2−n}dz = (A(α)/A(α/2)²)|x−y|^{α−n}` | agree | none |
| 2.2 Cartan | translates `μ_k` on `B(ke₁,1)`; mass bound | `‖μ_k−μ_l‖² → 2I ≠ 0`; `μ(K) ≤ c⁻¹‖μ‖‖ν‖` | agree | none |
| 3.1 equilibrium measure | point `K`; `λ=γ/C` | point: capacity `0`, excluded; `diam K>0`: capacity `≤ diam^{n−α}<∞`; `I(λ)=1/C=W` so `γ` unique | agree | none |
| 3.1 Frostman and variational forms, `α>2` | `n=5, α=3` ball | sphere measure: `U=3/4` on sphere, `≥` inside; `μ(K) ≤ C^{1/2}μ(K)^{1/2}` without maximum principle | agree | none |
| 3.1 balls, `α<2` | `n=1, α=1/2`; `y=0` general; `n=3, α=1`; `α→2` | `B(1/4,3/4)=π/sin(π/4)=4.4429`; `(σ/2)B(α/2,1−α/2)=κ`; `W=κ/mass` gives `Γ(n/2)R^{n−α}/(Γ(α/2)Γ(1+(n−α)/2))`; `R²/2`; `R^{n−2}`; `n=1`: `0.5394 = 1/1.854` | agree | none |
| 3.2 capacitability and null sets | `ℚⁿ`; unbounded `A`; `n=3, α=2` ball | `C*(ℚⁿ)=0`; `C*(A)=sup_R C*(A∩B̄_R)` needs Lemma 2.10; `c_{3,2}⁻¹ r = 4πr` | statement sound; route sentence corrected | C04 |
| 3.2 q.e. finiteness | positive `μ`, compact `K ⊆ {U^μ ≥ m}` | `C(K) ≤ m⁻¹‖μ‖C(K)^{1/2}`, so `C(K) ≤ ‖μ‖²/m²` | agree for positive measures | question on signed case |
| 4.1 harmonicity type, first maximum principle | `α<2`, `α>2`; `n=5, α=3`; `n=3, α=3/2`; non-tempered `μ` | `Δ|x|^{α−n}=(α−n)(α−2)|x|^{α−n−2}`: `>0`, `<0`; `1 > 3/4` fails; `1 ≤ √2` holds; `∞ ≤ M` forces `M=∞` | agree | none |
| 4.2 sweeping measure | mass; `n=3, α=1, r=1` | `σπ/(2 sin(πα/2)) · Γ(n/2)π^{−n/2−1} sin = 1`; `U(0) = (4π/2π²)(π/4) = 1/2` | agree | none |
| 4.2 Riesz integrals | `x₀=0` in (A.5); `|x₀|→∞` in (A.6) | (A.5) reduces to (A.3); (A.6) reduces to (A.1) | consistent | none |
| 4.2 domination, second maximum principle | `ν=0`; `ν` non-tempered; `μ=λ_ball, ν=Wδ₀` | `μ=0`; trivial; `W ≥ 1`, `W=2` at `n=3, α=1` | agree | R01 (state domination) |
| `rieszMutualEnergy_self` | one-tactic probe | closes by `simp` | padding | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | CapacityAndFinePotentialTheory §1.1 | yes | yes | superharmonic and subharmonic predicates; minimum principle with the condition at infinity for unbounded `Ω` |
| §4.2 | CapacityAndFinePotentialTheory §1.1 | yes | yes | minimum principle on `{|y|>r}` for (A.2) |
| §4.2 route, Scope | CapacityAndFinePotentialTheory §5.1 | yes | yes | domination principle, Greenian `Ω`, `μ` of finite energy; comparison only |
| §§2.1, 2.2 Checks | CapacityAndFinePotentialTheory §3.1 | yes | yes | `greenEnergy`, pre-Hilbert space |
| §3.1 Check | CapacityAndFinePotentialTheory §3.2 | yes | yes | `cap(K) = (n−2)σ_{n−1} · capacity (n−2) K` |
| §3.2 Check | CapacityAndFinePotentialTheory §3.3 | yes | yes | `outerGreenCapacity` |
| Conventions, §§1.2, 3.2 Checks | CapacityAndFinePotentialTheory §8.2 | yes | yes | `c_{n,α}`; `Ṙ_{α,2}(K) = c_{n,2α}⁻¹ capacity (n−2α) K` |
| Conventions, §2.1 Check | ProjectionsSlicesAndKakeya §1.1 | yes | yes | definition of `capacity s`; energy `2/((1−s)(2−s))` of `[0,1]` |
| §1.3 Check | NewtonianPotentialAndKelvinTransform §4.1 | yes | yes | shell theorem |
| §1.4 Check | NewtonianPotentialAndKelvinTransform Layer 1 | yes | yes | Kelvin transform of functions |

- Downstream use: energy principle for CoulombAndRieszGases §1.1, 4 clauses: locally finite measures on `EuclideanSpace ℝ (Fin n)` → Mathlib; finite energy → `energy` (copy of the Tau Ceti definition); `I_α(μ₁−μ₂)` → `rieszEnergyDiff`; `≥ 0`, zero iff equal → `rieszEnergyDiff_nonneg`, `rieszEnergyDiff_eq_zero_iff` (§2.1).
- Downstream use: null sets of finite-energy measures for CoulombAndRieszGases §1.2, 3 clauses: Borel `A` → Mathlib; capacity zero → `capacity`; null for every locally finite measure of finite energy, countable unions → `capacity_eq_zero_iff_forall_measure`, `capacity_iUnion_eq_zero` (§3.2).
- Downstream use: domination for CoulombAndRieszGases §1.2 (non-existence, `d ≥ 2`, `d−2 < s < d`), 4 clauses: `μ` of finite energy → `energy`; `f = U^{c₀δ₀}` → `rieszPot`; inequality `μ`-a.e. → hypothesis; everywhere → `rieszPotential_le_of_ae_le_rieszPotential` (§4.2); the general `f` → §4.2 prose only (R01).
- Source locators checked against the text: 2 (Serfaty, Lemma 2.1 and Theorem 2.1). Landkof: 0 against the text; 6 corroborated by quotations in DOSW2022 (arXiv:2104.03733) lines 135, 552, 646, 734, 1131, 1430, 1468 (Theorem 1.15, Theorem 1.29 and p. 115, p. 139, p. 163, (1.6.11) p. 121, p. 400).
- Library declarations opened at the pins: 16 (Mathlib: `fourier_gaussian_innerProductSpace`, `integral_rpow_mul_exp_neg_mul_rpow`, `Real.Gamma_mul_Gamma_one_sub`, `exists_norm_eq_iInf_of_complete_convex`, `EuclideanGeometry.dist_inversion_inversion`, `MeasureTheory.integral_fun_norm_addHaar`, `MeasureTheory.lintegral_liminf_le`, `MeasureTheory.Measure.toSphere`, `MeasureTheory.Measure.support`, `MeasurableSet.measure_eq_iSup_isCompact`; Tau Ceti: `rieszPotential`, `exists_subseq_tendsto_integral_of_iSup_measure_ne_top`, `LocallyFiniteMeasure.tendsto_iff_forall_integral_tendsto`, `IsChoquetCapacity.of_compactSpace`, `IsChoquetCapacity.analyticSet_eq_biSup_isCompact`, `Measurable.exists_isClosed_measure_sdiff_lt_continuousOn`); 7 names absent from the pin (C02).
- Cross-roadmap citations resolved: 10 of 10.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 24 `sorry` warnings and nothing else. Elaborated types compared with the README statements for all 38 declarations; no binder lost, nothing changed.
- One-tactic probe on a copy: `rieszMutualEnergy_self` closes (C03); no other statement was a candidate. The pull request's folder is identical to the one in the open pull request that adds this roadmap alone, and the two merge cleanly.
- Duplication by object on main: Riesz kernel, Riesz potential, equilibrium measure, energy principle, capacitability, Frostman searched; the kernel's Fourier transform appears only as a route step in NonlinearSchrodingerEquations §3.2 and as a normalization in CapacityAndFinePotentialTheory §8.2, and lower semicontinuity of metric-space potentials as a route step in FractalGeometry §3.3.

Overlap check: read CapacityAndFinePotentialTheory (main and its open revisions), NewtonianPotentialAndKelvinTransform, ProjectionsSlicesAndKakeya, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials; the definition of `capacity s` → ProjectionsSlicesAndKakeya §1.1 (cited); energy, capacity and equilibrium measures on `ℝⁿ` at `α = 2`, and superharmonic functions → CapacityAndFinePotentialTheory (this roadmap's general-order statements specialize to them and the agreements are Checks; both Scope sections say so); the Kelvin transform of functions and the shell theorem → NewtonianPotentialAndKelvinTransform; the logarithmic kernel in the plane → nothing shared.

Source independence: 2 passages compared with 1 source (Serfaty2024), none shared; largest share Landkof, 83 of 87 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it. By the README's own page numbers the layers draw on pp. 44–74 and 260–262, then 78–90, then 131–163 and 399–401, then 66–71 and 112–129: not a run in the book's order, and the order of Layers 1–3 is forced by §2.1 needing §§1.2–1.3 and §3.1 needing §§2.1–2.2.

Research link: §§2.1, 3.1 and 4.2 (energy principle, equilibrium measure of the ball, domination principle) are the inputs that Dragnev–Orive–Saff–Wielonsky (2022) and Serfaty's lectures (2024) take from Landkof for Riesz equilibrium problems with external fields; rests on the README's Downstream consumers and on the two texts read.

## Not verifiable

- Every locator into Landkof, *Foundations of Modern Potential Theory* (all ten sampled sections): the book resolves only to a paywalled publisher page and no copy is held; six locators are corroborated by quotations in an open paper, the others not at all.
- The README's remark that Landkof, p. 401, writes "superharmonic" where the function is subharmonic (route of §4.2): the mathematics of the remark is right (for `α < 2` the potential is subharmonic off the ball); the page could not be read.
- Theorem 1.19 (incompleteness for `α > 1`), Theorem 1.28 (minorant principle), Lemma 2.7 for signed measures, Theorems 2.6–2.7 (inner and outer equilibrium measures): not recomputed in full and not readable.

Automatic checks set aside as false positives: five of the twelve code-font names reported as undeclared names of this roadmap are Tau Ceti lemmas about capacity and energy cited as library declarations (they are in a Tau Ceti file newer than the pin, see C02), not proposed names of this roadmap.

## Source issues

- none

## For the human reviewers

- **Not tested.** Landkof (1972) carries 83 of the 87 locators and could not be read (paywalled publisher, no local copy): wording and arrangement were not compared with it, and no locator into it was checked against the text.
- **Scope.** The Summary says the roadmap is built "following Landkof" (C01); whether one monograph as the source of every main result is acceptable here is yours to decide. Serfaty (arXiv:2407.21194) is cited twice.
