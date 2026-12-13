# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #4629 at 233ef48)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one change is in the comparison paragraph of 9.1. It now cites AutomorphicGaloisRepresentationsPartII §AG2.0.4 instead of Layer AG2.0, and that section does state what the sentence attributes to it: the `l`-adic character of an algebraic Hecke character over every number field, its components away from `l` and its Hodge–Tate numbers. It states neither the restriction to `G_L` nor potential crystallinity, which matches the sentence. There are no findings and no small corrections, and one non-blocking format note on untouched text. One point of scope is left to the human reviewers; it is the same as on `main`.

## N01 — Untouched text: two later mentions in the same paragraph of 9.1 could name §AG2.0.4 too

In the comparison paragraph of 9.1 (lines 1943 and 1945), "`r_{ℓ,ι⁻¹}(χ_θ)` of AG2.0" and "The Artin map of AG2.0" refer to the character and the geometric normalisation of `Art_F` that §AG2.0.4 states. Writing §AG2.0.4 there would match the first sentence and the pull request's own rule for citing a single section's object. This is optional.

<details><summary>What was checked</summary>

- Previous findings: the previous review of this folder had no findings and no small corrections. It reviewed another pull request, whose change (the bullet "Used in 5.1, 5.2 and 11.2") is now on `main` and at this head. At the merge base, this folder's README is identical to `main`'s.
- The changed sentence was read against AutomorphicGaloisRepresentationsPartII §AG2.0.4 and §AG2.0.12 as they are on `main` (this head carries `main`'s README for that roadmap unchanged). The dictionary `χ_θ`, `a_τ = −n_τ`, `ι⁻¹` and the geometric `Art_K` of 2.2 were recomputed on an example.
- The citations of 9.1's *Needs:* line to other roadmaps were resolved: GaloisRepresentationsOfUnitaryEigenforms §§1.1, 1.2; AdelicUnitaryGroupsAndAlgebraicModularForms §§3.9, 6.1, 6.3; WeilRepresentationsOnBanachSpacesOfData §9.2.
- This pull request also edits three roadmaps that this README cites: GaloisRepresentationsOfUnitaryEigenforms, BaseChangeAndGaloisRepresentationsForUnitaryGroups and UniformWildKernelBounds. In each it rewrites citations only and changes no heading, so the sections cited here are unchanged (for example §6.3a and §7.3 still exist).
- The automatic checks all passed. The dependency check reports no upward or cyclic supplier, and `Suggested.lean` elaborates with no error or warning. The file is unchanged and declares nothing; its docstring names all five headlines as not statable.
- None of the fifteen sampled targets lies in the changed passage, and the README flags no locator as unverified, so no source locator was read again.
- Automatic checks set aside as false positives: the signature extractor read the docstring phrase "theorem of 2.3" in `Suggested.lean` as two declarations, `of` and `2.3`, although the file declares nothing and elaborates cleanly. A rerun of the full checks without the list of the pull request's own folders reported each of its 86 other READMEs as a change outside the folder; every one lies in a folder the pull request carries as its own, and the checks run with that list passed them.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed sentence: §AG2.0.4 gives, for every number field, the character of 9.1 (a) with components away from `ℓ` and Hodge–Tate numbers | §AG2.0.4 as on `main`: hypotheses, `galoisChar_local`, `hodgeTate_galoisChar`, `galoisChar_mul` | "Let `F` be a number field"; `ι∘r|_{W_{F_v}}∘Art_{F_v} = χ_v` for `v ∤ l`; `HT_τ = {a_{ι∘τ}}`; multiplicative | Holds | none |
| Same sentence: §AG2.0.4 "states neither the restriction to `G_L` … nor potential crystallinity" | §AG2.0.4 restriction clause; its `l`-adic clause; §AG2.0.12 | Restriction there: `r(χ|_{𝔸_{F⁺}}) = r(χ)∘V` (transfer to a subfield), not `θ∘N_{L/K} ↦ r_θ|_{G_L}`; above `l` only "de Rham"; §AG2.0.12 constructs a different character | Holds | none |
| 9.1 (a) against §AG2.0.4 via `χ_θ`, `a_τ = −n_τ`, `ι⁻¹`: `K = ℚ(i)`, `ℓ = 3`, `θ` = finite part of idelic norm, `n_τ = 1` | Uniformiser `1+2i` at `v ∣ 5`; uniformiser `3` at the inert place | 9.1: `ι(1/5)·1 = 1/5`; §AG2.0.4: `r = ε_3`, `ε_3(Frob_geom) = 5⁻¹`. At `3`: 9.1 `(1/9)·3·3 = 1`; `ε_3(Art(3)) = 1` | Agree | none |
| `χ_θ` trivial on `K^×`, and 7.5's relation, same `θ` | `x = 1+2i` | `θ(x) = 1/5`; `τ(x)τ̄(x) = 5`; `χ_θ(x) = 1`; `∏_τ τ(x)^{−1} = 1/5 = θ(x)` | Holds | none |
| Geometric normalisation of the Artin map (2.2 against §AG2.0.4) | `Art_K(a) = r_K(a′)^{−1}` from 2.2; `Art_F` of §AG2.0.4 | Both send uniformisers to geometric Frobenius; `r(‖·‖) = ε_ℓ` both sides (row 3) | Agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 (comparison paragraph, changed) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes: the character, local components away from `l`, `HT_τ`, geometric `Art_F` | comparison, not a prerequisite |
| 9.1 | GaloisRepresentationsOfUnitaryEigenforms §1.1 | yes | yes: Hecke polynomials and eigenforms | unchanged by this PR |
| 9.1 | GaloisRepresentationsOfUnitaryEigenforms §1.2 | yes | yes: (b), (d) give density of most Frobenii | used in (a)'s method |
| 9.1 | AdelicUnitaryGroupsAndAlgebraicModularForms §3.9 | yes | yes: principal and reduction levels | for (b) |
| 9.1 | AdelicUnitaryGroupsAndAlgebraicModularForms §6.1 | yes | yes: algebraic modular forms | for (b) |
| 9.1 | AdelicUnitaryGroupsAndAlgebraicModularForms §6.3 | yes | yes: (d) spanning by Hecke eigenforms off `S` | for (b) |
| 9.1 | WeilRepresentationsOnBanachSpacesOfData §9.2 | yes | yes: (a) `T_{w,j}` keeps vectors on which `K` acts by a character | for (b) |

- Source locators checked against the text: 0. The changed line is a citation of another roadmap, not of a source, and none of the fifteen sampled targets lies in it.
- Library declarations opened at the pin: none needed. `Suggested.lean` is unchanged and declares nothing, so the `#check @name` comparison and the one-tactic probe had nothing to test.
- Cross-roadmap citations resolved at this head: 8 (the table above), plus BaseChangeAndGaloisRepresentationsForUnitaryGroups §6.3a and UniformWildKernelBounds §7.3, which this pull request also edits.
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks: all passed. Running `lake env lean` on `Suggested.lean` exited 0 with no output.
- The README as a record: at the merge base and at this head it has the same 11 layers. No heading was removed, added or retitled; the folder changed by 1 line inserted and 1 deleted.
- The pull request's text: the description says that citations naming a single section's object now name that section, and that AutomorphicGaloisRepresentationsPartII is cited by `main`'s ids. That is what this folder's change does. The description's count of 87 READMEs matches the diff.
- Outside the folder: 86 READMEs changed, all in folders the pull request carries as its own. No file directly in `TauCetiRoadmap/ShortGRH/` changed, and nothing changed outside `TauCetiRoadmap/`. The overlap facts show no cited id dropped by, or defined only in, an open revision, and no other open pull request changing this roadmap.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, CongruencesOfTwistedThetaLifts, GaloisRepresentationsOfUnitaryEigenforms (on main), and the open ShortGRH, ClassFieldTheory and ArithmeticGaloisDuality heads. Nothing is shared by the changed passage. The `ℓ`-adic character of an algebraic Hecke character over a general number field is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4. 9.1 states its form for the route and relates the two in the comparison paragraph, which the ShortGRH convention marks as no prerequisite.

Source independence: changed passages only. 1 passage was compared with 0 sources (the changed line cites another roadmap and gives no source locator) and with the supplier's text at AutomorphicGaloisRepresentationsPartII §AG2.0.4. No wording is shared beyond that section's title words. The arrangement was not compared, because the diff adds, removes and reorders no layer.

Research link: This README states the number-field arithmetic used by a formalised route to the Riemann hypothesis for Dirichlet `L`-functions (`[ShortProof]`). Its 9.1 is the theory of `ℓ`-adic characters of algebraic Hecke characters (Weil 1956, Serre 1968), compared with BLGGT's normalisation through AutomorphicGaloisRepresentationsPartII §AG2.0.4. This rests on the README's summary, its origin lines and its references.

## Not verifiable

- Nothing in the changed passage needed a text that could not be read. The source locators of the sampled targets lie in untouched text and were not read again in this review of the change.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's principal source, `[ShortProof]`, is a public Lean repository pinned at a fixed commit, not a refereed publication; the References section lists it first. This is unchanged from `main`, and this pull request does not alter it.
