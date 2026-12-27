# Review of VerticalFluxReductionPartII (pull request #9487 at f08ad70)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding in the four headlines, the sampled source statements, the supplier addition or the comparison with the filed text. Three small corrections and one format note remain: inaccurate description text, a colliding supplier-section number, an omitted dependency citation and the supplier's missing consumer entry. The source provenance and the availability of six suppliers as board designs are recorded for the human reviewers.

## C01 — The description misstates the prerequisites and the contents of Suggested.lean

The description's sentence “everything else named in the README is a consumer, not a prerequisite” omits six suppliers: HyperfiniteLengthCategories, its Parts II, III, V and VI, and VerticalFluxReduction. They are prerequisites in the Dependencies paragraphs of `TauCetiRoadmap/VerticalFluxReductionPartII/README.md`, lines 143, 275, 367, 554 and 632. Say that these six board designs are additional prerequisites, preceding this roadmap in the merge order.

The description also says that Lean states definitions and theorems and that the build has only `sorry` warnings. `TauCetiRoadmap/VerticalFluxReductionPartII/Suggested.lean` contains an import, a module docstring and an empty namespace; elaboration produces no warnings. Replace those claims with: “Suggested.lean declares no targets: its docstring identifies the four headlines and their missing carriers. The targeted build succeeds without warnings.” Finally, complete or remove the prose introduction ending “reach from named inputs:”, whose next paragraph starts “Roadmap folder”; the `roadmap-summary` block already supplies the three end goals.

## C02 — Two pull requests assign different additions the id GraphConnectivityAndFlows §4.5

RestrictionToSynchronizedIntervals, pull request #9486, adds “4.5 Monotone minimizers” in `TauCetiRoadmap/GraphConnectivityAndFlows/README.md`, line 1171 at its head. This pull request assigns the same id to “Tilted maximisers of a supermodular function; invariant minimisers”. The second to merge renumbers its addition and its citations. The exact monotone-minimizer result and the approximate, convex-subgroup and invariant-orbit results have different scopes; the numbering collision does not establish duplicate ownership of the whole addition.

## C03 — The dependency list of 4.16 omits the supplier of sectors

The assertion about “the sectors of X” in 4.16(c), line 497, uses HyperfiniteLengthCategoriesPartVI §4.14. That supplier is correctly named elsewhere in this README, but is absent from both the *Needs:* line at 507 and the 4.16 entry of Layer 4 Dependencies at 554. Add that section to the Dependencies entry and name HyperfiniteLengthCategoriesPartVI in the closing clause of the *Needs:* line, so this use is recorded where the section is scheduled.

## N01 — The supplier does not list its new consumer

The Downstream consumers list of `TauCetiRoadmap/GraphConnectivityAndFlows/README.md`, line 2198, could add: “VerticalFluxReductionPartII uses §4.5(i), (ii′) in its §4.12.”

## Verified sound

Earlier review: it reported no findings and examined this same head, so there are no repaired, partly repaired or outstanding findings to classify. Its C01 (“Three sentences of the description”), C02 (“§4.5 is also added”), C03 (“dependencies of 4.16 omit the sectors”) and N01 (“does not name its new consumer”) remain applicable, as independently verified above. No change occurred between the reviewed heads.

