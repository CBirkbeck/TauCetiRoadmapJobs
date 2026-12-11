# Review of DerivedModuleAlgebra (pull request #5331 at b4576c7)

**Verdict:** accepted

**Summary.** An incremental re-review of the 68 lines changed since `5797591`. The previous review had no finding; its five small corrections are all repaired at this head, and each repair was checked: the Tau Ceti declarations now named in §§1.12–1.14 were opened at the pin and say what the text says of them, the split Česnavičius–Scholze locators were read again at pp.78, 80 and 81, and the description now places the sections in Layer 3. No finding and no small correction; one format note is carried over (the supplier-contract rows do not yet cover §§1.11–1.14), not blocking. Nothing is left for a human to decide.

## N01 — The supplier contracts do not mention what the new sections take

The Tau Ceti module-tower row of the table still ends "Used in §§1.1–1.6 and 1.9" and names neither `TauCeti.ModuleTower.IsAdicSystem` nor `TauCeti.ModuleTower.IsAdicSystem.limQuotientEquiv` (Needs of §1.11); the Mathlib completion row still reads "§§1.1–1.9, …"; and no row names the Čech complex of localizations (`TauCeti.cechLocalizationTerm` and the five declarations beside it) that the Needs line of §1.14 now cites. A sentence at the end of each row, and one for the Čech module, would cover §§1.11–1.14.

## Questions for the author

- §1.12 excludes objects unbounded above. With `I`-completely flat terms, the bounded-above case seems to follow from the bounded case by the limit of the truncations `τ^(≥−k)` and the bounded-below case by the colimit of the `τ^(≤k)`, which together would give every derived `I`-complete `M`. Is the restriction needed, or kept because the source states the step for connective modules? I did not write out the unbounded case in full.

## Previous findings

The previous report (of `5797591`) had no finding (no R01). Its small corrections and format note, at this head:

- C01 — repaired: the guide now ends "In Layer 3, §§1.11–1.14 give limits of flat adic systems over a weakly proregular ideal, descent of derived complete modules … and local cohomology through dual Koszul complexes."
- C02 — repaired: §1.12 cites "square-zero step of the proof of Theorem 5.7.2, p.80", §1.13 "proof of Lemma 5.7.1, p.78", and §1.14 says p.81 uses the quotients by powers of the ideal.
- C03 — repaired: §1.14 identifies `C_b ⊗_T M` with Tau Ceti's Čech complex of localizations and its Needs line names the six declarations.
- C04 — repaired: §§1.12–1.13 form the terms by "the homotopy limit of §1.1", "a complex whose image in `D(A)` is the derived limit"; both Needs lines name `TauCeti.ModuleTower.homotopyLimitFunctor` and `TauCeti.ModuleTower.derivedLimitFactors`.
- C05 — repaired: the description reads "DerivedModuleAlgebra Layer 3 goes from §1.9 to §1.11".
- N01 — not repaired: the two contract rows are unchanged; written again above as N01.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| §1.14, `C_b ⊗_T M` is Tau Ceti's Čech complex (sampled layer, changed) | degrees `p = 0, 1, 2`; `s = 1`; `s = 2` signs | README degree `p`: `⊕_(|S|=p) M[1/b_S]`; library index `p − 1`: product over `|S| = p`, finite for `Fin s`; sign `(−1)^(#{elements of S below a})` both sides | matches | none |
| §1.14, exactness clause of the Needs line | `R = T[1/b_i]`, family the image of `b` | hypothesis `span(range f) = ⊤` holds: `b_i` is a unit; three theorems give injectivity, exactness in degree 1 and in degrees `≥ 2`: the route's acyclicity of `C_b ⊗ T[1/b_i]` | matches | none |
| §1.14, `s = 1`, `b = 0` against the new sentence | `M = T ≠ 0` | library term index 0: `M` localized at powers of `0`, zero; complex `[T → 0]`; README Check: `C_0 = T` in degree zero | agree | none |
| §1.12 terms as homotopy limits (sampled, changed) | signature at the pin | `homotopyLimitFunctor`: complexes of towers to complexes of modules, so a cosimplicial complex with a product totalization; `derivedLimitFactors : Q ⋙ Rlim ≅ holim ⋙ Q` | text correct | none |
| §1.13 "homotopy limit over `n` commutes with `Tot`" (sampled, changed) | `holim = Cone(δ)[−1]` on the product complex | products commute with the product totalization and with cones; the augmentation is a strict map of towers and `holim` preserves quasi-isomorphisms (`quasiIso_homotopyLimitFunctor_map`) | valid | none |
| §1.12 and §1.13 locators | CS24 pp.78, 80, 81 | p.78: flat modulo Koszul quotients, `M ≅ Rlim` of completed tensor products (CS24 lines 3264–3272); p.80: square-zero step, connective complete `M` (lines 3352–3359); p.81: colimit of `RHom` out of `W(A)/J^n` (line 3405) | each section cites its own passage | none |
| Guide line for §§1.11–1.14 | against the four statements | §1.11 weakly proregular; §1.12 faithfully flat modulo `I`; §1.13 hypothesis on `K_A(f^n) → Tot(B• ⊗ K_A(f^n))`; §1.14 dual Koszul | agrees | none |
| §0.26 five-term sequence (arrived with the merge of `main`) | four-generator double complex, `R ≠ 0` | `E²`: `R` at `(2,0)` and `(0,1)`; `H_*(Tot) = 0`; sequence `0 → R → R → 0 → 0 → 0`, exact iff `d²` is an isomorphism; zero middle map fails at `E²_(2,0)` | Check correct | none |

