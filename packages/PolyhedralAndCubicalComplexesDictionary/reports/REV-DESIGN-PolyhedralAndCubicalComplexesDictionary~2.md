<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34700#issuecomment-7721011288 -->
Review (claude) of f4ab4fa

Verdict: needs_changes

**Source independence:** 15 passages compared with 9 sources (LR24 §2.1.1 and p. 2; Mun25 Definition 1.1 and §2.2; HW08 Definitions 2.1, 2.9, 3.1, 3.2 and Remark 3.4; LW24 Definitions 2.12–2.13; Lin25 Definition 2.5; MN17 §2.1; Zho20 Appendix A; Lea13 Appendix A and Theorem B.11; Hat02 Proposition 1.26), none shared beyond lists of conditions the mathematics forces; largest share HW08, 21 of 89 locators; contents compared with HW08 (§2 background, §3 special cube complexes, §4 the Artin and Coxeter characterisations): independent, its §2 being spread over Layers 4 to 9 here.

**Research link:** The definitions are those in which Lafont–Ruffoni (2024, special cubulation of strict hyperbolization), Munro (2025, FW_n for random groups), Linton (2025) and Louder–Wilton (2024, one-relator groups), and Marques–Neves (2017) and Zhou (2020, min–max theory) state their theorems; this rests on the README's consumers table and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) In 5.1 the Lorentz form is negative definite, not positive definite, on the normal space N, so the link of a face of a hyperbolic cell is empty as defined

   An implementer who writes the link for κ < 0 from the definition of 5.1 gets the empty set, and every later statement about links of M_κ-complexes with κ < 0 (dimension `dim C − dim F − 1`, the faces `Lk(F, G)`, the M_1-complex `Lk(σ, K)`) is then false for them.

   The definition (5.1, first paragraph, line 601) takes N to be the orthogonal complement of the span of F in the span of C "for the inner product (κ > 0) or the Lorentz form (κ < 0), which is positive definite on N", and Lk(F, C) to be "the set of unit vectors of T ∩ N with the angle metric". Conventions (line 50) fix `[x, y] = x₀y₀ − x₁y₁ − ⋯ − xₙyₙ` with ℍⁿ the sheet `[x, x] = 1`. The span of F contains a point of ℍⁿ, a vector with `[x, x] = 1 > 0`, so its orthogonal complement consists of vectors with `[v, v] ≤ 0`: the form is negative definite on N. Computed instance: in M_(−1)¹ take the segment C from `(1, 0)` to `(cosh 1, sinh 1)` and F = {(1, 0)}. Then N = ℝ·(0, 1), T ∩ N = ℝ≥0·(0, 1), and `[(0, 1), (0, 1)] = −1`; no vector of N has `[v, v] = 1`, so the link is empty, where it should be the one point `(0, 1)`. The supplier agrees with this sign: SpecialFunctionsRankOneSymmetricSpaces 2.1 says the Riemannian metric that the Lorentz form induces on the tangent spaces is `−[·, ·]`.

   The smallest change: "for the inner product (κ > 0) or the negative `−[·, ·]` of the Lorentz form (κ < 0), which is positive definite on N", with unit vectors and angles taken for that form. On the instance above the link is then {(0, 1)}, of dimension 1 − 0 − 1 = 0, as the API bullet says. The instance would make a good Check of 5.1 (its Checks have κ = 0 and κ > 0 only): the wrong sign gives the empty link, the right one a point. The statement of 5.1 in `design/plan.json` says "unit vectors … with the angle metric" without naming the form and needs the same clause.

