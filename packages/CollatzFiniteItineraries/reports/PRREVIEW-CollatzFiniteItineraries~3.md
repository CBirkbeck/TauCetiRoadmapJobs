# Review of CollatzFiniteItineraries (pull request #6534 at caa7a91)

**Verdict:** accepted

**Summary.** Accepted. The folder has not changed since the previous review of this head, so this round read the pull request's title and description, as they stand now, against it: no sentence that describes the change is contradicted by the head (a new roadmap, three layers, Checks in each numbered section, six `sorry` bodies, the Lean and Mathlib pins, finite scope), and the statements they name were recomputed. Six small corrections and two format notes stand from the previous review, none blocking. Scope, the licence of the author's Lean sources and one unread source are left to the human reviewers.

## C01 — Layer 3 is stated only at `M = 500, p = 756, q = 1200`, while the argument of 3.1 and 3.2 proves the same results for every admissible triple

A reader takes the three constants for part of the mathematics, and a library built on 3.1 as written cannot reuse it at another density `p/q` or cutoff. The route of 3.1 is already the general one: `M₀*(3*M+1) ≤ (3*M₀+1)*M` holds exactly when `M₀ ≤ M`, so the factor inequality passes from `M₀` to every `M ≥ M₀`, and 2.3 at `M = x` gives descent for every `x ≥ M₀` with `0 < x`, `0 < k` and `O(q*k,x) ≤ p*k`. (Without `0 < x`, the instance `M₀ = 0, p = 0, q = 1, x = 0` has no descent.) 3.2 likewise holds for any `M`, `N` such that every positive seed below `M` reaches 1 within `N` shortcut steps, with deadline `2*q*k + 2*N`.

The smallest change: state these general forms in 3.1 and 3.2 (lines 99–106 and 121–124) and keep the numerical statements as their instances. The description already calls the stopping deadline "a worked application of the criterion"; the README would then say the same.

## C02 — The classical results are cited without locators at the claims, although the description has them

The description gives "Terras, Theorem 1.2 and Corollary 1.3, printed pp. 242–243", "the proof of Monks and Yazinski's Lemma 4.2" and the journal reference *Discrete Mathematics* 275 (2004), 219–236. The README has none of them: 1.2 (line 44) says "the classical parity coding" with no locator, 2.2 cites nothing at the claim, and the reference entry (line 158) cites Lemma 4.2, whose statement is a density bound and not the product estimate, and gives no journal or year. The description is not part of the merged roadmap, so a reader of the README cannot find the results. Put the Terras locator at the claim in 1.2, "(the proof of Monks–Yazinski, Lemma 4.2)" at the claim in 2.2, and the journal reference in the entry. The description also names a preprint as documenting the estimates and the `500`, `756`, `1200` certificate; if it is a source of Layer 3, the References would list it.

## C03 — `Function.iterate` is not a declaration

The Conventions (line 16), the Needs line of 1.1 (line 34) and the Mathlib contract (line 143) name `Function.iterate`; Mathlib has no such declaration. The iterate is `Nat.iterate`, notation `f^[n]`; `Function.iterate_succ_apply` and `Function.iterate_add_apply` in `Mathlib/Logic/Function/Iterate.lean` are named correctly. Write `Nat.iterate` in the three places.

## C04 — 3.2 prescribes how the table is to be proved, and gives no value by which its constant can be checked

"Check the bounded table in the Lean kernel" (line 118) is an instruction about an implementation. The fact is that the largest number of shortcut steps a positive seed below 500 needs to reach 1 is 91, attained at 327, so the bound 129 is true and not sharp. Replace the sentence by the statement that this is a finite verification over the 499 seeds, and add the extremal seed as a Check.

## C05 — The README names no statement the roadmap is for and no consumer

The description says "The principal reusable targets are the affine parity bijection in §1.2 and the finite cutoff criterion in §2.3"; the README says nowhere which targets are the goal or what later work would cite them. Move that sentence into the README (the Summary or "Scope and ownership").

## C06 — The scope claims parity itineraries of the ordinary map, which the roadmap does not define

"This roadmap owns finite parity itineraries for the ordinary and shortcut maps" (line 133): `P(j,x)` and `O(j,x)` are defined for the shortcut map only; the ordinary map enters through the time conversion of 2.1 and the deadline of 3.2. Write "finite parity itineraries of the shortcut map and their conversion to ordinary time".

## N01 — Two names in code font are declared nowhere

`dyadic_window_forces_below` (line 103) and `shortcut_hits_one_below_500` (line 117) are not in `Suggested.lean`, so a reader cannot tell them from the declared names. Say they are proposed names, or write the results in prose.

## N02 — The third reference entry narrates

