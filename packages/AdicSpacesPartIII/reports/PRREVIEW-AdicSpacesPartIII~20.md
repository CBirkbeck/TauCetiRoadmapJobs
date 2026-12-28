# Review of AdicSpacesPartIII (pull request #9677 at dfdb36e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `7614413`. I checked the one changed item of R2.6, the finite part over a henselian local base, against EGA IV₄ 18.5.11(c) and Conrad's proof of Lemma A.1.4, and I checked its one consumer. The new hypothesis, separated and locally of finite type with finite closed fibre, is exactly what 18.5.11(c) gives when applied in turn at each closed-fibre point. The square-zero counterexample in the new Check is right (fibre dimensions 1 and 2, `Spec B` local, `B/A ≅ K`), and *fibral-finiteness-scheme-lemma* still meets the hypothesis after base change to the henselization. There is no finding. There are three small corrections: one on the description and two on untouched text of `Suggested.lean`, for a separate pull request. There are no format notes and nothing for the human reviewers.

## C01 — The description says Mathlib's `LocallyQuasiFinite` asks only for finite fibres, but it allows infinite fibres

The sentence "Mathlib's class asks only that the fibres be finite over the residue fields" tells a reader that the class means "finite fibres". The class is affine-local: `Γ(Y, U) → Γ(X, V)` must be quasi-finite in Mathlib's sense for every pair of affine opens. Its docstring (`Mathlib/AlgebraicGeometry/Morphisms/QuasiFinite.lean`) calls this equivalent to each fibre having an open cover by `κ(x)`-finite schemes, and says that only a quasi-compact morphism has finite fibres. The README's own Check *LocallyQuasiFinite_infiniteFibre* (R2.6, line 5198) gives a locally quasi-finite morphism with an infinite fibre. The counterexample in the description is unaffected, because for an affine morphism the two readings agree.

The sentence would be accurate as: "Mathlib's class asks only that each fibre be covered by opens finite over the residue field (for an affine morphism such as the one below: that the fibres be finite)".

## C02 — Untouched text: `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` states with `sorry` theorems that the pinned Tau Ceti proves

This is for a separate pull request, since this one does not touch the file. Several restatements ask an implementer for nothing. At Tau Ceti `f98bd9c`, `TauCeti/RingTheory/Huber/TopologicallyFiniteType/Coherent.lean` has `IsTopologicallyFinitePresentation.iff_of_surjective`, `isTopologicallyFinitePresentation_of_flat` and `IsTopologicallyFinitePresentation.finitePresentation_of_fg` with the same binders and conclusions as those at lines 105, 112 and 123 of the roadmap's file. `isAdmissibleAlgebra_iff_flat` (`…/FinitePresentation.lean`), `isUniform_tfae` (`TauCeti/RingTheory/Huber/Uniform/Normed.lean`), `projectiveTrace_eq_categoricalTrace` (`TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Trace.lean`), `etale_iff_projectiveTraceForm_bijective` (`TauCeti/RingTheory/Trace/Projective.lean`) and `smoothingFun_eq_sSup` (`TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.lean`) are also proved there under the same names.

The repair is to remove these restatements and let the README items name the pinned declarations, as *flat-tft-is-tfp* already does; the README statements stay.

## C03 — Untouched text: the module docstring of `Suggested.lean` says the pins have no formal-scheme carrier, but they have one

The first bullet of the docstring's list of headline theorems that cannot be stated says that "the pins have only the structure sheaf of the formal spectrum of one adic ring" (line 37). The pinned Tau Ceti declares `TauCeti.FormalScheme` (`TauCeti/AlgebraicGeometry/FormalScheme/Basic.lean`), a locally ringed space locally isomorphic to `Spf` of an adic ring. It also declares morphisms into `Spf A` (`TauCeti.FormalScheme.homSpfEquiv`, `…/FormalScheme/Morphism.lean`). F0.4–F0.8 still lack coherent modules on a formal scheme, with their cohomology and direct images. Saying that instead would make the reason true.

## Previous findings

