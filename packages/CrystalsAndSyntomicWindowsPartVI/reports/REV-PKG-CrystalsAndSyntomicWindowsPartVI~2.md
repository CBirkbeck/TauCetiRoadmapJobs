<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48297#issuecomment-8143051703 -->
Review (codex) of bb84d65

Verdict: needs_changes

**Source independence:** 18 passage groups compared with 3 readable sources; no copied prose found. Largest share OAI26lib, 8 of 15 locator groups. Its folder/declaration organisation was compared with the roadmap's layers: independent organisation, with the stated dependencies forcing the common mathematical order. KT03 text remains uncertified.

**Research link:** The comparison is the characteristic-p input used by the OpenAI (2026) formal function-field BSD route in place of the syntomic comparison associated with Kato–Trihan (2003); this is stated in OAI26lib `Comparison.lean` and the README, with the one-primary-part implication described in OAI26TCD §1.1.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments,” covers the published-mathematics, personal-mathematics and importance tests for this OpenAI collection. The field is arithmetic geometry; its comparison serves function-field BSD. The general extensions have routes through native homological algebra and named suppliers, and the statable headlines elaborate.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Reversing both fibre connecting maps preserves the cup and its unsigned commutation law.

   The first Check of 0.8 incorrectly tells an implementer that the anticommutation law and the unsigned cup law distinguish the two normalisations. In `packages/CrystalsAndSyntomicWindowsPartVI/README.md`, lines 318–322, the computed value `δ(1) = −1` is correct, but the concluding assertion that “every sign statement below” changes is false. Write `δ′ = −δ`. From `∂δ = −δ∂` one obtains `∂δ′ = −δ′∂`, the same anticommutation law. Moreover, 0.8(b) and `Suggested.lean`, lines 131–151, define cup using **two** fibre connecting maps: replacing both by their negatives multiplies their composite by `(+1)`. The proof of `ShortExact.δ_cupMod` in OAI26lib, `SelmerComplexes/FrameAPI.lean`, lines 106–117, likewise cancels two negatives. The boundary formula of 1.1(j), which has one such connecting map, does change.

   Replace only the last sentence of this Check by: “This distinguishes the connecting-map normalisation and fixes the sign in 1.1(j); the anticommutation law and the cup's unsigned commutation are unchanged by uniformly negating the fibre connecting maps.” The original test still gives `−1` versus `+1`; the two-connecting-map test gives `(+1)` in both conventions.

2. **F02** (P2) Multiplication by `pⁿ` need not differ from the identity when `n > 0`.

   The explanation of the first map of the local resolution excludes legitimate zero-dimensional inputs. In 2.4(e), `packages/CrystalsAndSyntomicWindowsPartVI/README.md`, lines 793–794, its composite with `point̄` is correctly identified as multiplication by `pⁿ`, but this is followed by “which for `n > 0` is not the identity.” Take the zero abelian scheme, its zero dual and zero universal vector extension, with the empty model index set, as allowed by the zero-group examples in 1.1 and 3.7. Over a strictly henselian test ring, with `p = 2` and `n = 1`, `A(S) = 0`, and both multiplication by `2` and the identity are the unique map `0 → 0`. More generally these maps agree on an abelian group precisely when `(pⁿ − 1)A(S) = 0`. OAI26lib, `SyntomicCohomology/Qbar.lean`, `pointBar_liftP`, lines 138–140, asserts the composite formula, not inequality with the identity.

   Replace the quoted clause by “which need not be the identity for `n > 0`,” or qualify inequality by the existence of an infinite-order point, as the Check at lines 837–838 already does. Keep the composite formula and the `n = 0` inverse statement. This gives equality for the zero-group test and inequality on an infinite-order point.

3. **F03** (P2) The depth-zero Check needs nonzero coefficients and a nonempty model index set.

   The example offered to show why `j > 0` is needed silently assumes more than the section does. The second Check of 3.6, `packages/CrystalsAndSyntomicWindowsPartVI/README.md`, lines 1113–1114, calls `(1, (1, 1))` a nonzero class in `H⁰(tot F)`. The section allows `n = 0`, when `W₀ = W/(1) = 0`, so every module coefficient, its dossier and that class are zero. Independently, the empty index set of the zero abelian scheme makes all these groups zero for every `n`. The source's concentration theorem only asserts vanishing for `j > 0`; it makes no universal nonvanishing assertion at depth zero (OAI26lib, `SyntomicCohomology/ModuleWindow.lean`, `concentrated`, lines 182–184).

   Start the Check with “Take `n = 1` and a model with nonempty `I`, and choose one coordinate.” Put the constant `1 ∈ W₁ = k` in that coordinate and zero in the others. At `j = 0` its two local tails have order zero and the degree-zero differential is `(1 − 1, 1 − 1) = (0, 0)`; there are no negative-degree boundaries, so the class is nonzero. This repairs the example while retaining both legitimate zero cases and the theorem's full generality.

