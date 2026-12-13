# Review of RadicalPairs (pull request #5550 at f6258b5)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the README and every signature of `Suggested.lean` was computed on instances and is correct, the headline theorems the previous review asked for are now stated (13 `sorry` targets, elaborating at the pins), and the two sources I could read support what is attributed to them. There are three small corrections (the main one: Layer 4 is fixed at exponent `3/2` although the same argument works for every exponent below 2, so it does not recover the cited theorem of Shorey–Tijdeman) and one format note, none blocking. Five cited texts could not be read, and the licence notice, the adapted Lean sources and the standing of the motivating preprints are left to the human reviewers.

## C01 — Layer 4 fixes the exponent `3/2`, although the argument it cites works for every exponent below 2

A reader who holds a bound at another exponent cannot use 4.1 and 4.2. The cited proof ([ST], proof of Theorem 9.1) applies `c < R(abc)^(7/4)`; the hypothesis of 4.1 with `K = 1` is the stronger `c ≤ R(abc)^(3/2)`, so Theorem 9.1 itself is not a consequence of these targets. The chain of 4.2 gives, for any real `0 ≤ κ` and `K`, from `c ≤ K · R(abc)^κ`: `y² < (y + 1)² ≤ K · R(y(y+1)(y+2))^κ ≤ K · (y − x)^κ ≤ K · y^κ`, hence `y^(2 − κ) ≤ K`; at `κ = 3/2` this is `y ≤ K²`, at `κ = 7/4`, `K = 1` it says there is no collision. Tau Ceti also has `TauCeti.AbcConjectureWithExponent κ` (same file as `TauCeti.AbcConjecture`), and the existence of a least length follows from it for every `κ < 2`.

Both general forms elaborate at the pins (hypothesis `c ≤ K * radical (a*b*c) ^ κ` with conclusion `(y : ℝ) ^ (2 − κ) ≤ K`; and `κ < 2 → TauCeti.AbcConjectureWithExponent κ → ∃ d, IsLeast … d`). The text would be more useful stating 4.1 and 4.2 for `κ < 2` and keeping `3/2` and `y ≤ K²` as the instance used for the finite set `C(3, K²)`; nothing else needs to change.

## C02 — The first target of 1.1 is a Mathlib lemma

In 1.1 (lines 42–43) the text asks to "prove that the product of the elements of `(n + i.val).primeFactors` equals `UniqueFactorizationMonoid.radical (n + i.val)`". That is `Nat.radical_eq_prod_primeFactors` (`Mathlib/RingTheory/Radical/NatInt.lean`), which the supplier contracts already name; on a copy of the file, `block k x = fun i => radical (x + i.val)` closes by `simp [block, Nat.radical_eq_prod_primeFactors]`. Saying "by `Nat.radical_eq_prod_primeFactors`, `B_k(n)(i)` is the radical of `n + i`" (or defining `block` with `radical` directly) would leave nothing to prove twice.

## C03 — Five of the thirteen `sorry` targets are one-term consequences of their neighbours

On a copy of the file, `block_ne_of_gap_lt` follows from `firstDisagreement_le_gap` and `block_eq_iff_le_firstDisagreement` by `omega`; `isLeast_of_cutoff` is `isLeast_of_complete` with `mem_collisions`; `isLeast_of_multiplier` is `isLeast_of_cutoff` applied to `le_sq_of_block_three_eq`; `exists_isLeast_of_finite` is `isLeast_of_complete` at `h.toFinset`; and `exists_isLeast_of_abc` is `exists_multiplier_of_abc` with `isLeast_of_multiplier`. The last is the roadmap's end theorem and belongs in the file. For the others, a word in the docstring ("corollary of …") would tell an implementer that the work is in `firstDisagreement_le_gap`, `block_eq_iff_le_firstDisagreement`, `isLeast_of_complete`, `blockSupport_of_eq`, `sq_le_of_prime_support` and `le_sq_of_block_three_eq`.

## N01 — Library links carry line ranges

