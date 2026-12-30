# Review of WeightsInEtaleCohomology (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains. The 35 changed lines since the previous review are generated progress and status text inherited from main; the pull request still changes only three Hasse-bound citations in this folder. There are no small corrections and one carried-over format note on untouched text. Nothing is left for a human to decide.

## N01 — Untouched text: README.md Layer 2's Dependencies could name the Hasse section explicitly

In Layer 2's Dependencies, line 296, “EllipticCurves Layer 3” remains a valid but broader citation than the three references to §3.4. Naming §3.4 there too would make the required input clearer; this is a suggestion for a separate pull request.

## Previous findings

- None: the previous report at 5ec944d had no findings or small corrections. Its format note N01 remains applicable and is carried above.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.3 Hasse comparison, also cited at lines 812 and 834 | y² = x³ − x over 𝔽₅; affine counts by x: 1,1,2,2,1 | #E = 8; a = −2; a² = 4 ≤ 20; absolute trace 2 ≤ 2√5 | Integer and real bounds agree | None |
| Same comparison, zero trace | y² = x³ − x over 𝔽₁₁; affine counts: 1,1,0,0,2,0,2,0,2,2,1 | #E = 12; a = 0; a² = 0 ≤ 44; absolute trace 0 ≤ 2√11 | Both bounds hold | None |

No statement in README.md or Suggested.lean changed since 5ec944d. The rows for untouched statements stand as in the previous review, of 5ec944d.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.3, line 268 | EllipticCurves §3.4 | Yes, README.md lines 949–972 at this head | Yes: a_q² ≤ 4q and its real form | Same pull request supplies the section numbering |
| Scope and ownership, line 812 | EllipticCurves §3.4 | Yes | Yes: the existing Hasse bound | No second proof is planned |
| Exact supplier contracts, line 834 | EllipticCurves §3.4 | Yes | Yes: the existing Hasse bound | Same hypotheses |

- Change ownership: 35 generated PROGRESS.md/STATUS.md lines since 5ec944d, identical to the merge base 47be388; the pull request's own change is 3 insertions and 3 deletions in README.md, with no removed sections, layers or declarations.
- Source sample: 0 new or altered locators; none of the fifteen seeded targets is changed by this pull request's update. No new source comparison was required.
- Pinned declarations opened: 4 — WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card, TauCeti/AlgebraicGeometry/EllipticCurve/HasseBound.lean:48; CoefficientField, coeff_mem_CoefficientField and char_mem_CoefficientField, TauCeti/NumberTheory/ModularForms/Newforms/Fields.lean:48, 61, 155.
- Supplier citations: the 3 Hasse references resolve as above; metadata retains topic math.NT and core = true.
- Pull-request prose: “Citations elsewhere of a single section's title or object name that section; the rest stay layer citations” agrees with this folder. “EllipticCurves: 3 → 6” agrees with §§3.1–3.6. The stated 91 READMEs, 15 Suggested.lean files and one classification file match the diff. Every changed file belongs to a named pull-request folder or its classification record.
- Automatic checks: all passed at this head, including the supplier-gap check. Fresh dependency output: depcheck: 166 roadmaps, 1156 edges, 0 problem(s). Fresh section output: sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block).
- Targeted build and direct elaboration succeeded. Direct elaboration reports only the admitted theorem at line 55; the build also emits a module-system import notice. A scratch #check @ probe of both declarations preserves NeZero N, k ≥ 2, primality, coprimality and the coefficient embedding; no binder was lost.
- Filed text: none found.

Overlap check: read AutomorphicGaloisRepresentations, LefschetzPencilsAndVanishingCycles and HilbertModularVarietiesAndShimuraCurves. Generic nearby cycles and pencil geometry belong to LefschetzPencilsAndVanishingCycles; the arithmetic models, Scholl projectors and source-qualified Carayol/Saito core belong to WeightsInEtaleCohomology and are consumed by the other two. No ownership changes occur here. The readable head of #6810 differs from this README only in the three Hasse citations; no conflicting mathematical change was found. The two new-id collisions elsewhere in this pull request concern other folders' reviews.

Source independence: changed passages only. No README or Lean passage changed since 5ec944d: 0 passages compared with 0 sources. Largest locator share remains WII, 13 of 68, as recorded in the previous review. No layer was added, removed or reordered, so the arrangement comparison was not repeated.

Research link: Layer 6 states the Ramanujan bound for newforms (Deligne 1968/69, 1974, 1980) and Saito's local–global compatibility for Hilbert eigenforms (Saito 2006). Layers 1–2 are the good-reduction weights used by Lawrence–Venkatesh (2020) and FaltingsFinitenessAndIsogenyTheorems. This rests on the README's summary and references.

Scope: mainstream mathematics — Deligne, Publ. Math. IHÉS 43 (1974) and 52 (1980); Deligne, Séminaire Bourbaki exp. 355 (Springer, 1971); Saito, Compositio Math. 145 (2009). Venues read on the Numdam item pages and the arXiv journal reference; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report for this head could not be made; the classification kinds were not checked or inferred.
- The description's totals of classified fingerprints concern the entire pull request and were not recomputed.

## Source issues

- none

## For the human reviewers

- none