**Summary.** The previous blocking finding is repaired, and the acceptance file elaborates with only the seven expected `sorry` warnings. Three false assertions remain in the explanatory text: uniform reversal of the fibre connecting map does not change the cup's commutation sign; multiplication by `pⁿ` can be the identity; and the depth-zero example need not give a nonzero cohomology class. These need small, local changes to the mathematics, without changing the headline theorems. There are no new small corrections or format notes.

## Verified sound

The review read all eight sampled sections, their routes and Checks, and the seven filed sections. The earlier table was used only for unchanged computations that actually displayed values; the sample, the new cup declarations, the amended supplier clauses and the other amended prose were checked again. The findings above concern the package's assertions, not errors inferred from a scanner.

### Earlier review and repair

| earlier remark | disposition | present passage and verification |
|---|---|---|
| F01 (called R01 in the earlier table), missing cup headline | repaired | `Suggested.lean`, lines 158–166, now states `K.cup … ≫ hSar.δ … = hSar.δ … ≫ F.cup …`; 0.8(b), lines 213–226, names the operation and its compatibility. Both endpoint goodness hypotheses and both short exactness hypotheses survive elaboration. The sign calculation is recorded below. |
| C01, Laurent coefficients and good test rings | repaired | Layer 3 Dependencies, lines 1295–1297, now include “clauses (d), (f), (i), (j) and (k): Laurent coefficients in `ℤ_p`, readings, supports, tails and the window projection with its rule.” The 2.2 needs line, lines 654–655, names “the Conventions of CrystalsAndSyntomicWindowsPartIII (good test rings).” Both supplier passages were opened. |
| C02, inaccurate claim that all relevant carriers are absent | repaired | The module docstring, lines 48–51, says the pins have group objects, `TauCeti.AlgebraicGeometry.AbelianScheme` and `TauCeti.Dagger.weakCompletion`, “but not universal vector extensions in cocycle form, models or packages.” The native definitions and the remaining missing constructions were checked by object. |
| C03, family supplier signs and eventual addition identifiers | not repaired; settled as not actionable at this stage | The needs lines still refer to “the sections … that the Dependencies of this layer list.” The dependencies give the ids. The cited family texts are board designs, not main or an open roadmap head; the cited Lang addition is still a design entry. This supports the repair's reason. I do not re-raise it; the port must resolve the eventual texts and addition ids. |
| N01, overloaded letters | repaired | Conventions, lines 142–148, add “Local letters” and list the local meanings of `k`, `F`, `G`, `H`, `T`, `c`, `d`, `a`, `B`; each occurs in the specified section. |
| N02, repeated module title | repaired | There is one module title, `Crystals and syntomic windows, part VI: target signatures`. |
| N03, process wording | repaired | Conventions now say “This roadmap cites both by their titles”; the KT03 version note no longer names a pull request. |
| N04, wording close to the manuscript | repaired | 3.7 says “obtains its identity from its equation (13.4) and a lemma” and “a filtration with coherent graded pieces.” Compared with OAI26TCD §§13.3.1 and 13.4, the content is preserved without reproducing the source sentences. |

The repaired cup pattern was checked throughout 0.8, 1.1 and the Lean file; this found R01 in the old sign Check. The carrier-presence statements and Laurent-coefficient dependencies agree elsewhere. No further instance of the three new false claims was found; in particular the infinite-order qualification in the Check of 2.4 is already correct.

### Elaboration, signatures and headlines

At Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, `lake env lean` on `packages/CrystalsAndSyntomicWindowsPartVI/Suggested.lean`, run from the content checkout, succeeded: seven warnings, all `declaration uses sorry`, no errors. All imported object files required by this elaboration were available. There is no `set_option`, sorried data, placeholder proposition or imported roadmap module.

A separate elaboration of a copy with `#check @name` for **all 21 declarations** succeeded. The 14 definitions/structures have real bodies; all seven theorem signatures keep the required binders. In particular `cup_comp_δ` keeps arithmetic and geometric short exactness, `F.Good`, `K.Good`, `0 < n` and all four degree equalities. `EulerLift.exists_indEtale` keeps primality, the coordinate-base hypothesis, the Euler lift and the ind-étale algebra hypothesis. No signature correction was needed.

Each of the seven `sorry`s was separately probed on a copy with `simp`, `rfl` and `infer_instance` (success required closing the goal, not merely making progress). None closed. Reading the candidate library statements found no single existing lemma with any of these seven conclusions on these carriers. None is a definition expansion, boundary theorem or README Check. The seven are `Frame.cup_comp_δ`, `Frame.good_iff`, `Frame.good_two_out_of_three`, `pointFrame_good_iff`, `fibre_matches_of_shortExact`, `fibre_matches_shift`, and `EulerLift.exists_indEtale`.

