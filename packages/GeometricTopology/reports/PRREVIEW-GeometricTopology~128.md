# Review of GeometricTopology (pull request #7219 at d9bb79a)
**Verdict:** accepted

**Summary.** An incremental re-review of the 47 lines changed since `df0b47e`, and of the pull request's title and description against this head. The three small corrections of the previous review that the change left behind are repaired, and each new sentence (the ownership clause, the Layer 4 *Dependencies* entry, the new supplier-contract subsection for GarsideTheory) agrees with GarsideTheory §§3.2, 3.3 and 6.1–6.3 as this pull request adds them; the description matches the head. The roadmap is accepted with no finding, one small correction (untouched text, carried over) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the Kirby–Siebenmann bullet of *Scope and ownership* names the contract `gap:tangent-microbundle-stable-classifier`

In `TauCetiRoadmap/GeometricTopology/README.md`, line 10853, the bullet says FourManifolds' contract "`gap:tangent-microbundle-stable-classifier`, addressed to this roadmap, is met by neither". The text is `main`'s and this change does not touch it, so it does not hold the pull request back. A reader is left with a statement that no roadmap owns.

In a separate pull request, state the stable classification of tangent microbundles as a new section at the end of the layer whose subject it is and cite that section, or, if it is special to FourManifolds, state it there; in both cases the token goes.

## N01 — Layer 4 now names the same two supplier layers in two ways

The *Dependencies* paragraph of Layer 4 (line 6343) now writes "TypeAHeckeAlgebras Layers 1 and 2", which are the headings TypeAHeckeAlgebras has on `main`; the subsection `### From TauCetiRoadmap.TypeAHeckeAlgebras` (line 11577) and 4.5 and 4.6 (lines 4198, 4439, 4619) still write "H1", "H2", the former numbering. TypeAHeckeAlgebras records the correspondence, so nothing is unresolved; the same wording throughout would save a reader the lookup.

## Previous findings

The previous review, of `df0b47e`, had no finding (no R-numbered remark). Its four small corrections:

- C01 (ownership) — repaired: "the statements of the Garside structure of braid groups (Layer 4.12)" at line 10595, and "**GarsideTheory** owns the Garside structure of the Artin groups of spherical type, …" at lines 10768–10772.
- C02 (Dependencies and supplier contracts) — repaired: "GarsideTheory §§3.2, 3.3 and 6.1–6.3 (normal forms, super summit sets, centres and the type `A` dictionary, for 4.12)" at line 6345; `### From TauCetiRoadmap.GarsideTheory` at line 11625.
- C03 (bare section list) — repaired: "GarsideTheory §§6.1–6.3 and GarsideTheory §§3.2 and 3.3" at line 6025.
- C04 (inherited contract token) — not repaired, untouched text of `main`: written again as C01 above.

## Verified sound

Adversarial table (the diff changes no statement; the rows are the statements the changed text cites or summarises):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Contract §3.2: unique `Δ^p x₁⋯x_r`, `inf = p`, `sup = p + r`, monoid with more than one element | `B₁`, `B₂`, `σ₁σ₂⁻¹ ∈ B₃` | `B₁`: `Δ = 1`, `p` free, excluded; `B₂`: forms `σ₁^k`, `r = 0`, `inf = sup = k`; `Δ₃⁻¹·σ₂·(σ₂σ₁)`: `inf = −1`, `sup = −1 + 2 = 1` | agrees with GarsideTheory §3.2 and 4.12's Checks | none |
| Contract §3.3: super summit set nonempty, finite, joined by simple conjugators; conjugate iff equal sets | `σ₁ ∈ B₃`; `σ₁` against `σ₁⁻¹` | `SSS(σ₁) = {σ₁, σ₂}`; `σ₁(σ₂σ₁) = (σ₂σ₁)σ₂` by the braid relation; `inf_s σ₁ = 0`, `inf_s σ₁⁻¹ = −1`, not conjugate | agrees with §3.3 | none |
| Contract §6.1: Artin monoid Garside, injects, group of fractions, `Δ²` central | `A₂`; `M 0 1 = 0` | `A₂`: `Δ = σ₀σ₁σ₀`, `τ` swaps `σ₀, σ₁`, so `τ² = id` and `Δ²` central, `Δ` not; free monoid on two letters: not Garside, excluded by spherical type | agrees with §6.1 | none |
| Contract §6.2: connected graph, centre `⟨Δ⟩` if conjugation by `Δ` fixes every generator, else `⟨Δ²⟩` | rank 1; `A₂`; `M 0 1 = 4`; `M 0 1 = 2` | rank 1: `Δ = σ`, centre `ℤ = ⟨Δ⟩`; `A₂`: `⟨Δ²⟩ = ⟨(σ₀σ₁)³⟩`; `m = 4`: `Δ = (σ₀σ₁)²` central; `m = 2`: centre `ℤ²`, rank 2, graph disconnected | "fixes every generator" is `π = id` of §6.2; connectedness needed and stated | none |
| Contract §6.3: left weighted iff `S(s') ⊆ F(s)`; centre `⟨Δ_n²⟩` for `n ≥ 3` | `(σ₂, σ₂σ₁)`, `(σ₁, σ₂)` in `B₃`; `n = 2, 3, 4` | `S(σ₂σ₁) = {σ₂} = F(σ₂)`: weighted; `S(σ₂) = {σ₂} ⊄ {σ₁} = F(σ₁)`, and `σ₁σ₂` is simple; `n = 2`: centre `⟨σ₁⟩ ⊋ ⟨Δ₂²⟩`; lengths `3`, `6` | agrees with §6.3; `n ≥ 3` needed and stated | none |
| "with `n ≥ 2` for the normal form and `n ≥ 3` for the centre" (line 11641) | 4.12, lines 6010–6014 | 4.12: "generates the centre for `n ≥ 3`", "for `n ≥ 2`, every braid is uniquely …" | same bounds | none |
| Dependencies: "TypeAHeckeAlgebras Layers 1 and 2" | TypeAHeckeAlgebras on `main` | Layer 1 the finite Hecke tower, Layer 2 the Ocneanu trace and braid closure; its text says Layers 1–3 were H1–H3 | correct | N01 |
| Ownership clause (lines 10768–10772) | GarsideTheory *Scope and ownership*, 4.12 | GarsideTheory: 4.12 states the results for `B_n`, it proves them; 4.12: "not proved a second time" | one owner of the proofs, one of the braid statements | none |

