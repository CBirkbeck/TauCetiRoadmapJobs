# Review of LefschetzPencilsAndVanishingCycles (pull request #6636 at b8ec3cd)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 9 lines changed since `6f70bdc`. The change replaces the three remaining citations of "LocalFieldsRamification Layer 4" (a layer the completed roadmap does not have) by the pinned Tau Ceti declarations `TauCeti.inertiaSubgroup` and `TauCeti.inertiaTameCharacter`, which exist at the pin with the stated meaning; both small corrections of the previous review are repaired and the repair introduces no problem. No finding, no small correction, one format note; nothing is left for a human to decide.

## N01 — `TauCeti.inertiaSubgroup` is named in "Scope and ownership" but has no entry under "From Tau Ceti"

The new scope entry (line 4594–4595) takes `TauCeti.inertiaSubgroup` and `TauCeti.inertiaTameCharacter` from Tau Ceti; the list "From Tau Ceti" gives the second with its file (line 4690) and not the first. The author could add the first there (`TauCeti/NumberTheory/LocalField/Unramified/Inertia/Basic.lean`: the subgroup of the absolute Galois group fixing the maximal unramified extension; the domain of the tame character of 0.1).

## Previous findings

The previous review had no finding; its two small corrections are accounted for.

- C01 — repaired: the Dependencies of Layer LPV.0 now read "ArithmeticGaloisRepresentations §2.1a; Tau Ceti `TauCeti.inertiaTameCharacter` (local-field specialization of the tame character)", as the `*Needs:*` line of 0.1 has it.
- C02 — repaired: "Scope and ownership" now takes the inertia group and tame character "from Tau Ceti (`TauCeti.inertiaSubgroup` and `TauCeti.inertiaTameCharacter`, used in §0.1)"; the LocalFieldsRamification entry of the list of roadmaps left to is gone. No citation of LocalFieldsRamification remains in the folder.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 Local-field specialization of the tame character (cited by all three changed passages) | `K = ℚ_p`, `K = 𝔽_q((t))`; `ℓ ≠ p`; `π ↦ uπ`; second root `ζπ^{1/m}`; `ℓ = p` | Pin: `inertiaSubgroup K →ₜ* PrimeToPTateModule (ringChar 𝓀[K]) (AlgebraicClosure K)`, `σ ↦ (σ(π^{1/m})/π^{1/m})_m`; `ringChar = p` in both fields; `u^{1/m}`, `ζ` unramified for `p ∤ m`, ratio unchanged; no `p`-component, as 0.1 says | agree | none |
| Scope entry: inertia group of a local field from Tau Ceti | `K = ℚ_p` | Pin: `inertiaSubgroup K` = fixing subgroup of `maximalUnramifiedExtension K (AlgebraicClosure K)` in `Field.absoluteGaloisGroup K`; it is the domain of the character 0.1 compares with | agree | none |

The rows of the previous review for untouched statements stand as in the previous review, of `6f70bdc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer LPV.0 Dependencies (for 0.1) | ArithmeticGaloisRepresentations §2.1a | yes (`### 2.1a Arithmetic transport of the henselian-trait tame character`) | yes | compares `t_ℓ` with `inertiaTameCharacter` for a local field; unchanged citation, sentence reworded |
| Layer LPV.0 Dependencies (for 0.1) | EtaleCohomologyFoundations §F.3a | yes (`### F.3a Henselian traits, inertia and the tame character`) | yes | unchanged citation in the same sentence |
| Layer LPV.0 Dependencies; Scope and ownership | Tau Ceti `TauCeti.inertiaTameCharacter`, `TauCeti.inertiaSubgroup` | yes, at the pin | yes | `TauCeti/NumberTheory/LocalField/Tame/Character.lean`; `TauCeti/NumberTheory/LocalField/Unramified/Inertia/Basic.lean` |

- Source locators checked against the text: 0 new (the change adds or alters no locator); none of the seeded sample targets falls in the changed passages or in text that cites them.
- Library declarations opened at the pin: 2 (`TauCeti.inertiaSubgroup`, `TauCeti.inertiaTameCharacter`), both with the meaning the changed text gives them.
- Cross-roadmap citations resolved: 2 in the changed Dependencies sentence; the removed supplier checked against `Completed/LocalFieldsRamification/README.md` (Layers 0, 1, 2 only), so nothing the README uses was dropped: the wild inertia of a trait comes from EtaleCohomologyFoundations §F.3a.
- Record comparison with the merge base: 9 layers before and after, no heading removed, added or retitled, no Lean declaration changed.
- Dependency check: `depcheck: 37 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/LefschetzPencilsAndVanishingCycles/Suggested.lean`: succeeds, five `sorry` warnings and nothing else; the file is unchanged since `6f70bdc`.
- Pull request text: "replace retired citations with native declarations" and "nine holds from former LocalFieldsRamification layers" describe this folder's change; 20 roadmap folders are changed, as the description counts; no statement is added, as it says.
- Overlap check: read EtaleCohomologyFoundations, EtaleDualityAndPerverseSheaves, DeligneWeightsAndPurity; the general-trait tame character is shared with EtaleCohomologyFoundations, owner EtaleCohomologyFoundations §F.3a (cited here, not restated); the local-field character is Tau Ceti's. The other open pull request touching this roadmap merges cleanly with this one.

Source independence: changed passages only: 3 passages compared with 1 source (Stacks Project, Remark 0BU8, as read in the previous review), none shared; the change adds only citations of library declarations; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: nearby and vanishing cycles over a henselian trait and the Picard–Lefschetz formula at ordinary quadratic points (SGA 7; Illusie 1994, 2006), feeding the monodromy of Lefschetz pencils used in Deligne's Weil II (cited as Weil II 4.2, 6.2); from the README's summary and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the three files under `goals/` reported as changes outside the roadmap folders are the generated goal item lists and diagnostics, which must equal the generator's output for the READMEs of the branch; regenerating them with the citation repairs is part of the change, not an edit elsewhere.

## Source issues

- none

## For the human reviewers

- none
