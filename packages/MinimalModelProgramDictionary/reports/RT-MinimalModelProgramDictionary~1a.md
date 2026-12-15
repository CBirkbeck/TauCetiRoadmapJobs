<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35186#issuecomment-7738048379 -->
Red team round 1 pass a (claude) of 3b92220

Verdict: needs_changes

**Source independence:** 20 passages compared with 13 sources, none shared beyond the wording a definition forces; largest share KOL23, 40 of about 200 locators; contents compared with KOL23 (chapters 1–4, 6, 10, 11 are all drawn on inside Layer 9 and in 0.5, 0.6, 6.1, out of order): independent.

**Research link:** its definitions are the vocabulary in which Birkar–Cascini–Hacon–McKernan (BCHM), Bhatt et al. (BMP23), Hacon–Witaszek (HW23), Hu–Keel (HK00), Donovan–Wemyss (DW16), Kuznetsov–Shinder (KS25) and Kollár (KOL23) state their theorems; rests on the README's Summary and the source texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The run of 4.2 (ii) is not "the unique run with scaling of A": as 4.1 and 4.2 are worded, the sequence with no step is also a run with scaling of A, and it terminates

   The headline "A run with scaling" (Summary, line 35) and the last bullet of 4.2 (ii) (line 1143)
   claim uniqueness, so an implementer who formalises 4.1 and 4.2 as written cannot prove it. A run
   (4.1, line 1080) is any finite or ℕ-indexed sequence, so the one-term sequence (Bl_p ℙ², 0) is a
   run; the three data of 4.2 (lines 1122–1124) constrain only the rays "of step i" and the pairs
   (X_(i+1), …), so for a sequence with no step they hold vacuously, with λ₀ = 1. By 4.1 (line 1093)
   that run terminates, because the contraction of *some* negative extremal ray is a Mori fibre space
   structure: the ray ℝ_(≥0)·[H − E] has K·(H − E) = −3 + 1 = −2 < 0, and its contraction
   Bl_p ℙ² → ℙ¹ has ρ = 1 and −K of degree 2 on the fibres. But (K + A)·(H − E) = H·(H − E) = 1 ≠ 0,
   so this is not the run the text intends. The stopping sentence of 4.2 (line 1126) speaks of "the contraction
   of R_i" at the last index, a ray the definition never introduces there.

   The smallest repair: in 4.2, say that a run with scaling *stops* at its last index n when λ_n = 0,
   or when a (K_(X_n) + Δ_n)-negative extremal ray R_n with (K_(X_n) + Δ_n + λ_nA_n)·R_n = 0 has a
   contraction that is a Mori fibre space structure; and state (ii) and the headline as "the unique
   run with scaling of A that stops". On the instance: at X₀ the ray must be [E] (the ray [H − E] has
   (K + A)·R = 1), so the zero-step sequence does not stop; on ℙ² with λ₁ = 3/4 the one ray has
   (K + ¾A₁)·line = 0 and gives ℙ² → Spec k, so the sequence (Bl_p ℙ², ℙ²) stops there and is the
   only one that does.

2. **F02** (P2) The Fano index of 7.1 does not exist for a Fano variety of dimension 0

   7.1 asks to "prove that the index exists" for every Gorenstein Fano variety (lines 1488–1498), and
   the Conventions make Spec k a variety (line 87). For X = Spec k: K_X = 0 is Cartier, −K_X is ample
   (every invertible sheaf on a finite k-scheme is ample, as the last Check of
   AlgebraicModuliForArithmeticGeometryPartII §1.7 records), and ω_X⁻¹ ≅ O ≅ O^(⊗r) for every r ≥ 1,
   so there is no largest r. The proof's bound r ≤ ((−K_X)^n)^(1/n) has no meaning for n = 0. The
   repair is the hypothesis dim X ≥ 1 in the definition of the index and in the "Prove" sentence
   (for n ≥ 1 the argument stands: (L^n) ≥ 1 gives r^n ≤ (−K_X)^n); Spec k can be kept as a
   negative-control Check.

