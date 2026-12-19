# Review of TiltingTheory (pull request #6445 at 2078751)
Folder: `TauCetiRoadmap/RepresentationTheory/TiltingTheory/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines changed since `a136676` (one sentence of the module docstring of `Suggested.lean`, saying that T3.8 has no signature and why) finds no finding, no small correction and no format note. The sentence repairs the one small correction of the previous review and agrees with T3.8 and T0.0e as they stand; the pull request's description already says the same. The three questions for the human reviewers stand.

## Previous findings

- C01 (small correction; the previous report had no finding) — repaired: "We omit signatures for T3.8 because its functors and module classes use the derived Artin duality to be constructed in T0.0e."

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Docstring: T3.8's functors and classes are defined through the duality of T0.0e | T3.8 as written; the pinned libraries searched for a derived Artin duality | `Fᶜ = D F′ D`, `Gᶜ = D G′ D`, `𝓔ᶜᵢ = {M | DM ∈ 𝓔′ᵢ}`, `𝓣ᶜᵢ = {N | DN ∈ 𝓣′ᵢ}`: each written with `D`; the pin has no triangle functor `Dᵇ(Aᵒᵖ-mod)ᵒᵖ ≃ Dᵇ(A-mod)` | sentence true | none |
| T3.8, torsion pair `(𝓔ᶜ₁,𝓔ᶜ₀)` for `id C ≤ 1` (the statement the sentence leaves without a signature) | `A = k`, `C = k`; `A = T₂(k)` with `P` of length 2, socle `S₂`, top `S₁`: `C = D A = P ⊕ S₁` and `C = A = P ⊕ S₂` | `k`: `(0, mod k)`, `Cogen k` = all. `C = DA`: `(0, all)`. `C = A`: `Ext¹(S₁,S₂) ≠ 0`, so `𝓔ᶜ₀ = add(P ⊕ S₂)` = `Cogen C` (`S₂ ⊂ P`, `Hom(S₁,C) = 0`); `𝓔ᶜ₁ = add S₁ = ker Hom(−,C)` | holds, order as stated | none |

The rows for untouched statements stand as in the previous review, of `a136676`.

- Changed passages: one, a sentence of the module docstring; no README line, no declaration, no `*Needs:*` line and no supplier citation changed, so the table of supplier citations has no row this round.
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and nothing else, as at `a136676`; no signature changed, so the elaborated types were not compared again.
- Automatic checks: all passed on this head. Dependency check output: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check is unavailable in this checkout. Changes outside the folder: none; the family index is unchanged.
- Cross-roadmap names resolved: 1. `TauCeti.BalancedTensorProduct.nonempty_bimodLeftHomAdjunction`, which the README (supplier contracts) calls a target of NoncommutativeFlatness, is declared in `TauCetiRoadmap/NoncommutativeFlatness/Suggested.lean` on main; it is not a library declaration and the README does not say it is.
- Source locators checked: none. The changed sentence cites no source, and none of the eight seeded targets lies in it.
- Pull request text: read against this head. Its T3.8 bullet ("The suggested signatures omit T3.8 because the functors and classes use derived Artin duality from T0.0e") now agrees with the docstring; title, counts and supplier sentences are untouched by this change and stand as read at `a136676`.
- Venues verified for the scope line through the Crossref records of the DOIs: Rickard, J. London Math. Soc. (2) 39 (1989); Auslander–Reiten, Adv. Math. (1991); Miyashita, Math. Z. 193 (1986); Krause, Cambridge University Press (2021); Chen–Ye, Adv. Math. 333 (2018).
- Overlap check: read StratifiedAlgebras, ArtinAlgebras, StablePeriodicCurved, RealizationAndSimpleMindedCollections, TriangulatedGenerationAndDecompositionsDictionary, SemiInfiniteHighestWeightCategories as in the previous review; nothing shared, and the change touches no object.

Source independence: changed passages only; 1 passage compared (the docstring sentence), which cites no source and shares no wording with one; largest share K21, as in the previous review; no layer is added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3 states Rickard's derived Morita theorem (1989) and Miyashita's equivalences (1986), the Chen–Ye (2016) and Chen (2023) pseudo-identity factorizations, and the negative answers to Rickard's 1991 question by Hu–Xi–Zhang and Jinbi Zhang (arXiv 2026); Layer 2 is Auslander–Reiten (1991). Rests on the README's references and the texts read.

Scope: mainstream mathematics — Rickard, J. London Math. Soc. 39 (1989); Auslander–Reiten, Adv. Math. 86 (1991); Miyashita, Math. Z. 193 (1986); Krause, CUP (2021), verified by DOI records. T3.0e rests on two 2026 arXiv preprints, counted with Chen–Ye, Adv. Math. 333 (2018), which states its notions. No cited author matches the pull request's.

## Not verifiable

- [AH] Definition 3.2 and Remark 3.3: the host of the symposium text is in no licence class of the sources service (untouched).
- [KeT] §6.1: an image scan read through OCR; its printed pages could not be confirmed (untouched).
- [Ri], [Ri91], [Miy86], [BB], [HRS], [AR], [AS], [Bass], [W94], [Ha88], [CPS86]: publisher pages, untouched citations, as in the previous review.
- The section check: unavailable in this checkout.

## Source issues

- none

## For the human reviewers

- **Unrefereed sources.** The headline T3.0e rests on two arXiv preprints of 2026, [HXZ] (2608.09062v2) and [JZ] (2608.15031v1), not yet refereed; HXZ's acknowledgements say an AI system suggested the condition of its Lemma 4.3. The obstruction computation was rechecked in an earlier review.
- **Licence.** [AH] is linked on `www.mathsoc.jp` (README reference list), a host the sources service does not classify; the text was not read.
- **Not tested.** [Ke94] is an image scan on the author's page, read through OCR: §6.3 and §§8.2–9.2 were legible enough to compare, but several lines of the proof of the lemma in §6.3 were not.
