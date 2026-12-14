# Review of GeometricCurrents (pull request #6212 at 93fe9e5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 608 changed lines since `5fb24ec`. Accepted with no finding: the folder is unchanged since the previous review, and the thirteen new sections (G3b–G3c, G4c–G4k, G6.5a, G6.7) were tested again on instances, their Checks recomputed and found true, the Ambrosio–Kirchheim locators read in the preprint, and GeometricMeasureTheory §7.1–§7.3 and Varifolds §8.3 read at this head. There are eight small corrections and three format notes, none blocking, all carried over because no line of the folder or of the description's sentences about it changed: five concern the change (no source for G4c–G6.7, a wrong preprint date, the ranges "G5–G7", a description sentence that G4d contradicts, the norm axioms of G4d) and six concern untouched text. Nothing is left for a human to decide.

## C01 — The eleven new sections from G4c to G6.7 cite no source for their definitions

A reader who wants to compare a normalisation with the literature has nowhere to look: the reduced multiplicity in `(−p/2, p/2]` and `M^p = ∫ dist(θ, pℤ) dHᵏ` in G4e, the bound `1 ≤ Q ≤ p/2` for flat singular points modulo p in G4k, the constant `c εⁿ` of G6.5a. G3b and G3c carry exact Ambrosio–Kirchheim locators; G4c–G4k, G6.5a and G6.7 carry none, and the References give Federer and Simon without section numbers. One locator per section, from the works the definitions were taken from, would close this.

## C02 — The References date the Ambrosio–Kirchheim preprint "21 February 2000"; its title page is dated 8 March 2000

The Ambrosio–Kirchheim entry ends "numbered as in the preprint dated 21 February 2000" (References, line 1883). The preprint's title page reads March 8, 2000 (AmbrosioKirchheim2000 line 26), and its cover reads "Preprint no.: 21 2000" (line 13): the 21 is the preprint number. "numbered as in MPI MiS preprint 21/2000 (8 March 2000)" would be right.

## C03 — The rewritten ranges "G5–G7" still take in the new subitems G6.5a and G6.7

The two PositiveMass sentences now read "using G3, G3a, G4–G4b and G5–G7" (line 1785) and "applying G3, G3a, G4–G4b and G5–G7" (line 1790). G6.5a and G6.7 are subitems of G6, so the range includes them, and PositiveMass uses neither strictly minimizing cones nor varifolds modulo p. "G5, G6.1–G6.6 and G7" would make both sentences name what they named before, as the description says the rewritten ranges do.

## C04 — The description says chains with coefficients in a general normed group are not defined; G4d defines them

Under "Not included", the description says "Chains with coefficients in a general normed group, which one paper mentions, are not defined." G4d defines polyhedral and flat chains over any abelian group with a norm for which it is complete (line 884), and the README's opening paragraph says so. It would be right to say that G4d defines them for every complete normed abelian group, and that their identification with flat chains modulo p (G4e) is not a target.

## C05 — Untouched text: `Suggested.lean`, module docstring, says neither library has integral currents; the pinned Tau Ceti has them in Euclidean space

The docstring says each other headline "needs integral currents … which neither library has", and that Tau Ceti has "no integer-rectifiable currents". At the pin, `Distribution.IsIntegerRectifiable` (`TauCeti/Analysis/Distribution/Rectifiable/IntegerRectifiable.lean`) and `Distribution.IsLocallyIntegral`, `Distribution.IsIntegralCurrent` and `Distribution.IsCompactlySupportedIntegralCurrent` (`TauCeti/Analysis/Distribution/Rectifiable/Integral.lean`) are declared for currents on open subsets of a finite-dimensional real inner-product space. With them G5's existence of mass-minimizing integral fillings in Euclidean space is statable; this elaborates at the pins with only the `sorry` warning (import `TauCeti.Analysis.Distribution.Rectifiable.Integral`; open `TopologicalSpace`, `TestFunction`, `ContinuousLinearMap` and scoped `Distributions`):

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

Line 1590 lists G6.1, G6.2 and G6.3–G6.4. G6.5's first target, Simons' identity, uses the Gauss and Codazzi equations, and the item graph says so: "`{G6.1–G6.4, Riem R5 Gauss/Codazzi} → G6.5`". For a separate pull request.

## C07 — Untouched text: the perimeter-layer paragraph of G6.2 states no hypotheses on the current

