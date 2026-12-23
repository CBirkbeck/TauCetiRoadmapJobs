# Review of TwistedBundlesAndHermitianPencilsPartIII (pull request #8113 at 0f6964b)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired: `Suggested.lean` now states the descent statement (18.2, 18.1) and the extension statement (19.2, 19.1) through the exchange morphism of extension by zero, the four statements say what the README says, and they elaborate with `sorry` as the only warning. The sampled locators, the routes, the Checks and the supplier citations were checked again and hold. There is one format note and no small correction; one question of licence is left for the human reviewers.

## Deferred findings

- D01 — stands

## N01 — The reason given for "`pairExchange` is an isomorphism" is that the two sheaves have the same stalks, which by itself shows nothing about the map

In Conventions (vii) (line 182), in the module docstring of `Suggested.lean` (line 26) and in the docstring of `pairExchange` (line 101) the sentence reads "It is an isomorphism, both sides having stalk ℤ/n at the geometric points of V and 0 at the others." The claim is true, for the reason the construction already contains: after restriction to V the map is the stated identification, so it is bijective on stalks at the points of V, and at the other points both stalks vanish. Wording such as "it induces the identification on stalks at the geometric points of V, and both stalks vanish at the others" would say that.

## Earlier findings

- R01 — repaired. `Suggested.lean` declares `pairExchange`, `IsPairPullback`, `isPairPullback_of_vanishesOnCurves` (18.2), `isPairPullback_of_vanishesOnCurves_of_isAlgebraic` (18.1), `exists_markedCover_extends` (19.2) and `exists_markedCover_extends_of_isAlgebraic` (19.1); Conventions (vii) now reads "In this form `Suggested.lean` states 18.2 as `isPairPullback_of_vanishesOnCurves`", and the sentence "So none of the headline theorems is statable at the pins" is gone from the README and the docstring.
- C01 — not repaired: deferred (D01)
- C02 — repaired. The description now reads "`Suggested.lean` states, each with `sorry`, the descent of curve-zero classes along a finite map of pairs (README 18.2, …)" and "with `sorry` as the only warning, on the four stated theorems", which is what the head shows.
- C03 — repaired. Step (2) of 22.4 now reads "if r were constant with value in good(g), δ would generate near bad(δ), so bad(δ) would be empty".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conv. (vii), `pairExchange`, `IsPairPullback` | f : ℙ¹ → Spec k, U = Spec k, n ≥ 2 invertible; zero morphism in its place; v = 0 | H²(ℙ¹; ℤ/n) = ℤ/n, H²(Spec k; ℤ/n) = 0, so only v = 0 passes; with 0 every v passes; v = 0 always passes (w = 0, proved by `simp`) | Check true and separating | N01 (wording) |
| Conv. (vii), direction of the maps in `pairExchange` | the square `morphismRestrict_ι f U`; the constant-sheaf comparison of `Sheaf.H.pullback` | (f ∣_ U) ≫ U.ι = (f ⁻¹ᵁ U).ι ≫ f; c : ℤ_X → f^*ℤ_Y is the inverse of `smallEtalePullbackConstantSheafIso` | every factor an isomorphism before transposition | none |
| `IsCurve`, `VanishesOnCurves` vs TwistedBundlesAndHermitianPencils Conv. (ii) | smooth of rel. dim. 1, projective, connected; k-morphisms h with h ≫ sX = sC | same three conditions; `ConnectedSpace` gives nonempty; constants included on both sides | same notion | none |
| 17.2 extension along a marked cover (sample) | n = 1; Z = X; X = S × F | all groups 0; 0 = 0; projection splits the fibre inclusion | matches `Cover.Extends` (all cartesian squares there, one here, 17.2(a)) | none |
| 17.3 one affine fibre (sample) | ℙ² ∖ line, ℙ² ∖ conic, ℙ² | 𝔸²; affine (O(2) ample); proper of dim 2, not affine | matches `OneAffine` | none |
| 17.5 curve-zero on dim ≤ 1 (sample) | nodal cubic in degree 1; ℙ², n = 2 | loop class ≠ 0 but zero on curves (H¹(ℙ¹) = 0); h restricts to generator on a line | degree 2 needed; matches `vanish` (char > 0 there) | none |
| 18.1 descent, filed form (sample) | hypothesis by hypothesis against `Transport.descend` | projective, integral, dim 2; D integral dim 1; Q separated f.t.; finite; preimage; V ∋ f(x), x ∈ ∂P; (n : k) ≠ 0: identical | same statement | none |
| 18.2 descent (headline) | P = ℙ², ∂P conic, n = 2; identity; n = 1; n = p | H²(ℙ², conic; ℤ/2) = ℤ/2 with π(v) = h, curve-zero subgroup 0; every class descends; 0; route uses affine vanishing for all torsion (no invertibility) | holds for n ≥ 1; Lean has 0 < n, README n ≥ 1 | none |
| 18.2 in Lean | P = Q = ℙ², f = id, U_Q = ℙ² ∖ line, V = ⊤ | hypotheses consistent (not vacuous); one-tactic probe leaves goal `0 = H.map (pairExchange …) v` open | a real target | none |
| 19.1 extension, filed form (sample) | hypothesis by hypothesis against `Transport.lift` | S projective smooth rel. dim. 1 integral; φ ∉ U; p proper, smooth over U; D → S smooth over U; one affine fibre; ℓ prime ≠ 0 in k; t: identical | same statement | none |
| 19.2 extension (headline, sample) | U = ∅; constant family; n = p in the Legendre family; empty affine fibre | no cover exists but σ ∈ U excludes it; identity cover; H¹ = ℤ/p vs 0, not lisse; all R^i = 0 on U | holds; n invertible needed | none |
| 19.2 route (6), Leray | d₂ : E^(0,2) → E^(2,1), d₃ : E^(0,2) → E^(3,0) | both targets H^a(W, R^b), a > 0, b < 2, supported on m: 0 | edge map onto | none |
| 19.2 in Lean | m ≫ W.ι ≫ f = φ and φ ≫ sS = 𝟙 | m ≫ W.ι ≫ sB = 𝟙, so m is a k-point; X_W = pullback p (W.ι ≫ f), fibre over m, boundary preimage of O | matches 17.1, 17.2; probe leaves it open | none |
| 20.1 paths and jets (sample) | product path; τ = σ² | X_j = P.X × Spec k[τ]/τ^j, ∅ for j = 0; first jet nonreduced | matches `Panel.Path` | none |
| 20.2 dilated families (sample) | P.X × C, δ = 1; O(−1) on ℙ¹ | H ⊗ H_x⁻¹ = O = π^*Δ; deg −1 < 0 excluded | matches `Dilation` | none |
| 20.3 evaluations (sample) | constant family; δ(c) = 0 | ι_j iso of k[τ]/τ^j-thickenings; ι_1^*π^*δ = 0 ≠ 1 | matches `Dilation.Eval` | none |
| 20.5 painted flags (sample) | corner section σ | σ^*m_(b,j) = ink section if j = i, else 0; trivialised: δ_(ij) | matches `Painted`, `Painted.pull`, `Painted.unique` | none |
| 21.2 existence of dilatations (sample) | x = v, δ = t^N; x = 0, δ = t; flatness without noetherian | k[t,u] flat; k[t,u]/(tu) has t-torsion u; δu − x regular on (A ⊗ M)[u] whenever x is regular on A ⊗ M (coefficient induction from degree 0) | holds; matches `sprout_exists` | none |
| 22.2 echoes on pairs (sample) | S = Y; S = ∅ | H^q(Y, E) = 0 ⟺ H^q(Y) ≅ H^q(E); identity | matches `Echo.pair` (all degrees) | none |
| 22.4 depth statement (headline, sample) | X = B × 𝔸¹, x = v, g = t; r constant | H^q_(t=0)(𝔸²) = H^q_0(𝔸¹) = ℤ/n at q = 2, 0 else; constant r gives bad(δ) = ∅ or δ = 0 | holds; matches `eventually_deep` | none |
| 23.1 docks and fairness (sample) | z² = xy − b·w² | b ≠ 0 smooth; b = 0 singular at z = x = y = 0 | matches `Dock`, `Fair`, `Dock.fair` | none |
| 23.4 travel (headline) | step (6): orders at m; unit ink, r = id | good(δ) = r⁻¹(U) ∪ {m} = W; deg Δ = e·κ − μ ≤ e·κ − 1; δ = 1, Δ = O | holds; cost = N·deg Λ_g as in `travel` | none |
| 24.2 sufficiency (sample) | n = 1; m = 0; n = 5, u = 2 | groups 0, r = 0 allowed only at n = 1; c·π(α) = 0; r′ = 3r | matches `Sufficient` (digits in `Fin n`, r coprime to n) | none |
| 25.1 geometric deformation (headline) | p = 2, e = 1; ℓ = p; quantifier order | d = 3 ≥ 2; excluded; ∃ data ∀ t, as in `GeometricDeformation.move` | same statement | none |
| EtaleCohomologyFoundations §F.2.8 (used by 17.4, 18.2) | nodal cubic; X′ = Z = {0} ⊂ 𝔸¹; Z = ∅ | H¹(Y) = ℤ/n; stalks at 1: ℤ/n vs 0; topological invariance | hypothesis needed, statement holds | none |
| SchemeAndStackFoundations §5.14 (used by 21.x, 22.4) | (c) u = 0; (d) quotient by δ; (e) Tor | {x = 0} ⊂ P; (O/(δ, x))[u]; Tor_q^A(O/I, −) = 0 for q ≥ 2, so I^n flat by induction | holds | none |
| AdicEtaleGeometry §A1.17 (used by 22.4) | ℤ[X]/(X² − 7), p = 14 and p = 2 | 14 = X·2X − 2(X² − 7); mod 7, H + J = (X) ∌ 2 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.2 | TwistedBundlesAndHermitianPencils §4.3 | #7673 at 2c3f882 | yes | H^i(X, Z) = H^i(X, j_!j^*A), maps of pairs |
| 17.4 | EtaleCohomologyFoundations §F.2.8 | added here | yes | proper, universal homeomorphism off Z, D⁺ torsion |
| 17.4 | EtaleCohomologyFoundations §F.3 | main | yes | affine vanishing for every torsion sheaf |
| 17.5 | SchemeAndStackFoundations §0.20 | main | yes | finite integral closure |
| 17.5 | SchemeAndStackFoundations §4.13 | main | yes | regular schemes, curves |
| 17.5 | EtaleCohomologyFoundations §F.0.4 | main | yes | topological invariance |
| 17.5 | TwistedBundlesAndHermitianPencils §4.4 | #7673 | yes | curve-zero |
| 18.2 | TwistedBundlesAndHermitianPencils §4.3 | #7673 | yes | LES, naturality of ∂ |
| 18.2 | TwistedBundlesAndHermitianPencils §4.4 | #7673 | yes | curve-zero over alg. closed k |
| 18.2 | EtaleCohomologyFoundations §F.2.8 | added here | yes | isomorphism case |
| 19.2 | TwistedBundlesAndHermitianPencils §4.3 | #7673 | yes | pairs |
| 19.2 | EtaleCohomologyFoundations §0.7 | main | yes | j_!, open–closed sequence |
| 19.2 | EtaleCohomologyFoundations §F.0.2 | main | yes | lisseMonodromyEquiv |
| 19.2 | EtaleCohomologyFoundations §F.2.1 | main | yes | proper base change, any torsion |
| 19.2 | EtaleCohomologyFoundations §F.2.3 | main | yes | smooth ULA, cospecialisation |
| 19.2 | EtaleCohomologyFoundations §F.3 | main | yes | finiteness, lisse direct images |
| 19.2 | EtaleDualityAndPerverseSheaves §4.1 | main | yes | (d) smooth affine H^i_c = 0, i < d |
| 19.2 | SchemeAndStackFoundations §0.20 | main | yes | normalisation finite |
| 19.2 | SchemeAndStackFoundations §2.2 | main | yes | Leray |
| 19.2 | SchemeAndStackFoundations §2.11 | main | yes | finite pushforward exact, integral base change |
| 19.2 | SchemeAndStackFoundations §4.13 | main | yes | normal dim 1 ⇒ regular |
| 19.2 | RankGapsOnThickCrosses Conventions (iii) | #7685 at 0eaa575 | yes | (EB) |
| 20.1 | RankGapsOnThickCrosses §1.1 | #7685 | yes | flags, pullback |
| 20.1 | RankGapsOnThickCrosses §1.2 | #7685 | yes | split flags, panels |
| 20.2 | RankGapsOnThickCrosses §1.1 | #7685 | yes | H, H_x |
| 20.2 | RankGapsOnThickCrosses §1.2 | #7685 | yes | flag over π in degree d |
| 20.2 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | main | yes | degree, divisor formula ⇒ ≥ 0 |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §1.2 | #7915 at ebd44f1 | yes | (a) over every base |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | ink, marks, (e)(i)–(iii) |
| 20.5 | RankGapsOnThickCrosses §1.1 | #7685 | yes | marks in H ⊗ H_x⁻¹ on U_z |
| 20.5 | RankGapsOnThickCrosses §1.2 | #7685 | yes | split: σ^*m = δ_ij |
| 21.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | gauges (a) |
| 21.1 | SchemeAndStackFoundations §5.14 | added here | yes | (a)–(c) |
| 21.2 | SchemeAndStackFoundations §5.14 | added here | yes | (a), (c), (d), (e) |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §1.2 | #7915 | yes | cover of the plane |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | families, ink |
| 21.3 | RankGapsOnThickCrosses §1.2 | #7685 | yes | over π in degree d |
| 21.3 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | main | yes | deg ≥ 0 |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §1.2 | #7915 | yes | D_M → B × ℙ¹ cover of degree d |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | marks, ink |
| 21.4 | RankGapsOnThickCrosses §1.1 | #7685 | yes | flag data |
| 21.4 | RankGapsOnThickCrosses §1.2 | #7685 | yes | flag over base |
| 21.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | main | yes | deg ≥ 0 |
| 22.1 | EtaleCohomologyFoundations §0.7 | main | yes | supports, excision, Mayer–Vietoris |
| 22.1 | PurityForFlatCohomology §0.2 | main | yes | étale excision; smooth group = étale supports |
| 22.2 | TwistedBundlesAndHermitianPencils §4.3 | #7673 | yes | relative complexes |
| 22.2 | EtaleCohomologyFoundations §0.7 | main | yes | localisation triangles |
| 22.2 | SchemeAndStackFoundations §2.11 | main | yes | finite pushforward |
| 22.2 | RankGapsOnThickCrosses Conventions (iii) | #7685 | yes | (EB) |
| 22.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | gauges, base curves |
| 22.4 | AdicEtaleGeometry §A1.0.4 | main | yes | henselian-approximate-solutions, t nonzerodivisor |
| 22.4 | AdicEtaleGeometry §A1.17 | added here | yes | uniform h |
| 22.4 | SchemeAndStackFoundations §0.12 | main | yes | henselisation of a pair |
| 22.4 | SchemeAndStackFoundations §0.13 | main | yes | ind-étale, flat |
| 22.4 | SchemeAndStackFoundations §0.14 | main | yes | henselian pairs |
| 22.4 | SchemeAndStackFoundations §5.14 | added here | yes | local form, uniqueness |
| 22.4 | LefschetzPencilsAndVanishingCycles §2.5 | main | yes | homotopy lemma, k-schemes, any T |
| 22.4 | AdicSpacesPartIII §R2.1 | main | yes | adic-local-flatness-criterion, noetherian case |
| 22.4 | EtaleCohomologyFoundations §0.7 | main | yes | supports |
| 22.4 | PurityForFlatCohomology §0.2 | main | yes | étale excision |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | #7915 | yes | proper flat |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | contains, (e)(i) |
| 23.1 | RankGapsOnThickCrosses §1.2 | #7685 | yes | panels |
| 23.2 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | (e)(iii) |
| 23.2 | RankGapsOnThickCrosses §1.2 | #7685 | yes | split flags |
| 23.4 | RankGapsOnThickCrosses §1.2 | #7685 | yes | H_x ample ⇒ complement affine |
| 23.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | main | yes | deg r^*Λ = e·deg Λ |
| 24.1 | RankGapsOnThickCrosses §1.1 | #7685 | yes | pulled-back flags |
| 24.1 | RankGapsOnThickCrosses §1.2 | #7685 | yes | marked points |
| 24.2 | TwistedBundlesAndHermitianPencils §1.1 | #7673 | yes | Kummer c₁ |
| 24.2 | TwistedBundlesAndHermitianPencils §4.3 | #7673 | yes | π, pullback |
| 24.2 | TwistedBundlesAndHermitianPencils §4.4 | #7673 | yes | curve-zero |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §1.1 | #7915 | yes | spectral covers |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | #7915 | yes | sheets |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.2 | #7915 | yes | (d) degree p^e + 1 |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.3 | #7915 | yes | ν iso near corners |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | (e)(i)–(ii) |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §3.2 | #7915 | yes | (d) pencil over ℙ¹ |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §4.3 | #7915 | yes | (b) lattice, every r prime to ℓ^t; (d)–(e) |
| 25.1 | RankGapsOnThickCrosses §1.2 | #7685 | yes | panel integrality, dims |

