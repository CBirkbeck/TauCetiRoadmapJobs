# Review of GeometricTopology (pull request #7219 at df0b47e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `f50dae0`. I checked the new paragraph and the extended *Needs:* line of 4.12 against GarsideTheory §§3.2, 3.3 and 6.1–6.3 at this head. Each of those sections exists and states what 4.12 takes from it, with hypotheses that cover `n ≥ 2` for the normal form and `n ≥ 3` for the centre. I also checked the untouched passages the change affects, the dependency check and the elaboration. The roadmap is accepted with no finding and four small corrections, none blocking: three tidy up records the change left behind, and one concerns untouched text. Nothing is left for a human to decide.

## C01 — *Scope and ownership* still lists the Garside structure of braid groups among what Layer 4 owns, without saying that GarsideTheory proves it

The Layer 4 bullet of *Scope and ownership* (line 10594) still lists "the Garside structure of braid groups" with no qualification. The section that sets out ownership is where a reader looks to learn who proves what, so a reader would conclude that this roadmap proves the normal form, the centre and the super summit sets. The change says otherwise in two places:
- the new paragraph of 4.12 (line 6028) says they "are obtained from there and are not proved a second time";
- GarsideTheory's boundary bullet says it proves them.

The list under "This roadmap leaves the following to other roadmaps" does not name GarsideTheory. A clause would fix it, for example beside TypeAHeckeAlgebras: "**GarsideTheory** proves the Garside structure of the Artin groups of spherical type; Layer 4.12 takes the positive braid monoid, `Δ_n`, the centre, the normal form and the super summit sets of `B_n` from its §§3.2, 3.3 and 6.1–6.3 and states them for `TauCeti.BraidGroup n`." The Layer 4 bullet could then read "the statements of the Garside structure of braid groups (4.12)".

## C02 — GarsideTheory is missing from Layer 4's *Dependencies* and from *Exact supplier contracts*, although 4.12 now needs five of its sections

The *Needs:* line of 4.12 (lines 6057–6060) now cites GarsideTheory §§3.2, 3.3, 6.1, 6.2 and 6.3. However:
- Layer 4's *Dependencies* paragraph (lines 6341–6350) does not name GarsideTheory;
- *Exact supplier contracts* (from line 10873) has no `### From TauCetiRoadmap.GarsideTheory` subsection.

Every other roadmap on Layer 4's *Needs:* lines appears in both lists: TypeAHeckeAlgebras, TemperleyLieb, Subfactors and ReductiveGroups. A reader who looks for what this roadmap assumes of GarsideTheory finds nothing.

Two additions would fix it:
- Append to the Dependencies paragraph: "GarsideTheory §§3.2, 3.3 and 6.1–6.3 (for 4.12)".
- Add a subsection saying what is used: the left normal form, `inf` and `sup` of a Garside group with `Δ ≠ 1` (§3.2); super summit sets and their connectedness under simple conjugators (§3.3); the Garside structure of `A⁺(M)` and `A(M)` in spherical type (§6.1); the centre for a connected Coxeter graph (§6.2); and the type `A` dictionary: positive permutation braids, starting and finishing sets, `Δ_n` (§6.3).

## C03 — In the new paragraph, the bare "§§3.2, 3.3" reads as this roadmap's own sections

The new paragraph of 4.12 (line 6025) writes "GarsideTheory §§6.1 to 6.3 and §§3.2, 3.3". The second list carries no roadmap name. This roadmap has its own §3.2 (smooth families and the reference inclusion) and §3.3 (isotopy extension), and Layer 4 does use the latter. A reader, or the repository's citation tools, can therefore take the second pair as this roadmap's sections. It would read "GarsideTheory §§6.1–6.3 and GarsideTheory §§3.2 and 3.3". The *Needs:* line already names the roadmap before each section.

## C04 — Untouched text: the Kirby–Siebenmann bullet of *Scope and ownership* (`TauCetiRoadmap/GeometricTopology/README.md`, line 10847) names FourManifolds' contract `gap:tangent-microbundle-stable-classifier`

This text is inherited from `main`, and the change does not affect it. In a separate pull request, do one of the following:
- If this roadmap should own the stable classification of tangent microbundles, state it as a new section here and cite that section.
- Otherwise, describe the missing statement in words and name the roadmap that would own it, without the token.

## Verified sound