The two Tau Ceti links under "From Tau Ceti" end in line ranges (`#L151-L169`, `#L173-L176`). They are right at the pinned commit, but the declaration name and file are what a reader needs after the next pin; the ranges could go.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 block equality ⇔ same primes at each index (positive starts); Check | (0,1,k=1); k=0; B₂(2), B₂(3) | (0,1): blocks both (1) but 2 ∣ 0, 2 ∤ 1, so positivity needed, stated; k=0 both true; R(6)=R(12)=6, blocks (2,3) vs (3,2) | holds | C02 |
| 1.1 length k+1 ⇔ length k and index k | k=0; (2,8), k=2 | k=0: R(x)=R(y); (2,8): length 2 equal, index 2 gives 2 ≠ 10 | holds | none |
| 1.2 `blockSupport_of_eq`, `blockSupport_log_bounds` | (2,8,2); (75,1215,2); k=0; x=0 | S={2,3}, 6 ∣ 6, 1.386 ≤ 1.792 ≤ 1.792; S={2,3,5,19}, 570 ∣ 1140, 2.77 ≤ 6.35 ≤ 7.04; k=0: 0 ≤ 0 ≤ log d; x=0 forces y=1,k ≤ 1, S=∅ | holds | none |
| 2.1 `f(x,y) ≤ y − x` by `i = d − ((x−1) mod d)` | (2,8); (1,2); d=1; (75,1215) | d=6: i=5, 7 ≡ 1 mod 6, 7 ∤ 13, f=2 ≤ 6; (1,2): f=0; d=1: i=1, x+1, x+2 coprime; 77=7·11 vs 1217, f=2 | holds | none |
| 2.1 `B_k(x)=B_k(y) ⇔ k ≤ f`; gap < k ⇒ unequal | (2,8), k=0..3,7 | equal at k=0,1,2; unequal at 3 (2 vs 10); k=7 > 6 unequal; f=2 | holds | C03 |
| 2.2 `isLeast_of_complete`, `L(T)=max(3, sup(f+1))` | T=∅; d=0,1,2; a member with f=3 | T=∅: 3; d ≤ 2 fails on (2,8), d=0 on any pair; non-members have f ≤ 2 < 3; member with f=3 forces 4 = L | holds | none |
| 2.2 `exists_isLeast_of_finite` | finite set → `toFinset` | completeness by `simp`; ∃ least ⇔ set of lengths nonempty in ℕ | holds | C03 |
| 3.1 membership, cardinality, filter step; Check | C(2,8), C(3,8), C(0,3) | equal-radical pairs ≤ 8: (2,4),(2,8),(4,8); index 1 keeps (2,8) only; index 2 removes it; C(0,3) three pairs | holds | none |
| 3.2 `isLeast_of_cutoff` | X with no collision; X=0 | C(3,X)=∅ gives 3, as 2.2; X=0 hypothesis says no collisions, C=∅ | holds | C03 |
| 4.1 `sq_le_of_prime_support` | A=8,D=6,K=1; D=0; K=0 | 64 ≤ 216; D=0 would give A² ≤ 0, excluded by `0 < D`; K=0 hypothesis fails at (1,1,2): 2 ≤ 0 | holds | C01 |
| 4.1 `exists_multiplier_of_abc` | ε=1/2 in `abcConjecture_iff_nat` | real C, exponent 1+1/2 = 3/2; K=⌈C⌉₊ ≥ C and radical power ≥ 0; binders identical to the pin's | holds | C01 |
| 4.2 `le_sq_of_block_three_eq`: `y⁴ ≤ A² ≤ K²(y−x)³ ≤ K²y³` | general; (2,8) at length 2; κ=7/4, K=1 | A+1=(y+1)²; primes of y,y+1,y+2 in S ⊆ primes of y−x; (2,8): A=80, 5 ∤ 6 so index 2 needed; κ=7/4: y^(1/4) ≤ 1, no collision | holds | C01 |
| 4.2 `isLeast_of_multiplier`, `exists_isLeast_of_abc` | composition on a copy of the file | elaborates as `isLeast_of_cutoff (le_sq…)` and via `exists_multiplier_of_abc` | holds | C03 |
| Scope: family `x=2^h−2, y=2^h x`; (75,1215); start 1 | h=2,3; h=1 | (2,8); (6,48): 7 and 49; h=1 gives x=0; 75=3·5², 1215=3⁵·5, 76=2²·19, 1216=2⁶·19; R(1)=1 ≠ R(y), y>1 | holds | none |
| `firstDisagreement`, `leastLength` junk values | (0,1), (2,2), T=∅ | 0, 0, 3 (file's examples); off-domain value 0 never enters a stated theorem | holds | none |

- Downstream use: the least distinguishing length is `L(T)` for a complete finite `T` (summary, 2.2), 5 clauses: block → 1.1 `block`; positive starts, `x<y` → Conventions; `f` → 2.1 `firstDisagreement`; completeness → hypothesis of `isLeast_of_complete`; `IsLeast`, `Set.InjOn`, `Finset.sup` → Mathlib. Stated in Lean; elaborates.
- Downstream use: abc gives `y ≤ K²` and a least length (summary, 4.2), 5 clauses: multiplier → 4.1 hypothesis; `TauCeti.AbcConjecture`, `TauCeti.abcConjecture_iff_nat` → Tau Ceti; common support → 1.2; cutoff → 3.2 `isLeast_of_cutoff`; real power, `radical` → Mathlib. Stated in Lean; elaborates. A probe statement at general `κ` also elaborates (C01).
- Previous review: R01 repaired (13 `sorry` headline statements, `firstDisagreement` by `Nat.find`, `leastLength` as `max 3 (T.sup …)`); C01 repaired ("Layer 3: Finite sets of collisions", "the natural number `leastLength T`"); C02 repaired (docstrings "Sanity check for §…"); C03 repaired (locators at 1.2, 2.2, 4.2); C04 repaired (both Tau Ceti bounds named); N01, N02, N04 repaired; N03 partly (the copyright notice stays, see the human reviewers).
- Source locators checked against the text: 7 (ST intro and §7, ST line 31–33 and 291–301; ST §9 opening and proof of Theorem 9.1, ST line 499–526; L §1, L line 19–29 and 40; L Theorems 5 and 6, L line 57–75; bibliographic data of [La], [M], [E], [W] against ST line 609 and L line 182–202).
- Library declarations opened at the pins: 9 (`TauCeti.AbcConjecture`, `TauCeti.AbcConjectureWithExponent`, `TauCeti.abcConjecture_iff_nat`, `TauCeti.abcConjectureWithExponent_iff_nat` in `TauCeti/NumberTheory/AbcConjecture.lean`; `Nat.sum_primeFactors_log_le`, `Nat.card_primeFactors_mul_log_two_le` in `TauCeti/NumberTheory/PrimeFactors/Bounds.lean`; `Nat.radical_eq_prod_primeFactors`, `Nat.primeFactors_radical`, `Nat.radical_dvd_iff` in `Mathlib/RingTheory/Radical/NatInt.lean`). All state what the README uses.
- Cross-roadmap citations: none; no `*Needs:*` line cites another roadmap, so the table `| section | cites | found | states what is used? | note |` has no row. No change outside the folder; no supplier addition; no gap.
- Dependency check output: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed, rerun with the same result.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (13); no `set_option`, no sorried data. The 24 elaborated signatures compared with the README: same hypotheses and generality, no section binder lost. One-tactic probes (`simp`, `grind`) fail on `blockSupport_of_eq`, `firstDisagreement_le_gap`, `block_eq_iff_le_firstDisagreement`, `isLeast_of_complete`, `le_sq_of_block_three_eq`; the compositions of C03 succeed.
- Pull request text read against the head: title, counts (5 definitions, 5 proved sanity checks, 13 `sorry`, 7 examples), toolchain and pins agree with the head; nothing to correct.
- Overlap check: read TameSzpiro, TruncatedCountingAndTheAbcConjecture, PrimeProductIntervals, ConsecutiveCubeLayers; nothing shared (TruncatedCountingAndTheAbcConjecture §2.3 is Langevin's theorem on binary forms, another statement; both abc roadmaps use `TauCeti.AbcConjecture` as a hypothesis; no roadmap or pinned library file states blocks of radicals or the Erdős–Woods problem).
- Source independence: 6 passages compared with 2 sources (ST, L), none shared; largest share [H], 5 of about 20 locators, whose text and contents could not be read; contents compared with ST (ten sections) and L (four sections): independent.
- Research link: Layers 1, 2 and 4 treat the Erdős–Woods problem: finiteness at length three under abc (Langevin 1993), no collision under Baker's explicit abc (Shorey–Tijdeman 2016, Theorem 9.1), counts of collisions (Lebowitz-Lockard 2025, Theorem 6). Rests on ST and L as read and on the README's Scope.

## Not verifiable

- [H] (Zenodo preprint; §1, §§1–2, §4.1, §4.2 p. 5, §4.3): the record's host is not one the sources service reads; the DOI is not registered with Crossref. The statements of 2.1 and 2.2 were checked by computation instead.
- [Su], Conjecture 1 (quantifier order, shifts `1,…,k`): the DOI is paywalled and the cited page was not accepted as an author's page.
- [La] (Langevin 1993): the Persée page could not be read; the attribution was checked through L §1 and ST's reference list.
- [O] and [V], Theorem A of each: the host is not one the sources service reads. No target depends on either.
- [E], [M], [W]: cited through L §1, which was read and agrees.
- The description's statements about the external release, the DataCite licence record and the companion Lean repository.

## Source issues

- **Error** in ST at §7, first sentence, p. 8: the source says that for given positive m, n there is a k forcing m = n; it should be one k for all pairs, as in its introduction (the per-pair form holds with k = n − m); affects nothing.
- **Misprint** in L at Conjecture 1, p. 1: the source says the radical of abc is less than 6/5 times the radical times the logarithmic factor; it should be c on the left-hand side, as in ST, Conjecture 9.1; affects nothing.
- **Misprint** in L at Theorem 3, p. 2: the source says the triple (m, n, k) satisfies x < y; it should be m < n; affects nothing.

## For the human reviewers

- **Licence.** `TauCetiRoadmap/RadicalPairs/README.md` lines 235–237 carry "Copyright © 2026 Adam Henriksson" and a CC BY 4.0 notice for the roadmap's material; the repository's licence is Apache 2.0. The description asks for a maintainer's decision.
- **Licence.** The description says the Lean definitions are adapted from `RadicalPairs/Length.lean` of the repository `ad-he-nx/radical-pairs-lean`; I did not read that repository or its licence.
- **Scope.** The bound of 2.1 and the reduction of 2.2 are cited only to [H], an unrefereed Zenodo preprint dated 12 December 2026; [O] and [V] are unrefereed preprints of the day before. The conditional results rest on refereed work (Langevin 1993; Shorey–Tijdeman 2016).
- **Not tested.** [H] has the largest share of the locators (5 of about 20); its wording and table of contents were not compared with the README.
