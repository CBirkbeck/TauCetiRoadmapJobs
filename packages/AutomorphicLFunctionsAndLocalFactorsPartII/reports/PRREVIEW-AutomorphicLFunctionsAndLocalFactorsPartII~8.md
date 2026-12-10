# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #4856 at 146eab3)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `2cecffc`, together with the pull request's title and description read against this head. The change adds §10.8 (supercuspidal case) to the *Needs:* line of §10.2, which repairs the earlier small correction: the proof of HEN02 Proposition 1.9 that §10.2 cites does use the supercuspidal converse theorem, §10.8 covers that case, and §10.8 does not need §10.2, so no cycle arises. The title and description agree with the head for this folder. No finding, no small correction, one format note carried from the previous review, not blocking. The second owner of the local converse theorem (LocalFactorsOfTwistsAndTypes §6.4) stays on record as a deferred finding. Nothing is left for the human reviewers.

## N01 — Untouched text: README, Layers 0–10 and the supplier contracts

More than a hundred lines still carry line numbers of a text extraction (for example "CFK lines 63–66" in §10.0, "HEN02 line 216" in §10.2, "CPS94 line 249" in §10.3), which no reader holds. The printed locators beside them suffice; remove the line numbers in a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: the *Needs:* line of §10.2 (line 1672) now ends "…§SR.3.3 (tempered support and Langlands quotients); §10.8 (local converse theorem for GL_N, supercuspidal case)."
- N01 — not repaired: untouched text; extraction line numbers remain beside the printed locators. Carried as N01 above.
- D01 (R02 of the earlier rounds) — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §10.2 support statement, with the new need §10.8 (supercuspidal case) | HEN02 §5.3, printed p.602: π supercuspidal; π not supercuspidal; n = 2 | HEN02: supercuspidal case by Théorème 1.4 (after 1.6), other case by Proposition 5.2. §10.8: generic π, n ≥ 1, ranks ≤ max(1, n−1); n = 2 gives rank 1, as HEN02's r = 1..n−1 | supercuspidals are generic, so §10.8 covers the step used | none |
| Cycle test §10.2 ↔ §10.8 | the *Needs:* line and route of §10.8 | §10.8 needs no section of this roadmap; its route (JL18 Whittaker argument) cites only supplier sections; §10.2 → §10.8 is one-way | no cycle | none |
| §10.8 statement against the description's Sources and Overlap notes | n = 1, n ≥ 2; central characters | head: characteristic 0, n ≥ 1, no central-character hypothesis, HEN02 §1.9 first Corollaire, JL18 route; §6.4 of LocalFactorsOfTwistsAndTypes: n ≥ 2, equal central characters | description agrees with both | none |

The rows for the untouched statements stand as in the previous review, of `2cecffc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.2 | EndoscopicTransferAndUnitaryTraceComparison §10.29 | yes, "10.29 Analytic factors for segments and Langlands quotients" | yes | unchanged item of the line |
| §10.2 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes, "Layer AL.3: Rankin–Selberg theory and function-field factors" | yes | unchanged item |
| §10.2 | SmoothRepresentationsOfLocalGroups §SR.3.3 | yes, "SR.3.3 Tempered representations and the conditional Langlands classification" | yes | unchanged item |

The item the change adds, §10.8, is a section of this roadmap.

- Source locators checked against the text: 3 (HEN02 §5.3, printed p.602, HEN02 lines 652–659; HEN02 §1.4, HEN02 lines 98–100; HEN02 §1.9, Corollaire and Proposition, HEN02 lines 208–219). The seeded targets lie outside the changed passage and were not re-read.
- Cross-roadmap citations resolved: 4 (the three of the table, at this head; RiemannHypothesisForDirichletLFunctions/LocalFactorsOfTwistsAndTypes §6.4, which still has `n ≥ 2` and equal central characters and does not cite §10.8, so D01 stands).
- Library declarations opened: 0; `Suggested.lean` is unchanged and has no named declaration.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean` exits 0 with no output.
- Pull request's text against this head: the pull request changes 37 `README.md` files and 4 `Suggested.lean` files (ArithmeticLocallySymmetricSpaces, HodgeClassesForJacquetLanglands, ReductiveGroupsPartIII, ShimuraVarietiesPartII), as "README files (37) and four Lean files" says, and nothing outside `TauCetiRoadmap/`; the new-units table lists §10.8 for this roadmap; the Sources note (HEN02 §1.9, JL18, CHEN06 by locators alone, the route not passing through §10.2) and the Overlap note match the head; SmoothRepresentationsOfLocalGroupsPartII is the one supplier new to this README, and the description names it. The added need of §10.2 is internal and changes no supplier. The part of the description after the cut of the quoted text was not read.
- Record: 11 layers at the merge base, none removed or retitled; headings added: §10.8 and the SmoothRepresentationsOfLocalGroupsPartII contract; none removed.

Overlap check: read AutomorphicLFunctionsAndLocalFactors (on `main` and at this head), AutomorphicSpectralTheory (on `main`) and ExceptionalThetaCorrespondencesForG2 (on `main`) as in the previous review; one object shared, the local converse theorem for generic `GL_n`, owned here as §10.8 and also by LocalFactorsOfTwistsAndTypes §6.4 on `main` (D01, deferred); nothing else shared. Two ids this pull request adds to other suppliers (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, EndoscopicTransferAndUnitaryTraceComparison §2.17) are also added by other open pull requests: the second to merge renumbers its addition and its citations; neither is in this folder.

Source independence: 1 passage compared with 1 source (the added clause of the *Needs:* line against HEN02 §5.3), changed passages only; none shared. Largest share CFK, as in the previous review. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Layers 5–10 are the generalized doubling method and functorial transfer of Cai–Friedberg–Kaplan (CFK, 2024); Layers 1–4 the unitary doubling of Eischen–Harris–Li–Skinner (EHLS, 2020). §10.8 is Henniart's local converse theorem (HEN02, 2002), by the Whittaker route of Jacquet–Liu (JL18, 2018), used by LocalLanglandsCorrespondenceForG2. Rests on the README Summary, HEN02 and JL18.

## Not verifiable

- CHEN06, CFK22, KAP23, YAM14, GARRETT: cited by locator alone; the change does not touch them.

## Source issues

- **Misprint** in HEN02 at §5.3, printed p.602: the source says the hypothesis is equality of `γ(s, π × ρ, ψ)` with `γ(s, π′ × ρ, s)` for `π ∈ A⁰(r)`; it should be `γ(s, π′ × ρ, ψ)` for `ρ ∈ A⁰(r)`; affects nothing.

## For the human reviewers

- none
