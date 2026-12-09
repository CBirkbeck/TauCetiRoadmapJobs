# Review of EndoscopicTransferAndUnitaryTraceComparisonPartII (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 56 changed lines since `7d85c93`. The change replaces the declared gaps for the local classification of Hermitian spaces and for unramified Hermitian lattice orbits with citations of HermitianFormsAndLattices §§2.1, 4.1 and 4.2, which are on `main`. Those sections state what the replaced contracts asked for, at the same generality: every residue characteristic, with dyadic and ramified extensions for §2.1. No finding. The rewritten supplier contracts, the moved Checks, the changed routes of §§2.1, 3.8 and 4.7, the source corrections, the five sampled locators in the changed passages, the dependency check and the elaboration were all checked. Two small corrections and one format note, none blocking: the unit-vector gap left on GeometryOfNumbersAndQuadraticArithmetic follows from the same §4.2(a), and the description's list of new dependencies omits this one. Nothing is left for a human to decide.

## C01 — The unit-vector transitivity gap still addressed to GeometryOfNumbersAndQuadraticArithmetic already follows from HermitianFormsAndLattices §4.2(a), which this change now cites

While it stays declared, GeometryOfNumbersAndQuadraticArithmetic will be asked for a lemma that this roadmap and a roadmap on `main` already give together. The argument works in every residue characteristic. Take w∈Λ_n with h(w,w)=1. The map v↦v−w·h(w,v) sends Λ_n into Λ_n∩w^⊥, so Λ_n=O_E w ⊥ M; this is the splitting the route of §3.8 (line 568) already performs. M is integral with unit Gram determinant, so it is unimodular. HermitianFormsAndLattices §4.2(a), at an unramified place in every residue characteristic, gives M an orthonormal basis m_2,…,m_n. The isometry e_1↦w, e_i↦m_i maps Λ_n onto itself, so it lies in U(Λ_n). For n=2 at q=2 it is g=[[a,b̄],[b,−ā]] with N(a)+N(b)=1 and det g=−1. For n=1, M=0 and the argument is the contract's first Check.

The contract (line 888) is carried over unchanged from `main`, so this does not block. The same replacement as the change makes elsewhere would close it. In the *Needs:* line and route of §3.8 (lines 566, 568) and in the Layer 3 Dependencies (line 582), replace gap:unramified-unit-vector-transitivity with "HermitianFormsAndLattices §4.2(a)" and the splitting sentence above. Then move the contract's three Checks under the HermitianFormsAndLattices contract. If the author prefers a stated lemma, it could instead become a short target of this roadmap.

## C02 — The description's list of new dependencies between roadmaps leaves out this roadmap's new supplier

A reader who relies on the description will not learn that this roadmap now consumes HermitianFormsAndLattices; on `main` its README does not mention that roadmap. The paragraph that begins "New dependencies between roadmaps introduced by the additions" names one consumer-side dependency, "AnticyclotomicLocalUnits on AbelianVarietiesOverFiniteFields §4.6". It does not name EndoscopicTransferAndUnitaryTraceComparisonPartII on HermitianFormsAndLattices §§2.1, 4.1, 4.2, which this change cites on 18 lines of the README. Add a clause such as: "EndoscopicTransferAndUnitaryTraceComparisonPartII on HermitianFormsAndLattices §§2.1, 4.1, 4.2 (two gaps it had addressed to GeometryOfNumbersAndQuadraticArithmetic); HermitianFormsAndLattices names it only as a consumer."

## N01 — Scope and ownership does not name the new owner

