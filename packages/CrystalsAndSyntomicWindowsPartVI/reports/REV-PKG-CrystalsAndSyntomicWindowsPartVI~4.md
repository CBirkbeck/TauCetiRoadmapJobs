<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48297#issuecomment-8146757808 -->
Review (codex) of 7d26471

Verdict: accepted

**Source independence:** 13 passage groups compared with 3 readable sources; no copied prose found. Largest share OAI26lib, 8 of 15 locator groups. Its folder/declaration organisation and OAI26TCD's contents were compared: independent mathematical layers, with their common order forced by the stated dependencies. KT03 remains uncertified.

**Research link:** OpenAI (2026), OAI26lib `SyntomicCohomology/Comparison.lean`, places this comparison in its formal function-field BSD route in place of the syntomic step associated with Kato–Trihan (2003). OAI26TCD §1.1 and reference [39] connect that route to the rank and leading-coefficient formulas under finiteness of one primary part of Ш.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments,” covers the non-refereed OpenAI collection's publication, personal-mathematics and importance tests. Its subject is arithmetic geometry and function-field BSD; the cited comparison and central notions were located in that collection. Native homological algebra, étale sites and ind-étale algebras supply its lowest rung.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The previous finding is repaired: the zero-exponent Check now distinguishes module coefficients from point groups. The eight sampled sections, headline signatures, supplier citations and filed specification pass this review, with no findings, small corrections or format notes. Lean elaboration succeeds with only the seven intended `sorry` warnings; the dependency and section checks pass.

## Verified sound

All eight sampled sections, their statements, routes and Checks were read, with the acceptance file, manifests and seven sections of the filed text. The tables record 32 computed adversarial cases and 42 external prerequisite citations. The preceding review's unchanged adversarial rows were used only where they supplied computed values; the sample and the repaired passage were checked again. No maintainer notes were supplied. No source entry or package source file was changed.

### Previous finding and repair verification

| earlier finding | disposition | repaired passage and independent check |
|---|---|---|
| F01 (called R01 in the previous table), zero module coefficients confused with zero point groups | repaired | The Check of 3.6, README lines 1121–1124, now says “the module coefficient system of (a), the total complex of `mFile(m, n, j)` and `Slot(I, n, j)` are `0`” and “the point coefficients of (c), `X ↦ A(X.r)`, do not depend on `n` and need not vanish.” At `n=0`, `T/p⁰=T/T=0`; at `I=∅`, each coefficient function group has one element. Their sheaves, additive Godement complexes, total complexes and slots are zero. For the constant curve `E:y²+y=x³` over `𝔽₂`, the distinct points `O,(0,0),(0,1)` survive over the geometric Laurent ring, regardless of `n`. |

The repair changed just this Check. Its conclusion about 3.6(b)(i) at `j=0` is also correct: when the entire module complex is zero, it is concentrated in any degree. The elliptic witness is smooth: the affine partial derivative in `y` is `1`, and the derivative in the homogenising variable at `[0:1:0]` is `1`.

The same pattern was sought in every other zero/empty-index assertion. The other Check at README 1117 correctly requires `n>0` and `I` nonempty for its nonzero constant class. In 2.4 at `n=0`, `M̄=0` and `Q̄=A`, so the lift is inverse to the point map; this does not assert `A=0`. In 3.6(d), an empty window compares to a complex only when that complex is acyclic. In 3.7, the zero-group example does have zero point coefficients. No recurrence was found.

The earlier repairs were also retained and checked: README 318–324 correctly says that the two connecting-map signs cancel; lines 795–798 require `(pⁿ−1)a≠0` to distinguish multiplication by `pⁿ` from the identity; and line 1117 retains both hypotheses for the nonzero depth-zero class. The computations appear below. The settled earlier C03 concerning final family-supplier texts is not re-raised: the mathematical specifications remain readable, and NeronModelsAndHeights now also has an open supplying text. The remaining limitation is recorded under Not verifiable.

### Acceptance file, signatures and padding

The pins are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Running `lake env lean` on the package's `Suggested.lean` from the content checkout exited 0, with exactly seven `declaration uses sorry` warnings at lines 158, 170, 177, 200, 217, 239 and 316, and no errors. Required imported object files were present. No `set_option`, admitted data, free placeholder proposition, imported roadmap module or computational algorithm occurs.

A separate copy containing the padding probes and `#check @name` for all 21 declarations elaborated successfully. All 14 definitions/structures have real bodies. All seven theorem types retain their required binders, including both short exactness assumptions and both endpoint goodness assumptions for the cup theorem; the degree and positivity equations; the cohomological concentration and differential compatibility in the shift theorem; and primality, coordinate-base data, the original Euler lift and ind-étaleness for existence. No signature change is needed. The README accounts for all 21 own names.

Each of the seven admitted theorems was tested with `fail_if_success (solve | simp)`, and similarly with `rfl` and `infer_instance`, before its retained `sorry`. The copy elaborated, so none of those tactics closed any of the seven goals. The candidate library statements were then compared with the target carriers: connecting-map naturality, generic homology maps, closure-under-extensions interfaces and étale base change do not themselves prove these conclusions with one `exact`. No theorem merely computes a Check or a boundary value.

| headline | acceptance-test disposition |
|---|---|
| Frame cup and unsigned connecting-map compatibility, 0.8(b) | `Frame.cup_comp_δ`, with real `Frame.cupMod` and `Frame.cup` definitions; short exactness on both components and goodness/positivity retained. |
| Goodness criterion and two out of three, 0.8(c)–(e) | `Frame.good_iff`, `Frame.good_two_out_of_three`, `pointFrame_good_iff`; arbitrary abelian category, as in the README. |
| Exchange and shifted comparison of fibres, 0.8(f), used by 3.7 | `fibre_matches_of_shortExact`, `fibre_matches_shift`; all endomorphism compatibility and concentration assumptions retained. |
| Ind-étale existence of Euler lifts, 2.2(h) | `EulerLift.exists_indEtale`, on native rings and ind-étale algebras, with the coordinate-base hypothesis. |
| Local syntomic resolution, 2.4(e) | Named in the module docstring as not statable: cocycle universal vector extension and package lift torsor are missing constructions at the pins. |
| Module window and rule, 3.6(b) | Named as not statable: coefficient-system sheaf and dossier total complex are missing constructions. |
| Syntomic window comparison, 3.7(e),(g) | Named as not statable: models, packages, and strictly functorial small-étale Godement complexes are missing. Native abelian schemes and weak completions do exist but do not supply these constructions. No stand-in is substituted. |

