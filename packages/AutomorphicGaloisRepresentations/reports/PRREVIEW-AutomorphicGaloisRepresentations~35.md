# Review of AutomorphicGaloisRepresentations (pull request #7288 at 5a4bb61)
**Verdict:** accepted

**Summary.** Accepted: the dependency edits preserve the geometric and tensor-comparison inputs, and all three previous remarks are repaired. There are no blocking findings, one small correction about the newly overlapping edit in #7284, and no format notes. The checks and Lean elaboration pass; nothing additional is referred to human reviewers.

## C01 — The merge-order paragraph omits #7284's edit of the same prerequisite line

The second pull request to merge will need to reconcile two versions of §4.2's prerequisites. In `TauCetiRoadmap/AutomorphicGaloisRepresentations/README.md`, #7284 writes the surface prerequisite as “§0.7 (Quaternionic surfaces and weight-monodromy)” at line 2015, while this head combines it with §3.10 at line 2020. The description's Merge order paragraph addresses #4629 only. Add the corresponding arrangement for #7284, for example: “Whichever of #7284 and this PR merges second rebases on the first, retaining the combined §§0.7 and 3.10 citation in §4.2.”

## Previous findings

The previous report had no R-numbered findings.

- C01 — repaired: the description now names #4629 and says whichever merges second takes the first's wording of the two period citations.
- C02 — repaired: `README.md`, lines 90–93, directs readers to subsection prerequisites and identifies §4.2's use of the surface tensor comparison after §3.10.
- N01 — repaired: Layer 1's Dependencies, lines 1472–1473, names LocalGaloisDeformationRings §1.6 and AutomorphicGaloisRepresentationsPartII §AG2.P.2 for §1.5a.

## Verified sound

| statement | instances tried | computed input side | computed output side | result | change |
|---|---|---|---|---|---|
| §0.7 tensor comparison, cited by the revised guide and §4.2 | Two elliptic factors with polynomial `X²+X+3` | `α+β=−1`, `αβ=3`, both moduli `√3` | Products `α²,3,3,β²`; trace `1`, determinant `81`, all moduli `3` | Tensor weight `2`, as stated | none |
| §4.2 unramified bound | §3.10's weight-two example, then its norm twist; `q=3` | `(w,t)=(0,−1)` and `(2,−3)` | Squared traces `1,9`; squared bounds `12,108`; root moduli `√3,3√3` | Both satisfy the stated normalization and bound | none |
| §0.7 tensor monodromy against ArithmeticGaloisRepresentations §2.6 | Two length-two strings, `Ne₁=e₀`, `Ne₀=0`, characteristic zero | `N⊗1+1⊗N` sends `e₁⊗e₁` to `e₀⊗e₁+e₁⊗e₀`; its square gives `2e₀⊗e₀` | Ranks of `N,N²,N³` are `2,1,0`; Jordan lengths `3,1` | Nonzero tensor monodromy retained | none |

Untouched statements and their adversarial rows stand as in the previous review of `7022c62`.

