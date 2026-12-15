# Review of HeegaardFloer (pull request #6212 at d311ad4)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `7da0b3f`, together with the pull request's title and description. The three GeometricCurrents citations now read "G1–G3a and G4a", which repairs the previous review's one small correction, and the three mentions of HamiltonianSystems, a roadmap that is not on `main`, are gone without leaving a dangling sentence. The title and description agree with the folder's change at this head. No finding, no small correction, no format note, and nothing left for the human reviewers to decide.

## Previous findings

- The previous review, of `7da0b3f`, had no finding (no R01).
- C01 of that review (the bare "G4" in "G1–G3a, G4 and G4a") — repaired: "GeometricCurrents G1–G3a and G4a" in the prose and the `*Needs:*` line of 1.4 and in Layer 1's Dependencies.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Citation set of 1.4 and Layer 1 Dependencies (README lines 506, 563, 1445) | GeometricCurrents headings at the merge base and at this head | base "G1–G4a" = {G1, G2, G3, G3a, G4 (heading with no text), G4a}; head "G1–G3a and G4a" = {G1, G2, G3, G3a, G4a}; G3b, G3c follow G3a | same sections with text; G3b, G3c, G4b–G4k excluded | none |
| GeometricCurrents G3 integral comparison (cited by 1.4) | ℝP², d₂ = ±2, d₁ = 0 | over ℤ: H₂ = ker(2) = 0, H₁ = ℤ/2, H₀ = ℤ; over ℝ: H₁ = 0 | integral coefficients needed, as 1.4 says; G3's route names G4a's deformation, so G4a belongs in the list | none |
| 4.1 (F2.1) contraction inverse and its df specialization `ι_(X_f)ω=df`, the passage that lost the HamiltonianSystems sentence | ω = dx∧dy on ℝ²; f = x; f = (x²+y²)/2; ω = 0 | ι_Xω = Xˣdy − Xʸdx; f = x gives X = −∂_y; f = (x²+y²)/2 gives X = y∂_x − x∂_y; ω = 0 has no inverse | the remaining text still states the inverse and its df case; nothing now refers to the removed sentence | none |
| Scope sentence listing consumers (line 54–57) | each roadmap named, on `main` | DGFloer, MorseNovikov, AnalyticStableMaps, ComplexCurveModuli, ConvexityToric, CotangentLagrangian, HamiltonianReduction, HamiltonianFloerOperations, FukayaTheory: folders present; HamiltonianSystems: no folder, and no longer named | sentence true at this head | none |

The rows of the previous review for untouched statements stand as in that review, of `7da0b3f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 (M.4) | GeometricCurrents G1 | yes | yes: currents, boundary, mass | text unchanged since `7da0b3f` |
| 1.4 (M.4) | GeometricCurrents G2 | yes | yes: integral carriers, pushforward, transverse pullback, rank drop | text unchanged since `7da0b3f` |
| 1.4 (M.4) | GeometricCurrents G3 | yes | yes: integral-current homology isomorphic to singular homology over ℤ | text unchanged since `7da0b3f` |
| 1.4 (M.4) | GeometricCurrents G3a | yes | yes: Lipschitz chains used by G3's comparison | text unchanged since `7da0b3f` |
| 1.4 (M.4) | GeometricCurrents G4a | yes | yes: deformation, approximation and local fillings, which G3's comparison uses | text unchanged since `7da0b3f` |
| 1.4 (M.4) | MorseTheory M2 | yes | yes: Layer 2 (M2), compact-band deformation, handles and cells, on `main` | untouched words of the changed line |
| Layer 1 Dependencies | GeometricCurrents G1–G3a, G4a | yes | as the rows above | — |

- Changed passages: 6 (three citations, three removals), each read at this head in its paragraph; no heading, statement, Check or Lean declaration changed; `Suggested.lean` is identical to the merge base.
- Seeded sample: of the fifteen targets only 4.1 lies in a changed passage; the change removes a consumer sentence there and touches no source locator. 1.4's Hutchings locators were read in the previous review and its statement is unchanged. The README flags no locator as unverified.
- Cross-roadmap citations resolved: 6 (five GeometricCurrents sections at this head, MorseTheory M2 on `main`). GeometricCurrents changed since `7da0b3f` only after G4a (G4c onwards, G7's consumer sentences and its References), so the five cited sections are as the previous review read them.
- Record: 9 layers at the merge base, none removed, retitled or added.
- Elaboration of `TauCetiRoadmap/HeegaardFloer/Suggested.lean` with `lake env lean`: six `sorry` warnings (lines 69, 82, 114, 125, 149, 172), nothing else. The automatic checks all passed at this head.
- Dependency check: `depcheck: 29 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the pull request's own roadmap folders changes.
- Pull-request text against this head: the title's "34 sections in five roadmaps" equals the table's 13 + 6 + 5 + 5 + 5; "the eight READMEs changed here" equals the eight READMEs of the diff; "Three range citations in HeegaardFloer … now name exactly the sections they named before" matches the three changed lines (G4's heading carries no text of its own); "HeegaardFloer also no longer names HamiltonianSystems … (its scope and ownership, §4.1 and its downstream consumers)" matches the three removals, and that roadmap has no folder on `main`. No sentence contradicted, no change of this folder left unstated.
- The two other open pull requests that change this folder merge cleanly with this one; no id this README cites is dropped by an open pull request, and this pull request drops no id.

Overlap check: read DGFloer, FukayaTheory, AnalyticStableMaps, PseudoholomorphicCurveAnalysis; nothing shared. Integral currents and their homology comparison are GeometricCurrents' (G2–G3); the comparison of 1.4 and the contraction inverse of 4.1 are this roadmap's.

Source independence: changed passages only: 6 changed passages compared with 1 source (Hutchings' notes, for the text around 1.4), none shared; the changes replace a list of supplier sections and delete consumer mentions, and carry no source wording. No share or arrangement computed: no layer is added, removed or reordered.

Research link: the roadmap builds integral Morse homology and the Fredholm and holomorphic-curve foundations for the Heegaard Floer invariants of Ozsváth–Szabó (2001) and Perutz's handleslide invariance (2008); 1.4 is the Morse/singular comparison of Hutchings' lecture notes. Rests on the README's summary and references.

## Not verifiable

- 4.1's locator into Lee, *Introduction to Smooth Manifolds*, second edition (Theorem 9.48 and Lemma 9.19): the book is not among the texts held for this roadmap and has no open copy; the locator is untouched text and the change does not bear on it.

## Source issues

- **Gap** in Hutchings, *Lecture notes on Morse homology*, at Proposition 3.2, footnote 13, printed p. 14: the source says the evaluation map on the compactified descending manifold is smooth, and its footnote records that this was not checked; it should be proved, for instance under local-model hypotheses on the metric near critical points; affects the proof.

## For the human reviewers

- none
