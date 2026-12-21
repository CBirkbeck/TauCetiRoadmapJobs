# Review of CATZeroSpacesPartII (pull request #7160 at 36b3bf4)
**Verdict:** needs changes

**Summary.** Needs changes, for one reason: sixteen *Needs:* lines now cite the two open dictionaries in a form ("the PolyhedralAndCubicalComplexesDictionary roadmap §1.1") that the repository's reader of needs does not read at all, so fifteen sections lose their stated dependence on those dictionaries for good. The mathematics of the change is sound: the rewritten §12.3 proves the comparison of the visual and Gromov boundaries from CoarseGeometryOfGroupsDictionary §§3.1–3.3 and convexity alone, and §11.3 no longer needs GromovHyperbolicGroups. Both small corrections of the previous review are repaired; the title and description agree with the head. One finding, no small corrections, no format notes; the order in which the dictionaries and this roadmap merge is left for a human.

## R01 (P2) — Sixteen *Needs:* lines cite the two dictionaries in a form the repository's reader of needs does not read, so the section-level dependence on them is lost

The project schedules work section by section from the *Needs:* lines. At this head the lines of §§1.2, 2.2, 3.3, 3.4, 5.1, 5.2, 8.1, 8.2, 8.3, 9.1, 9.3, 9.4, 13.5, 14.1 and 14.4 write their dictionary citations as "the PolyhedralAndCubicalComplexesDictionary roadmap §§1.1–1.2, 2.1–2.2, 5.1" or "the LengthSpacesAndPointedLimitsDictionary roadmap §3.1". With the word "roadmap" between the name and the sign, the reader takes no citation from them. I ran the repository's own reader (`.github/scripts/gen_umbrella.py`, `read_citations`) on the *Needs:* line of §8.1 (line 831) with PolyhedralAndCubicalComplexesDictionary given as a known roadmap: the line as written yields no citation; the same line with `PolyhedralAndCubicalComplexesDictionary §§1.1–1.2, 2.1–2.2, 5.1` yields five (1.1, 1.2, 2.1, 2.2, 5.1). Reading the whole README the same way, those sixteen lines give their own-roadmap needs only (line 831: §§5.1, 5.2), and no reference to either dictionary. So the loss does not end when the dictionaries reach main: §8.1 (the local cone structure of an `M_κ`-polyhedral complex) stays schedulable before the dictionary states a polyhedral complex, and likewise the other fourteen sections, with nothing to show it. The description says as much ("the content repository's section check reads no section-level need from that form"); that each dictionary is then "a dependency of the roadmap as a whole" is recorded only in the description, not in anything computed from the README.

The smallest change that makes the lines true to their purpose is the standard form on each of them: the roadmap's name directly before the sign (`PolyhedralAndCubicalComplexesDictionary §§1.1–1.2, 2.1–2.2, 5.1`; `LengthSpacesAndPointedLimitsDictionary §3.1`), as the Dependencies paragraphs of Layers 1, 8 and 9 and the supplier contracts already write them. Every cited section exists at the dictionaries' open heads (table below). In that form the section check cannot resolve the two names until the dictionaries are on this branch's base, so the choice is between merging the two dictionaries first and then merging main into this branch, or stating in this roadmap, in sections of its own, what the fifteen sections use from them; see the bullet for the human reviewers.

## Previous findings

