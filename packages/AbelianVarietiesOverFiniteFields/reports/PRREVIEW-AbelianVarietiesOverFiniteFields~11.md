# Review of AbelianVarietiesOverFiniteFields (pull request #3391 at f11fdd6)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `7e07ecc` (0 lines), and its one change against `main`, the GlobalNumberFields link in the supplier contracts, still resolves to the layer it cites. No statement, locator, layer or Lean declaration of this roadmap changes, and there is no finding. Three small corrections and no format note, none blocking: two are about the pull request's description, which the later commits of the pull request have overtaken, and one is carried from the previous review. Nothing is left for a human to decide.

## C01 — The description says the pull request changes no `Suggested.lean` and no Lean file; at this head it changes two

A reader who trusts the description approves without opening either Lean file and without a build of them. The description says "It changes no `Suggested.lean`, no `STATUS.md`/`PROGRESS.md`", and under "Not done", "This PR changes no Lean file". The diff from the merge base `e4921d5` to this head changes `TauCetiRoadmap/ExpanderGraphs/Suggested.lean` (one line: the closing section comment before the `#check` pins becomes a plain comment) and `TauCetiRoadmap/LinearFormsInLogarithms/Suggested.lean` (17 lines: it imports `TauCeti.NumberTheory.Height.House`, pins `NumberField.one_le_norm_mul_house_pow` by `#check`, and removes the declaration `NumberField.one_le_norm_embedding_mul_house_pow`). The E1 row is contradicted in the same way: "and so is `Suggested.lean`, which still states §3.1 with `sorry` as `NumberField.one_le_norm_embedding_mul_house_pow` (line 289)"; that declaration is no longer in the file. So a `Suggested.lean` declaration is removed and the description does not say so.

Neither file is in this folder, and `TauCetiRoadmap/AbelianVarietiesOverFiniteFields/Suggested.lean` is indeed unchanged. The text that would be right: "It changes two `Suggested.lean` files: in `LinearFormsInLogarithms` the restatement of §3.1 is removed, the file imports `TauCeti.NumberTheory.Height.House` and pins `NumberField.one_le_norm_mul_house_pow`; in `ExpanderGraphs` one comment line changes", with the E1 row and the "Not done" bullet brought into line, and the build result of the two modules stated.

## C02 — The description's line count does not match the head

A reader sizing the pull request from its description gets the wrong figure. It says "a human should read the diff (64 insertions, 40 deletions) before approving"; the diff from the merge base `e4921d5` to this head is 20 files, 88 insertions, 59 deletions (the previous review found 60 and 37 at `7e07ecc`, and the figure was not updated then either). The text that would be right: "(88 insertions, 59 deletions, in 18 READMEs and two `Suggested.lean` files)". What the description says of this folder holds at the head: under S7, one link in `AbelianVarietiesOverFiniteFields` moved to the archived roadmap, no anchor, no target added, removed or restated; "18 roadmap READMEs" is also right.

## C03 — Untouched text: README, supplier contracts, lines 2440–2441: the trace-dual criterion is credited to a layer that does not state it

Carried from the previous review, unchanged at this head. The bullet reads "`O.IsGorenstein` with the trace-dual criterion" under GlobalNumberFields Layer 11. That layer of the archived README speaks of Gorenstein orders (its lines 588 and 626) and nowhere of a trace dual; the definition by invertibility of the trace dual is in the pinned Tau Ceti, `TauCeti/NumberTheory/NumberField/Global/Orders/Gorenstein.lean` (`traceDual`, `IsGorenstein`, `isGorenstein_iff_forall_isUnit`, listed in its header at lines 32–46), which this README's "From Tau Ceti" contract already names. No stated result depends on the attribution. For a separate pull request: "and the Gorenstein orders of that layer, defined in Tau Ceti by invertibility of the trace dual (the file named above)".

## Previous findings

