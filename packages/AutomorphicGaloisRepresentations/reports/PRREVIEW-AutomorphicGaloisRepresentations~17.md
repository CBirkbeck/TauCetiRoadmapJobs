# Review of AutomorphicGaloisRepresentations (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `66d1f26`. The folder is identical to the one read at the previous head, so the twelve changed lines were checked again against their targets: each re-points a citation of AutomorphicGaloisRepresentationsPartII from layer AG2.P or AG2.0 to §AG2.P.2, §AG2.P.4, §AG2.P.5 or §AG2.0.4, and each of those sections exists on main, is untouched by this pull request, and states what the citing passage uses with the same Hodge-sign and Frobenius conventions. No layer, statement or Lean declaration changes, the dependency check is clean, and `Suggested.lean` elaborates with only the `sorry` warning. Accepted, with three small corrections and no format notes, none blocking: the three of the previous review stand unrepaired (C01 on the incomplete re-pointing; C02 and C03 on untouched text). One ownership question in untouched text is left for the human reviewers.

## C01 — The re-pointing to PartII sections is partial, including inside the changed *Needs:* paragraphs of §4.7 and §7.1

A worker who takes §4.7 or §7.1 still sees a dependency on a whole PartII layer where one or two sections are meant, which is what the change sets out to remove. In §4.7's *Needs:* (line 2077) the first PartII item now reads `§AG2.P.5`, but later in the same line `AutomorphicGaloisRepresentationsPartII:AG2.P, Finite-coefficient periods, descent and geometric comparison` still cites the layer by the title of §AG2.P.2. In §7.1's *Needs:* (lines 3182–3185) `§AG2.P.4` is new while "AG2.0, algebraic-character avatars" stays, although §0.6 (line 1129) changes the same phrase to `§AG2.0.4`. There the layer citation stands for two sections: §AG2.0.4 (the character `r_{l,ι}(χ)`) and §AG2.0.15, which proves preservation of `Weak` and `Strict` under tensor with an algebraic-character family; §AG2.P.4 itself leaves that preservation to AG2.0, and §7.1 uses it for its character twists. Layer 7's Dependencies (line 3348) now names `§AG2.P.4` and nothing of AG2.0. Elsewhere, *Needs:* items in §§3.10–3.12, 3.14–3.16, 4.5, 4.8, 4.9 and 4.13, and the subsection “From AutomorphicGaloisRepresentationsPartII” of the supplier contracts, still cite the titles of §§AG2.0.4, AG2.P.2, AG2.P.4 or AG2.P.5 as layers.

The smallest repair: in §4.7 write `§AG2.P.2` for the second PartII item; in §7.1 and Layer 7's Dependencies write "§AG2.0.4, algebraic-character avatars, and §AG2.0.15, their tensor with compatible data" (§AG2.0.4 alone would drop the character-twist preservation). The other title-named layer citations are valid as they stand, since a layer citation reaches every section; they could be converted the same way. If they are meant to stay, the description's sentence "Citations elsewhere that name a single section's title or object now name that section" would say that in this roadmap only the listed ones were re-pointed.

## C02 — Untouched text: README §0.6, Sources line 1109: Skinner's §2.3.1 ends on p. 249, where §2.3.2 begins

The line gives "§2.3.1 pp. 247–248, §2.3.2 pp. 248–250". In Documenta Math. 14, §2.3.1 runs from p. 247 into p. 249: its last paragraph, on representability and good reduction of the integral models, which §0.6's good-reduction model uses, is at the top of p. 249, and the heading of §2.3.2 follows on that page. The line would read "§2.3.1 pp. 247–249, §2.3.2 pp. 249–250"; the range for §2.3.3, pp. 250–251, is right.

## C03 — Untouched text: `Suggested.lean`, module docstring lines 12–13: the commits it names as pins are not the repository's pins

