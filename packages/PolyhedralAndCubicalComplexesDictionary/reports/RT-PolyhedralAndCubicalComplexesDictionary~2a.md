<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34871#issuecomment-7727504319 -->
Red team round 2 pass a (claude) of f0c559a

Verdict: accepted

**Source independence:** 21 passages compared with 7 sources (HW08, Lea13, LW24, Lin25, Mun25, LR24, Hat02), none shared beyond phrases the mathematics forces (longest run 8 words, the clause on actions on an n-dimensional CAT(0) cube complex, Mun25 line 62–63); largest share HW08, 29 of 131 source mentions; contents compared with HW08: independent, Layers 6–9 do not follow HW08 §§2–4, and the order cells, complexes, links, curvature, hyperplanes, specialness is forced by the Needs lines of 2.1, 5.1, 7.1, 8.2 and 9.3; Bridson–Haefliger could not be read.

**Research link:** The dictionary fixes the vocabulary in which Lafont–Ruffoni (2024), Linton (2025), Louder–Wilton (2024), Jaikin-Zapirain–Linton (2025), Munro (2025), Marques–Neves (2017), Zhou (2020) and Okun–Schreve (2024) state their theorems; it proves none of them. Rests on the README summary and consumer table, and on the definitions read in those sources.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction and two format notes, none blocking. The whole README (1530 lines),
the whole `Suggested.lean` (42 lines, no declaration) and the supplier addition
`additions/two-cell-attachments.md` (64 lines) were read line by line. Every earlier remark is
repaired at this head, and no repair introduced an error. The second full pass recomputed every
Check and every stated identity and found none false.

Source independence: 21 passages compared with 7 sources (HW08, Lea13, LW24, Lin25, Mun25, LR24, Hat02), none shared beyond phrases the mathematics forces (longest run 8 words, the clause on actions on an n-dimensional CAT(0) cube complex, Mun25 line 62–63); largest share HW08, 29 of 131 source mentions; contents compared with HW08: independent, Layers 6–9 do not follow HW08 §§2–4, and the order cells, complexes, links, curvature, hyperplanes, specialness is forced by the Needs lines of 2.1, 5.1, 7.1, 8.2 and 9.3; Bridson–Haefliger could not be read.

Research link: The dictionary fixes the vocabulary in which Lafont–Ruffoni (2024), Linton (2025), Louder–Wilton (2024), Jaikin-Zapirain–Linton (2025), Munro (2025), Marques–Neves (2017), Zhou (2020) and Okun–Schreve (2024) state their theorems; it proves none of them. Rests on the README summary and consumer table, and on the definitions read in those sources.

## Findings

None.

## Earlier remarks, verified at this head

| earlier remark | status | witness at this head |
|---|---|---|
| 1a/C01, 1b/N05: LR24's definition of special is for cubical complexes | repaired | 9.3, line 1227: "LR24, p. 2, takes this as its definition, for cubical complexes"; 9.4, lines 1264–1269, says LR24's form is through compact special cubical complexes and that the comparison passes through cubical subdivision, not treated. LR24 lines 88–91 say exactly this. |
| 1a/C02: the cited declaration gives a loop in the 1-skeleton, not an edge loop | repaired | 3.3, line 450: "homotopic to a loop in the 1-skeleton"; `TauCeti.exists_path_homotopic_skeletonLT` has `0 < n` and returns a path in the skeleton. |
| 1a/N01: two Checks look ahead to 9.2 | repaired | 7.2 Check, lines 924–928, now uses 4.1 and `TauCeti.simplyConnectedSpace_prod_iff` (an iff at the pin, so non-simple-connectivity of a factor passes to the product); 4.1 Check says "(9.2, below)", and the Layer 4 Dependencies, lines 612–614, say that Check alone looks ahead. No cycle: 9.2 needs 4.1, and 4.1's statements do not use 9.2. |
| 1a/N02: `Dilation` missing from the Needs of 1.1 | repaired | 1.1 Needs, line 110; also `TauCeti.SerreGraph.Hom` in 6.2 (line 782), 2.1 in 5.2 (line 684), 4.1 in 9.4 (line 1270). |
| 1a/N03: wording on Bridson–Haefliger | repaired | References, lines 1528–1530. |
| 1a/N04, 1b/C03: no Lean file for the addition | settled as disputed; the reason holds | The supplier's `Suggested.lean` states headlines of its Layers 4–8 only (its first section comment is for Layer 4 material, none for Layer 1), so its Layer 1 sections carry no signatures and the addition needs none. Not re-raised. |
| 1b/C01: A-special does not include nonpositive curvature | repaired | Conventions, lines 81–84; HW08 Definition 3.2 (HW08 line 408) asks only for a simple complex. |
| 1b/C02: indexing of X(j) against MN17 and Zho20 | repaired | 4.2, lines 575–578. Recomputed below (k = 0 and k = 1). |
| 1b/C04: Tau Ceti's finite polyhedral complexes may have unbounded cells | repaired | Scope, lines 1375–1377; the structure's docstring at the pin says "allowing unbounded cells and lineality". |
| 1b/N01–N04: locators of 3.4, 4.1, 1.1; the folded edge | repaired | Line 470 ("pp. 4 and 6–7"; the full-subcomplex sentence is at HW08 line 255, printed p. 7); lines 514–515 and 527 (HW08 Lemma 3.5 at line 459, printed p. 11); line 98; line 260 (the flip fixes 1/2 and pairs t with 1 − t). |

