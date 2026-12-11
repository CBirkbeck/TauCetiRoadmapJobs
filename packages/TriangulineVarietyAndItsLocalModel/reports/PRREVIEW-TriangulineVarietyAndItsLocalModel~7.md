# Review of TriangulineVarietyAndItsLocalModel (pull request #5304 at 2c3a763)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `88b1f7a`. The one changed line appends a sentence to the contract for the rigid normal and Cohen–Macaulay loci; it was read against RigidAnalyticGeometry §8.5, which this pull request adds, and it is accurate: §8.5 states the open normal locus and the comparison of the algebraic and analytic local rings, and openness of the Cohen–Macaulay locus is what remains requested. The two sections that use the contract (§§7.5, 8.4) were read against BHS19 and BHSsmooth17, and the automatic checks, the dependency check and the elaboration were run again. There is no finding. There are four small corrections, none blocking (§§7.5 and 8.4 do not cite the new §8.5; the twelve inherited contracts; a line-number locator in the changed line; one remark on untouched text), no format note, and nothing for a human to decide.

## C01 — §§7.5 and 8.4 still send the reader to the contract for the open normal locus, which the changed sentence now says is RigidAnalyticGeometry §8.5

The route of §8.4 uses "openness of the normal locus (gap:rigid-normal-cm-openness)" (line 961). A reader who follows the token reaches a contract whose new last sentence says it is only for "Zariski-openness of the Cohen–Macaulay locus" (line 2221). The section that states the normal locus, RigidAnalyticGeometry §8.5, is named nowhere outside that sentence, although the supplier's new consumer entry says that §§7.5 and 8.4 of this roadmap use it. It is missing from the *Needs:* lines of §7.5 (line 869) and §8.4 (line 963), from the Dependencies of Layers 7 and 8 (lines 883, 1061), from the sentence "Use §§1.2, 7.3, 8.1–8.3 …" of the RigidAnalyticGeometry contract (line 2217) and from the scope bullet (line 2161).

Add "RigidAnalyticGeometry §8.5" to those lists, and in line 961 cite §8.5 for the normal locus in place of the token; the token stays where §7.5 shrinks to a Cohen–Macaulay neighbourhood. The first sentence of the contract would also read better cut down to the Cohen–Macaulay locus: at present it asks for both loci and the appended sentence then withdraws one.

## C02 — Twelve supplier contracts inherited from `main` are still declared

They are gap:artinian-almost-de-rham, gap:artinian-b-pairs, gap:partial-de-rham-cohomology, gap:dominant-trianguline-semistability and gap:selective-modification (PadicHodgeTheory); gap:general-character-spaces (PhiGammaModulesAndIwasawaCohomology); gap:completed-normalization-injectivity, gap:rigid-normal-cm-openness and gap:rigid-flat-openness (RigidAnalyticGeometry); gap:all-constituent-triangularity and gap:constituent-conventions (LocallyAnalyticRepresentationsOfLocalGroups); gap:unrestricted-trianguline-variety (CompletedCohomologyAndLocalGlobalCompatibility). The repair is the same for each: state it in the named supplier as a new section at the end of its layer and cite it, or state it here if it is special to this roadmap.

For the contract this change narrows, little is left: by §8.5(b)–(c) it is the openness in `Spec A` of the Cohen–Macaulay locus of an affinoid algebra `A`, excellent by RigidAnalyticGeometry §1.2. One unit after §8.5 would close it.

## C03 — The changed contract line keeps the locator "BHS19 line 2948"

That is a line of a text extraction, which a reader holding the paper cannot find. The same parenthesis already gives "BHS19 proof of Proposition 4.1.4, p. 373", where the proof invokes the open normal locus of an excellent ring. Delete "; BHS19 line 2948" from line 2221.

## C04 — Untouched text: in `README.md`, some 120 further locators are line numbers of text extractions, and the Mathlib contract gives line numbers of library files

Examples: "BHS19 line 2879" in §7.5 (line 865), "BHS19 line 2946" and "BHSsmooth17 line 617" in §8.4 (line 959), "NT21 line 1473" in the RigidAnalyticGeometry contract (line 2219); and "Mathlib/LinearAlgebra/Prod.lean, line 95" in the Mathlib contract (line 2171), a number that moves with the next commit. The theorem and page numbers beside them already locate each statement. A separate pull request would drop the line numbers and keep each declaration's name and file.

## Verified sound

