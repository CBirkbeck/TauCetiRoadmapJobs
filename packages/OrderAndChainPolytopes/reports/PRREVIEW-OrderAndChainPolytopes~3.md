# Review of OrderAndChainPolytopes (pull request #4813 at 640c2e4)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new defect; the four new Lean statements (two lattice counts, two volumes) are true on every instance computed. Stanley's 1986 paper was read this time from the author's page, and all twelve of its locators agree with the text. There are two small corrections (one sentence of the description names the wrong supplier; the analytic `sec + tan` identity is §2.49 of its supplier, not §2.31) and one format note, none blocking. One scope question is left to the human reviewers.

## C01 — The description takes the P-partition theorem from TopologicalCombinatorics; the README takes it from SymmetricFunctions §5.2

The description says "consume the P-partition fundamental theorem from TopologicalCombinatorics". TopologicalCombinatorics has no P-partitions (its §1.1 is the Kuhn subdivision, which 2.2 compares with); the README's opening, 2.1 and its *Needs:* line name SymmetricFunctions §5.2, where the fundamental theorem is stated. The sentence that would be right: "consume the P-partition fundamental theorem from SymmetricFunctions §5.2 and compare the sorting cells with the Kuhn cells of TopologicalCombinatorics §1.1".

## C02 — The analytic `sec + tan` identity is ClassicalArithmeticCompletion §2.49, not §2.31

In 2.3 ("its §2.31 supplies the analytic interpretation") and in the ownership paragraph ("§§2.4,2.29–2.31 owns … the formal/analytic sec+tan identities") a reader is sent to §2.31, which is the general principle that a formal identity `F·T(g) = T(h)` specialises on a disc where `g` has no zero. The statement `∑ E_n zⁿ/n! = 1/cos z + tan z` for `|z| < π/2` is that roadmap's §2.49 (the Check of its §2.30 says so). Would cite §2.49 for the analytic identity, in 2.3, its *Needs:* line and the ownership paragraph, and keep §2.31 only if the principle itself is used.

## N01 — Wording

In the Conventions, "The main P-partition convention" still reads as a statement about a repository; "the convention of SymmetricFunctions §5.2" says what is meant. In the ownership section, "not defined in this file" refers to `Suggested.lean`, which the sentence does not name. Corollary 4.4 in its geometric form (two partial orders on one type with the same comparable pairs have equal `chainPolytope`) is statable with the definitions already in the Lean file, if the author wants 2.3 tested as well.

## Previous findings

- R01 — repaired: 2.3 keeps only the fence/alternating-permutation bijection, `e(F_n)=E_n`, `vol(C(F_n))=E_n/n!`, and consumes ClassicalArithmeticCompletion §§2.4, 2.29–2.30; the section for the analytic form is C02.
- R02 — repaired: `latticeCount_order`, `latticeCount_chain`, `volume_orderPolytope`, `volume_chainPolytope` are stated; the docstring names the descent series as the one headline left out, for want of label-word and descent definitions.
- C01 — repaired: 2.2 states the sorting cover of the cube as its own target and gives `N = n`, base `(0,1,…,n−1)`, `f_i = z_i − i` for the comparison (checked below).
- C02 — repaired: `transfer_integral` has no positivity hypothesis; 1.3 says both sides hold at `m = 0`.
- C03 — repaired: `chainPolytope` and `inverseTransfer` use `IsChain (· ≤ ·) (s : Set P)`.
- C04 — repaired: 2.1 says `Ω(P,m)` counts the `(P,γ)`-partitions with values below `m` for a natural labelling.
- C05 — repaired: the description now says "No generic Ehrhart supplier is claimed"; its neighbouring sentence is C01 above.
- N01 — partly repaired: "Main X" is gone from the supplier names, the docstring has the usual title, the fence Check is added; one "main" remains (N01 above).
- Questions of the previous review, answered from the source: Definition 3.1 gives no value at a minimal element (see Source issues), so the README's sentence is right; Example 4.3 is the fence, and the page numbers are the printed ones.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| `transfer_integral` (1.3), no `hm` | `m=0`; 2-chain `f=(½,½)`, `m=2`; `m=1` | `m=0`: both sides `0 = 0`; `2f=(1,1)`, `2φf=(1,0)`; `m=1`, `f=(½,1)`: both false | true | none |
| `latticeCount_order` (2.1) | `m=0`; 2-chain `m=1`; 2-antichain `m=2`; `P=∅` | `{0}`: 1 = `card(P →o Fin 1)` = 1; 3 = 3; 9 = 3²; 1 = 1 | true | none |
| `latticeCount_chain` (2.1) | 2-chain `m=1`, `m=2`; `P=∅` | (0,0),(1,0),(0,1): 3 = 3; `g_x+g_y≤2`: 6 = C(4,2) = 6; 1 = 1 | true | none |
| `volume_orderPolytope` (2.2) | 2-chain; 2-antichain; `P=∅`; fence `a<b>c` | triangle ½ = 1/2!; square 1 = 2/2!; 1 = 1/0!; e = 2, 2/3! = ⅓ | true | none |
| `volume_chainPolytope` (2.2) | 2-chain; fence `a<b>c` | `g_x+g_y≤1`: ½ = ½; `∫₀¹(1−t)²dt = ⅓` = vol O | true | none |
| `chainPolytope` with `IsChain` | 2-chain, `s=∅`, `s={x}`, `s={x,y}` | constraints `0≤1`, `g_x≤1`, `g_x+g_y≤1`; antichain: no pair constraint | intended object | none |
| 2.1 `Ω(P,m)` as bounded `(P,γ)`-partitions | γ natural; one point; 2-chain | natural γ never has `γ(s)>γ(t)` for `s<t`, so weakly increasing maps to `{0,…,m−1}`: `m`; `C(m+1,2)` | agrees with SymmetricFunctions §5.2 | none |
| 2.2 sorting cells against Kuhn cells | `n=0,1,2`; general `n` | base `z=(0,…,n−1)`: every `z+e_(σ0)+⋯` stays weakly increasing and `≤ n`, so `n!` cells; `n=0`: 1 and 1; `n=2`: 2 triangles | agrees | none |
| 2.3 fence and Euler numbers | `n=0..4` | `e(F_n)` = 1,1,1,2,5 = `E_n`; Stanley's `σ(x₁)<σ(x₂)>…` is the reverse-alternating case, also counted by §2.29 | agrees | C02 (pointer) |

