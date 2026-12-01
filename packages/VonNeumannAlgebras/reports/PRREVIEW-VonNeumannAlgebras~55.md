# Review of VonNeumannAlgebras (pull request #3391 at f45d14a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `e4921d5`. The change adds one cross-reference after the definition of tracial states in Layer 5; its mathematical claim (on a unital C*-algebra the Layer 5 predicate, restricted to positive continuous functionals, is the tracial state of AmenableTracesOnCStarAlgebras §1.1) was recomputed and holds, no layer, item or heading of `main` is removed, and the seeded sample in Layer 13 agrees with its sources. There are no findings, so the folder is accepted, with two small corrections and one format note, none blocking: the added sentence calls a file and two declarations "already in Tau Ceti" although the Tau Ceti this repository pins has none of them, and the description does not say so. The folder has not changed since the previous review, so its two corrections and its note stand as they were. One fact is recorded for the human reviewers.

## C01 — The added sentence says the tracial-state predicate is "already in Tau Ceti", but the pinned Tau Ceti has neither the cited file nor either cited declaration

An implementer working at this repository's pin will not find what the pointer names, and a reader of the record takes the library to hold a declaration it does not hold at the pin. In Layer 5 (lines 1585–1587) the sentence reads "already in Tau Ceti as `PositiveContinuousLinearMap.IsTracialState` (`TauCeti/Analysis/CStarAlgebra/State/Tracial.lean`, with `isTracialState_iff_map_one` …)". The Tau Ceti that `lake-manifest.json` pins is `2fd255d`: its `TauCeti/Analysis/CStarAlgebra/` has no `State/` directory, and `IsTracialState` occurs nowhere in its sources. The file enters Tau Ceti in a later commit (`6234b02`, "tracial states of C*-algebras and the tracial state space").

The mathematics of the sentence is right. At the pin, §1.1's predicate is that roadmap's own `IsTracialState` (its `Suggested.lean`, line 74), the `0`-KMS condition of the trivial action, which `TauCeti.CStarAction.isKMSState_zero_iff` (`TauCeti/Analysis/CStarAlgebra/Action/KMS/Basic.lean`, line 237) turns into `‖τ‖ = 1` and `τ(ab) = τ(ba)`; on a unital algebra `‖τ‖ = τ(1)` by Mathlib's `PositiveContinuousLinearMap.ofReal_opNorm_eq_map_one` (`Mathlib/Analysis/CStarAlgebra/PositiveLinearFunctional.lean`, line 74).

The smallest repair keeps the reference to §1.1 and changes only the library clause. Either replace "already in Tau Ceti as … for the form `τ(1)=1`)" by what the pin has, for example "which the pinned Tau Ceti characterises as the `0`-KMS states of the trivial action (`TauCeti.CStarAction.isKMSState_zero_iff`); the norm condition is `τ(1)=1` by Mathlib's `PositiveContinuousLinearMap.ofReal_opNorm_eq_map_one`", or drop the clause until the pin contains the module.

## C02 — The description lists the two Tau Ceti declarations as verified at a commit that is not this repository's pin, without saying that the pin lacks them

Under "What was verified" the description says the declarations for the other roadmaps were "read in Tau Ceti at `b16b8b6a77a`", while the line above it reads other declarations "at this repository's pin `2fd255d`"; the B1 row says the sentence points "to `PositiveContinuousLinearMap.IsTracialState` in the library". A reader takes the declarations to be available to this repository; at the pin they are not (C01). Text that would be right: "`PositiveContinuousLinearMap.IsTracialState` and `PositiveContinuousLinearMap.isTracialState_iff_map_one` are in Tau Ceti at `b16b8b6a77a`, later than the pinned `2fd255d`, which has neither". If C01 is repaired, the B1 row describes the new wording instead.

## N01 — `isTracialState_iff_map_one` is written without its namespace

