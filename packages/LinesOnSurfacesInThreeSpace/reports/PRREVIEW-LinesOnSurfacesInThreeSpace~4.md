# Review of LinesOnSurfacesInThreeSpace (pull request #7280 at 70d7067)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 13 changed lines since `7bd4391`. The folder's text is the one the previous review read; I checked the five changed passages again against the sections they describe and against DistinctDistances at this head (the needs lines of §2.2 and §4.3, the Check of §3.1, the scope sentences on §3.2 and on DistinctDistances), recomputed the Check, and read Guth–Katz Lemmas 4.12 and 4.14 at their locators. All five are true. Accepted, with one small correction (the §4.3 needs line still leaves out §3.1) and one format note, both carried over from the previous review and neither blocking; nothing is left for a human to decide.

## C01 — The needs line of §4.3, which this change completes with §1.1, still leaves out §3.1, although the route uses it directly

A reader who takes the needs line as the list of what the route uses will not find where its third case comes from. That case passes from "`Nᵢ Δᵢ ∈ (P)` for every `i`" to "the second fundamental form is degenerate at every regular point of `Z(P)`": at a regular point some `Nᵢ(p) ≠ 0`, so `Δᵢ(p) = 0`, and the conclusion is the second statement of §3.1 (`II_p` in the frame `u_j(p), u_k(p)` is `q(p)`, nondegenerate if and only if `Δᵢ(p) ≠ 0`). The second case also uses §3.1's notion "generically nondegenerate in the chart `i`". §3.2 and §4.1 already need §3.1, so nothing changes in the scheduling. The line (README line 624) would read `*Needs:* §1.1, §1.3, §2.1, §2.2, §2.4, §3.1, §3.2, §4.1, §4.2.`

## N01 — The revised sentence of "Scope and ownership" (line 786) writes `Nᵢ Δᵢ`, but nothing in that paragraph introduces the index `i`; adding "in a chart `i`" after "at a general point" would define it.

## Verified sound

Previous review (one small correction, one format note, no finding): C01 not repaired, line 624 still reads "*Needs:* §1.1, §1.3, §2.1, §2.2, §2.4, §3.2, §4.1, §4.2."; N01 not repaired, line 786 unchanged. Both are raised again above, as before.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.1 Check (changed): asymptotic directions of `x₁ x₂ − x₃` are the directions of the two lines of Layer 1 | `i = 3`, point `(a, b, ab)` | `N = (x₂, x₁, −1)`; `e₁×N = (0, 1, x₁)`, `e₂×N = (−1, 0, −x₂)`; `a = c = 0`, `b = u₁₁u₂₂ + u₁₂u₂₁ = −1`; `Δ₃ = 1`; `N₃Δ₃ = −1` | true: Layer 1's lines (its lines 151, 202) have directions `(0, 1, a) = u₁`, `(1, 0, b) = −u₂` | none |
| §2.2 needs line (changed), adds §1.1 | third statement, `d = 2, 3` | entry degree `(d−2) + 2(d−1) = 3d−4`: 2, 5; more than `3d−4` zeros on a line force vanishing on it (line lemma of §1.1) | §1.1 is used | none |
| §4.3 needs line (changed), adds §1.1 | route, `d = 3` | minors vanish at `> 9d−12 = 15` points, hence on the line (§1.1); third case needs `9d−12 ≥ 3d−4`, i.e. `6d ≥ 8`: 15 ≥ 5 | §1.1 is used; §3.1 is used and not listed | C01 |
| Scope sentence on §3.2 (changed) | sphere `x₁²+x₂²+x₃²−1` over `ℂ`, `i = 3`, `p = (1, 0, 0)` | `N(p) = (2, 0, 0)` regular; `II_p = 2(v₂²+v₃²)` nondegenerate; `u₁(p) = e₁×N(p) = 0`, so `Δ₃(p) = 0` | the old "every nondegenerate regular point" covered `p`; the new wording matches §3.2 and the Summary | none (N01 on form) |
| Scope sentence on DistinctDistances (changed) | DistinctDistances README at this head | its needs lines cite §§1.1, 1.2, 1.3, 2.1 (its 2.3), §1.1 (3.2), §§5.2, 5.3 (3.3, 3.4); contract lists 1.1, 1.2, 1.3, 2.1, 5.2, 5.3 | same set | none |
| §2.2 locator (sampled; on a changed section) | Guth–Katz Lemma 4.14 (GuthKatz line 1021) | source: regular `x` flat iff three vectors `(∇_{e_j×∇p}∇p)×∇p` vanish, nine polynomials of degree `≤ 3d` | supports; README's `3d−4` is sharper and correct (computed above) | none |
| §2.1 last statement (cited by DistinctDistances; sampled) | Guth–Katz Lemma 4.12 (GuthKatz line 989); cone `x₁²+x₂²−x₃²` at 0; `x₁x₂−x₃` | source: a point on three lines of `Z` is critical or flat; cone: three lines through 0, `N(0) = 0`; hyperboloid: two lines, `II = 2v₁v₂ ≠ 0` | supports | none |
| 1.3 Bézout bound for lines (headline) | `x₁²−x₂²` and `x₃(x₃−1)`; `x₁x₂`, `x₁x₃` | 4 common lines `= 2·2`; common factor `x₁` gives infinitely many, excluded | true, sharp | none |
| 2.4 special lines (headline) | `x₃−x₁³`; `x₃(x₃−1)` | `d(3d−4) = 15 ≥ 1`; reducible: every point flat | true; irreducibility needed | none |
| 4.3 (headline) | `d = 3`, smooth cubic | bound `3·15 = 45`; 27 lines each meeting 10 others, `10 < 16` | consistent | none |
| 5.2, 5.3 (headlines, consumed by DistinctDistances) | `d = 1`; `x₁x₂−x₃` | `d²/2+d+3d² ≤ 5d²` iff `d ≤ 1.5d²`; `d²/2+3d+9d² ≤ 13d²` iff `3d ≤ 3.5d²`; both hold for `d ≥ 1` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (changed bullet) | DistinctDistances, as consumer of §§1.1–1.3, §2.1, §5.2, §5.3 | yes, at this head | yes: its citations are exactly these ids | a consumer pointer, not a supplier edge |
| §2.2, §4.3 (changed needs lines) | §1.1 of this roadmap only | yes | yes | no changed needs line cites another roadmap |

