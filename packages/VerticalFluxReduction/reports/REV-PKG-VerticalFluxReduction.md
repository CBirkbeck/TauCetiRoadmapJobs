<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46581#issuecomment-8095342158 -->
Review (codex) of 20939f9

Verdict: needs_changes

**Source independence:** 20 passages compared with 4 sources; no copied prose or reused source artifact found. Largest share OAI26lib, 17 of 23 explicit keyed source mentions outside the bibliography; its module organization was compared and the construction order is dependency-forced. The manuscripts and Loc10 provide comparisons and terminology, not a copied chapter sequence.

**Research link:** The README and OpenAI (2026), OAI26TSF Definition 12.7 and its flux-zero quotient discussion, connect strictification to the arithmetic reduction used in the stated Sha and elliptic-L-function programme. OAI26lib ER/HX/Plate.lean and ER/PlateBuild/Done.lean carry the actual plate theorem; the manuscript's Serre quotient is a comparison.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers OAI26lib's formal plate, motor and strictification theory, meeting the publication, personal-mathematics and importance tests despite its unrefereed status. The subject is algebra and ordered lattices; the four lattice targets use native Mathlib carriers. The two OpenAI 2026 texts identify themselves as preprints, and their arithmetic application is explicitly named.

1. **F01** (P1) The construction uses sections of GlobalAndLocalRegistersPartII that have not been made into a roadmap.

   An implementer cannot obtain the model that supplies the length category in the headline theorem. In `packages/VerticalFluxReduction/README.md`, §5.13(c), line 488, K is defined as M(H(p)) from GlobalAndLocalRegistersPartII §5.14; lines 491–495 additionally use its ticket representatives, legal lifting, and action on zones. Sections 4.8–4.12 also require its alphabet, budget, stable operations and eleven motor laws. The corresponding supplier contract at the end of this README does not supply their definitions or proofs.

   I checked main, the open heads and the board inventory. GlobalAndLocalRegistersPartII has filed material (board issue 41567), but no README of a roadmap or design, and no position in `merge-order/ORDER.txt`. The roadmap lookup returns “no roadmap GlobalAndLocalRegistersPartII on main or in an open roadmap pull request”. The base roadmap explicitly leaves the model to Part II: PR 9167, `TauCetiRoadmap/GlobalAndLocalRegisters/README.md`, Scope and ownership, line 598. The formal source does construct the model; this finding concerns its missing owner in the roadmap dependency chain, not the truth or filed status of strictification. Supply the missing units as numbered sections here, with their intended owner identified, or make those actual supplier sections available earlier in the merge order; then cite them. In particular, the repair must supply the model and the legal-family lifting rules, not merely the type of a motor. Keep the unconditional theorem and its proved-in-the-collection status.

2. **F02** (P2) The dependency citations omit the section signs that make their supplier edges readable.

   The project cannot schedule or validate the dependencies expressed by these lines. The Conventions of `packages/VerticalFluxReduction/README.md`, line 23, deliberately use bare name–number citations for the board suppliers, and this occurs throughout the Needs and Dependencies paragraphs. For example, §1.1, line 134, writes `HyperfiniteLengthCategories 2.5`; §4.8, line 356, writes `GlobalAndLocalRegistersPartII 2.4`; §5.13, line 495, writes `GlobalAndLocalRegistersPartII 5.14`. These are the inputs to transfer, the motor laws and the model, respectively, rather than incidental references. The original section check reports zero findings; restoring section signs on a copy makes it inspect 117 previously unrecognised references. The existing board designs resolve most of them by inspection, but the GlobalAndLocalRegistersPartII references really are unavailable (R01).

   Replace each bare supplier citation on these lines by the full roadmap name followed by § and its id, or §§ and its list, and remove the contrary convention in line 23. For example, use `HyperfiniteLengthCategories §2.5` and `GlobalAndLocalRegistersPartII §5.14`. Apply this to the layer Dependencies paragraphs too. Keep the actual prerequisite choices; the correction is to expose, not change, the supply graph. If the checker cannot load an available board design, report that limitation with the resolved section instead of hiding the edge.

3. **F03** (P2) The general grading inequality for weights already has an earlier owner.

   The same general theorem is planned twice, leaving the implementer two owners for one construction. Section 2.6(a) of `packages/VerticalFluxReduction/README.md`, line 255, states w(where(U,f,V)) + w(f(U) ⊔ V) ≤ w(U) + w(V), including its submodularity specialization, and line 262 gives its shear proof. PR 9131 already states exactly this for every weight of a length category in `TauCetiRoadmap/RestrictionSpacesOfStations/README.md`, §5.19(d), line 646, proves it by the same kernel/image argument at line 649, and claims ownership at lines 689–691. RestrictionSpacesOfStations precedes this package in the merge order (lines 624 and 627). Both use HyperfiniteLengthCategoriesPartIII §4.17, so this is not a different notion of weight.

   Carry this part of filed §6, board issue 42191, by citing RestrictionSpacesOfStations §5.19(d), including that citation in §2.6's Needs and supplier contract. Retain the zero-weight closure consequences and the other material of §2.6 here. The equality test on two distinct lines, 0 + 2 = 1 + 1, is valid for either statement and can stay as the Check; no change of mathematics or filed status is needed.

4. **F04** (P2) The matrix-order Check is false when X is the zero object.

   The Check claims to distinguish two actions without assuming that there is a nonzero element on which they differ. In `packages/VerticalFluxReduction/README.md`, §1.1, line 139, it concludes that act(A)∘act(B) is “not act(BA)”. For the displayed matrices AB = diag(1,0) and BA = diag(0,1), but when X = 0 all three maps X² → X² are the unique zero map. Thus the equality with act(AB) holds and the asserted inequality with act(BA) fails.

   Make this a Check on an object with a nonzero element x at the tested precision, for example the one-dimensional vector-space model. At (x,0), act(AB) returns (x,0), while act(BA) returns (0,0). This repairs the witness without narrowing the general matrix-action theorem. The neighbouring scalar Check already explicitly requires id + id ≠ 0 for its own negative control.

**Summary.** The package needs changes for an unavailable supplier, dependency citations that omit the section signs required to schedule their prerequisites, duplicate ownership of the weight inequality, and a false matrix Check on the zero object. All four Lean targets elaborate, and the sampled source statements support the mathematics of the construction. There is one small correction and no format notes.

## C01 — The comparison with ExtractionOfGaussianFlagsPartIV points to the old location of its general quotient theorem.