- The previous review, of `7e07ecc`, had no finding (R01, …), so there is none to account for. Its two small corrections: the description's line count is not repaired and is C02 here; the trace-dual attribution is untouched text and is C03 here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Supplier link, README line 2439 (the folder's one change against `main`) | Path from the roadmap folder at this head | `Completed/GlobalNumberFields/README.md` present; unchanged since `7e07ecc`; Layer 11 Gorenstein text at its lines 588, 626 | resolves to the cited layer | none |
| 8.4 `isGorenstein_iff_forall_invertible` (Suggested l.115), which the linked layer feeds; real quadratic non-maximal order | `E = ℚ(√5)`, `Λ = ℤ[√5]` | `Tr(1)=2, Tr(√5)=0, Tr(5)=10`; Gram `diag(2,10)`; `Λ^∨ = ½ℤ + (√5/10)ℤ = (1/(2√5))·Λ`, principal, invertible: LHS true | agrees | none |
| 8.4, the multiplier-ring hypothesis on the right | same `Λ`, `I = 2ℤ + (1+√5)ℤ = 2·O_K` | `(I:I) = O_K ≠ Λ`; `(Λ:I) = ½·(conductor) = O_K`; `I·(Λ:I) = 2·O_K ≠ Λ`: not invertible, and excluded by `multiplierRing = 1`, so RHS stays true | hypothesis needed and present | none |
| 8.4, étale algebra that is not a field | `E = ℚ×ℚ`, `Λ = {(a,b) : a ≡ b mod 2}`, basis `(1,1), (0,2)` | Gram `[[2,2],[2,4]]`, det 4; `Λ^∨ = {x+y ∈ ℤ, 2y ∈ ℤ} = ℤ(½,½)+ℤ(1,0) = ½·Λ`, principal, invertible: LHS true | consistent with `[IsReduced E]` generality | none |

The rows of the previous review for untouched statements stand as in that review, of `7e07ecc`.

- Source locators checked against the text: none; the folder is unchanged since `7e07ecc`, so no sampled section lies in changed or affected text.
- Library declarations opened at the pin: Tau Ceti `NumberTheory/NumberField/Global/Orders/Gorenstein.lean`, header lines 32–58.
- Cross-roadmap citations resolved: the changed link, at this head (`Completed/GlobalNumberFields/README.md`).
- Record: the folder's diff against the merge base `e4921d5` is one line of the README (the link); no heading, layer or Lean declaration removed, added or restated.
- Overlap check: read CurvesOverFiniteFields, QuaternionArithmetic, AbelianSchemesAndArithmeticModuliPartII; nothing shared beyond what the previous review recorded (orders of number fields and their `IsGorenstein`: owner GlobalNumberFields Layer 11, cited here; Gorenstein orders in étale algebras: owner this roadmap 8.4). No open pull request changes this roadmap and no id is dropped.
- Dependency check on this head: `depcheck: 42 roadmaps, 356 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: every check passed in the worker's run, including the targeted build. Elaboration with `lake env lean` at this head: four `declaration uses sorry` warnings (lines 38, 89, 115, 148) and nothing else. The file is unchanged, so no `#check` comparison or one-tactic probe was repeated.
- Pull request text: title and description read against `git diff origin/main...HEAD` (20 files, 88 insertions, 59 deletions; two `.lean` files); C01 and C02.

Source independence: changed passages only; the folder has no change since `7e07ecc`, and its one changed passage against `main` is a link to a supplier roadmap (1 passage, no source wording, no locator), none shared; arrangement not compared (no layer added, removed or reordered); largest share of locators by the References list: `hnr2009` and the two Marseglia papers.

Research link: The headlines are Waterhouse's elliptic trace list (Waterhouse 1969) and the classification of isomorphism classes in an isogeny class by ideals of orders, via Deligne (1969), Centeleghe–Stix (2015) and Marseglia (2020, 2021), the invariants of the LMFDB section `av.fq`; rests on the README's Summary and References.

## Not verifiable

- No source text was re-read: the folder is unchanged and no locator is touched.
- The description's claims about other folders beyond the two Lean files (C01) were not checked here; each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- none
