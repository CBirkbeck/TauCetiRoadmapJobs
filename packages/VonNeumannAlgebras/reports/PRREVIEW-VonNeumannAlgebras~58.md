# Review of VonNeumannAlgebras (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ef62284` (0 lines), so this round read the pull request's title and description against this head. For this roadmap they are right: the pull request revises a roadmap on `main` by one cross-reference sentence in Layer 5, changes no section, headline, Lean declaration or supplier, and the description's row and its counts (21 files, 18 READMEs, three `Suggested.lean` files) match the diff. There are no findings, no small corrections and no format notes; the folder is accepted. One fact is recorded for the human reviewers.

## Previous findings

The previous review, of `ef62284`, had no findings, no small corrections and no format notes; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Layer 5 sentence the description's row B1 describes (README lines 1583–1587): V5 predicate on positive continuous τ, unital A, equals the tracial state of AmenableTracesOnCStarAlgebras §1.1 | `ℂ⊕ℂ` with τ(a,b)=(a+2b)/3; τ(a,b)=a+b; `M₂` with `x↦x₁₁` | (a+2b)/3: τ(1)=1, ‖τ‖=1, commutative: both hold; a+b: τ(1)=2=‖τ‖: both fail; `x₁₁`: τ(e₁₂e₂₁)=1, τ(e₂₁e₁₂)=0: both fail | agree | none |
| Description, row B1 ("one sentence … The definition asked for is unchanged") | the folder's diff against the merge base `e4921d5` | README only, 5 insertions, 1 deletion, all in the one Layer 5 paragraph; the definition `τ(1)=1`, `τ(x*x)≥0`, `τ(xy)=τ(yx)` kept; 0 headings, 0 Lean declarations changed | agrees with the head | none |
| Description, the two names of row B1 | the pins, Tau Ceti `2fd255d` and Mathlib `1b1ccf4` | `TauCeti.CStarAction.isKMSState_zero_iff` present (`Action/KMS/Basic.lean`); `PositiveContinuousLinearMap.ofReal_opNorm_eq_map_one` present (`PositiveLinearFunctional.lean`); `IsTracialState` absent from the pinned Tau Ceti, as the description says | agree | none |
| Description, counts and scope ("18 roadmap READMEs", "the diff (21 files)", "three `Suggested.lean` files", "B1, B2. Only cross-references were added") | the pull request's diff against `e4921d5` | 21 files: 18 READMEs and the `Suggested.lean` of ExpanderGraphs, LinearFormsInLogarithms, LocalVariationalFieldTheory; nothing outside `TauCetiRoadmap/` | agree | none |

The rows for the untouched statements stand as in the previous review, of `ef62284`.

- Source locators checked against the text: 0 this round. The folder is unchanged, the README flags no locator as unverified, and the seeded sample (13.1, 13.2) lies outside any changed passage.
- Library declarations opened at the pins: 2 (the two of row B1, above).
- Cross-roadmap citations resolved: 1, AmenableTracesOnCStarAlgebras §1.1 on `main` (tracial states of a C*-algebra, identified with the `0`-KMS states of the trivial action); a cross-reference, not a supply edge.
- Record: 14 layers at the merge base and at this head, none removed, retitled or added; no Lean declaration removed, added or restated.
- Dependency check: `depcheck: 22 roadmaps, 99 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `TauCetiRoadmap/VonNeumannAlgebras/Suggested.lean` gave 33 `declaration uses sorry` warnings and nothing else. The file is unchanged, so the one-tactic probe and the `#check` comparison were not repeated.
- Outside the folder: the three files changed since `ef62284` (the READMEs of AdelicAlgebraicGroups, ArithmeticStatisticsPartV and LocalVariationalFieldTheory) are in folders the pull request owns; none mentions this roadmap, and this README cites none of them.
- Title and description: the title and the quoted description were read against this head. For this folder nothing is contradicted and no change is left unstated (a revision of a roadmap on `main`, one sentence added, no section, headline, declaration or supplier changed). The quote is cut inside the list of findings left for a human decision (at S4); what follows the cut was not read.

Overlap check: read AmenableTracesOnCStarAlgebras, CStarAlgebras and FactorRigidity (on `main`) and BanachSpaceTheory and AutomorphicSpectralTheory (open); the list by named results is empty. Shared object: the tracial-state predicate; AmenableTracesOnCStarAlgebras §1.1 owns it for positive functionals on C*-algebras, VonNeumannAlgebras Layer 5 for linear functionals on Mathlib's concrete `VonNeumannAlgebra`, and the Layer 5 sentence is the pointer between them. No second owner. The other open pull request that changes files of this pull request merges cleanly with it.

Source independence: changed passages only; the folder has no changed passage since `ef62284`, so 0 passages were compared this round; no layer is added, removed or reordered, so the arrangement was not compared. By a count of mentions, Takesaki's three volumes (text not held) have the largest share, about 56 of about 210, then anantharaman-popa with about 46.

Research link: Layer 13 states Connes's injective-iff-hyperfinite theorem and the uniqueness of injective factors (Connes 1976; Haagerup 1987, 1989, 2016); Layer 5's tracial states feed the II₁ case and AmenableTracesOnCStarAlgebras. Rests on the README's Summary and hiai-lectures lines 327–338, haagerup-2016 lines 49–53.

## Not verifiable

- The seeded sample (13.1, 13.2) is untouched and was not read again; what the earlier reviews could not verify there stands: tomiyama-1957 Theorem 1 (the cached text is an access-refusal page), the page numbers of Jones §16.2 (the cache holds another version of the notes), the uncertified arveson-1969, haagerup-1985, haagerup-1987 and connes-stormer-1978, and Takesaki I and III (no text held).
- The end of the description, after the point where the quoted text is cut, was not checked against the head.

## Source issues

- none

## For the human reviewers

- Not tested: Takesaki's volumes I–III have the most mentions in the README (about 56) and no text is held; wording and arrangement were not compared with them. The pull request's change to this folder cites no source.
