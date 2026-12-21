<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41415#issuecomment-7923448948 -->
Review (codex) of febe888

Verdict: accepted

**Source independence:** 23 passages compared with 3 sources: the 15 sampled targets, 5 additional target passages and 3 Stacks local-cohomology statements. No copied prose identified. OAI26lib has the largest share, all 37 explicit target Locator paragraphs. Its module organisation and OAI26TCD's contents were compared: the roadmap joins separate algebraic and geometric inputs through 8.5→9.3→14.1, 11.2→12.4→14.1 and 13.2→14.1→14.3→15.3, rather than reproducing the manuscript's chapter arrangement.

**Research link:** OpenAI (2026), OAI26lib, proves `uniform_gap`, `master_gap` and `boundedExponent` and uses bounded exponent in its surface-exclusion assembly. The README connects these interfaces to the Tate-conjecture programme for divisors on surfaces; this is the documented research connection, not a claim that this package proves that arithmetic endpoint.

**Scope:** in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the unrefereed OpenAI/math development carrying detection, score gaps and bounded exponent. The field is algebraic geometry and linear algebra. The formal-source declarations and assembly establish the covered provenance and use; coherent cohomology, series and finite locally free direct images connect its lower layers to the pinned libraries.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Accepted: the previous finding is repaired, and no blocking finding remains. The restricted exclusion premise agrees with the filed theorem and fits the vault constructed in its proof. The source sample, computed adversarial cases, supplier interfaces and Lean elaboration support acceptance; there is one small correction and no format notes.

## C01 — Three supplier-section numbers collide with unrelated additions in open revisions.

The second to merge renumbers its additions and their citations. This package assigns SchemeAndStackFoundations §§0.32, 0.33 and 2.26 to monomial bases, frames and the two-lattice sequence. Pull request 4629 assigns §§0.32 and 0.33 to G-rings under strict henselization and universal injectivity, at `TauCetiRoadmap/SchemeAndStackFoundations/README.md:2662` and `:2680`. Pull request 7673 assigns §2.26 to the ℓ-adic Kummer sequence and the Tate module of the cohomological Brauer group, at that file's line 6697. These headings were checked at the open heads. The unrelated sections supply none of this package's three additions, so the collisions do not make those revisions mathematical dependencies.

## Verified sound

The review covers the 37 numbered targets, their routes and Checks, the three supplier additions, the Lean file, metadata and source manifest. No route-specific prime restriction, computational algorithm, dependency cycle, sorry-defined data or `set_option` was found. `topic = "math.AG"` and `core = true` agree with the subject. No maintainer notes were supplied. The authored mathematical files were not edited; the sources service appended StacksDualizing, whose bibliographic fields were completed from the chapter, without changing the two existing source entries.

### Previous review and changed passages

| previous remark | status | passage and verification |
|---|---|---|
| F01, called R01 in the previous adversarial table | repaired | In §15.8, README:1908–1911, Ω now fixes “sign the fixed sign of the Conventions” and the algebra ℬ_(R′qA,R′w), with index “[R′]² × {∗}”. In §15.9, line 1961, the assumption is “let Ω(D, δ, K, n) of 15.8 hold”. These are the domains of `Closed` and the premise of `blockade` in OAI26lib, BoundedGerbeExponent/Block.lean, extraction lines 34–42 and 57–70. |
| F01, implication used in bounded exponent | repaired | The route of §15.3 says the supplier's exclusion holds for every sign and vault, “in particular Ω of 15.8 holds”. Thus the stronger supplier is used to establish the weaker intermediate premise, without replacing that premise. |
| C01, addition numbers | still applicable, nonblocking | The two earlier collisions remain, and the same issue also occurs at §2.26. All three are C01 above. |

For q = 2 the restored sign is (1, −1, −1). The permitted index cardinalities at R′ = 1, 2, 3 are 1, 4, 9; cardinality 3 and the all-zero sign are outside Ω. The route uses R′ = R, where a tilt has R ≥ 1, exactly that sign, that coefficient algebra and a nonempty finite M. Empty Λ is allowed on both sides. The occurrences of exclusion, signs, working detectors and Ω elsewhere were checked: the opening headline, §14.3's uniformity Check and the supplier contract refer to the general exclusion; §§15.8–15.9 use Ω. No recurrence of the repaired strengthening was found.

The earlier repairs concerning tips and zero thickness also persist: at n = 1, m = 1, w = 2, the tips of constant sections are diagonal k·t, not diagonal k·1; at n = 0 the tile source and target are both zero. The geometric expansion statements use positive thickness, as their defining marked points require.

### Source sample

All fifteen seeded targets were compared with the source text. OAI26lib means commit 25d68c0, with module paths below AlgebraicGeometry/FunctionFieldBSD; module and declaration names are its locators, not printed theorem numbers. Its algebraically closed geometric statements were distinguished from the roadmap's separably closed extensions. The latter use the stated local-coordinate, principal-parts and linear-algebra arguments, rather than a claim that the source already has that generality. No author-flagged unverified locator remains in the package.

