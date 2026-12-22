# Repair report: FIX-DESIGN-TwistedBundlesAndHermitianPencilsPartII~2

One review is settled here: REV-DESIGN-TwistedBundlesAndHermitianPencilsPartII. It has five findings (F01–F05), no small corrections and no format notes.

Files changed:
- `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`
- `packages/TwistedBundlesAndHermitianPencilsPartII/design/plan.json`

`sources.toml` is unchanged.

## F01 (P1) — disputed

The supplier text exists and the cited sections state what is used.

- **Where it is.** RankGapsOnThickCrosses is a new roadmap in open roadmap pull request #7685. `roadmaps list` shows `#7685 … RankGapsOnThickCrosses (new)`, and `roadmaps show RankGapsOnThickCrosses` prints its README at #7685. It is at line 169 of the merge order, before this roadmap (which the check places after TwistedBundlesAndHermitianPencils, line 307). So it is an allowed supplier.
- **Section check.** It now reads that head: `citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f)`, with 0 findings. The review's five UNRESOLVED lines came from an index that did not yet hold #7685.

What the cited sections contain at that head:

| Cited | Contents |
|---|---|
| §1.1 | Flags: H_x, H, x, y, w with no common zero; marks m_(b,i) over U_z where z = y + w generates H; axes; D_m |
| §1.2 | A flag over π in degree d (π flat, quasi-compact, locally of finite type, separated; x a nonzerodivisor; D → S × ℙ¹ finite flat of rank d); split flags (H_x = H, sections σ with σ^*x = σ^*a_b = 0 and σ^*m_(b,j) = δ_(ij)); panels (projective, H ample, X and D integral, dim X = 2, dim D = 1) |
| Convention (ii) | Line bundles are invertible sheaves |
| §1.5 | Normalised families of germs |

The design's own steps match these definitions:
- 3.1(e)(i) proves exactly the panel conditions of §1.2;
- dim D = 1 follows from 1.2(b), since D → ℙ¹_k is a cover (1.1(a)).

No edit.

## F02 (P2) — applied

Old: the examples with corner values ±i assumed only characteristic ≠ 2. New: they assume a field containing an element i with i² = −1.

Changed places:
- Layer 1 Examples;
- the Layer 3 Example (the ink computation is unchanged);
- the Check of 4.1, and its copy in `plan.json` (test `endpointModel_degree_two_quadric`).

A negative control was added: over 𝔽₃, T² + 1 takes the values 1, 2, 2, so the quadric is a spectral cover that carries no sheet.

The same pattern also occurred in the Layer 4 Example for p = 2. Its corner values, the cube roots of 1, now need 𝔽₄ ⊆ k (over 𝔽₂ the only one is 1). Theorem 4.1(c) is unchanged.

## F03 (P2) — applied

This concerns the route of the SchemeAndStackFoundations §4.27 addition, under Exact supplier contracts and in the `plan.json` gap `ssf-blowup-embedding`.

- **Old:** `Proj_X ⊕_j (I·H)^j ⊗ H^(−j)`, with the t_i sent into its degree-one piece.
- **New:** the t_i lie in the degree-one piece I·H of the twisted Rees algebra ⊕_j I^j ⊗ H^j. That algebra's relative Proj is identified with Proj ⊕_j I^j by local maps φ_e. Changing e to v·e changes φ_e by v^(−j), which is the identity on Proj. Under this identification, O(1) becomes O(−E) ⊗ b^*H.
- **Checks added:** H⁰(ℙ², I) = 0; and the untwisted algebra's O(1) gives O(−E).

## F04 (P2) — applied

The wrong sentence said that the blow-up charts are "affine spaces over the charts of X". It is replaced, in the README addition and in the `plan.json` gap, by this argument:

1. Étale coordinates (SchemeAndStackFoundations §0.8) give an étale g : V → 𝔸^m_k with g⁻¹(0) = {x} after shrinking V.
2. Blowing up commutes with flat base change (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupMap_of_flat`).
3. The charts of Bl₀𝔸^m are affine m-spaces over k (Tau Ceti `TauCeti.AlgebraicGeometry.etale_coordinateBlowupChartMap`).
4. E is the fibre over the origin, ℙ^(m−1)_k.

The Needs line gains §0.8 and these two declarations. A Check was added: the chart (u, ut) has fibres 𝔸¹, a point and the empty scheme.

## F05 (P2) — applied

Old Convention (i): no universe restriction is part of any statement.

New Convention (i) keeps that, and adds:
- §§7–16 were filed for schemes in universe 0, as OAI26lib states them;
- that case is a target beside the general one;
- it follows from the general one by specialisation.

Convention (iv) now limits "proved in the collection's Lean development" to universe 0.

Verified: OAI26lib Cover.lean line 20 has `variable {S T X Y : Scheme.{0}}`, and Sheet.lean line 28 has `X : Scheme.{0}`.

`plan.json` holds no convention or universe text (its `baseline` holds only the two pins), so nothing there changes.

## Checks

Dependency check (`gate --candidate`), after the edits:

```text
candidate: TwistedBundlesAndHermitianPencilsPartII is not in the merge order yet; checked as if placed after TwistedBundlesAndHermitianPencils (the intake inserts it when its design is accepted)
depcheck: 69 roadmaps, 259 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

Section check (`gate --sections`), after the edits:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` lists three leads:
- AlgebraicVectorBundles §4.3 and SchemeAndStackFoundations §4.27 are this roadmap's own planned additions (gaps `avb-spectral-covers` and `ssf-blowup-embedding`).
- SchemeAndStackFoundations §4.26 is the addition of the accepted package ResolutionInPositiveCharacteristic. It is named only in Scope prose.

`plan.json` parses as JSON.

There is no `Suggested.lean` at the design stage, so the `#check` elaboration audit does not apply.

### Supplier citations of the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SSF §4.27 addition (route) | SchemeAndStackFoundations §0.3 | yes, main | yes | `relativeProj_closedImmersion`: a graded surjection onto an algebra generated in degree one gives a closed immersion pulling O(1) back to O(1) |
| SSF §4.27 addition (route) | SchemeAndStackFoundations §0.8 | yes, main | yes | `etale_coordinates` (Tau Ceti `AlgebraicGeometry.SmoothOfRelativeDimension.exists_etale_affineSpace`) |
| SSF §4.27 addition (route) | StableReduction §4.1 | yes, main | yes | O(1) of the blow-up is the exceptional ideal; flat base change `IdealSheafData.isPullback_blowupMap_of_flat` |
| SSF §4.27 addition (route) | Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupMap_of_flat` | yes, pin, `Blowup/Pullback.lean:231` | yes | the square of blow-ups over a flat g is cartesian |
| SSF §4.27 addition (route) | Tau Ceti `TauCeti.AlgebraicGeometry.etale_coordinateBlowupChartMap` | yes, pin, `Blowup/EtaleCoordinates.lean:113` | yes | chart coordinates are étale when the original coordinates are |
| 1.2, 3.1, 4.2 (F01) | RankGapsOnThickCrosses §§1.1, 1.2, Convention (ii), §1.5 | yes, #7685 at 2ce376f | yes | see F01 |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 1 Example, endpoint quadric d = 2 | k = 𝔽₃; k = 𝔽₅; k = ℚ(i) | 𝔽₃: T² + 1 at c_W takes 1, 2, 2 (no root). 𝔽₅: 2² = 4 = −1, roots 2 and 3, distinct. c_Y: T² − 1, roots ±1 | sheet exactly when i ∈ k | hypothesis added; 𝔽₃ negative control |
| Layer 3 Example, ink δ | φ = (1:0), ψ = (0:1); zeros | δ(φ) = (2)(−2)(2)(−2) = 16; δ(ψ) = (2)(−2)(2i)(−2i) = −16, both nonzero in characteristic ≠ 2; zeros at μ_A + μ_Z = 0 → (1 : −1) and μ_A + iμ_Z = 0 → (1 : i) | consistent once i ∈ k | hypothesis added |
| Check of 4.1, d = 2 | same as row 1 | same | same | hypothesis added; plan test updated |
| Layer 4 Example, p = 2, d = 3 | k = 𝔽₂; k = 𝔽₄ | F₃ = T³ − x³ + y³ + w³, so T³ = x³ + y³ + w³ in characteristic 2. At both corners T³ = 1. 𝔽₂: T² + T + 1 takes 1, 1, so the only root is 1. 𝔽₄: roots 1, ω, ω², distinct | three corner values need 𝔽₄ | 𝔽₄ ⊆ k added |
| SSF §4.27, twisted Proj | ℙ², I = (x, y) at (0:0:1), H = O(1) | dim H⁰(I) = 0 and dim H⁰(I(1)) = 2 (x, y). Bl ⊂ ℙ¹ × ℙ² is {x T₁ = y T₀}; (H − E)² = 1 − 1 = 0 = O(1,0)² | twisted algebra correct; untwisted O(1) = O(−E) | route rewritten; Check added |
| SSF §4.27, change of generator | e ↦ v·e | φ_(ve)(a ⊗ e^j) = φ_(ve)(a v^(−j) ⊗ (ve)^j) = v^(−j)a. On D₊(f), f of degree d: g/fⁿ ↦ v^(−dn)g/(v^(−d)f)ⁿ = g/fⁿ. In degree 1: factor v^(−1). s ↦ φ_e(s) ⊗ e equals φ_(ve)(s) ⊗ ve | isomorphism canonical, O(1) ↔ O(−E) ⊗ b^*H | — |
| SSF §4.27, smoothness | m = 2, 𝔸² at 0; m = 1; g : 𝔾_m → 𝔸¹, z ↦ z² − 1 at x = 1 | Chart (u, ut): fibres over (0,0), (1,0), (0,1) are 𝔸¹, a point and empty, while the chart is 𝔸²_k. m = 1: Bl₀𝔸¹ = 𝔸¹, E = ℙ⁰. g⁻¹(0) = {±1}; removing −1, I = (z − 1) | X′ smooth over k; b not smooth; translation and shrinking needed | route rewritten; negative Check added |
| SSF §4.27, E | m = 2 | E = ℙ¹, O(−E)\|_E = O(1), so E·E = −1, as 2.1 uses | agrees with 2.1 | — |
| Convention (i) and (iv), universe 0 | 1.1(c) (∀ T); 2.1(b) (∃ T) | ∀ T of the universe of S gives, at universe 0, T of universe 0 (the filed form). ∃ T in the universe of S gives T in universe 0 when S is | the specialisation holds | text added |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Conventions (i) (schemes in universe 0) | Convention (i), with Convention (iv) | reworded: the general statement stays, and the filed universe-0 case is carried as a target beside it, following by specialisation (F05) |
| §§7–16 | unchanged | none touched. The F02 edits are Examples and a Check absent from the filed text. The F03/F04 edits change only the route of the SchemeAndStackFoundations §4.27 addition, whose statement (the filed "addition (iv)") is unchanged |

## Beyond the filed text

New negative-control Checks or Example clauses:
- the 𝔽₃ endpoint quadric, in the Layer 1 Example and the Check of 4.1;
- 𝔽₂ against 𝔽₄ for the degree-3 endpoint, in the Layer 4 Example;
- the untwisted Rees algebra and the non-smooth blow-up morphism, in the SSF §4.27 Checks.

The SSF §4.27 route now also cites:
- SchemeAndStackFoundations §0.8;
- Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupMap_of_flat`;
- Tau Ceti `TauCeti.AlgebraicGeometry.etale_coordinateBlowupChartMap`.

No new target was added.

## For the maintainer

- **Dependency on #7685.** This roadmap depends on #7685 (RankGapsOnThickCrosses, a new roadmap) and on #7673 (TwistedBundlesAndHermitianPencils). Both are earlier in the merge order.
- **AMAG §1.8.** Only an open revision defines AlgebraicModuliForArithmeticGeometry §1.8, which the Scope prose names (#7685 adds it). That pull request is already a dependency.
- **The §4.26 placement claim is not exact (left unedited).**
  - ResolutionInPositiveCharacteristic is at merge-order line 461. This roadmap is checked as placed after TwistedBundlesAndHermitianPencils (line 307).
  - So the Scope's phrase that SchemeAndStackFoundations §4.26 comes from a roadmap "earlier in the merge order" does not hold for that pairing.
  - The final ids of SSF §§4.27–4.28 follow the worker's rule at the port.
  - I did not edit this because no finding raised it.
- **Names.** No name that another roadmap cites changed.
- **Fetching.** OAI26lib Cover.lean and Sheet.lean were fetched through the sources service under the existing key, without writing to the manifest.
- **Missing sources.** No text is missing, and no `needs-references.toml` was written.
- **Ownership.** No construction was added, so the repair raises no ownership question.
