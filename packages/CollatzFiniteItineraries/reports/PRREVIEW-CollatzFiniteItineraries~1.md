# Review of CollatzFiniteItineraries (pull request #6534 at caa7a91)

**Verdict:** accepted

**Summary.** Accepted: every statement, Check and proof route was recomputed and none is false, the file elaborates with `sorry` as its only warning, and the roadmap cites no other roadmap and duplicates nothing in Mathlib, Tau Ceti or another roadmap. There are six small corrections (the most substantial: Layer 3 states its results only at the constants 500, 756, 1200 although the same argument gives them in general) and two format notes, none blocking. Three points are left to the human reviewers: whether finite Collatz certificates whose only source is the author's own unpublished Lean files are in scope, the licence of those files (the Lean signatures coincide with them), and one source that could not be read.

## C01 — Layer 3 is stated only at `M = 500, p = 756, q = 1200`, while the argument of 3.1 and 3.2 proves the same results for every admissible triple

A reader takes the three constants for part of the mathematics; they are one instance, chosen with a margin of about 1.029 in the factor inequality, and a library built on 3.1 as written cannot reuse it at another density `p/q` or cutoff. The route of 3.1 already is the general one: `M₀*(3*M+1) ≤ (3*M₀+1)*M` holds exactly when `M₀ ≤ M`, so `2*(3*M₀+1)^p ≤ 2^q*M₀^p` passes to every `M ≥ M₀`, and 2.3 at `M = x` gives: if the factor inequality holds at `M₀`, `M₀ ≤ x`, `0 < x`, `0 < k` and `O(q*k,x) ≤ p*k`, then `S^[i] x < x` for some `i ≤ q*k`. (The hypothesis `0 < x` is needed: `M₀ = 0, p = 0, q = 1, x = 0` satisfies the rest and has no descent.) Likewise 3.2 holds with any `M`, `N` such that every positive seed below `M` reaches 1 within `N` shortcut steps, with deadline `2*q*k + 2*N`.

The smallest change: state these general forms in 3.1 and 3.2 (lines 99–106 and 121–124) and keep the numerical statements as their instances, which need only the one inequality `2*1501^756 ≤ 2^1200*500^756` (I confirmed it, and that it fails at `M = 473` and holds for all `M ≥ 474` up to 3000).

## C02 — The classical results are cited without locators at the claims, and the product estimate is in the proof of the cited lemma, not its statement

In 1.2 (line 44) "the classical parity coding" carries no locator. In Terras it is Theorem 1.2 (periodicity) with Corollary 1.3 (the encoding of the integers of `[1, 2^k]` takes every value of `{0,1}^k`), pp. 242–243; that is the case `a = 1, b = 1` of 1.2, and `a = 0, b = 1` follows by the periodicity. In 2.2 no source is cited at the claim; the References give Monks–Yazinski Lemma 4.2, whose statement is a lower bound for the limiting density of odd steps of a rational with odd denominator. What 2.2 uses is the step inside its proof (the comparison of the odd branch with multiplication by `(3 + 1/m)/2` on states `≥ m`, and the resulting bound of the `n`-th iterate), there over real numbers and here cleared of denominators. Put "(Terras, Theorem 1.2 and Corollary 1.3, pp. 242–243)" at the claim in 1.2 and "(the proof of Monks–Yazinski, Lemma 4.2)" at the claim in 2.2.

## C03 — `Function.iterate` is not a declaration

The Conventions (line 16), the Needs line of 1.1 (line 34) and the Mathlib contract (line 143) name `Function.iterate`; a reader who searches Mathlib finds no such declaration. The iterate is `Nat.iterate`, with notation `f^[n]`, in `Mathlib/Logic/Function/Iterate.lean`; `Function.iterate_succ_apply` and `Function.iterate_add_apply` are in that file and are named correctly. Write `Nat.iterate` in the three places.

## C04 — 3.2 prescribes how the table is to be proved, and gives no value by which its constant can be checked

"Check the bounded table in the Lean kernel" (line 118) is an instruction about an implementation, not mathematics, and the only Check on the table is seed 3. The fact is: the largest number of shortcut steps a positive seed below 500 needs to reach 1 is 91, attained at 327 (143 ordinary steps); so the bound 129 is true and not sharp (the deadline would hold with `2400*k + 182`). Replace the sentence by the statement that the result is a finite verification over the 499 seeds, and add the extremal seed as a Check, saying that 129 is a convenient bound, or use 91.

## C05 — The README names no statement the roadmap is for and no consumer

