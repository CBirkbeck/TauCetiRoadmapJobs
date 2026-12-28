# Review of PivotalSpherical (pull request #7706 at 7e560b3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 313 changed lines since `8c4420f`. Checked the added Layer 12 and its Lean declarations, its sources and suppliers, downstream uses, preservation of the existing roadmap, fingerprint classifications and automatic checks. No blocking finding remains; there are three small corrections and one format note, two corrections concerning untouched text for separate changes. The deferred fingerprint issue is resolved, and nothing requires a human decision beyond final approval.

## Deferred findings

- D01 — resolved: the ModularCategoryCongruenceAndGalois entry now has digest `c59f67d0…`; all nine transitions are classified editorial.

## C01 — Untouched text: the nondegeneracy declaration in the README's supplier contracts is misnamed

In `TauCetiRoadmap/PivotalSpherical/README.md`, line 1191, `TauCeti.leftDim_ne_zero_of_simple` cannot be resolved at the pin. The available result is `TauCeti.leftDim_ne_zero_of_surjective`, in `TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`, line 59, with nonzero-object and surjectivity hypotheses. A separate change would replace the name and state those hypotheses; this pull request did not introduce the pointer.

## C02 — Untouched text: the Deligne-product availability descriptions predate the pinned implementation

The Layer 6 line of `TauCetiRoadmap/PivotalSpherical/Suggested.lean`, lines 39–40, includes the Deligne product among constructions absent from the pin. The supplier paragraph in `TauCetiRoadmap/PivotalSpherical/README.md`, lines 1210–1215, likewise leaves the universal property and monoidal and rigid structures to §6.4. The pin contains `TauCeti.DeligneProduct`, `DeligneProduct.lift`, `DeligneProduct.liftUnique`, `LinearTensor.instMonoidalCategory` and `LinearTensor.instRigidCategory` in `TauCeti/CategoryTheory/Linear/DeligneProduct/`. A separate change would update these availability descriptions and name the implementations in §6.4 while preserving its statement.

## C03 — The conclusion of the Check in §12.4 should retain the word “monoidally”

The last sentence of `TauCetiRoadmap/PivotalSpherical/README.md` §12.4, line 1046, says “A category need not be `k`-linearly equivalent to its conjugates.” As a conclusion about the preceding example this loses the relevant structure: both pointed categories have the same underlying linear category of three-graded vector spaces, while their associator classes are distinct. Write “A fusion category need not be `k`-linearly monoidally equivalent to its conjugates.”

## N01 — The module docstring could distinguish the prose-only comparisons from the unavailable F-symbol model

In `TauCetiRoadmap/PivotalSpherical/Suggested.lean`, lines 41–44, a short clause could identify §12.5 and the monoidal and braided refinements of §12.6 as constructions specified in the README. Their carriers are available; only §12.4 lacks the model's monoidal structure. This is a coverage clarification, not a request to turn all transport properties into acceptance theorems.

## Previous findings