On line 1587 the full name is `PositiveContinuousLinearMap.isTracialState_iff_map_one`. Unqualified, it reads as a name this roadmap's `Suggested.lean` declares, which it does not. Moot if the repair of C01 removes the name.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Added: V5 predicate on positive continuous τ, unital A, equals §1.1's tracial state | `M₂`: normalised trace, `Tr`, `x↦x₁₁` | normalised: τ(1)=1=‖τ‖, both hold; `Tr`: τ(1)=2=‖τ‖, both fail; `x↦x₁₁`: τ(e₁₂e₂₁)=1, τ(e₂₁e₁₂)=0, both fail | agree | none |
| Added, degenerate cases | zero algebra; `ℂ`; `B(ℓ²)` | zero: τ(1)=0≠1 and ‖τ‖=0≠1, none either side; `ℂ`: identity on both; `B(ℓ²)`: 1=s*s, ss*=p with 1−p∼1 forces τ(1)=2τ(1), none | agree | none |
| Added: `τ(1)=1` versus norm one | Mathlib `ofReal_opNorm_eq_map_one` (line 74); nonunital `c₀` | unital: ‖τ‖=τ(1), conditions coincide; `c₀` has no 1, excluded by the sentence's "unital" | holds as scoped | none |
| Added: "already in Tau Ceti" | pin `2fd255d`; later commit `6234b02` | pin: no `State/` directory, 0 occurrences of `IsTracialState`; later commit adds `State/Tracial.lean` | false at the pin | C01 |
| Added: cross-reference to AmenableTraces §1.1 | that README on `main`, lines 122–130, 1983, 1991; its `Suggested.lean` line 74 | §1.1: state with τ(ab)=τ(ba), defined as the 0-KMS condition; its scope names V5 for von Neumann algebras | as cited | none |
| 13.1 Tomiyama locators (seeded) | hiai-lectures lines 2592, 2666–2667, 2695; peterson-notes lines 3944–3950; anantharaman-popa lines 13607–13616 | Hiai Thm 6.5: norm-one projection gives (ii), (v) of 6.4, no unit assumed; Peterson 6.2.1: unital, ‖E‖≤1; A–P A.4: unital, three equivalent conditions | as cited | none |
| 13.1 Check: bimodularity on `M₂` | a=diag(2,3), b=diag(5,7), x=[[1,2],[3,4]] | axb=[[10,28],[45,84]], E(axb)=diag(10,84); aE(x)b=diag(2·1·5,3·4·7)=diag(10,84) | holds | none |
| 13.1 Check: third map not positive; transpose not CP | all-ones matrix; `Σe_ij⊗e_ij` | image [[1,0],[1,1]], not self-adjoint; partial transpose is the flip, value −1 on e₁⊗e₂−e₂⊗e₁ | holds | none |
| 13.2 amenability criteria (seeded) | anantharaman-popa lines 7191, 7198, 7269, 7333–7337, 7413–7418, 7532–7535 | 10.2.9: positive finite-rank T, ‖T‖₂=1; 10.3.1: finite-rank projection, ‖uPu*−P‖₂<ε‖P‖₂; 10.3.4: n positive finite-rank elements | as cited | none |
| 13.2 AFD and uniqueness (seeded) | anantharaman-popa lines 7685, 7697, 7702, 8294–8299, 8358–8360, 8371–8377; haagerup-2016 lines 49–53 | 11.2.2(3): f.d. subalgebras with M's unit; 11.2.3: infinite-dimensional subfactors of R; AFD defined before 11.2.4; Haagerup Thms 1.1, 1.2 | as cited | none |
| 13.2 III_λ, CFW, Hiai §1.8, Peterson 6.3.8 (seeded) | haagerup-1989 lines 31–34, 52, 1177; connes-feldman-weiss lines 265, 281, 336–339, 520–521; hiai-lectures lines 327–335; peterson-notes lines 4146–4150 | Haagerup: σ_(t₀)=id, p. 265, Thm 6.1; CFW Thm 10 hyperfinite iff amenable; Hiai: sequential AFD, Connes 1976; Peterson: hypertrace iff expectation | as cited | none |