Downstream use: DistinctDistances' application of §5.3 over `ℝ`, 6 clauses: characteristic zero → Mathlib; nonzero `P` of degree `d` → its 3.3; lines as `AffineSubspace` with `IsLine` → `Suggested.lean`; exceptional set `≤ 13d²` → §5.3; cases 1–2 → §5.3 with §5.1; case 3 → §5.3 with §4.3.

- Source locators checked against the text this round: 2 (Guth–Katz, arXiv v3, Lemmas 4.12 and 4.14).
- Cross-roadmap citations resolved: DistinctDistances (its needs lines, Dependencies and contract "From LinesOnSurfacesInThreeSpace"), the scope sentences of PolynomialPartitioningAndIncidences and PolynomialMethodInCombinatorics that name this roadmap, and the headings PolynomialMethodInCombinatorics 3.3 and PolynomialPartitioningAndIncidences 2.4, all at this head.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/LinesOnSurfacesInThreeSpace/Suggested.lean` (unchanged by the pull request): 11 `sorry` warnings, no error. The 27 elaborated signatures show no dropped binder.
- Merge-base comparison: no heading, layer, item or Lean declaration removed or renamed; 5 layers kept with ids and titles. Nothing outside the folder is this roadmap's change except the pull request's other fifteen folders, each with its own review. `metadata.toml` has `core = true`.
- The pull request's text: the row for this roadmap (no blocking, 5 small) matches the five changed passages; "in 20 files" matches the diff; it says no locator was checked, and names no section or declaration of this folder as removed, which is right.
- Overlap check: read DistinctDistances, PolynomialPartitioningAndIncidences, PolynomialMethodInCombinatorics (the two scope sentences naming this roadmap and DistinctDistances in full; MultivariateResultantsAndDiscriminants not reread this round). One object is shared: the count of lines of a plane in a zero set is §1.2 here over every infinite field, and PolynomialPartitioningAndIncidences §2.4 keeps the real-plane case, each README saying which is the case of which; owner of the general statement: this roadmap. Nothing else shared. No other open pull request changes this folder.

## Not verifiable

- Guth's 18.S997 lecture locators (§§2.2, 4.1–4.3, 5.2–5.3) and Corollary 3.6, Lemma 4.21 of Guth–Katz were not reopened this round: they are untouched, the folder's text is unchanged since the previous review, which read them.
- Elekes–Kaplan–Sharir, Proposition 8: not opened; the README gives no locator into it and cites it through Guth–Katz Lemma 4.21.

Source independence: changed passages only. 5 changed passages (two needs lines, one Check sentence, two scope sentences) compared with 1 source (Guth–Katz, arXiv v3, around Lemmas 4.12–4.16); none shared. No layer added, removed or reordered, so the arrangement was not compared. Largest share: Guth's 18.S997 lecture notes, 12 of 23 locators (count of the previous review; text unchanged).

Research link: Layers 1, 2 and 5 are the line-counting inputs (Bézout bound for lines, flat points, special lines) of the proof of the Erdős distinct distances bound by Guth and Katz (2015), consumed by DistinctDistances. Layers 3–4 are the flecnode and regulus-detection route of Guth's 2012 lectures, Katz (2014) and Kollár (2014). Rests on the README's Summary and References and on Guth–Katz §4.

Scope: mainstream mathematics — the headline targets are those of Guth–Katz, Annals of Mathematics 181 (2015), 155–190 (Lemmas 3.1, 4.12, 4.14, 4.21; venue verified on the Annals' own site), with Guth's MIT OpenCourseWare lectures for the routes. The change adds no section, target or source. No cited author matches the pull request's author.

## Source issues

- none

## For the human reviewers

- none
