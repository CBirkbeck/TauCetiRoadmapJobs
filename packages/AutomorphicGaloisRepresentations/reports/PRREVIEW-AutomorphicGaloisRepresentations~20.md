# Review of AutomorphicGaloisRepresentations (pull request #4629 at 6355df4)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `0c812c7`, and a reading of the pull request's title and description against this head. The change completes the re-pointing the previous review asked for: §4.7's *Needs:* now cites AutomorphicGaloisRepresentationsPartII §AG2.P.2, and §7.1's *Needs:* and Layer 7's Dependencies cite §AG2.0.4 and §AG2.0.15; each section exists on main and states what is used, and the description's entry for this roadmap agrees with the head item by item. No finding; two small corrections carried from the previous review, both in untouched text, and no format note; none blocking. One ownership question in untouched text stays with the human reviewers.

## C01 — Untouched text: README §0.6, Sources line 1109: Skinner's §2.3.1 ends on p. 249, where §2.3.2 begins

The line gives "§2.3.1 pp. 247–248, §2.3.2 pp. 248–250". In Documenta Math. 14 the heading of §2.3.1 is on p. 247 and that of §2.3.2 on p. 249, after the paragraph on representability and good reduction of the integral models that §0.6's good-reduction model uses; §2.3.3 opens on p. 250. The line would read "§2.3.1 pp. 247–249, §2.3.2 pp. 249–250"; the range for §2.3.3, pp. 250–251, is right.

## C02 — Untouched text: `Suggested.lean`, module docstring lines 12–13: the commits it names as pins are not the repository's pins

The docstring names Mathlib `1b1ccf4b…` and Tau Ceti `2fd255d9…`. At this head `lake-manifest.json` pins Mathlib `9a422c5b…` and Tau Ceti `f98bd9c3…`, and the file elaborates against those. "Against the pinned Mathlib and Tau Ceti", without hashes, would stay correct after the next library update.

## Previous findings

The previous review, of `0c812c7`, had no finding (no R-numbered point); its three small corrections are accounted for here.

- C01 (previous) — repaired: §4.7 *Needs:* reads `AutomorphicGaloisRepresentationsPartII:§AG2.P.2, Finite-coefficient periods, descent and geometric comparison`; §7.1 and Layer 7's Dependencies read "§AG2.0.4, algebraic-character avatars, and §AG2.0.15, their tensor with compatible data". The repair introduces no new problem.
- C02 (previous) — not repaired: line 1109 still reads "§2.3.1 pp. 247–248, §2.3.2 pp. 248–250"; untouched text, written again as C01.
- C03 (previous) — not repaired: the docstring still reads "The pins are Mathlib 1b1ccf4b… and Tau Ceti 2fd255d9…"; untouched text, written again as C02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.1 character twist → §AG2.0.15 (tensor of compatible data with an algebraic-character family) | cyclotomic twist of the `Δ` family at `v=2`; trivial character | `Δ`: `X²+24X+2048`, labels `{0,11}`; `ε` at geometric Frobenius `X−2⁻¹`, label −1; tensor `X²+12X+512` (sum −12, product 512), labels `{−1,10}`. Trivial: unchanged | §AG2.0.15 proves `Weak`/`Strict` preserved from §§AG2.P.4, AG2.0.4; covers §7.1's use | none |
| §7.1 → §AG2.0.4, convention of the avatar | `‖·‖` over `ℚ` | AG2.0.4: `a=−1`, `r(‖·‖)=ε_l`, `HT={−1}`. §7.1 Check: cyclotomic family `P_v=X−q_v⁻¹`, degree −1 | agree | none |
| §4.7 → §AG2.P.2, second PartII item | title against heading; trivial line | Heading on main: "AG2.P.2 Finite-coefficient periods, descent and geometric comparison", word for word; Tate label −1, `HT(ε)=−1` on both sides | agree | none |
| §4.7 → §AG2.P.5 (unchanged item on the changed line) | conclusions on each side | Both: de Rham, spherical crystalline, Iwahori semistable; §4.7 says the full WD identification is additional | agree | none |
| §0.6 Sources, Skinner §§2.3.1–2.3.3 | printed pages of the three headings | §2.3.1 p. 247 (Skinner line 261); §2.3.2 p. 249 (line 361); §2.3.3 p. 250 (line 417); printed page = marker + 240 | one page slip | C01 |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7, sample; untouched) | elaboration at the pins | elaborates; the only warning is `declaration uses sorry` at line 89 | unchanged | none |