The file itself is the native-carrier statement probe for every statable headline. The omitted headlines cannot be completed by adding a few simple definitions: their missing torsor, sheaf and resolution constructions are themselves roadmap targets. No additional import from an unmerged roadmap was used to disguise this limitation.

### Adversarial calculations

Here `δ` is the fibre connecting map and `∂` a short-exact-sequence connecting map. The table covers the sample, every admitted theorem, the headline comparisons and the changed passages. The calculations are tests and sign witnesses, not substitutes for the stated general proof routes.

| statement | instances tried | values computed on both sides | result | change |
|---|---|---|---|---|
| 0.8(a), relative coordinates | native cocone, components `(x,y′)` and `y=−y′` | native differential `(dx,−fx−dy′)` becomes `(dx,fx−dy)` | agrees with README | none |
| 0.8(a), `fibreδ` | `0 → ℤ[0]`; identity map | first case `H⁰=ℤ`, `H¹(fibre)=ℤ`, `δ(1)=−1`; identity fibre has `H=0`, hence `δ=0` | correct normalisation | none |
| 0.8(a), anticommutation and sign Check | lift `b` with `db=e`; uniform `δ′=−δ` | `∂δ[c]=[(0,e)]`, `δ∂[c]=[(0,−e)]`; after negation `∂δ′=−δ′∂` still | repaired Check is correct | none |
| 0.8(a), interchange of two fibres | four coordinates | differentials `(dx,nx−dx′,ux−dy,ux′−ny+dy′)` and `(dx,ux−dy,nx−dx′,ny−ux′+dy″)` agree after exchanging the middle coordinates and putting `y″=−y′` | correct | none |
| 0.8(b), cup definitions | `n=1`; point frame `(ℚ,ℚ,id,id)` | `H(ar ⫽ 1)=0`, so cupMod and cup are `0`; for the point frame `H²(W ⫽ n)=ℚ/nℚ=0`, again both `0` | correct degeneracies | none |
| 0.8(b), `Frame.cup_comp_δ` | two connecting maps; split exact sequence; `i=0` | sign `(-1)²=+1`; uniformly reversing both gives `(-δ₂)(-δ₁)=δ₂δ₁`; split sequence gives `∂cup=cup∂=0`; degrees `i′=1,j=2,j′=3` agree | theorem and repaired Check agree | none |
| 0.8(c),(e), goodness and point criterion | `r=φ=id` on `ℤ`, `ℚ`, `ℤ/ℓ`; `r=0,φ=id` on `ℚ` | cohomology of fibre of `hs`: respectively `(0,0,ℤ)`, `(0,0,ℚ)`, `(0,0,ℤ/ℓ)`, `(ℚ,ℚ,ℚ)`; cokernels of multiplication by `2`, `2`, `ℓ`, `2` respectively `ℤ/2`, `0`, `ℤ/ℓ`, `0` | false/true/false/true on both criteria | none |
| 0.8(d), two out of three | split rational point frames; zero endpoints | cohomology of `fibre hs` is `ℚ`, `ℚ²`, `ℚ` in degree 2; all `n>0` act invertibly. Zero endpoints give `0,0,0` | consistent; general proof uses closure under kernels, cokernels and extensions | none |
| 0.8(f)(i), exchange of fibres | `A=T=2ℤ ⊂ Q=ℤ`, quotients `Z=P=ℤ/2`, all in degree zero, identity endomorphisms | both cross-maps `2ℤ → ℤ/2` are zero; both fibres have `H⁰=2ℤ`, `H¹=ℤ/2`, endomorphisms identity. Split `Q=A⊕T` gives identity cross-maps and both fibres acyclic | both sides match | none |
| 0.8(f)(ii), shift | `T=0`; `Z=2ℤ`, `M=ℤ`, `B=ℤ/2`, each concentrated in degree 1 | fibre of `0→Z` has `H²=2ℤ`; three-term complex `0→ℤ→ℤ/2` has `H¹=2ℤ`; all other groups zero | shift is `i−1`, not `i+1` | none |
| 1.1 frames and cospans | `A=0`; `D=0`; `D=L,inc=id` | zero group gives all complexes `0`; `D=0` gives `tot=C`; `D=L` gives kernel isomorphic to `U` and quotient fibre of identity with `H=0` | correct | none |
| 1.1(j), boundary | `0→ℤ`, `id_ℤ`, `ℤ→0` | `∂(1)=[(0,1)]`, `δ(1)=[(0,−1)]`, hence `−∂(1)=δ(1)` | correct one-δ sign | none |
| 2.2, Euler derivation | `p=2,3`, exponents `i=−1,0,1`; end infinity | `δσ(T^i)=pi T^(pi)=pσδ(T^i)`; `δ∞(t⁻¹)=t⁻¹=ι∞(δT)`. Ordinary `d/dT` instead gives `pT^(p−1)` versus `p` | Euler normalisation and infinity sign necessary | none |
| 2.2, unit p-basis | Laurent coordinate `t`; proposed coordinate `1` over `𝔽_p`; zero ring | exponent residues modulo `p` give unique Laurent decomposition; at `t=1` the `p` components collapse to their sum, e.g. `(1,−1,0,…)↦0`; zero ring gives singleton-to-singleton bijection | excludes wrong non-coordinate; allows zero algebra | none |
| 2.2(h), ind-étale lifting and regularity | identity algebra; zero algebra; completion sequence with `px=0` | identity uses the original lift; zero algebra uses zero lift; at level `m`, `p x̃_m∈p^mT` gives `x̃_m∈p^(m−1)T`, hence `x_(m−1)=0` at every level | no finite-type restriction or hidden nonzero-ring assumption needed | none |
| 2.3(a),(d), lift and transition | split `Q=M⊕A`, `p=2`, `n=1,2` | `liftP_n(1)=(0,2)`, reduction of `liftP_(n+1)(1)=(0,4)=2·liftP_n(1)`; both point/lift composites are multiplication by `2^n` | transition has factor `p` | none |
| 2.3(b),(c), square and weights | identity square; one Lie and one vector coordinate | pair `1↦(1,1)`, difference `(1,1)↦1−1=0`; plus variant gives `2` over `ℤ`. `D=diag(p,1)`, `E=diag(1,p)`, `DE=diag(p,p)` | signs and complementary weights fixed | none |
| 2.4(d), upgrade to powers | `F=0,G=ℤ,H=ℤ/p`; also `n=0` | base implication for `p z=g y` forces `y∈pℤ`; with `p=2,y=2,n=2`, conclusion would require `4w=2`, impossible. At `n=0`, `w=y,x=0` works | injectivity of `p` on `H` is necessary and is stated | none |
| 2.4(e), boundary resolution | `n=0`; zero abelian scheme, `p=2,n=1` | first case `M̄=0,Q̄=A`, `liftP=point̄⁻¹`; second case all groups zero, `2·id_0=id_0=0` | resolution and repaired inequality agree | none |
| 3.5(a),(b), validity | global sections with an extra `ℤ`; constant presheaf `ℤ/p` | extra element `(0,1)` has zero germ; on a two-point chart the sheaf gives `(ℤ/p)²` whereas the presheaf gives `ℤ/p`; on the empty chart sheaf group is `0` | negative controls reject both wrong models | none |
| 3.5(a), QC acyclicity | `Spec 𝔽_p`, constant `ℤ/p` versus additive structure sheaf | `H¹_et(ℤ/p)=Hom_cont(Ẑ,ℤ/p)=ℤ/p`, while affine QC `H¹_et(O)=0` | arbitrary abelian sheaves cannot replace QC | none |
| 3.5(d), exactness of dossiers | split coefficient sequence and split deep sequence | stalk and deep groups `U→U⊕V→V`; kernels `U`, cokernels `0`; finite products have the same kernels/cokernels | exactness requires both coefficient and deep conditions | none |
| 3.6(b), depth-one window | `n=1,j=1` in one coordinate | window indices `{0}`, group `k`; `(a,b)↦a₀−b₀`, kernel consists of equal constants modulo the two tails | stated window convention correct | none |
| 3.6 depth-zero Check | `n=0`; `I=∅`; repaired `n=1,I≠∅` | first two cases `H⁰=0` and displayed class `0`; repaired coordinate has differential `(0,0)` and nonzero class `1∈k` | repaired nonzero assertion has both hypotheses | none |
| 3.6(b)(v), coefficient rule | `p=2,n=1,j=2,P=−T,D=0` | pairs with `l−2l′=1`: `(−1,−1),(1,0)`; rule gives `(x₋₁²,0,x₀²)`, direct multiplication `Tσ` gives the same after discarding exponent `3` | arithmetic, not inverse, Frobenius in the rule | none |
| 3.6(d), comparison carrier | `I=∅` | all three slots zero; comparison holds precisely when all `Hⁱ(X)=0` | not an unconditional comparison of arbitrary complexes | none |
| 3.7(a)–(c), deep surjectivity | `(y,b)` in kernel of difference; lift `q` with `d̄q=y` | `bot̄(θ̄q−b)=∇̄y−bot̄b=0`; tail injectivity gives `θ̄q−b=0`; without injectivity an arbitrary nonzero kernel element remains | the required tail field is present | none |
| 3.7(f), bound | `(a,b,n)=(0,1,1),(0,0,1),(1,1,2)` at `j=Cn` | `(C,j,⌊j/2⌋)=(4,4,2),(2,2,1),(5,10,5)`; lower bounds `(an,bn)=(0,1),(0,0),(2,2)` all met. `C=1,a=0,b=1,n=1` permits bottom depth `0<1` | `a+2b+2` supplies all four inequalities | none |
| 3.7(e),(g), quantifiers and shift | any tail condition at the same `n,j`; zero group | bound depends only on package support, not `d`; zero group yields three zero slots and zero Selmer cohomology. Nonzero fibre calculation above gives degrees `1,2,3` versus `0,1,2` | geometric tail only, one-degree shift and order of quantifiers agree | none |
| 3.6, repaired zero-exponent Check | `p=2`, constant elliptic curve `E: y²+y=x³`, global Euler lift, `n=0` | `W₀=0`, `M̄=0`, `tot(mFile)=0`, `Slot=0`; `points(E)(X)=E(S)` still contains `O,(0,0),(0,1)` | exactly the repaired distinction; at `j=0` the zero module complex is still concentrated in degree 1 | none |
| 2.4(e), repaired pointwise criterion | `p=2,n=2`, `a∈ℤ/3`; infinite-order `a` | `4a=a` iff `3a=0`; for infinite-order `a`, `3a≠0` and `4a≠a` | correctly qualified | none |
| 3.6, arithmetic versus inverse Frobenius | `p=2`, `α∈𝔽₈`, `α³=α+1` | `a_W(α)=α²`, `φ_W(α)=α⁴=α²+α`; they differ since `α≠0` | the two conventions are distinguished | none |


