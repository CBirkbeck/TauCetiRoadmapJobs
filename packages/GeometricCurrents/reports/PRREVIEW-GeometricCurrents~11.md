# Review of GeometricCurrents (pull request #6212 at ee374c0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 127 lines changed since `d311ad4`, together with the pull request's title and description. Accepted with no finding: the two new Euclidean headline statements of `Suggested.lean` (mass-minimizing integral fillings; mass minimality of the boundary current of the Simons region in ℝ⁸) are true as stated and elaborate, every Tau Ceti declaration the new README sentences and the docstring name exists at the pin under that name and file, the four locators into Simon's *Lectures* hold, and the description states this change. All five small corrections of the previous review are repaired; one new small correction (an offer) and three format notes carried from before remain, none blocking. Nothing is left for a human to decide.

## C01 — With Tau Ceti's Euclidean integral currents, the Euclidean case of Federer–Fleming compactness (G4b) can be written too; the docstring lists it as lacking "integral currents on a manifold" only

The module docstring of `Suggested.lean` now states the Euclidean headlines of G5 and G7 and keeps G4b among the headlines that are not statable, "it lacks integral currents on a manifold". That reason holds for G4b on a manifold; G4b's own text speaks of "the proved Euclidean/manifold support setting", and the Euclidean theorem, which the new `exists_massMinimizing_integralFilling` rests on, uses only carriers of the pin. The following elaborates against `TauCeti/Analysis/Distribution/Rectifiable/Integral.lean` with `sorry` as its only warning: for `T : ℕ → 𝓓(⊤, V [⋀^Fin (k + 1)]→L[ℝ] ℝ) →L[ℝ] ℝ`, a compact `K`, `∀ i, IsIntegralCurrent (T i) ∧ dsupport (T i) ⊆ K` and `∀ i, mass (T i) ≤ C ∧ mass (T i ∘L extDerivCLM) ≤ C` with `C : ℝ≥0`, there are a strictly monotone `σ` and `T'` with `IsIntegralCurrent T'`, `dsupport T' ⊆ K` and `∀ φ, Tendsto (fun i => T (σ i) φ) atTop (𝓝 (T' φ))`.

The author would either state it beside the G5 theorem, as was done for G5 and G7, or say in the G4b bullet of the docstring that the Euclidean case is statable and is left to the README. Nothing stated is wrong as it stands.

## N01 — In G4d the norm axioms omit `|0| = 0`

"(|g| = 0 only for g = 0, …)" (line 896) does not say that |0| = 0; the constant |g| = 1 satisfies the three listed conditions. White §1.1, which the section cites, has "equality if and only if g = 0" (White1999 line 125); "|g| = 0 exactly when g = 0" would agree with it.

## N02 — Untouched text: two names in code font are declared nowhere

`integralCurrentHomologySingularIso` (line 473) and `locallyMinimizingIntegralHypersurface_regular` (line 1692) are declared in no file, so a reader cannot tell a proposed name from an existing one. "A theorem we call …" at each would mark them as proposals.

## N03 — Untouched text: line 153 cites a Mathlib pull request by its number

"Mathlib's area-formula design #39120" would outlast the number if it named the statement meant.

## Previous findings

The review of `d311ad4` had no finding (no R-numbered point). Its small corrections and format notes, by their numbers there:

- C01 — repaired: the description's GeometricCurrents bullet now names the overview's list, the paragraph on carriers, the GeometricMeasureTheory row, the item graph, the source of each new section and the five new References entries.
- C02 — repaired: the docstring says the other headlines need integral currents "on a manifold", names the four Tau Ceti predicates, and the file states the G5 filling theorem; G2 and G3 name the declarations.
- C03 — repaired: G6.5's *Needs:* line ends "RiemannianGeometry R5a Gauss and Codazzi equations"; R5a states them.
- C04 — repaired: "on which a locally integral current T of codimension one is locally minimizing with ∂T = 0, construct the local integer BV height of T".
- C05 — repaired: G6.3 cites Simon's *Lectures*, Theorem 23.1, p. 120, under hypotheses 22.4, p. 114; G6.5 cites Lemma 35.5, p. 205, and the proof of Theorem A.4, p. 259. All four read in the text.
- N01 — not repaired: "(|g| = 0 only for g = 0, |−g| = |g| and |g + h| ≤ |g| + |h|)"; N01 above.
- N02 — not repaired (untouched text): N02 above.
- N03 — not repaired (untouched text): N03 above.

No repair introduced a new problem.

## Verified sound

| Statement | Instances tried | Values computed (README or Lean side / other side) | Result | Change |
|---|---|---|---|---|
| `exists_massMinimizing_integralFilling` (G5) | k + 1 > dim V; k + 1 = dim V; dim V = 0; B = 0 | forms of degree > dim V vanish, so S = 0, B = 0, T = 0; top degree: filling unique by constancy; B = 0: T = 0, mass 0 | true; hypothesis `hB` is the README's "nonempty filling class" | none |
| same, generality | README "compactly supported integral (k−1)-boundary" against Lean `B` in degree `k`, fillings in degree `k + 1` | same statement with k shifted by one; `mass` is `ℝ≥0∞`, finite on competitors by `IsNormal` | agree | none |
| `simonsConeCurrent` (G7) | elaborated type; mass in open W | a 7-current on ℝ⁸; with `Fact (finrank = 7 + 1)` supplied, `localMass (simonsConeCurrent o) W = TauCeti.perimeter volume W (simonsRegion 4)` proved from the cited lemma | docstring's claim holds | none |
| `localMass_simonsConeCurrent_le` (G7) | Q = 0; Q ↦ −Q; W = ℝ⁸; Q = integer BV f, layers F_j = {1_E + f ≥ j} | Q = 0: equality; sign of ∂Q immaterial (subgroup); W = ℝ⁸: both sides ∞; mass of ∂(1_E + f) in W = Σ_j P(F_j; W) ≥ P(F_1; W) ≥ P(E; W), as F_1 ∆ E ⊆ spt f compact in W | true, given `perimeter_simonsRegion_le` at m = 4 | none |
| one-tactic probe of the two new theorems | `simp`, `rfl`, `le_rfl`, `localMass_mono`, `simpa using hB` | none closes either | not padding | none |
| G2 sentence on Tau Ceti's currents | four predicates, subgroups, boundary preservation | `IsIntegerRectifiable` in `Rectifiable/IntegerRectifiable.lean`; the other three, `locallyIntegralCurrents`, `integralCurrents`, `compactlySupportedIntegralCurrents` and three `comp_extDerivCLM` theorems in `Rectifiable/Integral.lean` | as written | none |
| G3 sentence on the complexes | X = K, A ⊆ K | `compactlySupportedIntegralCurrentChainComplex Ω K` (currents with `dsupport ⊆ K`), relative complex the cokernel of the inclusion for `A ⊆ K`, in `Rectifiable/ChainComplex.lean` | as written | none |
| G6.2 perimeter-layer hypotheses | ∂T ≠ 0 in the ball | no integer BV height exists then; the new clause excludes it | repaired | none |
| G6.3 acceptance theorem (seeded) against Simon 23.1 with 22.4 | p > n, θ ≥ 1 a.e., mass ratio < 1 + ε | source: C^(1,1−n/p) graph on a ball of radius γρ with the estimate; README: "multiplicity near one", mean curvature in Lᵖ, p > m | supports the sentence | none |
| G6.5 splitting against Simon 35.5 and the proof of A.4 | cone; translation invariance along a subspace of dimension m < n | source: S = product with S₀ minimizing, a cone when S is; p. 259: a tangent at x of a 0-homogeneous object is invariant along x | supports the sentence | none |

The rows for the untouched statements stand as in the previous review, of `d311ad4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| G6.5 | RiemannianGeometry R5a | yes, on main and at this head | yes: R5a includes the Gauss, Codazzi and Ricci equations of an isometric immersion | the item graph already named it |

- Source locators checked against the text: 4 in 1 source. Simon1983 lines 3869–3876 (22.4, printed p. 114), 4030–4039 (Theorem 23.1, p. 120), 6562–6571 (Lemma 35.5, p. 205), 8190 and 8259–8297 (Theorem A.4, stated p. 256, the cited step of its proof p. 259).
- Library declarations opened at the pin: 14 (`Distribution.IsIntegerRectifiable`, `IsLocallyIntegral`, `IsIntegralCurrent`, `IsCompactlySupportedIntegralCurrent`, the three subgroups, the three `comp_extDerivCLM` theorems, the two chain complexes, `Distribution.massRestrict` in `Mass/Extension.lean`, `Orientation.integrationCurrent`, `Orientation.localMass_massRestrict_integrationCurrent_comp_extDerivCLM_eq_perimeter` in `Rectifiable/Perimeter.lean`). No declaration of the pin states either new theorem.
- Cross-roadmap citations of the changed text resolved: 1 (table above).
- Outside the folder: the pull request changes only the folders it is said to own.
- Automatic checks: all passed on this head.
- Dependency check: `depcheck: 32 roadmaps, 122 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` prints only the three `sorry` warnings (lines 59, 84, 112); the five elaborated signatures match the README statements, no binder lost.
- Title and description: 34 sections counted (13 + 6 + 5 + 5 + 5); eight READMEs changed; no heading or declaration removed, three declarations added and all three named in the description; its bullet on `Suggested.lean` and Tau Ceti's integral currents agrees with the head sentence by sentence.

Overlap check: read Varifolds, CalibratedGeometry, RiemannianGeometry, GeometricMeasureTheory and PositiveMass in the earlier reviews, and RiemannianGeometry R5a again at this head; the change adds no object and no section, so ownership is unchanged: tangent cones, blow-down limits and flat singular points are GeometricCurrents' for currents and Varifolds' for varifolds; perimeter on Riemannian manifolds is GeometricMeasureTheory's (Layer 7). Nothing else is shared. The other open pull request that touches this roadmap (marking core roadmaps) merges cleanly with this one.

Source independence: changed passages only; 3 passages (the sentence of G6.3, the sentence of G6.5, the References entry) compared with 1 source (Simon1983), none shared; largest share of locators Ambrosio–Kirchheim, as in the earlier reviews (not recounted). No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the headline is interior regularity of mass-minimizing hypersurfaces through ambient dimension 7, with Bombieri–De Giorgi–Giusti (1969) minimality of the Simons cones as sharpness (G7), used by the minimal-hypersurface route to positive mass (PositiveMass Layer 3); G3b–G3c are Ambrosio–Kirchheim's (2000) metric currents. Rests on the README, AmbrosioKirchheim2000 and BombieriDeGiorgiGiusti1969.

## Not verifiable

- That `perimeter_simonsRegion_le` holds for every open Ω, on which the truth of `localMass_simonsConeCurrent_le` rests: it is the existing headline, passed by the earlier reviews, and was not re-derived.
- The journal volumes and page ranges of the Marchese–Stuvard, De Lellis–Hirsch–Marchese–Stuvard and Marques–Neves entries: the cached texts are the arXiv versions and do not print them.
- That the numbering of the Ambrosio–Kirchheim preprint agrees with the published version: the README cites the preprint's numbering explicitly.

## Source issues

- **Misprint** in LeuzingerYoung2017 at §2.4, equation (11), p. 16: the source says the integrand of the i-th summand is f composed with the whole chain α; it should be f composed with the i-th simplex αᵢ; affects nothing.

## For the human reviewers

- none
