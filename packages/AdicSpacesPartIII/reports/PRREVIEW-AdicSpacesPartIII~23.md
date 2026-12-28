# Review of AdicSpacesPartIII (pull request #9677 at dfdb36e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the previous review of `dfdb36e`, and this round read the pull request's title and description as they stand now against the head and against the 18-line change to R2.6. The description's sentence on Mathlib's `LocallyQuasiFinite`, the previous C01, is corrected, and every other sentence of the title and description agrees with the head. There is no finding. Two small corrections remain, both on untouched text of `Suggested.lean` and for a separate pull request; no format notes, and nothing is left for a human to decide.

## C01 — Untouched text: `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` states with `sorry` theorems that the pinned Tau Ceti proves

For a separate pull request, since this one does not touch the file. Eight restatements ask an implementer for nothing: at Tau Ceti `f98bd9c`, `IsTopologicallyFinitePresentation.iff_of_surjective`, `isTopologicallyFinitePresentation_of_flat` and `IsTopologicallyFinitePresentation.finitePresentation_of_fg` (`TauCeti/RingTheory/Huber/TopologicallyFiniteType/Coherent.lean`), `isAdmissibleAlgebra_iff_flat` (`TauCeti/RingTheory/Huber/TopologicallyFiniteType/FinitePresentation.lean`), `isUniform_tfae` (`TauCeti/RingTheory/Huber/Uniform/Normed.lean`), `projectiveTrace_eq_categoricalTrace` (`TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Trace.lean`), `etale_iff_projectiveTraceForm_bijective` (`TauCeti/RingTheory/Trace/Projective.lean`) and `smoothingFun_eq_sSup` (`TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.lean`) are proved under the names the roadmap's file gives its sorried statements (lines 105, 112, 123, 118, 403, 422, 469 and 500).

The repair is to remove these restatements from `Suggested.lean` and let the README items name the pinned declarations on an `*In Tau Ceti:*` line; the README statements stay.

## C02 — Untouched text: the module docstring of `Suggested.lean` says the pins have no formal-scheme carrier, but they have one

The first bullet of the docstring's list of headline theorems that are not statable says "the pins have only the structure sheaf of the formal spectrum of one adic ring" (lines 34–37). The pinned Tau Ceti declares `TauCeti.FormalScheme` (`TauCeti/AlgebraicGeometry/FormalScheme/Basic.lean`), a locally ringed space locally isomorphic to the formal spectrum of an adic ring, with morphisms into `Spf A` (`homSpfEquiv`, `TauCeti/AlgebraicGeometry/FormalScheme/Morphism.lean`). What F0.4–F0.8 still lack is coherent modules on a formal scheme, with their cohomology and direct images; saying that instead would make the reason true.

## Previous findings

- None: the previous report, on this same head, had no finding. Of its three small corrections, C01 (the description's sentence on Mathlib's class) is repaired: the description now reads "each fibre be covered by opens finite over the residue field (for an affine morphism such as the one below: that the fibres be finite over the residue fields)". Its C02 and C03, on untouched text of `Suggested.lean`, still apply and are C01 and C02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Description and fourth Check of *henselian-quasi-finite-finite-part*: `B = A ⊕ K·ε`, `A = k⟦t⟧` | both fibres; `Spec B`; `B` as an `A`-module | `B ⊗ K = K[ε]`, dimension 2; `B/tB = k`, dimension 1 (`tB = tA ⊕ K·ε`); `Spec B ≅ Spec A` as spaces, connected; `B/A ≅ K`, not finitely generated | holds: description's "dimensions 2 and 1" is generic then closed fibre; Mathlib's class holds, no finite part | none |
| Description's reading of Mathlib's class | `Algebra.QuasiFinite`; `LocallyQuasiFinite` with its docstring; countable coproduct of `Spec K` over `Spec K` | ring-level: every `κ(p) ⊗ S` finite-dimensional; scheme-level: that for every affine pair; coproduct: each affine piece has a one-point fibre, whole fibre infinite | description's sentence true, also in the non-affine case | none |
| Description: the one consumer, *fibral-finiteness-scheme-lemma*, needs no change | hypotheses of the lemma after base change to the henselization | flat, locally of finite presentation ⇒ locally of finite type, stable under base change; separated and finite fibres assumed in the direction that applies the item | holds | none |

