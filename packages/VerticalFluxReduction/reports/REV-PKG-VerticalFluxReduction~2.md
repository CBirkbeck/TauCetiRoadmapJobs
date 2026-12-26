<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46581#issuecomment-8097953888 -->
Review (codex) of 9405f48

Verdict: needs_changes

**Source independence:** 20 passages compared with 4 sources; no copied prose or reused artifact found. Largest share OAI26lib, 17 of 23 keyed mentions outside References; its formal module organization was compared with the layers and their dependencies: the construction order is forced, not an adopted expository order.

**Research link:** The README and OpenAI (2026), OAI26TSF Definition 12.7 and the flux-zero quotient discussion, connect strictification to the stated Sha and elliptic-L-function programme. OAI26lib ER/HX/Plate.lean and ER/PlateBuild/Done.lean carry this plate theorem; the manuscript's Serre quotient is a comparison.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers OAI26lib's formal plate, motor and strictification theory and its unrefereed publication, personal-mathematics and importance tests. The subject is algebra and ordered lattices; the lowest layer uses native Mathlib carriers. OAI26TSF and OAI26BSD identify themselves as OpenAI 2026 preprints, and the cited arithmetic application supplies the research connection.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The strictification construction still consumes a motor model that no available supplier roadmap provides.

   Re-raised: F01

   An implementer still cannot obtain the output category and legal zone representatives used in the headline theorem. In `packages/VerticalFluxReduction/README.md`, §5.13(c), line 488, the construction begins with K = M(H(p)) from GlobalAndLocalRegistersPartII §5.14; lines 491–493 use its dimension formula, ticket images and lifting of legal families of zones. The prerequisite list at line 514 and the supplier contract at lines 591–596 refer to those sections, but do not state them. The earlier layers also use that absent supplier's syntax, budget and eleven motor laws.

   I checked the board inventory, main, the supplied open heads and the merge order again. `packages/GlobalAndLocalRegistersPartII/` contains its filed target (board issue 41567), triage and source records, but no roadmap README or design; there is no entry for it in `merge-order/ORDER.txt`. The roadmap lookup finds no such roadmap on main or in an open roadmap pull request. The base roadmap does not supply the model: PR 9167, `TauCetiRoadmap/GlobalAndLocalRegisters/README.md`, Scope and ownership, line 598, assigns the model and rolls to Part II. Changing “supplies” to “plans” at line 14 of the package accurately describes this absence, but supplies none of the missing clauses.

   The repair's reason for leaving F01 unresolved does not settle the finding: the amount of general theory involved and the inability to edit the merge order do not make a filed target an available supplier contract. The no-gap rule permits neither acceptance against an unwritten supplier nor acceptance conditional on its later arrival. The least disruptive repair is to make GlobalAndLocalRegistersPartII's numbered sections available as an earlier supplier, then resolve these citations against them; alternatively, provide the missing general units as owned sections with their intended home recorded. Preserve the unconditional theorem and its filed proved status. Merely defining the type of a motor is insufficient: §5.13(c) specifically needs its model, legal zone representation, dimension and image rules. This is a dependency defect, not a counterexample to the source theorem, and it requires no narrowing of that theorem.

**Summary.** The package still needs the supplier that constructs a length category from a motor; this is the one blocking finding. The dependency notation, duplicate weight inequality, false matrix Check and comparison locator have been repaired, and the added support Check has the required nonvanishing hypothesis. All four Lean targets elaborate, and the sampled source locators support the stated mathematics. There are no small corrections or format notes.

## Verified sound

### Previous findings, checked first

All quotations in this table are from the repaired `packages/VerticalFluxReduction/README.md`. Each prior finding was checked against its actual new passage and the relevant supplier. No maintainer note was supplied.

| prior remark | result | repaired passage and verification |
|---|---|---|
| F01, unavailable motor-model supplier | not repaired; R01 | Line 14 now says the objects “are those that GlobalAndLocalRegistersPartII plans”; line 23 says “at the numbering of its filed text”. These changes describe the state accurately, but §5.13(c) still consumes the absent §5.14 model. |
| F02, unsigned supplier citations | repaired in a different readable layout | Line 23 says that Dependencies lists the suppliers “for every section” and “with section signs”. Line 286 now gives, for example, “HyperfiniteLengthCategoriesPartII §§1.2 and 2.6” and “RestrictionSpacesOfStations §5.19” for §2.6. Each Needs line names its suppliers and points to that section's list. I resolved those lists individually below; the old bare-name/number pattern is gone. The automated section check covers only the suppliers named in its output, so its zero count alone is not evidence for the board suppliers. |
| F03, duplicate ownership of weight grading | repaired | Line 255 ends the grading statement with “is RestrictionSpacesOfStations §5.19(d)”. PR 9131 at 6d21986, `TauCetiRoadmap/RestrictionSpacesOfStations/README.md`, lines 646 and 649, states the same inequality for every weight and its shear proof. Lines 689–691 claim ownership. The package keeps the further bounds and zero-weight consequences, with the new citation in Needs, Dependencies and the supplier contract. |
| F04, matrix-order Check on the zero object | repaired | Line 139 now says “When X has a nonzero element x” and “For X = 0 all three maps X² → X² are 0”. The two products are diag(1,0) and diag(0,1); at (x,0) they give (x,0) and (0,0), whereas on the zero object both give 0. |
| C01, quotient comparison locator | repaired | Line 306 now cites “ExtractionOfGaussianFlagsPartIV §0.21, at N = 0”. That section is at line 79 of `packages/ExtractionOfGaussianFlagsPartIV/design/README.md`; its equivalence is val(a∨b)−val(a∧b)∈N and it explicitly permits N=0 and names its intended home after ContinuousRankLatticesAndFiltrationsPartIII §3.3. |

The repair also changed §4.9's support Check, line 386: “When scalar(X, x(k)_i) ≠ 0 for some i” now precedes the claimed difference of scans. On a field object with coefficient 1, the two outputs are y and 0; on X=0, or with coefficient 2 on an object over 𝔽₂, both outputs are 0. The analogous nonvanishing controls elsewhere remain qualified: §1.1's signed scalar Check assumes id+id≠0, and §5.13's toll Check assumes positive length for the negative conclusion. The Conventions matrix witness asserts an equality, not an unqualified inequality.

### Coverage and principles

The review covers all 15 numbered units, their definitions, routes and Checks, all four formal targets, metadata, the source manifest and the one addition record. The changed prose and mathematics were checked afresh; for unchanged elementary cases the earlier review's computed rows were re-evaluated or retained only where they give explicit values. Every seeded target was read against its source again. No second copy on main, change to an existing roadmap's tracked ids, computational algorithm, admitted data, option override, private path or foreign file was found in the package inputs. The statements retain arbitrary scales, signatures and objects. The smallness and moderateness conditions belong to the theory, not to a selected arithmetic case. The algebraic subject justifies `core = true`.

