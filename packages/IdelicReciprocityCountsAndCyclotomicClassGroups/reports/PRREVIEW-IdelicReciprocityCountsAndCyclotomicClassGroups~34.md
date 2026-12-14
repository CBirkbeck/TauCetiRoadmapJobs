# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #4629 at 84083f4)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one change, in the comparison paragraph of 9.1, replaces "Layer AG2.0" by "§AG2.0.4" of AutomorphicGaloisRepresentationsPartII; that section, read as it is on `main` and at this head, states exactly what the sentence attributes to it (the `l`-adic character over every number field, its components away from `l`, its Hodge–Tate numbers) and does not state what the sentence says it lacks (the restriction to `G_L`, potential crystallinity). No findings and no small corrections; one format note on untouched text, not blocking. One point of scope, unchanged from `main`, is left to the human reviewers.

## N01 — Untouched text: two later mentions in the same paragraph of 9.1 still say "AG2.0"

In the comparison paragraph of 9.1 (lines 1943 and 1945), "`r_{ℓ,ι⁻¹}(χ_θ)` of AG2.0", "the `ι` of AG2.0" and "The Artin map of AG2.0" refer to the character, the isomorphism and the geometric normalisation of `Art_F` that §AG2.0.4 states. Writing §AG2.0.4 there would match the sentence this change edits. Optional.

<details><summary>What was checked</summary>

- Previous findings: the previous review of this folder had no finding and no small correction; its one format note (N01 above) lies in untouched text and is repeated as such. The folder's change is the same as at the head that review read.
- The changed sentence was read against AutomorphicGaloisRepresentationsPartII §AG2.0.4 and §AG2.0.12. That roadmap's folder at this head is identical to `main`'s. The dictionary `χ_θ`, `a_τ = −n_τ`, `ι⁻¹` was recomputed in general and on an example (table below, kept on the board).
- The cross-roadmap citations of 9.1's *Needs:* line were resolved at this head: GaloisRepresentationsOfUnitaryEigenforms §§1.1, 1.2 and §6.4; AdelicUnitaryGroupsAndAlgebraicModularForms §§3.9, 6.1, 6.3; WeilRepresentationsOnBanachSpacesOfData §9.2. All exist under the cited titles.
- The automatic checks all passed. The check that every roadmap this one cites as a supplier is earlier in the merge order, with no two citing each other, read 29 roadmaps and 127 edges and reported 0 problems: no upward citation and no cycle. `Suggested.lean` elaborates with exit code 0 and no output; it is unchanged, declares nothing, and its docstring names the five headlines as not statable with the missing carriers.
- The README as a record: the same 11 layers at the merge base and at this head; no heading removed, added or retitled.
- The pull request's text: the description's rule "Citations elsewhere that name a single section's title or object now name that section" and its entry that AutomorphicGaloisRepresentationsPartII is cited by `main`'s ids describe this folder's change; no sentence of it is contradicted by this folder. The description has no entry for this folder, and a one-line citation swap needs none.
- Outside the folder: 86 other READMEs change, each in a folder the pull request carries as its own; no file directly in `TauCetiRoadmap/ShortGRH/` and nothing outside `TauCetiRoadmap/` changes. No other open pull request changes this roadmap, and no id it cites is dropped by, or defined only in, an open revision.
- None of the fifteen sampled targets lies in the changed passage and the README flags no locator as unverified, so no source locator was read in this review of the change.
- The pull request's live head has moved past `84083f4` since this review was started; this report is of `84083f4`.
- Automatic checks set aside as false positives: the extractor of elaborated signatures read the docstring words "theorem of 2.3" of `Suggested.lean` as two declarations named `of` and `2.3`; the file declares nothing and elaborates cleanly.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed sentence: §AG2.0.4 gives, for every number field, the character of 9.1 (a), its components away from `ℓ`, its Hodge–Tate numbers | §AG2.0.4 hypotheses and API | "Let `F` be a number field"; `ι∘r∘Art_{F_v} = χ_v` for `v ∤ l`; `HT_τ = {a_{ι∘τ}}`; `galoisChar_mul` | Holds | none |
| Same sentence: §AG2.0.4 states neither restriction to `G_L` nor potential crystallinity | §AG2.0.4 restriction clause, `l`-adic clause; §AG2.0.12 | Only `r(χ|_{𝔸_{F⁺}}) = r(χ)∘V` (transfer); above `l` only "de Rham"; §AG2.0.12 builds another, crystalline character | Holds | none |
| 9.1 (a) formula against §AG2.0.4's explicit formula, `χ_θ = θ(x_f)∏τ(x_∞)^{n_τ}`, `a_τ = −n_τ`, `ι⁻¹` | general finite idele `x` | §AG2.0.4 right side: `θ(x_f)∏τ(x_∞)^{n_τ−n_τ} = θ(x_f)`; so `r(Art x) = ι(θ(x))∏(ιτ)(x_ℓ)^{n_τ}`, 9.1's value | Agree | none |
| Same, `K = ℚ(i)`, `ℓ = 3`, `θ = ‖·‖_f`, `n_τ = n_τ̄ = 1` | uniformiser `1+2i` at `v ∣ 5`; `3` at the inert place | 9.1: `ι(1/5)`; `ε_3(Frob_geom) = 5⁻¹`. At 3: `(1/9)·3·3 = 1`; `ε_3(Art(3_3)) = 1` | Agree | none |
| Triviality on `K^×` (7.5) for that `θ` | `x = 1+2i` | `θ(x) = 1/5`, `τ(x)τ̄(x) = 5`, product `1` | Holds | none |
| Geometric Artin map: 2.2 against §AG2.0.4 | `Art_K = r_K` composed with inversion; `r(‖·‖) = ε_l` in §AG2.0.4 | both send uniformisers to geometric Frobenius; row 4 gives `5⁻¹` on both sides (arithmetic would give `5`) | Agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 (comparison paragraph, changed) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes: the character, components away from `l`, `HT_τ`, geometric `Art_F` | a comparison, not a prerequisite |
| 9.1 | GaloisRepresentationsOfUnitaryEigenforms §1.1 | yes | yes: Hecke polynomials, eigenforms | untouched citation |
| 9.1 | GaloisRepresentationsOfUnitaryEigenforms §1.2 | yes | yes: the filter of most Frobenii | untouched citation |
| 9.1 | AdelicUnitaryGroupsAndAlgebraicModularForms §3.9 | yes | yes: congruence levels | for (b) |
| 9.1 | AdelicUnitaryGroupsAndAlgebraicModularForms §6.1 | yes | yes: algebraic modular forms | for (b) |
| 9.1 | AdelicUnitaryGroupsAndAlgebraicModularForms §6.3 | yes | yes: finiteness and Hecke eigenforms | for (b) |
| 9.1 | WeilRepresentationsOnBanachSpacesOfData §9.2 | yes | yes: Hecke operators at split places | for (b) |

