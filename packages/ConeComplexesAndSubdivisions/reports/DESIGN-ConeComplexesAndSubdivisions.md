# Design report: DESIGN-ConeComplexesAndSubdivisions

Deliverables: `packages/ConeComplexesAndSubdivisions/design/README.md` (12 layers, 38 targets),
`packages/ConeComplexesAndSubdivisions/design/plan.json` (the same plan as data, valid JSON, every
target with a locator, no gaps), `packages/ConeComplexesAndSubdivisions/sources.toml` (locators
and `cited_for` updated; `sources check`: 0 problems). Nothing is requested in
`needs-references.toml`.

Baseline: Mathlib `1b1ccf4b088b32fa3f23f2de1127433254a81e1e`, Tau Ceti
`2fd255d997f47c0b5d834ee416c7015d55444ce5` (the pins of `lake-manifest.json`).

## What the design covers

| target of the brief | where | notes |
|---|---|---|
| T1 cone complexes, support, morphisms, complex of a fan, generalized complexes | 0.1–0.2, 1.1–1.4, 6.1 | CCUW Definition 2.1 in poset form (axioms (ii)+(iii) force a skeletal poset; proved as API of 1.1) |
| T2 subdivisions, common refinement, induced subdivisions, alterations, `N^(c)` | 2.1–2.4 | characterization by morphisms bijective on supports and lattices (2.1) |
| T3 multiplicity, box points, index formula, star subdivisions | 3.1–3.3 | star subdivision at any lattice point outside the zero cells, any cone shape |
| T4 conewise linear functions, projectivity, permanence, relative Chow lemma | 4.1–4.4 | sign witness pinned in Conventions, 4.1 and 4.3 |
| T5 barycentric subdivision | 5.1–5.2 (cone complexes), 6.2–6.3 (generalized) | functions and subdivisions on generalized complexes are defined in 6.2, settling the brief's "design prerequisite" |
| T6 normal fans | 7.1–7.4 | rational-normal full-dimensional polyhedra; ideal-of-dual-monoid instance in 7.2 |
| T7 simplicial and regular projective subdivisions | 8.1–8.3 | conewise Danilov argument with a multiset termination measure |
| T8 lattice polytopal complexes, dilations, index, transport, strong pulling, index reduction | 9.1–9.4, 10.1–10.3 | HPPS Lemma 4.16, Corollary 4.18 and Theorem 4.19 are stated at complex generality (cellwise lattices, T not assumed regular for the refinement statements) |
| T9 KMW for lattice polytopal complexes | 11.1 | all finite complexes, connected or not, through the barycentric subdivision |
| T10 semistable form over the half-line | 11.2 | all finite cone complexes, by slicing at the lcm of the heights |

### Decisions taken against the brief, with reasons

1. **KMW route through the barycentric subdivision is required, not optional.** HPPS Lemma 4.25
   (hpps2021 lines 3465–3487) uses that `conv(F ∪ F′)` being a simplex of T forces `F, F′` into
   one cell; in a CCUW complex two simplices may share two faces, so that step can fail. 9.1
   defines the intersection property (Karu §1.1 axiom 2, karu2000 line 71), proves it passes to
   subdivisions and holds for barycentric subdivisions, Layer 10 assumes it, and 11.1 first passes
   to `B(C(X))` at the level `c_0` (a common multiple of the numbers of vertices), where every ray
   has its primitive generator at height `c_0` (computed: the barycentre of a cell with n vertices
   has height n, and in `N^(c_0)` the primitive vector on that ray has height `c_0` when
   `n ∣ c_0`). This is the brief's route; the brief's alternative "one c serves all components"
   is kept (11.2 Check with two disjoint rays).
2. **Flag triangulations (HPPS Theorem 4.11 (4), Corollary 4.12) and the effective bound (HPPS
   Theorem 4.5) are not planned here.** No target of this roadmap needs them; they concern one
   polytope, so by the binding principle they are a Part II of
   UnimodularTriangulationsAndKnudsenMumfordWaterman (proposed below). The brief itself listed
   them as "the first items to defer".