The comparison in `packages/VerticalFluxReduction/README.md`, §3.7, line 306, sends the reader to “its §12” for the ordered-group valuation quotient. In `packages/ExtractionOfGaussianFlagsPartIV/design/README.md`, that general statement is §0.21, beginning at line 79; §4.12 is its application to cut arrays. Cite §0.21 with N = 0 and say that it is stated there as belonging after ContinuousRankLatticesAndFiltrationsPartIII §3.3. This follows the same filed construction to its current location, and changes no theorem or dependency: the paragraph is explicitly a comparison.

## Verified sound

The review covered all 15 numbered units, their routes and Checks, the four formal targets, metadata, the sources manifest and the sole additions record. No earlier package review or maintainer note was supplied. There is no second copy on main, no change to an existing roadmap's tracked ids, no external supplier-file edit, no computational algorithm, no admitted data or `set_option` in this package. The mathematics is general in the scales, signature and object; the moderate/small hypotheses belong to the objects' definitions rather than a selected arithmetic route. `core = true` agrees with the algebraic subject.

The recorded addition is written as §0.15 here and names its intended home after DimensionModulesAndDefinableSubspaces §4.6. That supplier is an open roadmap, so this placement follows the supplier-addition rule. Its existing §4.6(b) concerns the original normalized valuation, whereas §0.15 concerns a second function with split and monotonicity only, arbitrary ordered-group values, and only a least subspace. RealisationOfMatrixRankFunctionals §5.1 concerns real-valued submodule systems. Neither states this full additional theorem. The proof by projections and the shear uses no strictness of the new length and no greatest subspace until the codimension clause.

### Source verification

All four manifest works were readable. I read the 34 cited formal source files at openai/math commit 25d68c071b4859f800ddbe07a3d51f37830104d2, the printed manuscript locators, and Loc10 Definition 3. ER below means the source's `lean/OAI/NumberTheory/EllipticRank`; filenames and declaration names are locators, not proposed declarations in this package. The two “written here” units were checked by their displayed derivations, not attributed to a theorem the collection does not have. No locator is labelled unverified in the package.

| sampled unit | source opened at its locator | result and hypothesis check |
|---|---|---|
| 0.14 | Loc10 Definition 3, printed p. 3; OAI26lib ER/PlateBuild/Distance.lean, zone_le and zone_inf | Loc10 supplies the real-valued terminology only. The general ordered-group theorem is correctly labelled written here. Meet preservation and strict increase yield the order test; both modular laws are needed for the join conclusion. |
| 0.15 | OAI26lib ER/PlateBuild/Head.lean, inc_pre and price_merge; DimensionModulesAndDefinableSubspaces §§2.4, 3.1, 3.2, 3.4 | The source is explicitly a tight-cut counterpart, not a strict-calculus theorem. The new projection/shear derivation gives zero, direct sums, modularity, (P6), contraction and codimension with the stated hypotheses. |
| 1.1 | OAI26lib ER/HX/Integer.lean, sum and pos_sub_neg; Scalar.lean, integer_constant, scalar and scalar_mul; MatrixZ.lean, MatZ and comp; ActZ.lean, actZ and actZ_comp | Legality and smallness binders are present; multiplication acts in the stated order. Junk sums are zero. R04 concerns the extra negative Check, not these identities. |
| 1.2 | OAI26lib ER/HX/LittleIndex.lean, Wire and pi; LittleOps.lean, Arr and subtotal; LittleSig.lean, sig; Little.lean, on, run and onPi | Source rows index the target; products of wires are disjoint unions. The fallback product is one point; illegal evaluations are zero. The dependent-product isomorphism has the stated components. |
| 2.3 | OAI26lib ER/HX/Spell.lean and SpellMatrix.lean, ending with actZ | Spellings assert descent from the numerator and denominator, not existence of a spelling for an arbitrary map. The catalogue of constructed maps and legality conditions matches. |
| 2.4 | OAI26lib ER/HX/Travel.lean; Splice.lean, splice_dim; Tail.lean, before, sum_before, tail, fragment, tail_plus and fragment_pi | Signs in relative rank and telescoping agree. Image/preimage isometries require injectivity/surjectivity. The source's fixed transferred order is retained as a special instance of the additional internally ordered formulation. |
| 2.5 | OAI26lib ER/HX/SectorOps.lean, mass, totalLeak and through_bound; Envelope.lean, openAt and le_envelope; Viewlift.lean, up_image and up_preimage; Pavilion.lean, align and pavilion | Mass uses the sum, not the difference, of endpoint dimensions. The envelope is an insertion. The separate injectivity and surjectivity hypotheses in the presentation formulas match. |
| 2.6 | OAI26lib ER/HX/Fares.lean; Shine.lean; IncGraph.lean, billboard_graph and zone_graph_restrict | The weight inequalities and zero closure are supported; R03 is ownership. The quotient of representatives needs nonzero residue denominator, which is stated. The graph comparison requires its commuting square. |
| 3.7 | OAI26lib ER/HX/Plate.lean, Plate, Strict and Theorem; OAI26TSF Definition 7.15 and Lemma 7.16, p. 137, Definition 12.7, p. 334, and flux-zero quotient paragraph, p. 335; OAI26BSD Definition 3.66, p. 91 | Plate fields, enumeration quantifiers, tight-only legality and onto legal probe families agree. The manuscript uses abelian/Serre quotients; the README correctly labels that a comparison, not the formal theorem's construction. |
| 4.8 | OAI26lib ER/PlateBuild/Cast.lean, font, Valid, legal_readValid and encode; Ink.lean, budget and pipes | Standard serials, tight bodies, moderate coefficient pool and faithful layout have their stated restrictions. Uniform serial bounds are taken only on a nonempty probe; the empty probe poses no obligation. |
| 4.9 | OAI26lib ER/PlateBuild/Line.lean, form and test; Stage.lean, sol; Funnel.lean, row_inj, funnel and spine | Good expressions, safe claims and admissible guards are used. Tests ignore offsets. Insertion uses the support containment that the README explicitly requires. |
| 4.10 | OAI26lib ER/PlateBuild/Head.lean, inc_pre, height, reach, price, scope, height_le, reach_le, price_merge, price_width and scope_via | Standing admissibility, goodness and moderateness are stated. All differences are in R_D, not truncated natural subtraction. The added eye claim charges the length of the image of the solution cut. |
| 4.11 | OAI26lib ER/PlateBuild/Separate.lean, price_tri and scope_separate; Pull.lean, RowsMap and Spread; Pad.lean, pad, spread_peel and price_post | Separation needs complementary regions. Renaming and the spread condition keep the universal order of line/rack/matrix choices. The offset is moderate and may have either sign. |
| 4.12 | OAI26lib ER/PlateBuild/Currency.lean, charge, free and motor | The nonadmissible value is zero; monotonicity is asserted below an admissible guard. The construction has all eleven source fields. The roadmap provider for the fields is missing, as R01 records. |
| 5.13 | OAI26lib ER/PlateBuild/Distance.lean, Pass, flag, dim_zone, toll, zone_le and zone_inf; Generic.lean, address, generic and scan_generic; Done.lean, assign, flag_assign, exhibit_family, exportZone, strict and build | Done's strict and build are bodies, not assumptions of strictification. Tight-cut exhibition is legal in probe families. The source's enumeration choice and exportZone are retained as instances of the wider choice-independent formulation. |