The addition record is realized as §0.15 here, with its intended home after DimensionModulesAndDefinableSubspaces §4.6 stated at lines 71 and 527. That supplier is an open roadmap, so no external supplier unit is required. Its §4.6(b) normalizes the calculus's original value; §0.15 instead treats a second function with monotonicity and split, arbitrary ordered-group values and only a least subspace until the codimension clause. RealisationOfMatrixRankFunctionals §5.1 treats real-valued functions on submodule systems. Neither states this full variant. The displayed projection and shear argument supplies its derivation without using strictness of the new length.

### Source verification

All four manifest works were readable. The 34 formal files were fetched through the sources service under the existing OAI26lib key, at openai/math commit 25d68c071b4859f800ddbe07a3d51f37830104d2. The existing manifest entry was preserved. ER below denotes `lean/OAI/NumberTheory/EllipticRank` in that source. The manuscript page numbers below were checked against printed numbering, not extraction page markers. No package locator is labelled unverified. The two “written here” units are checked by their displayed derivations, not attributed to an external theorem of different generality.

| sampled unit | source opened at its locator | result and hypothesis check |
|---|---|---|
| 0.14 | Loc10 Definition 3, printed p. 3; OAI26lib ER/PlateBuild/Distance.lean, zone_le and zone_inf | Loc10 supplies the real-valued terminology only. The general ordered-group theorem is correctly labelled written here. Meet preservation and strict increase yield the order test; both modular laws are needed for the join conclusion. |
| 0.15 | OAI26lib ER/PlateBuild/Head.lean, inc_pre and price_merge; DimensionModulesAndDefinableSubspaces §§2.4, 3.1, 3.2, 3.4 | The source is explicitly a tight-cut counterpart, not a strict-calculus theorem. The new projection/shear derivation gives zero, direct sums, modularity, (P6), contraction and codimension with the stated hypotheses. |
| 1.1 | OAI26lib ER/HX/Integer.lean, sum and pos_sub_neg; Scalar.lean, integer_constant, scalar and scalar_mul; MatrixZ.lean, MatZ and comp; ActZ.lean, actZ and actZ_comp | Legality and smallness binders are present; multiplication acts in the stated order. Junk sums are zero. The repaired negative Check now distinguishes X≠0 from X=0. |
| 1.2 | OAI26lib ER/HX/LittleIndex.lean, Wire and pi; LittleOps.lean, Arr and subtotal; LittleSig.lean, sig; Little.lean, on, run and onPi | Source rows index the target; products of wires are disjoint unions. The fallback product is one point; illegal evaluations are zero. The dependent-product isomorphism has the stated components. |
| 2.3 | OAI26lib ER/HX/Spell.lean and SpellMatrix.lean, ending with actZ | Spellings assert descent from the numerator and denominator, not existence of a spelling for an arbitrary map. The catalogue of constructed maps and legality conditions matches. |
| 2.4 | OAI26lib ER/HX/Travel.lean; Splice.lean, splice_dim; Tail.lean, before, sum_before, tail, fragment, tail_plus and fragment_pi | Signs in relative rank and telescoping agree. Image/preimage isometries require injectivity/surjectivity. The source's fixed transferred order is retained as a special instance of the additional internally ordered formulation. |
| 2.5 | OAI26lib ER/HX/SectorOps.lean, mass, totalLeak and through_bound; Envelope.lean, openAt and le_envelope; Viewlift.lean, up_image and up_preimage; Pavilion.lean, align and pavilion | Mass uses the sum, not the difference, of endpoint dimensions. The envelope is an insertion. The separate injectivity and surjectivity hypotheses in the presentation formulas match. |
| 2.6 | OAI26lib ER/HX/Fares.lean; Shine.lean; IncGraph.lean, billboard_graph and zone_graph_restrict | The weight inequalities and zero closure are supported; the grading is now cited to its earlier owner. The quotient of representatives needs nonzero residue denominator, which is stated. The graph comparison requires its commuting square. |
| 3.7 | OAI26lib ER/HX/Plate.lean, Plate, Strict and Theorem; OAI26TSF Definition 7.15 and Lemma 7.16, p. 137, Definition 12.7, p. 334, and flux-zero quotient paragraph, p. 335; OAI26BSD Definition 3.66, p. 91 | Plate fields, enumeration quantifiers, tight-only legality and onto legal probe families agree. The manuscript uses abelian/Serre quotients; the README correctly labels that a comparison, not the formal theorem's construction. |
| 4.8 | OAI26lib ER/PlateBuild/Cast.lean, font, Valid, legal_readValid and encode; Ink.lean, budget and pipes | Standard serials, tight bodies, moderate coefficient pool and faithful layout have their stated restrictions. Uniform serial bounds are taken only on a nonempty probe; the empty probe poses no obligation. |
| 4.9 | OAI26lib ER/PlateBuild/Line.lean, form and test; Stage.lean, sol; Funnel.lean, row_inj, funnel and spine | Good expressions, safe claims and admissible guards are used. Tests ignore offsets. Insertion uses the support containment that the README explicitly requires. |
| 4.10 | OAI26lib ER/PlateBuild/Head.lean, inc_pre, height, reach, price, scope, height_le, reach_le, price_merge, price_width and scope_via | Standing admissibility, goodness and moderateness are stated. All differences are in R_D, not truncated natural subtraction. The added eye claim charges the length of the image of the solution cut. |
| 4.11 | OAI26lib ER/PlateBuild/Separate.lean, price_tri and scope_separate; Pull.lean, RowsMap and Spread; Pad.lean, pad, spread_peel and price_post | Separation needs complementary regions. Renaming and the spread condition keep the universal order of line/rack/matrix choices. The offset is moderate and may have either sign. |
| 4.12 | OAI26lib ER/PlateBuild/Currency.lean, charge, free and motor | The nonadmissible value is zero; monotonicity is asserted below an admissible guard. The construction has all eleven source fields. The roadmap provider for the fields is missing, as R01 records. |
| 5.13 | OAI26lib ER/PlateBuild/Distance.lean, Pass, flag, dim_zone, toll, zone_le and zone_inf; Generic.lean, address, generic and scan_generic; Done.lean, assign, flag_assign, exhibit_family, exportZone, strict and build | Done's strict and build are bodies, not assumptions of strictification. Tight-cut exhibition is legal in probe families. The source's enumeration choice and exportZone are retained as instances of the wider choice-independent formulation. |


Plate.Theorem has the scales, their inequality, category, object and plate as its data. Done.strict and Done.build have bodies that supply the asserted strictification, including its onto field; the result is not just an assumed proposition. The enumeration quantifiers are ∃ standard N, ∀ standard n≥N, ∃ internal κ for each given legal probe family. They do not demand one κ for every family. This verifies the filed proved status by reading the external formal terms and binders; it is not a rebuild of that external development.

### Adversarial computations

