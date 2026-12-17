# Review of EntropySpeedAndLiouvillePropertyOfRandomWalks (pull request #6619 at a7eeb70)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 97 lines changed since `3554240` found no finding. The rewritten route of 5.1 (lazy halving) is correct step by step and every input it uses is now a named declaration that exists at the pins with hypotheses covering the use; the two small corrections and two format notes of the previous review are all repaired, and no repair introduced a new problem. There are no small corrections and no format notes. The three points left for the human reviewers stand unchanged.

## Previous findings

The previous review had no finding (no P1 or P2); its two small corrections and two format notes are accounted for here.

- C01 — repaired: the first Check of 3.2 now opens "Free group of rank `k ≥ 2`, free generators", so the denominator `2k − 2` is nonzero; values `5`, `17` recomputed.
- C02 — repaired: the *Needs* line of 5.1 names the five Mathlib and six Tau Ceti declarations the route uses, and the route derives both mixture bounds from the chain rule, the coarsening bound and the pair bound.
- N01 — repaired: the counts ("sixteen theorems", "eleven of the thirteen") are gone from "How to read the build", from "Scope and ownership" and from the module docstring; the two credits remain.
- N02 — repaired: both docstrings now say the definition "is meant for a countable space with measurable singletons, where every function is measurable".

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 5.1 route, mixture formula | Pascal step `n = 1 → 2`; `μ = δ₁` on `ℤ` | `w₁ = (1/2 + 1/2)/2 = 1/2`; `μ̃^{*2}` has masses `1/4, 1/2, 1/4` on `0, 1, 2` | sound; uses left recursion, `δ₁ ∗ ν = ν`, additivity, scalars: all cited |
| 5.1 route, entropy bounds | `μ = δ₁` on `ℤ`, `n = 2`; rank-2 simple walk, `n = 1` | `0 ≤ (3/2) log 2 = 1.0397 ≤ log 3 = 1.0986`; `(1/2) log 4 = 0.6931 ≤ log 4 = 1.3863 ≤ 0.6931 + log 2` (equality) | sound; `H(w)` finite is what allows cancelling |
| 5.1 route, `H(w) ≤ log (n + 1)` | log-sum with `a = w`, `b ≡ 1` | left side `1 · log (1/(n + 1))`, right side `Σ wⱼ log wⱼ = −H(w)` | sound |
| 5.1 route, limit `h/2` | split at fixed `J` | tail within `ε/2` of `h Σ_{j ≥ J} wⱼ j/n → h/2`; head `≤ J H(μ) P(Bₙ < J)/n → 0`; `log (n + 1)/n → 0` | sound for `H(μ) < ∞` |
| 5.1 speed, general length | `ℓ ≡ 1`; `μ = δ₁`, `ℓ = |·|` on `ℤ` | `ℓ ≡ 1`: `l = inf 1/n = 0`, `j = 0` term `2^{−n}/n → 0`, `l̃ = 0`; `E|X̃₂| = 0/4 + 1/2 + 2/4 = 1`, `l̃ = 1/2` | sound; Lean statement (nonnegative, subadditive, integrable) agrees |
| 3.2 Check, ball sizes | `k = 2`, `n = 1, 2`; `k = 3`, `n = 1` | `1 + 4·2/2 = 5`, `1 + 4·8/2 = 17`; `1 + 6·4/4 = 7`; `log (4/3) = 0.2877 ≤ (1/2) log 3 = 0.5493`; `log (9/5) = 0.5878 ≤ (2/3) log 5 = 1.0730` | sound for `k ≥ 2` as now stated |
| Conventions, infinite ball | `growth` in `Suggested.lean` | `{g | wordLength g ≤ n}.ncard`; Mathlib `Set.Infinite.ncard` gives `0`; `Real.log 0 = 0` | sound; the new wording is the exact one (an infinite family may have finite balls) |
| Summary, Karlsson–Ledrappier equivalences | README 5.3 and `tfae_walkSpeed_pos_of_symmetric` | Lean carries `[Finite ι]`, irreducibility, symmetry, integrable word length: the four hypotheses the Summary now names | Summary agrees with 5.3 and Lean |
| Scope, "Layer 4 … as in Lyons–Peres" | LP Proposition 14.12, p. 478 | stated there for a Markov chain on a countable state space, irreducibility assumed only for the isometry | true |

