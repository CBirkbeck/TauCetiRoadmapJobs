# Review of AdicSpacesPartIII (pull request #9677 at dfdb36e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `7614413`. I read the one changed item of R2.6, the finite part over a henselian local base, against EGA IV₄ 18.5.11(c) and the proof of Conrad's Lemma A.1.4, recomputed its four Checks, and checked its one consumer, *fibral-finiteness-scheme-lemma*. The new hypothesis (separated, locally of finite type, finite closed fibre) is what 18.5.11(c) needs at each closed-fibre point, the square-zero counterexample is right, and the consumer still meets the hypothesis after base change to the henselization. There is no finding. Three small corrections remain, one on the description and two on untouched text of `Suggested.lean` for a separate pull request; no format notes, and nothing is left for a human to decide.

## C01 — The description says Mathlib's `LocallyQuasiFinite` asks only for finite fibres, but the class allows infinite fibres

The sentence "Mathlib's class asks only that the fibres be finite over the residue fields" tells a reader that the class means "finite fibres". The class is affine-local: `Γ(Y, U) → Γ(X, V)` must be quasi-finite in Mathlib's sense for every pair of affine opens (`Mathlib/AlgebraicGeometry/Morphisms/QuasiFinite.lean`, the docstring of `AlgebraicGeometry.LocallyQuasiFinite`), and its docstring gives finite fibres only for a morphism of finite type. The README's own Check *LocallyQuasiFinite_infiniteFibre*, just above the changed item in R2.6, is a locally quasi-finite morphism with an infinite fibre. The counterexample of the description is not affected, since for a morphism of affine schemes the two readings agree.

The sentence would be accurate as: "Mathlib's class asks only that each fibre be covered by opens finite over the residue field (for an affine morphism such as the one below: that the fibres be finite)".

## C02 — Untouched text: `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` states with `sorry` theorems that the pinned Tau Ceti proves

For a separate pull request, since this one does not touch the file. Eight restatements ask an implementer for nothing: at Tau Ceti `f98bd9c`, `IsTopologicallyFinitePresentation.iff_of_surjective`, `isTopologicallyFinitePresentation_of_flat` and `IsTopologicallyFinitePresentation.finitePresentation_of_fg` (`TauCeti/RingTheory/Huber/TopologicallyFiniteType/Coherent.lean`), `isAdmissibleAlgebra_iff_flat` (`TauCeti/RingTheory/Huber/TopologicallyFiniteType/FinitePresentation.lean`), `isUniform_tfae` (`TauCeti/RingTheory/Huber/Uniform/Normed.lean`), `projectiveTrace_eq_categoricalTrace` (`TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Trace.lean`), `etale_iff_projectiveTraceForm_bijective` (`TauCeti/RingTheory/Trace/Projective.lean`) and `smoothingFun_eq_sSup` (`TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.lean`) are proved under the names the roadmap's file gives its sorried statements (lines 105, 112, 123, 118, 403, 422, 469 and 500).

The repair is to remove these restatements from `Suggested.lean` and let the README items name the pinned declarations on an `*In Tau Ceti:*` line; the README statements stay.

## C03 — Untouched text: the module docstring of `Suggested.lean` says the pins have no formal-scheme carrier, but they have one

The first bullet of the docstring's list of headline theorems that are not statable says "the pins have only the structure sheaf of the formal spectrum of one adic ring" (lines 34–37). The pinned Tau Ceti declares `TauCeti.FormalScheme` (`TauCeti/AlgebraicGeometry/FormalScheme/Basic.lean`), a locally ringed space locally isomorphic to the formal spectrum of an adic ring, with morphisms into `Spf A` (`homSpfEquiv`, `TauCeti/AlgebraicGeometry/FormalScheme/Morphism.lean`). What F0.4–F0.8 still lack is coherent modules on a formal scheme, with their cohomology and direct images; saying that instead would make the reason true.

## Previous findings

