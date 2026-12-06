# Review of SphericalNonAbelianYangMillsGap (pull request #3912 at 121ffd6)

**Verdict:** rejected

**Summary.** Rejected: the roadmap's headline is a proof of a strictly positive mass gap for quantum Yang–Mills theory on `ℝ⁴`, which is the open problem its own first reference poses, and no published source is cited for any step of it. No target defines its objects or states hypotheses, so no statement can be checked; one stated geometric fact is false; the folder has no `Suggested.lean`; and the pull request edits a file outside the folder. There are six findings, two small corrections and one format note; the scope and the status of the external repository the text rests on are left to the human reviewers.

## R01 (P1) — The headline theorem (Layer 4, items 1 and 2) is the open Yang–Mills existence and mass-gap problem, and nothing cited proves it

An implementer is asked to prove, as a routine target, "a strictly positive unified mass gap `Δ > 0`" for non-abelian Yang–Mills on continuous `ℝ⁴` (README line 35) and to package it against the Wightman axioms (line 36). That is the statement of the problem described in the first entry of the References (Jaffe–Witten, a problem description, not a proof). The other two references are a 1939 monograph on orthogonal polynomials and Perelman's Ricci-flow papers on three-manifolds; the README attaches no locator to any of the three, and no target cites any of them. The only support named is a personal code repository (the Provenance paragraph, line 57), which is not a published or refereed source. A roadmap states results that sources prove, with locators; here there is no such source for the result the roadmap exists for, and adding hypotheses or locators cannot supply one. This is why the verdict is a rejection, not a request for changes. A roadmap in this area that could be accepted would plan published constructive results (for instance lattice gauge theory in finite volume, or two-dimensional Yang–Mills), each with its source and locator.

## R02 (P1) — No target defines its objects or states hypotheses, so no statement in Layers 1–4 determines a mathematical claim

A reader cannot tell what is to be proved. The following terms carry every statement and are neither defined in the README nor standard: "spherical Hilbert carrier", "admissible positions" `N_P`, "elementary non-abelian relation", "shell-surgery lower bound", "shell defect" `σ_R`, "Szegő asymptotic floor from 4 to ∞", "the Gaussian term", "non-abelian commutator floor", and `𝕃¹` in `𝕃¹ × ℝ³ = ℝ⁴`. Layer 3 item 3, "Prove `σ_R = 0` on the outer spherical shell" (line 31), is typical: `σ_R` has no definition, no domain and no dependence on the gauge field, so any value is consistent with the text. The Yang–Mills object itself (a measure on connections, a Hamiltonian, a transfer operator, the Hilbert space whose spectrum `Δ` bounds) is never named. The smallest repair of each item would be a definition with source and target, the exact hypotheses, and a locator; for the items that feed Layer 4 that is not available (R01).

## R03 (P2) — A sphere of radius `N` does not have geodesic curvature `2/N`

The Summary (line 3), the Conventions (line 14) and Layer 1 item 1 (line 19) state "geodesic curvature `2/N → 0`" and ask for it to be proved. On a round sphere of radius `N` a geodesic (great circle) has geodesic curvature `0`; as a curve in the ambient Euclidean space it has curvature `1/N`; the sectional curvature is `1/N²`; and the sum of principal curvatures of the 3-sphere of radius `N` in `ℝ⁴`, the ambient space the text fixes, is `3/N` (`2/N` is that sum for the 2-sphere in `ℝ³`). None of the four equals `2/N` in the stated setting. Say which curvature is meant and give its value for `S³(N) ⊂ ℝ⁴`.

## R04 (P2) — The folder has no `Suggested.lean`, and the two Lean names the README gives are declared nowhere

A roadmap's acceptance test is its `Suggested.lean`: the headline theorems stated against the pinned libraries, or a module docstring saying which are not statable and what each lacks. The folder holds only `README.md` and `metadata.toml`, so there is nothing to elaborate. Layer 4 gives `total_unified_gap_master_bridge` and `YM_mass_gap_wightman` in code font (lines 35–36); a backticked name of the roadmap's own is a claim that the file declares it, and no such declaration exists in the folder, on main or in the pinned libraries. Add the file; if neither headline is statable at the pins, its docstring says so and names the missing carriers, and the two names move out of code font.

