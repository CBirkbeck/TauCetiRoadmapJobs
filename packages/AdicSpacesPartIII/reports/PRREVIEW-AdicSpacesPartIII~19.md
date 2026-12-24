# Review of AdicSpacesPartIII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of 55 changed lines since `7bbc75a`: all of them come from the merge of `main` (the generated `STATUS.md` and `PROGRESS.md`, and the line `core = true` of `metadata.toml`); the README and `Suggested.lean` are unchanged, and the pull request's own change to the folder is still the one section R2.15 with its consumer sentence and its reference. There is no finding. Two small corrections concern text of `Suggested.lean` that this pull request did not write and are for a separate pull request; there is no format note, and nothing is left for the human reviewers to decide.

## C01 — Untouched text: `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` states with `sorry` nine theorems that the pinned Tau Ceti proves

An acceptance test that asks for what the library already has asks an implementer for nothing, and a reader cannot tell from the file which R2.1, R3.5, R3.8 and R3.9 targets remain. At the pin (Tau Ceti `f98bd9c`) three have the same statement word for word: `TauCeti.Huber.IsTopologicallyFinitePresentation.iff_of_surjective`, `TauCeti.Huber.isTopologicallyFinitePresentation_of_flat` and `TauCeti.Huber.IsTopologicallyFinitePresentation.finitePresentation_of_fg` (all in `TauCeti/RingTheory/Huber/TopologicallyFiniteType/Coherent.lean`; lines 105, 112 and 123 of the roadmap's file). Six more are proved there under the same name, in the same or a more general form: `isAdmissibleAlgebra_iff_flat` (`…/TopologicallyFiniteType/FinitePresentation.lean`), `isUniform_tfae` (`TauCeti/RingTheory/Huber/Uniform/Normed.lean`, without completeness), `LinearMap.projectiveTrace_eq_categoricalTrace` (`TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Trace.lean`), `Algebra.projectiveTrace_trans` and `Algebra.etale_iff_projectiveTraceForm_bijective` (`TauCeti/RingTheory/Trace/Projective.lean`), and `smoothingFun_eq_sSup` (`TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.lean`).

The repair, in a pull request of its own since this one does not touch the file: remove these restatements from `Suggested.lean` (with the local `Algebra.projectiveTrace` and `projectiveTraceForm` if nothing kept uses them) and let the README items name the pinned declarations, as the item for *flat-tft-is-tfp* already does. The README statements stay.

## C02 — Untouched text: the module docstring of `Suggested.lean` says the pins have no formal-scheme carrier, and they have one

The docstring gives as the reason F0.4–F0.8 are not statable that "the pins have only the structure sheaf of the formal spectrum of one adic ring" (the first bullet of its list of headline theorems not statable). The pinned Tau Ceti declares `TauCeti.FormalScheme` (`TauCeti/AlgebraicGeometry/FormalScheme/Basic.lean`), with morphisms into `Spf A` (`TauCeti.FormalScheme.homSpfEquiv`), gluing and ideal sheaves of definition. What F0.4–F0.8 still lack is narrower: coherent modules on a formal scheme with their cohomology and direct images. Saying that instead would make the reason true; whether a headline then becomes statable is a question for the pull request that revises the file, not this one.

## Previous findings

- none: the previous report, of `7bbc75a`, has no finding, small correction or format note; its deferred point D01 stays resolved (DiamondsAndVStacksPartII still names R2.15 in eight places and takes `t(𝔛)` from AdicSpacesPartIV R4.10).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| R2.15, `sp(x) = {a : |a(x)| < 1}`, against the pinned declarations it names (the statement the pull request's text and the consumer sentence cite) | `A = ℤ_p`, `I = (p)`: points `η` (p-adic), `s` (trivial, support `(p)`) | pin: `a ∈ supp(r(x)) ↔ ¬(1 ≤ |a(x)|)`; `η`: `{|a| < 1} = (p)`; `s`: `(p)`; `sp(η) = sp(s) = (p)`, `ι((p)) = s`; `R(1/p) = ∅ = sp⁻¹(D(p))` | holds; names present at the pin | none |
| *flat-tft-is-tfp* (sampled; the changed `STATUS.md` names its pinned proof) | `O = ℤ_p`, `A = ℤ_p⟨T⟩/(pT)` (not flat) and `A = ℤ_p⟨T⟩` (flat) | flat case: kernel `0`, finitely generated; non-flat case: `T` is `p`-torsion, so the hypothesis fails and nothing is claimed; pin statement equals the Lean statement of the roadmap | holds; see C01 | none (C01) |
| *projective-trace-realization* (sampled; named in the changed `STATUS.md`) | `M = R` (rank 1), `f = c`; `M = 0` | coevaluation `1 ↦ 1 ⊗ 1`, then `c ⊗ 1`, swap, evaluation: `c`; trace of `c` on `R` is `c`; `M = 0`: both sides `0` | holds; see C01 | none (C01) |

The rows for the untouched statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R2.15 | AdicSpacesPartIII §F0.1, §F0.2, §R2.3 | yes | yes | own roadmap; unchanged since `7bbc75a`; no other roadmap is cited |

- Change since `7bbc75a`: 37 insertions and 18 deletions in `STATUS.md`, `PROGRESS.md` and `metadata.toml`, all brought in by the merge of `main`; `README.md`, `Suggested.lean` and the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`) are unchanged. `metadata.toml` reads `topic = "math.AG"`, `core = true`, which is right for this roadmap.
- Source locators checked against the text: 0 new; no passage of the README changed, so none of the seeded sample's targets lies in a changed passage. Two sampled targets that the changed status text names were checked against the pin instead (rows above).
- Library declarations opened at the pin: the 16 Tau Ceti declarations R2.15 names (all present, in `AlgebraicGeometry/AdicSpace/Spa/Trivial.lean`, `Spa/Specialization.lean`, `Spa/RationalSubset/Basic.lean` and others), and 21 names of `Suggested.lean` searched, 9 found proved (C01); `TauCeti.FormalScheme` opened (C02).
- The pull request's text against the head: the folder's change against the merge base `b25317f` is 83 insertions in the README, one heading added (R2.15), nothing removed, renumbered or retitled, no Lean declaration changed; the description's sentence on R2.15 agrees. Its closing count agrees with the head: 91 READMEs and 15 `Suggested.lean` files changed against `main`, and the one classification file; nothing else outside the roadmap folders changes.
- Cross-roadmap passages resolved at this head: DiamondsAndVStacksPartII names R2.15 in eight places, unchanged in substance since `7bbc75a`; AdicSpacesPartIV R4.10 is on main; this README's consumer sentence names D9.7 and D11.4.
- Overlap check: read AdicSpacesPartII, AdicSpacesPartIV, AdicEtaleGeometry; nothing shared (AdicSpacesPartIV R4.10 owns the glued `t(𝔛)`, R2.15 the affine specialization and its section). No other open pull request changes this roadmap, and no id it cites is dropped.
- Supplier order: `depcheck: 109 roadmaps, 497 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean`: `sorry` warnings only (22), no error. The automatic checks all passed. Record: against the merge base no layer, section or item is removed or renumbered.
- Filed text: none found.

Source independence: changed passages only; no passage of the README or of `Suggested.lean` changed since `7bbc75a`, so no new passage was compared (an earlier review compared the 3 passages of R2.15 with SW13 §2.2, none shared). The arrangement was not compared, because no layer is added, removed or reordered.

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