The definitions of probes exclude nonregular `p` and require the reduction and commutation laws; the Euler-lift definition additionally fixes the coordinate and its derivation, excluding the ordinary derivative and arbitrary Frobenius lifts. The nonabelian test groups `S₃` and `Q₈` are outside the abelian-group carriers, not silent cases of the claims. A nonreduced characteristic-`p` ring with nonzero `ε` and `εᵖ=0` fails the unit-`p`-basis uniqueness condition: the coefficient choices `0` and `ε` already give the same zero expansion. An inverse Frobenius in the matrix rule fails the displayed `𝔽₈` calculation. No denominator without a nonvanishing hypothesis or natural-number subtraction masquerading as a signed index was found; window indices and shifts are integers.

### Source verification

OAI26lib was read as source text at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. All its cited files remain under the same lifetime manifest key. The following locators and their hypotheses were opened; the source's universe-zero concrete complexes are distinguished from this package's native abelian-category generalisations.

| sampled section | source opened at locator | comparison with the package |
|---|---|---|
| 0.8 | OAI26lib `SelmerComplexes/Frame.lean`: `Frame`, `Good`, `cupMod`, `cup`; `FrameAPI.lean`: `ShortExact.δ_cupMod`, `ShortExact.δ_cup`, lines 106–125; `FrameSingle.lean`: `good_point`, lines 47–51; Stacks, Definition 13.9.1, tag 014E (Stacks lines 1441–1449) | two fibre maps, positive cup sign and the three point-frame conditions agree. General abelian-category goodness and exchange statements are justified by the written native homological-algebra routes, not attributed verbatim to the concrete source development. The repaired sign Check agrees with the two connecting maps. |
| 1.1 | OAI26lib `SelmerComplexes/Cospan.lean`: `Bank`, `Cospan`, `toTot`, short exactness; `Pocket.lean`: `Pocket`, `bank`, exactness; `Low.lean`: `Low`, `boundary`, lines 100–108 | source and target of each restriction and condition map agree; short exactness requires local as well as global terms; the negative boundary sign agrees. OAI26TCD Definition 13.6, p. 65 (lines 3215–3225), concerns its Weil cohomology/character construction, which the README calls a counterpart rather than an identification. |
| 2.2 | OAI26lib `SyntomicCohomology/Probe.lean`: `Probe`, `Map`, `Map.ext`; `EulerLift.lean`: `CoordBase`, `EulerLift`, `rel`, `Map`, `exists_of_lift`; `LiftExist.lean`: étale and stalk existence | regularity, completeness, reduction, unit p-basis, Euler derivation and compatibility all occur. Stalk existence in the source has integral-base-change input; 2.2(h) supplies the separate ind-étale route and does not falsely attribute that generalisation to the source theorem. |
| 2.3 | OAI26lib `SyntomicCohomology/Qbar.lean`: `insBar`, `pointBar`, `exact_pointBar`, `liftP`, `liftP_pointBar`, `pointBar_liftP`, `qdown`; `QSquare.lean`: square relation, top/left formulas, lift and transition; `ProbeMod.lean`: `H`, `F`, `ψ`, `PB`, `θtil`, `nab_d₁`, `nab_H` | exact quotient, both `pⁿ` composite formulas, transition factor, `D`, `E`, `V=PE`, minus sign in the difference and connection identity agree. Cartier clause (5) is used where the reduction of the connection is identified. |
| 2.4 | OAI26lib `SyntomicCohomology/ProbeExact.lean`: surjectivity, kernel and cycle-lifting statements; `ProbeResolution.lean`: `bot` surjectivity, lift injectivity and cycle lifting | strict henselianity, Cartier/Artin–Schreier, restricted Verschiebung and duality occur at the appropriate stages. The elementary upgrade explicitly retains injectivity of `p`. The repaired inequality is qualified by `(pⁿ−1)a≠0`; the exact sequence is unchanged. |
| 3.5 | OAI26lib `EtaleCohomology/EtPre.lean`: objects/stalks/germs, `Stalks`, `valid_ext`, `equiv`; `SyntomicCohomology/Coeff.lean`: coefficient systems, validity, sections; `Dossier.lean`: dossier, `SES`, `SES.tot`, `Hom.add_tot` | validity is an actual comparison with the sheaf of compatible germs. Extension validity uses the stated Euler lifts and stalk exactness. Dossier exactness includes deep subgroups, not just coefficient exactness. The private `tot_add` also exists in the cited file; it is not a bad locator. |
| 3.6 | OAI26lib `SyntomicCohomology/ModuleWindow.lean`: `concentrated` (182), `surj_δ` (187), `read` (190), `existsWindow` (214), `window_Φ`, `rule` (262); `PointCoeff.lean`: validity, `cmp`, commutation and quasi-isomorphism; `DworkTrace/WinCmp.lean`: `Slot`, `Rule`, `WinCmp`, lines 30–50 | positive depth is required for concentration; the window is characterised by the connecting map; the rule uses arithmetic Witt Frobenius whereas the induced endomorphism uses its inverse. The comparison asks only for existence of the other two square maps. The repaired zero-case commentary now agrees with both the module and point definitions. |
| 3.7 | OAI26lib `SyntomicCohomology/Tail.lean`: all nine `TailSide` fields; `SpanExact.lean`: `ses_diff`, `ses_pair`; `ComparisonStatement.lean`: `Comparison`, lines 27–37; `Comparison.lean`: rules and instance, lines 243–251; `Assembly/BirchSwinnertonDyer.lean`, lines 379–386 | the last tail field, bijectivity of bottom on tails and both deep surjections are present; the instance has the five stated inputs; its constant is `a+2*b+2`; `∃C, ∀n>0, ∀j≥Cn, ∀d` is preserved. The Assembly text applies the instance to five named inputs. |

