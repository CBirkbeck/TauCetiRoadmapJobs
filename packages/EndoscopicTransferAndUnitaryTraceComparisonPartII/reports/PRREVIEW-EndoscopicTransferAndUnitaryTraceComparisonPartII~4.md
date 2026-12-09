# Review of EndoscopicTransferAndUnitaryTraceComparisonPartII (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 56 changed lines since `7d85c93`. The folder is unchanged since the head the previous review read, and that review raised no finding. The change replaces two declared gaps (the local classification of Hermitian spaces, and the unramified Hermitian lattice orbits) by citations of HermitianFormsAndLattices §§2.1, 4.1 and 4.2, which are on `main` and state what the replaced contracts asked for, in every residue characteristic and, for §2.1, for dyadic and ramified extensions. No finding. The rewritten supplier contracts with their Checks, the changed *Needs:* lines and routes of §§0.5, 1.1, 2.1, 3.1, 3.8, 4.7 and 4.10, the changed sentence of E19, the source locators in those passages, the dependency check and the elaboration were checked again at this head. Three small corrections and one format note, none blocking; one bookkeeping point is left for the human reviewers.

## C01 — The unit-vector transitivity gap still addressed to GeometryOfNumbersAndQuadraticArithmetic follows in three lines from HermitianFormsAndLattices §4.2(a), which the change now cites

While the gap stays declared, GeometryOfNumbersAndQuadraticArithmetic is asked for a lemma that this roadmap and a roadmap on `main` give together. Take w∈Λ_n with h(w,w)=1. The map v↦v−w·h(w,v) sends Λ_n into Λ_n∩w^⊥, so Λ_n=O_E w ⊥ M, the splitting the route of §3.8 (line 568) already performs. M is integral with unit Gram determinant, hence unimodular, and §4.2(a), at an unramified place in every residue characteristic, gives it an orthonormal basis m_2,…,m_n. The isometry e_1↦w, e_i↦m_i maps Λ_n onto itself, so it lies in U(Λ_n). For n=2 it is g=[[a,b̄],[b,−ā]] with N(a)+N(b)=1, g*g=I₂, also at q=2; for n=1, M=0 and the statement is the contract's first Check.

The contract (line 888) is the text of `main`, moved but not reworded, so this does not block. The smallest change is the one made for the other two gaps: in the *Needs:* line and route of §3.8 (lines 566, 568) and the Layer 3 Dependencies (line 582), replace gap:unramified-unit-vector-transitivity by "HermitianFormsAndLattices §4.2(a)" with the splitting sentence above, and keep the three Checks under the HermitianFormsAndLattices contract. A short target of this roadmap stating the lemma would do as well.

## C02 — The description's list of new dependencies between roadmaps leaves out this roadmap's new supplier

On `main` this README does not mention HermitianFormsAndLattices; at this head it cites it on 18 lines and has a new contract heading for it. The description's paragraph beginning "New dependencies between roadmaps introduced by the additions" names, on the consumer side, only AnticyclotomicLocalUnits and ArithmeticDynamics. Add a clause such as: "EndoscopicTransferAndUnitaryTraceComparisonPartII on HermitianFormsAndLattices §§2.1, 4.1, 4.2 (two gaps it had addressed to GeometryOfNumbersAndQuadraticArithmetic); HermitianFormsAndLattices names it only as a consumer."

## C03 — Untouched text: README §3.1, the locator "Xiao18 … Lemma 4.6, pp. 19–20" should read p. 20

In the statement of §3.1 (line 446), whose *Needs:* line the change edits, Lemma 4.6 of Xiao18 is cited at pp. 19–20. The lemma, its lead-in (§4.5 of the source) and its whole proof stand on the page printed 20 (Xiao18 lines 923–946); p. 19 ends with Lemma 4.5. The sentence is the text of `main`; a separate change would write "p. 20".

## N01 — Scope and ownership does not name the new owner

