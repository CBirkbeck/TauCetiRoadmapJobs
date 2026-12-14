# Review of GeometricCurrents (pull request #6212 at 7da0b3f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 608 changed lines since `5fb24ec`. Accepted with no finding: all thirteen new sections (G3b–G3c, G4c–G4k, G6.5a, G6.7) were tested on instances, every Check was recomputed and found true, the routes and *Needs:* lines are complete, the Ambrosio–Kirchheim locators match the preprint, and GeometricMeasureTheory §7.1–§7.3 and Varifolds §8.3 state what is cited. There are eight small corrections and three format notes, none blocking: five concern the change (no source cited for G4c–G6.7, a wrong preprint date, "G5–G7" ranges that still take in the new G6 subitems, a description sentence contradicted by G4d, and |0| = 0 missing from G4d's norm axioms), and six concern untouched text, one new (the pinned Tau Ceti has Euclidean integral currents, which `Suggested.lean` says no library has) and five still open from the previous review. Nothing is left for a human to decide.

## C01 — The eleven new sections from G4c to G6.7 cite no source for their definitions

A reader who wants to compare a normalisation with the literature has nowhere to look. Examples are the reduced multiplicity in `(−p/2, p/2]` and the formula `M^p = ∫ dist(θ, pℤ) dHᵏ` of G4e, the bound `1 ≤ Q ≤ p/2` for flat singular points modulo p in G4k, and the constant `c εⁿ` of strict minimality in G6.5a. G3b and G3c carry exact Ambrosio–Kirchheim locators. G4c–G4k, G6.5a and G6.7 carry none, and the References give Federer and Simon without section numbers. Locators from the works these definitions were taken from would close this, one per section. For G6.5a that would presumably be Hardt and Simon's paper on area-minimizing hypersurfaces with isolated singularities (1985); I have not opened that paper, so I give no number.

## C02 — The References date the Ambrosio–Kirchheim preprint "21 February 2000"; it is dated 8 March 2000

The new clause in the Ambrosio–Kirchheim entry ends "numbered as in the preprint dated 21 February 2000" (References, line 1883). The cached preprint's title page carries the date March 8, 2000. The Max Planck Institute record behind the link gives 08.03.00 as both the received and the published date. The 21 is the preprint number, 21/2000. Writing "numbered as in MPI MiS preprint 21/2000 (8 March 2000)" fixes it.

## C03 — The rewritten ranges "G5–G7" still take in the new subitems G6.5a and G6.7

The two PositiveMass sentences were rewritten so that they would not take in the new sections. They now read "using G3, G3a, G4–G4b and G5–G7" (line 1785) and "applying G3, G3a, G4–G4b and G5–G7" (line 1790). G6.5a (strictly minimizing cones) and G6.7 (varifolds modulo p) are subitems of G6, so the range G5–G7 still includes them, and PositiveMass uses neither. The description's claim that the rewritten ranges "now name exactly the sections they named before" is therefore not quite true either. Writing "G5, G6.1–G6.6 and G7" would make both sentences exact. The same range in PositiveMass's own lines belongs to that folder's review.

## C04 — The description says chains with coefficients in a general normed group are not defined; G4d defines them

Under "Not included", the description says "Chains with coefficients in a general normed group, which one paper mentions, are not defined." G4d defines polyhedral and flat chains over any abelian group with a norm under which it is complete (lines 884–916), and the opening paragraph of the README says so (lines 23–24). The sentence was probably written for an earlier head. It would be correct to say that G4d defines them for every complete normed abelian group, and that the identification with flat chains modulo p (G4e) is not a target.

## C05 — Untouched text: `Suggested.lean`, module docstring, says no library has integral currents; the pinned Tau Ceti has them in Euclidean space

