# Review of StrongPerfectGraphTheorem (pull request #3296 at fdafe88)

**Verdict:** accepted

**Summary.** Accepted: this head changes seven lines, which apply the two format notes of the previous review, and both changed sentences are true (the prism with path lengths `(1, 1, 3)` was recomputed: no skew partition, one proper 2-join). There is no finding, no small correction and no format note; one question to the author stands from the previous review. The human reviewers still have to decide what the previous reviews left them: the journal text of CRST could not be read here, and the restated definitions and statements stay close to that paper.

## Questions for the author

- The References (README line 2692) list 13.6 among the statements that the first arXiv version states differently. In that version 13.6 (CRST line 3480) has the hypotheses and the two outcomes of the target of §7.5, apart from the explicit "disjoint from `V(P)`". Is that the difference meant, or does the journal change something else? I could not read the journal text.

## Previous findings

The previous review, of `a4ac1c5`, had no finding (no R-numbered remark) and no small correction. Its two format notes and its question at this head:

- N01 — repaired: the docstring of `IsMinimalImperfect.not_isProperHomogeneousPair` now reads "The consequence for proper homogeneous pairs of the homogeneous pair lemma of Chvátal and Sbihi", as §3.2 has it ("Hence …", README line 690). The statement is unchanged.
- N02 — repaired: the Check of §7.4 now reads "it has no skew partition" (README line 1853). Recomputed: 0 of the 254 partitions.
- Question on 13.6 — open; the References are unchanged, and it is asked again above.

The repairs introduced no new problem: the Check agrees with the Check of §3.1 on the same graph (line 657, "exactly one proper 2-join") and with the Checks of §7.1 to §7.3 that use it; the docstring agrees with the README's derivation in §3.2 (a proper homogeneous pair is a homogeneous pair in the sense of Chvátal and Sbihi, since each vertex of `A` has a neighbour and a nonneighbour in `B`, and conversely, so both sets have at least two elements, and four vertices lie outside).

The title and the description were read against this head: the change touches nothing they describe (no section, declaration, supplier or headline changes), and no sentence of them is contradicted.

## Verified sound

| Target | Instances tried | Values computed (README side / computed side) | Result |
| --- | --- | --- | --- |
| §7.4 Check, prism `(1, 1, 3)` has no skew partition | triangles `a₁a₂a₃`, `b₁b₂b₃`, edges `a₁b₁`, `a₂b₂`, path `a₃ m n b₃`; all 254 ordered partitions into two nonempty sets | none / 0 with `A` disconnected and `B` not anticonnected | agrees |
| §7.4 Check, same prism has a proper 2-join; §3.1 Check "exactly one" | all partitions, definition as in `IsProperTwoJoin` with the parity condition on path sides | one / 1: `({a₁,a₂,b₁,b₂}, {a₃,m,n,b₃})`, path side of length 3 | agrees |
| `IsMinimalImperfect.not_isProperHomogeneousPair` (docstring only) | proper pair against the Chvátal–Sbihi pair: sizes of `A`, `B`, vertices outside | `#A, #B ≥ 2`, 4 outside / required: one set `≥ 2`, 2 outside; partial vertices of `A` lie in `B` and conversely | agrees; a consequence, as the docstring now says |

The rows for the untouched statements stand as in the previous review, of `a4ac1c5`.

- Source locators checked this round: 0 new; CRST arXiv v1 was reopened at lines 83 and 5849 (the M-join and the reference to Chvátal–Sbihi), which is all it has on homogeneous pairs. The seeded sample falls in the changed passages only at §3.2, whose sources are the journal text of CRST (p. 53, p. 56) and Chvátal–Sbihi, neither readable here (below).
- Library declarations opened: none new; the changed lines name no library declaration.
- Cross-roadmap citations: the changed lines contain none; the worker's resolver reports no cross-roadmap citation of the README as unresolved.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean`: 21 warnings, all `declaration uses sorry`, nothing else; one `import Mathlib`, no `set_option`, no sorry'd data. No signature changed, so the comparison of elaborated types and the one-tactic probe of the previous review stand.
- Automatic checks: all passed on this head.

Overlap check: read PerfectAndChordalGraphs, GraphColouring, HamiltonianCycles (as in the previous review; the change touches no owned object). `IsPerfect`, the replication lemma and the perfect graph theorem are owned by PerfectAndChordalGraphs and cited; Kőnig's edge-colouring theorem is owned by GraphConnectivityAndFlows and cited; nothing shared with GraphColouring or HamiltonianCycles. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 2 passages (the Check of §7.4 and the docstring of 3.2) compared with 1 source (CRST arXiv v1), none shared; the Check is the roadmap's own computation and the docstring an attribution. Largest share CRST, about 190 of about 215 locators; the diff adds, removes or reorders no layer, so the contents were not compared again (the previous review: Layers 4 to 10 keep the order of CRST sections 2 to 24, forced by the chain of steps; the journal text and its contents were not read).

Research link: the headline targets are the decomposition theorem and the strong perfect graph theorem of Chudnovsky, Robertson, Seymour and Thomas (2006). Chudnovsky's trigraph decomposition (2006), the recognition of Berge graphs by Chudnovsky, Cornuéjols, Liu, Seymour and Vušković (2005) and Chudnovsky–Seymour's even pairs (2009) build on them; README References and Trotignon §§9–11.

## Not verifiable

- The journal text of CRST (Annals of Mathematics 164, 51–229): the definition of a proper homogeneous pair on p. 53 and the statement on p. 56 that §3.2 cites; arXiv v1 has the M-join in their place (CRST line 83). Not read this round or before.
- Chvátal–Sbihi (1987), paywalled: the homogeneous pair lemma that the reworded docstring names was not read.
- Everything the previous review listed as not verifiable is untouched by this change and stands as listed there.

## Source issues

- none

## For the human reviewers

- Not tested: the journal text of CRST, the source of about 190 of about 215 locators, could not be read; wording and contents were compared with arXiv math/0212070v1 only.
- Licence (wording): the theorem statements of Layers 4 to 10 restate CRST's hypotheses clause by clause in its notation (for example 15.3 at README line 1981, 17.4 at line 2134); routes, Checks and notes are the roadmap's own.
- Arrangement: Layers 4 to 10 remain in the order of CRST sections 2 to 24 (nine pairs of blocks); headings and layer scopes are the roadmap's, and each step uses the class produced by the previous one.
- Licence (reuse): the eleven-vertex graph of the Check in README §6.1 is credited to `mahdi-jfri/StrongPerfectGraphTheorem` (stated there as Apache-2.0); that repository was not read.
- Source: Chvátal–Sbihi (1987), cited by section in §2.2, §2.3 and §3.2, is paywalled and was not read.
- Mathematics: the description asks for a structural graph theorist; whether the journal's proper 2-join (p. 53) has the parity condition of §3.1 remains unsettled here.