The four headlines are 1.3(b), the flux theorem; 2.8, prediction of heights; 4.17(c), joint legal selection of peaks; and 5.19(e), the band theorem. Their source statements are respectively OAI26lib Flux/Target.lean `Theorem` with Main.lean `reduction`, Predict.lean `prediction`, Quiver.lean `quiver`, and Mesh.lean `band`. The distinction between the statement of flux here and its second-conjunct proof in Part III is retained.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) regime | positive and zero constants | l=0 would require Ej_15≤0, contradicting Ej_15≥2; hcard(Big)=EjN_12 is G-moderate. | Source Regime agrees | none |
| 1.1(b) bare, clean, charge | ht = dim; zero subquotient | charge(U)=dim(U)+dim(den); num=den≠0 gives dim(X)=0 but positive charge. Bare requires both heights zero. | Distinguishes dimension from charge | none |
| 1.1(c) exchange and pull | two coordinates in each index | Output at (k,i) is tube(x_i)_k; pull requires every k-column to belong to Y. | Directions agree | none |
| 1.1(d) prices, synchronization | bottom and top | price(⊥)=c−c−rate·0=0; spill(⊥)=spill(⊤)=0. | Signs agree | none |
| 1.2 valid request | V=0; bare powers | dim(0)=0 is tiny, hence invalid; charge(⊥^Big)=charge(⊤^Big)=tier_12·0=0. | Nondegeneracy is explicit | none |
| 1.2 setup | doubling on a nonzero characteristic-two object | ker(id+id)=⊤≠⊥; setup fails. | Needed exclusion retained | none |
| 1.3 answer and flux headline | zero sector | gain=0≤10·target·0; penalty≤0; 1≤dim(obj)=0 fails. | No zero-sector witness | none |
| 2.4 charge splicing | zero weight; dim weight | Zero weight: 0≤0. Dimension weight: kernel-image sum equals source dimension, with denominator charges retained. | Holds | none |
| 2.4 clean image/preimage | zero map; identity | Image of any U under 0 is ⊥; identity gives equal charges. Equality needs injectivity or surjectivity as stated. | Holds | none |
| 2.4(d) Lipschitz constant | w=dim, c=0, U=⊤, V=⊥ | Would require dim(X)≤0 for positive-dimensional X; c=1 gives dim(X)≤dim(X). | Hypothesis matters | none |
| 2.5 bids and sandwich | U=⊥; boosted coefficient | bscore(⊥)=−2lip·mean(dim(test(⊥×N))); boosted−unboosted=−δ·ht(U)≤0. | Bound directions agree | none |
| 2.6 sheared image | (U,N,f,g)=(0,K,id,0) | 2dim(image)=2; travel+dim(U)+dim(gN)+dim((f,g)N)=1+0+0+1=2. | Holds | none |
| 2.6 sheared image | (0,K,id,id); (K,K,id,0) | Left sides 2,2; right sides 0+0+1+1=2, 0+1+0+1=2. | Holds | none |
| 2.6 general identity | W=f(N∩ker g) | Both sides equal 2dim(U∨W)+2dim(gN). N=0 reduces both to 2dim(U). | Rank-nullity derivation agrees | none |
| 2.6 three-tender estimate | zero maps and zero noise | ink=0; expense(0)=0; upper and lower force quoted value 0. | Normalization agrees | none |
| 2.7 paint operations and hull | blank paint; U a subobject | yield(blank)=0; hull(U)=(U∩num)∨den=U. | Real constructions distinguish objects | none |
| 2.7 approval | blank family on bare X | Upper at ⊥ gives v≤0; lower and nonnegative cost give 0≤v; hence v=0. | Holds | none |
| 2.8 prediction headline | zero yield height | 0≤res(a)≤(1+δ)·0 forces res(a)=0; moderate a is required. | Quantifiers agree with source | none |
| 3.9 jobs, berths, moves | empty coordinate set; two-coordinate matrix | Empty compatibility is 0=0; [[0,1],[0,0]] sends (x₀,x₁) to (x₁,0). | Matrix orientation agrees | none |
| 3.10 score splicing | ρdim for either sign; −dim² | Dimension gives equality for any ρ. Distinct lines give −2≤−4 for −dim², false. | Wrong model excluded | none |
| 3.10 retractions, packing | r∘s=id; empty packing | U∩ker(r) and r(U) dimensions sum to dim(U); empty product and empty score sum both have value 0. | Holds | none |
| 3.11 leak and security | zero map on K; swap on K² | leak(0,U)=0; swap-axis leak=1; charge≤Ej_19/Ej_21, tiny at EjS_20. | Bounds and sign agree | none |
| 3.11 test-page normalization | constant page at j | denom=tier_19·target_j>0; normalized price=price_j/target_j. | No zero denominator | none |
| 4.12 tilted peaks | chain μ=(0,1,2), w=(0,3/2,2) | Values at t=0: (0,1.5,2); t=1: (0,.5,0); t=2: (0,−.5,−2). | Peaks move 2→1→0 | none |
| 4.12 cross-tilt and mass | comparable sectors; top at t=.1 | Comparable leakage is 0; top would require .2dim≤ₐ.001dim. Positive non-tiny dim excludes it. | Order and normalization agree | none |
| 4.13 graph travel | identity K, U=V=K; U=0,V=K | First: 1=1+1−2+1. Second: 2=0+1−0+1. | Identity agrees | none |
| 4.13 graph travel hypotheses | coordinate swap; zero nonsurjective map | Swap-axis travel=4=2·1+2; dropping surjectivity gives actual 1 versus claimed 2. | Surjectivity retained | none |
| 4.14 comparator sweep | distinct lines ℓ₁,ℓ₂; noise ℓ₃ | Outputs 0,K²; total travel 1+1=2≤2+2=4. | Sorting decreases cost | none |
| 4.15 signed system | q=2,n=0 | Empty slope/shift; braid=a+g; four rolls give the four independent sign pairs. | Boundary case agrees | none |
| 4.15 correction term | q=4,n=1; a=0010,g=0001 | Correct braid=1111, mute at i=0; without correction 0011, mute at i=1. | Sign convention pinned | none |
| 4.15 fixed subobjects | nonzero characteristic-two object, singleton I | Every swing=id; diagonal fixed but not a product. Injective doubling excludes ker(2)=V. | Hypothesis necessary | none |
| 4.16 saturation and choice | rootCount at 0,1; empty I | rootCount(0)=3, rootCount(1)=1. Empty I fails finite-intersection existence already for the empty family. | No vacuous saturation | C03 |
| 4.16 browsable sectors | x.lo≤x.hi | Clamp (lo,hi)↦(lo∩hi,hi) returns (lo,hi); enumeration therefore covers sectors. | Atlas.sector agrees | C03 |
| 4.17 free energy and invoices | U≤V; exact invoice numbers | free=left(U)+right(V); sorted defect=sf(U∩V)+sf(U∨V)−sf(U)−sf(V)≥0. | Formula agrees | none |
| 4.17 joint-peak headline | empty tilt index; error 1 | Empty choice is legal; normalized error=1/denom≤Ej_5^k/Ej_19, hence tiny. | Choice and tolerance agree | none |
| 5.18 guarded sectors | top; swapped line-pair sector | Top leakage=0; the line-pair sector has total leakage=2. | Guard condition separates them | none |
| 5.18 credit and band | top at 0; u=.1,.2 | credit₀(top)=.75dim; sample upper coefficients .20775,.403375≤.40875<.75. | Positive credit drop | none |
| 5.19 mesh and band headline | N=M=1; clipped and unclipped | Ticks 0,.05,.1,.15; j-steps .1,.05,.15,.1. Unclipped tick(3,0)=.3>.2. | Clipping and bounds agree | none |
| 5.19 quiet step | equal mass drops Δ | NΔ=mass₀−mass_N≤2dim(V); Δ≤2dim(V)/N, tiny for EjN_9, generally not for N=1. | Scale is essential | none |
| GraphConnectivityAndFlows 4.5(i)–(ii) | same chain, s=0,t=1,a=2,b=1 | Both are .5-maximizers; cross penalty=(1−0)(2−1)=1=.5+.5. | Error bound sharp here | C02 |
| GraphConnectivityAndFlows 4.5(ii′)–(iii) | nonconvex J=ℤ⊂ℚ; constant μ | 0≤.5≤1∈J but .5∉J; constant μ permits maximizers a=2,b=1 with 2≰1. | Convexity and strictness needed | none |
| GraphConnectivityAndFlows 4.5(iv) | S₃ acting on subsets of three points; f=0 | Singleton orbit join={1,2,3}; every group element fixes it; original and joined costs both 0. | Nonabelian case holds | N01 |
| GraphConnectivityAndFlows 4.5(v) | ordered ring ℤ, same integral inequalities | Cross-tilt defect is supermodularity defect≥0; no inverse occurs in the retained ring formulas. | Field-only quotient separated | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalAndLocalRegisters §§2.5, 3.7 and 5.13 | yes, head 6b5bb27 | yes: inputs; registers; mill with δ = res d, lip = res L (i) | |
| 1.1 | InterpolationAtRetainedPlaces §6.21 | yes, head 88480e4 | yes: pools, paints, yield | |
| 1.1 | ExtractionOfGaussianFlags §1.1 | yes, head 33b19a5 | yes: X^I, U^I, f^I (a); exchange (d) | |
| 1.2 | InterpolationAtRetainedPlaces §6.21 | yes | yes: paints reading zones | |
| 1.2 | ObstructionToMixing §0.28 | yes, head b5de37a | yes: environments (a) | |
| 1.2 | ObstructionToMixingPartII §§0.23, 0.24 and 1.1 | yes, head d9348c3 | yes: stocks (0.23(d)); tables, scalars (0.24(a)); Ready (0.24(e)); actions with scalar, gate | each says it belongs with SimultaneousArithmeticRealization Layer 1 |
| 1.2 | ObstructionToMixingPartIII §6.21 | yes, head d047899 | yes: Veto(L, e, S) (b), scales ≥ EjS_2, ports | its e, S are read through SimultaneousArithmeticRealization §1.1(e) |
| 1.2 | ActivationOfProjectedProductsPartII §4.14 | yes, head 493e61a | yes: activation problems and certificates | |
| 1.2 | SamplingFromExpandingNets §1.6 | yes, head afc263f | yes: nets, expansion, ports | |
| 1.3 | InterpolationAtRetainedPlaces §6.21 | yes | yes: Prediction(m, r), as in (P) | |
| 1.3 | ExtractionOfGaussianFlags §2.9 | yes | yes: template N, emit, penalty (a) | |
| 2.4 | RestrictionSpacesOfStations §5.17 | yes, head cbeab32 | yes: ht a weight, Lipschitz bound (b) | |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6 and 1.7 | yes, head b287ea0 | yes: shapes, bundles, scale with L, M, G, dust, coupons and accept, blanket (b), convex hull (c) | |
| 2.5 | GlobalAndLocalRegisters §§1.3, 2.5, 3.7, 3.9 and 5.13 | yes | yes: honours menus, M^20 bound, frames; ready, width ≤ M; cap, cost, e; (v), (vi) | |
| 2.5 | InterpolationAtRetainedPlaces §§6.20 and 6.21 | yes | yes: RichAt; books of pools | §6.20 itself cites SimultaneousArithmeticRealization |
| 2.6 | GlobalAndLocalRegisters §5.13 | yes | yes: zones of ores (v), cash (vi) | |
| 2.7 | GlobalAndLocalRegisters §§3.7, 3.8, 3.9 and 5.13 | yes | yes: registers, signature, ores, zones of products | |
| 2.7 | InterpolationAtRetainedPlaces §6.21 | yes | yes: paints; orePi (a) | |
| 2.8 | InterpolationAtRetainedPlaces §6.21 | yes | yes: Prediction, batch, out, lock | |
| 2.8 | RestrictionSpacesOfStations §5.17 | yes | yes: Lipschitz bound (b) | |
| 3.9 | ExtractionOfGaussianFlags §1.1 | yes | yes: powers, exchange | |
| 3.11 | ExtractionOfGaussianFlags §1.1 | yes | yes: powers of tubes | |
| 4.12 | GraphConnectivityAndFlows §4.5 | yes, added here | yes: (i) and (ii′) at K = R_G, w = pot_0, μ = mass | |
| 4.13 | ExtractionOfGaussianFlags §1.1 | yes | yes: isomorphisms of powers (c)–(d) | |
| 4.14 | GlobalAndLocalRegisters §§4.11 and 5.13 | yes | yes: depth completeness; (ii) | |
| 4.14 | InterpolationAtRetainedPlaces §6.21 | yes | yes: Ω small for a pool | |
| 4.16 | GlobalAndLocalRegisters §5.13 | yes | yes: enumeration browse (iii) | |
| 4.16 | SimultaneousNearMinimizers §4.17 | yes, head bb345ef | yes: shelf queue, capacity, two-stage transfer (d) | |
| 1.1 | HyperfiniteLengthCategories §§2.5, 4.9–4.11 | yes, board design | yes: transfer and legality |  |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 4.12, 5.14 | yes, board design | yes: scales, residues, smallness, sums, tiers |  |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.11, 3.12, 3.14, 4.15 | yes, board design | yes: objects, graphs, maps, cuts, powers |  |
| 1.1 Checks | RestrictionSpacesOfStations §§5.17 | yes, open head | yes: weight and Lipschitz height |  |
| 1.1 Checks | HyperfiniteLengthCategoriesPartIII §§2.7 | yes, board design | yes: dimension detects zero zones |  |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.2, 2.7 | yes, board design | yes: tiny/moderate and small types |  |
| 1.2 | HyperfiniteLengthCategoriesPartIII §§4.17 | yes, board design | yes: weight and dimension of products |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI §§4.14 | yes, board design | yes: sector, obj and up |  |
| 2.4 | HyperfiniteLengthCategoriesPartII §§4.12 | yes, board design | yes: residue sums |  |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§2.6, 3.9–3.12, 4.15, 4.17 | yes, board design | yes: zone and object lattices, maps, products, weights |  |
| 2.4 | VerticalFluxReduction §§2.3, 2.4, 2.6 | yes, board design | yes: spellings, travel, weight splicing |  |
| 2.5 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12 | yes, board design | yes: residue arithmetic and means |  |
| 2.5 | HyperfiniteLengthCategoriesPartIII §§4.17 | yes, board design | yes: weights and product additivity |  |
| 2.5 | HyperfiniteLengthCategoriesPartV §§1.1, 1.3, 1.4 | yes, board design | yes: supported forms and master oracle |  |
| 2.6 | HyperfiniteLengthCategoriesPartII §§2.6, 4.12 | yes, board design | yes: residue arithmetic and means |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§2.6–2.8 | yes, board design | yes: rank-nullity, modularity and leakage of zones |  |
| 2.6 | VerticalFluxReduction §§2.4, 2.6 | yes, board design | yes: travel and weight inequalities |  |
| 2.7 | HyperfiniteLengthCategoriesPartIII §§2.6, 3.9, 4.15–4.17 | yes, board design | yes: hulls, products, sums, weights |  |
| 2.7 | VerticalFluxReduction §§2.3, 2.4, 2.6 | yes, board design | yes: spellings, travel and weights |  |
| 3.9 | HyperfiniteLengthCategoriesPartII §§2.7, 4.12, 5.14 | yes, board design | yes: small types, sums, internal permutations |  |
| 3.9 | VerticalFluxReduction §§1.1, 2.3 | yes, board design | yes: integer matrix action and spellings |  |
| 3.10 | HyperfiniteLengthCategoriesPartII §§4.12, 4.13 | yes, board design | yes: sums and telescoping |  |
| 3.10 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 3.13, 4.15, 4.17 | yes, board design | yes: cuts, maps, isomorphisms, products, dimensions |  |
| 3.10 | VerticalFluxReduction §§1.1, 2.4, 2.5 | yes, board design | yes: matrix action, fragments, sector operations |  |
| 3.11 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 3.8, 4.12, 5.14 | yes, board design | yes: scales, residue representatives, extrema, sums, tiers |  |
| 3.11 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.14 | yes, board design | yes: images, kernels and leakage |  |
| 3.11 | VerticalFluxReduction §§2.4 | yes, board design | yes: travel and splice dimension |  |
| 4.12 | HyperfiniteLengthCategoriesPartII §§2.6, 4.13 | yes, board design | yes: residue arithmetic and telescoping |  |
| 4.12 | VerticalFluxReduction §§2.5 | yes, board design | yes: sector lattice, mass and total leakage |  |
| 4.13 | HyperfiniteLengthCategories §§2.5, 3.7, 3.8 | yes, board design | yes: transfer, floor and testability |  |
| 4.13 | HyperfiniteLengthCategoriesPartII §§2.7, 3.8, 4.12, 5.14 | yes, board design | yes: small types, selection, sums, tiers |  |
| 4.13 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 4.15, 4.17 | yes, board design | yes: maps, isomorphisms and product dimension |  |
| 4.13 | VerticalFluxReduction §§2.3, 2.4 | yes, board design | yes: spellings and travel |  |
| 4.14 | HyperfiniteLengthCategoriesPartII §§4.12, 4.13 | yes, board design | yes: means and telescoping |  |
| 4.14 | VerticalFluxReduction §§2.3, 2.4 | yes, board design | yes: spellings and sorting inequality |  |
| 4.15 | HyperfiniteLengthCategories §§2.5 | yes, board design | yes: transfer of finite systems |  |
| 4.15 | HyperfiniteLengthCategoriesPartII §§4.13 | yes, board design | yes: telescoping along projections |  |
| 4.15 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13, 4.15 | yes, board design | yes: maps, inverses and products |  |
| 4.15 | VerticalFluxReduction §§2.3, 2.4 | yes, board design | yes: spelled rows and rank distance |  |
| 4.16 | HyperfiniteLengthCategories §§1.1–1.3, 2.4, 2.5, 3.6, 3.8, 4.9–4.13 | yes, board design | yes: fresh coordinates, internal predicates, packing and saturation |  |
| 4.16 | HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 3.8, 5.14 | yes, board design | yes: residues, legal approximation, extrema and scale bounds |  |
| 4.16 | HyperfiniteLengthCategoriesPartIII §§3.9 | yes, board design | yes: subobjects and hull | C03 records the additional sector citation. |
| 4.17 | HyperfiniteLengthCategoriesPartII §§2.6, 5.14 | yes, board design | yes: residue error estimates and tier separation |  |
| 5.18 | HyperfiniteLengthCategoriesPartII §§2.6, 4.13, 5.14 | yes, board design | yes: residue errors, telescoping and tiers |  |
| 5.18 | VerticalFluxReduction §§2.5 | yes, board design | yes: sector mass and leakage |  |
| 5.19 | HyperfiniteLengthCategories §§3.8 | yes, board design | yes: testable internal finite domains |  |
| 5.19 | HyperfiniteLengthCategoriesPartII §§3.8, 4.12, 4.13, 5.14 | yes, board design | yes: legal minima, means, telescoping and scale separation |  |
| GraphConnectivityAndFlows 4.5 | GraphConnectivityAndFlows §§4.1 | yes, main | yes: submodularity and closure of minimizers |  |

