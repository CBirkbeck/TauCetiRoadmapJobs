# Review of TriangulineVarietyAndItsLocalModel (pull request #4867 at 3e2190b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `a0d9a08`. The changed lines (six needs lines, two Dependencies paragraphs, the scope bullet and the supplier paragraph with its contract) were checked against CompletedCohomologyAndLocalGlobalCompatibility §§5.2a and 5.11 at this head and against BHS17; the automatic checks, the dependency check and the elaboration were run again. The previous finding is repaired: §5.11 is now cited for odd p only, and the case p = 2 is again a declared contract on the supplier. No finding remains; there is one small correction, about untouched text, no format note, and nothing for a human to decide.

## C01 — Untouched text: in `README.md`, about a hundred locators of Layers 0–13 and the Mathlib contract give line numbers of text extractions and of a library file

Locators such as "BHS19 line 2660" in §7.2 (line 815), "BHS19 line 2897" in §8.1 (line 893) and "NT21 line 261" in the Conventions name a place in a text extraction that no reader holds, and the Mathlib contract gives a line number of a library file after `LinearMap.prod`, which drifts with the next commit. The theorem and page numbers beside them already locate each statement. A separate pull request would delete the line numbers and keep each declaration's name and file; the change under review leaves these lines alone, and removed the one such locator in the paragraph it rewrote.

## Verified sound

Earlier findings, at this head:

- R01 of the previous review (§5.11 is for odd p only, so p = 2 was left without a supplier): repaired. Line 2235 now reads "Section 5.11 supplies, for odd p, the unrestricted local statement used here"; line 2237 restores "What CompletedCohomologyAndLocalGlobalCompatibility must provide (gap:unrestricted-trianguline-variety): the statement of §5.11 for p = 2"; line 2155 reads "§5.11 for odd p, and for p = 2 the contract gap:unrestricted-trianguline-variety below"; the six needs lines (803, 853, 913, 941, 963, 999) and the two Dependencies paragraphs (883, 1061) read "§§5.2a, 5.11 (gap:unrestricted-trianguline-variety for p = 2)".
- C01 of the previous review ("BHS17 line 298" in the supplier paragraph): repaired; the locator is now "BHS17 Definition 2.4 and Théorème 2.6, pp. 8–9, under the standing hypothesis p>2 of its Notations, p. 5".
- C02 of the previous review (line-number locators in untouched text): not repaired, and not asked of this pull request; it is C01 above.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Supplier paragraph, line 2235 (changed): §5.11 supplies, for odd p, X_tri for every finite K/ℚₚ | K=ℚ₃, n=2; K=ℚ₂, n=2 | §5.11: "Let p be odd"; BHS17 Notations p. 5: p>2. ℚ₃: README supplied, supplier yes. ℚ₂: README says contract, supplier does not state it | agree | none |
| Line 2235 dimensions: dim X_tri = n²+dn(n+1)/2; ω′ relative dimension n²+dn(n−1)/2−n | (n,d)=(1,1),(2,1),(2,2),(3,1) | dim X_tri 2, 7, 10, 15; dim Tⁿ = n(d+1) = 2, 4, 6, 6; differences 0, 3, 4, 9; formula 0, 3, 4, 9. BHS17 (2.1): κ relative dim n²+dn(n−1)/2, π relative dim n | agree | none |
| Contract, line 2237 (changed): the statement of §5.11 at p = 2 | K=ℚ₂, n=1; K=ℚ₂, n=2 | n=1: dim 1+1=2=dim T, relative dim 0; n=2: 7, 4, fibre 3. Same three clauses as §5.11 (1)–(3); plan entry has the same slug and sentence; supplier named | precise, minimal, declared | none |
| Scope bullet, line 2155 (changed) | p=2; p=3 | p=3 → §5.11; p=2 → contract. Agrees with lines 2235, 2237 and Conventions line 29 ("p any prime") | agree | none |
| Line 2233 (changed by one sentence removed): §5.2a keeps §5.1's hypotheses and states no smoothness of ω′ | §5.2a at this head | §5.2a opens "In §5.1's CEGGPS setting"; it proves smoothness and dimension on the regular locus; ω′ appears only in §5.11 (3) | agree | none |
| Needs of §§7.1, 7.4, 8.2, 8.3, 8.4, 8.6 and Dependencies of Layers 7, 8 (changed) | each line against §5.11 and the contract | all eight carry "§§5.2a, 5.11 (gap:… for p = 2)"; no line of the README cites §5.2a alone for the unrestricted form; §§7.2, 8.1 (seeded, untouched) reach X_tri through §7.1 and §7.4 | agree | none |
| §7.4 local-model theorem (headline; needs changed) | (n,d)=(2,1),(2,2),(1,2) | X_tri side dim X_tri+dn²: 7+4, 10+8, 3+2; model side dn²+(n²+dn(n+1)/2): 4+7, 8+10, 2+3; both 11, 18, 5 | agree | none |

