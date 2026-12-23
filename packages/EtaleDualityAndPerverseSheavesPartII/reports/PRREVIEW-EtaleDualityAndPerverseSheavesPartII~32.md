# Review of EtaleDualityAndPerverseSheavesPartII (pull request #8202 at 70efd4c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `e73445f`. The rewritten interface bullet of §0.1 (base change in alt, composition under two hypotheses on the first map) and its two new Checks were recomputed and read against ILO II 1.1.2, 1.1.8–1.1.10, 1.2.3 and 1.2.7, together with the passages that compose maximally ℓ′-finite morphisms, the fingerprint record and the pull request's text. The composition statement and both counterexamples are true, and no later section relied on the unconditional claim. Accepted, with four small corrections (two in the changed bullet, two in untouched text) and two format notes on untouched text, none blocking; nothing is left for a human to decide.

## C01 — "Neither hypothesis can be dropped" does not hold for ℓ = 1, where maximal dominance of f alone suffices

A reader using the alteration topology alt = alt_1′ would carry the image hypothesis without need. In the changed bullet of §0.1 (line 61) the statement is for every ℓ of the section (a prime, 1 or ∞). For ℓ = 1 the second condition of the definition is empty (line 45; ILO II 1.1.9), so g ∘ f is maximally finite as soon as f is maximally dominant: the composite Spec ℚ(i) → Spec ℚ of the first new Check is maximally finite. That Check separates for ℓ = 2 and ℓ = ∞ (2 ∉ {1}) only; for an odd prime ℓ the same construction with a field of degree ℓ over ℚ does. The blow-up Check works for every ℓ. A possible wording: "Neither hypothesis can be dropped for ℓ ≠ 1 (last two checks); for ℓ = 1 maximal dominance of f suffices."

## C02 — The composition statement has neither a route nor a locator in the README

The statement on line 61 is the roadmap's own (ILO II has no such proposition; 1.1.2 gives only composition of maximally dominant morphisms, and the proof of 1.2.6 the case ℓ = 1 in finite type), and the route paragraph of §0.1 (line 65) covers the other bullets but not this one. The argument stands only in the pull request's description, so an implementer must rebuild it. One sentence in the route paragraph would do: f sends a maximal point of X to a maximal point of Y, so both residue extensions are finite; over a maximal point μ of Z in the image of g ∘ f, g gives a maximal point ν of Y of degree in ℓ′, ν lies in the image of f, f gives a maximal point of X over ν of degree in ℓ′, and degrees multiply (Tau Ceti `AlgebraicGeometry.Scheme.Hom.residueDegree_comp`).

## C03 — Untouched text: README §0.1, line 47: "refines its ℓ′-alterations to non-proper morphisms" understates the difference between the two notions

The sentence reads as if properness were the only difference. AdicCoefficientsAndComparisonsPartII §0.4 asks that every generic degree be prime to ℓ; the definition on line 45 asks for one maximal point of degree in ℓ′ over each maximal point in the image. The new Check on line 81 shows the two apart: Spec ℚ ⊔ Spec ℚ(i) → Spec ℚ is an alteration and maximally 2′-finite, with generic degrees 1 and 2, so it is no 2′-alteration there. For a separate pull request: say that the degree condition is existential here and universal there.

## C04 — Untouched text: README `## Exact supplier contracts`, lines 1602, 1606, 1618 and 1636 still state four statements as owed by suppliers

These lines are `main`'s. Each opens "What … must provide": henselian quasi-excellence and universal catenarity (SchemeAndStackFoundations, by §0.21), Elkik's equivalence of finite algebras (SchemeAndStackFoundations, by §0.14), Cohen coefficient fields in equal characteristic (DeformationAndDerivedPatchingAlgebra, by §1.10) and generic constructibility over a noetherian base (EtaleCohomologyFoundations, by §F.3). For a separate pull request: state each in its supplier as a new section at the end of the layer holding the section named, and cite it; or state it in this roadmap where it is special to it.

## N01 — Untouched text: eight README lines cite AdicCoefficientsAndComparisonsPartII sections as `PA.0.n`, an id no heading there carries

Lines 47, 77, 127, 187, 265, 1323, 1545 and 1622. The supplier's headings are `### 0.2` … `### 0.11`, and the *Needs:* line of §0.1 already writes "§§0.2–0.8, §0.11"; the same form throughout lets a reader find every section.

## N02 — Untouched text: about 110 README lines give a line number of a text extraction beside the source's own locator

