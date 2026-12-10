# Review of TightBindingAlphaModel (pull request #4632 at 91cad64)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: `Suggested.lean` does not build at this branch's pins, because the Tau Ceti module it now imports for the sine vectors of the path is not in the Tau Ceti commit the branch pins (it is in the one main pins). The mathematics of the new Layer 5 and of Layers 1–4 was recomputed and is correct; with a local copy of the one missing definition the file elaborates with `sorry` as the only warning. There are three small corrections and one format note, and scope and the reuse of the author's public formalisations remain for the human reviewers.

## R01 (P1) — `Suggested.lean` imports a Tau Ceti module that does not exist at the pins of this branch, so the acceptance test does not build

Layer 5 needs `TauCeti.pathSinVec` (in `modeOneState`), and line 4 of `TauCetiRoadmap/TightBindingAlphaModel/Suggested.lean` imports `TauCeti.Combinatorics.SimpleGraph.PathGraph.AdjSpectrum` for it. The branch's `lake-manifest.json` pins Tau Ceti at `2fd255d`, where `TauCeti/Combinatorics/SimpleGraph/` has a single file `PathGraph.lean`, no `PathGraph/` directory, and no declaration `pathSinVec` anywhere; the targeted build stops with "bad import". Main's manifest pins Tau Ceti at `f98bd9c`, where `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean` defines `pathSinVec (n j : ℕ) (x : Fin n) : ℝ := sin (π * j / (n + 1) * (x + 1))`.

Nothing in the roadmap folder is wrong: on a copy with that definition written locally in place of the import, the file elaborates at this branch's pins with 26 `sorry` warnings and nothing else. The smallest change is to bring the branch up to main (merge or rebase), so that its manifest carries main's pins, and to confirm the build there; I could not test the file against main's Mathlib pin, which also differs from the branch's.

## C01 — The source of 5.2 is cited without a title or identifier, and the References list none of the four external sources

5.2 cites "M. H. Al-Hashimi and U.-J. Wiese (2009), eq. (2.13) … eq. (3.10) … eq. (3.11)" (line 132), and `## References` (line 178) names only Mathlib declarations. The authors have more than one paper on uncertainty relations, so a reader cannot tell which text the equation numbers refer to. The numbers do match *Minimal Position-Velocity Uncertainty Wave Packets in Relativistic and Non-relativistic Quantum Mechanics*, arXiv:0907.5178 (v1): (2.13) is the general bound, (3.10) the lattice dispersion, (3.11) its lattice form. Add that entry to the References, together with the physlib files of 5.1 and 5.3 and the `Mass.lean` of 3.3, which the layers cite by path.

## C02 — 5.4 claims the Robertson ratio "along each axis"; the Lean file states the `x` axis only, and `alongZ` is used by no statement

The second bullet of 5.4 (line 164) is about all three axes, while `diracVariance_alongX_modeOne` is the `x` case and `alongZ` appears in no theorem. The `y` and `z` cases are true (the product state is symmetric in the three factors; at `N = 2, 3, 4` I computed the `x` ratio as `1, 1, 1.0170290`, equal to `coherenceConstantSq N`). Either say in 5.4 that the Lean statement is the `x` axis and the other two follow by permuting the factors, or state the other two.

## C03 — `one_le_bitsAvailable_four_iff` is closed by one application of `one_le_bitsAvailable_iff`

On a copy, `exact one_le_bitsAvailable_iff hG hhb hc le_rfl A` proves it, so as a target it asks an implementer for nothing. Its docstring already calls it "the instance `d = 4`"; marking it as a sanity check, as the other such statements of the file are, would make that plain.

## N01 — The `*Needs:*` line of 5.2 does not list `QuantumFoundations` §4.2

