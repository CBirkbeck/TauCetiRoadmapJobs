# Review of NonpositiveCurvatureAndDiscreteGroupsDictionary (pull request #8513 at 4c26f82)
**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of the 14 lines changed since `e035924` and of the pull request's title and description. The change re-points the citation of the spectral radius formula from RealSemisimpleLieGroups §5.8 to §5.9 in the six places that cite it, which is where that section stands at this head now that main's §5.8 is quaternionic hyperbolic space, and replaces the import of a Tau Ceti module that no longer exists by the module that now holds the Busemann function; both are right, and there is no finding. One small correction (a file path in the supplier contracts that the pin no longer has) and no format note; nothing is left for a human to decide.

## C01 — The supplier contract "From Tau Ceti" still locates the Busemann declarations in `Topology/MetricSpace/Busemann.lean`, a file the pinned Tau Ceti no longer has

A reader who follows the pointer after `TauCeti.lipschitzWith_busemann` in "From Tau Ceti" (README line 1727) finds no such file. At the pin `TauCeti.busemann`, `TauCeti.tendsto_busemannApprox` and `TauCeti.lipschitzWith_busemann` are declared in `TauCeti/Topology/MetricSpace/Busemann/Basic.lean`, beside `Busemann/CalibratedLine.lean` and `Busemann/Exhaustion.lean`; this head's `Suggested.lean` was changed to import `TauCeti.Topology.MetricSpace.Busemann.Basic` for that reason, and the README was not changed with it. Writing `Topology/MetricSpace/Busemann/Basic.lean` there makes the two agree. The three declaration names are right as they stand.

## Deferred findings

- D01 — resolved: HyperkahlerAndQuaternionKahlerGeometryDictionary is on main with RealSemisimpleLieGroups §5.8; this head's addition is §5.9 and every citation here follows it.

## Previous findings

The previous report had no finding (R); its small correction is accounted for here.

- C01 — repaired: the description now reads "HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774) merged first and added §5.8 to RealSemisimpleLieGroups (quaternionic hyperbolic space), so the section added here is §5.9 and this roadmap cites it by that number."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions witness for `λ ≠ μ` (cites §5.9, changed) | `g = [[2, 1], [0, 1/2]]` | eigenvalues `2, 1/2`, so `λ(g) = diag(log 2, −log 2)`; `tr(gᵀg) = 4 + 1 + 1/4 = 21/4`, `σ² = (21/4 + √(377/16))/2 ≈ 5.052`, `σ ≈ 2.248 ≠ 2` | holds | none |
| 3.2, `ℝ₊λ(γ) ⊆ L_Γ` from `λ(γ) = lim μ(γⁿ)/n` (cites §5.9, changed) | `u = [[1, 1], [0, 1]]`; `g` above; `γ = 1` | `uⁿ`: `σ₁σ₂ = 1`, `σ₁² + σ₂² = n² + 2`, `σ₁ = (n + √(n² + 4))/2`, `log σ₁ / n → 0 = λ(u)`; `gⁿ` has corner `(2/3)(2ⁿ − 2⁻ⁿ)`, Frobenius norm `≈ 2ⁿ√13/3`, limit `log 2`; `γ = 1`: ray is `{0} ⊆ L_Γ` | holds; §5.9 states the limit for every `g ∈ G` with a `CartanInvolution` datum, which covers the use | none |
| `exists_forall_busemann_eq_add` (import changed) | `X = ℝ`, `c(t) = t`, `c'(t) = t + 1`; opposite rays `c'(t) = −t` | `busemann c x = x`, `busemann c' x = x − 1`, `a = −1`; opposite rays: `dist = 2t` unbounded, hypothesis fails, and `x` against `−x` differ by no constant | holds; elaborated type unchanged against the new module | none |

The rows for untouched statements stand as in the previous review, of `e035924`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | HigherTeichmullerTheoryDictionary §3.2 | yes | yes | Cartan projection and its bound; unchanged |
| 3.2 | RealSemisimpleLieGroups §2.6 | yes | yes | Jordan decomposition and projection, connected `G` with semisimple Lie algebra |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes | yes | vector-valued distance `d_𝔞` |
| 3.2 | RealSemisimpleLieGroups §5.6 | yes | yes | quotients by discrete subgroups |
| 3.2 | RealSemisimpleLieGroups §5.9 | yes | yes | `d_𝔞(o, gⁿ·o)/n → λ(g)` for every `g`; heading "5.9 The Jordan projection as asymptotic displacement" at this head |