For example "ILO14 line 1221" on line 45. A reader holding the published volume cannot use it; the theorem, section or printed page beside it is enough.

## Previous findings

The previous review, of this same head, had no finding. Its remarks, each checked again at this head:

- C01 ("neither hypothesis can be dropped" for ℓ = 1): not repaired; line 61 reads "Neither hypothesis can be dropped (last two checks)". Stands as C01.
- C02 (no route for the composition statement): not repaired; line 65 does not mention composition. Stands as C02.
- C03 and C04 (untouched text, lines 47 and 1602–1636): unchanged; stand as C03 and C04.
- N01 and N02 (untouched text): unchanged; stand as N01 and N02.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| Line 61: maximal ℓ′-finiteness is stable under base change in alt (ILO II 1.2.7) | ℓ = 1: Bl₀𝔸² → 𝔸² pulled back to the origin, ordinary product and product in alt | Ordinary: ℙ¹ → Spec k, κ = k(t) infinite over k. In alt: (−)^md of the product, maximal points finite over S | True with "in alt"; the source's field lemma gives the degree in ℓ′ |
| Line 61: g ∘ f maximally ℓ′-finite when f is maximally dominant and hits every maximal point of Y | ℓ = 3: Spec ℚ(ζ₈) → Spec ℚ(i) → Spec ℚ; ℓ = 2: identity of Spec ℚ ⊔ Spec ℚ(i), then structure map; X = ∅ | 2·2 = 4 ∈ 3′; composite = g, degree-1 point over ℚ; X = ∅ forces Y = ∅, vacuous | True; ℓ′ is closed under products for ℓ prime, 1, ∞ |
| Same, ℓ = 1 and ℓ = ∞ | Spec ℚ(i) → Spec ℚ ⊔ Spec ℚ(i) → Spec ℚ | ℓ = 1: composite maximally finite (degree 2 finite); ℓ = ∞: 2 ∉ {1}, fails | Image hypothesis not needed at ℓ = 1 (C01) |
| Line 61: morphisms of alt/S are maximally dominant (ILO II 1.1.10), so every surjective f is covered | S = Spec ℚ, inclusion Spec ℚ(i) → Spec ℚ ⊔ Spec ℚ(i) | Maximal point ↦ the ℚ(i)-point, maximal; a surjection hits all maximal points | True; 1.1.10 and the second fact of 1.2.3 say it (ILO14 lines 1206–1209, 1228) |
| Line 81: Check, ℓ = 2 | f inclusion, g structure map | f: degree 1. g: degrees 1, 2; degree-1 point over Spec ℚ. g ∘ f: only degree 2 ∉ 2′. All three schemes finite reduced over ℚ | True; f is maximally dominant and misses the maximal point Spec ℚ of its target |
| Line 83: Check, blow-up | Z = 𝔸²_k, Y = Bl₀𝔸², ξ generic point of E ≅ ℙ¹, X = Spec κ(ξ) ⊔ Y | X → Y: degrees 1, 1; only maximal point of Y is hit. Y → Z: degree 1. Composite: Spec κ(ξ) ↦ origin, κ(ξ) = k(t), trdeg 1 over k | True for every ℓ; ξ is not maximal in Y, so X → Y is not maximally dominant |
| Line 47 (untouched; C03) against AdicCoefficientsAndComparisonsPartII §0.4 | Spec ℚ ⊔ Spec ℚ(i) → Spec ℚ, ℓ = 2 | There: degrees {1, 2}, not all odd, no 2′-alteration. Here: a degree-1 point exists, maximally 2′-finite | The notions differ beyond properness |
| Compositions of maximally ℓ′-finite maps elsewhere (§0.2 generators (ii), line 87; §0.3 route, line 127) | Each composite of generators of type (ii) | Proper surjective morphisms of alt/S: f surjective, maximally dominant by 1.1.10 | Covered by the new statement; nothing used the unconditional claim |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 (changed; *Needs:* line unchanged) | AdicCoefficientsAndComparisonsPartII §0.2 | yes, on main | yes: maximal points, maximally dominating morphisms | same notion as ILO II 1.1.2 |
| §0.1 | AdicCoefficientsAndComparisonsPartII §§0.3–0.4 | yes, on main | yes: alterations (Check on line 77), ℓ′-alterations (comparison on line 47) | see C03 |
| §0.1 | AdicCoefficientsAndComparisonsPartII §§0.5–0.8, §0.11 | yes, on main | not used by §0.1 | untouched; no effect on the order |

