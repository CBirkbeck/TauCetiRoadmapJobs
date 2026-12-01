# Review of VonNeumannAlgebras (pull request #3391 at ef62284)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `f45d14a`, together with a check of the pull request's title and description against this head. The one changed sentence, in Layer 5, now names only declarations that the pinned libraries contain, and its mathematics (on a unital C*-algebra the Layer 5 predicate on positive continuous functionals is the tracial state of AmenableTracesOnCStarAlgebras §1.1) was recomputed and holds; the description's row for this roadmap and its verification paragraph describe the sentence as it now stands. There are no findings, no small corrections and no format notes, so the folder is accepted. One fact is recorded for the human reviewers.

## Previous findings

The previous review had no findings; its two small corrections and its format note are accounted for here.

- C01 — repaired: "the `0`-KMS condition of the trivial action, which Tau Ceti's `TauCeti.CStarAction.isKMSState_zero_iff` turns into `‖τ‖=1` and `τ(xy)=τ(yx)`; here `‖τ‖=τ(1)` by Mathlib's `PositiveContinuousLinearMap.ofReal_opNorm_eq_map_one`" (lines 1585–1587); both names are at the pins.
- C02 — repaired: the description now reads both declarations "at this repository's pins" and says that `PositiveContinuousLinearMap.IsTracialState` and `isTracialState_iff_map_one` "are not in the pinned Tau Ceti `2fd255d`", "so the Layer 5 sentence does not name them".
- N01 — repaired: the unqualified name `isTracialState_iff_map_one` is no longer in the README.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Changed sentence (Layer 5, lines 1584–1587): V5 predicate on positive continuous τ, unital A, equals §1.1's tracial state | `M₂`: normalised trace, `Tr`, `x↦x₁₁` | normalised: τ(1)=1, ‖τ‖=1, trace identity: both hold; `Tr`: τ(1)=2=‖τ‖: both fail; `x↦x₁₁`: τ(e₁₂e₂₁)=1, τ(e₂₁e₁₂)=0: both fail | agree | none |
| Same, degenerate cases | zero algebra; `ℂ`; `B(ℓ²)` | zero: τ(1)=0≠1 and ‖τ‖=0≠1, none on either side; `ℂ`: the identity on both; `B(ℓ²)`: isometries s, t with ss*+tt*=1 give τ(1)=τ(s*s)+τ(t*t)=2τ(1), none | agree | none |
| "`isKMSState_zero_iff` turns [it] into `‖τ‖=1` and `τ(xy)=τ(yx)`" | the declaration at the pin, line 237 | `α.IsKMSState 0 ω ↔ ‖ω‖ = 1 ∧ ∀ a b, ω (a*b) = ω (b*a)`, ω positive, A a nonunital C*-algebra, any real action α | as cited | none |
| "`‖τ‖=τ(1)` by `ofReal_opNorm_eq_map_one`" | the declaration at the pin, line 74; `c₀` | `‖f‖ = f 1` for `f : A →P[ℂ] ℂ`, A a unital `CStarAlgebra`; `c₀` has no unit and the sentence says "unital" | as cited | none |
| Description, row B1 and its verification paragraph | the head's sentence; the pins | row: §1.1, 0-KMS, the two names, "definition … unchanged": 0 Lean declarations changed; paragraph: pins `2fd255d`, `1b1ccf4`, both names found | agree with the head | none |
| Description, counts | the diff against the merge base `e4921d5` | 21 files, 18 READMEs, 3 `Suggested.lean` (LinearFormsInLogarithms, ExpanderGraphs, LocalVariationalFieldTheory); this folder: README only, 5 insertions, 1 deletion | agree | none |

The rows for the untouched statements stand as in the previous review, of `f45d14a`.

- Source locators checked against the text: 0 this round. The changed sentence carries no source locator, the README flags none as unverified, and the seeded sample (13.1, 13.2) lies outside the changed passage; the previous review checked 24 locators there.
- Library declarations opened at the pins: 2. Tau Ceti `2fd255d`, `TauCeti.CStarAction.isKMSState_zero_iff` (`TauCeti/Analysis/CStarAlgebra/Action/KMS/Basic.lean`, line 237); Mathlib `1b1ccf4`, `PositiveContinuousLinearMap.ofReal_opNorm_eq_map_one` (`Mathlib/Analysis/CStarAlgebra/PositiveLinearFunctional.lean`, line 74). `IsTracialState` still occurs nowhere in the pinned Tau Ceti, and the README no longer says it does.
- Cross-roadmap citations resolved: 1, AmenableTracesOnCStarAlgebras §1.1 on `main` (README lines 122–130: the predicate is defined as the 0-KMS condition of the trivial action; its `Suggested.lean` line 74). A cross-reference, not a supply edge. The other mentions of `isKMSState_zero_iff` in this README (lines 1789, 1796, 1941, 5412) say the same of it.
- Record: no heading, layer or Lean declaration is removed, added or retitled against the merge base (14 layers on both sides).
- Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `TauCetiRoadmap/VonNeumannAlgebras/Suggested.lean` gave 33 `declaration uses sorry` warnings and nothing else. The diff does not touch the file, so the one-tactic probe and the `#check` comparison were not repeated.
- Outside the folder: every other change of the pull request lies in the 17 other roadmap folders it owns; nothing outside `TauCetiRoadmap/`.
- Title and description: read in full against this head, including the part on what was verified. For this folder nothing is contradicted and no change is left unstated (a revision of a roadmap on `main`, one sentence added, no section, headline or supplier changed).

Overlap check: read AmenableTracesOnCStarAlgebras, CStarAlgebras and FactorRigidity (on `main`) and BanachSpaceTheory, AutomorphicSpectralTheory and AlmostPeriodicityAndBohrSets (open); the list by named results is empty. Shared object: the tracial-state predicate; AmenableTracesOnCStarAlgebras §1.1 owns it for positive functionals on C*-algebras, VonNeumannAlgebras V5 for linear functionals on Mathlib's concrete `VonNeumannAlgebra`, and the changed sentence is the pointer between them. No second owner. The other open pull request that changes files of this pull request conflicts in two other folders, not in this one.

Source independence: changed passages only; 1 changed passage compared with its 3 referents (AmenableTracesOnCStarAlgebras §1.1 and the two pinned declarations), no source text cited, nothing shared beyond declaration names and formulas. No layer is added, removed or reordered, so the arrangement was not compared. By a count of mentions, Takesaki's three volumes (text not held) have the largest share, about 56 of about 210, then anantharaman-popa with about 46.

Research link: Layer 13 states Connes's injective-iff-hyperfinite theorem and the uniqueness of injective factors (Connes 1976; Haagerup 1987, 1989, 2016); Layer 5's tracial states feed the II₁ case and AmenableTracesOnCStarAlgebras. Rests on the README's Summary and hiai-lectures lines 327–338, haagerup-2016 lines 49–53.

## Not verifiable

- The seeded sample (13.1, 13.2) is untouched by the change and was not read again; what the previous review could not verify there stands: tomiyama-1957 Theorem 1 (the cached text is an access-refusal page), the page numbers of Jones §16.2 (the cache holds another version of the notes), the uncertified arveson-1969, haagerup-1985, haagerup-1987 and connes-stormer-1978, and Takesaki I and III (no text held).

## Source issues

- none

## For the human reviewers

- Not tested: Takesaki's volumes I–III have the most mentions in the README (about 56) and no text is held; wording and arrangement were not compared with them. The change itself cites no source.
