# Review of QuasicoherentSheavesOnPrestacks (pull request #2450 at 3c18bfc)

**Verdict:** accepted

**Summary.** Accepted: the only change since the previous review is the renumbering of the two SchemeAndStackFoundations sections that §8.4 cites, from §1.26 and §1.27 to §1.28 and §1.29, and every citation of them in this roadmap, and the description of the pull request, now carries the numbers those sections have at this head. There is no finding, no small correction and no format note; one licence observation is left for the human reviewers.

## Previous findings

- none: the previous report, of `3a2488b`, had no finding, small correction or format note to account for.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 8.4 contract with SchemeAndStackFoundations §1.29, `contractedProduct_quasiProjective` (renumbered citation) | `G = ℤ/2`, `P = Spec ℚ(i)`, `R = ℚ`: `X = G` by translation; `X = ℙ¹_ℚ` through `diag(1, −1)`, `L = O(1)` | `P ×^G G = Spec ℚ(i)`: finite flat over ℚ, 0 ℚ-points; `X × Spec ℚ` has 2. Twisted datum fixes `e₁` and `i e₂` (conj: `−i e₂`, then `diag`: `i e₂`), so the twist is `ℙ(ℚe₁ ⊕ ℚ·ie₂) ≅ ℙ¹_ℚ` | holds; §1.29 at this head states the field case with the same hypotheses (finite type G, ample linearized class, torsor over `Spec R`) and conclusion (scheme, flat, quasi-projective, ample) | none |
| SchemeAndStackFoundations §1.28, `Descent.effective_of_relativelyAmple` (renumbered citation in the contract) | `Spec ℂ → Spec ℝ`, the conic `x² + y² + z² = 0`; `p` an isomorphism | `O(2)` on `ℙ¹_ℂ` descends to `O(1)` restricted to C, ample; `O(1)` would give a degree-one point, and `C(ℝ) = ∅`. For an isomorphism `X = X′` | holds; §1.28 is the section the contract's "gives the descent" clause names, and §1.29 lists it under its Needs | none |

The rows for the untouched statements stand as in the previous review, of `3a2488b`.

- Incremental re-review of the 10 lines changed since `3a2488b` (5 lines of the README, each replacing §1.27 by §1.29 or §1.26 by §1.28): the proof route and the Needs line of 8.4, the Dependencies of Layer 8, the SchemeAndStackFoundations bullet of Scope and ownership, and the contract under "From TauCetiRoadmap.SchemeAndStackFoundations". No layer, statement or Lean declaration is added, removed or restated.
- Cross-roadmap citations resolved: SchemeAndStackFoundations at this head has §1.28 "Effective descent of schemes with a relatively ample invertible module" and §1.29 "Twists of quasi-projective schemes by torsors", after main's §1.25 and before main's §1.31 and §1.32, which keep their numbers and subjects; its Downstream consumers and Scope and ownership cite the same two numbers. No citation of the old numbers remains in this roadmap: the remaining §1.27 and §1.28 are those of HabiroCohomologyFoundations, named as such in 7.3, Downstream consumers, Scope and ownership and the contracts.
- Ownership of the numbers: the open revision of SchemeAndStackFoundations that accompanies WeightedBlowUps adds §1.26 (coarse moduli of quotients by finite locally free groupoids) and §1.27 (graded quasi-coherent algebras on stacks) at its head, so the two revisions no longer give one number to two sections; no other open pull request defines §1.28 or §1.29 of that roadmap.
- Source locators: the diff adds none. Of the seeded sample only 8.4 lies in a changed passage; BZFN Corollary 3.22 (BZFN line 1200) was read again and supports the statement as written.
- The pull request's text: the description names §1.28 and §1.29, says why they take those numbers, and says that main's §1.31 and §1.32 follow them; each was checked against this head and against the head of the WeightedBlowUps revision. The rest of the description is as the previous review read it, and the folder's change against main is the three files it names.
- Automatic checks: all passed. Dependency check: `depcheck: 27 roadmaps, 117 edges, 0 problem(s)`, no UPWARD or CYCLE line. Outside the three folders of the pull request the diff against main is empty.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuasicoherentSheavesOnPrestacks/Suggested.lean` gives the `sorry` of `not_preservesCoproducts_trivial` as the only warning. The file is unchanged, so the one-tactic probes, the signature comparison and the headline list of the earlier reviews stand.

Overlap check: read EnhancedDerivedSheaves, AnalyticStacks and SchemeAndStackFoundations (main, and the last also at this head); nothing shared — `D∞`, `QuasicoherentDerived` and descendable descent stay with EnhancedDerivedSheaves, cited; AnalyticStacks consumes the animated `QCoh`; SchemeAndStackFoundations owns the abelian `QCoh` on stacks, the descent of §1.28 and the twists of §1.29, cited. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only — 5 passages compared (the five renumbered lines), which change a section number of another roadmap and rest on no source text, none shared with a source; the arrangement was not compared again, no layer being added, removed or reordered; largest share SAG, 68 of about 213 locators, contents independent as found in the earlier review.

Research link: Layers 2–6 are the quasi-coherent sheaf theory of Lurie (SAG, 2018) and Gaitsgory–Rozenblyum (2017); Layer 8 states the perfect stacks of Ben-Zvi–Francis–Nadler (2010) and the non-compactness phenomena of Hall–Rydh and Hall–Neeman–Rydh; AnalyticStacks consumes the animated theory. It rests on the README's sources, which were read.

## Not verifiable

- The description's count of earlier review rounds ("1 independent review round and 2 red-team rounds") is a statement about the process, not about the change, and was not checked.

## Source issues

- **Gap** in BZFN at Corollary 3.22, p. 24: the source says, without argument, that the map from the quotient to the classifying stack is quasi-projective; it should cite effective descent of schemes with a relatively ample linearized module, torsors not being Zariski-locally trivial; affects the proof.

## For the human reviewers

- Licence: SAG (68 of about 213 locators) and HA (37) are author-posted PDFs of unpublished books; the title page of SAG (SAG line 5) reads "Under Construction". GR-I, BZFN, HR-perf and HTT are published.
