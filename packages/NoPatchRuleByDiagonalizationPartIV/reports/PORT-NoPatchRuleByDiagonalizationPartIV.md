# PORT-NoPatchRuleByDiagonalizationPartIV

- **Branch:** `roadmap/no-patch-rule-by-diagonalization-part-iv`, from main at `0511a23`.
- **Head commit:** `c6307c4` (`c6307c47e0d3b1bde434ed5adcddad6984ef8b8d`), "NoPatchRuleByDiagonalizationPartIV: roadmap (README, Suggested.lean, metadata)".
- **Files:** `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIV/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed, and `additions.json` is empty, so no supplier folder changed.

## Build

`lake build TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIV.Suggested`:

    Build completed successfully (2054 jobs).

There are 6 warnings, all `declaration uses 'sorry'`, at lines 146, 276, 304, 329, 371 and 399: the six headline theorems. There are no other messages.

## Gate

    gate NoPatchRuleByDiagonalizationPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

The first gate run, before the commit, failed only on `dirty=1` (the folder was untracked). After the commit it passes.

**Dependency check** (`gate --depcheck … --movable`):

    depcheck: 79 roadmaps, 292 edges, 0 problem(s)

The output has no UPWARD, CYCLE or `moved:` line.

**Section check** (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalization (#7807 at 665c444); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
    sections: 0 finding(s) against 0511a2316acb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**`roadmaps resolve`** on the ported README found no cross-roadmap citation and no Lean name that is missing everywhere.

## Draft pull request body

This roadmap serves the statements that the planned roadmaps make given named inputs:

- DivisorClassesOnSurfacesOverFiniteFields: for smooth projective schemes of dimension at most 2 over finite fields, classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1); for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds.
- ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness: statements on zeros, rank and Ш.

They are reached through the failure of the patch rule, which the diagonal argument of NoPatchRuleByDiagonalization proves. That failure reaches the end goals modulo a prime through PlanarPricesInPositiveCharacteristic, and dyadically through ArithmeticTensorProductFormula.

This roadmap is the fourth of the ten parts planned for that argument. The argument measures locality by derivations: Boolean circuits over all functions of at most max(4, w) arguments. This roadmap writes the calculus of those derivations with explicit costs: composition, quantifiers, case analysis, presentations and their tests, two's-complement arithmetic, and emissions of sparse charge vectors.

It then builds the three constructions the later parts use:

- a derivation is a system of equations with exactly one solution (5.2);
- a fast weighted enumeration with weights in {−1, 0, 1} is the value of a slab on a rectangular grid, of size (b + k + 6)⁴ and width w + 10 (6.4);
- once helper words record the arguments of every step, agreement in every pair of columns with the accepted rows forces acceptance, so one table of permissions read at short addresses decides it (7.2, 7.3).

A last layer proves the order of monomials in the scale quantities, on which the budget inequalities of the later parts rest (8.1). `Suggested.lean` states these six headline theorems against the pinned Mathlib.

## Dependencies still in pull requests

- NoPatchRuleByDiagonalization (§§1.3, 1.4, 2.1, 3.1, 3.2, 3.4)
- NoPatchRuleByDiagonalizationPartII (§5.2)
- BooleanCircuitsAndBitArithmetic (§§1.3, 1.4, 1.5, 3.1, 3.5, 4.2, 5.1)
- ArithmeticTensorPricesPartII (§8.1)

Each of these pull requests adds a new roadmap folder. No citation depends on an open revision, and the overlap report lists no other pull request that changes this roadmap. The heads I read match the heads the section check used: 665c444, 43e69c7, 9cb6560 and 571f6d5. The content checkout and `origin/main` are both at `0511a23`, and none of the four suppliers is on main there.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form:

- It states the six headline theorems (5.2, 6.4, 7.2, 7.3, 8.1(a), 8.1(b)), each with `sorry`.
- It has no sorry'd data, no `set_option`, no padding and no `lemma`.
- Its docstring says correctly that every headline is statable at the pins.

It is carried byte-for-byte; I checked with `cmp` against the package file.

**Elaborated types.** I put `#check @` for all 38 declarations at the end of the module and elaborated it once with the build command above, then removed the lines. All 38 elaborated types match the worker's signature record, compared whitespace-normalised. I also compared each theorem with its README statement, hypotheses included: 5.2 ↔ `EquationSystem.exists_of_derivable`, 6.4 ↔ `exists_slab`, 7.2 ↔ `Presentation.exists_helpers_agreesPairwise_iff`, 7.3 ↔ `Presentation.exists_permissions`, 8.1(a) ↔ `Grade.value_lt_value`, 8.1(b) ↔ `Grade.scaleValue_lt_scaleValue`. They agree. No binder is lost: every hypothesis is in the declaration's own signature. Nothing changed.

