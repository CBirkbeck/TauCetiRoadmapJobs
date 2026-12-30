# Review of AdicSpacesPartIII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review of 26 changed lines since `5ec944d`. All 26 came in with a merge of `main` (the corrected hypothesis of the finite part over a henselian local base, and a paragraph of the `Suggested.lean` docstring); the pull request's own change to the folder is still the one section R2.15 with its consumer sentence and its reference. The merged statement and its new Check were recomputed and hold, and its EGA locator was read. There is no finding. Two small corrections concern text of `Suggested.lean` that this pull request did not write and are for a separate pull request; there is no format note and nothing is left for the human reviewers to decide.

## C01 — Untouched text: `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` states with `sorry` nine theorems that the pinned Tau Ceti proves

An acceptance test that asks for what the library already has asks an implementer for nothing, and a reader cannot tell from the file which R2.1, R3.5, R3.8 and R3.9 targets remain. At the pin (Tau Ceti `9843f4f`) all nine are still proved under the same names: `TauCeti.Huber.IsTopologicallyFinitePresentation.iff_of_surjective`, `TauCeti.Huber.isTopologicallyFinitePresentation_of_flat` and `TauCeti.Huber.IsTopologicallyFinitePresentation.finitePresentation_of_fg` (all in `TauCeti/RingTheory/Huber/TopologicallyFiniteType/Coherent.lean`; lines 105, 112 and 123 of the roadmap's file), `isAdmissibleAlgebra_iff_flat` (`…/TopologicallyFiniteType/FinitePresentation.lean`), `isUniform_tfae` (`TauCeti/RingTheory/Huber/Uniform/Normed.lean`), `projectiveTrace_eq_categoricalTrace` (`TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Trace.lean`), `projectiveTrace_trans` and `etale_iff_projectiveTraceForm_bijective` (`TauCeti/RingTheory/Trace/Projective.lean`), and `smoothingFun_eq_sSup` (`TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.lean`).

The repair, in a pull request of its own since this one does not touch the file: remove these restatements from `Suggested.lean` and let the README items name the pinned declarations. The README statements stay.

## C02 — Untouched text: the module docstring of `Suggested.lean` no longer says whether F0.4–F0.8 are statable

The paragraph that `main` now has (lines 32–34) rightly names `TauCeti.FormalScheme` and `TauCeti.FormalScheme.Coh` (both are at the pin, in `TauCeti/AlgebraicGeometry/FormalScheme/Basic.lean` and `…/FormalScheme/Modules.lean`), and takes formal higher direct images, formal Serre vanishing, the proper-support existence theorem and formal GAGA out of the list of headlines that are not statable. It then says only that they are "stated in `README.md` and not here", so a reader cannot tell whether they are absent because a carrier is still missing or for no reason. One clause would settle it: either name what each still lacks at the pin (higher direct images of coherent modules along a morphism of formal schemes, proper morphisms of formal schemes, the formal completion of a scheme along a closed subscheme, whichever are in fact missing), or state the ones that are statable. This is for the pull request that next revises the file.

## Previous findings

- none: the previous report, of `5ec944d`, has no finding. Its small correction C01 is on text this pull request does not change; that text is the same at this head and at the new pin, and it is written again above. Its small correction C02 (the docstring said the pins have no formal-scheme carrier) is repaired by the text merged from `main`: "Formal schemes and the coherent modules on them are Tau Ceti's `TauCeti.FormalScheme` and `TauCeti.FormalScheme.Coh`"; what that paragraph leaves open is the new C02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| *henselian-quasi-finite-finite-part* (changed by the merge of `main`): `A` henselian local, `f` separated, locally of finite type, finite closed fibre ⇒ `X = X_fin ⊔ X_miss` | `X` finite over `A`; `Spec A ⊔ Spec A[1/t]`, `A = k⟦t⟧`; infinite `⊔ Spec A`; `X = ∅` | `X_fin = X`, `X_miss = ∅`; `X_fin = Spec A`, `X_miss = Spec K` with empty closed fibre; closed fibre infinite, hypothesis fails; `∅ = ∅ ⊔ ∅` | holds; agrees with EGA IV₄ 18.5.11 a)⇒c) applied at each closed-fibre point | none |
| the added sentence: locally of finite type with finitely many points over a field ⇒ finite, so `f` is quasi-finite at each closed-fibre point | `Spec k[x]`; a finite-type `k`-algebra with finitely many primes | `Spec k[x]` has infinitely many points (excluded); finitely many primes forces dimension 0, artinian, finite over `k`; finitely many affines, so quasi-compact | holds | none |
| the new Check: `B = A ⊕ K·ε`, `A = k⟦t⟧` | fibres; idempotents; finiteness; finite type | `k ⊗_A B = k` since `K/tK = 0`; `K ⊗_A B = K[ε]`, dimension 2; idempotents of `B` lift those of `B/(Kε) = A`: only 0, 1; `K` not finitely generated over `A`; any finitely many generators lie in the subalgebra `A ⊕ t^{-N}A·ε` | true: locally quasi-finite as `Algebra.QuasiFinite` reads at the pin (finite `κ(P)`-fibres), connected, not finite, not of finite type; so the only open-and-closed part containing the closed fibre is `Spec B` | none |
| the Check on the infinite disjoint union, reworded | `⊔_ℕ Spec A` | each piece of finite type; closed fibre is `⊔_ℕ Spec k`, infinite; a finite part is quasi-compact | true | none |
| *fibral-finiteness-scheme-lemma* (cites the changed item) | its hypotheses against the new ones | flat, locally of finite presentation, separated, finite fibres: locally of finite presentation gives locally of finite type after base change to the henselization | the changed item still covers the use | none |