In particular, Plate.Theorem has just the scales, their inequality, category, object and plate data; Done.build supplies it through strict. The enumeration quantifiers are ∃ standard N, ∀ standard n ≥ N, ∃ internal κ for each given legal probe family, not one κ working for every family. Reading these source terms confirms the filed status at the textual level; it is not a rebuild of that separate formal project.

### Adversarial computations

The following table records the finite and degenerate witnesses, including every sampled unit and every headline. K denotes a field; for exhaustive computations K = 𝔽₂ and its plane has precisely five subspaces. Equalities below give both sides, and inequalities give their two computed values. These computations accompany the general source/route checks; they are not substitutes for them.

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| 0.14(b), order reflection through lengths | N5 with 0<a<c<1 and incomparable b; values 0,1,1,1,2; a,c map to one coordinate line | φ(c)≤φ(a) is true; ℓ(c∧a)=1=ℓ(c). φ(a)≤φ(b) is false; ℓ(a∧b)=0≠1. | Both directions pass. | none |
| 0.14(c), joins | Same N5 map to Boolean square | φ(a∨b)=top=φ(a)∨φ(b); φ(a∨c)=line=φ(a)∨φ(c). All 25 pairs tested. | Pass. | none |
| 0.14(d–e), kernel and quotient | Same N5; one-point lattice; empty source lattice | a,c: 2·1−1−1=0 and equal images. a,b: 2·2−1−1=2 and unequal images. Quotient has 4 classes; singleton has distance 0 and one class; empty source has zero classes. | Pass, including empty and collapsed cases. | none |
| 0.14, negative controls | Boolean atoms both sent to one line; five-point target 0<x,y<u<1 | Meet failure: 0 versus line; join failure: plane versus line. Nonstrict w gives w(u)=w(1)=2 but u≠1. Nonmodular w gives 3+0≠2+2. | The hypotheses exclude the proposed wrong maps. | none |
| 0.15, split and (P6) | K²→K projection, A=K², B=0; zero module | Split 1+1=2; (P6) 1+1=2+0; zero module 0+0=0. | Pass. | none |
| 0.15, wrong lengths and codimension | ℓ=dim+5·arity; ℓ=dim²; Γ=ℤ×ℤ lex, ℓ=c·dim | Identity split for K: 5+6=11≠6. Projection with dim²: 1+1=2≠4. Distinct lines with c=(1,0) or (0,1): codim intersection=2c=c+c. | Split excludes the wrong lengths; nonarchimedean example works. | none |
| 1.1, integer action | n=−1,0,1,2 on K; empty column set | Multipliers −1,0,1,2; positive-part differences 0−1,0−0,1−0,2−0. Empty matrix action=0. In characteristic 2, −id=id as allowed. | Pass. | none |
| 1.1, matrix-order Check | A=E12, B=E21, X=K and X=0 | AB=diag(1,0), BA=diag(0,1). On K² at (1,0): (1,0) versus (0,0). On 0²: 0=0. | Stated negative Check fails on X=0. | R04 |
| 1.2, signature and realization | Two singleton summands; swap; illegal product input | Projections (1,0),(0,1); inl·fst+inr·snd=I₂. Swap sends (2,3)→(3,2) in characteristic 0. Invalid Π has one index, hence power X, and eval=0. | Correct direction and junk values. | none |
| 2.3, spelling | Quotient numerator=K, denominator=K versus target numerator=K, denominator=0 | Identity sends source denominator K to K, which is not ≤0, so cannot descend to the claimed map. Zero sends it to 0≤0. | Descent condition rejects the wrong spelling. | none |
| 2.4, distance/sorting | Distinct lines E,F; 625 quadruples of plane subspaces | rd(E,F)=2·2−1−1=2; rd(E,0)=1. For (U,V,W,Z)=(E,F,0,F), sorting gives 0+1=1≤1+0=1. | All 625 inequalities pass. | none |
| 2.4, contraction/splice | All 16 endomorphisms of 𝔽₂², all 25 subspace pairs | Projection kills F: rd(fF,0)=0≤1. For U=K²,V=0, projection: dim ker+dim image=1+1=2+0. Identity, distinct lines: 0+2=1+1. | 400 splice identities and 800 contractions pass. | none |
| 2.4, tails and powers | Diagonal T in K², order first coordinate before second; empty index | Tails have dimensions 1,0,0; fragment dimensions 1,0. Telescoping (1−0)+(0−0)=1−0=1. Empty sum=0=f(∅)−f(∅). | Correct telescoping sign; empty product is zero object. | none |
| 2.5, mass/leakage | a=(0,E), b=(E,K²); all 12 plane sectors | mass(a)=1, mass(b)=3; tl(a,b)=0, tl(b,a)=2; 0=2+1−3. Through(a,b) has dimension D(E,E)=0≤2. | Triangle/through bounds pass on all 1,728 sector triples. | none |
| 2.5, envelope | U=diagonal K⊂K² | open(U)=(K,K); env(open U)=K², dimensions 2>1. For sector (0,K), open(env(0,K))=(0,K). | Insertion, not isomorphism. | none |
| 2.5, presentation | q=id K², i(x,y)=x+y; coordinate axes E,F | up(E∧F)=0, up(E)∧up(F)=K. For an injective inclusion and surjective quotient, up(0)=lower endpoint and up(top)=upper endpoint. | Injectivity for meet preservation is essential. | none |
| 2.6(a), weight grading | w=dim, f=id, E,F distinct lines; w=dim² | Valid weight: 0+2=1+1. Squared dimension would give 0+4>1+1 and already fails split. Zero-weight dimension cuts consist only of 0; products/images remain 0. | Mathematics passes; earlier owner found. | R03 |
| 2.6(b–c), representatives and graphs | Nonzero tiny ε; restricted identity graph with U=0 or U=K | ε/ε=1, but residue 0/0=0. U=0 gives graph dimension 0; full identity graph has dimension 1. | Nonzero residue denominator and graph inclusion are correct. | none |
| 3.7, strictification headline and kernel | Full dimension plate; zero-length plate; empty wire | Distinct lines give ℓ(E∧F)=0≠1 and distinct zones; zero-length plate gives 0=0 for every pair and one zone per wire; empty wire ℓ(top)=0. | The quotient criterion has the intended object. Existence route has R01. | R01 |
| 4.8, reading/layout | Eye serial 0; invalid nonstandard serial; two coordinates | Eye body=0; nonstandard serial fails validity regardless of fallback body. Projections of (2,3) are 2 and 3; both projections zero force vector (0,0). | Correct validity restriction and faithful layout. | R01 for supplier |
| 4.9, tests/solution cuts | One key, coefficient 0 or 1, eye sensor on K; empty guard | scan(0)=0, preimage of 0=K; scan(1)=id, preimage of 0=0; empty meet=K. | Membership test differs from the plausible constant-zero test. | R01 for supplier |
| 4.9, insertion | t omits the only supported key; coefficient 1 on K | Insertion column=0, composed scan=0, actual scan=id and sends 1→1. With key present, column=1 and both scans=id. | Support hypothesis is necessary. | none |
| 4.10, price/scope | One independent eye equation on K; two coordinate eye equations on K²; duplicate equation | Prices 1−0=1; combined independent price 2−0=2=1+1; duplicated price 1<2. Adding eye for generic expression increases price by dim(range id)=1. | Correct sign, subadditivity and width identity. | R01 for supplier |
| 4.10, contraction | U=0 or top, V=0, W=K | U=0: 0≤1; U=top: 1≤1. Zero arrow preimages are both full, giving 0≤1. | Pass, including noninjective arrow. | none |
| 4.11, pad/separation/shift | Two keys, first in region; independent versus duplicate constraints | pad=diag(1,0); row (2,3) becomes (2,0). Separated prices 2=1+1; repeated constraint gives 1≠2. Offsets 0,1,−1 give identical test and price 1. | Disjointness and offset conventions correct. | R01 for supplier |
| 4.12, motor headline | Empty guard; redundant eye constraint; nonadmissible guard | charge(empty)=0; redundant constraint price increment ℓ(0)=0; junk charge=0. If nonadmissible supersets were allowed in monotonicity, 1≤0 would fail. | Admissibility restriction is essential; model contract remains unavailable. | R01 |
| 5.13, generic/exhibition | Two distinct stores, target K²; repeated-store wrong variant | Generic form on self=I₂; scan at (1,0)=(1,0). Repeated stores cannot give both distinct unit columns. Eye assignment yields cut 0, dimension 0; top assignment yields K², dimension 2. | Injection condition and exhibition match. | R01 for supplier |
| 5.13, toll/order and final construction | E=top,F=0; reverse pair; distinct lines; zero-length plate | Tolls 2−0=2, 2−2=0, 2−1=1, and 0 respectively. Order fails, holds, fails, holds respectively. Changing distinct store choices keeps the same exhibited cut and zone. | Correct leakage orientation and choice independence; final model needs R01. | R01 |