| headline in the Summary | acceptance-test disposition |
|---|---|
| Syntomic window comparison, 3.7(e), (g) | Named as not statable in the module docstring: the cocycle universal vector extension, model, package, coefficient systems and strictly functorial small-étale Godement complexes are constructions missing at the pins. The existing abelian-scheme and weak-completion carriers do not supply them. No stand-in is used. |
| Local syntomic resolution, 2.4(e) | Named as not statable: the lift torsor of a package is missing. Its Euler-lift prerequisite is stated on native algebraic carriers. |
| Window, 3.6(b) | Named as not statable: the total complex of a dossier on affine étale charts is missing. |
| Frames: goodness criterion, two out of three and unsigned cup compatibility | All three are stated, together with the point-frame criterion and the two fibre comparison theorems used to finish 3.7. The repaired cup clause has the README's generality. |

The 21 own identifiers in the acceptance file are accounted for in the README. The additional formula names are mathematical notation or source locators, not promised undeclared Lean APIs.

### Adversarial calculations

Here `δ` denotes the fibre connecting map and `∂` a short-exact-sequence connecting map. The rows cover the sample, every Lean theorem, the comparison headlines and every finding. Zero coefficients and empty index sets are admitted unless expressly excluded. Algebraic zero-ring tests do not assert that the zero ring is a strictly henselian local ring.

