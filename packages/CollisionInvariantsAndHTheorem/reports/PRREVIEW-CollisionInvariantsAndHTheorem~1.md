# Review of CollisionInvariantsAndHTheorem (pull request #9846 at f0e6429)
**Verdict:** accepted

**Summary.** Accepted: every statement, Check and worked number was recomputed and none failed, the cited supplier sections and library declarations exist and state what is used, and `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else. There are no findings; there is one small correction (a "by continuity" step in the route of 1.3) and two format notes, none blocking. Two points are left for the human reviewers: `parallel_increments_iff` coincides with a declaration of the author's own public formalisation, and the two books that carry most source locators could not be read.

## C01 — In 1.3 the relation for affine maps does not extend to all pairs "by continuity", only to pairs `v ≠ w`

In the conclusion of the two-map step of 1.3 (line 149) the text says that for affine `g` and `h` "the relation holds for all pairs by continuity". The set of pairs `(x, z)` with `x ∥ z` is not closed at `z = 0`: `(x, εx)` is in it for every `ε ≠ 0` and its limit `(x, 0)` is not when `x ≠ 0`. For `v = w` the relation says `g(v) = h(v)`, which is what the step is about to prove, so an implementer who follows the sentence literally is asked for a continuity argument that does not exist. Continuity gives the relation on the open set `v ≠ w`, where it is the closed condition `(g(v) − h(w)) ∧ (v − w) = 0`, and the expansion in `v = w + su` that follows uses only `s ≠ 0`. Writing "for all pairs `v ≠ w`" makes the sentence true; the conclusion `L = L′`, `a = a′`, `Lu ∥ u` is unaffected.

## N01 — Four declarations of `Suggested.lean` are not named in the README

`CollisionSpace`, `collisionVolume`, `kernelAt` and `maxwellian` appear in no backticked form in the README, so a reader cannot match the prose "almost every `(v, w, σ)`", "`B_ij(|v − w|, cos θ)`" and the Maxwellian of the Conventions to the Lean carriers. One clause each where the object is introduced (Conventions, 2.1) would do.

## N02 — Baranger–Mouhot is cited by its arXiv version only

The paper is published: Rev. Mat. Iberoamericana 21 (2005), 819–841, DOI 10.4171/rmi/436 (Crossref). The reference entry would give the journal as well; the page numbers in 4.1 can stay those of the arXiv version, as the entry already says.

## Questions for the author

- 2.4 cites, for the characterization of measurable collision invariants, only the counting argument of Chapman–Cowling and says the statement here is for measurable functions. Is the one-species case not the theorem of C. Cercignani, *Are there more than five linearly-independent collision invariants for the Boltzmann equation?*, J. Stat. Phys. 58 (1990), 817–823, and of the work of Arkeryd and Cercignani that followed it? If so, a locator there would give 2.4 a refereed source for its hypothesis class. I confirmed only the bibliographic record (Crossref); I found no legal copy to read the statement.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | HardSphereDynamicsAndKineticLimits §2.1 | yes, on main | yes | `σ_ν(v, w) = (v − ⟨v − w, ν⟩ν, w + ⟨v − w, ν⟩ν)`, conservation, involution, reflection, determinant −1 |
| 2.1 | HardSphereDynamicsAndKineticLimits §2.2 | yes, on main | yes | measure-preserving involution `Θ` and the swap |
| 2.1 | FluidMechanicsAndKineticTheoryDictionary §6.1 | yes, on main | yes | the σ-representation involution preserving `dv dv_* dσ`, `|v − v_*|`, `cos θ` |
| 2.4 | SpecialFunctionsHigherSpheres §2.2 | yes, on main | yes | `L²(S^{n−1})` as the Hilbert sum of the `H_l`, `n ≥ 2` |
| 2.4 | SpecialFunctionsHigherSpheres §3.1 | yes, on main | yes | zonal polynomial, value `1` at `1`, degree exactly `l`, `n ≥ 2` |
| 2.4 | SpecialFunctionsHigherSpheres §4.1 | yes, on main | yes | `|ω_{n,l}(t)| ≤ 1` on `[−1, 1]`; strictness a.e. follows from the degree in §3.1 |
| 2.4 | SpecialFunctionsHigherSpheres §4.3 | yes, on main | yes | Funk–Hecke for `n ≥ 2` and integrable `f`, which covers `1_A` and `d = 2` |
| 2.5 | HardSphereDynamicsAndKineticLimits §9.7 | yes, on main | yes | Maxwellian of mass `ρ` as `ρ M_{β,u}`, moments |
| 3.1 | FluidMechanicsAndKineticTheoryDictionary §6.4 | yes, on main | yes | `a(z) = α(|z|)(|z|²I − z ⊗ z)`; the Lean copy is character for character that roadmap's `landauKernel` |
| 3.1 | FluidMechanicsAndKineticTheoryDictionary §6.8 | yes, on main | yes | `Q_L(g, h)`; at `m = 1` the operator `Q_ij` of 3.1 is `Q_L(f, f)` |
| 3.2 | FluidMechanicsAndKineticTheoryDictionary §6.1 | yes, on main | yes | kernels `B : [0, ∞) × [−1, 1] → [0, ∞]`, Grad's cutoff, `Q(g, f)` |
| 3.4 | HardSphereDynamicsAndKineticLimits §9.7 | yes, on main | yes | moments of Maxwellians |
| 3.4 | FluidMechanicsAndKineticTheoryDictionary §6.2 | yes, on main | yes | classical solutions of the homogeneous Boltzmann equation |
| 3.4 | FluidMechanicsAndKineticTheoryDictionary §6.8 | yes, on main | yes | classical solutions of the Landau equation |
| 4.1 | HardSphereDynamicsAndKineticLimits §9.7 | yes, on main | yes | Maxwellians |
| 4.1 | FluidMechanicsAndKineticTheoryDictionary §§6.1, 6.4, 6.8 | yes, on main | yes | as in 3.1 and 3.2 |

Citations outside `*Needs:*` lines, also resolved on main: HardSphereDynamicsAndKineticLimits §§9.1, 10.2, 10.6 and its Downstream consumers (which leave the converse for collision invariants and the H-theorem to a roadmap on the Boltzmann equation); FluidMechanicsAndKineticTheoryDictionary §§6.3, 6.5; DifferentialEntropyAndEntropyPower §1.3; QuantumFoundations §0.1; KineticHypocoercivity (§4.1 there is microscopic coercivity).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `parallel_increments_iff` | `𝔽₂²`; `dim 1`, `g = x²`; quarter turn `J`; noncommutative `K` | 8 maps `a + cv` of 4·2; `x² − y² = (x + y)(x − y)`; `⟨Jz, z⟩ = 0`; route never commutes scalars | holds; `dim ≥ 2` needed | none |
| 1.2 a.e. form | point masses at `0, e, 2e` with values `0, e, 0`; `μ = 0`; `dim V ≤ 1` | pairs give `−e ∥ −e`, `e ∥ −e`, `0`; not `a + cv` since `c = 1` forces `2e`; `V` a line forces `μ = 0` | holds; line hypothesis needed | none |
| 1.3 families | circle, `g = J`, `h = −J`; `2 + 2` and `3 + 3` points; one species unrelated; affine `g, h` | `J(v + w) ∥ v − w` when `|v| = |w|`; `8 − 4 = 4`, `12 − 9 = 3` vs trivial `3`; wedge with `u`: `((L − L′)w + a − a′) ∧ u + s Lu ∧ u` | holds | C01 |
| 2.1 collisions | masses `1, 3`, `v = (1, 0)`, `w = 0`, `σ = (0, 1)`; `ω = (1, 1)/√2`; `d = 1` | `v′ = (1/4, 3/4)`, `w′ = (1/4, −1/4)`; `S_ω = ((1/4, −3/4), (1/4, 1/4))`, energy `10/16 + 6/16`; `σ = k − 2⟨k, ω⟩ω = (0, −1)` agrees; grazing derivative `∓(2μ/m)|z|²ω₀` | holds | none |
| 2.2 space of invariants | `d = 0`; `ι` empty; `|v|²` without mass | range has dimension `|ι|`, not `|ι| + 1`, at `d = 0`; `0` for empty `ι`; `10/16 + 2/16 = 3/4 ≠ 1` | holds with `0 < d`, `ι` nonempty | none |
| 2.3 gradients | `ψ = v₁²`; `d = 1`; cross pair only | `2(v₁ − w₁)e₁ ∦ v − w`; hypothesis empty in `d = 1`; `G_i = m_i(a + cv)` is `∇ m_i(⟨a, v⟩ + c|v|²/2)` | holds | none |
| 2.4 measurable invariants | additive non-measurable `A(|v|²)`; `d = 1`; `cos 3φ` at angle `2π/3`; `ψ = v₁²`; zero of `F_i` | `A(|v′|² + |w′|²) = A(|v|² + |w|²)`; `cos(3φ + 2π)`; `1 → 1/2`; `σ = −k`: `v′ = ((m_i − m_j)v₀ + 2m_j w)/M`; `σ = k`: `w′ = w` | holds; route sound | none |
| 2.4 sets of angles | `d = 1`, `A = {1}`; `d = 2` | two-point sphere: non-constant `g` passes, so `2 ≤ d` needed; `λ_l = ∫ 1_A cos lθ < λ_0` | holds | none |
| 2.5 invariant products | `β = 1` and `2`; `f = 1`; one `f_i = 0` on a star | `0.096532 · 0.318310 = 0.030727`; `0.123950 · 0.193064 = 0.023930`; variance `(1/β_ε − ε)/m_i` | holds | none |
| 2.6 Landau drift | common Maxwellians; `1_{|v| ≤ 1}` | `D_ij = −β f_i f_j (v − w)`; `D c = 0`, `D z = (1/μ)I`, so the fields are rotations of `z` | holds | none |
| 3.1 Landau operators | one species; `α = r^(−a)`; masses dropped | `R_ji(φ_j)` after swap is `+∫∫⟨∇φ_j(w)/m_j, a D_ij⟩`; `∫₀¹ r^(d+1−a) dr` finite iff `a < d + 2`; `ξ = −β(m_i(v − u) − m_j(w − u))` | holds | none |
| 3.2 Boltzmann operators | `Λ(2, 1)`, `Λ(1, 2)`, `Λ(1, 0)`, `Λ(0, 0)`; constant | `log 2`, `log 2`, `∞`, `0`; `½ · ½ = ¼` over ordered pairs; Villani (2.4) has `1/4` | holds | none |
| 3.3 equality case | `B = 0`; `r` two self-loops; `1_{|v| ≤ 1}` with `v = (0.9, 0)`, `w = (0, 0.9)`; empty `ι` | every `f` has zero production; two temperatures pass; `v′ = (0.9, 0.9)`, norm `1.27 > 1`, `Λ = ∞`; both sides true | holds; hypotheses needed | none |
| 3.4 H-functional | two species, `d = 3`, `T = 1, 2` | `T = 3/2`; `(3/2)(2 log 1.5 − log 2) = 0.176675`; `d Σn_i/β = Σ m_i∫|v − u|² f_i` | holds | none |
| 4.1 quadratic forms | linearization to order `ε`, `ε²`; completeness for Landau | `−ε · ¼ΣB M M ΔhΔk`; Landau `ε` term `M_iM_j a η_ij`; `⟨x, A(v)x⟩ = ∫|Π(v − w)x|²χ > 0` for `x ≠ 0`, `d ≥ 2` | holds | none |
| 4.2 kernel | `r` two self-loops, `d = 3`; `B = ∞` | `2 · 5 = 10 ≠ 6`; `𝓔 < ∞` only for invariants | holds | none |

- Source locators checked against the text: 4 (BarangerMouhot pp. 2–3, lines 77 and 109: `D^{Bo}` with `1/4`, `D^{La}` with `1/2`; Villani p. 18 and (2.4), constant `1/4` read in the arXiv TeX source; the entropy computation on p. 18).
- Library declarations opened at the pins: 19 (Mathlib `LinearAlgebra/Center`, `MeasureTheory/Measure/Prod`, `MeasureTheory/Measure/Lebesgue/EqHaar`, `Analysis/SpecialFunctions/Gaussian/FourierTransform`, `Analysis/Fourier/LpSpace`, `InformationTheory/KullbackLeibler/Basic`, `Analysis/Calculus/ParametricIntegral`, `MeasureTheory/Constructions/HaarToSphere`; Tau Ceti `Dynamics/HardSphere/Scattering`, `Scattering/Reflection`, `Analysis/Sobolev/WeakDeriv/Basic`, `WeakDeriv/Connected`, `W1p/LevelSet`). `TauCeti.HasWeakFDerivOn` includes local integrability of the function and of the derivative, as the README's "locally integrable weak gradient" needs. No Maxwellian, collision invariant or entropy production exists in Tau Ceti at the pin.
- Cross-roadmap citations resolved: 22, all on main.
- Dependency check: `depcheck: 168 roadmaps, 1149 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. All other automatic checks passed.
- Elaboration: `Suggested.lean` gives 13 `sorry` warnings and no other message. One-tactic probe (`first | rfl | simp | infer_instance` in place of each `sorry`): none of the 13 closes. `#check` of the 28 declarations: no binder lost; README and Lean generality agree for each named statement.
- Downstream use: measurable collision invariants (Summary, second item; the consumer HardSphereDynamicsAndKineticLimits names), 6 clauses: collision map → 2.1 `postCollision`; a.e. `(v, w, σ)` → `collisionVolume` (Mathlib `toSphere`); masses → hypothesis; connection hypothesis → Conventions, Mathlib `Relation.EqvGen`; measurability → hypothesis; invariant family → 2.2 `collisionInvariant`. Stated in Lean, elaborates.
- Downstream use: equality case of the H-theorem for Boltzmann (Summary, third item), 6 clauses: entropy production → 3.2 `boltzmannEntropyProduction`; kernel → `kernelAt`, FluidMechanicsAndKineticTheoryDictionary §6.1; positive-measure angle set → 2.4 sets of angles; integrable nonzero `f_i ≥ 0` → hypotheses; common Maxwellians → Conventions, `IsCommonMaxwellian`; `d ≥ 2` → hypothesis. Stated in Lean, elaborates.
- Filed text: none found.

