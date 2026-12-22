# Review of RankAndOrderOfVanishing (pull request #7620 at 8f1df4a)
**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the review of `8f1df4a`, which accepted it; this round read the pull request's title and description against the head. The dependency list, the layer-by-layer account and the validation lines agree with the head. One small correction: the summary block that opens the description presents the roadmap as the first of a series whose later roadmaps are to treat the manuscript's arguments for the two joint statements, while the README names no such series and says that no roadmap plans those proofs. No format notes; the licence question and the note on what 6.3 (b) rests on stay with the human reviewers.

## C01 — The description's summary block announces later roadmaps for the proofs of the joint statements, which the README says no roadmap plans

A reader of the description expects a series that will supply the two joint statements, and so reads the conditional rank equality as a step of a planned proof. The block opens "First of the roadmaps adapting the argument of OpenAI's unrefereed manuscript OAI26BSD" and its second paragraph says "Later roadmaps of the series are to treat the manuscript's arguments for the two joint statements, and consume the statements fixed here." The README at this head names no series and no later roadmap, and its *Scope and ownership* says the opposite (line 928): "Not planned in any roadmap: proofs of the two joint statements", adding that the manuscript's proofs are neither restated nor relied on. The roadmaps that do cite this one at their open heads (ZerosOfEllipticLFunctions for 2.2, 5.1 and 5.2; PressureLawsAndTaggedPackets for 4.1) use its statements and do not plan those proofs either.

The smallest change is in the block alone. Its first sentence could begin "For elliptic curves over ℚ, this roadmap fixes the statements of the rank part of the Birch–Swinnerton-Dyer conjecture in the two exact forms of OpenAI's unrefereed manuscript OAI26BSD and its formal library, and reduces the rank equality to two joint statements." The paragraph **Why Tau Ceti wants it.** could drop its first sentence and end "No roadmap plans proofs of the two joint statements." If a series is in fact planned, the other repair is one sentence in the README's *Downstream consumers* naming it, with line 928 brought into line; the block then follows the README.

## Previous findings

- none: the previous report, of `8f1df4a`, has no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed (README / mine) | Result | Change |
|---|---|---|---|---|
| 4.1 prime count, as the description quotes it: `abs(θ(y) − y) ≤ C y^σ (1 + log y)²` on `[1, ∞)` | y = 1; y = 2, σ = 1/2; the variant with `log² y` | y = 1: abs(0 − 1) = 1 ≤ C, variant gives 1 ≤ 0; y = 2: 2 − 0.6931 = 1.3069 against 1.4142 × 1.6931² C = 4.054 C | holds; description agrees with 4.1 | none |
| 1.2 bridge, as the summary block states it | ζ at 0; η(s) = (1 − 2^(1−s))ζ(s) at 1 and at 1 + 2πi/log 2; prime zeta at 2 | ζ(0) = −1/2: order 0 on all three; η(1) = log 2: order 0; second point: order 1 (ζ ≠ 0 on Re s = 1); prime zeta: convex reading 0, no meromorphic continuation | holds; block's "same order" reads with a meromorphic continuation given | none |
| 4.1 (c) and the description's dependency sentence | main; head of #3027 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 *The Riemann hypothesis* on both; RiemannHypothesisStatementsAndConsequences §§9.2, 9.9 on both, same titles | holds | none |

The rows for the untouched statements stand as in the previous review, of `8f1df4a`.

No section of the folder changed, so the table of supplier citations of changed sections has no row; the fifteen citations stand as resolved in the previous review, and the three of 4.1 were resolved again on main and at the head of #3027.

- Description checked sentence by sentence against the head: 3 paragraphs of the summary block, 14 sentences of prose, the dependency list (6 roadmaps, 14 section or layer ids, all on main under their names; RiemannHypothesisStatementsAndConsequences and GeneralizedRiemannHypothesisFromWindowBounds are nested under RiemannHypothesisForDirichletLFunctions), the title. One sentence pair the head contradicts (C01).
- The description's "also kept at the head of #3027": §5.2 and §§9.2, 9.9 found there under unchanged headings.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Dependency check: `depcheck: 79 roadmaps, 292 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7aa8c96fd2d4`. No file changes outside the folder; the folder's four commits change nothing else.
- Elaboration: `lake env lean` on `Suggested.lean`, 7 `sorry` warnings and nothing else; no fingerprint of a unit on main changes.
- Filed text: none found.

Overlap check: read ZerosOfEllipticLFunctions (#7622), EllipticCurveModularity (main), CMRankZeroConverse (main), RiemannHypothesisStatementsAndConsequences (main, #3027). The L-functions of `E`, the zero-free statement and its equivalence (2.2, 5.1, 5.2): owner here, cited by ZerosOfEllipticLFunctions by section; entire continuation: EllipticCurveModularity Layer R29.6, cited; prime counts for large `y`: RiemannHypothesisStatementsAndConsequences §9.9, cited; CMRankZeroConverse: nothing shared.

Source independence: changed passages only: 0 passages changed in the folder, so none compared; as of the previous review, 14 passages compared with 4 sources, none shared; largest share OAI26lib, 18 of 35 citations in the body; contents compared with OAI26BSD and OAI26lib: independent. No layer added, removed or reordered.

Research link: Layers 5–6 restate the rank-equality claims of OpenAI's December 2026 manuscripts (OAI26BSD Theorems 1.1–1.3; OAI26RHE Theorem 1.1, Corollary 1.4) and their formal library; Layer 3 is the modularity theorem (Wiles 1995; Breuil–Conrad–Diamond–Taylor 2001, as OAI26BSD p. 1 cites); Layers 1–2 tie them to Tau Ceti's weak Birch–Swinnerton-Dyer predicate. Rests on the README and OAI26BSD §1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published, personal and fit tests: the joint and rank statements come from OAI26BSD, OAI26RHE and the openai/math library at 25d68c0, built on arithmetic tensor geometry (OAI26BSD p. 11). Field: number theory. CBirkbeck matches no author (OpenAI). Modularity: Wiles, Annals 141 (1995); BCDT, JAMS 14 (2001).

## Filed text

Filed text: none found.

## Not verifiable

- The description's sentence on how the text was produced ("1 independent review round and 2 red-team rounds") describes work outside the repository; the branch's history shows only the four commits of the folder.
- Wiles 1995 and Breuil–Conrad–Diamond–Taylor 2001 were not opened: their venues come from OAI26BSD's bibliography; they serve only the `Scope:` line.

## Source issues

- none

## For the human reviewers

- Licence: `MeromorphicRankStatement`, `InternalRankStatement`, `RankBound` and `RadialBound` in `Suggested.lean` state what openai/math (25d68c0) states as `WeakBSD` (`ComparatorChallenges/BSD.lean`), `BSD.MainStatement`, `HW.RankBound` and `HW.Radial`, under other names.
- 4.1 (c) and 6.3 (b) hold with no prime-count hypothesis only through `RiemannHypothesis` as a theorem of GeneralizedRiemannHypothesisFromWindowBounds §5.2, whose source is an unrefereed formal proof; the Lean headline 6.3 (c) keeps `P(1/2)` as a hypothesis.