The second paragraph of Scope and ownership (line 852) names the owner of every other consumed object but not HermitianFormsAndLattices. One clause would do, for example "the local classification of Hermitian spaces and the unramified Jordan splittings and unimodular lattices belong to HermitianFormsAndLattices §§2.1, 4.1, 4.2".

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other / control | Result |
|---|---|---|---|---|
| Contract: HermitianFormsAndLattices §2.1(a), (b) | ℚ₂(i)/ℚ₂ (dyadic, ramified); rank 0; rank 1 | 3 and −1≡7 mod 8 are not sums of two 2-adic squares: ⟨1⟩≇⟨3⟩ | rank 0: one class; §2.1(b) requires n≥1; supplier: any characteristic, separable field E | Contract equals §2.1 at this roadmap's standing characteristic zero |
| Same contract, Check on ℂ/ℝ | diag(1,1), diag(−1,−1) | both determinants 1 in ℝ^×/ℝ_(>0) | signatures (2,0), (0,2) | Check true; archimedean case rightly excluded |
| Contract: §4.1(a), (b) with §4.2(a), giving K_n,E∗π^λ | n=1; n=2 Gram [[0,1],[1,0]] at q=2; λ=(−1) | n=1: orbits π^jO_F^×, since N(O_E^×)=O_F^× | n=2: x=e₁−ζ₃e₂ has h(x,x)=Tr(−ζ₃)=1, so λ=(0,0); supplier lattices need not be integral | Existence by §4.1(a)+§4.2(a) rescaled; uniqueness by §4.1(b) |
| Same contract, Checks | Gram π rank one; q=2 | L^∨/L=π⁻¹O_E/O_E, length 1 | N(𝔽₄^×)={1}=𝔽₂^×; Tr(ω)=ω+ω²=1 | True |
| §0.5 Needs and E19 (sampled): §2.1 gives the determinant description of unitary H¹ | E field; E=F×F | H¹(F,U(V))↔forms of rank n↔F^×/N(E^×), two classes for n≥1 | split: H¹(F,GL_n)=1, outside §2.1 as E19 says | Consistent; Leslie25 Lemma 2.3 p. 15, Leslie19 3.6 p. 12, 3.9 p. 13 |
| §1.1 Needs (sampled) | a=b=1 | α,β each range over 2 classes by §2.1(b): 4 pairs | split E: one class, no proper datum, as stated | Consistent; Leslie25 §2.3 p. 20 |
| §2.1 Needs and route (sampled) | n=0; n=1 | X_0 a point, one orbit e_0 | n=1: e_j on π^jO_F^×, j∈ℤ | Leslie25 (3.7) p. 26; the source too takes the orbit list from a cited classification |
| §3.1 Needs (sampled) | F[x]=F (n=1) | F^×/N(E^×) has 2 elements | S: one orbit on each of the two rank-one forms | Bijection plausible in both directions; Leslie25 Prop. 4.5 p. 35, Lemma 4.6 p. 36; Xiao18 Prop. 3.8 pp. 11–12, Lemma 4.6 p. 20 (C03) |
| §3.8 route: complement is of reference type by §4.2 | n=2, w=(a,b), N(a)+N(b)=1, q=2 | complement spanned by (b̄,−ā) | its norm N(b)+N(a)=1: Gram I₁ | True, no division by 2; Leslie25 Prop. 5.2 pp. 42–43; BP21 Lemma 1 p. 4, Prop. 1 p. 7 |
| §4.7 route: self-dual transitivity by §4.2 | n=1; n=2, T=πI₂ | n=1: one self-dual lattice | n=2: isotropic lines in a Hermitian plane over 𝔽_(q²): q+1 | Matches the Check Φ_2,2=e_(2,0)+(q+1)e_(1,1); Leslie25 (3.8), Lemma 3.8, Remark 3.9 pp. 28–29 |
| §4.10 headline (Needs changed only) | a=b=1, four pairs (α,β) | (I₁,I₁): product of the two lattice indicators | other three pairs: zero | Statement unchanged; Leslie25 Thm 2.12 p. 21, Prop. 3.12 p. 30, §11.2 p. 86 |
| C01: unit-vector transitivity from §4.2(a) | n=1; n=2 at q=2 | n=1: w⁻¹∈E¹=U(Λ₁) | n=2: g=[[a,b̄],[b,−ā]], g*g=I₂, g e₁=w | Follows; the gap is a corollary |