**Imports.** I appended `#min_imports` in the same way. It suggests the same Mathlib modules, except `Batteries.Data.Int` in place of `Mathlib.Data.Int.Bitwise`. A Batteries import is refused by the gate, and `Mathlib.Data.Int.Bitwise` re-exports `Int.testBit`, so the header is kept. No `TauCeti.*` module is used: the pinned Tau Ceti has comparator networks (`TauCeti/Combinatorics/ComparatorNetwork`), algebraic circuits (`TauCeti/Computability/AlgebraicCircuit`), Boolean-function degree and threshold files and ribbon graphs. It has no Boolean derivation, presentation, emission, four-port map, partition function or slab.

## Supplier replacements and duplication removals

**In this port:** none. The README keeps the citations the package already had:

- NoPatchRuleByDiagonalization for scales, derivability, presentations, emissions, port maps, panels, local rules and slabs.
- NoPatchRuleByDiagonalizationPartII §5.2 for grids as panels.
- BooleanCircuitsAndBitArithmetic for circuits, gate equations, their pairwise form, two's complement and the adder.
- ArithmeticTensorPricesPartII §8.1 for fast soups.

The Scope already records the one earlier deletion: grids as panels is cited from Part II §5.2, not owned here. `Suggested.lean` restates the definitions of NoPatchRuleByDiagonalization §§1.3, 1.4, 2.1, 3.2 and 3.4 it needs, because a roadmap file imports no other. Its namespace is this roadmap's, so no fully qualified name of a readable roadmap is reused.

**Duplication sweep, by object.** I searched with `roadmaps grep` over main and all open roadmap pull requests, and over the board packages, for:

- pairwise agreement and lifting;
- helper words and columns;
- tables of permissions and short addresses;
- the slab theorem and grid realisations;
- equation systems with exactly one solution;
- the order of monomials and grades;
- emissions;
- two's-complement digits as derivable functions.

The only hits outside this roadmap's own suppliers are other subjects:

- a lifting theorem for coprime factorisations in ComputationalNumberTheory;
- a smooth slab theorem in DifferentialGeometry;
- equation systems over groups in FreeGroupsAndLimitGroups;
- generic uses of "grade" and "monomial" in many roadmaps.

The suppliers' hits are the sections cited. Among the board packages, only this package's README holds these objects; Parts III, V, IX and X have no README yet. Loogle found no candidate in the pinned Mathlib for any of the 38 declarations; LeanSearch was unavailable (HTTP 500). The only same-name hit is Mathlib's unrelated `Small`.

**Ownership against open work.** I checked it with the 82 sibling checkouts the brief gives. This roadmap owns:

- the cost calculus (Layers 1–4);
- equation systems (Layer 5);
- grid realisations, their installation and the slab theorem (Layer 6);
- pairwise lifting and permissions (Layer 7);
- grades and the order of monomials (Layer 8).

