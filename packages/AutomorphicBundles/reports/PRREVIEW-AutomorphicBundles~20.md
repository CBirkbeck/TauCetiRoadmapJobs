# Review of AutomorphicBundles (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `a918dfc`: seven citation lines of the README (in 5.7, 9.1, 10.6, 11.10, 12.14 and 12.20) now name AlgebraicModularFormsAndSerreWeights by its layer numbers, and ArithmeticLocallySymmetricSpaces and PerfectoidTowers by name before the section. Every rewritten citation resolves to a section that states what is used, no statement changed, and the checks and the elaboration pass, so there is no finding and the folder is accepted. There is one small correction (a sentence of the description on §§5.3a–5.3b) and three format notes, none blocking; nothing new is left for the human reviewers.

## C01 — The description says that the cases unitary only on `K_∞ ∩ G(ℝ)¹` are not in AutomorphicBundles §§5.3a–5.3b, and they are

The description reads: "DiscreteSeriesCoefficientsAndAutomorphicMetrics §§10.1–10.2 are corollaries of them for representations unitary on `K_∞` …, and state themselves the cases unitary only on `K_∞ ∩ G(ℝ)¹`". At this head 5.3a (line 1611 of the README) asks only that the restriction of `J` to `K_∞¹ = K_∞ ∩ G(ℝ)¹` be unitary, and 5.3b takes the same `J`; the Check of 5.3b computes `deg ω` on a modular curve, a case unitary on `K_∞¹` and not on `K_∞`. A reader of the description is told that this roadmap states less than it does.

The sentence would read: "AutomorphicBundles gains §§5.3a–5.3b (goodness of invariant metrics, Hirzebruch–Mumford proportionality), stated for `J` unitary on `K_∞ ∩ G(ℝ)¹`; DiscreteSeriesCoefficientsAndAutomorphicMetrics §§10.1–10.2 are corollaries of them, and state themselves the form for general data, the value of the constant and the several-bundle polynomials." It goes with the wording of the family roadmap's §§10.1–10.2, which is on record as deferred (D01); nothing in this folder changes.

## N01 — The gloss of ShimuraData Layer 2 in 5.3a names a subject the layer's title does not

Carried from the previous review, unchanged at this head: 5.3a (line 1651), the Dependencies of Layer 5 and the table of suppliers cite "ShimuraData Layer 2 (the Hermitian symmetric domain)"; that layer is titled "uniqueness of the complex structure", and what 5.3a uses is its §2.2. Citing §2.2 would let a reader land on it.

## N02 — AlgebraicModularFormsAndSerreWeights is now cited in two forms

The six `*Needs:*` lines changed here say "Layer 1" and "Layer 2"; the prose of 11.10 and 12.14, the scope paragraphs, the table of suppliers and its list (for example lines 3697, 3960, 4449, 4992–5001, 5823, 5974, 6112, 6140) still say "R15.1" and "R15.2". Both resolve (that roadmap records R15.1–R15.2 as its Layers 1–2), but a reader meets two names for one layer inside one section. One form throughout would do; the section numbers (§§1.1, 1.5, 1.6, 2.1, 2.5, 2.15) are more exact than either.

## N03 — The page range of the Diamond locator in 12.20 runs one page long

Proposition 6.5.1, equation (6.1) and Remark 6.5.2 stand on pp. 27–28 of the text; p. 29 opens §6.6 on `T_p`, which 12.20 does not use. "pp.27–28" is the range.

## Deferred findings

- D01 — stands

## Previous findings

The previous review raised no finding. Its remarks, against this head:

- C01 — not repaired: deferred (D01)
- N01 — not repaired: "ShimuraData Layer 2 (the Hermitian symmetric domain)" at line 1651; written again as N01.

## What was checked

