# Review of ExoticMonoidalStructuresAndAbstractAutomorphicity (pull request #4856 at 6370523)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `96f2c1d`, with the pull request's title and description read against this head. The one change makes the inversion Check of §0.5 say that I(χ₁,χ₂) is normalized induction; recomputed, the Check is now true as written, and the description's account of this roadmap and its file counts agree with the head. There is no finding; two format notes carried from the previous review remain, neither blocking, and nothing is left for a human to decide.

## N01 — AnalyticNumberTheoryPartII has no supplier subsection of its own

In the Exact supplier contracts, what is taken from AnalyticNumberTheoryPartII §5.3g is still stated inside the subsection for AutomorphicLFunctionsAndLocalFactors (line 1464), so a reader who scans the `### From …` headings does not find that supplier. A short subsection of its own, or a sentence naming it as a second supplier, would fix this.

## N02 — Untouched text: source citations carry line numbers of a private text extraction

Parenthetical citations on 64 lines of `README.md` add a reference such as "Dor23 line 748" after the source's own locator (for example at lines 141 and 501). A reader of the published paper cannot find these; the theorem, section and printed-page locators beside them suffice.

## Deferred findings

- D01 — stands

## Previous findings

The review of `96f2c1d` had no finding. Its other remarks:

- C01 — repaired: the last Check of §0.5 (line 150) now reads "acting on each normalized induction I(χ₁,χ₂) with χ₁, χ₂ unramified by χ₁(π) + χ₂(π)"; the values 3, 3/2 and 3 hold for it.
- C02 — not repaired: deferred (D01)
- C03 — repaired: the description now says "README files (48) and six Lean files"; against the merge base the head changes 48 `README.md` and 6 `Suggested.lean` files.
- N01 — not repaired: the §5.3g contract still stands under `### From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors` (line 1464); repeated above as N01.
- N02 — not repaired: 64 lines still carry "Dor23 line N"-style references; repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.5 inversion Check, as changed | χ₁(π)=2, χ₂(π)=1, normalized induction; θ(g)=g⁻ᵀ=(det g)⁻¹wgw⁻¹ | z on I(χ₁,χ₂): 2+1=3. Inversion: contragredient I(χ₁⁻¹,χ₂⁻¹), 1/2+1=3/2 ≠ 3. Transpose: I∘θ ≅ ω⁻¹⊗I = I(χ₂⁻¹,χ₁⁻¹), dual I(χ₂,χ₁), 1+2=3 | true as written | none |
| §0.5 Check against the Conventions | Conventions line 29: upper-Borel induction unnormalized; unnormalized reading of the Check | unnormalized: scalars 3 against q+2/q, no such central z (previous review); the Check now names normalized induction explicitly, as line 1490 does | no conflict left | none |
| §0.5 theorem the Check tests (transpose fixes the centre) | V=I(χ₁,χ₂) with the values above | scalar of zᵀ on V = scalar of z on (V∘θ)^∨ = I(χ₂,χ₁): 3 = 3 | agrees with the Check | none |

The rows for untouched statements stand as in the previous review, of `96f2c1d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5 | SmoothRepresentationsOfLocalGroups §SR.1.3, bernstein-centre-corners | yes, at this head | yes: the centre as compatible central elements of the Hecke corners | supplier folder unchanged since `96f2c1d` |
| §0.5 | SmoothRepresentationsOfLocalGroups §SR.3.2, bernstein-centre-blocks | yes, at this head | yes: block centres and their scalars on irreducibles | supplier folder unchanged since `96f2c1d` |

- Source locators checked against the text: none new; the changed line carries no locator. The seeded sample does not fall in the changed passage (§0.5 is not sampled); the previous sample rows stand.
- Cross-roadmap citations resolved: 2 (rows above).
- Library declarations opened: none; `Suggested.lean` declares nothing and is unchanged.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with no output.
- Record: 13 layers at the merge base, 13 at the head; no heading or Lean declaration removed or added. The pull request changes 54 files, all in its own roadmap folders.
- Pull request's text against the head: the title's 95 equals 88 citations plus 7 consumer statements; the paragraph on this roadmap (§0.5 by §§SR.1.3, SR.3.2 and JL70 Theorem 2.18(i); §4.1 by §§SR.0.3, SR.2.1, SR.3.2, SR.4.1; two contract paragraphs renamed; four contracts kept, three on SmoothRepresentationsOfLocalGroups and one on EnhancedDerivedSheaves) agrees with lines 139–152, 499–503, 1450–1458 and 1508; the six Lean files it describes are the six changed.
- Downstream-use check not run: incremental re-review.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, SmoothRepresentationsOfLocalGroups, AutomorphicLFunctionsAndLocalFactors; the one shared object is the isomorphism class of the weighted torus module S(F × F×), owned by AutomorphicLFunctionsAndLocalFactors AL.0.3.9 and imported in §6.1, as in the previous review. No other open pull request changes this roadmap and it cites no id an open pull request drops. The ids AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, EndoscopicTransferAndUnitaryTraceComparison §2.17, PadicHodgeTheory §8.4 and ReductiveGroupsPartII §RG2.3.8 that other open pull requests also add are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 1 passage compared with 1 source (the changed Check of §0.5 with JL70 Theorem 2.18, none shared; Dor23 has no such example); largest share Dor23, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 0–5 and 7–9 state the main theorems of Dor, Forum Math. Pi 11 (2023) (Dor23 Theorems 2.2 and 3.52, §4); Layers 6 and 10 those of Dor's 2021 preprint on global parabolic induction. Rests on the README's summary and references and on Dor23 and Dor21 as read.

## Not verifiable

- Arm67, recorded as paywalled and cited by locator only; it enters through FunctionFieldArithmetic §0.4.
- The description's totals for the whole pull request (82 new units, 23 suppliers, 26 consumers, 7 contracts that stay) and its New units table, which the quoted description cuts off, were not recounted beyond the file counts and the sum in the title.

## Source issues

- none

## For the human reviewers

- none
