# Review of DegreeTheory (pull request #7280 at 4ba3c23)
**Verdict:** accepted

**Summary.** An incremental re-review of the 117 lines changed since `dea87c1`, with the title and description read against this head. Accepted, with no finding: the jump of §0.2 is now defined without a chosen representative and its independence argument (substitution of a program for the oracle instruction) is correct, one-one as stated, and supplied by ComputabilityTheory §0.2; `liminfOutcome` of §3.1 determines the liminf outcome; the corrected remark of §3.6 agrees with both Checks it cites. There are three small corrections (one a leftover entry in the supplier contracts, one on untouched text, one on the description) and two format notes on untouched text, none blocking; nothing is left for a human to decide.

## C01 — The Tau Ceti contract still lists `Set.turingEquivalent_jump_jump`, which no section uses any more

In "From Tau Ceti", under "the jump" (README line 896), the list keeps `Set.turingEquivalent_jump_jump`. The change removed it from the *Needs:* line of §0.2, its only user, because the jump of a set degree no longer goes through a representing set; no other *Needs:* line and no line of `Suggested.lean` names it. A reader of the contracts looks for the section that consumes it and finds none. Remove the name from that list; the new group "substitution of programs (the jump of §0.2)" already records what replaced it.

## C02 — Untouched text: `Suggested.lean`, §1.2 (lines 398 and 404): cone avoidance follows in one step from its `1`-generic form

`exists_incomparable_le_jump` and `exists_isOneGeneric_incomparable_le_jump` are both admitted, and the first is `(exists_isOneGeneric_incomparable_le_jump hA).imp fun _ h => h.2`, so as a separate `sorry` it asks an implementer for nothing beyond the second. Stating the `1`-generic form first and deriving the plain form from it would match how the file treats its other corollaries. The change did not touch these lines; this can be a separate pull request.

## C03 — The description names two of the three declarations this folder adds, and not the new import

