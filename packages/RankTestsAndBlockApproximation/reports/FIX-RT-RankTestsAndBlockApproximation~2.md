# FIX-RT-RankTestsAndBlockApproximation~2: repair of red-team round 2

Both reviews (RT-RankTestsAndBlockApproximation~2a and ~2b) raise no finding (no R or F item). Between them they list four small corrections and three format notes, of which one pair overlaps (2a/C01 = 2b/C01), so six items are settled. Each item was checked against the sources and the pinned library, found true, and applied, and each has its own section below. Only `packages/RankTestsAndBlockApproximation/README.md` changed (9 lines). `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are untouched.

## RT-RankTestsAndBlockApproximation~2a/C01, RT-RankTestsAndBlockApproximation~2b/C01 (small correction) — applied

Comparison paragraph: "Its exchange obstruction (Definition 2.11 and Lemma 2.12, p. 10) corresponds to 5.4–6.2" → a sentence saying that the manuscript's block approximation (Definition 2.11, p. 10) concerns operators on A ⊗ B and corresponds to 6.1–6.2. Its counterpart of 1.3 is simultaneous approximation (Definition 2.3, p. 8). The exchange obstruction is now cited as Lemma 2.12 alone.

Verified: OAI26TCD Definition 2.3 is titled simultaneous approximation (OAI26TCD line 387, printed p. 8), and Definition 2.11 is titled block approximation, a property of operators on A ⊗ B (line 526, printed p. 10). The title and the Summary are unchanged: the title is the roadmap's own, and the new clause says which notion it names.

## RT-RankTestsAndBlockApproximation~2a/C02 (small correction) — applied

6.3, first Check: "The family with A_(j₀) = 1_S … reads j₀ with errors (0, 0), and only j₀" → "For S nonempty, the family …, and only j₀. For S empty every family reads every j, all ranks and bounds being 0."

Verified: if S is empty, every rank and every bound is 0, so the family reads every j. The theorem of 6.3 already assumes S nonempty, so no stated result changes.

## RT-RankTestsAndBlockApproximation~2b/C02 (small correction) — applied

Locators of 6.3 and 6.2: "for fields of prime characteristic" → "for infinite fields of prime characteristic", in both.

Verified at commit 25d68c0: `theorem no_letters [Nonempty S] [Prices.Existence] [Fact (ringChar k).Prime] [Infinite k]` (Decoding/Letters.lean; worker extraction line 195). I searched every locator for the same pattern. Rectangles/Recipe.lean `impossible` (worker extraction line 158) also receives `[Infinite k]`, from the section `variable [Infinite k]` (line 138), so the locator of 6.2 had the same omission. `shear_hard` (Rectangles/Shear.lean) has no infiniteness hypothesis, and Compression/Proof.lean `impossible` has `[IsAlgClosed k]`. Their locators (5.4, 8.7) were already right.

## RT-RankTestsAndBlockApproximation~2a/N01 (format note) — applied

Opening of Layer 8: "transition matrices over a corner algebra" → "transition matrices over a commutative k-algebra R", the algebra of 8.2.

Neither file has another occurrence of "corner algebra". The other uses of "corner" are geometric corners (4.1, 5.2) and the arrow-extension corner c (Tau Ceti list).

## RT-RankTestsAndBlockApproximation~2a/N02 (format note) — applied

8.6, test operator: "Σ_j Σ_t (⊗_i act(coeff(r, j, t, i)))" → "Σ_j Σ_(θ ∈ Term) (⊗_i act(coeff(r, j, θ, i))), the index θ running over the terms of D and t over the tags". 7.2, Check label: "The smallest large n" → "The condition n⁵ ≥ 1000", now adding that the third condition forces far more (the next Check).

In 8.6, t now denotes only tags. I did not use u, which 8.6(f) already uses for an element of R. θ occurs nowhere else in the README.

## RT-RankTestsAndBlockApproximation~2b/N01 (format note) — applied

8.7, needs line: "4.1, 6.2, 7.2, 7.3, 8.2, …" → "4.1, 6.2, 7.2, 7.3, 8.1, 8.2, …"; the Dependencies paragraph of Layer 8 gains 8.1 for 8.7 in the same way.

Route (a) of 8.7 uses the score convention of 8.1 for an empty index set. 8.1 precedes 8.7 and was already reached through 8.2, so no order changes and no cycle arises.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.3 Check, perfect reader | S empty; S = {s}, J = {j₀, j₁} | S empty: rank A_j = 0 ≥ (1 − 0)·0 and 0 ≤ 0·0 for every j, so every j is read. One-point S: rank A_(j₀) = 1 ≥ 1 and rank A_(j₁) = 0 ≤ 0, so j₀ is read; j₁ would need rank A_(j₁) = 0 ≥ 1, which fails | true as restated | "For S nonempty" plus the empty case |
| 6.2 and 6.3 locators | the library's binders | Recipe.lean `impossible`: `[Infinite k]` from the section variable plus `[Prices.Existence] [Fact (ringChar k).Prime]`; Letters.lean `no_letters`: `[Infinite k]` in its signature, `h2 : ∀ j, j + j = 0` (exponent 2) | true as restated | "infinite" added to both |
| 7.2 Check, n⁵ ≥ 1000 | n = 3, 4; the third condition at any α ≥ 0 | 3⁵ = 243 < 1000 ≤ 1024 = 4⁵; n⁴·n²·n^(−10) = n^(−4) ≤ 2^(−2000) forces n ≥ 2^500, already for α = 0 | true | relabelled |
| Layer 8 opening | 8.2 | G : ℤ → matrices on M over R, with R a commutative k-algebra; C is the coefficient algebra of the test | agrees with 8.2 | "corner algebra" replaced |
| 8.6 test operator | 8.1's coeff(r, j, t, i), t ∈ Term | Δ(x)(r) = Σ_j Σ_(θ ∈ Term) (⊗_i act(coeff(r, j, θ, i)))·x_j. For the full test (one term, coefficient 1), Δ is the identity of A, which is the third Check of 8.6, unchanged | agrees | renaming only |
| 8.7 route (a) with 8.1 | I empty | #ι = #I·#B′ = 0, so score_D(S) = score_D(vac) = 0 by 8.1, and a gap needs δ ≤ 0. The charged array of 8.6(e) (d = 1 < 2^n) requires a gap, against δ > 0 | true | 8.1 added to the needs |
| comparison paragraph | OAI26TCD Definitions 2.3 and 2.11, Lemma 2.12 | the printed running heads are 8 (extraction page 8, line 344) and 10 (extraction page 10, line 457); Definition 2.11 is on operators of End(A ⊗ B); Lemma 2.12 is the exchange obstruction | true | clause added |

No definition, theorem or Lean declaration changed. No Check or worked example uses an object that changed: the changes are labels, a locator, one case added to a Check, and the comparison prose.

## Checks

- **Elaboration**: `lake env lean packages/RankTestsAndBlockApproximation/Suggested.lean`, run from the content checkout, exits with code 0. Output: nine `declaration uses 'sorry'` warnings, one for each of the nine theorems (lines 224, 232, 367, 372, 378, 392, 436, 607, 621), and no errors.
- **Signatures**: `Suggested.lean` is unchanged, and so is every one of its declarations. The elaborated types supplied with the job (59 declarations, none missing a section binder) therefore describe the file as it is, and no new `#check` comparison was needed.
- **Dependency check**: `depcheck: 64 roadmaps, 229 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- **Sections check**: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)` and `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Supplier citations of the changed sections

The changed sections (6.2 locator, 6.3, 7.2, Layer 8 opening, 8.6, 8.7, the comparison paragraph) gain no citation of another roadmap. The one changed needs line (8.7) adds only this roadmap's own 8.1.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.7 | 8.1 (this roadmap) | yes | yes | score 0 for an empty index set |

## For the maintainer

- No Lean name, section id or layer id changed, and no name that other roadmaps cite changed. `additions.json` stays `{"additions": []}`, and no supplier gap exists.
- No new construction was introduced, so no new ownership search was needed.
- No new source was cited. OAI26TCD and OAI26lib were read from the worker's cache, including the library modules Decoding/Letters.lean, Rectangles/Recipe.lean, Rectangles/Shear.lean and Compression/Proof.lean at commit 25d68c0. No `needs-references.toml` was written.
- The reviews' sections for the human reviewers (scope of the characteristic-0 and base-change forms, and the licence of the definitions that follow openai/math) were not acted on, as the brief directs.
