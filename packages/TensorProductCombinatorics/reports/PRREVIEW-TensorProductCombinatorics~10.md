# Review of TensorProductCombinatorics (pull request #4352 at 2279c5e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 36 changed lines since `109d9bc`. The change is a pure rename of "moment map" to "momentum map" in §7.2, §7.3, the layer guide, the scope and supplier paragraphs and one docstring line; every statement in the renamed passages was recomputed (the projective momentum map on ℂP¹, the central-character value, the Segre sum, the vanishing at a norm minimum) and none changed, no layer, item, id or Lean declaration is removed, and the two renamed headings keep their old anchors. Accepted with no finding; one small correction, on untouched text, and no format note. Nothing is left for a human beyond the choice of terminology itself.

## C01 — Untouched text: the last clause of the first Check of 7.2 gives the factor for the generator convention iH as 2π, where the computation gives 1/(2π)

In `TauCetiRoadmap/TensorProductCombinatorics/README.md`, the first Check of §7.2 (lines 1741–1742) ends "the generator convention iH in place of −2πiH would scale the image by 2π and flip it". A reader who uses the Check to tell the two conventions apart gets the wrong size. With the Fubini–Study form of total area 1 and `ι_ξ ω = dμ_ξ`, the generator −2πiH for H = diag(1,0) rotates ℂP¹ with period 1, so its Hamiltonian has range equal to the area, 1, as the Check says. The generator iH is −1/(2π) times that generator, so its Hamiltonian is −1/(2π) times the first: the image is the segment scaled by 1/(2π) and flipped, of length 1/(2π), not 2π. (The stated factor is right only if read the other way round: the expectation `Re⟨z,dρ(H)z⟩/⟨z,z⟩` is −2π times the momentum map of the generator iH.) The pull request did not write this clause; for a separate change, it would read "would scale the image by 1/(2π) and flip it", or say which map is compared with which.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 7.2: `⟨μ([z]),H⟩ = Re⟨z,dρ(H)z⟩/⟨z,z⟩`, orbit of spectrum λ | GL₂, λ=(1,0), z=(z₁,z₂), H=diag(h₁,h₂) | (h₁|z₁|²+h₂|z₂|²)/|z|²; μ([z]) = zz*/|z|², eigenvalues (1,0) | holds | none |
| 7.2 Check 1: torus image is the segment (1,0)–(0,1), area 1 | z=(1,0), (0,1), (1,1)/√2 | (1,0), (0,1), (½,½); period-1 circle, Hamiltonian range 1 = area 1 | holds | none |
| 7.2 Check 1, last clause: convention iH | generator iH = −(1/2π)(−2πiH) | Hamiltonian −(1/2π)·(first); image length 1/(2π), flipped; text says 2π | factor inverted | C01 (untouched text) |
| 7.2: generator −2πiH and pairing matrix (i/(2π))ξ | ξ = −2πiH | (i/(2π))·(−2πiH) = H | holds | none |
| 7.2 Check 2: λ=(0,0) and λ=(c,c) | V = det^c, dρ(H) = c·tr H | ⟨μ,H⟩ = c·tr H = tr(cI·H); c=0 gives 0 | holds | none |
| 7.2 Check 3: Segre momentum map is the sum | z=v_λ⊗v_μ⊗v_ν, H diagonal | Σ(λᵢ+μᵢ+νᵢ)hᵢ = tr((diag λ+diag μ+diag ν)H) | holds | none |
| 7.3: momentum map 0 at a norm minimum | d/dt‖exp(tH)v‖² at t=0 | 2Re⟨v,dρ(H)v⟩ = 0 for all Hermitian H, so μ([v]) = 0 | holds | none |
| 7.3 Check GL₁ | (a,b,c) | invariant iff a+b+c=0; 1×1 triple sums to a+b+c | holds | none |
| 7.3 Check GL₂ | (1,0),(1,0),(−1,−1) | diag(1,0)+diag(0,1)+diag(−1,−1) = 0; central character c·c·c⁻² = 1; Λ²V=det ⊂ V⊗V | holds | none |
| 7.3 locator: Knutson–Tao–Woodward II, §8 | arXiv math/0107011v2, appendix | §8 is the appendix; it derives a zero-sum Hermitian triple from an invariant tensor via Kirwan/Kempf–Ness (KTW2 lines 1900–1949) | supports the citation | none |
| Old heading anchors | GitHub slug of each former heading | `72-flag-orbits-moment-maps-and-the-segre-comparison`, `73-the-invariant-to-moment-zero-bridge`: both equal the kept anchor lines | holds | none |

- Source locators checked against the text: 1 (KTW II §8, the only locator in the changed sections; of the seeded sample, 7.2 and 7.3 fall in the change, and 7.2 carries no source locator).
- Library declarations opened: 0 (the change touches no Lean statement; one docstring word changed in `Suggested.lean`).
- Cross-roadmap citations resolved at this head: HamiltonianReduction R1 ("smooth actions, momentum maps and equivariance") and R2, R1.3 and R2.2 present under their ids; ConvexityToric Layer 3; HamiltonianReduction's consumer line for this roadmap renamed consistently.
- Record: 9 layers at the merge base, 9 at the head; no layer, item or id removed or retitled beyond the two reworded headings, whose ids 7.2 and 7.3 and subjects are unchanged.
- No remaining "moment map" wording in the folder apart from the two kept anchors; no roadmap on main or at an open head links to either old anchor.
- Dependency check: `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 22 `sorry` warnings, no error, no other warning. The one-tactic and `#check` probes were not rerun: no declaration changed.
- Changes outside the folder: all lie in the other roadmap folders this pull request owns; none elsewhere.
- Pull request text against the head: the title, the list of roadmaps, the kept anchors, "only comments change in the Suggested.lean files" and the stated order relative to the conflicting open pull requests all agree with this folder's change.

Overlap check: read ClassicalGroups, SchubertGeometry, KacMoody; nothing shared (each hands §2.7, Layer 6 and §8.3, and Layer 8 respectively to this roadmap, and the rename moves no object).

Source independence: changed passages only; 6 passages compared with 1 source (KTW II §8), none shared (the source says "moment map", and its appendix is a one-paragraph argument the roadmap does not follow); largest share of mentions Henriques–Kamnitzer, about 24 of roughly 90; contents not compared, since the change adds, removes and reorders no layer.

Research link: The roadmap builds the hive, honeycomb and puzzle models behind the saturation theorem (Knutson–Tao 1999), the facets of the Horn cone and Fulton's multiplicity-one conjecture (Knutson–Tao–Woodward 2004) and the octahedron-recurrence commutor (Henriques–Kamnitzer 2006); from the README's summary and references, and KTW II §8 as read.

## Not verifiable

- none

Automatic checks set aside as false positives: the two `<a id=…>` lines before the headings of 7.2 and 7.3 were reported as leftover markup; they are the old anchors of the two reworded headings, kept so that links to the former headings still land, which is what a reworded heading should carry.

## Source issues

- none

## For the human reviewers

- Terminology: the pull request replaces "moment map" by "momentum map" tree-wide while the Lean names (`IsMomentMap` and others) and the cited source (KTW II §8, "moment map") keep the old word; whether the project adopts the new term is a human decision.
