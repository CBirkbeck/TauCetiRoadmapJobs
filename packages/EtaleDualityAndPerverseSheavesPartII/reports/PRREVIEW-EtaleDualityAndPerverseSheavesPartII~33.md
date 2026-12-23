# Review of EtaleDualityAndPerverseSheavesPartII (pull request #8202 at 0feae46)
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `70efd4c`, with the pull request's title and description read against this head. The two small corrections of the previous review on the changed bullet of §0.1 are repaired, and the repair is true: the case ℓ = 1, the scope of each counterexample, and the new proof sentence for the composite were recomputed, and the Tau Ceti declaration it cites was opened at the pin. Accepted, with three small corrections (one new: the fingerprint record no longer matches §0.1 at this head; two carried, on untouched text) and three format notes, none blocking; nothing is left for a human to decide.

## C01 — The fingerprint record classifies a fingerprint of §0.1 that this head no longer has

The record file `goals/fingerprint-changes/EtaleDualityAndPerverseSheavesPartII-b6e9238e.toml` has one entry for `EtaleDualityAndPerverseSheavesPartII.0.1`, `78c2903a3bc9` → `ab6979bd4db7`, kind `strengthened`. It was written for the previous head. The last commit changed the interface bullet and the route paragraph of §0.1, and the section's fingerprint at this head is `f4b03d4ba649`. Running `python3 .github/scripts/check_fingerprint_changes.py` against the merge base reports "0 editorial, 0 strengthened, 1 unclassified; 1 problem with the record files": the entry classifies nothing, and §0.1 is left unclassified. The description's sentence "§0.1 is recorded as strengthened" therefore does not hold at this head.

The kind is right (the claim is narrowed, and two Checks and a route are added), only the `to_fp` is out of date. The record has not landed, so it can be refreshed in this pull request: `tauceti-roadmap fingerprints --pr 8202 --kinds FILE`, or set `to_fp = "f4b03d4ba649"` in the entry.

## C02 — Untouched text: README §0.1, line 47: "refines its ℓ′-alterations to non-proper morphisms" understates the difference between the two notions

Carried from the previous review, unchanged. AdicCoefficientsAndComparisonsPartII §0.4 asks that every generic degree be prime to ℓ; the definition on line 45 asks for one maximal point of degree in ℓ′ over each maximal point in the image. The Check on line 81 shows the two apart: Spec ℚ ⊔ Spec ℚ(i) → Spec ℚ is an alteration and maximally 2′-finite, with generic degrees 1 and 2, so it is no 2′-alteration there. For a separate pull request: say that the degree condition is existential here and universal there.

## C03 — Untouched text: README `## Exact supplier contracts`, lines 1604, 1608, 1620 and 1638 still state four statements as owed by suppliers

Carried from the previous review; these lines are `main`'s. Each opens "What … must provide": henselian quasi-excellence and universal catenarity (SchemeAndStackFoundations, by §0.21), Elkik's equivalence of finite algebras (SchemeAndStackFoundations, by §0.14), Cohen coefficient fields in equal characteristic (DeformationAndDerivedPatchingAlgebra, by §1.10) and generic constructibility over a noetherian base (EtaleCohomologyFoundations, by §F.3). For a separate pull request: state each in its supplier as a new section at the end of the layer holding the section named, and cite it; or state it in this roadmap where it is special to it.

## N01 — In the changed bullet of §0.1 (line 61), "the first" and "the second" count the Checks, while the sentence they stand in counts the hypotheses in the other order

"Neither hypothesis can be dropped (last two checks: the first for ℓ = 2 …; the second for every ℓ …)": the first Check is about the second hypothesis (the image condition), the second Check about the first (maximal dominance). Naming them would remove the crossing: "the image condition for ℓ = 2 …; maximal dominance for every ℓ".

## N02 — Untouched text: eight README lines cite AdicCoefficientsAndComparisonsPartII sections as `PA.0.n`, an id no heading there carries

