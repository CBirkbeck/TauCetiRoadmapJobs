# Review of CertifiedModularFunctionComputation (pull request #5005 at b0ef9b4)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and its two small corrections and its format note are repaired by the twelve changed lines of the dependency paragraph, which now agree with §4.2 and with the open revision of VertexOperatorAlgebrasAndTensorCategories as it reads at its head. One small correction (the description's prose and its dependency list disagree about that revision) and one format note remain, neither blocking; five points are left to the human reviewers.

## C01 — The description says the revision of VertexOperatorAlgebrasAndTensorCategories is no longer a prerequisite, and its dependency list still names it

A reader cannot tell whether this pull request waits for that revision. The prose says "The cited VOA carriers and trace sections are already on main, so #5395 is removed from the prerequisite list", and the list under "Depends on" below it still carries "#5395 VertexOperatorAlgebrasAndTensorCategories" unticked. The prose is the true one for suppliers: §1.1 and §§5.1–5.2, the only sections of that roadmap this README consumes, are labelled units of Layers 1 and 5 on main. The one thing at this head that exists only in the revision is the unit 5.1e that the changed paragraph now mentions (line 1380), and it is mentioned as a non-consumer, not as a supplier.

Either sentence can be made right: drop the mention of 5.1e from the README (see N01), after which the list has no reason to name the revision; or keep it and say in the prose that the revision is named only because the README points at its unit 5.1e.

## N01 — "the open VOA §5.1e adapter" dates the README and abbreviates the roadmap's name

Line 1380 names a unit by the state of a pull request ("open") and by an abbreviation used nowhere else for a citation; on main that roadmap has no 5.1e, so the pointer resolves only while the revision is open and unchanged. A timeless wording would be: "a convergence adapter in VertexOperatorAlgebrasAndTensorCategories may take it as an independent arithmetic premise; it does not consume this roadmap."

## Previous findings

- C01 — repaired: "The counting bound is owned here; the open VOA §5.1e adapter takes it as an independent arithmetic premise and does not consume this roadmap", and the description's second paragraph says the same. The revision's 5.1e agrees (table below).
- C02 — repaired: the edge now reads "trace + (explicit growth inputs, or the explicit dimension comparison and §4.2's independent all-index counting bound) → §4.2 radius majorants", and "a new module-theoretic growth theorem".
- N01 — repaired: "Layers 1–3".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.2 counting bound (cited by the changed edge as "owned here") | g=1, t=1/2, n=3 | `P₁=(1,1,2,3)`, `p₁(3)=7`; `7/8=0.875 ≤ 2.375 ≤ Π(1−2^(−m))^(−1)=3.4627 ≤ e²=7.389` | holds | none |
| 4.2 `C_R` against the edge's "radius majorants" | R=2, g=1, b=1; r=1/4 | `R/(R−1)²=2=t/(1−t)²` at t=1/2; `C₂=7.389`; `Σa_n r^n ≤ 7.389/(1−1/2)=14.78` | holds | none |
| Changed edge against the `*Needs:*` line of §4.2 | both alternatives | Needs: "either the explicit all-n growth premise, or the stipulated dimension comparison … with this section's … counting/product bound"; edge lists the same two | agree | none |

The diff changes no statement. The rows for untouched statements stand as in the previous review, of `377a676`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Dependency DAG and ownership (changed paragraph) | VertexOperatorAlgebrasAndTensorCategories §1.1 | yes, main | yes | ordinary modules with internal L(0)-eigenspace decomposition; finite pieces are a hypothesis of §4.2 |
| Dependency DAG and ownership (changed paragraph) | VertexOperatorAlgebrasAndTensorCategories §5.1 | yes, main | yes | graded traces retaining complex weights and `q^h` |
| Dependency DAG and ownership (changed paragraph) | VertexOperatorAlgebrasAndTensorCategories 5.1e | only at the head of its open revision | yes | not a supplier: 5.1e uses "a proved all-index colored-count bound … as the explicit arithmetic input", lists "the explicit all-index colored-count lemma" in its needs, and says the radius-majorant specialisation "remains with CertifiedModularFunctionComputation §4.2" with "no reverse dependency" |

- Previous points accounted for: 3 (2 small corrections, 1 format note), all repaired; the previous report had no finding.
- Source locators checked against the text: 0; the changed paragraph cites no source and none of the seeded sections is touched by the diff.
- Library at the pin: no declaration is named or relied on by the changed lines; `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 3 rows above (2 on main, 1 at the open revision's head). The lead that main lacks §1.1 and §5.1 of VertexOperatorAlgebrasAndTensorCategories is wrong: main states both as labelled units.
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Elaboration: `Suggested.lean` elaborates with `sorry` on its two theorems as the only warnings.
- Pull request text: the second and third paragraphs describe this change and agree with the head, except for C01; no other sentence is contradicted.
- Open work: no open pull request changes this roadmap or drops an id it cites.

Overlap check: read VertexOperatorAlgebrasAndTensorCategories (main and its open revision), PrincipalPartsOfVectorValuedModularForms, FiniteLinearConstraintCertificates, CertifiedFourierApproximation; shared objects: ordinary-module weight spaces, graded traces and the dimension comparison `a_n ≤ b·p_g(n)` — owner VertexOperatorAlgebrasAndTensorCategories (cited; the comparison is a premise here); the coloured-count estimate and the radius majorant — owner this roadmap's §4.2, taken as an arithmetic input by that revision's 5.1e, as both texts now say; candidate boxes — owner FiniteLinearConstraintCertificates (consumer).

Source independence: changed passages only; 1 passage compared (the dependency paragraph) with 2 sources, none shared (neither treats module characters or ownership); largest share BMR2022, 2 of 2 numbered locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: Layers 1–3 give proved error bounds for Hejhal's method as Berghaus–Monien–Radchenko (2022, §3.1) describe it for the modular group, where the truncation choice is called non-rigorous; Magnusson–Raum (2022, Theorem A) is the algebraic alternative for weight at least 2. Rests on the README's sources section and BMR2022 §3.1.

## Not verifiable

- The files of the external repository named in the sources section: not read; no remark depends on them.
- Whether the published versions of the two papers keep the arXiv numbering: the published texts were not read.
- The description's statement that the hosted build passed for this head: not checked; the local elaboration was.

Automatic checks set aside as false positives: the two uses of the word "catalogue" in §4.6 ("an exhaustive catalogue", "finite-catalogue theorem") are ordinary prose about classifications, not a leftover reference to a list of targets.

## Source issues

- none

## For the human reviewers

- **Scope.** The bounds of Layers 1–3 are derived in the roadmap and stated in no refereed source it cites (`README.md` sources section: "not asserted as that paper's certified theorem"); both sources are arXiv preprints.
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, centres; `README.md` §§3.4–3.5). The planning principles exclude computational algorithms and certificates; whether inequalities of this kind fall inside is yours to decide.
- **Licence.** The sources section of `README.md` names `jcguu95/Lean_VOA`, a fork of Fedor K. Popov's Lean_VOA under Apache 2.0, as proof material to adapt.
- **Merge order.** The description's dependency list names #5395, a revision of VertexOperatorAlgebrasAndTensorCategories, while its prose says it is no prerequisite (C01); every section consumed is on main. FiniteLinearConstraintCertificates on main cites this roadmap.
- **Attribution.** The README ends with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …". Whether a README carries such a line is a project decision.