The prose of 5.2 (line 114) names it for the general inequality. Either list it, or say that on `ℂ^d` the bound is proved directly from Cauchy–Schwarz and the citation is for comparison only.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `CM` saturation and opening | d = 2, 3, 4, 5, 10, 100, 10⁴ | 0, 0, 0.01703, 0.03704, 0.11473, 0.26514, 0.28961 | as stated; supplier §2.2 states them | none |
| 1.2 `one_le_bitsAvailable_iff` | d ≥ 4, bitArea > 0; A < bitArea; A = bitArea | floor(A/bitArea) ≥ 1 iff A/bitArea ≥ 1; A = bitArea gives 1 | true both directions | C03 for the d = 4 instance |
| 2.1 curvature limits | n → ∞; n = 0 | 2/n → 0, 4/n² → 0, n·sin(a/n) → a; n = 0 gives junk 0, not used | true | none |
| 2.2 `horizonArea_cosmologicalConstantBits`, `_pos` | N ≥ 1, ℓ ≠ 0; N = 0; ℓ = 0 | 12π·ℓ²N log 2/(3π) = 4ℓ²N log 2; degenerate: Λ = 0, 12π/0 = 0 = right side | true for all N, ℓ; positivity needs both hypotheses | none |
| 3.1 `softCoupling_bounds` | κ = 0, 1, → ∞; κ = −1 | 1, 1/2, → 0⁺; junk 0 at −1 (outside hypothesis) | true | none |
| 3.2 `posSemidef_darkRingTransfer` | general ι, v = 0, κ = 0 | quadratic form s·(∑ xᵢvᵢ)² ≥ 0 with s > 0 | true | none |
| 3.3 Planck-scale soft coupling | G, t > 0, a ≠ 0, N ≥ 2; N = 1 | m*² > 0, maxCurrent = 2·abs(a t)·cos(π/(N+1)) > 0, so α > 0 and 1/(1+α) ∈ (0,1); N = 1 gives division by 0 | true; N ≥ 2 needed | none |
| 4.1 `CM_mem_Ico` | d = 4, 5, 10⁴ | floor (94 − 42√5)/5 = 0.0170290 = CM 4; CM 10⁴ = 0.28961 < π²/3 − 3 = 0.2898681 | true | none |
| 4.2 `latticeTotalGap_pos` | N ≥ 2, d ≥ 4, β > 0 | three positive terms; min associativity gives the supplier's unified gap | true | none |
| 4.3 closing chain, Clausius conjunct | a² = 4ℓ² log 2, κs, As, l₀ ≠ 0 | heat = κ T A l₀²/2, area change = R A l₀²/2, so R = 2π a²/log 2 · T = 8πℓ² T | true | none |
| 4.3 step bound | 0 < v ≤ maxCurrent, a ≠ 0 | abs(a)/v ≥ abs(a)/maxCurrent = 1/(2·abs(t)·cos) = tauStep | true | none |
| 4.3 last conjunct | hypothesis × 2π | closed by one `linear_combination` on a copy; README says so | true, declared a restatement | none |
| 5.1 variance bridge | d = 2…9 at a = 1.3; d = 0; d = 1; a = 0 | both sides 1, 1, 1.0170290, 1.0370370, 1.0562226, 1.0735931, 1.0890246, 1.1026639; d = 0: 2 vs 0; a = 0: 1 vs 0 | true; both hypotheses needed | none |
| 5.2 `[X, J] = −i a² H` | d = 2…9, t = 0.7, a = 1.3; by hand entrywise | max entry error ≤ 2·10⁻¹⁵; entry (j,k): −H_jk (x_j − x_k)² = −a² H_jk | true for all t, a, d | none |
| 5.2 Robertson ratio in mode 1 | d = 2…9; d = 0 | ratio Var X·Var J /(a·c/2)² equals C² to 7 digits; d = 0 reads 1 ≤ 0 | true for d ≥ 2; negative control correct | none |
| 5.2 Check, exact values at d = 4 | t = 0.7, a = 1.3 | ⟨X⟩ = 2.5a; Var X/a² = 0.8027864 = (25 − 4√5)/20; Var J/(a t)² = 0.8291796 = 3(5 − √5)/10; ⟨H⟩ = −φ t; ⟨[X,J]⟩ = iφa²t; d = 5: 28/27 | all agree | none |
| 5.3 maximal-current state | d = 2…9 | speed − c: ≤ 2·10⁻¹⁶; Var H·Var X/(a t cos θ)² = C²; abs⟨u,w⟩ = abs(a t)·cos θ; defect/(a t cos θ)² = C² − 1 | true | none |
| 5.3 `velocityBand_eq_empty` (no hypothesis on t, a) | d = 2, 3 with a t ≠ 0; t = 0; a = 0 | a t ≠ 0: defect 0 at speed c, so v* = c, (c, c] = ∅; t = 0 or a = 0: J = 0, v* = c = 0 | true as stated, more general than the source | none |
| 5.3 `maxCurrent_mem_velocityBand` | d ≥ 4, a t ≠ 0; a = 0 | extreme eigenvectors of J are the two maximal-current states, defect (C² − 1)(a t cos θ)² > 0, so v* < c; a = 0: c = 0 ∉ band | true; both hypotheses needed | none |
| 5.3 `three_div_two_mul_abs_le_speedThreshold` | the source's unit vector on 4 sites | norm² = 1, defect −2·10⁻¹⁶, speed 1.5·abs(a t), c = 1.618·abs(a t) | true | none |
| 5.4 cube | N = 2, 3, 4 | commutator of `alongX X` and `alongY J` exactly 0; x ratio 1, 1, 1.0170290 | true | C02 |

