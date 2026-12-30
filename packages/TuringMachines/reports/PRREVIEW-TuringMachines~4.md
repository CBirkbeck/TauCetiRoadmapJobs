# Review of TuringMachines (pull request #10158 at 4b156fc)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 7 lines changed since `26a5bb4`, one sentence of the Conventions on how `BB_space` compares with the space function of Ben-Amram–Petersen; the previous report had no finding. The mathematics of the new sentence holds as recomputed (read cells and scanned cells of one run differ by 0 or 1, so the two maxima differ by at most 1), no statement and no Lean declaration changed, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two format notes, not blocking. That the cited article defines `space(n)` as tape squares scanned and states `space(n) ≤ time(n)` could not be read in the article, which is behind a paywall, and one point is left for a human.

## N01 — The new comparison does not say what `space(n)` differs from, nor for which alphabet

In the Conventions (README line 87), "differs by at most `1` under any post-halt landing-cell convention" has no second term: it is meant to be `BB_space(n, 2)`, the binary case, since `space(n)` has no symbol parameter. Would "differs from `BB_space(n, 2)` by at most `1`" do? One further detail a reader may trip on: if the landing cell were counted, `1RZ---` would give 2 scanned cells against 1 step, so `space(1) ≤ time(1)` holds only when it is not counted; the two clauses agree for every `n ≥ 2` under either convention.

## N02 — The Hopcroft–Ullman locators are whole chapters

Sections 1.1 and 1.2 and the References cite "Chapters 7 and 12", "Chapter 7" and "Chapter 8" of Hopcroft–Ullman 1979. If the book is at hand, the theorem numbers of the multitape simulation, of its quadratic time bound and of the undecidability of halting would let a reader find each statement directly. (Carried from the previous report; untouched by this change.)

## Previous findings

- none: the previous report (of `26a5bb4`) had no finding. Its format note, for the record:
- N01 — not repaired: "Addison–Wesley (1979), Chapters 7, 8, and 12." Written again above as N02; it does not block.
- Question of the previous report (does §2 of Ben-Amram–Petersen define a space function, and does it count the landing cell): answered in the text, which now reads "tape-squares-scanned space function `space(n)` … differs by at most `1` under any post-halt landing-cell convention"; the claim no longer depends on which convention the article takes. The article itself remains unread (see `## Not verifiable`).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: read cells against scanned cells, "differs by at most `1` under any landing-cell convention" | `1RZ---`; `A0 ↦ 1RB`, `B0 ↦ 1LZ`; general run of `t` steps | read 1, with landing 2 (diff 1); read 2, landing cell 0 already read (diff 0); landing adds one cell at most, so maxima differ by ≤ 1 | true for `BB_space(n, 2)` | none (N01, wording) |
| Conventions: `space(n) ≤ time(n)` | read-cell count; landing-counted count at `n = 1` and `n ≥ 2` | read ≤ `t` always; with landing: `space(1) = 2 > time(1) = 1`; for `n ≥ 2` a run scanning `t + 1` cells has `t ≤ n`, so ≤ `n + 1 ≤ 6 ≤ BB(n)` | true without landing cell; with it, true for `n ≥ 2` | none (N01) |
| 0.1 Check `1RZ---` (cites the changed convention) | the machine `0, 0 ↦ (1, R, none)` | `t = 1`, `marks = 1`, read cells `{0}`, so `space = 1`; landing cell 1 not read | agrees with the Conventions | none |
| 2.1 `Σ(n, m) ≤ BB_space(n, m) ≤ BB(n, m)` (uses the read-cell convention) | `1RZ---`; 2-state example above | 1 ≤ 1 ≤ 1; 2 ≤ 2 ≤ 2; a non-blank final cell was written, hence read, and each step reads one cell | true under the convention as reworded | none |

The rows for the untouched statements stand as in the previous review, of `26a5bb4`.

- Source locators checked against the text: 0. The one source the changed sentence cites (Ben-Amram–Petersen 2002) resolves only to a paywalled page.
- Library declarations opened at the pin: none new; the change names no library declaration and touches no Lean statement.
- Cross-roadmap citations: the changed passage is in the Conventions and has no `*Needs:*` line; no changed section cites another roadmap, so there is no table of supplier citations. No change outside the folder; `metadata.toml` has `math.LO` and `core = true`.
- Automatic checks, run again on this head: all pass. Dependency check: `depcheck: 166 roadmaps, 1137 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Supplier-gap check: passed. No fingerprint changes.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and no other; the file is unchanged since `26a5bb4`.
- The pull request's title and description: read against this head; no sentence is contradicted (the description says "`BB_space(n, m)` in `bbchallenge` convention", which the head keeps) and the change adds nothing they must state.
- Filed text: none found.

Overlap check: read CounterMachinesAndTagSystems, ComputabilityTheory, SatisfiabilityComplexity; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only: 1 changed passage read, compared with 0 sources (its one source, Ben-Amram–Petersen 2002, could not be read legally); largest share Hopcroft–Ullman 1979, 5 of 25 locators; its contents were not compared (no legal copy read); no layer added, removed or reordered.

Research link: the headline targets are Radó's non-computability of the Busy Beaver functions (Radó 1962), the universal machine (Turing 1936) and unprovability of Busy Beaver values in set theory (Yedidia–Aaronson 2016); rests on the README's references and on Yedidia–Aaronson §1.3 as read.

Scope: mainstream mathematics — Radó, Bell System Tech. J. 41 (1962); Turing, Proc. London Math. Soc. (2) 42 (1937); Hartmanis–Stearns, Trans. AMS 117 (1965); Yedidia–Aaronson, Complex Systems 25 (2016); venues verified by DOI resolution to the publishers' pages; no cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Ben-Amram–Petersen 2002, §2, pp. 2–3: paywalled. That it defines `space(n)` as the number of tape squares scanned and states `space(n) ≤ time(n)`, and that its machine model (states, halting step) matches this roadmap's, were not checked against the text.
- Hartmanis–Stearns 1965, Theorem 6; Hopcroft–Ullman 1979, Chapters 7, 8 and 12; Shannon 1956; Radó 1962, §3, pp. 879–882; Turing 1936, §§6–7, pp. 241–246; the journal page numbers of Yedidia–Aaronson 2016: not readable legally, as in the previous review (untouched by this change).

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators is Hopcroft–Ullman 1979 (5 of 25 in `TauCetiRoadmap/TuringMachines/README.md`); no legal copy was read, so wording and arrangement were not compared with it.