A reader cannot tell which of the six targets is the goal and what later work would use them: there is no downstream consumer, and "Scope and ownership" (lines 133–137) says only what is excluded. Say in one or two sentences which statements are the end targets (the affine parity bijection of 1.2 and the cutoff criterion of 2.3 are the general ones) and which roadmap or line of work would cite them.

## C06 — The scope claims parity itineraries of the ordinary map, which the roadmap does not define

"This roadmap owns finite parity itineraries for the ordinary and shortcut maps" (line 133): `P(j,x)` and `O(j,x)` are defined for the shortcut map only, and the ordinary map enters through the time conversion of 2.1 and the deadline of 3.2. Write "finite parity itineraries of the shortcut map and their conversion to ordinary time".

## N01 — Two names in code font are declared nowhere

`dyadic_window_forces_below` (line 103) and `shortcut_hits_one_below_500` (line 117) are not in `Suggested.lean`, so a reader cannot tell them from the declared names. Say they are proposed names, or write the results in prose.

## N02 — The reference list

The third entry (lines 160–167) narrates ("Prior Lean sources check …", "The open condition is recorded in the source …") and links axiom reports; a reference entry names the work. The Monks–Yazinski entry has no year or journal.

## Questions for the author

- Does Everett's paper contain the parity coding in the form cited (the bijection on a block of `2^k` integers)? The text is behind the publisher's paywall and I could not read it; the README gives no locator for it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 definitions, recurrences, `O ≤ j` | `x < 300`, `j < 30`; seed 3, `j = 3`; `j = 0` | inputs `3,5,8`, `P(3,3) = {0,1}`; both recurrences equal on all 9000 pairs; `P(0,x) = ∅` | true | none |
| 1.1 wrong model (parities of outputs, not inputs) | seed 3, `j = 3` | outputs `5,8,4` give `{0}`, the Check gives `{0,1}` | excluded by the Check | none |
| 1.2 affine bijection | `j ≤ 7`, `a ≤ 11`, odd `b ≤ 13` (672 families); `j=2,a=0,b=1`; `j=1,a=0,b=2` | `2^j` distinct images in all 672; `∅,{0},{1},{0,1}`; even slope: one image for two parameters | true; oddness needed | none |
| 1.2 route | `x = a+b(2q'+r)` | even: `S(x) = (a+br)/2 + b q'`; odd: `(3(a+br)+1)/2 + 3b q'`; slopes `b`, `3b` odd | route sound | none |
| 2.1 `T^[j+O(j,x)] x = S^[j] x` | `x < 300`, `j < 30`; `x=3, j=2`; `x = 0, 1` | equal on all pairs; `S^2(3) = 8 = T^4(3)`, `O = 2`; `S(0)=T(0)=0`, `S(1)=2=T^2(1)` | true | none |
| 2.2 product estimate | `M < 40`, `x < 200`, `j < 25` (100,439 instances with the hypothesis); `M = 0` | inequality holds in all; Check `288 ≤ 300`; `M = 6`: `1152 > 1083` | true; hypothesis needed | none |
| 2.3 cutoff criterion | `M < 30`, `p < 6`, `q < 9`, `k < 4`, all `x < M*2^k` (34,502 instances); `k = 0`; `q = 0` | a state `< M` by time `q*k` in all; `k = 0`: `i = 0`; `q = 0`: factor hypothesis unsatisfiable | true | none |
| 2.3 Checks | `M=2,p=0,q=k=1`, seeds 2 and 4 | seed 2: `O = 0`, `S(2) = 1 < 2`; seed 4: `4 < 4` fails, `S(4) = 2` | true | none |
| 3.1 factor inequality | `M = 500`; `M = 473, 474, 499`; `500 ≤ M < 3000`, `10^9`, `10^30` | ratio right/left `≈ 1.0292` at 500; false at 473, true from 474; true on all larger tried | true | C01 |
| 3.1 descent | seeds `500 … 19999`, `k = 1`; `x = 512`; `k = 0` | all 19,500 satisfy the quota and descend by time 1200; `O(1200,512) = 596 ≤ 756`, `S(512) = 256`; `k = 0` no descent | true | C01 |
| 3.1 general form | `M₀ = 0, p = 0, q = 1, x = 0, k = 1` | hypotheses hold without `0 < x`, no state below 0 | needs `0 < x` | C01 |
| 3.2 table | all `0 < x < 500` | maximum shortcut hitting time 91 at 327; bound 129 | true, not sharp | C04 |
| 3.2 deadline | `k = 1, 2`, all `0 < x < 500*2^k` meeting the quota; seeds 3, 512 | largest ordinary hitting time 181 `≤ 2658`; seed 3 at shortcut time 5; 512 at ordinary time 9 | true | none |
| `Suggested.lean` against the README | six theorems, four definitions | binders, hypotheses and bounds identical to 1.2, 2.1, 2.2, 2.3, 3.1 (descent), 3.2 (deadline); no section variables | agree | none |
| one-tactic probe | each theorem with `simp` with the definitions unfolded, `rfl`, `decide`, `omega`, `aesop` | none closes | no padding | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| none | no section cites another roadmap | n/a | n/a | suppliers are Mathlib only |

