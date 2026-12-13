# Review of DiamondsAndVStacksPartII (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The only change is in D10.1's *Needs:* line, which now cites AdicCoefficientsAndComparisons §L1.3 instead of the whole layer L1; that section, as it stands at this head, states the mixed-characteristic scheme v-sheaf D10.1 compares its analytic functor with, on hypotheses that cover D10.1's use, so there is no finding. One small correction concerns the description, whose general sentence on prose citations does not match D10.1's prose. Three remarks on untouched text are listed for a separate pull request (one small correction, two format notes). Nothing is left for a human beyond the licence and scope notes below.

## C01 — The description says citations naming a single section's object now name that section, but D10.1's prose still cites the layer and no entry says so

The description says: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise". It has no entry for this roadmap. Here only the *Needs:* line was repointed: the paragraph after D10.1's Construction (line 943), its second API bullet (line 950) and the AdicCoefficientsAndComparisons contract (line 1834) still read "AdicCoefficientsAndComparisons L1, *mixed-characteristic-scheme-diamond*", and that object is the subject of the single section §L1.3. The layer citation is still true, so no statement is affected; the description just promises more than the text does.

Either side could be made to agree. The description could gain an entry: "DiamondsAndVStacksPartII: no layer is divided. The *Needs:* paragraph of D10.1 cites AdicCoefficientsAndComparisons §L1.3; its prose citations of L1 by that section's slug stay layer citations". Or the three lines could read "AdicCoefficientsAndComparisons §L1.3 (*mixed-characteristic-scheme-diamond*)", as the *Needs:* line now does.

## C02 — Untouched text: README.md, supplier contracts and the *Needs:* lines citing them: seven supplier gaps inherited from `main` stay declared

`gap:strict-henselization-g-ring`, `gap:mixed-characteristic-weak-normality`, `gap:finite-geometric-fibre-radiciality` and `gap:absolute-weak-normality-formal` (SchemeAndStackFoundations §§0.21, 0.26), `gap:completed-residue-fields-general-universal-homeomorphisms` and `gap:pseudorigid-jacobson-flatness` (AdicSpacesPartII R0.18, R0.9), and `gap:finite-ideal-formal-schemes` (AdicSpacesPartIII F0.3/R2.3) remain as "must provide" contracts. This change introduces none of them. For each, the repair is to state it in its supplier as a new section at the end of the layer named and cite it, or to state it in this roadmap if it is special to it.

## N01 — Untouched text: README.md, Layer D7 Dependencies: the list omits AdicSpacesPartII R0.18, which D7.1 and D7.3's *Needs:* cite.

## N02 — Untouched text: README.md, D11.15: the *Needs:* line omits D11.8, which the proof sketch invokes for Huber's density theorem.

## Verified sound

**Earlier remarks.** The previous review (at 233ef48) had no finding. The folder is byte-identical to the head it read; between the two heads only the supplier AdicCoefficientsAndComparisons changed (§§L2.10–L2.11, L3.5, L4.2), and its §L1.3 did not. Status of the previous remarks at this head:

- C01 (description against D10.1's prose): not repaired. The description's sentence now carries "except where an entry below says otherwise", but no entry names this roadmap; lines 943, 950 and 1834 are unchanged. Repeated as C01.
- C02 (inherited gaps): not repaired, untouched text; repeated as C02.
- N01, N02: not repaired, untouched text; repeated.

**Adversarial pass** (statement | instances | values on each side | result | change).

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| D10.1 *Needs:* → §L1.3, base | X = Spec O, O = ℤ_p | §L1.3: (Spec O)◇ = Spd O; D10.1: untilts with O-map O → R♯, i.e. untilts over O, = Spd ℤ_p | agree | none |
| D10.1 → §L1.3, residue point | X = Spec k | §L1.3: Spd(k, k); D10.1: O-maps k → R♯ force p = 0 in R♯, char-p untilt with k → R: Spd(k, k) | agree | none |
| D10.1 → §L1.3, hypotheses | O = 𝔽_p[[t]]; X of infinite type | §L1.3 allows any complete DVR with perfect residue field (wider than D10.1's flat over ℤ_p); infinite type outside §L1.3, D10.1 claims agreement only on locally finite type | §L1.3 covers the use | none |
| D10.1 → §L1.3, analytic versus formal | X = A¹_O, point T ↦ 1/ϖ | lies in X♢ (map O[T] → R♯), not in X⋄ (1/ϖ ∉ R♯⁺); §L1.3 uses maps S♯ → X, the analytic side | the right functor is cited | none |
| D10.1 locator | AGLR §2.2 | Definition 2.10 on printed p. 10 (AGLR line 598); Lemma 2.11 and the monomorphism, open-immersion, proper claims on p. 11 (lines 627–639) | matches | none |
| D8.3, empty reduction (sample) | Y = Spd ℚ_p; Y = * = Spd 𝔽_p | quasiseparated diamond: Y^red = ∅; * not a diamond, reduction Spec 𝔽_p; GLE Prop. 3.19 p. 25 (line 1273), proof p. 26 | holds; hypothesis needed | none |
| D9.3 uniqueness of formalizations (sample) | F = Spd ℤ_p | formally separated (GLE Lemma 3.28); two formalizations agree on Spa(R, R⁺), equalizer formally closed and all of Spd R⁺; GLE Prop. 4.9, p. 29 (line 1441) | holds | none |
| D9.1 headline (unchanged) | (ℚ_p, ℤ_p) | Spa is one point v_p; sp(v_p) = pℤ_p; primes ⊇ pℤ_p = {pℤ_p}; sp bijective | consistent with the Lean statement | none |

**Supplier citations of the changed section.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D10.1 | AdicCoefficientsAndComparisons §L1.3 | yes, at this head (heading "L1.3 The v-sheaf of a scheme over a complete discrete valuation ring") | yes: X◇ on locally finite-type O-schemes by untilts over Spa(O, O) with a map to X | the changed item; supplier is on main and earlier in the merge order |
| D10.1 | DiamondsAndVStacks D6.6 | yes, on main | yes: pre-adic diamondification | unchanged |
| D10.1 | AdicSpacesPartIII F0.5 | yes, on main | yes: formal completion of a locally noetherian scheme | unchanged |
| D10.1 | AdicSpacesPartII R1 | yes (R1.2) | yes: relative analytification by Huber's fibre product | unchanged |
| D10.1 | DiamondsAndVStacks D2.7, D2.8 | yes, on main | yes: v-descent of O and O⁺ | unchanged |
| D10.1 | PerfectoidSpaces P1 | yes, on main | yes: marked untilts | unchanged |

- Record: the folder's diff against the merge base is the one *Needs:* line; no heading, layer, item or tag is removed or retitled, and `Suggested.lean` is identical to the merge base.
- Source locators checked against the text: 4 (AGLR Definition 2.10; AGLR Lemma 2.11 with the two following paragraphs; GLE Proposition 3.19 and proof; GLE Proposition 4.9). The other sampled targets lie outside the changed section and were not reopened.
- Cross-roadmap citations resolved: 12 (the six D10.1 suppliers above, and the ids this README cites in folders the pull request also changes: GeometricSatakeAndFusion §§0.30, 0.32, 4.17, 4.18; PrismaticCohomology §2.0; HeckeStacksAndLocalShtukas HS2.16, each a heading at this head).
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form and is not raised. Dependency check output: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean`; the only message is the `sorry` warning of the theorem at line 74. The file is unchanged, so no padding probe was run; the downstream-use check belongs to full reviews.
- Pull request text: read against this folder's change; see C01. Another open pull request (the core-roadmaps marking, #5417) also changes this folder and the two merge cleanly; no id this README cites is dropped by an open pull request, and this change drops none.

Overlap check: read DiamondSixOperations, DiamondsAndVStacks, GeometricSatakeAndFusionPartII; the one object the changed line touches, the analytic v-sheaf of a locally finite-type O-scheme, is owned by AdicCoefficientsAndComparisons §L1.3 and cited; nothing else shared.

Source independence: changed passages only: 2 passages (D10.1's *Needs:* line and, as its context, D10.1's Construction) compared with 1 source (AGLR §2.2), nothing shared beyond the forced formulas {|g| ≠ 0} and {|g| = 1}; largest share GLE, 52 of 74 locator paragraphs; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers D10–D11 state the integral-model and specialization theorems of Gleason (GLE, 2020) and Anschütz–Gleason–Lourenço–Richarz (AGLR, 2022), used by Kisin–Pappas–Zhou (KPZ, 2024) for local models and by Gleason–Lim–Xu (GLX, 2022) for connected components of affine Deligne–Lusztig varieties; rests on the README Summary and AGLR §2.2.

## Not verifiable

- none: the source the changed section cites was read at its locator.

## Source issues

- none

## For the human reviewers

- Licence: LOU17 (arXiv:1711.06903) and BHA17 (lecture notes on the author's page) are cited from open copies with no journal reference recorded (`TauCetiRoadmap/DiamondsAndVStacksPartII/README.md`, References). This pull request does not change them.
- Scope: GLE, the source with the largest share of the locators (52 of 74), is cited as an arXiv preprint (2012.05483v4) without a journal reference.
