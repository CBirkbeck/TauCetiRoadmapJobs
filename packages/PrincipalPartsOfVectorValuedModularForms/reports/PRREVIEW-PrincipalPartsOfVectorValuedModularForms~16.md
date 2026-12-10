# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 8e694e0)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The folder is unchanged since the previous review of this head; this round read the pull request's title and description against the head and found no sentence the head contradicts and no change left unstated. Both supplier roadmaps are now on main, and every section the README cites from them exists there. The questions left to the human reviewers stand, with the merge-order one updated.

## Previous findings

- none: the previous report, of `8e694e0`, had no finding (R). Its one other remark at this head:
- N01 (previous) — repaired: the description now reads "Gannon Theorems 3.2 and 3.3 are qualified as proof sketches" and "of review 7587519267", with the spaces in place.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Description and §4.6: the Sturm key records `q_w` coefficients `0,…,B` with `B=floor(KI/12)`, "no extra width factor" | `H=Γ(2)`: `I=6`, `w=2`; `K=2`; form `θ₂⁴` | `B=floor(2·6/12)=1`. Valence total in `q_2` is `K·I/12=1`; `θ₂⁴=16q_2+…` has order exactly 1 | holds: order ≥2 forces 0, so coefficients through `B` suffice; `θ₂⁴` shows the endpoint `B` is needed; `B·w=2` not required |
| Description: "five principal headline targets and auxiliary carrier/linearity obligations" | count of `sorry` theorems in `Suggested.lean` | 8 = 5 (finite index, bijective exponent, polynomial basis, image criterion, cokernel duality) + 3 (weak carrier, holomorphic carrier, linearization) | agrees |
| Description: "Layer 4 has no Lean statements" | section comments of `Suggested.lean` | Layers 1, 2, 3 only; the module docstring says Layer 4 is specified in the README | agrees |

The diff changes no statement; all other rows stand as in the previous review, of `8e694e0`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, §§1.2, 2.x, 4.3–4.4, Scope | VectorValuedModularFunctions §§1.1, 1.2, 2.1, 2.2, 3.2, 4.1, 4.2 | yes, now on main | yes | headings 1.1 "Holomorphic specialization and scalar agreement" … 4.2 "Finite test with an explicit width"; `compare_via_scalar_sturm` is in its `Suggested.lean` |
| §§1.2, 4.3, module table, Scope | ModularCovariantDifferentialEquations §§2.2, 3.1, Layer 4 | yes, now on main | yes | 2.2 "Actual value span", 3.1 "Wronskian and multiplier", Layer 4 "regular-domain solution comparison" |
| §1.2, docstring | ModularFormsPartII §7.3 | yes, main | yes | "Vector-valued modular forms" |
| §4.3, Scope | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | unchanged from earlier rounds |

- Changed passages: none (0 lines in the folder since the previous review; nothing changed outside the folder).
- The pull request's text against the head: the title and the six paragraphs of prose read. Checked in the README: Γ(n)⊆ker ρ for §4.4; a supplied normal finite-index H≤ker ρ for §4.6; "finite image … supplies finite index", "no congruence kernel is deduced from finite image"; `B=floor(KI/12)`, "No extra factor w multiplies B"; "arbitrary jets are not asserted realizable"; Theorems 3.2/3.3 "labeled sketches" referring to a source "in preparation". The description states that the pull request adds the roadmap. No sentence is contradicted.
- Cross-roadmap citations resolved again: 4 roadmaps, 12 sections, all on main (table above); the relative link to VectorValuedModularFunctions in Scope now resolves on main.
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: eight `sorry` warnings, no error; no `set_option`.
- Source locators: none rechecked (no changed passage cites a source); they stand as verified in the earlier full review.
- Automatic checks: one about wording flagged (set aside below); a bare `import Mathlib` noted, not raised.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, ModularRepresentationCertificates (main), CertifiedModularFunctionComputation and ModularFormsPartII (open); nothing shared. Ownership stands as in the previous review; no other open pull request changes this folder, and main has no folder of this name.

Source independence: changed passages only; 0 passages compared (the folder did not change), none shared. Largest share Gannon2013, 26 of 27 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); Gannon p. 23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the source as read and on the README's references.

## Not verifiable

- Röhrl, Bolibruch, Kimura, Levelt (Gannon's [30], [7, 8], [16], [20]): not read; §§1.2a–1.2b were checked against Gannon's proof of Theorem 3.1 only.
- Bantay–Gannon, in preparation (Gannon's [6]): unpublished; the complete proofs of Theorems 3.2 and 3.3 could not be read.
- The description's statement that the hosted build passed for this head: the linked run was not opened; the file was elaborated locally at this head instead, without error.

Automatic checks set aside as false positives: the wording scanner flagged "finite integer catalogue" in §§4.4 and 4.6 as process residue; there the word means a finite list of integer candidates, a mathematical object, not the project's target catalogue.

## Source issues

- **Error** in Gannon2013 at the proof of Theorem 3.1, p. 10: the source says the monodromy at z=0 and z=1 has order 2 and 3; it should be order 3 at z=0 and 2 at z=1 for z=J/1728; affects the proof.
- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p. 10: the source defines the final matrix with the unnormalised J and the factor J−1; it should use J/1728 and J/1728−1 (or J−1728); affects the proof.
- **Misprint** in Gannon2013 at the proof of Proposition 3.4, p. 22: the source says the derivative of J has a simple pole at i; it should be a simple zero, as the displayed formula shows; affects nothing.

## For the human reviewers

- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so in its References and plans the full proofs itself.
- Scope: Layer 4 (§§4.1–4.6, about a third of the README) states no source theorem; its targets are derived in the README from the native Sturm bound and linear algebra, with Gannon cited for inputs only.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none of which was read by this review; the README lists them as external proof obligations.
- Merge order: the two suppliers, VectorValuedModularFunctions and ModularCovariantDifferentialEquations, are now on main; the description's generated depends-on block still calls them "still open".
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
