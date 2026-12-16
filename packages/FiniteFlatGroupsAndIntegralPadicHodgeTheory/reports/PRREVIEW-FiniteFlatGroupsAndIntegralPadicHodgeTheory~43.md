# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #6636 at 6f70bdc)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 7 changed lines since `36dba3e`. The two rewritten `*Needs:*` lines (§R07.1.26 and §R07.4.3) and the API bullet of §R07.1.26 were checked against the pinned Tau Ceti declarations they now name, against the supplier sections they cite, and against the statements they serve. One finding: the new `*Needs:*` line of §R07.4.3 names two Tau Ceti declarations that exist only for nonarchimedean local fields (and, for the upper numbering, only for Galois extensions), while the section is stated for an arbitrary perfect residue field and non-Galois layers `K(π_n)/K`. There is one small correction and no format note; nothing is left for a human to decide.

## R01 (P2) — The declarations now named in the `*Needs:*` line of §R07.4.3 do not apply to the fields and extensions of that section

An implementer who follows the line (README line 5381, "Tau Ceti `TauCeti.normalizedValuation` and `TauCeti.LocalFieldsRamification.upperRamificationGroup` for the ramification bounds of the finite layers") cannot instantiate either declaration on the objects of §R07.4.3. The section works in the Kummer frame of §R07.4.1, where `k` is any perfect field of characteristic `p` and `K/W(k)[1/p]` is finite totally ramified, and its finite layers `K(π_n)/K` are not Galois (the section's own second Check says the Kummer tower is not Galois). At the pin, `TauCeti.normalizedValuation` (`TauCeti/NumberTheory/LocalField/NormalizedValuation.lean`) is declared under `[IsNonarchimedeanLocalField K]`, and `TauCeti.LocalFieldsRamification.upperRamificationGroup` (`TauCeti/NumberTheory/LocalField/Herbrand/Basic.lean`) under `[IsNonarchimedeanLocalField K] [IsNonarchimedeanLocalField L] [Module.Finite K L] [IsGalois K L]`, a subgroup of `L ≃ₐ[K] L`. For `k = F̄_p` the field `K` is not locally compact, so neither declaration has an instance; for `K = ℚ_p`, `L = ℚ_p(p^{1/p})` the second has none because `L/K` is not Galois. The README says the same of these carriers in its scope entry for LocalFieldsRamification ("Its filtration carriers assume `IsNonarchimedeanLocalField`, which includes local compactness"). The line it replaces had the same restriction (the former Layer 3 is the finite-residue package); the rewrite keeps it and now states it of two named declarations.

The owner at this generality is already a supplier of this roadmap: RamificationOfCompleteDiscretelyValuedFields §3a.2 (Herbrand functions and upper numbering for a finite group acting on a local ring), §4a.1 (the absolute upper filtration of `G_K` over a perfect residue field) and §4a.2 (`ψ_(L/K)` of a finite separable, not necessarily Galois, extension, with its tower law and the identity `G_K^u ∩ G_L = G_L^(ψ_(L/K)(u))`), which is what the strict APF condition on `K_∞/K` is written in. The smallest change is to cite those sections in the line, for instance "RamificationOfCompleteDiscretelyValuedFields §§3a.2, 4a.1–4a.2 (the upper filtration and `ψ` of the finite layers `K(π_n)/K` over a perfect residue field)"; the two Tau Ceti names may stay if they are said to be the finite-residue Galois case.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R07.1.26 | PadicLocalLanglandsForGL2Qp §0.3 | yes, at this head (README line 111) | yes | fundamental characters at every niveau for finite residue field, either characteristic |
| §R07.1.26 | ArithmeticGaloisRepresentations §2.3 | yes, on main (README line 1488) | yes | characters of inertia; finite-residue classification |
| §R07.4.3 | none outside the folder | — | — | the line names only §R07.4.1, Mathlib and Tau Ceti; see R01 |

## C01 — The `*Needs:*` line of §R07.1.26 names the tame character but not the isomorphism the API bullet compares with

The last API bullet (line 1719) compares `θ` with "Tau Ceti's tame character `I_K/P_K ≅ Ẑ^{(p′)}(1)` (`TauCeti.inertiaTameCharacter`)", and the rewritten `*Needs:*` line (line 1722) names only that declaration. At the pin `TauCeti.inertiaTameCharacter K` is the homomorphism `inertiaSubgroup K →ₜ* PrimeToPTateModule (ringChar 𝓀[K]) (AlgebraicClosure K)`; the isomorphism on `I_K/P_K` is `TauCeti.quotientWildInertiaSubgroupEquiv` (same file, `TauCeti/NumberTheory/LocalField/Tame/Character.lean`), which the Construction paragraph of the section already names. A reader matching the bullet to the library looks for an isomorphism under the wrong name. Adding `TauCeti.quotientWildInertiaSubgroupEquiv` to the bullet and to the `*Needs:*` line would settle it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §R07.4.3 `*Needs:*` (changed) | `k = F̄_p`, `K = W(k)[1/p]`; `K = ℚ_p`, `L = ℚ_p(p^{1/p})` | README: any perfect `k`, layers not Galois. Pin: `IsNonarchimedeanLocalField K`, `IsGalois K L` required; no instance in either case | fails | R01 |
| §R07.1.26 last API bullet (changed) | `K` local, uniformiser `π`, `σ ∈ I_K`, `m` prime to `p` | README `θ(σ) = (σ(π^{1/d})/π^{1/d})_d`; pin docstring `σ ↦ (σ(π^{1/m})/π^{1/m})_m`: same direction, same target `lim μ_m` | agrees | none |
| §R07.1.26 `*Needs:*` (changed) | finite residue field, both characteristics | bullet restricted to nonarchimedean local `K`; declaration under `[IsNonarchimedeanLocalField K]`: hypotheses match | covers the use; isomorphism name absent | C01 |
| §R07.1.26 norm relation (cited by the changed bullet) | `p = 2, n = 2`; `p = 3, n = 2` | `(q−1)/(p−1) = 3 = 1+2`; `= 4 = 1+3`: equals the norm exponent `1+p+⋯+p^{n−1}` | holds | none |
| Untouched citations of LocalFieldsRamification Layers 3–4 (affected by the retirement the change addresses) | lines 1681, 2321, 7379, 8290, 8362, 8990, 9185, 9359, 9400 | LocalFieldsRamification on main keeps a former-label table sending Layer 3 and Layer 4 to named sections | resolve | none |

- Source locators checked against the text: 0 (the changed lines carry no source locator; no target of the seeded sample falls in §R07.1.26 or §R07.4.3).
- Library declarations opened at the pin: 4 (`TauCeti.inertiaTameCharacter`, `TauCeti.quotientWildInertiaSubgroupEquiv` in `NumberTheory/LocalField/Tame/Character.lean`; `TauCeti.normalizedValuation` in `NumberTheory/LocalField/NormalizedValuation.lean`; `TauCeti.LocalFieldsRamification.upperRamificationGroup` in `NumberTheory/LocalField/Herbrand/Basic.lean`).
- Cross-roadmap citations resolved: 5 (PadicLocalLanglandsForGL2Qp §0.3; ArithmeticGaloisRepresentations §2.3; RamificationOfCompleteDiscretelyValuedFields §§3a.2, 4a.1, 4a.2 for the repair of R01).
- Record: the merge base and the head have the same 7 layers; no heading and no Lean declaration is removed, added or restated.
- Dependency check: `depcheck: 37 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 7 warnings, each `declaration uses sorry`; no error.
- Pull request text: the title and description agree with this folder's change (two citations of former LocalFieldsRamification layers replaced by native declarations; no target and no statement added).
- Downstream use: not rerun (a review of a change; no statement, headline or declaration changes).

Overlap check: read PadicHodgeTheory, BreuilKisinModules, FieldOfNorms; nothing shared by the changed passages (FieldOfNorms leaves the Kummer-tower field of norms to §R07.4.3 by name, and owns APF extensions in general).

Source independence: changed passages only; 2 passages compared with 0 sources (neither cites or paraphrases a source), none shared; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: the roadmap plans finite flat group schemes, Dieudonné, Fontaine–Laffaille and Breuil–Kisin theory (Kisin 2006, Crystalline representations and F-crystals; Breuil 1999; Wintenberger 1983; Serre 1972), the integral p-adic Hodge theory used in modularity lifting; from the README's statement of purpose and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the three files under `goals/` reported as changes outside the roadmap folders are lists generated from the READMEs, which must be regenerated whenever a README changes; they are not hand edits of another folder.

## Source issues

- none

## For the human reviewers

- none
