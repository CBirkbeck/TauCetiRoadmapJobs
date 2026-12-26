# Review of CompactOperators (pull request #8480 at 478bf9d)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `872a870` (0 lines), and the pull request's whole change to it is still the new §1.8 (the determinant bound with weights on rows and columns). The one finding of the previous review, that the pinned Tau Ceti already proves §1.8, is on record as deferred, because only the consuming roadmap of the same pull request can settle it; it is not raised again and does not count here. No finding remains, and there is no small correction and no format note; the provenance and Coleman points are left for a human as before.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.8, `‖det M‖ ≤ ∏_i a i · b i` (unchanged; the pull request's one section) | `p = 5`, `M = [[1,1],[5,10]]`, `a = (1, 1/5)`, `b = (1,1)`; `ι` empty | entries `‖5‖ = ‖10‖ = 1/5 ≤ 1/5`; `det = 5`, `‖5‖ = 1/5 = 1·(1/5)`; empty: `‖1‖ = 1 ≤ 1` | true, attained | none |
| §1.8 against Tau Ceti `Matrix.norm_det_le_prod_mul_prod` | the declaration read at the pin | library bound `(∏ c i)·(∏ d j)` equals `∏ c i · d i`; same Leibniz route; no sign condition on `c, d` | same statement (D01) | none here |

The rows of the previous review, of `872a870`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.8 | no other roadmap (its *Needs:* is Mathlib `Matrix.det_apply`) | n/a | n/a | unchanged since `872a870` |

- Change since `872a870`: 0 lines in this folder; outside it only `TauCetiRoadmap/PadicFunctionalAnalysis/README.md`, a folder the pull request names as its own and which has its own review.
- D01 checked at this head: ActivationOfProjectedProductsPartIII still cites CompactOperators §1.8 (its §1.3(b), the *Needs:* line of 1.3, the Layer 1 Dependencies, the scope paragraphs and its supplier contracts), so §1.8 cannot be removed from this folder alone without breaking those citations.
- Library declarations opened at the pin: 2 (`Matrix.norm_det_le_prod_mul_prod`, `Matrix.norm_det_le_prod_of_norm_le`, in `TauCeti/Analysis/Matrix/Ultra/Basic.lean`).
- Automatic checks: none failed. Run again here: `depcheck: 149 roadmaps, 762 edges, 0 problem(s)`; `sections: 0 finding(s) against 9f030c76cf5e (CYCLE, UNRESOLVED and HELD block)`. Nothing changes outside the four folders the pull request names.
- Elaboration: `Suggested.lean` is unchanged and elaborates with 22 `sorry` warnings and nothing else.
- The pull request's text read against this head: its sentence on the supplier additions (a new section at the end of a layer of CompactOperators, nothing else in the folder) describes this folder's change as it is; the fingerprint report shows no unit of the folder changing fingerprint.
- Overlap check: read PadicFunctionalAnalysis (main and the open head that also adds a §1.5), RestrictedPowerSeries and LocallyAnalyticDistributions (main); nothing shared. The other open pull request that changes this folder merges cleanly with this one. The doubled id PadicFunctionalAnalysis §1.5 concerns another folder of this pull request, whose description states the order.
- Filed text: none found.

Source independence: changed passages only; the folder has no changed passage since `872a870`, so no passage was compared again (the previous review compared 4 passages with 2 sources, none shared; largest share Serre1962, 20 of 41 source mentions); no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 1–3 are Serre's (1962) Fredholm–Riesz theory, extended by Coleman (1997) to Banach algebras of coefficients for families of modular forms; Johansson–Newton (arXiv v4, §§2.1–2.2) use it for extended eigenvarieties. §1.8 is the finite minor estimate behind the two-sided bounds of §4.4. Rests on the README summary and JohanssonNewton's abstract and §2.

Scope: mainstream mathematics — Serre, Publ. Math. IHÉS 12 (1962), venue read on the Numdam copy; Coleman, Invent. Math. 127 (1997), from its DOI, not read; Johansson–Newton, arXiv v4 of a published article. §1.8 rescales the row bound of Serre §5 (proof of Prop. 7(b)) and makes precise what §1.1 already asks.

## Filed text

Filed text: none found.

## Not verifiable

- Coleman 1997 (Invent. Math. 127), Appendix A3–A4: recorded as uncertified (paywalled) and not read. The change does not cite it.

## Source issues

- none

## For the human reviewers

- Licence: the Provenance section of the README names W. Coram's PhD repository, whose `06_TwoSidedBound` file covers the subject of §1.8. §1.8 was not compared with that repository.
- Not tested: Coleman 1997 is paywalled and recorded as uncertified; the change does not rely on it.
