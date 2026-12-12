# Review of GenusOneCurvesAndJacobians (pull request #5442 at 0668b63)

**Verdict:** accepted

**Summary.** An incremental re-review of the 15 lines changed since `3460ee3`, and a reading of the pull request's title and description against this head. The change adds `IsPrincipalIdealRing` to the Mathlib contracts and the unit "primitive vectors extend to special linear matrices" to the list taken from ArithmeticStatisticsPartII §1.7; both are correct and no statement changes, so no finding stands. There are two small corrections (one carried over on the route of §7.2, one on the description's account of the sources of §1.6) and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The route of §7.2 still takes the model for `D = (n−1)O + P` from "the explicit models of §1.4", which states only the models of `n·O`

In the route of §7.2 (lines 1293–1294) the integral model of level 0 for `D = (n−1)O + P` is "built … by the explicit models of §1.4". §1.4 states the models `π_n` of `n·O` only (lines 373–382); the models of `(n−1)O + P` at the point `(0, 0)` are [CFS], Lemma 3.12, p. 14 (CFS line 528), which §1.4 names in its locator but does not state. An implementer following the route looks in §1.4 for a model that is not there. The route does not need it: §1.6 already gives every class from `n'·O` with n' = n ± 1 by one integral unprojection or projection. Either say in §7.2 that the models for `n·O` come from §1.4 and the other classes from §1.6, or state the models of Lemma 3.12 in §1.4.

## C02 — The description says the locator "[Fi5m], Lemmas 2.3–2.4" moved with the statements, but Lemma 2.4 is new, and it does not mention the two contract entries

The description's paragraph on §1.6 reads "The source locators of the moved statements ([CFS], Lemmas 3.14–3.15; [Fi5m], Lemmas 2.3–2.4; [Fi], Proposition 5.23) move with them." On `main` §1.4 cites [Fi5m], Lemma 2.3, p. 4 only; Lemma 2.4 (equality of the invariants of the degree-4 and degree-5 models, p. 5) is a locator this change adds, for the discriminant clause of the new integral statement. The same paragraph leaves out that the supplier contracts gain two names for §1.6: Mathlib's `IsPrincipalIdealRing`, and from ArithmeticStatisticsPartII §1.7 the unit on primitive vectors and `SL₃`, which §1.6 cites for the case m = 3. Text that would be right: "… ([CFS], Lemmas 3.14–3.15; [Fi5m], Lemma 2.3; [Fi], Proposition 5.23) move with them, and §1.6 adds [Fi5m], Lemma 2.4. The supplier contracts list `IsPrincipalIdealRing` and the primitive-vector statement of ArithmeticStatisticsPartII §1.7, which §1.6 cites." The rest of the paragraph agrees with the head (below).

## N01 — Convention 8 still introduces `ω_Φ` "for non-singular Φ", while §1.5 takes models whose curve is smooth of genus one

Convention 8 (line 140) defines `ω_Φ` for non-singular Φ, that is by `Δ(Φ) ≠ 0`, and §1.5 (line 396) refers to it without using §1.3. The two classes agree by §1.3, so nothing is false; "for Φ whose curve is smooth of genus one" in convention 8 would let §1.5 read from its own *Needs:* line.

## Previous findings

The review of `3460ee3` had no finding (R); its small corrections and format note stand as follows.

- C01 — repaired: line 1426 lists `IsPrincipalIdealRing`; lines 1463–1465 read "From §1.7: primitive vectors extend to special linear matrices, ternary cubic forms and their invariants, …".
- C02 — not repaired: lines 1293–1294, "an integral model of level 0 is built for `D = n·O` and `D = (n−1)O + P` by the explicit models of §1.4". Written again as C01.
- N01 — not repaired: line 140, "For non-singular Φ, `ω_Φ` is …". Written again as N01.

The repair introduced no new problem: it changes two lists of names and no statement, *Needs:* line, locator or Check.

## Verified sound