- Supplier ids at this head and on main: RealSemisimpleLieGroups `### 5.8 Quaternionic hyperbolic space` is on main and at this head; `### 2.6` and `### 5.9` are this pull request's additions, each at the end of its layer; no citation of §5.8 for the spectral radius formula remains in the folder (the one remaining "5.8" is EK24, Definition 5.8, in 5.3).
- Library declarations opened at the pin: `TauCeti.busemann`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann` in `TauCeti/Topology/MetricSpace/Busemann/Basic.lean`; `TauCeti/Topology/MetricSpace/Busemann.lean` is absent (C01). The pinned Tau Ceti's new Busemann files (`CalibratedLine`, `Exhaustion`) state nothing about asymptotic rays in CAT(0) spaces, and nothing at the pin declares a Chabauty topology, conjugate limits or confinement: no target is already proved.
- Elaboration: `Suggested.lean` gives three `sorry` warnings (lines 61, 104, 119) and nothing else. No `set_option`, no sorry'd data.
- Automatic checks: dependency check `depcheck: 158 roadmaps, 1111 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 4ced384b1b9b`; no supplier gap; no unit of the folder changes fingerprint. HigherTeichmullerTheoryDictionary, GromovHyperbolicGroups, LatticesInLieGroups, CATZeroSpacesPartII and CoarseGeometryOfGroupsDictionary are now on main.
- Changes outside the folder against main: only `TauCetiRoadmap/RealSemisimpleLieGroups/` (README 96 lines added, `Suggested.lean` 24 added and 2 changed), the pull request's own supplier folder, which has a review of its own.
- The pull request's text: title, summary block and prose read against this head; the sentences on §2.6, §5.9 and the merged §5.8 agree with the files; nothing to correct.
- Filed text: one section compared (the limit cone, board issue 41465, whose Jordan projection the filed text plans in RealSemisimpleLieGroups); departures: none.
- `metadata.toml`: `topic = "math.GR"`, `core = true`, unchanged.

Overlap check: unchanged from the previous review (read GeometricallyFiniteKleinianGroups, CATZeroSpacesPartII, HigherTeichmullerTheoryDictionary, GromovHyperbolicGroups, CoarseGeometryOfGroupsDictionary, RealSemisimpleLieGroups, BallQuotientsAndComplexHyperbolicLattices); the change adds no object, and the shared id RealSemisimpleLieGroups §5.8 is settled (D01).

Source independence: changed passages only; the six changed README lines alter a section number and nothing else, so no new wording was there to compare (0 passages, 0 sources); no layer added, removed or reordered, so the arrangement was not compared again (earlier review: largest share Dav08, 15 of 102 locators, independent).

Research link: from the README's Downstream consumers and the sources read. Layers 1–2 are the vocabulary of Khalil (2026, exponential mixing for geometrically finite rank-one quotients); Layer 3 that of Lutsko–Weich–Wolf (2026) and Tsouvalas (2026); Layer 4 that of Fraczyk–Gelander (2023); Layers 5–7 that of Evra–Kaufman (2024), Osajda–Przytycki (2025) and Stadler (2024).

Scope: mainstream mathematics — Roblin, Mém. SMF 95 (2003); Sullivan, Publ. IHÉS 50 (1979); Kleiner–Leeb, Publ. IHÉS 86 (1997) (venues read from the Numdam copies); Fraczyk–Gelander, Ann. of Math. 197 (2023), Khalil, JAMS 39 (2026), Davis, Princeton UP (2008) (as the filed DOIs and the texts' own headers give). No cited author is the pull request's author.

## Not verifiable

- Qui02, §II.2.5, at the changed bullet of 3.2: the locator did not change and was not opened again in this round; it stands as checked in the earlier reviews.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder flagged `TauCetiRoadmap/RealSemisimpleLieGroups/README.md` and `Suggested.lean` because the module docstring of that `Suggested.lean` was edited to list the new §2.6 theorem and the §5.9 headline; that folder is the pull request's own supplier folder with a review of its own, so for this folder it is no outside change.

## Source issues

- none

## For the human reviewers

- none