The description says of `DegreeTheory/Suggested.lean`: "the new theorem `SetDegree.turingReducible_diagonal`" and "the new definition `TruePath.liminfOutcome`". The file also adds the theorem `TruePath.isLiminfOutcome_liminfOutcome` (the value of `liminfOutcome` is a liminf outcome, which is what the true path's lemmas now rest on) and imports one more Tau Ceti module, `TauCeti.Computability.SingleOracle.Substitution.Basic`. Every sentence the description has on this folder is true at this head; it would be complete with: "…(the new definition `TruePath.liminfOutcome`, with the theorem `TruePath.isLiminfOutcome_liminfOutcome`); the file imports Tau Ceti's module on query substitution."

## N01 — Untouched text: `Suggested.lean`, lines 557–1811: the proved development of §§3.1–3.4 and 3.6 makes up most of the file

These lines are definitions and proved lemmas of Layer 3 that no headline statement mentions. The module docstring says so; if the file is to hold the headline statements only, this block is what would move out.

## N02 — Untouched text: `Suggested.lean`, line 439: `exists_orderEmbedding_le_zeroJump` takes `P : Type`

§1.3 says "every countable partial order"; `P : Type*` would match the prose.

## Previous findings

The review of `dea87c1` had no finding (P1 or P2). Its other remarks:

- C01 — repaired: §3.6 now reads "their uses need not increase in the argument (in the second Check below, the convergent computations at `0` and `1` have uses `2` and `0`), and they can decrease in the stage".
- C02 — not repaired (untouched text): `exists_incomparable_le_jump` and its `1`-generic form are both admitted, now at lines 398 and 404; C02 again.
- N01 — not repaired (untouched text): the proved Layer 3 development stays in `Suggested.lean`; N01 again.
- N02 — not repaired (untouched text): `(P : Type)` at line 439; N02 again.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 jump, independence of `f` (`SetDegree.turingReducible_diagonal`) | `d = ⊥`: `f` nowhere defined, `g` the oracle of `∅` | `g`-set to `f`-set: substitute the constant-`0` program, `Φ_e^g(e)↓ ⇔ Φ_{e[d]}^f(e)↓`; `f`-set to `g`-set: substitute a divergent program | both reductions hold; degree of `∅′` either way | none |
| §0.2 "one-one" | map `e ↦ haltingIndex((ofNat e).subst d, e)` | `haltingIndex_inj` gives equal programs and equal inputs, so `e = e'`; pin also has `jumpIndex_injective` for this map | injective, as the README says | none |
| §0.2 `jump (of A) = of A′` (`jump_of`) | `f = Set.oracle A` | `Set.mem_jump`: `e ∈ A′ ⇔ (eval A.oracle (ofNat e) e).Dom`; same set, so same degree | agree; type of `jump`, `jump_of` unchanged against `dea87c1` | none |
| §0.2 is the statement already at the pin? | Tau Ceti `Jump/Basic.lean`, `Jump/Compiler/Reduction.lean` | pin has `Set.turingReducible_jump_jump` and `jumpIndex_mem_jump_iff` for set oracles `A.oracle`, `B.oracle` only | partial-function form is new; no duplication | none |
| §3.1 `liminfOutcome` | root guesses `0, ∞, 0, ∞, …`, order `∞ < 0` | liminf outcome `∞` (left visits empty); `0` fails (left visits = odd stages, infinite); least stage through `[∞]` is `1`, entry `0` of its guess is `∞` | reads the liminf outcome; "entry at the least visit of `β`" would give `0` | none |
| §3.1 `isLiminfOutcome_liminfOutcome`, `truePathNode`, `truePath` | elaborated types | `liminfOutcome : (∃ o, IsLiminfOutcome δ β o) → O`; `truePath : HasLiminfs δ → ℕ → O`, `truePathNode` as before | proved; types unchanged; `δ` and `LinearOrder O` kept | none |
| §3.6 corrected remark | first and second Check of §3.6 | Check 2: convergent uses `2` (input `0`), `0` (input `1`); Check 1: answer at `0` is `1` at stage 5 only, use `4` there, `1` at stage 6 | both claims true and shown where cited | none |
| Layer 0 Dependencies | needs of §§0.1–0.4 | `{0.2, 2.2, 3.1} ∪ {1.1, 3.1, 8.3}` = `{0.2, 1.1, 2.2, 3.1, 8.3}` | equals the line | none |
| contracts, "From Tau Ceti" | names of the new group and of "the jump" | `eval_subst`, `primrec₂_subst` in `SingleOracle/Substitution/Basic.lean`, `haltingIndex` in `SingleOracle/Code.lean`; `turingEquivalent_jump_jump` used by no section | new group right; one leftover | C01 |
| `exists_incomparable_le_jump` | — | follows by `Exists.imp` from the `1`-generic form (lines 398, 404, unchanged) | as in the previous review | C02 |

The rows for untouched statements stand as in the previous review, of `dea87c1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | ComputabilityTheory §0.2 | yes | yes | query substitution: primitive recursive, and the substituted program against `O` is `c` against `Φ^O_d`, for every partial oracle; programs represent `≤_T` |
| 0.2 | ComputabilityTheory §§2.2, 3.1 | yes | yes | unchanged: degrees of sets, the jump |
| Layer 0 Dependencies | ComputabilityTheory §§0.2, 1.1, 2.2, 3.1, 8.3 | yes | yes | |
| supplier contracts | ComputabilityTheory §0.2 | yes | yes | "use, substitution and representation" |

- Seeded sample: of the sampled targets only §0.2 lies in a changed passage, and its changed item carries no source locator; the locators of §3.6 (Lempp–Lerman pp. 2, 14) are unchanged and were read at `dea87c1`.
- Library declarations opened at the pins: `Code.subst`, `eval_subst`, `primrec₂_subst` (Tau Ceti `Computability/SingleOracle/Substitution/Basic.lean`), `haltingIndex`, `haltingIndex_inj`, `primrec₂_haltingIndex` (`Computability/SingleOracle/Code.lean`), `Set.mem_jump`, `Set.turingReducible_jump_jump`, `Set.turingEquivalent_jump_jump` (`Computability/Jump/Basic.lean`), `jumpIndex`, `jumpIndex_injective`, `jumpIndex_mem_jump_iff` (`Computability/Jump/Compiler/`), `Nat.sInf_mem` (Mathlib `Order/Lattice/Nat.lean`).
- Cross-roadmap citations resolved on main: ComputabilityTheory §0.2, text read.
- Dependency check: `depcheck: 56 roadmaps, 190 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/DegreeTheory/Suggested.lean`: 17 `declaration uses sorry` warnings and no other message; no `set_option`; no admitted statement added, so no one-tactic probe was due. The automatic checks all passed at this head.
- Record kept: no layer, heading, item or declaration removed against the merge base; `metadata.toml` has `core = true` (math.LO); every file changed outside this folder lies in a folder the pull request names as its own.
- Fingerprint record: §§0.2 and 3.1 `strengthened` (a new definition each), §3.6 `editorial` (a motivating remark corrected, statements unchanged), Layer 0 `editorial` (its Dependencies line now lists ComputabilityTheory §0.2, which §0.2's own unit records): each agrees with the text.
- The title and description read against the head: 21 roadmap files changed and the record file, as "in 21 files" says; the table's totals are 19 and 83, as stated; of this folder, three data defined without a chosen witness with types unchanged, the jump as stated in §0.2 with ComputabilityTheory §0.2 cited, `liminfOutcome` named in §3.1, no section id or *Needs:* id renumbered, section check clean: all true. One omission, C03. The description as quoted is complete and equals the pull request's present text.

Overlap check: read ComputabilityTheory, SecondOrderArithmetic, HigherRecursionTheory (main) and AdmissibleSets (open); nothing shared. The change adds no object another roadmap owns: ComputabilityTheory §3.1 owns the jump of a set, and the jump on degrees is §0.2's own on main.

Source independence: changed passages only; 3 passages compared with 1 source (Lempp–Lerman pp. 2, 14, for the §3.6 remark; the other two changed passages cite no source), nothing shared beyond the dozen-word statement of the conventions on uses; largest share Shore, 26 of the 49 locators that name their source; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the headline targets are the structure theorems of `D` and of the c.e. degrees (Spector 1956; Sacks 1963, 1964; Lachlan 1966; Yates 1966), on which Shore's chapters on the global and local structure build; Lempp–Lerman's framework (p. 2) serves the existential theory of the r.e. degrees with jump relations. This rests on the README and the sources read.

Scope: mainstream mathematics — headline targets are stated in Sacks, Ann. of Math. 77 (1963) and 80 (1964) and Trans. AMS 108 (1963), and Soare, J. Symbolic Logic 41 (1976); venues verified from Lempp–Lerman's reference list and the journal's page; no cited author is the pull request's author.

## Not verifiable

- Nothing in the changed passages. Miller's notes and Soare's paper are cited only in untouched passages and were not opened in this review.

## Source issues

- none

## For the human reviewers

- none
