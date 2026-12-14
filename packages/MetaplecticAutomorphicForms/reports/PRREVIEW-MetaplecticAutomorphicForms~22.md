# Review of MetaplecticAutomorphicForms (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 47 lines changed since `e1c1e9f`. The README and `Suggested.lean` are unchanged; the 47 lines are the generated `PROGRESS.md` and `STATUS.md`, which arrived with the merge of main and are identical to main's. The previous review had no finding, and none arises: the supplier sections that 3.45–3.47 cite were resolved again at this head, the dependency check and the elaboration pass, and the description still describes the change. No small correction; two format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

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
| 1.4 (cited by the changed status text as "the smooth part of 1.4"): rescaling law of the factor set | `A′_g = b(g)A_g`, `b(1) = 1` | `A′_gA′_h = b(g)b(h)c(g,h)A_{gh} = [c(g,h)b(g)b(h)/b(gh)]A′_{gh}`; `c′(1,h) = c(1,h)·b(h)/b(h) = 1` | as stated; normalisation kept |
| 1.4, intertwiner line of dimension one | `W = 0`; trivial `ψ` (excluded) with `ρ = χ` a character of `W`, `g` with `χ∘g⁻¹ ≠ χ` | `W = 0`: `H = F`, `ρ = ψ` on `ℂ`, `Sp(0) = 1`, `Hom = ℂ`, dim 1; trivial `ψ`: `Hom(χ, χ∘g⁻¹) = 0` | true; "nontrivial `ψ`" is needed and stated |
| 1.1 against the status text's "locally constant `ψ`" | continuous unitary `ψ : F → S¹`, `F` nonarchimedean | image of a small compact open subgroup is a subgroup of `S¹` inside `{|z − 1| < 1}`, hence `{1}`; kernel open | the two hypotheses agree; no contradiction with 1.1 |
| 3.47(1) as GanGrossPrasadUnitaryGroups §3.8 now reads it | `κ = 1, −1`; `ψ_ℂ(z) = exp(2π(z − z̄))` | `ε(1/2, χ_κ, ψ_ℂ) = sgn κ`: `1, −1`; §3.8 now has `ε(1/2, φ_iχ_A⁻¹, ψ_C)`, the same factor | consumer and 3.47 agree on the sign |

The rows of the previous reviews for the statements this change does not touch stand as in the previous review, of `e1c1e9f`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.45 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.5 | yes, at this head | yes | unit untouched since `e1c1e9f`; that README changed only in other *Needs:* lines |
| 3.46 | AutomorphicSpectralTheory §2.26 | yes, at this head | yes | heading and statement untouched since `e1c1e9f` |
| 3.47 | EndoscopicTransferAndUnitaryTraceComparison §11.5 | yes, at this head | yes | untouched; that README changed only citation spellings in other units |
| 3.47 | AutomorphicLFunctionsAndLocalFactors AL.1.3.1, AL.1.3.5 | yes, at this head | yes | untouched |

- Change since `e1c1e9f`: `README.md` and `Suggested.lean` have no changed line; `PROGRESS.md` (+7) and `STATUS.md` (+23, −17) are byte-identical to main's and are generated. The folder's own change against main is still the README's 113 insertions and 4 deletions (the six units 2.8a, 3.45, 3.45a, 3.45b, 3.46, 3.47 and their list lines).
- Seeded sample: the fifteen targets lie in untouched text; none falls in a changed passage.
- Library declarations at the pinned Tau Ceti (`f98bd9c`): the names the status text links for 1.1, 1.4 and 0.18 (`nonempty_equiv_schroedingerCompactlySupported`, `exists_isProjectiveRep_isometryGroup`, `mem_smoothVectors_schroedingerLp_iff`) are not at the pin, so the `sorry`'d `smooth_stoneVonNeumann` restates nothing the pin proves; `exists_lagrangianComplement` is there (`TauCeti/LinearAlgebra/BilinearForm/Lagrangian/Complement.lean`).
- Cross-roadmap citations resolved: 4 (the table), and GanGrossPrasadUnitaryGroups §3.8 with its two contract lines for §§3.46–3.47. For D01: §3.8 now reads `θη(e_i)=ε(1/2,φ_iχ_A⁻¹,ψ_C)η(e_i)` (line 696, `conj` gone); the contract line for §3.46 (line 1580) still says "equal and adjacent ranks" and "Lemmas 3.1–3.4".
- Changes outside the folder: every file the pull request changes against main lies in one of the roadmap folders named as its own (59 files); none elsewhere.
- Dependency check: `depcheck: 24 roadmaps, 113 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on this head. `Suggested.lean` elaborates with four `sorry` warnings (lines 113, 150, 172, 218) and nothing else.
- Pull request text: the list line "MetaplecticAutomorphicForms: §2.8a, §3.45, §3.45a, §3.45b, §3.46, §3.47", the mention of §3.47 among targets resting on a cited source, and the paragraph on the conflict with #3027 (its §3.9a, the supplier contracts, Li89, the end of Layer 3; #3027 rebased on this one) were read against this head and against #3027's head, which has §3.9a and no §3.45–§3.47: nothing contradicted. The pull request's head on GitHub has moved past `bdfdddf` since this review was started; this report is of `bdfdddf`.

Overlap check: read this roadmap at the head of #3027 (the conflict and its order are stated in the description), AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups; the real mixed-model estimates and the real tempered theta lifts are owned here alone, and GanGrossPrasadUnitaryGroups §3.8 cites them; nothing else shared.

Source independence: changed passages only; the change adds no passage to the README or `Suggested.lean` (0 passages compared with 0 sources); the two changed files are generated status text citing no source. Largest share BFH90, as in the previous reviews; contents not compared, since the diff adds, removes or reorders no layer.

Research link: 3.45 is the local nonvanishing in Ichino–Prasanna's toric theta lifting (IP23, Lemma 9.1); 3.45a and 3.45b are inputs of Gan–Savin's local Langlands correspondence for G₂ (2023, §12); 3.46–3.47 are the theta inputs of Xue's proof of the tempered local Gan–Gross–Prasad conjecture for real unitary groups (2023, §3). Rests on the README, GS23b and Xue23.

## Not verifiable

- Xue23, the displays (3.12) and (3.14): the text held is an OCR extraction that loses bars and exponents there (as in the previous review; not reread this round).
- Paul's two papers, Mœglin–Renard and Ichino's preprint, which the proof input of 3.47 names: not among the texts held for this roadmap.
- GS23b, published version: not readable through the sources service; the pages of 3.45a and 3.45b are unconfirmed for it (question above).
- The fifteen seeded targets were not checked against their sources in this incremental round: none lies in a changed passage.

## Source issues

- none

## For the human reviewers

- none