- Downstream use: affine parity bijection (1.2), 4 clauses: shortcut map → `shortcut`; odd positions → `parityPositions`; odd slope → hypothesis `b % 2 = 1`; bijection onto subsets of `range j` → `Set.BijOn`, `Finset.powerset` (Mathlib).
- Downstream use: cutoff criterion (2.3), 4 clauses: factor inequality → hypothesis; seed bound → hypothesis; odd count → `oddCount`; visit below `M` → `Nat.iterate` of `shortcut`. The general descent form of C01 was written as a probe statement and elaborates with the extra hypothesis `0 < M` (or `0 < x`).
- Downstream use: stopping deadline (3.2), 4 clauses: ordinary map → `ordinary`; window hypotheses → as in 3.1; table → 3.2 first target; time conversion → 2.1. The README itself names no consumer (C05).
- Source locators checked against the text: 2 (Terras Theorem 1.2 and Corollary 1.3, Terras1976 lines 74–84 and 110–116; Monks–Yazinski Lemma 4.2 and its proof, MonksYazinski lines 432–488); the author's two Lean files read in full for the statements of 1.2, 2.1, 2.2, 3.1, 3.2.
- Library declarations opened at the pin: `Function.iterate_succ_apply`, `Function.iterate_add_apply`, `Nat.iterate` (`Mathlib/Logic/Function/Iterate.lean`), `Finset.card_powerset` (`Mathlib/Data/Finset/Powerset.lean`), `Finset.surjOn_of_injOn_of_card_le` (`Mathlib/Data/Finset/Card.lean`); no Collatz map in Mathlib or Tau Ceti at the pins.
- Cross-roadmap citations resolved: 0 (there are none). Dependency check: `depcheck: 35 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failed (a name in code font that is not declared), raised as N01. Elaboration of `Suggested.lean`: six `sorry` warnings, nothing else; no `set_option`, no sorried data. `#check`-level comparison done on the elaborated signatures: nothing dropped.
- No change outside the folder; the description's claims (three layers, six `sorry` bodies, Lean 4.37.0-rc1, the Mathlib pin) agree with the head.
- Overlap check: the three closest-roadmap lists are empty; searched the roadmaps on main and at the open heads for Collatz, Syracuse and parity vectors and found no other owner; nothing shared.
- Source independence: 8 passages compared with 4 sources (Terras, Monks–Yazinski, the author's two Lean files), none shared beyond one docstring of a dozen words that paraphrases the author's own; largest share Monks–Yazinski, 1 of 1 locators; contents compared with Monks–Yazinski: independent. Layers 2–3 run in the order of the author's second Lean file, an order the Needs lines 2.2 → 2.3 → 3.1 → 3.2 force. Everett could not be read.
- Research link: 1.2 generalises the parity-vector bijection of Terras (1976), Theorem 1.2 and Corollary 1.3; 2.2 is the integer form of the orbit estimate in the proof of Monks–Yazinski, Lemma 4.2. Both rest on texts read. Layer 3 connects to no published result found.

## Not verifiable

- Everett (1977): the DOI resolves only to the publisher's paywalled page; cited in the README without a locator.

## Source issues

- none

## For the human reviewers

- Scope: the results of 2.3 and Layer 3 (constants 500, 756, 1200) appear in no refereed source I found; their only source is the pull request author's own unpublished Lean files, whose headers say an AI system assisted. No roadmap consumes them.
- Scope: the subject is finite arithmetic of Collatz orbits; Layer 3's two inputs are finite verifications (a 2400-digit inequality, a table of 499 orbits), and the README says the condition that would give the conjecture is open (README lines 135–136).
- Licence: the six theorem names, the definitions and the statements of `Suggested.lean` agree with `Residue27PrefixBounds.lean` and `OddWindowArithmetic.lean` in the public repository `ilakkmanoharan/open-math-agents` (the pull request's author); that repository's licence was not read.
- Not tested: Everett's paper could not be read, so the wording was not compared with it.