The rows for the untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| *henselian-quasi-finite-finite-part* | Mathlib only | yes | yes | `HenselianLocalRing`, `AlgebraicGeometry.IsSeparated`, `AlgebraicGeometry.LocallyOfFiniteType`, `AlgebraicGeometry.IsFinite` are at the pin; no other roadmap is cited |
| R2.15 | AdicSpacesPartIII §F0.1, §F0.2, §R2.3 | yes | yes | own roadmap; unchanged since `5ec944d` |
| R2.6 | AdicSpacesPartII Layers R0 and R1, §§R0.8, R0.10, R0.11, R0.13 | yes | yes | read at this pull request's head, which revises that roadmap: the headings R0.8, R0.10, R0.11, R0.13 and both layers exist, and each cited item (*separated-morphism*, *universally-closed-and-proper-morphism*, *partially-proper-morphism*, *separated-proper-partially-proper*, *finite-morphism*, *closed-adic-subspaces-and-embeddings*, *proper-separated-comparisons*, *rigid-analytic-space*, *rigid-adic-comparison-functor*, *rigid-adic-quasi-separated-equivalence*, *gerritzen-grauert*) is stated there; these lines of R2.6 are untouched since `5ec944d` |
| R2.6 | ModularCurves §0.5 | yes | yes | `### 0.5 Effective descent and spreading out`, on main: effective descent of schemes affine over the cover along an affine flat map, which is what *scheme-finite-fpqc-descent* uses; untouched since `5ec944d` |

- Change since `5ec944d`: 26 lines, 18 in the README (one item of Layer R2 and its Checks) and 8 in the module docstring of `Suggested.lean`; both arrived by a merge of `main` and are not the pull request's own text. Against the merge base `47be388` the folder still changes by 83 insertions in the README, one heading added (R2.15), nothing removed, renumbered or retitled, no Lean declaration changed. The Tau Ceti pin moved from `f98bd9c` to `9843f4f`.
- Source locators checked against the text: 1. EGA IV₄ 18.5.11 c), printed pp. 130–131 (fetched from Numdam): for `A` henselian local, `f : X → S` separated and locally of finite type, quasi-finite at a point `x` over the closed point, `X` is the sum of `Spec O_{X,x}`, finite over `S`, and a complement. It supports the item as now stated; the seeded-sample target “The finite part over a henselian local base” lies in the changed passage and is this one. No other sampled target lies in a changed passage.
- Library declarations opened at the pin: `AlgebraicGeometry.LocallyQuasiFinite` (`Mathlib/AlgebraicGeometry/Morphisms/QuasiFinite.lean`, affine-locally `RingHom.QuasiFinite`) and `Algebra.QuasiFinite` (`Mathlib/RingTheory/QuasiFinite/Basic.lean`, finite fibre algebras over every residue field, no finite-type condition), which bear out the README's sentence on Mathlib's notion; `TauCeti.FormalScheme`, `TauCeti.FormalScheme.Coh`; the nine declarations of C01.
- The pull request's text against the head: the description's sentence on R2.15 agrees with the head; its closing count agrees (91 READMEs and 15 `Suggested.lean` files changed against `main`, and the one classification file, with no other file outside roadmap folders). It need not mention the 26 lines, which are `main`'s.
- Overlap check: read AdicSpacesPartII, AdicSpacesPartIV, AdicEtaleGeometry; nothing shared (AdicSpacesPartIV R4.10 owns the glued `t(𝔛)`, R2.15 the affine specialization and its section). Two other open pull requests change this roadmap; one merges cleanly, the other conflicts with this pull request only in `TauCetiRoadmap/AdicSpacesPartII/Suggested.lean`, outside this folder. No id this README cites is dropped, and this pull request drops none.
- Supplier order: `depcheck: 169 roadmaps, 1168 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` at the new pin: `sorry` warnings only (22), no error. The automatic checks all passed. Record: against the merge base no layer, section or item is removed or renumbered. `metadata.toml` has `core = true`.
- Filed text: none found.

Source independence: changed passages only; 2 passages compared with 1 source (the changed item and its added sentence against EGA IV₄ 18.5.11), none shared: the README states a decomposition for the whole closed fibre in its own words where the source treats one point. The arrangement was not compared, because no layer is added, removed or reordered.

Research link: R2.15 is the specialization map in Scholze–Weinstein's comparison of formal schemes with adic spaces (Moduli of p-divisible groups, 2013, §2.2), the input for the kimberlites of formal schemes in DiamondsAndVStacksPartII. The roadmap's layers are the formal-model and coherent-sheaf foundations (Raynaud, Kiehl 1967, Köpf's GAGA). Rests on the README summary and References.

Scope: mainstream mathematics — the revision adds one section, R2.15, the specialization map of Scholze–Weinstein, Moduli of p-divisible groups, Cambridge Journal of Mathematics 1 (2013), §2.2 (statement read in the arXiv text; venue as the README's reference gives it, not opened at the publisher); the formal and rigid geometry it serves is EGA I and III, Kiehl 1967, Bosch–Lütkebohmert 1993; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Conrad-MR Appendix A.1, proof of Lemma A.1.4, p. 38, the second locator of the changed item: the text is not among the sources held for this roadmap and was not fetched; the locator itself did not change.
- The kinds given in the pull request's fingerprint-change record: the fingerprint report for this head could not be produced, so the kinds were not compared; this is no finding against the pull request.

## Source issues

- none

## For the human reviewers

- none
