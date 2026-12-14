# Review of DecisionTreeComplexityPartII (pull request #3330 at 13d298e)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed on its degenerate cases (`n = 0`, `k = 0`, `m = 0`, constant functions) and on small instances, each sampled locator was read in the source, the Lean file elaborates with `sorry` as its only warning, and no theorem closes under a one-tactic probe. There are two small corrections (an example that fails at `m = 0`, and a locator that does not cover `D`) and one format note, none blocking. Two points are left for the human reviewers: five classical results are left out of scope because a repository outside the pins proves them, and the outside Lean work named in the Scope was only spot-checked.

## C01 — The example "the even inputs of the cube (`maxDegreeIn = 0`, `2|H| = 2^m`)" fails for `m = 0`

The README promises that every statement holds for `n = 0` unless a hypothesis says otherwise, and 3.1 relies on the case `m = 0` (it is what forces `h(0) ≤ 0`), so a reader tests this example there. In the Examples of Layer 3 (README line 223): for `m = 0` the cube has one vertex, it is even, so `|H| = 1` and `2|H| = 2 ≠ 1 = 2^0`. For `m ≥ 1` the claim is right (`|H| = 2^(m−1)`, and no two even inputs are adjacent). Adding "for `m ≥ 1`" makes it true.

## C02 — The locators of 4.1 and 4.2 do not cover `D`

In 4.1 (line 236) `s = C = k` and `deg = D = k²` are cited to Buhrman–de Wolf, Example 2, p. 11, and in 4.2 (line 260) `s = D = 3^k` to Example 3, p. 11. Example 2 gives `deg = n` and `s = bs = C = √n` only; Example 3 gives `deg` and `s = bs = C = n` only. The values of `D` are stated elsewhere in the survey: for Example 2 in the remark before Open problem 2, p. 16, and after Corollary 5, p. 22; for Example 3 in the paragraph on `E₁₂` on p. 20. Either add those pages, or say that `D` is "proved here" (the routes do prove it, from `deg ≤ D ≤ n` and from `s ≤ D ≤ n`).

## N01 — The module docstring of `Suggested.lean` carries a list of nine declaration names of an outside repository