Additional sampled locators were opened for the supporting definitions: `CospanLow.lean` (`low`, with injectivity, exactness and surjectivity); `EtPreRing.lean` (`restricts_of_ring`, `sections`); `EtPreOK.lean` (`OK.ext`, `OK.o`, `OK.vector`, the last with finite index set); `DossierOps.lean` (`ker`, `ses_into`, `Hprod`); `Modules.lean` (`triple`, `ok`, `valid`, `mFile`); `Span.lean` (`point_lift`, `diff`, `pair`, deep surjectivity); and `LaurentSeries/Window.lean` (`project_kernel`, `proj_eq_zero`, `proj_mul_σ`) with `Bound.lean` (`GW.Support`, `exists_support_matrix`). In particular, the support inequality is `b·n≤j`, and products of dossiers are the binary products whose cohomology is explicitly displayed.

The probe references `CrystallineCohomology/Point.lean` and `Scalar.lean` contain regular good test rings, reduction, Frobenius lifts and the complementary diagonals `D,E`; `Gerbes/StrictFiber.lean` gives the finite-map stalk comparison with integral-base-change input; `Gerbes/Closed.lean` gives quotient/nilpotence transport. `NumberTheory/Transcendence/PeriodRelations/Crystalline/LogAxes.lean`, `etale_affine_lift`, is an affine étale lift along a closed immersion. The exact Godement-section claim is in `NumberTheory/Transcendence/Geo/Topos/GodExact.lean`, `ShortExact.onCochains` and `ShortExact.rg` (lines 370–375). These are source inputs, not assertions that the native pins already contain the full construction.