- The previous report, of `ad3b18f`, has no finding (R). Its two small corrections:
- C01 — repaired: "states as inputs, from Layers 2, 6, 9 and 13, the Alexandrov angle (§2.1), the Cartan–Hadamard theorem (§6.3), the cube complex criterion and local isometries of cube complexes (§9.4) and local gluing, tubes and graphs of NPC spaces (§13.3)".
- C02 — repaired: the description now names "CATZeroCubeComplexes, RelativelyHyperbolicGroupsAndDehnFilling, CubulatedHyperbolicGroupsAreVirtuallySpecial, CubicalHierarchiesAndCombination, GeometricallyFiniteKleinianGroups and TamenessAndTheCoveringTheorem", the six of the README.
- The question on the hypothesis of §7.1 against BH II.4.14 stands as asked; the passage is unchanged and the book unreadable.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 12.3 statement: visual → Gromov boundary is a homeomorphism | `ℝ`; one point; `ℝ²` | `ℝ`: two rays from 0, classes of `n`, `−n`, both sides two points; point: both empty; `ℝ²` not hyperbolic (`2√2·n ≤ 2n + 2δ` fails), excluded | true on each | none |
| 12.3 route: `d(γ t, γ′ t) ≤ C t / T` | `ℝ`, tree, convex `f` with `f(0) = 0`, `f(T) ≤ C` | tree: geodesics from `x₀` agree up to `(y|y′)`, `d = 0`; convexity gives `f(t) ≤ (t/T) f(T) ≤ C t / T`; `T = ∞` forces `f = 0` | holds; injectivity follows | none |
| 12.3 route: cofinality of `U(c, r, ε)` and `{(z|ξ) > R}` | `ℝ`, `ξ = +∞`, base 0 | `U(c, r, ε) = (r, +∞]` for `ε ≤ 2r`; `(z|+∞)₀ = max(z, 0)`, Gromov set `(R, +∞]`; `z > r ⇒ (z|ξ) = z ≥ r − ε − C` | each family contains a member of the other | none |
| 12.3 surjectivity | `(xₙ)` with `(x_m|x_n) → ∞` | `d(γ_m t, γ_n t) ≤ C t / T_{mn} → 0`: Cauchy on compacts; `(c n|x_n) ≥ min(k, k − C/2 − δ) − δ` with `k = min(n, ⌊T_n⌋) → ∞` | `n ↦ c n` in the class | none |
| 11.3 flat plane theorem with CoarseGeometryOfGroupsDictionary §§3.1, 3.3 only | `ℝ`, `ℝ²`, `ℍ²` | `ℝ`: 0-hyperbolic, no flat; `ℝ²`: flat, four-point form fails for squares of side `n`; subspaces inherit δ (§3.1 API) | both directions consistent; no input from GromovHyperbolicGroups left | none |
| *Needs:* line of 8.1 as the reader takes it | written form; standard form | written: 0 citations of the dictionary, own §§5.1, 5.2; standard: 5 citations (1.1, 1.2, 2.1, 2.2, 5.1) | edge lost | R01 |

