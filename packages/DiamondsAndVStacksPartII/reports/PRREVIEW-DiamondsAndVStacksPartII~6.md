# Review of DiamondsAndVStacksPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The only change is in D10.1's *Needs:* line, which now cites AdicCoefficientsAndComparisons §L1.3 instead of the whole layer L1. That section, which this pull request numbers, is the mixed-characteristic scheme v-sheaf that D10.1 compares its analytic functor with. Its hypotheses cover D10.1's case and its values agree with D10.1's on the test schemes, so there is no finding. One small correction concerns the description, which says prose citations of a single section were repointed, while D10.1's prose still cites L1. Three remarks on untouched text are listed for a separate pull request (one small correction, two format notes). Nothing new is left for a human beyond the licence and scope notes below.

## C01 — The description says prose citations of a single section now name it, but D10.1's prose still cites the layer

The description says: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". In this folder only the *Needs:* line was repointed. Three sentences of D10.1 (the Construction, line 941; the paragraph after it, line 943; the second API bullet, line 950) and the AdicCoefficientsAndComparisons contract (line 1834) still read "AdicCoefficientsAndComparisons L1, *mixed-characteristic-scheme-diamond*". That object is the subject of the single section §L1.3. The layer citation is still true, so no statement is affected. The text just does not match what the description says it does.

Either sentence could be made true. The description could add: "prose citations that pair a layer with a section's slug, such as D10.1's citation of AdicCoefficientsAndComparisons L1, stay layer citations". Or the four lines could read "AdicCoefficientsAndComparisons §L1.3 (*mixed-characteristic-scheme-diamond*)", as the *Needs:* line now does.

## C02 — Untouched text: README.md, supplier contracts (lines 1794–1818) and the *Needs:* lines citing them: seven supplier gaps inherited from `main` stay declared

`gap:strict-henselization-g-ring`, `gap:mixed-characteristic-weak-normality`, `gap:finite-geometric-fibre-radiciality` and `gap:absolute-weak-normality-formal` (SchemeAndStackFoundations §§0.21, 0.26), `gap:completed-residue-fields-general-universal-homeomorphisms` and `gap:pseudorigid-jacobson-flatness` (AdicSpacesPartII R0.18, R0.9), and `gap:finite-ideal-formal-schemes` (AdicSpacesPartIII F0.3/R2.3) remain as "must provide" contracts. This change introduces none of them. For each, the repair is to state it in its supplier as a new section at the end of the layer named and cite it, or to state it in this roadmap if it is special to it.

## N01 — Untouched text: README.md, Layer D7 Dependencies (line 275): the list omits AdicSpacesPartII R0.18, which D7.1 (line 62) and D7.3's *Needs:* (line 103) cite.

## N02 — Untouched text: README.md, D11.15 (line 1656): the *Needs:* line omits D11.8, which the proof sketch (line 1652) invokes for Huber's density theorem.

## Verified sound

**Earlier remarks.** The previous review, of the folder at another pull request's head, had no finding. Status of its remarks at this head:

- C01 (R0.21's carrier): repaired on `main`. D7.2's sketch (line 83) and the contract (line 1810) now say "affinoid charts … locally affinoid pre-adic spaces".
- C02 (F0.11 missing from D9.7 and D11.4): repaired. Both *Needs:* lines (764, 1335) list AdicSpacesPartIII F0.11.
- C03 (D11.21's Check): repaired. It now reads "the open-disc tubes of D11.12 at closed points".
- C04 (inherited gaps): not repaired; repeated as C02.
- N01 and N02: not repaired; repeated as N01 and N02.

All of these lie in untouched text.

**Adversarial pass** (statement | instances | values on each side | result | change).

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| D10.1 *Needs:* → §L1.3, base | X = Spec O, O = ℤ_p | §L1.3 Check: Spd(O,O); D10.1: marked untilts with O-map O → R♯ give Spd ℤ_p | agree | none |
| D10.1 → §L1.3, residue point | X = Spec k, k residue field of O | O ↠ k, so every O-map k → R♯ lands in R♯⁺: Spd(k,k) both sides; char-p Spd(k,k⁺) differs once k⁺ ≠ k | agree | none |
| D10.1 → §L1.3, affine line | X = A¹_O | §L1.3: covered by relative balls R⟨T⟩; D10.1 Check: relative adic affine line over Spa O | agree | none |
| D10.1 → §L1.3, domains | O = 𝔽_p[[t]]; X = Spec O[T₁,T₂,…] | 𝔽_p[[t]] is in §L1.3's class (complete DVR, perfect residue field) but not D10.1's (flat over ℤ_p); infinite type is outside §L1.3, and D10.1 claims agreement only on locally finite type | §L1.3 covers D10.1's use | none |
| D10.1 locator | AGLR §2.2 | Def 2.10 printed p. 10 (AGLR line 598); Lemma 2.11 p. 11 (line 627); mono, open-immersion and proper claims p. 11 (lines 630–638) | matches | none |
| D8.7 (sample) | Y = Spd ℚ_p; Y = Spd 𝔽_p = * | quasiseparated diamond: reduction ∅; * is not a diamond, reduction Spec 𝔽_p; GLE Prop. 3.19 p. 25 (line 1273), proof p. 26 | holds; hypothesis needed | none |
| D11.6 (sample) | formal disc Spd ℤ_p⟨T⟩ | Gauss point ↦ generic point of A¹_𝔽_p; a ∈ ℤ_p ↦ ā; image A¹, closed; GLE Thm 4.40 (1)–(2), p. 35 (line 1730) | holds | none |
| D9.1 headline (unchanged) | (ℚ_p, ℤ_p) | Spa has one point v_p; sp(v_p) = pℤ_p; reduction set = primes ⊇ pℤ_p = {pℤ_p}; sp bijective | elaborated type equals D9.1 | none |

**Supplier citations of the changed section.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D10.1 | AdicCoefficientsAndComparisons §L1.3 | yes, at this head (numbered by this pull request; text unchanged from main's `L1/mixed-characteristic-scheme-diamond`) | yes: X◇ on locally finite-type O-schemes by untilts over Spa(O,O) and maps to X | changed item; supplier is earlier in the merge order (115 < 143) |
| D10.1 | DiamondsAndVStacks D6.6 | yes, on main | yes: pre-adic diamondification | unchanged |
| D10.1 | AdicSpacesPartIII F0.5 | yes, on main | yes: formal completion of a locally noetherian scheme (π-adic X̂) | unchanged |
| D10.1 | AdicSpacesPartII R1 | yes (R1.2, Huber's fibre product) | yes: relative analytification | unchanged |
| D10.1 | DiamondsAndVStacks D2.7, D2.8 | yes, on main | yes: v-descent of O, O⁺ | unchanged |
| D10.1 | PerfectoidSpaces P1 | yes, on main | yes: marked untilts | unchanged |
| D10.1 | Mathlib `AlgebraicGeometry.ext_of_isDominant_of_isSeparated` | yes, `Mathlib/AlgebraicGeometry/Morphisms/Separated.lean` | yes: reduced source, dominant ι, separated target | unchanged |

- Record: the merge-base README and the head have the same headings; no layer, item or tag is removed or retitled. `Suggested.lean` is identical to the merge base. Other supplier ids this README cites in folders this pull request also changes all resolve at this head: GeometricSatakeAndFusion §§0.30, 0.32, 4.17, 4.18; PrismaticCohomology §2.0; HeckeStacksAndLocalShtukas HS2.16.
- Source locators checked: 3 (AGLR Def. 2.10 and Lemma 2.11 with the following paragraphs; GLE Prop. 3.19 and proof; GLE Thm. 4.40). D10.1 is the sampled target in the changed section; D8.7 and D11.6 lie outside the change and were checked anyway. The other sample entries ("Definition", "Construction", "Theorem") name no section in the change.
- Library declarations opened at the pins: 1 (`AlgebraicGeometry.ext_of_isDominant_of_isSeparated`). Cross-roadmap citations resolved: 11 (the six D10.1 suppliers and the five co-changed ids above).
- Automatic checks: all passed. The one note, a bare `import Mathlib`, is a point of form and is not raised. Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on a copy of `Suggested.lean` with `#check @reductionSpectrum` and `#check @exists_tate_specialization`. The only warning is the theorem's `sorry`. Both elaborated types agree with D9.1, and there is no `variable` block. The file is unchanged, so no padding probe was run. The downstream-use check is for full reviews and was not repeated.
- Pull request text: read against this folder's change; see C01. Pull request #5417 also changes this folder, and the two merge cleanly. No id this README cites is dropped by an open pull request.

Overlap check: read DiamondSixOperations, DiamondsAndVStacks, GeometricSatakeAndFusionPartII (on main). The only object the changed line touches is the analytic v-sheaf of a locally finite-type O-scheme. AdicCoefficientsAndComparisons §L1.3 owns it and it is cited. Pre-adic diamondification is owned by DiamondsAndVStacks D6.6 and cited. GeometricSatakeAndFusionPartII consumes D10.12 and D10.15 from this roadmap. Nothing else is shared.

Source independence: changed passages only. 2 passages (D10.1's *Needs:* line, and D10.1's Construction as the line's context) were compared with 1 source (AGLR §2.2, Def. 2.10 to Lemma 2.11). Nothing is shared beyond the forced formulas {|g| ≠ 0} and {|g| = 1}. Largest share: GLE, 52 of 74 locator paragraphs. The diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers D10–D11 state the integral-model and specialization theorems of Gleason (GLE, 2020) and Anschütz–Gleason–Lourenço–Richarz (AGLR, 2022). Kisin–Pappas–Zhou (KPZ, 2024) use them for local models, and Gleason–Lim–Xu (GLX, 2022) for connected components of affine Deligne–Lusztig varieties. D10.1 is AGLR §2.2. This rests on the README Summary and AGLR §2.2.

## Not verifiable

- none: every source the changed section cites was read.

## Source issues

- none

## For the human reviewers

- Licence: LOU17 (arXiv:1711.06903) and BHA17 (lecture notes on the author's page) are cited from open copies with no journal reference recorded (`README.md`, References). This pull request does not change them.
- Scope: GLE, the source with the largest share of the locators (52 of 74), is cited as an arXiv preprint (2012.05483v4) without a journal reference.
