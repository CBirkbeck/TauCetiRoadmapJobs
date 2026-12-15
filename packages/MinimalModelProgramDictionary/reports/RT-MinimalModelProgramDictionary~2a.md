<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35186#issuecomment-7739919305 -->
Red team round 2 pass a (claude) of 2dfe148

Verdict: needs_changes

**Source independence:** 22 passages compared with 11 sources, none shared beyond what a definition forces (the four conditions of KOL23 4.29 and the defining clause of LM22 11.6 are restated in the README's own words); largest share KOL23, 41 of 201 locators; contents compared with KOL23 (its chapters 1, 2, 3, 4, 6, 10 and 11 are drawn on inside 0.5, 0.6, 6.1, 8.1 and Layer 9, out of order and several to a section): independent.

**Research link:** the definitions are the vocabulary in which Birkar–Cascini–Hacon–McKernan (2006), Bhatt et al. (2020), Hacon–Witaszek (2020), Hu–Keel (2000), Donovan–Wemyss (2013), Kuznetsov–Shinder (2023), Hacking–Prokhorov (2008) and Kollár (2023) state their theorems; rests on the README's Summary and the source texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The ℚ-Gorenstein families of 8.1 include families none of whose fibres is ℚ-Gorenstein, because the definition drops the hypothesis under which HP10 states it

   An implementer who formalises 8.1 as written gets a predicate called ℚ-Gorenstein that says nothing
   about K being ℚ-Cartier, and the comparison with HP10 that 8.1 records is then false for it. 8.1
   (line 1680) defines f to be ℚ-Gorenstein when the reflexive powers ω^([m])_(X/S) commute with every
   base change, for flat f of finite type with (S₂) fibres, and cites HP10 Remark 2.2. HP10 states that
   equivalence for the deformations of its Definition 2.1, which starts from a normal surface whose
   canonical divisor is ℚ-Cartier (HP10 line 105), and its Remark 2.3 records that a ℚ-Gorenstein
   family has ω^([N])_(X/S) invertible for some N (HP10 line 117). The README's own Check shows the
   difference: "For X₀ normal over k and S a k-scheme, the product X₀ × S → S is ℚ-Gorenstein"
   (line 1719), with no condition on X₀. Take for X₀ the surface cone over (C₁, O(p)) of the last
   Check of 2.4 (line 847), a normal surface whose canonical class is not ℚ-Cartier, by that Check's
   own computation (n·K_(C₁) ∼ 2n·p for no n ≥ 1). Its product with any S satisfies 8.1's definition by
   the argument of line 1719 (the reflexive powers are pullbacks from X₀ and j_* commutes with flat
   base change), yet no ω^([N]) with N > 0 is invertible on it, against HP10 Remark 2.3.

   The smallest repair keeps "Kollár's condition" as the name of the base-change condition and adds
   the missing clause to the definition of a ℚ-Gorenstein family: Kollár's condition holds and, locally
   on X, ω^([N])_(X/S) is invertible for some N > 0 (equivalently, by HP10 Remark 2.3 in its setting,
   the fibres have ℚ-Cartier canonical class). The product Check then asks K_(X₀) to be ℚ-Cartier, and
   the cone becomes the negative control: it satisfies Kollár's condition and is not ℚ-Gorenstein.
   Tested on the instances of the layer: V(xy − z² − t) passes with N = 1 (8.1 (iii)); the μ₂-quotient
   of 8.2 passes with N = 2 (σ² is invariant); 8.1 (ii) still holds, since invertibility of ω^([N]) is
   kept by pullback under Kollár's condition; in 9.3 (c1) the sentence "so that f is ℚ-Gorenstein
   (8.1)" (line 2005) stays true: an slc fibre has canonical divisor ℝ-Cartier with integer
   coefficients, hence ℚ-Cartier (0.1 (ii)), and under Kollár's condition ω^([N])_(X/S) is flat over S
   with restriction ω^([N])_(X_s) to the fibre, so it is invertible near a point where the latter is.

One finding (P2), three small corrections, two format notes. Every finding and small correction of
round 1 is repaired at this head, and no repair introduced an error. The whole of
`packages/MinimalModelProgramDictionary/README.md` (2457 lines) and of
`packages/MinimalModelProgramDictionary/Suggested.lean` (94 lines) was read. No Lean was run (the
pass is read-only); the elaborated types supplied with the job were compared with the README. The
package makes no supplier addition (`additions.json` is `{"additions": []}`) and the pull request
changes nothing outside the package folder.

## Round 1, finding by finding

| round-1 remark | state at 2dfe148 | witness (README line) |
|---|---|---|
| 1a F01: the run of 4.2 (ii) is not the unique run with scaling | repaired | 4.2 now defines when a finite run *stops* (line 1128: "*stops* when λ_n = 0, or when some (K_(X_n) + Δ_n)-negative extremal ray R_n with (K_(X_n) + Δ_n + λ_nA_n)·R_n = 0 has a contraction that is a Mori fibre space structure"); (ii) and the Summary say "the only run … that stops" (lines 35–36, 1147); new Check "Stopping is not terminating" (line 1156). Recomputed: zero-step sequence has λ₀ = 1, (K + A)·(H − E) = 1 ≠ 0, so it does not stop; the one-step sequence stops at ℙ² with λ₁ = 3/4. |
| 1a F02: no Fano index in dimension 0 | repaired | line 1500–1501: "and of dimension n ≥ 1, the *Fano index* r(X) is the largest integer r ≥ 1"; "Prove that the index exists for every Gorenstein Fano variety of dimension n ≥ 1" (line 1504); negative Check Spec k (line 1523). 7.3 likewise has "dimension n ≥ 1" (line 1577). |
| 1a F03 / 1b C01: base change of relative ampleness cited to a section that does not state it | repaired | line 2039–2042 cites `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.of_isPullback`; it is in the 9.3 `*Needs:*` line (2048) and under "From Tau Ceti" (2329). Opened at the pin: `TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean`, stated for an arbitrary pullback square, with `IsRelativelyAmple` defined as ampleness over the preimage of every affine open, as the README says. |
| 1b F01: Cartier divisors on reducible schemes had no owner | repaired | 9.1 has the item "Cartier divisors" (lines 1820–1835) on reduced Noetherian X, with 𝒦_X, the sheaf O_X(A), Mumford Cartier divisors and their Weil divisors, and the Check on V(xy) ⊂ 𝔸³ (line 1871); Scope lists it as owned (line 2162). Recomputed: R = k[x, y, z]/(xy) has minimal primes (x), (y), z lies in neither and is a unit at the generic point (x, y) of the double line, div(z) = V(x, z) + V(y, z); on V(xy) ⊂ 𝔸² the function x + y vanishes at the node, which is the generic point of D there, so it is not Mumford. The repair report's correction of the round-1 test instance is right. |
| 1a C01 / 1b C02: global generation in 1.3 (ii) cited for proper bases only | repaired | line 576 cites `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_exists_generatingSections_tensor_tensorPow_of_isAmple`; opened at the pin (`TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Ample.lean`, namespace `TauCeti.AlgebraicGeometry.InvertibleSheaf`): any scheme, ample `L`, quasi-coherent `F` of finite type. |
| 1a C02: KOL23 1.38 is for projective snc pairs | repaired | line 1032: "stated there for projective snc pairs over a field". |
| 1a C03 / 1b C04: HK00 1.9 gives no Proj description | repaired | line 726: "The uniqueness of D-flips is a cited lemma (HK00, Definition 1.9). It is not stated." |
| 1a C04 / 1b N01: sentence of 1.1 on small and divisorial | repaired | line 507: "So a small f is never divisorial". |
| 1b C03: 4.2 needs 0.4 | repaired | line 1150: "*Needs:* 0.4, 4.1; …"; Dependencies line 1172. |
| 1a N01: NE(X/S) against the supplier's NE‾(X/S) | repaired | line 619: "(written NE‾(X/S) there)". |

## C01 — The volume of 9.4 is an intersection number on X_s, which the cited section defines only for integral subschemes

9.4 (line 2085) puts vol(X_s, Δ_s) := M^(−n)·(L_s^n·X_s) "with the intersection number of
AlgebraicModuliForArithmeticGeometryPartII §1.7". That section defines (L₁⋯L_d·V) "for an integral
closed subscheme V ⊂ X of dimension d" (its opening paragraph), while X_s is a demi-normal scheme
that is reducible in the first Check of 9.4 itself (nodal curves). The intended number is the sum
over the irreducible components of the reduced, pure-dimensional X_s, that is the degree of
c₁(L_s)^n ∩ [X_s]; saying so makes the definition match its supplier.

## C02 — 3.1 says that a log minimal model in sense (a) being a log terminal model in sense (c) "is BCHM Lemma 3.6.3"; the lemma is a criterion from which this follows

BCHM Lemma 3.6.3 (BCHM lines 1307–1317) is about any ℝ-Cartier D with φ_*D nef: φ is D-negative
when p^*D − q^*D′ pushes forward to an effective divisor whose support contains the φ-exceptional
divisors. The statement of line 966 is its application to D = K_X + Δ, using the strict inequality
of discrepancies of sense (a). "follows from BCHM Lemma 3.6.3 applied to D = K_X + Δ" is what the
source supports.

## C03 — The module docstring of `Suggested.lean` accounts for every clause of the Atiyah-flop headline except "each with a projective line as exceptional curve"

The Summary's headline (README line 32) has that clause; the docstring lists what is stated (smooth,
small, not ℚ-factorial) and what is not statable (crepancy, the degree F·ℓ = −1, the flop relation),
and is silent on the exceptional curve, so a reader cannot tell whether it was judged statable. Name
it in the docstring with what it lacks at the pins (a fibre over the vertex identified with a
projective line needs a projective line over a field; I found no declaration named
`ProjectiveSpace` under `Mathlib/AlgebraicGeometry` or `TauCeti/AlgebraicGeometry` at the pins, so
it would be built from `Proj` or from a projective bundle), or state it.

