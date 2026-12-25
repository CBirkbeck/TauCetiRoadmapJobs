# Review of GardenOfEdenTheorem (pull request #3367 at dbe917e)

**Verdict:** accepted

**Summary.** Accepted: no finding. The change since the last review adds credits to two public Lean developments that already prove 3.1–3.2 and 1.1, and the key `core = true`; I opened both developments at the commits the description names and each sentence about them holds, and no statement of the roadmap changed. There is one small correction (a file credited at a commit where it does not exist) and two format notes, none blocking, and one question carried over. Five points are left for the human reviewers, among them that the two central theorems are now formalised elsewhere under Apache-2.0.

## C01 — The Rule30PrizeKit entry gives commit f97a45e4e, at which the newly credited file does not exist

A reader who opens the repository at the commit the entry names finds no `lean/Ruliology/CellularAutomata/Rule30MooreMyhillRings.lean` (Scope and ownership, Prior formalization, README lines 529–536: "commit f97a45e4e … Its `lean/Ruliology/CellularAutomata/Rule30MooreMyhillRings.lean` proves Moore's direction"). At f97a45e4e the path is absent; at 7523eff it is a file of 1147 lines without `sorry`, whose theorem `myhill_mutually_erasable_implies_garden_of_eden` is what the sentence describes (a mutually erasable pair of a radius-`r` binary rule gives a word with no preimage). The pull-request description already says "at 7523eff"; adding that commit to the README's sentence makes the pointer resolve.

## N01 — Three lines the change touched exceed 100 characters

README lines 78 (168 characters), 356 (132) and 534 (101), each a sentence inserted without reflowing its paragraph.

## N02 — The Check of the Reduction still does not say which `40` rules with `|A| = 3`, `|S| = 2` were tested

Carried from the previous review (its N01); the Check (README lines 265–270) is unchanged, so the sample cannot be recomputed. Saying how the 40 were chosen, or keeping the exhaustive cases only, would settle it.

## Questions for the author

- Carried from the previous review, the text being unchanged: the route of 3.4 (README lines 351–353) and the scope section cite "Bartholdi2010, Theorem 1.2, (1) ⇒ (3)" for preservation of the Bernoulli measure over amenable groups. The arXiv copy (0709.4280v1) has a Theorem 1.2 with two conditions and no measure clause, and the journal text could not be read. Did you read the journal version? If not, Bartholdi and Kielak, arXiv:1605.09133v2, Corollary 1.2, condition (4), supports the sentence.

## Previous findings

- none to account for: the previous report (of 3472e13) had no finding. Its format note is not repaired and is N02 above; its question stands above; the repairs it recorded (R01, C01, C02, N01, N02 of the first review) are untouched by this change.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.4 against the credited `surjective_word_balance` (trureturing, `SurjectiveWordBalance.lean`) | `G = ℤ`, `S` of `k + 2` consecutive cells, `Ω` of `n` consecutive cells | `|ΩS| = n + k + 1`, so `|A|^(|ΩS| − |Ω|) = |A|^(k+1)`; the file's count is `Nat.card A ^ (k + 1)` on `Fin (n + k + 1) → A`, hypothesis surjective | the credit ("forward direction, interval windows") is exact | none |
| 3.1, 3.2 against `garden_of_eden` (trureturing, `AmenableGardenOfEden.lean`) | the map; the hypothesis; `F ↦ F⁻¹` | Map `g ↦ φ (s ↦ x (g * s))`, as in `IsCellularAutomaton`. Hypothesis `NeBot (maxFoelner Gᵐᵒᵖ count)`; `F⁻¹g ∆ F⁻¹ = (g⁻¹F ∆ F)⁻¹`, equal sizes, so right and left Følner sets agree | "This is 3.1 and 3.2", no countability: holds | none |
| 1.1 against `continuous_and_mulShift_comm_iff_exists_mulSlidingBlockCode` (PaperLib, `SlidingBlock.lean`) | binders in scope; the block code; `A = ∅` | `[Monoid G]`, `A` finite discrete, `B` discrete; code `g ↦ f (u ↦ x (g * u))`; empty `A` treated by a separate branch with window `{1}` | "for a monoid … This is 1.1": holds | none |

The rows of the previous review for the statements of 1.1, 2.1–2.3, the Reduction, 3.1–3.4, 4.1 and 4.2 stand as in the previous review, of `3472e13`: the change touches no statement, no hypothesis and no Lean declaration.

