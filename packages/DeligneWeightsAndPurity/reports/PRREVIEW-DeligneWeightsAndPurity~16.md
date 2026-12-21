# Review of DeligneWeightsAndPurity (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `79dc593`: one sentence of `## Downstream consumers` in the README. The previous review's small correction is repaired: the sentence now names §§AL.3.10.14–AL.3.10.15 of AutomorphicLFunctionsAndLocalFactors, which are the unramified pure realization theorem and the tensor cohomological determinant, and both cite Layer DWP.7. No section, target, source or Lean declaration changes. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- C01 — repaired: "AutomorphicLFunctionsAndLocalFactors §§AL.3.10.14–AL.3.10.15 use DWP.7 for unramified pure realizations and tensor cohomological determinants." (README line 2913). The previous report had no finding (R), only this small correction.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §7.8 (Layer DWP.7), which §AL.3.10.15 cites for the root location of the pair factor | `ℙ¹` over `𝔽_q`, `ℱ = ℚ_ℓ` (`n=0`); `𝔾_m`, `ℚ_ℓ`; `𝔸¹`, `ℚ_ℓ(−1)` (`n=2`) | `ℙ¹`: `H⁰` eigenvalue 1 (w=0≤0), `H²` eigenvalue `q` (w=2≤2); `𝔾_m`: `H¹_c` eigenvalue 1 (w=0≤1, strict), `H²_c` `q` (2≤2); `𝔸¹`: `H²_c` eigenvalue `q²` (w=4≤4) | pass |
| §7.8 against WII Théorème (3.3.1) | hypotheses on each side | source: `f` of finite type over `ℤ`, `ℱ` mixed of weights `≤ n`, conclusion `≤ n+i`; README: separated, finite type over `ℤ[1/ℓ]`, same bound | pass |
| Changed sentence, line 2913: "§§AL.3.10.14–AL.3.10.15 use DWP.7" | prerequisites of the two sections at this head | AL.3.10.14 lists `DWP.0–DWP.1/DWP.5–DWP.7`; AL.3.10.15 lists `DWP.6.4/DWP.7.8`, and §7.8 is in Layer DWP.7: true for both | pass |
| Subjects named in the sentence | headings at this head | AL.3.10.14 "The unramified pure realization theorem"; AL.3.10.15 "Tensor cohomological determinant": match | pass |

The rows of the previous review for untouched statements stand as in the previous review, of `79dc593`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (not a `*Needs:*` line) | AutomorphicLFunctionsAndLocalFactors §AL.3.10.14 | yes, at this head | yes: the pure realization theorem, whose prerequisites name DWP.7 | a consumer note, no supplier edge |
| Downstream consumers (not a `*Needs:*` line) | AutomorphicLFunctionsAndLocalFactors §AL.3.10.15 | yes, at this head | yes: the tensor determinant, whose prerequisites name §§6.4 and 7.8 | a consumer note, no supplier edge |

- Source locators checked against the text: 1 (WII Théorème (3.3.1), WII line 2571: theorem number and hypotheses; the printed page was not re-read). Of the seeded sample only §7.8 bears on the changed sentence; the other 14 targets lie in untouched text.
- Library declarations opened: 0 (no Lean declaration or library citation is changed).
- Cross-roadmap citations resolved: 2 (the table above), against AutomorphicLFunctionsAndLocalFactors as this pull request leaves it. §AL.3.11 still uses §7.15 of DWP.7 for its acceptance suite; the sentence no longer mentions it and asserts nothing false by that.
- Record: 11 layers at the merge base and at the head, none removed or retitled; 0 headings and 0 Lean declarations changed against main.
- Dependency check: `depcheck: 66 roadmaps, 242 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 7bd439154ab7`.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/DeligneWeightsAndPurity/Suggested.lean`: 5 `sorry` warnings (lines 83, 97, 112, 155, 180), no error; the file is unchanged against main, so the `#check` comparison and the one-tactic probe were not repeated.
- Changes outside the folder: README files of roadmap folders that are this pull request's own, and its fingerprint-change record; nothing else.
- Pull request text: the title and the first bullet (whole-layer citations replaced by the specific results used) cover this folder's one-sentence change; no sentence of the description is contradicted by this folder at this head.
- Filed text: none found.

Overlap check: read LefschetzPencilsAndVanishingCycles, FourierDeligneTransform, EtaleDualityAndPerverseSheaves; nothing shared. The change moves no ownership; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 1 passage compared with 1 source (the changed sentence is a cross-roadmap pointer with no source wording; §7.8 beside WII (3.3.1): own words), none shared; arrangement not compared (no layer added, removed or reordered); largest share WII as on main.

Research link: the roadmap states Deligne's Weil I and Weil II (1974, 1980) with Laumon's Fourier-transform route; §7.15 is Weil II (3.3.9), which Lafforgue's function-field Langlands realization and its Rankin–Selberg determinants use. Rests on the README's references and the WII text read here.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are in P. Deligne, La conjecture de Weil II, Publ. Math. IHÉS 52 (1980), venue read from the cached text's running head and pagination (p. 207); the pull request's author is not an author of any source.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report could be made at this head, because the head conflicts with the branch it merges into; the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked.

## Source issues

- none

## For the human reviewers

- none