| target | source locator opened | hypotheses and statement checked |
|---|---|---|
| 8.1 Jets and bands | LaurentJets/Core.lean, `Jet`, `Band`, coefficient maps; Bounds.lean | finite S makes the uniform lower bound equivalent to the product description; horizontal truncation, vertical subring and dimension nw·#S agree |
| 8.4 Meromorphic jets | LaurentJets/Mer.lean, `HasExpansion`, `mer`; MerAlgebra.lean and MerTensor.lean | common pole clearing, products, line twists, and section expansions; arbitrary poles elsewhere are not admitted |
| 9.2 Splittings and scalar bounds | ThickenedCross/Split.lean, `Split`, `ScalarBounds`, `Interpolates` | AB = 1, meromorphic columns and dual rows, both order bounds, approximation preserving x-order, and separation |
| 9.5 Scalar spaces and rows | BoundedGerbeExponent/Veil.lean, `veil`, `veil_smul_horiz`, `horiz_prod`, `veil_le_twist`, `finrank_veil`; Row.lean | nonnegative twist increment, h ≥ 1, coarse allowance 2dhg, n² factors and twist difference 6n²+n³; correction is by an invertible vertical gauge |
| 10.1 Stages | FrobeniusGraphDetection/Spec.lean, `Stage`, `Stage.fil`, `TwistsOK` | q ≥ 2 is a characteristic-prime power, F is a k-algebra endomorphism killing the ideal, and symbol weights are positive and below q |
| 10.5 Defects and domination | same, `branchDim`, `pairDefect`, `graphDefect`, `Better` | quotient-image dimension, denominators #ι, #ι² and #ι^(q+1), and the reversed inequalities for defects agree |
| 11.1 The constraint system | FrobeniusGraphDetection/System.lean, `Check`, `read`, `rel`, `answers`, `padding`, `raw`; Shift.lean and Twist.lean | bags have mass < q; ν₀ is the forward shift; pair spectators are killed modulo the first ideal layer; full relation is a preimage |
| 11.2 The test | FrobeniusGraphDetection/Realize.lean, `realize`; System.lean, `generated_rel`, `read_plug`, `systemTest` | one finite test before ι and S; the relation and padding terms give rank + answers = raw + padding |
| 12.2 The vacuum bound | FrobeniusGraphDetection/VacCode.lean, `keep`, `mark`, `count`, `bound_of_invisible`; VacBase.lean, `Hidden.zero` | finite dimension and nonempty σ; one anchor for every nonempty bag; the surviving deficit is #σ^(q+1) |
| 14.2 Rows, pushes and the round gap | UniformRankGap/Master.lean, `Pushed`, `RowGap`, `RoundGap` | zero-sum correction, fixed signed row sums, every push and matching margin, then eventual e after the level and finite-range family |
| 14.3 The score gap on a board | UniformRankGap/Master.lean, `MasterGap`; Gap.lean, `schedule`, `master_gap` | A,T,b,w,test,δ precede n; R,U,w_c depend only on n; algebraic closure, prime characteristic, (EB), rank-one input and geometric gap are supplied |
| 15.4 The digit basis | BoundedGerbeExponent/DigitBasis.lean, `digit_basis` | positive n and scale, tilt over k, a basis of cochains patched at the marks; the roadmap includes the necessary c_U scaling |
| 15.6 The vault | BoundedGerbeExponent/Vault.lean, `vault`, `Fit`, `good` | transfer, both W-detection hypotheses, R² index size and the complete error budget are present |
| 15.7 Read-out | BoundedGerbeExponent/Letters.lean, `transMatrix`, `patch`, `patch_deep`, `transpose_frame` | vanishing below total degree h and w+h ≤ l; the resulting bundle is isomorphic to E and its columns lie in the stated horizontal space |
| 15.10 Choice of scale | BoundedGerbeExponent/UniformBound.lean, `room`, `boundedExponent` | K = 82+52c; threshold includes 6,d,m,w,2d; the displayed inequalities imply every clause of the size condition |

Additional comparisons included §0.13 against CoherentSheaves/BoundEval.lean and BoundFactor.lean; §§8.2–8.3 against Tile.lean and Expansion.lean; §8.5 against Principal.lean; and §15.3 against Exponent.lean and UniformBound.lean. `uniform_gap` in FrobeniusGraphDetection/Law.lean has a proof body and exactly the finite-dimensional stage interface of the Lean headline. The final assembly in UniformRankGap/Gap.lean, extraction lines 501–564, makes the choices in the order claimed. `span_eq_of_low` in ThickenedCross/WarpApprox.lean, lines 80–98, is algebra over an arbitrary field, supporting the use of that step after the separably closed geometric inputs. The recovery route uses scalar rigidity at 3T, 6T, 9T and 12T; the supplier's m ≤ 4 clause reaches all four.

The two-lattice addition was checked against StacksDualizing, Lemmas 47.9.1 (0A6R), 47.9.7 (0AM0) and 47.10.3 (0956). Flat excision applies to completion with unchanged residue quotient. The Noetherian module comparison allows arbitrary modules. The single nonzerodivisor makes the extended Čech complex have only degree-one cohomology, and affine U removes positive-degree cohomology on the complement. This proves the claimed exact sequence and vanishing without assuming E finite locally free.

