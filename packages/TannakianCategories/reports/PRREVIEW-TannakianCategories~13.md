# Review of TannakianCategories (pull request #6890 at 236b41c)
**Verdict:** accepted

**Summary.** The incremental re-review finds no remaining defect in the 50 changed lines. The parse-error repair preserves the faithful-stalk statement and its hypotheses, and the supplier and carrier references resolve. No findings, small corrections or format notes remain; the folder is ready for human final approval.

## Previous findings

- R01 — repaired: `open TopologicalSpace in` precedes the docstring at Suggested.lean line 202; the theorem at line 207 elaborates with connectedness, the point and the field retained.
- C01 — repaired: the Needs line of §6.1, README line 822, now cites ReductiveGroups Layer 1, which supplies the stated comparisons.
- C02 — repaired: the description now reports successful elaboration and identifies the two aliases, two definitions and faithful-stalk theorem added to Suggested.lean.
- N01 — repaired: README lines 774–776 and 915–917 name all four carriers; the corrected tensor and local-constancy declarations have their native namespaces.
- N02 — repaired: the changed paragraphs describe the native comparisons and the constructions of §§6.1–6.3 directly, including the corresponding Lean docstrings.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.1 aliases for all/finite point representations | `H=k`; `V=k`, `V=⊕ℕ k` | Both actions are identity; dimensions are 1 and infinite. Only the first object belongs to the finite subcategory. | Native carriers agree | README names added |
| §6.1 native tensor comparison and contragredient | `G_m/ℚ`, weights 2 and 3, point 2 | Tensor action: `4·8=32=2⁵`; dual weight −2: `1/4`; evaluation factor `4·(1/4)=1`. | Conventions agree | Namespace corrected |
| §6.1 exact forgetful functor | trivial group; `diag(1,0):k²→k²` | Comodule kernel/cokernel and underlying vector-space kernel/cokernel both have dimension 1. | Flatness automatic over field | Prose clarified |
| §6.2 finite-stage coaction/intertwiner comparisons | constant one-stage system `H=k`; zero and identity maps | Both coactions send `v` to `v⊗1`; intertwiner equations give respectively `0=0` and `v⊗1=v⊗1`. | Matches native statements | Prose clarified |
| §6.3 property and full subcategory | discrete `ℕ`, fibre `kⁿ` at `n`; constant infinite-dimensional fibre | First property true with ranks `0,1,2,…`; second false. On one point, `Hom(k²,k³)=Mat₃×₂(k)`. | Local finiteness; all morphisms retained | README names added |
| §6.3 native tensor/kernel/cokernel closure | constant fibres `k²,k³`; map `diag(1,0)` | Tensor fibre dimension `2·3=6`; kernel and cokernel dimensions `1=1` on both sheaf and stalk sides. | Qualified APIs agree | Namespaces corrected |
| §6.3 `stalk_faithful` | singleton; connected space; discrete two-point negative control | Singleton: `M↦M` on matrices; connected zero locus is empty or all; two points: `(0,id)` maps to `0` at first. | Faithful under retained hypotheses | Parse repair only |

