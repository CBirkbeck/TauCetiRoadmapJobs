# Review of ModularRepresentationSemisimplification (pull request #7046 at f4d2ef8)
**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs introduce no new defect. Unit 2.2 now consumes the pinned Tau Ceti factor-set and extension declarations, 2.1 constructs the componentwise symmetry on the product that Layers 2–3 use, and 3.2 cites the block sections it relies on. One small correction (a library name with the wrong namespace), not blocking; the two questions for the human reviewers stand, with one more on a mirror the description names.

## C01 — The extension pullback is `GroupExtension.pullback`, not `TauCeti.GroupExtension.pullback`

Unit 2.2 (the paragraph on the Tau Ceti declarations and its `*Needs:*` line) and the `### From Tau Ceti` contract name `TauCeti.GroupExtension.pullback`. At the pin, `TauCeti/GroupTheory/GroupExtension/Pullback.lean` opens `namespace GroupExtension` at the root, with no enclosing `namespace TauCeti`, and its own docstring calls the declaration `GroupExtension.pullback`; a reader who searches for the name as written finds nothing. The other nine names are as written (`TauCeti.FactorSet…` and `TauCeti.GroupExtension.nonempty_equiv_iff_cohomologyClass_factorSet_eq` do sit under `namespace TauCeti`). Write `GroupExtension.pullback` in the three places; the file path is already right.

## Previous findings

- R01 — repaired: "Use the pinned `TauCeti.FactorSet` and `TauCeti.FactorSet.Extension` with `M=Multiplicative (ZMod 2)` and trivial coefficient action … the new targets here are their comparison with coherent symmetric tensor actions, the canonical class and its nontriviality." One name is misspelt (C01).
- R02 — repaired: "equip the monoidal product of PivotalSpherical §6.4 with componentwise symmetry … Prove naturality, both hexagon identities, the unit compatibility and that the symmetry composed with its reverse is the identity"; listed on the `*Needs:*` lines of 2.3 and 3.1.
- R03 — repaired: "use the block partition, principal block and defect of RepresentationTheory/ModularCharactersAndBlocks §§4.2, 4.3 and 6.2", also on the `*Needs:*` line of 3.2 and in the supplier contracts.
- C01 — repaired: "Consume … the Karoubian quotient … from `DeligneInterpolationCategories` §4.1. Consume the surviving-label comparison and abelian-envelope recognition from `DeligneAbelianEnvelopesAndTensorIdeals` §§0.3 and 4.4."
- C02 — repaired as a stated choice: "The `IsAlgClosed k` binder in the Suggested `res_negligible` signature is an explicit scope choice … not a claimed necessary condition of trace preservation."
- N01 — repaired: "The Layer 0 vertex, Sylow-vertex and Green theorems below are explicit statements."
- N02 — repaired: "criterion of TensorCategorySemisimplificationFunctoriality §4.3 ([EO] Corollary 3.23)".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 componentwise symmetry on `C⊠D` ([EGNO] Def. 8.1.1, 8.1.12, Ex. 8.2.2, pp. 195, 197) | `Supervec⊠Supervec`; `Vec⊠Vec`; one-factor flip as wrong model | `(Π⊠Π,Π⊠Π)`: `(−1)(−1)=+1`; `(Π⊠1,Π⊠1)`: `−1`; `(c⊠c′)²=c²⊠c′²=id`; `Vec⊠Vec`: plain flip | symmetric; hexagons hold componentwise; factors of 2.1, 2.3, 3.1 are finite split semisimple | none |
| 2.2 factor-set law from the pinned declarations | `M=Multiplicative (ZMod 2)`, trivial action; `L=C₂`, `c(t,t)=1` and `c=0` | `⟨a,g⟩⟨b,h⟩=⟨a·g•b·α(g,h),gh⟩` reads `(a+b+c(g,h),gh)`; `(0,t)²=(1,1)`, group `ℤ/4`; `c=0`: `ℤ/2×ℤ/2` | law as the README writes it; `comap` hypothesis `g•m=f g•m` holds for two trivial actions | C01 (name only) |
| 1.1 `res_negligible`, scope sentence | transfer `T(h)=Σ_{g∈G/N} g h g⁻¹`; `G=ℤ/p`, `H=1` | `trace(T(h)f)=[G:N]·trace(hf)`; identity of `k[ℤ/p]`: trace `p=0` over `G`, `1≠0` after restriction to `1` | true over any field with `[G:N]≠0`; the README now says the binder is a choice | none |
| 3.1 index criterion ([EO] Cor. 3.23) | `p=3,n=2`; `p=5,n=1`; Lucas | `C(5,2)=10≡1 (3)`; `C(6,1)=6≡1 (5)`; `C(p+n,n)≡C(1,0)C(n,n)=1` | `d≠0`, the hypothesis of Cor. 3.23 (EO line 606) | none |
| 3.2 block notions (ModularCharactersAndBlocks §§4.2, 4.3, 6.2) | `S₃`, `p=3`; `S₅`, `p=5` | `S₃`: one block, defect 1, simples trivial and sign (`p−1=2`); `S₅`: five hooks in the principal block, `(3,2)`, `(2,2,1)` of dimension `5=0` in `k`, defect 0 | consistent with the cited defect-zero criterion (matrix algebra, projective simple) | none |
| 4.1 attribution of the quotient | the two Deligne roadmaps as they are | DeligneInterpolationCategories §4.1 forms the negligible ideal and the quotient equivalence; DeligneAbelianEnvelopesAndTensorIdeals §0.3 consumes it and identifies surviving objects | sentence and contract now name the owner | none |