Earlier remarks, at this head (the previous review had no finding; the folder's text is the one it read):

- Its C01 (§§7.5, 8.4 do not cite §8.5; "openness of the normal locus (gap:rigid-normal-cm-openness)", line 961): not repaired; C01 above.
- Its C02 (twelve inherited contracts): not repaired; C02 above.
- Its C03 ("BHS19 line 2948" in line 2221): not repaired; C03 above.
- Its C04 (line-number locators in untouched text): not repaired, untouched text; C04 above.

README at the merge base against this head: 13 layers in both, no heading removed, added or retitled, no item removed; one line changed (line 2221, a sentence appended at its end). `Suggested.lean` is unchanged and declares nothing.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Appended sentence, line 2221: §8.5 gives the open normal locus and the normal/CM comparison; CM-locus openness remains | `K⟨X,Y⟩/(XY)`; `K⟨X,Y,Z⟩/(XZ,YZ)`; `K⟨X,Y⟩/(Y²)`; `A=K`; `A=0` | Axes: 𝔑=0, `A^ν/A≅K` at 0, Nor=Max∖{0}, CM everywhere. Plane∪line: at 0 dim 2, depth 1; Nor=CM=Max∖{0}. Y²: Nor=∅, CM everywhere. K: both the point. 0: both empty | agrees with §8.5(a)–(c); the CM locus can be proper, so its openness is real content left | C01, C02 |
| First sentence of the contract, clause "traces on Max A of the open loci of A" | normal; CM | Normal: §8.5(c) gives `Nor(A)∩Max A`. CM: §8.5(c) gives `{x : A_𝔪ₓ CM}` pointwise, with no openness | only CM openness is unprovided, as the sentence says | none |
| Hypotheses of the contract against §8.5 | E finite over ℚₚ; X nonreduced | §8.5: any complete nontrivially valued K; `A`, `X` may be nonreduced; analytic subsets of §7.3 | §8.5 covers the contract's setting | none |
| §8.4 accumulation (seeded; cites the contract) | n=1; K=ℚₚ, n=2, `val δ₁(p)=1` | n=1: no adjacent gap, dim X_tri=1+d. n=2: BHSsmooth17 (2.12) needs k₁−k₂>1: (2,0) passes, (1,0) fails. BHS19 proof p. 373 uses normal-locus openness only | agrees; that input is now RigidAnalyticGeometry §8.5(c) | C01 |
| §7.5 normal and CM near x (cites the contract) | n=1,d=2; n=2,d=1 | dim `n²+dn(n+1)/2`: 5; 7. BHS19 Cor. 3.7.10 states normal and CM at x; "near x" needs §8.5(c) (normal) and CM openness (contract) | agrees | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Contract gap:rigid-normal-cm-openness (line 2221, appended sentence) | RigidAnalyticGeometry §8.5 | yes, added by this pull request at the end of Layer 8 | yes: (c) the normal locus is Zariski open; (b) normal and CM agree between `A_𝔪` and `𝒪_{Sp A,x}` | CM-locus openness is not stated there, as the sentence says |
| Contract gap:rigid-normal-cm-openness (line 2221, old text) | RigidAnalyticGeometry §§1.2, 8.1 | yes, on main | §1.2 affinoid excellence, §8.1 normality under analytification; neither states openness of a locus | why the contract remains |

- Source locators checked against the text: 4. BHS19 Corollary 3.7.10, p. 371 (BHS19 line 2879); Definition 4.1.3 and Proposition 4.1.4 with its proof, p. 373 (BHS19 lines 2939–2956); BHSsmooth17 Lemma 2.10 (BHSsmooth17 line 617). The other fourteen seeded targets lie in untouched text the change does not affect.
- Library declarations opened at the pin: 2. `TauCeti.IsAffinoidAlgebra.isN1` (TauCeti/RingTheory/Affinoid/Japanese.lean) and `Module.isCohenMacaulay_self_iff_of_flat_of_map_maximalIdeal_eq` (TauCeti/RingTheory/CohenMacaulay/Flat.lean), as §8.5 uses them. No Tau Ceti declaration found stating openness of a Cohen–Macaulay locus.
- Cross-roadmap citations resolved: RigidAnalyticGeometry §§1.2, 4.2, 6.2, 7.3, 8.1 and the new §8.5 at this head, and its consumer entry naming §§7.5 and 8.4 of this roadmap.
- Automatic checks rerun at this head: all 0 except the one set aside below; the twelve inherited contracts are C02. `lake env lean` on `Suggested.lean` exits 0 with no output.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's text: the row for this roadmap under "Declarations that stay declared with a sentence added" agrees with line 2221, and "RigidAnalyticGeometry | §8.5 | TriangulineVarietyAndItsLocalModel (in part)" agrees with the supplier. The two tree-wide open pull requests reported as conflicting conflict in other folders, not in this one.
- Overlap check: read PadicHodgeParametersInLocallyAnalyticRepresentations, PhiGammaModulesAndIwasawaCohomology, PadicHodgeTheory (the third list is empty); nothing shared. The open normal locus of a rigid space is owned by RigidAnalyticGeometry §8.5; AdicSpacesPartV RZ.1 uses the non-normal locus inside a route and states no openness target.
- Downstream use (affected §7.5), 3 clauses: normal and CM at x → §7.4, §6.6, BHS19 Cor. 3.7.10; normal near x → RigidAnalyticGeometry §8.5(c); CM near x → §8.5(b) and gap:rigid-normal-cm-openness.

Source independence: 1 changed passage (the appended sentence) and the 2 affected routes (§§7.5, 8.4) compared with 2 sources (BHS19 Corollary 3.7.10 and Proposition 4.1.4; BHSsmooth17 Lemma 2.10), none shared beyond technical terms (changed passages only); largest share BHS19, about half of the README's source locators; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 7–8 state the local model of the trianguline variety of Breuil–Hellmann–Schraen (BHS19, 2019), built on their variety of 2017 (BHS17) and applied to classicality and companion points (BHSsmooth17, 2017); Layers 10–13 serve Ding (2025). Rests on the README overview and on BHS19 §§3.7, 4.1, read.

## Not verifiable

- The description refers to "the sentences listed under Notes for review"; the copy of the description available to this review is cut off before any such section. Those sentences concern the suppliers' folders; nothing in this folder depends on them.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review, rerun by hand without the list of the folders that are this pull request's own, flagged other roadmap folders of the pull request; each is the pull request's own and has a review of its own, and RigidAnalyticGeometry, the one this folder relies on, is not among those flagged.

## Source issues

- none

## For the human reviewers

- none
