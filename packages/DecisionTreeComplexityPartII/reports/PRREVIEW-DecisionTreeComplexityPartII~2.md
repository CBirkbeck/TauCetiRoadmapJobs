# Review of DecisionTreeComplexityPartII (pull request #3330 at cc68c55)

**Verdict:** accepted

**Summary.** Accepted: no finding. The eight theorems, now stated on Tau Ceti's `exactDegree`, `sensitivity`, `blockSensitivity`, `certComplexity` and `decisionTreeDepth`, were recomputed on their degenerate cases (`n = 0`, `m = 0`, `k = 0`, constant functions) and exhaustively on small instances; every sampled locator was read in the source, every cited library declaration was opened at the pin, and the Lean file elaborates with `sorry` as its only warning. Both small corrections of the previous review are repaired; there is one new small correction (two Checks that fail at `n = 0`) and one format note, neither blocking. Three points are left for the human reviewers.

## C01 — Two Checks are stated for every `n` and fail at `n = 0`

The README says that every statement holds for `n = 0` unless a hypothesis says otherwise, and the first Check of 1.1 is itself about `n = 0`, so a reader tests the next ones there. In the second Check of 1.1 (line 74), "`OR_n` is true on `2^(n−1) − 1` even and `2^(n−1)` odd inputs": for `n = 0` the function is constantly false and both numbers are `0`. In the first Check of 2.2 (line 158), "`MAJ_n` … has `s = ⌈(n + 1)/2⌉`": for `n = 0` the function is constant, `s = 0` and `⌈1/2⌉ = 1`. For `1 ≤ n ≤ 8` both are right (`MAJ_n`: `s = 1, 2, 2, 3, 3, 4, 4, 5`). Adding "for `n ≥ 1`" to each makes them true, as the route of 4.1 already does for the same count.

## N01 — The module docstring of `Suggested.lean` still lists nine declaration names of an outside repository

Lines 26–37 of `Suggested.lean` repeat the `Cslib.*` names that the README's Scope gives. None is a headline that is not statable at the pins; one sentence pointing to the Scope section would do.

## Verified sound

Earlier remarks, against this head:

