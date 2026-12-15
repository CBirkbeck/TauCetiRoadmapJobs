# Review of AdicSpacesPartIV (pull request #6292 at 711d69a)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 24 lines of `TauCetiRoadmap/AdicSpacesPartIV/README.md` changed since `17bb72a`, and a first reading of the title and description against this head. The previous review had no finding; its two small corrections are repaired, and the repair of F1.18 is mathematically correct and cites a Mathlib theorem that exists at the pin. There is one small correction (the description does not name three declarations removed from `Suggested.lean`) and one format note carried over, neither blocking. One point stays with the human reviewers: three parts of the new sections cite no source, as the description says.

## C01 — The description does not name the three declarations that leave `Suggested.lean` with the chosen presentation

A reader of the description learns that the R5.5 statement is removed and that `Dagger.completion`, `Dagger.toCompletion` and the completion theorems "take a presentation (`Dagger.Presentation`) as an argument instead of choosing one", but not that three declarations are deleted with the choice: `Dagger.presentationDim`, `Dagger.presentation` and `Dagger.presentation_surjective` are in `Suggested.lean` on `main` and in neither file at this head (the README names none of them any more; `Suggested.lean` declares `structure Presentation` instead). Anyone who used those names finds nothing and no sentence telling them why.

In the paragraph "AdicSpacesPartIV `Suggested.lean`" of the description, after "instead of choosing one", add: "so `Dagger.presentationDim`, `Dagger.presentation` and `Dagger.presentation_surjective` are removed". Everything else that paragraph, the table row for AdicSpacesPartIV and the title say of this folder agrees with the head: five new sections (R4.4a, R4.4b, R4.10, F1.17, F1.18), no section removed or renumbered, no supplier added or dropped.

## N01 — The pages given for Scholze–Weinstein in R4.10 are those of the arXiv version

Unchanged since the previous review: "p. 15" and "p. 16" (lines 1486 and 1490) are pages of arXiv:1211.6357v2 (Scholze–Weinstein 2013 lines 539–587 of the extraction: Prop. 2.2.1 on its page 15, Prop. 2.2.2 on its page 16), while the References entry gives the journal first (pp. 145–237), where there is no page 15. Write "arXiv v2, p. 15" and "arXiv v2, p. 16", as the GK05 citations write "arXiv:1408.3346v1".

## Previous findings

- none: the previous report (of `17bb72a`) had no finding (no R01). Its other remarks:
- C01 of that report — repaired: "every presentation of `K` in zero variables is bijective" and "every presentation of `W₁` in one variable is bijective" (F1.14 Checks, lines 6001–6002); both true, recomputed below.
- C02 of that report — repaired: F1.18 now derives `Â = O_K⟨Y⟩/J·O_K⟨Y⟩` for every ideal `J` from *dagger-algebra*, *integral-overconvergent-tate-algebra* and a Mathlib theorem, and keeps *weak-completion-generic-fibre* for `A = S†` (lines 6402–6408).
- N01 of that report — not repaired: written again above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| F1.18: `A_K = W_n/JW_n` with completion `T_n/JT_n = Â ⊗ K` | arbitrary ideal `J` of `R = O_K⟨Y⟩†`; `M = R/J` | `R` noetherian, `R^ = O_K⟨Y⟩` (F1.5); `M^ = R^ ⊗_R M = O_K⟨Y⟩/J·O_K⟨Y⟩`; `⊗ K`: `T_n/JT_n`; `R ⊗ K = W_n` | true for every `J` | none |
| F1.18, degenerate `J` | `J = 0`; `J = (π)`; `J = R` | `Â ⊗ K = T_n`; `A = k[Y]`, `A_K = 0 = T_n/πT_n`; `A = 0` | consistent with the Checks (`Spwf(k)_K` empty) | none |
| F1.18, Mathlib theorem cited | `AdicCompletion.ofTensorProduct_bijective_of_finite_of_isNoetherian` | hypotheses `[IsNoetherianRing R] [Module.Finite R M]`; conclusion `Function.Bijective (ofTensorProduct I M)`, any ideal `I` | covers the use (`I = (π)`, `M = R/J`) | none |
| F1.18, case `A = S†` | `S = O_K[X]/I` | *weak-completion-generic-fibre* (F1.5) states `S† ⊗ K` dagger with completion `Ŝ ⊗ K`: the polynomial-ideal case of the line above | agrees | none |
| F1.14 Check, `K` | presentations `W_0 = K → K` | a `K`-algebra map `K → K` is the identity: bijective; least dimension `0` | true | none |
| F1.14 Check, `W₁` | surjections `W₁ → W₁`; `W_0 = K → W₁` | surjective endomorphism of a noetherian ring is injective; `K → W₁` not surjective, so least dimension `1` | true | none |
| F1.14 Check beside them, dual numbers | `W₁ → W₁/(X²)` | kernel `(X²) ≠ 0`; `K → W₁/(X²)` not surjective: dimension `1`, never injective | still consistent | none |