OAI26TCD's Theorem 5.1, printed p. 25, and Corollary 7.2, printed p. 38, were read at their actual statements, including the preceding hypotheses they reference. The comparison retains their different asymptotic rank fractions, scales and finite-field setting; it does not identify them with the package's exact score or bounded-exponent statements.

### Computed adversarial cases

The table records explicit values, including negative controls. Degenerate cases of the unchanged text are included rather than relying on the previous report's uncomputed assurances. These are tests of the statements and conventions, not claims that a few instances prove the general theorems.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.13 factoring | P¹, M = O, a = 1 | Ax²+Bxy+Cy² = x(Ax+By)+y(Cy), through O² | agrees | none |
| 0.13 regularity Check | elliptic curve, L = O(P), t = 1,2 | h⁰(L)=1 with base point P; L² generated, kernel L⁻²; h¹(O)=1, h¹(L)=0 | kernel regular at 3, not 2 | none |
| 8.1 bands | n=2,w=3, one mark | basis 1,t,t²,xt⁻¹,x,xt; dimension 6 = 2·3 | agrees | none |
| 8.1 product restriction | n=w=1 | π(t⁻¹)π(t)=0; π(t⁻¹t)=1 | unrestricted multiplicativity correctly excluded | none |
| 8.2 zero thickness and carry | n=0,R=2; then p=(1,1), f_p=t⁻¹ | zero spaces have dimensions 0=0; carry 1 gives xt⁻¹ of horizontal order 0, input order −1=0−1 | both directions agree | none |
| 8.2 band dimension | n=w=1,R=2,#S=2 | 4·1·1·2=8=2·2·2 | agrees | none |
| 8.3 expansion and constants | xw on D₂; λ in F₄ outside F₂ | Y: x(1−t); W: xt; absolute Frobenius sends λ to λ²≠λ | over-k and scaled-inflation conventions necessary | none |
| 8.4 pole clearing | z=t⁻¹ at a Y mark | α_Yz=t·t⁻¹=1; α_Yα_W=t(1−t), α_Y+α_W=1 | permits marked poles and clears them | none |
| 8.5 principal law | P¹, O and O(−2∞) | kernel/cokernel dimensions (1,0) and (0,1); second quotient has basis u | correct signs and quotient | none |
| 9.1 tips | n=1,m=1,w=2, constant a | t_m(a)=at; diagonal 1 has order 0<1 | repaired constant-section example holds | none |
| 9.2 splitting | unit bundle; zero candidate A | A=B=1 gives AB=1; A=0 gives AB=0≠1; scalar K=0 fails separation on 1 | definitions distinguish wrong maps | none |
| 9.3 fitting | n=w=1,m=2,z=t⁻¹ | tip π(t)=0, vertical order −1; fitting requires 3≤1 | excluded negative control | none |
| 9.3 detection width | E=H on D₁,b=0,w=1 | tip α_W is 1 on Y and 0 on W; required width at least 4>1 | narrow width fails as stated | none |
| 9.4 matching | R=2,#I=2; I empty | 4·2=8; 4·0=0; the reverse 8a=4 has no natural solution | matching direction and empty case correct | none |
| 9.5 growth and rows | h=1,d=4,g=w; n=2 | allowances 8w and refined 4w; 6n²+n³=24+8=32, coarse increment 256 | estimates consistent | none |
| 10.1 stage | dual numbers in characteristic 2 | (ε)²=0; F(ε)=0,F(1)=1; identity sends ε to ε≠0 | valid stage; wrong F excluded | none |
| 10.2 graph | dual numbers, H⁺ at 0 equal C and others k, V=0 | F graph span k, codimension 1; identity graph span C, codimension 0 | singles out the twisted position | none |
| 10.3 recovery | singleton σ,v=0,S=0,x_i=1 | tests give 0; conclusion asks 1∈0 | recovery is substantive | none |
| 10.3 empty σ | q=2 | no words on Off(i): 0²=0; no conclusion instances | recovery automatic in this boundary case | none |
| 10.4 evaluation | dual numbers,H=V=H⁺=k·1,v=1,ζ=ε | span clauses: C⊆C at n=1,k⊆k at n=2; cε∈k iff c=0 | independence and evaluation agree | none |
| 10.5 normalisation | dual numbers,H=k·1,index singleton | dim₁(H)=dim₂(H)=1; dim₁(C)=1,dim₂(C)=2 | quotient-image convention correct | none |
| 11.1 bags and signs | q=3, weights 1 and 2; w at {z₁} | four bags with rooms 3,2,1,1; ν₀w=w+v whereas u₀⁻¹w=w+2v | forward/inverse distinction detected | none |
| 11.1 larger q control | q=4,char 2,ε²=0 | λ²=0 and (1+λ)²=1, so u=u⁻¹ | avoids false universal q≥3 distinction | none |
| 11.2 test | C=k,char 2,q=2,one twist,no symbols,one index | 6 cross+2 pair+1 full checks; raw=10, answers=1; padding 2/1, ranks 11/10 | 11+1=10+2; 10+1=10+1 | none |
| 12.1 adapted basis | P=k(1,0),Q=k(0,1),F₁=k(1,1) in k² | dim((P+F₁)∩(Q+F₁))=2; dim((P∩Q)+F₁)=1 | incompatible third line excluded | none |
| 12.1 charged bound | toy charged/vacuum slots | charged: 1≤1+0; vacuum: 2>1+0 | charge necessary | none |
| 12.2 vacuum bound | toy vacuum,σ singleton | answers+tail+#σ³=1+0+1=2=padding | attained | none |
| 12.3 price count | dual numbers,H=k·1 | prices 2 and 1; counts ≥1 and ≥2 are 2 and 1, equal dim(H+𝔞) and dim H | domination count has correct direction | none |
| 12.4 detection headline | same toy,ρ=1 | charged score 10; vacuum score 11; 10+1³=11 | nonzero gap attained | none |
| 13.1 stage of a board | q=2,A=1,band width 2 | ideal (e) has square 0; Inf_Q(e)=c_Qe²=0 | scalar c_Q does not spoil nilpotence | none |
| 13.2 threshold and rigidity | K₀=3,i=5,6; T=1 | floor(i/2)−3=−1,0; required twists 3,6,9,12 all ≤4·3T | stated ranges sufficient | none |
| 14.1 warp signs | q=2, signed weights (1,−1,−1) | full weighted sum 2·1−1−1=0; pair sums 1−1=0 | balanced graph inputs | none |
| 14.2 Frobenius push | surface over perfect field,p=2,e=1 | rank multiplier 2²=4, versus curve multiplier 2 | uses surface rank, retained on thickening by base change | none |
| 14.3 score-gap scale | q=2,m=1,n=6,s=103,ρ=1/4 | 6⁴⁰≤2¹⁰⁴≤6⁴¹; 6³≤2¹⁰³; δ=(1/4)³=1/64 | scale and positive fixed gap fit | none |
| 15.1 frames and flatness | dual-number finite flat cover,rank-two module; closed point immersion | product frame rank 4=2·2, base change still 4; ε kills k but not a nonzero free k[ε]/ε²-module | correct product basis; nonflat map excluded | none |
| 15.2 imperfect field | k=K(s),char 2,e=1 | ρ₁=4·[k:k²]=8; coefficient and geometric digits give 2³=8 | 4r would make the hit vacuous; corrected form avoids it | none |
| 15.3 boundary | trivial level N=1 | weight x=1 is nonbad,0<1≤κ for κ≥1 | no degeneracy obstruction | none |
| 15.4 digit basis | R=2,n=1; R=1 | four vectors 1,t,x,xt; rank 4=R²; at R=1 basis is 1 | matches cochain basis after patching | none |
| 15.6 vault budget | n=6,m=d=3,R=6⁴⁰,c=0 | cost=7776·R·6²⁰=R·6²⁵≤R²; R²=6⁸⁰≤6⁸² | good-vault allowance holds | none |
| 15.7 read-out | h=w=1,l=2 | forbidden a=b=0 gives t⁻¹ of order −1; allowed a=0,b=1 gives 1; error order l−h=1≥w | vanishing hypothesis ensures horizontal columns | none |
| repaired 15.8 | q=2,R′=1,2,3 | sign (1,−1,−1); index sizes 1,4,9; at R′=2 algebra ℬ_(2qA,2w) | constructed vault lies in Ω; size 3 excluded | none |
| 15.9 pressing | size degree c,threshold e₀ | infinitely many e minus the finite set {0,…,e₀−1} remains infinite; K in Ω and size is the same 82+52c | one common e exists | none |
| 15.10 scale | n=6,m=d=3,w=6,c=0 | K=82;432≤1296; R²≤6⁸²; repertoire bound raised to power 0 is 1 | all inequalities compatible | none |
| addition 0.32 | R=2,thickness 4 then 5; imperfect coefficient field | 4=2·2;5 is not divisible by3; over F₂(s) actual-square rank4 versus coefficient-fixing rank2 | truncation and coefficient distinctions correct | none |
| addition 0.33 | product frames for dual-number cover | rank4=2·2; projection matrix I₄; after t=0 still I₄ | base-change and projection directions correct | none |
| addition 2.26 | double line; doubled origin of A² | double-line kernel k,cokernel0,χ=1; doubled-origin H² contains class u⁻¹v⁻¹≠0 | nonreduced case works; missing parameter hypothesis fails | none |

