# Review of ModpRepresentationsOfGL2OverLocalFields (pull request #5289 at b9c2d6d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 64 lines changed since `82c8fb4`, which replace four declared supplier gaps by citations of FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.16–R07.5.18 and PadicLocalLanglandsForGL2Qp §6.13. Each cited section exists at this head and states what §§1.1, 1.4, 2.4 and 2.5 use, with hypotheses that cover the use; the title and description were read against this head and agree with it. One small correction, not blocking: three supplier gaps inherited from `main` remain declared. Nothing is left for a human to decide.

## C01 — Three supplier gaps inherited from `main` remain declared (§§1.6, 4.2, 4.4 and the supplier contracts)

The README still declares `ext1-finite-length-into-compact-induction` (§1.6, the Layer 1 Dependencies and the contracts from PadicLocalLanglandsForGL2Qp), `filtered-grade-equality` (§4.2) and `enveloping-auslander-regular` (§4.4), so a reader looking for who proves these three statements finds contracts instead of sections. The description lists the first among the declarations it does not close and gives the reason (the cited proof, DEG, Lemma 4.2.1, covers `p ≥ 5`).

The repair, which need not be made here: for the first, a new section at the end of Layer 2 of PadicLocalLanglandsForGL2Qp stating the finiteness of `Ext¹_{G′}(π, I(σ))` for every `p`, cited from §1.6, or the statement in this roadmap if it is special to it. For the other two, #5277 at its present head already cites NoncommutativeAndEquivariantIwasawa §§0.16–0.17 in their place, in lines this pull request does not touch.

## Deferred findings

- D01 — stands

## Previous findings

