<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35186#issuecomment-7740321186 -->
Red team round 2 pass b (claude) of 2dfe148

Verdict: needs_changes

**Source independence:** 11 passages compared with 7 sources (BMP23, BCHM, KS25, KOL23, HP10, LM22, DW16), none shared beyond what a definition forces (the closest is the defining clause of LM22 11.6, a statement of a dozen words); largest share KOL23, 41 of the 201 citations by key in the body; contents compared with KOL23 (its chapters 1, 2, 3, 4, 6, 10, 11 are drawn on inside 0.5, 0.6, 3.4, 6.1, 8.1 and Layer 9, out of order): independent.

**Research link:** the notions are those in which Birkar–Cascini–Hacon–McKernan (2006), Bhatt et al. (2020), Hacon–Witaszek (2020), Lyu–Murayama (2022), Hu–Keel (2000), Donovan–Wemyss (2013), Kuznetsov–Shinder (2023), Hacking–Prokhorov (2008) and Kollár (2023) state their theorems; rests on the README's Summary and on the source texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) 0.4 (iii) is false for canonical pairs with a boundary and for dlt pairs: on a log resolution these two conditions cannot be tested on the divisors of the resolution

   Item (iii) of 0.4 (line 364) stands under "Prove" and says that, when a log resolution exists, "the
   conditions other than terminal and plt may be tested on its divisors". An implementer who states it
   for the six classes of 0.4 states something false for two of them.

   *Canonical.* Take X = 𝔸²_k and Δ = ⅔L₁ + ⅔L₂ with L₁, L₂ the coordinate axes. X is regular and Supp Δ
   is snc, so the identity is a log resolution; it has no exceptional divisor, so the test passes
   (read with every prime divisor of Y instead, the test fails on (𝔸², ½L₁), which is canonical, so
   neither reading is right). But the blow-up of the origin has K_Y = f^*K_X + E and
   f^*Δ = Δ̃ + (4/3)E, so a(E, X, Δ) = 1 − 4/3 = −1/3 < 0 and the pair is not canonical.

   *dlt.* Take X = 𝔸³_k and Δ = S₁ + S₂ with S₁ = V(z), S₂ = V(z − xy). The surfaces are tangent at the
   origin and transversal elsewhere along S₁ ∩ S₂ = V(z, xy) (at (a, 0, 0), a ≠ 0, the gradients are
   (0, 0, 1) and (0, −a, 1)), so the complement of the snc locus is the origin. Let f be the blow-up of
   the x-axis V(y, z). In the chart z = yz′ the total transforms are y·z′ and y·(z′ − x), so
   S₁′ = V(z′), S₂′ = V(z′ − x), E = V(y) are three coordinate-like planes; in the chart y = zy′ only
   E = V(z) and S₂′ = V(1 − xy′) appear, transversal. So f is a log resolution, Δ_Y = S₁′ + S₂′ + E,
   and its only exceptional divisor E has centre the x-axis, whose generic point lies in the snc locus:
   the dlt test on the divisors of Y passes. But the three planes meet at the point y = z′ = x = 0 of
   Y, which lies over the origin, and blowing it up gives a divisor with a = 2 − 3 = −1 and centre the
   origin, outside the snc locus. So (X, Δ) is not dlt.

   The sentence follows its source, which is wrong in the same way (Source issues): BMP23, after
   Definition 2.28 (BMP23 line 934), excepts only the terminal and plt cases. What is true, and all
   that the roadmap uses, is: klt and lc may be tested on the prime divisors of a log resolution Y
   (all coefficients of Δ_Y < 1, respectively ≤ 1), and canonical when Δ = 0 (then Δ_Y ≤ 0 on a regular
   Y, and every divisor over Y has discrepancy ≥ 1 over (Y, 0)). The smallest repair is to state (iii)
   so: "the klt and lc conditions may be tested on its divisors, and so may the canonical condition
   when Δ = 0", with the two pairs above as negative Checks. Tested on the uses: the Checks of 0.4
   (cones, d = 2 with Δ = 0, d = 3 lc), of 0.5 (A₁, Δ = 0) and of 2.5 ((ℙ², L + ½C) lc) all fall under
   the repaired statement, and on the two counterexamples it claims nothing.