The docstring says the other headlines are not statable because each needs integral currents, "which neither library has". It adds that Tau Ceti has countably rectifiable sets "but no integer-rectifiable currents". At the pin, `TauCeti/Analysis/Distribution/Rectifiable/IntegerRectifiable.lean` declares `Distribution.IsIntegerRectifiable`. `TauCeti/Analysis/Distribution/Rectifiable/Integral.lean` declares `Distribution.IsLocallyIntegral`, `Distribution.IsIntegralCurrent` and `Distribution.IsCompactlySupportedIntegralCurrent`. `TauCeti/Analysis/Distribution/Rectifiable/ChainComplex.lean` declares `Distribution.compactlySupportedIntegralCurrentChainComplex`, with its relative version. All of these are on open subsets of a finite-dimensional real inner-product space.

With these declarations, G5's existence of mass-minimizing integral fillings in Euclidean space can be stated. The following statement elaborates at the pins, importing only `TauCeti.Analysis.Distribution.Rectifiable.Integral` and opening `TopologicalSpace`, `TestFunction`, `ContinuousLinearMap` and the scoped `Distributions`, with only the `sorry` warning:

```lean
theorem plateau {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    [MeasurableSpace V] [BorelSpace V] {k : ℕ} (B : 𝓓((⊤ : Opens V), V [⋀^Fin k]→L[ℝ] ℝ) →L[ℝ] ℝ)
    (hB : ∃ S : 𝓓((⊤ : Opens V), V [⋀^Fin (k + 1)]→L[ℝ] ℝ) →L[ℝ] ℝ,
      Distribution.IsCompactlySupportedIntegralCurrent S ∧ S ∘L extDerivCLM = B) :
    ∃ T : 𝓓((⊤ : Opens V), V [⋀^Fin (k + 1)]→L[ℝ] ℝ) →L[ℝ] ℝ,
      Distribution.IsCompactlySupportedIntegralCurrent T ∧ T ∘L extDerivCLM = B ∧
      ∀ S : 𝓓((⊤ : Opens V), V [⋀^Fin (k + 1)]→L[ℝ] ℝ) →L[ℝ] ℝ,
        Distribution.IsCompactlySupportedIntegralCurrent S → S ∘L extDerivCLM = B →
          Distribution.mass T ≤ Distribution.mass S := by
  sorry
```

A separate pull request would correct the docstring, state that headline, and name these declarations as the Euclidean case on *In Tau Ceti:* lines in G2 and G3.

## C06 — Untouched text: the *Needs:* line of G6.5 omits RiemannianGeometry R5

The previous review raised this and it is still open. Line 1590 lists G6.1, G6.2 and G6.3–G6.4. G6.5's first target, Simons' identity, uses the Gauss and Codazzi equations, and the item graph says so: "`{G6.1–G6.4, Riem R5 Gauss/Codazzi} → G6.5`". For a separate pull request.

## C07 — Untouched text: the perimeter-layer paragraph of G6.2 states no hypotheses on the current

Also raised before and still open. "construct the local integer BV height" (line 1430) needs `∂T = 0` in the chart ball, and the finiteness of the family of layers needs minimality. A clause such as "for a locally minimizing locally integral (n−1)-current with ∂T = 0 in the ball" would do. For a separate pull request.

## C08 — Untouched text: the acceptance theorem of G6.3 and the product splitting of G6.5 carry no locator

Also raised before and still open (lines 1462–1481 and 1594–1602). For a separate pull request.

## N01 — In G4d the norm axioms omit `|0| = 0`

"(|g| = 0 only for g = 0, …)" (line 884) does not say that |0| = 0. As written, the constant |g| = 1 satisfies all three listed conditions. Writing "|g| = 0 exactly when g = 0" fixes it.

## N02 — Untouched text: two names in code font are declared nowhere

`integralCurrentHomologySingularIso` (line 463) and `locallyMinimizingIntegralHypersurface_regular` (line 1650) are declared nowhere. "A theorem we call …" at each would mark them as proposed names. This was raised before and is still open.

## N03 — Untouched text: line 153 cites a Mathlib pull request by its number

"Mathlib's area-formula design #39120" would outlast the number if it named the statement meant. This was raised before and is still open.

## Previous review