- The previous review had no blocking findings. Its retained repair of the earlier product-pivotal finding remains: §12.5 says “define the product pivotal structure” and gives its component `a_X ⊠ b_Y`, with componentwise duals and extension to biproducts.
- The retained repair of the earlier equivalence finding remains: §12.4 distinguishes “monoidal equivalence … acting on morphisms by complex conjugation” from “not `ℂ`-linearly monoidally equivalent.” C03 concerns only its final shorthand sentence.
- Previous C01 — repaired: the formerly stale fingerprint entry now begins `digest = "c59f67d0…"`; this resolves D01.
- Previous C02 — not repaired: the unchanged supplier paragraph still names `TauCeti.leftDim_ne_zero_of_simple`; C01 records it without blocking this change.
- Previous C03 — not repaired: the unchanged module docstring still lists “the Deligne product” under missing constructions; C02 records it without blocking this change.
- Previous N01 — not repaired: the module docstring still names only “the comparison of 12.4”; N01 remains a nonblocking coverage suggestion.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 12.1 scalar action and `homEquiv_smul` | arbitrary `a,f`; identity automorphism | `γ⁻¹(γ(a))f = af`; identity gives `af = af` | consistent | none |
| 12.1 composition is bilinear | composable matrices `f,g` | `(γ⁻¹(a)f)g = γ⁻¹(a)(fg) = f(γ⁻¹(a)g)` | consistent | none |
| 12.1 zero-ring boundary | zero coefficient ring | every Hom is zero; both scalar actions and both composites are `0` | consistent; fusion hypotheses exclude this ring | none |
| 12.1 identity and iterated conjugation | `ℚ(x,y)`; `γ(x,y)=(y,x)`, `δ(x,y)=(x+1,y)` | successive scalar substitutions send `x↦y−1,y↦x`; `(δγ)⁻¹` gives the same pair | order correct | none |
| 12.1 functors and natural transformations | matrix functors and `F,G` | `F(γ⁻¹(a)f)=γ⁻¹(a)F(f)`; `(GF)^γ(f)=G(F(f))=G^γF^γ(f)` | linearity and composition preserved | none |
| 12.1 monoidal structure | pure morphisms `f⊗g` | `(a⋆f)⊗g = γ⁻¹(a)(f⊗g) = a⋆(f⊗g)`; associator maps identical | consistent | none |
| 12.1 duals, braiding and reversal | semion, reverse braiding | evaluations unchanged; inverse of `i` is `−i`; conjugating either side gives inverse of `−i`, namely `i` | consistent | none |
| 12.1 vector-space Check | rank-one space; relation in `k⊗_γ V` | `1⊗γ⁻¹(a)v = a⊗v`; image of the twisted scalar map is multiplication by `a` | linear comparison | none |
| 12.1 direction Check | `γ(ζ₅)=ζ₅²` | correct coefficient `ζ₅²`; opposite convention `ζ₅³`, since `2·3≡1 mod 5` | separates inverse conventions | none |
| 12.1 involution control | `γ(√2)=−√2` | `γ(√2)=γ⁻¹(√2)=−√2` | correctly identified as non-separating | none |
| 12.2 Hom dimensions and `finrank_hom` | zero, one-dimensional, countably infinite Hom spaces | ranks `0,1,ℵ₀` on both sides; finranks `0,1,0` on both sides | infinite-rank junk value respected | none |
| 12.2 simple objects and splitting | split simples; nonsplit simple with endomorphisms `ℂ` over `ℝ` | endomorphism dimensions remain `1` or `2`; scalar-map bijectivity unchanged | preserves split and nonsplit cases | none |
| 12.2 decompositions and fusion coefficients | `Rep(S₃)`, two-dimensional simple `V` | `V²=1+ε+V` before and after; multiplicities `(1,1,1)` | noncommutative-group control | none |
| 12.2 based ring and duals | `Vec(S₃)`; `g=(123)` | `[g][g⁻¹]=[1]` on both sides; dual label `(132)` unchanged | preserves based-ring structure | none |
| 12.2 Frobenius–Perron dimensions | Fibonacci fusion matrix `[[0,1],[1,1]]` | Perron root `φ` on both sides; total FP dimension `1+φ²` on both sides | independent of scalar conjugation | none |
| 12.3 pivotal and spherical transport | `Vecℤ`, pivotal character `2ⁿ` | at degree one, left/right dimensions `1/2,2` on both sides; unequal on both sides | no false spherical structure introduced | none |
| 12.3 trace scalars and `leftDim_eq` | trace `r`; Fibonacci simple | same morphism `r·id=γ(r)⋆id`; `φ↦(1−√5)/2=−φ⁻¹` | scalar direction correct | none |
| 12.3 squared norms and global dimension | simple comparison rescaled by `c≠0` | factors multiply by `c,c⁻¹`; product multiplier `1`; conjugate product `γ(tu)=γ(t)γ(u)` | choice independence preserved | none |
| 12.3 Radford normalization | simple comparison `a=c·id` in vector spaces | `Tr(a)=c`, `Tr((a⁻¹)*)=c⁻¹`; normalization gives `radford=id` before and after | canonical, not arbitrary fourth-dual map | none |
| 12.3 higher indicators | twisted `Vec(C₃)`, `n=3`; unit, `n=1` | `ζ₃↦ζ₃²=γ(ζ₃)`; unit indicator `1↦1` | agrees with semilinear trace | none |
| 12.3 pseudo-unitary equivalence | initially `dim C=FPdim C=D` | conjugate has dimensions `γ(D)` and `D`; equality iff `γ(D)=D` | both directions | none |
| 12.3 canonical positive structure | Ising, `γ(√2)=−√2` | total dimensions `4=4`; transported simple dimensions `(1,1,−√2)` versus positive `(1,1,√2)` | objectwise fixing condition necessary | none |
| 12.3 Fibonacci Check | `γ(√5)=−√5` | conjugate dimension `(5−√5)/2≈1.382`; FP dimension `(5+√5)/2≈3.618` | not pseudo-unitary | none |
| 12.4 F-symbol comparison | `F=[[a,a],[1,−a]]`, `a=φ⁻¹` | `a²+a=1`; `γ(a)=−φ` also satisfies `a²+a=1`; both matrices square to `I₂` | entrywise transport respects pentagon data | none |
| 12.4 R-symbol comparison | semion, `R=i` | `R²=−1`; conjugated `R=−i` also squares to `−1` | scalar braiding transported | none |
| 12.4 extracted bases | relation `u=pv` | same vectors satisfy `u=γ(p)⋆v`; transformed coefficient is `γ(p)` | convention matches supplier | none |
| 12.4 pointed Check | generator `[ω]∈H³(C₃,ℂˣ)` | conjugation sends `1↦2` mod `3`; automorphisms act by `1²=2²=1` mod `3` | no linear monoidal equivalence | none |
| 12.4 final sentence | underlying categories of `Vec^ω_(C₃)` and `Vec^(ω⁻¹)_(C₃)` | both linear categories are `Vec³`; associator classes are `1` and `2` | monoidal qualifier clarifies conclusion | C03 |
| 12.5 tensor comparison | balanced pure tensors | `(γ⁻¹(a)m)⊗n=m⊗γ⁻¹(a)n` on both sides; `m⊗n` maps to itself | well-defined linear bijection | none |
| 12.5 inverse and naturality | pure tensors; maps `f,g` | inverse returns `m⊗n`; both naturality paths yield `f(m)⊗g(n)` | consistent | none |
| 12.5 external product and universal property | two one-dimensional objects; two maps | object rank `1·1=1`; morphism `r⊗s↦r⊗s`; both extensions agree on generators | consistent | none |
| 12.5 monoidal comparison | four rank-one objects | both object maps give `(X⊗X′,Y⊗Y′)`; morphisms give `(f⊗f′)⊗(g⊗g′)` | tensorators compatible | none |
| 12.5 product pivotal structure | two graded pivotal characters `2ⁿ`, `3ᵐ` | component at bidegree `(1,1)` is `6`; left/right dimensions `1/6,6` | componentwise formula correct | none |
| 12.5 biproducts and conjugation | two scalar components `r,s` | pivotal matrix `diag(r,s)`; scalar reading after conjugation `diag(γ(r),γ(s))` by either route | compatible | none |
| 12.6 centre equivalence and linearity | half-braided objects, arbitrary morphism `f` | both sides have the same half-braiding; scalar action on `f` is `γ⁻¹(a)f` | equivalence and linearity elaborate | none |
| 12.6 monoidal and braided refinements | identity comparison on centres | both tensorators are identities; both images of the braiding are `β` | native identity instances suffice | N01 |
| 12.6 pivotal and twist compatibility | Fibonacci centre | pivotal component unchanged as a map; scalar twists `ζ₅²,ζ₅³↦ζ₅⁴,ζ₅` | ribbon comparison respects scalar transport | none |
| 12.6 induction comparison | `Vec(C₂)`, unit | underlying induction is `1⊕1` on either side, dimension `2`; same two half-braiding summands | adjoints correspond | none |
| 12.6 rational-twist control | centre of `Vec(C₂)` | twists `(1,1,1,−1)` on both sides | correctly marked non-separating | none |
| Layer 12 first example | `H³(C₂,ℂˣ)` | representative values `±1` fixed by `γ`; both cohomology classes fixed | linear monoidal equivalence | none |
| Layer 12 second example | Yang–Lee Deligne Fibonacci | dimensions multiply to `(25−5)/4=5`; FP dimension `5(3+√5)/2≈13.090`; `γ(5)=5` | no conjugation identifies dimensions | none |
| Summary headline: pivot-free nonvanishing | `Vec(C₂)` in characteristic zero | squared norms `1,1`; total `2≠0` | existing statement retained | none |
| Summary headline: positive spherical structure | Ising with positive structure | simple dimensions `1,1,√2`; sum of squares `4=FPdim`; both traces agree | existing statement retained | none |
| Summary headline: fusion centre and dimension square | `Vec(C₂)` | four centre simples of dimension `1`; `4=2²` | existing statement retained | none |
| Summary headline: spherical-to-ribbon | semion | nontrivial simple is self-dual; twist `i`, dual of scalar twist `i` | duality, not complex conjugation | none |
| Source input 6.2 | `Rep(S₃)` | `1²+1²+2²=6`; any scalar rescaling cancels in each squared norm | supports 12.3 | none |
| Source input 6.4 | split categories with `2` and `3` simple classes | `2·3=6` simple pairs; Hom between unequal pairs `0`, equal pairs `k` | supports 12.5 | C02 concerns availability only |
| Source input 6.7 | simple normalization `a=c·id` | `c·id=c⁻¹c²·id` | supports 12.3 Radford invariance | none |
| Source input 11.1 | `Rep(S₃)`, induction of unit | summand dimensions `1,1,4`; total `6`; all fixed under scalar automorphisms | supports 12.6 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.4 | PresentationsOfMonoidalCategories §0.1 | main, line 146 | yes | F- and R-symbols over a commutative ring |
| 12.4 | PresentationsOfMonoidalCategories §0.2 | main, line 176 | yes | entrywise base change |
| 12.4 | PresentationsOfMonoidalCategories §1.1 | main, line 227 | yes | model category |
| 12.4 | PresentationsOfMonoidalCategories §1.2 | main, line 242 | yes | monoidal model |
| 12.4 | PresentationsOfMonoidalCategories §1.3 | main, line 253 | yes | base-change functor |
| 12.4 | PresentationsOfMonoidalCategories §2.2 | main, line 373 | yes | extraction in split bases |
| 12.4 | PresentationsOfMonoidalCategories §2.3 | main, line 383 | yes | reconstruction equivalence |
| 12.4 | PresentationsOfMonoidalCategories §2.4 | main, line 389 | yes | abelian field comparison |
| 12.4 | PresentationsOfMonoidalCategories §4.1 | main, line 590 | yes | braiding from R-symbols |
| 12.4 | PresentationsOfMonoidalCategories §4.2 | main, line 595 | yes | braided extraction and reconstruction |
| 12.4 Check | PresentationsOfMonoidalCategories §3.2 | main, line 546 | yes | classification up to linear monoidal equivalence |
| 12.4 Check | PresentationsOfMonoidalCategories §3.4 | main, line 565 | yes | pointed category and cocycle comparison |

