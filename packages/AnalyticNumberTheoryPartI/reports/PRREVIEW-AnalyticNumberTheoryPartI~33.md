# Review of AnalyticNumberTheoryPartI (pull request #4811 at 953bb29)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `27d4498`, together with the pull request's title and description. The change states Linnik's theorem of §1.10 in `Suggested.lean` as `linnik_least_prime` and names that signature in the README; the Lean statement was recomputed on small moduli, agrees with the README in generality, and the file elaborates, so no finding remains. The earlier finding on the second owner of Linnik's theorem is deferred to changes outside this folder and is not counted. There are two small corrections (one on the description, one in untouched text) and three format notes (all in untouched text), none blocking. Nothing is left for a human to decide.

## C01 — The description's note on Linnik's theorem says the two changes to the README do not conflict, and leaves out that the two heads now conflict in `Suggested.lean`

A reader of the note concludes that this folder merges cleanly with the open revision #3027 in either order; since `linnik_least_prime` was added it does not. Both heads rewrite the same sentence of the module docstring of `TauCetiRoadmap/AnalyticNumberTheoryPartI/Suggested.lean` (the Layer 1 list, lines 26–29 here): this head ends it with "the conditional RH/GRH prime estimates and Linnik's polynomial bound for the least prime in a reduced residue class (§1.10)", #3027 inserts "the Deuring–Heilbronn repulsion for one modulus, Linnik's theorem on the least prime in a progression" earlier in it. A three-way merge of the two heads over the merge base gives exactly one conflict, in that sentence; the declarations themselves (`linnik_least_prime` after `zeta_explicit_formula_laplace`, #3027's `deuring_heilbronn_repulsion` and `exists_prime_modEq_le` after the density statement) merge without conflict. The sentence "The two changes to that README do not conflict textually, so both sections would stand if both pull requests merged" is true of the README only.

The smallest repair is one sentence after it, for example: "The two changes to its `Suggested.lean` conflict in one sentence of the module docstring, the list of Layer 1 statements; whichever merges second keeps both additions to that list." The description as quoted to this review is cut before its end; if the part after the cut already says this, nothing is needed.

## C02 — Untouched text: §0.6 places Bombieri's Landau–Page lemma in the wrong section

In README.md, §0.6 (line 150) cites "Bombieri §5 p.39". In Bombieri 1987 ([99]) the Landau–Page lemma stands at the opening of §6, "Applications. Le théorème de Linnik", printed p. 39, directly after Théorème 13, which the source line of §1.10 cites correctly. The repair is "Bombieri §6 p.39". Carried over; for a separate pull request.

## N01 — Untouched text: the References entry [99] names only "§10, Théorème 20"

§1.10 and the new docstring of `linnik_least_prime` cite [99] for §6, Théorème 13, p. 39; the References entry (line 3572) could list both locators. Carried over.

## N02 — Untouched text: the Tau Ceti input of §0.34c is listed neither under Exact supplier contracts nor in Layer 0's Dependencies

`Matrix.det_gram_le_prod_norm_sq` is named in §0.34c (line 792) and in Layer 0's Proof-route checks (line 812), but in neither of the two places a reader looks for library inputs. Carried over; for a separate pull request.

## N03 — Untouched text: §§0.6 and 0.18 cite Iwaniec–Kowalski, which has no References entry