3. **F03** (P2) 9.3 (ii) cites AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv) for the base change of relative ampleness, which that section does not state

   The last step of 9.3 (ii) (line 1999), and through it 9.4 (ii), rests on "relative ampleness is
   kept by base change". §1.7 (iv) of the supplier is the relative Kleiman criterion over a Noetherian
   base (ampleness from positivity on NE, the interior of the nef cone, dependence on the numerical
   class); the words "base change" do not occur in §1.7, and its API lists only restriction to closed
   subschemes, field extension and finite pullback. The statement used is in the pinned Tau Ceti:
   `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.of_isPullback`
   (`TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean`), for an arbitrary pullback square.
   Cite that declaration in 9.3 (ii), in its `*Needs:*` line and under "From Tau Ceti"; §1.7 (iv) stays
   in the `*Needs:*` line for the definition of f-ampleness only.

Three findings (all P2), four small corrections, one format note. The whole of
`packages/MinimalModelProgramDictionary/README.md` (2403 lines) and of
`packages/MinimalModelProgramDictionary/Suggested.lean` (94 lines) was read. No Lean was run in this
pass (it is read-only): the elaborated types of the six declarations were compared with the
README statements, and none differs from its statement. The package makes no supplier addition
(`additions.json` is empty) and changes nothing outside its folder.

## C01 — In 1.3 (ii) the global generation of π_*O_X(mD) ⊗ A^n is cited only for S proper over a Noetherian affine scheme, while the statement is for every S with an ample sheaf

The hypothesis of (ii) (line 572) allows S quasi-projective and not proper; the citation
(AlgebraicModuliForArithmeticGeometry §1.2, whose `serreGeneration` assumes X proper over a
Noetherian ring) does not cover that case, and the affine case needs no citation. The pinned Tau
Ceti has the general statement: `eventually_exists_generatingSections_tensor_tensorPow_of_isAmple`
in `TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Ample.lean` (a finite-type quasi-coherent
module twisted by high powers of an ample invertible sheaf is globally generated). Citing it covers
all three cases.

## C02 — 3.4 attributes its log canonical model to KOL23 Definition 1.38, which defines it only for projective snc pairs over a field

KOL23 Definition 1.38 (KOL23 line 1297) starts from a projective snc pair (X, D) and the ring
⊕ H⁰(m(K_X + D)); 3.4 (line 1023) takes any pair projective over S with K_X + Δ ℚ-Cartier. The
extension is the roadmap's, as 3.3 says of BMP23's terminalizations ("stated there for klt input").
A clause of the same kind here ("stated there for projective snc pairs over a field") keeps a reader
from looking for the relative, singular form in the source.

## C03 — 2.1 cites HK00 Definition 1.9 for the description of the D-flip as Proj_Z ⊕_m f_*O_X(⌊mD⌋), which is not there

HK00 1.9 (HK00 lines 141–147) says that the D-flip is unique and refers to Kollár–Mori; it gives no
Proj description. Line 723 should cite HK00 1.9 for the uniqueness only, and KM98 (by the locator
the author holds) for the Proj formula, or drop the formula.

## C04 — "Prove that a small f has no exceptional divisor. So when Exc(f) ≠ ∅ it is not divisorial" (1.1, line 506) reads as if a small f could be divisorial when Exc(f) = ∅

A small f is never divisorial; what the sentence means is that a small f with Exc(f) ≠ ∅ is neither
an isomorphism nor divisorial. Saying that removes the ambiguity.

## N01 — NE(X/S) in 1.4, 4.2 and the Conventions denotes the closed cone, which the supplier (AlgebraicModuliForArithmeticGeometryPartII §1.4) writes NE‾(X/S), reserving NE(X/S) for the cone before closure; a word at line 616 ("written NE‾(X/S) there") would do.

## Supplier citations

