# Review of SteinerTripleSystemsAndQuasigroups (pull request #3565 at 3d135e7)

**Verdict:** accepted

**Summary.** Accepted: no finding. All eleven statements were recomputed on degenerate and small cases (orders 0 to 5 for the quasigroup statements, `v ≤ 31` for the two constructions, all 30 systems on seven points) and every README Check holds; the statements agree with the sources that could be read (Kettinger's notes and Gardner's four sections) and with the Lean signatures, which elaborate with `sorry` as the only warning. There are three small corrections and four format notes, none blocking. Left to the human reviewers: the sources are course and personal notes, one of them (Moura's slides) could not be read, and one small table is taken from Kettinger's notes.

## C01 — The Summary says Steiner triple systems "are the same as" Steiner quasigroups, but only one of the two round trips is a target

A reader of the Summary (line 18) expects a bijection between systems and operations on a set. Section 3.1 gives, for each system `T`, an operation with the three laws and `steinerTriples op = T`, and 3.2 gives a system from each operation; that two operations with the three laws and the same triples are equal is stated nowhere. It is true: by 3.2 each `{x, y, x ∘ y}` with `x ≠ y` is the three-element member of `T` through `x, y`, so `x ∘ y` is its third point, and `x ∘ x = x`. The smallest change is to make the existence in 3.1 a unique existence (in Lean, `∃!` over the first three laws and `steinerTriples op = T`), or to say in the Summary that each structure is obtained from the other.

## C02 — "The sources take the point set nonempty" (4.3) is not what the sources say

The sentence in 4.3 (line 356), and its counterpart in the pull request description ("which the sources exclude by taking the point set nonempty"), attribute a hypothesis that the two readable sources do not have. Kettinger's Definition 1.1 (p. 1) and Gardner's definition in §1.1 (p. 2) both take `S` to be a finite set, with no condition that it be nonempty, and Gardner's Example 1.1.1 (a) already uses the empty family of triples. Their theorems simply omit `v = 0`. Text that would be right: "The sources' statements omit `v = 0`, although their definitions allow an empty point set; the empty family is then a Steiner triple system."

## C03 — The negative control of 4.1 reproduces the quasigroup table of [K, Example JK2] as it stands

The five rows in the Check of 4.1 (line 303) are Kettinger's table, entry for entry, together with the same pair and the same two triples that the source uses to show the failure. The roadmap needs only the fact, which it can state in its own form: the operation is `i ∘ j ≡ 3 − i − j (mod 5)` with representatives `1, …, 5` (I checked all 25 entries against the rows; it gives `3 ∘ 3 = 2` and `3 ∘ 5 = 5`). Giving the formula with the locator, in place of the rows, keeps the Check and removes the copied table.

## N01 — The module docstring of `Suggested.lean` says the file "states every numbered target of the README"

The file is the acceptance test of the headline theorems; here the two coincide, since each of the eleven numbered targets is a headline or a step the Summary names. Saying "states the roadmap's headline theorems" and that all are statable at the pins would match what the file is.

## N02 — The Dependencies of Layer 3 omit Layer 2

The statement of 3.1 uses `IsQuasigroupOp`, defined in Layer 2; the Dependencies of Layer 3 (line 268) list only Layer 1.

## N03 — [G2, Theorem 1.2.A] and [G3, Theorem 1.3.A] are existence statements, not the constructions

In 4.1 and 4.2 these locators are given for "the Bose triples form a Steiner triple system" and its Skolem analogue. The cited theorems say only that systems of orders `≡ 3` and `≡ 1 (mod 6)` exist; the constructions are in the Notes that precede them (G2, p. 6; G3, p. 3). Adding "the Note before" to each locator would point at the statement used.

## N04 — Kirkman's theorem is stated on `Fin v`, and the transport along a bijection is only a step of its route

A consumer with an arbitrary finite point type needs the transport of 4.3 (line 359). It could be given as a bullet of Layer 1, or 4.3 could be stated for a finite type `α` with `Fintype.card α = v`. A suggestion only.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `IsSteinerTripleSystem` (definition) | empty type; one point; 2 points; `{{0,1,2}}`; four 3-subsets of 4 points | `∅` passes on 0 and 1 points; nothing passes on 2; 4-point family has each pair in 2 triples | determines the object | none |
| 1.1 counting criterion | `v = 0, 1, 2`; four triples on 4 points; Fano with `{0,1,2}` for `{0,2,6}` | `v ≤ 1`: bound forces `T = ∅`; `v = 2`: hypotheses unsatisfiable; `24 > 12`; `42 = 42` but `{0,6}` uncovered | true; both hypotheses needed; matches K Exercise 1.1.4 | none |
| 1.2 bridge to `2`-designs | `v = 3` single triple; Fano; `T = ∅`, `v ≥ 4` | `v = 3`: `3 < 3` fails; Fano `r = 6/2 = 3`, `7·3 = 21`; empty: both sides false | iff holds for `v ≥ 4`; copied structure identical to supplier's | none |
| 2.1 diagonal parity | all symmetric Latin squares of orders 0–5; `ℤ/4` addition; subtraction mod 3 | counts `1, 1, 2, 6, 96, 720`, congruence holds in all; diagonal `0,2` twice each; value 1 occurs 0 times, `m = 3` | true; commutativity needed | none |
| 2.2 idempotent commutative quasigroups | `n = 0, …, 5` exhaustively; `(x + y)h` for odd `n ≤ 9` | idempotent ones number `1, 1, 0, 1, 0, 6`; `n = 3` table `0 2 1 / 2 1 0 / 1 0 2` | iff true, including `n = 0, 1, 2` | none |
| 2.3 half-idempotent quasigroups | formula for `n = 0, …, 8`; G3 tables of orders 4 and 6; `ℤ/4` addition | formula: quasigroup, commutative, `i ∘ i = i mod n` each time; G3 diagonals `1,2,1,2` and `1,2,3,1,2,3`; `1 + 1 = 2 ≠ 1` | true; `n = 0` vacuous; convention matches G3 shifted by one | none |
| 3.1 system to quasigroup | empty and one-point types; Fano | `T = ∅ = steinerTriples`; `0 ∘ 1 = 3`, `0 ∘ 3 = 1`; operation unique (third point of the triple) | true; `IsQuasigroupOp` conjunct follows from the laws | C01 |
| 3.2 quasigroup to system | all idempotent commutative operations on 3, 4, 5 points; midpoint of `ℤ/5` | laws hold for `1, 0, 0` operations; `0 ∘ (0 ∘ 1) = 4 ≠ 1`, ten distinct sets, each pair in 3 | true; third law needed | none |
| 4.1 Bose | midpoint quasigroups `m = 0, 1, 3, 5, 7, 9`; `i ∘ j = 3 − i − j` mod 5 | orders `0, 3, 9, 15, 21, 27` with `0, 1, 12, 35, 70, 117` triples, all systems; non-idempotent: 35 sets, `{(5,0),(5,1)}` in two | true; idempotence needed; `6(m + 3m(m−1)/2) = 3m(3m−1)` | C03, N03 |
| 4.2 Skolem | formula of 2.3 for `n = 0, …, 5`; G3 tables; `ℤ/4` addition | orders `1, 7, 13, 19, 25, 31` with `0, 7, 26, 57, 100, 155` triples; G3: orders 13, 19; `ℤ/4`: `{(1,0),(1,1)}` in two | true; half-idempotence needed; `6(6n² + n) = (6n+1)6n` | N03 |
| 4.3 Kirkman | `v = 0, 1, 2, 3`; `v ≡ 5 (mod 6)`; constructions to `v = 31` | `∅` works for 0, 1; none for 2; `r ≡ 2`, `(2r+1)r ≡ 1 (mod 3)`; supplier gives `r·2 = v−1`, `3|T| = vr` | iff true with the `v = 0` disjunct | C02, N04 |
| 4.4 uniqueness in order seven | all systems on 7 points | 30 systems `= 7!/168`; labelling forces the seven triples `abc, ad₁d₂, ad₃d₄, bd₁d₃, bd₂d₄, cd₁d₄, cd₂d₃` | true; the two point types are separate in Lean | none |

- Downstream use: Kirkman's theorem (Summary), 3 clauses: a system on `Fin v` → `IsSteinerTripleSystem` (Layer 1, with body); existence → 2.2, 2.3, 4.1, 4.2; necessity → 1.2 and StronglyRegularGraphsAndDesigns 5.1 (`IsTwoDesign.card_blocks_through`, `IsTwoDesign.card_blocks_mul`, both in that roadmap's `Suggested.lean` on main).
- Downstream use: the Bose and Skolem constructions (Summary), 4 clauses: quasigroup → `IsQuasigroupOp`; idempotent, commutative → explicit hypotheses; half-idempotent → `IsHalfIdempotent`; the families → `boseTriples`, `skolemTriples` (real bodies).
- Downstream use: uniqueness in order seven (Summary), 3 clauses: two finite types of cardinality 7 → Mathlib `Fintype.card`; systems → `IsSteinerTripleSystem`; isomorphism → `Finset.image` of `Finset.map` along `α ≃ β`.
- Source locators checked against the text: 14 in K (Definition 1.1, Theorem 1.1.3, Exercise 1.1.4, Bose pp. 2–3, p. 4 formulas, Skolem pp. 4–5, Examples JK1–JK3) and 28 in G1–G4 (every one the README gives); the 5 into M could not be read.
- Library declarations opened at the pin: `Fintype.equivFinOfCardEq` (`Mathlib/Data/Fintype/EquivFin.lean`), `Finite.injective_iff_bijective` and `Fintype.card_coe` (`Mathlib/Data/Fintype/Card.lean`), `Finset.card_eq_sum_ones` and `Finset.card_eq_sum_card_fiberwise` (`Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`), `Nat.card_eq_fintype_card` (`Mathlib/SetTheory/Cardinal/Finite.lean`), `Finset.card_eq_three` (`Mathlib/Data/Finset/Card.lean`). Mathlib and Tau Ceti have no quasigroup, Latin square or Steiner system (searched by object; the only hit is a comment in `Mathlib/Algebra/HierarchyDesign.lean`).
- Cross-roadmap citations resolved on main: StronglyRegularGraphsAndDesigns 5.1 (definition identical line for line to the copy; replication number and block count as quoted), LinearAlgebraMethodInCombinatorics 1.3, the Fano plane in `J(7, 3)` in DelsarteTheoryOfCodesAndDesigns and AssociationSchemes, the Latin squares of `ZMod s` in MathematicalStatisticsFoundations.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only supplier is on main. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and nothing else; single `import Mathlib`, no `set_option`, no sorry'd data. One-tactic probe (`rfl`, `simp` with the definitions unfolded, `infer_instance`, `decide`, `omega`, `aesop`) closed none of the 11 theorems. Elaborated types compared with the README statements: no binder lost, generality equal.
- Automatic checks: all passed on this head.
- Overlap check: read StronglyRegularGraphsAndDesigns (the only roadmap in the three closest-roadmap lists); `2`-designs, the replication number and the block count are owned there and cited here; nothing else shared. Ownership against the open pull requests was checked by a search by object (Steiner systems, quasigroups, Latin squares, Kirkman): the only hit outside this roadmap is one scope line of FiniteTwoTransitiveGroups, which owns none of these objects.