The previous review of this folder (of another pull request, since merged) had no finding. Its C01, C03 and C04 and its N01 and N02 lie in text this change does not touch and are not repaired: they are C06, C07, C08, N02 and N03 above. Its C02 concerned that pull request's description and the three guard clauses it dropped from G6.1. Those clauses are still absent from main's text, and restoring them is a matter for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (README side / check side) | Result | Change |
|---|---|---|---|---|
| G3b, Check 1: [[1_[0,1]]] on ℝ | π(x) = x; integration by parts | T(f,x) = ∫₀¹f, ‖T‖ = ℒ¹⌞[0,1], M = 1; ∂T(f) = f(1) − f(0), M(∂T) = 2 | true | none |
| G3b, pushforward bound | φ(x) = 2x | φ#[[1_[0,1]]] = [[1_[0,2]]], mass 2 = Lip(φ)·1 | equality, as claimed | none |
| G3b, metric mass ≠ G1 mass | ℝ⁴, ξ = e₁∧e₂ + e₃∧e₄ on the unit cube | integrand ⟨Ja,b⟩ ≤ \|a\|\|b\|, equality at (x₁,x₂): metric M = 1; comass 1, value 2, G1 mass 2 | true | none |
| G3b, weak-* continuity of minors | m = 1 base; cofactor step | det = Σⱼ∂ⱼ(π₁Cⱼ) since ΣⱼCⱼ,ⱼ = 0; π₁ⁱ → π₁ locally uniformly, Cⱼ weak-* by induction | route valid | none |
| G3c, non-examples | ½δ_x; [[½·1_[0,1]]] | φ#(½δ_x) = ½·point; [[u]] = [[v]] forces u = v a.e. (π = x); ∂ has mass 1 | normal, not integer rectifiable | none |
| G3c against AK Def. 4.2 and §4 remark | k ≥ 1; k = 0 | (a), (b), open A, θ ∈ L¹(ℝᵏ;ℤ); I_k = ℐ_k ∩ N_k; k = 0: Σθ_hδ_{x_h} | agrees | none |
| G4c, Check 2: escaping points | ℝⁿ, \|x_j\| → ∞ | F_K^loc = 0 once x_j ∉ K; cutoffs give Σθᵢ = 1, so F_{ℝⁿ}^loc = 1 | true | none |
| G4c, Check 3: weak but not locally flat | T_j alternating on [0,1] | T_j(φ dx) = O(1/j); F_{[0,1]}^loc = 1 (top degree, B = 0); M(∂T_j) = 1 + 2(j−1) + 1 = 2j | true | none |
| G4c, completeness route | Σ2^(−i) decompositions | Σ(M(A_i) + M(B_i)) < 2; an L¹ limit of ℤ-valued multiplicities is ℤ-valued | sound | none |
| G4c, F_K on integral T | T = A + ∂B | ∂A = ∂T and ∂B = T − A are finite-mass integer rectifiable, so A and B are integral | equals G4a's | none |
| Seeded Check, G4d: two points | ℤ, \|x−y\| = 1 and 3; ℤ/2 | clamped ψ gives min(2,\|x−y\|) = 1 and 2; ℤ/2: parity forces M(Q) ∈ {0} ∪ [2,∞), each level crossed once | min(2,\|x−y\|) both | none |
| G4d, subdivision Check | [[0,1]] + [[½,3/2]] | ℤ: masses ½ + 1 + ½ = 2, ∂ = [[1]] + [[3/2]] − [[0]] − [[½]]; ℤ/2: mass 1 | true | none |
| G4d, norm axioms | \|g\| ≡ 1 on ℤ/2, including 0 | satisfies the three listed conditions; 0·[[σ]] would get mass Hᵏ(σ) | \|0\| = 0 missing | N01 |
| Seeded Check, G4e: M^p(mδ_x) | (p,m) = (2,2), (3,2), (5,7) | reduced θ₀ = 0, −1, 2; dist(m,pℤ) = 0, 1, 2; F_K(2δ_x) = 2 by augmentation | true | none |
| G4e, reduced representative | p = 4, θ = 2 with orientation flipped | reduced(−2) = 2, so R₀ changes sign; for θ₀ ∈ (−2,2) unchanged | only where θ₀ = p/2 | none |
| G4e, augmentation modulo p | S − pQ = A + ∂B, M(A) < 1 | A = 0 (integer atoms), so aug S = p·aug Q | well defined | none |
| G4f, Möbius Check | F(1,s) = F(0,−s) | ∂square ↦ [[γ₁]] − [[γ₂]] − 2[[c]], both vertical edges as −[[c]]; ∂∂ = 0 checked; mod 2 [[γ₁]] + [[γ₂]] | true | none |
| G4f, disc Check | R = [[D]] − 2[[D′]] | multiplicity −1 on D′; ∂R = [[∂D]] − 2[[∂D′]] ≡ [[∂D]] | true | none |
| G4g, Checks | 2[[σ]] mod 2; Möbius ∂T; sums | spt² = ∅; R₀(∂T): γ₁ 1, γ₂ −1 ↦ 1, c −2 ↦ 0, so spt = ∂B; ⋂(A_S ∪ B_S′) = ⋂A ∪ ⋂B | true | none |
| G4g, route | V disjoint from spt S | restriction to V does not increase F^(p,loc); G4e's comparison gives ‖R₀‖(V) = 0 | sound, needs as listed | none |
| Seeded Check, G4h: shell in ℝ³/ℤ³ | ε = 0.1; ε → 0 | F ≤ 0.1655; M = 1.8221 → π/2 = 1.5708; 1/4 + ε < 1/2, the injectivity radius | true | none |
| G4h, S¹ modulo 2 | δ_x; 2m points | aug δ_x = 1 ≢ 0; boundaries have augmentation R(d1) = 0; pairs joined by disjoint arcs | true | none |
| G4i, boundary point of a disc | \|q\| = 1 | (D−q)/r = {2⟨q,x⟩ + r\|x\|² ≤ 0} → H in L¹_loc; top degree, so F^loc → 0 | [[H]] | none |
| G4i, rays and triple junction | v ≠ w; p = 2, 3 | ∂[[ρ_v]] = −δ₀; flat iff w = −v; ∂Y = −3δ₀, odd augmentation, ≡ 0 mod 3 via Q = −δ₀ | true | none |
| G4i, weak tangent current that is not a tangent current | r_i = 2^(−i) | piece s carries i + s + 1 subintervals; mass ε on [0,ε]; mass ½ on [½,1] | weak limit 0, never locally flat | none |
| G4i, localization route | B″ = B′ + (B−B′)⌞{u<t} | A″ = A′ − (A′−A)⌞{u<t} − slice; equals (A,B) on {u < t} | sound | none |
| G4j, rescaling and centre | λ; a = −x₀/R | ‖η#A‖(K) = λ^(−k)‖A‖(λK); homotopy bound \|a\|(‖C‖ + ‖∂C‖)(K_\|a\|) → 0 | true | none |
| G4j, catenoid Check | R = 10⁴, ρ = 1 | \|y₃\| < arcosh(Rρ)/R; volume ≤ 2πρ²arcosh(Rρ)/R = 0.0062 → 0 | current limit 0; varifold v(plane,2) as in Varifolds §8.3 | none |
| G4j, point and affine plane | k = 0; P₀ + v | δ_{x/R} − δ₀ = ∂(segment), mass \|x\|/R; slab bound (\|v\|/R)Hᵏ(P₀ ∩ K_{\|v\|/R}) | true | none |
| Seeded Check, G4k: cusp {w² = z³} | F(s) = (s², s³), r → 0 | F(√r s)/r = (s², √r s³); displacement ≤ √r R₀³; F₀#[[ℂ]] = 2[[w=0]]; two points over z ≠ 0 | Q = 2 flat singular; not modulo 2 | none |
| G4k, cross and double line | L₁ ≠ L₂; 2[[L₁]] | cone itself, not Q[[π]]; support of 2[[L₁]] is a line | true | none |
| G4k, regular set open in spt T | x regular, U′ shrunk off spt ∂T | spt T ∩ U″ consists of regular points; constancy on a connected graph patch gives c ≠ 0 | true | none |
| G6.5a, Checks | ε ∈ [ε₀,1); retraction π onto B̄₁ | cε₀ⁿ·εⁿ ≤ cε₀ⁿ; \|π(x)\| = min(\|x\|,1) ≥ ε; Lip π = 1; C⌞B₁ meets B_ε | true | none |
| G6.5a, slice integrality | dilation x ↦ tx | ∂(C⌞B_t) = dilate of ∂(C⌞B₁); integral for a.e. t, hence t = 1 | true | none |
| G6.7, Checks | m = 3 mod 2; 2 mod 3 | θ₀ = 1; θ₀ = −1, so multiplicity \|θ₀\| = 1 | true | none |
| G6.2 *Needs:* GMT §7.1–§7.3 | head of GMT | 7.1 P_g; 7.2 locally finite perimeter; 7.3 \|Dχ_s\|, σ_s, ∂*s, chart formula | provides what G6.2 uses | none |
| Seeded: Lipschitz chains (G3a, untouched) | RiedwegSchaeppi2009 lines 191–215; LeuzingerYoung2017 lines 705–709 | §2.2 on p. 4, Definition 2.4 on p. 5; LY §2.4, p. 15 | as cited | none |
| Seeded: Volume and mass (G3a, untouched) | LeuzingerYoung2017 lines 712–748 | p. 16: vol through the Jacobian, mass Σ\|cᵢ\|vol, (11), mass_Z | as cited | none |
| Seeded: Filling volume (G3a, untouched) | LeuzingerYoung2017 lines 749–758 | p. 16: FV_d as an infimum; the function only for (d−1)-connected Y | as cited | none |
| Seeded: Mass modulo p (G4e) | no locator | rows above: dist values, the reduced representative, augmentation | sound; no source | C01 |
| Seeded: C^r-regular (G4k) | no locator | openness, monotonicity in r, constancy at reg^∞ | sound; no source | C01 |
| Seeded: Acceptance theorem (G6.3, untouched) | flat plane, m = 2; line at angle θ in ℝ² | ‖T‖(B₁) = π = ω₂, excess 0; tilt excess 2sin²θ | consistent | none |
| Headline: Bombieri–De Giorgi–Giusti (unchanged) | `#check @`; `simp [simonsRegion]` probe | type equals the README statement; simp leaves the perimeter inequality open | not padding | none |
| G5 Euclidean filling (untouched docstring) | the statement quoted in C05 | elaborates with `Distribution.IsCompactlySupportedIntegralCurrent`, `Distribution.mass`, `∘L extDerivCLM` | statable at the pin | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| G6.2 *Needs:* | GeometricMeasureTheory §7.1–§7.3 | yes, at this head (GMT is on main; the sections are added by this pull request) | yes: Riemannian perimeter, perimeter measure, normal, reduced boundary, chart description | GMT's own downstream list still says Layers 2–6 (that folder's review) |
| Supplier table, GMT row | GeometricMeasureTheory §7.1–§7.3 | yes | yes | as above |
| G4j, third Check | Varifolds §8.3 | yes | yes: the catenoid's varifold blows down to v({x₃=0}, 2) | used as a contrast in a Check, not a need |

