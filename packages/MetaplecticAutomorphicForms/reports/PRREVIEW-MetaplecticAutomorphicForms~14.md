# Review of MetaplecticAutomorphicForms (pull request #4856 at c55486b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines changed since `1d53fcf`; in the README these are one sentence of the Downstream consumers paragraph and two rows of the supplier contracts, the rest being the progress and status pages merged in from `main`. The previous report had no finding, and its three small corrections are repaired: the consumer paragraph now states the hypothesis of 3.45b, the supplier contracts have a row for AnalyticNumberTheoryPartII §§5.3g–5.3h, and the AutomorphicLFunctionsAndLocalFactors row names sections that roadmap has, each of which I opened and which states what the row says. No finding. One small correction (the new rows conflict with #3027, which the description's sentence on that conflict does not yet say) and two carried format notes remain; none blocks, and nothing is left for a human to decide.

## C01 — The description says this README conflicts with #3027 only at the end of the references; at this head it also conflicts in the supplier contracts

The description's paragraph on #3027 says "The two heads conflict in that README only at the end of the references, where both add Li89". Merging the head of #3027 (`6b3704c`) into this head gives two conflicts in `TauCetiRoadmap/MetaplecticAutomorphicForms/README.md`: the one at the references, and a new one in the table under `## Exact supplier contracts`, where both pull requests add an AnalyticNumberTheoryPartII row for §§5.3g–5.3h and rewrite the AutomorphicLFunctionsAndLocalFactors row to name §§AL.0.3.1, AL.0.5 and AL.0.6.1, in different words (#3027 also adds an AnalyticNumberTheoryPartI row there). The repair of this round introduced it; at `1d53fcf` the same merge had the references conflict only. The order the description states (#3027 is rebased on this pull request) settles it. The sentence would read: "The two heads conflict in that README in the supplier contracts, where both add an AnalyticNumberTheoryPartII row and rewrite the AutomorphicLFunctionsAndLocalFactors row, and at the end of the references, where both add Li89; the rebase keeps one of each."

## N01 — The third Check of 3.45 (line 1131) uses 3.18, which the *Needs:* line does not list; "3.18 (Check only)" would record it. Carried, untouched text.

## N02 — The second Check of 2.8a is Mathlib's `jacobiTheta_S_smul` (`Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean`); naming it would tie the Check to the library. Carried, untouched text.

## Questions for the author

- Carried: which version of GS23b do the pages of 3.45a and 3.45b come from? In arXiv v2 the proof of Lemma 12.5 is on p. 37 and that of Theorem 12.6 on p. 38, so "p. 37" matches arXiv while "pp. 38–39" does not. I could not read the publisher's copy.

## Previous findings

