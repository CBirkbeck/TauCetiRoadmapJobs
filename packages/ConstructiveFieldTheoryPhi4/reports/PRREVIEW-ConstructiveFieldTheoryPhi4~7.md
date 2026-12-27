# Review of ConstructiveFieldTheoryPhi4 (pull request #9555 at 8ad0c28)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `dfa6cec`. The new field `isProbabilityMeasure_ρ` of `ReachabilityScheme` and the new sentence of 7.2 were checked against the Conventions, the definitions of the Gibbs measures in `Suggested.lean`, Mathlib's `Measure.tilted`, the source's Definition 1.1 and every passage that uses 7.2 (7.3, 7.4, 8.1, 8.2): the field is correct, excludes exactly the rescaled measures the description names, and leaves every dependent statement true. The `strengthened` record for 7.2 is the right kind. Accepted: no findings, one small correction to the description and one format note on untouched text, neither blocking. One point for the human reviewers: ConstructiveFieldTheoryPhi4PartII, named as owner of 8.1 and 8.2, does not exist.

## C01 — The description says the old structure admitted every positive multiple c·ρ of a probability measure, but it admitted only multiples of measures that themselves admit a scheme

A reader of the description would conclude that the old structure was inhabited for every class {c·ρ}. The sentence "The same happens for every `c • ρ` with `ρ` a probability measure and `0 < c < ∞`, `c ≠ 1`" is too broad. Mathlib's `Measure.tilted` divides the density by the integral of the weight, so the box Gibbs measure of c·ρ equals that of ρ, and the old fields hold for c·ρ exactly when they hold for ρ. They fail for the standard Cauchy law: at J_n = 0 the Gibbs measure is the product of Cauchy laws and φ_x² is not integrable; at J_n > 0 (a box with R ≥ 1 has a bond when d ≥ 1) the weight `exp(J_n φ_xφ_y)` is not integrable, so the tilt is the zero measure. The 7.2 Check on the Cauchy law says the same. A true sentence: "The same happens for every `c • ρ`, `0 < c < ∞`, `c ≠ 1`, where ρ is a probability measure from which a scheme can be built (ρ_I, for instance)." The roadmap's text is not affected.

## N01 — Untouched text: README line 11 says the last part "follows" a source

"The last part follows Aizenman and Duminil-Copin" reads as a statement about the plan's arrangement, while what is meant is that the notion of a reachable field is theirs. A separate pull request could write "The notion of a reachable random field is Aizenman and Duminil-Copin's".

## Verified sound

