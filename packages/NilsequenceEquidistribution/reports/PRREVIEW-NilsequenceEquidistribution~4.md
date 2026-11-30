# Review of NilsequenceEquidistribution (pull request #3272 at 157ad9b)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 109 lines changed since `0e5b29b`, and all three findings of the previous review are repaired without new defects (the many-shifts lemma of 0.2 now has its lower bound on the sides, the rational-conjugates statement of 2.3 its bound on `ψ(τ)`, and the two Lean statements choose their constants before the dimension). There is one small correction and one format note, neither blocking. Two points are left for the human reviewers.

## C01 — The description's points for review name one of the two lower bounds the README adds to printed statements

Under "Points for review" the description says "Green–Tao Lemma 4.5 / Leng A.11 appear to need a lower bound on `N`, which the README adds, with a counterexample." At this head 0.2 also adds `min_i N_i ≥ C ρ^{−E}` to Leng's Lemma 4.2, with its own counterexample (README lines 184–188), and 4.3's route no longer uses rational conjugates. A reader of the description who checks the departures from the sources would miss the first. Text that would be right: "Green–Tao Lemma 4.5, Leng A.11 and Leng Lemma 4.2 appear to need a lower bound on the `N_i`, which the README adds, each with a counterexample."

## N01 — The generated `depends-on` block lists four suppliers, the prose line above it five

The prose says "Depends on #3191, #3267, #3269, #3270 and #3271"; the block between `<!-- depends-on -->` and `<!-- /depends-on -->` omits #3191 (AlmostPeriodicityAndBohrSets, still open, whose 3.1 the README's 1.1 consumes).

## Previous findings