**Summary.** All three findings and all eight small corrections of the first round are repaired, and the repaired passages (the two-cell attachment route to `π₁(S_Γ) ≃* A_Γ`, Leary's completeness clause, the `n ≥ 1` and nonempty hypotheses) recompute correctly. One finding remains, in text no repair touched: the link of a face of a hyperbolic cell in 5.1 is defined with the Lorentz form, said to be positive definite on the normal space, where under the roadmap's sign convention it is negative definite, so the link as written has no points when κ < 0. There are 1 finding, 4 small corrections and 2 format notes; the change asked for is one clause and one Check.

## C01 — The metric on M_κ⁰ for κ < 0 is not covered by the supplier statement 1.1 cites for it

1.1 defines M_κⁿ for n ≥ 0 and says (first API bullet, line 104) that for κ < 0 the metric is the statement of SpecialFunctionsRankOneSymmetricSpaces 2.1. That roadmap's Conventions take ℍⁿ with n ≥ 1, and its 2.1 is stated under them. For n = 0 the hyperboloid is the single point `x₀ = 1` (as 1.1 says two bullets later), so nothing is lost; add "for n ≥ 1; M_κ⁰ is one point" to the bullet, so the n = 0 case is not attributed to a statement that does not cover it.

## C02 — 9.3 cites Lin25, §2 for special cube complexes, and that section does not mention them

The definition paragraph of 9.3 (line 1161) ends its locators with "Lin25, §2". Lin25 §2 (pp. 5–8, Lin25 lines 181–370) treats graphs, combinatorial 2-complexes and immersions; the word "special" does not occur in it (it occurs in the introduction, Lin25 lines 9–163, and next at line 614). Drop the citation from 9.3, or cite the introduction, p. 2, as 9.4 does. `design/plan.json` (the locator of 9.3) carries the same citation.

## C03 — "S_Γ is special", a headline of the Summary, stands only among the Checks of 9.3

The Summary states that the Salvetti complex of every simple graph is a nonpositively curved special cube complex, and the API of 9.4 uses it ("Right-angled Artin groups are special … (9.2, 9.3)"). In 9.3 it is the first Check, and in `design/plan.json` a test; the only API statement of 9.3 is the one on 2-skeleta. A Check is a test of a definition, so an implementer listing the targets of 9.3 does not find the headline. State it as an API bullet of 9.3 (the argument is already written in the Check: each oriented wall is one oriented loop; the hyperplanes of s and t cross exactly when s, t are adjacent and osculate exactly when they are not), and keep the indirect self-osculation at `(v; s⁺, s⁻)` as the Check.

## C04 — The link condition for cube complexes of any dimension is Leary's Theorem C.9, which 7.1 and 7.2 do not cite

7.1 ("Cited, not proved here", lines 831–835) attributes the infinite-dimensional case to Lea13, Theorem B.8 and Corollary C.11, and 7.2 (lines 861–865) cites "Theorems B.8 and C.4" for the ℓ² metric of a CAT(0) cube complex being CAT(0). Theorem B.8 is about cubical complexes, and the hypothesis of Theorem C.4 is that the cube complex is already CAT(0) as a metric space, which is the conclusion wanted. The statement that carries both remarks is Theorem C.9 (p. 33, Lea13 line 1469): a cube complex is locally CAT(0) exactly when all its vertex links are flag simplicial complexes, proved by showing that the universal cover is CAT(0). Cite Theorem C.9 in both places (C.4 then gives "cubical", as 7.2 uses it for completeness).

## N01 — The graph metric of Mun25 is on p. 9

7.3 cites "Mun25, §2.2, p. 8, for the ℓ² metric and the graph metric". The ℓ² metric is on p. 8; the graph metric on the 0-cubes is introduced on p. 9 (Mun25 line 361). Write "pp. 8–9".

## N02 — The ray Check of 2.2 could point to its twin

The new Check of 2.2 (the ray with edges of lengths `2^(−n)`) is also a Check of LengthSpacesAndPointedLimitsDictionary 4.2; the neighbouring Check on edges of length `1/n` already says so in a parenthesis, and the same parenthesis would fit here.

## Questions for the author

- 7.4 and 9.4 quantify over all cube complexes ("every cubical action on a CAT(0) cube complex", "isomorphic to the fundamental group of a … cube complex"). In which universe will the complexes be taken, and is FW_n meant to be independent of it? Nothing here could be checked without signatures; the package stage has to choose.
- 4.1 says a strict cube complex is a cubical complex in Leary's sense. Leary takes the definition from Bridson–Haefliger, Example I.7.40 (3), which is not readable here (uncertified). The question of the first round stands: is strictness of 2.1 exactly that definition?

## Verified sound

**The first round, finding by finding.**

- F01 (the 2-skeleton of `S_Γ` and Tau Ceti's presentation complex): repaired. 9.2 now reads "The 2-skeleton of S_Γ is homeomorphic to the two-cell attachment `TauCeti.TwoCellAttachment γ` of the wedge of circles indexed by V along the boundary loops of its squares", with a new API statement for arbitrary loops γ_i of classes w_i. Opened at the pin: `TwoCellAttachment (γ : ι → Path x x)` (the square with one edge glued along γ i and three collapsed, as the contract says), `map_incl_fromPath`, `surjective_map_incl`, `exists_comp_incl_eq_iff` (`TauCeti/AlgebraicTopology/FundamentalGroup/TwoCellAttachment.lean`); `WedgeSum.circleFundamentalGroupMulEquiv` and `…_expLoop`, which sends the counterclockwise loop of the i-th circle to `FreeGroup.of i` (`TauCeti/AlgebraicTopology/FundamentalGroup/WedgeSum.lean`); `WedgeSum.lift` (`TauCeti/Topology/WedgeSum.lean`); `Circle.expLoop` (`TauCeti/Topology/Circle/Degree.lean`); `classifyingSpaceFundamentalGroupMulEquiv` (`TauCeti/AlgebraicTopology/ClassifyingSpace/EilenbergMacLane.lean`); `PresentationComplex.attachingLoop`, a `Quotient.out` (`…/ClassifyingSpace/PresentationComplex.lean`); Mathlib `FundamentalGroup.mul_def : p * q = .of (q.asHom.trans p.asHom)`. Hat02 Proposition 1.26 and Corollary 1.28 are at Hat02 lines 2266 and 2353.
- F02 (Leary's completeness theorem): repaired. 2.2 now reads "for a connected strict cube complex, or a connected strict complex of all-right spherical simplices …, of any dimension, d_K is a metric (Lea13, Appendix A, p. 23), and it is complete exactly when there is no infinite ascending chain of cells (Lea13, Theorem A.6, p. 24)". Read at Lea13 lines 1025–1042 (unit cubes, all-right simplices, connected, "turns out to be a metric") and 1088. Bridson's clause has "connected". The ray is a Check.
- F03 (degenerate complexes): repaired. Summary and 7.3: "in dimension at most n, for n ≥ 1"; 4.1: "of dimension dim X + dim Y when X and Y are nonempty".
- C01 repaired ("a geometric `K(G, 1)` that is not one of the pinned models of ClassifyingSpaces"; ClassifyingSpaces on main, its consumers list, says the same). C02 repaired (9.1, "Artin–Tits groups"; `TauCeti.ArtinGroup` is `PresentedGroup (artinRelationsSet M)`, relator trivial for entries 0 and 1, `TauCeti/GroupTheory/Coxeter/Artin.lean`; Mathlib `CoxeterMatrix` asks symmetric, diagonal 1, off-diagonal ≠ 1, which M_Γ satisfies). C03 repaired (6.1, "Coverings of quivers"; `SerreGraph.toQuiver`, `SerreGraph.Hom.toPrefunctor` in `TauCeti/Combinatorics/Graph/Serre/Basic.lean`; Mathlib `Prefunctor.IsCovering`). C04 repaired ("F a proper face of C_λ"). C05 repaired (8.1: "the image of Munro's carrier … and the closure of Haglund–Wise's N(H)"; Mun25 lines 325–340, HW08 line 367). C06 repaired ("of dimension at most 1 correspond to"). C07 repaired (the 2-skeleton statement; HW08 Remark 3.4, line 454). C08 repaired ("owned by no roadmap"). N01, N02 applied; N03 kept with an explanation in the manifest, which is acceptable.

**Principles.** No route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no gap or "must provide" line, no algorithm, no machine path, no pull-request number or process narrative. The plan declares no supplier addition. The statement on two-cell attachments along arbitrary loops is stated in 9.2 and listed as owned; no roadmap on main or at an open head states it (AlgebraicTopology has no such section), and since nothing else cites it, stating it here is in order. Dependency check:

    candidate: PolyhedralAndCubicalComplexesDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 27 roadmaps, 114 edges, 0 problem(s)

**Elaboration.** Not available: this lane does not elaborate, and a design has no `Suggested.lean`. Headline theorems (Summary): length structure; subdivision, Hausdorffness and CW structure; Salvetti complexes; cubical metrics; FW_(n+1) ⇒ FW_n. Their carriers do not exist at the pins; the package stage decides what is statable.

**Sources: the seeded sample (15 targets), read at the locators this round.**

- 1.1: LR24 §2.1.1, p. 12 (lines 555–566). 9.4: LR24 p. 2 (lines 88–91); Lin25 Theorem 7.2 on p. 2 (line 52).
- 3.1, 5.2, 7.2, 8.1: Mun25 §2.2, pp. 7–8 (lines 291–335), Theorem 2.1 (line 338). 7.4: Mun25 Definition 1.1, p. 2 (lines 62–66), FW_1 = FA (line 69); Lea13 Theorem B.11 (line 1314), Theorem C.4 (line 1377).
- 3.2, 3.3, 9.2: Hat02 Proposition 1.26, Corollary 1.28 (above); the Δ-complex pages and Exercise 23 rest on the first round's line references (4486, 5779), which I did not reopen.
- 3.4, 4.1, 6.3, 8.1, 9.1, 9.3: HW08 Definition 2.1, p. 4 (lines 153–169); Definitions 2.2–2.3, p. 5 (187–200); Definition 2.9 and Remark 2.10, pp. 6–7 (249–263); Definition 2.12, pp. 7–8 (291–303, "we do not require that Γ be finite"); Definition 3.1, pp. 9–10 (352–407); Definition 3.2, p. 10 (408–422); Example 3.3 (423); Remark 3.4, p. 11 (454); Theorem 4.2, p. 16 (667). Lea13 Definition B.2 (line 1149), Appendix C opening (1326).
- 4.2, 7.3: MN17 §2.1, pp. 5–6 (lines 216–232); Zho20 Appendix A, p. 37 (lines 1660–1677).
- 6.1, 6.2: LW24 Definitions 2.3 (line 263, p. 7), 2.6 (292, p. 8), 2.8–2.10 (320–348, p. 9), 2.12–2.13 and Remark 2.14 (357–384, p. 10); Lin25 §2, p. 5 (line 206), Definitions 2.4–2.5, p. 7 (285–292); JZL25 §2.4, p. 9 (line 405).
- 9.1: Cha07 §2.1 (line 151), §2.4 (267), §2.6 (334), Theorem 2.6 (358); OS24 p. 12 (line 524).
- Author-flagged as unverified: only `bridson-haefliger` (uncertified, settled); every use is a remark.

**Supplier and cross-roadmap citations, resolved now.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open new roadmap, earlier in the order) | yes: `Rescaled c X`, metric `c·d`, dilation of ratio c | |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 3.1 | yes | yes: `AngleSphere n` a metric space, S⁰ two points of diameter π | an API bullet of 3.1 there |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes (main) | yes for n ≥ 1: `hyperboloid`, `hyperbolicDist`, "d is a metric on ℍⁿ", the Riemannian comparison | n = 0: C01; sign of the tangent metric: R01 |
| 2.2 (Checks) | LengthSpacesAndPointedLimitsDictionary 4.2 | yes | yes: two vertices at distance 0; the ray with edges `2^(−n)` | Check only |
| 3.1 | LengthSpacesAndPointedLimitsDictionary 4.1, 4.2 | yes | yes: piecewise Riemannian metrics; `d_g` as infimum of simplexwise C¹ lengths | comparison |
| Summary, 7.2, Scope | CATZeroSpaces | yes (main) | yes: its scope excludes CAT(κ), κ ≠ 0; no polyhedral complexes, no Cartan–Hadamard | not consumed |
| Consumers | GeometricTopology 7.4 | yes (main) | yes: virtual Haken and virtual fibering stated; special cube complexes left to later roadmaps | |
| Consumers | ClassifyingSpaces Layer 2 | yes (main) | yes: homology of a CW `K(G, 1)`; a right-angled Artin group from a cube complex named as not pinned | |
| Scope | ConeComplexesAndSubdivisions 9.1 | yes (main) | yes: lattice polytopal complexes | compared |
| Scope | CombinatorialHeegaardFloer 4.1 | yes (main) | yes: sublevel complexes of lattice cubes | compared |
| Scope | ReductiveGroups Layer 11 | yes (main) | yes: Salvetti model of an arrangement | compared |
| Scope | CoarseGeometryOfGroupsDictionary | yes (earlier in the order) | named only | not consumed |

**Adversarial pass (computed values; the rows of the first round with values are relied on for untouched text).**

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 5.1 link, κ < 0 | segment `(1,0)`–`(cosh 1, sinh 1)` in M_(−1)¹, F = {(1,0)} | N = ℝ(0,1); `[(0,1),(0,1)] = −1`; unit vectors for `[·,·]`: none; for `−[·,·]`: {(0,1)} | **fails as written** | R01 |
| 5.1 link, κ > 0 and κ = 0 | arc `e₁`–`(e₁+e₂)/√2`; corner of `[0,1]³` | {e₂}; octant with pairwise angles π/2 | holds | none |
| Conventions, commutator | square of {s, t}, counterclockwise from `(0,0)` | path s·t·s̄·t̄; `mul_def` gives class `t⁻¹s⁻¹ts`; `(ts)⁻¹·(t s t⁻¹ s⁻¹)·(ts) = t⁻¹s⁻¹ts` | holds | none |
| 9.2 two-cell attachment | ι empty; S = {s}, w = s² | wedge, free group; ℤ/2 = ⟨s ∣ s²⟩ | holds | none |
| 9.2 injectivity route | composite presented group → π₁(attachment) → π₁(classifying space) | identity on generators, so the first map is injective | holds | none |
| 9.2 link of `S_Γ` | one edge; triangle; two isolated vertices | 4-cycle `s⁺,t⁺,s⁻,t⁻`; octahedron boundary; 4 points | simplicial and flag | none |
| 9.1 Artin–Tits | entry 2; entries 0, 1 | `s t (t s)⁻¹ = ⁅s,t⁆`; trivial | holds | none |
| 9.3 `S_Γ` special | loop s; s, t adjacent / not | oriented wall {s⁺}; cross and every pair of germs spans a corner / no square, osculate | holds; only a Check | C03 |
| 9.3 2-skeleton | 3-torus | link of X²: K(2,2,2), triangle `s⁺t⁺u⁺` spans no simplex | A-special, not special | none |
| 9.3 graphs special | a loop e at v | self-osculation at (v; e, ē); oriented walls {e}, {ē}: indirect | holds | none |
| 8.2 Klein-bottle square `a b a b⁻¹` | four corners | link a–b, b–ā, ā–b̄, b̄–a; `a ∥ ā`; `b ∥ b` | one-sided, direct self-osculation | none |
| 8.2 Möbius band | corners (0,0), (1,1) at u | link b–s, s–t̄; `s ∥ s̄`; `b ∥ t`; b, t̄ not adjacent, in different oriented walls | indirect only | none |
| 8.1 carrier | one-square torus, hyperplane of a | annulus `[0,1]² / top∼bottom`; boundary circles x = 0, 1 both the loop b; image the torus | immersion not an embedding | none |
| 8.1 Υ(X) satisfies (a) | Möbius core midcube | segment with ends identified: a circle, open edge injective | holds | none |
| 2.2 ray | edges `2^(−n)` | `d(v_m, v_n) = 2^(1−m) − 2^(1−n)`; for x in `[v_k, v_(k+1)]`, n ≥ k+2: `≥ 2^(−k) − 2^(1−n) ≥ 2^(−k−1)` | Cauchy, no limit | none |
| 3.1 simplicial ⇔ strict | two edges on two vertices; one-vertex circle | same vertex set, meet in two points: neither; not regular: neither | holds | none |
| 3.2 L′ simplicial when simplices have distinct vertices | chains with equal images in two model simplices | canonical isometry of the top faces carries one chain to the other | holds beyond Δ-complexes | none |
| 4.1 product topology | Y finite | `id × p_Y` quotient (⊔C_λ locally compact), `p_X × id_Y` quotient (Y compact Hausdorff) | holds | none |
| 4.1 low dimensions | 4-gon with boundary `a ā a ā` | gluing fixes the shared corner, no edge flipped: (a) holds | a cube complex | none |
| 4.2 counts, nearest vertex | I(2,1); 4/9, 5/9 | 16, 24, 9; 4/9 → 1/3 → 0 and → 0; 5/9 → 2/3 → 1 and → 1; tie: even = odd | holds | none |
| 6.1 covering ⇔ quiver covering | segment → one-petal rose; 2-cycle → rose | 1 dart against 2: neither; bijective on stars and, by reversal, costars: both | agree | none |
| 6.1 folded ⇔ immersion | `IsFolded` at the pin | darts with one source and one label in `α × Bool` coincide | the same condition | none |
| 6.2 Checks | 2-gon over 1-gon; wedge of two 1-gon complexes | germs 2 → 2, corners 1 → 1, degree 2; sides injective, germs 4 → 2 | as stated | none |
| 7.3 `d₂ ≤ d₁ ≤ √n·d₂` | two 0-cubes, n = 0 and 1; square corners, n = 2 | `∞ ≤ 0` false; `∞ ≤ ∞`; `√2 ≤ 2 ≤ 2` | `n ≥ 1` needed and enough | none |
| 7.3 d₁ on vertices | minimand at a vertex w; projection to a face | `min_v (dist(x,v) + ℓ¹(w,v)) = dist(x,w)`; `ℓ¹(z,v) = ℓ¹(z,v′) + ℓ¹(v′,v)` | well defined, 1-Lipschitz | none |
| 7.4 FW_(n+1) ⇒ FW_n | X of dimension m ≤ n | `X × [0,1]^(n−m)`: dimension n (X nonempty), CAT(0) by 7.2, fixed point projects | holds | none |
| 7.4 Checks | ℤ on the line; ℤ/2 on `[0,1]` | no fixed point; fixes 1/2, no vertex | holds | none |
| 9.4 | finite group; Klein bottle group | trivial subgroup, a point; `b a b⁻¹ = a⁻¹`, ⟨a, b²⟩ ≅ ℤ² of index 2 | virtually compact special | none |
| 1.1 | κ = 1, 4 at `e₁, e₂`; n = 0 | π/2, π/4, ratio `√(1/4)`; two points at D_κ, one point for κ ≤ 0 | holds | C01 for the citation |

**Downstream use.**

- Downstream use: "G is virtually compact special" (LR24, p. 2; consumers table), 6 clauses: finite-index subgroup → Mathlib `Subgroup.FiniteIndex`; isomorphic to a fundamental group → Mathlib `FundamentalGroup`, weak topology of 2.2; finite complex → 2.1; cube complex → 4.1; special → 9.3 (7.1, 8.1, 8.2); nonempty and connected → 9.4. LR24's own definition (a local isometry to a Salvetti complex) agrees through HW08, Theorem 4.2, which 9.3 cites and does not prove, and says so.
- Downstream use: "G has property FW_n" (Mun25, Definition 1.1), 5 clauses: group → Mathlib; cubical action → 7.4 with 6.3; dimension n → 2.1; CAT(0) cube complex → 7.2; fixed point of the space → 7.4. The universe of the complexes is the first question above.
- Downstream use: "the link of a cell of an M_κ-complex" (LR24, §2.1.3, used throughout strict hyperbolization, where κ = −1 occurs), 4 clauses: cell and face → 1.2, 2.1; tangent cone T → 5.1; normal space N with a positive definite form → 5.1, wrong sign for κ < 0 (R01); gluing by canonical isometries → 2.1.

**Duplication audit.** Searched the roadmaps on main and at the open heads by object (cube complexes, right-angled Artin groups, Salvetti complexes of graphs, M_κ-polyhedral complexes, flag and clique complexes, property FW, special cube complexes, two-cell attachments, the string pseudometric, Δ-complexes). On main the hits are different objects (the Khovanov cube of resolutions, exact cubes in ColemanIntegration, lattice cubes in CombinatorialHeegaardFloer, flag complexes of subspaces, the Salvetti complex of an arrangement) or mentions that leave the subject to later roadmaps (GeometricTopology, ClassifyingSpaces). LengthSpacesAndPointedLimitsDictionary says in its scope that M_κ-polyhedral complexes and cube complexes are not treated there and names a dictionary of polyhedral complexes as a consumer of its Layer 4. In the libraries, `TauCeti.ArtinGroup` and Mathlib `Prefunctor.IsCovering` are now compared in 9.1 and 6.1. No other open pull request changes this roadmap, drops an id it cites, or defines one it cites.

Overlap check: read LengthSpacesAndPointedLimitsDictionary, GraphsOfSpaces, FreeGroupsAndLimitGroups, FinitenessAndDualityOfGroups and PlanarTopology; piecewise Riemannian simplicial complexes are owned by LengthSpacesAndPointedLimitsDictionary Layer 4 and compared in 3.1; Serre and Stallings graphs are FreeGroupsAndLimitGroups' and used through Tau Ceti, their immersions and coverings owned here; nothing else shared.

**Organisation.** Nine layers named by their mathematics; no sentence says the roadmap follows a source; the order is forced by the dependency lines (2 needs 1; 3 needs 2; 4 needs 2 and 3.3; 5 needs 4 and 3.1; 6.3 needs 5.2; 7 needs 5 and 6.3; 8 needs 4 and 5.2; 9 needs 7 and 8).

Source independence: 15 passages compared with 9 sources (LR24 §2.1.1 and p. 2; Mun25 Definition 1.1 and §2.2; HW08 Definitions 2.1, 2.9, 3.1, 3.2 and Remark 3.4; LW24 Definitions 2.12–2.13; Lin25 Definition 2.5; MN17 §2.1; Zho20 Appendix A; Lea13 Appendix A and Theorem B.11; Hat02 Proposition 1.26), none shared beyond lists of conditions the mathematics forces; largest share HW08, 21 of 89 locators; contents compared with HW08 (§2 background, §3 special cube complexes, §4 the Artin and Coxeter characterisations): independent, its §2 being spread over Layers 4 to 9 here.

Research link: The definitions are those in which Lafont–Ruffoni (2024, special cubulation of strict hyperbolization), Munro (2025, FW_n for random groups), Linton (2025) and Louder–Wilton (2024, one-relator groups), and Marques–Neves (2017) and Zhou (2020, min–max theory) state their theorems; this rests on the README's consumers table and the sources read.

## Not verifiable

- Bridson–Haefliger, Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20: uncertified; each use is a remark and was checked only against the open source that quotes it (LR24 §2.1.2 and §2.1.4; Lea13 Appendices A to C).
- The published versions of the journal articles: the locators are those of the arXiv versions and of the authors' preprint of HW08, as the manifest says.
- Hat02 §2.1, pp. 103–104 and Exercise 23, p. 133: not reopened this round; the first round read them.
- Ownership against open pull requests was checked through the search over their heads and by reading LengthSpacesAndPointedLimitsDictionary; the other open folders were not read in full.

## Source issues

- **Misprint** in Zho20 at Appendix A, p. 37: the source says the distance on the vertices of I(m, k) is `3^k` times a sum of coordinate differences over i from 1 to k; it should be over i from 1 to m; affects nothing.
- **Misprint** in Zho20 at Appendix A, p. 37: the source says the nearest-vertex map is introduced with indices k, l and then evaluated under the name with indices i, j; it should be one pair of indices; affects nothing.

## For the human reviewers

- Licence: HW08 is read from an author's page as a corrected preprint (manifest, `HW08`); its numbering, not the journal's, is what the README cites.
- Not tested: wording and arrangement were not compared with Bridson–Haefliger (6 of 89 locators, uncertified), the standard text for Layers 1, 2 and 5.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f4ab4fa595b6e015a26eeb0805a97cc6ff50aac8", "job": "REV-DESIGN-PolyhedralAndCubicalComplexesDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
