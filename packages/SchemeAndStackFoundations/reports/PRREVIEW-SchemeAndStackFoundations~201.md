# Review of SchemeAndStackFoundations (pull request #9165 at 00fcf61)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 59 lines changed since `3bb30fc`. The one finding of the previous review is repaired: the three statements of §0.32 now have signatures in `Suggested.lean`, which elaborate, agree with the README and are not closed by one tactic; the new finiteness argument in the route of (b) is correct and its Tau Ceti input exists at the pin with the hypotheses used. Two small corrections remain (the shared id 0.32, and a sentence of the description), no format notes, and nothing is left for a human to decide.

## C01 — Five other open pull requests give a different addition the same id 0.32

In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, the heading "0.32 Idempotents of tensor products over a field and geometric connectedness" (line 2661) shares its id with the additions of #4629, #7685, #7690, #7710 and #8268 to the same layer, each on another subject. The second to merge renumbers its addition and its citations (here: the citations of §0.32 in ResolutionInPositiveCharacteristicPartVI, including "§0.32(b)" in its §2.2). The description already says so; nothing changes before the rebase.

## C02 — The description says the supplier folders gain only a README section, but this folder now also gains three Lean declarations

The description says of the five supplier additions: "a new section at the end of a layer in each; … nothing else in those folders changes". At this head `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` also changes: three import lines in its header and the theorems `separable_elements_subalgebra`, `idempotent_mem_separable_tensor` and `geometrically_connected_of_separably_closed` at the end of Layer 0. A sentence that would be right: "SchemeAndStackFoundations also gains the three signatures of its new §0.32 in `Suggested.lean`, with the Mathlib imports they need."

## Previous findings

- R01 — repaired: `Suggested.lean` lines 540–569 state `separable_elements_subalgebra`, `idempotent_mem_separable_tensor` and `geometrically_connected_of_separably_closed` on native carriers; the file elaborates and each signature keeps its hypotheses.
- C01 — not repaired (a matter for the merge): the heading "0.32 Idempotents of tensor products over a field and geometric connectedness" still shares its id with five other open additions; written again as C01.
- C02 — repaired: §0.32 now labels its statements "(a)", "(b)", "(c)" in the order the consumer's contract uses, so "SchemeAndStackFoundations §0.32(b)" resolves to the tensor-idempotent statement.
- C03 — repaired: the route now bounds every finite étale subalgebra of `S′` by the relative algebraic closures of `K` in the fraction fields of the minimal-prime quotients, citing `TauCeti.finiteDimensional_algebraicClosure`, also on the *Needs:* line.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `separable_elements_subalgebra` (Lean) | `S = 0`; `S = K[ε]/(ε²)`; `S = K[t]` | `minpoly(0) = 1`, separable, `E = ⊤ = ⊥`; `minpoly(a+bε) = (X−a)²` for `b ≠ 0`, so `E = K`; `minpoly(t) = 0`, not separable, `E = K` | `IsSeparable K s` is the README's "algebraic with separable minimal polynomial"; existential determines `E` | none |
| same, not in the library | Mathlib `isSeparable_add`, `isSeparable_mul`, `separableClosure` | all three need a field `E`; `simp`, `rfl`, `infer_instance` fail on the statement | not padding, no duplicate | none |
| `idempotent_mem_separable_tensor` (Lean) | `K = ℚ`, `S = T = ℚ(i)`; `S = K[ε]/(ε²)`, `T = K×K`; `T = 0` | `E = ⊤`, map onto, `e = (1 − i⊗i)/2` hit; `S⊗T = S×S` has 4 idempotents, `E⊗T = K×K` has the same 4; `0 ↦ 0` | hypothesis `hE` fixes `E` without containing the conclusion; matches (b) | none |
| `geometrically_connected_of_separably_closed` (Lean) | `S = K[t]`, `T = K×K`; `T = 0`; `S = 0`; `K = ℚ`, `S = ℚ(i)` | 4 idempotents `= 1⊗(a,b)`; `e = 0 = 1⊗0`; excluded by `[Nontrivial S]` (`Spec 0 = ∅`); `hS` fails at `i`, and `S⊗S` has 4 idempotents against 2 in `T` | both directions of the iff hold: `(1⊗t)² = 1⊗t²`; hypotheses of (c) all present | none |
| finiteness step of the route of (b) | `S′ = ℚ(i)[t] × ℚ[ε]/(ε²)`; `S′ = ℚ[x,y]/(xy)`; `S′ = 0` | fraction fields `ℚ(i)(t)`, `ℚ`: closures of dimension 2 and 1, bound 3, `S′_s = ℚ(i)×ℚ` of dimension 3; fields `ℚ(y)`, `ℚ(x)`: bound 2, `S′_s = ℚ` of dimension 1; empty product, bound 0, `S′_s = 0` | an upper bound, attained in the first case; kernel is the nilradical and meets a reduced subalgebra in 0 | none |
| directed union in the same step | separable `x`, `y` | `K[x] ≅ K[X]/minpoly` étale; `K[x,y]` a quotient of `K[x]⊗K[y]`, étale and containing both | union of subalgebras of dimension ≤ bound is one of them, hence finite étale | none |
| consumer's "§0.32(b)" | ResolutionInPositiveCharacteristicPartVI §2.2 | cites "every idempotent lies in `S_s ⊗_K T`"; the supplier's (b) states exactly that for every commutative `T` | citation resolves | none |