"construct the local integer BV height" (line 1430) needs `∂T = 0` in the chart ball, and the finiteness of the family of layers needs minimality. A clause such as "for a locally minimizing locally integral (n−1)-current with ∂T = 0 in the ball" would do. For a separate pull request.

## C08 — Untouched text: the acceptance theorem of G6.3 and the product splitting of G6.5 carry no locator

Lines 1462–1481 and 1594–1603 state an ε-regularity theorem and the splitting of a tangent cone at a nonzero point of a minimizing cone without a source. For a separate pull request.

## N01 — In G4d the norm axioms omit `|0| = 0`

"(|g| = 0 only for g = 0, …)" (line 884) does not say that |0| = 0; the constant |g| = 1 satisfies the three listed conditions. "|g| = 0 exactly when g = 0" fixes it.

## N02 — Untouched text: two names in code font are declared nowhere

`integralCurrentHomologySingularIso` (line 463) and `locallyMinimizingIntegralHypersurface_regular` (line 1650) are declared in no file, so a reader cannot tell a proposed name from an existing one. "A theorem we call …" at each would mark them as proposals.

## N03 — Untouched text: line 153 cites a Mathlib pull request by its number

"Mathlib's area-formula design #39120" would outlast the number if it named the statement meant.

## Previous review

The previous review of this folder read head 7da0b3f and had no finding. Since then the pull request changed GeometricMeasureTheory and Poincare3D only; no file of this folder changed, and the description's sentences about it are the same. Its eight small corrections and three format notes are therefore not repaired and stand above under the same numbers. One remark it made in passing is settled: GeometricMeasureTheory's list of downstream consumers now says that GeometricCurrents consumes §7.1–§7.3.

## Verified sound