No roadmap on main or in an open pull request states any of these. The objects it uses from others are cited, and each has one owner earlier in the merge order.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes (665c444) | yes | derivability with width and cost, monotonicity, cost 0 of A and the constants |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.5 | yes (9cb6560) | yes | derivations over Ω from S, the circuit bullet; outputs may be sources, constants included (its §1.1) |
| 1.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5 | yes | yes | composition and juxtaposition with exact gate counts; the laws from S ∪ T and the union |
| 1.5 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | the pullback bullet |
| 1.5, 2.1, 2.2, 2.3, 2.4, 4.1, 4.2, 4.4, 5.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | word presentation fast at every k ≥ #I, standard presentations, easy functions, fastness, emissions with at most k slots and amounts ≤ 2^k, zero charge at cost 0 |
| 2.1, 3.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | every z with \|z\| ≤ 2^n is toInt of a word of length n + 2; value kept by repeating the top bit |
| 3.2 | BooleanCircuitsAndBitArithmetic §5.1 | yes | yes | over B_r, r ≥ 3, addition with a carry bit in at most 2n gates |
| 4.6 | NoPatchRuleByDiagonalization §§1.4 and 3.1 | yes | yes | monotonicity; e(μ) of a soup |
| 4.6 | ArithmeticTensorPricesPartII §8.1 | yes (571f6d5) | yes | soups fast with width w and cost k |
| 5.2 | BooleanCircuitsAndBitArithmetic §3.1 | yes | yes | unique solution of the gate equations |
| 6.3 | NoPatchRuleByDiagonalizationPartII §5.2 | yes (43e69c7) | yes | G(n, m), ports 0 up, 1 right, 2 down, 3 left, terminals (0, j) for j < b ≤ m + 1: connected, a disk along the top stubs, a panel with b terminals |
| 6.3 | NoPatchRuleByDiagonalization §§2.1, 3.2 and 3.4 | yes | yes | panels for every b ∈ ℕ; local rules with integer weights and smallness; slabs, size, width and value |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | a slab within a size and a width |
| 7.2 | BooleanCircuitsAndBitArithmetic §3.5 | yes | yes | one output, fan-in ≤ r ≤ q, n + s ≥ 1, membership in the table iff agreement in every pair of columns |
| 8.1, 8.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales with 10^5000 ≤ f < T, T^f < 2^T, B(i) = 2^(iT), N = 2^(B(10⁶)) |

The prose comparisons cite BooleanCircuitsAndBitArithmetic §§3.3, 3.4, 5.3, 5.4, 5.5, 6.1, 6.3, 7.1, 7.2 and 7.3, and its Layer 9. I read each at 9cb6560, and each says what the README says of it.

**Source locators re-read.** I opened D/DSLRealize.lean of OAI26lib at commit 25d68c0 at the publisher's raw URL. Pass b of both red-team rounds could not read this file through the sources service.

- Every declaration named in 5.1, 5.2, 5.3, 6.1 and 6.2 exists there: `WirePlan` with its fields `arg`, `op`, `out`, `trace` and `trace_iff`, and `Ref`, `read`, `eval`, `Makes.realize_from`, `Makes.realize`, `Codec.Fast.realize`, `realize_easy`, `RealizationLoom`, `Codec.Fast.loom`, and the private `query`, `rows`, `cols`, `ok`, `valid`, `onto`, `rows_inj`, `score`, `card_word`.
- `RealizationLoom` has the fields of 6.1, one for one: `le`, `Word` finite, `ok`, `bit`, `score` with natAbs ≤ 1, `row`, `col`, `inj`, `valid`, `onto`, `score_col`, `bit_col`.
- `Codec.Fast.loom` has the hypotheses of 6.2: b ≤ m + 1 and k + (2 + b)k ≤ m + 1. Its conclusion is a realisation with 2 + len + m as n, that is 3 + len c + m rows, and at most 2^(max 4 w + 5) words.
- `Makes.realize_from` has the hypotheses and conclusion of 5.2, which is the Lean `EquationSystem.exists_of_derivable`.

## Adversarial pass