- Previous review (no finding): nothing to repair; its C01, C02 and N01 are not taken up at this head and are repeated above. The folder's text is identical to the head it read.
- Record: 6 layers at the merge base, 6 at the head; none removed, retitled or renumbered; one heading added (the HermitianFormsAndLattices contract). All 10 Checks of the three former gap contracts are kept: 4 under the §2.1 contract, 3 under the §§4.1–4.2 contract, 3 with the unit-vector contract.
- Source locators checked against the text: 21 (Leslie25: 11; Leslie19: 5, namely §3 p. 9, Lemmas 3.6, 3.9, Prop. 4.5, Lemma 4.6; Xiao18: 3; BP21: 2). Of the seeded sample, §§0.5, 1.1, 2.1 and 3.1 fall in the change through their *Needs:* lines; the other sampled targets are untouched and unaffected.
- Cross-roadmap citations resolved: HermitianFormsAndLattices §§2.1, 4.1, 4.2, read on `main` and at this head (the pull request changes only its consumer bullet and one Scope sentence there); GeometryOfNumbersAndQuadraticArithmetic §§2.7, 2.9, 3.2 at this head (its new §§2.10, 2.11 do not state unit-vector transitivity). The one name the citation resolver could not place, `IntegralHermitianLattice.ofCarrier`, is GeometryOfNumbersAndQuadraticArithmetic §2.7.1.
- Dependencies: `depcheck: 48 roadmaps, 183 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks, rerun at this head: all pass except the count of files changed outside the folder, set aside below.
- Lean: `Suggested.lean` is unchanged from `main`; `lake env lean` exits 0 with no output. It has no declaration, so the signature comparison and the one-tactic probe have nothing to act on; its docstring names five headlines as not statable, none affected by the change.
- Overlap check: read EndoscopicTransferAndUnitaryTraceComparison, GanGrossPrasadUnitaryGroups and GrossZagierAndArithmeticHeightsPartII on `main`; the open list by vocabulary holds only revisions of EndoscopicTransferAndUnitaryTraceComparison and the list by results is empty; nothing shared. The objects the change consumes are owned by HermitianFormsAndLattices §§2.1, 4.1, 4.2; GeometryOfNumbersAndQuadraticArithmetic §2.9 states the classification only for odd residue characteristic.

Source independence: changed passages only: 6 passages compared with 4 sources, none shared (the two HermitianFormsAndLattices contracts against Xiao18 §2.2 p. 5, Leslie19 Lemma 4.6 p. 16 and Leslie25 (3.7) p. 26; the §3.8 route against Leslie25 Prop. 5.2 and BP21 Lemma 1; the §4.7 route against Leslie25 Lemma 3.8; E19 against Leslie19 §3 p. 9). Largest share: Leslie25, 63 of 93 source mentions. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 4 proves Leslie's endoscopic fundamental lemma for unitary Friedberg–Jacquet periods (Leslie25, Theorem 2.12), built on Leslie's relative endoscopy (Leslie19), Xiao's transfer for unitary Lie algebras (Xiao18) and Beuzart-Plessis's Weil-representation proof of the Jacquet–Rallis fundamental lemma (BP21). Rests on the README's summary and Leslie25 Part 1, p. 13.

## Not verifiable

- none

Automatic checks set aside as false positives: the check for changes outside the folder lists 45 files; every one lies in one of the 43 other roadmap folders that this pull request changes as its own.

## Source issues

- none

## For the human reviewers

- `packages/EndoscopicTransferAndUnitaryTraceComparisonPartII/design/plan.json` on the board still lists `gap:hermitian-field-classification` and `gap:unramified-hermitian-lattice-orbits`; this head's README no longer declares them (it cites HermitianFormsAndLattices §§2.1, 4.1, 4.2 instead).
