# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #4656 at 97abea8)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `0898baf`. The change renumbers five citations of PadicPeriodRings in `README.md` (the Conventions sentence on "Crystalline", the *Needs* lines of 9.7 and 10.11, the proof route of 10.11 and the supplier list) from §§4.2–4.3 to §§6.1, 7.2–7.3 or §7.3; each was resolved against PadicPeriodRings at this head and against the section of `main` it replaces, and the statements resting on them were recomputed. Nothing is false, unsupported or unowned, so the folder is accepted, with no small corrections and no format notes; nothing is left for a human to decide beyond noting that the decision on the new numbering was applied.

## Previous findings

- The previous review (of `30a5c54`) had no findings, no small corrections and no format notes; there is nothing to repair. The four citations it read (`README.md` lines 2201, 2724, 2771, 2894 at this head) are unchanged in wording; the larger line count since that head is the merge of `main` into the branch, and against `main` the folder differs in the five citation lines only.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions: "Crystalline" is the comparison-map predicate of PadicPeriodRings §7.3, with pulled-back action and invariants | `V = ℚ̄_ℓ` trivial; `V = 0`; main §4.3 against head §7.3 | §7.3 defines `IsCrystalline` by bijectivity of `α_cris,V`, extends it to `Γ`-invariants of §6.1; trivial `ℚ̄_ℓ`: `α` is tensor associativity; `V = 0`: `0 → 0` | §7.3 states what is cited; same text as main §4.3 |
| 9.7 *Needs*: §§6.1, 7.2–7.3 (invariants and the predicate) | each object named in 9.7 (b), against the head's sections | invariant modules, `α_B,V`, pulled-back `Γ` action: §6.1; injectivity of `α` for arbitrary `V`: §7.2; predicate: §7.3 | range covers every use |
| 9.7 (b): `Γ → Gal(ℚ̄_ℓ/ℚ_ℓ)` with open image, `V_i` crystalline ⇒ `r` crystalline | image of index `d`; `d = 1`; `N = 0` | image is `G_K`, `[K : ℚ_ℓ] = d`, so `Γ ↠ G_K` as §6.1 requires; `d = 1`: `K = K₀ = ℚ_ℓ`; `N = 0`: `α : 0 → 0` bijective | §§6.1, 7.3 apply on this domain |
| 10.11 route: §7.3 identifies the predicate with the dimension equality for finite-dimensional continuous `ρ_L` | `ℚ_ℓ(1)`; a ramified finite-order character `η` | `ℚ_ℓ(1)`: `D_cris = K₀·t⁻¹⊗e`, `1 = 1`, `α` bijective. `η`: `D_cris = 0`, `0 ≠ 1`, `α` not onto | equivalence is stated in §7.3 for exactly this domain |
| 10.11 (a): `dim_{E_{w,0}} D_cris = dim_{ℚ_ℓ} ρ_L` | `K = E_w`, `ρ_L` on `L^m` | scalar field of `D_cris` is `K₀ = E_{w,0}` (§6.1); right side `m·[L : ℚ_ℓ]`; §7.3: `dim_{K₀} D_cris(V) = dim_{ℚ_p} V` | same field and count on both sides |
| Supplier list: predicate "including its general coefficient domain" at §§6.1, 7.2–7.3 | infinite-dimensional `V = ℚ̄_ℓ` | §7.3 (coefficient-field independence): no finiteness of `E/ℚ_p`; `D_cris(ℚ̄_ℓ) = K₀ ⊗ ℚ̄_ℓ` | coefficient independence is in §7.3, as cited |
| `finrank_thetaFunctions_sq_eq_relIndex_dualLattice` (unchanged; the one Lean declaration) | elaborated type read against README 1.2 (a), (c) | binders `V`, `L`, `B`, `χ` and four hypotheses all present; conclusion `0 < finrank ∧ finrank² = relIndex` | unchanged, no binder lost |

- Cross-roadmap citations resolved at this head: 5 of PadicPeriodRings (§§6.1, 7.2, 7.3; headings exist and carry the cited content), compared with §§4.2–4.3 of PadicPeriodRings on `main`, whose pulled-back invariants, injectivity and predicate paragraphs reappear in §§6.1, 7.2, 7.3. Beside them, CrystallineRepresentationsAndKisinModules §3.1 (a), (b) at this head still state the `B_max` criterion and extension of coefficients that the Conventions and 10.11 cite; the headings of CrystallineRepresentationsAndKisinModules, GaloisRepresentationsOfUnitaryEigenforms and ArithmeticGaloisRepresentations are unchanged by this pull request.
- Record comparison with the README at the merge base: 0 headings removed or added, 10 layers kept with ids and titles, no item removed.
- Source locators checked against a text: 0 (the changed lines carry none). Library declarations opened: 0 new.
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning at line 46 only; single `import Mathlib`, no `set_option`, no sorry'd data.
- Dependency check: `depcheck: 47 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head.
- Changes outside the roadmap folders the pull request owns: none; no file directly in `TauCetiRoadmap/ShortGRH/` is changed.
- Pull request text: the description states that ShortGRH's references to invariant-functor and crystalline-predicate targets are migrated, and its correspondence table gives §4.2 → §§6.1–6.3 and §4.3 → §§7.1–7.4, which agrees with the five lines; PadicPeriodRings has eight layers and 42 numbered sections at this head. No sentence is contradicted by this folder's change.
- Headlines and padding: no declaration added, removed or restated; the one-tactic probe was not rerun for the unchanged statement.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, CohomologyOfFunctorsOnTestRings, the ShortGRH index and PadicPeriodRings (Layers 6–7); the invariant functors and the crystalline comparison-map predicate are owned by PadicPeriodRings §§6.1, 7.3 and cited here; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 5 passages compared with 0 sources (each is a cross-roadmap section citation with no source wording), none shared; largest share `[ShortProof]`, whose pointers are Lean declaration names; arrangement not compared, as no layer is added, removed or reordered.

Research link: Layers 8–10 construct Galois representations in the cohomology of families over unitary moduli through an Eichler–Shimura congruence relation (Deligne 1969; Shimura 1971), with crystallinity in Fontaine's sense; Layer 1 is classical theta-function theory (Mumford 1966). Rests on the README's Origins and References.

## Not verifiable

- Seeded sample (1.3, 2.3, 3.7, 4.3, 5.2, 6.2, 6.5, 6.6, 7.5, 8.3, 8.4, 9.3, 9.6, 10.7, 10.8): all lie in text the change neither touches nor affects; not reopened.
- Mumford 1966: no text held (recorded as uncertified); cited only in untouched passages.
- The near-match search returned no library statement resembling the one unchanged declaration; nothing further to compare.

## Source issues

- none

## For the human reviewers

- The decision that PadicPeriodRings' new layer and section numbers stand was applied: the five citations were checked to point, under the new numbering, to the sections stating what is cited (`README.md` lines 133, 2201, 2724, 2771, 2894).
