# Review of TypeTwoComputability (pull request #5036 at ef40e38)

**Verdict:** accepted

**Summary.** Accepted: no statement was found false, misstated or unowned, and `Suggested.lean` elaborates at the pins with its five `sorry` targets as the only warnings. The mathematics of every layer was recomputed (joins, the advice table, the address arithmetic of the composition, the Cantor-space modulus) and the supplier contract with ComputabilityTheory §0.2 resolves on main. There are three small corrections and three format notes, none blocking. Left for a human: the one textbook locator (Moschovakis, Exercise 3D.21) could not be read through a legal copy, and the uniform results of Layers 3 to 5 cite no published source.

## C01 — The second Check of §4.1 cites §2.1 for a fact of topology and cannot fail

In the Checks of §4.1 (line 237) the sentence "By §2.1 the composite of continuous maps is continuous" attributes closure of continuity under composition to §2.1, which says something else (relatively computable maps are continuous), and "consistent with §3.4" holds for any operation `c` whatever, so the Check does not test the construction. A Check that can fail: take `F` the identity (the program querying `2n + 1`) and `G` the constant map at `q` (the program querying `2n`, relative to `q`). The composite must return `q n`, read at address `4n + 2` of `join (join p q) x`, since `join (join p q) x (4n + 2) = join p q (2n + 1) = q n`; a relocation that sent `2k` to `4k` in `eG` would return `p n` instead.

## C02 — Three declarations of `Suggested.lean` ask an implementer for nothing

`join_two_mul` and `join_two_mul_add_one` close by `simp` after unfolding `join`, and no later proof in the file uses them (`join_mem_cylinder` unfolds `join` itself); `Type2ComputableIn.comp` is `exists_compose` with its existentials unpacked. As targets they carry no content beyond the definitions and §4.1. If they are kept as sanity checks of the parity convention and of the corollary, say so in their docstrings (the first two have none); the README already states the two join identities in §0.1.

## C03 — The README names no statement that the roadmap is built for beyond its own headline

"Downstream consumers: None at present" (line 288), and the scope paragraph puts represented spaces and computable analysis outside the roadmap without saying who would use Layers 3 to 5. The related repository the README cites has an evident consumer: at the cited commit, `continuous_advisedRealizable` in `ComputableAnalysis/Metric/Admissibility.lean` (every continuous map between computably presented metric spaces is realized with advice) is the statement the interpreter of §3.3 and the composition of §4.1 would serve. Would the author say, in one sentence, whether that statement (or which other) is the intended use, so that a reader can judge whether the interface (total maps, advice joined at even addresses, `Primrec₂` composition) fits it?

## N01 — Three `*Needs:*` lines omit inputs their routes use

§5.1's converse "repeats §2.1 at those points, by finite use", so it needs §§0.1 and 1.2 directly, not only §2.1 (a program for a Cantor-space map may diverge off the image of `toBaire`, so §2.1 itself does not apply). §5.2's route uses completeness and soundness of bounded evaluation (`TauCeti.Oracle.Single.Code.exists_evaln_eq_some_of_mem_eval`, `TauCeti.Oracle.Single.Code.evaln_sound`) and a passage from a primitive recursive test to `Nat.RecursiveIn` (Mathlib `Nat.Primrec.recursiveIn` and the closure rules of `Nat.RecursiveIn`). §4.1 builds a parity case split around the relocated `eF`, primitive recursively in `eF`, which needs the program constructors to be primitive recursive as well as query substitution.

## N02 — "Prefix code" is the literature's name for a prefix-free code

Here it means the code of a finite prefix (§0.2), while EntropyAndSourceCoding on main uses `IsPrefixCode` for a prefix-free code in the standard sense. The term is defined at first use, so no statement is ambiguous; "code of a prefix" in the heading and prose would avoid the clash.

## N03 — Form of `Suggested.lean`

