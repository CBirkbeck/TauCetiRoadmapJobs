# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #4856 at 146eab3)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `0383a67`, so this round read the pull request's title and description against this head, and the one cited supplier section that changed in the meantime (GL2AutomorphicRepresentationsAndTransfer §R16.2.15, whose statement is the same and still covers what this roadmap takes from it). The description now states the new supplier AnalyticNumberTheoryPartII §5.3g and the three places where this README conflicts with #5059, and both agree with the head; there is no finding. There are one small correction and three format notes, none blocking, and nothing for a human to decide.

## C01 — Ten supplier contracts of this roadmap are still declared as gaps, as on `main`

A reader of §§8.5 and 10.5, of the Layer 8 and Layer 10 dependencies and of the Exact supplier contracts finds ten statements that no roadmap states: each is a `gap:` token with a line "What … must provide". They are on `main` and this pull request does not touch them, so they do not block. They are: five on SmoothRepresentationsOfLocalGroups (the smooth balanced tensor, its Tor spectral sequence with residual actions, the firm centre enrichment, transpose invariance of central distributions, the twisted spherical centre; README lines 1449–1457), four on FunctionFieldArithmetic (determinant pushforward, `SL₂(A) ⊆ ⟨U(A), GL₂(F)⟩`, automorphicity of Eisenstein constituents, a rational theta characteristic; lines 1479–1485) and one on EnhancedDerivedSheaves (the ordinary presentable linear tensor; line 1507).

The repair is the same as for the six this pull request closed: state each in its supplier as a new section at the end of the layer whose subject it is and cite it, or state it in this roadmap if it is special to it. The head of #5059 already replaces the four FunctionFieldArithmetic tokens in this README by citations (for example FunctionFieldArithmetic §7.7 for the Eisenstein constituents), so after that pull request six remain, on SmoothRepresentationsOfLocalGroups and EnhancedDerivedSheaves.

## N01 — AnalyticNumberTheoryPartII has no supplier subsection of its own

In the Exact supplier contracts, what is taken from AnalyticNumberTheoryPartII §5.3g is stated inside the subsection for AutomorphicLFunctionsAndLocalFactors (line 1463), so a reader who scans the `### From …` headings for the suppliers does not find it. A short subsection of its own, or a sentence in the existing one naming it as a second supplier, would fix this.

## N02 — Untouched text: the README's source citations carry line numbers of a private text extraction

In `README.md`, parenthetical citations on 64 lines add a reference such as "Dor23 line 491" after the source's own locator (for example at lines 49, 713 and 1517). A reader of the published paper cannot find these. The theorem, section and printed-page locators beside them suffice, so the line references can be dropped. This text is on `main`.

## N03 — The description quotes an earlier title of #5059

The bullet on #5059 calls it "Close 26 declared supplier gaps of the Shimura variety, modular curve and function-field roadmaps"; its title is now "Close 27 declared supplier gaps, mostly of the Shimura variety, modular curve and function-field roadmaps". The number identifies it; dropping the quoted title would keep the bullet from going stale again.

## Previous findings

The review of `0383a67` had no finding. Its other remarks:

- C01 — repaired: the description's bullet "A supplier new to ExoticMonoidalStructuresAndAbstractAutomorphicity" names AnalyticNumberTheoryPartII §5.3g and the *Needs:* lines of §§0.4, 1.1, 4.2 and 6.1, Layers 0, 1, 4, 6 and the contract; all found at this head.
- N01 — not repaired: line 1463 still states the §5.3g contract under `### From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors`; repeated above as N01.
- N02 — not repaired: 64 lines still carry "Dor23 line N"-style references; repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| GL2AutomorphicRepresentationsAndTransfer §R16.2.15 (cited by §§1.2–1.4, 5.2, 5.5, 10.5; route, *Needs* and source line changed since `0383a67`) | unramified principal series, α≠β and α=β; St | φ(ϖᵐ)=q^(−m/2)(α^(m+1)−β^(m+1))/(α−β): 1, q^(−1/2)(α+β), q⁻¹(α²+αβ+β²); recursion roots q^(−1/2)α, q^(−1/2)β; α=β: (m+1)rᵐ, one Jordan block; St: \|a\|=δ_B | statement unchanged; boundary dimensions 2, 1, 0 as this roadmap uses | none |
| §10.5 *Needs* line against the description's #5059 bullet | three-way merge of this head, the merge base `b1afaa5` and the #5059 head `b60c94b` | 3 conflict hunks: the *Needs* line of §10.5, the Layer 10 dependencies, one Scope and ownership paragraph; this side R16.2.14, R16.2.15, AL.3.4.4; other side FunctionFieldArithmetic §7.7 | as the description says | none |
| Description bullet on the new supplier | grep of the head for AnalyticNumberTheoryPartII | lines 135 (§0.4), 159 (Layer 0), 187 (§1.1), 250 (Layer 1), 541 (§4.2), 565 (Layer 4), 730 (§6.1), 819 (Layer 6), 1463 (contract): 9 of 9 | as the description says | none |
| Description counts for this folder | diff of the folder against the merge base | 32 lines replaced by 32; 16 `gap:` slugs at the base, 10 at the head, 6 closed; 0 headings, 0 Lean declarations changed; pull request: 37 READMEs, 4 Lean files | "README files (37) and four Lean files" holds | none |

The rows of the previous review for untouched statements stand as in the previous review, of `0383a67`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§1.2–1.4, 5.2, 5.5, 10.5 | GL2AutomorphicRepresentationsAndTransfer §R16.2.15 | yes, at this head | yes: Kirillov realization and Jacquet boundary for every generic π over any nonarchimedean F | statement unchanged since `0383a67`; route sentence, an AL.2.2 item in *Needs* and a source line added |
| §10.5 | GL2AutomorphicRepresentationsAndTransfer §R16.2.14 | yes | yes | unchanged since `0383a67` |
| §§0.4, 1.1, 4.2, 6.1 | AutomorphicLFunctionsAndLocalFactors AL.0.3.8; AnalyticNumberTheoryPartII §5.3g | yes | yes | unchanged since `0383a67` |
| Layer 10, Scope and ownership | AutomorphicLFunctionsAndLocalFactors AL.3.4.4 | yes | yes | unchanged since `0383a67` |

- Folder change since `0383a67`: 0 lines. Seeded sample: no sampled target lies in a changed passage; the previous review's sample rows stand.
- Supplier sections cited here and changed since `0383a67`: 1 (R16.2.15); AL.0.3.8, AL.0.3.9, AL.2.4.2, AL.3.4.4, R16.2.14 and §5.3g are unchanged.
- Source locators checked against the text this round: 0 (no passage changed).
- Library declarations opened: none; `Suggested.lean` declares nothing and is unchanged.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 34 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with no output.
- The pull request changes 41 files, all inside its own 37 roadmap folders.
- Downstream-use check not run: incremental re-review.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors; the one shared object is the isomorphism class of the weighted torus module S(F × F×), owned by AutomorphicLFunctionsAndLocalFactors AL.0.3.9 and imported in §6.1. #5059 changes this README and its head conflicts with this one in three places; the description states them and the order (the second to merge keeps both edits). The new ids AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 and EndoscopicTransferAndUnitaryTraceComparison §2.17 that other open pull requests also add are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share Dor23, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 0–5 and 7–9 state the main theorems of Dor, Forum Math. Pi 11 (2023) (Dor23 Theorems 2.2 and 3.52, §4); Layers 6 and 10 those of Dor's 2021 preprint on global parabolic induction. Rests on the README's summary and references and on Dor23 and Dor21 as read.

## Not verifiable

- Arm67, recorded as paywalled and cited by locator only; nothing changed in the theta-characteristic contract that rests on it.
- The source line added to R16.2.15 ([jl70-ubc] Proposition 2.9 and Theorem 2.13) belongs to the supplier's own review and was not opened here.
- The description's totals for the whole pull request (58 gaps, 55 units, 12 suppliers, 26 consumers) were not recounted; only what it says of this folder was checked. The description is longer than the quoted part; of the rest, only the bullet on #5059 was read.

Automatic checks set aside as false positives: a run of the checks on this folder alone reports the pull request's other 36 roadmap folders as changes outside the folder; they are the pull request's own folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- none
