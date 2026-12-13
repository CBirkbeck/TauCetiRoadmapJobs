# Review of AutomorphicGaloisRepresentations (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `66d1f26`. The twelve changed lines re-point citations of AutomorphicGaloisRepresentationsPartII from its layers AG2.P and AG2.0 to §§AG2.P.2, AG2.P.4, AG2.P.5 and AG2.0.4. Each of those sections exists on main, is unchanged by this pull request, and states what the citing passage uses, with the same Hodge-sign and Frobenius conventions. No layer, statement or Lean declaration changes, the dependency check is clean, and `Suggested.lean` elaborates with only the `sorry` warning. Accepted, with three small corrections and no format notes: C01 notes that the re-pointing is incomplete, including inside the changed *Needs:* paragraphs of §4.7 and §7.1; C02 and C03 are remarks on untouched text (a page range in §0.6 and stale pin hashes in the Lean docstring). One ownership question in untouched text is still left for the human reviewers, as in earlier rounds.

## C01 — The re-pointing to PartII sections is partial, including inside the changed *Needs:* paragraphs of §4.7 and §7.1

A worker who takes §4.7 or §7.1 still sees a dependency on a whole PartII layer where only one or two sections are meant. Removing that situation is the purpose of the change. In §4.7's *Needs:* (line 2077), the first PartII item now reads `§AG2.P.5`. Later in the same line, `AutomorphicGaloisRepresentationsPartII:AG2.P, Finite-coefficient periods, descent and geometric comparison` still cites a layer by the title of §AG2.P.2. In §7.1's *Needs:* (lines 3182–3185), `§AG2.P.4` is new, but "AG2.0, algebraic-character avatars" is kept, although §0.6 (line 1129) changes the same phrase to `§AG2.0.4`. Here the layer citation covers two sections: §AG2.0.4 (the character `r_{l,ι}(χ)`) and §AG2.0.15 (preservation of `Weak` and `Strict` under tensor with an algebraic-character family). §AG2.P.4 itself leaves that preservation to AG2.0, and §7.1 uses it for its character twists. Layer 7's Dependencies (line 3348) now names `§AG2.P.4` and no part of AG2.0, although §7.1 needs AG2.0. Elsewhere, twelve *Needs:* items in §§3.10–3.12, 3.14–3.16, 4.5, 4.8, 4.9 and 4.13 still cite the titles of §AG2.0.4 or §AG2.P.2 as layers. So does the subsection “From AutomorphicGaloisRepresentationsPartII” of the supplier contracts, which names §§AG2.0.4, AG2.P.4 and AG2.P.5 by title.

The smallest repair:
- In §4.7, write `§AG2.P.2` for the second PartII item.
- In §7.1 and in Layer 7's Dependencies, write "§AG2.0.4, algebraic-character avatars, and §AG2.0.15, their tensor with compatible data". Citing §AG2.0.4 alone would drop the character-twist preservation.

The other title-named layer citations are valid as they stand, since a layer citation reaches every section. They could be converted in the same way. If they are meant to stay, the description's bullet on AutomorphicGaloisRepresentationsPartII ("cites its sections by main's ids") would say that only the listed citations were re-pointed.

## C02 — Untouched text: README §0.6, Sources line 1109: Skinner's §2.3.1 ends on p. 249, the page where §2.3.2 begins

The line gives "§2.3.1 pp. 247–248, §2.3.2 pp. 248–250". In Documenta Math. 14, §2.3.1 runs from p. 247 to p. 249. Its last paragraph, on p. 249, covers representability and good reduction of `S_K`, `Sh_K` and `A_K`, which §0.6's good-reduction model uses. §2.3.2 begins on p. 249. The line would read "§2.3.1 pp. 247–249, §2.3.2 pp. 249–250"; the range given for §2.3.3, pp. 250–251, is right.

## C03 — Untouched text: `Suggested.lean`, module docstring lines 12–13: the commits it names as pins are not the repository's pins