Zero bands at n=0 or w=0 and empty index sets have zero dimension; the density and score divisions use Lean's total real division. The headline requires nonempty indices and positive density, so none of its divisions has denominator zero. The zero algebra admits no positive-density independent section family. Naturality in the two-lattice sequence uses the difference of the two restrictions; on P¹ its kernel consists of equal constants, not opposite constants.

### Lean acceptance test and pinned library audit

The actual Suggested.lean elaborated with exit 0. Its only warning is that `detection_law`, line 337, uses `sorry`. A separate copy with `#check @name` for every one of its 27 named declarations also elaborated. The displayed types retain the finite-dimensional coefficient algebra, characteristic-prime-power stage, two finite nonempty indices, positive density, charge and domination. The existential test precedes all slot and index data. No binder or generality repair was needed.

The only admitted theorem is `detection_law`. Separate copies replacing its `sorry` by each of `simp`, `rfl` and `infer_instance` failed to close the goal. The first leaves the test-existence goal, the second is not a reflexive equality and the third is not a class goal. Searching the actual carriers and conditions found no one-library-lemma proof. There are no admitted numerical examples, boundary theorems or definition restatements to delete.

The README headlines are the principal law, detection law, board score gap and bounded exponent. Detection is stated. The other three are explicitly named in the module docstring, with the missing panels, small-étale Godement cochains, cochain-model twisted bundles, boards, levels and admissible families. The extra expansion, geometric-gap and push interfaces are named there too. No stand-in is substituted. The native Godement construction is on a topological space (`TauCeti/Topology/Sheaves/Godement/Basic.lean:18`, and `TauCeti/Topology/Sheaves/Cohomology/Godement/Basic.lean:15`); it does not provide those small-étale cochain rings or their twisted bundles. The simpler slot and detector definitions are expressly attributed to RankTestsAndBlockApproximation §8.1 and use this package's namespace. All the README's claimed local Lean names resolve in Suggested.lean.