Lines 21–32 of `Suggested.lean` repeat the `Cslib.*` names that the README's Scope already gives. None of them is a headline that is "not statable at the pins", which is what the docstring is for; one sentence pointing to the Scope section would do.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Shi–Yao, `deg f = n ↔ #even ≠ #odd` | `n = 0`, `f = false`/`true`; all `f` on 1–4 variables; parity, `OR_n`, `E₁₂` | `n=0,false`: `deg=0=n`, counts `0,0` (fails without `n≥1`; hypothesis present). All 4+16+256+65536 functions: top coefficient ≠ 0 iff counts differ, 0 mismatches. `E₁₂`: 3 vs 3, deg 2 | true as stated | none |
| 1.2 `deg(f∘g) = deg f · deg g` | `m = 0`; `k = 0`; `g` constant; `AND₂∘OR₂` | `m=0`: `0 = 0·deg g`. `k=0`: `Fin(m·0)` empty, `0 = deg f·0`. `g` const: `0 = d·0`. `AND₂∘OR₂`: Möbius degree `4 = 2·2`. Count `278² − 256² = 11748` | true | none |
| 2.1 monotone `s ≤ deg` | all monotone on 4 variables; `MAJ₃`; `E₁₂` (non-monotone) | 168 monotone, 136 with `s < deg`, 0 with `s > deg`. `MAJ₃`: `2 ≤ 3`. `E₁₂`: `s=3 > deg=2` | true; hypothesis needed | none |
| 2.2 Turán `n + 1 ≤ 2s` | all nonconstant symmetric, `n = 1..6`; `MAJ_n` odd/even; `x ↦ x₀`, `n=3`; `n = 0` | all `2^(n+1)−2` profiles satisfy it (30 for `n=4`). `MAJ_(2t+1)`: `s=t+1`; `MAJ_(2t)`: `s=t+1`. `x₀`: `s=1`, `4 > 2`. `n=0`: no nonconstant `f` | true | none |
| 3.1 Gotsman–Linial, any `h` | `m = 0` both sides; dictionary `g`; `h = √`; even inputs | `m=0`: `2|H| ∈ {0,2} ≠ 1`, both sides give `h(0) ≤ 0`. `g` true on `|H∩E|` even, `2^(m−1) − |H∩O|` odd; differ iff `2|H| ≠ 2^m`. `s(g,x)` = same-side neighbours | true; monotone `h` not needed | C01 (example, `m=0`) |
| 4.1 `AND_k∘OR_k` | `k = 0, 1, 2, 3` | `k=0`: constant true, all `0`. `k=2`: `s=2`, `deg=4`. `k=3`: `s=3`. General: one false `OR` gives `k` flips; `deg=k² ≤ D ≤ k²` | true | C02 (locator of `D`) |
| 4.2 iterated `E₁₂` | `k = 0, 1`; coefficient of `X₀X₁` | `k=0`: `s=D=deg=1`. `k=1`: `s=3`, `deg=2`, `D=3`. Coefficient `1−1−1+0 = −1`; cast `3·3^k = 3^(k+1)` elaborates | true | C02 |
| 4.3 Rubinstein, `s = 2k`, `bs ≥ 2k²` | `k = 0, 1, 2`; unaligned `k = 2` | `k=0`: constant false, `0=0`, `0≤0`. `k=1`: `s=2`. `k=2`: `s=4` (65536 inputs). Unaligned `k=2`: `s=8`. Weight-3 block: at most one repairing flip | true; alignment needed | none |
| Conventions: coefficient formula, full tree | `E₁₂`, `n = 0` | Möbius sum reproduces `x+y+z−xy−yz−xz`; `n=0` tree is a leaf, depth `0` | true | none |
| `maxDegreeIn` | empty `H`; `H` = whole cube; even inputs | `∅.sup = 0`; whole cube: `m`; even inputs (`m≥1`): `0` | determines the object | none |
| `rubinsteinBlock` (Lean) vs README | `0011`, `0110`, `1100`, `1110` on 4 variables | true, false (`i=1` odd), true, false (weight 3) | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | DecisionTreeComplexity 2.1 | yes | yes | `existsUnique_represents`, `totalDegree_eq_degree`, with `deg ≤ n` and `deg = 0` iff constant |
| 1.1 | DecisionTreeComplexity 1.1–1.3, 2.1 (definitions) | yes | yes | 15 definitions textually identical in the two Lean files |
| 1.1 | DecisionTreeComplexity 2.1 | yes | yes | uniqueness of the multilinear representative |
| 1.2 | DecisionTreeComplexity 2.1 | yes | yes | same |
| 2.1 | DecisionTreeComplexity 2.1 | yes | yes | `Represents`, `degree` |
| 2.2 | DecisionTreeComplexity 1.3 | yes | yes | `sensitivityAt`, `sensitivity` |
| 3.1 | DecisionTreeComplexity 2.1; 5.1, 5.2 in a Check | yes | yes | 5.1 is stated for `2^n < 2|H|`, every `n`; 5.2 is `deg ≤ s²` |
| 4.1 | DecisionTreeComplexity 1.4, 2.2 | yes | yes | the chain for every `f`; `deg ≤ D` |
| 4.2 | DecisionTreeComplexity 1.4; 5.2 in a Check | yes | yes | three inequalities of the chain |
| 4.3 | DecisionTreeComplexity 1.3 | yes | yes | sensitivity, block sensitivity |