The rows for the untouched statements stand as in the previous review, of `0d8c3ed`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | QuantumGroupsAtRootsOfUnity §9.1 | yes, main | yes | unchanged line; negligible ideal |
| 1.1 | TensorCategorySemisimplificationFunctoriality §4.3 | yes, open head | yes | restriction along an involutive Hopf subalgebra, closed field |
| 2.1 | QuantumGroupsAtRootsOfUnity §§9.1–9.2 | yes, main | yes | unchanged line |
| 2.1, 2.3, 3.1 | PivotalSpherical §6.4 | yes, main | yes | product, universal property, componentwise tensor product; the symmetry is now a target of 2.1 |
| 3.1 | TensorCategorySemisimplificationFunctoriality §4.3 | yes, open head | yes | index `C(p+n,n)≠0` |
| 3.2 | ModularCharactersAndBlocks §§4.2, 4.3 and 6.2 | yes, main | yes | nested under RepresentationTheory; block partition; principal block; defect groups, `blockDefect`, defect-zero bullet over a splitting field |
| 4.1 | DeligneInterpolationCategories §4.1 | yes, main | yes | negligible ideal and quotient equivalence, characteristic 0 |
| 4.1 | DeligneAbelianEnvelopesAndTensorIdeals §§0.3 and 4.4 | yes, open head | yes | surviving labels; abelian-envelope recognition |
| 4.1 | TannakianCategories §4.4 | yes, main | yes | unchanged line |