Source independence: 18 passages compared with 5 source texts (K and G1–G4; the eleven sampled targets and seven further passages: the routes of 1.1, 4.1, 4.2 and 3.1, the quasigroup and half-idempotent conventions, the docstring of `boseTriples`), none shared in wording, one table taken over (C03); largest share Gardner's notes G1–G4, 28 of 47 locators (K 14, M 5); contents compared with G1–G4 (§1.1, §1.2, §1.3, §3.3): independent (Layer 2 has no counterpart section, Layer 3 ↔ §3.3 stands before Layer 4 ↔ §1.2–§1.3, and that order is not forced by sources but by 4.3 needing 2.2, 2.3, 4.1, 4.2). M was not read.

Research link: Kirkman's existence theorem (Kirkman 1847, as G1 §1.1 attributes it) by the constructions of Bose and Skolem (G2, G3; Lindner–Rodger 2008); the README's scope names Keevash's existence theorem for Steiner systems and the Bruck–Ryser–Chowla formalisation of Wang and Uskuplu (2026) as the neighbouring research. Rests on the README and on G1.

## Not verifiable

- [M] (Moura's slides): no copy from a place that could be confirmed as legal; the five locators into it (slides 3, 10, 11 and 13, 16 to 19) were not checked. Each statement they support is also supported by K or G1–G4, which were read.
- The descriptions of the outside formal developments under "Related formal work" (atlas-lean, formal-conjectures, combinatorial-designs-formalization, solved-conjectures, lean-pool, the Isabelle entry) and the Wang–Uskuplu reference were not opened.
- The non-existence for `v = 10, 11` in the first Check of 4.3 was not recomputed by search; it follows from the necessity argument of 4.3, which was checked.

## Source issues

- **Error** in K at Theorem 1.1.3, printed page 1: the source says a system of order `v` exists iff `v ≡ 1` or `3 (mod 6)`, with any finite point set allowed; it should be to add `v = 0` or require a nonempty point set; affects a stated result.
- **Error** in G1 at Theorem 1.1.3, printed page 7 (and G3 at Theorem 1.3.B, printed page 4): the source says existence iff `v ≡ 1` or `3 (mod 6)` for a finite point set; it should be to add `v = 0` or require the point set nonempty; affects a stated result.
- **Error** in K at The Bose Construction, printed page 2: the source says an idempotent quasigroup suffices, with triples indexed by `i < j`; it should be an idempotent commutative quasigroup, which the count and the covering argument use; affects a stated result.
- **Misprint** in K at Definition 1.3.1, printed page 4: the source says, for order `2n`, `i ∘ i = i` for `i ≤ n/2` and `i − n/2` otherwise; it should be `i ≤ n` and `i − n`; affects nothing.
- **Misprint** in K at Exercise 1.1.4 (proof), printed page 1: the source says to suppose two points `z ≠ w` with equal sets `{x, y, z}` and `{x, y, w}`; it should be two distinct triples of `T` through `x, y`; affects nothing.

## For the human reviewers

- Scope: every source cited for a statement is unrefereed: K is one author's personal notes (unfinished remarks on its p. 8), M course slides, G1–G4 class notes on Lindner–Rodger, *Design Theory* (2008). The textbook itself is cited only through G.
- Licence: [M] is on a university course page that could not be confirmed as its author's own; its text was not read.
- Licence: the Check of 4.1 (README line 303) reproduces the 5×5 table of K, Example JK2; K states no licence (see C03).
- Not tested: the Lean definitions were not compared with the outside formalisations the README names; `IsSteinerTripleSystem` shares its name with `SetFamily.IsSteinerTripleSystem` of facebookresearch/atlas-lean, which the README describes as a different formulation.