| statement | instances tried | values computed on both sides | result | change |
|---|---|---|---|---|
| 0.8(a), relative coordinates | native cocone, components `(x,y′)` and `y=−y′` | native differential `(dx,−fx−dy′)` becomes `(dx,fx−dy)` | agrees with README | none |
| 0.8(a), `fibreδ` | `0 → ℤ[0]`; identity map | first case `H⁰=ℤ`, `H¹(fibre)=ℤ`, `δ(1)=−1`; identity fibre has `H=0`, hence `δ=0` | correct normalisation | none |
| 0.8(a), anticommutation and sign Check | lift `b` with `db=e`; uniform `δ′=−δ` | `∂δ[c]=[(0,e)]`, `δ∂[c]=[(0,−e)]`; after negation `∂δ′=−δ′∂` still | Check's final sentence false | R01 |
| 0.8(a), interchange of two fibres | four coordinates | differentials `(dx,nx−dx′,ux−dy,ux′−ny+dy′)` and `(dx,ux−dy,nx−dx′,ny−ux′+dy″)` agree after exchanging the middle coordinates and putting `y″=−y′` | correct | none |
| 0.8(b), cup definitions | `n=1`; point frame `(ℚ,ℚ,id,id)` | `H(ar ⫽ 1)=0`, so cupMod and cup are `0`; for the point frame `H²(W ⫽ n)=ℚ/nℚ=0`, again both `0` | correct degeneracies | none |
| 0.8(b), `Frame.cup_comp_δ` | two connecting maps; split exact sequence; `i=0` | sign `(-1)²=+1`; uniformly reversing both gives `(-δ₂)(-δ₁)=δ₂δ₁`; split sequence gives `∂cup=cup∂=0`; degrees `i′=1,j=2,j′=3` agree | theorem correct; contrary Check caught | R01 |
| 0.8(c),(e), goodness and point criterion | `r=φ=id` on `ℤ`, `ℚ`, `ℤ/ℓ`; `r=0,φ=id` on `ℚ` | cohomology of fibre of `hs`: respectively `(0,0,ℤ)`, `(0,0,ℚ)`, `(0,0,ℤ/ℓ)`, `(ℚ,ℚ,ℚ)`; cokernels of multiplication by `2`, `2`, `ℓ`, `2` respectively `ℤ/2`, `0`, `ℤ/ℓ`, `0` | false/true/false/true on both criteria | none |
| 0.8(d), two out of three | split rational point frames; zero endpoints | cohomology of `fibre hs` is `ℚ`, `ℚ²`, `ℚ` in degree 2; all `n>0` act invertibly. Zero endpoints give `0,0,0` | consistent; general proof uses closure under kernels, cokernels and extensions | none |
| 0.8(f)(i), exchange of fibres | `A=T=2ℤ ⊂ Q=ℤ`, quotients `Z=P=ℤ/2`, all in degree zero, identity endomorphisms | both cross-maps `2ℤ → ℤ/2` are zero; both fibres have `H⁰=2ℤ`, `H¹=ℤ/2`, endomorphisms identity. Split `Q=A⊕T` gives identity cross-maps and both fibres acyclic | both sides match | none |
| 0.8(f)(ii), shift | `T=0`, `Z=2ℤ[1] → M=ℤ[1] → B=(ℤ/2)[1]` | fibre of `0→Z` has `H²=2ℤ`; three-term complex `0→ℤ→ℤ/2` has `H¹=2ℤ`; all other groups zero | shift is `i−1`, not `i+1` | none |
| 1.1 frames and cospans | `A=0`; `D=0`; `D=L,inc=id` | zero group gives all complexes `0`; `D=0` gives `tot=C`; `D=L` gives kernel isomorphic to `U` and quotient fibre of identity with `H=0` | correct | none |
| 1.1(j), boundary | `0→ℤ`, `id_ℤ`, `ℤ→0` | `∂(1)=[(0,1)]`, `δ(1)=[(0,−1)]`, hence `−∂(1)=δ(1)` | correct one-δ sign | none |
| 2.2, Euler derivation | `p=2,3`, exponents `i=−1,0,1`; end infinity | `δσ(T^i)=pi T^(pi)=pσδ(T^i)`; `δ∞(t⁻¹)=t⁻¹=ι∞(δT)`. Ordinary `d/dT` instead gives `pT^(p−1)` versus `p` | Euler normalisation and infinity sign necessary | none |
| 2.2, unit p-basis | Laurent coordinate `t`; proposed coordinate `1` over `𝔽_p`; zero ring | exponent residues modulo `p` give unique Laurent decomposition; at `t=1` the `p` components collapse to their sum, e.g. `(1,−1,0,…)↦0`; zero ring gives singleton-to-singleton bijection | excludes wrong non-coordinate; allows zero algebra | none |
| 2.2(h), ind-étale lifting and regularity | identity algebra; zero algebra; completion sequence with `px=0` | identity uses the original lift; zero algebra uses zero lift; at level `m`, `p x̃_m∈p^mT` gives `x̃_m∈p^(m−1)T`, hence `x_(m−1)=0` at every level | no finite-type restriction or hidden nonzero-ring assumption needed | none |
| 2.3(a),(d), lift and transition | split `Q=M⊕A`, `p=2`, `n=1,2` | `liftP_n(1)=(0,2)`, reduction of `liftP_(n+1)(1)=(0,4)=2·liftP_n(1)`; both point/lift composites are multiplication by `2^n` | transition has factor `p` | none |
| 2.3(b),(c), square and weights | identity square; one Lie and one vector coordinate | pair `1↦(1,1)`, difference `(1,1)↦1−1=0`; plus variant gives `2` over `ℤ`. `D=diag(p,1)`, `E=diag(1,p)`, `DE=diag(p,p)` | signs and complementary weights fixed | none |
| 2.4(d), upgrade to powers | `F=0,G=ℤ,H=ℤ/p`; also `n=0` | base implication for `p z=g y` forces `y∈pℤ`; with `p=2,y=2,n=2`, conclusion would require `4w=2`, impossible. At `n=0`, `w=y,x=0` works | injectivity of `p` on `H` is necessary and is stated | none |
| 2.4(e), boundary resolution | `n=0`; zero abelian scheme, `p=2,n=1` | first case `M̄=0,Q̄=A`, `liftP=point̄⁻¹`; second case all groups zero, `2·id_0=id_0=0` | resolution consistent, inequality sentence false | R02 |
| 3.5(a),(b), validity | global sections with an extra `ℤ`; constant presheaf `ℤ/p` | extra element `(0,1)` has zero germ; on a two-point chart the sheaf gives `(ℤ/p)²` whereas the presheaf gives `ℤ/p`; on the empty chart sheaf group is `0` | negative controls reject both wrong models | none |
| 3.5(a), QC acyclicity | `Spec 𝔽_p`, constant `ℤ/p` versus additive structure sheaf | `H¹_et(ℤ/p)=Hom_cont(Ẑ,ℤ/p)=ℤ/p`, while affine QC `H¹_et(O)=0` | arbitrary abelian sheaves cannot replace QC | none |
| 3.5(d), exactness of dossiers | split coefficient sequence and split deep sequence | stalk and deep groups `U→U⊕V→V`; kernels `U`, cokernels `0`; finite products have the same kernels/cokernels | exactness requires both coefficient and deep conditions | none |
| 3.6(b), depth-one window | `n=1,j=1` in one coordinate | window indices `{0}`, group `k`; `(a,b)↦a₀−b₀`, kernel consists of equal constants modulo the two tails | stated window convention correct | none |
| 3.6 depth-zero Check | `n=0`; `I=∅`; repaired `n=1,I≠∅` | first two cases `H⁰=0` and displayed class `0`; repaired coordinate has differential `(0,0)` and nonzero class `1∈k` | original nonzero assertion lacks hypotheses | R03 |
| 3.6(b)(v), coefficient rule | `p=2,n=1,j=2,P=−T,D=0` | pairs with `l−2l′=1`: `(−1,−1),(1,0)`; rule gives `(x₋₁²,0,x₀²)`, direct multiplication `Tσ` gives the same after discarding exponent `3` | arithmetic, not inverse, Frobenius in the rule | none |
| 3.6(d), comparison carrier | `I=∅` | all three slots zero; comparison holds precisely when all `Hⁱ(X)=0` | not an unconditional comparison of arbitrary complexes | none |
| 3.7(a)–(c), deep surjectivity | `(y,b)` in kernel of difference; lift `q` with `d̄q=y` | `bot̄(θ̄q−b)=∇̄y−bot̄b=0`; tail injectivity gives `θ̄q−b=0`; without injectivity an arbitrary nonzero kernel element remains | the required tail field is present | none |
| 3.7(f), bound | `(a,b,n)=(0,1,1),(0,0,1),(1,1,2)` at `j=Cn` | `(C,j,⌊j/2⌋)=(4,4,2),(2,2,1),(5,10,5)`; lower bounds `(an,bn)=(0,1),(0,0),(2,2)` all met. `C=1,a=0,b=1,n=1` permits bottom depth `0<1` | `a+2b+2` supplies all four inequalities | none |
| 3.7(e),(g), quantifiers and shift | any tail condition at the same `n,j`; zero group | bound depends only on package support, not `d`; zero group yields three zero slots and zero Selmer cohomology. Nonzero fibre calculation above gives degrees `1,2,3` versus `0,1,2` | geometric tail only, one-degree shift and order of quantifiers agree | none |

