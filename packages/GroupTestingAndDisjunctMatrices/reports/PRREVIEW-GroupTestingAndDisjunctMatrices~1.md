# Review of GroupTestingAndDisjunctMatrices (pull request #3359 at b344dcb)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the example closing Layer 1 gives a false reason for a true conclusion (a column is said to equal the union of the other two, where it is only contained in it). Every stated theorem, proof route and Check was recomputed and holds, every source locator was read at its place and agrees, and `Suggested.lean` states all nine headline results at the README's generality. There is one small correction (a Mathlib file path) and no format note; the human reviewers have two points to note.

## R01 (P2) — The example of Layer 1 says each column is the union of the other two; it is only covered by that union

The example is there to show a reader why `1`-disjunct does not give `2`-disjunct, and the reason it gives is false, so a reader who checks it finds an equality that fails and cannot tell whether "disjunct" was meant to forbid equality with a union (the union-free condition that the scope section takes care to separate from it) or covering. In the Examples of Layer 1 (line 99): "each column is the union of the other two". For the columns `{1,2}`, `{1,3}`, `{2,3}` one has `{1,3} ∪ {2,3} = {1,2,3} ≠ {1,2}`; what holds, and what refutes `2`-disjunctness with `L` the other two items, is `{1,2} ⊆ {1,3} ∪ {2,3}`. The conclusion (1-disjunct, not 2-disjunct) is right. Smallest change: "each column is contained in the union of the other two".

## C01 — The supplier contract places `Nat.choose_symm` in a file that does not exist

Under "From Mathlib" (line 414) the lemma is given as `Mathlib/Combinatorics/Choose/Basic.lean`: `Nat.choose_symm`. The pinned Mathlib has no such file; the declaration is at `Mathlib/Data/Nat/Choose/Basic.lean`, line 195, with the hypothesis `k ≤ n` as quoted. Replace the path.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `IsDisjunct`, `IsSeparableUpTo`; two definitional facts | identity design; one item in no test; `L = ∅` | identity: `{i} ⊄ L` for `i ∉ L`, all `d`; empty column: `∅ ⊆ S(∅)`, fails `0`-disjunct (both elaborated as Lean examples) | holds | none |
| Conventions: two readings of disjunct | `n = 0`; `n = 1, d = 1, t = 0`; `n ≥ d + 1` | exact-size reading vacuous for `1 ≤ n ≤ d`; `t = 0 < 1 = min(1, 3)` | holds | none |
| 1.2 separable ⇒ `(d − 1)`-disjunct | `d = 0` (ℕ subtraction), `d = 1` | `d = 0`: every design `0̄`-separable, empty column not `0`-disjunct, so `1 ≤ d` needed; route: `S(L ∪ {i}) = S(L)` | holds | none |
| Layer 1 example | columns `{1,2},{1,3},{2,3}` | `{1,3} ∪ {2,3} = {1,2,3} ≠ {1,2}`; `{1,2} ⊆ {1,2,3}` | stated reason false | R01 |
| 2.1 Bassalygo | `n = 0`; `d = 0`; induction step | `d = 0`: `min(n,1) ≤ t`; step: `min(n−1, C(d+1,2)) + d + 1 = min(n + d, C(d+2,2))`; private-test lemma with empty column gives `L = ∅` | holds | none |
| 2.2 Sperner exactness | `t = 0, 1, 2, 3, 5` | `t = 0`: only `n = 0`, `C(0,0) = 1`; `t = 1`: `m = 1`, one item `{0}`; `C(2,1) = 2`, `C(3,1) = 3`; `t = 5`: `m = 3`, 10 sets | holds | none |
| 3.1 Kautz–Singleton | `d = 0`; `λ = 0`; equal words | `|S i ∩ S(L)| ≤ dλ < |κ| = |S i|`; equal words force `λ ≥ |κ|`, so `d = 0`; source condition `sλ ≤ w − 1` equals `dλ < |κ|` | holds | none |
| 3.2 Reed–Solomon | `k = 0, 1`; `k > q`; `(q,k) = (3,2), (5,3), (7,2)` | `k = 0`: 1 item, `q` tests; `k = 1`: `λ = 0`; `k − 1 ≥ q` forces `d = 0`; `(3,2)`: `d = 2`, line covered by 3 others; `(5,3)`: `2 + 2 + 1 = 5` | holds | none |
| 4.1 union bound | `p < 0`; `t = 0`; `p = 2, n = 3, d = 2, t = 1`; `n = 1, d = 1, t = 0` | `p < 0`: left side `≥ n·C(n−1,d) ≥ 1`; `3·1·(1 − 2) = −3`; `1·C(0,1)·1 = 0` | holds; both hypotheses needed | none |
| 4.2 `t > e(d+1)² log n` | `n = 0`, `n = 1`, `d ≥ n` | `log 0 = 0`: `t ≥ 1`, empty family; `n = 1`: one item in one test; `d' = n − 1`: `(d'+1)² ≤ (d+1)²` | holds | none |
| 5.1 Dorfman threshold | `k = 0`; `k = 2, 3, 4`; `p = 3`; `p = 3/10`; `p < 0` | sum `= 1 + k(1 − (1−p)^k)`; `2^(1/2) = 4^(1/4) ≈ 1.414 < 3^(1/3) ≈ 1.442`; `1 − 3^(−1/3) ≈ 0.3066`; `p = 3`: `−5 < 2`; `2971/1000` | holds | none |
| 5.2 `2√p ∓ p` | `p = 0`; `p = 1/100`, `k = 10, 11`; `p = 1` | `p = 0`: `1/k > 0`; `k = 10`: `0.195617925`, `k = 11`: `0.195571`; bounds `0.19`, `0.21`; `p/y + y ≥ 2√p` | holds | none |