The general arguments were also read without field assumptions: §0.14 uses order and cancellative addition, not division; §0.15 uses split and finite products of the represented calculus; §§4.10–4.12 use only the plate axioms and the stated legal operations. No denominator besides §2.6(b)'s residue quotient is introduced by these arguments. The nonabelian-group, DVR and ramification tests are inapplicable: none of these targets quantifies over those structures.

### Lean and pinned-library audit

Elaboration from the content checkout using `lake env lean` on `packages/VerticalFluxReduction/Suggested.lean` exited 0. Its only warnings are the four intended `sorry` warnings, at theorem lines 52, 61, 74 and 85. The file has two individual Mathlib imports, no TauCeti import requiring a build, no definitions with missing data, and four theorems in the required namespace. A copy with `#check @name` for every declaration confirmed all displayed binders; no standing hypothesis disappeared.

For every sorry, a copy tried `rfl`, `infer_instance` and `simp` individually through `first`. None closed: the first three left the stated criteria/join equality, and the fourth left the existential lattice homomorphism with its kernel criterion. The nearest single-library candidates were opened: `LatticeCon.ker` requires an existing lattice homomorphism; `OrderHomClass.toLatticeHomClass` requires a linearly ordered source; modular-lattice associativity compares lattice terms and supplies no valuation-preserving map. None is an `exact` proof of these signatures. No padding correction is warranted.

The four prose headlines are: strictification of every plate (§3.7(c), §5.13(c)); identification of tight cuts by zero rank distance (§3.7(d), general form §0.14); prices forming a motor and its model (§4.12, §5.13); integer/matrix actions (§1.1). The general lattice form has four signatures here. Each headline needing internal types, legality, scales, length categories, plates or motors is named in the module docstring with those missing carriers. The strict-calculus length-function theorem is also named there. None of the missing formal carriers was found in the pinned libraries; supplier `Suggested.lean` files are not importable replacements for them. All four own backticked theorem names are declared and used consistently.

Pinned declarations opened and compared (paths are relative to the library repositories):