- External developments opened at the named commits: trureturing at 8b31ad7 (`AmenableGardenOfEden.lean`, `LatticeGardenOfEden.lean`, `GardenOfEden.lean`, `SurjectiveWordBalance.lean` and the six further files of that repository they import, ten files, no `sorry`, `admit` or `axiom`; `garden_of_eden` present in the first three); formal-papers at 6fbdced (`SlidingBlock.lean`, no `sorry`); Rule30PrizeKit at 7523eff and at f97a45e4e (C01). Both repositories report Apache-2.0.
- "None has …" (README lines 499–501): in trureturing's `D5/S1/Dynamics/Symbolic` I also opened `PrefixGrowthEntropy`, `PreinjectiveFibers`, `MonoidCADichotomyRefutation`, `FiniteTypeMoore` and `StronglyIrreducibleMyhill`: no free group, no balance beyond `ℤ`, no statement of 3.3, no entropy along a Følner sequence.
- Supplier citations of the changed sections: the *Needs:* lines of 1.1, 3.1, 3.2 and 3.4 are unchanged and cite Mathlib, Tau Ceti and this roadmap's own sections only; no changed section cites another roadmap, so there is no citation table.
- Dependency check: `depcheck: 135 roadmaps, 646 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Nothing changes outside the folder against the base.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (10 declarations); the file is unchanged since `3472e13`, so the signature comparison and the one-tactic probe of that review stand.
- The automatic checks all passed on this head. `metadata.toml`: `topic = "math.DS"`, `core = true`; what the roadmap builds (shift dynamics over amenable groups, topology and group theory) is in the core areas, as for the other `math.DS` roadmaps on main that carry the key.
- The title and the description agree with this head: new roadmap, the credits to trureturing and PaperLib with the commits read, the corrected sentence on prior formalisations, `core = true`; no Lean statement changed.
- Filed text: none found.

Overlap check: read KestenAmenabilityAndSpectralRadius, AmenableGroups, ClassicalErgodicTheory (their scope sections on main; a search of main and of the open heads for the Garden of Eden theorem, pre-injectivity and Curtis–Hedlund–Lyndon finds this roadmap alone); Følner sets: AmenableGroups (cited); left/right Følner conversion and subshift entropies: ClassicalErgodicTheory (cited, or named in the scope section); cellular automata and pattern entropy: this roadmap, no other owner.

Source independence: changed passages only: 6 passages compared with 3 texts (the four added sentences of the routes and the two new entries of Prior formalization, against the docstrings of the trureturing, PaperLib and Rule30PrizeKit files), none shared; largest share CeccheriniCoornaert2018, 20 of 28 citing lines; contents compared with CeccheriniCoornaert2018 in the previous review (independent), not again: no layer is added, removed or reordered.

Research link: the headline targets are the Garden of Eden theorem for amenable groups (Ceccherini-Silberstein, Machì and Scarabotti, as the survey attributes Theorem 5.18) and Muller's free-group counterexamples; Bartholdi (2010) and Bartholdi–Kielak (2016) use them to characterise amenability by the Moore and Myhill properties. Rests on CeccheriniCoornaert2018 §§5.4, 6 and arXiv:1605.09133v2, Corollary 1.2.

Scope: mainstream mathematics — Ceccherini-Silberstein, Machì, Scarabotti, Ann. Inst. Fourier 49 (1999) 673–685 (Numdam page read); the cited survey, Handbook of Group Actions V, Int. Press 2020 (arXiv journal reference read); Moore 1963, Myhill, Proc. AMS 14 (1963), from the survey's bibliography. No cited author or repository owner matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Bartholdi2010, Theorem 1.2 in the journal version: not readable, as in the previous review.
- "None has …" for the eight developments as wholes: I read the files the README names and five neighbouring files of trureturing, not every file of each repository.
- The five developments credited before this change (atlas-lean, formal-conjectures, lean-elementary-cellular-automata, ca-surjectivity, the Klein four-group supplement) and `Preimages.lean`: not opened; their entries are unchanged.
- The publisher's page of Myhill's paper refused the request; its venue is taken from the survey's bibliography.

## Source issues

- none

## For the human reviewers

- Prior formalisation: 3.1–3.2 (`garden_of_eden`, the-omega-institute/trureturing, 8b31ad7) and 1.1 (google-deepmind/formal-papers, 6fbdced) are proved, without `sorry`, in public Apache-2.0 developments; whether the library proves them again or adapts them is yours.
- Licence: the right-hand side of `isCellularAutomaton_iff` in `TauCetiRoadmap/GardenOfEdenTheorem/Suggested.lean` and of PaperLib's theorem agree up to the map's name; declaration names and the other side differ. PaperLib's file history starts 2026-11-09, this file's 2026-12-01.
- Scope: 20 of the 28 citing lines of the README are to one survey (CeccheriniCoornaert2018, arXiv:1707.08898v3); the routes of 2.2, 3.1, 3.2 follow its proofs step by step in different wording.
- Scope: 3.3 is "proved here" for amenable groups; its only source is lecture slides stating it for `ℤ^d` (README line 323). The forward direction of 3.4 rests on a journal locator I could not read (README lines 351–353).
- Licence: Kari2026 is two sets of unpublished lecture slides on the author's university page, with no stated licence; the roadmap cites them for two attributions and three examples and reproduces none of their text.
