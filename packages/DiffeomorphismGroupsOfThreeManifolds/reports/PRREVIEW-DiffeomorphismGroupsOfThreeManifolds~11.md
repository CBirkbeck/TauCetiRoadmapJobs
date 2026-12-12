# Review of DiffeomorphismGroupsOfThreeManifolds (pull request #4019 at 848ae0b)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review at the same head as the previous review; the folder did not change, and the round read the pull request's title and description against this head. The one small correction of the previous review (the description called the spaces of PSC, round and hyperbolic metrics contractible) is repaired, and every other sentence of the title and description agrees with the roadmap. No small correction, no format note, and nothing is left for a human to decide beyond the final approval.

## Previous findings

The previous report (at `848ae0b`) had no finding (no R-numbered remark). Its one small correction:

- C01 there — repaired: the description now reads "that the spaces of PSC, round and hyperbolic metrics are each empty or contractible", as the README overview, §§7.2–7.3 and the Lean statements have it. The repair introduced no new problem.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: spaces of PSC, round and hyperbolic metrics "are each empty or contractible" (changed sentence; cites §§7.2–7.3) | `T³`; `S³`; a closed hyperbolic `M` | `T³`: all three empty. `S³`: PSC and round nonempty, contractible; hyperbolic empty. Hyperbolic `M`: PSC, round empty; hyperbolic contractible. README and Lean: "empty or contractible" | agrees | none |
| Description: "`Isom(M, g) ≃ Diff(M)` for constant curvature `κ ≠ 0`" against §7.4 and §2.2 | `κ = 0` on `T³`; `κ = 1` on `S³` | `T³`: `Isom` has `T³` identity component but finite `π₀`, `π₀ Diff(T³) ≅ GL₃(ℤ)` infinite: fails, excluded by `κ ≠ 0`. `S³`: `O(4) → Diff(S³)`, §3.4 | agrees | none |
| Summary block: "Assuming geometrization, it assembles … all closed connected orientable prime three-manifolds, including `Diff(S² × S¹) ≃ O(2) × O(3) × ΩSO(3)`" against §8.3 | `S² × S¹`; a flat manifold; non-Haken Nil | §8.3 assumes the pinned geometrization statement; item 2 gives the stated type; flat manifolds are Haken (item 5), Nil non-Haken is item 3 | agrees | none |
| Prose: "Layer 1 works in every dimension and Layer 2 in every dimension at least two" | Layer headings; `n = 1` | Headings say exactly this; `n = 1` has no sectional curvature, so Layer 2's restriction is needed | agrees | none |
| Prose: Layers 7–8 consume existence, uniqueness and stability, `κ`-solutions, continuous families, long-time theorems "through the interface recorded in Layer 6" | each item against §§6.1–6.2 | §6.1 bullets: existence/uniqueness (SingularRicciFlows §§3.3, 5.3), `κ`-solutions (Layer 2), stability (§5.3), long-time (Layer 7); §6.2: families (§§6.1–6.2) | agrees | none |

The rows of the previous reviews stand for every statement of the folder, as in the previous review, of `848ae0b`; the folder is unchanged.

- Source locators checked against the text in this round: 0; no passage of the folder changed, so no part of the seeded sample falls in a changed passage.
- Library declarations opened at the pin: `TauCeti.HasGeometricStructure` (`TauCeti/Geometry/Manifold/Riemannian/GeometricStructure/Basic.lean`), `TauCeti.Isom` (`TauCeti/Geometry/Manifold/Riemannian/Isometry/Group.lean`), `TauCeti.Diff` (`TauCeti/Geometry/Diffeomorphism/Group.lean`), `TauCeti.DiscDiff` (`TauCeti/Geometry/Diffeomorphism/Disc.lean`), for the description's sentence on what the constructions reuse.
- Cross-roadmap citations resolved: the description's three named suppliers against the README's contracts (GeometricTopology and CerfTheory on main; GeometricTopologyPartII and SingularRicciFlows as new roadmaps in open pull requests, cited by section).
- Elaboration: `Suggested.lean` gives fifteen `sorry` warnings and nothing else; no `set_option`. The file is unchanged, so the elaborated types and the one-tactic probe of the earlier reviews stand.
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. No change outside the roadmap folder against the base.
- Title and description read against the head and the folder's change (a new roadmap, 51 headings and 18 declarations added, none removed, no supplier dropped): the title says it adds the roadmap; every sentence of the summary block and of the prose was matched to the README overview, Layers 1–8, the scope section and the supplier contracts; none contradicted.

Overlap check: read SingularRicciFlows, GeometricTopologyPartII, GeometricTopology, CerfTheory; singular Ricci flows and their long-time theorems are SingularRicciFlows' and are cited by section; nothing else shared. No other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share Bamler–Kleiner 2019, as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 3–5, 7 and 8 are the published proofs that determine `Diff(M)` for prime three-manifolds: Hatcher 1983; Hatcher 1976 and 1999 with Ivanov 1979; McCullough–Soma 2013; Bamler–Kleiner 2017, 2019, 2023, on Kleiner–Lott's and Bamler–Kleiner's singular Ricci flows. Rests on the README's overview and the introductions of those papers.

## Not verifiable

- The description's sentence on how the text was drafted and that no human has reviewed it: a statement about the pull request's history, not checkable against the head.
- Hanner 1951 itself: recorded as uncertified; untouched.
- Hatcher 1983 and Hatcher 2003 (§§1.3, 3.1–3.4, 8.1): no legal copy read, as in the previous reviews; untouched.
- Dugundji 1951, Hirsch, Palais 1966, Freedman–Hass–Scott 1983, Soma 2006, Weil 1964, Raghunathan, Grove–Karcher 1973, Ivanov 1979 and 1984: not readable from a legal place or not read, as in the previous reviews; untouched.

## Source issues

- none

## For the human reviewers

- none