One finding (S01, P1), one small correction (C01), one format note (N01). The whole of
`packages/MinimalModelProgramDictionary/README.md` (2457 lines) and of
`packages/MinimalModelProgramDictionary/Suggested.lean` (94 lines) was read. No Lean was run (the
pass is read-only); the elaborated types of the six declarations were compared with the README
statements. The package makes no supplier addition (`additions.json` is empty) and the pull request
changes nothing outside the package folder.

## Round 1 findings at this head

| round 1 remark | status | witness at this head |
|---|---|---|
| pass a, F01 (4.2: "the unique run" also admits the zero-step run) | repaired | 4.2 now defines "A finite run with scaling, with last pair (X_n, Δ_n), *stops* when λ_n = 0, or when some (K_(X_n) + Δ_n)-negative extremal ray R_n with (K_(X_n) + Δ_n + λ_nA_n)·R_n = 0 has a contraction that is a Mori fibre space structure"; (ii) and the Summary say "the only run … with scaling of A that stops"; new Check "Stopping is not terminating". Recomputed: K·(H − E) = −2, (K + A)·(H − E) = 1, (K + A)·E = 0, so the zero-step run terminates and does not stop. |
| pass a, F02 (7.1: no Fano index in dimension 0) | repaired | "When X is Gorenstein … and of dimension n ≥ 1, the *Fano index* r(X) is the largest integer r ≥ 1 …"; "Prove that the index exists for every Gorenstein Fano variety of dimension n ≥ 1"; Check "The dimension must be positive". 7.3 opens "of dimension n ≥ 1". |
| pass a, F03 and pass b, C01 (9.3 (ii): base change of relative ampleness cited to a section that does not state it) | repaired | "Relative ampleness of an invertible sheaf … is kept by base change along any pullback square (Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.of_isPullback`)"; the name is in the needs line of 9.3 and under "From Tau Ceti"; the declaration is in `TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean` at the pin. |
| pass b, F01 (9.1: Cartier divisors on reducible schemes had no carrier) | repaired, by a definition in 9.1 | The item "Cartier divisors" defines 𝒦_X, sections of 𝒦_X^×/O_X^×, O_X(A), Mumford Cartier divisors and their Weil divisors on reduced Noetherian X; "ℝ-Cartier" uses them. Tested: on V(xy) ⊂ 𝔸³, z ∉ (x), z ∉ (y), z ∉ (x, y), Weil divisor V(x, z) + V(y, z); on V(xy) ⊂ 𝔸², x + y lies in the ideal of the node, which is the generic point of D, so it is not Mumford. Finiteness of the sum: height-one primes containing a nonzerodivisor are minimal over it. No new error found. |
| pass a, C01 and pass b, C02 (1.3 (ii) citation) | repaired | "(Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_exists_generatingSections_tensor_tensorPow_of_isAmple`, for quasi-coherent sheaves of finite type on any scheme with an ample invertible sheaf)". |
| pass a, C02 (3.4 attribution) | repaired | "(KOL23, Definition 1.38, p. 30, stated there for projective snc pairs over a field)". |
| pass a, C03 and pass b, C04 (2.1, Proj formula) | repaired | "The uniqueness of D-flips is a cited lemma (HK00, Definition 1.9). It is not stated." |
| pass a, C04 and pass b, N01 (1.1 wording) | repaired | "So a small f is never divisorial, and pushforward and strict transform give mutually inverse bijections …". |
| pass b, C03 (4.2 needs line) | repaired | "*Needs:* 0.4, 4.1; AlgebraicModuliForArithmeticGeometryPartII §1.4, §1.5." |
| pass a, N01 (NE notation) | repaired | 1.4: "the closed cone of curves of AlgebraicModuliForArithmeticGeometryPartII §1.4 (written NE‾(X/S) there)". |

## C01 — The characteristic-2 remark in the second Check of 6.1 describes only odd m

The Check (line 1375) says that in characteristic 2 the threefold x² + y² + z² + t^m, m ≥ 3, "is
singular along the surface x + y + z = t = 0". For odd m this is the singular locus: the only
nonzero partial derivative is t^(m−1). For even m = 2j the equation is the square
(x + y + z + t^j)², the threefold is non-reduced and every point is singular. Adding "for odd m; for
even m the equation is a square" makes the remark exact.

## N01 — "the only run" in 4.2 (ii) and in the Summary is unique up to the isomorphism of the contraction of ℝ_(≥0)·[E] (1.4 (ii)); a word ("up to isomorphism") would say so.

## Supplier citations