The rows of the previous review, of `dfdb36e`, for the changed item, its Checks and the sources stand as there: the folder is unchanged.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R2.6 (changed item) | Mathlib only | `HenselianLocalRing`, `AlgebraicGeometry.IsSeparated`, `AlgebraicGeometry.LocallyOfFiniteType`, `AlgebraicGeometry.IsFinite` at the pin | yes | the changed item cites no roadmap |
| R2.6 (*scheme-finite-fpqc-descent*) | ModularCurves §0.5 | yes, a heading on main (`6633c62`) | yes: effective descent along a faithfully flat cover | untouched, unaffected |
| R2.6 | AdicSpacesPartII §§R0.8, R0.10, R0.11, R0.13 and AdicSpacesPartII Layer R1 | yes: all four sections and the layer are headings of AdicSpacesPartII on main (`6633c62`) | yes: closed subspaces, separated and proper morphisms, valuative criteria, finite morphisms, the rigid–adic comparison | untouched; the changed item does not use them |

- Title and description: every prose sentence read against the head and the change from `7614413`. The description says the roadmap is on main, that only one item of R2.6 changes, names the changed hypothesis, the two added sentences, the changed *Needs* entry, the changed third Check and the new fourth, and that `Suggested.lean` is unchanged; the diff (14 insertions, 4 deletions, README only) shows exactly that. No sentence is contradicted and no change is left unstated.
- Library declarations opened at the pin: `AlgebraicGeometry.LocallyQuasiFinite` and its docstring ("does not require `f` to be quasi-compact nor locally of finite type", as the description says), `Algebra.QuasiFinite`, `AlgebraicGeometry.LocallyOfFiniteType`; for C02, the `TauCeti/AlgebraicGeometry/FormalScheme/` modules.
- Source locators: none rechecked; the folder is unchanged and the seeded sample has no target in the changed or affected passages. The previous review's two (EGA IV₄ 18.5.11(c); Conrad-MR Lemma A.1.4) stand.
- Overlap check: read AdicSpacesPartII, AdicSpacesPartIV, ClassicalAdicEtaleCohomology, AdicEtaleGeometry; nothing shared (none states the henselian finite-part decomposition, which this roadmap owns). No id this roadmap cites is dropped by an open pull request, and the two other open pull requests that change this roadmap merge cleanly with this one.
- Supplier order: `depcheck: 179 roadmaps, 1068 edges, 0 problem(s)`, no UPWARD or CYCLE line. Sections: `sections: 0 finding(s) against 7614413eb112 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` (unchanged by the pull request): 22 `sorry` warnings, no other message.
- Fingerprint: the record and the check both read `strengthened` for R2.6, which is right: the item's hypothesis changed, and what must be proved changed with it.
- Record: against the merge base no layer, section, item or heading is removed, renumbered or retitled, and no Lean declaration changes; nothing changes outside the folder but the pull request's own fingerprint record. Filed text: none found.

Source independence: changed passages only; no passage changed since the previous review, whose comparison stands (3 passages compared with 2 sources, EGA IV₄ 18.5.11 and Conrad-MR p. 38, none shared). The change adds no locator; arrangement not compared, since no layer is added, removed or reordered.

Research link: the changed item is the henselian step of Conrad's Lemma A.1.4 and Theorem A.1.2 (Conrad 2006), the fibral finiteness criterion used for canonical subgroups; the roadmap's layers are the formal-model and coherent-sheaf foundations of rigid geometry (Raynaud via Bosch–Lütkebohmert 1993, Kiehl 1967). Rests on the README's summary and R2.6 and on Conrad-MR p. 38.

Scope: mainstream mathematics — a correction adding no target. The item restates EGA IV₄ 18.5.11(c), Publ. Math. IHÉS 32 (1967), venue verified on the Numdam copy. Its consumer is Conrad, Pure Appl. Math. Q. 2 (2006), venue as the README gives it. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The journal venue of Conrad-MR: the author's PDF carries no journal data and the publisher's page was not opened.
- The description's statement that the error report came with a landed Tau Ceti library change and was confirmed on the jobs board: those two records were not opened.

## Source issues

- none

## For the human reviewers

- none