The Layer 2 section comment reads "computable maps are continuous" where the README's layer is titled "continuity"; `join_two_mul` and `join_two_mul_add_one` have no docstring.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 Joins | `p = 0`, `x = 1`; `k = 2j`, `2j + 1`; `m = 0` | `join 0 1 k = k % 2`; index `i < 2m` odd gives `i/2 < m`; `m = 0` gives cylinder `univ` both sides | holds; proved in the file | none |
| 0.2 Prefix codes | `m = 0`; lengths `m ≠ m'` on the zero stream | `res x 0 = []` for all `x`; `res` has length `m`, `encode` injective, so codes differ | holds; proved | N02 |
| 0.3 The continuity criterion | point-mass map at `0`; `F x n = x (x 0)` | first fails at `x = 0` for every `m`; second: least `m` is `x 0 + 1` (`m ≤ x 0` leaves `y (x 0)` free) | holds; proved, both directions | none |
| 1.1 Definitions | query program with `F x n = join p x n`; advice chosen per input | `ComputesIn p Code.oracle (join p ·)` closes by `simp [Code.eval_oracle]` in a scratch copy; per-input advice `p = F x` makes every map qualify | not vacuous; quantifier order `∃ e ∀ x n` as stated | none |
| 1.2 Finite use | program querying `1` then `2·O(1) + 1` | use `2·O(1) + 2`, unbounded in `O`; proof takes `m = d.use` from the bounded run | holds; proved from the three pinned lemmas | none |
| 1.3 Relativization | `d` = query at `2z + 1` | `Φ^{join p x}_d (z) = x z`, so the substituted program evaluates as `c` on `x` (ComputabilityTheory §0.2 as on main) | route sound; `simp`/`aesop` do not close it | none |
| 2.1 Computable maps are continuous | discontinuous map of §0.3 | cylinder `m` around `join p x` pulled back to `cylinder x m` since `m ≤ 2m` | holds; proved | none |
| 3.1 The advice table | constant map at `a`; address not a pair with a prefix code; two streams with one prefix code | entry `a n + 1` at length 0; `0`; equal codes force equal length and equal cylinder, so the entry is independent of the chosen stream | well defined; proved | none |
| 3.2 The prefix-search program | zero advice; first positive entry at `m` | all entries `0` gives `Part.none`; else `entry − 1`, entry positive so no truncation; advice read at `2·pair n code` | statement consistent; second clause alone is satisfied by a divergent program, the conjunction is not | none |
| 3.3 The interpreter | continuous `F`, least `m` with positive entry | entry positive iff `F · n` constant on the cylinder; value `F x n + 1 − 1 = F x n` | proved from 3.2 | none |
| 3.4 The characterization (headline) | both directions; discontinuous map | forward by 3.3 with advice `adviceTable F`; backward by 2.1 | proved from 3.2 | none |
| 4.1 Composition with joined advice | addresses `4j`, `4k + 2`, `2j + 1` of `join (join p q) x` | `p j`, `q k`, `x j`; relocated `eF` sees `join p x`, substituted `eG` sees `join q (F x)`; output `G (F x) n` | route sound; statement names `G ∘ F` and `join p q` in that order | C01, N01 |
| 5.1 The specialization | extension `y ↦ F (decide (0 < y ·))` at `toBaire x` | `decide (0 < (b).toNat) = b`, so the extension agrees with `F`; `Bool.toNat` injective for the converse | route sound; not closed by one tactic | N01 |
| 5.2 The uniform modulus (headline) | `x ↦ x (x 0)` on Baire space; fuel `m`, list of length `2m` | Baire map has no uniform modulus; a run at fuel `m` has use `≤ m ≤ 2m`, reads `x i` only for `2i + 1 < m`, so agreement below `m` fixes the output | statement true; `μ` recursive in `p` by bounded search | N01 |
| 3.3 interpreter as headline | `∃ e, ∀ F` order | program fixed before `F` in the elaborated type | as README | none |