Every cited section was looked up this round in the cited roadmap on main (two of them,
MultiplierIdealsOfPairsAndPointSeparation and HamiltonianReduction, in subfolders of
`TauCetiRoadmap/`), and AlgebraicFoliations at the head of its open pull request, which is earlier
in the merge order. "Read" means the statement was opened and compared this round; "heading" means
the section exists with that subject, the statement having been compared in round 1.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.3, 7.1, 9.2, 9.3, 9.4 | AlgebraicModuliForArithmeticGeometryPartII §1.7 (i), (iv), (v) | yes | yes | read: Nakai–Moishezon over any field on proper X; f-ample over affine opens, dependence on the class in N¹(X/S); ℝ-Cartier ampleness on integral X; "for X finite over k every invertible sheaf is ample" |
| 0.1, 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.7 | yes | yes | heading |
| 1.3, 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1, §1.5, §1.6, §3.3 | yes | yes | heading |
| 1.4, 2.1, 2.2, 4.2 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.4, §3.1, §3.2 | yes | yes | §1.4 and §3.1 read: NE(X/S) before closure, NE‾ its closure; `IsContraction` proper with sections isomorphic over every open |
| 0.5 | AlgebraicModuliForArithmeticGeometryPartII §4.5 | yes | yes | heading; Check only |
| 2.5 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7, §3.1 | yes | yes | read: §1.3 gives ρ(X/S) for proper f over Noetherian S; §1.7 (iv) relative ampleness with its numerical criterion; §3.1 the contraction |
| 3.4 | AlgebraicModuliForArithmeticGeometryPartII §1.7, §3.3 | yes | yes | read: §3.3 defines R(X/S, L) as a graded quasi-coherent O_S-algebra for proper f over Noetherian S; §1.7 (iv) the relative ampleness used in Check (ii) |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | read: §1.7 (iv), Amp(X/S) is the interior of Nef(X/S) and Nef(X/S) its closure, when X carries an f-ample sheaf; this is the limit step of Check (iii) |
| 7.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | read: §1.7 defines (L₁⋯L_d·V) on X proper over any field as a degree of c₁ ∩ [V]; this is the (H³) of the degree d(Y) |
| Conventions, 0.2, 9.1, 9.3 | SchemeAndStackFoundations §0.21, §2.19, §2.20, §2.21 | yes | yes | §2.21 read: normalised complexes, `shift_unique`, localization, A → RHom(ω, ω) |
| 0.1, 0.2, 5.3, 7.3, 8.1 | SchemeAndStackFoundations §0.6, §0.17, §2.5, §2.6, §2.7 | yes | yes | heading |
| 7.2, 9.4 | SchemeAndStackFoundations §1.18 | yes | yes | read: `SchPseudofunctor` with groupoid fibres |
| 7.4 | SchemeAndStackFoundations §2.6 | yes | yes | read: §2.6 is quasi-coherent cohomology, with H^p(X, F) on a quasi-compact quasi-separated scheme; 7.4 uses only the groups H^i(X, U) and H^i(X, End U) |
| 0.1, 1.1, 0.4, 5.1, 5.2, 9.2 | SchemeAndStackFoundations §3.4, §4.7, §4.8, §4.10, §4.11, §4.15, §4.17 | yes | yes | heading |
| 2.4, 3.4, 7.1–7.3, 9.4 | SchemeAndStackFoundations §0.3, §5.1, §5.2, §5.3 | yes | yes | heading |
| 0.2 | DeformationAndDerivedPatchingAlgebra §3.9 | yes | yes | heading |
| 0.2, 9.1 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes | yes | read: normalised local duality for finite modules; the dimension function "drops by one at an immediate specialization"; its Check (DVR with R[1]: values 1 and 0) agrees with 0.2's δ |
| 0.3, 0.4 | LogCalabiYauPairs §2.2, §2.3; MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes | yes | heading |
| 0.5, 6.3 | McKaySkewGroup §7.3 | yes | yes | heading |
| 2.4, 6.2 | AlgebraicVectorBundles §4.1, §4.2 | yes | yes | heading |
| 6.2 | HamiltonianReduction §R1.3, §R3.0a | yes | yes | heading |
| 5.1 | AnalyticToricGeometryPartII §0.6 | yes | yes | heading |
| 7.4 | AlgebraicModuliForArithmeticGeometry §1.3 | yes | yes | heading; Check only |
| 3.4 | CanonicalModelsAndGonality §3.3 | yes | yes | heading; Check only |
| 2.1 | AlgebraicFoliations §7.5 | yes (open head, earlier in the order) | yes | read: the canonical divisor K_F as a Tau Ceti Weil divisor |
| Scope | JetSchemesAndArcSpaces §7.4; CrystallineCohomologyPartII | yes | yes | heading |

