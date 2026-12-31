# Review of GalerkinMethodsAndLagrangeFiniteElements (pull request #10629 at d3aa788)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `ece7efb`. The change adds one section, 2.2.1 (a simplicial mesh whose open domain is a Lipschitz domain has connected stars), and one line under the Tau Ceti supplier contracts; the statement, its route and both Checks were recomputed and hold, and the dependency check, the section check and the elaboration of `Suggested.lean` pass. Accepted, with one small correction (the declaration named in 2.2.1 is not in the pinned Tau Ceti) and one format note, neither blocking. Nothing new is left for a human to decide.

## C01 — The declaration that 2.2.1 says realizes the implication is not in the pinned Tau Ceti, and its name is written without its namespace

A reader who looks for `SimplicialMesh.hasConnectedStars_of_isLipschitzDomain` in the libraries this roadmap is pinned to, or in `Suggested.lean`, finds nothing, and cannot tell from the sentence "The theorem […] realizes this implication" (README line 326) whether the item is done at the pin. I opened both: the pinned Tau Ceti has `TauCeti.SimplicialMesh.HasConnectedStars` in `TauCeti/NumericalAnalysis/FiniteElement/Mesh.lean` and `Set.IsLipschitzDomain` in `TauCeti/Analysis/Sobolev/LipschitzDomain/Basic.lean`, but no file `ConnectedStars.lean` and no declaration of that name. At the commit the link names, the file exists and proves `TauCeti.SimplicialMesh.hasConnectedStars_of_isLipschitzDomain`, for `(M.domainOpens : Set _).IsLipschitzDomain E` with an arbitrary model space `E` of the charts.

The sentence is true of the linked commit, so nothing stated is false. The smallest change would be to write the full name `TauCeti.SimplicialMesh.hasConnectedStars_of_isLipschitzDomain` and to say in the same sentence that it is a declaration of Tau Ceti at the linked commit; or to state the fact in prose without the backticked name and move the name to an `*In Tau Ceti:*` line once the pin contains it.

## N01 — The list of downstream consumers does not name the roadmap that 2.2.1 was added for

FiniteElementExteriorCalculus §3.1 cites §2.2.1, but `## Downstream consumers` has no entry for it; one line there ("Finite element exterior calculus: the connected stars of 2.2.1 for facet assembly") would tell a reader of this roadmap who uses the section.

## Previous findings