## R05 (P2) — The pull request edits the repository's top-level `README.md`

The diff against the base adds one line to the roadmap list in the top-level `README.md` (the entry for this roadmap, after "Spectral steepest descent …"). That list is regenerated after merge and is not edited by a roadmap pull request; the hand edit will conflict with the regeneration and with every other open pull request near that line. Drop the change so that the pull request touches only `TauCetiRoadmap/SphericalNonAbelianYangMillsGap/`.

## R06 (P2) — The supplier contracts cite no sections, and two of the three name things the supplier does not state

An implementer following the contracts finds nothing to import. `QuantumFoundations` is cited for "self-adjoint operator spectral-gap definitions, quadratic-form lower bounds" (line 47): its README on main does not contain the phrase "spectral gap" at all, and its Hilbert tensor product (§6.1) is itself consumed from VonNeumannAlgebras V2. `RelativisticQuantumFieldTheory` is cited for a "Euclidean-to-Wightman spectral-condition interface for the mass-gap statement" (line 50): its Layer 7 states Euclidean axioms and reconstruction for scalar correlation data (§7.1, §7.5), with nothing for gauge fields, and its only mass-gap statement (§8, the scattering layer) imposes the gap as a hypothesis. Only the third citation resolves: `YangMillsConnectionsAndCaloricGauge` Layer 1 does fix a compact matrix group with an `Ad(G)`-invariant inner product. Beyond these, the clause every headline needs, a quantum Yang–Mills theory on `ℝ⁴` (measure or Hamiltonian) for a compact group, has no provider: no layer here constructs it, no supplier states it, and nothing at the pins has it. Each contract needs the supplier's section and what is assumed of it; the missing object needs an owner.

## C01 — The pull request description is garbled and omits the change outside the folder

Several sentences of the description have lost their formulas and no longer parse, for example "formulated on a closed sphere of radius $ ( \to \infty$ without attaining $\infty$, geodesic curvature /N \to 0$) with $ admissible positions". The description also does not say that the pull request edits the top-level `README.md` (R05), and it says the roadmap has connections to three roadmaps without saying that it adds no `Suggested.lean`. Rewrite the formulas in plain Unicode and state both facts.

## C02 — The Check of Layer 4 uses `N` for two different things and tests a case the Conventions exclude

In "for `SU(N)` (`N ≥ 2`) the unified gap remains strictly positive as `N → ∞`" (line 37), `N` is the rank of the gauge group, while the Conventions fix `N` as the radius of the sphere; the two limits are different statements and the text does not say which is meant. The same Check speaks of "the abelian `U(1)` limit", but `U(1)` is not a limit of the groups `SU(N)`, and the Conventions require `G` non-abelian, so the case lies outside the roadmap's standing hypotheses. Use two letters, and state the `U(1)` case as a separate non-example with its own hypotheses.

## N01 — Formulas use `$…$` delimiters, and the Provenance paragraph is process narrative