- Sources: 17 numbered locators read in `eno`, `egno` and `hpt`: ENO Proposition 2.1, Definition 2.2, Theorems 2.3 and 2.15, Proposition 5.4, Remarks 2.5, 3.6 and 8.26, Proposition 8.23; EGNO Definition 1.11.1, Proposition 1.11.2, Definition 4.2.5, Remarks 2.6.2 and 4.10.4, Definition 7.21.3 and Theorem 7.21.7; HPT Proposition A.4. The seeded targets in the added text are 12.1 and 12.6; the other seeded sections are unchanged against the merge base.
- Libraries: opened Mathlib `CategoryTheory.Linear` (`CategoryTheory/Linear/Basic.lean:50`), `MonoidalLinear` (`CategoryTheory/Monoidal/Linear.lean:36`), `rank_eq_of_equiv_equiv` (`LinearAlgebra/Dimension/Basic.lean:246`); Tau Ceti `IsFiniteSemisimpleCategory` (`CategoryTheory/Semisimple/Basic.lean:75`), `fusionCoeff` (`Semisimple/GrothendieckRing.lean:251`), `frobeniusPerronDim` and `frobeniusPerronGlobalDim` (`Semisimple/FrobeniusPerron.lean:198`, `:370`), `Center.instLinear` (`Monoidal/Center/Preadditive.lean:177`), `Center.pivotalCategory` (`Monoidal/Center/Pivotal.lean:117`), the Deligne-product declarations, and `FSymbols.Model` (`Monoidal/FSymbols/Model.lean:87`); the latter supplies no monoidal structure.
- Citations and ownership: 12 changed external section citations resolved on main; no new supplier, lost section, duplicated conjugate-category owner, or declaration-name collision found. The four shared-folder revisions are accounted for by the stated second-to-merge rebase rule; no cited id is dropped.
- Record and fingerprints: all existing layers, sections and declarations retained; eight named declarations added. The 44 changed fingerprints of this folder arise from the Summary's added guide sentence, with unchanged requirements, and are correctly classified editorial; all 53 transitions across the pull request are classified.
- Automatic checks: all passed, including the targeted build, dependency, section and supplier-gap checks. Independently rerun: `depcheck: 163 roadmaps, 1083 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: direct elaboration passes with 24 `sorry` warnings only. Re-elaborated `#check @name` for all 38 actual named declarations; all eight added signatures retain their required structures. The two additional scanner candidates were prose, not declarations. The native Deligne-comparison statement and proved centre monoidal/braided probes also elaborate; no missing carrier was presumed from the old docstring.
- Headline audit: the four explicitly identified Summary theorems retain their acceptance signatures; the existing indicator-from-centre theorem also remains. Layer 12 supplies transport constructions and proved definition checks, not replacement headlines. Its added declarations contain no admitted proof; the one-step Hom-rank and centre-linearity statements are explicitly marked checks. The F-symbol comparison is correctly listed as unavailable at the pin.
- Filed text: none found.