- C01 of the previous review (the even inputs at `m = 0`): repaired. Examples of Layer 3 now read "`maxDegreeIn = 0`, and `2|H| = 2^m` for `m ≥ 1`"; computed `m = 0`: `maxDegreeIn = 0`, `2|H| = 2 ≠ 1`.
- C02 (locators of `D` in 4.1 and 4.2): repaired. 4.1 reads "for `s`, `C` and `deg`; the value of `D` is proved in the route", 4.2 "for `s` and `deg`; the value of `D` is proved in the route"; BuhrmanDeWolf2002 lines 367–371 and 374–383 give exactly those.
- N01 (outside names in the docstring): not repaired; kept as N01 above.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Shi–Yao, `exactDegree f = n ↔ #even ≠ #odd`, `n ≥ 1` | all `f` on 0–4 variables; `E₁₂` | `n=0`, `f=false`: `deg=0=n`, counts `0,0` (the one mismatch; excluded by `0 < n`). `n=1..4`: 0 mismatches of 65812. `E₁₂`: 3 vs 3, deg 2 | true | none |
| 1.2 `deg(f∘g) = deg f · deg g` | all pairs `m,k ≤ 3`, `mk ≤ 6`, constants included | 11748 pairs, 0 failures. `m=0`: `0=0`; `k=0`: `0 = d·0`; `AND₂∘OR₂`: `4 = 2·2` | true | none |
| 2.1 monotone `s ≤ deg` | all monotone on 4 variables; `MAJ₃`; `E₁₂` | 168 monotone, 136 with `s<deg`, 0 with `s>deg`. `MAJ₃`: `2 ≤ 3`. `E₁₂`: `s=3 > deg=2` | true; hypothesis needed | none |
| 2.2 Turán `n + 1 ≤ 2s` | all nonconstant weight profiles, `n = 1..8`; `x₀`; `n = 0`; `MAJ_n` | 0 failures. `x₀`, `n=3`: `s=1`, `4 > 2`. `n=0`: no nonconstant `f`. `MAJ_n`, `n=1..8`: `s = ⌈(n+1)/2⌉`; `n=0`: `0 ≠ 1` | true | C01 |
| 3.1 Gotsman–Linial, any `h` | every `H`, `m ≤ 4`; `m = 0`; `deg f = 0` | `s(g) = max(…)`: 0 failures of 65814 sets. `deg g = m ⇔ 2|H| ≠ 2^m` (`m ≥ 1`): 0 failures. `m=0`: `2|H| ∈ {0,2} ≠ 1`, both sides give `h(0) ≤ 0` | true; monotone `h` not needed | none |
| `maxDegreeIn` | `H = ∅`; even inputs `m = 0..4` | `∅`: `0`. Even inputs: `0`, with `2|H| = 2, 2, 4, 8, 16` against `2^m = 1, 2, 4, 8, 16` | determines the object | none |
| 4.1 `AND_k∘OR_k` | `k = 0..3` | `(s,bs,C,deg,D)`: `(0,0,0,0,0)`, `(1,1,1,1,1)`, `(2,2,2,4,4)`; `k=3`: `s=3`, `C=3`, `deg=9`, so `D=9` | true | none |
| 4.2 iterated `E₁₂` | `k = 0, 1, 2` | `k=0`: `s=deg=D=1`. `k=1`: `s=3`, `deg=2`, `D=C=bs=3`. `k=2`: `s=9`, `deg=4`, `D=9` by the chain | true | none |
| 4.3 Rubinstein | `k = 0, 1, 2`; unaligned pairs | `k=0`: `0=0`, `0≤0`. `k=1`: `s=bs=2`. `k=2`: `s=4`, 8 disjoint pairs at the false input. Unaligned `k=2`: `s=8` | true; alignment needed | none |
| `rubinsteinBlock 4` (Lean body) | `0011`, `0110`, `1100`, `1110` | true, false, true, false | agrees with README | none |
| Conventions: coefficient formula | `E₁₂`, top coefficient for `n ≤ 4` | Möbius sum gives `−1` at `X₀X₁`; top coefficient `(−1)^n(#even − #odd)` | true | none |
| OR count in the Check of 1.1 | `n = 0, 1, 2` | `n=1`: `0, 1`; `n=2`: `1, 2`; `n=0`: `0, 0`, formula undefined | true for `n ≥ 1` | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary, Conventions | DecisionTreeComplexity (definitions of Layers 1–2) | yes, on main | yes | realised at the pin by `TauCeti.decisionTreeDepth`, `certComplexity`, `sensitivity`, `blockSensitivity`, `exactDegree` |
| 3.1 (Check) | DecisionTreeComplexity 5.1 | yes | yes | stated for `2^n < 2|H|`, every `n` |
| 3.1 (Check) | DecisionTreeComplexity 5.2 | yes | yes | `deg ≤ s²` |
| 4.2 (Check) | DecisionTreeComplexity 5.2 | yes | yes | same |
| Scope | DecisionTreeComplexity 3.1–3.3, 4.1–4.4, 5.1–5.3 | yes | yes | the listed bounds are its targets; it leaves Rubinstein's function out of its scope |

No `*Needs:*` line cites another roadmap: all needs are sections of this roadmap, Tau Ceti or Mathlib.

