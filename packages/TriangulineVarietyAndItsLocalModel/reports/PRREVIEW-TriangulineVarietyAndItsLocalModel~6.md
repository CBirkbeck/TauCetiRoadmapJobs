# Review of TriangulineVarietyAndItsLocalModel (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `88b1f7a`. The one changed line adds a sentence to the contract for the rigid normal and Cohen–Macaulay loci. That sentence was checked against RigidAnalyticGeometry §8.5, which this pull request adds, and is accurate: §8.5 gives the open normal locus and the comparison of the algebraic and analytic local rings, and only openness of the Cohen–Macaulay locus is still requested. The sections that use the contract (§§7.5, 8.4) were read against BHS19 and BHSsmooth17, and the automatic checks, the dependency check and the elaboration were run again. There is no finding. There are four small corrections, none blocking: §§7.5 and 8.4 do not yet cite the new §8.5; one remark collects the twelve inherited contracts; the changed line keeps a line-number locator; and one remark is about untouched text. There is no format note and nothing for a human to decide.

## C01 — §§7.5 and 8.4 still attribute the open normal locus to the contract that the changed sentence now limits to the Cohen–Macaulay locus

A reader of §8.4 who follows "openness of the normal locus (gap:rigid-normal-cm-openness)" (route, line 961) reaches a contract that now says it covers only "Zariski-openness of the Cohen–Macaulay locus" (line 2221). The section that actually provides the normal locus, RigidAnalyticGeometry §8.5, is not cited by §7.5, by §8.4 or by the layer Dependencies, although the supplier's new consumer entry says that "TriangulineVarietyAndItsLocalModel §§7.5 and 8.4 use" it. The same omission affects the *Needs:* lines of §7.5 (line 869) and §8.4 (line 963), the Dependencies of Layers 7 and 8 (lines 883, 1061), the sentence "Use §§1.2, 7.3, 8.1–8.3 …" of the RigidAnalyticGeometry contract (line 2217) and the scope bullet (line 2161).

The fix is to add "RigidAnalyticGeometry §8.5" to those five lists and to the "Use" sentence, and in line 961 to cite §8.5 for the normal locus instead of the gap token. The token stays where the Cohen–Macaulay neighbourhood of §7.5 is used. If you want the contract to read as a single request, its first sentence could also be cut down to the Cohen–Macaulay locus. At present it still asks for both loci, and the appended sentence then withdraws the normal one.

## C02 — Twelve supplier contracts inherited from `main` are still open

The README on `main` declares twelve contracts, and all of them are still declared: gap:artinian-almost-de-rham, gap:artinian-b-pairs, gap:partial-de-rham-cohomology, gap:dominant-trianguline-semistability and gap:selective-modification (PadicHodgeTheory); gap:general-character-spaces (PhiGammaModulesAndIwasawaCohomology); gap:completed-normalization-injectivity, gap:rigid-normal-cm-openness and gap:rigid-flat-openness (RigidAnalyticGeometry); gap:all-constituent-triangularity and gap:constituent-conventions (LocallyAnalyticRepresentationsOfLocalGroups); gap:unrestricted-trianguline-variety (CompletedCohomologyAndLocalGlobalCompatibility). Each is repaired in the same way: state it in the named supplier as a new section at the end of the layer the plan names, and cite it, or state it here if it is special to this roadmap.

For the contract the change narrows, the remainder is small. By §8.5(c), it reduces to openness of the Cohen–Macaulay locus of `Spec A` for an affinoid algebra `A`, which is excellent by RigidAnalyticGeometry §1.2. One unit at the end of RigidAnalyticGeometry Layer 8, after §8.5, would close it.

## C03 — The changed contract line keeps the locator "BHS19 line 2948"

The locator names a line of a text extraction, which no reader of the published paper can find. The changed line already gives "BHS19 proof of Proposition 4.1.4, p. 373", the place the fact is used (the proof cites openness of the normal locus of an excellent ring there). Delete "; BHS19 line 2948" from line 2221.

