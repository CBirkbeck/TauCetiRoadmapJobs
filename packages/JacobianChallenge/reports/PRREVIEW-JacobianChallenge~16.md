# Review of JacobianChallenge (pull request #8015 at 186deeb)
**Verdict:** accepted

**Summary.** An incremental re-review of 43 changed lines since `023b736`: all of them are section F.4 with its Scope clause and its reference, which a merge of `main` brought in unchanged; the pull request's own text in this folder (E.8 and its three list lines) is the same as before, and the folder differs from `main` by exactly those 59 inserted lines. There is no finding; one small correction, on untouched text and for a separate pull request, does not block. Nothing is left for the human reviewers to decide.

## C01 — Untouched text: README, C.3 (line 518), C.7 (line 698) and the SchemeAndStackFoundations contract (line 1600) present a proposed name as an existing declaration

These passages say the theorem on formal functions is exported as `Scheme.Modules.Cohomology.formalFunctionsIso` in `TauCeti/AlgebraicGeometry/Cohomology/FormalFunctions.lean`. The pinned Tau Ceti has neither the file nor the name, and SchemeAndStackFoundations itself calls both a proposed file and name. Saying that the name is proposed would make the two roadmaps agree. This is for a separate pull request; this one need not touch it.

## Previous findings

- C01 — not repaired: untouched text, not this pull request's; lines 518, 698 and 1600 still give `formalFunctionsIso` as existing. Repeated above as C01.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| F.4 tower identity (main's text, arrived by the merge) | sources and targets of both sides | left: `(Jac X)_L → Jac(X_L) → Jac((X_K)_L)`; right: `(Jac X)_L → ((Jac X)_K)_L → (Jac(X_K))_L → Jac((X_K)_L)` | both sides are maps `(Jac X)_L ≅ Jac((X_K)_L)` | none |
| F.4 identity extension | `K = k` | `i_{Jac X} : (Jac X)_k ≅ Jac X`, `J(i_X⁻¹) : Jac X ≅ Jac(X_k)`; composite `(Jac X)_k ≅ Jac(X_k)`, the type of `b_{k,k}(X)` | well typed | none |
| F.4 Check, constant map | `u` through a rational point `y` | `u_T^*L` is the pullback of `L|_{y×T}` from `T`, class zero in the quotient by bundles from `T` | homomorphism zero; Check true | none |
| E.8 (text unchanged), first Check | `g = 1` | zero equations, `Γ = A^∨`, restriction is the identity of `Pic⁰(A^∨)`; map is `A ≅ Pic⁰(A^∨)` | Check true | none |
| Description: "nothing else there changes" | diff of the folder against `main` at this head | 59 insertions, 0 deletions, all in `README.md`: E.8 (52 lines), Dependencies (2), contract (2), References (3) | sentence true | none |

The rows for the untouched statements stand as in the previous review, of `023b736`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| E.8 | SchemeAndStackFoundations §2.6 | yes | yes; unchanged since `023b736` | on main |
| E.8 | SchemeAndStackFoundations §2.20 | yes | yes; unchanged since `023b736` | on main |
| E.8 | SchemeAndStackFoundations §4.13 | yes | yes; unchanged since `023b736` | on main |

- Change since `023b736`: 42 insertions and 1 deletion in `README.md`, being F.4 (38 lines), the Layer F clause of the ownership paragraph and the Jacobian Challenge reference; each is `main`'s text at the merge base `bedeb34`, and the folder's diff against `main` is the pull request's 59 lines alone. No line of E.8 or of its list lines changed; the new section took the id F.4, so E.8 keeps its id and place.
- Library declarations opened at the pin for F.4's needs line: `relativePicardDegreeZeroRepresentedPullback` (`TauCeti/AlgebraicGeometry/PicardFunctor/PicZero/Fppf/Pullback.lean`), `jacobianBaseChangeIso` (`TauCeti/AlgebraicGeometry/Curves/Picard/AbelJacobiBaseChange.lean`), `Functor.mapGrpIdIso`, `mapGrpCompIso`, `mapGrpNatIso` (`Mathlib/CategoryTheory/Monoidal/Grp.lean`), `Functor.mapIso` (`Mathlib/CategoryTheory/Iso.lean`): 6 of 6 present. `formalFunctionsIso` absent (C01).
- Cross-roadmap citations resolved: 3 (table above); the consumer's citations of JacobianChallenge §§D.8, E.3, E.4 and E.8 resolve at this head.
- Fingerprint record: 8 units (Layer E, E.1–E.7) recorded and read as editorial, 0 problems; no line of E.1–E.7 changed and the layer's Dependencies gain one sentence on E.8's suppliers, so editorial is the right kind. F.4 is on the base and makes no transition.
- Automatic checks: all passed. Dependency check (`--movable`): `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against bedeb343ae3f`. Supplier-gap check: passed. No change outside the three roadmap folders and the fingerprint record.
- `lake env lean` on `TauCetiRoadmap/JacobianChallenge/Suggested.lean`: exit 0, 14 warnings, all "declaration uses `sorry`".
- Pull request text: the title names the roadmap the pull request adds; the description's prose says that JacobianChallenge is a supplier addition, names E.8 and its three list lines, the record file and §2.31, and states that nothing else in the folder changes; all agree with the head. 6 layers at the merge base, none removed or retitled; `metadata.toml` (`math.AG`, `core = true`) unchanged.
- Filed text: none found.

Overlap check: read JacobianChallengePartII, SchemeAndStackFoundations and AlgebraicCurves (main); the other open pull request that changes this folder merges cleanly with this head; no id is added by two pull requests, none is dropped; nothing shared.

Source independence: changed passages only; no passage of the pull request's changed since `023b736` (the 43 lines are `main`'s), so 0 passages compared; the comparison of E.8 stands as in the earlier review (6 passages, 2 sources, none shared). Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap constructs the Jacobian with its Albanese property (Milne, *Jacobian Varieties*, 1986; Kleiman, *The Picard scheme*, 2005). E.8 is the embedding step that OAI26TCD (2026, Proposition 13.2) uses to reduce finiteness of Ш over function fields to Jacobians. Rests on the README Summary and OAI26TCD p. 62.

Scope: mainstream mathematics — E.8 refines Milne, *Jacobian Varieties*, Theorem 10.1 (Cornell–Silverman, *Arithmetic Geometry*, Springer 1986, as the README cites it; same theorem read in Milne AV III). The closed-immersion step cites an unrefereed preprint (OAI26TCD), counted with that refereed literature; its pointer, Gabber, GAFA 11 (2001), not read.

## Not verifiable

- Seeded "Cohomology and base change", "Field base change", "Properness and geometric integrality", "Jacobian" (C.2, D.8): untouched by the change and by the pull request; not read again in this re-review.
- Milne, *Jacobian Varieties*, Theorem 10.1, pp. 198–200: settled as uncertified; as in the earlier review, read in Milne, *Abelian Varieties*, III §10.
- The Lean file the reference for F.4 links (the Jacobian Challenge repository): `main`'s text, not opened in this re-review.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