### Sampled sources and hypotheses

All source text used below was already in the legal source cache. No source entry was changed or removed. OAI26lib was read at commit `25d68c0`; source-file locators below are within that entry, not new manifest keys. The README's source-declaration locators are names in the specified files, not obsolete extraction line numbers.

| sampled section | source opened at locator | comparison with the package |
|---|---|---|
| 0.8 | OAI26lib `SelmerComplexes/Frame.lean`: `Frame`, `Good`, `cupMod`, `cup`; `FrameAPI.lean`: `ShortExact.δ_cupMod`, `ShortExact.δ_cup`, lines 106–125; `FrameSingle.lean`: `good_point`, lines 47–51; Stacks, Definition 13.9.1, tag 014E (Stacks lines 1441–1449) | two fibre maps, positive cup sign and the three point-frame conditions agree. General abelian-category goodness and exchange statements are justified by the written native homological-algebra routes, not attributed verbatim to the concrete source development. R01 is the package's commentary. |
| 1.1 | OAI26lib `SelmerComplexes/Cospan.lean`: `Bank`, `Cospan`, `toTot`, short exactness; `Pocket.lean`: `Pocket`, `bank`, exactness; `Low.lean`: `Low`, `boundary`, lines 100–108 | source and target of each restriction and condition map agree; short exactness requires local as well as global terms; the negative boundary sign agrees. OAI26TCD Definition 13.6, p. 65 (lines 3215–3225), concerns its Weil cohomology/character construction, which the README calls a counterpart rather than an identification. |
| 2.2 | OAI26lib `SyntomicCohomology/Probe.lean`: `Probe`, `Map`, `Map.ext`; `EulerLift.lean`: `CoordBase`, `EulerLift`, `rel`, `Map`, `exists_of_lift`; `LiftExist.lean`: étale and stalk existence | regularity, completeness, reduction, unit p-basis, Euler derivation and compatibility all occur. Stalk existence in the source has integral-base-change input; 2.2(h) supplies the separate ind-étale route and does not falsely attribute that generalisation to the source theorem. |
| 2.3 | OAI26lib `SyntomicCohomology/Qbar.lean`: `insBar`, `pointBar`, `exact_pointBar`, `liftP`, `liftP_pointBar`, `pointBar_liftP`, `qdown`; `QSquare.lean`: square relation, top/left formulas, lift and transition; `ProbeMod.lean`: `H`, `F`, `ψ`, `PB`, `θtil`, `nab_d₁`, `nab_H` | exact quotient, both `pⁿ` composite formulas, transition factor, `D`, `E`, `V=PE`, minus sign in the difference and connection identity agree. Cartier clause (5) is used where the reduction of the connection is identified. |
| 2.4 | OAI26lib `SyntomicCohomology/ProbeExact.lean`: surjectivity, kernel and cycle-lifting statements; `ProbeResolution.lean`: `bot` surjectivity, lift injectivity and cycle lifting | strict henselianity, Cartier/Artin–Schreier, restricted Verschiebung and duality occur at the appropriate stages. The elementary upgrade explicitly retains injectivity of `p`. R02 concerns an added inequality, not the sourced exact sequence. |
| 3.5 | OAI26lib `EtaleCohomology/EtPre.lean`: objects/stalks/germs, `Stalks`, `valid_ext`, `equiv`; `SyntomicCohomology/Coeff.lean`: coefficient systems, validity, sections; `Dossier.lean`: dossier, `SES`, `SES.tot`, `Hom.add_tot` | validity is an actual comparison with the sheaf of compatible germs. Extension validity uses the stated Euler lifts and stalk exactness. Dossier exactness includes deep subgroups, not just coefficient exactness. The private `tot_add` also exists in the cited file; it is not a bad locator. |
| 3.6 | OAI26lib `SyntomicCohomology/ModuleWindow.lean`: `concentrated` (182), `surj_δ` (187), `read` (190), `existsWindow` (214), `window_Φ`, `rule` (262); `PointCoeff.lean`: validity, `cmp`, commutation and quasi-isomorphism; `DworkTrace/WinCmp.lean`: `Slot`, `Rule`, `WinCmp`, lines 30–50 | positive depth is required for concentration; the window is characterised by the connecting map; the rule uses arithmetic Witt Frobenius whereas the induced endomorphism uses its inverse. The comparison asks only for existence of the other two square maps. R03 is an additional Check, not the source theorem. |
| 3.7 | OAI26lib `SyntomicCohomology/Tail.lean`: all nine `TailSide` fields; `SpanExact.lean`: `ses_diff`, `ses_pair`; `ComparisonStatement.lean`: `Comparison`, lines 27–37; `Comparison.lean`: rules and instance, lines 243–251; `Assembly/BirchSwinnertonDyer.lean`, lines 379–386 | the last tail field, bijectivity of bottom on tails and both deep surjections are present; the instance has the five stated inputs; its constant is `a+2*b+2`; `∃C, ∀n>0, ∀j≥Cn, ∀d` is preserved. The Assembly text applies the instance to five named inputs. |

