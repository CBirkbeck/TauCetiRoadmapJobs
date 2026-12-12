# Review of DeformationAndDerivedPatchingAlgebra (pull request #5277 at e299e1e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines of §4.9 changed since `010f360`, and a check of the title and description against this head. It is accepted with no finding: the new sentence separating §4.9's geometric integrality from Mathlib's `AlgebraicGeometry.GeometricallyIntegral` is true on the example it gives, the extended *Needs:* line now supplies the power-series subring of part (2) from §4.1 and two Tau Ceti declarations that exist at the pin, and the description now names §§4.8–4.9 among the statements resting on a cited source. One small correction and one format note remain, both on untouched text and neither blocking. Nothing is left for the human reviewers.

## C01 — Untouched text: §3.2 (line 522) and the supplier contracts (line 1968) cite `IsRegularLocalRing.globalDimension_le`, which neither pinned library declares

A reader who searches for the name finds nothing. The pinned Tau Ceti has `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` in `TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`; naming that declaration would fix both lines. The text is the same on `main`, so this can go in a separate pull request.

## N01 — Untouched text: §2.5's source line (line 420) cites SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

They stand in the supplier contracts (line 1967), after §2.5; "below" would be accurate.

## Previous findings

- The previous review, of `010f360`, had no finding (no R01). Its small corrections and format note are accounted for here.
- C01 (§4.9 *Needs:*) — repaired: "§§1.12, 1.14, 4.1, 4.6, with §4.1 applied to lifts `x_i` of a system of parameters of `A/πA` … injective because the domain `A` and `O[[x_1,…,x_d]]` both have dimension `d+1`".
- C02 (Mathlib's notion) — repaired: "This is weaker than Mathlib's `AlgebraicGeometry.GeometricallyIntegral` for `Spec A→Spec O`, which also asks the special fibre to be geometrically integral: `O[[x,y]]/(xy−π)` is geometrically integral here".
- C03 (description) — repaired: the note on statements resting on a cited source now lists "DeformationAndDerivedPatchingAlgebra §4.8: … Proposition A.1 and Corollary A.2; §4.9: … Hu–Paškūnas, Lemmas A.2–A.5".
- C04 (`IsRegularLocalRing.globalDimension_le`) — not repaired, untouched text: C01 above.
- N01 ("contracts above") — not repaired, untouched text: N01 above.
- Neither repair introduced a new problem.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §4.9, new sentence: the notion here is weaker than Mathlib's | `A` `O`-flat, Mathlib's condition at the generic point | `A[1/p]⊗_E E′` a domain for every field `E′⊇E` | `A⊗_O O′` embeds in it by flatness: a domain | Mathlib's implies §4.9's |
| §4.9, new sentence: `O[[x,y]]/(xy−π)` is geometrically integral here | `A⊗_O O′=O′[[x,y]]/(xy−uπ′^e)`, `e≥1` | hypersurface: S2; `∂_y f=x`, `∂_x f=y`, so regular off `V(x,y)=V(x,y,π′)`, the closed point: R1 | normal local ring, so a domain, for every `E′` | true |
| §4.9, new sentence: special fibre not a domain | same `A` | `A/πA=k[[x,y]]/(xy)` | `x·y=0`, `x≠0≠y` | true |
| §4.9, new sentence: (3) fails for Mathlib's notion | same `A`, any finite `E′` | `A′` a domain, one minimal prime `0`, `A′/0=A′` | fibre of `A′` at `k′` is `k′[[x,y]]/(xy)`, reducible | no `E′` exists: true |
| Mathlib's definition | `geometrically IsIntegral f` | quantifies over every `Spec K→Y`, `K` a field | includes `Spec k→Spec O` | as the sentence says |
| §4.9 *Needs:*, §4.1 applied | source `O[[x_1,…,x_d]]` complete local; target `A` Noetherian local | `A/(π,x_1,…,x_d)A` of finite length, residue field `k` | finite-dimensional over `k`: §4.1 gives `A` finite | hypotheses covered |
| §4.9 *Needs:*, injectivity | `A` a domain, `d=dim A/πA`, kernel `P` | `P` prime; `dim O[[x]]/P=dim A=d+1` (integral, injective) | `dim O[[x]]=d+1`, a domain: `P=0` | holds |
| §4.9 *Needs:*, `d=0` | `A=O[[x]]/(x²−π)` | empty system of parameters, subring `O` | `A` finite free of rank 2 over `O` | consistent with Check 1 |

Rows for untouched statements stand as in the previous review, of `010f360`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.9 | §§1.12, 1.14, 4.1, 4.6 (this roadmap) | yes | yes: §4.1 gives finiteness from a finite-dimensional residual fibre over a complete local source, with no injectivity assumed | no other roadmap is cited by the changed lines |

- Library at the pins, opened: Mathlib `AlgebraicGeometry.GeometricallyIntegral` (`Mathlib/AlgebraicGeometry/Geometrically/Integral.lean`) and `AlgebraicGeometry.geometrically` (`Mathlib/AlgebraicGeometry/Geometrically/Basic.lean`); Tau Ceti `TauCeti.exists_isSystemOfParameters` (`TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`, for a Noetherian local ring) and `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul` (`TauCeti/RingTheory/KrullDimension/Integral.lean`, an injective integral extension preserves Krull dimension).
- Source locators: the diff changes none. Of the 15 seeded targets only §4.9 lies in changed text; its locators (Hu–Paškūnas, Lemmas A.2–A.5, pp. 49–50) were read at the source in the previous review and are unchanged. The README flags no locator as unverified.
- Cross-roadmap citations resolved: CompletedCohomologyAndLocalGlobalCompatibilityPartII §2.1 at this head still cites §§4.8–4.9 for reducedness and the splitting extension (its *Needs:* line and supplier contracts); its changes since `010f360` touch neither.
- Pull request's text against this head: 23 README files and 3 Lean files change (as stated); the table of new units sums to 31 units in 15 suppliers (as stated) and has this folder's row, §§4.8, 4.9; this folder adds two headings and removes none, no Lean declaration changes; the note on cited-source statements lists both sections. No sentence about this folder is contradicted. The description is cut in the quote; what follows the cut was not read.
- Record: 9 layers at the merge base, none removed, retitled or added.
- Dependency check: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` is unchanged; elaboration exits 0 with 18 `sorry` warnings and nothing else.
- Open pull requests: #5289 still conflicts with this one in this README; no id is shared, and the previous review read the description's statement of their order (in the part of the description cut here).

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII, IntegralClosureOfIdealsAndReductionsPartII; nothing shared (as in the previous review; the change adds no object).

Source independence: 2 passages compared, changed passages only (the sentence on Mathlib's notion, the *Needs:* line), with 1 source (HuPaskunas18, Appendix A); none shared, both are the roadmap's own remarks with no counterpart in the source; arrangement not compared, as no layer is added, removed or reordered.

Research link: §§4.8–4.9 are the commutative algebra with which Böckle–Iyengar–Paškūnas (2023, Lemma 6.3) describe the components of the patched ring `R∞=R□⊗̂A` of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016); the roadmap is the algebra of Taylor–Wiles–Kisin patching. Rests on the README's summary and references and on the proof of Lemma 6.3, read.

## Not verifiable

- none

## Source issues

- **Misprint** in HuPaskunas18 at Appendix A, opening paragraph, p. 48: the source defines its category as local Noetherian `O`-torsion-free algebras with residue field `k`, without completeness; it should say complete local Noetherian, as the proof of Lemma A.3 uses Cohen's structure theorem for complete local rings; affects nothing.

## For the human reviewers

- none