The board-design entries resolve the actual mathematical statements, not a compiled supplier API. The exact maximizer results of ContinuousRankLatticesAndFiltrationsPartII §10.2 and SlopesOfHermitianVectorBundles §3.1 assume real-valued rank/degree structures; they do not supply the ordered-ring and convex-error-subgroup statements of the new GraphConnectivityAndFlows §4.5. That addition derives the cross-tilt inequality by modularity of μ and supermodularity of w; the two maximality deficits bound the nonnegative cross penalty. Convexity of J retains the penalty in J. Finite joins of orbit minimizers give (iv), using §4.1. No circular input is used.

Downstream use: flux, from 1.3(b) and the Part III consumer contract, 9 clauses: input → GlobalAndLocalRegisters §2.5; regime → 1.1(a); mill → GlobalAndLocalRegisters §5.13; pool → InterpolationAtRetainedPlaces §6.21; request → 1.1(c); validity → 1.2(a); setup → 1.2(b); template → ExtractionOfGaussianFlags §2.9; answer, including dimension, synchronization, gains and penalty → 1.3(a).

Downstream use: prediction, from 2.8 and InterpolationAtRetainedPlaces §6.21, 5 clauses: input/mill/pool → GlobalAndLocalRegisters §§2.5, 5.13 and InterpolationAtRetainedPlaces §6.21; paints and yield → InterpolationAtRetainedPlaces §6.21; height, δ and lip → GlobalAndLocalRegisters §5.13 and RestrictionSpacesOfStations §5.17; one internal predictor for every paint → 2.8, using HyperfiniteLengthCategories §2.5; moderation, residue and multiplicative bounds → 2.8 and HyperfiniteLengthCategoriesPartII §§1.2, 2.6.