- Source locators read at the text: 21 (12 in Aldridge–Johnson–Scarlett, 9 in D'yachkov); all agree, with print page = PDF page − 3 and − 2 respectively.
- Library declarations opened at the pin: 18 cited Mathlib names elaborated with `#check`; `IsAntichain.sperner` at `Mathlib/Combinatorics/SetFamily/LYM.lean` line 235, `GaloisField.card` at `Mathlib/FieldTheory/Finite/GaloisField.lean` line 117, `Nat.choose_le_pow` at `Mathlib/Data/Nat/Choose/Bounds.lean` line 54; one wrong path (C01).
- Cross-roadmap citations resolved: 1 (BoundsOnCodes 4.2 on main defines `grsCode` and states its MDS property).
- Signatures: `#check @name` on the 9 theorems; each elaborated type equals its README statement; no binder lost.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; no `set_option`, no sorried data, single `import Mathlib`.
- One-tactic probe (`rfl`, `simp`, `simp_all` and `grind` with the two definitions unfolded): none of the 9 theorems closes.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no change outside the folder; the automatic checks all passed.
- Headline theorems (Bassalygo, Sperner exactness, Kautz–Singleton with its Reed–Solomon case, the union bound and its explicit form, both Dorfman theorems): all stated in `Suggested.lean`; none unstatable.

Overlap check: read SymmetricChainDecompositions, DeletionCorrectingCodes, BoundsOnCodes; nothing shared (SymmetricChainDecompositions leaves Sperner's theorem for the Boolean lattice to Mathlib, as this roadmap does; BoundsOnCodes owns `grsCode`, which is cited here and not restated).

Source independence: 17 passages compared with 2 sources, none shared; largest share Aldridge–Johnson–Scarlett, 12 of 21 locators; contents compared with Aldridge–Johnson–Scarlett: independent (Layers 1, 2 and 4 draw on its §1.6, Layer 5 on the earlier §1.5, Layer 3 on §5.7 and on D'yachkov).

Research link: Layers 1–4 are the zero-error nonadaptive theory (Bassalygo's bound, Kautz–Singleton 1964) that Aldridge–Johnson–Scarlett 2019, §1.6, present as the base for the bounds of D'yachkov–Rykov, Ruszinkó and Füredi and the Porat–Rothschild construction; Layer 5 is Dorfman 1943. Rests on that survey's text.

## Not verifiable

- The "Prior formalization" paragraph of the scope section (the contents of atlas-lean, formal-conjectures and qatlib at the commits named): the repositories were not opened in this review.
- Dorfman 1943 and Kautz–Singleton 1964: cited through the two surveys and not read; no statement of the roadmap rests on a locator into them.
- The exhaustive enumerations reported in the Checks of 1.2, 2.1, 2.2 and 3.2 were not rerun; the statements they test were verified by proof and at the instances in the table.

## Source issues

- **Error** in Aldridge–Johnson–Scarlett (arXiv:1902.06002v3) at Definition 1.11 with Theorem 1.5, p. 20: the source says disjunctness quantifies over sets of exactly k columns, and then bounds T below by min((k+1)(k+2)/2, n); it should quantify over at most k columns or assume n ≥ k + 1, since one column in no test is vacuously disjunct with T = 0; affects a stated result.
- **Misprint** in D'yachkov (arXiv:1401.7505v1) at §2.3, the definition of a KS-code after Theorem 4, p. 13: the source says the strength is at most the ceiling of (w − 1)/λ; it should be the floor, as in Theorem 4 itself; affects nothing.

## For the human reviewers

- Scope: 1.2, 4.1, the constant of 4.2 and both Dorfman theorems 5.1–5.2 carry "(Proved here.)" and no source locator for the statement as written (README lines 84, 241, 269, 308, 336); their routes were checked by hand in this review.
- Licence: the scope section describes three public Lean repositories (README lines 384–405) and says nothing is taken from them; they were not opened here.