Dependency check (the brief's command), complete output:
`depcheck: 32 roadmaps, 128 edges, 0 problem(s)`. No UPWARD or CYCLE line. No cited roadmap is on
the list of roadmaps never to be cited.

## The pass: Suggested.lean

| declaration | section and context | instances computed | result |
|---|---|---|---|
| `IsQFactorial` (def) | Layer 0; `(X) [IsIntegral X] [IsNoetherian X]`, both in the elaborated type | m = 0 is excluded by `0 < m`; Q = V(xy − z²): 2L = div(x), holds; node: fails | equals README 0.1 |
| `IsSmall` (def) | Layer 1; `{X Y} (f : Y ⟶ X)`, no instance | the order on points has x ≤ y when y specialises to x, so `coheight y` = dim O_(Y,y); blow-up of a surface point: generic point of E has coheight 1, not small; identity: small | equals README 1.1 |
| `nodeRing` (abbrev) | Layer 2; `(k) [Field k]` | X0·X1 − X2·X3 = xy − zw | real body |
| `planeIdealSheaf` (def) | Layer 2; `(k) [Field k] (j : Fin 4)` | j = 2: (x, z); j = 3: (x, w); j = 1: V(x, y) = V(x, y, zw), two lines, not a plane | real body; the theorem restricts j |
| `smooth_and_isSmall_blowup_plane` | Layer 2 | chart x: z = xu, x(y − uw) = 0 in a domain, so k[x, u, w]; chart z: x = zv, w = vy, k[z, v, y]; off the vertex y or w is a unit and (x, z) = (z) or (x); over the vertex u is free: ℓ ≅ ℙ¹ with coheights 3 and 2 | true as typed for j = 2, 3 and every field |
| `not_isQFactorial_node` | Layer 2; `[IsDomain (nodeRing k)]` explicit | (x, z)·O_X = (x) in chart x, V(x) ↦ P, so O_X(−F) = O(1), F·ℓ = −1; mP Cartier would give mF·ℓ = 0 ≠ −m | true as typed |

Headline theorems (Summary): log pullbacks, the Atiyah flop, a run with scaling, Cox sheaves.
Statable at the pins: parts (i) and (v) of the Atiyah flop, both stated. The module docstring names
the other three and the rest of the Atiyah flop with the missing carriers. No padding: neither
theorem follows from one library lemma. No `set_option`, no `lemma`, no sorry'd data, imports by
module, no name shared with another roadmap's `Suggested.lean` (searched: `IsQFactorial`,
`IsSmall`, `nodeRing`, `planeIdealSheaf`).