| Statement | Instances tried | Values computed (README side / check side) | Result | Change |
|---|---|---|---|---|
| G3b, mass and boundary of [[1_[0,1]]] | π(x) = x; parts | M = 1; ∂T(f) = f(1) − f(0), mass 2 | true | none |
| G3b, pushforward bound | φ(x) = 2x | [[1_[0,2]]], mass 2 = Lip(φ)·1 | attained | none |
| G3b, metric mass ≠ G1 mass | ℝ⁴, e₁∧e₂ + e₃∧e₄ | ⟨Ja,b⟩ = a₁b₂ − a₂b₁ + a₃b₄ − a₄b₃ ≤ \|a\|\|b\|; metric M = 1; comass 1, pairing 2, G1 mass 2 | true | none |
| G3c, k = 0 | Σaᵢδ_(xᵢ), small balls about xᵢ | T(1_A) ∈ ℤ for open A forces aᵢ ∈ ℤ; Σ\|aᵢ\| < ∞ then finite sum | agrees with AK's k = 0 clause | none |
| G3c, non-examples | ½δ_x; [[½·1_[0,1]]] | pushforward to ℝ⁰ is ½; boundary mass ½ + ½ = 1 | normal, not integer rectifiable | none |
| G3c, pushforward under a constant map | ψ ≡ y on [[1_[0,1]]] | π∘ψ constant, so ψ#T = 0 by locality | no mass on an Hᵏ-null image | none |
| G4c, ∂ of a flat chain | T = A + ∂B | ∂T = 0 + ∂A with A′ = 0, B′ = A | closed under ∂ | none |
| G4c, Check 2 | \|x_j\| → ∞ | F_K^loc = 0 for x_j ∉ K; cutoffs: 1 = A(χ_R) + B(dχ_R) → Σθᵢ, so M(A) ≥ 1 | F_(ℝⁿ)^loc = 1 | none |
| G4c, Check 3 | T_j alternating on [0,1] | B = 0 in top degree, F = 1; M(∂T_j) = 1 + 2(j − 1) + 1 = 2j | true | none |
| G4d, two points (seeded Check) | ℤ and ℤ/2 | Q = P gives 2, segment gives \|x − y\|; clamped φ gives min(2,\|x − y\|); ℤ/2: Q has an even number of points | min(2,\|x − y\|) | none |
| G4d, norm axioms | \|g\| ≡ 1 on ℤ/2 | satisfies the three listed conditions | \|0\| = 0 missing | N01 |
| G4e, M^p(mδ_x) (seeded) | (p,m) = (2,2), (3,2), (5,7) | θ₀ = 0, −1, 2; dist = 0, 1, 2; M(A) < 1 forces A = 0, aug R ≡ m | true; F_K(2δ_x) = 2 | none |
| G4e, local implies global | W arbitrary | ‖A‖(W) ≤ M(A), so F_W^(p,loc) ≤ F_K^p | true | none |
| G4f, Möbius band | boundary of the square, counterclockwise | +γ₁, right edge −c, top −γ₂, left −c: [[γ₁]] − [[γ₂]] − 2[[c]] | true; mod 2 the circle ∂B | none |
| G4g, sums | S, S′ representatives | x outside both intersections lies outside some spt S ∪ spt S′ | ⋂(spt S ∪ spt S′) = spt^p T ∪ spt^p T′ | none |
| G4h, shell in ℝ³/ℤ³ (seeded) | ε = 0.1; ε → 0 | (4π/3)(0.35³ − 0.15³) = 0.1655; 4π(0.35² + 0.15²) = 1.8221 → π/2 | flat → 0, mass ↛ 0 | none |
| G4h, δ_x on S¹ mod 2 | boundary class ∂U | representative ∂R has augmentation R(d1) = 0; δ_x has 1 | not a boundary | none |
| G4i, disc at a boundary point | \|q\| = 1 | \|q + rx\|² ≤ 1 ⇔ 2⟨q,x⟩ + r\|x\|² ≤ 0 → half-plane | [[H]] | none |
| G4i, rays and triple junction | v ≠ w; p = 2, 3 | ∂[[ρ_v]] = −δ₀; ∂Y = −3δ₀, augmentation odd | cycle mod 3 only | none |
| G4i, weak but not flat tangent | r_i = 2^(−i) | blow-up carries i + s + 1 pieces on [2^(−s−1), 2^(−s)]; mass ½ on [½,1]; total mass Σ2^(−m−1) = 1 | weak limit 0, F^loc = ½ | none |
| G4j, rescaling | η_(0,λ) | masses scale by λ^(−k) and λ^(−k−1) | bound as stated | none |
| G4j, centre | a = −x₀/R_j | τ_a#S_j − C = τ_a#(S_j − C) + (τ_a#C − C); second ≤ \|a\|(‖C‖ + ‖∂C‖)(K_\|a\|) | → 0 | none |
| G4j, catenoid | Rρ ≥ 1 | \|y₃\| ≤ arcosh(Rρ)/R, volume ≤ 2πρ² arcosh(Rρ)/R → 0 | current limit 0 | none |
| G4k, cusp (seeded) | F(s) = (s², s³) | F(√r s)/r = (s², √r s³); limit 2[[w = 0]]; two points over z ≠ 0 | Q = 2 flat singular; not mod 2 | none |
| G4k, cross and double line | L₁ ≠ L₂ | cone is its own tangent cone; spt 2[[L₁]] is a line | true | none |
| G6.5a, Checks | ε ≥ ε₀; retraction π | cε₀ⁿ ≥ cε₀ⁿεⁿ for ε < 1; \|π(x)\| = min(\|x\|, 1) ≥ ε | true | none |
| G6.7, Checks | m odd, even mod 2; 2 mod 3 | θ₀ = 1, 0; θ₀ = −1, \|θ₀\| = 1 | true | none |
| Lipschitz chains (G3a, seeded, untouched) | RiedwegSchaeppi2009 lines 191–207; LeuzingerYoung2017 lines 705–709 | §2.2 on p. 4, Definition 2.4 on p. 5; p. 15 | as cited | none |
| Volume and mass; Filling volume (G3a, seeded, untouched) | LeuzingerYoung2017 lines 712–758 | p. 16: vol, mass, (11), mass_Z, FV_d; the function only for (d−1)-connected Y | as cited | none |
| Acceptance theorem (G6.3, seeded, untouched) | flat plane | ‖T‖(B₁) = ω_m, both excesses 0 | consistent; no locator | C08 |
| Headline: Bombieri–De Giorgi–Giusti (unchanged) | `simp [simonsRegion]` probe | fails, leaving the perimeter inequality | not padding | none |
| G5 Euclidean filling (untouched docstring) | statement of C05 | elaborates, `sorry` the only warning | statable at the pin | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| G6.2 *Needs:* | GeometricMeasureTheory §7.1–§7.3 | yes, at this head | yes: `P_g(s; U)`, locally finite perimeter, `\|Dχ_s\|`, σ_s, ∂*s, the *Charts* statement | GeometricMeasureTheory's consumer list names G6.2's use |
| Supplier table, GeometricMeasureTheory row | GeometricMeasureTheory §7.1–§7.3 | yes | yes | as above |
| G4j, third Check | Varifolds §8.3 | yes | yes: the catenoid's varifold blows down to the plane with multiplicity 2 | a contrast in a Check, not a need |