Resolved against the cited roadmaps on main (two of them, MultiplierIdealsOfPairsAndPointSeparation
and HamiltonianReduction, lie in subfolders of `TauCetiRoadmap/` on main) and, for
AlgebraicFoliations, at the head of its open pull request, which is earlier in the merge order.
"Read" means the section's statement was opened and compared; "heading" means only that the section
exists with that subject.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv), (v); §3.1 | yes | yes | read: f-ample via `IsRelAmple`, ℝ-Cartier ampleness in (v), `IsContraction` in §3.1 |
| Conventions | SchemeAndStackFoundations §0.21, §2.21 | yes | yes | read |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.7 | yes | yes | read; its quadric cone is the projective one in ℙ³, same computation 2ℓ = div(x) |
| 0.1 | SchemeAndStackFoundations §0.6, §3.4, §4.11 | yes | yes | §3.4 read (Cl = ℤ/2 for the quadric cone); §0.6 read; §4.11 heading |
| 0.2 | SchemeAndStackFoundations §0.6, §2.5, §2.7, §2.19, §2.20, §2.21 | yes | yes | §2.7 (`depth_localCohomology_vanishing`), §2.20, §2.21 (`shift_unique`, `NormalizedDualizing.localization_shift`, RHom(ω, ω)) read; §2.5, §2.19 heading |
| 0.2 | DeformationAndDerivedPatchingAlgebra §3.9 | yes | yes | read: K_A = H^(−d)(ω) |
| 0.2 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes | yes | read: normalized local duality for finite modules; the dimension function dropping by one |
| 0.2, 0.3, 0.4 | LogCalabiYauPairs §2.2, §2.3 | yes | yes | read: discrepancy via a generator of (ω^m(mΔ))^∨∨, both conditions on the log pullback, the local estimate for a regular local ring |
| 0.3, 0.4 | MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes | yes | heading (discrepancies, klt and lc); Checks only |
| 0.4 | SchemeAndStackFoundations §4.17 | yes | yes | read |
| 0.5 | McKaySkewGroup §7.3 | yes | yes | read: Checks for C₂ and C₃ |
| 0.5 | AlgebraicModuliForArithmeticGeometryPartII §4.5 | yes | yes | read: regular surface proper over a field, as the Check arranges |
| 1.1 | SchemeAndStackFoundations §4.11 | yes | yes | heading |
| 1.3 | AlgebraicModuliForArithmeticGeometryPartII §1.1, §1.5, §1.6, §1.7, §3.3 | yes | yes | read; N¹(X/S) = Num ⊗ ℝ, numerical invariance of f-ampleness in (iv) |
| 1.3 | AlgebraicModuliForArithmeticGeometry §1.2 | yes | in part | covers S proper over a Noetherian ring only: C01 |
| 1.4 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.4, §1.5, §3.1, §3.2 | yes | yes | read; notation N01 |
| 1.5 | AlgebraicModuliForArithmeticGeometryPartII §3.3 | yes | yes | read: R(X/S, L) |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7 | yes | yes | read |
| 2.1 | AlgebraicFoliations §7.5 | yes (open head, earlier in the order) | yes | read: K_F on a normal integral scheme of finite type over k |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7, §3.1 | yes | yes | read; its Scope excludes flips and the cone theorem, as 2.2 says |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.7, §1.5, §3.1 | yes | yes | read |
| 2.4 | SchemeAndStackFoundations §0.3 | yes | yes | read: O(1), `relativeProj_veronese` |
| 2.4, 6.2 | AlgebraicVectorBundles §4.1, §4.2 | yes | yes | read: Layer 4, relative Spec of Sym |
| 2.5 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7, §3.1 | yes | yes | read |
| 3.1, 3.2 | AlgebraicModuliForArithmeticGeometryPartII §1.5, §3.3 | yes | yes | read |
| 3.4 | SchemeAndStackFoundations §0.3; AlgebraicModuliForArithmeticGeometryPartII §1.7, §3.3 | yes | yes | read |
| 3.4 | CanonicalModelsAndGonality §3.3 | yes | yes | read: the canonical model of a curve there; Check only |
| 4.2 | AlgebraicModuliForArithmeticGeometryPartII §1.4, §1.5 | yes | yes | read |
| 5.1 | SchemeAndStackFoundations §3.4; AnalyticToricGeometryPartII §0.6 | yes | yes | read |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1, §3.3; SchemeAndStackFoundations §4.7, §4.8, §4.10 | yes | yes | §4.10 read (`algebraize_hom`); §4.7, §4.8 heading |
| 5.3 | SchemeAndStackFoundations §0.6; AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | read |
| 6.2 | HamiltonianReduction §R1.3, §R3.0a | yes | yes | heading (moment maps; regular reduction) |
| 6.3 | McKaySkewGroup §7.3 | yes | yes | read: C₃ has two exceptional curves |
| 7 (opening), 7.1, 7.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 (i), (v); SchemeAndStackFoundations §1.18, §3.4, §5.2, §5.3 | yes | yes | §1.7, §1.18 (`SchPseudofunctor`, groupoid fibres), §5.3 read; §5.2 heading |
| 7.3 | SchemeAndStackFoundations §0.6, §2.6, §5.1, §5.2, §5.3 | yes | yes | §2.6, §5.3 read; §5.1, §5.2 heading |
| 7.4 | SchemeAndStackFoundations §2.6; AlgebraicModuliForArithmeticGeometry §1.3 | yes | yes | §1.3 heading (Plücker) |
| 8.1 | SchemeAndStackFoundations §0.6, §0.17, §2.6, §2.19, §2.20 | yes | yes | §2.20 read (invertible exactly on the Gorenstein locus, base change); §0.17 heading |
| 9.1 | SchemeAndStackFoundations §0.17, §0.20, §0.21, §2.19, §2.21; DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes | yes | §0.20, §0.21, §2.21, §K0.7 read |
| 9.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7; SchemeAndStackFoundations §4.15 | yes | yes | read |
| 9.3 | SchemeAndStackFoundations §0.17, §0.21, §2.6, §2.19, §2.20, §2.21, §4.15 | yes | yes | §0.21 read (Dedekind domains of characteristic zero) |
| 9.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv) | yes | no, for base change | R03 |
| 9.4 | SchemeAndStackFoundations §1.18, §4.15, §5.3; AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | read |
| Scope | JetSchemesAndArcSpaces §7.4; CrystallineCohomologyPartII | yes | yes | §7.4 heading; WO-rationality is in its Layer 5 |