- R01 — repaired: the many-shifts bullet now assumes "`0 < ρ < 1/2` and `min_i N_i ≥ C ρ^{−E}`" and records the counterexample `N⃗ = (1, N)`, `Q = √2 n₁n₂` (README lines 176–188); recomputed, see the table.
- R02 — repaired: "a `Q`-rational element `τ` with `|ψ(τ)| ≤ Q`" (README line 393), with the Heisenberg counterexample; 4.1's route now takes `τ` with `d_G(τ, 1) ≤ (M/δ)^{C d^E}`, and 4.3's route no longer conjugates.
- R03 — repaired: `theorem refined_bracket_polynomial : ∃ C : ℝ, 0 < C ∧ ∀ (d N : ℕ) …` and `theorem IsSmooth.mul (s ℓ : ℕ) : ∃ C E : ℕ, ∀ {G} … {d : ℕ} (P : MalcevPresentation G d s) …`; both elaborated types read in a scratch copy.
- C01 — repaired: 1.2 now gives "either some `i` has `N_i ≤ C (δ/((dℓ)^{d+ℓ} M))^{−C}` or `K/N_i > 1/(100ℓ)`", and the corollary "has the same two exceptional alternatives" (Leng lines 610, 974).
- C02 — repaired: 2.4 uses "the centred variant of the fundamental domain of NilmanifoldsAndNilsequences 2.4 … stated there for `[0, 1)^d`" and asks for its proof; 2.6 refers to it.
- C03 — repaired: "`‖F̃‖_Lip ≤ (ML)^{C d^E} ‖F‖_Lip`" (Leng line 518).
- C04 — repaired: the description's Layer 1 line reads "progressions in lattice points of convex bodies, Leng's refined bracket-polynomial lemmas".
- N01 — repaired: 4.4 defines the notion by `|E_{n ∈ P_i} F(g(n)Γ) − ∫ F dμ_i| ≤ δ ‖F‖_Lip` for every Lipschitz `F` on `G/Γ`.
- N02 — repaired: `signedFract`, `IsHorizCharOf`, `HorizSizeLE`, `horizLift`, `SmoothNormLE`, `IsRationalSubgroup` are named in Conventions 5–7 and `leftNormedComm` in 3.1, each matching its Lean definition.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.2 many shifts (changed) | `ℓ = 2`, `N⃗ = (1, N)`, `P = σ = 0`, `Q = √2 n₁n₂`, box `{0,…,N_i−1}` | `h₁ = 0`; phase `√2 h₂ n₁`, norm `N₁‖√2h₂‖ ≤ 1/2`; `‖q√2‖ ≥ 1/(2√2 q + 1/2) ≥ 1/(3q)` for `q ≥ 3`; `q = 1, 2`: `0.414, 0.172` | counterexample true; excluded by `N₁ ≥ Cρ^{−E}`; Leng's proof (A.11 on `τ[N⃗]`) needs it | none |
| 1.2 Lean `refined_bracket_polynomial` (changed) | quantifier order; `d = 0` | `∃ C, 0 < C ∧ ∀ d N …`; `0^0 = 1`, `r = 0`, empty families | README's "`C` absolute" now matched; not closed by `rfl`/`simp`/`C = 1` | none |
| 1.2 multiparameter form (changed) | Leng 3.2, Cor. 3.1 with `r ↦ ℓ` | `N_i ≪ (δ/((dr)^{d+r}M))^{−O(1)}` or `K/N_i > 1/(100r)`; bound `(δ/(drM))^{−O(d+r)} K/N_j` | agrees | none |
| 2.2 Lean `IsSmooth.mul` (changed) | quantifier order; `d = 0`; `C = E = 0` | `∀ s ℓ, ∃ C E, ∀ G d P …`; exponent `0`, bound `1`; goal `IsSmooth P 1 N (ε₁ε₂)` not closed by `simp` | efficient form as README 2.2 | none |
| 2.3 rational conjugates (changed) | Heisenberg, `H = exp(ℝX)`, `τ = exp(nY)` | `Ad(τ⁻¹)X = X − n[Y, X] = X + nZ`; heights `≥ max(|b|, n/|b|) ≥ √n`; `|ψ(τ)| = n` | excluded by `|ψ(τ)| ≤ Q`; matches GT A.13 (GT lines 2880–2883) | none |
| 2.4 basepoint (changed) | circle, `g = 0.7 + 0.9n`, centred domain | `{0.7} = −0.3`, `g₁ = 0.9n`, `[0.9] = 1`, `g̃ = −0.1n`; with `[g(1)] = 2`: `−1.1n` | `|ψ(g̃(e_i))| ≤ 1/2` holds only for the centred cube; supplier has `[0, 1)^d` | none |
| 2.4 vertical torus (changed) | Leng 2.2, fourth bullet | `‖F̃‖ ≤ (ML)^{O(d)^{O(1)}} ‖F‖` | agrees | none |
| 2.6 square (changed clause) | `a = {x}` centred | `|ψ(a)| ≤ 1/2` | consistent with 2.4 | none |
| 4.1 route (changed) | LSS proof of 5.4, Step 5 | `τ = [g_t(0)]γ_t(0)⋯γ₁(0)`, `d_G(τ, id) ≤ (M/ε)^{O(d^{O(1)})}`, `τ` rational; output `τ⁻¹K_tτ` | supplies the new hypothesis of 2.3 | none |
| 4.3 route (changed) | two steps of the iteration | `g = ε₁(ε₂g₂γ₂)γ₁ = (ε₁ε₂)g₂(γ₂γ₁)`; GT says A.13 is not used in that paper (GT lines 2877–2879) | true | none |
| 4.4 (changed) | GT Cor. 1.20; `F` constant | "within `δ` … of being equidistributed" with the metric of the basis; `0 ≤ δ‖F‖_Lip` | definition consistent with the source | none |

The rows for the untouched statements stand as in the previous review, of `0e5b29b`.

