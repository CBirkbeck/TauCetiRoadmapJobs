# Review of GalerkinMethodsAndLagrangeFiniteElements (pull request #10629 at fd6e478)
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `d3aa788`. The two remarks of the previous review are both repaired: 2.2.1 no longer names a declaration that the pinned Tau Ceti lacks, and the downstream consumers now name FiniteElementExteriorCalculus §3.1 as the user of 2.2.1, in a sentence that agrees with that section. Accepted, with no finding, no small correction and no format note; the dependency check, the section check and the elaboration of `Suggested.lean` pass. Nothing is left for a human to decide.

## Previous findings

- The previous report had no finding (no R item). Its two non-blocking remarks, for the record:
- C01 — repaired: 2.2.1 now reads "prove `M.HasConnectedStars` if `M.domainOpens` is a Lipschitz domain. No global connectedness or shape bound is needed." The sentence naming the declaration and its link is gone; the statement, route, needs line and Checks are unchanged.
- N01 — repaired: "FiniteElementExteriorCalculus §3.1 uses the connected stars of 2.2.1 to deduce agreement of tangential traces on all common faces from agreement on shared facets."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2.1 connected stars on a Lipschitz domain (text after the removed sentence) | `d = 1`, cells `[0,1]`, `[1,2]`, `x = 1` | domain `(0,2)`, frontier `{0,2}`, a half-line chart at each; common vertex set `{1}`, `ncard = 1 = d`, so `SharesFacet`; chain of length 1 | holds | none |
| 2.2.1, same | `d = 2`, two triangles with one common vertex `v` (first Check) | common vertices `1 ≠ 2`, no `SharesFacet`, star of `v` not connected; near `v` the domain is a double cone, not the region above one graph, so no chart at `v` | hypothesis and conclusion both fail: consistent | none |
| 2.2.1, same | `d = 2`, two disjoint closed triangles (second Check) | each point lies in at most one cell, so `ReflTransGen` holds with the empty chain; domain disconnected, each corner has a chart | holds; "no global connectedness" is right | none |
| Consumer line for FiniteElementExteriorCalculus §3.1 | that section at this head | it applies §2.2.1 to get `HasConnectedStars`, then shows that matching on shared facets suffices for identical tangential pullbacks on common faces; its needs line cites §2.2 and §2.2.1 | the line says what the section does | none |

The rows of the previous review for statements this change does not touch stand as in the previous review, of `d3aa788`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2.1 | no other roadmap (its own §2.2; Tau Ceti `Set.IsLipschitzDomain`) | §2.2 defines the facet relation and connected stars; the declaration is at the pin | yes | the changed text adds no supplier citation; the new consumer line is not a need |

- Source locators checked against the text: 0 (the change adds or alters none; the sampled target 2.2.1 has no source locator and derives its statement from §2.2, with its route visible).
- Library declarations opened at the pin: `TauCeti.SimplicialMesh.SharesFacet` and `TauCeti.SimplicialMesh.HasConnectedStars` (`TauCeti/NumericalAnalysis/FiniteElement/Mesh.lean`), `Set.IsLipschitzDomain` (`TauCeti/Analysis/Sobolev/LipschitzDomain/Basic.lean`); no declaration `hasConnectedStars_of_isLipschitzDomain` at the pin, and the README no longer names one.
- Cross-roadmap citations resolved: 1 (FiniteElementExteriorCalculus §3.1, added by the same pull request, read at this head; its supplier list also names §2.2.1 for §3.1).
- Dependency check: `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` unchanged; 42 `sorry` warnings, no error, no other warning. `metadata.toml` has `core = true`. No file changed outside the pull request's own folders and its fingerprint record; no unit of this folder changes fingerprint. No layer removed, retitled or added against the README at the merge base.
- Pull request text read against this head: "Both supplier roadmaps list FEEC as a downstream consumer" now holds for this folder; "§2.2.1 — facet-connected stars for triangulations of Lipschitz domains", "Neither pin includes the connected-stars theorem" and "FEEC's References link to implementations at the later Tau Ceti revision" hold; no sentence contradicted, no change of this folder left unstated.
- Overlap check: read MixedAndNonconformingFiniteElements, EigenvalueApproximationAndAdaptiveFiniteElements, ParabolicAndSpectralGalerkinMethods as in the previous review; nothing shared, and the change adds no object. The other open pull request that touches this folder merges cleanly with this one.
- Filed text: none found.

Source independence: changed passages only: 2 passages compared (the shortened statement of 2.2.1 and the new consumer line) with 1 source (ErnGuermondQuasiInterp, as read in the previous review), none shared; largest share ErnGuermondII, 21 of 64 locators as counted earlier; the arrangement was not compared again (no layer added, removed or reordered).

Research link: Layers 1 and 5 are the stability and approximation results on which the analyses of mixed methods (Boffi–Brezzi–Fortin 2013), discontinuous Galerkin methods (Di Pietro–Ern 2012) and conforming elliptic approximation (Ern–Guermond 2021) rest; 2.2.1 is the path-of-cells fact Ern–Guermond's quasi-interpolation paper uses on Lipschitz polyhedra; README "Downstream consumers" and the text read.

Scope: mainstream mathematics — the roadmap's targets are those of Ern–Guermond, Finite Elements I–II (Springer, 2021) and Brenner–Scott (Springer, 2008), as the README cites them; the added 2.2.1 is used for Lipschitz polyhedra in Ern–Guermond's quasi-interpolation paper (ESAIM M2AN 51, 2017; arXiv copy read, venue not checked at the publisher).

## Filed text

Filed text: none found.

## Not verifiable

- The venue of the Ern–Guermond quasi-interpolation paper was not checked at the publisher's page (carried from the previous review; the change does not bear on it).

## Source issues

- none

## For the human reviewers

- none