Previous findings: none (the earlier review, of this same head, had no finding). Its small correction is C01 above, checked again. Of its two format notes on untouched text, the first is N01; the second (a dictionary to another roadmap's Ising energy) was not examined again and is not raised.

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 7.2 `ReachabilityScheme` with the new field | ρ_n = 2·δ₀, 𝒞 = {2·δ₀}, box of N sites | Old fields: product 2^N·δ₀, weight integral 2^N, density 1/2^N, tilt δ₀, φ_x² ≡ 0 integrable: all hold. New field: (2·δ₀)(ℝ) = 2 ≠ 1 | excluded; Lean probe `ReachabilityScheme d {2 • δ₀} → False` elaborates |
| What the new field adds | ρ = 0; ρ = Lebesgue, J = 0; ρ = c·p | Tilt of 0 is 0; ∫1 d(Leb^N) = ∞ so `tilted_of_not_integrable` gives 0; c·p: weight integral c^N·Z_p, density scaled by c^{−N}, tilt equal to that of p | only finite multiples c·p, c ≠ 1, newly excluded; no law of a genuine scheme is lost |
| Non-vacuity | ρ_n = ρ_I, J_n = 0, L_n = n+1, R_{n,k} = n+1+k | ρ_I(ℝ) = ½+½ = 1; Gibbs measure ρ_I^{⊗V}, mass 1; ⟨φ_x²⟩ = 1; L_n ≤ R_{n,k}, both → ∞ | inhabited |
| New README sentence ("never occurs in a scheme") | member 2·δ₀ of 𝒞 = {δ₀, 2·δ₀} | ρ_n = 2·δ₀ violates the field (mass 2); ρ_n = δ₀ allowed (mass 1) | true |
| 7.2 API: monotone in 𝒞; Checks | 𝒞 ⊆ 𝒞′; {δ₀}; Cauchy at J = 0 | `mem` weakens, the new field does not mention 𝒞; δ₀: Σ = 0, T ≡ 0; Cauchy: Z = 1, E[φ²] = ∞ | hold |
| 8.2, 𝒞 the coercion image of `griffithsSimonClass` (cites 7.2) | ρ = ↑p | `IsProbabilityMeasure ↑p` by instance (Lean probe: `obtain ⟨p, -, rfl⟩`, `infer_instance`) | schemes of 8.2 unchanged |
| 8.1 class (cites 7.2) | ρ_{λ,b}, λ > 0; ρ_I | tilt of Lebesgue with integrable weight has mass 1; ρ_I mass 1 | unchanged |
| 7.3 `exists_reachableField` (cites 7.2) | Check (δ₀+δ₁)/2 | mass ½+½ = 1; the theorem takes a scheme as hypothesis, so it only gains a hypothesis | holds |
| 7.4 `gff_reachable` (sampled; needs 7.2) | b_n = −(d + m²/(2L²)) | γ_b = N(0, 1/(2\|b\|)), 2\|b\| = 2d + m²/L², the Lean variance `(2d + m²/L²)⁻¹`; Gaussian of positive variance has mass 1 | Gaussian class consists of probability measures; consistent |
| 7.1 (sampled) `rescaledField`, `blockSecondMoment` | against the source's (1.14), (1.15) | T = Σ^{−1/2} Σ f(x/L)φ_x; Σ_L second moment of the block sum: same on both sides | agree; untouched |
| Fingerprint of 7.2, recorded `strengthened` | old and new structure | new type has one more Prop field; 2·δ₀ scheme is a member of the old, not of the new | not a rewording; kind is right |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.2 | none | — | — | its *Needs:* (1.1; 6.1; 7.1; Mathlib `MeasureTheory.ProbabilityMeasure`; 1.2; 1.5) cites no other roadmap |

- Source locators checked against the text: 6. Aizenman–Duminil-Copin Definition 1.1 and footnote 2, printed p. 4 (aizenman-duminilcopin-2021 lines 167–187); (1.8), p. 3 (line 111); the sentence after (1.13), p. 4 (line 151); (1.14)–(1.15) (lines 159–166). Fröhlich, the paragraph after (33), printed p. 13 (frohlich-1982 lines 263–269). Sokal, Lemma 2.2, p. 337 (sokal-1982 lines 703–710). Each supports the statement as written. The other sampled sections lie in untouched text the change does not affect.
- Library declarations opened at the pins: Mathlib `MeasureTheory.Measure.tilted` and `tilted_of_not_integrable` (Mathlib/MeasureTheory/Measure/Tilted.lean). The pinned Tau Ceti has no `ReachabilityScheme`.
- Cross-roadmap citations resolved: RelativisticQuantumFieldTheory §7.1 and §7.3 (cited by 7.4) exist on main under those ids.
- Binder check: `#check @ReachabilityScheme.mk` on a scratch copy shows `∀ n, IsProbabilityMeasure (ρ n)` directly after `mem`; the other declarations of the file are unchanged. No theorem is added, so the one-tactic probe has nothing new to test.
- Automatic checks: all passed. Dependency check: `depcheck: 180 roadmaps, 1076 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against dfa6cec7f469 (CYCLE, UNRESOLVED and HELD block)`. Nothing changes outside the folder except the pull request's own fingerprint record.
- Elaboration: `lake env lean` on `Suggested.lean` gives 29 `sorry` warnings and nothing else; no `set_option`, no sorry'd data.
- Pull-request text against the head: title, "What was wrong", "What changes" (field name, its place after `mem`, the docstring, the four unchanged declarations, one README sentence) and the fingerprint line agree with the diff, C01 aside. Merge-base README against head: no layer or item removed or renumbered.
- Downstream use: 8.2, 7 clauses: d ≥ 4 → parameter; 𝒞 → 2.2 `griffithsSimonClass` through the coercion of 7.2; convergent scheme → 7.2 `ReachabilityScheme`, `ReachabilityScheme.Converges` (new field automatic for ↑p); J_n ≤ β_c → 4.3; reachable field → 7.3 `exists_reachableField`; S_2 with (1.10) → 6.2; Gaussian → 6.3/6.4.
- Filed text: none found.

Overlap check: read ConstructiveQuantumFieldTheory (open), GibbsMeasuresAndTheIsingModel and GibbsSpecificationsGeneralSpinAndPseudolikelihood (main), and searched every roadmap on main and at the open heads for reachability schemes; the change adds no object. ConstructiveQuantumFieldTheory consumes this roadmap's `ReachabilityScheme` and declares none; the owner is ConstructiveFieldTheoryPhi4, and nothing is shared.

Source independence: changed passages only. 2 passages (the new sentence of 7.2, the docstring of the new field) compared with 1 source, aizenman-duminilcopin-2021 at Definition 1.1 and (1.11)–(1.12); none shared beyond the term "probability measure". Largest share of locators: aizenman-duminilcopin-2021. The diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layers 2–7 are the lattice inputs of the marginal-triviality theorem of Aizenman and Duminil-Copin (2021) and of the d ≥ 5 results of Aizenman (1982) and Fröhlich (1982); reachability (7.2) is their Definition 1.1. Rests on the README's goals 8.1–8.2 and on aizenman-duminilcopin-2021, Sections 1 and 7.

Scope: mainstream mathematics — the headline targets are lattice inputs of Aizenman–Duminil-Copin, Annals of Mathematics 194 (2021), with the journal reference verified on its arXiv page, and of Sokal, Ann. Inst. H. Poincaré A 37 (1982), verified on Numdam. The change adds no target or source, and no source author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's statement that the library's structure has the same field under the same name at a later Tau Ceti commit: that commit is not the pinned one, and the pinned Tau Ceti has no `ReachabilityScheme`.
- Glimm–Jaffe, Chapter 6 (cited in 7.4, untouched) is recorded as uncertified and was not read.

## Source issues

- none

## For the human reviewers

- The README's "Downstream consumers" and 8.1–8.2 (untouched) hand the two triviality goals to ConstructiveFieldTheoryPhi4PartII. No roadmap of that name is on main, among the open pull requests or in the merge order.