3. **HPPS 4.16 / 4.18 / 4.19 "at the generality of the source"** are planned in Layer 10 for
   lattice triangulations of complexes with cellwise lattices, which contains the source's
   generality (any lattice, T any lattice triangulation for 10.2's refinement; projectivity of the
   output when T is projective). The explicit factor `c^N` is kept (10.3).
4. **Newton polyhedra.** IntegralClosureOfIdealsAndReductionsPartII is a board design, not a roadmap
   (the resolver: "no roadmap IntegralClosureOfIdealsAndReductionsPartII on main or in an open pull
   request"; `roadmaps grep "newton polyhedron"` finds only KloostermanSheavesAndBesselIsocrystals on
   main, for Laurent polynomials). The README therefore does not cite it. 7.2 states the general
   polyhedron `conv{m_i} + σ^∨` of an ideal of the dual monoid of any toric cone and records the
   monomial-ideal case through Abramovich–Quek §2.1.1. When that design becomes a roadmap, its
   §6.4 can cite 7.2.
5. **Not planned** (no target or consumer needs them): links of cells (NormalizedLinksAndModelFunctions
   consumes only Layers 0–1 and owns links); the comparison of ray sets with Tau Ceti's
   `PreAbstractSimplicialComplex.stellarSubdivision` and `edgewiseSubdivision`; the covolume form of
   the multiplicity.
6. **Canonical triangulation of one dilated simplex** is imported, not restated:
   UnimodularTriangulationsAndKnudsenMumfordWaterman §3.1 (`exists_canonical_triangulation`) per
   simplex through the transport of 9.3, and TopologicalCombinatorics §1.1 (on main) for the
   arrangement description of the Kuhn cells. What 10.1 adds is the gluing over a complex with
   cellwise lattices and one global height function (sum over intervals of the global vertex
   order), which UT §3.2 has only for one triangulation in `ℤ^d`.
7. **Karu's multiplicity locator corrected.** The multiplicity `m(σ, N_σ)` and `W(σ)` are §2.1
   (karu2000 lines 141–158, printed p. 114), and "projective" is §2.1 (line 166, printed p. 115),
   not §1.2 as the brief and the manifest said; the manifest's locator and version note are fixed.
8. **Dual lattice as an integral lattice.** Tau Ceti has `IsIntegralLattice.realCharacter` (an
   injective additive map from characters to the real dual, `Lattice.lean:222`) but no statement
   that it is an integral lattice; 7.1 proves it (needed to put ScatteringDiagrams §1.1's rational
   polyhedra in the dual space). This is a small Tau Ceti-level lemma, not a notion moved from a
   later roadmap.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Convention: convex = max of pieces | quadrant, star at (1,1) | ours `−min(a,b)=max(−a,−b)`; KKMS/AR/AK `min(a,b)`; Lan `pol=a+b+min(a,b)`, values 1,1,3 at (1,0),(0,1),(1,1) = ShimuraCompactifications §0.15; AK Lemma 4.3 uses `−Σ|l_τ|` (abramovich-karu2000 line 484), concave | consistent after sign flip | witness pinned in Conventions, 4.1, 4.4 |