| Statement | Instances | README side | Computed | Result |
|---|---|---|---|---|
| ArithmeticStatisticsPartII §1.7, primitive vectors (newly listed in the contracts; §1.6 cites it for m = 3) | `O = ℤ`, `v = (6, 10, 15)`; `O = ℤ[√−5]`, `(2 : 1+√−5)` | primitive v in `O³` over a PID is a column of a matrix in `SL₃(O)` | `[[6,1,0],[10,0,1],[15,−1,2]]`: det `6·1 − 1·(20 − 15) = 1`; over `ℤ[√−5]` the ideal `(2, 1+√−5)` is not principal, no primitive representative | agrees; PID hypothesis used |
| §1.6 transitivity for general m (the statement the contract entries serve) | m = 2, `O = ℤ`, `(2 : 3)` | `SL_m(O)` transitive on `ℙ^{m−1}(K)` | `[[2,1],[3,2]]`, det `4 − 3 = 1` | agrees; m = 2 is not the supplier's case, so §1.6 owns general m |
| Contracts, Mathlib list | `IsPrincipalIdealRing` | exists at the pin | `class IsPrincipalIdealRing (R) [Semiring R] : Prop` in `Mathlib/RingTheory/Ideal/Span.lean`; it does not include "domain", which §1.6 states in prose | agrees |

The rows for the untouched statements stand as in the previous review, of `3460ee3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts (for §1.6) | ArithmeticStatisticsPartII §1.7, primitive vectors extend to special linear matrices | yes, on main, first unit of §1.7 | yes: PID, primitive vector of `O³`, column of a matrix of `SL₃(O)`, transitivity on `ℙ²(Frac O)` | new entry |
| Exact supplier contracts | ArithmeticStatisticsPartII §1.7, ternary cubic forms and their invariants; invariance of ternary cubic invariants; projection of a plane cubic from a rational point; binary quartic parametrization of two selmer | yes, on main, all four as bold units of §1.7 | yes | entries unchanged, line reflowed |

- Changed passages: 15 lines, two lists in the supplier contracts; every name in them resolved (1 Mathlib declaration opened, 5 units of ArithmeticStatisticsPartII §1.7 on main).
- Source locators checked against the text: 3, for the two corrections: [CFS], Lemma 3.11 and Lemma 3.12, pp. 13–14 (CFS lines 507, 528); [Fi5m], Lemma 2.3, p. 4, and Lemma 2.4, p. 5 (Fi5m lines 129, 156). The seeded sample does not fall in the changed lines.
- Pull request's text against the head: §1.6 has the heading, the perfect-field hypothesis (line 446), the PID statement and its locators as described; §1.4 needs §§1.1–1.2 (line 389); uniqueness is in §1.5 with [Fi], Lemma 5.22; seven citations of §1.6 counted (two in §2.4, three in §2.6, two in §7.2); one heading added, none removed, no Lean declaration changed. The only discrepancies are those of C02.
- Record: no layer or item removed or retitled against the merge base; 8 layers on both sides.
- Dependency check: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; no change outside the pull request's own folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives 15 `sorry` warnings and nothing else; the file is unchanged since the merge base, so the earlier signature comparison and padding probe stand.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartI and EllipticSurfacesAndUniruledness (main). The case m = 3 of transitivity and the projection quartic belong to ArithmeticStatisticsPartII §1.7 and are cited and now listed; general m, the unprojections and their integrality are stated only here; nothing is owned twice. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; the 15 changed lines are lists of names with no prose, so 0 passages compared; largest share [Fi], as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 1–2 are the invariant theory of Fisher (2008) and Cremona–Fisher–Stoll (2010); Layer 7 is their minimisation and reduction, with Fisher (2013) in degree 5. The integral unprojection of §1.6 is the step by which those papers prove the minimisation theorem. Rests on the README and the texts read.

## Not verifiable

- [We] (§2.6): the citation has no theorem number and the text is behind a paywall; not read.
- Equality of the discriminants of the degree-4 and degree-5 models in §1.6: not recomputed; it rests on [Fi5m], Lemma 2.4, p. 5, read at its locator.
- The description's counts of cycle groups (142 on `main`, 131 with the change): not recomputed.

## Source issues

- **Misprint** in CFS at the proof of Lemma 3.10(i), p. 16: the source says the point may be taken to be `(0 : 0 : 1)` and the cubic is then of the form (3.5); it should be `(0 : 1 : 0)`, the point of (3.5) in Lemma 3.14; affects nothing.

## For the human reviewers

- none
