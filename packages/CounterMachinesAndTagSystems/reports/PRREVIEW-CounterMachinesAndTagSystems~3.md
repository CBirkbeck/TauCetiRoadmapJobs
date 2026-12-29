# Review of CounterMachinesAndTagSystems (pull request #10160 at 4acd995)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no new finding arises from the 101 changed lines. `Suggested.lean` now states halting undecidability for a fixed `2`-tag system, for a fixed cyclic tag system and uniformly for cyclic tag systems; the three statements elaborate, follow from the roadmap's own simulation theorems by a computable reduction, and none closes with one tactic. The newly cited locator in Wang 1963 was read and supports the `1`-tag decidability claim. There is one small correction (the pull request's description still names Yao and omits the new theorems) and no format note; for a human there remain the sources that could not be read and the roadmap's own explicit constant in §0.3.

## C01 — The description still names the "Barzdin–Yao–Schroeppel obstruction" and does not mention the tag and cyclic-tag undecidability theorems

The README at this head attributes the unencoded-input obstruction to Barzdin (1963) and Schroeppel (1972) only (Conventions, line 63; second Check of §0.2, line 139), and its References have no entry for Yao; the description's Layer 0 bullet still reads "respecting the Barzdin–Yao–Schroeppel obstruction". The Layer 1 bullet names no undecidability result, although the head adds `exists_twoTag_undecidable`, `exists_cyclicTag_undecidable` and `not_computable_cyclicTag_halts` (the bullets for Layers 0 and 2 name theirs). Text that would be right: "respecting the Barzdin–Schroeppel obstruction", and in the Layer 1 bullet "…and halting undecidability for a fixed `2`-tag system and for cyclic tag systems, fixed and uniform (`exists_twoTag_undecidable`, `exists_cyclicTag_undecidable`, `not_computable_cyclicTag_halts`)". The counts in the description (12 theorems, 36 declarations) agree with the head.

## Questions for the author

- §0.3 (line 151) and the References cite "Hopcroft–Ullman 1979, Chapter 5" for the classical decidability of one-counter machines. Is Chapter 5 not the chapter that defines pushdown automata and proves their equivalence with context-free grammars, with the decision algorithms in Chapter 6 (§6.3) and counter machines in §7.8? I found no legal copy of the book or of its table of contents, so I could not check which chapter states what §0.3 compares with.

## Previous findings

- R01 — repaired: "theorem exists_twoTag_undecidable", "theorem exists_cyclicTag_undecidable", "theorem not_computable_cyclicTag_halts" are stated; the docstring now lists as README-only the uniform `2`-tag and blank-counter statements and the one-counter decider.
- C01 — repaired: "a single fixed valid `FractranProg` on encoded starting values `minskyEnc T (q0, 2 ^ n, 0) = T.prime q0 * 2 ^ (2 ^ n)`, directly via §0.2".
- C02 — repaired in the README: "by Barzdin (1963) and Schroeppel (1972)" in both places; the description still carries the name (C01 above).
- C03 — repaired: "Using Cook's one-hot cyclic tag construction (2004, §2.2, pp. 7–8) together with this roadmap's empty-word halting convention, length-1 erasing-symbol condition, and two-counter composition"; the Lean docstring says the same.
- N01 — repaired: "§2.2, pp. 7–8" and "§§2.1–2.2, pp. 4–8".
- N02 — repaired for `1`-tag systems: "is decidable (Wang 1963, §2)", checked against the text; for one-counter machines a second textbook is named, whose chapter I could not check (question above).
- Questions of the previous report: §0.2 now cites Theorem Ia alone and the References give Ib as the single-register multiply/divide form; §2.1 cites Conway 1987 without section numbers and says the two-counter case specialises his register-machine compilation. Neither text could be read.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `exists_twoTag_undecidable` | `A = 0`; `A = 1`; reduction from `exists_minsky2_undecidable` | `List (Fin 0) = {[]}`, predicate computable; one letter: word is its length, computable; `n ↦ enc (q0, 2^n, 0)` computable, so a decider on words decides `n` | true; needs `A ≥ 2`, existential allows it; `simp`/`rfl` do not close | none |
| 1.2 `exists_cyclicTag_undecidable` | reduction through `exists_cyclicTag_simulating_minsky2`; phase `0` | same start `(⟨0, _⟩, enc cfg)` on both sides; `n ↦ enc (q0, 2^n, 0)` computable | true; `decide` fails, no `Decidable` instance | none |
| 1.2 `not_computable_cyclicTag_halts` | `x.1 = []`; `x.1 = C.prods` of the fixed system | `∃ h : [] ≠ [], …` is false; `w ↦ (C.prods, w)` computable and the predicate is the fixed one by proof irrelevance | true; README "with `C.prods ≠ []`" = Lean `∃ h` | none |
| 1.1 `1`-tag criterion vs Wang §2 | `a ↦ []`, `b ↦ [b]`: `[a, a]`, `[b]`; `a ↦ none`, `b ↦ [b, b]`: `[b, a]` | halts at step 2 (empty word); never halts, `S* = [b]` non-null; `[b,a] → [a,b,b] → none` | agrees with Wang's rank criterion on total systems; partial case is the roadmap's extension | none |
| 2.1 fixed-program remark | `n = 0, 1`; `minskyEnc` unfolded | `p_{q0}·2^1·3^0`, `p_{q0}·2^2`; general `p_{q0}·2^(2^n)` matches `T.prime q * 2^c₁ * 3^c₂` at `(q0, 2^n, 0)` | true; lockstep theorem transfers `exists_minsky2_undecidable` | none |
| 0.2 locator and Yao removal | Summary, Conventions, Check, References | no "Yao" left in the folder; Theorem Ia in §0.2, Ib in §2.1 and References | consistent | none |

