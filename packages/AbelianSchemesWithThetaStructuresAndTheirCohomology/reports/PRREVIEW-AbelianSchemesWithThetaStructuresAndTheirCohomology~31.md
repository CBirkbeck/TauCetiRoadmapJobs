# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #4656 at a7a9df2)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `ffd6ddd`. The change repoints five citations of PadicPeriodRings from its former §§4.2–4.3 to §§6.1–6.3 and 7.1–7.4 (Conventions, 9.7, 10.11 twice, and the list of results taken from other roadmaps); each was resolved against PadicPeriodRings at this head, and the statements that rest on them (the comparison-map predicate, its pulled-back form, and the dimension criterion of 10.11 (a)) were recomputed. No statement is false, unsupported or unowned, so the folder is accepted; there is one small correction (the description does not name the open pull request whose head conflicts with this file) and one format note, neither blocking, and nothing is left for a human to decide.

## C01 — The description lists the open pull requests it overlaps but omits #3533, whose head conflicts with this README

A reader deciding the order of merges is told that "The broad citation/sectioning PRs #4172, #4355, #4396, #4628 and #4629 overlap some consumer files", and would conclude that no other open pull request touches this folder. Pull request #3533 revises this roadmap, and at its head the *Needs* line of 9.7 is reflowed: the text "PadicPeriodRings §§4.2–4.3 (invariants and the crystalline comparison-map predicate)" begins a line there, while this pull request edits it in the middle of the line that begins "§7.2(g)" (`README.md`, line 2132). The two edits of that line cannot both apply, and #3533 still carries the numbering §§4.2–4.3 in all five places (its lines 134, 2202, 2725, 2772, 2895).

The smallest repair is a sentence in the description: "#3533 also changes ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology and conflicts in 9.7; whichever merges second is rebased, and the five citations of PadicPeriodRings read §7.3 and §§6.1–6.3, 7.1–7.4 after it."

## N01 — Four of the five citations give the whole range §§6.1–6.3, 7.1–7.4 where the statements used sit in §§6.1, 7.2 and 7.3

The former §4.3 held fixed fields, regularity, the predicate and the fundamental exact sequence together, and the repointing keeps all of it. What 9.7 and 10.11 use is the invariant modules and pulled-back action (§6.1), injectivity of the comparison map (§7.2) and the predicate with its dimension criterion (§7.3, which already lists §§6.1–6.2, 7.1–7.2 as its needs); the fundamental exact sequence of §7.4 and the topological coefficients of §6.3 are used nowhere in this roadmap. The *Needs* lines of 9.7 and 10.11 (lines 2132, 2668), the proof route of 10.11 (line 2622, where the dimension equality is the last paragraph of §7.3) and the supplier list (line 2780) would be exact as "§§6.1, 7.2–7.3".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Section map, former §§4.2–4.3 of PadicPeriodRings | headings at the merge base and at this head | §4.2 (invariant functors) → 6.1–6.3; §4.3 (fixed fields, regularity, predicate, fundamental sequence) → 7.1–7.4; predicate defined in 7.3 | all five citations resolve |
| Conventions: "Crystalline" is the predicate of §7.3 with pulled-back action | `V = 0`; trivial `V = ℚ̄_ℓ` | `V = 0`: `0 → 0` iso. `ℚ̄_ℓ`: `D_cris = K₀ ⊗ ℚ̄_ℓ` (invariants on a basis), `α` is tensor associativity, iso, though `dim_{ℚ_ℓ} V = ∞` | predicate applies without finite dimension, as the sentence says |
| 9.7 (b): `Γ → Gal(ℚ̄_ℓ/ℚ_ℓ)` with open image | image of index `d`; `d = 1` | image `= G_K`, `[K : ℚ_ℓ] = d`; `Γ ↠ G_K`, the hypothesis of §6.1; `d = 1` gives `K = K₀ = ℚ_ℓ` | §§6.1, 7.3 apply as cited |
| 10.11 route: predicate ⇔ dimension equality for `ρ_L` | `ℚ_ℓ(1)`; a ramified character `η` of finite order | `ℚ_ℓ(1)`: `D_cris = K₀·t⁻¹ ⊗ e`, dimension `1 = 1`, `α` iso. `η`: `D_cris = 0` (no nonzero `b ∈ B_cris` with `g b = η(g)⁻¹b`), `0 ≠ 1`, `α` not onto | equivalence of §7.3 (continuous, finite-dimensional) is what the route uses |
| 10.11 (a): `dim_{E_{w,0}} D_cris = dim_{ℚ_ℓ} ρ_L` | `K = E_w`, `ρ_L` on `L^m` | `K₀ = E_{w,0}`; right side `m·[L : ℚ_ℓ]`; §7.3 gives `dim_{K₀} D_cris(V) = dim_{ℚ_p} V` | same scalar field and same count on both sides |
| `finrank_thetaFunctions_sq_eq_relIndex_dualLattice` (unchanged; the only Lean declaration) | `V = ℂ`, `L = ℤ + iℤ`, `H(z, w) = z w̄`, from the previous review | `E(1, i) = ±1`, dual lattice `= L`, index `1`; theta space of dimension `1`, `1² = 1` | unchanged signature; elaborates |

