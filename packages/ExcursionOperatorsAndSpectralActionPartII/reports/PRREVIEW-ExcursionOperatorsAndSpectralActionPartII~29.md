# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `b25317f`. The change replaces every citation of the layer AutomorphicGaloisRepresentationsPartII AG2.6 (27 occurrences on 17 README lines) by its section §AG2.6.12 (the Hecke functor) or §AG2.6.13 (the spectral action, excursions and semisimple parameter); each was read against the supplier section on `main`, which states what the citing passage uses, and the FS24 and H26 locators on the changed lines agree with the texts. The previous review's one correction on changed text is repaired. Accepted with no finding; two small corrections and two format notes, all on untouched text, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README, Exact supplier contracts and the *Needs:* lines that name them: eleven supplier gaps inherited from `main` stay declared

The README declares eleven `gap:` slugs with "must provide" contracts (general-parabolic-excursion-comparison, normalized-bernstein-levi, bernstein-distribution-realization, unstable-tempered-separation, irreducible-character-independence, all-weight-shriek-trace, arthur-stable-decompositions, basic-invariant-comparison, stable-tempered-projection, kazhdan-cuspidal-decomposition, stable-inner-character-transfer). This change introduces none of them; it touches the contract of gap:general-parabolic-excursion-comparison (line 655) only to name §AG2.6.13 in it. Each would be closed, in a separate pull request, by stating it in its supplier as a new section at the end of the layer whose subject it is and citing that section, or by stating it here if it is special to this roadmap.

## C02 — Untouched text: README, Layer 1 Dependencies (line 286): "HeckeStacksAndLocalShtukas HS1 and §§HS3.8, HS3.10" mixes a layer and sections after a bare opener

The tools that build the merge order from Dependencies paragraphs are not sure that an id listed after a bare opener belongs to the roadmap named, so the supplier edge to §HS3.10 depends on how the list happens to be read. HS1 is a layer of HeckeStacksAndLocalShtukas ("Layer HS1: The solid and lisse Hecke action") and HS3.8, HS3.10 are sections of it; all three exist at this head. The form that is read without doubt is "HeckeStacksAndLocalShtukas Layer HS1 and HeckeStacksAndLocalShtukas §§HS3.8 and HS3.10". No edge is lost today, since this roadmap has no section of those numbers.

## N01 — Untouched text: README, 64 lines from Conventions to the supplier contracts cite sources by line numbers of a private text extraction

Locators such as "H26 line 77", "FS24 line 12996" or "HKW22 line 2991" stand beside the published theorem and page numbers (128 occurrences of "line N"). A reader holding the papers cannot use them. In a separate pull request, keep the theorem, section and printed page, and drop the line numbers.

## N02 — Untouched text: README, the *Needs:* lines of §0.0(a) and §0.0(b) (lines 60 and 64) write the layer ReductiveGroupsPartII RG2.5 with a section sign

RG2.5 is a layer of ReductiveGroupsPartII ("Layer RG2.5: integral dual data", with sections RG2.5.1 and RG2.5.2), so "ReductiveGroupsPartII §RG2.5" would read "ReductiveGroupsPartII Layer RG2.5", or name §RG2.5.1 (the dual group and its Galois action) if only that is used.

## Previous findings