Here K is a field. Exhaustive tests used the five subspaces of 𝔽₂² and all 16 linear endomorphisms. This round independently recomputed 625 sorting inequalities, 400 splice identities, 800 image/preimage contractions, 1,728 sector triangle inequalities, 144 through bounds, 144 mass/leakage identities, 1,280 general-presentation identities, and the 25 pairs of the pentagon for each of the order, join and kernel criteria. All passed. The table includes all sampled units, headline results and changed mathematical passages. Values on small models test the formulas and hypotheses; the general arguments and source binders were checked separately.

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| 0.14(b), order reflection through lengths | N5 with 0<a<c<1 and incomparable b; values 0,1,1,1,2; a,c map to one coordinate line | φ(c)≤φ(a) is true; ℓ(c∧a)=1=ℓ(c). φ(a)≤φ(b) is false; ℓ(a∧b)=0≠1. | Both directions pass. | none |
| 0.14(c), joins | Same N5 map to Boolean square | φ(a∨b)=top=φ(a)∨φ(b); φ(a∨c)=line=φ(a)∨φ(c). All 25 pairs tested. | Pass. | none |
| 0.14(d–e), kernel and quotient | Same N5; one-point lattice; empty source lattice | a,c: 2·1−1−1=0 and equal images. a,b: 2·2−1−1=2 and unequal images. Quotient has 4 classes; singleton has distance 0 and one class; empty source has zero classes. | Pass, including empty and collapsed cases. | none |
| 0.14, negative controls | Boolean atoms both sent to one line; five-point target 0<x,y<u<1 | Meet failure: 0 versus line; join failure: plane versus line. Nonstrict w gives w(u)=w(1)=2 but u≠1. Nonmodular w gives 3+0≠2+2. | The hypotheses exclude the proposed wrong maps. | none |
| 0.15, split and (P6) | K²→K projection, A=K², B=0; zero module | Split 1+1=2; (P6) 1+1=2+0; zero module 0+0=0. | Pass. | none |
| 0.15, wrong lengths and codimension | ℓ=dim+5·arity; ℓ=dim²; Γ=ℤ×ℤ lex, ℓ=c·dim | Identity split for K: 5+6=11≠6. Projection with dim²: 1+1=2≠4. Distinct lines with c=(1,0) or (0,1): codim intersection=2c=c+c. | Split excludes the wrong lengths; nonarchimedean example works. | none |
| 1.1, integer action | n=−1,0,1,2 on K; empty column set | Multipliers −1,0,1,2; positive-part differences 0−1,0−0,1−0,2−0. Empty matrix action=0. In characteristic 2, −id=id as allowed. | Pass. | none |
| 1.1, matrix-order Check | A=E12, B=E21, X=K and X=0 | AB=diag(1,0), BA=diag(0,1). On K² at (1,0): (1,0) versus (0,0). On 0²: 0=0. | Repaired Check asserts the inequality only for nonzero x; both cases pass. | none |
| 1.2, signature and realization | Two singleton summands; swap; illegal product input | Projections (1,0),(0,1); inl·fst+inr·snd=I₂. Swap sends (2,3)→(3,2) in characteristic 0. Invalid Π has one index, hence power X, and eval=0. | Correct direction and junk values. | none |
| 2.3, spelling | Quotient numerator=K, denominator=K versus target numerator=K, denominator=0 | Identity sends source denominator K to K, which is not ≤0, so cannot descend to the claimed map. Zero sends it to 0≤0. | Descent condition rejects the wrong spelling. | none |
| 2.4, distance/sorting | Distinct lines E,F; 625 quadruples of plane subspaces | rd(E,F)=2·2−1−1=2; rd(E,0)=1. For (U,V,W,Z)=(E,F,0,F), sorting gives 0+1=1≤1+0=1. | All 625 inequalities pass. | none |
| 2.4, contraction/splice | All 16 endomorphisms of 𝔽₂², all 25 subspace pairs | Projection kills F: rd(fF,0)=0≤1. For U=K²,V=0, projection: dim ker+dim image=1+1=2+0. Identity, distinct lines: 0+2=1+1. | 400 splice identities and 800 contractions pass. | none |
| 2.4, tails and powers | Diagonal T in K², order first coordinate before second; empty index | Tails have dimensions 1,0,0; fragment dimensions 1,0. Telescoping (1−0)+(0−0)=1−0=1. Empty sum=0=f(∅)−f(∅). | Correct telescoping sign; empty product is zero object. | none |
| 2.5, mass/leakage | a=(0,E), b=(E,K²); all 12 plane sectors | mass(a)=1, mass(b)=3; tl(a,b)=0, tl(b,a)=2; 0=2+1−3. Through(a,b) has dimension D(E,E)=0≤2. | Triangle/through bounds pass on all 1,728 sector triples. | none |
| 2.5, envelope | U=diagonal K⊂K² | open(U)=(K,K); env(open U)=K², dimensions 2>1. For sector (0,K), open(env(0,K))=(0,K). | Insertion, not isomorphism. | none |
| 2.5, presentation | q=id K², i(x,y)=x+y; coordinate axes E,F | up(E∧F)=0, up(E)∧up(F)=K. For an injective inclusion and surjective quotient, up(0)=lower endpoint and up(top)=upper endpoint. | Injectivity for meet preservation is essential. | none |
| 2.6(a), weight grading | w=dim, f=id, E,F distinct lines; w=dim² | Valid weight: 0+2=1+1. Squared dimension would give 0+4>1+1 and already fails the product bound 4≤2. Zero-weight dimension cuts consist only of 0; products/images remain 0. | Mathematics passes; earlier owner found. | owner citation repaired |
| 2.6(b–c), representatives and graphs | Nonzero tiny ε; restricted identity graph with U=0 or U=K | ε/ε=1, but residue 0/0=0. U=0 gives graph dimension 0; full identity graph has dimension 1. | Nonzero residue denominator and graph inclusion are correct. | none |
| 3.7, strictification headline and kernel | Full dimension plate; zero-length plate; empty wire | Distinct lines give ℓ(E∧F)=0≠1 and distinct zones; zero-length plate gives 0=0 for every pair and one zone per wire; empty wire ℓ(top)=0. | The quotient criterion has the intended object. Existence route has R01. | R01 |
| 4.8, reading/layout | Eye serial 0; invalid nonstandard serial; two coordinates | Eye body=0; nonstandard serial fails validity regardless of fallback body. Projections of (2,3) are 2 and 3; both projections zero force vector (0,0). | Correct validity restriction and faithful layout. | R01 |
| 4.9, tests/solution cuts | One key, coefficient 0 or 1, eye sensor on K; empty guard | scan(0)=0, preimage of 0=K; scan(1)=id, preimage of 0=0; empty meet=K. | Membership test differs from the plausible constant-zero test. | R01 |
| 4.9, insertion | t omits the only supported key; coefficient 1 on K | Insertion column=0, composed scan=0, actual scan=id and sends 1→1. With key present, column=1 and both scans=id. | Support hypothesis is necessary. | none |
| 4.10, price/scope | One independent eye equation on K; two coordinate eye equations on K²; duplicate equation | Prices 1−0=1; combined independent price 2−0=2=1+1; duplicated price 1<2. Adding eye for generic expression increases price by dim(range id)=1. | Correct sign, subadditivity and width identity. | R01 |
| 4.10, contraction | U=0 or top, V=0, W=K | U=0: 0≤1; U=top: 1≤1. Zero arrow preimages are both full, giving 0≤1. | Pass, including noninjective arrow. | none |
| 4.11, pad/separation/shift | Two keys, first in region; independent versus duplicate constraints | pad=diag(1,0); row (2,3) becomes (2,0). Separated prices 2=1+1; repeated constraint gives 1≠2. Offsets 0,1,−1 give identical test and price 1. | Disjointness and offset conventions correct. | R01 |
| 4.12, motor headline | Empty guard; redundant eye constraint; nonadmissible guard | charge(empty)=0; redundant constraint price increment ℓ(0)=0; junk charge=0. If nonadmissible supersets were allowed in monotonicity, 1≤0 would fail. | Admissibility restriction is essential; model contract remains unavailable. | R01 |
| 5.13, generic/exhibition | Two distinct stores, target K²; repeated-store wrong variant | Generic form on self=I₂; scan at (1,0)=(1,0). Repeated stores cannot give both distinct unit columns. Eye assignment yields cut 0, dimension 0; top assignment yields K², dimension 2. | Injection condition and exhibition match. | R01 |
| 5.13, toll/order and final construction | E=top,F=0; reverse pair; distinct lines; zero-length plate | Tolls 2−0=2, 2−2=0, 2−1=1, and 0 respectively. Order fails, holds, fails, holds respectively. Changing distinct store choices keeps the same exhibited cut and zone. | Correct leakage orientation and choice independence; final model needs R01. | R01 |


