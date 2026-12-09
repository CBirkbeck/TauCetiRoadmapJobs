# Review of MatroidHodgeTheory (pull request #4869 at a791dd8)

**Verdict:** accepted

**Summary.** Accepted: the three small corrections of the previous review are repaired and the repairs introduce no new problem. The degree construction of §3.1 now cites Adiprasito–Huh–Katz Propositions 5.2, 5.5 and 5.6 for what each actually says, its dependencies are separated from those of the coefficient comparison so that §3.1 and §1.3 no longer refer to each other in a loop, and the unimodularity of the flag and element-ray cones is a target of §1.1 with a basis construction that I checked. One format note remains, not blocking; the same two facts as before are left for the human reviewers.

## N01 — Residual spacing, and the source list does not name the two newly cited propositions

"Propositions 7.13,7.15–7.16" (§1.3, line 190, and the source section, line 369), "Propositions 5.5,5.8" (line 368) and "Propositions 8.2,8.5,8.7" (line 369) still lack a space after the comma. The source section lists the AHK results the roadmap uses but not Propositions 5.2 and 5.6, which §3.1 now cites; adding them there would keep the list complete.

## Previous findings

- C01 — repaired: "Proposition 5.2 gives balancing of the constant top weight (p. 19); Proposition 5.6 identifies balanced weights with homomorphisms on A^r(M) (p. 22) … Proposition 5.5 gives generation by flag monomials, hence uniqueness (p. 21)".
- C02 — repaired: "Compatibility with the normalized smaller-rank/product degrees is the target of §1.3 and is proved there after this construction"; the `*Needs:*` paragraph lists the degree construction and the coefficient comparison separately; "precedes §1.2; §1.1 needs no degree map".
- C03 — repaired: "the cones of flags omitting E are those of MatroidZetaFunctions §1.1. Their unimodularity modulo R·1 is part of the regularity proved here"; the foundations table says the same.
- N01 — partly repaired: four of the five places have their space; "Propositions 7.13,7.15–7.16" and two places of the source section do not (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 flag cones unimodular modulo `Z·1` (pivot basis) | `U_(3,4)`, chain `{0}⊊{0,1}`, pivots 0, 1, 2; general chain of length `k` | rows `1_0, 1_01, 1_E, e_3`: determinant 1; in general `k+1` indicators and `n−k−1` singletons, triangular modulo the nonpivot coordinates | holds | none |
| 1.1 element-ray cones (first pivot outside `I`) | `U_(2,3)`, `P=∅`, `I={1}`; `I=E`; general `I⊆min F` | `e_1, e_3, 1_E`: determinant ±1; `I=E`: `e_1+e_2+e_3=0` modulo `1`, excluded since `cl(I)=E`; `cl(I)∉P∪{E}` gives `cl(I)⊊min F`, so `min F∖I≠∅` | holds; the condition is what is needed | none |
| 3.1 `deg` by the cap-product route (Props 5.2, 5.5, 5.6, Def 5.9, Prop 5.10) | source read at pp. 19, 21, 22, 24; `U_(2,3)` | 5.2: top weight balanced iff constant; 5.6: `MW_k ≅ Hom(A^k,Z)`; Def 5.9: `deg(x_F)=1`, unique by 5.5; `U_(2,3)`: `x_1=x_2=x_3=α`, `deg=1` | agrees with source | none |
| 3.1 `deg_P = deg∘Φ_(P^c)` independent of the flip sequence (Def 6.9, p. 32) | source read; `P=∅` | source: `Φ_P`, `Φ_(P^c)` depend only on `P`; `Φ_(P^c)∘Φ_P(x_i)=α`, so `deg_∅(x_i^r)=deg(α^r)=1` | agrees | none |
| order of construction §1.1 → §3.1 degree → §1.2 → §1.3 | each `*Needs:*` line read | §1.1 needs no degree; degree needs §1.1 and supplier §2.2 only; §1.3 needs degree; coefficient comparison needs Layer 2 | acyclic item by item | none |

The rows for the statements the change does not touch stand as in the previous review, of `5d12c1a`.

- Source locators checked against the text this round: 6 in AHK arXiv v2 (Proposition 5.2 at AHK line 803, p. 19; Proposition 5.5 at line 872, p. 21; Proposition 5.6 at line 894, p. 22; Definition 5.9 and Proposition 5.10 at lines 1007–1014, p. 24; Definition 6.9 at line 1354, p. 32); printed pages agree with the README's "pp. 19, 21–24".
- Seeded sample, where it falls in changed passages: 1.1 and 3.1 checked as above; 1.2, 1.3 and 2.1 changed in spacing only; 2.2 and 3.2 unchanged.
- Library claim checked at the pin: the pinned Tau Ceti has no Minkowski weights or Kronecker duality for fans (no such file under `TauCeti/Geometry/Toric/Algebraic/Fan`), so "rather than assume a general toric duality theorem is implemented" is accurate.
- Cross-roadmap citations resolved: MatroidZetaFunctions §1.1 and §2.2 at its open head (§1.1 states the flag cones; "unimodular" occurs only in its §2.1, with no statement, so the ownership here has no second owner).
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else; the file is unchanged since `5d12c1a`. No `set_option`, no sorry'd data.
- Automatic checks: all passed. No file outside the folder is changed.
- Pull request text: the title and description agree with this head (README-only revision; the citations of Propositions 5.2, 5.5, 5.6; the degree construction before §1.2; unimodularity owned here; the supplier split as the README has it).

Overlap check: read MatroidZetaFunctions (open head), and searched SwitchingGamesForestCountsAndBracedGrids, ToricWeakFactorization, MatroidOptimization, TuttePolynomialAndArrangements and AnalyticToricGeometryPartII for balanced weights and degree maps. AnalyticToricGeometryPartII §6.1 (main) owns balanced weights of complete fans only; the matroid fan is not complete, so the top-degree cap product on it is owned by this roadmap §3.1 and by no other. The remaining owners are as in the previous review: Chow ring, Poincaré duality and flips by MatroidZetaFunctions §2.2, flag cones by MatroidZetaFunctions §1.1, the characteristic polynomial by TuttePolynomialAndArrangements §2.1, submodularity by MatroidOptimization Layer 4.

Source independence: changed passages only; 5 passages compared with 1 source (AHK Propositions 5.2, 5.5, 5.6, Definition 5.9 with Proposition 5.10, Definition 6.9), none shared beyond formulas; the pivot-basis argument of §1.1 is not in the source; largest share AHK, every locator of the README; no layer added, removed or reordered, so the arrangement stands as compared before.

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
