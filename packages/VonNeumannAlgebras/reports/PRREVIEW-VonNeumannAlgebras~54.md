# Review of VonNeumannAlgebras (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `e4921d5`. The change adds one cross-reference after the definition of tracial states in Layer 5. I recomputed its mathematical claim (on a unital C*-algebra, the Layer 5 predicate restricted to positive functionals is the tracial state of AmenableTracesOnCStarAlgebras §1.1) and it holds. No layer, item or heading of `main` is removed, and the seeded sample in Layer 13 matches its sources. There are no findings, so the folder is accepted with two small corrections and one format note, none of them blocking. The main correction is that the sentence says a Tau Ceti file and two declarations are "already in Tau Ceti", but they are absent from the Tau Ceti this repository pins; they exist only in later commits. The second correction is the matching sentence in the description. Nothing is left for a human to decide.

## C01 — The added sentence says the tracial-state predicate is "already in Tau Ceti", but the pinned Tau Ceti has neither the cited file nor either cited declaration

An implementer working at this repository's pin will not find what the pointer names. A reader of the record would also think that the library has a declaration it does not have at the pin. The sentence in Layer 5 (lines 1585–1587) reads "already in Tau Ceti as `PositiveContinuousLinearMap.IsTracialState` (`TauCeti/Analysis/CStarAlgebra/State/Tracial.lean`, with `isTracialState_iff_map_one` …)". The Tau Ceti that `lake-manifest.json` pins, both here and on `main`, is `2fd255d`. It has no directory `TauCeti/Analysis/CStarAlgebra/State/`, and its sources contain no occurrence of `IsTracialState`. The file and both declarations do exist in later Tau Ceti commits (for example `e85c449`), where the predicate is defined as the `0`-KMS condition of the trivial action.

At the pin, the predicate of AmenableTracesOnCStarAlgebras §1.1 is that roadmap's own `IsTracialState`, declared in its `Suggested.lean` at line 74. It rests on Tau Ceti's `TauCeti.CStarAction.isKMSState_zero_iff`, found at `TauCeti/Analysis/CStarAlgebra/Action/KMS/Basic.lean`, line 237. The mathematics of the sentence is right. For a positive functional on a unital C*-algebra, ‖τ‖ = τ(1) by Mathlib's `PositiveContinuousLinearMap.ofReal_opNorm_eq_map_one` (`Mathlib/Analysis/CStarAlgebra/PositiveLinearFunctional.lean`, line 74). So `τ(1)=1` together with positivity and traciality is exactly a tracial state in the sense of §1.1.

The smallest repair keeps the reference to §1.1 and changes only the library clause. One option is to replace "already in Tau Ceti as … for the form `τ(1)=1`)" with what the pin has, for example: "which the pinned Tau Ceti characterizes as the `0`-KMS states of the trivial action (`TauCeti.CStarAction.isKMSState_zero_iff`); the norm condition becomes `τ(1)=1` by Mathlib's `PositiveContinuousLinearMap.ofReal_opNorm_eq_map_one`". The other option is to drop that clause until the pin contains the module.

## C02 — The description reports the two Tau Ceti declarations as verified without saying that the Tau Ceti it read is not this repository's pin

The description says, under "What was verified", "Library declarations, read in Tau Ceti at `b16b8b6a77a`". For Mathlib, by contrast, it says "at this repository's pin `1b1ccf4`". The B1 row says the sentence points "to `PositiveContinuousLinearMap.IsTracialState` in the library". A reader would take these declarations to be available at the pin, but the pinned Tau Ceti, `2fd255d`, has neither of them. Text that would be right: "`PositiveContinuousLinearMap.IsTracialState` and `PositiveContinuousLinearMap.isTracialState_iff_map_one` are in Tau Ceti at `b16b8b6a77a`, later than the pinned `2fd255d`, which has neither". If C01 is repaired, the B1 row would instead describe the new wording.

## N01 — `isTracialState_iff_map_one` is written without its namespace