Overlap check: read HardSphereDynamicsAndKineticLimits, FluidMechanicsAndKineticTheoryDictionary, CoulombAndRieszGases, HermiteExpansionsInPolarCoordinates, HalfPlaneZerosAndCauchyIntegrals, LogConcaveFunctionalInequalities; nothing shared (the first two own the equal-mass collision map, Maxwellians and the one-species operators, which this roadmap cites; neither states the converse, an H-theorem or a kernel of the linearized form).

Source independence: 7 passages compared with 2 sources (BarangerMouhot, Villani), none shared beyond formulas; largest share Chapman–Cowling, 5 of 10 locators; contents not compared with Chapman–Cowling, which could not be read.

Research link: 2.4 and 3.3 are the characterization of collision invariants and of equilibria that HardSphereDynamicsAndKineticLimits leaves to a roadmap on the Boltzmann equation; 4.1–4.2 are the forms `D^{Bo}`, `D^{La}` whose spectral gap Baranger–Mouhot (2005) estimate; README and BarangerMouhot pp. 2–3.

Scope: mainstream mathematics — headline targets are stated for one species in Chapman–Cowling (Cambridge University Press, 1970; not read, venue as the README gives it) and the linearized forms in Baranger–Mouhot (Rev. Mat. Iberoamericana 21, 2005; Crossref); the several-species and almost-everywhere forms generalise them.