The following pinned declarations were opened, with their hypotheses, rather than inferred from similar names:

| declaration | pinned file and line | comparison |
|---|---|---|
| `Basis.piTensorProduct` | `Mathlib/LinearAlgebra/PiTensorProduct/Basis.lean:36` | finite position set and a basis in every factor give the word basis |
| `Submodule.finrank_sup_add_finrank_inf_eq` | `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:53` | both subspaces finite-dimensional; used in the dimension counts |
| `LinearMap.finrank_range_add_finrank_ker` | same file:173 | finite source; the constraint spaces meet this hypothesis |
| `Finset.all_card_le_biUnion_card_iff_exists_injective` | `Mathlib/Combinatorics/Hall/Basic.lean:116` | the finite threshold matching in §12.3 |
| `Module.free_of_flat_of_isLocalRing` | `Mathlib/RingTheory/LocalRing/Module.lean:300` | finite flat modules over a local ring are free |
| `Module.Basis.smulTower` | `Mathlib/RingTheory/AlgebraTower.lean:125` | composite basis consists of products, with the scalar tower |
| `Algebra.IsUnramifiedAt.map_eq` | `Mathlib/RingTheory/Unramified/LocalRing.lean:151` | localised maximal ideal equality for an essentially finite-type unramified algebra |
| `PowerSeries.order_expand`, `MvPowerSeries.order_expand` | `Mathlib/RingTheory/PowerSeries/Expand.lean:118`; `Mathlib/RingTheory/MvPowerSeries/Expand.lean:160` | nonzero expansion parameter multiplies order |
| `TauCeti.MvPolynomial.basisExpand`, `TauCeti.Polynomial.expandBasis` | `TauCeti/RingTheory/MvPolynomial/Expand.lean:260`; `TauCeti/RingTheory/Polynomial/ExpandBasis.lean:90` | existing polynomial bases are cited by addition 0.32, not planned again |
| `TauCeti.LaurentSeries.Level.basis` | `TauCeti/RingTheory/LaurentSeries/Level/Basis.lean:225` | field coefficients only; not the arbitrary-ring series and truncated two-variable statement of addition 0.32 |
| `TauCeti.IsStrictlyHenselianLocalRing` | `TauCeti/RingTheory/Henselian/Strict.lean:99` | henselian local ring with separably closed residue field; does not assert perfectness |
| `Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom` | `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean:147` | quasi-coherent module and affine map, arbitrary base change |
| `Scheme.Modules.isFiniteLocallyFree_pushforward` | `TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean:236` | finite, flat, locally finitely presented map and finite locally free module |
| `Scheme.Hom.pushforwardTensorPullbackIso` | `TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean:187` | projection formula with finite locally free second factor; frames addition keeps this condition |
| `Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension` | `TauCeti/AlgebraicGeometry/Frobenius/Smooth.lean:95` | relative dimension n gives rank p^n |
| `Scheme.Hom.relativeFrobenius_fst` | `TauCeti/AlgebraicGeometry/Frobenius/Relative.lean:89` | composing with the twist projection gives absolute Frobenius |
| `Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` | `TauCeti/AlgebraicGeometry/Cohomology/Affine.lean:252` | positive cohomology vanishes for quasi-coherent modules on an affine scheme |

The last seven `Scheme` names have the enclosing namespace `AlgebraicGeometry`. The elementary `PowerSeries`, `LaurentSeries`, `PiTensorProduct`, `Submodule.pi` and `Module.finrank` carriers also resolve at the pins. Object searches covered monomial decompositions, finite direct-image frames, cohomology via punctures, adapted bases, jets, stages, graph defects and uniform detector gaps. The existing Laurent field basis and the ordinary topological Godement resolution are related objects with narrower or different statements, not missing headline carriers. No duplicate fully qualified declaration of this package was found.

### Suppliers and ownership