Mathematics in a roadmap README is written in Unicode with code spans, not LaTeX delimiters (every paragraph of the Summary, Conventions and layers uses `$…$`). The Provenance section describes how the text came about and points at a repository rather than at a source with a locator; a README is timeless and cites sources in References.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions / 1.1: "geodesic curvature `2/N`" | `S³(N) ⊂ ℝ⁴`; `S²(N) ⊂ ℝ³`; `N = 1` | Great circle: geodesic curvature 0, ambient curvature `1/N`; sectional `1/N²`; trace of second form `3/N` for `S³`, `2/N` for `S²`. Text: `2/N`. | False as stated | R03 |
| 4.1 unified mass gap `Δ > 0` | `G = SU(2)` on `ℝ⁴` | README gives no Hilbert space, operator or measure; `Δ` has no definition to evaluate. Reference 1 is a problem description. | Unsupported | R01, R02 |
| 4.2 Wightman interface | Supplier RQFT §4.1, §7.1, §7.5, §8 | Supplier: scalar correlation data; gap is a hypothesis in §8. README: gauge-field mass-gap interface. | No provider | R06 |
| 4.3 Check | `G = U(1)`; `N` = radius vs rank | Conventions: `G` non-abelian, `N` = radius. Check: `U(1)`, `N` = rank of `SU(N)`. | Inconsistent with Conventions | C02 |
| 3.3 `σ_R = 0` | any assignment of `σ_R` | No definition of `σ_R` in the README or references; statement holds or fails for any chosen meaning. | Undetermined | R02 |
| 3.2 Szegő floor "from 4 to ∞" | — | No inequality, sequence or function stated; reference 2 cited without locator. | Undetermined | R02 |
| Supplier: QuantumFoundations | search of its README on main | "spectral gap": 0 occurrences; tensor product at §6.1, consumed from VonNeumannAlgebras V2. | Citation does not resolve | R06 |
| Supplier: YangMillsConnectionsAndCaloricGauge | its Conventions and Layer 1 | Compact closed subgroup of a unitary group, `Ad(G)`-invariant inner product: present. Abelian groups (`U(1)`) admitted there. | Resolves | none |

- Downstream use: "for compact non-abelian `G`, the quantum Yang–Mills Hamiltonian on `ℝ⁴` has spectrum in `{0} ∪ [Δ, ∞)` with `Δ > 0`" (taken from Layer 4 item 1 and the Summary), 4 clauses: compact `G` with invariant inner product → YangMillsConnectionsAndCaloricGauge Layer 1; quantum Yang–Mills theory on `ℝ⁴` → no provider; its Hamiltonian and spectrum → no provider; `Δ > 0` → no source (R01, R06).
- Source locators checked against the text: 0 (the README has none; the worker's sample found no target with a locator).
- Library declarations opened: 0 (the README names no library declaration; the two backticked names were searched for in the roadmaps on main, the open heads and the pinned libraries and found in none of them as declarations).
- Cross-roadmap citations resolved: 3 roadmaps, all on main; 1 of 3 contracts matches what the supplier states.
- Dependency check: `depcheck: 51 roadmaps, 250 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: not run, there is no `Suggested.lean`; the one-tactic probe and the `#check` comparison had nothing to act on.
- Duplication: no roadmap on main or at an open head states a Yang–Mills mass gap (search for "mass gap" finds only RelativisticQuantumFieldTheory §8 and NoncompactQuantumSymmetry, both in other senses).
- Overlap check: read DimensionalStability3Plus1 (open; orbital and quantum stability in `d` dimensions), RelativisticQuantumFieldTheory, YangMillsConnectionsAndCaloricGauge; nothing shared.
- Source independence: 0 passages compared with 0 sources (the README has no locator and quotes no source); largest share: none, 0 of 0 locators; contents comparison not applicable. The three references were not opened.
- Research link: none found. The README's first reference (Jaffe–Witten 2000) poses the headline as an open problem; no published result is cited that states, uses or leads to the roadmap's targets. Rests on the README alone.

## Not verifiable

- The three references (Jaffe–Witten 2000; Szegő 1939; Perelman 2002, 2003): not fetched, because the README attaches no locator and no statement to any of them.
- The external repositories named in the Provenance paragraph: not opened; a code repository is not a source for a roadmap statement, and what its theorems state was not examined.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: the headline (README lines 35–36) is a proof of the Yang–Mills mass gap on `ℝ⁴`; no refereed source states it, and the only support cited is the author's own repository (line 57).
- Licence: the Lean names in Layer 4 and the file list in the Provenance paragraph come from an external repository (`naype888-cloud/YM-By-Perelmans-surgery-method`); its licence was not read.
- Not tested: no source has any share of locators (there are none), so wording and arrangement were compared with nothing.