The rows of the previous review for untouched statements stand as in the previous review, of `17bb72a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| F1.18 | AdicSpacesPartIII §R2.3 *raynaud-generic-fibre* | yes (on `main`, in R2.3) | yes | Raynaud's generic fibre glued from `Sp(A_K)`; applied to the completion `𝔛̂` |
| F1.18 | AdicSpacesPartIII §R2.4 *specialisation-map*, *tube* | yes (on `main`, both in R2.4) | yes | specialisation and tubes of a type-(S) formal scheme |

- Source locators read at their place: 1 (Scholze–Weinstein 2013, Prop. 2.2.1 and before Prop. 2.2.2, for N01). The diff adds or changes no source locator; the seeded sample falls outside the changed passages.
- Library declarations opened at the pin: 1, Mathlib `AdicCompletion.ofTensorProduct_bijective_of_finite_of_isNoetherian` (`Mathlib/RingTheory/AdicCompletion/AsTensorProduct.lean`), with `ofTensorProductEquivOfFiniteNoetherian` beside it; the new row of the Mathlib supplier table gives the same name and file.
- Citations resolved at this head: 2 cross-roadmap rows above (3 labels); internal labels *dagger-algebra* (F1.2), *dagger-completion-comparison* (F1.2), *integral-overconvergent-tate-algebra* (F1.5, which states noetherianity, the `π`-adic completion `O_K⟨X⟩` and `⊗ K = W_n`) and *weak-completion-generic-fibre* (F1.5) each opened; the *Needs:* line of F1.18 lists every one.
- Elaboration: `Suggested.lean` (unchanged since `17bb72a`) elaborates with exit 0; the only warnings are the 43 `sorry`.
- Dependency check: `depcheck: 32 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head as the worker ran them. No file outside the roadmap folders changes; the record is intact (no layer or heading removed, renumbered or retitled against the merge base; five headings added).
- Pull request text, read against the folder's change from `main` (450 insertions, 146 deletions): title and table row (five new sections) agree; the `Suggested.lean` paragraph agrees clause by clause (imports, R5.5 statement removed and named in the module docstring, presentations as arguments, `intSubring`, `weakCompletion`, `RingHom.FaithfullyFlat`, the two supplier rows for the square-zero test and faithful flatness); the ClassicalAdicEtaleCohomology paragraph's §R4.3, §R4.4 and §R4.8 exist under those ids; the part of the description after the quoted cut was not read. One omission: C01.
- Duplication: the one object the change adds, the completion of a finite module over a noetherian ring, is cited from Mathlib and not restated.

Overlap check: read AdicSpacesPartIII (the cited R2.3 and R2.4) and searched AdicSpacesPartII, AdicSpacesPartIII, AdicEtaleGeometry and ClassicalAdicEtaleCohomology for the objects of the changed passage (weak formal schemes, dagger generic fibres): none of them states either; nothing shared beyond what the previous review recorded with its owners (Raynaud's generic fibre, specialisation and tubes — AdicSpacesPartIII R2.3–R2.4, cited; weak formal schemes and dagger generic fibres — AdicSpacesPartIV F1.17–F1.18). The other open pull request that changes this folder merges cleanly with this one; no cited id is dropped by an open pull request.

Source independence: changed passages only; 2 passages (the F1.18 derivation, the two F1.14 Checks) compared with 1 source (GK05 §1.1, the only source F1.18 cites), none shared: the derivation is the roadmap's own and cites Mathlib; largest share GK00, 93 of the 373 citations of the eight most cited keys, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: R5 builds the products and coefficient sheaves of Birkbeck–Heuer–Williams (2023) and Chojecki–Hansen–Johansson (2017) for overconvergent modular forms; F1 is Grosse-Klönne's dagger de Rham theory (GK00, GK02), with weak formal schemes as in GK05; R4.4b is the rigid Picard functor of Heuer (2021); R4.10 the generic fibre of Scholze–Weinstein (2013). Rests on the README's Summary and on the sources read.

## Not verifiable

- F1.17(a), F1.17's étale morphisms and equidimensionality, and F1.18(a) cite no source (the description says so); the previous review checked them by derivation, and this change does not touch them.
- The seeded sample targets lie in text this change neither touches nor affects, and were not checked in this incremental re-review.
- The description beyond the point where its quotation is cut was not read.

Automatic checks set aside as false positives: a run of the checks by hand, without the list of the pull request's other roadmap folders, reports those folders as changes outside this roadmap; they are the pull request's own, each with its own review, and the worker's run passes.

## Source issues

- **Misprint** in BHW at Corollary 3.4 (arXiv:1902.03985v4): the source says `Y` is smooth over "a perfectoid extension of `L′/L`"; it should be "a perfectoid extension `L′` of `L`"; affects nothing.

## For the human reviewers

- Not tested: F1.17(a), F1.17's étale morphisms and equidimensionality, and F1.18(a) (`TauCetiRoadmap/AdicSpacesPartIV/README.md`, sections F1.17 and F1.18) cite no source; their wording could not be set beside one. The description says so.
- Licence: none to settle; Heuer21, Scholze–Weinstein 2013, GK05 and BHW were read from arXiv, the Stacks project from its own site.