Lines 150 and 481 cite "Iwaniec–Kowalski Theorem 5.26" and "Theorem 5.27"; the References have no entry for the book. Carried over; for a separate pull request.

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 (Linnik absent from `Suggested.lean`) — repaired: `theorem linnik_least_prime : ∃ C > (0 : ℝ), ∃ L > (0 : ℝ), ∀ m : ℕ, 2 ≤ m → ∀ a : ℤ, IsCoprime a (m : ℤ) → ∃ p : ℕ, p.Prime ∧ (p : ℤ) ≡ a [ZMOD m] ∧ (p : ℝ) ≤ C * (m : ℝ) ^ L`; the README (line 1072) names it. The repair makes the description's conflict note incomplete: C01 above.
- C02 (§0.6's "Bombieri §5 p.39") — not repaired: line 150 still reads "Bombieri §5 p.39"; untouched text, kept as C02.
- N01 ([99] entry) — not repaired: line 3572 still ends "§10, Théorème 20"; kept as N01.
- N02 (Gram determinant input) — not repaired: named at lines 792 and 812 only; kept as N02.
- N03 (Iwaniec–Kowalski) — not repaired: lines 150 and 481 unchanged; kept as N03.

## Deferred findings

- D01 — stands

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| 1 | `linnik_least_prime` (Lean) | `m=2,a=1`; `m=4,a=3`; `m=10,a=9`; `m=3,a=−1`; `m=4,a=0` | least primes 3, 3, 19, 2 (`2≡−1 [ZMOD 3]`), each `≤C·m^L` for `C=1`, `L=5`; `IsCoprime 0 4` false, class excluded | holds; coprimality needed and present |
| 2 | Lean against README §1.10 | binders | README: `C>0`, `L>0` absolute, integer `m≥2`, integer `a`, `gcd(a,m)=1`, `p≤C m^L`. Lean: `C L : ℝ` positive, quantified before `m`, `a`; `m : ℕ`, `2 ≤ m`; `a : ℤ`, `IsCoprime a ↑m` | same generality, same quantifier order |
| 3 | Junk values in `linnik_least_prime` | `m=0,1`; real power | `2 ≤ m` excludes `m=0,1`; `(m:ℝ)^L` with base `≥2`, so `Real.rpow` is the ordinary power | no junk case |
| 4 | One-tactic probe | `simp`, `rfl`, one library lemma | the pinned Mathlib has only infinitude in a class (`Nat.forall_exists_prime_gt_and_eq_mod`), no bound; `C`, `L` must be uniform in `m` | not padding |
| 5 | Docstring locator | Bombieri 1987, §6 | theorem at the opening of §6, least prime `≤k^(C₀)`, all `k≥2`, `C₀` effective; `k=2`: `3≤2^(C₀)` for `C₀≥2` | supports the statement with `C=1` |
| 6 | Module docstring sentence | Layer 1 list | names "Linnik's polynomial bound … (§1.10)"; §1.10 is the heading at README line 1070 | agrees |

The rows of the previous review for §1.10's route and Checks (its rows 1–14) are for untouched statements and stand as in the previous review, of `27d4498`.

- Source locators checked: 1 (Bombieri 1987, §6, the theorem at its opening; `bombieri1987` line 1173–1180, where the extraction misreads the theorem number). None of the fifteen seeded targets lies in the changed text.
- Library at the pin: no declaration mentioning Linnik in the pinned Mathlib or Tau Ceti (text search of both source trees); nothing to cite in place of the new statement.
- Cross-roadmap: no other roadmap on main or at an open head declares `linnik_least_prime`; RieszSumsOverPrimesAndExceptionalZeros (main) and #3027's head of this folder declare `exists_prime_modEq_le`, a different name (D01).
- Roadmap as a record: 0 layers or items removed, renumbered or retitled since the merge base; 1 heading added (§1.10); 1 Lean declaration added, 0 removed.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 159 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnalyticNumberTheoryPartI/Suggested.lean` gives 63 warnings, all `declaration uses sorry`, no error. The elaborated type of `linnik_least_prime` was compared with README §1.10 (row 2); it has no section binders to lose.
- Pull request text against the head: the title, the table row "AnalyticNumberTheoryPartI | §1.10", "`AnalyticNumberTheoryPartI/Suggested.lean` states Linnik's theorem of the new §1.10 as `linnik_least_prime`. No other Lean changes." (two Lean files changed in the pull request, the other being the ArithmeticGaloisRepresentations docstring it names), the Bombieri locator and the note naming both Lean names agree with the head; the one omission is C01. Every changed file lies in a folder the pull request names as its own.
- Overlaps: no id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros (main), ZerosOfLFunctions (main and the open revision #3027) and ExplicitNumberFields (main) for the object of the change; Linnik's theorem is shared with RieszSumsOverPrimesAndExceptionalZeros §1.7b (iii) and with #3027's §1.7b of this roadmap, owner unsettled (D01, deferred); nothing else shared.

Source independence: changed passages only; 3 passages compared (the README sentence naming the signature, the docstring of `linnik_least_prime`, the module docstring sentence) with 1 source (`bombieri1987` §6, in French), none shared; largest share `bennettsiksek2020`, 20 of 214 bracketed citations; contents not compared, since no layer is added, removed or reordered.

Research link: §1.10 is Linnik's theorem (Linnik 1944; Bombieri 1987, Théorème 13), deduced here from the exclusion of Landau–Siegel zeros (§0.34, the 2026 preprint [109]) and the log-free density estimate of Jutila 1977 and Montgomery 1969 (§1.7); GaloisSectionsPadicPeriodMaps uses it. Rests on the README and `bombieri1987`.

## Not verifiable

- The part of the pull request's description after the cut of the quotation given to this review: not read, so C01 is about the part quoted.
- Linnik 1944 and Jutila 1977 [97] were not opened; neither is cited by the changed text.

## Source issues

- none

## For the human reviewers

- none