## C01 — The degree of a combinatorial map in 6.2 is a sum that need not be finite

In 6.2 (line 779) the degree of f is "the sum of the d_φ", over all faces φ of X. A Tau Ceti
polygonal complex may have infinitely many faces, and then the sum is not a natural number; LW24,
Definition 2.13 (LW24 line 369), writes the same sum for its 2-complexes, where the face set is
finite. An implementer has to choose a type for the degree and the text does not say which. Either
say that the degree is defined when X has finitely many faces, or that it is taken in ℕ∞. No Check
or statement of the roadmap uses the degree of a map with infinitely many faces (the one use, the
Check of degree 2 at lines 807–808, has one face).

## N01 — The manifest records a paper the README does not cite

`sources.toml` has an entry `LW25` (Li–Wang) whose locator field says that the whole paper was
searched and holds no cubical complex; the README cites it nowhere and its References do not list
it. Drop the entry at the port, or leave it as a record of the search; nothing depends on it.

## N02 — Local finiteness and finiteness in 2.1 depend on the index family

2.1 (lines 231–232) defines "finite" and "locally finite" through the index type Λ, so an edge
indexed by infinitely many identified copies of itself is neither, although its space is a segment.
4.1 (lines 542–545) already says, for the low-dimensional comparison, that statements are up to the
choice of the index family; one clause in 2.1 saying the same of these two notions would help. A
wording suggestion only.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes, at its open head | yes | `Rescaled c X`, metric c·d for c > 0, the identification a dilation of ratio c |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 3.1 | yes, at its open head | yes | `AngleSphere n` a metric space for every n; S⁰ two points at distance π, which 1.1 uses for M_κ⁰ |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes, on main | yes | `hyperboloid`, `hyperbolicDist`, "d is a metric on ℍⁿ", comparison with the Riemannian distance |
| 2.2 (Checks) | LengthSpacesAndPointedLimitsDictionary 4.2 | yes | yes | its Checks have the two vertices at distance 0 and the ray of edges 2^(−n) |
| 3.1 | LengthSpacesAndPointedLimitsDictionary 4.1, 4.2 | yes | yes | flat piecewise Riemannian metrics from edge lengths; the length pseudometric d_g |
| 9.2 | AlgebraicTopology §1.7 | the addition of this package; 1.7 is the next free id of its Layer 1 on main (units 1.1–1.6), and the supplier's README cites no "§1.7" | yes | kernel = normal closure for any X, and the wedge-of-circles presentation |
| AlgebraicTopology §1.7 (addition) | AlgebraicTopology §1.3, §1.4, §1.5 | yes, on main | yes | based presentation of a cover (§1.3), the two-open theorem with `TauCeti.ker_vanKampenLift` (§1.4), the wedge-of-circles free-group equivalence (§1.5) |

Named in prose only, as comparisons or non-owners, each opened and found as described:
CATZeroSpaces (its "Not treated here" excludes CAT(κ) for κ ≠ 0; no Cartan–Hadamard theorem in it),
GeometricTopology 7.4, ClassifyingSpaces Layer 2, ConeComplexesAndSubdivisions 9.1,
CombinatorialHeegaardFloer 4.1, ReductiveGroups Layer 11, CoarseGeometryOfGroupsDictionary (later
in the merge order, named only as the place of hyperbolicity and geometric actions, not consumed).

Dependency check, as run:

```
depcheck: 29 roadmaps, 119 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

## The supplier addition (AlgebraicTopology §1.7)

It belongs to that roadmap and layer (van Kampen and its group-presentation corollaries; §1.4
already announces "group-presentation corollaries" without stating this one), is stated for an
arbitrary space and arbitrary index type, and is not stated in the supplier, in another roadmap,
in Mathlib or in Tau Ceti: the pin has `TauCeti.TwoCellAttachment.surjective_map_incl` and
`map_incl_fromPath` (both with no hypothesis on X or ι) but no kernel statement, and
`TauCeti.PresentationComplex.fundamentalGroupMulEquiv` only for its own attaching loops. Its form
matches the layer's units (a `###` heading, `*Needs:*` first, Checks after), it carries no record
line and no gap, and its two Hatcher locators are those of this roadmap's 9.2. Every Tau Ceti name
on its Needs line exists at the pin (`TauCeti.WedgeSum.lift` in `TauCeti/Topology/WedgeSum.lean`,
`TauCeti.classifyingSpace` and `TauCeti.classifyingSpaceFundamentalGroupMulEquiv` under
`TauCeti/AlgebraicTopology/ClassifyingSpace/`). The second route is sound: the composite from the
presented group to π₁(Y) to the presented group fixes the generators, so the first map is
injective. `additions.json` names the layer heading as the supplier writes it.