| declaration or object | file and line | comparison |
|---|---|---|
| InfHom; LatticeHom | `Mathlib/Order/Hom/Lattice.lean`, 53, 65 | Real functions preserving binary meet, respectively meet and join; no bound, topology or nonemptiness field. |
| LatticeCon; LatticeCon.ker | `Mathlib/Order/Lattice/Congruence.lean`, 40, 115 | A compatible setoid; ker uses Setoid.ker. The file ends at line 120 and supplies no quotient lattice. Searching uses at the pins found no such quotient instance. |
| OrderHomClass.toLatticeHomClass | `Mathlib/Order/Hom/Lattice.lean`, 495 | Linear source required; cannot prove §0.14 on arbitrary lattices such as N5. |
| max_zero_sub_max_neg_zero_eq_self | `Mathlib/Algebra/Order/Group/MinMax.lean`, 27–31 | Generated additive theorem, with the exact positive-minus-negative convention used in §1.1. |
| CategoryTheory.Preadditive.zsmul_comp; comp_zsmul | `Mathlib/CategoryTheory/Preadditive/Basic.lean`, 165–167 | Composition respects the standard-integer action; no hyperinteger action. |
| CategoryTheory.Mat_.lift; CategoryTheory.Mat.equivalenceSingleObj | `Mathlib/CategoryTheory/Preadditive/Mat.lean`, 407, 604 | Finite biproduct extension; the latter uses SingleObj of the opposite ring. The commutative scalar ring and transposed indexing in the comparison account for this. |
| WellOrderingRel | `Mathlib/SetTheory/Cardinal/Order.lean`, 521 | Pullback of cardinal strict order; provides the standard order used in the retained transferred-order case. |
| Finite.exists_max | `Mathlib/Data/Fintype/Lattice.lean`, 54 | Finite, nonempty domain and linearly ordered codomain; §4.8's proof splits off the empty probe. |
| Submodule.map_inf, map_sup, comap_inf | `Mathlib/Algebra/Module/Submodule/Map.lean`, 124, 225, 244 | Injectivity is needed for map_inf; the comparison in §2.5 keeps it. |
| Submodule.map_comap_eq_of_surjective; comap_map_eq_of_injective | Same file, 314, 374 | Surjectivity/injectivity are explicitly included, including the surrounding include binders. |
| Submodule.comap_map_eq | `Mathlib/LinearAlgebra/Span/Basic.lean`, 548 | comap(map p)=p∨ker, for the stated semilinear hypotheses; linear special case supports the comparison. |
| Submodule.comapMkQRelIso | `Mathlib/LinearAlgebra/Quotient/Basic.lean`, 285 | Submodules of M/p correspond to submodules containing p; not the legal internal category construction. |
| Submodule.finrank_sup_add_finrank_inf_eq | `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`, 53 | Requires finite-dimensional submodules; supports the finite Checks, not arbitrary ordered-group lengths. |
| LinearMap.finrank_range_add_finrank_ker | Same file, 173 | Finite source module, rank-nullity ring hypotheses; supports the vector-space Checks. |

No pinned Tau Ceti declaration was identified with these four new criteria or with the internal-category constructions. The current continuous-rank roadmap's §3.3(d) concerns real-valued metric separation and assumes preservation of operations when passing them to the quotient; §0.14 derives preservation of joins from meets. Its scope therefore differs. The finite-dimensional comparisons above are cited rather than restated as formal targets.

### Supply and overlap audit

Both required checks were run on the unchanged README. Their output was:

```text
depcheck: 153 roadmaps, 798 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)
sections: 0 finding(s) against 8c829145cad8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are not evidence that the unsigned edges were checked. The signed-copy probe reported 117 unresolved references, including the nonexistent GlobalAndLocalRegistersPartII §5.14. Manual resolution below distinguishes existing board designs from that actual gap. The available suppliers are earlier in the order; no cycle was found in the stated intra-roadmap needs. The explanatory forward references used only by Checks are marked as such. The proof of §3.7(c) is explicitly postponed to §5.13; subsequent layers use its definitions, not its existence conclusion.

The table gives one row per referenced supplier section in each Needs line. In the “found” column, HLC, HLC-II, HLC-III, HLC-VI and EGF mean the files `packages/HyperfiniteLengthCategories/design/README.md`, `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, `packages/HyperfiniteLengthCategoriesPartVI/design/README.md`, and `packages/ExtractionOfGaussianFlags/design/README.md`, respectively. DM and CRLF-III mean `TauCetiRoadmap/DimensionModulesAndDefinableSubspaces/README.md` at PR 7645 head 0d7b62c and `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/README.md` at PR 7443 head 941929c. Numbers following these abbreviations are file lines. The citation column preserves the Needs spelling, including the defect R02.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.15 | DimensionModulesAndDefinableSubspaces §1.1 | DM:56 | yes | Submodule calculi and their preorder |
| 0.15 | DimensionModulesAndDefinableSubspaces §2.1 | DM:156 | yes | Strict calculi and covers |
| 0.15 | DimensionModulesAndDefinableSubspaces §2.4 | DM:232 | yes | The representation theorem |
| 0.15 | DimensionModulesAndDefinableSubspaces §3.1 | DM:274 | yes | The lattice of subspaces |
| 0.15 | DimensionModulesAndDefinableSubspaces §3.2 | DM:293 | yes | Products of subspaces |
| 0.15 | DimensionModulesAndDefinableSubspaces §3.4 | DM:333 | yes | Least and greatest subspaces: images, kernels and preimages |
| 1.1 | HyperfiniteLengthCategories 2.5 | HLC:204 | yes | Transfer and the quotation |
| 1.1 | HyperfiniteLengthCategories 3.6 | HLC:248 | yes | Internal maps, predicates, finiteness, the index |
| 1.1 | HyperfiniteLengthCategories 3.7 | HLC:301 | yes | Hyper arithmetic and internal arrays |
| 1.1 | HyperfiniteLengthCategories 4.10 | HLC:423 | yes | Legality on internal types |
| 1.1 | HyperfiniteLengthCategories 4.11 | HLC:442 | yes | Closure rules of legality |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | HLC-II:697 | yes | The horizon and the scales |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | HLC-II:955 | yes | Legal residue families; small types |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | HLC-II:1150 | yes | Internal finitely supported measures |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.11 | HLC-II:1240 | yes | Residue integrals at a scale |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | HLC-II:1304 | yes | Residue sums and averages at a scale |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.13 | HLC-III:498 | yes | Injective and surjective maps; isomorphisms |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 1.1 | HyperfiniteLengthCategoriesPartIII 4.16 | HLC-III:615 | yes | Codiagonal, hyperfinite sums and joins |
| 1.1 | HyperfiniteLengthCategoriesPartIII 5.18 | HLC-III:689 | yes | Telescoping maps over internal subsets; sums of copies |
| 1.1 | ExtractionOfGaussianFlags 1.1 | EGF:58 | yes | Powers, disjoint unions and repetitions of index types; matrices of maps |
| 1.2 | HyperfiniteLengthCategories 2.5 | HLC:204 | yes | Transfer and the quotation |
| 1.2 | HyperfiniteLengthCategories 3.6 | HLC:248 | yes | Internal maps, predicates, finiteness, the index |
| 1.2 | HyperfiniteLengthCategories 4.11 | HLC:442 | yes | Closure rules of legality |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.7 | HLC-II:955 | yes | Legal residue families; small types |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | HLC-II:1304 | yes | Residue sums and averages at a scale |
| 1.2 | HyperfiniteLengthCategoriesPartIII 1.2 | HLC-III:115 | yes | Signatures |
| 1.2 | HyperfiniteLengthCategoriesPartIII 3.13 | HLC-III:498 | yes | Injective and surjective maps; isomorphisms |
| 1.2 | HyperfiniteLengthCategoriesPartIII 4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 1.2 | ExtractionOfGaussianFlags 1.1 | EGF:58 | yes | Powers, disjoint unions and repetitions of index types; matrices of maps |
| 2.3 | HyperfiniteLengthCategoriesPartIII 1.2 | HLC-III:115 | yes | Signatures |
| 2.3 | HyperfiniteLengthCategoriesPartIII 2.4 | HLC-III:191 | yes | Length categories at a scale |
| 2.3 | HyperfiniteLengthCategoriesPartIII 2.5 | HLC-III:222 | yes | Pins |
| 2.3 | HyperfiniteLengthCategoriesPartIII 3.9 | HLC-III:391 | yes | Objects, elements and subobjects |
| 2.3 | HyperfiniteLengthCategoriesPartIII 3.10 | HLC-III:414 | yes | Wire maps that descend; binary products |
| 2.3 | HyperfiniteLengthCategoriesPartIII 3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 2.3 | HyperfiniteLengthCategoriesPartIII 4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 2.3 | HyperfiniteLengthCategoriesPartIII 4.16 | HLC-III:615 | yes | Codiagonal, hyperfinite sums and joins |
| 2.3 | ExtractionOfGaussianFlags 1.1 | EGF:58 | yes | Powers, disjoint unions and repetitions of index types; matrices of maps |
| 2.4 | HyperfiniteLengthCategories 2.5 | HLC:204 | yes | Transfer and the quotation |
| 2.4 | HyperfiniteLengthCategoriesPartII 4.13 | HLC-II:1389 | yes | Telescoping over internal subsets |
| 2.4 | HyperfiniteLengthCategoriesPartIII 0.21 | HLC-III:48 | yes | Isotone and positive valuations with values in an ordered abelian group |
| 2.4 | HyperfiniteLengthCategoriesPartIII 2.7 | HLC-III:278 | yes | Detection, length, rank–nullity and modularity for zones |
| 2.4 | HyperfiniteLengthCategoriesPartIII 2.8 | HLC-III:316 | yes | Leakage of zones |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.9 | HLC-III:391 | yes | Objects, elements and subobjects |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.10 | HLC-III:414 | yes | Wire maps that descend; binary products |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.14 | HLC-III:522 | yes | Subobjects as objects, quotients, leakage of subobjects |
| 2.4 | HyperfiniteLengthCategoriesPartIII 4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 2.4 | HyperfiniteLengthCategoriesPartIII 4.16 | HLC-III:615 | yes | Codiagonal, hyperfinite sums and joins |
| 2.4 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | CRLF-III:143 | yes | The rank pseudometric |
| 2.5 | HyperfiniteLengthCategoriesPartIII 2.8 | HLC-III:316 | yes | Leakage of zones |
| 2.5 | HyperfiniteLengthCategoriesPartIII 3.9 | HLC-III:391 | yes | Objects, elements and subobjects |
| 2.5 | HyperfiniteLengthCategoriesPartIII 3.10 | HLC-III:414 | yes | Wire maps that descend; binary products |
| 2.5 | HyperfiniteLengthCategoriesPartIII 3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 2.5 | HyperfiniteLengthCategoriesPartIII 3.13 | HLC-III:498 | yes | Injective and surjective maps; isomorphisms |
| 2.5 | HyperfiniteLengthCategoriesPartIII 3.14 | HLC-III:522 | yes | Subobjects as objects, quotients, leakage of subobjects |
| 2.5 | HyperfiniteLengthCategoriesPartIII 4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.14 | HLC-VI:527 | yes | Sectors and induced flags |
| 2.5 | ExtractionOfGaussianFlags 1.1 | EGF:58 | yes | Powers, disjoint unions and repetitions of index types; matrices of maps |
| 2.5 | ExtractionOfGaussianFlags 2.4 | EGF:162 | yes | Stacks |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | HLC-II:697 | yes | The horizon and the scales |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6 | HLC-II:883 | yes | The residue field and the residue map |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.6 | HLC-III:251 | yes | Zones and their lattice |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | HLC-III:278 | yes | Detection, length, rank–nullity and modularity for zones |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | HLC-III:391 | yes | Objects, elements and subobjects |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.10 | HLC-III:414 | yes | Wire maps that descend; binary products |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.11 | HLC-III:435 | yes | Additive relations and graphs |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.14 | HLC-III:522 | yes | Subobjects as objects, quotients, leakage of subobjects |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.17 | HLC-III:644 | yes | Weights and the dimension of a hyperfinite product |
| 3.7 | HyperfiniteLengthCategories 3.8 | HLC:340 | yes | The horizon and testable index types |
| 3.7 | HyperfiniteLengthCategories 4.9 | HLC:382 | yes | Spaces, laws, plots, legal elements |
| 3.7 | HyperfiniteLengthCategories 4.11 | HLC:442 | yes | Closure rules of legality |
| 3.7 | HyperfiniteLengthCategories 4.12 | HLC:475 | yes | Packing, quantifiers over testable types, sections, selection |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.6 | HLC-II:883 | yes | The residue field and the residue map |
| 3.7 | HyperfiniteLengthCategoriesPartII 2.7 | HLC-II:955 | yes | Legal residue families; small types |
| 3.7 | HyperfiniteLengthCategoriesPartIII 1.2 | HLC-III:115 | yes | Signatures |
| 3.7 | HyperfiniteLengthCategoriesPartIII 2.4 | HLC-III:191 | yes | Length categories at a scale |
| 3.7 | HyperfiniteLengthCategoriesPartIII 2.6 | HLC-III:251 | yes | Zones and their lattice |
| 3.7 | HyperfiniteLengthCategoriesPartIII 2.7 | HLC-III:278 | yes | Detection, length, rank–nullity and modularity for zones |
| 3.7 | HyperfiniteLengthCategoriesPartIII 3.9 | HLC-III:391 | yes | Objects, elements and subobjects |
| 3.7 | HyperfiniteLengthCategoriesPartIII 3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 3.7 | HyperfiniteLengthCategoriesPartIII 4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 3.7 | HyperfiniteLengthCategoriesPartIII 4.16 | HLC-III:615 | yes | Codiagonal, hyperfinite sums and joins |
| 4.8 | HyperfiniteLengthCategories 2.5 | HLC:204 | yes | Transfer and the quotation |
| 4.8 | HyperfiniteLengthCategories 3.8 | HLC:340 | yes | The horizon and testable index types |
| 4.8 | HyperfiniteLengthCategories 4.10 | HLC:423 | yes | Legality on internal types |
| 4.8 | HyperfiniteLengthCategories 4.11 | HLC:442 | yes | Closure rules of legality |
| 4.8 | HyperfiniteLengthCategoriesPartII 1.2 | HLC-II:697 | yes | The horizon and the scales |
| 4.8 | HyperfiniteLengthCategoriesPartII 2.7 | HLC-II:955 | yes | Legal residue families; small types |
| 4.8 | HyperfiniteLengthCategoriesPartII 4.10 | HLC-II:1150 | yes | Internal finitely supported measures |
| 4.8 | HyperfiniteLengthCategoriesPartII 4.11 | HLC-II:1240 | yes | Residue integrals at a scale |
| 4.8 | HyperfiniteLengthCategoriesPartII 4.12 | HLC-II:1304 | yes | Residue sums and averages at a scale |
| 4.8 | GlobalAndLocalRegistersPartII 1.1 | no roadmap section | no available contract | R01; filed material alone |
| 4.8 | GlobalAndLocalRegistersPartII 1.2 | no roadmap section | no available contract | R01; filed material alone |
| 4.8 | GlobalAndLocalRegistersPartII 1.3 | no roadmap section | no available contract | R01; filed material alone |
| 4.8 | GlobalAndLocalRegistersPartII 2.4 | no roadmap section | no available contract | R01; filed material alone |
| 4.9 | HyperfiniteLengthCategories 2.5 | HLC:204 | yes | Transfer and the quotation |
| 4.9 | HyperfiniteLengthCategoriesPartII 4.12 | HLC-II:1304 | yes | Residue sums and averages at a scale |
| 4.9 | HyperfiniteLengthCategoriesPartIII 3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 4.9 | HyperfiniteLengthCategoriesPartIII 4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 4.9 | GlobalAndLocalRegistersPartII 1.1 | no roadmap section | no available contract | R01; filed material alone |
| 4.9 | GlobalAndLocalRegistersPartII 1.2 | no roadmap section | no available contract | R01; filed material alone |
| 4.9 | GlobalAndLocalRegistersPartII 1.3 | no roadmap section | no available contract | R01; filed material alone |
| 4.10 | HyperfiniteLengthCategories 4.11 | HLC:442 | yes | Closure rules of legality |
| 4.10 | HyperfiniteLengthCategoriesPartIII 3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 4.10 | GlobalAndLocalRegistersPartII 1.3 | no roadmap section | no available contract | R01; filed material alone |
| 4.11 | HyperfiniteLengthCategories 2.5 | HLC:204 | yes | Transfer and the quotation |
| 4.11 | GlobalAndLocalRegistersPartII 1.1 | no roadmap section | no available contract | R01; filed material alone |
| 4.11 | GlobalAndLocalRegistersPartII 1.2 | no roadmap section | no available contract | R01; filed material alone |
| 4.11 | GlobalAndLocalRegistersPartII 1.3 | no roadmap section | no available contract | R01; filed material alone |
| 4.11 | GlobalAndLocalRegistersPartII 2.6 | no roadmap section | no available contract | R01; filed material alone |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.2 | HLC-II:697 | yes | The horizon and the scales |
| 4.12 | GlobalAndLocalRegistersPartII 2.4 | no roadmap section | no available contract | R01; filed material alone |
| 5.13 | HyperfiniteLengthCategories 2.5 | HLC:204 | yes | Transfer and the quotation |
| 5.13 | HyperfiniteLengthCategories 3.8 | HLC:340 | yes | The horizon and testable index types |
| 5.13 | HyperfiniteLengthCategoriesPartII 4.12 | HLC-II:1304 | yes | Residue sums and averages at a scale |
| 5.13 | GlobalAndLocalRegistersPartII 2.5 | no roadmap section | no available contract | R01; filed material alone |
| 5.13 | GlobalAndLocalRegistersPartII 4.10 | no roadmap section | no available contract | R01; filed material alone |
| 5.13 | GlobalAndLocalRegistersPartII 4.12 | no roadmap section | no available contract | R01; filed material alone |
| 5.13 | GlobalAndLocalRegistersPartII 4.13 | no roadmap section | no available contract | R01; filed material alone |
| 5.13 | GlobalAndLocalRegistersPartII 5.14 | no roadmap section | no available contract | R01; filed material alone |