The base roadmap was resolved in `packages/RankGapsOnThickCrosses/design/README.md`, after reading the package index; absence from main or the open-pull-request index is not absence from the board. It is an earlier supplier in the merge order. The three additions belong to SchemeAndStackFoundations on main, at the ends of its Layers 0 and 2; their statements use general rings, schemes and modules rather than board-specific data. The polynomial case, ordinary projection formula and ordinary finite locally free pushforward are cited to their existing owners.

For the following table, B means the base README just named, SSF means `TauCetiRoadmap/SchemeAndStackFoundations/README.md` on main, RT means `TauCetiRoadmap/RankTestsAndBlockApproximation/README.md` at pull request 7661, and PP means `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md` at pull request 7654. Each entry was resolved to its statement, not just its heading.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RankGapsOnThickCrosses §§0.3,1.2–1.4,2.2,2.5,6.3 | B:233,679,721,812,913,1005,1749 | yes | point system, panel coordinates, two tilt isomorphisms, push class, normalisation |
| 0.13 | RankGapsOnThickCrosses §0.4 | B:299 | yes | regularity, generation and tensor rule, uniformly in the bundle |
| 8.1 | RankGapsOnThickCrosses §1.1 | B:649 | yes | flags and axes |
| 8.2 | SchemeAndStackFoundations §0.32 | addition monomial-bases-rth-powers.md:1 | yes | coefficient-fixing series substitution and truncated bases |
| 8.3 | RankGapsOnThickCrosses §§1.2,1.3,2.1 | B:679,721,877 | yes | local parameters, tilt pullback and geometric-point product rings |
| 8.4 | RankGapsOnThickCrosses §2.3 | B:940 | yes | sections, matrices, tensor products and duals |
| 8.5 | RankGapsOnThickCrosses §§1.2,2.3 | B:679,940 | yes | marked thick curve and neutral-bundle interpretation |
| 8.5 | SchemeAndStackFoundations §2.6 | SSF:4913 | yes | coherent Serre vanishing for lifting after a large ample twist |
| 8.5 | SchemeAndStackFoundations §2.26 | addition two-lattice-sequence.md:1 | yes | nonzerodivisor parameters and affine complement give both lattices |
| 9.1 | RankTestsAndBlockApproximation §8.1 | RT:716 | yes | slots, test output and score |
| 9.1 | RankGapsOnThickCrosses §2.9 | B:1241 | yes | warps and their weighted products |
| 9.3 | RankGapsOnThickCrosses §§2.3,2.6,6.3,7.1 | B:940,1038,1749,1847 | yes | twists and bounds, normalised cohomology, graph bundles |
| 9.3 | SchemeAndStackFoundations §2.6 | SSF:4913 | yes | coherent finiteness and vanishing above the dimension |
| 9.5 | RankTestsAndBlockApproximation §8.2 | RT:729 | yes | Kronecker words and correction interface |
| 9.5 | RankGapsOnThickCrosses §§0.6,6.4 | B:411,1807 | yes | divisor sequences and invertible correcting matrices |
| 10.1 | RankTestsAndBlockApproximation §8.1 | RT:716 | yes | slots, with the extension to arbitrary C stated in the Layer 10 opening |
| 11.2 | RankTestsAndBlockApproximation §8.1 | RT:716 | yes | finite tagged tests and their outputs |
| 12.4 | RankTestsAndBlockApproximation §8.1 | RT:716 | yes | score is rank divided by #ι^(q+1) |
| 13.1 | RankGapsOnThickCrosses §1.3 | B:721 | yes | board and its tilt, with the constant handled in the Conventions |
| 13.2 | RankGapsOnThickCrosses §§0.6,1.3,6.3 | B:411,721,1749 | yes | positive restriction kernels, board and full evaluation-goodness including m≤4 |
| 14.1 | RankGapsOnThickCrosses §§2.9,6.3,7.1 | B:1241,1749,1847 | yes | balanced pair/full warps, vacuum, charged data and ahead condition |
| 14.2 | RankGapsOnThickCrosses §§0.8,1.3,2.8,6.4 | B:476,721,1169,1807 | yes | Frobenius thickening square, tilt, level and correction |
| 14.2 | RankTestsAndBlockApproximation §8.1 | RT:716 | yes | the same slot-score normalisation |
| 14.3 | RankGapsOnThickCrosses §§0.2,2.8,2.9,3.1,3.3,4.1,4.2,5.2,6.2,6.3,6.4,7.2 | B:182,1169,1241,1330,1404,1484,1510,1621,1699,1749,1807,1877 | yes | (EB), transported levels, batches, readiness/motions, regularisation, barrier, supply, vacuum and the two comparisons |
| 15.1 | RankGapsOnThickCrosses §§0.2,2.1–2.3,2.5 | B:182,877,913,940,1005 | yes | stalk direct image, cochain frames, direct-image class and its vector bundle |
| 15.1 | SchemeAndStackFoundations §0.33 | addition frames-finite-direct-images.md:1 | yes | products of frames, projection formula and base change in coordinates |
| 15.2 | RankGapsOnThickCrosses §§0.8,1.2,2.3,2.8 | B:476,679,940,1169 | yes | Frobenius fibre and thickening, panel, twisted bundles, calmness of weighted objects |
| 15.2 | RankTestsAndBlockApproximation §§1.1,1.3 | RT:37,79 | yes | repertoires and approximation, with one common repertoire and automorphism |
| 15.2 | SchemeAndStackFoundations §0.29 | SSF:2458 | yes | relative Frobenius rank and factorisation; coefficient-field degree is added explicitly |
| 15.3 | RankGapsOnThickCrosses §2.8 | B:1169 | yes | a level is trivial on all D_m, so the redundant restriction premise is discharged |
| 15.3 | RankTestsAndBlockApproximation §§4.1,6.2,8.7 | RT, named sections; §8.7:858 | yes | Euclidean-price implication, recipe exclusion and uniform detector exclusion; last implies Ω |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4(c) | PP:570 | yes | a planar price system with Euclidean wires over every field |
| 15.4 | RankGapsOnThickCrosses §1.3 | B:721 | yes | U_n has rank R²; U is over k |
| 15.6 | RankTestsAndBlockApproximation §8.2 | RT:729 | yes | goodness has exactly the two dimension-error inequalities used |
| 15.7 | RankGapsOnThickCrosses §2.3 | B:940 | yes | change of gauge gives an isomorphic neutral bundle |
| 15.7 | RankTestsAndBlockApproximation §8.2 | RT:729 | yes | affine reading of the letters |
| 15.8 | RankTestsAndBlockApproximation §1.7 | RT:159 | yes | common repertoire, automorphism, size n^K and error n⁻³⁰ |
| 15.8 | RankTestsAndBlockApproximation §8.2 | RT:729 | yes | fixed-sign working detector; its definition permits the restricted Ω domain |
| 15.9 | RankGapsOnThickCrosses §2.8 | B:1169 | yes | g^N=1 and calm restrictions make the periodic extension usable |
| 15.9 | RankTestsAndBlockApproximation §1.7 | RT:159 | yes | compression at the chosen scale is lightness with the same K,n |
| addition 0.32 | SchemeAndStackFoundations §0.8 | SSF:699 | yes | étale coordinates at a smooth rational point |
| addition 0.33 | SchemeAndStackFoundations §0.4 | SSF:362 | yes | direct images and projection formula; coordinate compatibility is the added statement |
| addition 2.26 | SchemeAndStackFoundations §2.6 | SSF:4913 | yes | affine quasi-coherent acyclicity |
| addition 2.26 | SchemeAndStackFoundations §2.7 | SSF:4989 | yes | localisation triangle, excision, module comparison and flat excision |