- Previous review (of pull request #3533 at `0773b4c`): no findings, corrections or notes, so nothing to repair.
- Record comparison with the README at the merge base: 0 headings removed or added, 10 layers kept with their ids and titles; the diff touches five citation lines only.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §§6.1, 6.2, 6.3, 7.1, 7.2, 7.3, 7.4 (all exist; §7.3 defines the predicate, states its pulled-back form through §6.1 and the dimension criterion for continuous finite-dimensional representations). PadicPeriodRings is on `main` and earlier in the merge order.
- Source locators checked against a text: 0 (the changed lines carry none). Library declarations opened: 0 new; the one Lean declaration is unchanged.
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning at line 46 only; `import Mathlib` only, no `set_option`, no sorry'd data.
- Dependency check: `depcheck: 52 roadmaps, 235 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed on this head.
- Changes outside `TauCetiRoadmap/`: none. The files directly in `TauCetiRoadmap/ShortGRH/` are unchanged by this pull request.
- Headlines and padding: no declaration added, removed or restated; the one-tactic probe was not rerun for an unchanged statement. Downstream use: not a full review; the consumers' clauses (GaloisRepresentationsOfUnitaryEigenforms on 9.7, 9.8, 10.11) are unchanged.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, PadicComparisonForFunctorCohomology, the ShortGRH index and PadicPeriodRings (Scope and ownership, Layers 6–7); the crystalline comparison-map predicate and the invariant functors are owned by PadicPeriodRings §§6.1, 7.3 and cited here; nothing else shared. Pull request #3533 changes this roadmap with a conflicting head (C01); no open pull request drops an id cited here.

Source independence: changed passages only; 5 passages compared with 0 sources (each is a cross-roadmap section citation with no source wording), none shared; largest share `[ShortProof]`, 51 pointer lines, which are Lean declaration names; arrangement not compared, as no layer is added, removed or reordered.

Research link: Layers 8–10 construct Galois representations in the cohomology of Kuga–Sato-type families over unitary moduli through an Eichler–Shimura congruence relation (Deligne 1969; Shimura 1971), with crystallinity in Fontaine's sense; Layer 1 is classical theta-function theory (Mumford 1966). Rests on the README's Origins and References.

## Not verifiable

- Seeded sample (1.5, 2.2, 3.6, 3.7, 4.4, 5.3, 5.5, 6.4, 6.5, 7.2, 8.2, 9.1, 10.2, 10.5, 10.7): all lie in text the change neither touches nor affects; not reopened.
- Mumford 1966: no text held (recorded as uncertified); cited only in untouched passages.
- The head of pull request #3533 was read for this folder's README only; ownership against other open pull requests was checked from the lists of closest roadmaps and the sibling folders of this pull request.
- LeanSearch was unavailable for the library near-match of the one (unchanged) declaration; Loogle returned no hit.

## Source issues

- none

## For the human reviewers

- none