- The previous report had no finding (no R item) and accepted. Its small corrections and notes at this head:
- C01 (description: "do not conflict" with #3027) — repaired for the references: "The two heads conflict in that README only at the end of the references, where both add Li89; the rebase keeps one entry." The word "only" is now wrong (C01 here).
- C02 (consumer paragraph omits the hypothesis of 3.45b) — repaired: "the Steinberg vanishing 3.45b, which takes as a hypothesis a local Langlands parametrization of the tempered representations of `Sp₆`."
- C03 (no AnalyticNumberTheoryPartII row; AL row names headings that roadmap lacks) — repaired: a row "§5.3g the standard additive characters, self-dual measures, Fourier inversion … §5.3h adelic Schwartz–Bruhat functions …", and the AL row names §AL.0.3.1, §AL.0.5, §AL.0.6.1.
- N01, N02 — not repaired: N01, N02 here.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| Supplier row, AnalyticNumberTheoryPartII §5.3g: inversion at every place, the real one included | `ℝ`, `B(x,y)=xy`, `f=exp(−πx²)`; alternating `B` on `ℝ²` | §5.3g: `f̂=f`, so `f̂̂(x)=f(−x)=f(x)`; alternating: `τ=−1`, `f̂̂=f`, and `f(−1,0)=exp(−4π)≠1=f̂̂(1,0)` | row true; section states character, self-dual measure, inversion, partial transforms |
| Supplier row, §5.3h: triviality of the standard character on the field, Poisson | `ψ(1/6)` over `ℚ`; Jacobi at `t=2` | `1/6−1/2−2/3=−1`, `ψ=1`; `Σexp(−4πn²)=1+2e^(−4π)+…=1.0000069747`, right side `½Σexp(−πn²/4)` the same | row true |
| Supplier row, AutomorphicLFunctionsAndLocalFactors §AL.0.3.1: lattice duality and self-dual measure in positive characteristic | `𝔽₃((t))`, `ψ(t·)`, `ν=1`, `L=O` | `O^∨=P^(−1)`, `vol(O)=3^(−1/2)`, `vol(P^(−1))=3·3^(−1/2)`; product `1` | row true; section covers `ℝ`, `ℂ` and both characteristics |
| Supplier row, §AL.0.5 and §AL.0.6.1 | headings and units at this head | AL.0.5 *Bessel transforms* holds AL.0.5.2 and AL.0.5.3 on the K-kernel; AL.0.6.1 on `ℙ¹`: `div(dt)=−2∞`, conductor-degree sum `−2=2g−2` | sections exist with the stated subjects; the curve analysis is in AL.0, not AL.3, as the row now says |
| Consumer sentence on 3.45b | 3.45b as it stands; its use in LocalLanglandsCorrespondenceForG2 | 3.45b: "the statement assumes a local Langlands parametrization, here of the tempered representations of `Sp₆(F)`"; `S₇` irreducible of dimension 7 contains no character, so the lift is zero under it | sentence true |

The rows of the previous review, of `1d53fcf`, for the statements this change does not touch stand as they were; the diff changes no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts (row) | AnalyticNumberTheoryPartII §5.3g | yes, on `main` | yes | characters `ψ_v`, self-dual measure, `f̂̂(x)=f(−τx)`, partial transforms, archimedean places included |
| Exact supplier contracts (row) | AnalyticNumberTheoryPartII §5.3h | yes, on `main` | yes | `S(V_𝔸)` for a nondegenerate pairing, `ψ` trivial on `F`, Poisson summation, placewise partial transforms |
| Exact supplier contracts (row) | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes, at this head | yes | `S(F)`, `r(a)`, tempered distributions; conductor, dual lattice, self-dual measure, inversion in positive characteristic |
| Exact supplier contracts (row) | AutomorphicLFunctionsAndLocalFactors §AL.0.5 | yes, at this head | yes | K-Bessel identities AL.0.5.2, AL.0.5.3 |
| Exact supplier contracts (row) | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes, at this head | yes | completion-valued adeles, residue characters, self-dual measures, Poisson summation |

- Source locators checked against the text: none; the changed passages cite no source.
- Library declarations opened at the pin: none new; the changed passages name none.
- Cross-roadmap citations resolved: 5 (the table above), and the use of 3.45b in LocalLanglandsCorrespondenceForG2 at this head.
- Record: against the merge base the folder changes by 73 insertions and 3 deletions in the README; no layer, item or heading removed or retitled; four units added (2.8a, 3.45, 3.45a, 3.45b). The progress and status pages at this head are `main`'s.
- Dependency check: `depcheck: 32 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass for this folder. `Suggested.lean` is unchanged from `main` and elaborates with four `sorry` warnings and nothing else. The pull request changes 42 files, all in its own 38 roadmap folders.
- Pull request text: the sentence on this roadmap's supplier contracts, the table row (§2.8a, §3.45, §3.45a, §3.45b) and the #3027 paragraph were read against the head and against a trial merge with #3027; only the sentence of C01 is contradicted. The branch has since moved to `8aa671c`, with no change in this folder.
- Seeded sample: none of the fifteen targets lies in a changed passage or cites one.

Overlap check: read this roadmap at the head of #3027 (merged against this head), AutomorphicLFunctionsAndLocalFactors, AutomorphicLFunctionsAndLocalFactorsPartII and AutomorphicSpectralTheory as in the previous review; the only shared object is the unitary stable range, owned by this roadmap in both texts (3.45 here, 3.9a(ii) in #3027), with the order stated in the description.

Source independence: changed passages only; 3 passages (one consumer sentence, two supplier-contract rows) cite no source and were compared with the 5 supplier sections they summarise, none shared beyond section titles. Largest share BFH90, as in the previous review; contents not compared, since the diff adds, removes or reorders no layer.

Research link: 3.45 is the local nonvanishing in Ichino–Prasanna's toric theta lifting (IP23, Lemma 9.1) used by HodgeClassesForJacquetLanglands; 3.45a and 3.45b are the twist and first-occurrence inputs of Gan–Savin's local Langlands correspondence for G₂ (2023, §12). Rests on the README and GS23b.

## Not verifiable

- GS23b, published version (Forum Math. Pi 11, e28): not readable through the sources service; the pages of 3.45a and 3.45b are unconfirmed for it (question above).
- The seeded sample's fifteen targets lie in untouched text and were not checked against their sources in this incremental round.

Automatic checks set aside as false positives: a hand run of the checks reports the pull request's 37 other roadmap folders as changes outside this folder; they are the pull request's own folders, each with its own review.

## Source issues

- none

## For the human reviewers

- none