Other cross-roadmap comparisons were resolved directly: DimensionModulesAndDefinableSubspaces §§1.1, 2.1–2.4, 3.2, 3.4, 4.2, 4.5, 4.6 and 5.1; its Part II §§10.1–10.2 and 13.2–13.4 (real completion and labelled-formula volume); RealisationOfMatrixRankFunctionals §5.1 (real length functions); ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 3.3; ExtractionOfGaussianFlagsPartIV §0.21 (C01). These comparisons do not supply a hyperfinite carrier by silently replacing it with a finite one. Later Parts and the arithmetic end goals are consumers, not Needs. There were no conflicting open heads for this roadmap, removed cited ids in open revisions, or colliding supplier additions.

Overlap check: read GlobalAndLocalRegisters, RestrictionSpacesOfStations, ObstructionToMixing, SamplingFromExpandingNets and RestrictionSpacesOfStationsPartIII, the five entries of the closest-open list; the main-vocabulary and result/heading lists had no entries. The general weight grading belongs to RestrictionSpacesOfStations §5.19(d) (R03). Internal-category foundations shared by these scopes belong to HyperfiniteLengthCategories and its Parts II, III and VI. Registers, cube obstructions, sampling/consensus, and station plates are distinct constructions; no second owner for plate strictification was found.

### Downstream use

Downstream use: strictification of every plate, 8 clauses: scales D≤G → HyperfiniteLengthCategoriesPartII §1.2; category/signature/object → HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.9; tight cuts and length → §3.7(a); output category M(H(p)) → GlobalAndLocalRegistersPartII §5.14, unavailable (R01); legal pass → §5.13(b–c) with its unavailable supplier lifting rule; dimension preservation → §5.13(a); meet/image preservation → §5.13(a,c); onto legal probe families → §5.13(c) with GlobalAndLocalRegistersPartII §5.14, unavailable (R01). The source Done.strict has these fields, but the roadmap route lacks their supplier.

Downstream use: identification of tight cuts in any strictification, 6 clauses: lattice of tight cuts → §3.7(a); meets preserved → §3.7(b); modular source length → §3.7(a); modular strictly increasing target dimension → HyperfiniteLengthCategoriesPartIII §2.7; order/equality/join criteria → §0.14(b–d); quotient onto all zones → §0.14(e), §3.7(b)'s onto clause and the singleton probe of HyperfiniteLengthCategories §3.8. The four native lattice signatures elaborate with exactly their displayed ordered-group, modularity and strict-monotonicity binders. This conditional identification is sound independently of the missing construction provider.