## The adversarial pass: values computed

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, commutator and loop order | loop s, t, s⁻¹, t⁻¹ with `mul_def` (p * q is q then p) | class t⁻¹s⁻¹ts; (ts)⁻¹·(t s t⁻¹ s⁻¹)·(ts) = t⁻¹s⁻¹ts | agree | none |
| 1.1 dilation and diameter | κ = 1 → 4; n = 0, κ = 1, 0, −1 | ratio √(1/4) = 1/2, π/2 ↦ π/4; two points at π, one point, one point | agree | none |
| 1.2 cells | octant; e₁, −e₁; three points on a great circle; right triangle | 3 + 3 + 1 = 7 faces; d(c,e₁) + d(c,−e₁) = π so no ball of radius π/2; an arc with 2 vertices; isometries preserving 1, 1, √2: 2 | agree | none |
| 2.1 (a), (b), strictness | one-square torus; folded edge; two triangles on two edges; redundant index | (a) holds, 1/2/1 cells; (a) fails off 1/2; intersection a union of two edges, not a face; identified cells meet in a face of each | agree | none |
| 2.1 generated relations and uniqueness | chain of generators through a point of relint F; two canonical h, h′ | composite isometry F → F′ with p∘h = p; h′⁻¹h is the identity on relint F by (a) | agree | none |
| 2.2 Checks | edges 1/n; square boundary; torus; ray 2^(−n) | inf 1/n = 0; 2; √2/2 and 1/2; Σ_{k=m}^{n−1} 2^(−k) = 2^(1−m) − 2^(1−n), and 2^(−k) − 2^(1−n) ≥ 2^(−k−1) for n ≥ k + 2 | agree | none |
| 3.1 simplicial ⇔ strict | one-vertex circle; two edges on two vertices; common-vertex face | not injective on vertices; same vertex set, two cells; the two faces spanned by the common vertices are one cell by the second condition | agree | none |
| 3.1 cyclic triangle | gluings v₀v₁ → v₁v₂ → v₂v₀ | no chain returns to an open edge except by inverses, so (a) holds; orders force v₀ < v₁ < v₂ < v₀ | agree | none |
| 3.2 second subdivision | one-vertex circle; a regular L with distinct vertices; one triangle | K′: 2 vertices, 2 edges on the same ends; K″ a 4-cycle; chains with the same barycentres coincide because p is injective on each simplex; 7 − 12 + 6 = 1 | agree | none |
| 3.3 CW structure | Mathlib's class at the pin; torus; ∂[0,1]³ | no Hausdorff field (`T2Space` only on lemmas); 1, 2, 1 cells; 8 − 12 + 6 = 2 | agree | none |
| 3.4 Rips Check | r ≥ 0; r < 0 | faces = nonempty sets with pairwise distance ≤ 2r; a singleton needs 0 ≤ 2r, so no face | agree with the definition at the pin | none |
| 4.1 products | Y finite; ⊔C_λ locally compact | (id × p_Y) and (p_X × id_Y) are quotient maps, so the bijection is a homeomorphism | agree | none |
| 4.1 polygonal complexes | faces a a a a and a a⁻¹ b b⁻¹; `rev_ne` at the pin | (a) holds for both; a dart differs from its reverse, loops included | agree | none |
| 4.2 counts and n(i, j) | I(2,1); tie equation; 4/9, 5/9; k = 1 | 16, 24, 9, χ = 1; 2a = (2b+1)·3^(i−j) has no solution; 4/9 ↦ 1/3 ↦ 0 and ↦ 0, 5/9 ↦ 2/3 ↦ 1 and ↦ 1; rounding stays in the closed cell of I(m, k) | agree | none |
| 5.1 links | arc of π/4 at e₁; hyperbolic segment at (1,0); cube corner and edge; C = F | T∩N = ℝ≥0·e₂; N = ℝ(0,1), −[v,v] = 1; octant with sides π/2, arc π/2; N = 0, empty | agree | none |
| 5.2 links | torus; ∂[0,1]³; two squares on two edges; Klein-bottle square (corner by corner) | 4-cycle a, b, ā, b̄; empty triangle; bigon; a–b, b–ā, ā–b̄, b̄–a | agree | none |
| 6.2 maps | face a·a onto face a; the three Checks | 2 sides ↦ 1 and 2 corners ↦ 1 (neither branched map nor branched immersion); weak immersion not branched; branched immersion of degree 2; branched map with 4 germs ↦ 2 | agree with the API | C01 |
| 6.3 local isometry | boundary of a square in the square | germs span an edge of the link of the square only | immersion, image not full | none |
| 7.1 and 7.2 | product of graphs; cube; fan; one-edge loop; torus | join of discrete sets, no triangle; one simplex; contractible; π₁ = ℤ; product of two circles | agree | none |
| 7.3 metrics | two 0-cubes with n = 0; vertex function φ; (0,0), (1,1) | ∞ ≤ √0·∞ = 0 fails; projection to a face does not raise the minimand, φ(x) = 0, φ(w) = combinatorial distance; √2 and 2 | agree | none |
| 7.4 FW | X of dimension m ≤ n; ℤ on the line; ℤ/2 on [0,1] | X × [0,1]^(n−m) has dimension n and is CAT(0) by 7.2 with a finite factor; no fixed point; midpoint only | agree | none |
| 8.1 and 8.2 | torus; Klein-bottle square; Möbius band (both vertices, both links) | walls {a}, indirect at (v; a, ā); a ∥ ā one-sided and direct, b ∥ b indirect; links b, s, t̄ and b̄, s̄, t, s ∥ s̄, walls {b, t}, {b̄, t̄}, indirect at (u; b, t̄) | agree | none |
| 9.1 Artin–Tits comparison | entries 2, 0, 1 with `artinRelation` at the pin | (s t)(t s)⁻¹ = ⁅s, t⁆; empty words; one-letter words | agree | none |
| 9.2 and 9.3 Salvetti | one edge; K₃; empty graph; non-adjacent s, t | torus, ℤ²; octahedron link; a point; s^±, t^± not joined, hyperplanes do not cross | special, not C-special | none |
| 9.3 cover of the Klein-bottle square | both squares, corner by corner at v₀ | walls {a₀, ā₁}, {a₁, ā₀}, {b₀, b₁}, {b̄₀, b̄₁}; link a₀, b₀, ā₁, b̄₀; a₀, ā₁ non-adjacent in one oriented wall | direct self-osculation | none |
| 9.3 local-isometry characterisation | Möbius band (HW-special, one-sided) | a combinatorial map to S_Γ would send s ∥ s̄ to e ∥ ē, impossible there | consistent with stating it for special (A-special), as HW08 Theorem 4.2 does | none |
| 9.4 Checks | Klein bottle group | b a b⁻¹ = a⁻¹, b² commutes with a, ⟨a, b²⟩ of index 2 | ℤ² | none |
| Addition §1.7 Checks | w = b⁻¹a⁻¹ba; X = point ⊔ circle | a w a⁻¹ = a b⁻¹ a⁻¹ b, reduced, not w^(±1); both groups trivial at x | agree | none |

## Verified sound

- Declarations read: 0 (the file declares nothing; its docstring names each of the five headline
  statements and the carrier each lacks, which is the right form when no cube complex or
  M_κ-complex exists at the pins). No `set_option`, no `sorry`, no `lemma`.
- Headlines: length structure (2.2), subdivision and topology (3.2, 3.3), Salvetti complexes (9.2,
  9.3), cubical metrics (7.3), FW_(n+1) ⇒ FW_n (7.4). None is statable without the roadmap's own
  Layers 2 and 4; the one statable ingredient (the two-cell-attachment kernel) is the supplier's
  and is stated there, so nothing is forced through a stand-in and nothing is padding.
