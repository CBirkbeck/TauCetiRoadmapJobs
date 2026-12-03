# Review of EquivalenceOfGaussianMeasuresAndInfillAsymptotics (pull request #3450 at b340f28)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 98 lines changed since `a64092b`, and both findings of the previous review are repaired. The lattice theorem of 6.2 now carries the alias hypothesis, in the README, the opening summary and `Suggested.lean`, and it is true in that form (proof sketch and recomputed counterexample below); the measurability control of 6.1 now uses a predictand with positive error. Three small corrections and two format notes remain from the previous review, none blocking. For the humans: Stein (1999) is still unread, and the README now asserts a gap in the proof of his Theorem 10 that could not be set beside the text.

## C01 — `IsMicroergodic` is still declared in `Suggested.lean` with no statement about it, although the microergodicity of `σ²/θ^{2ν}` is statable

The head now says openly that the definition is "an owned definition that only the prose of 7.1 uses" (README line 81 and the module docstring), which removes the surprise but not the gap: the file's only reason for the definition is a target it leaves in prose as "one step from Zhang's theorem". That target is statable at the pins in a few lines (`IsMicroergodic` for `maternLaw ν σ² θ T` on the positive parameters and `σ²/θ^{2ν}`, and its negation for `σ²` and for `θ`). Stating it would give the definition a use; otherwise the definition can live in the README alone.

## C02 — The microergodicity bullet of 7.1 still cites Zhang, p. 253, for a notion Zhang does not use

README line 833 reads "(Zhang, p. 253; Stein, §6.5, p. 177, for the scale)". Zhang's text has no occurrence of "microergodic"; p. 253 says that `σ²α^{2ν}` can be estimated consistently and `α` cannot (Zhang2004 lines 366–376). The statement is a consequence of his Theorem 2, p. 252, as the bullet's own route says: cite Theorem 2 for it, and p. 253 for the remark on estimability.

## C03 — The path-space theorems are still stated for a law picked by choice

`gaussianFieldLaw m K` (`Suggested.lean` line 239) is `Classical.choose` of an existence statement with a Dirac fallback, so 2.4–2.6, 3.3, 4.1, 4.2, 5.2 and Layer 7 speak of a law known only through the target of 2.1, and a user with a concrete Gaussian law must rewrite it first. The statements are true as they stand. Stating them for arbitrary `μ₀`, `μ₁` under `IsGaussianFieldLaw` hypotheses would need neither the choice nor the fallback; would that serve as well?

## N01 — Two references are still incomplete

"(Loève)" in the route of 2.6 (README line 456) has no locator and no entry under References. Stein (2004) now has its DOI; Crossref gives *J. Statist. Plann. Inference* 123 (2004), no. 1, 1–11, which would complete the entry.

## N02 — A Check still names a Lean hypothesis

The negative control of 2.5 (README line 441) says "`hon` excludes this basis"; "orthonormality under the first law excludes it" says the same without the binder name.

## Questions for the author

- 6.2: the README now says that Stein's Theorem 10 assumes `f₁ → 0` at infinity and that his proof asserts `M_δ(F₁, B) → 0` from it. I could not read §3.8. Is the bound of the error fraction by `M_δ(F, B)` Stein's Theorem 9, (49), exactly as the route states it, and does (52)–(53), p. 101, give the polynomial-decay case?
- 3.3, negative control: are the laws of `e^{−|t|}` and `(1 − |t|)₊` on `[0, T]` equivalent at the boundary value `T = 1`? Stein, p. 122 and Exercise 19, unread.
- 3.2, Lévy–Baxter: does Stein's Theorem 1 of §4.2 assume only `K(t) = C − D|t| + o(|t|)` at the origin?

## Previous findings