Dependency check (the brief's command), output: `depcheck: 32 roadmaps, 128 edges, 0 problem(s)`.
No UPWARD or CYCLE line. Every cited roadmap is on main or earlier in the merge order; none is on the
list of roadmaps never to be cited.

## The pass: Suggested.lean

| declaration | section and context | instances computed | result |
|---|---|---|---|
| `IsQFactorial` (def) | Layer 0; `(X) [IsIntegral X] [IsNoetherian X]`, both in the elaborated type | m = 0 excluded by `0 < m` (else every X passes); Q = V(xy − z²): 2L = div(x), passes; node: fails (below) | equals README 0.1 |
| `IsSmall` (def) | Layer 1; `{X Y} (f : Y ⟶ X)`, no instance | blow-up of a surface point: the generic point of E has coheight 1 and image outside the iso locus, so not small; identity: no point outside the iso locus, small | equals README 1.1; coheight for the specialization order is dim O_(Y,y) |
| `nodeRing` (abbrev) | Layer 2; `(k) [Field k]` | variables 0,1,2,3 = x,y,z,w; relation X0·X1 − X2·X3 | real body |
| `planeIdealSheaf` (def) | Layer 2; `(k) [Field k] (j : Fin 4)` | j = 2: (x, z); j = 3: (x, w); j = 1: V(x, y) = V(x, zw), not a plane; j = 0: (x) | real body; the theorem restricts to j = 2, 3 |
| `smooth_and_isSmall_blowup_plane` | Layer 2 | charts (x, u, w) with z = xu, y = uw and (z, v, y) with x = zv, w = vy, both 𝔸³, any characteristic; iso locus = Z minus the vertex; points over the vertex: ℓ ≅ ℙ¹, coheights 3 (closed) and 2 (generic) | true as typed, for j = 2 and j = 3 |
| `not_isQFactorial_node` | Layer 2; `[IsDomain (nodeRing k)]` explicit | if mP = div of a Cartier divisor, its pullback is mF (they agree off ℓ, of codimension 2), of degree 0 on ℓ; but (x, z)·O_X = O_X(−F) is the relative O(1), so F·ℓ = −1 | true as typed; the instance hypothesis is satisfiable for every field |

Padding: none. Both theorems need the charts of the blow-up; neither follows from one library lemma.
Headline theorems (four, Summary lines 24–41): log pullbacks, the Atiyah flop, a run with scaling,
Cox sheaves. Only parts (i) and (v) of the Atiyah flop are statable at the pins, and they are
stated; the module docstring names the other three and the rest of the Atiyah flop with the missing
carriers (dualizing complexes and K_X; relative ampleness of ℝ-Cartier strict transforms; extremal
contractions and runs; class-group-graded sheaves of algebras). I found no canonical sheaf of a
normal scheme, no run and no Cox sheaf in the pinned libraries. No `set_option`, no `lemma`, no
sorry'd data, no placeholder, imports by module.

## The pass: README statements

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 0.1 (i)–(iv), Checks | Q = V(xy − z²); blow-up of 𝔸² | 2L = div(x); √2·L = (√2/2)div(x); f^*div(x) = x̃ + E, f_*E = 0 | sound |
| 0.2 δ and ω_X | η; codimension-one x; DVR with ω = R[3] | ω•_(X,x) = R[1 + δ(x)] = R[δ(η)]; δ(closed) = 2, δ(η) = 3, H^(−3) = R, H^(−1) = 0 | sound |
| 0.2 (iv) route | d ≥ 2, d = 1; prime 𝔭 with dim A/𝔭 + dim A_𝔭 < d | Ext^k(K_A, ω) sits between Ext^(k+d)(ω, ω) and Ext^(k+d+1)(C, ω): zero for k ≥ −1, k ≠ −d; (K_A)_𝔭 = 0 in the short case | sound |
| 0.3 (i)–(v), Checks | blow-up of 𝔸²; two lines; vertex of the node; twisted ω•; ℙ¹ with [0] − [∞] | a = 1; 1 − 2 = −1; 3 − 2 = 1; twisted gives 2; only B = 0 pushes to Δ | sound |
| 0.4 (i)–(iv), Checks | c = 1; blow-up formula; three lines; cones of degree d; (𝔸¹, [0]) | a(E; X, Δ) = a(E; X₁, Δ̃ + E₁) + (c − r)ord_E(E₁) from K = f^*K + (c−1)E₁ and f^*Δ = Δ̃ + rE₁; 1 − 3 = −2; 2 − d | sound |
| 0.5, 0.6 | A₁; cubic cone; xy = 0; xy = zw; x²+y²+z²+t^m; cusp | ranks 2 = dim Y, 4, 3, 1 | sound |
| 1.1–1.2 | small resolutions; surface blow-up; Bl_p ℙ² → ℙ² | K = f^*K + E, E ≥ 0 exceptional | sound (wording: C04) |
| 1.3 (i)–(iii), Checks | Bl_p ℙ²; the node over Z | Nef = ⟨H, H − E⟩, Eff = ⟨E, H − E⟩; div(x) = F + F′ so F′ ∼ −F; (s₁/K)A₁ + t_kN_k = (s₁/K)(A₁ + rN_k) | sound (citation: C01) |
| 1.4, 1.5 | Bl_p ℙ²; genus g ≥ 1; ℙ¹ with K and ½[0] | K·E = −1; 2g − 2 ≥ 0; H⁰(O(−2m)) = 0; Veronese = k[x₀, x₁] | sound |
| 2.1–2.3 | c = 2; D·C = 0; (−1, −1)-curve | −2 = K·C − 2 | sound (citation: C03) |
| 2.4 (i)–(v), Checks | both charts; vertex blow-up; the cone example with C₁, C₂ of genus 2 | y′ = z′w′; K_(X₁) = π₁^*(K_(C₁) − 2p), degree 2 − 2 = 0; D⁺ has sheaf π₂^*L, degree +1; Cl of the fibre cone = Pic(C₁)/ℤ·A | sound |
| 2.5 Checks | (ℙ², L + ½C) | a(E₁) = 1 − 3/2 = −1/2; a(E₂) = 1 − (1 + ½ + ½) = −1; −(K + Δ) = H | sound |
| 3.1–3.4, Checks | (ℙ², three lines) and its blow-up; (𝔸², 0) with E; blown-up surface | 1 − 2 = −1 so K_Y + Δ_Y = f^*(K + Δ); (K_Y + E)·E = −2; Proj of k in degree 0 is empty | sound (attribution: C02) |
| 4.1 | zero-step run; (ℙ², L + ½C) | (K + Δ)·line = −3 + 1 + 1 = −1 | sound |
| 4.2 (i), (ii), Checks | A = 4H − E; A = 2H − E; the zero-step sequence | (K + tA)·E = t − 1, (K + tA)·(H − E) = 3t − 2; λ₀ = 1, λ₁ = 3/4; t − 1 and t − 2 for 2H − E; K·(H − E) = −2, (K + A)·(H − E) = 1 | values sound; uniqueness fails as worded: R01 |
| 5.1 (i)–(iii), Check over ℝ | χ₊(2L) = x, χ₋(2L) = −x | u² = x; u′² = −x, v′² = −y, u′v′ = −z; w(1, 0)² = −1 has no real solution | sound |
| 5.2, 5.3, Checks | ℙⁿ; Bl_p ℙ²; the node | ⟨H, H − E⟩ ∪ ⟨H, E⟩ = ⟨E, H − E⟩; ℝ_(≥0)[−F] ∪ ℝ_(≥0)[F] = N¹ | sound |
| 6.1–6.4, Checks | g = z − w; characteristic 2; the map Y → Z; I = (x, z) | xy − z²; (x + y + z)² + t^m; (as)(bt) = (at)(bs); I·I⁻¹ = (x², xw, xz, zw)/x = (x, w, z, y) = m | sound |
| 7.1 Checks | ℙ³, Q, X₃, X₂,₂, X₄; Spec k | 64, 54, 24, 32, 4; r ≤ 4, 3, 2, 3 (32 ≠ 27·n), 1; Spec k: every r | Checks sound; existence fails in dimension 0: R02 |
| 7.2–7.4, Checks | (ℙ¹)³; X₂,₃; ℙ¹ slopes; O ⊕ ω | 48, d = 6; (−K)³ = 6, g = 4; p(O(a), m) = a + m + 1; slope 0 > −(g − 1) | sound |
| 8.1, 8.2, Checks | xy − z² − t in characteristic 2; ¼(1, 1); ⅓(1, 1) | partials (y, x, 0); d = 1, n = 2, a = 1; embedding dimensions 3 and 4 | sound |
| 9.1–9.4, Checks | xy; curve y² = x^p − t over 𝔽_p(t); R[x, y]/(xy − t); D = V(x − y); ℙ¹ with four points | genus (p − 1)/2, deg K = p − 3; heights 2 and 1; fibre k[x]/(x²) at the node; −2 + 8/3 = 2/3, −2 + 2 = 0 | sound (citation: R03) |

## Verified sound

- Declarations read: 6 of 6, each against its elaborated signature and its README statement.
- Targets read: all 39 sections of Layers 0–9 with every Check, the Conventions, Scope and the
  supplier contracts.
- Checks: all 149 Check bullets read, and those with numerical or algebraic content recomputed
  (the values are in the table above); none is false; the statement the Checks of 4.2 and 7.1
  serve is repaired by R01 and R02.
- Locators opened in the cached texts: about 75, in BCHM (10: 3.6.1–3.6.4, 3.6.6, 3.6.7, 3.10.1,
  3.10.4, 3.10.6, 3.10.9, with their printed pages), BMP23 (12), Stacks (5 tags), KOL23 (14),
  HW23 (2), LM22 (5), HK00 (5), BIR12 (3), DW16 (5), VDB04 (4), BW25 (2), KS25 (2), HP10 (5),
  ADHL (3), BGLM24 (1), AAB25 (2), OHT22 (1), KOL97 (3), CS25 (1). All carry the statement they are
  cited for, except as C02 and C03 say. The three places where the README departs from a source on
  purpose (KOL23 10.40, KOL23 2.1, BMP23 after 2.28) were checked and are right: Source issues.
- Sibling citations checked: 43 rows above, covering every `*Needs:*` item that names a roadmap.
- Pinned declarations: the Tau Ceti names and the Mathlib names of the supplier contracts exist
  at the pins in the files named; hypotheses read for `IsModification`, `isoLocus`,
  `mem_isoLocus_of_coheight_eq_one` (reduced source, integral normal locally Noetherian target),
  `toWeilDivisorHom_injective` and `_surjective`, `IsProjective`, `sheafMul`, `IsSNCSupport`,
  `canonicalDivisorOfSeparating`.
- Ownership: no fully qualified name of `Suggested.lean` is declared by another roadmap; the narrower
  discrepancy notions of LogCalabiYauPairs, MultiplierIdealsOfPairsAndPointSeparation and
  JetSchemesAndArcSpaces are cited and compared, not restated. Ownership against open pull
  requests was checked for the open heads available to this pass; no second owner was found.
- Policy: no pull-request number, process narrative, machine path, `lemma` or `set_option`; every
  target has a locator or is the roadmap's own definition with a cited convention.

## Not verifiable

- KM98, REI83 and HL10 are cited by locator without a text (uncertified): Lemma 2.45, Chapters 3, 5,
  6, §0 and §1.2 were not opened.
- Printed page numbers were confirmed for BCHM, BMP23 and VDB04 only; for the other sources the
  item numbers were confirmed and the pages were not.
- Not opened: KOL23 2.18, 2.44 (body), 3.26, 4.20, 4.24, 4.29, 4.78, 6.10, 6.11, 6.25–6.26;
  KS25 Definition 1.1, Conventions and Lemma 2.12; HAS03 §2; BGLM24 §1.5, Definition 2.7 and
  Construction 2.9; OHT22 Definition 3.1 (body); HW23 p. 21; BMP23 §2.1 and §9; LM22 4.13, 5.8, 5.10
  (bodies); the Checks of HamiltonianReduction §R1.3 and §R3.0a.
- No Lean was elaborated in this pass.

Source independence: 20 passages compared with 13 sources, none shared beyond the wording a
definition forces; largest share KOL23, 40 of about 200 locators; contents compared with KOL23
(chapters 1–4, 6, 10, 11 are all drawn on inside Layer 9 and in 0.5, 0.6, 6.1, out of order): independent.

Research link: its definitions are the vocabulary in which Birkar–Cascini–Hacon–McKernan (BCHM), Bhatt et al. (BMP23), Hacon–Witaszek (HW23), Hu–Keel (HK00), Donovan–Wemyss (DW16), Kuznetsov–Shinder (KS25) and Kollár (KOL23) state their theorems; rests on the README's Summary and the source texts read.

## Source issues

- **Misprint** in KOL23 at Definition 10.40, p. 371: the source says a point is an ordinary double point when the rank of the quadratic part equals the dimension of the hypersurface X at p; it should be the dimension of the ambient smooth variety Y at p, as for the curve node xy = 0; affects a stated result.
- **Misprint** in KOL23 at Definition 2.1, item (2.1.1), p. 68: the source says a locally stable pair has X proper, and then lists properness again as an extra condition for stable pairs; it should omit properness from (2.1.1); affects a stated result.
- **Error** in BMP23 at the remark after Definition 2.28, p. 21: the source says the vanishing of the round-down of the boundary is automatic for terminal pairs; it should assume dimension at least 2, since the affine line with a point of coefficient 1 is terminal; affects nothing.

## For the human reviewers

- Scope: the roadmap states definitions, elementary facts and worked examples only, and no theorem of its sources (README lines 14–15); its four headlines are an identity, an example, a computation and a uniqueness statement.
- Licence: KOL23 is read from the author's page as a draft of 30 August 2021 and cited in the draft's numbering, not in that of the published book (README line 119 and References).
- Not tested: KM98, REI83 and HL10 have no text in the cache; the statements citing them (0.4 (iv), 2.3, 2.4, 3.1 (d), 6.1, 7.3) were checked as mathematics only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3b92220b45a99ef51adac79f2ea09017d214a9e9", "job": "RT-MinimalModelProgramDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