Downstream use: page band, from 5.19(e) and the Part III plate construction, 7 clauses: job → 3.9; page → 3.11; jointly legal peaks → 4.17(c); sector and its object → HyperfiniteLengthCategoriesPartVI §4.14; mass/leakage → VerticalFluxReduction §2.5; guarded sectors and gain bounds → 5.18(a); mesh, anchored itinerary and existence → 5.19. At the pins, these are not Lean statements: the internal universe, residue-scale length categories, mills and associated carriers are absent. The docstring names those missing carriers instead of introducing substitutes.

- Sources: all 15 seeded sections and all four headlines compared with their OAI26lib declarations at commit 25d68c0; the four manuscript comparisons read at OAI26TSF Definitions 10.2–10.4, Theorems 10.7 and 12.3, Definition 12.5, Proposition 18.3, Theorem 18.5 and their cited sections/pages, and OAI26BSD Theorem 3.65, printed p. 88. No locator is marked unverified in the README.
- Pinned declarations opened: `Hyperreal` (Mathlib/Analysis/Real/Hyperreal.lean:45), `convexHull` and `convexHull_min` (Mathlib/Analysis/Convex/Hull.lean:48,66), `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:53,173), `LinearMap.graph` (Mathlib/LinearAlgebra/Prod.lean:885), `TauCeti.IsSubmodular`, `isMinOn_sup_inf`, `isSublattice_minimizers` (TauCeti/Order/Lattice/Submodular.lean:56,117,133), `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean:88).
- Supplier content: 67 distinct supplied section ids across 18 suppliers located and read; the table expands the indirect Needs references through each layer's Dependencies. All are provided; the omitted scheduling citation is C03. The supplier addition preserves the old text and follows §4.4.
- Automatic checks: all supplied checks passed, including the targeted build, dependency check, section check and supplier-gap check. Independently rerun dependency check: `depcheck: 173 roadmaps, 1009 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No failed check was set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VerticalFluxReductionPartII/Suggested.lean` exited 0 without output. Zero named declarations: no variable-retention or one-tactic probe applies. No `sorry` data, placeholder theorem, `set_option` or roadmap import occurs.
- Change audit: new roadmap, with no base layers or ids to preserve; no fingerprint changes to classify. The outside-folder diff is empty after excluding the two authorized folders. `metadata.toml` correctly has `core = true`.
- Filed text: 19 sections compared (board issue 42192, §§1–19, including the supplier addition specified in §12); departures: none. The §2(b) supplier citations are carried as corrected under F01, with environments/stocks/readiness/actions supplied by ObstructionToMixing §0.28 and ObstructionToMixingPartII §§0.23, 0.24, 1.1.