Statements the change does not touch stand as in the previous review, of `63f439d`.

- Source locators checked against the text: 12 of 12 into Stanley 1986 (Definitions 1.1, 2.1, 3.1; Corollary 1.3; Theorems 2.2, 3.2, 3.2(b), 4.1; Corollary 4.2; Example 4.3; Corollaries 4.4–4.5; printed pp. 10–16), read from the author's page; Gessel §2 as in the previous review. Stanley states 3.2(b) and 4.1 for positive `m`; the README's `m ≥ 0` is a correct extension (row 1 and 2).
- Cross-roadmap citations resolved on main: SymmetricFunctions §5.2 (`(P,γ)`-partitions as maps `P → ℕ`, fundamental theorem), TopologicalCombinatorics §1.1 and its convention on staircase cells, ClassicalArithmeticCompletion §§2.4, 2.29, 2.30, 2.31, 2.49.
- Library declarations: `IsChain` (`Mathlib/Order/Preorder/Chain.lean`) as used in the two definitions; no order or chain polytope in the pinned Mathlib or Tau Ceti (previous review), and none in any other roadmap, open or on main.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: nine `sorry` warnings, nothing else. One-tactic probe (`rfl`, `simp` with the four definitions unfolded, `infer_instance`) closes none of the nine theorems. Elaborated types compared with the README: the four definitions carry no `[Fintype P]` and need none; the nine theorems carry it.
- No change outside the roadmap folder.
- Overlap check: read CombinatorialConvexPolytopes, UnimodularTriangulationsAndKnudsenMumfordWaterman, EulerianPosetsAndCdIndex, MacdonaldPolynomials (open) and SymmetricFunctions (main); shared: P-partitions and linear extensions, owner SymmetricFunctions; Kuhn cells, owner TopologicalCombinatorics; Euler numbers and `sec + tan`, owner ClassicalArithmeticCompletion; the cube's sorting cells and their volume, owner this roadmap (2.2). No other roadmap owns order or chain polytopes.
- Source independence: changed passages only; 4 passages (1.3, 2.1, 2.2, 2.3) compared with 2 sources (Stanley 1986, Gessel), none shared; largest share Stanley 1986, 12 of 13 locators; contents compared with Stanley 1986 (§§1–6): independent (1.1 merges its §§1–2, 1.2–1.3 split §3, 2.1–2.3 split §4, the cell proof of 2.2 is from its §5; the order is forced by the *Needs:* lines 1.1 → 1.2 → 1.3 → 2.1 → 2.2 → 2.3).
- Research link: the targets are the theorems of Stanley, *Two poset polytopes* (1986), with the descent generating function from Stanley's P-partition theory as surveyed by Gessel (arXiv 2015, §2); rests on the README's references, on Stanley's text and on Gessel §2. The README names no later consumer.

## Not verifiable

- none

## Source issues

- **Gap** in Stanley 1986 at Definition 3.1, equation (7), printed p. 14: the source says the transfer at `x` is the least difference `f(x) − f(y)` over elements `y` covered by `x`, which is a minimum over the empty set at a minimal `x`; it should be `f(x)` there (adjoin a bottom element with value 0); affects nothing.

## For the human reviewers

- Scope: the README states no later theory that uses these results and names no downstream consumer; its sources are one refereed article (Stanley 1986) and one survey (Gessel, arXiv:1506.03508).