## C04 — Untouched text: in `README.md`, about 125 other locators give line numbers of text extractions, and the Mathlib contract gives line numbers of library files

Examples are "BHS19 line 2879" in §7.5 (line 865), "BHS19 line 2946" in §8.4 (line 959) and "NT21 line 1473" in the RigidAnalyticGeometry contract (line 2219). The Mathlib contract also writes "Mathlib/LinearAlgebra/Prod.lean, line 95" after `LinearMap.prod` (line 2171), and that number drifts with the next commit. The theorem and page numbers next to each one already locate the statement. A separate pull request would remove the line numbers and keep each declaration's name and file. This repeats the untouched-text remark of the previous review.

## Verified sound

Earlier findings, at this head:

- C01 of the previous review (line-number locators in untouched text): not repaired. It is C04 above, and the changed line carries one more (C03).

README at the merge base against this head: 13 layers in both, no heading removed, added or retitled, and no item removed. One line changed (line 2221, a sentence appended). `Suggested.lean` is unchanged and declares nothing.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed sentence, line 2221: §8.5 gives the open normal locus and the normal/CM comparison; CM-locus openness remains | `A=K⟨X,Y⟩/(XY)`; `A=K⟨X,Y,Z⟩/(XZ,YZ)`; `A=K⟨X,Y⟩/(Y²)`; `A=K`; `A=0` | XY: 𝔑=0, `A^ν/A≅K` at 0, Nor=Max∖{0}; CM everywhere. Plane∪line: Nor=CM locus=Max∖{0} (dim 2, depth 1). Y²: Nor=∅, CM all. K: both the point. 0: both empty | agrees with §8.5(a)–(c); CM-locus openness is the content left | C01 (citations), C02 |
| Hypotheses of the contract against §8.5 | E finite over ℚₚ; X a rigid space, possibly nonreduced | §8.5: any complete nontrivially valued K, X as in its §6.2, nonreduced allowed; §7.3 analytic subsets are local on a covering | §8.5 covers the contract's setting | none |
| §8.4 accumulation (seeded; cites the contract) | n=1,d=1; p=2,m=3,(a,b)=(0,0); p=3,m=2,(a,b)=(1,0) | n=1: gap clause vacuous, dim X_tri=2, dim W=1. Weights (8,−8): gap 16, 2-adic distance 2⁻³. Weights (19,−18): gap 37=1+2·2·9, distance 3⁻². BHS19 p. 373 proof uses normal-locus openness only | agrees; normal part now RigidAnalyticGeometry §8.5(c) | C01 |
| §7.5 normal and CM near x (cites the contract) | n=1; n=2,d=1 | dim n²+dn(n+1)/2: 1+d; 4+3=7. BHS19 Cor. 3.7.10 (p. 371) gives normal and CM "at x"; spreading this to a neighbourhood needs normal-locus openness (§8.5) and CM-locus openness (contract) | agrees | C01 |
| Contract sentence 1 vs appended sentence | normal locus; CM locus | sentence 1 still requests both; sentence 2 says only CM is requested | wording redundant, no false claim | C01 (option) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Contract gap:rigid-normal-cm-openness (line 2221, changed) | RigidAnalyticGeometry §8.5 | yes, added by this pull request at the end of Layer 8 | yes: (c) the normal locus is Zariski open, (b) normal and CM agree between `A_𝔪` and `𝒪_{Sp A,x}` | CM-locus openness is not stated there, as the sentence says |
| Contract gap:rigid-normal-cm-openness (line 2221, old text) | RigidAnalyticGeometry §§1.2, 8.1 | yes, on main | §1.2 affinoid excellence; §8.1 normality comparison under analytification; neither states openness of a locus | why the contract remains |