The rows for untouched statements stand as in the previous review, of `ad3b18f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 3.4, 5.1 | PolyhedralAndCubicalComplexesDictionary §1.1 | yes, open head: "1.1 Model spaces" | yes | form: R01 |
| 2.2, 5.1, 5.2 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes, open head: "3.1 The cone metric" | yes | form: R01 |
| 3.3 | LengthSpacesAndPointedLimitsDictionary §2.1 | yes: "2.1 Rescaled spaces" | yes | form: R01 |
| 3.3 | CATZeroSpaces §§2.1, 3.1 | yes, main | yes (unchanged) | — |
| 3.4 | ContinuumRandomTrees §1.3 | yes, main: four-point condition | yes (unchanged) | — |
| 8.1 | PolyhedralAndCubicalComplexesDictionary §§1.1–1.2, 2.1–2.2, 5.1 | yes | yes | form: R01 |
| 8.2 | PolyhedralAndCubicalComplexesDictionary §§2.1–2.2, 3.1–3.2 | yes | yes | form: R01 |
| 8.3 | PolyhedralAndCubicalComplexesDictionary §§2.2, 3.1, 4.1, 7.3 | yes | yes | form: R01 |
| 9.1 | PolyhedralAndCubicalComplexesDictionary §5.1 | yes | yes | form: R01 |
| 9.3 | PolyhedralAndCubicalComplexesDictionary §§3.1, 3.4 | yes | yes | form: R01 |
| 9.4 | PolyhedralAndCubicalComplexesDictionary §§3.4, 4.1, 5.2, 6.3, 7.1–7.3 | yes | yes | form: R01 |
| 11.3 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3 | yes, main | yes: hyperbolicity, subspaces, slim triangles | — |
| 12.3 | CoarseGeometryOfGroupsDictionary §§3.1–3.3 | yes, main | yes: §3.2 defines the map `∂_∞X → ∂X`, the extended product with `(ξ|ξ) = ∞` and `(ξ|y) ≤ d(p, y)`, the topology of `X̄` | — |
| 12.3 | CATZeroSpaces §§2.1, 3.3 | yes, main | yes: Busemann convexity; nearest-point projection | — |
| 13.5 | FreeGroupsAndLimitGroups §§4.2, 4.7 | yes, main | yes (unchanged) | — |
| 13.5 | PolyhedralAndCubicalComplexesDictionary §§4.1, 6.3, 7.2 | yes | yes | form: R01 |
| 14.1 | PolyhedralAndCubicalComplexesDictionary §§2.1, 3.1–3.2 | yes | yes | form: R01 |
| 14.4 | PolyhedralAndCubicalComplexesDictionary §§3.2, 5.1 | yes | yes | form: R01 |

- Source locators checked against text: none new; the diff adds no locator (BH III.H.3.7 was already cited and is unreadable), and no sampled target falls in a changed statement.
- Library declarations opened at the pin: none; `Suggested.lean` is unchanged since `ad3b18f`, and its docstring's sentence on §12.3 still agrees with the README.
- Cross-roadmap citations resolved: the 18 rows above; GromovHyperbolicGroups §4.1 ("Compactness and the ray model"), now named in the scope paragraph only, exists at its open head.
- Elaboration: `lake env lean` on `Suggested.lean` gives 23 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 58 roadmaps, 203 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`; it passes because the sixteen lines of R01 are not read (R01).
- Pull request text: the title and every sentence of the description agree with the head, including the consumers, the suppliers, and the paragraph on the citation form, which describes what R01 reports.
- Overlap check: read PolyhedralAndCubicalComplexesDictionary, CubicalHierarchiesAndCombination, CATZeroCubeComplexes, CoarseGeometryOfGroupsDictionary, CATZeroSpaces, RiemannianGeometry, GromovHyperbolicGroups; the ray model of the Gromov boundary of a general proper geodesic hyperbolic space is owned by GromovHyperbolicGroups §4.1, and §12.3 here states only the CAT(0) comparison, as its scope paragraph says. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 3 passages (the statement and the route of §12.3, the scope sentence) compared with 1 source (AKP19, which has no passage on boundaries), none shared; largest share BH99, 217 of about 260 locators, text and contents page unreadable; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Agol (Doc. Math. 18, 2013), proof of Theorem 3.1, makes `X ∪_Y C_π` an NPC cube orbicomplex by BH II.11.1 and develops it by Haefliger's theorem: Layers 9, 13 and 14 here. Leary (J. Topol. 6, 2013), Appendices A–C, gives the flag and cube criteria in every dimension. Rests on Agol13 lines 181–184 and Leary13 lines 1207–1299.

Scope: mainstream mathematics — headline targets are theorems of Bridson–Haefliger, Grundlehren der mathematischen Wissenschaften, Springer, 1999, and Leary, Journal of Topology 6 (2013), 251–284; both venues verified from the Crossref records of their DOIs. No cited source is the pull request author's.

## Not verifiable

- BH99 (Bridson–Haefliger, Springer): paywalled, as in the earlier rounds; III.H.3.7, cited for §12.3, was not read. The route of §12.3 was checked by computation instead.

## Source issues

- none

## For the human reviewers

- Merge order: in the standard citation form the section check cannot resolve PolyhedralAndCubicalComplexesDictionary and LengthSpacesAndPointedLimitsDictionary until they are on main; the head avoids this with a form no tool reads (R01). Merging the two dictionaries first removes the conflict.
- Not tested: Bridson–Haefliger carries 217 of about 260 locators, and neither its text nor its contents page could be read. Its wording was not compared with the README.
- Arrangement: Layers 9–13 cite BH II.5, II.6, II.7, II.8, II.11 in that order; no *Needs:* line puts Layers 10–12 before Layer 13. The first round asked to move them; the head keeps the order.