- Source locators checked against the text: 24, all in the seeded sample (13.1–13.2, untouched by the change), in anantharaman-popa (printed page = extraction page − 6, checked on eight locators), hiai-lectures, peterson-notes, haagerup-2016, haagerup-1989, connes-feldman-weiss. The added sentence carries no source locator and the README flags none as unverified.
- Record: the heading lists of the merge-base README and of this head are identical (14 layers); the diff appends four lines to one Layer 5 paragraph and removes no item.
- Library at the pins: Tau Ceti `2fd255d`, `TauCeti.CStarAction.isKMSState_zero_iff` (`Action/KMS/Basic.lean`:237), `IsTracialState` absent from the tree; Mathlib `1b1ccf4`, `PositiveContinuousLinearMap.ofReal_opNorm_eq_map_one` (`PositiveLinearFunctional.lean`:74).
- Cross-roadmap citations resolved: 1 (AmenableTracesOnCStarAlgebras §1.1, on `main`; it consumes VonNeumannAlgebras V0 and V5, and the new mention is a cross-reference, not a supply edge). Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Automatic checks: two flags, both real: the name `PositiveContinuousLinearMap.IsTracialState` is not at the pins (C01), and `isTracialState_iff_map_one` is unqualified (N01).
- Elaboration: `lake env lean` on `TauCetiRoadmap/VonNeumannAlgebras/Suggested.lean` gave 33 `declaration uses sorry` warnings and nothing else. The diff does not touch the file, so the one-tactic probe and the `#check` comparison were not repeated; the worker's elaborated signatures show no lost binder.
- Outside the folder: every other change of the pull request lies in the 17 roadmap folders it owns. Its merge-order block places this pull request before the other open one that changes this folder.
- Previous review: no findings. Its C01, C02 and N01 are not repaired (the folder and the quoted sentences are unchanged) and are raised again above under the same numbers.

Overlap check: read AmenableTracesOnCStarAlgebras, CStarAlgebras and FactorRigidity (on `main`) and BanachSpaceTheory, AutomorphicSpectralTheory and AlmostPeriodicityAndBohrSets (open); the list by named results is empty. Shared object: the tracial-state predicate. AmenableTracesOnCStarAlgebras §1.1 owns it for positive functionals on C*-algebras, VonNeumannAlgebras V5 for linear functionals on Mathlib's concrete `VonNeumannAlgebra`; AmenableTraces' scope already records the split, and the change adds the reciprocal pointer. No second owner.

Source independence: changed passages only; 1 added passage compared with its 2 referents (AmenableTracesOnCStarAlgebras §1.1 and the pinned KMS module), no source text cited, nothing shared beyond declaration names. No layer is added, removed or reordered, so the arrangement was not compared. By a count of mentions, Takesaki's three volumes (text not held) have the largest share, about 56 of about 210, then anantharaman-popa with about 46.

Research link: Layer 13 states Connes's injective-iff-hyperfinite theorem and the uniqueness of injective factors (Connes 1976; Haagerup 1987, 1989, 2016); Layer 5's tracial states feed the II₁ case and AmenableTracesOnCStarAlgebras. Rests on the README's Summary and hiai-lectures lines 327–338, haagerup-2016 lines 49–53.

## Not verifiable

- tomiyama-1957, Theorem 1, pp. 608–609 (13.1, untouched): the cached text is an access-refusal page, not the paper.
- Jones, §16.2, pp. 113–114 (13.2): the cache holds the 2009 version of the notes, where §16.2 is on pp. 107–108 (jones-vna line 3380); the page numbers of the cited version could not be checked.
- arveson-1969 Theorem 1.2.3 and haagerup-1985 §§2–5, haagerup-1987, connes-stormer-1978 (13.1–13.2): settled as uncertified, cited by locator.
- Takesaki I and III (Theorem IV.4.9; XV.3; XVI.1.9, XVI.1.22–1.23; XVII.3.12) in 13.2: no text is held.

## Source issues

- **Misprint** in anantharaman-popa at Appendix A.4, p. 314 (line 13607): the source spells Tomiyama's name with two letters transposed when attributing the norm-one projection theorem; it should be Tomiyama, as in its bibliography; affects nothing.

## For the human reviewers

- Not tested: Takesaki's volumes I–III have the most mentions in the README (about 56) and no text is held; wording and arrangement were not compared with them. The change itself cites no source.
