# Review of EulerianPosetsAndCdIndex (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** Accepted: the nine changed lines correctly assign P-partitions to SymmetricFunctions and their order polynomials to LabelledPosetsAndRankSelection. No mathematical statement or Lean signature changes, and there are no findings, small corrections or format notes. The earlier source and licence questions remain for human reviewers.

## Previous findings

The previous report had no R findings and no outstanding corrections or format notes.

- C01 — repaired: the convention and supplier/dependency corrections recorded as repaired at `4610b53` remain unchanged.
- N01 — repaired: §3.5 still cites EC1, Theorem 3.17.2.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Ownership paragraph: P-partitions (SymmetricFunctions §5.2) | Two-element chain; increasing and decreasing labels; two variables | Increasing: `x₀²+x₀x₁+x₁² = F_(2)`; decreasing: `x₀x₁ = F_(1,1)` | Both labelled conditions are supplied there | Correct ownership citation |
| Ownership paragraph: order polynomials (LabelledPosetsAndRankSelection §2.2) | Same chains, bounds `m=0,1,2,3` | Weak counts `0,1,3,6 = m(m+1)/2`; strict counts `0,0,1,3 = m(m−1)/2` | Counts agree with the polynomial definition | Correct ownership citation |

The rows for untouched statements stand as in the previous review, of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, lines 520–521 | SymmetricFunctions Layer 5 | yes, §§5.1–5.2 at #6060 | yes: quasisymmetric functions and labelled P-partitions | §5.2, lines 1276–1311; ownership boundary, not a prerequisite |
| Scope and ownership, line 522 | LabelledPosetsAndRankSelection Layer 2 | yes, §2.2 at #6060 | yes: bounded order polynomials for every injective labelling | lines 224–236; its ownership paragraph explicitly imports P-partitions from SymmetricFunctions |

- Source locators checked: 0 new external locators; the changed paragraph contains only ownership pointers, both resolved above. No seeded target changes.
- Library declarations newly opened: 0; Lean signatures are unchanged. The supplied elaborated types retain finiteness and grading in the theorem statements; the earlier binder and one-tactic checks stand.
- Cross-roadmap citations resolved: 2 changed ownership pointers; both cited roadmaps' scope paragraphs agree with the assignment.
- Automatic checks at this head: all passed, including the targeted build, dependency, section and supplier-gap checks; none set aside.
- Independently rerun dependency check: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`; section check: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Independent elaboration of `TauCetiRoadmap/EulerianPosetsAndCdIndex/Suggested.lean`: success, nine `sorry` warnings only; no Lean file changed since `4610b53`.
- PR description still accurately names the four added sections and preserves the existing section numbering; no outside change remains after excluding the PR's named folders and fingerprint record. Fingerprint report: 0 record problems; this ownership clarification changes no required theorem. `core = true` remains appropriate.
- Filed text: none found.

Overlap check: read SymmetricFunctions §5.2 and Scope, and LabelledPosetsAndRankSelection §2.2 and Scope at #6060; P-partitions and quasisymmetric functions belong to SymmetricFunctions, bounded order polynomials to LabelledPosetsAndRankSelection, and Eulerian flag vectors and the cd-index remain here. The other overlap checks stand as in the previous review; no new object or dependency is introduced.

Source independence: changed passages only: one ownership paragraph compared with two cited roadmaps, with no copied source passage or reused material introduced; zero new external-source comparisons. EC1 still carries every external locator. Contents comparison stands from the previous review: no layer was added, removed or reordered.

Research link: the headlines are the generalized Dehn–Sommerville relations and the dimension theorem of Bayer and Billera (1985), the cd-index of Bayer and Klapper (1991) with Stanley's proof (1994), and Stanley's toric h-vector; nonnegativity of the cd-index (Stanley, Karu) is named as the continuation. Rests on the README's References and Scope.

Scope: mainstream mathematics — combinatorics; headlines in Stanley, *Enumerative Combinatorics* 1, 2nd ed. (Cambridge University Press, 2012; author's version read, publisher as the README gives it), whose bibliography confirms Bayer–Billera, Invent. Math. 79 (1985) and Bayer–Klapper, Discrete Comput. Geom. 6 (1991); no source is the pull request author's; lowest rung is Mathlib's incidence algebra.

## Not verifiable

- Agreement of the numbering of the author's version of 2011 with the printed 2012 edition remains unverified, as in the previous review; no source locator changed.

## Source issues

- none

## For the human reviewers

- **Scope.** The roadmap rests on one textbook (Stanley, EC1, Chapter 3); the three research articles in the References are cited from it, not read.
- **Licence.** The EC1 text read is the author's version from the author's page at MIT, in the copy held from the earlier reviews.
- **Licence.** The pull request's description says its roadmaps were written from the book and from AxiomMath/EnumerativeCombinatorics (Apache-2.0). This folder's change adds no Lean declaration and names no file of that repository.