All automatic checks passed on this head; the dependency check reports `depcheck: 35 roadmaps, 170 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `Suggested.lean` is unchanged since `a918dfc` and elaborates with `sorry` (line 82) as its only warning. The pull request changes no file outside its own roadmap folders.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | AlgebraicModularFormsAndSerreWeights Layer 1 (*Integral elliptic logarithmic de Rham extension*) | yes, §1.6 | yes | rank-two `D` with `0→ω→D→ω⁻¹→0`, integral logarithmic connection, comparison with the canonical unipotent extension |
| 5.7 | ComplexComparisonPartII C5.6 | yes | yes | regular singular connections and the canonical logarithmic extension; unchanged |
| 9.1 | ArithmeticLocallySymmetricSpaces §ALS.4.5 | yes | yes | Kostant's theorem over a splitting field: `H^b(𝔫,V_λ)` as a sum over `W^P` of `M`-representations |
| 9.1 | ArithmeticLocallySymmetricSpaces ALS.F.5 | yes | yes | Lie algebra cochains; unchanged |
| 9.1 | LieHighestWeight (in RepresentationTheory) Layers 2–7 | yes | yes | Layers 2 and 4 stand in its table of completed layers, 3 and 5–7 as headings; unchanged |
| 9.1 | ClassicalGroups (in RepresentationTheory) Layers 2–3 | yes | yes | unchanged |
| 9.1 | ReductiveGroups Layers 7–8 | yes | yes | unchanged |
| 9.1 | EnhancedDerivedSheaves Layers E0–E1 | yes | yes | unchanged |
| 9.1 | DerivedDeRhamCohomology §§1.14–1.22 | yes | yes | filtered derived categories through exchanges of completion; unchanged |
| 10.6 | PerfectoidTowers §§P8.14, P8.21 | yes | yes | P8.21: compatible closed subvarieties in a tower with finite transition maps give a perfectoid Zariski-closed limit, `X ~ lim X_i` |
| 10.6 | ShimuraCompactifications Layers 0–6 | yes | yes | unchanged |
| 10.6 | ShimuraData Layer 3 | yes | yes | unchanged |
| 11.10 | AlgebraicModularFormsAndSerreWeights Layer 1 (*Geometric modular forms*, *All-weight analytic comparison*) | yes, §§1.1, 1.5 | yes | §1.5 covers every integer Hodge power, as 11.10 needs for negative `k` |
| 11.10 | ModularForms Layer 10C | yes, §10C | yes | automorphy line bundle on the coarse curve `X(Γ)`, sections identified with `M_k(Γ)` and `S_k(Γ)`; unchanged |
| 12.14 | AlgebraicModularFormsAndSerreWeights Layer 1 (same two sections) | yes, §§1.1, 1.5 | yes | |
| 12.14 | AlgebraicModularFormsAndSerreWeights Layer 2 (*The q-expansion principle*, *Integral geometric Hecke operators*, *The equivariant cuspidal sequence*) | yes, §§2.1, 2.5, 2.15 | yes | |
| 12.14 | ModularForms Layer 2 | yes | yes | unchanged |
| 12.20 | AlgebraicModularFormsAndSerreWeights Layer 2 (*Integral geometric Hecke operators*) | yes, §2.5 | yes | coefficient law `a_(ℓn) + c·d·a_(n/ℓ)`, `c = ℓ^(k−1)`: the law 12.20 states |
| 12.20 | ShimuraCompactifications Layer 4 (§§4.1, 4.4, 4.9, 4.10) and Layer 6 (§§6.1, 6.7) | yes | yes | unchanged |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 12.20: `b_n = a_(ℓn) + χ(ℓ)ℓ^(k−1)a_(n/ℓ)`, including `n = 0` | `E₄`, `ℓ = 2`, trivial `χ` | `b₀ = 1 + 8 = 9 = σ₃(2)·a₀`; `b₁ = a₂ = 240·9 = 2160 = 9·a₁` | holds; agrees with the supplier's §2.5 |
| 12.20: Hilbert formula against Diamond22 | Proposition 6.5.1 (1), (2), pp. 27–28 | source: `v ∤ np`: `r_m^t(T_v f) = r_m^(ϖ_v t)(f) + Nm(v) r_m^(ϖ_v⁻¹t)(S_v f)`; `U₁(n)`, `v ∣ n`: first term only | matches |
| 12.14: the constant at infinity detects cusp forms only at full level | `E_k(z) − E_k(pz)` on `Γ₀(p)` | constant at `∞`: `1 − 1 = 0`; at the cusp `0`: `1 − p^(−k) ≠ 0` | sentence true |
| 5.7: nilpotent residue against the supplier's Check | width-`n` cusp | `ω_can ↦ nη`, `η ↦ 0`: square zero, eigenvalues `0, 0` | consistent with §1.6 and C5.6 |
| 11.10: negative powers are duals | `k = −1` | supplier §1.5 identifies sections of every integer power; `ω^(−1) = ω^∨` | consistent |

The rows of the previous review for untouched statements stand as in the previous review, of `a918dfc`.

- Source locators checked against the text: 3, all Diamond22 (Proposition 6.5.1, lines 1286–1295; equation (6.1), line 1249; Remark 6.5.2, line 1366, on p. 28).
- Seeded sample: 11.10 and 12.20 fall in the changed passages; 12.20 read at its Diamond22 locator, the rest under Not verifiable. The other thirteen targets are untouched.
- Cross-roadmap citations resolved: 18 rows above, all in roadmaps on `main` as merged into this head; the identifiers R15.1 and R15.2 that remain are recorded by AlgebraicModularFormsAndSerreWeights as its Layers 1 and 2.
- Library declarations opened at the pin: `HeckeRing.GL2.twistedHeckeSlashSum_diagCosetGamma0_of_prime` (`TauCeti/NumberTheory/ModularForms/HeckeSlash/Nebentypus/Prime/Basic.lean`); Mathlib `ModularForm.isCuspForm_iff_coeffZero_eq_zero` (`Mathlib/NumberTheory/ModularForms/CuspFormSubmodule.lean`).
- No layer added, removed or reordered; no heading and no Lean declaration changed since `a918dfc`.
- Elaboration: one warning, `sorry` at line 82; the one-tactic probe was not repeated, since no declaration changed.
- Overlaps: the other open pull request that changes this folder merges cleanly with this one; the two ids that this pull request and others add to AlgebraicModuliForArithmeticGeometry and AutomorphicLFunctionsAndLocalFactors are not cited from this folder.

Overlap check: read ShimuraCompactifications, HodgeTateAndCanonicalSubgroups, PerfectoidShimuraVarieties (main), as in the previous review; the change moves no object between roadmaps; good metrics stay with ArakelovGeometryAndAbelianHeights §§5.1a–5.1d and proportionality for one bundle with AutomorphicBundles §§5.3a–5.3b; nothing else shared.

Source independence: changed passages only; the 7 changed lines are citations of other roadmaps and hold no prose from a source; 1 passage (the Hilbert formula of 12.20) compared with 1 source (Diamond22), nothing shared beyond the formula; arrangement not compared, since no layer is added, removed or reordered.

Research link: 5.3a–5.3b are Mumford's extension (1977) of Hirzebruch's proportionality theorem to non-compact arithmetic quotients, on the canonical extensions of Milne (1990, V Theorem 6.1); they give Chern numbers and volumes of Shimura varieties and Mumford's dimension asymptotics for cusp forms. Rests on README §§5.3a–5.3b and the two texts read.

## Not verifiable

- The [LanIntro], [HarrisBundles] and [LanPEL] locators of 5.7, 11.10, 12.14 and 12.20: the texts were not opened; the passages that cite them are unchanged.
- The sampled targets outside the changed passages (0.4, 3.5, 5.1, 5.4, 7.5, 7.6, 8.2, 9.3, 11.6, 11.16, 12.3, 12.8, 12.22): not read again in an incremental re-review.

## Source issues

- none

## For the human reviewers

- none
