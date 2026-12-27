# Review of ConstructiveFieldTheoryPhi4 (pull request #9555 at 8ad0c28)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `dfa6cec`. The new field `isProbabilityMeasure_ρ` of `ReachabilityScheme` and the new sentence of 7.2 are correct. They bring the structure in line with the Conventions, where single-site measures are probability measures, and they leave every statement that uses 7.2 (7.3, 7.4, 8.1, 8.2, `exists_reachableField`) true and unchanged in meaning. The `strengthened` record for 7.2 is the right kind. Accepted: there are no findings, one small correction to the description (the counterexample's reach is overstated) and two format notes on untouched text carried over from the earlier review, none blocking. For the human reviewers, the earlier point that ConstructiveFieldTheoryPhi4PartII does not exist still stands.

## C01 — The description says the defect occurs for every positive multiple c·ρ of a probability measure, but only multiples of measures that admit a scheme occur

A reader of the description would think the old structure admitted every class {c·ρ}. The sentence "The same happens for every `c • ρ` with `ρ` a probability measure and `0 < c < ∞`, `c ≠ 1`" is too broad. Mathlib's `Measure.tilted` divides by the integral of the weight, so the box Gibbs measure of c·ρ is that of ρ. The old structure therefore admitted {c·ρ} exactly when {ρ} admits a scheme. For the standard Cauchy law no scheme exists. At J_n = 0 the Gibbs measure is the product of Cauchy laws, whose coordinate squares are not integrable. At J_n > 0 the weight `exp(J_n φ_xφ_y)` is not integrable, so the Gibbs measure is zero. Something like "for every `c • ρ`, `0 < c < ∞`, `c ≠ 1`, with ρ a probability measure from which some scheme is built (ρ_I, for instance)" would be accurate. The roadmap's text is not affected.

## N01 — Untouched text: README line 11 says the roadmap "follows" a source

This was N01 of the earlier review. "The last part follows Aizenman and Duminil-Copin" reads as a statement about how the plan is arranged, but it means that the notion is theirs. A separate pull request could write "The notion of a reachable random field is Aizenman and Duminil-Copin's".

## N02 — Untouched text: the Conventions give no dictionary to the Ising energy of QuantumOptimization §1.1

This was N02 of the earlier review. With a zero-diagonal coupling J here, `H_{V,J}(σ)` on ±1 configurations is `ising (−J/2) 0` in QuantumOptimization §1.1. One clause in the Conventions, or in Scope and ownership, would save a reader the computation.

## Verified sound

Previous findings: none. The earlier review read `3a2e7f1` and had no finding. Its two format notes lie in untouched text that this change does not affect, and they are carried above as N01 and N02.

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 7.2 `ReachabilityScheme` with `isProbabilityMeasure_ρ` | ρ_n = 2·δ₀, 𝒞 = {2·δ₀}, box of N sites | Old: product 2^N·δ₀, weight integral 2^N, tilt δ₀, all fields hold. New: (2·δ₀)(ℝ) = 2 ≠ 1, no scheme (Lean probe) | the field excludes it |
| Tilt invariance under scaling (old members gave no new laws) | ρ_I against 2·ρ_I, two sites, coupling J | Gibbs weight of (1,1): ¼e^J/cosh J against 4·¼e^J/(4 cosh J), which are equal | old extra members only repeated normalised schemes |
| Non-vacuity of the new structure | ρ_n = ρ_I, J_n = 0, L_n = n+1, R_{n,k} = n+1+k | ρ_I(ℝ) = 1; Gibbs measure ρ_I^{⊗V} is a probability measure; ⟨φ_x²⟩ = 1; Σ = (2⌊L⌋+1)^d | inhabited |
| What the new field adds to the old ones | ρ = 0; ρ = Lebesgue at J = 0 | Tilt of 0 is 0; ∫1 d(Leb^N) = ∞, so `tilted_of_not_integrable` gives 0; the Gibbs field already excluded both | only finite multiples c·p, c ≠ 1, are newly excluded |
| 8.2, 𝒞 read as measures (cites 7.2) | 𝒞 = coercion image of `griffithsSimonClass` | ρ_n = ↑p with p a probability measure, so `IsProbabilityMeasure ↑p` holds by p's property | schemes of 8.2 unchanged |
| 8.1 class (cites 7.2) | ρ_{λ,b} with λ > 0; ρ_I | Tilt of Lebesgue by −λφ⁴ + bφ² with integrable weight has mass 1; ρ_I(ℝ) = ½ + ½ = 1 | unchanged |
| 7.2 Checks | {δ₀}; Cauchy at J = 0 | δ₀(ℝ) = 1, Σ = 0, T ≡ 0. Cauchy: Z = 1, N-spin sum Cauchy of scale N, E[φ²] = ∞ | both hold |
| 7.3 and `exists_reachableField` (cite 7.2) | (δ₀+δ₁)/2; (1−p)ρ_I + ½p(δ_a + δ_{−a}) | Masses ½ + ½ = 1 and (1−p) + p = 1; theorem only gains a hypothesis | hold |
| 7.4 `gff_reachable` (needs 7.2; sampled) | d = 1, m = 1; J = 1, b = −(d + m²/(2L²)) | C_1(1_Q,1_Q) = 1 + e^{−2} ≈ 1.135; variance 1/(2d + m²/L²) as in Lean; \|b\| ≥ d, λ_max(A) < 2d: positive definite; γ_b mass 1 | holds |
| Fingerprint of 7.2, recorded `strengthened` | old and new structure | The new type has one more Prop field; the old one has members (2·δ₀) that the new one lacks | not a pure rewording; `strengthened` is right |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.2 | none | — | — | the changed section's *Needs:* (1.1; 6.1; 7.1; Mathlib `MeasureTheory.ProbabilityMeasure`; 1.2; 1.5) cites no other roadmap |