The other manuscript claims were checked at OAI26TCD §1.1, printed p. 2 (lines 50–51), §13.2, p. 63 (3134–3137), §13.3.1, pp. 68–69 (3431–3433), §13.4, pp. 69–70 (3467–3468), and reference [39], p. 77 (3845–3846). Printed page numbers, not PDF page-marker positions, agree with the README. KT03 is the one settled uncertified citation; no assertion here claims its text was opened.

### Pinned-library evidence and duplication

The native objects used by the acceptance test are distinct from the source collection's custom complexes. The following are the principal definitions and theorem bodies opened at the pins; the library names in the README refer to these objects, rather than promises of new ownership.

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
| `TauCeti.IsStrictlyHenselianLocalRing` | `TauCeti/RingTheory/Henselian/Strict.lean`: 99 | henselian local ring plus separably closed residue field; no assertion that every coefficient ring has this structure |
| `TauCeti.DisplayFrame.ofFrobeniusLift`, `isPFrame_ofFrobeniusLift` | `TauCeti/RingTheory/DisplayFrame/FrobeniusLift.lean`: 85, 132 | `p` regular, in the Jacobson radical, Frobenius lift; applicable to complete probe rings |
| `Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` | `TauCeti/AlgebraicGeometry/Cohomology/Affine.lean`: 252 | affine quasi-coherent acyclicity, not arbitrary-sheaf acyclicity |
| `TauCeti.AlgebraicGeometry.AbelianScheme`; `TauCeti.Dagger.weakCompletion` | `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`: 72; `TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean`: 222 | existing native carriers; neither supplies a cocycle universal vector extension or a package |
| `WittVector.frobeniusEquiv` | `Mathlib/RingTheory/WittVector/Frobenius.lean`: 294 | requires a perfect coefficient ring, satisfied by `k=𝔽̄_p` |

Object searches in Mathlib and Tau Ceti, main roadmaps, board designs and open roadmap heads found no other owner for the frame cup, Euler lifts, coefficient dossiers or this Laurent-window comparison. The same-name lattice `Frame` is a different object; general long-exact-sequence and cone lemmas are inputs, not duplicates of the seven target theorems. Selmer complexes of Galois cochains and prismatic syntomic complexes have different carriers and hypotheses; the README compares rather than restates them. No second copy of this roadmap on main, conflicting change to it or dropped cited id was found. `additions.json` is empty.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartIII, RankGapsOnThickCrosses, DivisorClassesOnSurfacesOverFiniteFieldsPartII, PrismaticCohomologyPartIII, PurityForFlatCohomology and SchemeAndStackFoundations. The group étale sheaf belongs to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; integral direct images and small-étale Godement complexes belong to SchemeAndStackFoundations (the sections added with RankGapsOnThickCrosses); the conditional Kato–Trihan theorem belongs to DivisorClassesOnSurfacesOverFiniteFields §5.3. The perfect-base key formula belongs to PurityForFlatCohomology §2.1; its perfectness hypothesis excludes this torus. The remaining nearby scopes own no duplicate of this package's constructions.

### Suppliers and direction of supply