OAI26TCD was checked at §1.1, printed p. 2 (lines 50–51); §13.2, p. 63 (3134–3137); Definition 13.6, p. 65 (3215–3225); §13.3.1, pp. 68–69 (3431–3433); §13.4, pp. 69–70 (3467–3468); and reference [39], p. 77 (3845–3846). The manuscript's Weil-group character construction is called a counterpart, not identified with the degree-two frame cup. Printed page numbers agree. Stacks Definition 13.9.1, tag 014E, gives the cone and triangle (lines 1441–1451 of the chapter extraction). KT03 is the only settled uncertified text; no other locator is flagged as unverified, and no new missing-text request is needed.

### Library and ownership audit

The following declarations were opened at the pins. Relative paths beginning `Mathlib/` and `TauCeti/` refer to the respective pinned library repositories.

| native declarations | pinned file and line | fact checked |
|---|---|---|
| `CochainComplex.mappingCocone`, `fst`, `snd`, `lift`, `triangle` | `Mathlib/Algebra/Homology/HomotopyCategory/MappingCocone.lean`: 36, 46, 50, 267, 301 | shifted cone, projection, degree −1 cochain, lift and triangle; connecting-map direction |
| `ShortComplex.ShortExact.δ`, `homology_exact₁`, `homology_exact₂`, `homology_exact₃` | `Mathlib/Algebra/Homology/HomologySequence.lean`: 281, 292, 297, 312 | exactness of the three portions of the sequence, with the short exactness hypothesis |
| `CategoryTheory.Abelian.isIso_of_epi_of_isIso_of_isIso_of_mono` | `Mathlib/CategoryTheory/Abelian/DiagramLemmas/Four.lean`: 137 | exact rows and the four required endpoint hypotheses |
| `relativeCoordinates`, `relativeCoordinates_inr_v` | `TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/Relative.lean`: 55, 88 | second coordinate is the negative of the native one |
| `prodModel`, `prodModelIsoMappingCocone`; `liftCycles_homologyπ_shiftMap_triangle_mor₃` | `TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/ProdModel.lean`: 35, 57; `ShortExact.lean`: 83 | actual product model and cycle formula for the third triangle morphism |
| `mapOfHomotopy`, `mapOfHomotopy_ofEq`, `mapOfHomotopy_fst`, `mapOfHomotopy_comp` | `TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/Homotopy.lean`: 47, 53, 59, 86 | square maps and strict composition, used in the real definitions |
| `quasiIso_iff_acyclic_mappingCone`; `acyclic_mappingCocone_id` | `TauCeti/Algebra/Homology/HomotopyCategory/MappingCone.lean`: 597; `MappingCocone/Basic.lean`: 238 | cone criterion and identity-fibre acyclicity |
| `Scheme.smallEtaleTopology`, `Scheme.AffineEtale.sheafEquiv`, `Scheme.pointSmallEtale`, `Scheme.isConservative_pointSmallEtale` | `Mathlib/AlgebraicGeometry/Sites/Etale.lean`: 51; `AffineEtale.lean`: 135; `EtalePoint.lean`: 64, 124 | native sites, equivalence and conservative family from geometric points covering the base |
| `TauCeti.Algebra.IndEtale`; `TauCeti.StrictHenselization.indEtale` | `TauCeti/RingTheory/Etale/IndEtale.lean`: 86; `TauCeti/RingTheory/StrictHenselization/IndEtale.lean`: 43 | small filtered colimit of étale algebras; strict henselisation instance |
| `TauCeti.StrictHenselization.algebra` | `TauCeti/RingTheory/StrictHenselization/Algebra.lean`: 75 | colimit of pointed étale algebras; geometric-point specialisation supplies the strict henselisation |
| `TauCeti.IsStrictlyHenselianLocalRing` | `TauCeti/RingTheory/Henselian/Strict.lean`: 99 | henselian local ring plus separably closed residue field; no assertion that every coefficient ring has this structure |
| `TauCeti.DisplayFrame.ofFrobeniusLift`, `isPFrame_ofFrobeniusLift` | `TauCeti/RingTheory/DisplayFrame/FrobeniusLift.lean`: 85, 132 | `p` regular, in the Jacobson radical, Frobenius lift; applicable to complete probe rings |
| `Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` | `TauCeti/AlgebraicGeometry/Cohomology/Affine.lean`: 252 | affine quasi-coherent acyclicity, not arbitrary-sheaf acyclicity |
| `TauCeti.AlgebraicGeometry.AbelianScheme`; `TauCeti.Dagger.weakCompletion` | `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`: 72; `TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean`: 222 | existing native carriers; neither supplies a cocycle universal vector extension or a package |
| `WittVector.frobeniusEquiv` | `Mathlib/RingTheory/WittVector/Frobenius.lean`: 294 | requires a perfect coefficient ring, satisfied by `k=𝔽̄_p` |

The remaining elementary carriers were also opened: `AddCommGrpCat` (`Mathlib/Algebra/Category/Grp/Basic.lean`, 259), `HomologicalComplex.single` (`Mathlib/Algebra/Homology/Single.lean`, 41), `HomologicalComplex.homologyMap` (`Mathlib/Algebra/Homology/ShortComplex/HomologicalComplex.lean`, 356), `ShortComplex.ShortExact` (`ShortComplex/ShortExact.lean`, 36) and `QuasiIso` (`Mathlib/Algebra/Homology/QuasiIso.lean`, 140). These respectively bundle an abelian group, concentrate a complex in one degree, induce homology maps, require exactness plus mono/epi, and require an isomorphism in every degree. `Derivation` (`Mathlib/RingTheory/Derivation/Basic.lean`, 48) carries linearity and Leibniz; `IsSMulRegular` (`Mathlib/Algebra/Regular/SMul.lean`, 47) is injectivity of scalar multiplication. `WittVector` (`Mathlib/RingTheory/WittVector/Defs.lean`, 52), `LaurentSeries` (`Mathlib/RingTheory/LaurentSeries.lean`, 100), `PadicInt` (`Mathlib/NumberTheory/Padics/PadicIntegers.lean`, 71) and `Scheme.AffineEtale` (`Mathlib/AlgebraicGeometry/Sites/AffineEtale.lean`, 46) have the carriers used in the contracts. None is a package, Euler lift or dossier.

