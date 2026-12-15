# Review of DiamondsAndVStacksPartII (pull request #4629 at 161049f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 18 lines changed since `0c812c7`, with no finding. The change repoints nine prose citations of AdicCoefficientsAndComparisons from the layer L1 to §L1.1 (the characteristic-p analytic convention) and §L1.3 (the v-sheaf of a locally finite-type O-scheme); both sections exist at this head and state what each sentence uses, and the title and description now agree with the folder's change. One small correction and two format notes, all on untouched text and none blocking, are carried from the previous review; the licence and scope notes for a human are unchanged.

## C01 — Untouched text: seven supplier gaps inherited from `main` stay declared

`gap:strict-henselization-g-ring`, `gap:mixed-characteristic-weak-normality`, `gap:finite-geometric-fibre-radiciality` and `gap:absolute-weak-normality-formal` (SchemeAndStackFoundations §§0.21, 0.26), `gap:completed-residue-fields-general-universal-homeomorphisms` and `gap:pseudorigid-jacobson-flatness` (AdicSpacesPartII R0.18, R0.9) and `gap:finite-ideal-formal-schemes` (AdicSpacesPartIII F0.3/R2.3) remain as "must provide" contracts, so seven statements the layers use are stated nowhere. This change introduces none of them. For each, the repair is to state it in its supplier as a new section at the end of the layer named and cite it, or to state it in this roadmap if it is special to it.

## N01 — Untouched text: the Dependencies of Layer D7 (line 275) omit AdicSpacesPartII R0.18, which the *Needs:* lines of D7.1 and D7.3 cite.

## N02 — Untouched text: the *Needs:* line of D11.15 (line 1656) omits D11.8, which the proof sketch invokes for Huber's density theorem.

## Previous findings

The previous report (at `0c812c7`) had no finding (no R-numbered remark). Its other remarks:

- C01 (description against D10.1's prose) — repaired: lines 941, 943, 950, 1748 and 1834 now read "AdicCoefficientsAndComparisons §L1.3 (*mixed-characteristic-scheme-diamond*)", as the *Needs:* line does; the description's general sentence on single-section citations is now true of this folder.
- C02 (inherited gaps) — not repaired: untouched text, 22 `gap:` tokens and 7 "must provide" lines stand; repeated as C01.
- N01 — not repaired: line 275 lists "AdicSpacesPartII R0.13, R0.21, R0.22, R1.7"; repeated.
- N02 — not repaired: line 1656 lists no D11.8; repeated.

## Verified sound

**Adversarial pass** (statement | instances | values on each side | result | change).

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions (line 31): §L1.1's analytic convention uses Hom(A, R) | X = Spec A affine, S = Spa(R, R⁺) | §L1.1: X◇(S) = Hom(A, 𝒪(S)) = Hom(A, R); README: Hom(A, R) | agree | none |
| D7.4 remark (line 111): §L1.1 uses Spa(A, A⁺), A⁺ the integral closure of 𝔽_p | A = k a perfect field with a transcendental element | §L1.1 chart Spa(k, k⁺), k⁺ ≠ k (its Check `plusRing`); D7.4 formal chart Spa(k, k) | the two conventions differ, as stated | none |
| D7.4 API (line 129): t ↦ 1/ϖ lies in X◇ of §L1.1, not in X^⋄ | X = Spec 𝔽_p[t], R = 𝔽_p((ϖ^(1/p^∞))) | §L1.1: Hom(𝔽_p[t], R) = R ∋ 1/ϖ; D7.4: Hom(𝔽_p[t], R⁺) = R⁺ ∌ 1/ϖ since |1/ϖ| > 1 | holds | none |
| D10.1 (lines 941–950): restriction of X^♢ to locally finite type is §L1.3's functor | X = Spec O, O = ℤ_p; X = Spec k | §L1.3: (Spec O)◇ = Spd O, (Spec k)◇ = Spd(k, k); D10.1: untilts over O with O → R♯, resp. k → R♯ forcing p = 0: Spd ℤ_p, Spd(k, k) | agree | none |
| D10.1 → §L1.3, hypotheses | O = 𝔽_p[[t]]; X of infinite type | §L1.3 allows any complete DVR with perfect residue field of characteristic p (wider than flat over ℤ_p); infinite type lies outside §L1.3 and D10.1 claims agreement on locally finite type only | §L1.3 covers the use | none |
| Scope (line 1748): §L1.3 owns the analytic functor on locally finite-type O-schemes | X = A¹_O, point T ↦ 1/ϖ | in X^♢ (map O[T] → R♯), not in X^⋄ (1/ϖ ∉ R♯⁺); §L1.3 takes maps S♯ → X, the analytic side | the section cited is the owner | none |
| D10.1 locator (unchanged, sample "Construction") | AGLR §2.2 | Definition 2.10 on printed p. 10 (AGLR line 598); Lemma 2.11, monomorphism, open immersion, proper case on p. 11 (AGLR lines 627–639) | matches | none |

The rows for untouched statements stand as in the previous review, of `0c812c7`.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | AdicCoefficientsAndComparisons §L1.1 | yes, heading "L1.1 The v-sheaf of a scheme of characteristic `p`" | yes: X◇(S) = Hom(R, 𝒪(S)) on affines, no finiteness hypothesis | changed |
| D7.4 | AdicCoefficientsAndComparisons §L1.1 | yes | yes: charts Spa(R, R⁺) with R⁺ the integral closure of 𝔽_p; the affine-line value Hom(𝔽_p[t], R) | changed (two sentences) |
| D10.1 | AdicCoefficientsAndComparisons §L1.3 | yes, heading "L1.3 The v-sheaf of a scheme over a complete discrete valuation ring" | yes: X◇ on locally finite-type O-schemes by untilts over Spa(O, O) with a map to X | changed (construction, remark, API bullet; *Needs:* as before) |
| Layer D10 Dependencies | AdicCoefficientsAndComparisons §L1.3 | yes | yes, as for D10.1 | changed |
| Scope and ownership | AdicCoefficientsAndComparisons §L1.3 | yes | yes: its domain is locally finite type over O, which the sentence says | changed |
| Supplier contract | AdicCoefficientsAndComparisons L1, §L1.1, §L1.3 | yes; the layer title "Schemes as v-sheaves" is the supplier's | yes | changed |
| D10.1 | DiamondsAndVStacks D6.6, D2.7, D2.8; AdicSpacesPartIII F0.5; AdicSpacesPartII R1; PerfectoidSpaces P1 | yes, on main | yes, as in the previous review | unchanged |

- Record: against the merge base the folder's change is ten README lines, all citations of AdicCoefficientsAndComparisons; no heading, layer, item or section tag is removed or retitled, and `Suggested.lean` is identical to the merge base.
- Supplier text: §§L1.1 and L1.3 of AdicCoefficientsAndComparisons are untouched between `0c812c7` and this head (that README's changes since then lie in its summary, scope, contracts and Layer L2).
- Source locators checked against the text: 2 (AGLR Definition 2.10; AGLR Lemma 2.11 with the two following paragraphs). The other targets of the seeded sample lie outside the changed passages and were not reopened.
- Cross-roadmap citations resolved: 7 rows above (9 changed sentences), each against the supplier's README at this head.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form and is not raised. Dependency check output: `depcheck: 33 roadmaps, 135 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean`; the only message is the `sorry` warning of the theorem at line 74. The file is unchanged, so no padding probe was run.
- Pull request text: the title and the quoted part of the description were read against this head. The description has no entry for this roadmap in the part quoted; its general sentence ("Citations elsewhere that name a single section's title or object now name that section") describes this folder's whole change, no layer is divided, no heading or Lean declaration is removed, and no supplier is added or dropped, so nothing is contradicted or left out. The part of the description after the cut was not read.
- Changes outside the folder: every file the pull request changes lies in one of the roadmap folders it owns. Another open pull request (the core-roadmaps marking, #5417) also changes this folder and the two merge cleanly; no id this README cites is dropped by an open pull request, and this change drops none.

Overlap check: read DiamondSixOperations, DiamondsAndVStacks, GeometricSatakeAndFusionPartII; the objects the changed lines touch, the analytic v-sheaf of a characteristic-p scheme and of a locally finite-type O-scheme, are owned by AdicCoefficientsAndComparisons §L1.1 and §L1.3 and cited; nothing else shared.

Source independence: changed passages only: 3 passages (D10.1's Construction, its following remark and D7.4's convention remark) compared with 1 source (AGLR §2.2), nothing shared beyond the forced formulas {|g| ≠ 0} and {|g| = 1}; largest share GLE, 52 of 74 locator paragraphs; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers D10–D11 state the integral-model and specialization theorems of Gleason (GLE, 2020) and Anschütz–Gleason–Lourenço–Richarz (AGLR, 2022), used by Kisin–Pappas–Zhou (KPZ, 2024) for local models and by Gleason–Lim–Xu (GLX, 2022) for connected components of affine Deligne–Lusztig varieties; rests on the README Summary and AGLR §2.2.

## Not verifiable

- The part of the pull request's description after the cut of the quoted text: not read, so whether it carries an entry for this roadmap is not known.

## Source issues

- none

## For the human reviewers

- Licence: LOU17 (arXiv:1711.06903) and BHA17 (lecture notes on the author's page) are cited from open copies with no journal reference recorded (`TauCetiRoadmap/DiamondsAndVStacksPartII/README.md`, References). This pull request does not change them.
- Scope: GLE, the source with the largest share of the locators (52 of 74), is cited as an arXiv preprint (2012.05483v4) without a journal reference.