The rows for the untouched statements stand as in the previous review, of `63f9df6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none) | no `*Needs:*` line of a changed section cites another roadmap | | | Mathlib and own sections only |

- Source locators checked against the text: 1 new (Wang 1963, §2, printed pp. 66–67, read in the GDZ scan: the section proves decidability for deletion number 1, with the halting criterion on p. 67); Cook 2004 §2.2 pp. 7–8 as read in the previous round.
- Library: no new declaration cited; `ComputablePred`, `StateTransition.eval`, `Primcodable (List (List Bool) × List Bool)` used by the new statements resolve (the file elaborates).
- Cross-roadmap citations: none added or changed.
- Automatic checks: all passed; rerun here: `depcheck: 168 roadmaps, 1150 edges, 0 problem(s)`; `sections: 0 finding(s)`; the targeted build and the supplier-gap check passed.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (12 theorems); on a copy, `first | simp | rfl | exact ComputablePred.halting_problem _ | decide` closes none of the three new theorems; their `#check` types agree with README §§1.1–1.2, no binder lost.
- Nothing outside the folder changes; `metadata.toml` has `topic = "math.LO"`, `core = true`.
- Overlap check: read TuringMachines, ComputabilityTheory, DegreeTheory, HigherRecursionTheory; nothing shared (as in the previous review; the change adds no object).
- Filed text: none found.

Source independence: changed passages only: 3 passages compared with 2 sources (the `1`-tag sentence of §1.1 with Wang 1963 §2; the reworded §1.2 lead-in and Lean docstring with Cook 2004 §2.2), none shared; largest share Minsky 1961/1967, text and contents not readable; no layer added, removed or reordered.

Research link: Layer 0 is Minsky's two-counter universality (Minsky 1961); Layer 1 is the `2`-tag universality of Cocke–Minsky 1964 and the cyclic tag systems Cook 2004 uses for Rule 110; Layer 2 is Conway 1987. Rests on the README's references and on Cook 2004 §2 as read.

Scope: mainstream mathematics — computability theory (logic). Minsky, Ann. of Math. 74 (1961), Cocke–Minsky, J. ACM 11 (1964), Conway, Springer (1987): DOIs resolve to JSTOR, ACM, Springer; Cook, Complex Systems 15 (2004) 1–40, read in the publisher's copy. No cited author matches the pull request's author. Lowest rung sits on Mathlib's `Nat.Partrec.Code`.

## Filed text

Filed text: none found.

## Not verifiable

- Minsky 1961 (JSTOR only) and Minsky 1967 (no legal copy found): Theorems Ia and Ib and Chapter 14 were not checked against the text.
- Hopcroft–Ullman 1979 (Addison-Wesley, no legal copy or contents page found): the locator "Chapter 5" was not checked.
- Cocke–Minsky 1964, Conway 1987 and 1972, Barzdin 1963, Schroeppel 1972: unread, as in the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, Minsky 1961/1967, could not be read, so wording and arrangement were compared only with Cook 2004 and, for the changed passages, Wang 1963.
- Scope: the horizon `c₀ S + S³ + 3 S² + 2 S + 1` of §0.3 and the three-pass tag encoding of §1.1 are the roadmap's own; README §§0.3 and 1.1 say so. The classical results they prove are refereed; these forms are not.
