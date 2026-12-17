# Review of GeneralTheoryOfProcesses (pull request #6410 at 50b31be)

**Verdict:** accepted

**Summary.** Accepted: the 98 lines changed since the previous review correct the announcing sequences on ℕ and the suprema of announcing sequences, add the measurability and finiteness hypotheses to the statements on uniform integrability, and reflow five signatures; each changed statement was recomputed and holds, and `Suggested.lean` elaborates with `sorry` as its only warning. One small correction is carried (classical statements cited by chapter) and two format notes, none blocking. The five points left to the human reviewers stand as before.

## C01 — Several classical statements are still cited by chapter or without a number

A locator that is a chapter does not let a reader find the statement. He–Wang–Yan is cited as "Chapter 1" for analytic sets and pavings (§1.6, opening), "IV §3" for the accessible and totally inaccessible parts (§1.10), "Chapter II" for optional sampling (§2.1, target 2), "Chapter VIII §2" (§2.4), "Chapter III §4 and Chapter VII" (§2.5) and "Chapter V" for the Doob–Meyer theorem (§3.2, target 3); Diestel–Uhl is cited with no number for closed martingales (§2.2, target 4). The neighbouring citations show the form wanted (He–Wang–Yan 5.28; Beiglböck–Schachermayer–Veliyev Theorem 1.1). Give the theorem numbers for these seven.

## N01 — The Lean file is the formalization's catalogue rather than the headline theorems

Unchanged: 264 declarations, of which 144 are sorried theorems, and the README names in code font several hundred further declarations of the formalization that the file does not declare, so a reader cannot tell a proposed name from a declared one. Every headline is stated and nothing is lost; the file would read as the acceptance test if it kept the headlines and the definitions they need.

## N02 — Sentences addressed to implementers

"**Take code from it.**" in the overview and the instructions of the provenance section describe how to work rather than the mathematics; the provenance section alone would carry them.

## Previous findings

The previous review had no finding; its small corrections and format notes:

- C01 (locators by chapter) — not repaired: "He–Wang–Yan, Chapter V" and the six others stand (C01 above).
- C02 (a name presented as Tau Ceti's) — repaired: "(Tau Ceti `IsClassDL.uniformIntegrable_predictablePart`; then `uniformIntegrable_martingaleSeqTop`, since `M^n_⊤ = S_⊤ − A^n_⊤`)".
- N01 (catalogue) and N03 (sentences to implementers) — not changed (N01, N02 above).
- N02 (the provenance example) — repaired: the example is a fenced block again, opened and closed inside its list item.
- N04 (prefix, long lines) — repaired: §2.2, target 2 reads "`HasRNP.prod`, `.withLpProd`, `.pi`, `.piLp`, `.of_antilipschitzWith`"; no line of `Suggested.lean` exceeds 100 characters.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Overview, Conventions, §1.5: on ℕ, `min(τ − 1, n)` announces `τ` | `τ = 0, 1, 5, ∞`; constant sequence `τ − 1` at `τ = ∞` | `0 ≤ 0`; `0 < 1`; eventually `4 = 5 − 1`; `n < ∞`, `n → ∞`; constant `∞ − 1 = ∞` is not `< ∞` | holds; agrees with §1.5 target 4 | none |
| §1.5 target 2: diagonal maxima announce `sup_i t_i` | ℕ, `u_i(n) = i + n`, `t_i = ∞`; `t_i = i`, `u_i(n) = min(i − 1, n)` | pointwise sup `= ∞`, not `< ∞`; diagonal `max_{i≤n}(i+n) = 2n < ∞`, `→ ∞`; second: `max = n − 1 → ∞ = sup t_i` | holds; counterexample true | none |
| §1.5 last Check: announced time is a stopping time on a dense index with two points | `[0,1]`, `t < 1`, `t = 1`; one-point index | `{τ ≤ t} = ⋂ₙ{σ_n ≤ t}`; `{τ = ⊤} = ⋃ₙ{σ_n = 1} ∈ 𝓕_1`; one point: `σ = ⊥` announces both `⊥` and `⊤` | holds; agrees with target 5 | none |
| §2.3 targets 1–3, 5: measurability and finiteness hypotheses | non-measurable `f` with `‖f‖ = 1`; `P` infinite, `X_n = 1_{[n,n+1]}` on ℝ | norms uniformly integrable, `f` not (Mathlib `UniformIntegrable` requires `AEStronglyMeasurable`); `∫ X_n = 1`, limit `0` | hypotheses needed and now stated | none |
| §2.4 route of target 12 | `P(Ω) = 2` | `E[M_{τ_n} 1_{τ_n ≤ T}] ≤ (1/n) P(τ_n ≤ T) ≤ P(Ω)/n`; `1/n` fails for `P(Ω) > 1` | holds | none |
| §2.6 target 5: integrable at each time | `‖X_t‖ₑ ≤ ⨆_{s≤t} ‖X_s‖ₑ`; `X_t` non-measurable with bounded norm | integrable majorant gives finite integral; `Integrable` also needs a.e. strong measurability | holds with the added hypothesis | none |
| §3.2 target 2 | `M^n_⊤ = S_⊤ − A^n_⊤` | one integrable function minus a uniformly integrable family | holds | none |
| Lean: five reflowed signatures | elaboration at this head | 144 `sorry` warnings, no other message; line breaks only | unchanged statements | none |

The rows of the previous review for untouched statements stand as in that review, of `be55eb2`.

- Source locators checked against the text: 0 new (the changed passages add no locator); the sampled sections that fall in the change are §2.6 and §3.2, both rows above.
- Library declarations opened at the pin: Tau Ceti `IsAnnouncingSequence.iSup` (`TauCeti/Probability/Process/Predictable/StoppingTime.lean`: stated for the finite diagonal maxima, as target 2 now says), `IsClassDL.uniformIntegrable_predictablePart`; no `HasRNP.prod` at the pin (a proposed name); Mathlib `UniformIntegrable` (measurability in the definition).
- Elaboration: `Suggested.lean` elaborates with 144 `sorry` warnings and nothing else; no `set_option`; no `sorry` in a definition.
- Dependency check: `depcheck: 37 roadmaps, 130 edges, 0 problem(s)`. No change outside the four folders of the pull request; since the previous review the pull request also changed `TauCetiRoadmap/SemimartingaleIntegration/README.md`, whose citations of this roadmap (§4.2, announcing sequences) still agree with it.
- The title and description agree with the folder at this head; the change adds or removes no section, headline or supplier.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, §2.2 | BochnerSpaces §7.2 | yes, on main | yes | the Radon–Nikodým property |
| §2.2 | BochnerSpaces §7.5 | yes, on main | yes | universality of `[0,1]` |
| §2.2 | BanachValuedMartingales §4.1 | yes, on main | yes | generated martingales |
| §2.2 | BanachValuedMartingales §4.3 | yes, on main | yes | the Radon–Nikodým criterion |

Overlap check: read StochasticCalculus (on main and as amended at this head), BanachValuedMartingales and LevyItoDecomposition; predictable times, announcing sequences, the section theorems, Doob–Meyer, projections and compensators are shared with StochasticCalculus, whose head states them as the `ℝ≥0` case and cites this roadmap, so this roadmap is the owner at the head (left to the human reviewers below); nothing shared with the other two. No other open pull request changes this folder.

Source independence: changed passages only; 0 passages compared with a source (the changed text is corrections of hypotheses and examples, with no new source statement); largest share Métivier, 37 of 89 source citations; contents not compared with Métivier, whose text and table of contents could not be read; no layer added, removed or reordered.

Research link: the roadmap states the general theory of processes of Dellacherie–Meyer (1978, 1982) and He–Wang–Yan (1992), with the Doob–Meyer proof of Beiglböck–Schachermayer–Veliyev (2012); it is the prerequisite of semimartingale integration (Bichteler–Dellacherie, Itô's formula) in SemimartingaleIntegration. Rests on the README and on the 2012 article.

## Not verifiable

- Métivier 1982, He–Wang–Yan 1992, Jacod–Shiryaev 2003, Dellacherie–Meyer, Bichteler, Karatzas–Shreve, Diestel–Uhl: books with no legal open copy; their locators were not checked, in this round or before.
- The brownian-motion repository and the Mathlib fork commit named in the provenance section were not opened.

Automatic checks set aside as false positives: the phrase "the sections built so far" in the route of §1.7 is mathematics, not a remark about the state of the text; the definitions flagged for choosing their datum (the countable dense set, the Stieltjes measures of bounded-variation functions, the martingale and predictable parts of a local submartingale) are definitions by choice from an existence statement, which is what the README specifies.

## Source issues

- none

## For the human reviewers

- Scope: StochasticCalculus on main owns these objects at time `ℝ≥0`; this pull request makes it a consumer of the new roadmap, while the merge order lists StochasticCalculus before GeneralTheoryOfProcesses.
- Scope: §§0.3, 0.4, 1.3, 1.5, 2.1, 2.6, 2.7 ask to replace declarations of the pinned Tau Ceti (`TauCeti.IsPredictableTime`, `TauCeti.IsAnnouncingSequence`, the `ℝ≥0` files), and §0.3 rebuilds Mathlib's Stieltjes measures without `DenselyOrdered`.
- Licence: `Suggested.lean` (header "Copyright (c) 2026 Rémy Degenne") keeps definitions taken from brownian-motion files that the README's provenance table marks "redo from the mathematics" (co-authored files).
- Licence: the README tells implementers to copy code from brownian-motion and from a Mathlib fork commit (Apache 2.0), with an attribution scheme of its own (section "Implementation provenance").
- Not tested: Métivier 1982, the source with the largest share of the citations (37 of 89), and He–Wang–Yan 1992 (34): neither text nor table of contents could be read, so wording and arrangement were not compared with them.
