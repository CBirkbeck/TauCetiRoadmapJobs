# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `30a5c54`, with the pull request's title and description read against this head. Accepted: the folder is unchanged, its eight citations of PadicPeriodRings still point to the sections that state what is cited after that roadmap's changes since the last review, and no sentence of the title or description is contradicted by the head as far as it concerns this folder. There are no findings and no small corrections; four format notes carried from the previous review, all on untouched text, none blocking. Nothing new is left for a human to decide.

## N01 — Untouched text: README, 5.3, line 2770: one Fontaine range may start a page early

"Exposé VIII, … §§2.3.2–2.3.7, pp. 335–339": an earlier review read §2.3.2 as beginning on p. 336. Carried unchanged; for a separate pull request.

## N02 — Untouched text: README, 5.3a, line 3021: the Serre locator looks like a page of the file

"Serre 1970, n° 2.4, cases b), c), p. 10": an earlier review read these cases on the printed page 19-09. Carried unchanged; for a separate pull request.

## N03 — Untouched text: README, "From Tau Ceti": `HasNodalReduction` is not listed

3.9a and 6.14 cite `HasNodalReduction` as StableReduction Layer 7's predicate; the "From Tau Ceti" contract does not name `TauCeti.HasNodalReduction`. For a separate pull request.

## N04 — Untouched text: README, 5.1a (line 2668) and the Examples of Layer 6 (line 4053): two sentences

"of the kernel of `I_K` on `A[m]`" does not name the base field meant, and "The worked comparisons of this roadmap combines" should read "combine". For a separate pull request.

## Previous findings

The previous review (at `30a5c54`) had no findings and no small corrections. Its four format notes:

- N01 — not repaired: line 2770 still reads "§§2.3.2–2.3.7, pp. 335–339" (N01 above).
- N02 — not repaired: line 3021 still reads "n° 2.4, cases b), c), p. 10" (N02 above).
- N03 — not repaired: "From Tau Ceti" does not list `TauCeti.HasNodalReduction` (N03 above).
- N04 — not repaired: both sentences are unchanged (N04 above).

## Verified sound

The folder's diff since `30a5c54` is empty and changes no statement; the rows are for the statement whose supplier text changed in this pull request since then.

| Statement | Instances tried | Values, this README | Values, PadicPeriodRings at this head | Result |
|---|---|---|---|---|
| 5.3 monodromy normalisation (line 2718): `ord_K(π) = 1`, `N_K = e_K N_p` | `e_K = 1`; `e_K = 2` with Tate period `π⁵` | `e_K = 1`: `N_K = N_p`; `e_K = 2`: `5` for `N_K`, `5/2` for `N_p` | §5.5, text added since `30a5c54`: `N_p(u) = −1`, `N_p(u_π) = −1/e_K`, `N = eN_p`; so `N(u_π) = −1`, and `−1/2` under `N_p` at `e = 2` | Agree on sign and scale |
| 5.3 "Choose the logarithm branch in the shared `B_st → B_dR`" (line 2717) | zero-`p` branch; change of branch | one chosen branch, kept through restriction and coefficient change | §5.5 now owns the injective `K⊗_{K₀}B_st → B_dR`, branch parameter `c ∈ K`, `u ↦ ℓ_p + c`; a change of branch translates `u` by a constant of `K` | Supplied inside the cited range §§5.1–5.6 |
| Adapter bullet of 5.3 (line 2744): "PadicPeriodRings §7.3's semistable predicate" | `V = ℚ_p(1)`; `V` finite-dimensional continuous | one predicate on finite-dimensional continuous `E`-representations, `K/ℚ_p` finite | §7.3 body unchanged since `30a5c54` except its source line: `α_st,V` bijective; Check `t⁻¹`, `φ = p⁻¹σ`, jump `−1` | Exact; the README's domain is a special case |
| The seven other citations of PadicPeriodRings (lines 2713, 2775, 2910, 2962, 3325, 4358, 4743) | cited ranges against the supplier's 42 section headings | §§0.4–0.6, 1.1–1.9, 2.1–2.8, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | no heading added, removed or retitled since `30a5c54`; 6+9+8+3+3+6+3+4 = 42 sections; additions fall in §§5.5 and 7.2, both inside the cited ranges | Resolve |

