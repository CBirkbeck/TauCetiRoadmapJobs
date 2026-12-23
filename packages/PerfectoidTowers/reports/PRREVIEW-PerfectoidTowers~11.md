# Review of PerfectoidTowers (pull request #8211 at 26bb1fd)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `04add52`, with the title and description read against the head. Both points of the previous review are repaired: the negative control of P8.13 now names `V` as the whole space and was recomputed (two classes against one), and `Suggested.lean` uses `continuous_subtypeVal` and elaborates with `sorry` as its only warning. Accepted, with two small corrections, neither blocking: the fingerprint record no longer matches P8.13 after the repair, and six supplier lists in untouched text are written without a section sign. Nothing is left for a human to decide.

## C01 — The fingerprint record classifies P8.13 at a fingerprint the head no longer has, so the change is unclassified and the description's "P8.13 is recorded as strengthened" does not hold at this head

The record `goals/fingerprint-changes/PerfectoidTowers-a7997660.toml` has one entry, `PerfectoidTowers.P8.13` from `f37d48c7f77e` to `b778c4a3e52c`, kind `strengthened`. The repair of the negative control (README line 886, "and `V` the whole space") changed the section's text again, and its fingerprint at this head is `b69d40fde8b1`; the content repository's fingerprint check, run on the merge of this head with `main`, reads the entry as classifying nothing and P8.13 as unclassified. The kind itself is right (the chart's group changes, and a comparison clause and a Check are added); only `to_fp` is out of date. Write the record again for this head with `tauceti-roadmap fingerprints --pr 8211 --kinds FILE`, keeping `strengthened` and the note; the description's sentence under "Checks" is then true as it stands.

## C02 — Untouched text: six lists of another roadmap's sections on `*Needs:*` and Dependencies lines open without a section sign

The tools that build the merge order from these lines read an id with no sign of its own, after a bare opener, as possibly this roadmap's, and drop it if this roadmap ever has a section of that number; the supplier edge is then lost silently. The lists are at README line 1950 ("AdicEtaleGeometry A1.12 and A4.3–A4.5", "PerfectoidSpaces P1.32 and P6.16"), lines 2945–2948 ("AdicEtaleGeometry A1 (étale sites) and A2", "DiamondsAndVStacks D2 …, D6.4 … and D6.5") and line 3185 ("PerfectoidSpaces P1.32, P3.17a–P3.17b and P6.15–P6.17", "AdicSpacesPartIV R4 and R5.5–R5.11"). No heading of this README carries one of those ids today, so no edge is lost at this head, and `main` has the lines identically; this pull request does not touch them. Writing `§§` after the roadmap's name in each (`AdicEtaleGeometry §§A1.12 and A4.3–A4.5`, and so on) repairs it, here or in a separate change; each such edit is an `editorial` fingerprint change of its section.

## Previous findings

The previous review, of `04add52`, had no finding; its two other remarks are accounted for.

- C01 — repaired: "`f` the map to one point, `x` one of the two points and `V` the whole space: the whole target is clean at `f x` and `W` is both points" (README lines 885–887). The repair left the fingerprint record stale (C01 above).
- N01 — repaired: `Suggested.lean` line 103 reads `(FixedPoints.subring A G).subtype continuous_subtypeVal`; the file elaborates with no deprecation warning.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Check *finite_quotient_chart_two* (P8.13), as repaired | `ℤ/2` swapping discrete `{a,b}`, `f` to a point `*`, `x = a`, `U = {*}`, `V = {a,b}` | `U` clean at `*` (stabilizer `G`, nothing outside it). `W = {a,b}`; `W/Stab(a) = W/1`: 2 points; `(⋃gW)/G`: 1 point. With `H = Stab(f a) = G`: 1 and 1 | True; separates the two stabilizers | None |
| Same Check against the chart sentence "in its use `V` contains the closure of `x`" | closure of `a` in the discrete space | `{a} ⊆ {a,b} = V`; with `V = {a}` instead: 1 and 1, nothing separated, which the Check now excludes | Consistent | None |
| `invariant_spectrum_homeomorphism` (Lean, line 101) | elaboration at the pin; the renamed lemma opened | `continuous_subtypeVal : Continuous (@Subtype.val X p)`, `Mathlib/Topology/Constructions.lean`; `continuous_subtype_val` is its deprecated alias, so the statement's term is the same | Elaborates; statement unchanged | None |
| Description, "What was wrong" example | the same two-point action with `V` whole | 2 points against 1, as the description says | Agrees with the head | None |

The rows for the untouched statements stand as in the previous review, of `04add52`.

- Sources: no locator changed; the changed README sentence cites none. The seeded sample falls in no changed passage (P8.13 is not among its targets), so no locator was read again.
- Library: 1 declaration opened at the pin, `continuous_subtypeVal` with its deprecated alias (`Mathlib/Topology/Constructions.lean`).
- Citations: the changed passages cite no other roadmap; 0 cross-roadmap citations to resolve.
- Automatic checks, run again at this head: dependency and section checks below; `lake env lean` on `Suggested.lean`: no error, 9 `sorry` warnings, no other warning. No statement's type changed, so the `#check @name` comparison was not repeated.
- Fingerprints: one unit, P8.13; the record's entry ends at `b778c4a3e52c`, the head is at `b69d40fde8b1` (C01). Kind `strengthened` is right for the change against `main`.
- Outside the folder: only the pull request's own fingerprint record. `metadata.toml` has `core = true`. Merge base against head: no layer, item, Check or heading removed or renumbered.
- Title and description against the head: the title, "What was wrong", the four bullets of "What changes" (the `Suggested.lean` rename included) and the paragraph on P8.16 agree with the head; the one sentence that does not is in C01. No heading, declaration or supplier is added or removed.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| P8.13 | none | — | — | the changed sentence cites no other roadmap; the section's *Needs:* line names Mathlib declarations only |

Dependency-check output:

```text
depcheck: 96 roadmaps, 414 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against aa9bcef269af (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read PerfectoidSpaces, DiamondsAndVStacks and AdicEtaleGeometry (on main) and AdicSpacesPartII (open); none states clean neighbourhoods or a finite-quotient chart; nothing shared.

Source independence: changed passages only. 1 passage (the repaired Check sentence) compared with 1 source (HJ, as read by the previous review); the added words are the roadmap's own, none shared. Largest share HJ, as counted before (44 of 191 source-key occurrences). Arrangement not compared: no layer added, removed or reordered.

Research link: P8.13–P8.16 are the topological and adic steps of the finite-quotient theorem for separated rigid spaces of Hansen and Johansson (2020, Theorem 5.3), which they use for perfectoid Shimura varieties and the Calegari–Emerton conjectures; rests on the README Summary and on HJ §5.1 as read.

Scope: mainstream mathematics — the change corrects one point-set statement and adds one Check, with no new section, target or source. Closed loci rest on Scholze, Ann. of Math. 182(3) (2015), checked on the Annals page. Quotients rest on Hansen–Johansson, whose arXiv v2 says "accepted version"; I did not verify its venue.

## Not verifiable

- The journal of HJ: the arXiv v2 text names none, so the venue is unverified (as in the previous review).

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