Citations of other roadmaps, each resolved at the head of the supplier's open pull request (`QuantumFoundations` on main):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | TightBindingCoherenceConstant, Conventions, §2.2 | yes | yes | `theta`, `coherenceConstantSq`, `massConstantSq` agree term by term with the local copies |
| Conventions | HorizonThermodynamicsAndUnruh, Conventions, Layer 3 | yes | yes | `planckLengthSq`, `bitArea` identical |
| Conventions | OpenTightBindingChain, Conventions | yes | yes | six definitions identical up to a `Classical.decRel` instance |
| 1.1 | TightBindingCoherenceConstant §2.2 | yes | yes | values at 2, 3 and positivity from 4 |
| 1.2 | TightBindingCoherenceConstant §2.2; HorizonThermodynamicsAndUnruh Layer 3 | yes | yes | |
| 2.2 | HorizonThermodynamicsAndUnruh, Conventions | yes | yes | `bitAreaOfLength` |
| 3.3 | OpenTightBindingChain Layer 2 | yes | yes | supplies `maxCurrent`; its positivity for N ≥ 2 is elementary and not a supplier statement |
| 4.1 | TightBindingCoherenceConstant §1.2, §2.2 | yes | yes | strict monotonicity on d ≥ 3, upper bound, value at 4 |
| 4.2 | TightBindingCoherenceConstant §§2.1–2.3 | yes | yes | |
| 4.2 | LatticeTransferMatrixZ2Gauge §2.1, §2.3 | yes | yes | positivity of the string tension; log-ratio of the transfer eigenvalues |
| 4.3 | HorizonThermodynamicsAndUnruh §3.1, §3.3, §4.3 | yes | yes | positivity of the bit energy follows from §3.3's closed form in one step |
| 4.3 | StaggeredMassBipartiteLattices §1.2 | yes | yes | |
| 4.3 | OpenTightBindingChain §3.1 | yes | yes | same hypotheses |
| 5.1 | OpenTightBindingChain Layer 1; TightBindingCoherenceConstant §1.1 | yes | yes | |
| 5.2 | OpenTightBindingChain Layers 1–2 (§1.3 in the Check); TightBindingCoherenceConstant §1.1 | yes | yes | |
| 5.2 (prose) | QuantumFoundations §4.2 | yes, on main | yes | general Robertson inequality; N01 |
| 5.3 | OpenTightBindingChain §2.3; TightBindingCoherenceConstant §§1.1–1.2 | yes | yes | |

