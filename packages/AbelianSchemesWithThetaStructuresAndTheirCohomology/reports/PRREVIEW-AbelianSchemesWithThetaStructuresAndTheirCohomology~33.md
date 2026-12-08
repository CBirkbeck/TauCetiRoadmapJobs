# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #4656 at 30a5c54)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `a7a9df2`: four citations of PadicPeriodRings are narrowed from §§6.1–6.3, 7.1–7.4 to §§6.1, 7.2–7.3 (the *Needs* lines of 9.7 and 10.11 and the supplier list) and to §7.3 (the proof route of 10.11). Each was resolved against PadicPeriodRings at this head and the statements that rest on them were recomputed; nothing is false, unsupported or unowned, so the folder is accepted. The previous review had no findings, and its one small correction and one format note are both repaired; this review has no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- The previous review (of `a7a9df2`) had no findings (no R01).
- C01 — repaired: the description now says "#3533 changes the ShortGRH consumers" and gives the order ("Prefer landing this reorganisation first, then rebasing the overlapping PRs onto main and retaining its numbering").
- N01 — repaired: `README.md` lines 2132, 2668 and 2780 read "PadicPeriodRings §§6.1, 7.2–7.3"; line 2622 reads "PadicPeriodRings §7.3 identifies it with the dimension equality in (a)".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 9.7 *Needs*: PadicPeriodRings §§6.1, 7.2–7.3 "(invariants and the crystalline comparison-map predicate)" | each object named, against the supplier's sections at this head | invariant modules, `α_B,V` and the `Γ`-pulled-back action: §6.1; injectivity of `α`: §7.2; predicate and its pulled-back form: §7.3. Nothing of §§6.2, 6.3, 7.1, 7.4 named in 9.7 | narrowed range covers every use |
| 9.7 (b): `Γ → Gal(ℚ̄_ℓ/ℚ_ℓ)` with open image, each `V_i` crystalline | image of index `d`; `d = 1`; `N = 0` | image `= G_K` with `[K : ℚ_ℓ] = d`, so `Γ ↠ G_K` as §6.1 requires; `d = 1`: `K = K₀ = ℚ_ℓ`; `N = 0`: `α : 0 → 0`, an isomorphism | §§6.1, 7.3 apply as cited |
| 10.11 route: "§7.3 identifies it with the dimension equality in (a)" | `ρ_L = ℚ_ℓ(1)`; a ramified finite-order character `η` | `ℚ_ℓ(1)`: `D_cris = K₀·t⁻¹⊗e`, `1 = 1`, `α` bijective. `η`: `D_cris = 0`, `0 ≠ 1`, `α` not onto. §7.3 states the equivalence for continuous finite-dimensional `V` | the equivalence is in §7.3 itself, on the domain the route uses |
| 10.11 (a): `dim_{E_{w,0}} D_cris = dim_{ℚ_ℓ} ρ_L` | `K = E_w`, `ρ_L` on `L^m` | scalar field of `D_cris` is `K₀ = E_{w,0}` (§6.1); right side `m·[L : ℚ_ℓ]`; §7.3 gives `dim_{K₀} D_cris(V) = dim_{ℚ_p} V` | same field and same count on both sides |
| Supplier list: predicate "including its general coefficient domain" at §§6.1, 7.2–7.3 | trivial `V = ℚ̄_ℓ`; `V = 0` | `D_cris = K₀ ⊗ ℚ̄_ℓ`, `α` is tensor associativity, bijective with `dim_{ℚ_ℓ} V = ∞` (stated in §7.3); `V = 0` satisfies the predicate | coefficient independence is in §7.3, as cited |

The rows of the previous review for untouched statements (the Conventions sentence on "Crystalline" and the Lean declaration `finrank_thetaFunctions_sq_eq_relIndex_dualLattice`) stand as in the previous review, of `a7a9df2`.

- Cross-roadmap citations resolved at this head: PadicPeriodRings §§6.1, 7.2, 7.3 (headings exist; §7.3 lists §§6.1–6.2, 7.1–7.2 as its own needs), and, beside the changed lines, CrystallineRepresentationsAndKisinModules §3.1, §7.2 (f), (g), §§7.3, 7.4 (all exist at this head). 5 citations of PadicPeriodRings in the README, all resolved.
- Record comparison with the README at the merge base: 0 headings removed or added, 10 layers kept with ids and titles; against `main` the folder differs in five citation lines only.
- Source locators checked against a text: 0 (the changed lines carry none). Library declarations opened: 0 new; the one Lean declaration is unchanged and its elaborated type has every binder of its statement.
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning at line 46 only; single `import Mathlib`, no `set_option`, no sorry'd data.
- Dependency check: `depcheck: 45 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed on this head.
- Changes outside the roadmap folders this pull request owns: none (the diff against `main` outside them is empty). The files directly in `TauCetiRoadmap/ShortGRH/` are unchanged by this pull request.
- Pull request text: the title and description name the reorganisation of PadicPeriodRings and the consumer citation repairs, "narrowed where the consumed input is clear", which is what this folder's change is; PadicPeriodRings has 42 numbered sections at this head, as stated. No sentence contradicted.
- Headlines and padding: no declaration added, removed or restated; the one-tactic probe was not rerun for an unchanged statement.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, PadicComparisonForFunctorCohomology, the ShortGRH index and PadicPeriodRings (Layers 6–7); the invariant functors and the crystalline comparison-map predicate are owned by PadicPeriodRings §§6.1, 7.3 and cited here; nothing else shared. Pull request #3533 changes this roadmap with a conflicting head, and the description states the order; no open pull request drops an id cited here.

Source independence: changed passages only; 4 passages compared with 0 sources (each is a cross-roadmap section citation with no source wording), none shared; largest share `[ShortProof]`, 51 pointer lines, which are Lean declaration names; arrangement not compared, as no layer is added, removed or reordered.

Research link: Layers 8–10 construct Galois representations in the cohomology of Kuga–Sato-type families over unitary moduli through an Eichler–Shimura congruence relation (Deligne 1969; Shimura 1971), with crystallinity in Fontaine's sense; Layer 1 is classical theta-function theory (Mumford 1966). Rests on the README's Origins and References.

## Not verifiable

- Seeded sample (1.1, 3.4, 4.4, 5.2, 6.1, 6.6, 7.3, 7.4, 7.5, 9.3, 9.4, 10.6, 10.8, 10.12): all lie in text the change neither touches nor affects; not reopened. Of the sample, 9.7 was checked where the change falls in it (its *Needs* line and part (b)).
- Mumford 1966: no text held (recorded as uncertified); cited only in untouched passages.
- The head of pull request #3533 was not reopened; that it conflicts in this README is taken from the computed overlap of the two heads.
- LeanSearch was unavailable for the library near-match of the one (unchanged) declaration; Loogle returned no hit.

## Source issues

- none

## For the human reviewers

- none
