# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6778 at f2b3b7c)

**Verdict:** needs changes

**Summary.** The new prerequisite of §1.6b closes a cycle with §1.6's transformation construction. The previous fingerprint finding is repaired. Two small corrections remain, concerning omitted prerequisite pointers and the outdated fingerprint summary; there are no format notes or additional questions for human reviewers.

## R01 (P2) — The new prerequisite of §1.6b closes a cycle through §1.6's transformations

Neither section can be completed first under the stated prerequisites. In `TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/README.md`, the new line 827 makes §1.6b require §1.6. But §1.6's transformation construction already says “Reuse 1.3/1.3a–b restricted duals, 1.6a–b full fields/coefficients” at lines 781–782. Thus the explicit chain is §1.6 → §1.6b → §1.6: the presentation comparison needs the logarithmic operators whose construction, including transformations, requires that comparison.

Break the dependency at the definition/comparison boundary: construct §1.6's full operators and transformations independently of §1.6b, then let §1.6b compare their presentations. Update the transformation proof's prerequisite accordingly. If that proof really needs the comparison, isolate that dependent refinement in a new section after §1.6b, retaining the existing mathematical targets and ids. Merely removing the new prerequisite would leave the dependency expressed in §1.6b's opening sentence.

## C01 — Two prerequisite lists still omit the constructions their sections use

The previous prerequisite correction is incomplete. In `TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/README.md`, §4.0d's revised list at line 1269 names the jet supplier but omits §4.0c, which constructs its target gr_E(V) and translation. Section 7.3 still gives only the generic layer-prerequisite sentence at line 2531, although its “actual tensor objects” are constructed in §7.2; Layer 7's opening lists only Layers 0–1 and 4. Add §4.0c and §7.2 to the respective lists. Both constructions are already owned here; this corrects their scheduling pointers without changing a theorem.

## C02 — The pull request description still calls all fourteen fingerprint changes editorial

The Validation paragraph says “all 14 changed fingerprints are editorial”, and its closing paragraph describes “editorial fingerprint metadata”. At this head, `goals/fingerprint-changes/VertexOperatorAlgebrasAndTensorCategories-0267fedd.toml` explicitly marks 4.0a, 5.3a and 7.3 as strengthened. Update the current-head summary to say: eleven layer changes are editorial; the three ids formerly attached to wrapped sentences are strengthened. The earlier validation may remain as dated history, but it does not describe the repaired record.

## Previous findings

- R01 — repaired: the record has separate strengthened entries for 4.0a, 5.3a and 7.3, with eleven editorial layer transitions.
- C01 — partly repaired: 38 prerequisite lists now name existing inputs, including all eight examples previously identified; §4.0d and §7.3 still omit local providers (C01 above).
- N01 — repaired: the references to 4.0a, ModularFormsPartII §7.3 and 5.3a no longer begin standalone lines with section-like labels.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.6/§1.6b prerequisite relation | follow both explicit references | §1.6 → §1.6b → §1.6; return after 2 edges, instead of an acyclic order | cycle | R01 |
| §1.6 transformations and §1.6b coefficient comparison | trivial VOA; vacuum multiplication intertwiner | Ω₀(ab)=ba=ab; Ω₋₁Ω₀(ab)=ab; coefficient (−1,0)=ab, all other coefficients zero | basic conventions agree; dependency defect is separate | R01 concerns ordering |
| §4.0d arc-to-Li normalization | jet orders 0, 1, 2; δu⁽ʳ⁾=(r+1)u⁽ʳ⁺¹⁾ | images u, ∂u, ∂²u/2; φδu⁽¹⁾=2∂²u/2=∂²u=∂φu⁽¹⁾ | supplier normalization matches | C01 adds target provider |
| §4.0d degenerate comparison | commutative VA ℂ[x], D=0 | gr_E(V)=ℂ[x] in degree 0; x⁽⁰⁾↦x, x⁽ʳ⁾↦0 for r>0; both derivatives zero | comparison uses §4.0c's graded object | C01 |
| §7.3 finite tensor objects | trivial VOA; ordinary weight-zero modules ℂ² and ℂ³ | tensor dimension 2×3=6; C₁=C₂=0; one weight coset, Jordan part 0 | concrete object is supplied by §7.2 | C01 |
| §5.1d trace additivity, cited by changed prerequisites | vacuum on 0→ℂ→ℂ³→ℂ²→0 at weight 0 | tr(id_ℂ³)=3=1+2; character coefficients 3=1+2 | §1.2b supplies exact weight blocks | none |
| fingerprint classification | three reassigned ids; eleven layer ids | strengthened 3=3; editorial layers 11=11; description's 14 editorial ≠11 | record repaired, description stale | C02 |

