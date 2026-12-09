# Review of ModularDataClassificationCertificates (pull request #4815 at c093044)

**Verdict:** accepted

**Summary.** Accepted: the finding of the previous round is repaired (the twelve lift relations are now stated in `Suggested.lean`, with the exponent `ζ₄^(−α)`, and the statement is true), and its two small corrections and its format note are applied without introducing a new defect. One small correction remains, on the divisibility `N | ord(ρ_α(t))` of 2.1, and there is one question for the author; neither blocks. The scope questions of the earlier rounds remain with the human reviewers.

## C01 — In 2.1 the sentence "Prove unitarity, symmetry and N|ord(ρ_α(t))" now stands under CoreConditions, whose N is only an exponent of the twists

The opening of 2.1 was changed from an NRWAdmissible datum to "a datum satisfying CoreConditions" (line 111), which is right for the three relations. The next sentence (lines 119–120) asks for unitarity and for `N | ord(ρ_α(t))`, and these need more: the Lean predicate `CoreConditions N a` only says `θᵢ^N = 1`, so `N` may be a proper multiple of the order of `T`, or 0. For the rank-one datum, `CoreConditions 5` holds, `p⁺ = D = 1`, `c = 0`, and `ρ₀(t) = (1)` has order 1, which 5 does not divide; and with `N = 0` the predicate does not say that the twists have modulus 1, which unitarity of `ρ_α(t)` uses. Under the Conventions (`N = ord(T)`) the sentence is true.

Would you add the hypothesis to that sentence, for instance "for `T` of finite order `N = ord(T)`, prove unitarity, symmetry and `N | ord(ρ_α(t))`"?

## Questions for the author

- 2.1 owns the statement that each irreducible representation of `SL₂(ℤ/n)` used has a basis with `ρ(t)` diagonal and `ρ(s)` symmetric. The source asserts this after Definition II.5 as something found, without proof or citation. Is a published theorem intended as the route (a locator would help an implementer), or is the claim restricted to the finitely many irreducibles of dimension at most 12? I did not look for a reference.

## Previous findings

- R01 — repaired: `lift_relations` is in `Suggested.lean` under `CoreConditions`, with `exp(−2πiα/4)/D`; the docstring says "the full LiftConditions predicate additionally needs level, conductor and Galois carriers"; 2.1 names it.
- C01 — repaired: 3.2 lists Lemmas VI.3 and VI.4 among the inputs and says "Prove all §VI.B/Table VII unrealizable-case exclusions from the listed general categorical inputs; none of those individual exclusions is assumed."
- C02 — repaired: 2.1 states the decomposition ("unitarily equivalent to a direct sum ρ_isum of irreducible representations, with ρ_isum(t) diagonal and ρ_isum(s) symmetric") and cites Definition II.5 and equation (41).
- N01 — repaired: 3.1 lists its five Lean names, EGNO is in the reference list, and the docstring says "§2.2 needs an integral fusion-ring carrier".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 / `lift_relations` | ℤ/3, Fibonacci `h=2/5`, rank one; all 12 α; both signs | `−α`: max error 1e−14 (`|p⁺|` = 1.7321, 1.9021, 1; `c` = 2, 2.8, 0); `+α`: error 2.0; by hand `(ρsρt)³ = e^(−πiα)S²/D²` | true; convention pinned | none |
| 2.1 `N \| ord(ρ_α(t))` under CoreConditions | rank one, `N = 5`; `N = 0` | `ρ₀(t) = 1`, order 1, `5 ∤ 1`; `N = 0` leaves `|θᵢ|` free in the predicate | true only for `N = ord(T)` | C01 |
| 2.1 decomposition | Definition II.5, (39)–(41) | source: `ρ_pMD = Uρ_isumU†`, pMD = MD conjugated by signed diagonal `V` (unitary), so `ρ_α = U′ρ_isumU′†` | agrees; symmetric basis an owned target | question |
| 3.2 rank eight, `[1,2,2,3],[1,2,2,3]` | grading ℤ/2 | two invertibles, one per component; `Sym(C₀) = C_pt ∩ C₀` trivial, `C₀` modular, dim 18 = 2·3², solvable, needs a second invertible | argument sound; source prints VI.2(c) | none |
| 3.2 Lemma VI.3 as restated | ℤ/4 with fermion generator; (ℤ/2)² | θ a character to ±1 on a symmetric pointed category; kernel of index ≤ 2 in a group of order ≥ 4 has an element of order 2 (`χ²` in ℤ/4) | true | none |
| 3.2 exclusions from listed inputs | §VI.B cases 1–6 | each uses only VI.1, VI.2(a),(b),(d),(e), VI.3, VI.4, `p^a q^b` solvability; rank ten first case: (b) then VI.4 puts the dimension-6 object in `C₀` | derivable | none |