The table resolves the external needs of each section, including family names whose detailed ids are in its Dependencies paragraph. “Design” means the current `packages/<Name>/design/README.md`, not a declaration already present in a pinned library. DivisorClassesOnSurfacesOverFiniteFieldsPartIII was read at pull request 8864, head `f01f9a3`; the two SchemeAndStackFoundations additions were read in `TauCetiRoadmap/SchemeAndStackFoundations/README.md` at the head supplied with RankGapsOnThickCrosses, pull request 7685. Their titles identify the content while final ids are unsettled. The earlier C03 disposition is retained.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a),(c), sheaf, sections, stalks, pullback; locally noetherian hypothesis holds for `Spec G` |
| 1.1 | SchemeAndStackFoundations Layer 2, Godement cochains on the small étale site | yes, addition at §2.27 in pull request 7685 | yes | exact cochain functors, cohomology and strict functoriality; one universe higher |
| 1.1 | NeronModelsAndHeights §1.1(a) | design | yes | Laurent embeddings, exponent reversed at infinity |
| 1.1 | CrystalsAndSyntomicWindows §1.1(a) | design | yes | returning geometric rings and inverse Frobenius |
| 1.1 | AbelianDualityAndLifting §1.1(a) | design | yes | commutative groups over a base, separated and finite type in its conventions |
| 2.2 | HabiroRings §§0.2 and 0.4 | main | yes | étale lifting; completion theorem has finitely generated ideal, here `(p)` |
| 2.2 | SchemeAndStackFoundations §2.11 | main | yes | finite étale direct-image exactness |
| 2.2 | SchemeAndStackFoundations Layer 2, étale direct images along integral morphisms | yes, addition at §2.26 in pull request 7685 | yes | integral extension and stalk description at algebraically closed geometric points |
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
| 2.3 | CrystalsAndSyntomicWindowsPartII §2.4(5) | design | yes | Cartier identity identifying reduction of the connection |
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

The supplier table and all eight needs paragraphs were checked against the stated order. Family suppliers precede this package; downstream consumers do not become prerequisites. All four layers have dependencies. The internal order is forced by fibres/frames → group conditions, probes → lift quotient → local resolution, coefficient systems → windows → spans/comparison. There is no newly introduced gap or supplier addition in this package.

Dependency-check output:

    depcheck: 172 roadmaps, 1022 edges, 0 problem(s)

Section-check output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against eff9ee24a0a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

### Downstream use and filed specification

Downstream use: syntomic window comparison 3.7(e), 9 clauses: prime/rings/ends → NeronModelsAndHeights §1.1(a) and CrystalsAndSyntomicWindows §1.1; dual pair → AbelianDualityAndLifting §1.1(b); universal vector extension → AbelianDualityAndLiftingPartII §1.2(c); model → its §3.5(e); package and matrices → CrystalsAndSyntomicWindowsPartIV §3.4(e); coefficients and bounds → CrystalsAndSyntomicWindows §1.1(d),(j); condition and complex → 1.1(g),(h); tail condition → 3.7(a); shifted Frobenius-equivariant comparison → 3.6(d), 3.7(c)–(g), with constant `a+2b+2`. The native-carrier obstacle in the docstring remains real.

Downstream use: local resolution 2.4(e), 6 clauses: Euler lift → 2.2(b); strictly henselian base → `TauCeti.IsStrictlyHenselianLocalRing`; Cartier/Artin–Schreier/restricted Verschiebung → the three cited family targets; dual pair → AbelianDualityAndLifting §1.1(b); quotient, lift, `d̄`, `θ̄` → 2.3(a),(c); final connection-minus-Verschiebung map and exactness → 2.3(c), 2.4(a)–(e). R02 corrects commentary without changing these clauses.

Downstream use: frames and their cup for the FunctionFieldLeadingTerms parts and AbelianDualityOnTori, 4 clauses: frame and goodness → 0.8(b), `Frame`, `Frame.Good`; criterion → 0.8(c), `Frame.good_iff`; exact-sequence stability → 0.8(d), `Frame.good_two_out_of_three`; degree-two operation and unsigned connecting-map compatibility → 0.8(b), `Frame.cupMod`, `Frame.cup`, `Frame.cup_comp_δ`. The last clause now elaborates at the pins.

The comparison with the filed text of board issue 45406 preserves its hypotheses, quantifier order, statuses, citations and end goal. The seven sections correspond as follows; the last column describes fidelity, not a claim that the false sentences identified above should stay.

| filed section, board issue 45406 | package location | comparison |
|---|---|---|
| §1, frames and Selmer conditions | 1.1, with general form in 0.8 | carried; definitions, cup, point criterion, conditions and negative boundary formula retained |
| §2, probes and Euler lifts | 2.2 | carried; finite étale and strictly local existence retained; 2.2(h) adds ind-étale existence rather than replacing them |
| §3, quotient lift torsor and square | 2.3 | carried; both `pⁿ` composite identities and transition factor retained |
| §4, local resolution | 2.4 | carried as previously corrected for `n=0` by design correction C02; the stronger inequality still left for `n>0` is false and is R02 here |
| §5, coefficient systems and dossiers | 3.5 | carried; validity, stalk exactness, dossier/deep exactness and statuses retained |
| §6, modules, points and window | 3.6 | carried; positivity for concentration, unrestricted window definition, arithmetic-Frobenius rule and inverse-Frobenius action retained |
| §7, tails, spans and comparison | 3.7, with general fibre lemmas in 0.8(f) | carried; class, instance, closed-term status, bound and two explicit non-comparisons retained |