Computed in this port. The scripts are exact integer and exhaustive runs in my scratch directory.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 8.1(b) toy scale (Check) | h = 2, f = 2, T = 5, B = 32, N = 2^1024; n ≤ 2, b, t ≤ 3, e ≤ 4 | 57,600 ordered pairs, 12,768 satisfy the hypothesis, 0 violate v(g) < v(g′); T^f = 25 < 2^5 | holds | none |
| 8.1(a) small towers (Check) | (h, T) = (1, 2), (2, 3), (3, 4), B = T^h, N = B^h | qualifying/total: 2,511/11,664, 12,768/57,600, 48,000/202,500; 0 failures | holds | none |
| 8.1(a) h = 0 | T = B = N = 1; n, b, t ≤ 2, e ≤ 3 | only e = 0 or e < e′ qualify; 0 failures | holds | none |
| 8.1(a) negative controls | (0,0,0,2) vs (0,1,0,1) at (h, T, B, N) = (2, 3, 2, 4); (0,0,1,3) vs (0,1,0,1) at (2, 3, 9, 81) | first pair qualifies; values 2 and 2 (T^h = 9 > B). Second pair does not qualify (e = 3 > h); values 9 and 9 | both controls as stated | none |
| 8.1(a) positivity | e = 0 alternative | h < T gives T ≥ 1, then B ≥ T^h ≥ 1 and N ≥ B^h ≥ 1, so v(g′) ≥ e′ ≥ 1 > 0 | holds | none |
| 8.1(b) from (a) | scale axioms | h ≤ f < T; T^h ≤ T^f < 2^T = B(1); B(1)^h = 2^(hT) ≤ 2^(fT) < 2^(T²) < 2^(B(10⁶)) = N, using T² ≤ T^f < 2^T | holds | none |
| 6.4 inequalities (Check) | all b, k ≤ 60, len c ≤ k, m = (3 + b)(k + 1) | b ≤ m + 1, k + (2 + b)k ≤ m + 1, 3 + len c + m ≤ (b + 4)(k + 2) ≤ (b + k + 6)², m + 1 ≤ (b + k + 6)²: 0 failures; r + 6 ≤ w + 10 as max(4, w) ≤ w + 4 | holds | none |
| 6.4 without \|γ\| ≤ 1 (Check) | one-point α, no bit, b = k = 0, γ = M = 2^((w+10)·1296) + 1 | size 6⁴ = 1296; at most (2^(w+10))^1296 state choices, each contributing −1, 0 or 1, so the value is < M | the bound is needed | none |
| 6.2 computed realisation (Check) | α = {0, 1, 2}, two digits, 3 gates padded to 8 unknowns, 12 rows, words of r + 5 = 9 bits | 3 consistent row assignments (inputs 00, 10, 01), each with exactly 1 column assignment; values at x = 0, 1: 0 and 1 | holds | none |
| 6.2 condition on ∗ (Check) | same, without "bit ∗ = 1" | 4 consistent row assignments, each with 1 column assignment; values 1 and 1 (x = 0 becomes 1 − 1 + 1) | as stated | none |
| 6.3 terminal order (Check) | m = 2, b = 3, top values u₀ = (1, 0), u₁ = (0, 1), u₂ = −u₀ − u₁ | area(u₀, u₁, u₂) = wedge(u₀, u₁) = 1; reversed list −1; b = 2: area(p, −p) = 0 = area(−p, p) | holds | none |
| 6.3 smallness | states ≤ 2·#W, messages < max(#W, 2), weights s ∈ {−1, 0, 1} or 1 | with #W ≤ 2^(w′): states ≤ 2^(w′+1), messages < 2^(w′+1) | width w′ + 1 holds | none |
| 7.2 exhaustive (Check) | Ξ = {0,1}³: (x₀ ⊕ x₁) ∧ x₂ and maj(x₀, x₁, 1) ⊕ x₂, 2 steps; Ξ = {0,1}²: 3 steps; q = 4 | 2,048, 2,048, 16,384 pairs (x, y); rows agreeing pairwise 2, 4, 1; 0 disagreements with "R(x) and H(x) = y" | holds | none |
| 7.2 further instances | parity of 3 bits in 2 steps, q = 4; k = 0 with R = x₀ on {0,1}² | 2,048 pairs, 4 agreeing, 0 disagreements; 4 pairs, 2 agreeing, 0 disagreements | holds | none |
| 7.2 K ≠ ∅ (Check) | one-point Ξ, no bit, k = 0, R false | no column: every row agrees vacuously, R fails | hypothesis needed | none |
| 7.1, 7.2 rows over codes (Checks) | parity on {0,1}³, row 000; Ξ = {0,1}³ ∖ {000}, R true, word 000 | every one of the 9 pairs of columns is witnessed in both cases; R(000) false / 000 no code | as stated | none |
| 7.3 (Check, Lean) | len c = 3, k = 2, q = 4 | 25 ordered pairs, clog₂ 25 = 5, n ≥ 13. Since i < (len c + k)² ≤ 2^clog, the digits fix i, and `pos` injective fixes the two words | holds for every `pair`, `pos` | none |
| 3.4 signed test (Check) | n = 0, …, 5, all words of n + 2 bits | passing words 3, 5, 9, 17, 33, 65 = 2^(n+1) + 1, exactly those with \|toInt\| ≤ 2^n; cost 3(n + 5) + 1 + 4(n + 5) + 1 = 37, 44, 51, 58, 65, 72 = 7n + 37 | holds | none |
| 3.2 low digits (Check) | all \|x\|, \|y\| < 20, c ∈ {0, 1}, n ≤ 4, inputs agreeing mod 2^n | 0 exceptions for x + y + c and xy; Σ_(j≤n) 3j = 0, 3, 9, 18, 30 against 3n² = 0, 3, 12, 27, 48 | holds | none |
| 3.3 n + 3 digits (Check) | x = 1, y = −1, n = 0 | digits of 2: on 2 bits 01, toInt −2 (wrong sign); on 3 bits 010, toInt 2 | holds | none |
| 3.3 cost algebra | max(x, 0), \|x\|, x = y, products of signs | 2k + 1; k + (n + 2)(k + 3) + k + 1; (n + 2)(k + l + 2); #t·2(k + 6) at n = 0 | as stated | none |
| 4.4 (Check) | k = 0, …, 3; two slots of amount 4 at k = 2 | k·2^k = 0, 2, 8, 24 against 2^(2k) = 1, 4, 16, 64; entry 8, load 1 | holds | none |
| 4.5 (Check) | (len c, k, l) = (1, 1, 0), (1, 1, 1), (3, 0, 7); zero test (1, 1) | E = 28, 32, 0; zero test 137 | holds | none |
| 4.3 negation (Check) | k = 0 | (0 + 2)(0 + 3) = 6 | loose upper bound, as stated | none |
| 5.2 (Lean) | k = 0; X empty; triangular references | k = 0: every bit of E is a coordinate of x or a constant, so outputs are input or constant references. Steps refer only to earlier unknowns, so each input has a unique solution, with padding unknowns set to 0 | holds | none |
| 1.1 width (Check) | parity of 5 bits at w = 0, r = 4 | one step reads ≤ 4 of the 5 bits, so cost ≥ 2; two steps suffice | holds | none |
| 1.5 len c factor (Check) | parity of 8 bits at w = 0 via two 4-parities | 2·1 + 1 = 3; two steps reach at most 4 + 3 = 7 coordinates | holds | none |
| 7.4 (Check) | α = {0, 1}, β = {0, …, 3}, f(a) = 2a | rule 1·0 + 1 + 2·2 + 2 = 7; true cost 1 (negation of the low digit) | holds | none |
| Conventions digits | −6 and 5 | −6: 0, 1, 0, 1, 1, 1; 5: 1, 0, 1, 0, 0, 0 | holds | none |
| Summary headlines | each against its section | 5.2, 6.4, 7.2–7.3, 8.1(a) restated with the same hypotheses; the tower clause "later exponents below h, coefficient ≤ h" equals the five alternatives of `Grade.Precedes` | agree | none |

