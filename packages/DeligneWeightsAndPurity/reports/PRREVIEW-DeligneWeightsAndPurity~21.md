# Review of DeligneWeightsAndPurity (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the previous review of `26b4db1` (0 lines), and this round reads the pull request's title and description against the head. The folder's whole change against main is one sentence of `## Downstream consumers`, which now names §§AL.3.10.14–AL.3.10.15 of AutomorphicLFunctionsAndLocalFactors; both sections exist at this head and cite Layer DWP.7. The title and the description's first bullet cover that change, and no sentence of the description is contradicted by this folder. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- (none) — the previous report, of `26b4db1`, had no finding, small correction or format note to carry. The passage it read stands: "AutomorphicLFunctionsAndLocalFactors §§AL.3.10.14–AL.3.10.15 use DWP.7 for unramified pure realizations and tensor cohomological determinants." (README line 2913).

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §7.8 (Layer DWP.7), cited by §AL.3.10.15 as DWP.7.8: `R^i f_!` of weights `≤ n` has weights `≤ n+i` | `ℙ¹/𝔽_q`, `ℚ_ℓ` (`n=0`); `𝔾_m` with a nontrivial Kummer sheaf (`n=0`); `𝔸¹`, `ℚ_ℓ`; `Spec 𝔽_q`, `ℚ_ℓ(−1)` (`n=2`) | `ℙ¹`: `H⁰` 1 (0≤0), `H²` `q` (2≤2); Kummer: `H¹_c` a Gauss sum, modulus `q^{1/2}` (1≤1), `H²_c=0`; `𝔸¹`: `H²_c` `q` (2≤2); point: `H⁰` `q` (2≤2) | pass |
| §7.8 against WII Théorème (3.3.1) | hypotheses on each side | source (WII line 2571): `f` of schemes of finite type over `ℤ`, sheaf mixed of weights `≤ n`, bound `n+i`; README: separated, finite type over `ℤ[1/ℓ]`, same bound | pass |
| §6.4 with §7.8 as §AL.3.10.15 uses them: `H¹` roots at `\|z\| = q^{-1/2}` | `V` pure of weight 0 on a smooth projective curve | §6.4 gives `H^i` of weight exactly `0+i`: `H¹` eigenvalues `\|α\| = q^{1/2}`, so `1−zα=0` at `\|z\|=q^{-1/2}`; `H²` of the constant line `q`, factor `1−qz` | pass |
| README line 2913: "§§AL.3.10.14–AL.3.10.15 use DWP.7" | prerequisites of the two sections at this head | AL.3.10.14 lists `DWP.0–DWP.1/DWP.5–DWP.7`; AL.3.10.15 lists `DWP.6.4/DWP.7.8`; §7.8 at README line 1797 inside Layer DWP.7 (heading line 1695), §6.4 at line 1667 | pass |
| Subjects named in that sentence | headings of AutomorphicLFunctionsAndLocalFactors at this head (lines 2107, 2113) | "The unramified pure realization theorem"; "Tensor cohomological determinant": match | pass |

The rows for untouched statements stand as in the previous review, of `26b4db1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (not a `*Needs:*` line) | AutomorphicLFunctionsAndLocalFactors §AL.3.10.14 | yes, at this head | yes: the pure realization theorem, whose prerequisites name DWP.7 | a consumer note, no supplier edge |
| Downstream consumers (not a `*Needs:*` line) | AutomorphicLFunctionsAndLocalFactors §AL.3.10.15 | yes, at this head | yes: the tensor determinant, whose prerequisites name §§6.4 and 7.8 | a consumer note, no supplier edge |

- Source locators checked against the text: 1 (WII Théorème (3.3.1), WII line 2571: number and hypotheses). The 15 targets of the seeded sample all lie in text that neither changed since `26b4db1` nor is the pull request's; none was re-read.
- Library declarations opened: 0 (no Lean declaration or library citation is changed; `Suggested.lean` is main's).
- Cross-roadmap citations resolved: 2 (the table above), against AutomorphicLFunctionsAndLocalFactors as this pull request leaves it.
- Record: 11 layers at the merge base and at the head (DWP.0–DWP.10), none removed, retitled or added; 0 headings and 0 Lean declarations changed against main. `metadata.toml` has `core = true`.
- Dependency check: `depcheck: 157 roadmaps, 882 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/DeligneWeightsAndPurity/Suggested.lean`: 5 `sorry` warnings (lines 83, 97, 112, 155, 180), no error; the file is unchanged against main, so the `#check` comparison and the one-tactic probe were not repeated.
- Changes outside the folder: 34 README files, all in roadmap folders that are this pull request's own, and its fingerprint-change record (36 files with this folder's README); nothing else.
- Pull request text: the title and the first bullet (whole-layer citations of AL.0–AL.5 narrowed to the sections used) describe this folder's one-sentence change (`§AL.3` became `§§AL.3.10.14–AL.3.10.15`); the description states no removal, renumbering, Lean change or supplier change for this folder, and there is none. Read against the head for the last four commits of the branch: §3.17a of ModularityAndLanglandsExtensions is cited as the description says (LevelOneAutomorphicFormsForClassicalGroups now lists it beside §3.4); ModularSymbolsPadicLFunctions names §§AL.5.2.2 and AL.5.4.1; TwistedAutomorphicDescents records §§AL.4.2.5–AL.4.2.6 and the tempered regularity of §AL.3.3.11 as supplied. The two other open pull requests that change this roadmap's folder merge cleanly with this head, so no order is owed.
- Filed text: none found.

Overlap check: read LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheaves, WeightsInEtaleCohomology; nothing shared. The change moves no ownership; no open pull request drops an id this roadmap cites, and this pull request drops none of its ids.

Source independence: changed passages only; 1 passage compared with 1 source (the changed sentence is a cross-roadmap pointer with no source wording; §7.8 beside WII (3.3.1): own words), none shared; arrangement not compared (no layer added, removed or reordered); largest share WII as on main.

Research link: the roadmap states Deligne's Weil I and Weil II (1974, 1980) with Laumon's Fourier-transform route; §7.15 is Weil II (3.3.9), which Lafforgue's function-field Langlands realization and its Rankin–Selberg determinants use. Rests on the README's references and the WII text read here.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are in P. Deligne, La conjecture de Weil II, Publ. Math. IHÉS 52 (1980), venue read from the cached text's running head and pagination (p. 207); the pull request's author is not an author of any source.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report could be made at this head; the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked. The record has no entry that names this folder.
- The description's sentences about other roadmap folders beyond those read above (the matrix-block identity of AutomorphicLFunctionsAndLocalFactorsPartII §7.1, the Fourier suppliers, the merge-order paragraphs about other pull requests) are for the reviews of those folders; they were not checked here.

## Source issues

- none

## For the human reviewers

- none