- Source locators checked against the text: 11 Ambrosio–Kirchheim locators (Definitions 2.2–2.6, 3.1, 3.4, 4.2, Example 3.2, Lemma 2.9 and the remark after it, Theorem 8.6; AmbrosioKirchheim2000 lines 347–387, 497–514, 524–531, 548–556, 583–588, 812–830, 1748–1749) and the 5 seeded G3a locators.
- Library declarations opened at the pin: `TauCeti.CountablyRectifiable` (`TauCeti/Geometry/MeasureTheory/Rectifiable/Basic.lean`, on extended metric spaces); `LipschitzWith.ae_differentiableAt` (`Mathlib/Analysis/Calculus/Rademacher.lean`); `MeasureTheory.Measure.euclideanHausdorffMeasure` (`Mathlib/Geometry/Euclidean/Volume/Measure.lean`); `Affine.Simplex` (`Mathlib/LinearAlgebra/AffineSpace/Simplex/Basic.lean`); and the Tau Ceti integral-current declarations of C05.
- Cross-roadmap citations of the changed text resolved: 3 (table above), none missing. The PositiveMass and HeegaardFloer range citations of this roadmap name ids that exist.
- Ownership by object: metric currents, flat chains (integral, with coefficients, modulo p), mass and support modulo p, cycle spaces, tangent currents, blow-downs of currents, flat singular points of currents and strictly minimizing cones were searched in the README and Lean files of main and of the 315 open roadmap pull requests. They occur only in this roadmap. Varifolds §8.3 and §9.1a state the varifold versions and point to G4i–G4k for currents.
- Automatic checks: all pass on this head. Dependency check: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. Nothing changes outside the folders this pull request names.
- Elaboration: `lake env lean` on `Suggested.lean` prints only the `sorry` warning at line 58. The file is unchanged by this pull request; `#check @simonsRegion` and `#check @perimeter_simonsRegion_le` match the README and the signatures recorded earlier. The one-tactic probe (`simp [simonsRegion]`) fails, leaving the perimeter inequality.
- Record comparison, merge base against head: no heading removed or retitled; 13 headings added; the 9 removed lines are reworded in place (two PositiveMass range sentences, the GMT supplier row, G6.2's *Needs:*, the Ambrosio–Kirchheim reference, and three paragraph ends that gain a sentence). No id is dropped and no Lean declaration changes.
- Downstream use: Bombieri–De Giorgi–Giusti (unchanged), 6 clauses: m ≥ 4 → hypothesis; region → `simonsRegion`; open Ω → `Opens`; F null-measurable → `NullMeasurableSet`; compact K ⊆ Ω with F Δ E ⊆ K → hypotheses; perimeter → `TauCeti.perimeter volume`.

Overlap check: read Varifolds, CalibratedGeometry, RiemannianGeometry, GeometricMeasureTheory and PositiveMass. Tangent cones, blow-down limits and flat singular points are owned by GeometricCurrents for currents (G4i–G4k) and by Varifolds for varifolds (§8.3, §9.1a), each pointing to the other. Perimeter on Riemannian manifolds is owned by GeometricMeasureTheory (Layer 7) and consumed by G6.2. Nothing else is shared. The open pull request that also touches this roadmap (marking core roadmaps) merges cleanly with this one.

Source independence: changed passages only; 8 passages compared with 1 source (AmbrosioKirchheim2000: the definition of a metric current, mass, boundary, pushforward and restriction, Example 3.2, the Lemma 2.9 remark, Definition 4.2, Theorem 8.6, and the new References clause). Shared runs are at most 7 words and are forced by the definitions. The 5 further changed passages compared (G4c, G4e, G4i, G4k, G6.5a) cite no source, and Federer, Simon and Hardt–Simon are not in the cache. Largest share of locators: Ambrosio–Kirchheim, 9 of about 30 source mentions. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap's headline is the interior regularity of mass-minimizing hypersurfaces through ambient dimension 7, with Bombieri–De Giorgi–Giusti (1969) minimality of the Simons cones as sharpness (G7), consumed by the minimal-hypersurface route to positive mass (PositiveMass Layer 3). G3b–G3c are Ambrosio–Kirchheim's (2000) metric currents. This line rests on the README, AmbrosioKirchheim2000 and BombieriDeGiorgiGiusti1969.

## Not verifiable

- Federer, *Geometric Measure Theory*; Simon's lectures; Fleming on flat chains over a coefficient group; Hardt–Simon on strictly minimizing cones: none is in the sources cache and none is cited at a locator. The definitions of G4c–G4k, G6.5a and G6.7 were checked by computation, not against a text.
- That the numbering of the Ambrosio–Kirchheim preprint agrees with the published version was not checked. The README cites the preprint's numbering explicitly.

## Source issues

- **Misprint** in LeuzingerYoung2017 at §2.4, equation (11), p. 16: the source says the integrand of the i-th summand is f composed with the whole chain α; it should be f composed with the i-th simplex αᵢ; affects nothing.

## For the human reviewers

- none
