# Review of SurfaceGroupCharacterVarieties (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: no findings, small corrections or format notes. The 55 changed lines since the previous review are generated progress and status updates inherited from main; the README and Lean statements are unchanged. The supplier references and pull-request description remain consistent with this folder. No new question requires a human decision.

## Previous findings

The review at `5ec944d` had no findings, small corrections or format notes; none requires a repair assessment.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §4.1 representation scheme, cited by the updated progress text | Γ = C₂, G = 𝔾_m; R = 𝔽₂ and 𝔽₂[ε]/(ε²) | R-points: t² = 1 gives {1}, then {1, 1+ε}; homomorphism generator images give the same sets. ε ≠ 0; ε² = 0. | Represents homomorphisms and retains the nonreduced structure | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 and Layer 6 Example | ReductiveGroups §3.6 | yes, README line 1876 | yes: ker(Ad) = Z(G), connected affine finite-type group, characteristic zero | Addition in this pull request; unchanged since the previous review |
| §6.3 sketch | ReductiveGroups §5.1 | yes, README line 2606 | yes: nonzero fixed vectors and trivial maps to multiplicative-type groups | Hypotheses cover the use |
| §6.4 sketch | ReductiveGroups §5.3 | yes, README line 2670 | yes: G = G_u ⋊ T over the algebraic closure | Updated library annotations do not change the consumed statement |
| §6.4 and supplier contract | ArithmeticGaloisRepresentations §1.17 | yes, README line 1073 on main | yes: complete reducibility implies reductive identity component | Unchanged |
| §4.1 comparison | MappingClassGroupsAndCanonicalRepresentations §1.4 | yes, README line 503 on main | yes: R_r(Γ) represents complex GL_r representations | The determinant-free construction is explicitly included |

- Change accounting: 55 lines in PROGRESS.md and STATUS.md since `5ec944d`, both identical to the merge base; 0 changed README statements, Lean declarations, layers or sources. The seeded sample meets no changed specification passage.
- Description checked against the complete folder diff: 34 README lines, no removed or added heading or declaration; both supplier requests closed as described. Repository totals agree: 91 READMEs, 15 Suggested.lean files and one fingerprint record; no changes outside the authorized folders and record.
- Automatic checks at this head: all passed, including the targeted build, dependency, section and supplier-gap checks; no false positives set aside.
- Dependency check rerun: `depcheck: 169 roadmaps, 1176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check rerun: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Direct `lake env lean` elaboration of Suggested.lean passed: 32 warnings, all declarations using `sorry`, no errors. No signature changed; no new binder or padding probe was needed.
- One source locator reopened: Sikora2012, Lemma 26, printed p. 10, supplies the complex universal representation algebra cited in §4.1. Five supplier citations resolved above; metadata retains `topic = "math.GT"` and `core = true`.
- Filed text: none found.

Overlap check: read the scopes of MappingClassGroupsAndCanonicalRepresentations, SurfaceBundlesAndMappingClassGroupsOfSpheres, BirmanHildenTheory, TeichmullerGeometry and GeometricTopologyPartII. General space isotopy and outer actions belong here; OuterAut and closed-surface Dehn–Nielsen–Baer belong to TeichmullerGeometry; the complex GL_r specialization is MappingClassGroupsAndCanonicalRepresentations §1.4, compared in §4.1; GeometricTopologyPartII consumes the general character-variety and trace constructions for knots. No new ownership is introduced. The overlap results report that #6810 merges cleanly; the two addition-id collisions concern sections this folder does not cite, and their merge-order handling is stated in the description.

Source independence: changed passages only; 0 changed README or Lean passages to compare, no new source or reused material. The largest shares remain BCGGO2024 and Sikora2012, 14 of 83 source mentions each as recorded previously. No layer was added, removed or reordered, so the arrangement comparison stands.

Research link: Layer 6 characterises reductive surface-group representations (closed orbits, complete reducibility, reductive Zariski closure), the basis of the character varieties in Bradlow–Collier–García-Prada–Gothen–Oliveira 2021, resting on Richardson 1988, Bate–Martin–Röhrle 2005 and Sikora 2009; Layers 1–3 and 7 give the mapping class action Landesman–Litt 2022 study. Rests on the README and its sources.

Scope: mainstream mathematics — character varieties of surface groups: Sikora, Trans. Amer. Math. Soc. 364 (2012); Bate–Martin–Röhrle, Invent. Math. 161 (2005); Richardson, Duke Math. J. 57 (1988); Landesman–Litt, Ann. of Math. 199 (2024). Venues as the README's references and the recorded DOIs give them, not opened on publishers' pages; no source author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made; the classifications in the pull request's record were not checked or inferred.
- RichardsonSlodowy1990 remains waived and Richardson1988 uncertified, cited by locator alone in unchanged §§6.5–6.7.

## Source issues

- none

## For the human reviewers

- none
