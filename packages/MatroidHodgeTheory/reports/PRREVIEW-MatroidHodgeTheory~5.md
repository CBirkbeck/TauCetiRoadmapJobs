# Review of MatroidHodgeTheory (pull request #4869 at 5dc5fc9)

**Verdict:** accepted

**Summary.** Accepted: the one format note of the previous review is repaired, and the six changed lines (spacing in three citation lists, and Propositions 5.2 and 5.6 added to the source section) are correct against Adiprasito–Huh–Katz, arXiv v2. There are no findings, no small corrections and no format notes. The same two facts as before are left for the human reviewers.

## Previous findings

- N01 — repaired: "Propositions 7.13, 7.15–7.16 (pp. 42–47)"; "Propositions 5.2, 5.5–5.6, 5.8, Definition 5.9, Proposition 5.10 and Definition 6.9; Propositions 7.13, 7.15–7.16; Lemma 8.1, Propositions 8.2, 8.5, 8.7".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Source section now lists AHK Proposition 5.2 (cited by §3.1 for balancing of the constant top weight) | `U_(2,3)`: rays `e_1, e_2, e_3` in `R³/R·1`, weight `w` | `w_1e_1+w_2e_2+w_3e_3 ≡ 0` modulo `1` iff `w_1=w_2=w_3`; source: top weight balanced iff constant (AHK line 803, p. 19) | agrees | none |
| Source section now lists AHK Proposition 5.6 (cited by §3.1 for balanced weights as homomorphisms) | `U_(2,3)`, `k=1` | `A¹=Z·α` with `x_1=x_2=x_3`; `MW_1` = constant weights `≅ Z ≅ Hom(A¹,Z)`; source at AHK line 894, p. 22 | agrees | none |
| §1.3 source line "Propositions 7.13, 7.15–7.16 (pp. 42–47)" | numbers and pages located | 7.13 at AHK line 1985 (p. 46), 7.15 at line 1999 (p. 46), 7.16 at line 2020 (p. 47) | inside the stated range | none |

The rows for the statements the change does not touch stand as in the previous review, of `a791dd8`.

- Source locators checked against the text this round: 15 in AHK arXiv v2 (Propositions 5.2, 5.5, 5.6, 5.8, 5.10 at AHK lines 803, 872, 894, 946, 1012; Definitions 5.9 and 6.9; Propositions 7.13, 7.15, 7.16; Lemma 8.1 at line 2057; Propositions 8.2, 8.5, 8.7 at lines 2096, 2176, 2277; Theorem 8.8). Every number in the three changed lines exists and is the result the README uses it for.
- Seeded sample, where it falls in changed passages: 1.3 (source line, spacing only) and 3.1 (its propositions now in the source section) checked as above; 1.1, 1.2, 2.1, 2.2 and 3.2 are untouched.
- Library declarations opened: none; the change touches no library claim and no Lean statement.
- Cross-roadmap citations resolved: none in the changed lines; the tool that lists unresolved citations and names reports none for the README.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `TauCetiRoadmap/MatroidHodgeTheory/Suggested.lean` elaborates with six `sorry` warnings and nothing else; the file is unchanged since `5d12c1a`. No `set_option`, no sorry'd data.
- Automatic checks: all passed. No file outside the folder is changed.
- Pull request text: the title and description agree with this head (a new roadmap; this revision README-only, adding Propositions 5.2 and 5.6 to the source list and completing the comma spacing; one open supplier, MatroidZetaFunctions).

Overlap check: read MatroidZetaFunctions (open head), SwitchingGamesForestCountsAndBracedGrids, ToricWeakFactorization, MatroidOptimization and TuttePolynomialAndArrangements as in the previous review; the change touches no owned object, so the owners stand: Chow ring, Poincaré duality and flips by MatroidZetaFunctions §2.2, flag cones by MatroidZetaFunctions §1.1, the characteristic polynomial by TuttePolynomialAndArrangements §2.1, submodularity by MatroidOptimization Layer 4, the normalized degree by this roadmap §3.1.

Source independence: changed passages only; 3 passages (citation lists) compared with 1 source, AHK, none shared (they are result numbers only); largest share AHK, every locator of the README; no layer added, removed or reordered, so the arrangement stands as compared before.

Research link: The headline targets are the main theorems of Adiprasito–Huh–Katz (2018): Hard Lefschetz and Hodge–Riemann for matroid Chow rings (Theorems 1.4, 8.8) and the Heron–Rota–Welsh log-concavity of characteristic coefficients (Theorem 9.9). Rests on the README's source section and the arXiv v2 text read.

## Not verifiable

- The description's statements about an external elaboration job, its hashes, its pins and the continuous-integration run: no record of them is in the repository.
- Ewald's book, to which AHK Proposition 2.4 delegates truncations of polytopes: not opened; the README cites it for no statement of its own.
- The Annals version of AHK: not opened; the README cites arXiv v2, which is the text read.

## Source issues

- none

## For the human reviewers

- Scope/arrangement: the roadmap has a single source, AHK (arXiv:1511.02888v2), and its seven sections follow AHK §§2–4, 7.1, 5.2 with 7.2–7.3, 8.1, 8.2, 9.1, 9.2 in order (§3.1 also draws on §5.3 and Definition 6.9); the order is dependency-forced. Whether that is independent enough is yours to judge.
- Credit: the README's last section credits "Original drafting assistance: **sol 6.1**" (`TauCetiRoadmap/MatroidHodgeTheory/README.md` line 375); whether such a credit belongs in a roadmap is a project decision.
