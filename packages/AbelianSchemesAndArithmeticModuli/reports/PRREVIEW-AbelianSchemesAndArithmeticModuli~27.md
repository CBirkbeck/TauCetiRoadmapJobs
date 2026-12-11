# Review of AbelianSchemesAndArithmeticModuli (pull request #4811 at c8fbd94)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `560cf8e`, so this round read the pull request's title and description against the head. What the description says of this roadmap (the new A6.40, the reworded A1.2 sentence, the citation of A3.5, the consumer line) agrees with the head; the title and the opening paragraph give different counts of closed gaps. One small correction and two format notes (carried from the previous report), none blocking; nothing is left for a human to decide.

## C01 — The title says 77 closed gaps and the description's first paragraph says 78

A reader cannot tell how many declarations the pull request closes. The title reads "Close 77 declared supplier gaps …"; the first paragraph of the description reads "This pull request closes 78 of them". The itemised counts of the description that I could add up (56 citations, then 8, 4 and 5 "beyond the 56", then 3 stated in the consumer) give 76, and FaltingsFinitenessAndIsogenyTheoremsPartII's "four gaps from `main`" come on top. A direct count on the tree gives neither number: comparing `gap:<slug>` tokens at the merge base `8d192db` and at this head, 80 roadmap–slug pairs present at the base are absent at the head (68 distinct slugs; none is added). Whichever unit is meant (a declaration per consumer, or a slug), the title and the first paragraph should carry the same number, and the itemised counts should add up to it.

## N01 — The needs line of A6.40 omits what its route and its second Check use

Carried from the previous report, the text being unchanged. The route uses that the agreement locus of two maps into an unramified separated `S`-scheme is open and closed and that a finite étale map to a connected base is surjective; the normal-base sentence points to A1.8; the second Check forms a quotient by A3.3. The needs line (line 3765) lists "A3.2, A3.4, A6.25". Adding "A1.8 (the spreading step), A3.3 (Check only)" would match how A6.25 lists its inputs.

## N02 — In A6.40, "it is integral" can be read of the cokernel

Carried from the previous report. In "so the cokernel is torsion-free; if `S` is moreover normal, it is integral" (lines 3757–3758), "it" is meant for `S`. Writing "`S` is integral" removes the doubt.

## Previous findings

- none: the previous report (of `560cf8e`) had no finding. Its format notes N01 and N02 are not repaired (the folder has 0 changed lines) and are carried above under the same numbers.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A6.40 (named by the description; cited by the consumer's §8.2, whose README changed since `560cf8e`) | Legendre family, `λ = −1`; `n = 1`; `B = 0` | `x(x−1)(x+1) = x³ − x`, `j = 1728`, `End_s̄ = ℤ[i]`, `End_S = ℤ`, cokernel `ℤ[i]/ℤ ≅ ℤ`, no torsion; `n = 1`: `χ = ψ`; `B = 0`: both groups `0` | holds | none |
| A3.5 (the description: "Cartier-dual kernels and perfect Weil pairings") | `f = [n]` on `A` of dimension `g`; `n = 1` | `ker [n]^∨ = A^∨[n]`, rank `n^{2g}` = rank of `A[n]^D`; `n = 1`: trivial groups, trivial pairing; heading at line 1237 has the description's words | description true | none |
| A1.2 sentence (the description's account of the rewording) | head, lines 353–356, against the diff from `main` | head: "take commutativity as the instance argument `[IsCommMonObj A.toOver]`, which this instance discharges"; first declaration described in words | description true | none |
| Title against first paragraph | token count at `8d192db` and at head | title 77; paragraph 78; itemised 56+8+4+5+3 = 76; tree: 80 roadmap–slug pairs, 68 slugs dropped | disagree | C01 |

The rows of the previous review, of `560cf8e`, stand for every other statement: the folder is byte-identical.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of this folder changed since `560cf8e`) | — | — | — | the consumer side was rechecked: FaltingsFinitenessAndIsogenyTheoremsPartII at this head cites A6.40 in §8.2 (route and needs), the Layer 8 Dependencies and its contract, with A6.40's hypotheses (connected locally Noetherian `S`, `n` invertible) |

- Folder change since `560cf8e`: 0 lines; against `main`: 37 insertions, 3 deletions in the README, one heading added (A6.40), no layer removed or retitled, no Lean declaration changed.
- Pull request text: the three sentences about this roadmap (A1.2; `gap:ordinary-cm-pairings` → A3.5; saturation of Hom → §A6.40) were read in the description in full and agree with the head; the general sentence on added lines covers the Downstream consumers line. No section removed or renumbered, no supplier added or dropped in this folder.
- Files changed outside the folder since `560cf8e` (five READMEs): no added or removed line changes a citation of this roadmap (the three lines that mention it cite A2.4, A3.3–A3.4, A5.1–A5.4 and others, all present as headings at this head).
- Automatic checks: all passed at this head; the bare `import Mathlib` is a note about form only.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 21 warnings, all `declaration uses sorry`; no `set_option`. The file is unchanged, so the one-tactic probe and the `#check` comparison were not rerun.
- Overlaps: no id cited here is dropped by an open pull request, none of this roadmap's ids is dropped, and the two ids added twice (DiophantineApproximationAndTranscendence §5.8, PadicHodgeTheory §8.4) are in other folders.

Overlap check: read PELModuli, JacobianChallengePartII, FaltingsFinitenessAndIsogenyTheorems (as in the previous review; no change bears on them); nothing shared.

Source independence: changed passages only; no passage of the folder changed since `560cf8e`, so 0 passages were compared with 0 sources; no layer added, removed or reordered, so the arrangement was not compared. Largest share of the README's source mentions as the previous report counted it: Milne, *Abelian varieties* (41; Faltings–Chai 37).

Research link: A6.40 is the integrality step of endomorphism-preserving specialization (Noot 1995, Proposition 1.3 and Corollary 1.5, as FaltingsFinitenessAndIsogenyTheoremsPartII §8.2 cites them), used to pass Faltings's Tate and isogeny theorems from number fields to finitely generated fields. Rests on the consumer README's §8.2 and this README's Downstream consumers.

## Not verifiable

- The fifteen seeded-sample targets lie in text unchanged since the previous review; an incremental re-review does not re-read them.
- Which of 77 and 78 is the intended count: the description does not say what it counts as one declaration.

## Source issues

- none

## For the human reviewers

- none