The second paragraph of Scope and ownership (line 852) names the owner of every other consumed object but not HermitianFormsAndLattices. One clause would fix this, for example "the local classification of Hermitian spaces and the unramified Jordan splittings and unimodular lattices belong to HermitianFormsAndLattices §§2.1, 4.1, 4.2".

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other / control | Result |
|---|---|---|---|---|
| HermitianFormsAndLattices contract, §2.1(a), (b) | ℚ₂(i)/ℚ₂ dyadic ramified; rank 0; rank 1 | −1≡7, 3≡3 mod 8: not sums of two 2-adic squares, so ⟨1⟩≇⟨−1⟩, ⟨1⟩≇⟨3⟩ | rank 0: one class; §2.1(b) requires n≥1 | Contract matches §2.1 (any residue characteristic, fields only) |
| Same contract, Check on ℂ/ℝ | diag(1,1), diag(−1,−1) | det 1, 1 ∈ N(ℂ^×)=ℝ_{>0} | signatures (2,0), (0,2): not isometric | Check true, correctly excluded |
| HermitianFormsAndLattices contract, §4.1(a), (b) with §4.2(a), giving K_n,E∗π^λ | n=1 every q; n=2 hyperbolic Gram [[0,1],[1,0]] at q=2, E=ℚ₂(ζ₃) | n=1: N(O_E^×)=O_F^×, orbits π^jO_F^× | n=2: x=e₁−ζ₃e₂, h(x,x)=Tr(−ζ₃)=1, so the plane ≅ I₂, λ=(0,0) | Representatives exist and are unique by Jordan type |
| Same contract, Check "Gram π not self-dual" | L=O_E e, h(e,e)=π | L^∨=π⁻¹O_E e | L^∨/L≅O_E/π, length 1 | True |
| §3.8 route: complement is of reference type by §4.2 (sampled target) | n=2, w=(a,b), N(a)+N(b)=1, q=2 | complement spanned by (b̄,−ā) | its norm N(b)+N(a)=1: Gram I₁ | True; no division by 2 |
| §3.8 locators | Leslie25 Prop. 5.2; BP21 Lemma 1, Prop. 1 | Leslie25 lines 1920–1960: pp. 42–43 | BP21 lines 151–216 (pp. 4–5), line 337 (p. 7, inside §3, pp. 5–8) | Locators correct |
| §0.5 locators, HermitianFormsAndLattices §2.1 replacing the gap (sampled target) | Leslie25 Lemma 2.3; Leslie19 Lemmas 3.6, 3.9 | Leslie25 line 590, printed p. 15 | Leslie19 line 558 (p. 12), line 608 (p. 13) | Correct; split E uses H¹(F,GL_n)=1, outside §2.1 as before |
| §4.7 route: self-dual transitivity by §4.2 | n=1; n=2 with Gram πI₂ | n=1: self-dual cO_E needs c∈O_E^×, one lattice | n=2: isotropic lines of a 2-dim Hermitian space over 𝔽_(q²): (q²−1)(q+1)/(q²−1)=q+1 | Matches the Check Φ_2,2=e_(2,0)+(q+1)e_(1,1) |
| §2.1 Needs and route (classification of orbits) | Leslie25 (3.7) | line 1123, printed p. 26; the source cites Jacobowitz for the orbit decomposition | rank 0: X_0 a point, one orbit | Locator correct; citation fits |
| E19 (changed sentence) | Leslie19 §3 hypothesis; Leslie25 Part 1 | Leslie19 line 431, p. 9: odd residue characteristic assumed | Leslie25 line 510, p. 13: any F, quadratic étale E | True |
| §4.10 headline (Needs changed) | a=b=1, all four label pairs | (I₁,I₁): tensor unit | (π,π): det class π²∈N(E^×), same as (1,1), target still 0 | Statement unchanged and consistent |
| C01: unit-vector transitivity from §4.2(a) | n=1; n=2 at q=2 | n=1: w⁻¹∈E¹=U(Λ₁) | n=2: g=[[a,b̄],[b,−ā]], g*g=I, det −1, g e₁=w | Follows; gap is redundant |

