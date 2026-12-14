# Review of LocalGaloisDeformationRings (pull request #5277 at 3c1951c)

**Verdict:** accepted

**Summary.** An incremental re-review of 61 changed lines since `6dc83a9`. All of them arrive through the merge of `main` into the branch: §§6.36, 6.37 and 8.20, two Needs lines of Layer 0, the Layer 0 and Layer 6 dependency lines, a consumer paragraph and four references are `main`'s text, and the folder still differs from `main` only by §1.26 and its consumer sentence (19 insertions, 1 deletion). The merged statements were checked against their sources and their supplier citations resolve; no finding. Accepted, with one small correction (a sentence of the description about the Lean files) and two format notes carried from the previous review, none blocking. Nothing is left for the human reviewers.

## C01 — The description counts eight changed Lean files; at this head the pull request changes seven

The description says "README files (24) and eight Lean files" and "The eight files build", and that "`AnticyclotomicLocalUnits/Suggested.lean` no longer states `exists_auxiliaryQuadraticField`". At this head the difference from `main` has 24 README files and seven Lean files (ArithmeticKTheoryPartII, CompletedCohomologyAndLocalGlobalCompatibility, EllipticCurveModularityPartII, EllipticCurveModularityTotallyReal, GL2ModularityLifting, IntegralIwasawaTheory, NoncommutativeAndEquivariantIwasawa); `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean` is identical to `main`'s and still declares `exists_auxiliaryQuadraticField`. A reader of the description expects a change that is not there. Either write "seven Lean files" and drop the sentence about AnticyclotomicLocalUnits, or make the change the sentence describes. Nothing in LocalGaloisDeformationRings is affected: every sentence of the description about this folder (§1.26, its consumer, its row in the table of new units) agrees with the head.

## N01 — Another open pull request adds a different §SR.5.4 to SmoothRepresentationsOfLocalGroups

This pull request's §SR.5.4 of SmoothRepresentationsOfLocalGroups, cited by the same consumer that cites §1.26, shares its id with the §SR.5.4 that #4856 adds there. The second to merge renumbers its addition and its citations. Nothing in LocalGaloisDeformationRings changes.

## N02 — One citation of IntegralHeckeAndGaloisDeterminants keeps the older spelling

In the paragraph on Tau Ceti's Kummer maps just before the supplier contracts the supplier's layers are written "Layers IHG.0–IHG.1", while the Needs lines write "Layers 0–1" for the same two layers. Both resolve; one spelling would read better.

## Previous findings

The previous report had no finding (R) and no small correction; its two format notes are accounted for here.

- N01 — not repaired (nothing to repair in this folder): #4856 and this pull request both still add a §SR.5.4 to SmoothRepresentationsOfLocalGroups; written again as N01.
- N02 — not repaired: the paragraph before the supplier contracts still reads "Layers IHG.0–IHG.1"; written again as N02.

## Verified sound