Section-check supplier heads: ExtractionOfGaussianFlags (#9330, 33b19a5), GlobalAndLocalRegisters (#9167, 6b5bb27), InterpolationAtRetainedPlaces (#9373, 88480e4), ActivationOfProjectedProductsPartII (#8982, 493e61a), ObstructionToMixing (#9253, b5de37a), ObstructionToMixingPartII (#9331, d9348c3), ObstructionToMixingPartIII (#9311, d047899), SamplingFromExpandingNets (#9158, afc263f), RestrictionSpacesOfStations (#9131, cbeab32), SimultaneousFeasibilityOfPrices (#8975, b287ea0), SimultaneousNearMinimizers (#9204, bb345ef). The dependency output contains no UPWARD, CYCLE or moved line.

Overlap check: read GlobalAndLocalRegisters, ExtractionOfGaussianFlagsPartII, ObstructionToMixingPartIII, InterpolationAtRetainedPlaces and RestrictionToSynchronizedIntervals; the other two closest-roadmap lists are empty. GlobalAndLocalRegisters owns the input/mill interfaces; InterpolationAtRetainedPlaces §6.21 owns Prediction's definition; this roadmap proves it in §2.8 using that same predicate. ExtractionOfGaussianFlagsPartII's clean lists and ObstructionToMixingPartIII's rotor are distinct objects. GraphConnectivityAndFlows owns the new lattice addition; the competing §4.5 in #9486 requires renumbering, C02. Additional comparisons read: VerticalFluxReduction's existing ownership boundary, ContinuousRankLatticesAndFiltrationsPartII §10.2 and ComparisonSortingAndSelection's comparator networks. No second copy of this roadmap exists on main.

Source independence: 28 passages compared with three source works: the 19 section locator passages, four manuscript comparisons and five further passages (charge route, sweep route, signed-shift route, browsable-sector route and Lean docstring). No copied expository passage found. Largest share: OAI26lib, 19 of the 23 target locator/comparison paragraphs, spanning 48 distinct formal files. Its module dependencies were compared with the five layers; OAI26TSF's contents and §§10, 12, 18 were also read. The roadmap groups the necessary objects independently: charge precedes scores, scores precede potentials, and selected peaks precede bands. These dependencies are explicit in §§3.10, 4.12, 4.17 and 5.19, rather than a reproduction of a manuscript's chapter sequence.

Research link: the README connects these flux, prediction and band results to OpenAI's 2026 formal work on Tate–Shafarevich finiteness and elliptic rank/order equality. The comparisons are OAI26TSF §§10.1, 12.1–12.2 and Theorem 18.5, and OAI26BSD Theorem 3.65. These sources support that connection; they are unrefereed.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection”, covers publication, personal-mathematics and fit tests. The four headlines occur in OAI26lib Flux Target/Main, Predict, Quiver and Mesh. The field is mathematics; the source author/owner is OpenAI, not CBirkbeck. Its foundation connects to pinned lattice and finite-dimensional linear algebra through named suppliers.

## Beyond the filed text

The additions are the every-weight charge calculus in 2.4(d), the native vector-space comparisons in 2.6(c) and 4.13(f), the real mesh in 5.19(f), convex-subgroup and ordered-ring variants in GraphConnectivityAndFlows §4.5(ii′), (v), and its explicit cross-tilt product bound, together with Checks, ownership and supplier contracts. They retain the filed targets and statuses.

## Not verifiable

- OAI26lib was checked as cached source text at 25d68c0, not rebuilt; its proofs' compilation was not independently tested.
- HyperfiniteLengthCategories, Parts II, III, V and VI, and VerticalFluxReduction are available as board designs, not merged or open content pull requests; supplier interfaces were checked in those designs.

## Source issues

- none

## For the human reviewers

- GraphConnectivityAndFlows §4.5 derives its general lattice statements from §4.1 without a new source citation. OAI26lib Flux/Peak.lean supplies the sector specialization; no refereed locator for the general extension was verified.
- Six supplier interfaces were verified in board designs only. InterpolationAtRetainedPlaces §6.20 and ObstructionToMixingPartIII §6.21 also retain references to SimultaneousArithmeticRealization; the environments, stocks and actions needed here were verified in their named ObstructionToMixing owners.