The docstring names Mathlib `1b1ccf4b…` and Tau Ceti `2fd255d9…`. At this head, `lake-manifest.json` pins Mathlib `9a422c5b…` and Tau Ceti `f98bd9c3…`, and the file elaborates against those. If the sentence said "against the pinned Mathlib and Tau Ceti" without commit hashes, it would stay correct after the next library update.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.1 → §AG2.P.2, Tate-line convention | `η=ε_p`, `K=ℚ_p`, `ϖ=p` | §0.1: degree −1; `ν(p)=ε_p(rec_geom p)·p⁻¹=p⁻¹`. AG2.P.2: Tate label −1, Frobenius `ℓ⁻¹`, `N=0` | agree | none |
| §1.5a → §AG2.P.2, labelled degrees | jump 1, `K=ℚ_ℓ`, `ℓ≥3` | §1.5a: `V` gives `ε_ℓ⁻¹`, degree 1. AG2.P.2: `HT(ε)=−1`, so `ε⁻¹` has label +1 | agree | none |
| §3.13, §0.6 → §AG2.0.4 | `‖·‖` over `ℚ`; trivial `χ` | On `ℝ>0`: `x=x^{−a}`, `a=−1`, HT `{−1}`, `wt=−2`, `r(‖·‖)=ε_l`. §3.13: `ε_ℓ` has `m=1`, degree −1; trivial `m=0` | agree | none |
| §7.1 → §AG2.P.4, predicates and adapters | trivial, cyclotomic, elliptic at good `q` | Both: `X−1`; `X−q_v⁻¹`, label −1. Adapter: `X−q⁻¹↦X−q`; `X²−(a/q)X+1/q↦X²−aX+q` | agree | none |
| §4.7 → §AG2.P.5, member normalization | `Δ` at 2 | `τ(2)=−24`: `X²+24X+2048`; inverse roots `X²+(24/2048)X+1/2048`; labels `{0,11}`, as §7.1's `Δ` Check | agree | none |
| §7.1 character twist → AG2.0 | `Weak`/`Strict` under algebraic-character tensor | AG2.P.4 defers it to AG2.0; §AG2.0.15 proves it from §§AG2.P.4, AG2.0.4 | covered by the layer citation only | C01 |
| §0.6, Skinner §2.3 (sample) | signature, packet, multiplicity, `GL₃` degrees, pages | (2,1) at `τ_{i0}`, (3,0) else (line 281); `π_E⊗η|·|^{1/2}` (372); `d(σ_f)=2` (376); `−a,−b,−(a+b)/2` (443–444) | supported; §2.3.1 ends p. 249 | C02 |
| §0.6 Checks | Satake `α,β`; `a=−2,b=0` | `Sym²π⊗|·|⁻¹`: `qα²,qαβ,qβ²`, det `q³(αβ)³`; `Ad` det 1; degrees 2,0,1 = `Sym²{0,1}` | agree | none |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7), untouched | elaborated type at the pins | `∀ {N} [NeZero N] (f : Newform N 2), Squarefree N → f.χ = 1 → HasNaturalDensity (ordinaryGoodPrimes f) 1` | unchanged; elaborates | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3 | yes, main | finite-coefficient functors, Sen operators, character criterion | untouched item |
| §0.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | yes: `potentiallySemistableWD`, finite descent, Tate label −1 | changed |
| §0.1 | LocalGaloisGroups Layer 5 | yes, main (completed) | roots of unity, cyclotomic orientation | untouched item |
| §0.4 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, main | rings, invariant functors, dimension predicates | untouched item |
| §0.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.2 | yes, main | yes | untouched item |
| §0.4 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | yes: `finiteCoefficientPeriodAPI` | changed |
| §0.4 | RigidAnalyticGeometry Layers 1 and 6 | yes, main | affinoids, G-topologies | untouched item |
| §0.6 | PELModuli §§M1.7, M1.13, M2.8, M2.9, M4.3, M5.5 | yes, main | headings match the uses listed | untouched item |
| §0.6 | EndoscopicTransferAndUnitaryTraceComparison §§13.1–13.4 | yes, main | unitary base change and transfer | untouched item |
| §0.6 | EtaleCohomologyFoundations §§F.4.0–F.4.6, F.5, F.6, F.7 | yes, main | yes | untouched item |
| §0.6 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | yes: `geometricPeriodComparison` on PEL/Kuga models | changed |
| §0.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, main | yes: `r_{l,ι}(χ)` | changed |
| §0.6 | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes, main | Gelbart–Jacquet adjoint lift | untouched item |
| §1.5a | LocalGaloisDeformationRings §1.6 | yes, main | Fontaine–Laffaille condition | untouched item |
| §1.5a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.9, R07.3.12–R07.3.17 | yes, main | tame inertia, safe interval | untouched item |
| §1.5a | ArithmeticGaloisRepresentations §2.3 | yes, main | characters of inertia | untouched item |
| §1.5a | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | yes: `D_cris`, `D_HT` with the `E`-action | changed |
| §3.13 | ClassFieldTheory (Layer 11) | yes, main | global reciprocity | untouched item |
| §3.13 | GlobalNumberFields | yes, main (completed) | ideles, ray class groups, units | untouched item |
| §3.13 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.3 | yes, main | local character criterion | untouched item |
| §3.13 | AutomorphicGaloisRepresentationsPartII AG2.P | yes, main | layer | untouched item |
| §3.13 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, main | yes: avatar, HT `{a_{ι∘τ}}`, geometric `Art` | changed |
| §4.7 | IntegralHeckeAndGaloisDeterminants Layer 1 | yes, main | Cayley–Hamilton reconstruction | untouched item |
| §4.7 | AutomorphicGaloisRepresentationsPartII §AG2.P.5 | yes, main | yes: `hilbertCoefficientPrimeComparison` | changed |
| §4.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3, R07.3.0–R07.3.3, R07.4.13 | yes, main | yes | untouched item |
| §4.7 | AutomorphicGaloisRepresentationsPartII AG2.P (title of §AG2.P.2) | yes, main | yes, as a layer | C01 |
| §4.7 | GL2AutomorphicRepresentationsAndTransfer R17.3, R17.4, §R17.4.13 | yes, main | JL, base change, adjoint lift | untouched item |
| §7.1 | SmallRamificationAndAbelianVarietyBaseCases §§5.0d–5.1 | yes, main | raw carrier in §5.0d; GL₂-type in §5.1 | untouched item |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, main | yes: `Weak`, `Strict`, preservation under raw operations | changed |
| §7.1 | ArithmeticGaloisRepresentations §§1.1, 1.2, 1.5, 1.7, 1.12; Layer 2 | yes, main | yes | untouched item |
| §7.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3 | yes, main | yes | untouched item |
| §7.1 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes, main | §§AG2.0.4 and AG2.0.15 | C01 |
| Layer 7 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, main | yes | changed; AG2.0 absent (C01) |
| Scope and ownership (line 3436) | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, main | yes: predicates and their preservation under §5.0d operations | changed |
| Supplier contracts (line 3831) | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | period API, potentially semistable WD descent, geometric comparison | changed |

