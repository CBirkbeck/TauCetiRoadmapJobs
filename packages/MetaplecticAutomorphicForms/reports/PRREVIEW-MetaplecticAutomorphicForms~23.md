# Review of MetaplecticAutomorphicForms (pull request #4856 at 63d529e)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `bdfdddf`: the folder is unchanged, and this round read the pull request's title and description against this head. Every sentence of the description about this roadmap was checked against the README, the citing roadmaps and the head of #3027, and one page range in it does not match the README. No finding; one small correction and two format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — The description gives Xue's pages for §§3.46–3.47 as "pp. 1012–1017", a range the README does not use

The paragraph of the description on sources says that §§3.46–3.47 "cite Xue, as GanGrossPrasadUnitaryGroups does, and also at §2.1, p. 998, and pp. 1012–1017". A reader who looks for that range in the README finds none: 3.46 cites pp. 1003–1009, 3.47 cites pp. 1010–1013, its proof input and the Xue23 reference entry give pp. 1010–1017 for the translation of Paul's theorems, and the third Check of 3.47 cites p. 1015. GanGrossPrasadUnitaryGroups cites pp. 1003–1009 and 1010–1013, so what this README adds is §2.1, p. 998, and the translation through p. 1017. The sentence would be right as "and also at §2.1, p. 998, and, for the translation of Paul's theorems, pp. 1010–1017".

## N01 — The second Check of 2.8a is Mathlib's `jacobiTheta_S_smul` (`Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean`); naming it would tie the Check to the library. Carried, untouched text.

## N02 — Two wordings in 3.46 and 3.47, carried. In 3.46, "the same holds" for the integral over `U(V′)` refers back to "a product of continuous seminorms of the four vectors", but that integral has six vectors. In 3.47, the proof input names Paul, Mœglin–Renard and Ichino only through Xue23 §3.2; reference entries for Paul's two papers (J. Funct. Anal. 159 (1998), 384–431; Proc. Amer. Math. Soc. 128 (2000), 3129–3136, as Xue's bibliography gives them) would let an implementer find the theorems.

## Questions for the author

- Carried: which version of GS23b do the pages of 3.45a and 3.45b come from? In arXiv v2 the proof of Lemma 12.5 is on p. 37 and that of Theorem 12.6 on p. 38, so "p. 37" matches arXiv while "pp. 38–39" does not. I could not read the publisher's copy.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — not repaired: deferred (D01)
- N01 — not repaired: N01 here; the second Check of 2.8a is unchanged.
- N02 — not repaired: N02 here; 3.46 and 3.47 are unchanged.
- Question on GS23b — open, carried above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| 3.45a (the twist rule the description names for LocalLanglandsCorrespondenceForG2): `χ∘sim_H` restricts to `χ∘det` on `PGSO₆≃PGL₄` | `g=diag(a,1,1,1)`; scalar `z`; the pair `(z,z⁻²)` | `Λ²g` has eigenvalues `a,a,a,1,1,1`, wedge pairing scaled by `det g=a`; `Λ²z=z²`, multiplier `z⁴=det z`; `t²det=z⁻⁴z⁴=1` | multiplier `t²det g` as stated; the quotient by `{(z,z⁻²)}` is consistent |
| 3.47(1) (the sign GanGrossPrasadUnitaryGroups §3.8 reads): `ε(1/2,χ_κ,ψ_ℂ)=χ_κ(−i)i^{|κ|}` | `κ=1`, `κ=−1`, `κ=3` | `(−i)·i=1`; `(−i)⁻¹·i=i·i=−1`; `(−i)³·i³=i·(−i)=1` | `sgn κ`; §3.8 there has `ε(1/2,φ_iχ_A⁻¹,ψ_C)`, the same factor |

The rows of the previous reviews for the statements this change does not touch stand as in the previous review, of `bdfdddf`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.8a, 3.46 | AnalyticNumberTheoryPartII §5.3g | yes, at this head | yes | that README is untouched since `bdfdddf` |
| 3.45 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.5 | yes, at this head | yes | untouched since `bdfdddf` |
| 3.45a | SmoothRepresentationsOfLocalGroups §SR.2.1 | yes, at this head | yes | untouched since `bdfdddf` |
| 3.46 | AutomorphicSpectralTheory §2.26 | yes, at this head | yes | untouched since `bdfdddf` |
| 3.47 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes, at this head | yes | untouched since `bdfdddf` |
| 3.47 | AutomorphicLFunctionsAndLocalFactors AL.1.3 (AL.1.3.1, AL.1.3.5) | yes, at this head | yes | untouched since `bdfdddf` |