The filed reference “DIV-III §2” follows its actual text to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2. The cited perfect-base formula is PurityForFlatCohomology §2.1. These follow the filed content rather than changing its owner. The first Summary sentence carries the filed BSD end goal. The new 3.7(g) does not weaken the closed-term status of 3.7(e); it records the route through the five supplier targets.

Filed text: 7 sections compared; departures: none.

Beyond the filed text: the general abelian-category treatment in 0.8, native Lean acceptance signatures, the carrier comparison in 1.1(k), ind-étale existence in 2.2(h), the supplier-resolved form 3.7(g), conventions and Checks are additions. The seven filed sections stay beside the general forms. R01 and R03 concern added Checks; R02 further corrects the already corrected explanatory sentence of filed §4.

`metadata.toml` correctly records `topic = "math.AG"` and `core = true`. No machine path, computational algorithm, sorry-defined data, scope shortcut or change outside the authorised review outputs was found.

### Wording, arrangement and research

The wording comparison covered the eight sampled target groups and ten additional passages: the opening BSD motivation, the fibre sign route, point-frame criterion, boundary proof, ind-étale generalisation, power-upgrade argument, extension-validity route, window coefficient calculation, the two amended manuscript reports (counted together), and the acceptance-file docstring. These were compared with the relevant OAI26lib definitions/proofs, OAI26TCD passages and the Stacks cone definition. No copied sentence, source table, figure, exercise list or numerical dataset was found. Standard formulas and forced technical names are shared. The OpenAI structures' field organisation is separately noted for licence review below.

For counting, one parenthesised source block is one locator group even if it names several files: OAI26lib supplies eight of the fifteen groups (the other seven are five manuscript section locators, the Stacks definition and KT03). Its folder/declaration organisation does not give the roadmap's layer structure: general homological algebra is pulled into Layer 0, Selmer conditions form Layer 1, local resolution determines Layer 2, and globalisation/window comparison determines Layer 3. The actual dependency paragraphs at lines 531–538, 848–870 and 1288–1304 force this progression; no free run of source chapters was adopted as a plan.

Source independence: 18 passage groups compared with 3 readable sources; no copied prose found. Largest share OAI26lib, 8 of 15 locator groups. Its folder/declaration organisation was compared with the roadmap's layers: independent organisation, with the stated dependencies forcing the common mathematical order. KT03 text remains uncertified.

Research link: The comparison is the characteristic-p input used by the OpenAI (2026) formal function-field BSD route in place of the syntomic comparison associated with Kato–Trihan (2003); this is stated in OAI26lib `Comparison.lean` and the README, with the one-primary-part implication described in OAI26TCD §1.1.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments,” covers the published-mathematics, personal-mathematics and importance tests for this OpenAI collection. The field is arithmetic geometry; its comparison serves function-field BSD. The general extensions have routes through native homological algebra and named suppliers, and the statable headlines elaborate.

## Not verifiable

- KT03, *Inventiones Mathematicae* 153 (2003), 537–592: settled as uncertified. Its cited main theorem was not opened; OAI26TCD's §1.1, §13.2 and reference [39] were opened. No renewed source request is appropriate.
- The external OpenAI formal development was read as text, not built. The claim that its closed term is accepted by Lean is recorded with the README's express qualification, “by the repository's own account.” This review's successful elaboration applies to this package's acceptance file only.
- The seven family suppliers and the Lang addition remain designs. Their mathematical clauses were read; the eventual ported files and final addition identifiers cannot yet be verified. This is the unchanged situation underlying settled C03, not a new claim that an implementation exists.
- Automatic checks set aside as false positives: unresolved-family-name leads refer to readable board designs, and the own-name leads refer to declarations in this package's `Suggested.lean`. Their contents and signatures were checked directly; no dependency- or section-check error was set aside.

## Source issues

- none

## For the human reviewers

- Licence: `Frame` and `EulerLift` in `packages/CrystalsAndSyntomicWindowsPartVI/Suggested.lean` retain field names and organisation from github.com/openai/math, `SelmerComplexes/Frame.lean` and `SyntomicCohomology/EulerLift.lean`. The manifest records the formal library as Apache-2.0; review reuse attribution.
- Port order: seven family suppliers remain board designs. The Lang addition and the two SchemeAndStackFoundations additions need their eventual identifiers and supplying changes resolved before this package is ported; this is the settled earlier C03 limitation.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "bb84d65e0d3c5469576acc1c0f9aab2d41642276", "job": "REV-PKG-CrystalsAndSyntomicWindowsPartVI~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
