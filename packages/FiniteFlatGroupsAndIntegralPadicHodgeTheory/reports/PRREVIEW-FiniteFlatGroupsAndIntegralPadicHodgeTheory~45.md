# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #6636 at b8ec3cd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `6f70bdc`. Both points of the previous report are repaired: the `*Needs:*` line of §R07.4.3 now cites the ramification theory over an arbitrary perfect residue field and for non-Galois layers, and §R07.1.26 names the isomorphism on `I_K/P_K` beside the tame character. Accepted; two small corrections and no format note, none blocking, and nothing is left for a human to decide.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R07.4.3 | RamificationOfCompleteDiscretelyValuedFields §3a.2 | yes, on main and at this head (README line 287) | yes | Herbrand `φ`, `ψ` and upper numbering for a finite group acting on a local ring |
| §R07.4.3 | RamificationOfCompleteDiscretelyValuedFields §4a.1 | yes (README line 629) | yes | absolute upper filtration `G_K^u`, complete discretely valued `K`, perfect residue field |
| §R07.4.3 | RamificationOfCompleteDiscretelyValuedFields §4a.2 | yes (README line 800) | yes | `ψ_(L/K)` for finite separable, not necessarily Galois, `L/K`; tower law; `G_K^u ∩ G_L = G_L^(ψ_(L/K)(u))` |
| §R07.1.26 | PadicLocalLanglandsForGL2Qp §0.3 | yes, at this head | yes | unchanged since the previous review |
| §R07.1.26 | ArithmeticGaloisRepresentations §2.3 | yes, on main | yes | unchanged since the previous review |

## C01 — The supplier contract for RamificationOfCompleteDiscretelyValuedFields does not list §4a.2 or §R07.4.3

The new `*Needs:*` line of §R07.4.3 (line 5384) cites RamificationOfCompleteDiscretelyValuedFields §§3a.2 and 4a.1–4a.2, but the entry for that supplier in the supplier contracts (line 9485) lists §§3a.1, 3a.2, 4a.1 and 4a.3 and closes with "Sections R07.6.2 and R07.6.5 consume exactly these." A reader of the contracts does not learn that §4a.2 (`ψ_(L/K)` of a finite separable extension and the open-subgroup identity) is consumed, nor that §R07.4.3 is a consumer; §4a.2 is cited nowhere else in the README. Adding to that entry a clause for §4a.2 and "§R07.4.3 consumes §§3a.2 and 4a.1–4a.2" would make it agree with the layer.

## C02 — The description says retired sections are replaced by native declarations, which is no longer what §R07.4.3 does

The description says: "cite the native declarations directly where the old sections have been retired. This includes the nine holds from former LocalFieldsRamification layers". At this head one of this folder's two replaced citations of a former LocalFieldsRamification layer (§R07.4.3) cites RamificationOfCompleteDiscretelyValuedFields §§3a.2 and 4a.1–4a.2, a roadmap section, because the native declarations hold only for nonarchimedean local fields and Galois extensions. A sentence such as "or, where the native declarations are less general than the statement, the roadmap section that owns the general case (§R07.4.3 now cites RamificationOfCompleteDiscretelyValuedFields §§3a.2, 4a.1–4a.2)" would be right.

## Previous findings

- R01 — repaired: "RamificationOfCompleteDiscretelyValuedFields §§3a.2 and 4a.1–4a.2 for the upper filtration and the Herbrand functions of the finite separable layers `K(π_n)/K` over a perfect residue field"; the two local-field declarations are gone from the line.
- C01 (previous) — repaired: the bullet now reads "the map induced by `TauCeti.inertiaTameCharacter` on `I_K/P_K`, using `TauCeti.quotientWildInertiaSubgroupEquiv`", and the `*Needs:*` line names both declarations.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §R07.4.3 `*Needs:*` (changed) | `k = F̄_p`, `K = W(k)[1/p]`; `K = ℚ_p`, `L = ℚ_p(p^{1/p})` (not Galois) | README: any perfect `k`, non-Galois layers. Supplier §4a.2: finite separable `L/K`, perfect residue field, either characteristic; both instances covered | holds | C01 (contract list only) |
| §R07.1.26 last API bullet (changed) | `K` local, `σ ∈ I_K`, class of `σ` in `I_K/P_K` | Pin: `quotientWildInertiaSubgroupEquiv K σ = inertiaTameCharacter K σ` (by `rfl`), target `PrimeToPTateModule (ringChar 𝓀[K]) (AlgebraicClosure K)`; README: induced map on `I_K/P_K`, target `Ẑ^{(p′)}(1) ≅ lim μ_d` | agrees | none |
| §R07.1.26 `*Needs:*` (changed) | finite residue field | both names declared in `TauCeti/NumberTheory/LocalField/Tame/Character.lean` under the local-field hypothesis; the bullet is restricted to nonarchimedean local `K` | covers the use | none |
| §4a.2 identity used for strict APF (cited by the changed line) | `L = K` | `ψ_(K/K) = id`, so `G_K^u ∩ G_K = G_K^u`: both sides equal | holds | none |

The rows for untouched statements stand as in the previous review, of `6f70bdc`.

- Source locators checked against the text: 0 (the changed lines carry no source locator; no target of the seeded sample lies in §R07.1.26 or §R07.4.3).
- Library declarations opened at the pin: 2 (`TauCeti.inertiaTameCharacter`, `TauCeti.quotientWildInertiaSubgroupEquiv` with `quotientWildInertiaSubgroupEquiv_mk`, in `TauCeti/NumberTheory/LocalField/Tame/Character.lean`).
- Cross-roadmap citations resolved: 3 new (RamificationOfCompleteDiscretelyValuedFields §§3a.2, 4a.1, 4a.2, on main and unchanged by this pull request); the supplier is on main, so the edge is not upward.
- Record: the merge base and the head have the same 7 layers; no heading and no Lean declaration removed, added or restated; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 37 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 7 warnings, each `declaration uses sorry`; no error.
- Overlaps: three other open pull requests change this roadmap and each merges cleanly with this one; no cited id dropped, none defined only by an open revision.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, LocalGaloisDeformationRings; nothing shared by the changed passages (the upper filtration and `ψ_(L/K)` over a perfect residue field are owned by RamificationOfCompleteDiscretelyValuedFields and cited, not restated).

Source independence: changed passages only; 2 passages compared with 0 sources (neither cites or paraphrases a source), none shared; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: the roadmap plans finite flat group schemes, Dieudonné, Fontaine–Laffaille and Breuil–Kisin theory (Kisin 2006, Crystalline representations and F-crystals; Breuil 1999; Wintenberger 1983; Serre 1972), the integral p-adic Hodge theory used in modularity lifting; from the README's statement of purpose and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the three files under `goals/` reported as changes outside the roadmap folders are lists and diagnostics generated from the READMEs, regenerated whenever a README changes; they are not hand edits of another folder.

## Source issues

- none

## For the human reviewers

- none