Additional computations on the changed bounds and the general presentation:

| statement | instances tried | values computed on both sides | result | change |
|---|---|---|---|---|
| §2.6, kernel and where bounds | w=dim, projection K²→K, U=K², V=0 | w(ker)=1≤2=w(U); w(where)=1≤2+0 | pass | none |
| §2.6, meet/join and zero-weight closure | distinct lines; w≡0 on every zone | meet/join: 0≤1+1, 2≤1+1; every image, kernel, where, meet, join, product has weight 0; a hyperfinite product has Σ0=0 | pass; grading is supplied by RestrictionSpacesOfStations §5.19(d) | none |
| §2.6, false weight control | w=dim², two lines | grading would read 0+4≤1+1, false; product axiom already fails 4≤2 | the non-weight is excluded | none |
| §2.5(c), arbitrary i and q | all 16 choices for each map on 𝔽₂² and five W | 1,280 equalities up(down W)=up(0)∨(up(top)∧W); for i=0, both sides=0; q=0,i=id, both sides=top of dimension 2 | pass without injectivity or surjectivity for this identity | none |
| §4.9, repaired scan control | coefficient 1 over K; coefficient 2 over 𝔽₂; X=0 | omitted-key column: 1 versus 0; applied scans: y versus 0, then 0 versus 0 in characteristic 2 and on X=0 | nonzero scalar action is the correct extra hypothesis for unequal scans | none |
| §3.7, repaired quotient comparison | N=0, pentagon a,c and a,b | rank differences 1−1=0∈N and 2−0=2∉N; quotient has four classes | agrees with §0.14 and the supplier | none |

The general deductions use ordered cancellative addition, not division or archimedeanness. For example, in §0.14 the image of a meet lies below both images, and strict increase reflects equality only on these comparable pairs; it is not incorrectly treated as injective on all of M. The join formula follows by comparing the equal values of φ(a)∨φ(b)≤φ(a∨b). In §0.15 the identity split forces ℓ(0)=0, projections force additivity on direct sums, and the shear forces modularity and (P6). The zero ring leaves the represented module zero and all these identities read 0=0. The only quotient denominator here is §2.6(b), with nonzero residue explicitly required. No target quantifies over a nonabelian group, DVR or ramification data; those proposed tests do not apply to these carriers.

### Lean acceptance test and library audit

`lake env lean` on `packages/VerticalFluxReduction/Suggested.lean`, run from the pinned content checkout, exited 0. Its only output was the four intended `sorry` warnings, at lines 52, 61, 74 and 85. A separate copy with `#check @name` for every declaration also elaborated: the ordered-group structure, modularity hypotheses, strict monotonicity and intertwining equation all remain in the elaborated signatures exactly where needed. There is no lost section binder and no change to make. The two imports exist at the pin; no TauCeti import needed building.

I tested all four sorried theorems with `simp`, `rfl` and `infer_instance` separately: 12 attempts, none closed. The first three retain their order/equality or join goals; simp on the fourth retains the existential lattice homomorphism and its kernel criterion. The opened one-lemma candidates do not apply: LatticeCon.ker requires the lattice homomorphism already constructed, and OrderHomClass.toLatticeHomClass requires a linearly ordered source, which excludes the pentagon. No definition, small-value computation, boundary theorem or README Check is restated in Suggested.lean. There is no padding correction.

| headline from the README | representation in Suggested.lean |
|---|---|
| Strictification of every plate, §§3.7(c), 5.13(c) | Named in the module docstring; bounded universe, transfer, probes, legality, scales and length-category carriers are absent at the pins. |
| Identification of tight cuts, §3.7(d), lattice form §0.14 | Four actual lattice signatures: meetMap_le_iff, meetMap_map_sup, meetMap_eq_iff, exists_latticeHom_ker_iff. The tight-cut/zone form is named as not yet statable. |
| Prices form a motor and its model strictifies the plate, §§4.12, 5.13 | Named in the docstring; additionally needs alphabets, markets, motors, cards and motor models. |
| Moderate integer and matrix actions, §1.1 | Named in the docstring; moderate hyperintegers and length-category maps/sums are absent. |

The docstring also names the strict-calculus length theorem §0.15 and its missing calculus carrier. Another roadmap's proposed signature is not an importable pinned API. All four own backticked theorem names in the README match declarations here. No fifth statable headline was found, and no substitute predicate or sorried data is used to force the absent carriers into this file.

The pins are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following declarations were opened at those pins; paths are relative to the library repositories.

| declaration or object | file and line | comparison |
|---|---|---|
| InfHom; LatticeHom | `Mathlib/Order/Hom/Lattice.lean`, 53, 65 | Underlying functions preserving binary meet, respectively meet and join; no bound, topology or nonemptiness field. |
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
| StrictMono; IsOrderedAddMonoid; Setoid.ker | `Mathlib/Order/Monotone/Defs.lean`, 86; `Mathlib/Algebra/Order/Monoid/Defs.lean`, 29; `Mathlib/Order/Setoid/Basic.lean`, 80 | Strict increase compares a<b; the ordered-additive class supplies monotonic addition; the kernel is exactly equality of function values. None silently adds nonemptiness, topology or injectivity. |