Downstream use: conjugate modular data in ModularCategoryCongruenceAndGalois §6.1, six clauses: conjugate category → 12.1; braiding → 12.1; fusion hypotheses → 12.2; spherical structure → 12.3; trace scalars → 12.3; twist scalars → 12.1 and 12.3.

Downstream use: centre relations in ModularCategoryCongruenceAndGalois §6.2, five clauses: conjugation of equivalences → 12.1; reversal → 12.1; product comparison → 12.5; braided refinement of that product comparison → the consumer's §6.2; braided centre comparison → 12.6.

Downstream use: dimension signature in ModularCategoryCongruenceAndGalois §6.3, five clauses: pivot-free dimension → 6.2; positivity → 6.9; scalar conjugation → 12.3; product comparison → 12.5; multiplicativity of dimension → the consumer's explicit product-formula target. This does not turn the consumer into a supplier of PivotalSpherical.

Overlap check: read PresentationsOfMonoidalCategories on main and #7930, OcneanuRigidity on main and #6785/#6725/#6810, and BraidedFusionAndModularData on main and #7707. Presentations owns symbol base change and classification, cited in 12.4; Ocneanu owns relative centres and deformation theory; BraidedFusion owns centralizers and modular identities. PivotalSpherical owns categorical scalar conjugation and its product/centre comparisons. Searches of main, open heads and available board packages found no second owner of these additions.