The docstring names Mathlib `1b1ccf4b…` and Tau Ceti `2fd255d9…`. At this head `lake-manifest.json` pins Mathlib `9a422c5b…` and Tau Ceti `f98bd9c3…`, and the file elaborates against those. "Against the pinned Mathlib and Tau Ceti", without hashes, would stay correct after the next library update.

## Verified sound

Earlier remarks: the previous review had no finding. Its C01 ("The re-pointing to PartII sections is partial…", §4.7 line 2077: `AutomorphicGaloisRepresentationsPartII:AG2.P, Finite-coefficient periods, descent and geometric comparison`) is not repaired; C02 (line 1109 "§2.3.1 pp. 247–248, §2.3.2 pp. 248–250") and C03 (docstring "The pins are Mathlib 1b1ccf4b…") are not repaired and lie in untouched text. The folder has no change since the head that review read; this pull request's newer commits touch AdicCoefficientsAndComparisons and EllipticCurveModularityTotallyReal only.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.1 → §AG2.P.2, Tate-line convention | `η=ε_p`, `K=ℚ_p`, `ϖ=p` | §0.1: degree −1, WD value `q_K⁻¹=p⁻¹`. AG2.P.2 Check: Tate label −1, Frobenius `ℓ⁻¹`, `N=0` | agree | none |
| §1.5a → §AG2.P.2, labelled degrees | jump 1, `K=ℚ_ℓ`, `ℓ≥3` | §1.5a: `ε_ℓ⁻¹` degree 1, `ε_ℓ` degree −1. AG2.P.2: `HT(ε)=−1`, so `ε⁻¹` has +1 | agree | none |
| §0.4 (sample) → §AG2.P.2; Skinner footnote 9 | trivial line; `G_{F_v}` version | `Y=1,Q=1`, period 1. Skinner p. 254 fn. 9: `φ^{f_v}`, `P=XQ`, constant term of `Q` not a zero-divisor (Skinner lines 600–606) | supported; Kisin 5.14–5.15 unread | none |
| §3.13, §0.6 → §AG2.0.4 | `‖·‖` over `ℚ`; trivial `χ` | AG2.0.4: `a=−1`, HT `{−1}`, wt −2, `r(‖·‖)=ε_l`. §3.13: `ε_ℓ^m` has degree `−m`; `m=1` gives −1, `m=0` gives 0 | agree | none |
| §7.1 → §AG2.P.4, predicates and adapters | trivial, cyclotomic, degree-2 at good `v` | Both: `X−1`; `X−q_v⁻¹`, label −1. Adapter `X^nP(1/X)/P(0)`: `X−q⁻¹↦X−q`; `X²−aX+q ↦ X²−(a/q)X+1/q` | agree | none |
| §4.7 → §AG2.P.5, `hilbertCoefficientPrimeComparison` | conclusions listed on each side; `Δ` at 2 | Both: de Rham, spherical crystalline, Iwahori semistable. `τ(2)=−24`: `X²+24X+2048`, labels `{0,11}` | agree | none |
| §7.1 character twist → AG2.0 | where `Weak`/`Strict` under character tensor is proved | AG2.P.4 defers it to AG2.0; §AG2.0.15 proves it from §§AG2.P.4, AG2.0.4 | covered by the layer citation only | C01 |
| §0.6 Sources, Skinner §§2.3.1–2.3.3 | printed pages of the three headings | §2.3.1 p. 247 (line 261) to p. 249 (line 351); §2.3.2 p. 249 (line 361); §2.3.3 p. 250 (line 417) to p. 251 | one page slip | C02 |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7, sample; untouched) | elaborated type at the pins | `∀ {N} [NeZero N] (f : Newform N 2), Squarefree N → f.χ = 1 → HasNaturalDensity (ordinaryGoodPrimes f) 1` | unchanged; elaborates | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3 | yes, main | finite-coefficient functors, character criterion | untouched item |
| §0.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | yes: `potentiallySemistableWD`, finite descent, Tate label −1 | changed |
| §0.1 | LocalGaloisGroups Layer 5 | yes, main (completed) | cyclotomic orientation | untouched item |
| §0.4 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, main | rings, invariant functors, dimension predicates | untouched item |
| §0.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.2 | yes, main | yes | untouched item |
| §0.4 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | yes: `finiteCoefficientPeriodAPI` | changed |
| §0.4 | RigidAnalyticGeometry Layers 1 and 6 | yes, main | affinoids, G-topologies | untouched item |
| §0.6 | PELModuli §§M1.7, M1.13, M2.8, M2.9, M4.3, M5.5 | yes, main | as listed in the item | untouched item |
| §0.6 | EndoscopicTransferAndUnitaryTraceComparison §§13.1–13.4 | yes, main | unitary base change and transfer | untouched item |
| §0.6 | EtaleCohomologyFoundations §§F.4.0–F.4.6, F.5, F.6, F.7 | yes, main | yes | untouched item |
| §0.6 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | yes: `geometricPeriodComparison` on PEL/Kuga models | changed |
| §0.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, main | yes: `r_{l,ι}(χ)` | changed |
| §0.6 | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes, main | adjoint lift | untouched item |
| §1.5a | LocalGaloisDeformationRings §1.6 | yes, main | Fontaine–Laffaille condition | untouched item |
| §1.5a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.9, R07.3.12–R07.3.17 | yes, main | tame inertia, safe interval | untouched item |
| §1.5a | ArithmeticGaloisRepresentations §2.3 | yes, main | characters of inertia | untouched item |
| §1.5a | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | yes: periods with the `E`-action | changed |
| §3.13 | ClassFieldTheory; GlobalNumberFields | yes, main | reciprocity; ideles, ray class groups, units | untouched items |
| §3.13 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.3 | yes, main | local character criterion | untouched item |
| §3.13 | AutomorphicGaloisRepresentationsPartII AG2.P | yes, main | layer | untouched item |
| §3.13 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, main | yes: avatar, HT `{a_{ι∘τ}}`, geometric `Art` | changed |
| §4.7 | IntegralHeckeAndGaloisDeterminants Layer 1 | yes, main | characteristic-zero reconstruction | untouched item |
| §4.7 | AutomorphicGaloisRepresentationsPartII §AG2.P.5 | yes, main | yes: `hilbertCoefficientPrimeComparison` | changed |
| §4.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3, R07.3.0–R07.3.3, R07.4.13 | yes, main | yes | untouched item |
| §4.7 | AutomorphicGaloisRepresentationsPartII AG2.P (title of §AG2.P.2) | yes, main | yes, as a layer | C01 |
| §4.7 | GL2AutomorphicRepresentationsAndTransfer R17.3, R17.4, §R17.4.13 | yes, main | JL, base change, adjoint lift | untouched item |
| §7.1 | SmallRamificationAndAbelianVarietyBaseCases §§5.0d–5.1 | yes, main | raw carrier, operations, adapters | untouched item |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, main | yes: `Weak`, `Strict`, preservation under raw operations | changed |
| §7.1 | ArithmeticGaloisRepresentations §§1.1, 1.2, 1.5, 1.7, 1.12; Layer 2 | yes, main | yes | untouched item |
| §7.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3 | yes, main | yes | untouched item |
| §7.1 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes, main | §§AG2.0.4 and AG2.0.15 | C01 |
| Layer 7 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, main | yes | changed; AG2.0 absent (C01) |
| Scope and ownership (line 3436) | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, main | yes: predicates and preservation | changed |
| Supplier contracts (line 3831) | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | period API, WD descent, geometric comparison | changed |