Untouched mathematical rows stand as in the previous review of `281ec1c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.0d | JetSchemesAndArcSpaces §0.2 | yes, on main | yes | finite/infinite Hasse–Schmidt derivations; characteristic-zero exponential normalization |
| 4.0d | JetSchemesAndArcSpaces §§1.1–1.5 | yes, on main | yes | arbitrary-algebra jet presentation, functoriality, grading and arc direct limit |
| 4.0d | JetSchemesAndArcSpaces §2.4 | yes, on main | yes | δu⁽ʳ⁾=(r+1)u⁽ʳ⁺¹⁾; differential generation over ℚ-algebras |
| 4.3c | FiniteTensorAndExactModuleCategories §0.1 | yes, on main | yes | linear finite-algebra equivalence, precomposition action and opposite-algebra convention |
| 5.3d, rewrapped reference | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, on main | yes | general modular carrier and logarithmic cusp expansions; comparison ownership unchanged |
| 5.3d, rewrapped reference | ModularFormsPartII §7.3 | yes, on main | yes | qualified comparison: central compatibility and semisimple T remain required |
| 5.3d | ModularCovariantDifferentialEquations §§1.1, 1.2, 1.3, 3.6 | yes, on main | yes | intertwiner/slash transport and shifted coefficients; frames retain positive dimension, scalar central compatibility and semisimple unit-modulus T |
| 5.3d | VectorValuedModularFunctions §§1.1, 1.2, 1.3, 1.4, 2.1, 4.1 | yes, on main | yes | integral-weight carrier, value-span parity, Hermitian transport and cusp coefficients; pole clearing retains independent kernel and all-cusp bounds |

- Incremental scope: 88 changed lines; 38 prerequisite lists, three rewraps, no added section, theorem, source or Lean declaration. Seeded-sample intersections checked at their changed prerequisites: §§1.7b, 4.0e and 5.1d; the other sampled mathematical passages are unchanged.
- Source locators newly checked against original texts: 0; no source statement or locator changes. Supplier sections read: 11 across four roadmaps; local prerequisite endpoints inspected in the changed sections and their providers.
- Fingerprints/base: all 14 recorded transitions accounted for; all eleven layer ids and subjects retained; no mathematical statement removed. The three reassigned ids are strengthened, and the remaining layer changes leave obligations unchanged.
- Automatic checks supplied for this head all passed, including the targeted build and supplier-gap check. Independent dependency output: `depcheck: 158 roadmaps, 826 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against eb98a10cfc45 (CYCLE, UNRESOLVED and HELD block)`. The explicit cycle in R01 was found by reading the two sections.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/Suggested.lean` exited 0 without warnings. Zero declarations, hence zero elaborated signatures or one-tactic probes; no new headline was added.
- Outside changes: only the authorized sibling FiniteTypeAVOARealization and fingerprint record; no other diff. Metadata retains `topic = "math.QA"` and `core = true`.
- Filed text: none found.

Overlap check: read the scope/ownership of TensorGroupActionsAndEquivariantization, CertifiedModularFunctionComputation and PrincipalPartsOfVectorValuedModularForms; no ownership change in this diff. Equivariantization, numerical majorants and principal-part reconstruction remain with those respective owners. JetSchemesAndArcSpaces owns the generic jets/arcs; this roadmap owns the arc-to-Li comparison. The two overlapping revisions reported for this folder drop no cited id and merge cleanly; no new overlap is introduced.

Source independence: changed passages only; 0 new source-derived passages and 0 new sources. The 38 prerequisite lists and three rewraps add no source exposition or reused material. Largest locator share not recounted; no layer was added, removed or reordered, so the previous arrangement assessment stands.

Research link: the endpoints are Huang's modular tensor category theorem for strongly rational VOAs and the Huang–Lepowsky–Zhang logarithmic tensor theory; 10.4 is the class of VOAs in which Creutzig–Gannon–Yang (2026 preprint) realise modular fusion categories of sl_N type. Rests on the README's summary and the paper read.

Scope: mainstream mathematics — the change adds one predicate, a conjunction of the standard notions simple, self-contragredient, rational, C₂-cofinite, which the README's refereed sources (Huang, J. Pure Appl. Algebra 100 (1995), J. Algebra 182 (1996), as its References give them) use; its name is from the arXiv preprint 2611.41450v2, read there, unpublished; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- none within the incremental scope; unchanged source statements were not re-certified.

## Source issues

- none

## For the human reviewers

- none