- Previous review: it raised no finding, so there was nothing to re-check. Layers at the merge base and at the head: 6 and 6; no layer or item removed, renumbered or retitled; one heading added. All 10 Checks of the three old gap contracts are kept: 4 under the HermitianFormsAndLattices §2.1 contract, 3 under its §§4.1–4.2 contract, and 3 with the unit-vector contract.
- Source locators checked against the text: 13. Leslie25 Lemma 2.3 p. 15, (3.7) p. 26, (3.8), Lemma 3.8 p. 28, Remark 3.9 p. 29, Prop. 5.2 pp. 42–43, Part 1 p. 13; Leslie19 §3 p. 9, Lemmas 3.6 p. 12, 3.9 p. 13, Prop. 4.5 p. 15, Lemma 4.6 p. 16; Xiao18 §2.2 p. 5; BP21 §2 Lemma 1 pp. 4–5, §3 Prop. 1 p. 7. Of the seeded sample, §§0.5 and 3.8 fall in the change; §§4.8 and 4.9 are cited by changed text without change to their statements.
- Cross-roadmap citations resolved: HermitianFormsAndLattices §§2.1, 4.1, 4.2, read on `main` and at this head. Its statements are unchanged by the pull request, which edits only its consumer bullet and one Scope sentence. Its Conventions put Layer 4 over nonarchimedean local fields of characteristic ≠ 2, every residue characteristic; lattices need not be integral, so negative λ are covered. GeometryOfNumbersAndQuadraticArithmetic at this head has §§2.7, 2.9, 2.10, 2.11, 3.2, and none of them states unit-vector transitivity. The citation resolver's single lead, `IntegralHermitianLattice.ofCarrier`, is in untouched text and resolves to GeometryOfNumbersAndQuadraticArithmetic §2.7.1.
- Dependencies: `depcheck: 48 roadmaps, 183 edges, 0 problem(s)`; no UPWARD or CYCLE line. HermitianFormsAndLattices is on `main` and names this roadmap only as a consumer.
- Automatic checks: the worker's run passed every check. Rerun at `dbb3079`: every check 0 except outside-folder=44, which is set aside below. Changes outside the folder: 44 files, all in the 43 roadmap folders this pull request also changes.
- Lean: `Suggested.lean` is unchanged. `lake env lean` exits 0 with no output; with 0 declarations, no signature check or one-tactic probe applies.
- Overlap check: read EndoscopicTransferAndUnitaryTraceComparison, GanGrossPrasadUnitaryGroups and GrossZagierAndArithmeticHeightsPartII on `main`. The open list by vocabulary names only revisions touching EndoscopicTransferAndUnitaryTraceComparison, and the list by results is empty. The objects the change consumes (local Hermitian classification, unramified Jordan splittings, unimodular lattices) are owned by HermitianFormsAndLattices §§2.1, 4.1, 4.2. GeometryOfNumbersAndQuadraticArithmetic §2.9 states only the odd-residue classification, and none of the three roadmaps states these objects. No other open pull request changes this roadmap, no cited id is dropped, and there is no second copy.

Source independence: changed passages only: 6 passages compared with 4 sources, none shared. The comparisons were the HermitianFormsAndLattices contracts against Xiao18 §2.2 p. 5, Leslie19 Lemma 4.6 p. 16 and Leslie25 (3.7) p. 26; the §3.8 route against Leslie25 Prop. 5.2 and BP21 Lemma 1; the §4.7 route against Leslie25 Lemma 3.8; and E19 against Leslie19 §3 p. 9. Largest share: Leslie25, 63 of 93 source mentions. No layer was added, removed or reordered, so the comparison of contents with Leslie25 stands as independent.

Research link: Layer 4 proves Leslie's endoscopic fundamental lemma for unitary Friedberg–Jacquet periods (Leslie25, Theorem 2.12, Annals 2025), using Leslie's relative endoscopy (Leslie19) and Beuzart-Plessis's Weil-representation proof of the Jacquet–Rallis fundamental lemma (BP21). This rests on the README's summary and Leslie25 Part 1, p. 13.

## Not verifiable

- none

Automatic checks set aside as false positives: the check for changes outside the folder lists 44 files. All of them belong to the other 43 roadmap folders this pull request changes, which are its own.

## Source issues

- none

## For the human reviewers

- none