The affine-cohomology declaration has the standing `[M.IsQuasicoherent]` hypothesis at `TauCeti/AlgebraicGeometry/Cohomology/Affine.lean`, line 80. `AbelianScheme` at line 72 bundles a group object, properness, smoothness and geometrically connected fibres; it does not bundle commutativity or a cocycle universal vector extension. `IsAdicComplete` includes separatedness as well as completeness (`Mathlib/RingTheory/AdicCompletion/Basic.lean`, line 57), and `AdicCompletion.isAdicComplete` uses a finitely generated ideal (`Completeness.lean`, line 181). Here the ideal is principal.

The same-name `Frm` and `Frm.Hom` in `Mathlib/Order/Category/Frm.lean`, lines 29 and 54, are complete-lattice frames and their lattice maps, not arithmetic/geometric cochain frames. `DerivedCategory.HomologySequence.δ` (`Mathlib/Algebra/Homology/DerivedCategory/HomologySequence.lean`, line 148) and `Functor.homologySequenceδ` (`Mathlib/CategoryTheory/Triangulated/HomologicalFunctor.lean`, line 170) are generic triangle connecting maps, not the two-map cup compatibility. The simple `fibreδ` adapter legitimately makes the headline statable.

Object searches covered the pins, main roadmaps, readable board designs and the supplied open heads, using the roadmap search tools as well as local object searches. No other owner was found for the frame cup, Euler lifts, coefficient dossiers or this Laurent-window comparison; a fresh search for `cupMod`, Euler lifts, coefficient dossiers and the syntomic window comparison returned no main/open-roadmap match. The package has no second copy on main or under Completed. No conflicting head, dropped cited id or competing addition was found; `additions.json` is empty. The three main scopes read for orientation and overlap were TwistedBundlesAndHermitianPencils, PrismaticCohomologyPartIII and PurityForFlatCohomology.

Overlap check: read NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartIII, RankGapsOnThickCrosses, TwistedBundlesAndHermitianPencils, PrismaticCohomologyPartIII and PurityForFlatCohomology, covering all names in the three closest-roadmap lists; also read SchemeAndStackFoundations. Laurent ends belong to NeronModelsAndHeights §1.1(a) (pull request 9780, `TauCetiRoadmap/NeronModelsAndHeights/README.md`, line 151); the group étale sheaf to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (pull request 8864, its README line 165); integral direct images and strictly functorial Godement cochains to SchemeAndStackFoundations §§2.27–2.28 as added with RankGapsOnThickCrosses (pull request 7685, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 7048 and 7088); conditional Kato–Trihan to DivisorClassesOnSurfacesOverFiniteFields §5.3 (pull request 8015, its README line 1027); the perfect-base crystalline key formula to PurityForFlatCohomology §2.1 (its README line 1377). This package cites these owners. The other scopes own no duplicate; prismatic syntomic complexes have different carriers and hypotheses.

### Supplier citations and supply order