- Downstream use: 25.1 (the roadmap's purpose; Summary and Downstream consumers), 8 clauses: k algebraically closed, algebraic over 𝔽_p → Mathlib `IsAlgClosed`, `CharP`, `Algebra.IsAlgebraic`; Y smooth projective integral surface → Mathlib, Tau Ceti `IsProjective`; panel U with U.X, D_U smooth → RankGapsOnThickCrosses §1.2; f an isomorphism over a nonempty open → Mathlib; data → 24.1 (20.1, RankGapsOnThickCrosses §§1.1–1.2); lattice clause → TwistedBundlesAndHermitianPencils Conventions (iii), §1.1; transport clause → TwistedBundlesAndHermitianPencils §§4.3–4.4, 20.2, 20.4; one datum for all t → quantifier order of 25.1. Not statable at the pins (panels, c₁), as the docstring says.
- Downstream use: 18.2, 7 clauses: algebraically closed k → Mathlib; pairs, π → `pairCoefficients`, `pairToAbsolute`; f^*u → `IsPairPullback` (`pairExchange`, `etalePullbackH`); P projective, integral, dim 2 → Tau Ceti `IsProjective`, Mathlib; ∂P integral of dim 1 → Mathlib `IsClosedImmersion`; Q, f, V → Mathlib; curve-zero → `VanishesOnCurves`. Stated in `Suggested.lean`; the statement needed no hypothesis beyond the README's.
- Downstream use: 19.2, 6 clauses: curve S, U, φ ∉ U → `IsCurve`, Mathlib; p proper, smooth over U, D → S smooth over U → Mathlib; affine fibre → Mathlib `IsAffineOpen`, `SmoothOfRelativeDimension`; n invertible → Mathlib; marked cover → `MarkedCover` (17.1); extends → `MarkedCover.Extends` (17.2). Stated in `Suggested.lean`.
- Overlap check: read TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, DivisorClassesOnSurfacesOverFiniteFields, EtaleDualityAndPerverseSheavesPartII, CrystallineCohomologyPartII, DeligneWeightsAndPurityPartII. Sheets, families, gauges, pencil, endpoint: TwistedBundlesAndHermitianPencilsPartII (cited). Pairs, curve-zero classes, root data, c₁: TwistedBundlesAndHermitianPencils (cited). Flags, panels: RankGapsOnThickCrosses (cited). (R₀), J7: DivisorClassesOnSurfacesOverFiniteFields (named, not a supplier). Nothing else shared; no roadmap on main states proper excision for étale cohomology (ArcTopologyAndDescent §§1.3–1.4 gives the h-descent route, which Scope and ownership names) or dilatations of a section.
- Source locators checked: the 15 sampled targets and 23.3, 24.1, 25.1 against OAI26lib at 25d68c0 (Transport, TransportDescent, TransportProof, Path, Dilation, Family, Sprout, SproutExists, SproutBase, Echo, Sweep, Dock, Fair, Spec, Shape, Travel, Bridge, Main); 14 OAI26TCD page locators (running head read on p. 50); MRR20 Definition 2.1, Lemma 2.5, Propositions 2.6, 2.9, 2.16; Elkik §0.2 (running head 555); StacksEtale 0EW5, 0EW3. All correct; the README flags none as unverified.
- Library declarations opened at the pins: Tau Ceti `Sheaf.H.pullback` (`CategoryTheory/Sites/SheafCohomology/Pullback.lean`), `smallEtalePullbackConstantSheafIso`, `smallEtalePullbackSquareIso` (`AlgebraicGeometry/Sites/Etale/Pullback.lean`), `smallEtaleExtensionByZero`, `smallEtaleExtensionByZeroAdjunction`, `smallEtaleExtensionByZeroCompSmallEtalePullbackIso` and the whole declaration list of `AlgebraicGeometry/Sites/Etale/ExtensionByZero.lean` (no base change of j_! along a morphism of schemes there: the README's claim holds), `IsProjective`, `Sheaf.relativeH'`, `InvertibleSheaf`, `LineBundleClass.IsAmple`, `totalSpace`, `Ideal.affineBlowup`, `IsWeaklyRegular.associatedGradedEquiv`, `smooth_of_isRegularLocalRing_stalk`; Mathlib `Algebra.IsSmoothAt.of_formallySmooth_fiber` (`RingTheory/Smooth/Fiber.lean`), `Scheme.Hom.smoothLocus`, `morphismRestrict_ι`. All exist as named.
- Cross-roadmap citations resolved: the 80 of the table, at main and at the heads named there (the three open suppliers are at the heads the previous review read); each cited section opened, and read in full where the changed passages rest on it (TwistedBundlesAndHermitianPencils Conventions (i)–(ii), §§4.3–4.4; EtaleCohomologyFoundations §F.3, whose affine vanishing puts no condition on the torsion orders, as 17.4 needs at n = p; AdicEtaleGeometry §A1.0.4, non-noetherian form; AdicSpacesPartIII §R2.1).
- Automatic checks: all passed. Dependency check: `depcheck: 89 roadmaps, 368 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e30fd475c4c3`. No supplier gap in the folder or the three additions.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings and nothing else; no `set_option`, no sorry'd data. The 15 elaborated signatures were compared with the README (no binder lost). One-tactic probe (`simp`, `rfl`, `infer_instance`, `trivial`, `exact ⟨0, by simp⟩`) on a copy of the file: none of the four theorems closes. `metadata.toml` has `core = true` (math.AG).
- Pull request text: title and description read against the head; every sentence holds (new roadmap, three supplier additions, the four stated theorems, the §5.14 collision). The summary block opens "Why Tau Ceti wants it" with the end goal the README's Summary gives.
- Filed text: 10 sections compared (Conventions (i)–(v), §§17–26 and the closing paragraph of board issue 40712); departures: none. 18.1, 19.1, 23.3 carry the filed forms beside the added general 18.2, 19.2, 23.4; the filed "DCS §5(b)" is named as the home of (R₀) and not cited as a supplier (DivisorClassesOnSurfacesOverFiniteFields is later in the merge order), the case used being SchemeAndStackFoundations §§0.20 and 4.13.

Source independence: 27 passages compared with 5 sources (OAI26lib: 18 declarations in 17 files, also against the docstrings of `Suggested.lean`; OAI26TCD: Proposition 8.3, Lemma 8.5, Lemma 10.3, Remark 10.4; MRR20: 2; Elkik: 1; StacksEtale: 2), none shared beyond standard terms; largest share OAI26lib, 30 of 52 locators; contents compared with OAI26lib's file list: the sections follow its SurfaceTate and SurfaceDeformation files only in the order the Needs lines force (25.1 needs 18.1, 23.3, 24.2; 23.4 needs 19.2, 21.4, 22.4), and the layering and the general forms 18.2, 19.2, 23.4 are the roadmap's own: independent.

Research link: 25.1 is the geometric deformation statement, one of the class inputs from which OpenAI's formal library derives the exclusion statement (OAI26lib, 2026, SurfaceDeformation/Bridge.lean and Main.lean), which lies behind the Tate conjecture for divisors over finite fields (OAI26TCD, 2026, sections 8–10). This rests on the README's Summary and the files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"). OAI26lib (openai/math at 25d68c0, read) carries every headline and notion: descend, lift, eventually_deep, travel, GeometricDeformation.move, Sprout, Echo, Dock. OAI26TCD §1.3 builds on arithmetic tensor geometry. Field: algebraic geometry. No cited author matches CBirkbeck. 18.2, 19.2 and 23.4 only generalise carried statements.

## Not verifiable

- OAI26lib files named only as secondary locators and not fetched: SurfaceTate/Family.lean, Cover.lean, Split.lean, Puncture.lean, Edge.lean (19.2, 17.6); SurfaceDeformation/Principal.lean (21.2), Hull.lean (21.3–21.4), EchoGlue.lean, Tube.lean, TubeLocal.lean, EchoTube.lean, Lift.lean, LiftRing.lean, Correction.lean, Deep.lean (22.4), Route.lean, Passage.lean, Clip.lean, TravelEval.lean, JetShift.lean, Embark.lean (23.2–23.3); the files under NumberTheory/Transcendence (18.2, 19.2, 21.1, 24.2); BoundedGerbeExponent and Assembly/TateSurface.lean (Scope and ownership). Each section's main declaration was checked.
- Whether another library already states one of the 15 declarations was searched by the constants of each conclusion only (no hit); the search by docstring was not available.

## Source issues

- none

## For the human reviewers

- Licence: `MarkedCover` and the four theorems of `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/Suggested.lean` track `Cover`, `Transport.descend` and `Transport.lift` of openai/math, SurfaceTate/Transport.lean, field by field under other names; that repository's licence was not read here.