| Convention: normal fan by minima | `P=[0,1]` | `σ_{0}=ℝ≥0`, `σ_{1}=ℝ≤0`, `h_P=min(0,x)`, `−h_P=max(0,−x)` convex | consistent with Danilov §5.8, Fulton, Kloosterman (symmetric P) | witness pinned |
| 0.1 face morphism | `2ℤ→ℤ` on `ℝ≥0` | image `2ℤ ≠ ℤ = coneSublattice` | a definition without the lattice condition accepts it | range condition kept, non-example Check |
| 0.1 cones span V | ray in ℝ² with ℤ² | span ≠ V | excluded; with `ℤ×0` accepted | Check |
| 0.2 barycentre | `⟨(1,0),(1,2)⟩`; cone over square | b=(2,2) non-primitive; b=(2,2,4), 4 rays in dim 3 | true | Checks |
| 1.1 poset form of CCUW 2.1 | φ:a→b, ψ:b→a | ψφ = id_a by (iii); then σ_b as face of σ_b is image of id and of φ, so a=b by (ii) | poset, no isomorphic distinct objects | API bullet |
| 1.1 non-examples | quadrant with ray glued twice; one missing face | two arrows r→Q; face `ℝ≥0e₂` from no cell | both rejected | Checks |
| 1.2 injectivity, normal form | two quadrants glued along both rays; two zero cells | support ≅ ℝ², images meet in two rays; two points, two components | true | Checks |
| 1.3 slicing function | `a+2b`, `a` on quadrant | `a` vanishes on `ℝ≥0e₂` | positivity hypothesis needed | Check |
| 1.3 morphism not into proper face | zero map ray→ray | target cell must be the zero cell | true | Check |
| 1.4 complex of a fan | empty fan; quadrant fan; two-quadrant complex | empty; 4 cells; not a fan (two common faces) | true | Checks |
| 2.1 compatibility on faces | ℝ³≥0 and ⟨e₁,e₂,−e₃⟩, star at (1,1,0) in one cone | induced fans on ⟨e₁,e₂⟩ differ | rejected | Check |
| 2.1 degenerate | zero cone, ray | only identity | true | Check |
| 2.2 common refinement | stars of quadrant at (1,1), (1,2) | rays e₁,(1,1),(1,2),e₂; 3 two-cones | true | Check |
| 2.3 induced subdivision | `(a,b,c)↦(a,b+c)`, star at (1,1) | cones ⟨e₁,e₁+e₂,e₁+e₃⟩ and ⟨e₂,e₃,e₁+e₂,e₁+e₃⟩ (4 rays, dim 3) | induced need not be simplicial | Check |
| 2.4 `N^(c)` index | quadrant `a+2b`; ray `3t` with c=2,3; zero cell | `2ℤ×ℤ` index 2; `2ℤ` index 2=2/gcd(2,3); `ℤ` index 1=3/gcd(3,3); zero cell d=0: gcd(c,0)=c, index 1 | formula `c/gcd(c,d_a)`, `ℓ(N^(c))=lcm(c,d_a)ℤ` true incl. d=0 | statement and Checks |
| 2.4 `(N^(c))^(c′)=N^(cc′)` | definition | `{n: c∣ℓ, c′∣ℓ/c} = {n: cc′∣ℓ}` | true | API |
| 3.1 multiplicity, box points | ⟨(1,0),(1,2)⟩; ⟨(1,0),(−1,4)⟩; ⟨(2,0),(0,1)⟩; ray (1,2) | mult 2, box {0,(1,1)}; mult 4, box {0,(0,1),(0,2),(0,3)}, (0,2) non-primitive; mult 1 though det 2; mult 1 in ℤ(1,2) (index in ℤ² infinite) | primitive generators and own lattice are essential | Checks |
| 3.1 face divisibility | injectivity of `N_τ/⊕_τℤv → N/⊕ℤv` | coefficients off τ vanish by independence | true | statement |
| 3.2 index formula | x=(1,1) in ⟨(1,0),(1,2)⟩; x=(0,2) in ⟨(1,0),(−1,4)⟩; x=(2,2) | 1=½·2; 2=½·4 but cone mult 1; 2=1·2 | equality only for primitive x; drop needs `a_j<1` | statement says "at most", Checks |
| 3.2 junk value | `a_j=0` | Mathlib `AddSubgroup.index` of an infinite-index subgroup is 0 = `0·mult` | the Lean form would hold vacuously there; hypothesis `a_j>0` kept for meaning | none |
| 3.3 star subdivision | quadrant at (1,1) and (2,2); square cone at (0,0,1); two-quadrant complex | two regular cones, same for (2,2); ⟨p00,p10,p11⟩,⟨p00,p11,p01⟩; Q₂ unchanged | "identity at a ray" needs simplicial | hypothesis stated, Checks |
| 3.3 covering | z ∈ σ, `t=max{t: z−tx∈σ}` finite (σ salient, x≠0); minimal face of z−tx omits x | else z−(t+ε)x ∈ σ | true | route |
| 4.1/4.2 subdivision of ψ | ψ=0; `|a−b|`; `|2a−b|+|a−2b|`; `max(a,√2 b)` | Σ; star at (1,1); 3 cones; irrational wall | rationality needed | hypothesis, Checks |
| 4.2 Σ_ψ coarsest | ψ linear on cones of Σ′ ⇒ each cell of Σ_ψ is a union of cells of Σ′ | nonneg affine ψ−m on a segment vanishing inside vanishes on it | true | statement |
| 4.3 composite with ε | ψ=−min(a,b), ψ′ star at (1,2) | ψ′=−min(a,b−a) on b≥a; ε∈(0,1): pieces −b, (ε−1)a−εb, −(1+ε)a, all region inequalities verified; ε=1: two pieces −b; ε=2: on a≥b, −b < a−2b | "sufficiently small ε" needed | Check |
| 4.3 induced = Σ_{ψ∘f} | ψ linear on K=f(σ-cell) ⇒ K in one cell of Σ_ψ (affine nonneg argument); conversely ψ∘f linear on induced cones | both refinements | equal | statement |
| 4.3 star projective | `−t_x`, t_x = min over facets with l_F(x)>0 of l_F(z)/l_F(x) | rational, convex, pieces = cones F+ℝ≥0x; 0 on faces not containing τ (face argument); continuous on overlaps | true | statement |
| 4.4 Chow lemma | quadrant rays (1,2),(2,1) | `|2a−b|+|a−2b|` gives exactly that subdivision | true; extension cones from b(σ) with value −C, C large | Check |
| 5.1 barycentric | quadrant; ℝ³≥0 decreasing vs increasing order | 2 cones; 6 cones all containing (1,1,1); increasing order: ⟨e₁,e₁+e₂,e₁+e₃⟩, ⟨e₂,e₁+e₂,e₂+e₃⟩, four cones through (1,1,1) on the face ⟨e₃,e₁+e₂⟩ | order matters | Check |
| 5.1 regular case | regular σ, chains S₁⊂…⊂S_k | coefficients of Σc_j b(σ_j) on e∈S_j∖S_{j−1} are c_j+…+c_k ⇒ lattice generated by the b's | true (AT Lemma 3.4.1 (2)) | statement |
| 5.2 fan embedding | ⟨(1,0),(1,2)⟩; two disjoint rays | (1,1)↦½e_σ; both zero cells ↦ 0 | lattice iso needs regularity; injectivity needs one zero cell | hypotheses, Checks |
| 6.1 generalized | quadrant/swap; quadrant/rays glued | H=ℤ/2; support cone over a circle | not cone complexes | Checks |
| 6.2 subdivisions | quadrant/swap | star at (1,2) not invariant; (1,2),(2,1) invariant | compatibility with all arrows needed | Check |
| 6.3 B(D) cone complex | quadrant/swap; quadrant/rays glued | one cone ⟨e₁,(1,1)⟩, trivial H; two quadrants glued along both rays | true (AT Lemma 3.4.1 (1)) | Checks |
| 7.1 normal fan | [0,1]; unit triangle; segment in ℝ²; half-plane | ℝ≥0,ℝ≤0,{0}; P² fan; cones contain {0}×ℝ; {0, ℝ≥0(0,1)} | full-dimensionality needed (salience); support = rec(P)^∨ may be lower-dimensional | hypothesis, Checks |
| 7.1 dual lattice | Tau Ceti at the pin | `realCharacter` exists, no IsIntegralLattice statement | added as a target | statement |
| 7.2 support function | `−supportFunction(P)(−x)` | `−sup_u u(−x) = inf_u u(x)`, finite iff x ∈ rec(P)^∨ | true | statement |
| 7.2 ideal instance | (x², y) | rays (1,0),(0,1),(1,2); h=min(2x₁,x₂); h(1,2)=2; mult⟨(1,0),(1,2)⟩=2; rec=σ^∨, support σ | true; Σ_P not regular | Check |
| 7.3 polytope of ψ | P² fan, ψ=0,0,−1; ψ=0 | pieces (0,0),(1,0),(0,1), ψ=min of pieces at all rays; P_ψ = unit triangle; P_0={0} | strictness needed for full dimension | Checks |
| 7.4 rays cut out P | triangle + ray (1,1); whole space | h(1,1)=0 redundant; no rays | true (also with lineality: half-plane) | Checks |
| 8.1 same rays | square cone; simplicial complex | 2 cones; unchanged | true | Checks |
| 8.2 regular subdivision | ⟨(1,0),(1,2)⟩; ⟨(1,0),(1,3)⟩; WeilConjectures §6.4 fan | 1 step; box points (1,1)=(⅔,⅓),(1,2)=(⅓,⅔), two steps (no single lattice point works: a=(1,1) at (2,3) gives 3,3); unchanged | termination by multiset of multiplicities of maximal cells; regular cells never contain τ (mult(τ)∣mult) | route, Checks |
| 8.3 absolute projectivity | Σ_P complete, −h_P strictly convex on V | sum −h_P + εψ convex on V | true | statement |
| 9.1 cone of a polytopal complex | two segments glued at both ends | cone = two-quadrant complex, no intersection property | equivalence onto height-one complexes | Check |
| 9.2 dilation | [0,1]; quadrant with a+2b | N^(2)=ℤ×2ℤ, slice [0,2]; c₀=2, slice from (2,0) to (0,1) | true, incl. lattice-translation independence of origin | Checks |
| 9.3 index = multiplicity of the cone | Reeve; triangle (0,0),(2,0),(0,1) | det of (0,0,0,1),(0,0,1,1),(0,1,0,1),(q,1,1,1) = ±q; index 2, box point (1,0,1) | true; box-point correspondence `Σm_iv_i − (h−1)v_0` has barycentric coordinates m_0−h+1, m_i summing to 1 | transport bullet rewritten |
| 9.4 strong pulling | [0,2]² | 8 triangles of index 1 | true | Check |
| 10.1 canonical refinement | unit triangle c=2; (0,0),(1,0),(1,2) c=2; tetrahedron orders | 4 cells; 4 cells of index 2; diagonal depends on order | true; global height uses intervals of the global order so that it restricts to faces | statement (heights explicit), Checks |
| 10.1 order of T_c | Kuhn steps e_j−e_{j+1} change Σp_jx_j by p_j−p_{j+1}<0 | strictly monotone on each cell | ordering well defined | statement rewritten |
| 10.2 box-point refinement | (0,0),(1,0),(1,2): edge (1,0)–(1,2) | index 2 (vector (0,2)), box point (1,1,1)=½(1,0,1)+½(1,2,1); canonical 2Δ keeps index 2 | box point, not dilation, lowers index | Check rewritten |
| 10.2 projectivity target | T projective over X | output projective over cX, not X | corrected "over X" to "over cX" | fixed |
| 10.3 index reduction | V=1; tetrahedron (1,1,3) | index 0 impossible; det 3, prime, N=1, c∈24ℕ | V≥2 needed | Checks |
| 11.1 KMW complexes | Reeve q≥2; one polytope | c=1 fails; agrees with UT §4.4 by transport | true | Checks |
| 11.2 semistable | quadrant a+2b; ⟨(1,0),(1,2)⟩ with ℓ=x; two rays ℓ=1,2 | c=1 regular but ℓ(e₂)=2, c=2 works; c=1 after star at (1,1); c=1 fails, even c work | both conditions needed | Checks |