The related repartition statement in AlgebraicCurves §4.2 concerns divisors and all places on a function field; it is not the quasi-coherent, potentially nonreduced finite-support statement here. The proposed downstream Parts IV and V are described as proposed and are not suppliers. Object searches in main, open heads and board packages found no second owner of the stage/recovery/detection construction or the geometric join. The adapted-basis result here concerns a filtration together with two compatible subspaces; NilpotentLieHeightsAndFiltrations §1.4 supplies a basis drawn from a spanning set adapted to one flag, with an additional rational height bound, but not simultaneous adaptation to the two subspaces P and Q here.

Both scheduling commands returned exit 0:

```text
depcheck: 67 roadmaps, 242 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read RankTestsAndBlockApproximation, TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, PressureLawsAndTaggedPackets and ArithmeticTensorPricesPartII; slots, detector tests, vaults and detector exclusion belong to RankTestsAndBlockApproximation; planar prices in positive characteristic belong to PlanarPricesInPositiveCharacteristic; tensor-price foundations belong to ArithmeticTensorPricesPartII. TwistedBundlesAndHermitianPencils owns different Brauer/Kummer and good-push interfaces; no shared owned construction was identified with PressureLawsAndTaggedPackets. The closest-main and result-heading lists supplied no additional roadmaps. No second copy on main, dropped cited id or conflicting change to this roadmap was found.

Downstream use: detection law, 6 clauses: stage over finite-dimensional C → 10.1; slots and scores → RankTestsAndBlockApproximation §8.1; vacuum/density → 10.4; charged family → 10.4; domination → 10.5; one uniform test and score inequality → 11.2 and 12.4, stated by `detection_law`. Its native Lean interface elaborates.

Downstream use: score gap, 6 clauses: board over algebraically closed k of prime characteristic → RankGapsOnThickCrosses §1.3; fixed positive A,T,b,w,test,δ → 14.3; tilt scale n⁴⁰≤R≤n⁴¹ → 14.3; vacuum pushes and W-detection → 14.2; eventual Frobenius-pushed rows → 14.2 and RankGapsOnThickCrosses §0.8; zero-sum correction and signed gap → 14.1–14.2. The docstring correctly records the missing geometric carriers.

Downstream use: bounded exponent, 6 clauses: levels and nonbad weights → RankGapsOnThickCrosses §2.8; admissible positive-rank compressed family → 15.2; uniform κ before the level → 15.3; common detector and scale → 14.3 and 15.10; exclusion at that scale → RankTestsAndBlockApproximation §8.7(b), restricted to Ω in 15.8; passage from letters to a nonbad weight → 15.4–15.9. Unconditional availability in prime characteristic uses PlanarPricesInPositiveCharacteristic §6.4(c).

### Fidelity to the filed text

The comparison is with the filed text of board issue 40651. The nine numbered sections are accounted for below. The source's proved statements remain targets, with the source proof locators and full/outlined routes; they have not been recast as conjectures. Historical corrections were checked against their stated witnesses, including the tilt constant and the imperfect-field Frobenius rank.

| filed section | carried by | comparison |
|---|---|---|
| §8 | 8.1–8.5; additions 0.32 and 2.26 | jets, all natural thicknesses for tiles, expansion/principal laws and their naturalities; corrected FT1 scaling; algebraically closed cases retained; polynomial case cited to Tau Ceti |
| §9 | 9.1–9.3 and 0.13 | margins, splitting, adequacy, slot and graph-defect identities; general factoring input separated without losing its use |
| §10 | 10.1–10.5 and 12.4 | stage, both tests of recovery, vacuum clauses, charge and domination retain their quantifiers; detector chosen before the compared data |
| §11 | 11.1–11.2 | system, relations, padding and the uniform realisation identity |
| §12 | 12.1–12.4 | charged/vacuum bounds, normalised comparison and detection, including σ nonempty for the vacuum estimate |
| §13 | 13.1–13.2 | symbols and recovery; algebraically closed specialization is included; scaled inflation follows FT1 |
| §14 | 14.1–14.3 | geometric gap, row/round gap and the full order of uniform choices; supplied (EB) and rank-one inputs retained |
| §15 | 9.4–9.5 and 15.1–15.10; addition 0.33 | digit/scalar/row steps moved; frames and smooth completed-local bases restored in the additions; corrected FT2 Frobenius rank and FT4 push hypotheses; Ω restored by the previous F01 |
| §16 | Scope and ownership | manuscript statements, all listed differences and the seven-input assembly comparison carried; arithmetic consequences remain outside this roadmap |

The filed RT numbering follows the same objects to RankTestsAndBlockApproximation §§1.1,1.3,1.7,4.1,6.2,8.1,8.2,8.7. The general additions stay with SchemeAndStackFoundations, now under §§0.32,0.33,2.26. The cochain stalk/direct-image inputs are supplied by the base roadmap's §§0.2 and 2.5. The filed completion and frame clauses that the original package report marked absent are present in the current additions. The narrowed zero-thickness tile statement and strengthened Ω premise are no longer departures.

Filed text: 9 sections compared (§§8–16); departures: none.

### Beyond the filed text

The package adds separably closed versions of the geometric laws, the explicit tilt constant, corrected absolute-Frobenius ranks for finite imperfection degree, general quasi-coherent two-lattice exactness, arbitrary-ring series decompositions, coordinate descriptions of finite direct images, and unconditional bounded exponent through the named planar-price supplier. The acceptance signature and the additional negative-control Checks are also additions. The computations and supplier/source comparisons above cover these extensions as well as the filed specializations.

## Not verifiable

No required source text was unavailable, and no missing-reference request was needed. The external OpenAI development was read as text; its proof bodies were not rebuilt. Elaboration here checks the package's acceptance signature, not the truth of an admitted theorem. The mathematical assessment is the source/interface review and computations recorded above.

Automatic checks set aside as false positives: the three SchemeAndStackFoundations addition ids classified as depending on unrelated open revisions are actual numbering collisions, recorded as C01. The schematic “§k.n” is not a missing section, and the base roadmap is present on the board. The six flagged Stage names are declarations in this package's Suggested.lean, confirmed by elaborated types.

Source independence: 23 passages compared with 3 sources: the 15 sampled targets, 5 additional target passages and 3 Stacks local-cohomology statements. No copied prose identified. OAI26lib has the largest share, all 37 explicit target Locator paragraphs. Its module organisation and OAI26TCD's contents were compared: the roadmap joins separate algebraic and geometric inputs through 8.5→9.3→14.1, 11.2→12.4→14.1 and 13.2→14.1→14.3→15.3, rather than reproducing the manuscript's chapter arrangement.

Research link: OpenAI (2026), OAI26lib, proves `uniform_gap`, `master_gap` and `boundedExponent` and uses bounded exponent in its surface-exclusion assembly. The README connects these interfaces to the Tate-conjecture programme for divisors on surfaces; this is the documented research connection, not a claim that this package proves that arithmetic endpoint.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”) covers the unrefereed OpenAI/math development carrying detection, score gaps and bounded exponent. The field is algebraic geometry and linear algebra. The formal-source declarations and assembly establish the covered provenance and use; coherent cohomology, series and finite locally free direct images connect its lower layers to the pinned libraries.

## Source issues

- none

## For the human reviewers

- Suggested.lean adapts definitions from OpenAI/math, especially FrobeniusGraphDetection/Spec.lean. The manifest records Apache-2.0 provenance; the project should settle attribution and licence obligations for these adaptations.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "febe88877bfc399b98e9e8396e5349b51081383f", "job": "REV-PKG-RankGapsOnThickCrossesPartII~5", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
