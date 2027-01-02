# Review of IntegralGeometryOfConvexBodies (pull request #10931 at 1c6380b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `17c6c1f`. The one changed line, the Sources line of 5.4, still matches the 5.4 bullet that cites (14.35) on p. 614. The mixed-volume formula it now cites gives the case `j = d` of `intrinsicVolume_zonoid`. No statement, hypothesis or Lean declaration changes, and the `editorial` classification of 5.4 is right. There are no findings, no small corrections and no format notes, and the previous review left nothing to repair. One thing is left for a human: Schneider–Weil resolves only to a paywalled page, so p. 614 and (14.39) could not be checked against the book.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.4 Sources line (changed) | the 5.4 bullet (line 554); 3.1 (line 280); every other mention of (14.39) or p. 615 | bullet cites (14.35), p. 614, as the line does; no other Schneider–Weil citation of (14.39) or p. 615 in README, Lean file or any roadmap | consistent | none |
| Mixed-volume formula for zonoids → `j = d` case of `intrinsicVolume_zonoid` | `Z_1 = ⋯ = Z_d = Z`; `d = 2`, `ρ = δ_{e_1} + δ_{e_2}` | `V(Z, Z) = V_2(Z)`; `(2²/2!)(|det(e_1,e_2)| + |det(e_2,e_1)|) = 4` = area of `[-1, 1]²` | the cited formula covers `j = d` | none |
| `intrinsicVolume_zonoid` (5.4, cited by the line) | `j = 0` with `ρ = 0`; `ρ = δ_{e_1}` (not even); disc `ρ = σ/4`; `j = 3 > d = 2` | `1 = 1` (pi over `Fin 0` is Dirac, empty Gram det `1`); `2 = 2·1`; `V_1 = π = 2·(2π/4)`, `V_2 = π = 2·(1/16)·2π·4`; `0 = 0` | true | none |
| `intrinsicVolume_zonotope` (5.4) | `m = 0`; `j = 0`; `a = (e_1, e_2, e_1 + e_2)`; `a = (e_1, e_2, e_3, e_1 + e_2 + e_3)` | `{0}`: `0 = 0` for `j ≥ 1`, `1 = 1` at `j = 0`; area `3 = 1+1+1`, `V_1 = 2+√2`; volume `4`, `V_2 = 3 + 3√2` | true | none |
| Fingerprint kind of 5.4 (`editorial`) | 5.4 at `17c6c1f` and at this head | definitions, both theorems, hypotheses, Checks identical; only the Sources line differs | editorial is right | none |

- Filed text: none found.
- Source locators checked against the text: 0. The sources service resolves Schneider–Weil (DOI 10.1007/978-3-540-78859-1) only to the publisher's paywalled page, and no board manifest holds a copy. The sampled locators other than 5.4 lie in untouched text.
- Lean: `Suggested.lean` is unchanged; elaboration at the pins gives 43 `sorry` warnings, no other message, no `set_option`. `zonotope`, `gramDet`, `intrinsicVolume_zonotope` and `intrinsicVolume_zonoid` were read against the rows above. `metadata.toml` has `topic = "math.MG"` and `core = true`, which is right for geometry.
- Citations: the change adds none. RandomTessellations §4.3 cites the zonoid formula of 5.4 for `γ_k = V_k(Π)`, and the statement it uses is unchanged. Downstream use: RandomTessellations §4.3, 3 clauses: finite measure `γφ/2` on the sphere → `IsFiniteMeasure ρ` and `hρS` of `intrinsicVolume_zonoid`; support function → `hh` via MeanWidthAndCauchyFormulas §1.1 `realSupportFunction`; `V_k` → 1.2.
- Overlap check: read RandomTessellations, RandomClosedSetsAndBooleanModels, MeanWidthAndCauchyFormulas. MeanWidthAndCauchyFormulas §3.2 owns the mean width of zonotopes, and RandomTessellations §4.3 owns the associated zonoid and cites 5.4; nothing else is shared. One other open pull request touches this roadmap: its README is main's and it merges cleanly. No cited id is dropped.
- Dependency check: `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 17c6c1f0dce6`. Nothing changed outside the folder except the pull request's own fingerprint record.
- Pull-request text read against the head: the quoted old line, "changes that one line to cite p. 614 only", the `editorial` record and the check's count (1 editorial, 0 strengthened, 0 unclassified) all agree with the head.
- Previous review (r6): no findings, small corrections or format notes, so nothing to repair.

Source independence: changed passages only. I compared 1 passage (the 5.4 Sources line, a locator and a short description) with 0 readable sources, since Schneider–Weil could not be read; the line copies no wording. The largest share is Schneider–Weil, 34 of 67 source mentions in the layers. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The headline targets are the integral-geometric tools of stochastic geometry. Schneider and Weil (2008) use the Crofton and kinematic formulas and the zonoid formula for mean values of Boolean models, hyperplane processes and tessellations. Adler and Taylor (2007) use intrinsic volumes and the kinematic formula for excursion sets. This rests on the README's summary and references.

Scope: mainstream mathematics — headline targets stated in Schneider–Weil, Stochastic and Integral Geometry (Springer, Probability and Its Applications, 2008), Kiderlen (Springer LNM 2068, 2013), Adler–Taylor (Springer Monographs in Mathematics, 2007), Chiu et al. (Wiley, 2013); venues verified from the DOIs' Crossref records; no author matches the pull request's; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- Schneider–Weil, p. 614 (the unnumbered mixed-volume formula for zonoids and (14.35)) and (14.39), p. 615: the book is paywalled and the sources service found no legal copy. So I could not confirm that both statements are on p. 614 or what (14.39) says.
- The seeded sample's other locators (1.1, 1.4, 2.1–2.3, 3.3, 4.2, 5.1, 5.2, 6.1–6.4) lie in untouched text. They cite the same four books, none of them legally readable, as in the earlier reviews; 7.2 has no locator.

Automatic checks set aside as false positives: the section comment that closes the Lean file was reported as a header with no declaration under it, but it introduces the `#check` lines that pin the library declarations the README names, which is what such lines are for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Schneider–Weil (2008), the source of 34 of 67 locators, could not be read. The changed locator (p. 614 instead of p. 615) rests only on the description's account of searches inside the book on Google Books; nobody has checked it against the printed page.