- Source locators checked against the text: 5. BHS19 Corollary 3.7.10, p. 371 (BHS19 line 2879); Definition 4.1.3 and Proposition 4.1.4 with proof, p. 373 (BHS19 lines 2939–2956; the README's "pp. 373–374" also covers the next page); BHSsmooth17 Lemma 2.10 with proof, p. 15 (lines 617–656); Definition 2.11 and Proposition 2.12, pp. 16–17 (lines 659–729). The other fourteen seeded targets lie in untouched text that the change does not affect.
- Library declarations opened at the pin: `TauCeti.IsAffinoidAlgebra.isN1` (TauCeti/RingTheory/Affinoid/Japanese.lean) and `Module.isCohenMacaulay_self_iff_of_flat_of_map_maximalIdeal_eq` (TauCeti/RingTheory/CohenMacaulay/Flat.lean), both as §8.5 uses them. No Tau Ceti declaration states openness of a Cohen–Macaulay locus.
- Cross-roadmap citations resolved: RigidAnalyticGeometry §§1.2, 4.2, 7.3, 8.1 and §8.5 at this head, and its new consumer entry naming §§7.5 and 8.4 of this roadmap.
- Automatic checks rerun at this head: every check 0 except the outside-folder check (set aside below). The twelve inherited contracts are noted (C02). Elaboration with `lake env lean` exits 0 with no output.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's text: the row for this roadmap under "Declarations that stay declared with a sentence added" agrees with line 2221, and "RigidAnalyticGeometry | §8.5 | TriangulineVarietyAndItsLocalModel (in part)" agrees with the supplier. The two tree-wide pull requests listed as conflicting change other folders, not this one.
- Overlap check: read PadicHodgeParametersInLocallyAnalyticRepresentations, PhiGammaModulesAndIwasawaCohomology and PadicHodgeTheory (the third list is empty); nothing is shared. Openness of the normal and CM loci of rigid spaces belongs to RigidAnalyticGeometry (§8.5, with the CM part still a contract). AdicSpacesPartV RZ.1/rigid-normalization mentions the normal locus but does not state that it is open.
- Downstream use (affected §7.5): 3 clauses. Normal and CM at x → §7.4, §6.6, BHS19 Cor. 3.7.10. Normal near x → RigidAnalyticGeometry §8.5(c). CM near x → §8.5(b) and gap:rigid-normal-cm-openness.

Source independence: 1 changed passage (the appended sentence) and the two affected routes (§§7.5, 8.4) compared with 2 sources (BHS19 Corollary 3.7.10 and Proposition 4.1.4; BHSsmooth17 Lemma 2.10 and Proposition 2.12); no wording is shared beyond technical terms (changed passages only). The largest share is BHS19, about 120 of some 240 source mentions. Contents were not compared, since no layer was added, removed or reordered.

Research link: Layers 7–8 state the local model of the trianguline variety of Breuil–Hellmann–Schraen (BHS19, 2019). It is built on the variety of BHS17 (2017) and used for classicality and companion points (BHSsmooth17, 2017); Layers 10–13 serve Ding (2025). This rests on the README overview and on BHS19 §§3.7 and 4.1, which I read.

## Not verifiable

- The description refers to "the sentences listed under Notes for review", and the quoted description is cut off before any such section. Those sentences concern the suppliers' folders, and nothing in this folder depends on them.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review flagged 24 other roadmap folders. It was run by hand without the pull request's list of its own folders. Each flagged folder belongs to this pull request and has a review of its own.

## Source issues

- **Misprint** in BHSsmooth17 at Lemma 2.10, proof, p. 15: the induction step bounds the valuation by the sum over τ of `k_(i,τ)−k_(j,τ)` for j from i to n, with the indices swapped; it should run over j from i+1 to n, with indices `k_(τ,i)−k_(τ,j)`; affects nothing.
- **Gap** in BHSsmooth17 at Lemma 2.10, proof, p. 15: each induction step compares the sum over embeddings with a single gap, which needs every summand nonnegative, but dominance of k is not yet known there; it should first prove `val((δ₁⋯δ_i)(ϖ_K))≥0` at points of X_tri, from which dominance follows by (2.12); affects the proof.

## For the human reviewers

- none