- Previous review (of `fbb6524`): it carried no finding, small correction or format note, so there is nothing to mark repaired.
- Source locators checked against the text: 3 equations of AlHashimiWiese2009 (AlHashimiWiese2009 lines 211, 435, 439); 1 declaration of physlib `MaxCurrentState/LongChainLimit.lean`; 6 of `VelocityBand/Basic.lean`; 3 of `VelocityBand/Width.lean`; 2 of `Mass.lean` of the cited formalisation. All exist; the physlib closed form equals `coherenceConstantSq` at `n = d + 1`.
- Library at the pins: `TauCeti/Combinatorics/SimpleGraph/PathGraph.lean` (branch pin, no sine vectors); `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean` (main's pin, `pathSinVec`). No tight-binding, coherence-constant or velocity-band object in either Tau Ceti.
- Elaboration: the file as it stands fails on its second import (R01). A copy with `pathSinVec` defined locally: 26 `sorry` warnings only. `#check` of six declarations compared with the README statements: no hypothesis lost, none differs.
- One-tactic probes: closed are the `d = 4` instance (C03), `tendsto_sphereNormalCurvature` (one library lemma) and `alongX_mul_alongY_comm` (`simp`), the last two marked sanity checks; `simp` does not close the other six tried.
- Dependency check: `depcheck: 31 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder. No `set_option`, no sorry'd data, no `lemma`.
- Title and description read against the head: the five layer bullets, the supplier list and "adds the roadmap" agree with the README; nothing to correct.
- Downstream use: 4.3 closing chain, 10 clauses: bit gate → 1.1, 1.2; horizon bit → HorizonThermodynamicsAndUnruh §3.1, §3.3; curvature limits → 2.1; Λ identity → 2.2; total gap → 4.2; staggered bound → StaggeredMassBipartiteLattices §1.2; step bound → OpenTightBindingChain §3.1; Clausius → HorizonThermodynamicsAndUnruh §4.3; soft coupling → 3.3; common scale → the hypothesis.
- Downstream use: `C_N(d)²` as an uncertainty ratio (5.2, 5.3), 4 clauses: chain operators and mode → OpenTightBindingChain Conventions; sine vector → Tau Ceti `pathSinVec` (absent at the branch pin, R01); closed form → TightBindingCoherenceConstant Conventions; complex operators, defect and band → Layer 5 definitions in `Suggested.lean`.

Overlap check: read OpenTightBindingChain, TightBindingCoherenceConstant, HorizonThermodynamicsAndUnruh, StaggeredMassBipartiteLattices, LatticeTransferMatrixZ2Gauge (no roadmap on main is close); the chain operators, the constant, the gaps, the staggered Hamiltonian, the string tension and the horizon definitions are owned by those five and cited here; the Dirac form and the velocity band are owned here, and the first two hand them to this roadmap's Layer 5 in their scope sections.

Source independence: 9 passages compared with 4 sources (the 2009 article, two physlib files' docstrings, `Mass.lean`), none shared beyond a formula-bound docstring of about ten words (reported below); largest share physlib, 2 of 4 external locators; contents compared with the 2009 article (its sections on the general relation, the non-relativistic and lattice cases, the relativistic case): independent.

Research link: 5.2 is the finite-chain form of the position–velocity uncertainty relation of Al-Hashimi and Wiese (2009), eqs. (2.13) and (3.11), read in the article. For Layers 1–4 none found: the README says the framework is proposed by this roadmap, and its other sources are the author's own formalisations.

## Not verifiable

- The published version of the 2009 article (Annals of Physics) was not read; the equation numbers were checked in arXiv:0907.5178v1 only.
- The build against main's pins was not run; only the branch's pins were available for elaboration.
- That physlib and the cited formalisation compile was not checked; their statements were read.
- The de Sitter horizon area `12π/Λ` was checked by computation (radius `√(3/Λ)`), not against a text; the README cites none.

## Source issues

- **Misprint** in AlHashimiWiese2009 at eq. (3.11), §3.2 (arXiv:0907.5178v1): the source says the lattice position–velocity product is at most `(a²/2)|⟨E⟩|`; it should be at least that, as eq. (2.13) with `∂²_p E = −a² E` gives; affects nothing.

## For the human reviewers

- **Scope.** The README (scope note, line 5; 2.2; 4.3) says Layers 1–4 are definitions and a combination "proposed by this roadmap"; I found no refereed statement of them. Only 5.2 cites a published article.
- **Scope.** The headline 4.3 is a conjunction of ten facts: five are supplier theorems, one restates its own hypothesis (the README says so); all five suppliers are open pull requests by the same author.
- **Licence.** Layer 5's `minUncertainty`, `velocityBand`, `velocityBand_eq_empty`, `maxCurrent_mem_velocityBand` follow physlib `PhyslibAlpha/CondensedMatter/TightBindingChain/VelocityBand/Basic.lean` and `Width.lean` (Apache 2.0, copyright Eduardo Nava-Hernandez) in name and statement.
- **Licence.** `effMass`, `gravitationalCoupling`, `gravitationalCoupling_pos` follow `src/ProperTimeGeneralRelativity/Mass.lean` of `naype888-cloud/Proper-Time-General-Relativity` (header: Apache 2.0, unpublished); one docstring is nearly the same.