- Change: 12 lines in the README (lines 222, 1030, 1128–1129, 1403, 1890, 2077, 3123, 3182, 3348, 3436, 3831), all PartII citations: §AG2.P.2 ×5, §AG2.P.4 ×4, §AG2.P.5 ×1, §AG2.0.4 ×2. There are 8 layers at the base and 8 at the head, and no heading or Lean declaration is removed, added or retitled. The previous report had no finding, small correction or format note.
- Cross-roadmap citations resolved: the 12 changed PartII ids, against PartII on main (identical at this head); 33 further supplier ids in the changed sections' *Needs:* lines, each a heading on main. Of the suppliers this pull request also changes, WeightsInEtaleCohomology keeps its R34 layer ids, and ReductiveGroups Layer 9 is untouched by its change. The two backticked names `Determinant.existsUnique_isCoefficientChange_of_compact` and `Determinant.exists_realization_of_henselian` in §§6.8–6.9 (untouched) are declarations in IntegralHeckeAndGaloisDeterminants' `Suggested.lean` on main, not in the pinned libraries.
- Source locators: Skinner (Documenta Math. 14, publisher's open text) §§2.3.1–2.3.3, read at Skinner lines 250–457. Six claims of §0.6 and its three page ranges were checked; one page slip (C02).
- Dependency check: `depcheck: 35 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line. PartII precedes this roadmap in the merge order and cites nothing of it.
- Automatic checks: all passed (one note of form on `import Mathlib`). `lake env lean` on `Suggested.lean`: exit 0, the only warning `declaration uses sorry` (line 89). Declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): `NumberField.Set.HasNaturalDensity` (TauCeti/NumberTheory/ArithmeticDirichletSeries/NaturalDensity.lean), `HeckeRing.GL2.Newform` (…/ModularForms/Newforms/Newform.lean), `TauCeti.CoefficientField` (…/Newforms/Fields.lean).
- Pull request text: the pull request changes 87 READMEs against main, as its description says. None of the changes lies outside `TauCetiRoadmap/`, and each lies in one of its own folders. The bullet on AutomorphicGaloisRepresentationsPartII and the sentence on citations were read against this folder (C01). #5417, which also changes this roadmap, merges cleanly with this pull request.
- The padding probe and the downstream-use check were not repeated, because no statement and no Lean declaration changed.

Overlap check: read QuaternionicModularForms, PadicFamilies and ClassicalSerreModularity (on main). The change re-points citations of AutomorphicGaloisRepresentationsPartII only, so nothing new is shared. Owners of the cited interfaces: period, descent and compatibility predicates, AutomorphicGaloisRepresentationsPartII §§AG2.P.2, AG2.P.4, AG2.P.5, AG2.0.4; raw compatible-system carrier, SmallRamificationAndAbelianVarietyBaseCases §5.0d; both cited, not restated. In untouched text, §§0.2a–0.2f here and QuaternionicModularForms both state the analytic quaternionic forms, the compact `U_P` and classicality (see the last section).

Source independence: changed passages only: 1 passage compared with 1 source (§0.6 against Skinner §§2.3.1–2.3.3), with no run of shared wording beyond what the formulas force. The 12 changed lines hold only another roadmap's section ids and titles. Largest share by count of mentions: Carayol (91; Skinner 66). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap's targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence and compatibility away from ℓ), Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ), and Skinner 2009 (remaining cases). Based on the README's summary and sources, and on Skinner's text.

## Not verifiable

- Blasius–Rogawski (Prop. 4.1.2, Lemma 4.2.1, Thm. 3.3.1) and Blasius §§4.1–4.6, cited in §0.6 "as used there" by Skinner, were not opened; untouched text.
- The description's tree-wide counts (unresolved citations 3188 → 3142, 446 unresolved and 2 cycles after merging main) were not recomputed; they state nothing about this folder.

## Source issues

- none

## For the human reviewers

- Ownership, untouched text: README §§0.2a–0.2f and QuaternionicModularForms (on main) state the same analytic quaternionic forms, compact `U_p`, Fredholm series and classicality. Its consumer list names this roadmap's §0.3 (its README line 1954). This change touches neither.