- The previous review (at 1fc077c) had no finding.
- Its C01 (the supplier contract cited the two AG2.6 sections by title under the layer id, and seven further mentions of one section's object named the layer): repaired. The subsection "From TauCetiRoadmap.AutomorphicGaloisRepresentationsPartII" now reads "Consume §AG2.6.12, “Bundle strata, lisse categories and the geometric Hecke action”" and "Consume §AG2.6.13, “The parameter stack and geometric spectral action”" (line 727), and lines 39, 47, 56, 62, 493 and 731 name the section. No citation of the bare layer id AG2.6 remains in the README.
- Its C02 (inherited gaps): untouched text. `main` has since closed three of the fourteen; the eleven left are C01.
- Its N01 (line-number locators): untouched text, not repaired; given again as N01.

## Filed text

Filed text: none found.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (line 39) | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes, heading on `main` (README identical at this head) | yes | constructs `HeckeFunctor`; `T_{V_μ}` carries the trivial stratum into B(G,μ⁻¹), κ(b)=−μ^♯ |
| Conventions (line 39) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | pinned Chevalley involution θ, λ↦−w₀λ; universal equivalence applied to V↦T_(θ*V); `excursionOperator`, `geometricSpectralAction`; raw action is the θ-pullback |
| Conventions (line 39) | HeckeStacksAndLocalShtukas §HS1.2, §HS4.2 | yes, at this head | yes | headings "Hecke operators from relative homology", "Creation, annihilation and dual-leg triangles" |
| Conventions Check (line 47) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | its two-leg Check: 2 for the normalized action, 2⁻¹=3 in 𝔽̄₅ for the raw one |
| §0.0 import (line 54) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | finite wild level per object, centre map, Ψ_G^b; characteristic-zero fields need no prime restriction |
| §0.0 (line 56) | AutomorphicGaloisRepresentationsPartII §AG2.6.12; HeckeStacksAndLocalShtukas HS1, HS4, §HS1.2, HS4.1, HS4.2 | yes | yes | `HeckeFunctor` is constructed in §AG2.6.12 |
| §0.0(a) *Needs:* (line 60) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | only this item changed |
| §0.0(a) *Needs:* (line 60) | HeckeStacksAndLocalShtukas §HS3.10; BunGAndNewtonStrata §§1.13, 1.18–1.19; SmoothRepresentationsOfLocalGroups §SR.3.2; LanglandsParameterStacks §1.2; ReductiveGroupsPartII §RG2.5 | yes, each heading once | yes | unchanged items; RG2.5 is a layer (N02) |
| §0.0(b) (line 62) | AutomorphicGaloisRepresentationsPartII §AG2.6.13; HeckeStacksAndLocalShtukas §HS4.6 | yes | yes | "excursion/invariant-function comparison", integral statement plus the characteristic-zero field case; HS4.6 "Levi constant terms on an unstable stratum" |
| §0.0(b) *Needs:* (line 64) | AutomorphicGaloisRepresentationsPartII §AG2.6.13; SmoothRepresentationsOfLocalGroups §§SR.1.3, SR.2.2; ReductiveGroupsPartII §RG2.5; GeometricSatakeAndFusion GS4 by title | yes | yes | GS4 title "Integral identification, normalization and functoriality" is a layer heading at this head |
| §0.0 FS parameter (line 80) | AutomorphicGaloisRepresentationsPartII §AG2.6.13 `semisimpleParameter` | yes | yes | constructed there with the action |
| Layer 0 Dependencies (line 181) | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.13 | yes | yes | both titles agree with the headings |
| §4.3 route and *Needs:* (lines 493, 499) | AutomorphicGaloisRepresentationsPartII §AG2.6.13; LanglandsParameterStacks §§3.6, 3.9 | yes | yes | 3.6 "Continuous semisimple parameter characters", 3.9 "Parameters of Schur objects" |
| Layer 4 Dependencies (line 507) | AutomorphicGaloisRepresentationsPartII §AG2.6.13; SmoothRepresentationsOfLocalGroups §SR.3a.1; LanglandsParameterStacks §§3.6 and 3.9 | yes | yes | |
| Scope and ownership (line 609) | AutomorphicGaloisRepresentationsPartII §AG2.6.12, §AG2.6.13 | yes | yes | titles match |
| HeckeStacksAndLocalShtukas contract (lines 653, 655) | AutomorphicGaloisRepresentationsPartII §AG2.6.12 `HeckeFunctor`, §AG2.6.13 `excursionOperator` | yes | yes | line 655 is the inherited gap contract (C01) |
| AutomorphicGaloisRepresentationsPartII contract (line 727) | §AG2.6.12, §AG2.6.13 | yes | yes | unit, monoidality, duality, adjunctions, coherent Weil actions are proved in §AG2.6.12; normalized action in §AG2.6.13 |
| LanglandsParameterStacks contract (line 731) | AutomorphicGaloisRepresentationsPartII §AG2.6.13; LanglandsParameterStacks §§1.2, 3.6, 3.9 | yes | yes | action factors through the finite-wild levels |

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Conventions: Hansen's `T_V` = `T^AG_(V^∨)`; forward `i_1^* T^AG_(V_μ) i_(b!)`, reverse `i_b^* T^AG_(V_μ^∨) i_(1!)` | GL₁, μ=1, κ(b)=μ^♯=1 | §AG2.6.12: `T^AG_(V_μ)` shifts κ by −μ^♯. Forward: 1−1=0, the trivial stratum; reverse: 0+1=1=κ(b) | consistent with §AG2.6.12 and b∈B(G,μ) | none |
| Conventions: `T^AG_(V^∨)` = `T^AG_(θ*V)` for characteristic-zero irreducibles | GL₂, λ=(1,0); PGL₂ at ℓ=2 (supplier's negative control) | −w₀λ=(0,−1), highest weight of std^∨; Sym²(𝔽̄₂²) has no invariant, its dual has one | true in characteristic zero; integral failure excluded by the ℚ̄_ℓ scope | none |
| Check line 47 against §AG2.6.13's two-leg test | GL₁, E=ℚ₁₁, ℓ=5, χ(11)=2 | supplier: normalized 2, raw 2⁻¹=3 (2·3=6≡1 mod 5); README over ℚ̄_ℓ: 2 and 1/2 | agree | none |
| §0.0 import (FS24 Prop. IX.5.1, Thm IX.5.2) | ℚ̄_ℓ coefficients; FS24 line 12683, line 12745 | IX.5.1: compact A, open P in wild inertia; IX.5.2 assumes the order of π₀Z(G) invertible, automatic over ℚ̄_ℓ | supports the statement | none |
| §0.0(b) (FS24 Cor. IX.7.3; H26 §1) | FS24 line 13097; H26 line 128; GL₂, Borel, diag(ϖ,1) | source: unnormalized induction; δ_B(diag(ϖ,1))=q⁻¹, so δ_B^(−1/2)=q^(1/2), matching 2ρ(√q)=diag(√q,1/√q) | the normalized transport is consistent | none |
| §4.3 (sampled; route and *Needs:* changed): equal FS parameter on an atomic support | H26 Cor. 1.2 (H26 line 77); Layer 4 example span{(1,2)} | source: φ_(π_i) independent of i for atomically stable Θ; diag(3,3)(1,2)=(3,6)=3·(1,2); diag(3,5)(1,2)=(3,10), 10/3≠2 | statement and example true | none |

- The change: 17 README lines, 27 replacements of "AG2.6" by §AG2.6.12, §AG2.6.13 or both; no heading, layer, item, statement or Lean declaration added, removed or retitled (7 layers at the merge base, 7 at the head); `Suggested.lean` unchanged. No bare "AG2.6" remains.
- Cross-roadmap ids resolved at this head: §AG2.6.12, §AG2.6.13 (AutomorphicGaloisRepresentationsPartII identical to `main`); HS1.2, HS3.8, HS3.10, HS4.1, HS4.2, HS4.6; BunGAndNewtonStrata 1.13, 1.18, 1.19; SR.1.3, SR.2.2, SR.3.2, SR.3a.1; LanglandsParameterStacks 1.2, 3.6, 3.9; Layer RG2.5; GS4 by title. 20 in all, each found.
- Source locators checked on the changed lines: 6. FS24 Prop. IX.5.1, Thm IX.5.2, Thm IX.7.2, Cor. IX.7.3; H26 Cor. 1.2 and the remark on parabolic compatibility in §1. All agree.
- Library declaration opened: `TauCeti.weightPushforward_sum_abs_sub_uniform_le` in `TauCeti/Algebra/Lie/HighestWeight/Weyl/Equidistribution.lean` at the pin, named by §2.4's *In Tau Ceti:* line and the module docstring.
- Seeded sample: of the 15 targets only §4.3 touches changed text (its route and *Needs:* line); it was checked against H26 Cor. 1.2. The other 14 lie in untouched text the change does not affect.
- Description and title: no sentence names this folder; "Citations elsewhere of a single section's title or object name that section" now holds for this README. No section, headline or supplier is added or dropped here.
- Automatic checks: all passed (the bare `import Mathlib` is form only). Dependency check: `depcheck: 113 roadmaps, 515 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. Elaboration with `lake env lean`: no output, exit 0; the file states no declaration, has no `set_option` and no `sorry`.
- Filed text: none found.

Downstream use: FS parameter constancy on atomic supports (§4.3, H26 Cor. 1.2), 4 clauses: atomically stable Θ → §4.1; very stability of the FS centre → §3.3; equal scalars on the support → §4.2; semisimple parameter of i_(1!)π and its characterization → AutomorphicGaloisRepresentationsPartII §AG2.6.13 `semisimpleParameter`, LanglandsParameterStacks §§3.6 and 3.9. Only the last clause's citation changed, and it resolves.

Overlap check: read HeckeStacksAndLocalShtukas, LanglandsParametersAndPacketsDictionary and IgusaVarietiesAndTorsionConcentration (the list by results and headings is empty); the Hecke functor, spectral action, excursions and parameter are owned by AutomorphicGaloisRepresentationsPartII §§AG2.6.12–AG2.6.13 and imported here; nothing shared has two owners. No other open pull request changes this folder, drops an id it cites, or defines one it cites.

Source independence: changed passages only; 5 passages compared (lines 39, 54, 62, 727 and the §4.3 statement) with 2 sources (FS24, H26), none shared beyond a formula the mathematics forces; largest share H26; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem (H26, 2026) that the Fargues–Scholze image of the spectral Bernstein centre is very stable, its atomic-packet corollary and the inner-form map of centres. It rests on Fargues–Scholze (FS24), Hansen–Kaletha–Weinstein (HKW22) and Fu (FU25). Rests on the README's summary and H26 §1.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Hansen, Forum of Mathematics, Pi 14 (2026); background Fargues–Scholze, Astérisque (2026); Hansen–Kaletha–Weinstein, Forum Math. Pi 10 (2022); Fintzen–Kaletha–Spice, Duke Math. J. 172 (2023). Venues verified from Crossref records; no cited author is the pull request's author.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record gives for this folder's units were not checked.
- The description's counts for the whole pull request (sections divided, fingerprint totals) were not recounted: they concern other folders, each reviewed separately.
- The locators of the 14 sampled targets outside the changed text were not rechecked.

## Source issues

- none

## For the human reviewers

- none
