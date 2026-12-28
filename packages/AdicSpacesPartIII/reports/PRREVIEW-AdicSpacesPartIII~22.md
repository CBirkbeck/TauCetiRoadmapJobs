# Review of AdicSpacesPartIII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `ff00df2`: the folder is unchanged, and the pull request's own change to it is still the one section R2.15 with its consumer sentence and its reference. The title and description were read against this head and say nothing about this folder that the head contradicts or leaves out. There is no finding. Two small corrections, carried from the previous review, concern text of `Suggested.lean` that this pull request did not write and are for a separate pull request; there is no format note, and nothing is left for the human reviewers to decide.

## C01 — Untouched text: `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` states with `sorry` nine theorems that the pinned Tau Ceti proves

An acceptance test that asks for what the library already has asks an implementer for nothing, and a reader cannot tell from the file which R2.1, R3.5, R3.8 and R3.9 targets remain. At the pin (Tau Ceti `f98bd9c`, unchanged) three have the same statement word for word: `TauCeti.Huber.IsTopologicallyFinitePresentation.iff_of_surjective`, `TauCeti.Huber.isTopologicallyFinitePresentation_of_flat` and `TauCeti.Huber.IsTopologicallyFinitePresentation.finitePresentation_of_fg` (all in `TauCeti/RingTheory/Huber/TopologicallyFiniteType/Coherent.lean`; lines 105, 112 and 123 of the roadmap's file). Six more are proved there under the same name, in the same or a more general form: `isAdmissibleAlgebra_iff_flat` (`…/TopologicallyFiniteType/FinitePresentation.lean`), `isUniform_tfae` (`TauCeti/RingTheory/Huber/Uniform/Normed.lean`, without completeness), `LinearMap.projectiveTrace_eq_categoricalTrace` (`TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Trace.lean`), `Algebra.projectiveTrace_trans` and `Algebra.etale_iff_projectiveTraceForm_bijective` (`TauCeti/RingTheory/Trace/Projective.lean`), and `smoothingFun_eq_sSup` (`TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.lean`).

The repair, in a pull request of its own since this one does not touch the file: remove these restatements from `Suggested.lean` (with the local `Algebra.projectiveTrace` and `projectiveTraceForm` if nothing kept uses them) and let the README items name the pinned declarations, as the item for *flat-tft-is-tfp* already does. The README statements stay.

## C02 — Untouched text: the module docstring of `Suggested.lean` says the pins have no formal-scheme carrier, and they have one

The docstring gives as the reason F0.4–F0.8 are not statable that the pins have only the "structure sheaf of the formal spectrum of one adic ring" (line 37). The pinned Tau Ceti declares `TauCeti.FormalScheme` (`TauCeti/AlgebraicGeometry/FormalScheme/Basic.lean`), with morphisms into `Spf A`, gluing and ideal sheaves of definition. What F0.4–F0.8 still lack is narrower: coherent modules on a formal scheme with their cohomology and direct images. Saying that instead would make the reason true; whether a headline then becomes statable is a question for the pull request that revises the file, not this one.

## Previous findings

- none: the previous report, of `ff00df2`, has no finding. Its small corrections C01 and C02 are on text this pull request does not change; that text is the same at this head, and both are written again above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| R2.15, `sp(x) = {a : |a(x)| < 1}` and `sp⁻¹(D(g)) = R(1/g)` (the statement the description and the consumer sentence cite) | `A = ℤ_p`, `I = (p)`: `η` p-adic, `s` trivial with support `(p)`, `g = p`; `A = ℤ_p[[T]]`, Gauss point, `g = T`; `A = k` discrete | `η`: `{|a|<1} = (p)`; `s`: `(p)`; `ι((p)) = s`; `R(1/p) = ∅ = sp⁻¹(D(p))`. Gauss point: `sp = (p)`, `|T| = 1`, in `R(1/T)` and in `sp⁻¹(D(T))`. `k`: one point, `sp = (0)` | holds; pin lemma reads `a ∈ supp(r(x)) ↔ ¬(1 ≤ |a(x)|)` | none |

The rows for the untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R2.15 | AdicSpacesPartIII §F0.1, §F0.2, §R2.3 | yes | yes | own roadmap; unchanged since `ff00df2`; no other roadmap is cited |

- Change since `ff00df2`: none in the folder (0 lines); the pins are unchanged (Tau Ceti `f98bd9c`). Outside the folder the pull request's other roadmap folders and its classification file changed; each has a review of its own.
- Source locators checked against the text: 0 new; no passage changed, so no target of the seeded sample lies in a changed passage.
- Library declarations opened at the pin: the seven `TauCeti.ValuationSpectrum` names R2.15 rests its formulas on (six in `AlgebraicGeometry/AdicSpace/Spa/Trivial.lean`, `specialization_spaComap` in `Spa/Specialization.lean`), all present; the three word-for-word matches of C01 and `FormalScheme/Basic.lean` (C02) opened again.
- The pull request's text against the head: against the merge base `b25317f` the folder changes by 83 insertions in the README, one heading added (R2.15), nothing removed, renumbered or retitled, no Lean declaration changed. The description's sentence on R2.15 (the specialization of `Spa(A, A)` onto `Spf A`, among the sections that close DiamondsAndVStacksPartII's gaps, with `t(𝔛)` taken from AdicSpacesPartIV R4.10) agrees with the head. Its closing count agrees: 91 READMEs and 15 `Suggested.lean` files changed against `main`, and the one classification file, with no other file outside roadmap folders.
- Cross-roadmap passages resolved at this head: DiamondsAndVStacksPartII names R2.15 in eight lines (D9.7's text and *Needs:*, its ownership paragraph and others) and takes `t(𝔛)` from AdicSpacesPartIV R4.10, which is on main; this README's consumer sentence names D9.7 and D11.4.
- Overlap check: read AdicSpacesPartII, AdicSpacesPartIV, AdicEtaleGeometry; nothing shared (AdicSpacesPartIV R4.10 owns the glued `t(𝔛)`, R2.15 the affine specialization and its section). Two other open pull requests change this roadmap and both merge cleanly with this head; no id this README cites is dropped, and this pull request drops none.
- Supplier order: `depcheck: 179 roadmaps, 1068 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean`: `sorry` warnings only (22), no error. The automatic checks all passed. Record: against the merge base no layer, section or item is removed or renumbered. `metadata.toml` has `core = true`.
- Filed text: none found.

Source independence: changed passages only; no passage of the README or of `Suggested.lean` changed since `ff00df2`, so no new passage was compared (an earlier review compared the 3 passages of R2.15 with SW13 §2.2, none shared). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: R2.15 is the specialization map in Scholze–Weinstein's comparison of formal schemes with adic spaces (Moduli of p-divisible groups, 2013, §2.2), the input for the kimberlites of formal schemes in DiamondsAndVStacksPartII. The roadmap's layers are the formal-model and coherent-sheaf foundations (Raynaud, Kiehl 1967, Köpf's GAGA). Rests on the README summary and References.

Scope: mainstream mathematics — the revision adds one section, R2.15, the specialization map of Scholze–Weinstein, Moduli of p-divisible groups, Cambridge Journal of Mathematics 1 (2013), §2.2 (statement read in the arXiv text; venue as the README's reference gives it, not opened at the publisher); the formal and rigid geometry it serves is EGA I and III, Kiehl 1967, Bosch–Lütkebohmert 1993; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the fingerprint report for this head could not be produced, so the kinds were not compared; this is no finding against the pull request.

## Source issues

- none

## For the human reviewers

- none