Lines 47, 77, 127, 187, 265, 1323, 1545 and 1624. The supplier's headings are `### 0.2` … `### 0.11`, and the *Needs:* line of §0.1 already writes "§§0.2–0.8, §0.11".

## N03 — Untouched text: 78 README lines give a line number of a text extraction beside the source's own locator

For example "ILO14 line 1221" on line 45. A reader holding the published volume cannot use it; the theorem, section or printed page beside it is enough.

## Previous findings

The previous review, of `70efd4c`, had no finding (no R01). Its remarks, each checked at this head:

- C01 ("neither hypothesis can be dropped" for ℓ = 1) — repaired: line 61 now reads "For ℓ ≠ 1 neither hypothesis can be dropped … For ℓ = 1, where the second condition is empty, maximal dominance of f suffices."
- C02 (no route for the composition statement) — repaired: line 65 ends with the argument through maximal points and `AlgebraicGeometry.Scheme.Hom.residueDegree_comp`; the *Needs:* line and `### From Tau Ceti` name the declaration.
- C03 and C04 (untouched text) — unchanged; stand as C02 and C03.
- N01 and N02 (untouched text) — unchanged; stand as N02 and N03.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| Line 61: for ℓ = 1 maximal dominance of f suffices | Spec ℚ(i) → Spec ℚ ⊔ Spec ℚ(i) → Spec ℚ; general f, g | Composite degree 2, finite. In general η ↦ maximal ν; κ(η)/κ(ν) and κ(ν)/κ(g(ν)) finite | True; second condition empty at ℓ = 1 |
| Line 61: image condition needed for ℓ = 2, ∞, odd prime (first of the two Checks) | ℓ = 2 and ∞ with ℚ(i); ℓ = 3 with ℚ(∛2) | Inclusion: degree 1. Structure map: a degree-1 point over ℚ. Composite: 2 ∉ 2′, 2 ∉ {1}; 3 ∉ 3′ | True; f is maximally dominant and misses the point Spec ℚ |
| Line 61: maximal dominance needed for every ℓ, both factors of residue degree 1 at maximal points | X = Spec κ(ξ) ⊔ Bl₀𝔸² → Bl₀𝔸² → 𝔸² | X → Y: degrees 1, 1; the one maximal point of Y is hit. Y → Z: degree 1. Composite: κ(ξ) = k(t) over k, infinite | True for ℓ prime, 1, ∞ (1 ∈ ℓ′ always); image condition holds, so only dominance fails |
| Line 65: proof sentence for g ∘ f | ℓ = 3: Spec ℚ(ζ₈) → Spec ℚ(i) → Spec ℚ; X = ∅ | 2·2 = 4 ∈ 3′; X = ∅: no μ in the image, vacuous | True; ℓ′ closed under products for ℓ prime, 1 (all n ≥ 1), ∞ ({1}); μ in the image of g ∘ f lies in that of g |
| Line 1598: `residueDegree_comp`, with `residueDegree` 0 on infinite extensions | Declaration at the pin; degrees (2, 2); an infinite step | `(f ≫ g).residueDegree x = g.residueDegree (f x) * f.residueDegree x`; 4 = 2·2; `Module.finrank` gives 0 | As the README says; the route establishes finiteness before multiplying, so the junk value is not met |

The rows for the untouched statements stand as in the previous review, of `70efd4c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 (changed) | AdicCoefficientsAndComparisonsPartII §0.2 | yes, on main (`### 0.2`) | yes: maximal points, maximally dominating morphisms | used by the new route sentence |
| §0.1 | AdicCoefficientsAndComparisonsPartII §§0.3–0.4 | yes, on main | yes: alterations (Check on line 77), ℓ′-alterations (line 47) | see C02 |
| §0.1 | AdicCoefficientsAndComparisonsPartII §§0.5–0.8, §0.11 | yes, on main | not used by §0.1 | untouched items of the line |