The rows for the untouched statements stand as in the previous review, of `39f84e8`.

- Source locators checked against the text: 9 (Ng–Rowell–Wen v2: Definition II.5, equations (39)–(41), §III steps 1–3, §VI.A item 5, Lemma VI.1, Proposition VI.2(a)–(e), Lemmas VI.3–VI.4, §VI.B cases 1–6 with the pointer to [91]).
- Library declarations opened at the pin: none new; `lift_relations` uses only `Matrix`, `Complex.exp`, `Real.pi` and the file's definitions.
- Cross-roadmap citations resolved: unchanged by the diff (BraidedFusionAndModularData §§1.1, 2.2, 3.1–3.2, PivotalSpherical Layer 10).
- Dependency check: `depcheck: 37 roadmaps, 168 edges, 0 problem(s)`; no change outside the folder; the automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings only; the elaborated type of `lift_relations` keeps `[NeZero r]` and all five hypotheses (`chargeMatrix` drops `[NeZero r]`, which it does not use); `simp`, `simp_all` with the core predicate unfolded, `aesop` and `simp` after introducing the two matrices do not close `lift_relations`.
- Pull request text: read against this head (five `sorry` theorems, three files, VI.2(a) for rank eight, EGNO in the references); no sentence contradicted.
- Overlap check: read BraidedFusionAndModularData, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (no roadmap on main is close); the categorical S-matrix, Verlinde formula, Gauss sums and `SL₂(ℤ)` presentation are owned by BraidedFusionAndModularData and cited; numerical admissibility, raw equivalence, linear lifts and the lists are this roadmap's; nothing else shared.
- Source independence: changed passages only: 4 passages compared with 1 source (Ng–Rowell–Wen v2), none shared beyond forced statements; largest share Ng–Rowell–Wen v2 as before; no layer added, removed or reordered, so the contents were not compared again.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023, modular data up to rank 12), 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023; J. Math. Phys. 2026); rests on the README and both texts.

## Not verifiable

- Table VII against §VI.B: that the six groups of cases in §VI.B exhaust the unrealizable rows of Table VII rests on the source's own sentence; the table was not compared row by row.
- Appendix G for ranks 3–12 and §§IV–V of Ng–Rowell–Wen v2, as in the previous review.
- Ng–Rowell–Wen v2 is not in the roadmap's source manifest; it was read from a text extraction of the arXiv PDF.

## Source issues

- **Misprint** in Ng–Rowell–Wen v2 (arXiv:2308.09670v2) at §VI.B item 2 (Rank 8), p. 42: the source says part (c) of Proposition VI.2 makes the trivial component modular; it should be part (a); affects nothing.
- **Gap** in Ng–Rowell–Wen v2 (arXiv:2308.09670v2) at §VI.B item 4 (rank 10), first case, p. 43: the source says parts (b) and (c) of Proposition VI.2 exclude the case; it should be (b), then Lemma VI.4 for the single object of dimension 6 outside the trivial component; affects the proof.
- **Misprint** in Ng–Rowell–Wen v2 (arXiv:2308.09670v2) at equations (16)–(17), Proposition II.4: the source says the lifts send `s` to a multiple by `ζ₄^α`; it should be `ζ₄^(−α)`, as in its equation (39); affects a stated result.
- **Misprint** in Ng–Rowell–Wen v2 (arXiv:2308.09670v2) at equation (2), Proposition II.1 item 5: the source says the square of `S` times `D²` is the charge conjugation; it should be the square of `S` divided by `D²`; affects nothing.

## For the human reviewers

- Scope: the headline lists come from a computer search (GAP); Ng–Rowell–Wen v2 is an arXiv preprint of 828 pages, most of it tables, and states completeness in its abstract and introduction, not as a numbered theorem.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe several hundred pages of its tables. The preprint's licence was not examined.
- Scope: at rank 12 the source's own completeness is conditional (levels 5, 7, 14, bounded search); the roadmap states the restricted theorem only (README 3.2).