The rows of the previous review for the untouched statements, routes and Checks of §0.32 stand as in the previous review, of `3bb30fc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.32 | Tau Ceti `TauCeti.finiteDimensional_algebraicClosure` (a library declaration; the section cites no other roadmap) | yes, `TauCeti/FieldTheory/AlgebraicClosure.lean` | yes: for fields `k ⊆ K` with `Algebra.EssFiniteType k K`, `algebraicClosure k K` is finite-dimensional over `k` | applied to the fraction field of each minimal-prime quotient of a finitely generated `K`-algebra |

- Library declarations opened at the pin: 5 (Tau Ceti `FieldTheory/AlgebraicClosure.lean`, `RingTheory/Idempotents/Connected/ScalarExtension.lean`; Mathlib `AlgebraicGeometry/Geometrically/Connected.lean`, `FieldTheory/SeparableDegree.lean`, `FieldTheory/SeparableClosure.lean`).
- Elaboration: `Suggested.lean` elaborates with 69 `sorry` warnings and no error; `#check @name` on the three new declarations shows every binder of the source kept (`K S` in one universe and `[Nontrivial S]` in the third).
- One-tactic probe: `simp`, `rfl` and `infer_instance` close none of the three new theorems, nor either half of the third.
- Seeded sample: none of the fifteen sampled sections lies in the changed passages; §0.32 was read in full instead. No new source locator is added by the change.
- Cross-roadmap citations resolved: the nine places ResolutionInPositiveCharacteristicPartVI cites §0.32, including its contract's clauses (a)–(c); no declaration of these three names exists in another roadmap's `Suggested.lean` in this pull request.
- Automatic checks: every check of the worker passed, including the targeted build, the dependency check, the section check and the supplier-gap check. Run again: `depcheck: 169 roadmaps, 978 edges, 0 problem(s)`; `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD block)`.
- Record: against the merge base the folder has 94 insertions and no deletion; no layer or item removed; no fingerprint of an existing unit changes; no file outside the pull request's own folders changes.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII; nothing shared. The five other additions under the id 0.32 have other subjects (C01).

Source independence: changed passages only; 2 passages compared with 1 source (the finiteness argument and the three docstrings, against Stacks Algebra §10.48), none shared; largest share stacks-project, 3 of 3 locators of §0.32; arrangement not compared again, since no layer is added, removed or reordered.

Research link: the README supplies algebraic geometry for arithmetic roadmaps, including de Jong's alterations (1996). The added separable-constant criterion is used in the proof of Stacks, Varieties Lemma 33.7.17 (04PZ), and supplies ResolutionInPositiveCharacteristicPartVI §2.2. This line rests on the README, the consumer and the source proof.

Scope: mainstream mathematics — headlines include de Jong's alterations, Publ. Math. IHÉS 83 (1996) (venue from the README's Numdam link); the added §0.32 is commutative algebra, its parts stated in Stacks Algebra Lemmas 10.48.2, 10.48.6 and the proof of Varieties Lemma 33.7.17, read at stacks.math.columbia.edu; nothing rests on the author's own work.

## Filed text

Filed text: none found.

## Not verifiable

- none within the changed passages; the unchanged remainder was not reviewed again.

## Source issues

- none

## For the human reviewers

- none