- Source locators checked against the text: 0 of 2 (see Not verifiable).
- Library declarations opened at the pins: 11 Tau Ceti (`Computability/SingleOracle/Code.lean`: `eval`, `eval_oracle`, `eval_comp`, `exists_forall_eval_eq_of_partrec`; `Evaln.lean`: `evaln`, `evaln_mono`, `evaln_use_le`, `evaln_eq_some_of_eqOn`, `evaln_sound`, `exists_evaln_eq_some_of_mem_eval`; `Primrec.lean`: `primrec_evaln_list`), Mathlib `Nat.RecursiveIn` (`Computability/RecursiveIn.lean`); the Mathlib names of Layer 0 are used in the file's elaborated proofs. Tau Ceti's `Set.join` (`Computability/Join.lean`) is the join of sets, not of streams: no duplication.
- Cross-roadmap citations resolved: 1 (ComputabilityTheory §0.2 on main: query substitution, primitive recursive on programs, oracle-independent, evaluating as the outer program against the inner program's function; its scope lists Type-2 computability as not in scope).
- Elaboration: `Suggested.lean` elaborates with five `declaration uses sorry` warnings and nothing else; no `set_option`, no sorried definition. `#check` of all 14 theorems in a scratch copy: each elaborated type equals its README statement, no binder lost.
- One-tactic probe of the sorried targets (`simp`, `simp_all` with the definitions, `aesop`): none closes.
- Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Related repository at commit `8e75bb7`: `Type2Computable`, `type2Computable_continuous`, `AdvisedRealizes`, `continuous_advisedRealizable` and `uniformPrefixTableSearch` exist in the files the README names; the search is unrelativized, as the README says.
- Downstream use: characterization (§3.4), 4 clauses: map of Baire space → Mathlib Pi topology; `Continuous` → Mathlib; advice and join → §0.1; `Type2ComputableIn` → §1.1 with Tau Ceti `Code.eval`. Downstream use: interpreter (§3.3), 3 clauses: one program before `F` → §3.2; advice table → §3.1; `ComputesIn` → §1.1. Downstream use: uniform modulus (§5.2), 4 clauses: `CantorComputableIn` → §5.1; `μ` total → statement; recursive in `p` → Mathlib `Nat.RecursiveIn`; agreement below `μ n` → statement. All in `Suggested.lean`.

Overlap check: read ComputabilityTheory, CantorSetAndCompactMetricSpaces, BorelEquivalenceRelations (main) and searched InfiniteGamesAndDeterminacy (open) by object; nothing shared. Query substitution is owned by ComputabilityTheory §0.2 and cited; cylinders are Mathlib's in all of them.

Source independence: 3 passages compared with 1 source (the docstrings and signatures of the related repository at `8e75bb7`), none shared; largest share Moschovakis, 2 of 3 locators; its text and contents could not be read, and the roadmap cites one exercise of it, so its six layers cannot map onto its chapters.

Research link: The characterization is Moschovakis (2009), Exercise 3D.21, as the README gives it; the uniform interpreter, composition and modulus are stated as the roadmap's own derivations. The README names no later research use; the line rests on the README alone.

## Not verifiable

- Moschovakis, *Descriptive Set Theory*, second edition, Exercise 3D.21, p. 117 (§§2.1, 3.4): the README's link is the author's page under initials only, which the sources service does not accept as an author's page; no other legal copy was sought.
- Soare, *Recursively Enumerable Sets and Degrees*, III.1.9 (§1.2): the book is behind a paywall. The pinned Tau Ceti module `Computability/SingleOracle/Evaln.lean` cites the use principle under the same number, which is consistent but is not the source.

Automatic checks set aside as false positives: two names in code font reported as undeclared names of this roadmap are declarations of the related repository, which the README labels as such with their file.

## Source issues

- none

## For the human reviewers

- **Not tested.** Moschovakis, Exercise 3D.21, p. 117, the only textbook locator for the headline, was not read: the linked copy is on a page under the author's initials. Wording and arrangement were not compared with it.
- **Scope.** The headline is a textbook exercise; the References table gives §§3.1–3.3, 4.1 and 5.2 as the roadmap's own derivations with no published source, and the README names no downstream consumer (README lines 288, 342–344).
- **Licence.** `Type2Computable` shares its name with a definition in `cameronfreer/computable-analysis` (`ComputableAnalysis/TypeTwo/Continuity.lean`, Apache 2.0, the pull request's author); the carrier differs (that repository's own oracle programs), and no other declaration name is shared.
