# Review of RadicalPairs (pull request #5550 at ab40ac5)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: `Suggested.lean` states none of the roadmap's headline theorems (the gap bound on the first disagreement, the exact reduction to length-three collisions, the cutoff `y ≤ K²` and the existence of a least length under abc), although all of them can be written at the pins. Every mathematical statement of the README that I computed is correct, and the two sources I could read support what is attributed to them. There are four small corrections and four format notes, none blocking. Five of the seven cited texts could not be read, and the licence notice and the standing of the motivating sources are left to the human reviewers.

## R01 (P2) — `Suggested.lean` states no headline theorem, although each one is statable at the pins

The file is the roadmap's acceptance test, and as it stands it tests nothing that the roadmap is for: it holds the two definitions and five fully proved helper statements (the divisibility of the gap by a common prime, the step from length `k` to `k + 1`, and three facts about the finite set of collisions), with no `sorry` anywhere. The results the README is built to reach are absent: the bound `f(x,y) ≤ y − x` of 2.1, the logarithmic bound of 1.2, the least-length theorem of 2.2, and the conditional cutoff and existence statement of 4.2. The module docstring (lines 9–11) says the file gives "interfaces for selected targets in §§1.1, 1.2 and 3.1" and names no headline as not statable.

They are statable: the following elaborates against the pinned Mathlib and Tau Ceti with `sorry` as the only warning (imports: the file's own, `Mathlib.RingTheory.Radical.NatInt`, `Mathlib.Analysis.SpecialFunctions.Pow.Real`, `TauCeti.NumberTheory.AbcConjecture`), with `block` as in the file.

```lean
theorem block_ne_of_gap_lt {x y k : ℕ} (hx : 0 < x) (hxy : x < y) (hk : y - x < k) :
    block k x ≠ block k y := sorry
theorem le_sq_of_block_three_eq {K x y : ℕ}
    (hK : ∀ a b c : ℕ, 0 < a → 0 < b → a.Coprime b → a + b = c → (c : ℝ) ≤
      K * ((UniqueFactorizationMonoid.radical (a * b * c) : ℕ) : ℝ) ^ ((3 : ℝ) / 2))
    (hx : 0 < x) (hxy : x < y) (h : block 3 x = block 3 y) : y ≤ K ^ 2 := sorry
theorem exists_isLeast_of_abc (h : TauCeti.AbcConjecture) :
    ∃ k, IsLeast {k | Set.InjOn (block k) (Set.Ioi 0)} k := sorry
```

The smallest change: add these (and the 2.2 statement, with `f` defined by `Nat.find` on its domain and `0` off it, and `L(T)` as `max 3 (T.sup …)`), each with `sorry` and a docstring, and name them in the README sections they state. The existing proved statements can stay as sanity checks (C02).

## C01 — Layer 3 and 2.2 ask for an "executable" set and value and a "certified search", which is a procedure and not a statement

A roadmap states mathematics; whether a definition evaluates is an implementation matter, and an implementer cannot tell what theorem "executable" asks for. In 2.2 (line 98) the text says "the following executable value", in 3.1 (line 118) "give an executable finite set", the layer title is "Certified bounded enumeration", and the summary (line 14) speaks of "a certified search". The mathematical content is unaffected: `C(k,X)` is the finite set of pairs with `0 < x < y ≤ X` and equal blocks, and `L(T)` is a natural number. Saying exactly that ("the finite set", "the natural number", a layer title such as "Finite sets of collisions") would do; the three facts of 3.1 and the statement of 3.2 stay as they are.

## C02 — The proved statements of `Suggested.lean` hold by unfolding, so as targets they ask an implementer for nothing

On a copy of the file, `mem_collisions` closes by `grind [collisions]` and `block_succ_eq_iff` by `simp [block, funext_iff, Fin.forall_fin_succ']`; `card_collisions` is `mem_collisions` under `Set.ncard_coe_finset`, and `collisions_succ` is the two together. They are already proved in the file, so nothing is wrong with them; if they are kept as sanity checks of the two definitions, say so in the docstring of each (four of them have none), so that a reader does not take them for the roadmap's targets.

## C03 — The layer sections give no locator at any claim; the sources that carry them are named only under Scope

A reader of 1.2 or 4.2 cannot tell that these steps are the published argument. The divisibility step of 1.2 and the identity `(y+1)² − y(y+2) = 1` of 4.2 are in Shorey–Tijdeman, proof of Theorem 9.1 (read: it applies the bound to that identity and observes that each prime of `n₂(n₂+1)(n₂+2)` divides the difference of the starts); the finiteness under abc is attributed to Langevin both there (§9, opening paragraph, which cites Balasubramanian–Langevin–Shorey–Waldschmidt, Proposition 1) and in Lebowitz-Lockard §1. Put `([ST], proof of Theorem 9.1)` at those two claims and the Langevin citation at the finiteness claim of 4.2; for 2.1 and 2.2, whose proofs the README gives in full, a clause saying that the argument is complete here (or `[H, §4.2]`) is enough.

## C04 — The supplier contract for 1.2 re-derives a bound that the cited Tau Ceti file already states

The contract under "From Tau Ceti" (lines 215–217) cites `Nat.sum_primeFactors_log_le` and then sketches "each summand is at least log 2". The same file, `TauCeti/NumberTheory/PrimeFactors/Bounds.lean`, has `Nat.card_primeFactors_mul_log_two_le : (n.primeFactors.card : ℝ) * Real.log 2 ≤ Real.log n`, proved by exactly that step. With `S ⊆ (y − x).primeFactors` the outer inequality `|S| log 2 ≤ log(y − x)` of 1.2 follows from it and monotonicity of the cardinality. Name it in the contract beside the other declaration.

## N01 — Formulas are written in TeX throughout

About 110 formulas use `$…$` or `$$…$$` (from line 5 on), five with TeX-only macros (lines 60, 64, 102, 140, 144). The house style is Unicode with code spans, for example `B_k(x) = B_k(y) ⇔ k ≤ f(x,y)` and an indented code block for the display of `L(T)`.

## N02 — Namespace and docstrings of the Lean file

The file opens `namespace TauCeti.RadicalPairs`, which is the library's namespace; a roadmap file uses `TauCetiRoadmap.RadicalPairs`. `block_succ_eq_iff`, `mem_collisions`, `collisions_succ` and `card_collisions` have no docstring. The module docstring would say which headline theorems are stated and which, if any, are not statable.

## N03 — Dated and project narrative in a text meant to be timeless

The first summary paragraph (lines 4–7), the paragraph on "the downstream formalization" (lines 190–195), the section "Attribution and license", the assistant credit (line 278) and the companion project's file names in the reference list (`Length.lean`, `Scan.lean`, `ABCInput.lean`, lines 232, 237, 245–247) describe a release and another project, not this roadmap's mathematics. The summary would read better opening with the objects and the theorems (it already has them in its second paragraph). "Rational abc" is not the name the Tau Ceti module uses (it says "the abc conjecture"); one clause defining the term would help.

## N04 — Reference [R] is cited nowhere in the text

The entry [R] (line 266) is described only as something the preprint [H] cites. A reference list entry that no sentence of the README uses can go, or the sentence that needs it can cite it.

## Questions for the author

- The summary states as a fact that the release "includes effective bounds for abc and truncated heights [O, V]" (lines 4–5), and Scope says the effective bound "specializes to a multiplier in §4.1" (lines 191–192). I could not read [O] or [V] (their host is not one I may read from). Is Theorem A of [O] an unconditional effective abc bound, and has it been refereed? No target here depends on it (Layer 4 takes the multiplier as a hypothesis), so if it is a claimed result the sentence could say "states" and the roadmap loses nothing.
- [Su] is cited for "the existential formulation in §2.2" (line 265). I could not read it. Does its Conjecture 1 assert the existence of a `k` such that `k` consecutive radicals determine the start (Woods' form), or the weaker per-pair form that Erdős stated?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 block equality ⇔ same primes at each index, positive starts | (x,y,k)=(0,1,1); k=0; Check B₂(2), B₂(3) | (0,1,1): blocks both (1), but 2 ∣ 0 and 2 ∤ 1, so positivity is needed and is stated; k=0 both sides true; rad 6 = rad 12 = 6, B₂(2)=(2,3), B₂(3)=(3,2) | holds | none |
| 1.1 length k+1 ⇔ length k and index k (`block_succ_eq_iff`) | k=0; (2,8) at k=2 | k=0: reduces to rad x = rad y; (2,8): length 2 equal, index 2 gives 2 ≠ 10, length 3 unequal | holds | none |
| 1.2 S ⊆ primeFactors(y−x), ∏S ∣ y−x, \|S\| log 2 ≤ Σ log p ≤ log(y−x) | (2,8,2); (75,1215,2); k=0 | (2,8): S={2,3}, 6 ∣ 6, 1.386 ≤ 1.792 ≤ 1.792; (75,1215): S={2,3,5,19}, 570 ∣ 1140, 2.77 ≤ 6.35 ≤ 7.04; k=0: 0 ≤ 0 ≤ log(y−x) | holds | C04 |
| 2.1 f(x,y) ≤ y−x via i = d − ((x−1) mod d) | (2,8); (1,2); (75,1215); d=1 | (2,8): d=6, i=5, 7 ≡ 1 mod 6, 7 ∤ 13; f=2 (radicals 2 and 10 at index 2); (1,2): f=0; (75,1215): 77=7·11 vs 1217 prime, f=2; d=1: i=1, x+1 and x+2 coprime | holds | none |
| 2.1 B_k(x)=B_k(y) ⇔ k ≤ f(x,y) | (2,8), k=0,1,2,3 | equal for k=0,1,2, unequal for k=3; f=2 | holds | none |
| 2.2 L(T) = max(3, sup(f+1)) is the least distinguishing length | T=∅; k=0,1,2; hypothetical f=3 | T=∅: 3; k ≤ 2 fails by (2,8) (f=2), k=0 fails by any pair; pairs outside T have f ≤ 2; a pair with f=3 gives 4 | holds | none |
| 3.1 membership, cardinality, filter step; Check | C(2,8), C(3,8), C(0,3) | same-radical pairs ≤ 8: (2,4),(2,8),(4,8); only (2,8) survives index 1; index 2 removes it; C(0,3) = three pairs (also by `decide` in the file) | holds | C01, C02 |
| 3.2 cutoff hypothesis ⇒ L(C(3,X)) least | X with no collision | C(3,X)=∅ gives 3, agreeing with 2.2 on the empty set | holds | none |
| 4.1 multiplier ⇒ A² ≤ K²D³ | A=8, D=6, K=1; K=0 | primes of 72 are 2, 3, both divide 6; 64 ≤ 216; (A+1)² ≤ K²·rad³ ≤ K²D³ needs rad ∣ D, D>0; K=0 makes the hypothesis false at (1,1,2) | holds | none |
| 4.1 `TauCeti.AbcConjecture` ⇒ such K | ε = 1/2 in `abcConjecture_iff_nat` | real C with c ≤ C·rad^(3/2); K = ⌈max(C,0)⌉ works since rad ≥ 1; positivity and `Nat.Coprime` match the README's hypotheses | holds | none |
| 4.2 y⁴ ≤ A² ≤ K²(y−x)³ ≤ K²y³, so y ≤ K² | general; (2,8) at length 2 only | A=y(y+2), A+1=(y+1)²; primes of y, y+1, y+2 lie in S ⊆ primeFactors(y−x); at length 2, A=80 has the prime 5 ∤ 6, so index 2 is needed and is assumed | holds | R01 (not in Lean) |
| Scope: the family x=2^h−2, y=2^h·x and (75,1215) | h=2,3; h=1 | h=2: (2,8); h=3: (6,48), rad 6, 7 and 49; h=1 gives x=0, excluded by h ≥ 2; 75=3·5², 1215=3⁵·5, 76=2²·19, 1216=2⁶·19 | holds | none |
| `dvd_gap_of_block_eq` (no positivity, no order) | y < x; x=0, i=0 | y<x: y−x=0 and p ∣ 0; x=0: primeFactors 0 = ∅, no hypothesis | holds | none |

- Downstream use: the least distinguishing length is `L(T)` for a complete finite `T` (summary and 2.2), 5 clauses: block → 1.1; positive starts and `x<y` → Conventions; first disagreement `f` → 2.1; completeness of `T` → hypothesis of 2.2; `IsLeast`, `Finset.sup`, `Set.InjOn` → Mathlib. Written as a probe statement, it elaborates; absent from the Lean file (R01).
- Downstream use: abc gives `y ≤ K²` and a least length (summary and 4.2), 5 clauses: multiplier hypothesis → 4.1; `TauCeti.AbcConjecture`, `TauCeti.abcConjecture_iff_nat` → Tau Ceti; common support → 1.2; cutoff → 3.2; real power → Mathlib `Real.rpow`. Written as a probe statement, it elaborates; absent from the Lean file (R01).
- Source locators checked against the text: 6 (ST §7, §9 opening, Conjecture 9.1, Theorem 9.1 and its proof, ST line 291–304 and 497–526; L §1, Theorems 5 and 6, L line 19–42 and 57–75).
- Library declarations opened at the pins: 8 (`TauCeti.AbcConjecture`, `TauCeti.abcConjecture_iff_nat`, `TauCeti.AbcConjectureWithExponent` in `TauCeti/NumberTheory/AbcConjecture.lean`; `Nat.sum_primeFactors_log_le`, `Nat.card_primeFactors_mul_log_two_le` in `TauCeti/NumberTheory/PrimeFactors/Bounds.lean`; `Nat.radical_eq_prod_primeFactors`, `Nat.primeFactors_radical` in `Mathlib/RingTheory/Radical/NatInt.lean`; `Nat.find_spec`, `Nat.le_find_iff` in `Mathlib/Data/Nat/Find.lean`; `Nat.mem_primeFactors` in `Mathlib/Data/Nat/PrimeFin.lean`). All exist with the statements the README uses.
- Cross-roadmap citations: none in the README; no `*Needs:*` line cites another roadmap, so there is no supplier-citation table. No change outside the folder.
- Dependency check output: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with no warning and no `sorry`; no `set_option`, no sorried data; the seven elaborated signatures compared with the README (1.1, 1.2, 3.1) agree in generality. One-tactic probes as in C02.
- Automatic checks: the two that failed concern TeX delimiters and macros (N01).
- Overlap check: read TameSzpiro, TruncatedCountingAndTheAbcConjecture, PrimeProductIntervals; nothing shared (the first two use `TauCeti.AbcConjecture` as a hypothesis for other objects; no roadmap on main or open states blocks of radicals or the Erdős–Woods problem).
- Source independence: 6 passages compared with 2 sources (ST, L), none shared; largest share [H], 5 of about 17 locators, whose text and contents could not be read; contents compared with ST (ten sections on products of consecutive integers): independent.
- Research link: Layers 1, 2 and 4 are the Erdős–Woods problem: Langevin (1993) for finiteness at length three under abc, Shorey–Tijdeman (2016), Theorem 9.1, under Baker's explicit conjecture, Lebowitz-Lockard (2025) for counts; rests on ST and L as read and on the README's Scope.

## Not verifiable

- [O] and [V] (the release cited for effective abc and truncated heights): the host is not one the sources service reads; Theorem A of each not checked.
- [H] (Zenodo preprint, §§1, 4.1, 4.2, 4.3): the record's host is not one the sources service reads; the DOI is not registered with Crossref.
- [La] (Langevin 1993, pp. 441–444): the Persée page could not be read; the attribution was checked only through ST §9 and L §1.
- [Su], Conjecture 1: the URL does not name an author in a form the service accepts as an author's page.
- [E], [M], [W]: cited through L §1, which was read and agrees.
- The description's statements that the examples compiled with Lean 4.28.0, 4.34.1 and 4.35.0 and that a topic checker accepted `math.NT`.

## Source issues

- **Misprint** in L at Conjecture 1, p. 1: the source says the radical of abc is less than 6/5 times the radical times the logarithmic factor; it should be c on the left-hand side, as in Baker's conjecture (ST, Conjecture 9.1); affects nothing.
- **Misprint** in L at Theorem 3, p. 2: the source says the triple (m, n, k) satisfies x < y; it should be m < n; affects nothing.

## For the human reviewers

- **Licence.** The README ends with "Copyright © 2026 Adam Henriksson" and a CC BY 4.0 notice for the roadmap's material (lines 280–282, also line 249), while the repository's licence file is Apache 2.0.
- **Licence.** The Lean file may be adapted from the author's companion formalization in the Zenodo record of [H] (the README names its `Length.lean` and `Scan.lean`); I could not read the record or its licence.
- **Scope.** The motivating sources [O], [V] (a release dated 12 December 2026, cited for an effective abc bound) and [H] (a Zenodo preprint of the same date) are unrefereed and were unreadable to me; [R] is a web page of research notes. The targets themselves rest on refereed literature (Langevin 1993; Shorey–Tijdeman).
- **Not tested.** [H] has the largest share of the locators; its wording and table of contents were not compared with the README.