- Source locators checked against the text: 9 (Leng lines 600–614, 969–977, 1059–1069, 1083, 510–518; LSS lines 1153–1168; GT lines 477–485, 2880–2883, 2898–2900), all supporting the changed passages.
- Library declarations: none new in the diff; the two changed Lean statements use only declarations of the file.
- Cross-roadmap citations resolved: NilmanifoldsAndNilsequences 2.4 at its open head (fundamental domain with `ψ({x}) ∈ [0, 1)^d`, GT Lemma A.14) and its `existsUnique_fundamentalDomain`, `malcevDist_comparison`, `malcevDist_mul_left_le`, `isPolynomialMap_iff_coord`; AlmostPeriodicityAndBohrSets 3.1 at its open head.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins (Mathlib `1b1ccf4b`, Tau Ceti `2fd255d`, as the description says): 10 warnings, all `declaration uses sorry`, all on theorems. `#check @` of the two changed theorems compared with README 1.2 and 2.2.
- One-tactic probe on the two changed theorems (`rfl`, `simp`, a trivial witness): not closed. Headline theorems (3.1, 3.2, 4.1, 4.3) unchanged and stated.
- No change outside the roadmap folder; no layer added, removed or reordered.
- Overlap check: read NilmanifoldsAndNilsequences, PolynomialOrbitsAndCubeGroups, GowersInverseTheorem, NilpotentLieHeightsAndFiltrations, GowersUniformityNorms, AlmostPeriodicityAndBohrSets and SuccessiveMinima as in the previous review; nothing shared (the centred fundamental domain of 2.4 is a variant stated here, with the `[0, 1)^d` form cited from NilmanifoldsAndNilsequences 2.4).

Source independence: changed passages only; 9 passages compared with 3 sources (Leng, LSS, GT), none shared beyond formulas and hypothesis lists; largest share Leng, about 30 of 77 locators, as in the previous review; no layer was added, removed or reordered, so the contents were not compared again (previous result: independent).

Research link: Layers 3–4 state Leng's efficient equidistribution theorem (2023), the Green–Tao quantitative Leibman and factorisation theorems (2012, erratum 2013) and the Leng–Sah–Sawhney central-frequency factorisation (2024), the equidistribution input to their quasipolynomial inverse theorem for the Gowers norms; rests on the README summary and the sources read.

## Not verifiable

- Tao–Vu, *Additive combinatorics* (Lemmas 3.14 and 3.33 as cited by Leng): no legal open copy; not touched by this change.
- The repository named under Provenance (openai/math at `adc7f124`): not opened.
- Green–Tao's companion paper, cited by LSS for the rational-conjugates lemma in Step 5 of the proof of Theorem 5.4: not read; the statement was checked against GT, Lemma A.13.

Automatic checks set aside as false positives: four names reported as declared nowhere (the fundamental-domain theorem, the two metric comparison theorems and the coordinate criterion for polynomial maps) are names of NilmanifoldsAndNilsequences' `Suggested.lean`, listed as such in the supplier contracts, and exist at that roadmap's head; the dropped-binder lead on `SmoothNormLE` concerns an instance the definition does not use.

## Source issues

- **Error** in Leng at Lemma 4.2, printed page 23: the source says the conclusions hold for all side lengths; it should assume `min_i N_i ≥ ρ^{−O(1)}` (with sides `(1, N)` and `Q = √2 n₁n₂` the hypothesis is trivial and the conclusion fails); affects a stated result.
- **Misprint** in Leng at Lemma 4.2, printed page 23: the source says `q` multiplies only the term `σ(h) · n` in the first conclusion; it should multiply the whole phase, as in the proof on page 24; affects a stated result.

## For the human reviewers

- Licence: the README's Provenance section says the roadmap was extracted from a Lean development partly derived from openai/math (Apache-2.0, commit `adc7f124`); that repository was not opened, so whether any declaration of `TauCetiRoadmap/NilsequenceEquidistribution/Suggested.lean` is adapted from it was not checked.
- Supply: ProbabilisticAndMetricNumberTheory §2.5a, cited at README lines 195, 232, 245 and 741, exists only in the open revision #3267 of a roadmap on main; the description names that pull request as a dependency.
