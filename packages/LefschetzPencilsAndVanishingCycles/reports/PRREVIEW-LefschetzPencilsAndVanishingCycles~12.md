# Review of LefschetzPencilsAndVanishingCycles (pull request #6636 at 6f70bdc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `36dba3e`. The change drops "LocalFieldsRamification Layer 4" from the `*Needs:*` line of 0.1; that layer does not exist in the completed LocalFieldsRamification roadmap (its layers are 0–2), and the three citations that remain (EtaleCohomologyFoundations §F.3a, ArithmeticGaloisRepresentations §2.1a, `TauCeti.inertiaTameCharacter`) were opened and supply everything 0.1 states. No finding; two small corrections (the same stale layer citation survives in three other places of the README), no format note, nothing left for a human to decide.

## C01 — The Dependencies of Layer LPV.0 still name "LocalFieldsRamification Layer 4" for the statement whose `*Needs:*` line no longer does

The change removes this supplier from 0.1, but the layer's Dependencies paragraph (line 859–860) still reads "ArithmeticGaloisRepresentations §2.1a and LocalFieldsRamification Layer 4 (local-field specialization of the tame character)". A reader who follows it finds no such layer: `Completed/LocalFieldsRamification/README.md` has Layers 0, 1 and 2 only, and lists `TauCeti.inertiaTameCharacter` among what it takes from Tau Ceti. So the layer summary now disagrees with the unit it summarises, and points at the section the change set out to stop citing.

The smallest change: in that sentence replace "and LocalFieldsRamification Layer 4" by "and Tau Ceti `TauCeti.inertiaTameCharacter`", as the `*Needs:*` line of 0.1 now has it.

## C02 — Untouched text: README.md, "Scope and ownership" (line 4594–4595) and "Exact supplier contracts" (line 4745) cite the same non-existent Layer 4

Two list entries still give "TauCetiRoadmap LocalFieldsRamification Layer 4" as the source of the inertia group and tame character of a local field ("the comparison of 0.1 is with it"; "inertia, wild inertia and the tame character of a local field"). The completed roadmap has no Layer 4; the objects are the pinned `TauCeti.inertiaSubgroup` (`TauCeti/NumberTheory/LocalField/Unramified/Inertia/Basic.lean`) and `TauCeti.inertiaTameCharacter` (`TauCeti/NumberTheory/LocalField/Tame/Character.lean`), the latter already listed under "From Tau Ceti" (line 4690). For a separate pull request, or this one if the author wishes: name the Tau Ceti declarations in those two entries instead of the layer.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 Local-field specialization of the tame character (the changed `*Needs:*` line) | `K = ℚ_p`, `π = p`, `σ ∈ I_K`, `ℓ ≠ p`, level `ℓⁿ`; unit change `π ↦ uπ`; inverse-ratio model; `ℓ = p`; `K = 𝔽_q((t))` | F.3a: `t_ℓ(σ) mod ℓⁿ = σ(π^{1/ℓⁿ})/π^{1/ℓⁿ}`. Pin: `σ ↦ (σ(π^{1/m})/π^{1/m})_m`, ℓ-part the same ratio. `u^{1/ℓⁿ}` unramified, fixed by `I`: ratio unchanged. Inverse ratio gives `−t_ℓ`, excluded by "positive". `ℓ = p`: target `PrimeToPTateModule` has no `p`-part, as stated. | agree | none |
| 0.1 Check (uniformizer, level `ℓⁿ`, root independence) | second root `ζπ^{1/ℓⁿ}`, `ζ ∈ μ_{ℓⁿ}` | `σ(ζ)=ζ` for `σ ∈ I` (ζ unramified, `ℓ≠p`), so ratio `σ(ζπ^{1/ℓⁿ})/(ζπ^{1/ℓⁿ})` equals the original | true | none |
| Restriction law used through F.3a (`t_ℓ|_{I'} = e·t'_ℓ`) | `K' = K(π^{1/2})`, `p ≠ 2`, `e = 2`, `π = π'²` | `σ(π'^{2/ℓⁿ})/π'^{2/ℓⁿ} = (σ(π'^{1/ℓⁿ})/π'^{1/ℓⁿ})²`, i.e. `2·t'_ℓ` additively; matches F.3a and AGR §2.1a Check | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | EtaleCohomologyFoundations §F.3a | yes (`### F.3a Henselian traits, inertia and the tame character`) | yes | Kummer formula, conjugation, restriction with factor `e`, and the local-field comparison with `TauCeti.inertiaTameCharacter` are all stated there |
| 0.1 | ArithmeticGaloisRepresentations §2.1a | yes (`### 2.1a Arithmetic transport of the henselian-trait tame character`) | yes | restates F.3a's local-field comparison and transports it to decomposition groups; conjugation and finite-extension laws stated |
| 0.1 | Tau Ceti `TauCeti.inertiaTameCharacter` | yes, at the pin, `TauCeti/NumberTheory/LocalField/Tame/Character.lean` | yes | `inertiaSubgroup K →ₜ* PrimeToPTateModule (ringChar 𝓀[K]) (AlgebraicClosure K)`, Kummer character of a uniformizer |

- Source locators checked against the text: 1 (Stacks, More on Algebra, Section 114, Remark 0BU8, with Lemma 09EE, Definition 0BU4, Lemmas 0BU5, 0BU7 it rests on; `StacksTame` lines 15631–15856): the normalised character, its conjugation law and its compatibility in towers are there. None of the seeded sample targets falls in the changed or affected passages.
- Library declarations opened at the pin: 4 (`TauCeti.inertiaTameCharacter`, `TauCeti.coe_proj_inertiaTameCharacter_apply`, `TauCeti.inertiaPadicTameCharacter`, `TauCeti.inertiaSubgroup`).
- Cross-roadmap citations resolved: 2 in the changed line, both on the branch as merged with `main`; the removed citation checked against `Completed/LocalFieldsRamification/README.md` (Layers 0–2 only).
- Record comparison with the merge base: 9 layers before and after, no heading removed, added or retitled, no Lean declaration changed.
- Dependency check: `depcheck: 37 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/LefschetzPencilsAndVanishingCycles/Suggested.lean`: succeeds, five `sorry` warnings and nothing else; the file is unchanged by the pull request, so no signature or one-tactic probe was rerun.
- Pull request text: the description's sentence on citing native declarations where former LocalFieldsRamification layers were retired matches this folder's change; it adds no statement, as it says.
- Overlap check: read EtaleCohomologyFoundations, EtaleDualityAndPerverseSheaves, DeligneWeightsAndPurity; the general-trait tame character is shared with EtaleCohomologyFoundations, owner EtaleCohomologyFoundations §F.3a (cited here, not restated); the local-field character is Tau Ceti's. The other open pull request touching this roadmap merges cleanly with this one.

Source independence: changed passages only: 1 passage compared with 1 source (Stacks Project, Remark 0BU8), none shared; the change adds no prose; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: nearby and vanishing cycles over a henselian trait and the Picard–Lefschetz formula at ordinary quadratic points (SGA 7; Illusie 1994, 2006), feeding the monodromy of Lefschetz pencils used in Deligne's Weil II (cited as Weil II 4.2, 6.2); from the README's summary and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the three files under `goals/` reported as changes outside the roadmap folders are the generated goal item lists and diagnostics, which the repository's goals workflow requires to equal the generator's output for the READMEs of the branch; regenerating them with the citation repairs is part of the change, not an edit elsewhere.

## Source issues

- none

## For the human reviewers

- none