Object searches found no pinned counterpart of the four valued-lattice criteria or the internal length-category construction. The possible name matches were opened: `TauCeti/CategoryTheory/Shift/Autoequivalence.lean`, line 22, strictifies sequences to construct shift coherence; `TauCeti/CategoryTheory/Abelian/HaradaSai.lean`, line 23, uses finite composition-series length in an abelian category. Neither supplies a plate, internal probes or a scale. The continuous-rank roadmap's §3.3(d) factors maps through real metric separation and assumes operation preservation when descending it, while §0.14 here derives join preservation from meets. The finite-dimensional submodule comparisons are cited, not repackaged as the four Lean targets.

### Supplier order and citation audit

The required commands were run on the unedited README and returned:

```text
depcheck: 157 roadmaps, 819 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); RestrictionSpacesOfStations (#9131 at 6d21986)
sections: 0 finding(s) against 7114d100160e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD, CYCLE or moved line. I separately read every Needs line and the corresponding signed per-section Dependencies list. The zero section-check count verifies neither the unavailable Part II nor all the board-design references; the table below records their manual resolution. The other available suppliers precede this roadmap. The proof of §3.7(c) is assigned to §5.13; intervening layers use the plate and strictification definitions, not the existence theorem, so this is no circular proof. Forward references used only in Checks are marked as such.

The “found” abbreviations identify these actual files and line numbers: HLC = `packages/HyperfiniteLengthCategories/design/README.md`; HLC-II = `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; HLC-III = `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`; HLC-VI = `packages/HyperfiniteLengthCategoriesPartVI/design/README.md`; EGF = `packages/ExtractionOfGaussianFlags/design/README.md`. DM = `TauCetiRoadmap/DimensionModulesAndDefinableSubspaces/README.md`, PR 7645 at 0d7b62c; CRLF-III = `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/README.md`, PR 7443 at 941929c; RSS = `TauCetiRoadmap/RestrictionSpacesOfStations/README.md`, PR 9131 at 6d21986. Each row is one supplier section for one consuming section, including the references reached through the Needs pointers.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.15 | DimensionModulesAndDefinableSubspaces §1.1 | DM:56 | yes | Submodule calculi and their preorder |
| 0.15 | DimensionModulesAndDefinableSubspaces §2.1 | DM:156 | yes | Strict calculi and covers |
| 0.15 | DimensionModulesAndDefinableSubspaces §2.4 | DM:232 | yes | The representation theorem |
| 0.15 | DimensionModulesAndDefinableSubspaces §3.1 | DM:274 | yes | The lattice of subspaces |
| 0.15 | DimensionModulesAndDefinableSubspaces §3.2 | DM:293 | yes | Products of subspaces |
| 0.15 | DimensionModulesAndDefinableSubspaces §3.4 | DM:333 | yes | Least and greatest subspaces: images, kernels and preimages |
| 1.1 | HyperfiniteLengthCategories §2.5 | HLC:204 | yes | Transfer and the quotation |
| 1.1 | HyperfiniteLengthCategories §3.6 | HLC:248 | yes | Internal maps, predicates, finiteness, the index |
| 1.1 | HyperfiniteLengthCategories §3.7 | HLC:301 | yes | Hyper arithmetic and internal arrays |
| 1.1 | HyperfiniteLengthCategories §4.10 | HLC:423 | yes | Legality on internal types |
| 1.1 | HyperfiniteLengthCategories §4.11 | HLC:442 | yes | Closure rules of legality |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | HLC-II:697 | yes | The horizon and the scales |
| 1.1 | HyperfiniteLengthCategoriesPartII §2.7 | HLC-II:955 | yes | Legal residue families; small types |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.10 | HLC-II:1150 | yes | Internal finitely supported measures |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.11 | HLC-II:1240 | yes | Residue integrals at a scale |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | HLC-II:1304 | yes | Residue sums and averages at a scale |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.13 | HLC-III:498 | yes | Injective and surjective maps; isomorphisms |
| 1.1 | HyperfiniteLengthCategoriesPartIII §4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 1.1 | HyperfiniteLengthCategoriesPartIII §4.16 | HLC-III:615 | yes | Codiagonal, hyperfinite sums and joins |
| 1.1 | HyperfiniteLengthCategoriesPartIII §5.18 | HLC-III:689 | yes | Telescoping maps over internal subsets; sums of copies |
| 1.1 | ExtractionOfGaussianFlags §1.1 | EGF:58 | yes | Powers, disjoint unions and repetitions of index types; matrices of maps |
| 1.2 | HyperfiniteLengthCategories §2.5 | HLC:204 | yes | Transfer and the quotation |
| 1.2 | HyperfiniteLengthCategories §3.6 | HLC:248 | yes | Internal maps, predicates, finiteness, the index |
| 1.2 | HyperfiniteLengthCategories §4.11 | HLC:442 | yes | Closure rules of legality |
| 1.2 | HyperfiniteLengthCategoriesPartII §2.7 | HLC-II:955 | yes | Legal residue families; small types |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | HLC-II:1304 | yes | Residue sums and averages at a scale |
| 1.2 | HyperfiniteLengthCategoriesPartIII §1.2 | HLC-III:115 | yes | Signatures |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.13 | HLC-III:498 | yes | Injective and surjective maps; isomorphisms |
| 1.2 | HyperfiniteLengthCategoriesPartIII §4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 1.2 | ExtractionOfGaussianFlags §1.1 | EGF:58 | yes | Powers, disjoint unions and repetitions of index types; matrices of maps |
| 2.3 | HyperfiniteLengthCategoriesPartIII §1.2 | HLC-III:115 | yes | Signatures |
| 2.3 | HyperfiniteLengthCategoriesPartIII §2.4 | HLC-III:191 | yes | Length categories at a scale |
| 2.3 | HyperfiniteLengthCategoriesPartIII §2.5 | HLC-III:222 | yes | Pins |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.9 | HLC-III:391 | yes | Objects, elements and subobjects |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.10 | HLC-III:414 | yes | Wire maps that descend; binary products |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 2.3 | HyperfiniteLengthCategoriesPartIII §4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 2.3 | HyperfiniteLengthCategoriesPartIII §4.16 | HLC-III:615 | yes | Codiagonal, hyperfinite sums and joins |
| 2.3 | ExtractionOfGaussianFlags §1.1 | EGF:58 | yes | Powers, disjoint unions and repetitions of index types; matrices of maps |
| 2.4 | HyperfiniteLengthCategories §2.5 | HLC:204 | yes | Transfer and the quotation |
| 2.4 | HyperfiniteLengthCategoriesPartII §4.13 | HLC-II:1389 | yes | Telescoping over internal subsets |
| 2.4 | HyperfiniteLengthCategoriesPartIII §0.21 | HLC-III:48 | yes | Isotone and positive valuations with values in an ordered abelian group |
| 2.4 | HyperfiniteLengthCategoriesPartIII §2.7 | HLC-III:278 | yes | Detection, length, rank–nullity and modularity for zones |
| 2.4 | HyperfiniteLengthCategoriesPartIII §2.8 | HLC-III:316 | yes | Leakage of zones |
| 2.4 | HyperfiniteLengthCategoriesPartIII §3.9 | HLC-III:391 | yes | Objects, elements and subobjects |
| 2.4 | HyperfiniteLengthCategoriesPartIII §3.10 | HLC-III:414 | yes | Wire maps that descend; binary products |
| 2.4 | HyperfiniteLengthCategoriesPartIII §3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 2.4 | HyperfiniteLengthCategoriesPartIII §3.14 | HLC-III:522 | yes | Subobjects as objects, quotients, leakage of subobjects |
| 2.4 | HyperfiniteLengthCategoriesPartIII §4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 2.4 | HyperfiniteLengthCategoriesPartIII §4.16 | HLC-III:615 | yes | Codiagonal, hyperfinite sums and joins |
| 2.4 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | CRLF-III:143 | yes | The rank pseudometric |
| 2.5 | HyperfiniteLengthCategoriesPartIII §2.8 | HLC-III:316 | yes | Leakage of zones |
| 2.5 | HyperfiniteLengthCategoriesPartIII §3.9 | HLC-III:391 | yes | Objects, elements and subobjects |
| 2.5 | HyperfiniteLengthCategoriesPartIII §3.10 | HLC-III:414 | yes | Wire maps that descend; binary products |
| 2.5 | HyperfiniteLengthCategoriesPartIII §3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 2.5 | HyperfiniteLengthCategoriesPartIII §3.13 | HLC-III:498 | yes | Injective and surjective maps; isomorphisms |
| 2.5 | HyperfiniteLengthCategoriesPartIII §3.14 | HLC-III:522 | yes | Subobjects as objects, quotients, leakage of subobjects |
| 2.5 | HyperfiniteLengthCategoriesPartIII §4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 2.5 | HyperfiniteLengthCategoriesPartVI §4.14 | HLC-VI:527 | yes | Sectors and induced flags |
| 2.5 | ExtractionOfGaussianFlags §1.1 | EGF:58 | yes | Powers, disjoint unions and repetitions of index types; matrices of maps |
| 2.5 | ExtractionOfGaussianFlags §2.4 | EGF:162 | yes | Stacks |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.2 | HLC-II:697 | yes | The horizon and the scales |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | HLC-II:883 | yes | The residue field and the residue map |
| 2.6 | HyperfiniteLengthCategoriesPartIII §2.6 | HLC-III:251 | yes | Zones and their lattice |
| 2.6 | HyperfiniteLengthCategoriesPartIII §2.7 | HLC-III:278 | yes | Detection, length, rank–nullity and modularity for zones |
| 2.6 | HyperfiniteLengthCategoriesPartIII §3.9 | HLC-III:391 | yes | Objects, elements and subobjects |
| 2.6 | HyperfiniteLengthCategoriesPartIII §3.10 | HLC-III:414 | yes | Wire maps that descend; binary products |
| 2.6 | HyperfiniteLengthCategoriesPartIII §3.11 | HLC-III:435 | yes | Additive relations and graphs |
| 2.6 | HyperfiniteLengthCategoriesPartIII §3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 2.6 | HyperfiniteLengthCategoriesPartIII §3.14 | HLC-III:522 | yes | Subobjects as objects, quotients, leakage of subobjects |
| 2.6 | HyperfiniteLengthCategoriesPartIII §4.17 | HLC-III:644 | yes | Weights and the dimension of a hyperfinite product |
| 2.6 | RestrictionSpacesOfStations §5.19 | RSS:646 | yes | Clause (d), the same grading for every weight; repaired ownership |
| 3.7 | HyperfiniteLengthCategories §3.8 | HLC:340 | yes | The horizon and testable index types |
| 3.7 | HyperfiniteLengthCategories §4.9 | HLC:382 | yes | Spaces, laws, plots, legal elements |
| 3.7 | HyperfiniteLengthCategories §4.11 | HLC:442 | yes | Closure rules of legality |
| 3.7 | HyperfiniteLengthCategories §4.12 | HLC:475 | yes | Packing, quantifiers over testable types, sections, selection |
| 3.7 | HyperfiniteLengthCategoriesPartII §2.6 | HLC-II:883 | yes | The residue field and the residue map |
| 3.7 | HyperfiniteLengthCategoriesPartII §2.7 | HLC-II:955 | yes | Legal residue families; small types |
| 3.7 | HyperfiniteLengthCategoriesPartIII §1.2 | HLC-III:115 | yes | Signatures |
| 3.7 | HyperfiniteLengthCategoriesPartIII §2.4 | HLC-III:191 | yes | Length categories at a scale |
| 3.7 | HyperfiniteLengthCategoriesPartIII §2.6 | HLC-III:251 | yes | Zones and their lattice |
| 3.7 | HyperfiniteLengthCategoriesPartIII §2.7 | HLC-III:278 | yes | Detection, length, rank–nullity and modularity for zones |
| 3.7 | HyperfiniteLengthCategoriesPartIII §3.9 | HLC-III:391 | yes | Objects, elements and subobjects |
| 3.7 | HyperfiniteLengthCategoriesPartIII §3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 3.7 | HyperfiniteLengthCategoriesPartIII §4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 3.7 | HyperfiniteLengthCategoriesPartIII §4.16 | HLC-III:615 | yes | Codiagonal, hyperfinite sums and joins |
| 4.8 | HyperfiniteLengthCategories §2.5 | HLC:204 | yes | Transfer and the quotation |
| 4.8 | HyperfiniteLengthCategories §3.8 | HLC:340 | yes | The horizon and testable index types |
| 4.8 | HyperfiniteLengthCategories §4.10 | HLC:423 | yes | Legality on internal types |
| 4.8 | HyperfiniteLengthCategories §4.11 | HLC:442 | yes | Closure rules of legality |
| 4.8 | HyperfiniteLengthCategoriesPartII §1.2 | HLC-II:697 | yes | The horizon and the scales |
| 4.8 | HyperfiniteLengthCategoriesPartII §2.7 | HLC-II:955 | yes | Legal residue families; small types |
| 4.8 | HyperfiniteLengthCategoriesPartII §4.10 | HLC-II:1150 | yes | Internal finitely supported measures |
| 4.8 | HyperfiniteLengthCategoriesPartII §4.11 | HLC-II:1240 | yes | Residue integrals at a scale |
| 4.8 | HyperfiniteLengthCategoriesPartII §4.12 | HLC-II:1304 | yes | Residue sums and averages at a scale |
| 4.8 | GlobalAndLocalRegistersPartII §1.1 | no roadmap section | no available contract | R01; filed material alone |
| 4.8 | GlobalAndLocalRegistersPartII §1.2 | no roadmap section | no available contract | R01; filed material alone |
| 4.8 | GlobalAndLocalRegistersPartII §1.3 | no roadmap section | no available contract | R01; filed material alone |
| 4.8 | GlobalAndLocalRegistersPartII §2.4 | no roadmap section | no available contract | R01; filed material alone |
| 4.9 | HyperfiniteLengthCategories §2.5 | HLC:204 | yes | Transfer and the quotation |
| 4.9 | HyperfiniteLengthCategoriesPartII §4.12 | HLC-II:1304 | yes | Residue sums and averages at a scale |
| 4.9 | HyperfiniteLengthCategoriesPartIII §3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 4.9 | HyperfiniteLengthCategoriesPartIII §4.15 | HLC-III:580 | yes | Hyperfinite products and meets |
| 4.9 | GlobalAndLocalRegistersPartII §1.1 | no roadmap section | no available contract | R01; filed material alone |
| 4.9 | GlobalAndLocalRegistersPartII §1.2 | no roadmap section | no available contract | R01; filed material alone |
| 4.9 | GlobalAndLocalRegistersPartII §1.3 | no roadmap section | no available contract | R01; filed material alone |
| 4.10 | HyperfiniteLengthCategories §4.11 | HLC:442 | yes | Closure rules of legality |
| 4.10 | HyperfiniteLengthCategoriesPartIII §3.12 | HLC-III:463 | yes | Maps, images and kernels |
| 4.10 | GlobalAndLocalRegistersPartII §1.3 | no roadmap section | no available contract | R01; filed material alone |
| 4.11 | HyperfiniteLengthCategories §2.5 | HLC:204 | yes | Transfer and the quotation |
| 4.11 | GlobalAndLocalRegistersPartII §1.1 | no roadmap section | no available contract | R01; filed material alone |
| 4.11 | GlobalAndLocalRegistersPartII §1.2 | no roadmap section | no available contract | R01; filed material alone |
| 4.11 | GlobalAndLocalRegistersPartII §1.3 | no roadmap section | no available contract | R01; filed material alone |
| 4.11 | GlobalAndLocalRegistersPartII §2.6 | no roadmap section | no available contract | R01; filed material alone |
| 4.12 | HyperfiniteLengthCategoriesPartII §1.2 | HLC-II:697 | yes | The horizon and the scales |
| 4.12 | GlobalAndLocalRegistersPartII §2.4 | no roadmap section | no available contract | R01; filed material alone |
| 5.13 | HyperfiniteLengthCategories §2.5 | HLC:204 | yes | Transfer and the quotation |
| 5.13 | HyperfiniteLengthCategories §3.8 | HLC:340 | yes | The horizon and testable index types |
| 5.13 | HyperfiniteLengthCategoriesPartII §4.12 | HLC-II:1304 | yes | Residue sums and averages at a scale |
| 5.13 | GlobalAndLocalRegistersPartII §2.5 | no roadmap section | no available contract | R01; filed material alone |
| 5.13 | GlobalAndLocalRegistersPartII §4.10 | no roadmap section | no available contract | R01; filed material alone |
| 5.13 | GlobalAndLocalRegistersPartII §4.12 | no roadmap section | no available contract | R01; filed material alone |
| 5.13 | GlobalAndLocalRegistersPartII §4.13 | no roadmap section | no available contract | R01; filed material alone |
| 5.13 | GlobalAndLocalRegistersPartII §5.14 | no roadmap section | no available contract | R01; filed material alone |