Downstream use: the prices of a plate form a motor whose model strictifies it, 7 clauses: alphabet and budget → §4.8 with unavailable GlobalAndLocalRegistersPartII §§1.1–1.3 (R01); solution cuts → §4.9; length loss and price → §4.10; separation and substitutions → §4.11; eleven motor laws → §4.12 with unavailable GlobalAndLocalRegistersPartII §2.4 (R01); generic tickets and exhibition → §5.13(b); model and legal zone representation → unavailable GlobalAndLocalRegistersPartII §5.14 (R01). The docstring accurately says these carriers are absent at the pins; importing a different roadmap's proposed API would not be a valid Lean acceptance test.

### Fidelity and additions beyond the filed text

The comparison is with the filed sections of board issue 42191. All 13 numbered sections, their statuses and their citations were compared; the length-functions addition inside filed §10 was checked separately as part of that section. No filed headline is dropped or made conditional. The present supplier gap is a dependency finding, not a weakening of the filed theorem.

| filed section, board issue 42191 | package location | disposition |
|---|---|---|
| §1 | §1.1 | reworded; the general scalar/matrix laws and comparison remain |
| §2 | §1.2 | reworded; fallback values and realization remain |
| §3 | §2.3 | reworded; legally supplied spellings remain |
| §4 | §2.4 | reworded; the fixed transferred-order case remains explicitly, beside the added general order formulation |
| §5 | §2.5 | reworded; sector, envelope, presentation and pavilion clauses remain |
| §6 | §2.6 | reworded; weight, residue and graph clauses remain; R03 asks for the permitted owner citation |
| §7 | §3.7 | reworded; full plate/strictification quantifiers, theorem, quotient criterion, dictionary and manuscript comparisons remain |
| §8 | §4.8 | reworded; alphabet, validity, budget and layout remain |
| §9 | §4.9 | reworded; lines, scans, tests, solutions and insertion remain |
| §10, including its supplier addition | §§4.10 and 0.15 | moved/reworded; length-functions theorem is fully stated here with its intended owner, as required for an open supplier |
| §11 | §4.11 | reworded; separated regions, shift, row-map and spread conditions remain |
| §12 | §4.12 | reworded; all eleven laws and total charge convention remain |
| §13 | §5.13 | reworded; enumeration-chosen stores and source exportZone remain as specified instances; proved status remains |

Filed text: 13 sections compared; departures: none.

Beyond the filed text: §0.14 states the general ordered-group meet-map theorem with four Lean signatures; §2.4 adds arbitrary internal strict total orders while retaining the filed order; §5.13 allows any internal injective store choice while retaining the filed enumeration; the package adds negative and degenerate Checks, explicit source page numbers, and expanded ownership comparisons. The generalizations were checked by the same finite-order telescoping and entrywise identity arguments. R04 concerns an added Check. C01 follows the cited quotient construction to its current board location.

### Wording, arrangement and scope

For the 15 sampled units I compared the mathematical wording and routes against the source locators above, and additionally compared the opening overview, layer guide, matrix classification, submodule-calculus dictionary and Lean module docstring with their corresponding source material. The source formulas and field names recur where the mathematics requires them; I found no copied explanatory passage, translated passage, table, figure or imported list of exercises. The four Lean target names and signatures are new formulations rather than copies of the external formalization's declarations.

OAI26lib is the dominant source. It is a formal module tree, without a prose table of contents: the 21 HX files and 13 PlateBuild files were compared with the roadmap's grouping and dependency lines. The fixed construction chain §1.1→§1.2→§3.7→§4.8→§4.9→§4.10→§4.11→§4.12→§5.13 is forced by the objects each next statement uses; the end proof also uses earlier ticket/solution lemmas. Layer 0 is a separate general-lattice and length-function layer, and Layer 2 groups tools needed by this construction and later consumers. No layer is named after a source chapter. The order of manuscript Chapters 7 and 12 is not the roadmap's plan.

Source independence: 20 passages compared with 4 sources; no copied prose or reused source artifact found. Largest share OAI26lib, 17 of 23 explicit keyed source mentions outside the bibliography; its module organization was compared and the construction order is dependency-forced. The manuscripts and Loc10 provide comparisons and terminology, not a copied chapter sequence.

Research link: The README and OpenAI (2026), OAI26TSF Definition 12.7 and its flux-zero quotient discussion, connect strictification to the arithmetic reduction used in the stated Sha and elliptic-L-function programme. OAI26lib ER/HX/Plate.lean and ER/PlateBuild/Done.lean carry the actual plate theorem; the manuscript's Serre quotient is a comparison.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers OAI26lib's formal plate, motor and strictification theory, meeting the publication, personal-mathematics and importance tests despite its unrefereed status. The subject is algebra and ordered lattices; the four lattice targets use native Mathlib carriers. The two OpenAI 2026 texts identify themselves as preprints, and their arithmetic application is explicitly named.

## Not verifiable

- GlobalAndLocalRegistersPartII has filed content but no supplier roadmap sections to verify; R01 records the unavailable contracts. Its source-level counterpart was readable, so this is not a missing-reference request.
- The external OpenAI formal project was read at the cited commit, not built. Its closed bodies and type binders were inspected; the only elaboration claim in this report is for this package against the pinned libraries.
- Later consumer implementations are not present in the pins. Their cited filed descriptions establish intended downstream use, not a checked completed proof of the arithmetic end goals.
- No source text or cited printed locator was inaccessible. No missing-reference request remains.

Automatic checks set aside as false positives: the signed-copy probe's “no roadmap has that name” for the available HyperfiniteLengthCategories-family and ExtractionOfGaussianFlags board designs, resolved by the table above. The same message for GlobalAndLocalRegistersPartII is not set aside. The unchanged README's zero-finding outputs are reported literally, with the missed edges explained in R02.

## Source issues

- **Error** in Loc10 at Proposition 2, printed p. 3: the source says a real sequence with supremum p must converge to p from below; it should be that the infimum of its distances to p is zero; affects the proof. The alternating sequence 0,1,0,1,… has supremum 1 and does not converge. This does not affect Definition 3 or any target here.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "20939f9274365979e8262b5ca8e7dba3bdf66f52", "job": "REV-PKG-VerticalFluxReduction", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