- Source locators checked against the text: 3 new in [EGNO] (Definition 8.1.1 on printed p. 195; Definition 8.1.12 and Example 8.2.2, characteristic ≠ 2, on p. 197) and 2 in [EO] (Corollaries 3.22 and 3.23, inside §3.3; EO lines 594 and 606).
- Library declarations opened at the pin: `TauCeti.FactorSet`, `FactorSet.Extension`, `FactorSet.comap`, `FactorSet.comapExtension` (`TauCeti/GroupTheory/GroupExtension/Of/FactorSet.lean`); `FactorSet.cohomologyClass`, `cohomologyClass_eq_iff`, `cohomologyClassEquiv`, `GroupExtension.nonempty_equiv_iff_cohomologyClass_factorSet_eq` (`Cohomology.lean`); `FactorSet.cohomologyClass_comap` (`Cohomology/Comap.lean`); `GroupExtension.pullback` (`Pullback.lean`, root namespace).
- Cross-roadmap citations resolved: 9 (table). Dependency check: `depcheck: 80 roadmaps, 294 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Section check output: `UNRESOLVED: TauCetiRoadmap/ModularRepresentationSemisimplification/README.md:491: DeligneInterpolationCategories §4.1: no roadmap has that name`; `sections: 1 finding(s) against 416961bb7958` (set aside below).
- Elaboration of `Suggested.lean` at this head: six `sorry` warnings and nothing else. The diff changes docstrings only, so the 12 elaborated types and the one-tactic probe of the previous review stand.
- The pull request's text against this head: the suppliers it names (Tau Ceti factor-set declarations, PivotalSpherical §6.4, ModularCharactersAndBlocks §§4.2, 4.3, 6.2, DeligneInterpolationCategories §4.1) are those of the README; thirteen units, five layers, six sorried theorems as stated. No sentence contradicted.
- Filed text: none found.

Overlap check: read TensorCategorySemisimplificationFunctoriality, DeligneAbelianEnvelopesAndTensorIdeals, DeligneInterpolationCategories (the list of closest roadmaps by results is empty); nothing shared: the quotient of `Rep̲(S_n)` and index descent are cited, and the componentwise symmetry on the product in characteristic `p` is stated in no other roadmap (PivotalSpherical §6.4 states no braiding; BraidedFusionAndModularData works in characteristic zero).

Source independence: changed passages only: 4 passages compared with 2 sources ([EGNO] §§8.1–8.2 for the symmetry paragraph of 2.1; [EO] §3.3 and §4.4 for 3.1 and 3.2) and the 2.2 paragraph with the Tau Ceti docstrings, none shared beyond formulas; no layer added, removed or reordered, so the arrangement was not compared again. [A] and [G] could not be read.

Research link: The headline targets are Theorem 4.2 and Corollaries 4.3–4.14 of Etingof–Ostrik (arXiv 2018), which compute semisimplifications of modular representation categories by Green correspondence (Green 1959; Alperin 1986) and apply them to Deligne's categories through Harman (2016) and to Ostrik's Verlinde category (2015); rests on the README's sources and on EO §4, [O] §3 as read.

Scope: mainstream mathematics — headline targets are in Etingof–Ostrik, "On Semisimplification of Tensor Categories", in Representation Theory and Algebraic Geometry, Trends in Mathematics, Springer/Birkhäuser (Crossref DOI 10.1007/978-3-030-82007-7_1, verified); Layer 0 is in Green, Math. Z. 70 (1959) and Alperin, CUP (venues as cited; texts not read). Authors differ from the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [A] Alperin, *Local Representation Theory*, Chapter III, and [G] Green 1959, Theorem 9: no legal copy read; their locators are untouched by this change and were checked only as Etingof–Ostrik relay them.

Automatic checks set aside as false positives: the section check reported the citation of DeligneInterpolationCategories §4.1 on the `*Needs:*` line of 4.1 as naming no roadmap; the roadmap is on main, its heading "4.1 Integer and super specializations" states the quotient equivalence, and the check read the tree at the branch's merge base, which predates it, so the line clears when main is merged into the branch. The rule against a theorem concluding `Nonempty (X ≅ X')` flagged `green_injective`; the statement is injectivity on isomorphism classes, for which no canonical map exists, so `Nonempty` is the mathematics.

## Source issues

- none

## For the human reviewers

- Arrangement: 23 of 41 bracketed citations are of one article and Layers 2–4 have the scope of its §§4.3–4.5 (`TauCetiRoadmap/ModularRepresentationSemisimplification/README.md`); the previous review judged the order forced by the dependencies and raised no finding. Confirm or not.
- Licence: the description says a "historical third-party extraction-license question" remains for human review; this review read the arXiv texts and the author's copy of [EGNO] directly, and did not examine that earlier copy's status.
- Licence: the description says the author's comparison of [EO] read its TeX from a third-party GitHub mirror (`litlfred/qou`); this review checked Corollaries 3.22–3.23 against the arXiv text instead.
