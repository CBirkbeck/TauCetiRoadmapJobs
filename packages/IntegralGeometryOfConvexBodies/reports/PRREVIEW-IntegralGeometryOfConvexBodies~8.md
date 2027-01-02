# Review of IntegralGeometryOfConvexBodies (pull request #10931 at 1c6380b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `17c6c1f`. The one changed line is the Sources line of 5.4; it now agrees with the 5.4 bullet, which already cited (14.35) on p. 614, and the mixed-volume formula it adds covers the case `j = d` of the zonoid formula. No statement, hypothesis, Check or Lean declaration changes, and the `editorial` kind recorded for 5.4 is right. There are no findings, no small corrections and no format notes; the previous review had none to repair. One point is left for a human: Schneider–Weil is paywalled, so p. 614 and the content of (14.39) were not checked against the book.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.4 Sources line (changed) | 5.4 zonoid bullet; 3.1 Sources line; every mention of (14.39) or p. 615 in the folder | bullet: (14.35), p. 614, same as the line; 3.1: (14.33), Thm 14.3.4, p. 614; no remaining (14.39) or p. 615 | consistent | none |
| Mixed-volume formula for zonoids as the `j = d` case of `intrinsicVolume_zonoid` | `d = 2`, `Z_1 = Z_2 = [-1,1]²`, `ρ = δ_{e_1} + δ_{e_2}` | `h = \|u_1\| + \|u_2\|`; `(2²/2!)(\|det(e_1,e_2)\| + \|det(e_2,e_1)\|) = 4`; area of `[-1,1]²` is `4` | equal | none |
| `intrinsicVolume_zonoid` (5.4) | disc in `ℝ²`, `ρ = σ/4`; `ρ = δ_{e_1}` (not even); `j = 0` | `h = (1/4)·4 = 1`; `V_1`: `2·(2π/4) = π`; `V_2`: `2·(1/16)·2π·4 = π`; segment: `2 = 2·1`; `j = 0`: `1 = 1` | true | none |
| `intrinsicVolume_zonotope` (5.4) | `(e_1, e_2, e_1+e_2)`; `(e_1, e_2, e_3, e_1+e_2+e_3)` | area `1+1+1 = 3`, `V_1 = 2+√2`; volume `1+1+1+1 = 4`, `V_2 = 3·1 + 3·√2` | true | none |
| Fingerprint kind of 5.4 | 5.4 at `17c6c1f` and at the head | the diff is the Sources line alone; definitions, both theorems, route and Checks identical | `editorial` is right | none |

- Filed text: none found.
- Source locators checked against the text: 0. The sources service resolves Schneider–Weil (DOI 10.1007/978-3-540-78859-1) only to a paywalled page. The sampled targets other than 5.4 lie in untouched text and cite the same unreadable books.
- Lean: `Suggested.lean` is unchanged; elaboration at the pins gives 43 `sorry` warnings and the output of the closing `#check` lines, no error, no `set_option`. `gramDet`, `intrinsicVolume_zonotope` and `intrinsicVolume_zonoid` were read against the rows above. `metadata.toml` has `topic = "math.MG"` and `core = true`.
- Citations: the change adds none and 5.4 has no needs line of its own; the supplier contract it rests on, MeanWidthAndCauchyFormulas §1.1 (`realSupportFunction`), resolves on main. RandomTessellations §4.3 cites the zonoid formula of 5.4, whose statement is unchanged.
- Overlap check: read RandomClosedSetsAndBooleanModels, RandomTessellations, MeanWidthAndCauchyFormulas; MeanWidthAndCauchyFormulas §3.2 owns the mean width of zonotopes and RandomTessellations §4.3 the associated zonoid, citing 5.4; nothing else shared. The one other open pull request touching this folder merges cleanly; no cited id is dropped.
- Dependency check: `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 17c6c1f0dce6`. Outside the folder the pull request changes only its own fingerprint record.
- Pull-request text against the head: the quoted old line, "changes that one line to cite p. 614 only", the `editorial` record and the counts (1 editorial, 0 strengthened, 0 unclassified) agree with the head.
- Previous review: no findings, small corrections or format notes; the head is the same.

Source independence: changed passages only; 1 passage (the 5.4 Sources line, a locator with a six-word description) compared with 0 readable sources, since Schneider–Weil could not be read; largest share Schneider–Weil, 38 of the README's source mentions; no layer added, removed or reordered, so contents not compared.

Research link: The Crofton and kinematic formulas and the zonoid formula are the integral-geometric tools of stochastic geometry: Schneider and Weil (2008) use them for Boolean models, hyperplane processes and tessellations, Adler and Taylor (2007) for excursion sets. Rests on the README's summary and references.

Scope: mainstream mathematics — headline targets stated in Schneider–Weil, Stochastic and Integral Geometry (Springer, 2008), Kiderlen (Springer LNM 2068, 2013), Adler–Taylor (Springer, 2007), Chiu et al. (Wiley, 2013); venues as the earlier review verified from DOI records; no cited author matches the pull request's; the change adds no section, target or source.

## Filed text

Filed text: none found.

## Not verifiable

- Schneider–Weil p. 614 (the unnumbered mixed-volume formula for zonoids, and (14.35)) and (14.39), p. 615: the book is paywalled and the sources service found no legal copy.
- The other sampled targets (1.2, 1.4, 2.3, 3.2, 3.3, 4.2–4.4, 5.2, 5.3, 6.1, 6.3, 6.4, 7.1) are untouched text citing books that could not be read.

Automatic checks set aside as false positives: the section comment that closes the Lean file was reported as a header with no declaration under it, but it introduces the `#check` lines pinning the library declarations the README names, which is the permitted use of such lines.

## Source issues

- none

## For the human reviewers

- **Not tested.** Schneider–Weil (2008), the most cited source, could not be read. The new locator in 5.4 of `TauCetiRoadmap/IntegralGeometryOfConvexBodies/README.md` (p. 614 only) rests on the description's account of Google Books search excerpts; nobody checked the printed page.
