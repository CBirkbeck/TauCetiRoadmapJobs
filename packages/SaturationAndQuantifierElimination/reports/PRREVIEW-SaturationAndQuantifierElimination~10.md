# Review of SaturationAndQuantifierElimination (pull request #9181 at 078d2a2)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since `2a39658`, and the pull request's title and description account for its changes against main. No blocking finding remains; one small correction and two format notes concern the existing saturation record, dependency lists and deprecated divisibility binders. Elaboration and the targeted build succeed, with four deprecation warnings besides `sorry`; the earlier source-access and licence questions remain for humans.

## C01 — Untouched text: README §0.1 does not name the Tau Ceti declarations that realise its definition

The statement in `TauCetiRoadmap/SaturationAndQuantifierElimination/README.md`, lines 96–106, leaves the implemented part of saturation unidentified. At the pin, `TauCeti/ModelTheory/Saturation/Basic.lean`, lines 37–65, provides `FirstOrder.Language.IsSaturated`, `IsSaturated.mono`, `IsSaturated.realize_set` and `IsSaturated.of_equiv`. The set-parameter theorem uses `Unit` rather than `Fin 1` for a one-type. A separate pull request would add an `*In Tau Ceti:*` line naming these declarations after the readable statement; this pull request leaves that inherited text alone.

## N01 — Layer 3's dependency list and the Mathlib contract omit the new section's inputs

In `TauCetiRoadmap/SaturationAndQuantifierElimination/README.md`, lines 414–416 and 534, the lists still omit §§0.1, 0.4 and `Hyperreal` used by §3.5. Appending “3.5 needs 0.1, 0.4 and 3.1, and Mathlib `Hyperreal`” would complete them; §3.5's own *Needs:* already supplies the edges.

## N02 — The appended divisibility binders use a deprecated Mathlib class

The two new binders in `TauCetiRoadmap/SaturationAndQuantifierElimination/Suggested.lean`, lines 297 and 310, use `RootableBy`. Mathlib's `Mathlib/GroupTheory/Divisible.lean`, lines 92–106, supplies `IsRootableBy` and deprecates the old class. Using `[IsRootableBy D ℕ]` there would remove these warnings without changing divisibility; the file still elaborates as written.

## Previous findings

- The review of `2a39658` had no R-numbered findings.
- C01 — not repaired: README §0.1 still gives saturation and its API without the Tau Ceti declarations; carried as C01 for a separate pull request.
- N01 — not repaired: Layer 3's Dependencies and the Mathlib contract remain unchanged; carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.5(i), countable cuts named by the description | Hyperreal, L = {0}, U = {1/m : m ≥ 1}; ε = [1/k] | 0 < ε; for fixed m, 1/k < 1/m when k > m; every positive real exceeds some 1/m | Hyperreal realises the cut; ℝ does not | none |
| §3.5(ii), extension of ordered-group embeddings | G = ℤ, H = 2ℤ, f(2k) = 2kd in additive D, d > 0 | F(k) = kd; F(2k) = 2kd = f(2k); F(k+1) − F(k) = d > 0 | extension and strict order agree | none |
| §3.5(iii), infinitesimal embeddings named by the description | G = ℤ, F = Hyperreal, e(k) = kε | n·abs(e(k)) = n·abs(k)·ε < 1; k = 0 or n = 0 gives 0 < 1 | all natural n, including zero | none |

The rows for untouched statements stand as in the previous review, of `2a39658`.

- Source locators newly checked: 0; no section, target, source or locator changed since `2a39658`, so the seeded sample has no changed passage to recheck.
- Library declarations opened: four saturation declarations in `TauCeti/ModelTheory/Saturation/Basic.lean`, lines 37–65; the two divisibility classes and choice construction in `Mathlib/GroupTheory/Divisible.lean`, lines 92–145. Both divisibility formulations express existence of every nonzero natural root.
- Cross-roadmap citations resolved: InfinitaryModelExistence §§1.2, 2.1, 2.4; RandomGraphs §5.2; SequentCalculusAndCutElimination's calculus and §2.4; the consumer ResolutionInPositiveCharacteristicPartII §1.2 uses §§0.4, 3.1, 3.5 as described.
- Automatic checks: no other failure reported, including supplier gaps; the targeted build exits 0, with 23 `sorry` warnings and four `RootableBy` deprecations. Independent `lake env lean` gives the same result. The three appended elaborated signatures retain their saturation, order and countability assumptions.
- Dependency check: `depcheck: 160 roadmaps, 1122 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against fb0459e8f4e0 (CYCLE, UNRESOLVED and HELD block)`.
- Base comparison and PR text: 100 insertions, 16 deletions; §3.5 and three theorems added, no headings or declarations removed. The description names these, the consumer entry and the edits to §§1.3 and 2.2 and the contracts. No change outside the five authorised folders and the fingerprint record; `core = true` is present.
- Fingerprints: the two transitions for §§1.3 and 2.2 are read as editorial; their namespace qualifications and descriptions preserve the statements. No new transition since `2a39658`.
- Filed text: none found.

Overlap check: read AxKochenErshov, PadicallyClosedFields and SequentCalculusAndCutElimination; the first two assign the general model-theoretic toolkit to this roadmap, and SequentCalculusAndCutElimination owns the proof calculus consumed here. No new ownership claim or conflicting section change since `2a39658`.

Source independence: changed passages only: 0 roadmap passages and 0 sources newly compared; no wording, reuse or arrangement changed. Largest share remains Tent–Ziegler, 11 of 25 locators, as recorded at `2a39658`; its text and contents remain unverified. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: Layers 0–3 are the toolkit of the Ax–Kochen–Ershov principle and Macintyre's p-adic elimination (README summary); Layer 3 states Robinson–Zakon 1960, and 0.4 is Keisler 1964. The new 3.5 supplies the hyperreal-valued valuations of ResolutionInPositiveCharacteristicPartII §1.2. Rests on the README and that consumer's README.

Scope: mainstream mathematics — Robinson–Zakon, Trans. Amer. Math. Soc. 96 (1960), and Marker, GTM 217, Springer 2002 (venues verified on the AMS journal page and Springer's listing); Keisler, Indag. Math. 26 (1964), and Tent–Ziegler, Cambridge 2012, not verified; the new 3.5 is the countable case of 0.2's universality for 3.2's theory.

## Not verifiable

- Tent–Ziegler, Marker and Chang–Keisler: the previous review could not read legal copies; no source or locator changed and the unavailable texts were not sought again.
- The external Lean development named by ResolutionInPositiveCharacteristicPartII §1.2 remains unopened; the folder's statements are unchanged.

Automatic checks set aside as false positives: the targeted build — its four flagged hits are deprecation warnings, not elaboration or build failures; both commands exit 0. The old class still supplies roots, and Mathlib's choice construction recovers it from root existence. The two new uses are the nonblocking format note N02; the other two uses are inherited from main.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- 3.5 has no source line; its statement is derived in its route from 0.1. ResolutionInPositiveCharacteristicPartII §1.2 attributes the same three statements to an external Lean development that I did not open; the Lean names in this folder are its own.
- Not tested: Tent–Ziegler has the largest share of the locators (11 of 25) and could not be read, nor could Marker. The change alters no locator of either.
- Licence: `IsQFEquivalent`, `HasQuantifierElimination` and the 2.2 criterion in `Suggested.lean` take names and statements from an open Mathlib pull-request series, not in the pinned Mathlib. Carried over from earlier reviews.