- None. The previous report, on this same head, had no finding. Its three small corrections (C01 on the description, C02 and C03 on untouched text of `Suggested.lean`) still apply, since neither the head nor the description changed, and are repeated above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| *henselian-quasi-finite-finite-part* with the new hypothesis | `A = k⟦t⟧`, `X = Spec A ⊔ Spec K`; `A` a field; `X` finite; `Spec A` with doubled closed point | first: `X_fin = Spec A`, `X_miss = Spec K`; field: `X` finite, `X_miss = ∅`; doubled point: connected and not affine, no finite part | holds; separatedness needed and kept; 18.5.11(c) at each closed-fibre point, local pieces pairwise disjoint | none |
| New sentence: locally of finite type over a field with finitely many points ⇒ finite | `A¹_k`; `Spec k[x]/(x²)`; `Spec k⟦x⟧` | `A¹_k`: infinitely many closed points, excluded; `k[x]/(x²)`: one point, dimension 2, finite; `k⟦x⟧`: two points, not of finite type, not finite | holds; finite type needed | none |
| New fourth Check: `B = A ⊕ K·ε`, `A = k⟦t⟧` | both fibres; `Spec B`; `B` as `A`-module | `B/tB = k` (dimension 1), `B ⊗ K = K[ε]` (dimension 2); `Spec B ≅ Spec A` as spaces, connected; `B/A ≅ K` not finitely generated | holds: Mathlib's class holds, finite type fails, no finite part | none |
| Changed third Check: infinite disjoint union of `Spec A` | separated, locally of finite type, closed fibre | each piece affine of finite type; diagonal closed in the open-closed union of the `X_i ×_A X_i`; closed fibre infinite | holds | none |
| Sources' quasi-finite includes locally of finite type | EGA IV₄ 18.5.11(c); Conrad's proof of A.1.4 | 18.5.11(c): separated and locally of finite type, quasi-finite at `x` over the closed point, gives `X = Spec O_{X,x} ⊔ X''` with first part finite; Conrad cites exactly this | holds | none |
| Affected: *fibral-finiteness-scheme-lemma* applying the item | base change to the henselization; `Y = Spec k[t]`, `X = Spec k[t] ⊔ Spec k[t, t⁻¹]` | lfp ⇒ locally of finite type, separated, closed fibre `= X_y` finite; example: `X_fin` of rank 1, generic fibre rank 2 | hypotheses met; agrees with the lemma's example | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R2.6 (changed item) | Mathlib only | `HenselianLocalRing`, `AlgebraicGeometry.IsSeparated`, `AlgebraicGeometry.LocallyOfFiniteType`, `AlgebraicGeometry.IsFinite` at the pin | yes | the changed item cites no roadmap |
| R2.6 (*scheme-finite-fpqc-descent*) | ModularCurves §0.5 | yes | yes: effective descent of affine schemes along a faithfully flat cover | untouched, unaffected |
| R2.6 | AdicSpacesPartII §§R0.8, R0.10, R0.11, R0.13 and AdicSpacesPartII Layer R1 | yes: all four sections and the layer are headings of AdicSpacesPartII on main, and the eleven targets cited by name (*separated-morphism*, *finite-morphism*, *closed-adic-subspaces-and-embeddings*, *separated-proper-partially-proper*, *proper-separated-comparisons*, *rigid-adic-comparison-functor*, *gerritzen-grauert* and the others) are stated there | yes: separated, proper, partially proper and finite morphisms of adic spaces, closed embeddings, and the rigid–adic comparison | cited by the items on formal-model separatedness, properness, flatness and Conrad's Theorem A.1.1; untouched, and the changed item does not use them |

- Source locators checked against the text: 2. EGA IV₄ 18.5.11(c), printed pp. 130–131 (EGA IV₄ Numdam text, lines 5142–5156); Conrad-MR Lemma A.1.4 and its proof, printed p. 38 (author PDF, lines 1840–1854). The seeded sample has no target in the changed or affected passages.
- Library declarations opened at the pin (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): `AlgebraicGeometry.LocallyQuasiFinite` with its docstring, `Algebra.QuasiFinite`, `AlgebraicGeometry.LocallyOfFiniteType`, `AlgebraicGeometry.IsSeparated`, `AlgebraicGeometry.IsFinite`; for C02 and C03, eight Tau Ceti theorems, `TauCeti.FormalScheme` and `homSpfEquiv`.
- Cross-roadmap: no other roadmap on main cites *henselian-quasi-finite-finite-part*. NeronModelsAndSemistableAbelianVarietiesPartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory use EGA IV₄ 18.5.11 in their own routes and state no such target. The two other open pull requests that change this roadmap merge cleanly with this one.
- Overlap check: read AdicSpacesPartII, AdicSpacesPartIV, ClassicalAdicEtaleCohomology, AdicEtaleGeometry; nothing shared (none states the henselian finite-part decomposition, which this roadmap owns).
- Supplier order: `depcheck: 179 roadmaps, 1068 edges, 0 problem(s)`, no UPWARD or CYCLE line. Sections: `sections: 0 finding(s) against 7614413eb112 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` (unchanged by the pull request): 22 `sorry` warnings, no error.
- Fingerprint: the record and the check both read `strengthened` for R2.6, which is right: the item's hypothesis changed, and what must be proved changed with it.
- Record: against the merge base no layer, section, item or heading is removed, renumbered or retitled, and no Lean declaration changes; nothing changes outside the folder but the pull request's own fingerprint record. Filed text: none found.

Source independence: changed passages only; 3 passages (the new hypothesis with its two sentences, the new Check, the changed third Check) compared with 2 sources (EGA IV₄ 18.5.11, Conrad-MR p. 38), none shared; the square-zero counterexample is in neither. The change adds no locator; arrangement not compared, since no layer is added, removed or reordered.

Research link: the changed item is the henselian step of Conrad's Lemma A.1.4 and Theorem A.1.2 (Conrad 2006), the fibral finiteness criterion used for canonical subgroups; the roadmap's layers are the formal-model and coherent-sheaf foundations of rigid geometry (Raynaud via Bosch–Lütkebohmert 1993, Kiehl 1967). Rests on the README's summary and R2.6 and on Conrad-MR p. 38.

Scope: mainstream mathematics — a correction adding no target. The item restates EGA IV₄ 18.5.11(c), Publ. Math. IHÉS 32 (1967), venue verified on the Numdam copy. Its consumer is Conrad, Pure Appl. Math. Q. 2 (2006), venue as the README gives it. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The journal venue of Conrad-MR: the author's PDF carries no journal data and the publisher's page was not opened.

## Source issues

- none

## For the human reviewers

- none