## README edits in this port

- **Title.** "# Roadmap: no patch rule by diagonalization, Part IV — the bit language, …" became "# Roadmap: no patch rule by diagonalization, part IV: the bit language, emissions, slabs and pairwise lifting". This is the lower-case form the house style asks for, and the one NoPatchRuleByDiagonalizationPartII uses.
- **Order.** No other change. The package README was already in the required order: Summary, Conventions, Layers 1–8, Downstream consumers, Scope and ownership, Exact supplier contracts, References.
- **Review remarks.** The accepted review (REV-PKG~2) raised no findings, small corrections or format notes. Every remark of the later red-team rounds was applied in FIX-RT~1 and FIX-RT~2, and I found none left undone.
- **Upstream read.** In my own read-through as an upstream reviewer, I found nothing a mathematician would flag as wrong, vacuous or unsourced beyond the title.
- **Metadata.** `metadata.toml`: `topic = "math.CO"` and `core = true`, as in NoPatchRuleByDiagonalization and NoPatchRuleByDiagonalizationPartII. The roadmap builds combinatorics (cost calculus of circuits, grids as panels, partition functions of slabs, the order of monomials) for a programme in number theory.

## Unresolved

- **Sorting.** NoPatchRuleByDiagonalization §1.4, at its open head, says the calculus of its formats, "sorting" included, is planned for Part IV. This roadmap's Scope says sorting on the cube is planned for NoPatchRuleByDiagonalizationPartV, as the filed list of the ten parts says. The sentence that disagrees is the base roadmap's. It is a question for its author and is not changed here.
- **The `core` key.** The accepted review asked whether `core = true` is right, since BooleanCircuitsAndBitArithmetic leaves the key out. It is kept for the reason under Metadata above.
- **Licence and scope, for the human reviewers** (from REV-PKG~2 and RT~2a/2b):
  - `EquationSystem`, `AgreesPairwise`, `Presentation.row`, `exists_slab` and `Grade.Precedes` agree in shape with `WirePlan`, `JointPairs`, `view`, `Codec.Fast.slab` and `BoundCore.dom` of openai/math (Apache-2.0).
  - `sources.toml` records the source under `licence_class = "author-page"`.
  - 8.1(a) generalises the library's scale-only `lt_of_dom`.