Every external needs clause was resolved, including the detailed ids in the layer Dependencies. “Design” below identifies `packages/<Name>/design/README.md`: the present mathematical specification, not an implementation at the pins. The relevant open heads were read with the roadmap tools. DivisorClassesOnSurfacesOverFiniteFieldsPartIII is pull request 8864 at `f01f9a3`; the two SchemeAndStackFoundations additions are in pull request 7685. The unchanged limitation behind settled C03 is recorded below rather than re-raised. The two SchemeAndStackFoundations additions now have ids 2.27 and 2.28 at that head; this package cites their exact titles, so its citations remain valid despite the change of numbers.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a),(c), sheaf, sections, stalks, pullback; locally noetherian hypothesis holds for `Spec G` |
| 1.1 | SchemeAndStackFoundations Layer 2, Godement cochains on the small étale site | yes, addition at §2.28 in pull request 7685 | yes | exact cochain functors, cohomology and strict functoriality; one universe higher |
| 1.1 | NeronModelsAndHeights §1.1(a) | open head, pull request 9780 | yes | Laurent embeddings, exponent reversed at infinity |
| 1.1 | CrystalsAndSyntomicWindows §1.1(a) | design | yes | returning geometric rings and inverse Frobenius |
| 1.1 | AbelianDualityAndLifting §1.1(a) | design | yes | commutative groups over a base, separated and finite type in its conventions |
| 2.2 | HabiroRings §§0.2 and 0.4 | main | yes | étale lifting; completion theorem has finitely generated ideal, here `(p)` |
| 2.2 | SchemeAndStackFoundations §2.11 | main | yes | finite étale direct-image exactness |
| 2.2 | SchemeAndStackFoundations Layer 2, étale direct images along integral morphisms | yes, addition at §2.27 in pull request 7685 | yes | integral extension and stalk description at algebraically closed geometric points |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.2(a),(b),(e), Lifting and Laurent examples | design | yes | unit p-basis, Euler derivation and lifts |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §3.4(d) | design | yes | display on a probe frame |
| 2.2 | CrystalsAndSyntomicWindows §1.1(c),(h),(i) | design | yes | weak completion, global and local completed rings |
| 2.2 | AbelianDualityAndLiftingPartII §1.1(a) | design | yes | complete rings are weakly complete, and `1−pa` is a unit |
| 2.2 | CrystalsAndSyntomicWindowsPartIII, Conventions | design | yes | good test ring means weakly complete with `p` regular |
| 2.3 | AbelianDualityAndLifting §1.1(a) | design | yes | points and their functorial group laws |
| 2.3 | AbelianDualityAndLiftingPartII §1.2(c) | design | yes | universal vector extension includes the abelian-scheme hypothesis |
| 2.3 | AbelianDualityAndLiftingPartII §3.5(e) | design | yes | model data |
| 2.3 | CrystalsAndSyntomicWindowsPartIV §2.3(c) | design | yes | finite Lie/vector index blocks |
| 2.3 | CrystalsAndSyntomicWindowsPartIV §3.4(e) | design | yes | package and its (L), (D), (M) identities and naturality |
| 2.3 | CrystalsAndSyntomicWindows §2.3(h),(i) | design | yes | characteristic-p maps and Verschiebung lift |
| 2.3 | CrystalsAndSyntomicWindowsPartII §1.1(e) | design | yes | logarithmic differential used by the Cartier statement |
| 2.3 | CrystalsAndSyntomicWindowsPartII §2.4(5) | design | yes | surjectivity of the Cartier operator; the connection identities themselves use the package laws |
| 2.4 | ReductiveGroupsPartII Layer RG2.3, Lang theorem over a strictly henselian ring, Addition 3 of CrystalsAndSyntomicWindowsPartII | planned in that design | yes, as planned statement | for the vector group, `x↦Lx^(p)` has zero differential, so Lang applies; earlier C03 remains settled |
| 2.4 | CrystalsAndSyntomicWindows §2.3(h),(i) | design | yes | the same characteristic-p operators |
| 2.4 | CrystalsAndSyntomicWindows §3.4 | design | yes | Artin–Schreier target and its stated upstream class route |
| 2.4 | CrystalsAndSyntomicWindowsPartII §2.4 | design | yes | Cartier statement |
| 2.4 | CrystalsAndSyntomicWindowsPartII §3.5(e) | design | yes | restricted Verschiebung over a PID; `𝔽_p[T,T⁻¹]` qualifies |
| 2.4 | AbelianDualityAndLifting §1.1(b) | design | yes | fibrewise dual pair of abelian schemes |
| 2.4 | AbelianDualityAndLiftingPartII §1.2(c) | design | yes | abelian-scheme condition used with the local resolution |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | geometric stalks of points |
| 3.5 | SchemeAndStackFoundations §2.10 | main | yes | comparison of QC cohomology in the relevant topologies |
| 3.5 | SchemeAndStackFoundations Layer 2, Godement cochains on the small étale site | yes, addition in pull request 7685 | yes | exact total complexes and resolution of an étale sheaf |
| 3.6 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2(a) | yes | yes | point coefficient sheaf and stalks |
| 3.6 | CrystalsAndSyntomicWindows §1.1(d),(f),(i),(j),(k) | design | yes | `ℤ_p` coefficients, Witt ring, reading, support bound, tails/window/rule |
| 3.7 | SchemeAndStackFoundations §§2.10 and 2.11 | main | yes | QC comparison and finite direct images |
| 3.7 | SchemeAndStackFoundations Layer 2, étale direct images along integral morphisms | yes, addition in pull request 7685 | yes | integral-base-change input; 2.2(h) supplies the alternative lift route |
| 3.7 | AbelianDualityAndLifting §1.1(b) | design | yes | dual pair |
| 3.7 | AbelianDualityAndLiftingPartII §3.5(e) | design | yes | model |
| 3.7 | CrystalsAndSyntomicWindows §1.1(d),(j) | design | yes | matrix coefficients and uniform finite support bound |
| 3.7 | CrystalsAndSyntomicWindows §3.4 | design | yes | Artin–Schreier target |
| 3.7 | CrystalsAndSyntomicWindowsPartII §2.4 | design | yes | Cartier target |
| 3.7 | CrystalsAndSyntomicWindowsPartII §3.5(e) | design | yes | restricted Verschiebung target |
| 3.7 | CrystalsAndSyntomicWindowsPartIV §3.4(e) | design | yes | package, `P`, `V` and naturality |

Other comparison citations were also opened: SelmerIwasawaCohomology §2.21 uses specified Galois cochains and local conditions; ArithmeticGaloisDuality §D7.7 concerns dual Galois local conditions; SchemeAndStackFoundations §§2.2 and 2.6 give Čech/QC computations; NeronModelsAndSemistableAbelianVarietiesPartII §1.9 uses étale lifting in finite pinching. None supplies or duplicates this package's geometric Laurent comparison. The additional supplier-contract citation SchemeAndStackFoundations §2.6 supplies affine QC acyclicity together with §2.10 and the pinned theorem above.

All four layers have dependencies, all eight numbered sections have needs clauses, and the suppliers precede the consumer. No new gap is introduced. The package owns the generic fibre/cospan interface it uses; it cites the existing arithmetic Selmer and library cone constructions. The dependency order forces fibres/frames → group conditions, probes → quotient lift torsor → local resolution, and coefficient systems → window → spans/comparison.

Dependency-check output:

    depcheck: 149 roadmaps, 982 edges, 0 problem(s)

Section-check output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against d0da00863ba7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

### Downstream use

Downstream use: syntomic window comparison 3.7(e), 9 clauses: prime/rings/ends → NeronModelsAndHeights §1.1(a), CrystalsAndSyntomicWindows §1.1; dual pair → AbelianDualityAndLifting §1.1(b); universal vector extension → AbelianDualityAndLiftingPartII §1.2(c); model → its §3.5(e); package/matrices → CrystalsAndSyntomicWindowsPartIV §3.4(e); coefficients/support bounds → CrystalsAndSyntomicWindows §1.1(d),(j); condition/complex → 1.1(g),(h); tail → 3.7(a); shifted Frobenius-equivariant comparison → 3.6(d), 3.7(c)–(g), with `C=a+2b+2`. The constant precedes `n,j,d`, so it does not depend on the chosen tail condition. The module-docstring obstruction remains real.

Downstream use: local syntomic resolution 2.4(e), 6 clauses: Euler lift → 2.2(b); strictly henselian base → `TauCeti.IsStrictlyHenselianLocalRing`; Cartier/Artin–Schreier/restricted Verschiebung → the three cited family targets; dual pair → AbelianDualityAndLifting §1.1(b); quotient/lift/maps → 2.3(a),(c); connection-minus-Verschiebung arrow and exactness → 2.3(c), 2.4(a)–(e). The resolution and its pointwise explanation preserve all six clauses.