- Source locators checked against the text: 11 Ambrosio–Kirchheim locators (Definitions 2.2–2.6, 3.1, 3.4, 4.2 with its k = 0 clause, Example 3.2, Lemma 2.9 and the remark after it, Theorem 8.6; AmbrosioKirchheim2000 lines 355–387, 497–514, 524–531, 548–556, 583, 812–829, 1748–1749) and the 5 seeded G3a locators.
- Library declarations opened at the pin: the four integral-current declarations of C05; `ContinuousLinearMap.normalFlatMass` and `RealFlatChain` (`TauCeti/Analysis/Distribution/Flat/Basic.lean`, `Completion.lean`), which are the real normal flat mass and its completion on Euclidean open sets, not G4c's integral or local seminorms. No metric currents, flat chains modulo p, tangent currents or blow-down limits of currents at the pins.
- Cross-roadmap citations of the changed text resolved: 3 (table above), none missing. The PositiveMass range citations of this roadmap name ids that exist.
- Ownership by object: metric currents, flat chains modulo p, strictly minimizing cones, flat singular points and blow-down limits were searched in the roadmaps on main and at the open heads; outside this pull request they occur nowhere. Varifolds §8.3 and §9.1a state the varifold versions and point to G4i–G4k for currents.
- Automatic checks: all pass on this head. Dependency check: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Nothing changes outside the folders this pull request names.
- Elaboration: `lake env lean` on `Suggested.lean` prints only the `sorry` warning at line 58. The file is unchanged by this pull request, and the two elaborated signatures match the README statement.
- Record comparison, merge base against head: no heading removed or retitled, 13 added; the 9 removed lines are reworded in place. No id is dropped and no Lean declaration changes.
- Downstream use: Bombieri–De Giorgi–Giusti (unchanged), 6 clauses: m ≥ 4 → hypothesis; region → `simonsRegion`; open Ω → `Opens`; F null-measurable → `NullMeasurableSet`; compact K ⊆ Ω with F Δ E ⊆ K → hypotheses; perimeter → `TauCeti.perimeter volume`.

Overlap check: read Varifolds, CalibratedGeometry, RiemannianGeometry, GeometricMeasureTheory and PositiveMass. Tangent cones, blow-down limits and flat singular points are owned by GeometricCurrents for currents (G4i–G4k) and by Varifolds for varifolds (§8.3, §9.1a), each pointing to the other. Perimeter on Riemannian manifolds is owned by GeometricMeasureTheory (Layer 7) and consumed by G6.2. Nothing else is shared. The other open pull request that touches this roadmap (marking core roadmaps) merges cleanly with this one.

Source independence: changed passages only; 8 passages compared with 1 source (AmbrosioKirchheim2000: metric current, mass, boundary, pushforward and restriction, Example 3.2, the remark after Lemma 2.9, Definition 4.2, Theorem 8.6), shared runs of at most 7 words, forced by the definitions; 5 further changed passages (G4c, G4e, G4i, G4k, G6.5a) cite no source, and Federer and Simon are not in the cache. Largest share of locators: Ambrosio–Kirchheim, 9 of about 30 source mentions. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the headline is interior regularity of mass-minimizing hypersurfaces through ambient dimension 7, with Bombieri–De Giorgi–Giusti (1969) minimality of the Simons cones as sharpness (G7), used by the minimal-hypersurface route to positive mass (PositiveMass Layer 3); G3b–G3c are Ambrosio–Kirchheim's (2000) metric currents. Rests on the README, AmbrosioKirchheim2000 and BombieriDeGiorgiGiusti1969.

## Not verifiable

- Federer, *Geometric Measure Theory*; Simon's lectures; Fleming on flat chains over a coefficient group; Hardt–Simon on strictly minimizing cones: none is in the sources cache and none is cited at a locator. The definitions of G4c–G4k, G6.5a and G6.7 were checked by computation, not against a text.
- That the numbering of the Ambrosio–Kirchheim preprint agrees with the published version was not checked; the README cites the preprint's numbering explicitly.

## Source issues

- **Misprint** in LeuzingerYoung2017 at §2.4, equation (11), p. 16: the source says the integrand of the i-th summand is f composed with the whole chain α; it should be f composed with the i-th simplex αᵢ; affects nothing.

## For the human reviewers

- none