Source independence: changed passages only; eight passages compared with two sources, `eno` and `egno`, without copied expression or reused tables. EGNO has the largest share: 21 of 52 inline source citations before the bibliography. Its contents were compared because a layer is added: no chapter or run of sections matches Layer 12; the order is forced by scalar transport before invariants and comparisons.

Research link: ENO (Etingof–Nikshych–Ostrik, 2005), Remarks 2.5, 3.6 and 8.26, uses scalar twists of fusion categories, their dimensions and Yang–Lee conjugates. Layer 12 supplies these constructions to the modular-data and dimension-signature statements of ModularCategoryCongruenceAndGalois Layer 6. This connection follows from the source and the two READMEs.

Scope: mainstream mathematics — fusion-category scalar conjugation appears in Etingof–Nikshych–Ostrik, Annals of Mathematics 162 (2005), verified on the [publisher's page](https://annals.math.princeton.edu/2005/162-2/p01); its categorical foundations are in Etingof–Gelaki–Nikshych–Ostrik, AMS (2015), verified from the imprint. No source author matches kim-em; native linear categories provide the starting point.

## Filed text

Filed text: none found.

## Not verifiable

- LeanSearch suggestions were unavailable (HTTP 500); ownership and API checks instead used the pinned source files and roadmap texts directly.
- Freyd–Yetter remains an uncertified source for unchanged background; no new assertion depends on opening it.

## Source issues

- **Error** in egno at Remark 2.6.2, p. 34: the source says additive monoidal functors suffice for the stated classification of twisted graded vector-space categories; it should require `k`-linear functors, since complex conjugation exchanges the two nonzero classes for `C₃`; affects nothing.

## For the human reviewers

- none
