# Review of PresentationsOfMonoidalCategories (pull request #7890 at c7fa3ea)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 71 lines changed since `69f3188` found no finding, no small correction and no format note. The one finding of the previous review is repaired: `Suggested.lean` now states the comparison theorem of 4.8 for one base ring, and I checked that statement clause by clause against the README and recomputed it on the `ℤ/2` examples. The *Needs:* line of 7.1 now names the trace identities its first bullet uses, all of which exist in the pinned Tau Ceti. Nothing is left for a human to decide beyond the final approval.

## Previous findings

- R01 — repaired: `Suggested.lean` states `exists_braidedEquivalence_of_generators`, and the docstring now says that only "the comparison of 4.8 along a ring homomorphism `σ : R →+* R'`, whose equivalence starts at the model of the base-changed data" is not stated.
- N01 — repaired: the *Needs:* line of 7.1, the Dependencies of Layer 7 and the Tau Ceti contracts name `TauCeti.leftTrace_comm`, `TauCeti.rightTrace_comm`, `TauCeti.leftTrace_sum`, `TauCeti.rightTrace_sum`, `TauCeti.leftTrace_smul`, `TauCeti.rightTrace_smul`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `exists_braidedEquivalence_of_generators` against 4.8 at `σ = id` | clause by clause | split families: three conditions for `S` and for `T`; bases normalized through `e`, `e'`; `P`, `Q` by the equation of 2.2; `X`, `Y` by that of 4.2; `hG` is `S(G) ∪ {u} = ι` | Same statement | none |
| same, truth | proof route | `hF` and 1.5 give `P.F = Q.F`, so `P = Q` (inverses unique); `hR` and 4.6 give `X.R = Y.R`; then `C ≌ Model ≌ D` by 2.3, 4.2 | True | none |
| same, `ι = ℤ/2`, `G = {1}` | `(F^{111}_1, R^{11}_0)`: `(−1, i)` against `(−1, −i)`; against itself | `hG`: `0 = u`, `1 ∈ G`. `hF`: `−1 = −1` holds; `hR`: `i ≠ −i` fails, no conclusion (right: not braided equivalent). Equal data: identity | True, not vacuous | none |
| same, `G = ∅` | `ι = {u}` | `F^{uuu}_u = 1` by the triangle, `R^{uu}_u = 1`; `hF`, `hR` vacuous; both categories are finite free `R`-modules | True | none |
| same, context | elaborated type | `[Nontrivial R]` and every binder on `C` present; `D : Type u₂`, `Category.{w₂}`; `X.R v w c = Y.R v w c` typechecks across `P ≠ Q` (both `Matrix (Fin N_{vw}^c) (Fin N_{wv}^c) R`) | Sound | none |
| same, conclusion | Mathlib `Functor.Braided`, `Functor.Linear` | `Braided` carries the monoidal structure; `Linear R` on `E.functor`; `E.functor.obj (S a) ≅ T a` | README's conclusion | none |
| 7.1 trace on a product (its *Needs:*) | `id = Σ_{c,i} ψ_i ≫ φ_i` | `tr f = Σ tr(ψ_i ≫ f ≫ φ_i)` (cyclicity) `= Σ_{i,j} M_c[i,j] tr(ψ_i ≫ φ_j)` (sum, scalar) `= Σ_c d_c tr M_c` | True; every identity used is now named | none |

The rows for the statements this change does not touch stand as in the previous review, of `69f3188`.

No changed section cites another roadmap on its *Needs:* line (4.8 needs sections of this roadmap; 7.1 adds Tau Ceti declarations), so no supplier citation table is owed.

- Library declarations opened at the pin: Tau Ceti `leftTrace_comm`, `rightTrace_comm`, `leftTrace_sum`, `rightTrace_sum`, `leftTrace_smul`, `rightTrace_smul` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Trace.lean`, namespace `TauCeti`), `leftTrace_tensorObj`, `rightTrace_tensorObj` (`Pivotal/Tensor.lean`).
- Seeded sample: of its targets only 4.8 lies in changed text; it cites no source (the statement is the roadmap's own), so no locator was due.
- One-tactic probe, by reading: the new theorem concludes the existence of an equivalence between two arbitrary categories; nothing closes it in one step. Not padding.
- Downstream use: 4.8 at `σ = id`, 8 clauses, as in the previous review; each now has its Lean hypothesis (table above).
- Automatic checks: all passed. Dependency check: `depcheck: 148 roadmaps, 756 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1fa9a990374e`. `Suggested.lean` elaborates with six `sorry` warnings only.
- Fingerprints: 34 units, all `editorial`, unchanged by this round (4.8 and 7.1 are new units; the overview is as before). No file outside the folder changes besides the record file. `metadata.toml` has `core = true`.
- Pull request text: title and description agree with this head (seven sections and one layer added, one Lean headline, the Tau Ceti trace identities, the order rule against the other open revision of this roadmap).
- Filed text: none found.

Overlap check: read OcneanuRigidity, PivotalSpherical, BraidedFusionAndModularData. The S-matrix of a braided spherical fusion category and its modular identities are owned by BraidedFusionAndModularData; its coordinate formula on a model is owned here. The twist of a braided pivotal category is Tau Ceti's. Nothing else is shared. The open revision of this roadmap by the same author conflicts textually; the description states the order rule.

Source independence: changed passages only; 2 passages compared (the new sentence of 4.8 and the docstring of the new theorem) with 2 sources (EGNO, Kitaev): neither source states the comparison, none shared; largest share Kitaev; no layer added, removed or reordered since `69f3188`, so the arrangement was not compared again.

Research link: Layer 7 gives the twist and S-matrix of a model through its F- and R-symbols (Kitaev 2006, (211), (216); EGNO 2015, Proposition 8.13.8), the inputs of BraidedFusionAndModularData's modular identities. 4.8 is the recognition of a braided category from generator data, as in Tuba–Wenzl 2005. Rests on the README and the sources read.

Scope: mainstream mathematics — the additions rest on Kitaev, Annals of Physics 321 (2006); EGNO, AMS Mathematical Surveys and Monographs 205 (2015); and the generator recognition of Tuba–Wenzl, J. reine angew. Math. 581 (2005). Venues verified on the arXiv abstract pages and EGNO's AMS notice; no cited work is the author's.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