Other cited comparisons were also opened: DimensionModulesAndDefinableSubspaces §§1.1, 2.1–2.4, 3.2, 3.4, 4.2, 4.5, 4.6 and 5.1; its Part II (PR 7646) §§10.1–10.2, lines 128 and 154, and §§13.2–13.4, lines 486, 512 and 528; RealisationOfMatrixRankFunctionals (PR 7014) §5.1, line 387; ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 3.3, lines 143 and 266; and ExtractionOfGaussianFlagsPartIV §0.21, line 79 of its board design. These compare finite real-valued calculi, metric completion and valuation quotients with this different internal-category theorem; they do not silently substitute one carrier for another. The comparison locator repaired by C01 follows the same construction to its present id.

The ownership search used the roadmap search/show tools as well as searches of the board and pinned libraries, by constructions rather than only declaration names. There is no copy of this roadmap on main, no other open head modifying it, no dropped supplier id requiring a revision dependency, and no colliding addition id. The three closest-roadmap lists were checked; the main-vocabulary and result/heading lists are empty. The five nonempty-list scopes were read at their supplied open heads: GlobalAndLocalRegisters (PR 9167), RestrictionSpacesOfStations (PR 9131), ObstructionToMixing (PR 9253), RestrictionSpacesOfStationsPartIII (PR 9112) and SamplingFromExpandingNets (PR 9158). Their registers, station plates, cube obstructions and sampling/consensus constructions are different from this plate strictification. The general grading is now assigned to its sole earlier owner. The missing motor-model owner is R01, not a second construction supplied by the base register roadmap.