Downstream use: frames and cup, 4 clauses: frame/goodness → 0.8(b), `Frame`, `Frame.Good`; criterion → 0.8(c), `Frame.good_iff`; exact-sequence stability → 0.8(d), `Frame.good_two_out_of_three`; degree-two operation and unsigned boundary compatibility → 0.8(b), `Frame.cupMod`, `Frame.cup`, `Frame.cup_comp_δ`. These native signatures all elaborate.

### Filed specification

The filed text of board issue 45406 was compared section by section, including hypotheses, quantifier order, statuses, source citations and end goal. The changes justified by earlier mathematical findings remain corrections, not departures.

| filed section, board issue 45406 | package location | disposition |
|---|---|---|
| §1, frames and Selmer conditions | 1.1, general form also 0.8 | reworded; all clauses, point criterion, cup and negative boundary formula carried |
| §2, probes and Euler lifts | 2.2 | reworded; étale and strictly local existence retained beside the added ind-étale form |
| §3, quotient lift torsor and square | 2.3 | reworded; both `pⁿ` composites, transition factor and square identities carried |
| §4, local resolution | 2.4 | corrected: F02 of the preceding package review, as recorded in the repair's Filed text row; the filed “not the identity” becomes the verified pointwise condition `(pⁿ−1)a≠0`; the exact sequence stays |
| §5, coefficient systems and dossiers | 3.5 | reworded; chart/stalk validity, deep exactness and statuses carried |
| §6, modules, points and window | 3.6 | reworded; positive-depth concentration, window, arithmetic-Frobenius rule and inverse-Frobenius action carried |
| §7, tails, spans and comparison | 3.7, general fibre lemmas also 0.8(f) | reworded; class, instance, closed-term status, uniform bound and explicit absent comparisons carried |

The filed “DIV-III §2” follows that same text to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; the perfect-base formula is identified at PurityForFlatCohomology §2.1. These do not change ownership. The Summary carries the filed BSD end goal, and 3.7(g) retains the closed-term statement alongside its supplier-resolved route. The present repair qualifies an added Check; it changes no filed statement or status.

Filed text: 7 sections compared; departures: none.

`metadata.toml` has the appropriate `topic = "math.AG"` and `core = true`. There are no supplier additions to inspect. No route-specific prime restriction, re-planned existing roadmap, source passage copied into the package, machine path or unauthorised source-file change was found.

## Beyond the filed text

The additions are 0.8's general abelian-category treatment and native acceptance signatures; 1.1(k)'s carrier comparison; 2.2(h)'s ind-étale existence; 3.7(g)'s supplier-resolved comparison; conventions and Checks. The sign and zero-case commentary belongs to these added Checks. The filed statements remain beside the generalisations.

### Wording, arrangement and research

The wording comparison covered the eight sampled groups plus five further passages: the opening BSD motivation, the native-carrier docstring, the power-upgrade route, the window coefficient calculation, and the manuscript-comparison paragraph. No copied sentence, table, figure, exercise collection or numerical dataset was found. The repaired explanation uses the zero quotient and empty function group; its wording does not copy a source. The source structures' similar fields are separately referred for licence review.

For the locator count, each target's parenthesised source block is one group: eight OAI26lib blocks, five OAI26TCD locators, one Stacks definition and one KT03 locator. The OAI26lib folder/declaration organisation was compared with the roadmap, and the OAI26TCD contents at lines 324–342 was opened. The roadmap separates general homological algebra from the local resolution and global window construction; it does not reproduce the manuscript's three parts or its chapter progression. README Dependencies at 531–540, 852–875 and 1294–1312 force the shared local-to-global order.

Source independence: 13 passage groups compared with 3 readable sources; no copied prose found. Largest share OAI26lib, 8 of 15 locator groups. Its folder/declaration organisation and OAI26TCD's contents were compared: independent mathematical layers, with their common order forced by the stated dependencies. KT03 remains uncertified.

Research link: OpenAI (2026), OAI26lib `SyntomicCohomology/Comparison.lean`, places this comparison in its formal function-field BSD route in place of the syntomic step associated with Kato–Trihan (2003). OAI26TCD §1.1 and reference [39] connect that route to the rank and leading-coefficient formulas under finiteness of one primary part of Ш.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments,” covers the non-refereed OpenAI collection's publication, personal-mathematics and importance tests. Its subject is arithmetic geometry and function-field BSD; the cited comparison and central notions were located in that collection. Native homological algebra, étale sites and ind-étale algebras supply its lowest rung.

## Not verifiable

- KT03, *Inventiones Mathematicae* 153 (2003), 537–592, remains settled as uncertified. Its theorem was not opened; the OAI26TCD citations and bibliographic entry were opened. No repeat request was made.
- The external OpenAI formal development was read, not built. The closed `Comparison.functionBSD` term and its five supplied arguments were inspected in `Assembly/BirchSwinnertonDyer.lean`, lines 379–386; this review's successful Lean runs concern the package and its signature/padding copies only.
- Six family suppliers remain board designs: AbelianDualityAndLifting and its Part II, and CrystalsAndSyntomicWindows and its Parts II, III and IV. Their present mathematical clauses were read, but their final ported texts and the Lang addition's final identifier cannot yet be verified. This is the existing settled C03 limitation.
- Automatic checks set aside as false positives: citation leads for the family resolve to readable board designs; own-name leads resolve to the package's 21 declarations. The two lattice-frame same-name hits describe different objects. No dependency- or section-check failure was set aside.

## Source issues

- none

## For the human reviewers

- Licence: `Frame` and `EulerLift` in `packages/CrystalsAndSyntomicWindowsPartVI/Suggested.lean` retain fields and organisation from github.com/openai/math, `SelmerComplexes/Frame.lean` and `SyntomicCohomology/EulerLift.lean`. OAI26lib is recorded as Apache-2.0; review reuse attribution.
- Port order: the six remaining family designs and their Lang addition still need final supplying texts and identifiers. The SchemeAndStackFoundations additions are supplied with pull request 7685. This is the settled earlier C03 limitation.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "7d26471c96e9e6ff67e9acec80cbc43250ec3e68", "job": "REV-PKG-CrystalsAndSyntomicWindowsPartVI~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
