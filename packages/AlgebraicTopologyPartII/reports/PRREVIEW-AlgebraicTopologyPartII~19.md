# Review of AlgebraicTopologyPartII (pull request #4811 at c8fbd94)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `fac0236` (0 lines), so this round read the pull request's title and description, which have changed (the title now counts 78 closed gap declarations), against this head. They agree with the head in everything that concerns this folder: the count of 78 is the sum the description gives and is the number of declarations that disappear between the merge base and the head, and the sentence on the Lean files is exact. `Suggested.lean` elaborates with `sorry` as its only warning and the dependency check finds no problem. No finding; one small correction and one format note are carried over from the previous review, neither blocking. Nothing is left for a human to decide.

## C01 — Thirteen supplier gaps that the roadmap already had on `main` remain declared

The supplier contracts still ask MotivesAndAlgebraicCycles (nine contracts, from the free semialgebraic quotient to the Steenrod-conjugated real pushforward), SchemeAndStackFoundations, AffineMorseLefschetz, EtaleDualityAndPerverseSheaves and StableHomotopyKTheory (one each) for statements those roadmaps do not make, so the targets of Layers 4 and 6–13 that use them rest on text nobody owns yet. This pull request did not introduce them and closed one (the configuration carriers, now InverseGaloisAndArithmeticFundamentalGroups §IG.5.9); the README at this head has 13 `gap:` slugs under 13 "must provide" contracts.

The repair is the one used for §IG.5.9: state each as a new section at the end of the supplier's layer and cite it, or state it in this roadmap where it is special to it. It can be a separate change.

## N01 — Untouched text: over a hundred places in the README still give a line of a text extraction beside the printed locator

For example "MATHER Proposition 10.1, PDF p.29, MATHER line 825" in §16.1d. A reader holding the published text cannot resolve a line of an extraction; the proposition, section or printed page beside each is enough. This pull request did not write them; for a separate change.

## Previous findings

- The previous review (of `fac0236`) raised no finding (no R-numbered point), so there is none to account for.
- C01 of that review (small correction) — not repaired: the 13 inherited gap declarations stand; written again above.
- N01 of that review (format note) — not repaired: the extraction line numbers remain (115 places); written again above.

## Verified sound

| Statement | Instances | Computed, one side | Computed, other side | Result |
|---|---|---|---|---|
| Title, "Close 78 declared supplier gaps" | the description's own breakdown; the tree at the merge base `8d192db` and at the head | description: 56 + 8 + 4 + 5 + 2 + 3 (stated in the consumer) = 78 | tree: 85 (README, slug) pairs disappear; 7 of them are a supplier's README naming a slug addressed to it; 85 − 7 = 78; no pair is new | agree |
| Description, "the 78 declarations carry 77 slugs" | slugs of the pairs that disappear | 77 distinct slugs | the one slug two consumers declare is `gap:complete-adams-series`, as the description says: 78 − 1 = 77 | agree |
| Description, "`continuous_subtypeVal` … in five continuity proofs; … No other Lean changes" | the Lean files the pull request changes against the merge base | this folder 2 replacements (lines 63, 209), StableHomotopyKTheory 3; total 5 | 5 Lean files changed, the five the description names; in this folder 0 declarations added, removed or restated | agree |
| This folder's README change (one gap closed, cited as §IG.5.9) against the description | the 4 README lines changed against the merge base | Scope and ownership and the supplier contract cite §IG.5.9; `gap:configuration-carrier-generality` no longer occurs | the description's table of new sections lists InverseGaloisAndArithmeticFundamentalGroups §IG.1.5, §IG.5.9; the gap is among the 56 that became citations | agree |
| `configurationPermutation`, the statement the changed text of the pull request cites through §IG.5.9 | m = 3, σ = (0→1→2→0), τ = (0 1), z = (a,b,c) | σ·z = (c,a,b); τ·(σ·z) = (a,c,b) | (τσ)·z by (ρ·z)(i) = z(ρ⁻¹i): (a,c,b); the variant z∘ρ gives (c,b,a) for the composite, not (a,c,b) | left action, as the Conventions and §IG.5.9 state |

Rows for the other statements stand as in the previous review, of `fac0236`: no statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts, "Consume §IG.5.9 …" (unchanged since `fac0236`; the one citation this pull request adds to the folder) | InverseGaloisAndArithmeticFundamentalGroups §IG.5.9 | yes, heading "IG.5.9 Configuration carriers over arbitrary spaces and rings" at this head | yes: every topological space with no separation hypothesis, left action `(σ·x)(i) = x(σ⁻¹(i))`, Hausdorffness kept for the covering theorem | that README is unchanged since `fac0236`; its consumer list names this roadmap |

- **Changed passages:** none in the folder since `fac0236`; no statement, source locator or seeded target is touched, so no locator was checked against a source this round.
- **Title and description:** the live text read (about 51,000 characters, including the part after the cut of the quoted copy) for every sentence about this folder: the Lean sentence, the table of new sections, and the merge-order line for this folder (this pull request first, then the three other open pull requests that change it). No sentence is contradicted by the head and no change to this folder is left unstated.
- **Record:** 16 layers at the merge base and at the head, none removed or retitled; no heading and no Lean declaration removed, added or restated. Folder against the merge base: 4 insertions, 4 deletions.
- **Citations resolved:** 1 (§IG.5.9, above). Four backticked `ControlData.*` names reported as found in no library are this roadmap's own, declared in `Suggested.lean`.
- **Dependency check:** `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- **Elaboration:** `lake env lean` on `Suggested.lean` at this head: 14 ``declaration uses `sorry` `` warnings, no error, no other warning; no `set_option`. The automatic checks all passed.
- **Overlaps and outside the folder:** no id this README cites is dropped or defined only by an open revision; the open pull requests that conflict with this one do so in other folders, and the description states an order for this folder; every file the pull request changes lies in a roadmap folder that is its own.

Overlap check: read TangentialBordism, AlgebraicTopology, ExponentialSumsAndCircleMethodPartII; the one shared object is configuration spaces, owned by InverseGaloisAndArithmeticFundamentalGroups (§IG.5.1, §IG.5.9), which this roadmap consumes; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed line since `fac0236`; largest share BW, about 75 of about 206 locators, unchanged; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 build the Browning–Sawin (2020) stable configuration diagonal from the Church–Ellenberg–Farb (2014) trace formula; Layers 6–13 the real-locus results of Benoist–Wittenberg (2020) and Benoist (2019); Layer 16 Thom's first isotopy lemma after Mather (1970). Rests on the README's Summary and its sources BS, CEF, BW, B19, MATHER.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