- The previous review, of an earlier pull request on this folder at `67f03ca`, accepted with no finding, no small correction and no format note open; there is nothing to check for repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2.1 connected stars on a Lipschitz domain | `d = 1`, cells `[0,1]`, `[1,2]`, `x = 1` | domain `(0,2)`, frontier `{0,2}`, half-line charts exist; both cells contain `1` and share the vertex `1`: `SharesFacet` with `card = 1 = d` | holds | none |
| 2.2.1, same | `d = 2`, bowtie of 2.2 (two triangles, one common vertex `v`) | a line near `v` parallel to a direction inside the double cone meets it in two rays, any other in a segment of length `O(dist)`: no graph chart at `v`; star of `v` not facet-connected | hypothesis fails, conclusion fails: consistent; first Check true | none |
| 2.2.1, same | `d = 2`, two disjoint closed triangles | every frontier point has a chart (convex corner, opening `60°`); each point lies in at most one cell, chain of length `0` | holds; second Check true, domain disconnected | none |
| 2.2.1 route | crossing point `y ∈ Ω` in the relative interior of a facet `F` of `K`, inside a neighbourhood missing cells that omit `x` | `y` interior to the union, so a second cell `K'∋ y`; `K ∩ K'` is a common face containing a relative interior point of `F`, hence `= F`; `x ∈ K ∩ K' = F`; `d` common vertices | chain consists of cells containing `x`, consecutive ones sharing a facet | none |
| 2.2.1 against the pinned definitions | `Set.IsLipschitzDomain Ω E`: a chart at every frontier point, no boundedness, no connectedness; `HasConnectedStars` quantifies over all points `x` | route treats every point `x` of the closed mesh, interior ball or boundary chart; cells finite (`Fin numCells`), so the neighbourhood and the excluded faces are finitely many | statement and route match the definitions; "no global connectedness" is right | none |
| 2.2.1 stated at the pin (scratch) | `(M.domainOpens : Set (E d)).IsLipschitzDomain E' → M.HasConnectedStars` with the README's `SimplicialMesh` | elaborates with one extra import; needs the model space `E'` as a parameter; `simp` and `simp [HasConnectedStars]` do not close it | statable, not trivial | none |
| 2.2 neighbouring cells (cites connected stars; untouched) | bowtie with diameters `1`, `ε` | ratio `1/ε` with stars not connected; with 2.2.1 the hypothesis is automatic on a Lipschitz domain, and the bowtie is not one | no contradiction between 2.2 and 2.2.1 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2.1 | no other roadmap (its own §2.2; Tau Ceti `Set.IsLipschitzDomain`) | §2.2 defines `SharesFacet`, `HasConnectedStars`, `domainOpens`; the declaration is at the pin | yes | no cross-roadmap citation in the changed text |

- Source locators checked against the text: 0 in the README (the change adds none; 2.2.1 derives its statement from §2.2 and the route is visible). For the scope check one refereed text was read: Ern–Guermond, quasi-interpolation paper (arXiv 1505.06931v4), ErnGuermondQuasiInterp lines 99–100, 538–540 and 730–732.
- Library declarations opened at the pin: `Set.IsLipschitzDomain` (`TauCeti/Analysis/Sobolev/LipschitzDomain/Basic.lean`), `TauCeti.SimplicialMesh.HasConnectedStars` (`TauCeti/NumericalAnalysis/FiniteElement/Mesh.lean`); the linked file read at the linked commit.
- Cross-roadmap citations resolved: FiniteElementExteriorCalculus §3.1 (same pull request) cites §2.2.1 for exactly this implication; no id of this roadmap is dropped or renamed; no layer removed, retitled or added against the README at the merge base.
- Dependency check: `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` unchanged; 42 `sorry` warnings, no error, no other warning. `metadata.toml` has `core = true`. No file changed outside the pull request's own folders and its fingerprint record; no unit of this folder changes fingerprint.
- Pull request text read against the head: "§2.2.1 — facet-connected stars for triangulations of Lipschitz domains" and "No existing mathematical targets change" hold for this folder; no sentence contradicted.
- Overlap check: read MixedAndNonconformingFiniteElements, EigenvalueApproximationAndAdaptiveFiniteElements, ParabolicAndSpectralGalerkinMethods, and searched every roadmap on main and at the open heads for the object; nothing shared: connected stars appear elsewhere only as a hypothesis, and no other roadmap states the implication from a Lipschitz domain. The other open pull request that touches this folder merges cleanly with this one.
- Filed text: none found.
- Downstream use: FiniteElementExteriorCalculus §3.1 facet assembly on a Lipschitz domain, 3 clauses: mesh with `domainOpens` Lipschitz → §2.2 and `Set.IsLipschitzDomain`; connected stars → §2.2.1; chain through facets containing the point → `HasConnectedStars` of §2.2.

Source independence: changed passages only: 3 passages compared (the statement, the route and the Checks of 2.2.1) with 1 source (ErnGuermondQuasiInterp), none shared: the source asserts the path of cells in two sentences inside proofs and gives no argument, and the route here is the roadmap's own; largest share ErnGuermondII, 21 of 64 locators as counted in the previous review; the arrangement was not compared again (no layer added, removed or reordered).

Research link: Layers 1 and 5 are the stability and approximation results on which the analyses of mixed methods (Boffi–Brezzi–Fortin 2013), discontinuous Galerkin methods (Di Pietro–Ern 2012) and conforming elliptic approximation (Ern–Guermond 2021) rest; 2.2.1 is the path-of-cells fact Ern–Guermond's quasi-interpolation paper uses on Lipschitz polyhedra; README "Downstream consumers" and the text read.

Scope: mainstream mathematics — the roadmap's targets are those of Ern–Guermond, Finite Elements I–II (Springer, 2021) and Brenner–Scott (Springer, 2008), as the README cites them; the added 2.2.1 is used for Lipschitz polyhedra in Ern–Guermond's quasi-interpolation paper (ESAIM M2AN 51, 2017; arXiv copy read, venue not checked at the publisher).

## Not verifiable

- The venue of the Ern–Guermond quasi-interpolation paper was not checked at the publisher's page; the arXiv version 4 was read.
- Whether the linked Tau Ceti file is free of `sorry` at the linked commit was read from the source of the one theorem and its two supporting statements, not built.

## Source issues

- none

## For the human reviewers

- none