**Adversarial table.** Rows for the statements the change brings into the folder.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §6.36, criterion for `Y^{≤λ,τ}` (determinant and minors) | `n=1`, `h=2`, Frobenius `(v+p)²`; `n=2`, `λ_j=(1,0)`, `diag(v+p,1)` and `(v+p)·1₂` | `n=1`: det `(v+p)²` = `(v+p)^{|λ|}` only for `λ=(2)`; `n=2`: dets `(v+p)` and `(v+p)²`, second fails `|λ_j|=1` | both Checks true; the exact determinant is what excludes `(v+p)·1₂`, as LLHLM18 Prop. 4.18(1) has it | none |
| §6.37, Kisin's criterion with tame descent | `h=0`, `h=1` | `λ^{1−h}M_n(𝒪^rig_Λ)` is `λM_n` and `M_n`, both inside `M_n(𝒪^rig_Λ)`; `h=2` gives `λ^{−1}M_n`, not contained | Check true; pole bound equals LLHLM23 Prop. 7.1.3(2), `λ^{−(h−1)}` | none |
| §8.20, lifts of prescribed type (GHLS17 Theorem D) | `p=2`, `n=1`; `p=n`; weights in the convention `HT(ε)=+1` | extended FL `a₁−a_n≤p−n` with `p≠n` forces `p>n`, so `p∤2n` or `(p,n)=(2,1)`: the two cases of the stated proof; `ε` has weight `−1` in GHLS17 §1.2.2, so weights negate | hypotheses and normalization agree with Theorem 3.1.5 and its proof | none |
| §1.26 (1), relative dimension (unchanged; the pull request's own unit) | `d=1`, `K=ℚ_p`, `p` odd | `R□=𝒪[[X,Y]]`: 2 = `d²+d²[K:ℚ_p]` | agrees | none |

The rows for the untouched statements stand as in the previous review, of `6dc83a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | PadicPeriodRings §§6.1–6.3, 7.3 | yes, on main | yes: invariant modules, tensor and dual maps, comparison predicates and coefficient independence | |
| 0.2 | NoncommutativeAndEquivariantIwasawa §F.6.4 | yes; on main, not among this pull request's additions | yes: `D_pst`, filtered descent, tensor and dual comparisons | no citation back, no cycle |
| 0.2 | ArithmeticGaloisDuality Layer D7 (local coefficient comparison) | yes, on main: Layer D7, the statement *Local duality over finite and local coefficient fields* | yes: finite-dimensionality, perfect local Tate pairing and Euler characteristic for finite and local coefficient fields, by limits over lattices | citation unchanged by the diff; it names the layer, the other Needs lines name the statement by its title |
| 0.4 | NoncommutativeAndEquivariantIwasawa §F.6.1 | yes, on main | yes: Robba rings and the étale equivalence with coefficients | |
| 0.4 | PhiGammaModulesAndIwasawaCohomology §§1.1–1.2, 3.4–3.6, 3.8, 4.4–4.5, 7.1, 7.5 | yes, all ten on main | yes: relative `(φ,Γ_K)`-modules and `D_rig` with the étale equivalence (1.2), Herr complex and Galois comparison (3.4–3.6), cup (3.8), perfectness and base change (4.4–4.5), character modules and triangulations (7.1, 7.5) | citation unchanged by the diff |
| 6.36 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.2, R07.4.5, R07.4.36, R07.4.39 | yes, all four | yes: Kisin modules, étale `φ`-modules, both with coefficients | |
| 6.37 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.6, R07.4.10, R07.4.14, R07.4.28 | yes, all five | yes: coefficient rings with `λ`, `N_∇`; `(φ,N_∇)`-modules; Kisin's embedding; full faithfulness; descent data | |
| Layer 0 and Layer 6 Dependencies | the same sections | yes | yes | lists agree with the Needs lines |

- Source locators checked against the text, 13: GHLS17 Theorem D (p. 4), §1.2.1–1.2.4 (pp. 5–6), Theorem 3.1.5 and proof (p. 21); LLHLM23 Example 2.4.1 (p. 33), Remark 5.1.7 (pp. 75–76), Proposition 5.1.8, Theorem 7.1.1 (p. 97), Proposition 7.1.3 (pp. 98–99); BHHMS23 Definitions 2.3.1, 2.3.3 and Remark 2.3.2 (pp. 14–15), §3.1.1 (pp. 18–19), Proposition 3.1.7 (p. 20); LLHLM18 Proposition 4.18. None of the seeded sample targets lies in a changed passage.
- The folder against `main`: identical apart from §1.26 and the sentence appended to the consumer paragraph; no layer or id removed, retitled or renumbered; `Suggested.lean` unchanged.
- Consumer paragraph for LocalGaloisDeformationRingsPartII: that roadmap cites §§6.36, 6.37 and 8.20 in its Layers 1, 2, 4, 5 and its contracts, as the paragraph says.
- Pull request's text: the sentences about this folder agree with the head; the Lean file count does not (C01). The live description was read in full.
- Overlap check: read PotentialAutomorphyInfrastructurePartII, GlobalGaloisDeformations, LocalGaloisDeformationRingsPartII, GL2ModularityLifting, PadicLocalLanglandsForGL2Qp, FiniteFlatGroupsAndIntegralPadicHodgeTheory; nothing shared. LocalGaloisDeformationRingsPartII imports §§6.36–6.37 and 8.20 and owns only the coordinate descriptions on them; FiniteFlatGroupsAndIntegralPadicHodgeTheory owns the Kisin modules without descent that §§6.36–6.37 cite. The other open pull request that changes this roadmap merges cleanly with this one.
- Dependency check: `depcheck: 24 roadmaps, 114 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `lake env lean` on the unchanged `Suggested.lean`: exit 0, three `sorry` warnings only.

Source independence: changed passages only; 6 passages compared with 4 sources (GHLS17, LLHLM23, BHHMS23, LLHLM18), none shared beyond the hypotheses of a theorem statement; largest share among the changed passages LLHLM23, 10 of 22 locators; contents not compared, since no layer is added, removed or reordered.

Research link: §1.26 is Böckle–Iyengar–Paškūnas's theorem (Forum Math. Pi, 2023) that framed local deformation rings at `p` are complete intersections whose components are indexed by characters of `μ_{p∞}(K)`; CompletedCohomologyAndLocalGlobalCompatibilityPartII uses it for density of crystalline points and faithfulness of patched modules. Rests on §1.26, BIP23 §1 and that roadmap's §§4.1–5.2.

## Not verifiable

- BIP23 corrigendum (Forum Math. Pi 12 (2024), e5): only arXiv v2 was readable in the earlier rounds, so whether it touches Corollaries 3.38, 4.19 or 4.21–4.22 was not checked; untouched by this change.
- LLHL19 Definition 2.2.1 and LLHLM23 §§5.3 and 5.5, cited by §6.36, were located by number and page but not compared clause by clause in this round.

## Source issues

- none

## For the human reviewers

- none
