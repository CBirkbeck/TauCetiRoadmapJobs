# Review of KatoEulerSystems (pull request #6704 at cdbdb5a)

**Verdict:** accepted

**Summary.** Accepted. This round read the pull request's title and description against this head; the folder itself has not changed since the head the previous review read (`9c74256`). Every sentence of the description that bears on KatoEulerSystems holds at this head, including the sentence on BernoulliBoundsForClassGroupEigenspaces 13.1 that the previous review asked for, and the counts in the title hold for the whole change. There are no findings and no small corrections; two format notes are carried over, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: README, 4.10 (the proof, "lowers the weights by `2r`"): "weights" means Frobenius weights, but the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight

"lowers the Frobenius weights by `2r`" would be unambiguous. The sentence is `main`'s text, which this pull request does not touch; it belongs in a separate pull request.

## N02 — The corrected coefficient `a₅ = −1` has no locator

The second Check of 4.1a and the correction in the Brown–Ghate reference entry state `a₅ = −1` for the form in `S₃(38, χ₋₁₉)` without saying where a reader can confirm it. The LMFDB label 38.3.b.a would do, as 4.1 does for 243.2.a.d; or the one-line reason that `χ₋₁₉(5) = 1` makes `a₅` real, hence rational, so `a₅² = −8` is impossible.

## Previous findings

The review of `9c74256` had no finding. Its other remarks:

- C01 — repaired: the description now says that BernoulliBoundsForClassGroupEigenspaces "also states on `main`, in its 13.1, that Momose's quaternion algebra … splits at every place at which the restriction … is reducible", and that #3027 makes 13.1 cite §4.1a.
- N01 — not repaired (untouched text of `main`): carried as N01.
- N02 — not repaired: carried as N02.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| Title: "19 sections in twelve roadmaps" | headings added from the merge base `2eed295` to this head | 5 (PhiGamma §§6.4, 6.4a, 6.4b, 6.5, 6.6) + 3 (LubinTate) + 2 (IntegralIwasawaTheory) + 9 single = 19; roadmaps 3 + 9 = 12 | holds |
| "changes citations in three more"; "two `Suggested.lean` docstrings" | files changed against the merge base | 15 READMEs = 12 + 3; `Suggested.lean` changed in DeformationAndDerivedPatchingAlgebra and VonNeumannAlgebras only | holds |
| "KatoEulerSystems §4.1a: Momose's algebra splits at ordinary places (Brown–Ghate, Ribet)" | the folder's diff against `main` | one heading added (4.1a), 54 insertions, 2 deletions (Layer 4 Dependencies gains §5.1; Brown–Ghate entry extended); no Lean change | holds |
| "Four READMEs that `main` has changed since (… KatoEulerSystems …) are merged … without conflict" | #3027's merge base `05dde72` against this pull request's `2eed295` | of the 15 READMEs exactly four differ: DeformationAndDerivedPatchingAlgebra, IntegralIwasawaTheory, KatoEulerSystems (69+, 3−), PadicFamilies | holds |
| "carried unchanged from #3027, except in thirteen roadmaps" (KatoEulerSystems not among them) | this head's README against #3027's (`5181fd7`) | the hunks are §4.10 and its citations: 69 added lines, 3 replaced, which are `main`'s 72; 4.1a and its reference entries identical | holds |
| BernoulliBounds 13.1 sentence (previous C01) | that roadmap on `main` and at the head of #3027 | `main`: Layer 13 "splits at every place at which the local Galois representation at `p` is reducible", claimed in the ownership paragraph; #3027: 13.1 needs line cites §4.1a "at the ordinary places above primes not dividing the level" | holds |
| 4.1a, Check 2 (the statement the description cites), recomputed | `S₃(38, χ₋₁₉)`, `p = 5` | `−19 ≡ 1 (mod 5)`, so `χ₋₁₉(5) = 1` and `a₅` is real; `a₅ = −1`, `v₅ = 0`; `5 ∤ 38` | ordinary at 5; B split at 5 as stated |

The rows for the statements of the folder stand as in the previous review, of `9c74256`: the diff since then changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1a (unchanged this round) | AutomorphicGaloisRepresentations §5.1 | yes, at this head | yes: classical `k ≥ 2`, `p ∤ N`, `a_p` a λ-adic unit; `0 → V⁺ → V → V⁻ → 0` with unramified quotient | the commit to that folder since `9c74256` changes one line of §5.2, not §5.1 |

- Folder change since `9c74256`: 0 lines. Files changed outside the folder since then: 13, all in the pull request's own folders; none outside them.
- Description sentences read against the head: the opening, the KatoEulerSystems bullet, "Sources and generality", "What it leaves for the rest", the comparison with #3027, "Checks run". None contradicted for this folder; no change of the folder left unstated (no section removed or renumbered, no Lean declaration removed, no supplier added or dropped).
- Other open pull requests: #3027 and this pull request both change the folder; the description states that whichever merges second is rebased, and a trial merge of #3027 with `main` merges this README automatically.
- Record: against the merge base no layer or item is removed or retitled.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: only `declaration uses sorry`, at lines 52 and 77. The three elaborated signatures are unchanged and none lost a binder.
- Seeded sample: no sampled target lies in or cites a changed passage (there is none).
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach, PadicFamilies; nothing shared with those. BernoulliBoundsForClassGroupEigenspaces 13.1 on `main` owns the splitting at reducible places and KatoEulerSystems §4.1a its ordinary good-reduction case; the description says so and #3027 makes the later roadmap cite the earlier.

Source independence: changed passages only: none changed since `9c74256`, so no new passage was compared; the previous review compared 7 passages with 3 sources, none shared. Largest share Kato2004, roughly 90 of about 265 locators (rough count); contents not compared, since no layer is added, removed or reordered.

Research link: 4.1a makes Momose's quaternion algebra split, hence (by admissible_of_split of 4.1) Kato's fixed-space hypothesis 13.4(v) hold, at every ordinary place of a non-CM newform; it rests on Brown–Ghate (2003), Theorem 3.3.1 and Ribet (1981), Theorem 6, and feeds Kato's (2004) Theorems 12.4–12.5. Based on the README and BrownGhate2003 §3.3.

Scope: mainstream mathematics — the one section added, 4.1a, is number theory stated in Brown–Ghate, Ann. Inst. Fourier 53 (2003), 1615–1676, Theorem 3.3.1 (venue read from the Numdam record and the printed pages), and Ribet, Progr. Math. 12 (Birkhäuser, 1981), Theorem 6; no cited work is the pull request author's; it serves Kato (Astérisque 295, 2004).

## Not verifiable

- Ribet 1980 (Math. Ann. 253), Theorem 5.1, and Momose, Theorem 4.1: cited in 4.1a only "as stated in Brown–Ghate, Theorem 2.3.6", which the previous review checked; Ribet 1980 is paywalled and Momose's paper is not among the roadmap's recorded sources.

## Source issues

- **Misprint** in BrownGhate2003 at Example 4.3.4, p. 1674: the source says `a₅² = −8` for the primitive form in `S₃(38, χ₋₁₉)` and deduces ordinarity at 5; it should be `a₃² = −8`, with `a₅ = −1` a 5-adic unit; affects nothing.

## For the human reviewers

- none