The rows for untouched statements stand as in the previous review, of `30a5c54`.

- Source locators checked against the text: 0; the folder's diff is empty, so no section of the seeded sample (1.1, 2.3, 2.5, 2.8, 3.2, 3.14, 4.8, 4.10, 5.0c, 5.3, 5.3g, 6.4a, 6.4b, 6.5, 6.9) lies in a changed passage; 5.3 was reread for its supplier citations only.
- Cross-roadmap citations resolved at this head: the 8 citations of PadicPeriodRings, against that README's headings and its diff since `30a5c54` (116 lines, in §§0.4, 0.6, 1.2, 2.2, 2.3, 3.2, 4.1–4.3, 5.1, 5.2, 5.5, 5.6, 7.1–7.3 and its scope).
- Library declarations opened at the pin: 0; nothing changed names one.
- The record: 6 layers at the merge base `e13c39f`, 6 at the head; 0 headings and 0 Lean declarations removed, added or restated; against the base the folder changes 8 lines, each a citation of PadicPeriodRings brought to the new numbers.
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `sorry` warnings at lines 68, 83, 112, 124 of `Suggested.lean` and nothing else.
- Changes outside roadmap folders: none; the other folders the pull request changes are its own and have their own reviews.
- Pull request text, read against this head: the title names a revision of PadicPeriodRings; "eight layers with 42 numbered sections" (counted: 42); "updates the affected roadmap and Suggested.lean citations" covers this folder's 8 lines; the migration table's rows for old §§1–2 and 4.1–4.3 give the ranges this README now cites; §7.3 owns the implications, §7.2 the stable-period-line package, §5.5 the semistable embedding with parameter `c ∈ K`, §5.6 the Colmez example (III.2, p. 24); the merge base is `e13c39f`; the `Suggested.lean` changes of the pull request are in comments only (5 files); the seven conflicting open pull requests are named with an order. No sentence is contradicted and nothing about this folder is left unstated.

Dependency check output:

```text
depcheck: 46 roadmaps, 175 edges, 0 problem(s)
```

No UPWARD or CYCLE line. PadicPeriodRings is on `main` and earlier in the merge order.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, RelativeJacobiansAndIntegralCurveModels (as in the previous review; the folder adds no object) and the scope and §§5.5, 7.2, 7.3 of PadicPeriodRings at this head, which owns the period rings, the semistable embedding and the predicates; nothing shared.

Source independence: changed passages only: 0 passages compared with 0 sources (the folder's diff is empty), none shared; largest share conrad-semistable, as in the previous review; contents not compared (no layer added, removed or reordered).

Research link: 3.10–3.12 are Grothendieck's semistable reduction theorem and criterion (SGA 7 I, 1972); 3.9a is Deligne–Mumford (1969); 5.3, whose citations this pull request renumbers, rests on Fontaine (1994) and Coleman–Iovita (1999). Rests on the README's sources as the previous review read them.

## Not verifiable

- Nothing in a changed passage. The texts earlier reviews could not read (Bosch–Lütkebohmert–Raynaud, SGA 7 I Exposé IX, Saito 1988 and others) are cited only in untouched text.
- The description's audit of 406 open pull requests and its count of 2,326 resolved citations were not recomputed; they do not concern this folder.

## Source issues

- none

## For the human reviewers

- The decision on the new numbering of PadicPeriodRings was applied: this folder's 8 citations were checked by subject against the new sections, and no old number was asked for.
- Licence: the three licence remarks of earlier reviews (the linked scan of Tate's *Algorithm*, the linked copy of Huber's article, the two Lean repositories named under Provenance) concern untouched text of the README and were not looked at again.