- none: the previous report (of `82c8fb4`) had no finding. Its three small corrections:
- C01 (description names #4811 as open) — repaired: the sentence now reads "#5277 edits the README of ModpRepresentationsOfGL2OverLocalFields, and #4811, which edited that of PadicHodgeTheory, has merged since".
- C02 (seven inherited gaps) — partly repaired: four are now citations (R07.5.16, R07.5.17, R07.5.18, §6.13); three remain, written again as C01 above.
- C03 (route of §4.2) — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Roadmap side | Source / control side | Result; change |
|---|---|---|---|---|
| §1.4, exact sequence `0 → Ext¹_{G,ζ} → Ext¹_G → Hom_cont(Z, Hom_G(π, π′))` with §6.13 | `π = π′ = 1`, odd `p` | `Ext¹_{G,1} = Hom(ℚ_p^×/(ℚ_p^×)², k) = 0`; last term `Hom_cont(ℚ_p^×, k)`, dim 2 | `Ext¹_G(1,1) = Hom_cont(ℚ_p^×, k)`, dim 2; restriction to `Z` is `φ ↦ 2φ`, injective | `0 → 0 → 2 → 2`: agree; none |
| same | `π = π′ = 1`, `p = 2` | `Ext¹_{G,1}`: `ℚ₂^×/(ℚ₂^×)²` of order 8, dim 3; last term dim 3 | `Ext¹_G(1,1)` dim 3; `φ ↦ 2φ = 0` | `0 → 3 → 3 → 3` with zero last map: left exact, finite; agrees with §6.13's first Check; none |
| §1.1 with R07.5.16 | `σ` trivial, `π′ = (T − 1)I(σ)` | codimension of `(π′)^{I₁}` at most `dim (I(σ)/(T−1))^{I₁}` | quotient has constituents `St`, `1`, each with one-dimensional `I₁`-invariants: at most 2 | finite; `P = T − 1` works; none |
| §2.4 Check against R07.5.17(ii) | functions on `ℙ¹(k_F)`, `q = 2` and general `q` | `1 ⊕ St_q`, dims `1 + q`; augmentation of the constant `1` is `q + 1 ≡ 1 mod p` | R07.5.17(ii): weight of dimension `q`, character as subrepresentation, `St` twist as quotient; `q = 2`: `1 + 2 = 3` | agree; none |
| §§2.4–2.5 with R07.5.18 | hypotheses compared | irreducible over `k̄`, central character from scalar endomorphisms, not supersingular | R07.5.18 asks for exactly: irreducible smooth over `F̄_p`, central character, not a quotient of `I(σ)/T·I(σ)` | covered; none |

The rows for the untouched statements stand as in the previous review, of `82c8fb4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.5.15 | yes (on `main` and at this head) | yes: `T`, `End_G(I(σ)) ≅ F̄_p[T]`, freeness | over `F̄_p`; §1.1 descends to `k` with §0.6 |
| §1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.5.16 | yes (added by this pull request) | yes: finite codimension of `(π′)^{I₁}` in `I(σ)^{I₁}` for nonzero `π′`, every finite `F/ℚ_p` | `I₁` is the pro-`p` Iwahori subgroup in both |
| §1.1 | PadicLocalLanglandsForGL2Qp §2.7 | yes | yes: the `ℚ_p` classification | unchanged citation |
| §1.4 | PadicLocalLanglandsForGL2Qp §6.13 | yes (added by this pull request) | yes: (iii) finite dimension over a finite `k`, every `p`, and vanishing outside one block of §5.1 | absolutely irreducible `π, π′`, as §1.4 arranges over `k′` |
| §1.4 | PadicLocalLanglandsForGL2Qp §§2.7, 5.1, 5.2 | yes | yes: blocks and the finite list for every `p` | unchanged citations |
| §2.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.5.17 | yes (added by this pull request) | yes: quotient of `I(σ) ⊗ (χ′∘det)` by a finitely generated subrepresentation; (ii) weight of dimension `q` | |
| §2.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.5.18 | yes (added by this pull request) | yes: character, Steinberg twist or principal series with `χ₁ ≠ χ₂` | |
| §2.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.5.15; PadicLocalLanglandsForGL2Qp §§2.7, 2.9 | yes | yes | unchanged citations |
| §2.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.5.15, R07.5.17, R07.5.18 | yes | yes: the classification the route applies to the constituents | |
| Layer 1 and Layer 2 Dependencies, scope, supplier contracts | the same sections | yes | yes: each entry restates its section's statement and where it is used | the contract entry for §6.13 matches (iii) |

- Source locators checked against the text: 4 (CDN23, Proposition 1.17 and Remarque 1.18, p. 16, lines 692–705; Lemme 1.22, p. 17, line 757; Lemme 1.23 and its proof, p. 18, lines 765–783). BARTHEL-LIVNE94 is cited by locator only (waived).
- Cross-roadmap citations resolved at this head: 5 sections opened (R07.5.15–R07.5.18, §6.13), each read in full; neither supplier cites this roadmap except in its list of consumers.
- Seeded sample: of its targets only §1.4 lies in changed text; checked as above. The others were not re-read.
- Pull request text, recomputed at this head: title's 52 = `35 + 2 + 4 + 6 + 4 + 1`; `35 = 26 + 9`; 19 declarations in the table of those not closed; 29 files changed, 24 READMEs and five `Suggested.lean`; this folder against `main`: one heading added (§5.7), none removed, one line of `Suggested.lean`, no declaration added, removed or restated. The four citations and the replaced contracts are as the description says.
- Other open pull requests on this roadmap: a trial merge of this head with #5277 at `dee488e` merges this README automatically (the only conflict is in DeformationAndDerivedPatchingAlgebra, which the description states); #5277 changes none of the lines of this change. AlgebraicModuliForArithmeticGeometry §7.10.3 is added by this pull request, #3027 and #4856: the second to merge renumbers its addition and its citations.
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: 7 `sorry` warnings (lines 103, 133, 145, 163, 178, 192, 214) and nothing else. No Lean statement changed since `82c8fb4`, so no padding probe was due.

Overlap check: read ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, HilbertModularVarietiesAndShimuraCurvesPartII and PadicLocalLanglandsForGL2Qp; the fixed-central-character `Ext¹` finiteness has one owner, PadicLocalLanglandsForGL2Qp §6.13, and the Barthel–Livné statements one owner, FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.16–R07.5.18, both cited here; nothing else shared.

Source independence: changed passages only; 4 passages compared with 1 source (CDN23), none shared; largest share of the README's locators BHHMS23, as in the previous review; arrangement not compared, no layer added, removed or reordered.

Research link: §5.7 is the reduction formula for generic tame types of `GL₂(k_F)` that Breuil–Herzig–Hu–Morra–Schraen (BHHMS23, Proposition 2.4.3) use for multi-type deformation rings and the Gelfand–Kirillov bound for mod `p` cohomology of Shimura curves, resting on Dotto–Le (DL21) and Le–Le Hung–Levin (LLHL19); from the README summary and BHHMS23 §§2.4, 4.1.

## Not verifiable

- BARTHEL-LIVNE94, Proposition 18, Theorem 30, Theorems 33–34 and Corollary 36: cited by locator, the text is not held (waived); the statements were compared with CDN23's use of them only.
- The description's counts that concern other folders ("13 consumer roadmaps", the split of the 35 citations by folder) were not recounted.
- Diamond 2007, Propositions 1.1 and 1.3, and Herzig 2009, Appendix, Theorem 3.4 (as in the previous review): not among this roadmap's sources and not read.

## Source issues

- **Error** in CDN23 at the proof of Lemme 1.23, p. 18: the source says the sequence from the fixed-central-character `Ext¹` to the full `Ext¹` ends in a surjection onto `Hom(Z, F̄_p)` when the two representations are isomorphic; it should be left exact only: for `p = 2` and the trivial representation both `Ext¹` have dimension 3 and the last map is zero; affects nothing.

## For the human reviewers

- none