- None. The previous report on this folder, of another pull request's head, had no finding. Its two untouched-text small corrections, on the restatements and on the docstring of `Suggested.lean`, still apply at this head, which does not touch the file. They are repeated as C02 and C03.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| *henselian-quasi-finite-finite-part*, new hypothesis (lft, separated, finite closed fibre) | `A = k⟦t⟧`, `X = Spec A ⊔ ⊔_ℕ Spec K`; `A = k` a field; `Spec A` with doubled closed point | first: `X_fin = Spec A`, `X_miss = ⊔ Spec K`; field: `X` finite, `X_miss = ∅`; doubled point: connected, not affine, so no `X_fin` | holds; separatedness needed and kept; EGA IV₄ 18.5.11(c) applied at each closed-fibre point | none |
| New sentence: lft over a field with finitely many points ⇒ finite | `A¹_k`; `Spec k[x]/(x²)`; `Spec k⟦x⟧` | `A¹_k`: infinitely many closed points (excluded); `k[x]/(x²)`: 1 point, dimension 2, finite; `k⟦x⟧`: 2 points, not lft, not finite | holds; lft is needed | none |
| New Check: `B = A ⊕ K·ε`, `ε² = 0`, `A = k⟦t⟧` | fibres; `Spec B`; `B` as module and algebra | fibre dimensions 1 (`B/tB = k`) and 2 (`K[ε]`); `B` local; `B/A ≅ K` not f.g.; finitely many generators span only `A ⊕ t⁻ⁿAε` | holds: Mathlib's class holds, lft fails, so no finite part | none |
| Changed third Check: `⊔_ℕ Spec A → Spec A` | separatedness, lft, closed fibre | the diagonal lands in the open-closed `⊔ X_i ×_S X_i` and is closed there; each piece is lft; the closed fibre has `ℕ` points | holds | none |
| Sources' quasi-finite includes finite type | EGA II 6.2.1–6.2.3; EGA IV₄ 18.5.11(c) | 6.2.3 defines quasi-finite for morphisms of finite type; 18.5.11(c) assumes "separated and locally of finite type", quasi-finite at `x` | holds | none |
| Affected: *fibral-finiteness-scheme-lemma*'s use of the item | base change to `Spec O^h_{Y,y}`; `Y = Spec k[t]`, `X = Spec k[t] ⊔ Spec k[t,t⁻¹]`, `y = (t)` | lfp ⇒ lft, separated, closed fibre `= X_y` (same residue field), finite; example: `X_fin = Spec O^h`, `X_miss = Spec O^h[1/t]`, rank 1 at the closed point, 2 generically | hypotheses met; consistent with the lemma's example | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R2.6 (*scheme-finite-fpqc-descent*) | ModularCurves §0.5 | yes (`### 0.5 Effective descent and spreading out`) | yes: effective descent of schemes affine over the cover along an affine flat map | untouched and unaffected by the change |
| R2.6 (*fibral-finiteness-criterion*) | AdicSpacesPartII §§R0.10 and R0.13 | yes (*separated-morphism*, *finite-morphism*) | yes | untouched |
| R2.6 (*fibral-finiteness-criterion*, *topological-invariance-of-affinoid*) | AdicSpacesPartII layer R1 | yes (*rigid-adic-comparison-functor* in R1.7, *rigid-analytic-space* and *gerritzen-grauert* in R1.1, *rigid-adic-quasi-separated-equivalence*) | yes | untouched |
| R2.6 (*topological-invariance-of-affinoid*) | AdicSpacesPartII §R0.8 | yes (*closed-adic-subspaces-and-embeddings*) | yes | untouched |
| R2.6 (changed item) | Mathlib only | `HenselianLocalRing`, `IsSeparated`, `LocallyOfFiniteType`, `IsFinite` at the pin | yes | no roadmap cited |

- Source locators checked against the text: 3. EGA IV₄ 18.5.11(c), printed pp. 130–131 (EGA IV₄ Numdam text lines 5142–5156); Conrad-MR Lemma A.1.4 and its proof, printed p. 38 (lines 1840–1854); EGA II 6.2.1–6.2.3, printed pp. 114–115 (lines 4475–4502). The seeded sample has no target in the changed passage.
- Library declarations opened at the pin (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): `AlgebraicGeometry.LocallyQuasiFinite` and its docstring, `Algebra.QuasiFinite`, `AlgebraicGeometry.LocallyOfFiniteType`, `AlgebraicGeometry.IsSeparated`, `AlgebraicGeometry.IsFinite`, `HenselianLocalRing`, and `exists_etale_isCompl_of_quasiFiniteAt` (étale-local only, so not the henselian decomposition). Neither library has the henselian finite part. For C02 and C03, 8 Tau Ceti theorems and `TauCeti.FormalScheme` were opened.
- Cross-roadmap: no roadmap on main cites *henselian-quasi-finite-finite-part*. NeronModelsAndSemistableAbelianVarietiesPartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory use EGA IV₄ 18.5.11(c) in their own routes and own no such target. The other open pull requests changing this roadmap (#4629, #6810) keep the item as on main and merge cleanly with this one.
- Overlap check: read AdicSpacesPartII, AdicSpacesPartIV, ClassicalAdicEtaleCohomology and AdicEtaleGeometry. Nothing is shared: none states the henselian finite-part decomposition, which this roadmap owns.
- Supplier order: `depcheck: 170 roadmaps, 1022 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7614413eb112 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/AdicSpacesPartIII/Suggested.lean` (unchanged): 22 `sorry` warnings and no error.
- Fingerprint: the record and the check both say `strengthened` for R2.6, and that is right. The item replaces a hypothesis that was false under Mathlib's reading. In the sources' terms it also drops the condition on the non-closed fibres, so it requires more.
- Record: against the merge base no layer, section, item or heading is removed, renumbered or retitled, and no Lean declaration changes. Filed text: none found.

Source independence: changed passages only. The 3 changed passages (the new hypothesis and its two sentences, the new Check, the changed third Check) were compared with 3 sources (EGA IV₄ 18.5.11, EGA II 6.2, Conrad-MR p. 38), and none shares wording. The square-zero counterexample appears in none of them. The change adds no locator. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: the changed item is the henselian step of Conrad's Lemma A.1.4 and Theorem A.1.2 (Conrad 2006), used there for the finiteness of the maps defining canonical subgroups. The roadmap's layers are the formal-model and coherent-sheaf foundations (Raynaud via Bosch–Lütkebohmert 1993, Kiehl 1967). Rests on the README's summary and R2.6, and on Conrad-MR p. 38.

Scope: mainstream mathematics — a correction adding no target. The item restates EGA IV₄ 18.5.11(c), Publ. Math. IHÉS 32 (1967), whose venue was verified on Numdam's cover sheet. Its consumer is Conrad, Pure Appl. Math. Q. 2 (2006), with the venue as the README gives it. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Conrad-MR's journal venue: the cached author PDF carries no journal data, and the publisher's page was not opened.

## Source issues

- none

## For the human reviewers

- none