The rows for untouched statements stand as in the previous review, of `0c812c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.7 | IntegralHeckeAndGaloisDeterminants Layer 1 | yes, main (completed) | characteristic-zero reconstruction | untouched item |
| §4.7 | AutomorphicGaloisRepresentationsPartII §AG2.P.5 | yes, main | yes: `hilbertCoefficientPrimeComparison` | untouched item |
| §4.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3, R07.3.0–R07.3.3, R07.4.13 | yes, main | yes | untouched item |
| §4.7 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes, main | yes: period API, `D_pst` descent, geometric comparison | changed |
| §4.7 | GL2AutomorphicRepresentationsAndTransfer R17.3, R17.4, §R17.4.13 | yes, main | Jacquet–Langlands, base change, adjoint lift | untouched item |
| §7.1 | SmallRamificationAndAbelianVarietyBaseCases §§5.0d–5.1 | yes, main | raw carrier, operations, adapters, marked transports | untouched item |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, main | yes: `Weak`, `Strict`, preservation under raw operations | untouched item |
| §7.1 | ArithmeticGaloisRepresentations §§1.1, 1.2, 1.5, 1.7, 1.12; Layer 2 | yes, main | yes | untouched item |
| §7.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3 | yes, main | labelled period functors | untouched item |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, main | yes: `r_{l,ι}(χ)`, `HT_τ={a_{ι∘τ}}` | changed |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.15 | yes, main | yes: `Weak` and `Strict` under tensor with an algebraic-character system | changed |
| Layer 7 Dependencies | AutomorphicGaloisRepresentationsPartII §§AG2.P.4, AG2.0.4, AG2.0.15 | yes, main | yes, as above | changed |
| Layer 7 Dependencies | SmallRamificationAndAbelianVarietyBaseCases §§5.0d–5.1; ArithmeticGaloisRepresentations Layers 2, 4, 5; FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.3 | yes, main | layer citations | untouched items |

- Change since `0c812c7`: 4 README lines (2077, 3184–3185, 3348), all citations of AutomorphicGaloisRepresentationsPartII; no heading, layer, statement or Lean declaration is added, removed or retitled.
- Cross-roadmap citations resolved: §§AG2.P.2, AG2.P.4, AG2.P.5, AG2.0.4 and AG2.0.15 read in PartII's README, which is the same at this head as on main; §AG2.0.15's own *Needs:* names §§AG2.P.4, AG2.0.4 and SmallRamificationAndAbelianVarietyBaseCases §5.0d and nothing of this roadmap, so no cycle. The 21 other supplier ids of the two changed sections were found as headings on main.
- Source locators: Skinner (Documenta Math. 14) headings of §§2.3.1–2.3.3 and §2.4.2 re-read for C01. The seeded sample: none of its fifteen targets lies in the changed lines; §0.6 is touched only by C01 and §7.7's Lean statement was re-elaborated.
- Dependency check: `depcheck: 28 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note of form on `import Mathlib`). `lake env lean` on `Suggested.lean`: exit 0, the only warning `declaration uses sorry` at line 89. Pins: Mathlib `9a422c5`, Tau Ceti `f98bd9c`.
- Pull request text: the entry for this roadmap was checked clause by clause against the 28-line diff from main. The *Needs:* paragraphs of §§0.1, 0.4, 0.6, 1.5a, 3.13, 4.7 and 7.1, §7.1's source line, Layer 7's Dependencies, one scope paragraph and one supplier contract are exactly the changed places; the five section ids named are the five cited; the layer citations it says remain (§§3.10–3.12, 3.14–3.16, 4.5, 4.8, 4.9, 4.13 and the contracts under "From AutomorphicGaloisRepresentationsPartII") are there. "No layer is divided" holds (0 headings changed). Against main the pull request changes 87 READMEs (91 files), as it says. No sentence about this folder is contradicted and no change to it is unstated.
- The padding probe and the downstream-use check were not repeated: no statement and no Lean declaration changed.

Overlap check: read QuaternionicModularForms, PadicFamilies and ClassicalSerreModularity (on main). The change re-points citations of AutomorphicGaloisRepresentationsPartII only, so nothing new is shared. Owners of the cited interfaces: periods, descent, compatibility predicates, members and the character tensor, AutomorphicGaloisRepresentationsPartII §§AG2.P.2, AG2.P.4, AG2.P.5, AG2.0.4, AG2.0.15; raw compatible-system carrier, SmallRamificationAndAbelianVarietyBaseCases §5.0d; both cited, not restated. In untouched text, §§0.2a–0.2f here and QuaternionicModularForms both state the analytic quaternionic forms, the compact `U_P` and classicality (last section). The one other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only: the 4 changed lines hold only another roadmap's section ids and short descriptions of them, compared with the headings of that roadmap; no source wording is involved. Largest share by count of mentions, as in the previous review: Carayol (91; Skinner 66). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the roadmap's targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence, compatibility away from ℓ), Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ), Skinner 2009 (remaining cases). Rests on the README's summary and sources and on Skinner's text.

## Not verifiable

- Kisin, Proposition 5.14 and Corollary 5.15 (§0.4, untouched Sources line): the author's file at the cited address is a DVI the sources service does not read, and the published version is paywalled; as in the previous review.
- The description's tree-wide counts (48 unsectioned layers → 0; unresolved citations 3188 → 3142; 446 unresolved and 2 cycles after merging main) were not recomputed; they state nothing about this folder.
- The description's shared-folder list beyond the first ten entries was not read: the copy given for this review is cut there.

## Source issues

- none

## For the human reviewers

- Ownership, untouched text: README §§0.2a–0.2f and QuaternionicModularForms (on main) state the same analytic quaternionic forms, compact `U_p`, Fredholm series and classicality; that roadmap's consumer list names this roadmap's §0.3. This change touches neither.