## The pass: README statements

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 0.1 (i)–(iv) | Q; blow-up of 𝔸² | 2L = div(x); f^*div(x) = x̃ + E, f_*E = 0 | sound |
| 0.2 δ, ω_X, (iv) | DVR with ω = R[3]; d = 1, d ≥ 2 | δ = 2 and 3; Ext^n(C, ω) = 0 for n ≥ d since n ≤ −j ≤ d − 1; Ext^k(K_A, ω) = 0 for k ≥ −1, k ≠ −d | sound |
| 0.3 (i)–(v) | blow-up of 𝔸²; vertex of the node; twisted complex; ℙ¹ with [0] − [∞] | 1; −1 with two lines; 3 − 2 = 1; −E − E gives 2; f_*B ≠ 0 | sound |
| 0.4 classes, (i), (ii), (iv) | blow-up formula with r of c components | K + Δ̃ + E₁ = f^*(K + Δ) + (c − r)E₁; a(E₁) = c − 1 − r = −1 iff r = c | sound |
| 0.4 (iii) | (𝔸², ⅔L₁ + ⅔L₂); (𝔸³, V(z) + V(z − xy)) | −1/3 with no exceptional divisor on the resolution; a = −1 over the origin, invisible on the blow-up of the x-axis | false for canonical and dlt: S01 |
| 0.4 Checks | cones of degree d; three lines; (𝔸¹, [0]) | −(a + 1)d = d(d − 3), a = 2 − d; 1 − 3 = −2 | sound |
| 0.5, 0.6 | A₁; xy = 0; xy = zw; cusp | a = 0; ranks 2, 4, 1 | sound |
| 1.1–1.5 | Bl_p ℙ²; node over Z; ℙ¹ with ½[0] | Nef ⟨H, H − E⟩; Mov(X/Z) = N¹; (s₁/K)(A₁ + (Kt_k/s₁)N_k); H⁰(O(⌊m/2⌋)) | sound |
| 2.1–2.5 | Atiyah flop; cone example with genus 2 curves; (ℙ², L + ½C) | F⁺ ∼ −F′ ample; ω of the cone over (C₂, L) is R(2), K_(X₁) = π₁^*(K − 2p) of degree 0; strict transform has sheaf π₂^*L⁻¹; −1/2 then 1 − 2 = −1 | sound |
| 3.1–3.4 | (ℙ², three lines) and Bl_p; (𝔸², 0) with E; ℙ¹ | a(E) = −1; (K_Y + E)·E = −2; Proj of k empty | sound |
| 4.1, 4.2 | A = 4H − E; A = 2H − E; zero-step run | t − 1 and 3t − 2: λ₀ = 1; (4t − 3): λ₁ = 3/4; K + λ₀A₁ = H nef; t − 1 and t − 2 | sound (N01) |
| 5.1 (i)–(iii), real Check | χ_±(2L) = ±x | u² = x; u′² = −x, v′² = −y, u′v′ = −z; w(1, 0)² = −1 | sound |
| 5.2, 5.3 | ℙⁿ; Bl_p ℙ²; node; ℙ¹ × ℙ¹ | ⟨H, H − E⟩ ∪ ⟨H, E⟩ = ⟨E, H − E⟩; two half-lines cover N¹(X/Z); a birational contraction of a surface with no negative curve is an isomorphism | sound |
| 6.1 | xy = zw with g = z − w; x² + y² + z² + t^m in characteristic 2 | xy − z²; m odd: ∂_t = t^(m−1); m even: a square | sound for char ≠ 2; C01 |
| 6.2–6.4 | Y → Z; weights (1, 1, −1, −1); I = (x, z) | (as)(bt) = (at)(bs); O(−2) ⊗ O(2); I⁻¹ = (x, w)/x, I·I⁻¹ = (x, w, z, y) | sound |
| 7.1–7.4 | ℙ³, Q, X₃, X₂,₂, X₄, (ℙ¹)³, X₂,₃ | 64, 54, 24, 32, 4, 48, 6; bounds 4, 3, 2, 3, 1, 3; 32 and 48 not multiples of 27 | sound |
| 8.1, 8.2 | xy − z² − t in characteristic 2; ¼(1, 1); ⅓(1, 1) | (y, x, 0); (−1)³ on σ; embedding dimensions 3 and 4 | sound |
| 9.1 | δ on a reducible X; V(xy) ⊂ 𝔸³; V(xy) ⊂ 𝔸² | d_j − δ(x) = dim O_(X,x)/𝔭_η for every η, so all equal dim O_(X,x); z Mumford, x + y not | sound |
| 9.2–9.4 | ℙ¹ with four points; y² = x^p − t; R[x, y]/(xy − t); D = V(x − y) | −2 + 2 = 0, −2 + 8/3 = 2/3; genus (p − 1)/2; k[x, x⁻¹] localised is k(t), heights 2 and 1; k[x]/(x²) at the node | sound |

## Verified sound

- Declarations read: 6 of 6, each against its elaborated signature and its README statement.
- Targets read: all 39 sections of Layers 0–9 with every Check, the Conventions, the Scope and the
  supplier contracts.
- Checks: every Check bullet read, those with numerical or algebraic content recomputed (values in
  the table); none is false. The statement that several of them lean on, 0.4 (iii), is S01, and they
  survive its repair.
- Locators opened this round in the cached texts: 13, chosen among those round 1 did not open or
  that carry a repair. BMP23 Definition 2.28 and the paragraph after it; BCHM Lemma 3.6.3,
  Definitions 3.6.4 and 3.6.6, Remark 3.6.7; KS25 Definitions 1.2 and 1.3; KOL23 Definition 11.9
  and (6.20.2); HP10 Remark 2.2; LM22 Definitions 11.5 and 11.6; DW16 Definition 2.12. All
  carry what they are cited for; BMP23's paragraph carries the error of S01.
