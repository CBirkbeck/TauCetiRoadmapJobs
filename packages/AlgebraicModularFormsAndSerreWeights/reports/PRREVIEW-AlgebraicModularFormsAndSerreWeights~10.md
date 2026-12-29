# Review of AlgebraicModularFormsAndSerreWeights (pull request #9903 at 3088ef9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `151a704`. The narrower recognition citation, its supplier-table descriptions, the retained descent obligations, fingerprint classification and affected attachment interfaces were checked; no blocking finding remains. Accepted with no small corrections and one nonblocking format note about untouched text, for a separate change; no additional human decision is requested beyond final approval.

## N01 — Untouched text: README.md, Conventions line 39 leaves TeX superscripts outside code

In `TauCetiRoadmap/AlgebraicModularFormsAndSerreWeights/README.md`, line 39, put `X₁(N)=X_(K₁^{pt}(N))` in a code span or use Unicode notation. This predates the change and belongs in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §6.2 recognition and its new supplier row | E₄, q=2, ℓ≠2; compare two attachments | Both prescribed polynomials are X²−9X+8; diag(1,8) has trace 9, determinant 8. | §5.3 applies over the same completion; the excluded primes form a finite set. | None |
| §6.2 Frobenius convention | E₄ at arithmetic versus geometric Frobenius at 2 | Arithmetic: trace 9, determinant 8. Geometric: trace 9/8, determinant 1/8. | Arithmetic convention retained by both suppliers and target. | None |
| Semisimplicity in the cited recognition theorem | C₂ over F₂, trivial action versus a nontrivial unipotent action | Both polynomials are X²+1; fixed-space dimensions are 2 and 1. Both semisimplifications are trivial of dimension 2. | The nonsemisimple action is excluded from the isomorphism conclusion. | None |
| §6.2 retained coefficient-descent construction | Complex conjugation c=diag(1,−1), including coefficients Q₂ | (1+c)/2=diag(1,0); its square is itself and its rank is 1. | The characteristic-zero splitting argument remains a target here, not an extra assertion attributed to §5.3. | None |
| Supplier-table weight-one attachment reference (§6.4) | Eisenstein system 1⊕χ₍−3₎, q=2 | Eigenvalues 1,−1 give trace 0, determinant −1, polynomial X²−1 on both sides. | Broader weight-one inputs remain available. | None |
| Supplier-table residual comparison reference (§7.3) | Reduce E₄'s q=2 polynomial modulo 3 | X²−9X+8 reduces to X²+2=(X−1)(X−2) over F₃. | Reduction and finite-field recognition remain in the cited §§1.6–1.9, 5.1–5.7. | None |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.2 | ModularCurvesPartII §9.3 | Yes, line 2584 | Yes | Cyclotomic quotient map and dual isogeny; §3.11 supplies the Hodge action. |
| 6.2 | ArithmeticGaloisRepresentations Layer 1 | Yes, line 189 | Yes | Continuous coefficient representations, §1.6 stable lattices, §§1.7–1.8 semisimplicity and recognition. |
| 6.2 | ArithmeticGaloisRepresentations §5.3 | Yes, line 3390 | Yes | Continuous semisimple representations over a common Hausdorff field; density-one unramified Frobenius agreement suffices. |
| 6.2 | ModularForms Layer 0 | Yes, line 126 | Yes | Character Eisenstein series and their eigenvalue normalization. |
| 6.2 | ModularForms Layer 4 | Yes, line 450 | Yes | Primitive associates with the same good-prime eigensystem. |
| 6.2 | ModularForms §8.2 | Yes, line 809 | Yes | Coefficient conjugation and rational Hecke algebra descent. |
| 6.2 | ArithmeticGaloisRepresentations §2.3 | Yes, line 1593 | Yes | Cyclotomic construction gives ε(Frob_q)=ε(q); no converse classification is used here. |
| Supplier table, lines 1741–1742 | ArithmeticGaloisRepresentations Layer 1, §5.3; §§1.6–1.9, 5.1–5.7 | Yes | Yes | Higher-weight recognition is separated from the retained weight-one and residual inputs. |

