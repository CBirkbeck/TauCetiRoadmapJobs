# Review of ClassFieldTheory (pull request #4811 at e402987)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `fdb3467` (0 lines), so this round read the pull request's title and description against the head. Every sentence of the description about ClassFieldTheory agrees with the head except one, which places the list of the new supporting targets in the overview, where it is not. The file elaborates with `sorry` as its only warning and the dependency check reports nothing. Accepted, with one small correction and two format notes carried over, none blocking; one licence fact is left to the human reviewers.

## C01 — The description says the overview lists §11.2, §13.2 and §13.3 among the open targets; only Scope and ownership does

A reader who looks in the overview for the three new sections finds none of them. The description says: "In ClassFieldTheory, the overview and Scope and ownership now list §11.2, §13.2 and §13.3 among the open targets, as supporting targets stated in the README only, not in `Suggested.lean`." At this head the overview (the text before "How to read the build") names none of the three, by number or in words: its two changed sentences only restrict what it says of `Suggested.lean` to the open headline theorems ("the open headline theorems are stated in `Suggested.lean`"; "the other open theorems stated in `Suggested.lean` are local"). The list is in Scope and ownership alone (its opening paragraph and items 7 and 9), and Downstream consumers gained the sentence naming the three consuming roadmaps.

Text that would be right: "In ClassFieldTheory, Scope and ownership now lists §11.2, §13.2 and §13.3 among the open targets, as supporting targets stated in the README only, not in `Suggested.lean`; the overview says that the open headline theorems are the ones stated there, and Downstream consumers names the roadmaps that take the three sections."

## N01 — Layer 13's Dependencies block

It still omits GlobalNumberFields Layer 2 (used by §13.2), and its last sentence, on the sections that list their own inputs, does not name §§13.2–13.3; their *Needs:* lines carry everything.

## N02 — Tau Ceti's relative norms

The norm of §13.3 lifts `ClassGroup.relNorm` and the fractional-ideal norm of §11.2 extends `Ideal.relNorm0` (both in `TauCeti/RingTheory/ClassGroup/RelNorm.lean`); naming them would tell an implementer that the descent to classes exists.

## Previous findings

The previous review had no findings (R) and no small correction; its format notes are accounted for here.

- N01 — not repaired: written again as N01 (the folder is unchanged).
- N02 — not repaired: written again as N02 (the folder is unchanged).

## Verified sound

The folder's diff since `fdb3467` is empty, so no statement changed; the rows are for the statements the pull request's text cites.

| Statement | Instance | Values computed on each side | Result |
|---|---|---|---|
| §11.2 change of base field (description: Milne V Prop. 3.3) | F=ℚ, H=ℚ(ζ₅), K=ℚ(√5), 𝔓=2𝓞_K | 2 inert in K (5 ≡ 5 mod 8), f=2, norm (4); right side ζ₅ ↦ ζ₅⁴; left: Frobenius of 𝔓 in H/K is x ↦ x⁴ | agree |
| §13.2 ray class tower (description: "the ray tower", cited by AutomorphicPadicLFunctionsPartII §8.3) | L=ℚ, f=(3), p=5 | U_f={1} (−1 ≢ 1 mod 3); Cl_(3·5ⁿ) has order 2·4·5ⁿ⁻¹/2 = 4·5ⁿ⁻¹ = order of (ℤ/5ⁿ)^×; Cl_f trivial | exact sequence holds, kernel all of ℤ₅^× |
| §13.3 norm image and parity (description's one-sentence statement) | F=ℚ(√3), E=ℚ(ζ₁₂), g=2 | disc E = 144 = 12²·1, so unramified at finite primes; Cl⁺(F) order 2 (unit 2+√3 has norm +1), h(E)=1; image of Nm trivial = ker χ, index 2; g even | agree |
| description: §13.3 "does not state" `χ_(E/F)(d_F) = (−1)^(g/2)` | search of §13.3 for the class of the different | no occurrence; the three items are the homomorphism, surjectivity, and image/parity | description true |
| description: Layer 14 names at the pin | `TauCeti/NumberTheory/QuadraticForm/Global/CohomologicalSymbol.lean` | `hilbertSymbol_unitAtFinitePlace_eq_neg_one_uzpow` and `hilbertSymbol_unitAtRealPlace_eq_neg_one_uzpow` declared; `hilbertSign` occurs 0 times in the folder | description true |

The rows for untouched statements stand as in the previous review, of `fdb3467`.

- Source locators checked against the text: 0 new (no locator changed); the description's locators for §§11.2, 13.2, 13.3 (Milne V Proposition 3.3, p. 157; V Theorem 1.7, p. 150; I Proposition A.8, p. 55; AGHMP proof of Proposition 9.5.2 and Lemma 9.5.4) were compared with the README's source lines and agree.
- Library declarations opened at the pin: 2 (the two Hilbert-symbol comparisons above).
- Cross-roadmap citations resolved (4, from the description's sentences): ArithmeticGaloisRepresentations cites ClassFieldTheory §7.1 (six places); AutomorphicPadicLFunctionsPartII cites §13.2; ComplexMultiplicationAndExplicitReciprocityPartII cites §13.3 and keeps `gap:narrow-cm-norm-different` for the different's sign identity only; ExplicitNumberFields cites §11.2 in two *Needs:* lines. No changed section of this folder cites another roadmap, so there is no citation table.
- Pull request text: the "New sections" table row (§11.2, §13.2, §13.3), the Layer 14 paragraph, the §13.3 paragraph, the source note and the References remark agree with the head; the one sentence that does not is C01. The title concerns the pull request as a whole and nothing in this folder contradicts it.
- Record check: against the merge base the folder changes only `README.md` (187 insertions, 11 deletions); three headings added, none removed or retitled; no layer removed, renumbered or added; no Lean declaration removed, added or restated.
- Automatic checks: all passed. Dependency check output: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: ten `declaration uses sorry` warnings, nothing else.

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, FunctionFieldArithmetic; nothing shared (as in the previous review; nothing changed). The other open pull requests that touch this pull request's files conflict in other roadmaps' READMEs, not in this folder; no id this README cites is dropped by an open pull request.

Source independence: changed passages only; 0 passages compared, the folder being unchanged since `fdb3467`; largest share milne-cft; contents not compared, no layer being added, removed or reordered.

Research link: §13.3 is the class-field input that Andreatta, Goren, Howard and Madapusi Pera (2018) use in the proof of their Proposition 9.5.2 toward the averaged Colmez conjecture; §13.2 is the Galois group over which p-adic L-functions of Hecke characters are measures. Rests on the README's References and agmp read at arXiv v3.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: the References entry for AGHMP links the publisher's copy at `annals.math.princeton.edu`, a host the sources service does not classify; it also gives arXiv:1508.00178v3, the open copy the previous review read.