Supplier citations in the changed prerequisite passages resolve on main. The table records the supplied inputs, not a new verification of the unchanged geometric theorems.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.7 | ShimuraVarieties Layers 1–4 and §§8.18–8.23 | yes | yes: analytic/algebraic towers, canonical models and minimal compactifications | §§8.22–8.23 cover general pure data |
| §0.7 | PELModuli M0–M4 | yes | yes: PEL data, moduli, uniformization and canonical-model comparisons | representative inputs M0.5, M1.7, M2.8, M3.4, M4.3 |
| §0.7 | HilbertModularVarietiesAndShimuraCurves §R18.1.7 | yes | yes: auxiliary quaternionic PEL datum | construction at line 1655 |
| §0.7 | EtaleCohomologyFoundations §§F.4.0–F.4.6, F.5–F.8 | yes | yes: adic coefficients, actions, duality and intermediate extension | includes the split-case coefficient framework |
| §0.7 | LefschetzPencilsAndVanishingCycles LPV.0–LPV.2 | yes | yes: nearby cycles, monodromy and quadratic degenerations | geometric inputs; surface theorem stays here |
| §0.7 | DeligneWeightsAndPurity §§4.3, 7.15 | yes | yes: finite-field cohomological purity | local surface weight-monodromy remains §0.7's target |
| §0.7 | ArithmeticGaloisRepresentations §2.6 | yes | yes: monodromy filtration and tensor compatibility | explicit characteristic-zero tensor calculation above |
| §4.2 | DeligneWeightsAndPurity §§4.3, 7.15 | yes | yes: pure geometric cohomology | unchanged citation |
| §4.2 | HilbertModularVarietiesAndShimuraCurves R18.4 | yes | yes: coefficient cohomology and automorphic comparisons | curve realizations |
| §4.2 | GL2AutomorphicRepresentationsAndTransfer R17.4 | yes | yes: base-change and transfer interfaces | unchanged citation |
| §4.2 | GL2AutomorphicRepresentationsAndTransfer R16.2 | yes | yes: local representation classification | unchanged citation |
| §4.2 | GL2AutomorphicRepresentationsAndTransfer R17.5 | yes | yes: induction and solvable Artin interfaces | unchanged citation |
| §4.2 | ArithmeticGaloisRepresentations §§2.1–2.6 | yes | yes: local restriction, Frobenius, WD, factors and purity | unchanged citation |
| Layer 1 Dependencies, §1.5a | LocalGaloisDeformationRings §1.6 | yes | yes: coefficient Fontaine–Laffaille category and realization | same unramified base and safe interval |
| Layer 1 Dependencies, §1.5a | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes | yes: finite-coefficient filtered period comparisons | its label counts `gr^h`; no implicit dualization |

- Source locators rechecked: 0; the 16-line update changes no statement or locator in the seeded sample. No new source or target was added.
- Cross-roadmap citations resolved: 15 rows above; internal dependencies remain §3.10 → §0.7 → §4.2 in order of supply, with §4.2 also directly using §3.10.
- Library declarations newly audited: 0; no library citation or Lean statement changed. A fresh `#check @name` probe of both actual declarations retains `NeZero N`, squarefree level and trivial nebentypus, agreeing with §7.7.
- Automatic gate: every check passed, including the targeted module build. Fresh dependency output: `depcheck: 55 roadmaps, 211 edges, 0 problem(s)`.
- Fresh section output: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Fresh direct elaboration and the signature probe both passed, with only the expected `sorry` warning.
- Record and fingerprints: all 131 heading texts and their order agree with main; no Lean changes; all 116 classified transitions are editorial, arising from the guide, prerequisite wording and Dependencies. No hypothesis, conclusion or required mathematical input changes.
- Scope of edits: no changes outside this folder and its own fingerprint record. The title and description cover the revision and its repairs; C01 is the remaining merge-order omission.

Overlap check: read the scope and ownership of PadicFamilies, ClassicalSerreModularity, SerreWeightAndLevelOptimisation and AlgebraicModularFormsAndSerreWeights on main. Families belong to PadicFamilies; modularity lifting to ClassicalSerreModularity; weight/level optimization to SerreWeightAndLevelOptimisation; classical attachments to AlgebraicModularFormsAndSerreWeights. This diff adds no shared object or ownership claim. The overlap with #4629 is acknowledged; #7284 now overlaps §4.2 (C01); #3027's reported conflicts are outside this folder.

Source independence: changed passages only; 4 passages inspected, 0 source-text comparisons required for these internal guide and citation edits; no source expression or reused material added. Largest locator share not recounted and arrangement not compared again: no layer was added, removed or reordered.

Research link: the layers build the Galois representations of classical and Hilbert modular forms with their local–global compatibility, as in Carayol (1986), Saito (2009) and Skinner (2009); §0.4 is the family crystalline-period theorem of Kisin that Skinner's coefficient-prime argument uses. This rests on the README's sources.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources as the README gives them include Carayol, Ann. Sci. École Norm. Sup. (4) 19 (1986), venue read from the printed running heads of the cached text in an earlier review; other venues not re-verified in this review of a change.

## Not verifiable

- Unchanged external proofs, including §0.4's Kisin/Skinner and §1.5a's Diamond–Flach–Guo/Dimitrov citations, were not reopened in this incremental review.

Automatic checks set aside as false positives: the signature scanner reads the module-docstring phrase “theorem for the automorphy factors” as a third declaration named `for`; the file has two actual declarations, both verified by a fresh signature probe.

## Source issues

- none

## For the human reviewers

- none