On line 1587, the full name is `PositiveContinuousLinearMap.isTracialState_iff_map_one`. Written without its namespace, the name reads as one that this roadmap's `Suggested.lean` declares, and it does not declare it. This note is moot if the repair of C01 removes the name.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Added: the V5 predicate, for a positive continuous τ on unital A, equals §1.1's tracial state | `M₂`: `tr₂`, `Tr`, `x↦x₁₁` | `tr₂`: τ(1)=1 and ‖τ‖=1, both hold; `Tr`: τ(1)=2, ‖Tr‖=2, both fail; `x↦x₁₁`: τ(e₁₂e₂₁)=1≠0=τ(e₂₁e₁₂), both fail | agree | none |
| Added, degenerate cases | zero algebra (H=0); `ℂ`; `B(ℓ²)` | zero: τ(1)=τ(0)=0≠1 and ‖τ‖=0≠1, none on either side; `ℂ`: id on both; `B(ℓ²)`: τ(1)=2τ(1) on both | agree | none |
| Added: the form `τ(1)=1` versus norm one | Mathlib `ofReal_opNorm_eq_map_one` at the pin (line 74); `c₀` | unital: ‖τ‖=τ(1), so the two conditions agree; `c₀` has no unit and falls outside the sentence's "unital" | holds as scoped | none |
| Added: "already in Tau Ceti" | Tau Ceti `2fd255d` (pin); later `e85c449` | pin: no `State/` directory, 0 hits for `IsTracialState`; `e85c449`: the file defines it as the 0-KMS condition | false at the pin | C01 |
| Added: cross-reference AmenableTraces §1.1 | that README on `main`, lines 122–180, 1975–1990; its `Suggested.lean` line 74 | §1.1: a state with τ(ab)=τ(ba), defined as the 0-KMS condition; its scope records agreement with V5 | as cited | none |
| 13.1: Tomiyama locators (seeded) | hiai-lectures lines 2592–2604, 2666 (pp. 53–56); peterson-notes lines 3944–3971 (p. 98); anantharaman-popa line 13610 (p. 314) | Hiai: norm-one projection gives (ii) and (v) of Thm 6.4. Peterson: unital, conditional expectation defined as unital CP. A–P: unital equivalence | as cited | none |
| 13.1 Check: bimodularity on M₂ | a=diag(2,3), b=diag(5,7), x=[[1,2],[3,4]] | axb=[[10,28],[45,84]], so E(axb)=diag(10,84); aE(x)b=diag(2·1·5, 3·4·7)=diag(10,84) | holds | none |
| 13.1 Check: the third map is neither a projection nor positive | `x₁₁e₁₁+x₂₂e₂₂+x₁₂e₂₁`; x the all-ones matrix | P(P(x))=x₁₁e₁₁+x₂₂e₂₂≠P(x) when x₁₂≠0; P(all-ones)=[[1,0],[1,1]], not self-adjoint | holds | none |
| 13.2: projection and operator forms (seeded) | anantharaman-popa lines 7333 (Thm 10.2.9, p. 164), 7413 (Thm 10.3.1, p. 166), 7532 (Thm 10.3.4, p. 168), 7269 (Prop 10.2.5, p. 163) | finite-rank P with ‖uPu*−P‖₂<ε‖P‖₂; positive finite-rank T for the trace clause; hypertrace iff amenable | as cited | none |
| 13.2 Check: ℂ² with τ(a,b)=(a+2b)/3 | rank-one P onto (α,β), t=\|α\|²; u=(1,−1); ε=1/10 | ‖[u,P]‖²=8t(1−t)≤1/100 gives t<0.00126 or t>0.99874; the trace clause needs t∈[0.233,0.433]; P=1 gives 1/2 | holds | none |
| 13.2 Check: the operator form on the same ℂ² | T=diag(3^(−1/2),(2/3)^(1/2)) | ‖T‖²=1/3+2/3=1; Tr(xT²)=a/3+2b/3=τ(x); T commutes with u | holds | none |
| 13.2: AFD and uniqueness locators (seeded) | anantharaman-popa lines 7685–7702 (p. 173), 8294 (p. 186), 8358, 8371, 8376 (p. 188); haagerup-2016 lines 49–53 (p. 2) | Thm 11.2.2(3): f.d. subalgebras with M's unit; Rem 11.2.3: subfactors of R; Haagerup 2016 Thms 1.1–1.2 | as cited | none |
| 13.2: III_λ, CFW and Hiai §1.8 (seeded) | haagerup-1989 lines 31–52 (p. 265), 1177 (p. 303); connes-feldman-weiss lines 265–339, 520; hiai-lectures lines 327–337 (p. 9) | Thm 6.1 assumes σ^φ_(t₀)=id; Defs 5–6, Prop 7, Thm 10 (hyperfinite iff amenable); Connes's AFD iff injective | as cited | none |