- Source locators checked: none new; the diff adds no source locator (ILO II 1.1.10 and 1.2.7 on line 61 were read in the previous review). None of the fifteen seeded targets (1.1, 1.5, 2.1, 2.3, 2.4, 3.2, 3.3, 3.5, 4.2, 5.8, 5.9, 6.1, 6.6, 7.3, 8.4) lies in changed or affected text; the README flags no locator as unverified.
- Library declarations opened: Tau Ceti `AlgebraicGeometry.Scheme.Hom.residueDegree_comp` and `isScalarTower_residueField` (`TauCeti/AlgebraicGeometry/ResidueDegree.lean`); Mathlib `AlgebraicGeometry.Scheme.Hom.residueDegree` (`Mathlib/AlgebraicGeometry/ResidueField.lean`), a `Module.finrank`, hence 0 on an infinite extension.
- Cross-roadmap citations resolved: AdicCoefficientsAndComparisonsPartII §§0.2–0.8 and 0.11 on main (table).
- Automatic checks at this head: all passed, with the note of four supplier statements owed since `main` (C03). Dependency check, output: `depcheck: 91 roadmaps, 409 edges, 0 problem(s)`. Section check, output: `sections: 0 finding(s) against e73445f5485b (CYCLE, UNRESOLVED and HELD block)`. Citation-sign check: `signs: 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EtaleDualityAndPerverseSheavesPartII/Suggested.lean` gives nine "declaration uses `sorry`" warnings and nothing else. The file is `main`'s; no statement changed, so signatures and the one-tactic probe were not redone.
- Record and fingerprints: 9 layers at the merge base, all kept; no heading or declaration removed. One unit changes fingerprint, §0.1; the record's entry is stale (C01). Outside the folder only the record file changes. `metadata.toml` has `core = true`.
- The pull request's text, sentence by sentence against this head: title and description agree with it (the three bullets of "What changes" match lines 61, 65, 67, 81, 83 and 1598; "the definition and `Suggested.lean` are unchanged" holds), except the fingerprint sentence (C01).
- Filed text: none found.

Overlap check: read ClassicalAdicEtaleCohomology, LefschetzPencilsAndVanishingCycles, AdicCoefficientsAndComparisonsPartII; nothing shared with the changed passages. The existential predicate of maximal ℓ′-finiteness and its composition are owned here alone; AdicCoefficientsAndComparisonsPartII owns maximal domination (§0.2) and ℓ′-alterations (§0.4), a different predicate. No other open pull request changes this roadmap.

Source independence: changed passages only; 2 passages compared with 1 source (ILO14 Exposé II 1.1.10, 1.2.7), none shared: the ℓ = 1 clause, the scope of the Checks and the proof sentence have no counterpart in the source. No layer added, removed or reordered: arrangement not compared.

Research link: Layer 0 builds the alteration sites on which Gabber's uniformization and his finiteness, affine Lefschetz and duality theorems for quasi-excellent schemes are stated (Illusie, Laszlo and Orgogozo, 2014); Layers 7–8 give the local Lefschetz and tilting inputs of Česnavičius and Scholze (2024). Rests on the README Summary and ILO14 Exposé II.

Scope: mainstream mathematics — the change is a correction adding no section, target or source. Headlines: ILO14, Astérisque 363–364 (SMF, 2014), verified by the Numdam record of the published Exposé II and MR3309086 in CS24's bibliography; CS24, Annals of Mathematics 199 (2024), 51–180, as the README gives (not re-verified). No author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- None for the change: it adds no source locator, and the library declarations it names were opened at the pins.

## Source issues

- **Gap** in ILO14 at Exposé II, Proposition 1.2.7, printed p. 25: the source says maximal ℓ′-finiteness is stable under base change, without restriction, and proves only the residue-degree lemma for fields; it should say base change in alt/S (or flat base change), since the blow-up of the plane pulled back to the origin has an infinite residue extension; affects nothing.

## For the human reviewers

- none
