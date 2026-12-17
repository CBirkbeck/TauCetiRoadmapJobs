# Review of QuasicoherentSheavesOnPrestacks (pull request #2450 at 917b9c0)

**Verdict:** accepted

**Summary.** Accepted: the roadmap folder is unchanged since the previous review, and this round read the pull request's title and description, sentence by sentence, against this head and found nothing that the head contradicts and no change that they leave unstated. There is no finding, no small correction and no format note; one licence observation is left for the human reviewers.

## Previous findings

- none: the previous report, of `3c18bfc`, had no finding, small correction or format note to account for.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 8.6 `not_preservesCoproducts_trivial` (the Lean statement the description quotes) | `Γ = ℤ/2`, `k = 𝔽₂`, `p = 2`; `p = 0`; `p = 1`; `Γ = 1` | `Hom(k, ⊕_i k[i]) = ∏_i Hⁱ(ℤ/2; 𝔽₂) = ∏_ℕ 𝔽₂`; `⊕_i Hom(k, k[i]) = ⊕_ℕ 𝔽₂`: not equal. `p = 0`: `0 ∣ |Γ|` false. `p = 1`: no field. `Γ = 1`: `p ∤ 1` | holds; hypotheses exclude each degenerate case; description's sentence equals the Lean signature | none |
| 8.4 contract with SchemeAndStackFoundations §1.29 (the section the last commit of the pull request touches) | `G = ℤ/2`, `P = Spec ℚ(i)` over `ℚ`, `X = G` by translation | `P ×^G G ≅ Spec ℚ(i)`: 0 rational points; `X` has 2; both finite flat over `ℚ` | holds; §1.29's statement, hypotheses and number are unchanged at this head, only a locator was added to it | none |

The rows for the untouched statements stand as in the previous review, of `3c18bfc`.

- Incremental re-review of 0 changed lines since `3c18bfc`: no layer, statement, source or Lean declaration is added, removed or restated; outside the folder the head differs from `3c18bfc` by a merge of main and by one sentence of SchemeAndStackFoundations §1.29 (two locators into Poonen 2017, a reference its README on main already lists).
- The pull request's text, checked against the diff of the three folders from the merge base: every sentence of the prose and the three paragraphs of the summary block. For this folder: the three files, 62 headings and the one declaration; `QCoh` as a right Kan extension (2.2, 2.3); flat hyperdescent with no descendability hypothesis and agreement with `moduleDescent` (3.2); `QCoh(h_X) ≃ Dqc(X)` (5.3); Layer 8's four statements; spectral prestacks and lisse-étale `D_qc` under Scope and ownership. For SchemeAndStackFoundations: §1.28 and §1.29 stand after §§1.26–1.27 and before §§1.31–1.32, which is now the numbering of main itself; the SGA 1 reference, the contract lines, the reworded ownership sentence and the removed deferral are in the diff. For ReductiveGroups: §3A.8 at the end of Layer 3A; the reworded passages are in Scope and ownership, the supplier contracts, How to read the build, the standing hypotheses and target list of Layer 3A, §3A.2, §3A.6, §7.1, §7.3, the Dependencies of Layers 3A and 7, §9B.0 and Downstream consumers, each as the description says; `StructureAcceptance.orbit_locallyClosed` and its import leave `Suggested.lean` and its docstring lists the pinned theorem. The description on GitHub is the text read here, at the same head.
- Cross-roadmap citations resolved at main: PrismaticCohomologyPartII §4.0, LanglandsParameterStacks §§1.7–1.8, HabiroCohomologyFoundations §§1.27–1.28 exist with the subjects the description gives; at this head SchemeAndStackFoundations §§1.28–1.29 and ReductiveGroups §3A.8.
- Library declarations: the 12 Tau Ceti files and 13 `TauCeti.*` names the README cites were found at the pin; the pins did not change since `3c18bfc`.
- Source locators: the diff adds none; BZFN Corollary 3.22 (BZFN line 1200) was read again for 8.4.
- Automatic checks: all passed. Dependency check: `depcheck: 38 roadmaps, 127 edges, 0 problem(s)`, no UPWARD or CYCLE line. Outside the three folders of the pull request the diff from the merge base is empty.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuasicoherentSheavesOnPrestacks/Suggested.lean` gives the `sorry` of `not_preservesCoproducts_trivial` as the only warning; the elaborated type carries `Field k`, `Finite Γ`, `CharP k p`, the divisibility and `HasDerivedCategory`, as 8.6 states.

Overlap check: read EnhancedDerivedSheaves, AnalyticStacks and SchemeAndStackFoundations (main, and the last also at this head); nothing shared — `D∞`, `QuasicoherentDerived` and descendable descent stay with EnhancedDerivedSheaves, cited; AnalyticStacks consumes the animated `QCoh`; SchemeAndStackFoundations owns the abelian `QCoh` on stacks, the descent of §1.28 and the twists of §1.29, cited. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only — 0 passages compared, the folder having no changed line; the arrangement was not compared again, no layer being added, removed or reordered; largest share SAG, 68 of about 213 locators, contents independent as found in the earlier review.

Research link: Layers 2–6 are the quasi-coherent sheaf theory of Lurie (SAG, 2018) and Gaitsgory–Rozenblyum (2017); Layer 8 states the perfect stacks of Ben-Zvi–Francis–Nadler (2010) and the non-compactness phenomena of Hall–Rydh and Hall–Neeman–Rydh; AnalyticStacks consumes the animated theory. It rests on the README's sources, which were read.

Scope: mainstream mathematics — derived algebraic geometry: Lurie, HTT (Princeton Univ. Press, Annals of Math. Studies 170, 2009; title page read); Ben-Zvi–Francis–Nadler, J. Amer. Math. Soc. 23 (2010) (arXiv journal reference read); Gaitsgory–Rozenblyum (AMS Surveys 221, 2017) and Hall–Rydh (Compositio Math. 153, 2017) as the README gives them.

The four tests: the field is algebraic geometry; the headline targets (flat hyperdescent, `QCoh` of a scheme, perfect stacks, non-compactness of the unit of `BΓ` in characteristic p) are stated in the sources above, with SAG and HA, author-posted and unpublished, beside them and not alone; no cited author or repository owner matches the pull request's author; the targets are used by the analytic-stack and parameter-stack roadmaps named under Downstream consumers, and the lowest rung rests on EnhancedDerivedSheaves on main and on Mathlib's `DerivedCategory` and `Rep`, against which the one Lean statement elaborates.

## Not verifiable

- The description's count of earlier review rounds ("1 independent review round and 2 red-team rounds") is a statement about the process, not about the change, and was not checked.
- The two locators into Poonen 2017 that the last commit adds to SchemeAndStackFoundations §1.29 were not opened here: they change no statement this roadmap cites and belong to that folder's own review.
- The journal of HR-perf and the series of GR-I are not printed in the copies read (an arXiv preprint and an author-posted file); they are given as the README states them.

## Source issues

- **Gap** in BZFN at Corollary 3.22, p. 24: the source says, without argument, that the map from the quotient to the classifying stack is quasi-projective; it should cite effective descent of schemes with a relatively ample linearized module, torsors not being Zariski-locally trivial; affects the proof.

## For the human reviewers

- Licence: SAG (68 of about 213 locators) and HA (37) are author-posted PDFs of unpublished books; the title page of SAG (SAG line 5) reads "Under Construction". GR-I, BZFN, HR-perf and HTT are published.