- Source locators checked against the text: 27, all in the seeded sample (Layer 13.1–13.2, untouched by the change), in anantharaman-popa, hiai-lectures, peterson-notes, haagerup-2016, haagerup-1989 and connes-feldman-weiss. The added sentence carries no source locator, and no locator in the README is flagged as unverified.
- Record: the merge-base README and this head have identical heading lists and 14 layers each. The diff only appends four lines to the Layer 5 definition paragraph and removes no item.
- Library at the pins: Tau Ceti `2fd255d`, `TauCeti.CStarAction.isKMSState_zero_iff` (`Action/KMS/Basic.lean`:237), with `IsTracialState` absent from the whole tree; Mathlib `1b1ccf4`, `PositiveContinuousLinearMap.ofReal_opNorm_eq_map_one` (`PositiveLinearFunctional.lean`:74).
- Cross-roadmap citations resolved: AmenableTracesOnCStarAlgebras §1.1 (on `main`). That roadmap consumes VonNeumannAlgebras V0, and the new mention is a cross-reference, not a supply edge. Dependency check: `depcheck: 7 roadmaps, 97 edges, 0 problem(s)`.
- Automatic checks: two flags, both real. The name `PositiveContinuousLinearMap.IsTracialState` is not found at the pins (C01), and `isTracialState_iff_map_one` is presented unqualified (N01).
- Elaboration: `lake env lean` on `TauCetiRoadmap/VonNeumannAlgebras/Suggested.lean` exited 0 with 33 `declaration uses sorry` warnings and nothing else. The diff does not touch the file, so the one-tactic probe and the `#check` comparison were not repeated; the worker's elaborated signatures show no lost binder.
- Outside the folder: the pull request's other changes all lie in the 17 roadmap folders that it owns. The description's merge-order block sets this pull request before the other open pull request (`RiemannHypothesisForDirichletLFunctions`), which also changes this folder.
- Previous review: it had no findings. Its small correction and format note concern V9.IntegrableDiscreteSeries, an item added by the other open pull request that changes this folder; the item is absent from this head, so nothing here repairs them or is affected by them.

Overlap check: read AmenableTracesOnCStarAlgebras, CStarAlgebras and FactorRigidity (on `main`), and BanachSpaceTheory, AutomorphicSpectralTheory and AlmostPeriodicityAndBohrSets (open); the list of closest results was empty. Shared object: the tracial-state predicate. AmenableTracesOnCStarAlgebras §1.1 owns it on positive functionals of C*-algebras, and VonNeumannAlgebras V5 owns it on Mathlib's concrete `VonNeumannAlgebra` carrier. AmenableTraces' scope (its lines 1979–1983) already records the split and the agreement, and the change adds the reciprocal pointer. No second owner.

Source independence: changed passages only. One added passage, compared with its two referents (AmenableTracesOnCStarAlgebras §1.1 and the Tau Ceti module docstring); it cites no source text and shares no wording beyond declaration names. No layer is added, removed or reordered, so the arrangement was not compared. The largest share of the README's locators is anantharaman-popa, about 41 of about 160 by a pattern count.

Research link: Layer 13 states Connes's injective-iff-hyperfinite theorem and the classification of injective factors (Connes 1976; Haagerup 1985, 1987, 1989, 2016). Layer 5's tracial state and its uniqueness on factors feed the II₁ case and AmenableTracesOnCStarAlgebras. This rests on the README's Summary and References, haagerup-2016 lines 46–56, and hiai-lectures lines 327–337.

## Not verifiable

- tomiyama-1957, Theorem 1, pp. 608–609 (13.1, untouched): the cached text is an access-refusal page, not the paper.
- Jones, §16.2, pp. 113–114 (13.2): the README cites the 2015 version of the notes, and the cache holds the 2009 version. There, §16.2 and Theorem 16.3.1 carry the same numbers on pp. 107–108, so only the page numbers could not be checked.
- arveson-1969 Theorem 1.2.3 and haagerup-1985 §§2–5 (13.1–13.2): settled as uncertified and cited by locator.
- Takesaki I and III (Theorem IV.4.9; XV.3; XVI.1.9, XVI.1.22–1.23; XVIII.1.1, 2.1–2.9) and Runde 6.4.14, 6.4.24–6.4.25 (13.2): no text is held.

## Source issues

- **Misprint** in anantharaman-popa at Appendix A.4, p. 314 (line 13607): the source spells Tomiyama's name with two letters transposed when it attributes the norm-one projection theorem; it should be Tomiyama, as in its bibliography; affects nothing.

## For the human reviewers

- none
