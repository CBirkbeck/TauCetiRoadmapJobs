# Review of EtaleDualityAndPerverseSheavesPartII (pull request #8202 at 70efd4c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `e73445f`. The new composition statement of §0.1, its two Checks and the rewritten base-change sentence were checked against ILO II 1.1.8, 1.1.10 and 1.2.7, together with the text that used the old claim, the fingerprint record and the pull request's text; the corrected statement and both counterexamples are true, and nothing relied on unconditional composition. Accepted, with four small corrections (two in the changed bullet: "neither hypothesis can be dropped" fails for ℓ = 1, and the statement has no proof route; two in untouched text) and two format notes on untouched text, none blocking; nothing is left for a human to decide.

## C01 — "Neither hypothesis can be dropped" is false for ℓ = 1, where the image hypothesis is not needed

In the changed bullet of §0.1 (line 61), a reader working with the alteration topology alt = alt_1′ would add a hypothesis that is not needed there. For ℓ = 1 the second condition of maximal ℓ′-finiteness is empty (the definition on line 45; ILO II 1.1.9). So if f is maximally dominant and g is maximally finite, g ∘ f is maximally finite whatever the image of f. For example, the composite Spec ℚ(i) → Spec ℚ in the first new Check is maximally finite. That Check is a witness for ℓ = 2 and for ℓ = ∞ (2 ∉ {1}), but not for odd ℓ (2 ∈ ℓ′) or for ℓ = 1. The blow-up Check works for every ℓ. A possible repair: "Neither hypothesis can be dropped for ℓ ≠ 1 (last two checks); for ℓ = 1 maximal dominance of f suffices."

## C02 — The new composition statement has neither a proof route nor a locator in the README

The bullet on line 61 is a statement of the roadmap's own, and the route paragraph of §0.1 (line 65) covers every other bullet but not this one. The three-step argument is only in the pull request's description, so an implementer of §0.1 must rebuild it. The smallest repair is one sentence in the route paragraph. For example: f sends maximal points to maximal points, so the residue extensions are finite in a tower; over a maximal point of Z in the image, take a maximal point of Y of degree in ℓ′ (from g), which lies in the image of f, then one of X above it (from f); degrees multiply (Tau Ceti `AlgebraicGeometry.Scheme.Hom.residueDegree_comp`). ILO II 1.1.2 (composition of maximally dominant morphisms) and the proof of ILO II 1.2.6 (the case ℓ = 1, for finite type) cover parts of it.

## C03 — Untouched text: §0.1, line 47: "ℓ′-finiteness at maximal points refines its ℓ′-alterations to non-proper morphisms" understates the difference

The sentence suggests the two notions differ only in properness. In fact AdicCoefficientsAndComparisonsPartII §0.4 asks that every generic degree be prime to ℓ. The definition here asks only for some point of degree in ℓ′ over each maximal point in the image. The new Check exhibits the difference. Spec ℚ ⊔ Spec ℚ(i) → Spec ℚ is an alteration in the sense of AdicCoefficientsAndComparisonsPartII §0.3 and is maximally 2′-finite. It has generic degrees 1 and 2, so it is not a 2′-alteration there. In a separate pull request, the sentence could say that the degree condition is existential here and universal there.

## C04 — Untouched text: four supplier contracts under `## Exact supplier contracts` (lines 1602, 1606, 1618, 1636) still declare gaps

These lines are unchanged from `main`. Each reads "What … must provide (gap:…)": henselian quasi-excellence and catenarity (SchemeAndStackFoundations §0.21), Elkik's finite-algebra equivalence (SchemeAndStackFoundations §0.14), equicharacteristic Cohen coefficients (DeformationAndDerivedPatchingAlgebra §1.10) and generic constructibility over a noetherian base (EtaleCohomologyFoundations §F.3). The repair, for a separate pull request: state each one in its supplier as a new section at the end of the layer that holds the cited section, and cite it here. Alternatively, state it in this roadmap if it is special to it.

## N01 — Untouched text: about a dozen citations write AdicCoefficientsAndComparisonsPartII sections with a `PA.` prefix that no heading carries

Examples are "§§PA.0.2–PA.0.8, PA.0.11" (lines 47, 127, 1545), "§PA.0.3" (line 77), and the Dependencies paragraphs at lines 547 and 1323. The supplier's headings are `### 0.2`, `### 0.3`, …, and the *Needs:* line of §0.1 already writes "§§0.2–0.8, §0.11". The same form throughout would let every citation resolve.