The rows of the review of `df0b47e` for untouched statements stand as in that review.

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 4 Dependencies, 4.12, supplier contract | GarsideTheory §3.2 | yes | yes: unique left normal form, `inf`, `sup` | needs more than one element; 4.12 has `n ≥ 2` |
| Layer 4 Dependencies, 4.12, supplier contract | GarsideTheory §3.3 | yes | yes: super summit set nonempty, finite, connected by simple conjugators; conjugacy criterion | — |
| Layer 4 Dependencies, 4.12, supplier contract | GarsideTheory §6.1 | yes | yes: Garside monoid, injectivity, group of fractions, `Δ²` central | spherical type |
| Layer 4 Dependencies, 4.12, supplier contract | GarsideTheory §6.2 | yes | yes: centre `⟨Δ^e⟩` for a connected graph, `e = 1` iff `π = id` | type `A_(n−1)` connected for `n ≥ 2` |
| Layer 4 Dependencies, 4.12, supplier contract | GarsideTheory §6.3 | yes | yes: `B_n⁺` and its embedding, positive permutation braids, starting and finishing sets, `Δ_n`, centre for `n ≥ 3` | indices from 0 there, from 1 here |
| Layer 4 Dependencies | TypeAHeckeAlgebras Layers 1 and 2 | yes, on `main` | yes: Hecke tower; Ocneanu trace and braid closure | former H1, H2 |

- Sources: none of the 15 seeded targets lies in the changed passages and the change adds no locator; no source locator was checked this round.
- Library at the pin: none newly opened; the changed text names only `TauCeti.BraidGroup`, opened in the previous review.
- Cross-roadmap citations resolved at this head: 6 (five sections of GarsideTheory, as this pull request adds them; TypeAHeckeAlgebras Layers 1 and 2 on `main`).
- Record: merge base against head, 40 insertions and 8 deletions; one heading added (`### From TauCetiRoadmap.GarsideTheory`), no layer, item or Lean declaration removed, renumbered or retitled.
- Dependency check: `depcheck: 52 roadmaps, 186 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean`, untouched, elaborates with 38 `sorry` warnings, no error and no other warning.
- Pull request text: the title and the three paragraphs were read against this head. "This PR adds two roadmaps and adjusts one existing roadmap" and the paragraph on §4.12, including "Its scope and ownership section, the dependencies of its Layer 4 and its supplier contracts name `GarsideTheory` with the sections used, §§3.2, 3.3 and 6.1–6.3", agree with lines 6024–6028, 6057–6060, 6345, 10768–10772 and 11625–11642. No section or declaration is removed and the one supplier added is stated; nothing to correct.
- Other changes of the pull request: besides the three roadmap folders, one file, `goals/fingerprint-changes/garside-braid-linearity.toml`, whose note ("No statement changes", kind editorial) agrees with the diff.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs, GraphManifolds, SurfacesInFourManifolds, TeichmullerGeometry as in the previous review; the change shares nothing new with them. The statements for `B_n` are GeometricTopology 4.12's and their proofs GarsideTheory §§3.2, 3.3, 6.1–6.3's; the six other open pull requests that change this folder merge cleanly with this one inside it and none touches 4.12.

Source independence: changed passages only; 3 passages (the ownership clause, the Dependencies entry, the new supplier-contract subsection) compared with GarsideTheory §§3.2, 3.3, 6.1–6.3 and with 0 sources, since the changed passages carry no source locator; nothing shared beyond what the statements force; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 4.12 states Garside's normal form (Garside 1969) and the super summit sets of Elrifai–Morton (1994), which solve the word and conjugacy problems of braid groups; SurfaceBundlesAndMappingClassGroupsOfSpheres uses the centre. Rests on the README's 4.12 and its References.

Scope: mainstream mathematics — the change adds no section, target or source; it re-points proofs of 4.12's statements, which are in Garside, Quart. J. Math. Oxford 20 (1969), and Elrifai–Morton, Quart. J. Math. Oxford (2) 45 (1994); venues read from two cached bibliographies.

## Not verifiable

- The locators of 4.12 (Garside 1969; Epstein et al., Chapter 9; Elrifai–Morton 1994; Birman, Chapter 1) stand in untouched sentences and are not in the sources cache; they were not read.
- The digest and section count of `goals/fingerprint-changes/garside-braid-linearity.toml`: the repository's script that computes them is not in this checkout; only its note was compared with the diff.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the file under `goals/fingerprint-changes/`; the repository's own rule on `main` asks every pull request that changes an existing section for exactly this record, so it is part of the change and not a stray edit.

## Source issues

- none

## For the human reviewers

- none