Adversarial table:

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| New paragraph: 4.12's monoid, `Δ_n`, centre, normal form, SSS are the type `A` cases of GarsideTheory (lines 6024–6028) | `n = 1, 2, 3, 4` | `n ≤ 1`: trivial group, both exclude (GT `n ≥ 2`; GarsideTheory §3.2 "more than one element"); `Δ₃` length 3, `Δ₄` length 6 = `4·3/2`; `3! = 6` simples | consistent | C03 (wording) |
| Dictionary: left weighted ⟺ `S(v) ⊆ F(u)` (GT line 6016; GarsideTheory §6.3) | `B₃`: `(σ₁,σ₁)`, `(σ₁,σ₂)`, `(σ₁σ₂, σ₂σ₁)` | `{σ₁}⊆{σ₁}`, `H(σ₁²)=σ₁`; `{σ₂}⊄{σ₁}`, `σ₁σ₂` simple; `{σ₂}⊆{σ₂}`, `Δ ≰ σ₁σ₂²σ₁` (perm id vs `(13)`) | both sides agree | none |
| Garside normal form of `B_n`, `n ≥ 2` | `n = 2`; `σ₁σ₂⁻¹ ∈ B₃` | `B₂`: simples `{1, σ₁}`, forms `σ₁^k`; `σ₂⁻¹ = Δ⁻¹σ₂σ₁`, `σ₁Δ⁻¹ = Δ⁻¹σ₂`, so `Δ⁻¹·σ₂·(σ₂σ₁)`, `inf −1`, `sup 1` | matches GT Check and GarsideTheory §6.3 Check | none |
| Centre: `Δ_n²` generates for `n ≥ 3` | `n = 2, 3` | `n = 2`: `π = id`, `e = 1`, centre `⟨σ₁⟩ ⊋ ⟨Δ₂²⟩`, so `n ≥ 3` needed; `n = 3`: `π` swaps, `e = 2`, `Δ₃σ₁Δ₃⁻¹ = σ₂` | consistent | none |
| Embedding of the positive braid monoid | `σ₁σ₂` vs `σ₂σ₁` in `B₃⁺` | permutations `(12)(23)` and `(23)(12)` differ, so distinct in monoid and group; `σ₁σ₂σ₁ = σ₂σ₁σ₂` in both | consistent with injectivity | none |
| Super summit sets finite, nonempty, connected by simple conjugators | `σ₁`, `σ₁⁻¹ ∈ B₃` | `SSS(σ₁) = {σ₁, σ₂}`, joined by `σ₂σ₁`; `inf_s σ₁⁻¹ = −1 ≠ 0`, not conjugate; Franco–González-Meneses Props 3.5, 3.7 | consistent | none |
| 4.12 *Needs:* line (lines 6057–6060) | depcheck; GarsideTheory's *Needs:* lines | 45 roadmaps, 161 edges, 0 problems; GarsideTheory names GT only in prose | no cycle, no upward edge | none |
| Layer 4 scope bullet (line 10594) | new paragraph, GarsideTheory boundaries | GT: "owns … Garside structure of braid groups"; 4.12: "not proved a second time" | stale | C01 |
| Layer 4 Dependencies, supplier contracts | lists at lines 6341–6350, 10873–11627 | TypeAHeckeAlgebras, TemperleyLieb, Subfactors, ReductiveGroups in both lists; GarsideTheory in neither | omission | C02 |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.12 | GarsideTheory §3.2 | yes | yes: unique left normal form `Δ^p x₁⋯x_r`, factors simple ≠ `1, Δ`, left weighted; word problem | needs `Δ ≠ 1`; GT has `n ≥ 2` |
| 4.12 | GarsideTheory §3.3 | yes | yes: SSS nonempty, finite, connected by simple conjugators inside SSS; conjugacy iff equal SSS | — |
| 4.12 | GarsideTheory §6.1 | yes | yes: `A⁺(M)` Garside, `A⁺ → A` injective, `Δ²` central, left weighted ⟺ descent containment | spherical type; `A_(n−1)` finite |
| 4.12 | GarsideTheory §6.2 | yes | yes: centre `⟨Δ^e⟩` for connected graph | `A_(n−1)` connected for `n ≥ 2` |
| 4.12 | GarsideTheory §6.3 | yes | yes: `B_n⁺`, positive permutation braids = `κ(S_n)`, starting/finishing sets = descents, `Δ_n`, centre for `n ≥ 3` | 0-based indices there, 1-based here; Checks agree |

Downstream use: the Garside normal form of `B_n` (4.12). Its 4 clauses and their providers:
- positive permutation braids → GarsideTheory §6.3;
- `Δ_n` → §6.3;
- left weighted as `S ⊆ F` → GarsideTheory §§6.1, 6.3;
- existence and uniqueness for `n ≥ 2` → GarsideTheory §3.2, with §6.1 giving `TauCeti.BraidGroup n` as a Garside group.