Overlap check: read GlobalAndLocalRegisters, RestrictionSpacesOfStations, ObstructionToMixing, RestrictionSpacesOfStationsPartIII and SamplingFromExpandingNets; shared internal types, scales, categories and sectors belong to HyperfiniteLengthCategories and Parts II, III and VI; weight grading belongs to RestrictionSpacesOfStations §5.19(d); the motor model is assigned to the unavailable GlobalAndLocalRegistersPartII (R01); no second owner of plate strictification found.

### Downstream use

Downstream use: strictification of every plate, 8 clauses: scales D≤G → HyperfiniteLengthCategoriesPartII §1.2; category/signature/object → HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.9; tight cuts and length → §3.7(a); output category M(H(p)) → GlobalAndLocalRegistersPartII §5.14, unavailable (R01); legal pass → §5.13(b–c) with its unavailable supplier lifting rule; dimension preservation → §5.13(a); meet/image preservation → §5.13(a,c); onto legal probe families → §5.13(c) with GlobalAndLocalRegistersPartII §5.14, unavailable (R01). The source Done.strict has these fields, but the roadmap route lacks their supplier.

Downstream use: identification of tight cuts in any strictification, 6 clauses: lattice of tight cuts → §3.7(a); meets preserved → §3.7(b); modular source length → §3.7(a); modular strictly increasing target dimension → HyperfiniteLengthCategoriesPartIII §2.7; order/equality/join criteria → §0.14(b–d); quotient onto all zones → §0.14(e), §3.7(b)'s onto clause and the singleton probe of HyperfiniteLengthCategories §3.8. The four native lattice signatures elaborate with exactly their displayed ordered-group, modularity and strict-monotonicity binders. This conditional identification is sound independently of the missing construction provider.