The rows for the untouched statements stand as in the previous review, of `3554240`.

- Source locators checked against the text: 2 (Lyons–Peres Proposition 14.12, p. 478, LP line 24261; Lemma 14.19 and its proof, p. 481, LP lines 24441–24449), read in the authors' version of 19 August 2026.
- Library declarations opened at the pins: 12 of 12 newly cited. Mathlib: `MeasureTheory.Measure.dirac_one_mconv`, `add_mconv`, `mconv_add`, `mconv_smul_left` (`Mathlib/MeasureTheory/Group/Convolution.lean`), `mconv_smul_right` (`Mathlib/MeasureTheory/Measure/WithDensity.lean`), `Set.Infinite.ncard`. Tau Ceti: `MeasureTheory.Measure.mconvolutionPower_succ'`, `mconvolutionPower_one` (`TauCeti/MeasureTheory/Group/Convolution/Power.lean`), `TauCeti.countablePartitionEntropy_id_compProd` (`TauCeti/InformationTheory/PartitionEntropy/CompProd.lean`; countable source and target with measurable singletons, probability measure, Markov kernel), `countablePartitionEntropy_comp_le`, `countablePartitionEntropy_pair_le_add` (`TauCeti/InformationTheory/PartitionEntropy.lean`), `TauCeti.sum_mul_log_div_le` (`TauCeti/Analysis/MeanInequalities/LogSum.lean`). Files and statements agree with the contracts as written.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else. The diff changes two docstrings and one sentence of the module docstring; no statement changed, so the signatures and the one-tactic probe stand as before.
- Dependency check: `depcheck: 38 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. Nothing changes outside the folder against the merge base.
- Pull request text read against this head: no sentence is contradicted (its counts of theorems and sections are still true of the file), and the change removes no section, declaration or supplier.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (reworded bullet) | KestenAmenabilityAndSpectralRadius §1.2, §3.1, "Not treated here" | yes, on main | yes | §1.2 and §3.1 exist under those numbers; its scope lists the speed of the walk as not treated |

The changed section 5.1 cites no other roadmap; its inputs are §2.1, §3.1 and pinned declarations.

Overlap check: read KestenAmenabilityAndSpectralRadius, SubadditiveAndMultiplicativeErgodicTheorems, KestenStigumAndCriticalBranching (scope unchanged since the previous review, and the diff adds no object); spectral radius → KestenAmenabilityAndSpectralRadius (cited); Kingman's theorem → SubadditiveAndMultiplicativeErgodicTheorems (cited); nothing else shared.

Source independence: changed passages only: 3 passages compared with 1 source (the two paragraphs of the new route of 5.1 against the proof of LP Lemma 14.19, the scope sentence against LP Proposition 14.12), none shared: the route argues through a law on `ℕ × Γ` and the chain rule, the source through a time-changed chain and conditional entropy; largest share LP, 20 of 20 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the entropy criterion of Kaimanovich–Vershik (1983) and Derriennic (1980), Avez's bounds (1972, 1976), Guivarc'h's inequality (1980) and the Karlsson–Ledrappier theorem (2007), as presented in Lyons–Peres (2016), Chapter 14; rests on the README's references and on LP §§14.1–14.2 and its notes.

## Not verifiable

- Avez 1972 and 1976, Derriennic 1980, Guivarc'h 1980, Kaimanovich–Vershik 1983, Karlsson–Ledrappier 2007: cited through Lyons–Peres only; not opened (unchanged by this diff).
- The outside formalizations named under "Prior formalization" were not opened in this round; the change does not touch them.

## Source issues

- none

## For the human reviewers

- Not tested against a second source: all 20 locators are to Lyons–Peres, *Probability on Trees and Networks* (authors' corrected version of 19 August 2026); the six primary papers in the references are cited through it and were not read.
- Licence: the README says `growth` (`Suggested.lean`, 3.2) is the same function as `Group.Generators.growth` of facebookresearch/atlas-lean, and `HasLiouvilleProperty` shares its name with PaperLib's `ProbabilityTheory.HasLiouvilleProperty` (google-deepmind/formal-papers); neither file was compared.
- The README has a "Prior formalization" section naming outside repositories and credits 3.1 to PaperLib; whether a roadmap carries such a section is a policy decision.