- Downstream use: the composite of two generators of type (ii) of §0.2 in alt/S is proper, surjective and maximally ℓ′-finite, 4 clauses: proper → Mathlib `AlgebraicGeometry.IsProper` (composition); surjective → composition of surjections; f maximally dominant → ILO II 1.1.10 (route of §0.1); maximally ℓ′-finite → the changed bullet of §0.1.
- Source locators checked against the text: 7 in ILO14 Exposé II (1.1.2, 1.1.8, 1.1.9, 1.1.10, 1.2.3, 1.2.6 proof, 1.2.7; ILO14 lines 1158–1275). The README flags no locator as unverified. None of the fifteen seeded targets (0.6, 3.1, 3.3–3.5, 5.2, 6.3–6.5, 6.8, 6.10, 6.12, 7.3, 8.3, 8.5) lies in changed or affected text.
- Library declarations opened: Tau Ceti `AlgebraicGeometry.Scheme.Hom.residueDegree_comp` (`TauCeti/AlgebraicGeometry/ResidueDegree.lean`). `Suggested.lean` has no declaration on maximal finiteness.
- Cross-roadmap citations resolved: AdicCoefficientsAndComparisonsPartII §§0.2–0.8 and 0.11 on main (table). No roadmap on main cites EtaleDualityAndPerverseSheavesPartII §0.1.
- Automatic checks at this head: all passed, with the note of four supplier statements owed since `main` (C04). Dependency check, output: `depcheck: 93 roadmaps, 399 edges, 0 problem(s)`. Section check, output: `sections: 0 finding(s) against e73445f5485b (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EtaleDualityAndPerverseSheavesPartII/Suggested.lean` gives nine "declaration uses `sorry`" warnings and nothing else. The file is `main`'s, so signatures were not recompared and the one-tactic probe was not rerun.
- Record and fingerprints: 9 layers at the merge base, all kept; no heading or declaration removed. §0.1 is recorded `strengthened` and read so: the claim is narrowed and two Checks are added, so `editorial` would be wrong. Outside the folder only the record file changes. `metadata.toml` has `core = true`.
- The pull request's text, sentence by sentence: agrees with the head. The quoted old wording is the merge base's line 61; the proof sketch is correct; "the later sections compose proper surjective maximally ℓ′-finite morphisms" matches lines 87 and 127; "the definition and `Suggested.lean` are unchanged" holds.

Overlap check: read ClassicalAdicEtaleCohomology, LefschetzPencilsAndVanishingCycles, AdicCoefficientsAndComparisonsPartII; the changed object, the existential predicate of maximal ℓ′-finiteness with its composition, is owned here alone. AdicCoefficientsAndComparisonsPartII owns maximal domination (§0.2) and ℓ′-alterations with every degree prime to ℓ (§0.4), a different predicate; the other two use neither. No other open pull request changes this roadmap.

Source independence: changed passages only; 3 passages compared with 1 source (ILO14 Exposé II 1.1.2, 1.1.10, 1.2.7), none shared beyond the forced short statement of base-change stability; the composition statement and both Checks have no counterpart in the source (1.2.4 uses the same blow-up for another point). No layer added, removed or reordered: arrangement not compared.

Research link: Layer 0 builds the alteration sites on which Gabber's uniformization and his finiteness, affine Lefschetz and duality theorems for quasi-excellent schemes are stated (Illusie, Laszlo and Orgogozo, 2014); Layers 7–8 give the local Lefschetz and tilting inputs of Česnavičius and Scholze (2024). Rests on the README Summary and ILO14 Exposé II.

Scope: mainstream mathematics — the change is a correction adding no section, target or source. Headlines: ILO14, Astérisque 363–364 (SMF, 2014), verified by the Numdam record of the published Exposé II and MR3309086 in CS24's bibliography; CS24, Annals of Mathematics 199 (2024), 51–180, as the README gives (not re-verified). No author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- None for the change: every locator it cites was read in ILO14.

## Source issues

- **Gap** in ILO14 at Exposé II, Proposition 1.2.7, printed p. 25: the source says maximal ℓ′-finiteness is stable under base change, without restriction, and proves only the residue-degree lemma for fields; it should say base change in alt/S (or flat base change), since the blow-up of the plane pulled back to the origin has an infinite residue extension; affects nothing.

## For the human reviewers

- none