## N01 — In 6.4 the extension 0 → O_U^(r−1) → M → L → 0 (line 1437) uses r without introducing it; say that r − 1 is the minimal number of generators of H¹(U, L⁻¹).

## N02 — The third clause of the slc definition in 9.1 (line 1842) calls (X̄_i, (D̄ + Δ̄)|) lc "(0.4)", and 0.4 defines lc only when K + Δ is ℝ-Cartier; KOL23 11.11 makes the same remark (KOL23 lines 20298–20300). A word that the clause includes this hypothesis, or that it holds because the divisor is the pullback of K_X + Δ, would help.

## Supplier citations

Resolved this pass against the roadmaps on main (MultiplierIdealsOfPairsAndPointSeparation and
HamiltonianReduction lie in subfolders of `TauCetiRoadmap/`) and, for AlgebraicFoliations, at the
head of its open pull request, which is earlier in the merge order. "read" means the statement was
opened and compared this pass; "heading" means the section exists with that subject at this pass
and its statement was compared in round 1.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv), (v); §3.1 | yes | yes | read: f-ample over affine opens, Amp(X/S), ℝ-Cartier ampleness on integral X; §3.1 heading |
| Conventions | SchemeAndStackFoundations §0.21, §2.21 | yes | yes | read (`excellent_examples`, `NormalizedDualizing`) |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.7 | yes | yes | heading |
| 0.1 | SchemeAndStackFoundations §0.6, §3.4, §4.11 | yes | yes | heading |
| 0.2 | SchemeAndStackFoundations §0.6, §2.5, §2.7, §2.19, §2.20, §2.21 | yes | yes | §2.20 (`relativeDualizingModule_invertible_iff`), §2.21 (`NormalizedDualizing.localization_shift`) read; others heading |
| 0.2 | DeformationAndDerivedPatchingAlgebra §3.9 | yes | yes | heading |
| 0.2 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes | yes | read: normalized local duality H^j_𝔪(M) ≅ Hom(Ext^(−j)(M, ω), E) for finite M; the dimension function, dropping by one at an immediate specialization |
| 0.3, 0.4 | LogCalabiYauPairs §2.2, §2.3 | yes | yes | read: both conditions on the log pullback; the estimate ≥ −1 |
| 0.3, 0.4 | MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes | yes | heading; Checks only |
| 0.4 | SchemeAndStackFoundations §4.17 | yes | yes | heading |
| 0.5 | McKaySkewGroup §7.3 | yes | yes | read: (−2)-curves, Check for C₃ |
| 0.5 | AlgebraicModuliForArithmeticGeometryPartII §4.5 | yes | yes | read: regular surface proper over a field, as the Check arranges |
| 1.1 | SchemeAndStackFoundations §4.11 | yes | yes | heading |
| 1.3 | AlgebraicModuliForArithmeticGeometryPartII §1.1, §1.5, §1.6, §1.7, §3.3 | yes | yes | §1.7 (iv) read: numerical invariance of f-ampleness, Amp the interior of Nef; §3.3 read: semiample means f^*f_*L^m → L^m surjective for some m, so the cokernel of 1.3 (i) is zero |
| 1.4 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.4, §1.5, §3.1, §3.2 | yes | yes | heading |
| 1.5 | AlgebraicModuliForArithmeticGeometryPartII §3.3 | yes | yes | read |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7 | yes | yes | read (§1.7) |
| 2.1 | AlgebraicFoliations §7.5 | yes (open head, earlier in the order) | yes | read: K_F = −div(θ) on a normal integral scheme of finite type over k |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7, §3.1 | yes | yes | heading |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.7, §1.5, §3.1 | yes | yes | heading |
| 2.4 | SchemeAndStackFoundations §0.3 | yes | yes | heading |
| 2.4, 6.2 | AlgebraicVectorBundles §4.1, §4.2 | yes | yes | heading (§4.2 relative Spec) |
| 2.5 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7, §3.1 | yes | yes | heading |
| 3.1, 3.2 | AlgebraicModuliForArithmeticGeometryPartII §1.5, §3.3 | yes | yes | heading |
| 3.4 | SchemeAndStackFoundations §0.3; AlgebraicModuliForArithmeticGeometryPartII §1.7, §3.3 | yes | yes | heading |
| 3.4 | CanonicalModelsAndGonality §3.3 | yes | yes | heading; Check only |
| 4.2 | AlgebraicModuliForArithmeticGeometryPartII §1.4, §1.5 | yes | yes | heading |
| 5.1 | SchemeAndStackFoundations §3.4; AnalyticToricGeometryPartII §0.6 | yes | yes | heading |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1, §3.3; SchemeAndStackFoundations §4.7, §4.8, §4.10 | yes | yes | heading |
| 5.3 | SchemeAndStackFoundations §0.6; AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | read (§1.7) |
| 6.2 | HamiltonianReduction §R1.3, §R3.0a | yes | yes | heading |
| 6.3 | McKaySkewGroup §7.3 | yes | yes | read |
| 7 (opening), 7.1, 7.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 (i), (v); SchemeAndStackFoundations §1.18, §3.4, §5.2, §5.3 | yes | yes | §1.7 (i) read: Nakai–Moishezon over any field, for integral V of positive dimension; §1.18 read (`SchPseudofunctor` with groupoid fibres) |
| 7.3 | SchemeAndStackFoundations §0.6, §2.6, §5.1, §5.2, §5.3 | yes | yes | heading |
| 7.4 | SchemeAndStackFoundations §2.6; AlgebraicModuliForArithmeticGeometry §1.3 | yes | yes | heading (Plücker) |
| 8.1 | SchemeAndStackFoundations §0.6, §0.17, §2.6, §2.19, §2.20 | yes | yes | §2.20 read |
| 9.1 | SchemeAndStackFoundations §0.17, §0.20, §0.21, §2.19, §2.21; DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes | yes | §K0.7, §0.21 read |
| 9.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7; SchemeAndStackFoundations §4.15 | yes | yes | §1.7 read |
| 9.3 | SchemeAndStackFoundations §0.17, §0.21, §2.6, §2.19, §2.20, §2.21, §4.15 | yes | yes | §0.21 read (Dedekind domains of characteristic zero) |
| 9.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv) | yes | yes | now cited for the definition of f-ampleness only |
| 9.4 | SchemeAndStackFoundations §1.18, §4.15, §5.3 | yes | yes | heading |
| 9.4 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | in part | the intersection number is defined there for integral V: C01 |
| Scope, Downstream | JetSchemesAndArcSpaces §7.4; CrystallineCohomologyPartII | yes | yes | §7.4 heading; the sentence on a roadmap on the minimal model program in positive characteristic is in its introduction |

