# Review of JacobianChallenge (pull request #8015 at 0a8d8fc)
**Verdict:** accepted

**Summary.** An incremental re-review of 103 changed lines since `b25a4d0`. All of them come from the merge of `main`: the generated `PROGRESS.md` and `STATUS.md`, and three import lines of `Suggested.lean` that follow a renaming of modules in the pinned Tau Ceti. The pull request's own text in this folder (section E.8 and its three list lines in the README) is unchanged since the previous review, which accepted it. There is no finding; one small correction, on untouched text and for a separate pull request, does not block. Both deferred points are now settled outside the folder. Nothing is left for the human reviewers to decide.

## C01 — Untouched text: README, C.3 (line 518), C.7 (line 698) and the SchemeAndStackFoundations contract (line 1561) present a proposed name as an existing declaration

These passages say the theorem on formal functions is exported as `Scheme.Modules.Cohomology.formalFunctionsIso` in `TauCeti/AlgebraicGeometry/Cohomology/FormalFunctions.lean`. The pinned Tau Ceti has neither the file nor the name, and SchemeAndStackFoundations itself calls both "a proposed file and name" (its README, line 10900). Saying that the name is proposed would make the two roadmaps agree. This is for a separate pull request; this one need not touch it.

## Deferred findings

- D01 — resolved: the pull request now carries `goals/fingerprint-changes/JacobianChallenge-f5dfe8e3.toml`, classifying the eight units of Layer E as editorial; the check reads all eight as classified.
- D02 — resolved: the SchemeAndStackFoundations addition is now §2.31, the next free id after main's §2.30; main's §2.26 keeps its subject.

## Previous findings

- C01 — not repaired: untouched text, not this pull request's; lines 518, 698 and 1561 still give `formalFunctionsIso` as existing. Repeated above as C01.
- C04 — not repaired: deferred (D01)
- C05 — not repaired: deferred (D02)

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| E.8 (cited by the consumer, text unchanged), `g = 1` | elliptic `A` | `g − 1 = 0` equations, `Γ = A^∨`; restriction is the identity of `Pic⁰(A^∨)`; map = biduality `A ≅ (A^∨)^∨` | an isomorphism, so a closed immersion; first Check true | none |
| E.8 hypothesis against its consumer | DivisorClassesOnSurfacesOverFiniteFields §5.2, `K` a global function field | `K ⊇ 𝔽_q(t)` is infinite; E.8 asks only `k` infinite, `g ≥ 1`; the consumer treats `g = 0` apart | hypothesis covered | none |
| `Suggested.lean`, three import lines | modules `PicardFunctor.Fppf`, `.Abel.Fppf`, `.PicZero.Fppf` at the pin | each is now a directory with `Basic.lean`; the file imports the three `…Fppf.Basic` modules; 14 declarations elaborate, 0 statements changed | elaborates, `sorry` the only warning | none |
| Fingerprint record, Layer E and E.1–E.7 | text of E.1–E.7 at the merge base against the head | 0 lines of E.1–E.7 changed; the layer's Dependencies gain one sentence naming E.8's suppliers; E.8 is a new unit with no entry | editorial is the right kind for all eight | none |

The rows for the untouched statements stand as in the previous review, of `b25a4d0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| E.8 | SchemeAndStackFoundations §2.6 | yes (`ample_serre_vanishing`) | yes, as in the previous review; the section is unchanged by the merge | on main |
| E.8 | SchemeAndStackFoundations §2.20 | yes (`cm_serre_duality`) | yes, as in the previous review; unchanged by the merge | on main |
| E.8 | SchemeAndStackFoundations §4.13 | yes (`bertini_smoothness`) | yes, as in the previous review; unchanged by the merge | on main |

- Change since `b25a4d0` in the folder: `PROGRESS.md` (+54), `STATUS.md` (43 lines), `Suggested.lean` (3 import lines); `README.md` and `metadata.toml` (`math.AG`, `core = true`) unchanged. All of it is main's, brought in by the merge.
- Change of the pull request in the folder, merge base to head: 59 insertions in `README.md`, 0 deletions, one heading added (E.8); 6 layers at the merge base, none removed or retitled.
- Library: the three renamed modules opened at the pin (`TauCeti/AlgebraicGeometry/PicardFunctor/Fppf/Basic.lean`, `…/Abel/Fppf/Basic.lean`, `…/PicZero/Fppf/Basic.lean`); `formalFunctionsIso` and `Cohomology/FormalFunctions.lean` absent at the pin (C01).
- Cross-roadmap citations resolved: 3 (table above); the consumer's citations of JacobianChallenge §§D.8, E.3, E.4 and E.8 resolve at this head.
- Automatic checks: all passed. Dependency check (`--movable`): `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 46c633c7ae03`. Supplier-gap check: passed. No change outside the three roadmap folders and the fingerprint record.
- `lake env lean` on `TauCetiRoadmap/JacobianChallenge/Suggested.lean`: exit 0, 14 warnings, all "declaration uses `sorry`".
- Pull request text: its sentences about this folder (E.8, the three list lines, "nothing else there changes", the fingerprint record, §2.31 in SchemeAndStackFoundations) agree with the head. The other open pull request that changes this README is named in the description's shared-folders paragraph with the rule for the order.
- Filed text: none found.

Overlap check: read JacobianChallengePartII, SchemeAndStackFoundations and AlgebraicCurves (main); no id is added by two pull requests, none is dropped; nothing shared.

Source independence: changed passages only; the change since `b25a4d0` adds no prose of the roadmap's own (generated status files from main and three import lines), so 0 passages compared; the comparison of E.8 stands as in the previous review (6 passages, 2 sources, none shared). Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap constructs the Jacobian with its Albanese property (Milne, *Jacobian Varieties*, 1986; Kleiman, *The Picard scheme*, 2005). E.8 is the embedding step that OAI26TCD (2026, Proposition 13.2) uses to reduce finiteness of Ш over function fields to Jacobians. Rests on the README Summary and OAI26TCD p. 62.

Scope: mainstream mathematics — E.8 refines Milne, *Jacobian Varieties*, Theorem 10.1 (Cornell–Silverman, *Arithmetic Geometry*, Springer 1986, as the README cites it; same theorem read in Milne AV III). The closed-immersion step cites an unrefereed preprint (OAI26TCD), counted with that refereed literature; its pointer, Gabber, GAFA 11 (2001), not read.

## Not verifiable

- Seeded "Cohomology and base change", "Field base change", "Properness and geometric integrality", "Jacobian" (C.2, D.8): untouched by the change and by the pull request; not read again in this re-review.
- Milne, *Jacobian Varieties*, Theorem 10.1, pp. 198–200: settled as uncertified; as in the previous review, read in Milne, *Abelian Varieties*, III §10.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