- Targets read: all 25 sections (1.1–9.4) with every API bullet and Check; about 110 Checks
  recomputed, the table above showing the values for those with content.
- Locators verified against the texts: 34 (Lea13: Appendix A, A.6, B.2, B.8, B.11, C.4, C.6, C.9,
  C.11, Appendix C; HW08: Theorem 1.1, Definitions 2.9, 3.1, 3.2, Remarks 2.10, 3.4, Example 3.3,
  Lemma 3.5, Corollary 3.8, Theorem 4.2; LW24: Definitions 2.3, 2.6, 2.8, 2.10, 2.12, 2.13, Remark
  2.14; Lin25: Definitions 2.4, 2.5, Theorem 7.2; Mun25: Definition 1.1, Theorem 2.1; LR24: p. 2;
  Hat02: Proposition 1.26, Corollary 1.28, §2.1 Exercise 23).
- Library claims opened at the pins: `FundamentalGroup.mul_def`, Mathlib's CW class,
  `AbstractSimplicialComplex` (singletons are faces), `TauCeti.ripsComplex`, `TauCeti.SerreGraph`
  (`rev_ne`), `TauCeti.SerreGraph.dist` (0 when no path), `TauCeti.IsLengthSpace` (on a
  `PseudoEMetricSpace`), `TauCeti.FinitePolyhedralComplex` (`inter_face`),
  `TauCeti.riemannianEDist_sphere` (`n ≠ 0`), `TauCeti.simplyConnectedSpace_prod_iff`,
  `TauCeti.artinRelation`, the two-cell-attachment and classifying-space names of the addition,
  `Topology.IsQuotientMap.continuous_lift_prod_left` and `_right`. All as the README says.
- Sibling citations checked: 7 supplier rows above and 7 comparison mentions.
- Ownership: searched the roadmaps on main and the open heads for right-angled Artin groups,
  Salvetti complexes, cube complexes, property FW, flag and clique complexes, barycentric
  subdivision and polyhedral complexes. No second owner: the other mentions are consumers or
  different objects (Khovanov cube of resolutions, flag complexes of subspaces, the Salvetti
  complex of an arrangement), and CoarseGeometryOfGroupsDictionary names this roadmap as the owner
  of cube complexes.
- Policy: no pull-request number, process word, machine path or gap in the README, the Lean file
  or the addition; the change touches only the package folder and its addition.

## Not verifiable

- Bridson–Haefliger (Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20): the text is
  not held; every use is a "cited, not proved here" remark reported through LR24, Lea13 or HW08,
  and those reports were read.
- Printed page numbers of MN17 §§2.1, 2.12, Zho20 Appendix A, OS24 p. 12, JZL25 §2.4 and Cha07
  were not re-opened in this pass; the first pass verified them and the text is unchanged.
- No Lean elaboration was run (none is permitted in this pass); the file has no declaration.

## Questions for the author

- In 9.4, "virtually special" asks for a finite-index subgroup that is the fundamental group of a
  special cube complex, not necessarily compact. Lin25 states Theorem 7.2 with "virtually special"
  for hyperbolic one-relator groups; does it mean the compact form there? I did not find a
  definition in its text, so I could not compare.

## Source issues

- **Gap** in HW08 at Definition 3.1, printed p. 10: the source defines direct self-osculation only for two-sided hyperplanes, while its "special" omits two-sidedness; it should say how a one-sided hyperplane is treated (the oriented-wall form does); affects a stated result (Corollary 3.8 for the Klein-bottle square).

## For the human reviewers

- Scope: the roadmap is a dictionary; it proves no theorem of its eight consumer papers and has no declaration in `Suggested.lean`. Its sources are refereed (README References).
- Licence: HW08 and Hat02 are read from author pages (`sources.toml`, `licence_class = "author-page"`); HW08 is cited by the numbering of the authors' corrected preprint, not the journal's.
- Not tested: Bridson–Haefliger is `uncertified`; its statements appear only as remarks relayed through LR24, Lea13 and HW08.
- The supplier addition puts a new unit 1.7 into AlgebraicTopology's Layer 1 with no Lean signature; the earlier repair declined one because that layer has none.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f0c559a5fc85f99d6aae702dc787231ecb9339f2", "job": "RT-PolyhedralAndCubicalComplexesDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