- Source locators checked against the text: 9 (BuhrmanDeWolf2002 Lemma 4 line 431, printed p. 12; Example 1 line 320, p. 9; Examples 2, 3 lines 367, 374, p. 11; Proposition 2 line 720, p. 21; Proposition 4 line 750, p. 22; Huang2019 Theorem 1.3 line 69 and Rubinstein's gap line 58, both p. 2).
- Library declarations opened at the pin: 9 of Mathlib (`Nat.sInf_le`, `Finset.le_sup`, `Finset.exists_max_image`, `Finset.card_compl`, `Fintype.card_fun`, `Finset.sum_powerset_neg_one_pow_card`, `finProdFinEquiv`, `MvPolynomial.aeval`, `MvPolynomial.totalDegree`, each in the file the README names) and 19 of Tau Ceti (every name of "From Tau Ceti", in the four files named, plus `TauCeti.bit`); definitions of `ExactlyRepresents`, `exactDegree`, `flipBlock`, `sensitivityAt`, `sensitivity`, `blockSensitivity`, `certComplexity`, `decisionTreeDepth` read. The pinned Tau Ceti states none of the eight targets.
- Cross-roadmap citations resolved: 5 rows above, all to DecisionTreeComplexity on main.
- Dependency check: `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Elaboration: `Suggested.lean` elaborates, 8 `sorry` warnings and nothing else; no `set_option`, no sorried data; all automatic checks passed. One-tactic probe (`rfl`, `simp`, `simp` with the nine definitions, `omega`, `decide`, `infer_instance`): 0 of 8 close. The 17 elaborated types were compared with the README statements: all binders explicit, nothing lost.
- Headlines: 8 in the README, 8 stated in Lean; none non-statable.
- Downstream use: `exactDegree_blockCompose` (from the Summary), 4 clauses: `f`, `g` → native functions; `blockCompose` → 1.2; `exactDegree` → `TauCeti/Combinatorics/BooleanFunction/Degree.lean`; product in `ℕ` → Mathlib.
- Downstream use: Gotsman–Linial 3.1 (from the Summary), 5 clauses: `h : ℕ → ℝ` → native; `H`, `2|H| ≠ 2^m` → `Finset`; `maxDegreeIn` → 3.1 with `TauCeti.flipBlock`; `exactDegree`, `sensitivity` → Tau Ceti; cast `ℕ → ℝ` → Mathlib. The statements are already in the Lean file and elaborate with no further instance or hypothesis.

Overlap check: read DecisionTreeComplexity, CommunicationComplexity, CharacteristicPolynomialsAndStarComplements; the measures are owned by DecisionTreeComplexity and realised by Tau Ceti, and are cited; the Shi–Yao criterion and the Gotsman–Linial equivalence appear in DecisionTreeComplexity only inside the route of 5.2, not as targets, and it leaves Rubinstein's function outside its scope, so this roadmap owns them; nothing else shared. Ownership against the open pull requests was checked by object search over their heads (block composition, Gotsman–Linial, Shi–Yao, Rubinstein, Turán for symmetric functions): no other owner.

Source independence: 8 passages compared with 2 sources, none shared; largest share BuhrmanDeWolf2002, 7 of 9 locators; contents compared with BuhrmanDeWolf2002 (sections 2–6: polynomials, machine models, measures, applications, special classes): independent, the layers take one lemma and three examples of its section 4 and two propositions of its section 6 in another order, and 1.2 and Layer 3 are not in it.

Research link: The targets surround Huang's 2019 proof of the sensitivity conjecture: the Gotsman–Linial equivalence (1992) it rests on, and the separating functions of Rubinstein (1995) and Nisan–Szegedy (1994) that limit what it gives, as surveyed by Buhrman–de Wolf (2002); rests on the README's sources, both read.

## Not verifiable

- The claims about `cslib-community/cslib-frontier`, `leanprover/cslib` and `google-deepmind/formal-conjectures` in the Scope and in the description: outside the pins; not opened in this round.
- The journal pagination of Buhrman–de Wolf: only the authors' preprint was read.

## Source issues

- **Error** in BuhrmanDeWolf2002 at Lemma 4, p. 12: the source says full degree is equivalent to unequal even and odd counts, for every `n`; it should be for `n ≥ 1` (for `n = 0` the constant false function has degree `0 = n` and both counts `0`); affects nothing.
- **Error** in BuhrmanDeWolf2002 at Example 1, p. 9: the source says a block fires when any two consecutive variables are the only ones set, and gives `s(f) = √n`; it should be the aligned pairs `x_(2j−1), x_(2j)` (literally read, `n = 16` gives sensitivity `8`, not `4`); affects a stated result.

## For the human reviewers

- Scope: README lines 339–361 leave out five classical results (Nisan's monotone theorem, `D = n` for symmetric functions, Nisan–Szegedy, the approximate degree of `OR`, Midrijānis's bound) because `cslib-community/cslib-frontier`, not a pinned library, proves them. No Tau Ceti roadmap owns them.
- Licence: the README says nothing is taken from `cslib-frontier` (Apache-2.0) or `leanprover/cslib`; the nine new definitions were not compared with those repositories.
- Source: the Buhrman–de Wolf locators are those of the authors' 27-page preprint on an author's page, as the References say; the journal's page numbers (21–43) differ.