- Source checks: six Deligne–Serre locators read: Lemma 3.2 (p.513), Theorem 4.1 and Remark 4.3 (pp.513–514), Theorem 6.1 (p.520), §6.12 and Lemma 6.13 (p.523). The seeded sample meets the changed supplier descriptions at §§6.4 and 7.3; their dependency use was checked, without reopening their unchanged proofs.
- Pinned library checks: `TauCeti.ContinuousRep.nonempty_equiv_baseChange_of_frobenius_charpoly_eq`, `TauCeti/NumberTheory/GaloisRepresentation/FrobeniusRecognition.lean:145`; `Representation.nonempty_equiv_of_character_eq_of_isSemisimpleRepresentation`, `TauCeti/RepresentationTheory/Semisimple.lean:106`; `HeckeRing.GL2.EigenformAwayFromLevel`, `TauCeti/NumberTheory/ModularForms/Newforms/Newform.lean:89`.
- Supplier checks: seven cross-roadmap prerequisites of §6.2 and both revised supplier descriptions resolved on main; §§6.1 and 3.11 retain the geometric inputs; §§6.4 and 7.3 retain the broader Galois inputs.
- Record checks: all seven layer ids, all headings and all Lean declarations preserved; no outside-folder change apart from the permitted fingerprint record; `core = true` present. The sole editorial classification preserves every statement and the explicitly local coefficient-descent construction.
- Automatic checks: the supplied targeted build, dependency, section and supplier-gap checks have no failures; the only failed form check is N01. Independent dependency and section runs returned the output below.
- Elaboration: `lake env lean` on `Suggested.lean` exited successfully with seven `sorry` warnings only. The supplied elaborated signatures retain the attachment hypotheses, including semisimplicity and the coefficient place; no declaration changed and no new padding was introduced.
- Pull-request text: title and both summary bullets accurately describe the five-line prerequisite refinement; no supplier roadmap, target or declaration was added or removed.
- Filed text: none found.

Dependency-check output:

```text
depcheck: 168 roadmaps, 1155 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against 151a7047e236 (CYCLE, UNRESOLVED and HELD block)
```

Headline inventory, unchanged: geometric comparison and weight reduction; local Serre-weight comparisons; all-prime bounded denominators; Deligne–Serre lifting; higher-weight and weight-one attachments with weight-one prime moments; residual attachment and the classical Serre target. The seven existing Lean targets and the module docstring's geometric limitations are unchanged.

Downstream use: §6.2 uniqueness, four clauses: continuous representations over K_λ → ArithmeticGaloisRepresentations Layer 1; semisimplicity → §6.2 and ArithmeticGaloisRepresentations §1.7; agreement outside Nℓ → §6.2 Frobenius formula; isomorphism → ArithmeticGaloisRepresentations §5.3. In the pin the latter is also the theorem at `FrobeniusRecognition.lean:145` named above. Coefficient descent remains explicitly constructed in §6.2, line 1402; recognition is not substituted for descent.

Overlap check: read SerreWeightAndLevelOptimisation (main and #6810), SerreModularityByCompatibleSystems (main, #4629 and #6810), and AutomorphicGaloisRepresentations (main, #3027 and #4629). Classical attachments and residual witnesses belong here; generic recognition belongs to ArithmeticGaloisRepresentations; optimisation, global modularity and Hilbert/local comparisons belong to those respective consumers. Their ownership statements preserve these boundaries. The other open head #6810 has this folder's merge-base README unchanged and does not conflict with this refinement.

Source independence: changed passages only — three passages compared with Deligne–Serre (1974) and the cited supplier sections; no copied expression or reused source material found. No external locator or layer arrangement changes. The unchanged largest source accounts for 30 of 142 linked external citations before the bibliography (Katz 1973); its wording and contents are outside this change review.

Research link: The README connects classical attachments to residual modularity and Serre weights. Deligne–Serre (1974), Theorem 6.1 and §§6.12–6.13, use higher-weight attachments and recognition to construct residual representations; the narrowed dependency preserves that interface. [Published source](https://www.numdam.org/item/ASENS_1974_4_7_4_507_0/).

Scope: mainstream mathematics — citation-only correction in number theory, with no new target, notion or source. The relevant attachment and recognition are Deligne–Serre, Annales scientifiques de l’ENS (4) 7 (1974), Theorem 6.1 and Lemma 3.2; venue verified through Numdam. No personal mathematics is introduced.

## Not verifiable

- None within the changed claims. The unchanged roadmap's full source sample and proof routes were not re-reviewed.

## Source issues

- none

## For the human reviewers

- none
