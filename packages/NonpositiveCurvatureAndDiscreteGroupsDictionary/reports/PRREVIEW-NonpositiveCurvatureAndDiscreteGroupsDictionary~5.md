# Review of NonpositiveCurvatureAndDiscreteGroupsDictionary (pull request #8513 at 9309b7a)
**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of the 2 lines changed since `4c26f82` and of the pull request's title and description. The one changed line gives the file of the Busemann declarations in the supplier contracts as `Topology/MetricSpace/Busemann/Basic.lean`, which is where the pinned Tau Ceti has them, and the title and description agree with this head; there is no finding. One small correction (two sentences that describe RealSemisimpleLieGroups §2.6 as it stood before this head dropped connectedness from its Jordan decomposition) and no format note; nothing is left for a human to decide.

## C01 — Two sentences still say that RealSemisimpleLieGroups §2.6 states the Jordan decomposition for connected groups, which is how that section read before this head

In "Scope and ownership" (README line 1665) the text says of the Jordan decomposition and projection that "The first is stated there for connected Lie groups with semisimple Lie algebra and any centre", and the contract "From TauCetiRoadmap.RealSemisimpleLieGroups" (line 1773) opens its account of §2.6 with "for a connected Lie group `G`". At this head §2.6 begins "Let `G` be a Lie group with semisimple Lie algebra", proves the decomposition `g = g_e g_h g_u` with no connectedness hypothesis (its `existsUnique_jordanDecomposition` lost `[ConnectedSpace G]`), and asks for connectedness only where it defines the Jordan projection. Nothing stated here becomes false: 3.1 and 3.2 use the projection, for `G` connected, and that case is covered. But a reader takes connectedness for a hypothesis of the supplier's decomposition, and the pull request's description says the opposite. Would it suit to write, in both places, that the decomposition is stated for every Lie group with semisimple Lie algebra and any centre, and the Jordan projection for the connected ones?

## Previous findings

The previous report had no finding (R); its small correction is accounted for here.

- C01 — repaired: "From Tau Ceti" now reads "`TauCeti.lipschitzWith_busemann` (`Topology/MetricSpace/Busemann/Basic.lean`), with the sign of the Conventions"; the pinned Tau Ceti declares the three names in that file.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `exists_forall_busemann_eq_add` (its three library inputs are what the changed line locates) | `X = ℝ²`, `c(t) = (t, 0)`, `c'(t) = (t + 2, 1)`; `c'(t) = (−t, 0)` | `dist(c t, c' t) = √5`; `busemann c (x, y) = lim (t − √((t − x)² + y²)) = x`, `busemann c' = x − 2`, `a = −2`; opposite rays: `dist = 2t`, hypothesis fails, `x` against `−x` | holds | none |
| 3.1 and 3.2, Jordan projection of RealSemisimpleLieGroups §2.6 (supplier text changed at this head) | `g = [[2, 1], [0, 1/2]]` and `−g` in `SL₂(ℝ)`; `diag(1, −1)` in the two-component group `{det = ±1}` | `g`: eigenvectors `(1, 0)`, `(2, −3)`, so `g = g_h`, `λ = diag(log 2, −log 2)`; `−g`: `g_e = −1`, same `g_h`, same `λ`, as `Ad(−g) = Ad(g)`; `diag(1, −1)`: `Ad` has eigenvalues `1, −1, −1`, elliptic, decomposition `(g, 1, 1)` | holds; uses here are for connected `G`, where §2.6 still defines `λ` | none |

The rows for untouched statements stand as in the previous review, of `4c26f82`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | RealSemisimpleLieGroups §2.6 | yes | yes | decomposition now for every `G` with semisimple Lie algebra; projection for connected `G`, which is the case used |
| 3.2 | RealSemisimpleLieGroups §2.6 | yes | yes | as above |
| 3.2 | RealSemisimpleLieGroups §5.9 | yes | yes | unchanged in the README; `G` connected with a `CartanInvolution` datum |

- Library declarations opened at the pin: `TauCeti.busemann`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann`, all in `TauCeti/Topology/MetricSpace/Busemann/Basic.lean`; the definition is `⨆ t, (t − dist (γ t) x)`, the sign the Conventions state.
- Cross-roadmap citations resolved: RealSemisimpleLieGroups §§2.6 and 5.9 at this head (the two sections the pull request adds), read after the supplier's change since `4c26f82` (8 README lines, 11 Lean lines).
- Elaboration: `Suggested.lean` gives three `sorry` warnings (lines 61, 104, 119) and nothing else; the file did not change.
- Automatic checks: dependency check `depcheck: 159 roadmaps, 1120 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 4ced384b1b9b`; no supplier gap; no unit of the folder changes fingerprint.
- Changes outside the folder against main: only `TauCetiRoadmap/RealSemisimpleLieGroups/` (README 96 lines added, `Suggested.lean` 25 lines), the pull request's own supplier folder, which has a review of its own.
- The pull request's text: the title, the summary block and every sentence of the prose were read against this head. The sentences on the Jordan decomposition ("connected or not and with any centre"), on the projection for connected groups, on the reason the §5.9 headline is not statable (no `KAK` decomposition with a chamber-valued middle factor), on the four headline groups, on the six Lean declarations and on the supplier additions agree with the files; nothing to correct.
- Filed text: 0 sections compared (the changed line is a file path in the supplier contracts and carries no filed statement); departures: none.
- `metadata.toml`: `topic = "math.GR"`, `core = true`, unchanged.

Overlap check: unchanged from the previous review (read GeometricallyFiniteKleinianGroups, CATZeroSpacesPartII, HigherTeichmullerTheoryDictionary, GromovHyperbolicGroups, CoarseGeometryOfGroupsDictionary, RealSemisimpleLieGroups, BallQuotientsAndComplexHyperbolicLattices); the change adds no object; nothing shared.

Source independence: changed passages only; the one changed README line alters a file path and nothing else, so no new wording was there to compare (0 passages, 0 sources); no layer added, removed or reordered, so the arrangement was not compared again (earlier review: largest share Dav08, 15 of 102 locators, independent).

Research link: from the README's Downstream consumers and the sources read. Layers 1–2 are the vocabulary of Khalil (2026, exponential mixing for geometrically finite rank-one quotients); Layer 3 that of Lutsko–Weich–Wolf (2026) and Tsouvalas (2026); Layer 4 that of Fraczyk–Gelander (2023); Layers 5–7 that of Evra–Kaufman (2024), Osajda–Przytycki (2025) and Stadler (2024).

Scope: mainstream mathematics — Roblin, Mém. SMF 95 (2003); Sullivan, Publ. IHÉS 50 (1979); Kleiner–Leeb, Publ. IHÉS 86 (1997) (venues read from the Numdam copies); Fraczyk–Gelander, Ann. of Math. 197 (2023), Khalil, JAMS 39 (2026), Davis, Princeton UP (2008) (as the filed DOIs and the texts' own headers give). No cited author is the pull request's author.

## Not verifiable

- none in the changed passage; no source locator changed, so none was opened again in this round.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder flagged `TauCetiRoadmap/RealSemisimpleLieGroups/README.md` and `Suggested.lean` because that `Suggested.lean` changes existing lines (its module docstring, and the hypotheses of the §2.6 theorem); that folder is the pull request's own supplier folder with a review of its own, so for this folder it is no outside change.

## Source issues

- none

## For the human reviewers

- none