- Sibling citations checked: 48 cited sections of 14 roadmaps exist under their ids; 9 statements
  read this round (table above).
- Pinned declarations: the Tau Ceti names of the contracts exist at the pin in the files named
  (opened: `isoLocus`, `mem_isoLocus_of_coheight_eq_one`, `two_le_coheight_of_mem_centre`,
  `SchemeWeilDivisor.sheafMul`, `toWeilDivisorHom`, `toWeilDivisorHom_surjective`,
  `toLineBundleClass_surjective`, `IsRelativelyAmple.of_isPullback`,
  `IsRelativeEffectiveCartier.comap`, `blowupToBase`, `IsContraction`, `IsProjective`,
  `canonicalDivisorOfSeparating`).
- Ownership: Cartier divisors on reduced Noetherian schemes (9.1) have no other owner among the
  roadmaps on main (searched for total quotient rings and 𝒦_X^×); WeakFactorizationOfBirationalMaps,
  open and later in the merge order, states no ℚ-factoriality, small morphisms, flips or
  discrepancies. Open pull requests whose files were not provided were not checked.
- Policy: no pull-request number, process narrative, machine path, gap, `lemma` or `set_option` in
  the README or the Lean file.

## Not verifiable

- KM98, REI83 and HL10 are cited by locator without a text (uncertified).
- Printed page numbers were not re-read this round; round 1 confirmed them for BCHM, BMP23 and
  VDB04.
- Not opened in either round, as far as the round 1 reports say: KOL23 3.26, 4.20, 4.24, 4.29, 4.78,
  6.10, 6.11, 6.25–6.26; HAS03 §2; BGLM24 §1.5 and Construction 2.9; OHT22 Definition 3.1; HW23
  p. 21; LM22 4.13, 5.8, 5.10.
- No Lean was elaborated in this pass.

Source independence: 11 passages compared with 7 sources (BMP23, BCHM, KS25, KOL23, HP10, LM22, DW16), none shared beyond what a definition forces (the closest is the defining clause of LM22 11.6, a statement of a dozen words); largest share KOL23, 41 of the 201 citations by key in the body; contents compared with KOL23 (its chapters 1, 2, 3, 4, 6, 10, 11 are drawn on inside 0.5, 0.6, 3.4, 6.1, 8.1 and Layer 9, out of order): independent.

Research link: the notions are those in which Birkar–Cascini–Hacon–McKernan (2006), Bhatt et al. (2020), Hacon–Witaszek (2020), Lyu–Murayama (2022), Hu–Keel (2000), Donovan–Wemyss (2013), Kuznetsov–Shinder (2023), Hacking–Prokhorov (2008) and Kollár (2023) state their theorems; rests on the README's Summary and on the source texts read.

## Source issues

- **Error** in BMP23 at the paragraph after Definition 2.28, p. 21: the source says that with a log resolution every class except terminal and plt can be verified on the divisors of the resolution; it should except canonical (with nonzero boundary) and dlt as well; affects nothing.
- **Error** in BMP23 at the remark after Definition 2.28, p. 21: the source says the vanishing of the round-down of the boundary is automatic for terminal pairs; it should assume dimension at least 2; affects nothing.
- **Misprint** in KOL23 at Definition 10.40, p. 371: the source says a point is an ordinary double point when the rank of the quadratic part equals the dimension of the hypersurface; it should be the dimension of the ambient smooth variety; affects a stated result.
- **Misprint** in KOL23 at Definition 2.1, item (2.1.1), p. 68: the source says a locally stable pair has X proper, and lists properness again for stable pairs; it should omit properness from (2.1.1); affects a stated result.

## For the human reviewers

- Scope: the roadmap states definitions, elementary facts and worked examples, and none of its sources' theorems (README lines 14–15); its four headlines are an identity, an example, a computation and a uniqueness statement.
- Licence: KOL23 is read from the author's page as a draft of 30 August 2021 and cited in the draft's numbering, not that of the published book (README Conventions and References).
- Not tested: KM98, REI83 and HL10 have no text in the cache; the statements citing them (0.4 (iv), 2.3, 2.4, 3.1 (d), 6.1, 7.3) were checked as mathematics only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2dfe148479a29a90644cef8b3ad0c2b27b7886b4", "job": "RT-MinimalModelProgramDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