- Change since `bdfdddf`: no line of the folder. Its change against main is the README's 113 insertions and 4 deletions (2.8a, 3.45, 3.45a, 3.45b, 3.46, 3.47 and their list lines); no layer or heading of main is removed, and `Suggested.lean` is main's.
- Pull request text, read in full (65,025 characters) against this head; eleven sentences or list lines concern this roadmap. Confirmed: the supplier contracts gain the AnalyticNumberTheoryPartII row for §§5.3g–5.3h, which eleven *Needs:* lines cite; the AutomorphicLFunctionsAndLocalFactors row names §§AL.0.3.1, AL.0.5, AL.0.6.1, all headings of that README; ModularityAndLanglandsExtensions §3.34 names §3.12 (Kudla's Jacquet filtration) and §5.6 (Global theta lift), the headings here; LocalLanglandsCorrespondenceForG2 cites §§3.45a–3.45b and its contract says §§2.3 and 8.1 avoid 3.45b's hypothesis; QSeriesPartitionsAndMockModularForms cites §2.8a (8 places); the list of new units gives the six added headings; Li, Theorem A, Atobe–Gan (arXiv v1) and Xue are in the sections and the three reference entries are added; 3.45b's parametrization hypothesis is stated. One mismatch: C01.
- No supplier is new to this roadmap: AnalyticNumberTheoryPartII, AutomorphicSpectralTheory and EndoscopicTransferAndUnitaryTraceComparison are all cited by the README at the merge base (9, 46 and 5 lines), so the description has no new supplier to state.
- The paragraph on #3027: at its head (`bc61eb1`) that README has §3.9a, an AnalyticNumberTheoryPartII row and a Li89 entry, has no §3.45–§3.47, and a trial merge with this head conflicts in this README; the order (#3027 rebased on this pull request) is stated.
- For D01: GanGrossPrasadUnitaryGroups §3.8 reads `θη(e_i)=ε(1/2,φ_iχ_A⁻¹,ψ_C)η(e_i)` (line 696); its contract line for §3.46 (line 1580) still says "equal and adjacent ranks" and "Lemmas 3.1–3.4".
- Changes outside the folder: every file the pull request changes against main lies under one of the roadmap folders named as its own; none elsewhere.
- Dependency check: `depcheck: 33 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on this head. `Suggested.lean` elaborates with four `sorry` warnings (lines 113, 150, 172, 218) and nothing else.

Overlap check: read this roadmap at the head of #3027 (the conflict and its order are stated in the description; ThetaKernelsForUnitaryDualPairs is in that pull request), AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups; the real mixed-model estimates and the real tempered theta lifts are owned here alone, and GanGrossPrasadUnitaryGroups §3.8 cites them; the finite places of 3.45 are the case `dim_E V = 1` of #3027's §3.9a(ii), which the description assigns after the rebase; nothing else shared. Of the ids two pull requests both add, none is in this folder.

Source independence: changed passages only; the change adds no passage to the README or `Suggested.lean` (0 passages compared with 0 sources). Largest share BFH90, as in the previous reviews; contents not compared, since the diff adds, removes or reorders no layer.

Research link: 3.45 is the local nonvanishing in Ichino–Prasanna's toric theta lifting (IP23, Lemma 9.1); 3.45a and 3.45b are inputs of Gan–Savin's local Langlands correspondence for G₂ (2023, §12); 3.46–3.47 are the theta inputs of Xue's proof of the tempered local Gan–Gross–Prasad conjecture for real unitary groups (2023, §3). Rests on the README, GS23b and Xue23.

## Not verifiable

- Xue23, the displays (3.12) and (3.14): the text held is an OCR extraction that loses bars and exponents there (as in the previous reviews; not reread this round).
- Paul's two papers, Mœglin–Renard and Ichino's preprint, which the proof input of 3.47 names: not among the texts held for this roadmap.
- GS23b, published version: not readable through the sources service; the pages of 3.45a and 3.45b are unconfirmed for it (question above).
- The fifteen seeded targets were not checked against their sources in this incremental round: none lies in a changed passage.

## Source issues

- none

## For the human reviewers

- none
