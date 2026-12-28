# Review of DegreeTheory (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review read, and the pull request's title and description, read now against this head, contradict nothing in it. There are no findings, one small correction (the description passes over the README corrections outside §§0.2 and 3.1, among them a Check of §4.3 that was false on `main`) and two carried format notes on untouched text; none blocks. Nothing is left for a human to decide.

## C01 — The description's DegreeTheory paragraph leaves out the README corrections outside §§0.2 and 3.1

A reader of the description learns of the changes to `Suggested.lean` and of the README's §§0.2 and 3.1 ("Its README states the jump this way in 0.2 … and names `liminfOutcome` in 3.1"), and nothing else about this README; the table counts ten small corrections without saying what they are. The change against `main` also does the following in `TauCetiRoadmap/DegreeTheory/README.md`: the Check of §4.3 no longer claims one nonzero c.e. degree below every noncomputable c.e. degree (false, by the minimal pair of §4.4) and says instead that each noncomputable c.e. degree has a nonzero c.e. degree strictly below it; the remark of §3.6 on the uses of the stage computations of ComputabilityTheory §0.2 is corrected (their use is bounded by the stage; they need not increase in the argument and can decrease in the stage); the *Needs:* line of §3.5 gains ComputabilityTheory §3.1; §1.4 gains the step that a set computable from both `B` and `C` is computed from both by one index; and the Dependencies lines of Layers 0–4 name the supplier's sections instead of whole layers. The fingerprint record classifies §4.3 as strengthened, so this is not maintenance a reader can skip.

One sentence after "and names `liminfOutcome` in 3.1" would do, for example: "Its README also corrects a Check of 4.3 (a nonzero c.e. degree below each noncomputable c.e. degree, not one below all of them) and the remark of 3.6 on the uses of ComputabilityTheory §0.2's stage computations, adds ComputabilityTheory §3.1 to the *Needs:* line of 3.5, adds to 1.4 the step that one index computes a common set from both sides, and writes the Dependencies of Layers 0–4 by the supplier's sections."

## N01 — Untouched text: the Layer 3 development in Suggested.lean exceeds the headline-test role

In `TauCetiRoadmap/DegreeTheory/Suggested.lean`, the definitions and proved development of §§3.1–3.4 and 3.6 (from the section comment of Layer 3 to the first Layer 4 statement) remain as in the previous reviews. Moving this development to the library would leave the file focused on headline statements; this is separate work on text this pull request did not write, apart from the two true-path definitions it restates.

## N02 — Untouched text: the countable-order embedding signature fixes the universe

In `TauCetiRoadmap/DegreeTheory/Suggested.lean`, §1.3, `exists_orderEmbedding_le_zeroJump` takes `P : Type`; `P : Type*` would match the README's "every countable partial order". A note for separate work.

## Previous findings

The previous review, of `e177323`, had no finding and no small correction. Its two format notes:

- N01 — not repaired: the Layer 3 development of `Suggested.lean` is unchanged; N01 above.
- N02 — not repaired: `P : Type` remains in `exists_orderEmbedding_le_zeroJump`; N02 above.

## Verified sound

The folder has no changed line since `e177323`; the rows below are for the statements the description and C01 name.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.3 Check, `D` computable | minimal pair `a, b` of §4.4; a c.e. degree `c > 0` | one `e` below all: `e ≤ a`, `e ≤ b` ⇒ `e = 0`, not nonzero. Per degree: density on `0 < c` gives `0 < e < c` | wording on `main` false; head's wording true | none (C01 asks the description to say it) |
| §0.2 jump, as the description states it | `d = ⊥`, `f` the oracle of `∅`; `f ≤_T g` both ways | diagonal set of `∅` is `∅′`, so `jump ⊥ = 0′ ≠ ⊥`; two one-one reductions give equal degrees | well defined; identity model excluded by `d < jump d` | none |
| §3.1 `liminfOutcome` | `β = []`, `δ s = [o]` for all `s` | set of stages is `ℕ`, least stage `0`, entry at position `0` of `[o]` is `o` | value is the liminf outcome `o` | none |
| §1.2 cone avoidance from the generic form | witness `B` with proof `⟨g, p, q, r⟩` | projection gives `⟨p, q, r⟩`: same `B`, same three conjuncts | derivation as the description says | none |
| Description's counts | table columns; changed files | blocking `0+1+0+0+1+0+4+4+1+3+0+0+0+2+3 = 19`; small sums to `83`; 22 roadmap files, 6 Lean files, 1 record file | text agrees with the head | none |

The rows for untouched statements stand as in the previous review, of `e177323`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | ComputabilityTheory §§0.2, 2.2, 3.1 | yes | yes | §0.2 "Use, substitution and representation" and §3.1 "The jump and low sets" on main; as in the previous review |
| 3.5 | ComputabilityTheory §3.1 | yes | yes | the iterated jump `∅⁽ⁱ⁾` in which `Λ_i` is computable |

- Source sample: no passage of a seeded target changed since `e177323`; no locator was reopened.
- Pinned declarations: none newly cited; `TauCeti.Computability.SingleOracle.Substitution.Basic` is imported and the file elaborates against it.
- Elaboration: `Suggested.lean` at this head elaborates with 16 `sorry` warnings and nothing else; no `set_option`.
- Automatic checks: all passed, the targeted build and the supplier-gap check included. Rerun here: `depcheck: 167 roadmaps, 1131 edges, 0 problem(s)`; `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Outside the folder: the diff against `main`, with the sixteen roadmap folders and the fingerprint record left out, is empty.
- Fingerprints: 38 editorial and 3 strengthened entries for this folder (§§0.2, 3.1, 4.3), read by the check as recorded; the folder is unchanged since the previous review compared them.
- Record: five layers, no id removed or retitled, no declaration removed (3 added, 3 restated); `core = true` in `metadata.toml`.
- Title and description: every sentence about DegreeTheory checked against the diff from the merge base (the jump through the quotient, `turingReducible_diagonal`, `liminfOutcome` and its theorem, the added import, cone avoidance derived from its generic form, §§0.2 and 3.1 of the README); none contradicted; one omission, C01.
- Filed text: none found.

Overlap check: read ComputabilityTheory, SecondOrderArithmetic, HigherRecursionTheory; nothing shared beyond what the previous review recorded (ComputabilityTheory owns the jump and the c.e. constructions this roadmap cites; no object added in this round). The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; none changed since `e177323`, so 0 passages compared in this round. Largest share remains Shore, 26 of 49 source-naming locators; contents comparison not repeated because no layer was added, removed or reordered.

Research link: the headline targets are the structure theorems of `D` and of the c.e. degrees (Spector 1956; Sacks 1963, 1964; Lachlan 1966; Yates 1966), on which Shore's chapters on the global and local structure build; Lempp–Lerman's framework (p. 2) serves the existential theory of the r.e. degrees with jump relations. This rests on the README and the sources read.

Scope: mainstream mathematics — headline targets are stated in Sacks, Ann. of Math. 77 (1963) and 80 (1964) and Trans. AMS 108 (1963), and Soare, J. Symbolic Logic 41 (1976); venues verified from Lempp–Lerman's reference list and the journal's page; no cited author is the pull request's author.

## Not verifiable

- Nothing in this round. The counts of findings in the description's table (0 blocking and 10 small for this folder) refer to reviews this round did not have before it; only their sums were checked.

## Source issues

- none

## For the human reviewers

- none