- **Merge order.** This roadmap consumes NoPatchRuleByDiagonalizationPartII §5.2, so it merges after Part II. The dependency check reports no `moved:` line with the merge order given.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope paragraph (layers, BCBA classical content, the ten parts) | Summary; Layer openings; Scope and ownership | reworded. Part I ids follow its text to its present numbering (§2 → §1.3, §3 → §1.4, §4(c) → §2.1, §5 → §3.1, §6(a) → §3.2, §7(e) → §3.4, §8 → §3.5, §10(b) → §4.1); the openings of Layers 5, 6 and 7 are reworded (RT~2a/F01, as in FIX-RT~2) |
| What the statuses mean (T1) | Conventions, "Reading the library"; each section's "Proved in" or "Defined in OAI26lib at …" and "Route detail: in full" | same |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded. BCBA lettering → its numbers (1(c) → §1.5, 2(a)–(b) → §§1.3–1.4, 3(a) → §3.1, 3(c) → §3.3, 3(d) → §3.4, 4(b) → §4.2, 5(a) → §5.1, 5(c)–(e) → §§5.3–5.5, 6(a) → §6.1, 7(a) → §7.1, 7(b) → §§7.2–7.3); "Part II §7 (grids are panels)" → cited: NoPatchRuleByDiagonalizationPartII §5.2, where Part II's text "Grids are panels" now stands |
| Notation and conventions | Conventions; 1.1(a) (the circuit reading) | reworded |
| §1 Rules of derivation, (a)–(h), Route, Check | 1.1–1.8 | same statements. (a) → 1.1(b), with "constants and bits of A cost 0" cited: NoPatchRuleByDiagonalization §1.4. (b) → 1.2, the first two rules carried through BooleanCircuitsAndBitArithmetic §1.5 by 1.1 and the finite union proved here. (c) → 1.3; (d) → 1.4. (e) → 1.5, with the first sentence (pullback) cited: BooleanCircuitsAndBitArithmetic §1.5, the same statement over B_r. (f) → 1.6; (g) → 1.7; (h) → 1.8. Check → 1.4 and 1.1 Checks |
| §2 Presentations, (a)–(d), Route, Check | 2.1–2.4 | same. The word set fast at #I is cited: NoPatchRuleByDiagonalization §1.4, which states it for every cost k ≥ #I |
| §3 Arithmetic on digits, (a)–(e), Route, Check | 3.1–3.5 | same statements. Route (b), "the route of BCBA §5(e)": corrected: RT-NoPatchRuleByDiagonalizationPartIV~2a/C01, now "the complement-and-add route behind the negation and the addition of BooleanCircuitsAndBitArithmetic §5.5" |
| §4 Emissions, preamble, (a)–(f), Route, Check | Layer 4 opening, 4.1–4.6 | same. "Monotone in k, w and A" and "0 at cost 0" are cited: NoPatchRuleByDiagonalization §1.4, which states them as filed |
| §5 Derivations as equations, (a)–(c), Route, Check | 5.1–5.3 | same; Lean `EquationSystem`, `EquationSystem.exists_of_derivable` |
| §6 Grid realizations and slabs, (a)–(d), Route, Check, paragraph on looms | 6.1–6.4; 6.1 Comparison | same statements. (c) "a panel by Part II §7" → cited: NoPatchRuleByDiagonalizationPartII §5.2. Route (b), "the output λ_j (0 if j ≥ b)": corrected: RT-NoPatchRuleByDiagonalizationPartIV~2b/C01, now "(for j ≥ b, a bit whose reference is the constant 0)". Comparison reworded (RT~2a/F01) |
| §7 Pairwise lifting, (a)–(d), Route, Check, Comparison | 7.1–7.4; 7.2 Comparison | same; Lean `AgreesPairwise`, `Presentation.exists_helpers_agreesPairwise_iff`, `Presentation.exists_permissions` |
| §7 Needs: addition to BCBA §3 (the pairwise form) | 7.2 *Needs:* | cited: BooleanCircuitsAndBitArithmetic §3.5, which states it as filed (one output, fan-in ≤ r, q ≥ r, n + s ≥ 1, rows over all inputs with input bits as single bits) |
| §8(a) Lemma, Route, Check | 8.1(b); 8.1 Checks | reworded. The five alternatives with e′ ≥ 1 are named "g precedes g′ below h", with the same hypotheses and conclusion; the tower form 8.1(a) stands beside it |
| §8(b) Remark | 8.2, Remark | reworded (RT~1a/F02), still a remark with no target |
| Not in this entry | Scope and ownership | same |
| Why it matters (end goal) | Summary, first paragraph; Downstream consumers | reworded; the end-goal roadmaps are called planned, as they are board packages |
| Known sources | References; `sources.toml` | same work, key OAI26lib |