## Filed text

Filed text: none found.

## Not verifiable

- Chapman–Cowling §3.2 p. 50, §4.1 pp. 67–68 with (4.1, 4)–(4.1, 9), §4.41 p. 84 with (4.41, 3)–(4.41, 4): no legal copy found (the sources service found none; the publisher's page is closed).
- Lifshitz–Pitaevskii §4 pp. 11–13 and (4.6) p. 13: no legal copy found. The stated constant `½` with integrand `x log x − x + 1` is consistent with the `¼` form by the computation `∫ B(f′f′_* − ff_*) = 0`, which is all that was checked.
- The description's sentence on Tau Ceti declarations after the pin (`TauCeti.HardSphere.maxwellian` and two more): not at the pin, so not checked.

## Source issues

- none

## For the human reviewers

- Licence: `parallel_increments_iff` in `TauCetiRoadmap/CollisionInvariantsAndHTheorem/Suggested.lean` has the name, binders and statement of the lemma in `Alpha/Mathematics/ForMathlib/ParallelIncrements.lean` of github.com/bjbraams/lean-plasma (Apache 2.0, copyright B. J. Braams, the pull request's author).
- Not tested: Chapman–Cowling carries 5 of the README's 10 source locators and could not be read, so wording and arrangement were not compared with it.