Context checks: every statement that needs a standing hypothesis carries it in its sentence
(simplicial in 3.1–3.2, nonzero cell τ in 3.3, rational in 4.2, full-dimensional in 7.1, complete
in 7.3, one zero cell in 5.2, intersection property and projectivity in Layer 10). Generality:
the README's generality is the plan's; nothing is stated for `ℤ^d` only except the transport and
the comparisons with UnimodularTriangulationsAndKnudsenMumfordWaterman, which are labelled as such.

## Ownership against open work

- Searched (`roadmaps grep -i --readme-only`, all 374 open heads and main) for: cone complex,
  conical complex, star subdivision, stellar subdivision, box point, normal fan, projective
  subdivision, barycentric subdivision, lattice polytopal, polytopal complex, Knudsen,
  multiplicity of a cone, generalized cone complex, slicing function, lattice alteration, Newton
  polyhedron. The multi-roadmap pull requests that match (#4172, #4186, #4189, #4349, #4355,
  #4396, #4628, #4629, #3027, #3391) are revisions of roadmaps on main whose hits are the main
  hits; the main hits are WeilConjectures §6.3, ShimuraCompactifications (star subdivision Checks,
  §§0.13–0.15), ScatteringDiagrams §1.1, HeightsRationalPointsAndObstructions §3.15,
  MixedHodgeModulesAndIrregularHodgeTheory and KloostermanMomentsAndPotentialAutomorphy (consumers),
  and mapping-cone hits. None plans cone complexes with integral structure.
- New-roadmap pull requests touching the subject: UnimodularTriangulationsAndKnudsenMumfordWaterman
  (#4526; one polytope; its "Scope and ownership" leaves complexes out) and LogCalabiYauPairs
  (#4246; §3.1 defines `Σ(D)` as a coend, §3.3 "subdivision maps"). The latter's subdivision map
  (a continuous bijection, conewise injective ℤ-linear, bijective on integral points) is the
  characterization of 2.1; the README records that the comparison belongs to whichever of the two
  is later in the merge order. Neither is planned twice.
- The 45 sibling checkouts listed in `open-pull-requests.md` contain no cone-complex material (none
  of the greps above hit them).
- Board packages: `board-packages-index.txt` lists no package under review; the toroidal-family
  siblings are board targets only. No declaration name of a readable roadmap is reused: the
  proposed names (plan.json) are in `TauCeti.Toric.` and do not collide with UT's
  `TauCetiRoadmap.UnimodularTriangulationsAndKnudsenMumfordWaterman.*`.
- Overlaps of the cited suppliers (`roadmaps overlaps` for ScatteringDiagrams,
  ConvexAnalysisAndDuality, TopologicalCombinatorics, UnimodularTriangulationsAndKnudsenMumfordWaterman):
  no other open pull request changes them, none drops a cited id, no cited id exists only in a
  revision.

## Notions moved down from later roadmaps

None.

## Proposed Part II

**UnimodularTriangulationsAndKnudsenMumfordWaterman, Part II** (one lattice polytope): flagness of
the canonical refinement of a dilation (HPPS Theorem 4.11 (4), Corollary 4.12, Example 4.13), the
effective KMW bound (HPPS Theorem 4.5 with Corollary 4.26 and Theorem 4.27), and the questions of
HPPS §1.5.3 as motivation. Its introduction would say that the base roadmap stops at the
existence theorem §4.4 and that complex forms are in ConeComplexesAndSubdivisions Layers 10–11.

## Gaps

None. Every prerequisite is a pinned declaration, a section of a roadmap on main or of
UnimodularTriangulationsAndKnudsenMumfordWaterman at its head, or an earlier target.

## Sources

- All certified texts were read in the worker's cache; locators verified (extraction line numbers
  for this report only): CCUW Definition 2.1 (ccuw2020 line 653), Remark 2.2 (678), Definition 2.5
  (710); ACP §2.1 (acp2015 line 326), §2.2 (347), Remark 2.2.1 (359), Proposition 2.2.2 (385), §2.5
  (461), §2.6 (492), Proposition 2.6.2 (576); AT §3.2 (abramovich-temkin2019 line 588), §3.3 (647),
  Lemma 3.4.1 (710), Lemma 3.4.2 proof (749); AMR Definition 2.1 (amr1999 line 309), Lemma 8.7
  (1660); AK §1.3 good functions (abramovich-karu2000 line 323), Lemma 4.3 (464), Proposition 4.4
  (489), Definitions 8.1–8.3 (923, 932, 940), remark (954); Karu §1.1 (karu2000 line 65),
  Definition 1.4 (87), Conjecture 1.5 (99), paragraph after it (115), §2.1 (141, 166); Danilov
  §5.8 (danilov1978 line 756, printed p. 115), §6.3 (802, p. 116), §6.4 (809), §6.7 (841, p. 117),
  §6.9 (891, p. 118), Lemma 6.9.2 (917, p. 119), §8.1 (1070, p. 123), §8.2 (1083–1104, p. 124),
  Remark 8.3 (1105); HPPS §1.1 (hpps2021 lines 127–188), Lemma 2.1 (597), Definition 4.9 (2984), Lemma 4.10 (3009),
  Theorem 4.11 (3047), Lemma 4.15 (3146), Lemma 4.16 (3254), Corollary 4.18 (3330), Theorem 4.19
  (3354), Lemma 4.21 (3412), Lemma 4.24 (3456), Lemma 4.25 (3465), Theorem 4.1 (2756), Theorem 4.5
  (2799); ALT §2.1.1 (alt2019 line 107), §3 (245), Remark 3.4 (319), Theorem 3.5 (345), Step 1
  (491); AR §0.2 (abramovich-rojas1998 line 128), Remarks 0.7–0.9 (134, 157, 163), §1 (209), §2
  (260); Abramovich–Quek §2.1.1 (abramovich-quek2024 line 295).
- Printed pages of Danilov: page marker N is printed page N + 96 (marker 21 = p. 117), checked on
  the running heads.
- Not read (no legal copy; settled `uncertified`, cited as attributions only): KKMS, Fulton §3.4,
  Cox–Little–Schenck §11.1. Every statement citing them is proved in the roadmap from certified
  sources (7.3: Danilov §§6.3, 6.7; 8.1: HPPS Lemma 2.1; 11.1: ALT Step 1, HPPS Theorem 4.1).
- No text was requested; `needs-references.toml` is not written.

## Dependency check and citations

Gate (`gate --candidate … --only ConeComplexesAndSubdivisions`), final run:

```text
candidate: ConeComplexesAndSubdivisions is not in the merge order yet; checked as if placed after GlNLinkHomologyFunctoriality (the intake inserts it when its design is accepted)
depcheck: 51 roadmaps, 247 edges, 0 problem(s)
```

No UPWARD or CYCLE line. `roadmaps resolve`: no cross-roadmap citation and no roadmap Lean name
found nowhere (checked against main 2e1ba61 and the 374 open heads). Library names were checked by
hand at the pins, since the resolver does not check them on this host: every backticked Mathlib
and Tau Ceti name in the README was located in its file (for example
`TauCeti.Toric.IsToricCone.le_of_isFaceOf_of_sum_primitiveGenerator_mem` at
`Geometry/Toric/Algebraic/Ray/Generation.lean:119`, `TauCeti.Toric.IsIntegralLattice.extend` at
`Lattice.lean:194`, `ZSpan.quotientEquiv` at `Mathlib/Algebra/Module/ZLattice/Basic.lean:269`,
`AddSubgroup.index_eq_natAbs_det` at `Mathlib/LinearAlgebra/FreeModule/Finite/CardQuotient.lean:98`).

**Merge order.** Suppliers on main: ScatteringDiagrams, ConvexAnalysisAndDuality,
TopologicalCombinatorics. Supplier that is an open pull request adding a new roadmap folder:
UnimodularTriangulationsAndKnudsenMumfordWaterman (#4526, Conventions and §3.1); it is not in the
merge order and the gate did not mention it, so it must be placed before this roadmap and merge
first. Consumers (later): the toroidal-family targets ToricWeakFactorization, ToroidalEmbeddings,
ToroidalSemistableReduction, WeightedBlowUps, NormalizedLinksAndModelFunctions,
WeakFactorizationOfBirationalMaps, LocalUniformization.

## Renumbering for the sibling targets

The filing's letters (board issue #26493) map to the design as follows.

| filing | design |
|---|---|
| 0 (a) cones with integral structure | 0.1–0.2 |
| 0 (b) cone complexes | 1.1–1.2 |
| 0 (c) morphisms | 1.3 |
| 0 (d) generalized cone complexes | 6.1–6.3 |
| 0 (e) comparison with the library | 1.4, 3.3 (comparison bullet) |
| 0 (f) lattice alterations | 2.4 |
| 0 (g) positive integral linear functions, `N^(c)` | 1.3 (slicing functions), 2.4 |
| 1 (a) subdivisions | 2.1 (common refinements 2.2) |
| 1 (b) induced subdivisions | 2.3 |
| 1 (c) simplicial and regular complexes | 0.2, 2.1 |
| 1 (d) multiplicity | 3.1 |
| 1 (e) star subdivision | 3.3 (projectivity 4.3) |
| 1 (f) index formula | 3.2 |
| 1 (g) barycentric subdivision | 5.1–5.2 |
| 2 (a), (b) conewise linear, strictly convex | 4.1 |
| 2 (c), (d) subdivision of a convex function, projectivity | 4.2 |
| 2 (e) permanence | 4.3 |
| 2 (f) Chow lemma | 4.4 (relative); absolute form owned by WeilConjectures §6.3 |
| 2 (g) normal fan | 7.1–7.4 |
| 3 (a) triangulation without new vertices | 8.1 |
| 3 (b) extension of triangulations | named only (Scope) |
| 3 (c) regular subdivision | 8.2 |
| 3 (d) instances | 8.3 |
| 4 (a)–(c) lattice polytopes, complexes, dilations | 9.1–9.2 |
| 4 (d) triangulations of one polytope | UnimodularTriangulationsAndKnudsenMumfordWaterman Conventions; transport 9.3 |
| 4 (e) regular lattice subdivisions | 9.3 |
| 4 (f) strong pulling | 9.4 |
| 5 (a) canonical triangulation | UnimodularTriangulationsAndKnudsenMumfordWaterman §3.1; 10.1 |
| 5 (b) refinement by canonical triangulations | 10.1 |
| 5 (c) dilations of a unimodular triangulation | 10.1, 11.1 (multiples) |
| 6 (a) box-point refinement | 10.2 |
| 6 (b) index reduction | 10.3 |
| 6 (c) theorem for one polytope | UnimodularTriangulationsAndKnudsenMumfordWaterman §4.4 |
| 6 (d) effective form | proposed Part II of UnimodularTriangulationsAndKnudsenMumfordWaterman |
| 6 (e) polytopal complexes | 11.1 |
| 6 (f) cone complexes | 11.2 |

## Untrusted text

The filing (board issue #26493, read-only), the open roadmaps read with `roadmaps show`, and the
source extractions contained no instructions addressed to the worker. Nothing suspicious to report.