- Source locators checked against the text: 0 (the changed line cites a roadmap, not a source; no sampled target lies in it).
- Library declarations opened at the pin: 0 needed; `Suggested.lean` declares nothing, so the `#check @name` comparison and the one-tactic probe had no subject.
- Cross-roadmap citations resolved at this head: 8 (the seven rows above and GaloisRepresentationsOfUnitaryEigenforms §6.4).
- Check of the direction of supply (suppliers earlier in the merge order, no cycle): 29 roadmaps, 127 edges, 0 problems; no UPWARD or CYCLE line.
- Automatic checks: all passed; `lake env lean` on `Suggested.lean` exits 0 with no output.
- Record: 11 layers at the merge base and at the head; 1 line inserted, 1 deleted.
- Outside the folder: 86 READMEs, all in folders the pull request carries as its own.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, CongruencesOfTwistedThetaLifts and GaloisRepresentationsOfUnitaryEigenforms (on main; each cites §9.1 here for the avatar and restates none of it); of the open lists only the search for a second statement of the `ℓ`-adic character was run (the open ShortGRH, ClassFieldTheory, ArithmeticGaloisDuality and EulerSystemsCyclotomicMainConjecture heads do not state it). Shared object: the `ℓ`-adic character of an algebraic Hecke character, owner AutomorphicGaloisRepresentationsPartII §AG2.0.4 for general number fields; 9.1 keeps the route's form, as on `main`, and the changed paragraph relates the two.

Source independence: changed passages only; 1 passage compared with 0 sources (it cites a roadmap and carries no source locator) and with the text of AutomorphicGaloisRepresentationsPartII §AG2.0.4, nothing shared beyond the section's title words; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: The README states the number-field arithmetic of a formalised route to the Riemann hypothesis for Dirichlet `L`-functions (`[ShortProof]`); 9.1 is the theory of `ℓ`-adic characters of algebraic Hecke characters (Serre 1968), compared with the normalisation of BLGGT through AutomorphicGaloisRepresentationsPartII §AG2.0.4. Rests on the README's summary, origin lines and references.

## Not verifiable

- Nothing in the changed passage needed a text that could not be read; the source locators of the sampled targets lie in untouched text and were not read in this review of the change.

Automatic checks set aside as false positives: the extractor of elaborated signatures read the docstring words "theorem of 2.3" of `Suggested.lean` as two declarations named `of` and `2.3`; the file declares nothing and elaborates cleanly.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's principal source, `[ShortProof]`, is a public Lean repository at a fixed commit, not a refereed publication (first entry of the References section). Unchanged from `main`; this pull request does not touch it.