- Source locators checked against the text: 3, all in BHS17 (author copy): Notations, p. 5, fixes p > 2 (BHS17 line 170); Définition 2.4, p. 8 (line 298); Théorème 2.6 (i)–(iii), pp. 8–9, with diagram (2.1), p. 9 (lines 329–345). The fifteen seeded targets lie in untouched text; none falls in a changed passage, and §§7.2 and 8.1 were read for their dependence on the changed lines only.
- Cross-roadmap citations resolved at this head: CompletedCohomologyAndLocalGlobalCompatibility §5.2a and §5.11 (both present, with the hypotheses the README attributes to them). The slug gap:unrestricted-trianguline-variety appears in this README only.
- README at the merge base against this head: 13 layers in both, no heading removed, added or retitled; no layer or item removed. `Suggested.lean` is unchanged.
- Library declarations opened: none (the change cites none; the namespace of `Suggested.lean` declares nothing, so the one-tactic probe and the `#check` comparison have nothing to test).
- Automatic checks rerun at this head: every check 0 except the outside-folder check (set aside below). Elaboration with `lake env lean` exits 0 with no output.
- Dependency check: `depcheck: 36 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's text: its paragraph on this roadmap ("it cites §5.11 for odd `p` and its contract asks for the same statement at `p = 2`") agrees with the head; "8 contracts stay declared" counts eight bullets' slugs; "README files only (31)" agrees with the 31 files changed. Two open tree-wide pull requests conflict with this one in other folders, as the description says; none in this folder.
- Overlap check: read PadicHodgeParametersInLocallyAnalyticRepresentations, PhiGammaModulesAndIwasawaCohomology, PadicHodgeTheory (the third list is empty); nothing shared. None of the three states X_tri(r̄); its owner is CompletedCohomologyAndLocalGlobalCompatibility, cited here.
- Downstream use: §7.4 local-model theorem, 4 clauses: X_tri(r̄) reduced and equidimensional → CompletedCohomologyAndLocalGlobalCompatibility §5.11 (p odd), gap:unrestricted-trianguline-variety (p = 2); localized flag → §7.1; closed immersion into X_(r,F) → §7.2; component X_w and Cartan maps → §§6.4, 6.7, 6.8 and SpringerResolutionAndCharacteristicCycles.

Source independence: 3 changed passages (lines 2155, 2235, 2237) compared with 1 source (BHS17 Définition 2.4 and Théorème 2.6), none shared (changed passages only); largest share BHS19, about 55 of 118 locators; contents not compared, since no layer was added, removed or reordered.

Research link: Layers 7–8 state Breuil–Hellmann–Schraen's local model of the trianguline variety (BHS19, 2019), built on the variety of BHS17 (2017), which they use for classicality and companion points; Layers 10–13 serve Ding (2025). This rests on the README overview and on BHS17 §2.2, which I read.

## Not verifiable

- Whether the proof of BHS17 Théorème 2.6 needs p > 2: the Notations fix p > 2 for the whole paper and §2.2 does not say where it is used. The README now treats p = 2 as a contract, so nothing rests on this.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review, run by hand without the pull request's list of its own folders, flagged the 30 other roadmap folders this pull request changes; each is the pull request's own and has a review of its own, and nothing else outside the folder is changed.

## Source issues

- none

## For the human reviewers

- none