The rows of the previous review for the untouched statements of §§1.11–1.14 stand as in the previous review, of `5797591`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers | FlatCohomologyOfHenselianAndCompleteRings §§3.1, 3.2 | yes, at this head | yes: its Needs lines name §§1.11, 1.13 and §§1.12, 1.14 | consumer mention, unchanged |
| Downstream consumers | CohomologyOfGroups (§S.1, §0.26) | yes, on `main` | yes: it cites DerivedModuleAlgebra §S.1 and §0.26 | sentence arrived with the merge of `main` |
| §§1.12–1.14 Needs (changed) | other roadmaps | none cited | n/a | only this roadmap's sections, Mathlib and Tau Ceti |

- Source locators checked against the text: 3 (CS24 proof of Lemma 5.7.1, printed p.78; square-zero step, p.80; Tag 0954 step, p.81), each read again in the arXiv v3 text.
- Library declarations opened at the pin: 9. Tau Ceti `TauCeti.cechLocalizationTerm`, `TauCeti.cechLocalizationAugmentation`, `TauCeti.cechLocalizationDifferential`, `TauCeti.injective_cechLocalizationAugmentation`, `TauCeti.exact_cechLocalizationAugmentation_differential`, `TauCeti.cechComplexLocalization_exact` (`TauCeti/Algebra/Module/LocalizedModule/Cech.lean`); `TauCeti.ModuleTower.homotopyLimitFunctor`, `TauCeti.ModuleTower.derivedLimit`, `TauCeti.ModuleTower.derivedLimitFactors` (`TauCeti/Algebra/Category/ModuleCat/Tower/DerivedLimit.lean`).
- Cross-roadmap citations resolved: 4 (the two consumer sections of FlatCohomologyOfHenselianAndCompleteRings, PrismaticCohomologyPartIII §6.41 naming §§1.12–1.13, CohomologyOfGroups naming §S.1 and §0.26).
- Record: against `main` the folder has 243 insertions and 0 deletions; no layer or item removed or retitled; §0.26 and the CohomologyOfGroups sentence are `main`'s text, arrived by the merge, not changes of this pull request.
- Pull request text: title and description read against this head; the guide line, the Layer 3 numbering, the split locators and the 4 units of this folder are stated as they are. Nothing changed outside the five folders the pull request owns.
- Automatic checks: all passed on this head; one note about a bare `import Mathlib`, form only.
- Elaboration: `lake env lean` on `Suggested.lean` gave 33 `sorry` warnings and no other message; the file is unchanged by the pull request.
- Dependency check output: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)` (no UPWARD or CYCLE line).

Overlap check: read DerivedDeRhamCohomology, EnhancedDerivedSheaves, SpectralSequencesAndConvergencePartII; nothing shared with the changed passages. One other open pull request adds §1.10 to this README and its head conflicts with this one; the description states that whichever merges second is rebased onto the first. No id cited here is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; 3 passages compared with 1 source (CS24 pp.78, 80, 81 against the locator lines and the reworded sentences of §§1.12–1.14), none shared; largest share StacksMA, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §§1.11–1.14 are the module-theoretic inputs of Česnavičius–Scholze's adically faithfully flat descent for flat cohomology with supports (Purity for flat cohomology, arXiv v3 2023, Lemma 5.7.1 and Theorem 5.7.2); §1.11 is Yekutieli's adic flatness of limits of flat adic systems (2018). Rests on the README and on CS24 §5.7 as read.

## Not verifiable

- The seeded sample targets §§0.1, 0.2, 0.8, 0.9, 0.11, 0.12, 0.15, 0.17, 1.1.1, 1.3, 1.6, 1.8 and 1.11 are untouched since the previous review and lie outside this incremental re-review; §§1.12 and 1.13 were checked where the change falls.
- Ownership against the open pull requests was checked by search of their heads; the open folders were not read in full.

## Source issues

- **Misprint** in CS24 at the proof of Theorem 5.7.2, square-zero step, p.80: the source says a derived complete module is the limit over the hypercover of its plain derived tensor products with the terms; it should be the completed derived tensor products, as in the proof of Lemma 5.7.1, p.78; affects nothing.

## For the human reviewers

- none