Rows for untouched statements stand as in the previous review of `1f091b8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1 | ReductiveGroups Layer 1 | yes, README line 1464 on main | yes | Point/comodule transport, tensor/dual comparisons and finite-subcomodule union; native dictionary consumed. |
| §6.2 | JetSchemesAndArcSpaces §1.1 | yes, README line 167 on main | yes | Jet algebra, universal property and finite presentation. |
| §6.2 | JetSchemesAndArcSpaces §1.4 | yes, README line 278 on main | yes | Truncations and constant jets. |
| §6.2 | JetSchemesAndArcSpaces §1.5 | yes, README line 308 on main | yes | Arc algebra as colimit; points in power series. |
| §6.2 | JetSchemesAndArcSpaces §3.2 | yes, README line 441 on main | yes | Formally smooth truncations. |
| §6.2 | JetSchemesAndArcSpaces §5.1 | yes, README line 619 on main | yes | Jet groups, Hopf structure and homomorphic truncations. |
| §6.2 | JetSchemesAndArcSpaces §5.2 | yes, README line 642 on main | yes | Surjectivity on affine test schemes for smooth groups. |

- Source locators reopened: 5 across 2 sources — MilneAGS VIII Example 2.1, p.113, and Proposition 6.1, pp.118–120; EGNO Examples 2.3.5, p.27, 2.3.13, p.29, and 5.1.4, p.91. The seeded §6.3 is covered; the other seeded sections are untouched.
- Native declarations checked: representation equivalences and finite carrier in `TauCeti/Algebra/AlgebraicGroup/Representation/Comodule/Equivalence.lean`; tensor at `Comodule/TensorProduct.lean:116`, dual at `Comodule/Dual.lean:69`, exactness at `TauCeti/Algebra/Coalgebra/Comodule/Abelian.lean:44`; descent at `Comodule/DirectLimit.lean:62`, 113, 134; local constancy at `TauCeti/CategoryTheory/Sites/LocallyConstant/Basic.lean:101`, tensor at `Tensor.lean:101`, kernels/cokernels at `Module.lean:250`, 268.
- Signatures: all 10 declarations checked with `#check @name`; no needed binder is lost. Both tensor-category signatures retain all nine categorical instances flagged by the signature heuristic; `stalk_faithful` retains `[ConnectedSpace X]`, `x : X` and `[Field k]`.
- Cross-roadmap citations: 7 resolved against main, as tabulated; no changed ownership claim. The previous one-tactic assessment stands because no theorem type or body changed.
- Automatic checks: all passed, including the targeted build, dependency, section and supplier-gap checks. Independent elaboration succeeds with exactly five `sorry` warnings; the signature probe also succeeds.
- Independent dependency output: `depcheck: 62 roadmaps, 223 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against 65685a00fc51 (CYCLE, UNRESOLVED and HELD block)`.
- Record and description: all 22 old numbered sections, six old layers and conventions are byte-identical to main; the 33 editorial classifications change no existing requirement. No outside-folder change except the authorized fingerprint record; the updated title and description match this head.

Overlap check: read NonsymmetricTannakaReconstruction, FunctorOfPoints, StackPointsAndResidualGerbes, ReductiveGroups and JetSchemesAndArcSpaces on main. Reconstruction remains NonsymmetricTannakaReconstruction's; the point/comodule dictionary is native Tau Ceti with ReductiveGroups Layer 1's scheme transport; jet/arc objects remain JetSchemesAndArcSpaces'. No new shared object is introduced. The previous open-roadmap audit stands; searching the added carrier names finds only this roadmap.

Source independence: changed passages only; 6 prose passages compared with 2 sources (MilneAGS and EGNO), with native-API descriptions also compared with pinned Tau Ceti; no borrowed expression found. No new source or locator, and no layer added, removed or reordered since `1f091b8`; its arrangement assessment stands (Layer 6: EGNO, 3 of 8 locators; independent).

Research link: The roadmap is the general Tannakian theory of Deligne, *Catégories tannakiennes* (1990) and Deligne–Milne (1982), with the internal characterisations of Deligne and of Coulembier–Etingof–Ostrik (2023); Layer 6 adds the standard examples of EGNO (2015), Examples 2.3.5, 2.3.13 and 5.1.4. Rests on the README's summary and references and on EGNO as read.

Scope: mainstream mathematics — Layer 6 states textbook material: Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*, American Mathematical Society, 2015 (AMS notice read in the authors' final version); Milne, *Algebraic Groups*, Cambridge University Press, 2017 (venue not opened), beside Milne's 2012 course notes (author's page, unrefereed). No source is the pull request author's.

## Not verifiable

- The historical CI run named in the description was not inspected; the claimed present-head elaboration result was independently reproduced.
- The previous limits for Milne's 2017 book, SGA 4 Exposé IX §2 and Stacks Project §59.64 remain; their citations are unchanged and were not reopened.

## Source issues

- **Misprint** in MilneAGS at Chapter VIII, Example 2.1, p.113: the source says that addition of parameters gives addition of their action operators; it should be composition of the operators; affects nothing.
- **Error** in EGNO at Example 5.1.4, p.91: the source says that Hausdorffness gives the local-system/fundamental-group representation identification; it should include suitable local topology hypotheses, for example local path-connectedness and semilocal simple-connectedness; affects nothing.

## For the human reviewers

- none