Lines 160–167 say "Prior Lean sources check …" and "The open condition is recorded in the source …" and link axiom reports; a reference entry names the work.

## Previous findings

- none: the previous review of this head raised no finding (R01, …). Its six small corrections and two format notes are not repaired, since the folder did not change; they are written again above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2 affine bijection (description: "principal reusable target") | `j ≤ 8`, `a ≤ 5`, `b ∈ {1,3,5,7,9,13}` (324 families); `j=2,a=0,b=1`; `j=1,a=0,b=2` | `2^j` distinct images in all 324; `∅,{0},{1},{0,1}`; even slope: `∅,∅` | true | none |
| 2.1 ordinary time (description: "relates shortcut and ordinary times") | `x < 400`, `j < 40` (16,000 pairs); `x=3, j=2` | both sides equal in all; `S^[2] 3 = 8 = T^[4] 3` | true | none |
| 2.3 cutoff criterion (description: "principal reusable target") | `M < 22`, `p < 5`, `q < 8`, `k < 4`, all `x < M*2^k` meeting the hypotheses (13,899 instances) | a state `< M` by time `q*k` in all; 0 violations | true | none |
| 3.1 factor inequality and descent | `M = 500`; `500 ≤ x < 3000`, `k = 1` | `2*1501^756 ≤ 2^1200*500^756` true; all 2500 meet the quota and descend by time 1200 | true | C01 |
| 3.2 table and deadline (description: "below-500 orbit table") | all `0 < x < 500`; `k = 1, 2`, all `0 < x < 500*2^k` | max shortcut hitting time 91 at 327 `≤ 129`; worst ordinary hitting time 178 `≤ 2658`, 181 `≤ 5058` | true | C04 |
| description against the head | layer count, sections with Checks, `sorry` count, toolchain, Mathlib revision, files changed | 3 layers; 7 of 7 sections carry Checks; 6 `sorry` warnings; `v4.37.0-rc1`; `9a422c5b…`; 3 files, all in the folder | agree | none |

The rows of the previous review for the untouched statements stand as in that review, of `caa7a91`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| none | no section cites another roadmap | n/a | n/a | suppliers are Mathlib only; nothing changed |

- Title and description read against the head, sentence by sentence: 0 contradicted; the change they describe (a new roadmap of three layers, nothing outside the folder) is stated. No summary block opens the description.
- Source locators: none re-read this round; the description's Terras and Monks–Yazinski locators are those an earlier review of this head read in the texts.
- Library declarations opened: `Function.iterate_succ_apply`, `Function.iterate_add_apply` in `Mathlib/Logic/Function/Iterate.lean` at the pin; no `Function.iterate` there (C03).
- Elaboration of `Suggested.lean`: six `sorry` warnings, nothing else. Elaborated signatures compared with the README statements: nothing dropped.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failed (a name in code font that `Suggested.lean` does not declare), a real point of form, N01.
- Cross-roadmap citations resolved: 0 (there are none). No file changed outside the folder.
- Overlap check: the three closest-roadmap lists are empty; nothing shared.
- Source independence: changed passages only: none changed, 0 passages compared; as in the previous review, largest share Monks–Yazinski, 1 of 1 locators, contents independent; Everett could not be read.
- Research link: 1.2 generalises the parity-vector bijection of Terras (1976), Theorem 1.2 and Corollary 1.3; 2.2 is the integer form of the orbit estimate in the proof of Monks–Yazinski (2004), Lemma 4.2. Both rest on texts read. Layer 3 connects to no published result found.

## Not verifiable

- Everett (1977), §II, Theorem 1, p. 43, as the description cites it: the text was not read; the description's statement that the publisher's page shows the full article was not confirmed.
- The description's statements about replays in an external environment with Lean 4.33.1, and the preprints and publication pages it links, were not read.

## Source issues

- none

## For the human reviewers

- Scope: the results of 2.3 and Layer 3 (constants 500, 756, 1200) appear in no refereed source found; the description attributes them to the author's own Lean files and self-published Zenodo preprints, written with AI assistance. No roadmap consumes them.
- Scope: the subject is finite arithmetic of Collatz orbits; Layer 3's inputs are finite verifications, and the README says the condition that would give the conjecture is open (README lines 135–136).
- Licence: the names and statements of `Suggested.lean` agree with two Lean files of the public repository `ilakkmanoharan/open-math-agents` (the author's); the description says both commits carry the Apache License 2.0, which was not read.
- Licence: the description lists further publication links (Zenodo, alphaXiv, a catalogue listing, a submission to another repository, a block headed "Tensor geometry publications") that the README does not cite; their status was not examined.
- Not tested: Everett's paper could not be read, so the wording was not compared with it.