## N02 — Untouched text: about 110 README lines cite sources by a line number of a text extraction

For example, "ILO14 line 1221" (line 45). A reader holding the published text cannot use these numbers. The theorem, section or printed page beside each one is enough, so the "line N" clauses can go in a separate pull request.

## Previous findings

The previous report (of pull request #6668 at `b9f91cb`) had no finding. Its remarks:

- C01 (four inherited gaps): not repaired. The text is untouched, and the remark stands as C04.
- N01 (the `PA.` form): not repaired. The text is untouched, and the remark stands as N01.
- N02 (extraction line numbers): not repaired. The text is untouched, and the remark stands as N02.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| Line 61: base change in alt preserves maximal ℓ′-finiteness (ILO II 1.2.7) | Bl₀𝔸² → 𝔸² (ℓ = 1), pulled back to the origin by the ordinary product; same map in alt | Ordinary: ℙ¹ → Spec k, κ = k(t), infinite. In alt: maximal points of (X×_Y Y′)^md finite over S; degree lemma gives (b) | "in alt" is needed and suffices; true |
| Line 61: g ∘ f maximally ℓ′-finite if f maximally dominant and every maximal point of Y in im f | ℓ = 3: Spec ℚ(ζ₈) → Spec ℚ(i) → Spec ℚ; ℓ = 2: identity of Spec ℚ ⊔ Spec ℚ(i), then structure map | Degrees 2·2 = 4, prime to 3 ✓; composite = g, point of degree 1 over ℚ ✓ | True; proof: finite towers, then degrees multiply in ℓ′ |
| Same, degenerate ℓ | ℓ = 1, ℓ = ∞, X = ∅ | ℓ = 1: Spec ℚ(i) → Spec ℚ maximally finite regardless; ℓ = ∞: 2 ∉ {1}; X = ∅: hypothesis forces Y = ∅ | Image hypothesis superfluous at ℓ = 1 (C01) |
| Line 61: morphisms of alt/S are maximally dominant (ILO II 1.1.10); "covers every surjective f" | S = Spec ℚ, Spec ℚ(i) → Spec ℚ ⊔ Spec ℚ(i) | η ↦ the ℚ(i)-point, which is maximal ✓; surjective f hits every maximal point | True; ILO II 1.1.10, printed p. 24, states it |
| Line 81: Check ℚ(i), ℓ = 2 | f inclusion, g structure map, all in alt/Spec ℚ | f: degree 1; g: degrees 1 (ℚ) and 2 (ℚ(i)), so a degree-1 point over ζ; g∘f: only point, degree 2 ∉ 2′ | True; f maximally dominant, misses Spec ℚ |
| Line 83: Check blow-up | Z = 𝔸²_k, Y = Bl₀𝔸², ξ generic point of E ≅ ℙ¹, X = Spec κ(ξ) ⊔ Y | X → Y: degrees 1, 1; Y → Z: degree 1; Spec κ(ξ) ↦ origin, k(t)/k has trdeg 1, so it is infinite | True for every ℓ; image hypothesis holds, maximal dominance fails |
| Line 47 (untouched; C03) against AdicCoefficientsAndComparisonsPartII §0.4 | Spec ℚ ⊔ Spec ℚ(i) → Spec ℚ | Adic: degrees {1, 2}, not all odd, so not a 2′-alteration; here: degree-1 point exists, so maximally 2′-finite | The notions differ beyond properness |
| Uses of composition elsewhere (lines 97, 111, 127, 507; §§0.2–0.3) | Every composite of type-(ii) maps there | All proper surjective morphisms of alt/S, so f is surjective and maximally dominant | Covered by the new statement; nothing relied on the old claim |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 (changed), *Needs:* | AdicCoefficientsAndComparisonsPartII §0.2 | yes, on main | yes: maximal points and maximally dominating morphisms | the *Needs:* line is unchanged |
| §0.1 (changed), *Needs:* | AdicCoefficientsAndComparisonsPartII §§0.3–0.4 | yes, on main | yes: alterations and ℓ′-alterations, used by the Check on line 77 and the comparison on line 47 | see C03 |
| §0.1 (changed), *Needs:* | AdicCoefficientsAndComparisonsPartII §§0.5–0.8, §0.11 | yes, on main | not used by §0.1 (pseudo-projective maps, flattening, Chow, snc, surfaces) | untouched over-citation, harmless to the order |

- Downstream use: a composite of two type-(ii) generators of §0.2 in alt/S (proper, surjective, maximally ℓ′-finite), 4 clauses: proper → Mathlib `AlgebraicGeometry.IsProper` (stable under composition); surjective → composition of surjections; f maximally dominant → ILO II 1.1.10 (route of §0.1); maximally ℓ′-finite → the changed bullet of §0.1.
- Source locators checked against the text: 7 in ILO14 Exposé II (1.1.2, 1.1.8, 1.1.9, 1.1.10, 1.2.6 proof, 1.2.7, 2.3.1–2.3.2), at ILO14 lines 1158–1217, 1253–1275, 1373–1384. No README locator is flagged as unverified. None of the seeded targets (0.8, 3.1, 3.6, 5.2, 5.6–5.8, 6.1, 6.3, 6.4, 6.6, 6.8, 7.2, 8.4, 8.6) lies in changed or affected text.
- Library declarations opened: Tau Ceti `AlgebraicGeometry.Scheme.Hom.residueDegree_comp` (`TauCeti/AlgebraicGeometry/ResidueDegree.lean`). The pinned Tau Ceti has no maximal-finiteness predicate.
- Cross-roadmap citations resolved: AdicCoefficientsAndComparisonsPartII §§0.2–0.8, 0.11 on main (table). No roadmap on main or at an open head cites EtaleDualityAndPerverseSheavesPartII §0.1, and only this roadmap uses the predicate.
- Automatic checks rerun at this head: every check at 0, with the note of four inherited gaps (C04). Dependency check (`--movable --pr 8202`), full output: `depcheck: 91 roadmaps, 383 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e73445f5485b (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EtaleDualityAndPerverseSheavesPartII/Suggested.lean` gave only nine "declaration uses `sorry`" warnings (lines 94, 117, 210, 254, 291, 311, 326, 349, 371). The file is unchanged since the merge base, so the signatures were not recompared and the padding probe was not rerun.
- Record and fingerprints: 9 layers at the merge base, all kept; no heading or Lean declaration is removed. §0.1 is recorded `strengthened`, and the check reads the same. The claim is narrowed and the section now requires two Checks, so `editorial` would be wrong. No file outside the folder changes besides the record. `metadata.toml` has `core = true`.
- Title and description, sentence by sentence: each one agrees with the head. The old wording quoted is the merge base's line 61. The proof sketch is correct. "The later sections compose proper surjective maximally ℓ′-finite morphisms" matches lines 97, 111, 127 and 507. "The definition and `Suggested.lean` are unchanged" is true.

Overlap check: read ClassicalAdicEtaleCohomology, LefschetzPencilsAndVanishingCycles, AdicCoefficientsAndComparisonsPartII (main and the head of #7211) and EtaleDualityAndPerverseSheaves (open heads). The changed object, the existential predicate of maximal ℓ′-finiteness and its composition, is owned here alone. AdicCoefficientsAndComparisonsPartII owns maximal domination (§0.2) and ℓ′-alterations with every degree prime to ℓ (§0.4), a different predicate. The other two roadmaps do not use either.

Source independence: changed passages only; 3 passages compared with 1 source (ILO14 Exposé II 1.1.2, 1.1.8, 1.1.10, 1.2.6–1.2.7). Nothing is shared or translated beyond the forced dozen-word statement of base-change stability. The two Checks have no source counterpart (ILO II 1.2.4 uses the same blow-up for another point). No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 0 builds the alteration sites on which Gabber's uniformization (Layer 2) and his finiteness, affine Lefschetz and duality theorems for quasi-excellent schemes (Layers 4–6) are stated (Illusie, Laszlo and Orgogozo, 2014). Layers 7–8 give the local Lefschetz and tilting inputs of Česnavičius and Scholze (2024). Rests on the README Summary and ILO14 Exposé II.

Scope: mainstream mathematics — the change is a correction adding no section, target or source. Headlines: ILO14, Astérisque 363–364 (SMF, 2014), verified by the Numdam record of the published Exposé II and MR3309086 in CS24's bibliography; CS24, Annals of Mathematics 199 (2024), 51–180, as the README gives (not re-verified). No author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- None for the change: every locator it cites was read in ILO14.

## Source issues

- **Gap** in ILO14 at Exposé II, Proposition 1.2.7, printed p. 25: the source says maximal ℓ′-finiteness is stable under base change with no restriction, and proves only the residue-degree lemma for fields; it should say base change in alt/S (or flat base change), since Bl₀𝔸² → 𝔸² pulled back to the origin is ℙ¹ → Spec k, not maximally finite; affects nothing.

## For the human reviewers

- none