- **Sources.**
  - The seeded target 4.12 falls in the changed section. Its four locators cannot be read legally (see *Not verifiable*). Their bibliographic data agree with two cached bibliographies: Franco–González-Meneses refs [10] and [11], and Birman–Brendle refs [61], [62] and [76].
  - The super summit statements were read at Franco–González-Meneses, Propositions 3.5 and 3.7 (pp. 5–6), which attribute them to Elrifai–Morton.
  - Dehornoy 2002, Lemme 3.4 and Proposition 3.5, were located.
  - The other 14 seeded targets lie outside the changed and affected passages and were not rechecked.
- **Library at the pin.** `TauCeti.BraidGroup` (an abbreviation of `ArtinGroup (CoxeterMatrix.A (n - 1))`), `TauCeti.BraidGroup.sigma`, `TauCeti.BraidGroup.permHom` and `TauCeti.BraidGroup.strandIncl` are in `TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean`. The pinned Tau Ceti and Mathlib have no Artin monoid, Garside structure or super summit declaration.
- **Cross-roadmap citations.** All 5 resolved at this head. SurfaceBundlesAndMappingClassGroupsOfSpheres on `main` cites this roadmap's §4.12 for the centre of `B_n`; the change keeps that statement.
- **Record.** README at the merge base against the head: 8 lines added and 1 changed. No layer, heading or item is removed, renumbered or retitled.
- **Earlier report.** The previous report on this folder reviewed a different pull request, at head `f9f2f93`. Its R01, C01, C02, N01 and N02 concern that pull request's changes to Layers 5.3 and 8.1, which are absent here. Only its C03 applies to this head, and it is repeated as C04.
- **Dependency and automatic checks.** `depcheck: 45 roadmaps, 161 edges, 0 problem(s)`, with no UPWARD or CYCLE line. GarsideTheory is added by this same pull request. Every automatic check passed.
- **Elaboration.** `Suggested.lean`, which the change leaves alone, elaborates with only `sorry` warnings (38).

Overlap check: I searched every open head and `main` for "Garside", super summit, braid monoid, permutation braid and Artin monoid, and read the scopes of GeometricTopologyPartII, TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs, GraphManifolds, SurfacesInFourManifolds and TeichmullerGeometry. None of them owns the Garside structure of braid groups.
- SurfaceBundlesAndMappingClassGroupsOfSpheres consumes 4.12.
- SmoothRepresentationsOfLocalGroups uses a positive braid monoid only to present Hecke algebras.
- SoergelBimodules (open) treats Jensen's normal form in the 2-braid group, which is a different object.
- Owners: the statements belong to GeometricTopology 4.12 and the proofs to GarsideTheory §§3.2, 3.3 and 6.1–6.3.
- The other open pull requests that change this folder do not touch 4.12.

Source independence: changed passages only. I compared 2 passages (the new paragraph and the extended *Needs:* line) with 3 sources (Franco–González-Meneses 2003, Dehornoy 2002, Birman–Brendle) and with GarsideTheory's §6.3 and boundary bullet. The longest shared run is a 3-word technical term ("positive permutation braids"). The changed passages carry no source locator, and the change adds, removes or reorders no layer, so I did not compare the arrangement.

Research link: Layer 4.12 states Garside's normal form (1969) and the Elrifai–Morton super summit sets (1994), which solve the word and conjugacy problems in braid groups. Dehornoy (2002) and Franco–González-Meneses (2003) extend them to Garside groups, and SurfaceBundlesAndMappingClassGroupsOfSpheres uses the centre. This rests on the README's 4.12 and on Franco–González-Meneses §3, which I read.

Scope: mainstream mathematics — the change adds no section, target or source; it re-points proofs of 4.12's statements, which are in Garside, Quart. J. Math. Oxford 20 (1969), and Elrifai–Morton, Quart. J. Math. Oxford (2) 45 (1994); venues read from two cached bibliographies.

## Not verifiable

- Garside, Quart. J. Math. Oxford 20 (1969): not in the sources cache, and the publisher's copy is paywalled.
- Epstein et al., *Word Processing in Groups*, Chapter 9: a book with no legal open copy. Only the chapter number was corroborated, from Birman–Brendle's ref [62].
- Elrifai–Morton, Quart. J. Math. Oxford 45 (1994): not cached, and the publisher's copy is paywalled. Its content was read only as Franco–González-Meneses restate it.
- Birman, *Braids, Links, and Mapping Class Groups*, Chapter 1: a book with no legal open copy.

## Source issues

- none

## For the human reviewers

- none