- Change: 12 README lines (222, 1030, 1128–1129, 1403, 1890, 2077, 3123, 3182, 3348, 3436, 3831), all PartII citations: §AG2.P.2 ×5, §AG2.P.4 ×4, §AG2.P.5 ×1, §AG2.0.4 ×2. No heading, layer or Lean declaration is removed, added or retitled.
- Cross-roadmap citations resolved: the 5 PartII headings (§§AG2.P.2, AG2.P.4, AG2.P.5, AG2.0.4, AG2.0.15) read in full in PartII's README, which this pull request does not change against main; the other supplier ids of the changed sections' *Needs:* lines as headings on main. The two backticked names of §§6.8–6.9 that the pinned libraries lack (`Determinant.existsUnique_isCoefficientChange_of_compact`, `Determinant.exists_realization_of_henselian`) are IntegralHeckeAndGaloisDeterminants' own declarations on main; untouched text.
- Source locators: Skinner (Documenta Math. 14) read at Skinner lines 250–460 and 504–612: the three section ranges of §0.6 (one slip, C02) and §0.4's "§2.4.2 pp. 253–255, footnote 9" (footnote 9 is on p. 254; §2.4.2 itself opens on p. 252).
- Seeded sample: of its fifteen targets only §0.4 lies in changed text (row above); §7.7's Lean statement was re-elaborated; the others are untouched and unaffected.
- Dependency check: `depcheck: 35 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line. PartII stands directly before this roadmap in the merge order and its README does not cite it.
- Automatic checks: all passed (one note of form on `import Mathlib`). `lake env lean` on `Suggested.lean`: exit 0, the only warning `declaration uses sorry` at line 89. Pins: Mathlib `9a422c5`, Tau Ceti `f98bd9c`.
- Pull request text: against main the pull request changes 87 READMEs, as it says, all under `TauCetiRoadmap/` and each in one of its own folders. Its sentences on AutomorphicGaloisRepresentationsPartII and on citations were read against this folder (C01). The other open pull request that changes this roadmap merges cleanly with this one, and the description's shared-folder list names it.
- The padding probe and the downstream-use check were not repeated: no statement and no Lean declaration changed.

Overlap check: read QuaternionicModularForms, PadicFamilies and ClassicalSerreModularity (on main). The change re-points citations of AutomorphicGaloisRepresentationsPartII only, so nothing new is shared. Owners of the cited interfaces: periods, descent, compatibility predicates and members, AutomorphicGaloisRepresentationsPartII §§AG2.P.2, AG2.P.4, AG2.P.5, AG2.0.4; raw compatible-system carrier, SmallRamificationAndAbelianVarietyBaseCases §5.0d; both cited, not restated. In untouched text, §§0.2a–0.2f here and QuaternionicModularForms both state the analytic quaternionic forms, the compact `U_P` and classicality (last section).

Source independence: changed passages only: 2 passages compared with 1 source (§0.4 and §0.6 against Skinner §2.4.2 and §§2.3.1–2.3.3), no shared run of wording beyond what the formulas force; the 12 changed lines hold only another roadmap's section ids and titles. Largest share by count of mentions: Carayol (91; Skinner 66). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap's targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence, compatibility away from ℓ), Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ), Skinner 2009 (remaining cases). Rests on the README's summary and sources and on Skinner's text.

## Not verifiable

- Kisin, Proposition 5.14 and Corollary 5.15 (§0.4, untouched Sources line): the author's file at the cited address is a DVI the sources service does not read, and the published version (Invent. Math. 153) is paywalled. Only Skinner's use of them (p. 254 and footnote 9) was read.
- Blasius–Rogawski and Blasius, cited in §0.6 "as used there" by Skinner, were not opened; untouched text.
- The description's tree-wide counts (unresolved citations 3188 → 3142; 446 unresolved and 2 cycles after merging main) were not recomputed; they state nothing about this folder.

## Source issues

- none

## For the human reviewers

- Ownership, untouched text: README §§0.2a–0.2f and QuaternionicModularForms (on main) state the same analytic quaternionic forms, compact `U_p`, Fredholm series and classicality; that roadmap's consumer list names this roadmap's §0.3. This change touches neither.