- Source locators checked against the text: 9 (BuhrmanDeWolf2002 Lemma 4 p. 12 line 431; Examples 1–3 lines 320, 367, 374; Propositions 2, 4 lines 720, 750; Huang2019 Theorem 1.3 line 69 and p. 2 line 58).
- Library declarations opened at the pin: 9 (`Nat.sInf_le`, `Finset.le_sup`, `Finset.exists_max_image`, `Finset.card_compl`, `Fintype.card_fun`, `Finset.sum_powerset_neg_one_pow_card`, `finProdFinEquiv`, in the files the README names; `Archive/Sensitivity.lean` exists). The pinned Tau Ceti has none of these measures.
- Cross-roadmap citations resolved: 10 rows above, all to DecisionTreeComplexity on main.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, 8 `sorry` warnings and nothing else; no `set_option`, no sorried data. One-tactic probe (`simp`, `rfl`, `simp` with the definitions unfolded, `decide`, `omega`): 0 of 8 close. Elaborated types compared with the README statements: all binders explicit, nothing lost.
- Headlines: 8 in the README, 8 stated in Lean; none non-statable.
- Downstream use: `degree_blockCompose`, 4 clauses: `f`, `g` → native functions; `blockCompose` → 1.2; `degree` → DecisionTreeComplexity 2.1 (copied); product in `ℕ` → Mathlib.
- Downstream use: Gotsman–Linial 3.1, 5 clauses: `h : ℕ → ℝ` → native; `H`, `2|H| ≠ 2^m` → `Finset`; `maxDegreeIn` → 3.1; `degree`, `sensitivity` → DecisionTreeComplexity 2.1, 1.3; cast `ℕ → ℝ` → Mathlib.

Overlap check: read DecisionTreeComplexity, ThresholdFunctionsAndMargins, CommunicationComplexity (and searched CharacteristicPolynomialsAndStarComplements and BooleanFunctionAnalysis); the 15 measure definitions are shared with DecisionTreeComplexity, which owns them and is cited; the Shi–Yao criterion and the Gotsman–Linial equivalence appear there only inside the route of 5.2, not as targets, so this roadmap owns them; nothing else shared. Ownership against the open pull requests was checked by object search over their heads: no other owner.

Source independence: 8 passages compared with 2 sources, none shared; largest share BuhrmanDeWolf2002, 7 of 9 locators; contents compared with BuhrmanDeWolf2002 (sections 2–6: polynomials, machine models, measures, relations, special classes): independent, the layers take Lemma 4 and three examples from its section 4 and two propositions from its section 6 in another order, and Layers 1.2 and 3 are not in it.

Research link: The targets are the statements around Huang's 2019 proof of the sensitivity conjecture: the Gotsman–Linial equivalence (1992) it rests on, and the separating functions of Rubinstein (1995) and Nisan–Szegedy (1994) that bound what it can give, as surveyed by Buhrman–de Wolf (2002); rests on the README's sources, both read.

## Not verifiable

- The claims about `cslib-frontier` other than `QueryComplexity/Monotone.lean`, about `leanprover/cslib` and about `formal-conjectures`: outside the pins; only the one file was opened.
- The Checks "all 11748 pairs" of 1.2 and "every set `H` with `m ≤ 4`" of 3.1 were not rerun exhaustively: the count was confirmed and both statements were proved by hand.
- The journal pagination of Buhrman–de Wolf: only the authors' preprint was read.

## Source issues

- **Error** in BuhrmanDeWolf2002 at Lemma 4, p. 12: the source says full degree is equivalent to unequal even and odd counts, for every `n`; it should be for `n ≥ 1` (for `n = 0` the constant false function has degree `0 = n` and both counts `0`); affects nothing.
- **Error** in BuhrmanDeWolf2002 at Example 1, p. 9: the source says a block fires when any two consecutive variables are the only ones set, and gives `s(f) = √n`; it should be the aligned pairs `x_(2j−1), x_(2j)` (literally read, `n = 16` gives sensitivity `8`, not `4`); affects a stated result.

## For the human reviewers

- Scope: README lines 332–354 leave out five results (Nisan's monotone theorem, `D = n` for symmetric functions, Nisan–Szegedy for approximate degree, the approximate degree of `OR`, Midrijānis's bound) because `cslib-community/cslib-frontier`, which is not a pinned library, proves them. No Tau Ceti roadmap owns them.
- Licence: the README says nothing is taken from `cslib-frontier` (Apache-2.0) or `leanprover/cslib`. I read one file of the former (`QueryComplexity/Monotone.lean` at the named commit: the three names exist, no `sorry`); the nine new definitions were not compared with those repositories.
- Source: the Buhrman–de Wolf locators are those of the authors' 27-page preprint on an author's page, as the References say; the journal's page numbers (21–43) differ.