Dependency check (the brief's command), complete output:
`depcheck: 32 roadmaps, 128 edges, 0 problem(s)`. No UPWARD or CYCLE line. No cited roadmap is on
the list of roadmaps never to be cited.

## The pass: Suggested.lean

| declaration | section and context | instances computed | result |
|---|---|---|---|
| `IsQFactorial` (def) | Layer 0; `(X) [IsIntegral X] [IsNoetherian X]`, both in the elaborated type | m = 0 excluded by `0 < m`; Q = V(xy − z²): 2L = div(x) passes; node fails (below) | equals README 0.1 (line 143) |
| `IsSmall` (def) | Layer 1; `{X Y} (f : Y ⟶ X)`, no instance | Mathlib's order on points is the specialization preorder (`Mathlib/AlgebraicGeometry/Scheme.lean`), so coheight y = dim O_(Y,y); blow-up of a surface point: generic point of E has coheight 1, image outside the iso locus, not small; empty source and identity: vacuous, small; closed immersion of a point in a surface: coheight 0, not small | equals README 1.1 (line 488) |
| `nodeRing` (abbrev) | Layer 2; `(k) [Field k]` | X0·X1 − X2·X3 with 0,1,2,3 = x,y,z,w | real body |
| `planeIdealSheaf` (def) | Layer 2; `(k) [Field k] (j : Fin 4)` | j = 2: (x, z); j = 3: (x, w); j = 0: (x) principal; j = 1: (x, y) = V(x, zw), two planes | real body; the theorem restricts to j = 2, 3 |
| `smooth_and_isSmall_blowup_plane` | Layer 2; `[Field k]`, `j = 2 ∨ j = 3` kept | j = 2: charts z = xu, y = uw on (x, u, w) and x = zv, w = vy on (z, v, y), both 𝔸³ in every characteristic; iso locus Z minus the vertex (y unit: x = zw/y; w unit: z = xy/w); points over the vertex: ℓ, coheights 2 and 3; j = 0 would fail smoothness (the blow-up is Z), and is excluded | true as typed |
| `not_isQFactorial_node` | Layer 2; `[Field k] [IsDomain (nodeRing k)]` | (x, z)·O_X = O_X(−F) is the relative O(1), so F·ℓ = −1; a Cartier mP would pull back to mF of degree 0 on ℓ | true as typed; the instance hypothesis holds for every field |

Elaborated signatures: all six were compared with the README statements; none has lost a binder
and none differs from its statement. Padding: none (both theorems need the charts of the blow-up;
the pinned `TauCeti/AlgebraicGeometry/Blowup/Node.lean` treats the curve node xy = π²a, a different
object, and proves neither). Headline theorems (README lines 24–41): log pullbacks, the Atiyah
flop, a run with scaling, Cox sheaves. Parts (i) and (v) of the Atiyah flop are stated; the
docstring names the others as not statable, with the missing carriers, except for one clause (C03).
Checked at the pins: no dualizing complex of a scheme, no upper shriek functor and no canonical
sheaf of a normal scheme (the only canonical divisor is that of a curve, in
`TauCeti/AlgebraicGeometry/Modules/Differentials/Canonical.lean`); relative ampleness of a line
bundle class exists (`TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean`), strict
transforms of ℝ-Cartier divisors do not. No `set_option`, no `lemma`, no sorry'd data, imports by
module.

## The pass: README statements

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| Conventions, scaling witness | Bl_p ℙ², A = 4H − E | (K + tA)·E = t − 1; (K + tA)·(H − E) = 3t − 2; nef iff t ≥ 1 | sound |
| 0.1 (i)–(iv), Checks | Q; blow-up of 𝔸² | 2L = div(x); f^*div(x) = x̃ + E; m = 0 would make every X ℚ-factorial | sound |
| 0.2 δ, ω_X, (iv) | η; DVR; DVR with ω = R[3]; d = 1, d ≥ 2; 𝔭 with dim A/𝔭 + dim A_𝔭 < d | ω•_(X,x) = N[δ(x)] in degrees [−δ(η), −δ(x)]; δ = 2, 3, H^(−3) = R, H^(−1) = 0; Ext^n(C, ω) = 0 for n ≥ d since n + j ≥ 1; Ext^(d−1)(ω, ω) = 0 iff d ≠ 1; (K_A)_𝔭 = 0 in the short case | sound |
| 0.3 (i)–(v), Checks | blow-up of 𝔸²; two lines; vertex of the node; twisted ω•; ℙ¹ | a = 1; −1; (K + Z̃) restricts to f^*K + E, a = 1; twist gives 2; [0] − [∞] ∼ 0 pushes to itself ≠ 0 | sound |
| 0.4 (i)–(iv), Checks | r < c; disjoint lines; three lines; cones of degree d; (𝔸¹, [0]) | K + Δ̃ + E₁ = f^*(K + Δ) + (c − r)E₁; a ≥ −1 + (c − r); −2; −(a + 1)d = d(d − 3), a = 2 − d | sound |
| 0.5, 0.6 | A₁ in characteristic 2; ℂ²/Γ; xy; xy − zw; x² + y² + z² + t^m; cusp | (ΣaᵢEᵢ)·E_j = 0 for all j forces aᵢ = 0; ranks 2, 4, 3, 1 | sound |
| 1.1, 1.2 | identity; surface blow-up; small resolution; Bl_p ℙ² → ℙ² | coheights 1 and 2; K = f^*K + E | sound |
| 1.3 (i)–(iii), Checks | Bl_p ℙ²; node over Z; π_*O(mD) = 0 | Nef = ⟨H, H − E⟩; div(x) = F + F′; cokernel has support X when π_* vanishes, so movable gives π_* ≠ 0; D = Σ_(j≥2) s_jA_j + Σ_k (s₁/K)(A₁ + (K t_k/s₁)N_k) | sound |
| 1.4, 1.5 | Bl_p ℙ²; ℙ¹ × ℙ¹; genus ≥ 1; ℙ¹ with ½[0] | K·E = −1; 2g − 2 ≥ 0; H⁰(O(⌊m/2⌋)), Veronese k[x₀, x₁] | sound |
| 2.1–2.3 | c = 2; (iii) on the Atiyah flop; (−1, −1)-curve | strict transform of −D⁺ is −D, ample; −2 = K·C − 2 | sound |
| 2.4 (i)–(v), Checks | both charts; cone example over C₁ × C₂ | u = 1/v; ω of the cone over (C₂, L) is R(2) since K ∼ 2L; K_(X₁) = π₁^*(K_(C₁) − 2p), degree 0; O(D⁺) = π₂^*L, degree +1; Cl of the cone over (C₁, A) is Pic(C₁)/ℤA | sound |
| 2.5 Check | (ℙ², L + ½C) | 1 − 3/2 = −1/2; 1 − (1 + ½ + ½) = −1; −(K + Δ) = H | sound |
| 3.1–3.4, Checks | (ℙ², three lines), blow-up; (𝔸², 0) with E; blown-up surface; ℙ¹ | a(E) = 1 − 2 = −1; (K_Y + E)·E = −2; Proj of k in degree 0 is empty | sound (C02) |
| 4.1, 4.2 | zero-step run; A = 4H − E; A = 2H − E | λ₀ = 1, λ₁ = 3/4; K·(H − E) = −2, (K + A)·(H − E) = 1; t − 1 and t − 2, K + A = −H | sound |
| 5.1 (i)–(iii), Check over ℝ | χ₊(2L) = x, χ₋(2L) = −x | u² = x; u′² = −x, v′² = −z²/x = −y, u′v′ = −z; w(1, 0)² = −1 | sound |
| 5.2, 5.3, Checks | ℙ¹ × ℙ¹; Bl_p ℙ²; node | a birational contraction of surfaces is a morphism, and ℙ¹ × ℙ¹ has no negative curve, so it is the identity; ⟨H, H − E⟩ ∪ ⟨H, E⟩ = ⟨E, H − E⟩ | sound |
| 6.1–6.4, Checks | g = z − w; Y → Z; I = (x, z) | xy − z²; (as)(bt) = (at)(bs), [x : z] = [s : t]; I⁻¹ = (x, w)/x, I·I⁻¹ = (x, w, z, y) = m | sound (N01) |
| 7.1–7.4, Checks | ℙ³, Q, X₃, X₂,₂, X₄, Spec k; (ℙ¹)³; X₂,₃; O ⊕ O; O ⊕ ω | 64, 54, 24, 32, 4; 48 and d = 6; 6 and g = 4; slopes ≤ 0; 0 > −(g − 1) | sound |
| 8.1 definition and Checks | product X₀ × S with X₀ the cone of 2.4; xy − z² − t in characteristic 2 | Kollár's condition holds, no ω^([N]) invertible; partials (y, x, 0) | definition too wide: S01 |
| 8.2, Checks | ¼(1, 1); ⅓(1, 1); A₁ | d = 1, n = 2, a = 1, μ₄ acts by i; embedding dimensions 3 and 4; d = 2, n = 1 | sound |
| 9.1 | components through x; V(xy) ⊂ 𝔸³ and ⊂ 𝔸² | d_j − δ(x) is the common codimension; z Mumford, x + y not | sound (N02) |
| 9.2, Checks | ℙ¹ with 3 and 4 points; y² = x^p − t over 𝔽_p(t) | 1, 0, 2/3; m_P = (y), genus (p − 1)/2, deg K = p − 3 | sound |
| 9.3 (i), (ii), Checks | R[x, y]/(xy − t); D = V(x − y) | kernel of x ↦ t⁻¹, y ↦ t² is (x²y − 1), maximal of height 1, and (x, y) has height 2; fibre k[x]/(x²) at the node | sound |
| 9.4, Checks | ℙ¹ with four points of weight 2/3; reducible nodal curve | −2 + 8/3 = 2/3; (L·X_s) needs the sum over components | sound (C01) |

## Verified sound

- Declarations read: 6 of 6, each against its elaborated signature and its README statement.
- Targets read: all 39 sections of Layers 0–9 with every Check, the Summary, Conventions, Scope,
  Downstream consumers and the supplier contracts.
- Round-1 remarks checked: 14 (eight of pass a, six of pass b), ten after merging duplicates, all
  repaired.
- Checks: every Check bullet read; those with numerical or algebraic content recomputed (table
  above); none is false. The product Check of 8.1 is true for the definition as written and is the
  witness of S01.
- Locators opened this pass: 50, with attention to those round 1 left unopened. KOL23 (24): 1.41,
  2.1, 2.2, 2.3, 2.18, 2.44, 3.1, 3.26 with (3.26.4) and (3.26.7), 3.40, 4.20, 4.29, 4.78, 6.11 and
  6.11.5, 6.19, 6.20, 6.21, 6.25, 6.26, 6.27, 10.40, 11.9, 11.10, 11.11, 11.34, with the printed
  pages 32, 133, 139, 152, 228, 230, 231, 404, 405 and 412 read from the running heads. HP10 (6):
  Definition 2.1, Remarks 2.2 and 2.3, Definition 2.6, Proposition 2.7, the T_d-singularities,
  pages 3–5. KS25 (3): §1.1, Definition 1.2, Conventions. BCHM (6): Lemma 3.6.3, Definition 3.6.4,
  Lemma 3.6.5 (1), Definition 3.6.6, Remark 3.6.7, Remark 3.10.9. BGLM24 (2): Construction 2.9,
  Remark 2.10. OHT22 (2): Definition 2.1 (7), Definition 3.1. AAB25 (1): Definition 3.35. LM22 (2):
  Definitions 11.5, 11.6. Stacks (1): Lemma 21.2, Tag 0AWM. HW23 (2): plt in §2, the standard set.
  HAS03 (1): the weight conditions of §2. All carry what they are cited for, except as S01 and C02
  say.
- Sibling citations checked: 43 rows above; every cited section exists on main (or, for
  AlgebraicFoliations, at its open head) with the subject named.
- Pinned declarations opened this pass: `IsRelativelyAmple` and `.of_isPullback`,
  `eventually_exists_generatingSections_tensor_tensorPow_of_isAmple`, `isoLocus`,
  `toWeilDivisorHom`, `IsModification`, Mathlib's `Preorder` instance on the points of a scheme.
- Ownership: searched, by object, the roadmaps on main, the board's packages and the 34 open pull
  requests whose files were available for ℚ-factoriality, small morphisms, Cox rings and Mori dream
  spaces, slc and demi-normal schemes, contraction algebras, Mukai bundles, T-singularities and
  ℚ-Gorenstein families, flopping contractions, Gieseker stability, log minimal models. No second
  owner; no fully qualified name of `Suggested.lean` is declared elsewhere (the `IsSmall` of
  ModelCategories is in another namespace and is another notion). Ownership against the other open
  pull requests was not checked.
- Policy: no pull-request number, process narrative, machine path, `lemma`, `set_option` or gap
  wording in the README or the Lean file.

## Not verifiable

- KM98 (Chapters 3, 5, 6; Lemma 2.45), REI83 §0 and HL10 §1.2: cited by locator without a text.
- Not opened this pass and relied on from round 1: BMP23 (beyond its definition of standard
  coefficients), BIR12, HK00, ADHL, DW16, VDB04, BW25, KOL97, CS25, the remaining Stacks tags.
- KOL23 Definition–Lemma 4.24 and 6.10: located, not read.
- Whether `Suggested.lean` elaborates was not rerun; the file is unchanged since round 1.
- That the T-singularities of 8.2, defined through Zariski-local smoothings over the local ring of
  a curve, depend only on the completed local ring: not checked.

Source independence: 22 passages compared with 11 sources, none shared beyond what a definition forces (the four conditions of KOL23 4.29 and the defining clause of LM22 11.6 are restated in the README's own words); largest share KOL23, 41 of 201 locators; contents compared with KOL23 (its chapters 1, 2, 3, 4, 6, 10 and 11 are drawn on inside 0.5, 0.6, 6.1, 8.1 and Layer 9, out of order and several to a section): independent.

Research link: the definitions are the vocabulary in which Birkar–Cascini–Hacon–McKernan (2006), Bhatt et al. (2020), Hacon–Witaszek (2020), Hu–Keel (2000), Donovan–Wemyss (2013), Kuznetsov–Shinder (2023), Hacking–Prokhorov (2008) and Kollár (2023) state their theorems; rests on the README's Summary and the source texts read.

## Source issues

- **Misprint** in KOL23 at Definition 10.40, p. 371: the source says a point is an ordinary double point when the rank of the quadratic part equals the dimension of the hypersurface at the point; it should be the dimension of the ambient smooth variety there; affects a stated result.
- **Misprint** in KOL23 at Definition 2.1, item (2.1.1), p. 68: the source says a locally stable pair has a proper underlying scheme, and lists properness again as an extra condition for stable pairs; it should omit properness from (2.1.1); affects a stated result.

## For the human reviewers

- Scope: the roadmap states definitions, elementary facts and worked examples, and none of its sources' theorems (README lines 14–15); its four headlines are an identity, an example, a computation and a uniqueness statement.
- Licence: KOL23 is read as the author-page draft of 30 August 2021 and cited in the draft's numbering, not that of the published book (README line 120 and References).
- Not tested: KM98, REI83 and HL10 have no text available; the statements citing them (0.4 (iv), 2.3, 2.4, 3.1 (d), 6.1, 7.3) were checked as mathematics only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2dfe148479a29a90644cef8b3ad0c2b27b7886b4", "job": "RT-MinimalModelProgramDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