- R01 — repaired: 6.2 assumes "for every `R`, the alias sums `∑_{j ≠ 0} f₁(ω + (2π/δ) • latticePoint j)` tending to `0` as `δ ↓ 0` uniformly in `‖ω‖ ≤ R`"; Lean `halias` replaces `hzero`; counterexample kept as a Check.
- R02 — repaired: the control takes `H(ω) = e^{iωx}`, `x = δ/2`; `|H − G|² f = (2 − 2G cos(ωx)) f` is nonmeasurable, junk integral `0 < tanh(δ/2)`; the `H = 1` case is explained.
- C01 — repaired: 7.3 reads "for `1 ≤ d ≤ 3`, `ν > 0`, a bounded `T ⊆ ℝ^d` and positive parameters".
- C02 — not repaired: the definition stays, now disclosed as "an owned definition that only the prose of 7.1 uses"; written again as C01.
- C03 — not repaired: line 833 still "(Zhang, p. 253; …)"; written again as C02.
- C04 — not repaired (it was an offer): `gaussianFieldLaw` unchanged; written again as C03.
- N01 — partly repaired: Stein (2004) has a DOI; "(Loève)" unchanged; written again as N01.
- N02 — not repaired: "`hon` excludes this basis" unchanged; written again as N02.
- N03 — repaired: 7.3 states "`E₁e₁²/E₀e₀²` is `1.9729`, `1.9996`, `2.0000` at `n = 5, 33, 513`".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.2 `lattice_misspecified_asymptotics` with `halias` | Proof on a ball `B`, `2π/δ > 2R`; `d = 0`; exponential density | `f₀e₀ = −∑_{l≠0} f_l e_l` gives `f₀|e₀|² ≤ η·(rest)`, `η = alias/f₁ → 0`; (56) from (54), (55), optimality; `d = 0`: all `E = 0`, vacuous; `δ^α ∑|j|^{−α} → 0` | true as stated | none |
| 6.2 alias control (new Check) | `i = 1…7`, closed-form alias sums and truncation `|j| ≤ 10⁶` | `1.39696, 1.41618, 1.42499, 1.42247, 1.42904, 1.43353, 1.43552`; `π₀ ≤ 0.49812…0.5`; alias sum `≥ 1` at `δᵢ` | Check reproduces; `halias` fails, ratio `≥ 4/3`, `c = 1` | none |
| 6.2 summary bullet and docstring | hypotheses against Lean binders | `hlim`, `hcomp`, `hbdd`, `halias`; `hzero` gone; comparability gives both densities the lower bound and the alias decay | agree | none |
| 6.1 measurability control (changed Check) | `H = e^{iωδ/2}`, `G = ±1` nonmeasurable; `H = 1` | `|H − G|² = 2 − 2G cos(ωδ/2)`; `G` recovered where `cos·f ≠ 0`; minimal error `(1 − e^{−δ})/(1 + e^{−δ}) = tanh(δ/2) > 0`; `H = 1`: `0 ≤ 0` | sound | none |
| 7.3 `tendsto_tvDist_condDistrib_maternLaw` (prose) | prose against binders `hd₁`, `hd₃`, `hν`, `hT` | all four now in the sentence; control ratio `1.973, 1.9996, 2.0000` (previous computation) | agree | none |
| `IsMicroergodic` (3.1, cited by changed text) | constant `h`; identity | vacuous for constants; identity iff distinct parameters orthogonal | definition sound, unused | C01 |

The rows of the untouched statements stand as in the previous review, of `a64092b`.

- Source locators checked against the text: 0 new (the changed passages cite Stein §3.8, unreadable); Zhang p. 253 re-read for C02; Stein (2004) bibliographic data checked through Crossref (vol. 123, pp. 1–11).
- Library declarations opened at the pins: none new; the changed statement uses `ENNReal.ofReal`, `tsum` over a subtype and `iSup` only.
- Cross-roadmap citations: unchanged by the diff; the citation resolver reports none missing.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no file changed outside the folder.
- Automatic checks: all pass except the note that `gaussianFieldLaw` is defined by choice, which is real and is C03.
- Elaboration of `Suggested.lean`: 26 `sorry` warnings, no error. One-tactic probe (`simp`, `rfl`, `infer_instance`) on the changed theorem: none closes. Its elaborated type has `halias` and no `hzero`, as the README states.
- Pull request text: title and description read against the head; the alias hypothesis, the 26 named headlines and `IsMicroergodic` are described as they are; nothing to correct.

Overlap check: read SpatialLinearPredictionAndLikelihood, BayesianInverseProblemsAndGaussianPriors, GaussianMarkovRandomFieldsAndTheSPDELink, PointProcessLikelihood, GaussianFieldsSupremaAndExcursions, SecondOrderRandomFields, MathematicalStatisticsNonparametric (previous review; lists unchanged but for SpatialCoxAndClusterProcesses, searched this round for infill, microergodicity and alias sums: none); nothing shared.

Source independence: changed passages only; 0 passages compared with a source, since the changed text cites only Stein (1999) §3.8, not readable, and the counterexample and alias hypothesis are not from a source; largest share Stein (1999), 33 of 52 locators, text and table of contents not readable; no layer added, removed or reordered.

Research link: Layers 2–5 and 7 state the equivalence and fixed-domain results of Stein (1999) and Zhang (2004), Theorems 2–3, which the infill-asymptotics literature (Ying 1991, named in Zhang p. 253 and the README's boundary list) builds on; rests on the README and Zhang2004.

## Not verifiable

- Stein (1999): paywalled, no legal copy; the new sentences on the hypotheses and proof of Theorem 10, on Theorem 9, (49), and on (52)–(53), p. 101, are unread, as are the other Stein locators.
- Handbook of Spatial Statistics, ch. 6: unread, as before.
- Stein (2004), Theorem A.1: read only as Zhang quotes it.

## Source issues

- none

## For the human reviewers

- **Not tested.** Stein (1999) carries 33 of the README's 52 source locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
- **Not tested.** The README (6.2) and the description now say that the proof of Stein's Theorem 10, p. 102, has a gap; the counterexample is verified, the reading of Stein's hypotheses is not.
- **Not tested.** The Handbook chapter (source of 5.2) could not be read.
- **Licence.** Zhang (2004) was read from the author's page at Purdue University, not from the publisher.
- **Licence.** The README says the author's repository lean-MSSS (Apache-2.0) proves the target of 1.1 "under the same name"; the repository was not opened.