## Beyond the filed text

Added in this port: the lower-case form of the title. Everything else stands from the package, as follows.

- **Statements:**
  - the circuit reading 1.1(a);
  - the last clause of 1.5(b);
  - the c∘f clause of 2.3;
  - the last bullet of 3.1;
  - natural-valued sums and products in 3.3;
  - the extra load facts of 4.6;
  - the variant of 5.3;
  - the tower form 8.1(a) and the name "precedes below h";
  - grade arithmetic 8.2.
- **Checks beyond the filed ones:** in 1.1, 1.3, 1.5, 1.6, 1.7, 1.8, 2.2, 2.4, 3.1–3.3, 3.5, 4.1–4.6, 6.1–6.4, 7.1–7.4, 8.1 (negative controls, small towers) and 8.2.
- **Prose and bookkeeping:** the Comparisons with BooleanCircuitsAndBitArithmetic; the supplier contracts; the Downstream consumers; the Conventions on numbering and on "Defined in"/"Proved in".
- **`Suggested.lean`:** its own definitions `EquationSystem`, `AgreesPairwise`, `Presentation.row`, `Presentation.request`, `Grade`, `Grade.Precedes`, `Grade.value`, `Grade.scaleValue`.

## Doubts about the filed text

- **k ≥ 1 in 7.3.** Filed §7(c) asks k ≥ 1. The equivalence also holds at k = 0 when the presentation has a code bit: computed on {0,1}² with R = x₀, 0 disagreements. The hypothesis is kept as filed.
- **Statuses.** The filed status "proved in the collection's Lean development" stays. The port opened D/DSLRealize.lean, and its declarations bear out 5.1–6.2. The other files were read by the package's reviews at commit 25d68c0. As the filed text says, nothing was built.
- **Falsity.** No filed statement was found false.

## Suspicious text

None. No input contains an instruction addressed to the reader.


Pull request: #7992 (roadmap/no-patch-rule-by-diagonalization-part-iv at c6307c4)