Downstream use: the prices of a plate form a motor whose model strictifies it, 7 clauses: alphabet and budget → §4.8 with unavailable GlobalAndLocalRegistersPartII §§1.1–1.3 (R01); solution cuts → §4.9; length loss and price → §4.10; separation and substitutions → §4.11; eleven motor laws → §4.12 with unavailable GlobalAndLocalRegistersPartII §2.4 (R01); generic tickets and exhibition → §5.13(b); model and legal zone representation → unavailable GlobalAndLocalRegistersPartII §5.14 (R01). The docstring accurately says these carriers are absent at the pins; importing a different roadmap's proposed API would not be a valid Lean acceptance test.


For the identification headline the scratch signature check is substantive: it instantiates native Lattice, InfHom, ordered additive Γ and StrictMono, with modularity assumptions on exactly the signatures requiring them. No extra finiteness, topology or separation axiom is needed. A Lean attempt for the other two headlines cannot use their actual carriers at the pins: those absent structures are the definitions the cited suppliers plan, and replacing them by arbitrary predicates would not test the stated theorem.

### Fidelity to the filed text

All 13 numbered sections of the filed text, board issue 42191, were compared clause by clause, including the length-function addition in §10, statuses, citation destinations and quantifier order. The first arithmetic end-goal sentence is retained in the package Summary with its named chain of consumers. No headline is dropped or weakened. R01 concerns the route's unavailable supplier, not a change to the filed theorem or to its proved status.

| filed section, board issue 42191 | package location | disposition |
|---|---|---|
| §1 | §1.1 | reworded; the general scalar/matrix laws and comparison remain |
| §2 | §1.2 | reworded; fallback values and realization remain |
| §3 | §2.3 | reworded; legally supplied spellings remain |
| §4 | §2.4 | reworded; the fixed transferred-order case remains explicitly, beside the added general order formulation |
| §5 | §2.5 | reworded; sector, envelope, presentation and pavilion clauses remain |
| §6 | §2.6 | cited: RestrictionSpacesOfStations §5.19(d) for the general grading and its submodularity case; the same weight, zones and arrow hypotheses; remaining bounds, residue and graph clauses reworded |
| §7 | §3.7 | reworded; full quantifiers, theorem, quotient criterion, dictionary and manuscript comparisons remain; the filed quotient addition follows its current id, ExtractionOfGaussianFlagsPartIV §0.21 |
| §8 | §4.8 | reworded; alphabet, validity, budget and layout remain |
| §9 | §4.9 | reworded; lines, scans, tests, solutions and insertion remain |
| §10, including its supplier addition | §§4.10 and 0.15 | moved/reworded; length-functions theorem is fully stated here with its intended owner, as required for an open supplier |
| §11 | §4.11 | reworded; separated regions, shift, row-map and spread conditions remain |
| §12 | §4.12 | reworded; all eleven laws and total charge convention remain |
| §13 | §5.13 | reworded; enumeration-chosen stores and source exportZone remain as specified instances; proved status remains |


Filed text: 13 sections compared; departures: none.

### Beyond the filed text

The additions are §0.14's general valued-lattice theorem and four native Lean signatures; arbitrary internal strict total orders in §2.4 beside the retained transferred order; arbitrary internal injective store choices in §5.13 beside the retained enumeration choice; and Checks, explicit printed pages and expanded comparisons. The generalizations follow the same finite-order telescoping and entrywise scan identities. The two repaired negative Checks were package additions, not alterations of filed statements. The grading citation carries the filed assertion at its existing owner, with unchanged generality.

### Wording, arrangement, research and scope

For all 15 sampled units, wording and routes were compared with the source locators above. Five further passages were compared: the overview, layer guide, matrix classification, strict-calculus dictionary and Lean module docstring. Source formulas and names recur where forced by the mathematics; no copied explanatory sentence, translated passage, table, figure or list of exercises was found. The four Lean declarations are new formulations, not external declarations copied with their names and binders.

OAI26lib has 17 of the 23 explicit keyed source mentions outside References. It is a formal module tree, not a prose book with a table of contents. Its 21 HX and 13 PlateBuild files were compared with the roadmap's grouping. The chain §1.1→§1.2→§3.7→§4.8→§4.9→§4.10→§4.11→§4.12→§5.13 is forced by the per-section dependencies: actions realize the signature, plates use its powers, sensors encode tight cuts, scans define solution cuts, their lengths define prices, and price identities produce the motor and its strictification. Layer 0 supplies the general lattice and length arguments; Layer 2 groups tools used by this construction and its consumers. No layer is named for a source chapter, and the manuscript's Chapters 7 and 12 are comparisons rather than a planning sequence.

Source independence: 20 passages compared with 4 sources; no copied prose or reused artifact found. Largest share OAI26lib, 17 of 23 keyed mentions outside References; its formal module organization was compared with the layers and their dependencies: the construction order is forced, not an adopted expository order.

Research link: The README and OpenAI (2026), OAI26TSF Definition 12.7 and the flux-zero quotient discussion, connect strictification to the stated Sha and elliptic-L-function programme. OAI26lib ER/HX/Plate.lean and ER/PlateBuild/Done.lean carry this plate theorem; the manuscript's Serre quotient is a comparison.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers OAI26lib's formal plate, motor and strictification theory and its unrefereed publication, personal-mathematics and importance tests. The subject is algebra and ordered lattices; the lowest layer uses native Mathlib carriers. OAI26TSF and OAI26BSD identify themselves as OpenAI 2026 preprints, and the cited arithmetic application supplies the research connection.

## Not verifiable

- GlobalAndLocalRegistersPartII has filed content but no available roadmap sections providing the consumed contracts; R01 records this. Its formal-source counterpart is readable, so this is not a missing-source request.
- The external OpenAI formal project was read at its pinned source commit, not rebuilt. Its bodies and type binders were inspected; the build claim here is for this package against the pinned Mathlib and Tau Ceti.
- Later consumer implementations and the complete proofs of the arithmetic end goals were not rebuilt or certified by this review. Their descriptions establish the stated downstream purpose.
- No cited source text or sampled printed locator was inaccessible. No missing-reference request remains. Automatic checks set aside as false positives: none; the successful checks' coverage limitation is stated above rather than treating them as proof of absent supplier contracts.

## Source issues

- **Error** in Loc10 at Proposition 2, printed p. 3: the source says a real sequence with supremum p must converge to p from below; it should be that the infimum of its distances to p is zero; affects the proof. The sequence 0,1,0,1,… has supremum 1 without convergence. Definition 3 and the targets here are unaffected.

## For the human reviewers

- R01 re-raises the sole finding left as not actionable: GlobalAndLocalRegistersPartII has only filed and triage material, while `packages/VerticalFluxReduction/README.md`, line 488, requires its model theorem. Coordinating the missing supplier's intake and order needs a maintainer.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9405f48b2eb1214ea1cfbfc7aeb0c14c38a3c016", "job": "REV-PKG-VerticalFluxReduction~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