- Source locators checked against the text: 7. Aizenman–Duminil-Copin: Definition 1.1 and footnote 2, printed p. 4 (aizenman-duminilcopin-2021 lines 167–187); (1.8), p. 3 (line 111); the sentence after (1.13), p. 4 (line 151). Fröhlich: the paragraph after (33), printed p. 13 (frohlich-1982 lines 263–269). Sokal: §2.3 from p. 334 and Lemma 2.2, p. 337 (sokal-1982 lines 599, 620, 703–710). Simon, Twelve Tales: §3, pp. 23–24, (3.8) (simon-2020-twelve-tales lines 954–970). All support the statements as written.
- Library declarations opened at the pins: Mathlib `MeasureTheory.Measure.tilted`, `tilted_of_not_integrable`, `tilted_const'` (Mathlib/MeasureTheory/Measure/Tilted.lean). The pinned Tau Ceti has no `ReachabilityScheme`: its lattice-field-theory folder holds only `Admissible.lean`.
- Mechanical binder check: `#check @ReachabilityScheme.mk` shows `∀ n, IsProbabilityMeasure (ρ n)` right after `mem`. The probe `ReachabilityScheme d {2 • δ₀} → False` elaborates (`simp` after `mem` and `measure_univ`).
- Automatic checks on this head: the gate passes with every counter at 0. Dependency check: `depcheck: 180 roadmaps, 1076 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against dfa6cec7f469`. Nothing is changed outside the folder except the pull request's own fingerprint record.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 29 `sorry` warnings and nothing else.
- Pull-request text against the head: the title, "What was wrong", "What changes" (field name, place, docstring, four unchanged declarations, one README sentence, no README statement changed) and the fingerprint line all agree with the diff. The one exception is C01. `metadata.toml` (math.MP, no core key) is right for mathematical physics.
- Downstream use: 8.2, 7 clauses: d ≥ 4 → parameter; 𝒞 → 2.2 `griffithsSimonClass` through the coercion of 7.2; convergent scheme → 7.2 `ReachabilityScheme`, `ReachabilityScheme.Converges` (the new field holds automatically for ↑p); J_n ≤ β_c(ρ_n, J^{nn}) → 4.3 `criticalPoint`; reachable field → 7.3 `exists_reachableField`; S_2 with (1.10) → 6.2; Gaussian → Mathlib `ProbabilityTheory.IsGaussianProcess` (6.3).
- Filed text: none found.

Overlap check: searched every roadmap on main and at the open heads for reachability schemes, and read ConstructiveQuantumFieldTheory (open), GibbsSpecificationsGeneralSpinAndPseudolikelihood and GibbsMeasuresAndTheIsingModel (main). The change adds no object. ConstructiveQuantumFieldTheory consumes `ReachabilityScheme` (its two-stage law, needs ConstructiveFieldTheoryPhi4 §§7.1–7.2) for single-site laws, which agrees with the new field. The owner is ConstructiveFieldTheoryPhi4, and nothing is owned twice.

Source independence: changed passages only. 2 passages (the new sentence of 7.2 and the docstring of the new field) were compared with aizenman-duminilcopin-2021 at Definition 1.1, (1.12) and Definition 2.1; nothing is shared beyond the term "probability measure". The largest share is aizenman-duminilcopin-2021, with 52 locators. The diff adds, removes or reorders no layer, so the arrangement was not compared again (earlier result: independent).

Research link: Layers 2–7 are the lattice inputs of the marginal-triviality theorem of Aizenman and Duminil-Copin (2021) and of the d ≥ 5 results of Aizenman (1982) and Fröhlich (1982). Reachability (7.2) is their Definition 1.1. This rests on the README's goals 8.1–8.2 and on aizenman-duminilcopin-2021, Sections 1 and 7.

Scope: mainstream mathematics — the headline targets are lattice inputs of Aizenman–Duminil-Copin, Annals of Mathematics 194 (2021), with the journal reference verified on its arXiv page, and of Sokal, Ann. Inst. H. Poincaré A 37 (1982), verified on Numdam. The change adds no target or source, and no source author matches the pull request's author.

## Not verifiable

- The description says the library's structure has the same field under the same name at a Tau Ceti commit. That commit is not in the pinned Tau Ceti checkout, and the pin has no `ReachabilityScheme`.
- Glimm–Jaffe, Chapter 6 (cited in 7.4) is recorded as uncertified and was not read.

## Source issues

- none

## For the human reviewers

- README lines 13 and 687–713 hand goals 8.1–8.2 to ConstructiveFieldTheoryPhi4PartII. No roadmap of that name is on main, among the open pull requests or in the merge order (checked again at this head).
