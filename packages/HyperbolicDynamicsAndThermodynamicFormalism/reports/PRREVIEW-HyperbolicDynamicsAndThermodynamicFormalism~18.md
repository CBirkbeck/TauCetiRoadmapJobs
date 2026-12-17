# Review of HyperbolicDynamicsAndThermodynamicFormalism (pull request #6795 at b2327a2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `344a196`, and a first reading of the title and description as they now stand. The one changed line adds the openness lemma for the domain of the geodesic flow to the *Needs:* line of §9.3(a)–(b), which repairs the previous small correction; the lemma exists at the pin under the cited name and states what the route of (b) uses. The title and description agree with the head. There is no finding and no small correction; one format note on untouched text is carried (§8.16 names no source). Nothing is left for the human reviewers.

## N01 — Untouched text: §8.16 gives neither a source locator nor the sentence that it follows no source

Carried from the two previous reviews; the change does not touch §8.16 (README, line 904 onwards), so this is for a separate pull request. §§8.10, 8.14 and 8.15 say they are derived here; §8.16 states the inclination lemma and the transitivity of the homoclinic relation with a route and says neither. One sentence would do: that it is derived here by the route given, or a locator in a text already in the References.

## Previous findings

- C01 — repaired: the *Needs:* line of §9.3(a)–(b) (README, line 984) now lists `TauCeti.Manifold.isOpen_setOfPred_mem_geodesicInterval` after the smoothness lemma, before Mathlib `mfderiv`; the repair introduced no new problem.
- N01 — not repaired: §8.16 is unchanged and still names no source and no "derived here" sentence; written again above as a format note.

<details><summary>What was checked</summary>

The automatic checks all passed at this head, the targeted build included; their one note, on the form of the import header, is not a remark. `Suggested.lean`, which the change leaves as it is, elaborates with 16 `sorry` warnings and nothing else. The supply-direction check reported 0 problems. The seeded sample falls in the changed passage only at §9.3, whose changed line cites no source; the other sampled sections are untouched. The title and description were read against the whole change from `main` (22 lines of the README, no heading, layer or Lean declaration removed or added): each sentence agrees with the head. Locators into the uncertified texts were not read, and the change alters none.

</details>

## Verified sound

The diff changes no statement; the rows cover the statement the changed line cites and the description's claims.

| Target | Instances tried | Statement side | Computed on the instance | Result |
|---|---|---|---|---|
| §9.3(b) route, input now in the *Needs:* line: `isOpen_setOfPred_mem_geodesicInterval` (`Geodesic/Flow/Basic.lean`, namespace `TauCeti.Manifold`) | flat ℝ² ∖ {0}, v = (1,0) at (−1,0), V(s) = ((−1,s),(1,0)) | {(z,t) : t ∈ geodesic interval of z} open in TM × ℝ, so nearby geodesics cover each compact K ⊂ dom γ_v | dom γ_v = (−∞,1); dom γ_V(s) = ℝ for s ≠ 0; K = [0, 0.9] covered for all s near 0 | holds |
| same lemma, standing hypotheses at the pin | §9.3 setting: compact smooth Riemannian M | file's variables plus `[T2Space M]` | M Hausdorff, finite-dimensional, boundaryless, smooth metric: all in the Conventions and §9.3 | holds |
| *Needs:* line of §9.3(a)–(b) against its route (line 970) | the five Tau Ceti names the route cites | each cited name listed | `alongCurve_curveVelocity_comm`, `isJacobiFieldOn_variationField`, `contMDiffOn_maximalIntegralCurve_geodesicSpray`, `isOpen_setOfPred_mem_geodesicInterval`, uniqueness lemma: all five present | holds |
| Description: "132 declarations of the two contracts" | backticked names in the bullets of `From Mathlib` and `From Tau Ceti`, paths and expressions excluded | 132 | 132 distinct names | holds |
| Description: "One `*Needs:*` line changes"; "No section id changes" | diff from the merge base `bca30b5` | 1 *Needs:* line; 0 headings | 1 *Needs:* line (§9.3(a)–(b)); 0 headings removed or added | holds |
| Description: four descriptions, two replaced sentences, one corrected path | the 8 inserted and 14 deleted README lines | global flow, completeness, volume positivity, openness; change of variables, Jacobi monotonicity; `Jacobi/Uniqueness.lean` | each present in the diff's contract lines; no other description changed | holds |

The rows of the previous review for untouched statements stand as in that review, of `344a196`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.3 (a)–(b), changed *Needs:* line | Tau Ceti and Mathlib declarations only (no roadmap) | — | — | the added name is at the pin, `Geodesic/Flow/Basic.lean` |
| 9.3 | RiemannianGeometry R2, R4.1 | yes, on main | yes | untouched; as resolved in the previous review |
| 9.3 | RiemannianManifoldsWithConvexBoundary §5.1 | yes, on main | yes | untouched; as resolved in the previous review |

- Library declarations opened at the pin: 1 (`TauCeti.Manifold.isOpen_setOfPred_mem_geodesicInterval`, with its `[T2Space M]` variable and docstring); the name occurs three times in the README (route, *Needs:* line, contract), consistently.
- Source locators checked against the text: 0; the changed line cites no source.
- Record: no heading, layer or item removed or retitled; no Lean declaration changed; no file changed outside the folder.
- Pins: the README names Mathlib `9a422c5…` and Tau Ceti `f98bd9c…` once each, the commits of `lake-manifest.json`.
- Automatic checks: all passed; elaboration 16 `sorry` warnings, no error; dependency check `depcheck: 37 roadmaps, 134 edges, 0 problem(s)`.
- Overlap check: read ClassicalErgodicTheory, PeriodicPointsOfHyperbolicToralAutomorphisms, PoincareBendixson; nothing shared (the change adds one library citation and no object). One other open pull request touches this folder (marking core roadmaps) and is computed to merge cleanly with this one.
- Downstream use: not re-run; an incremental re-review, and the change touches no headline statement.
- Source independence: changed passages only; 1 changed passage compared, citing no source (a list of library names), nothing shared. Largest share as counted earlier: BowenRuelle1975, 46 of 133 mentions. Arrangement not compared: the change adds, removes or reorders no layer.
- Research link: Layers 10–11 are the Bowen–Ruelle theory of equilibrium states and SRB measures for Axiom A flows (Bowen–Ruelle 1975, Theorem 5.1); the README's downstream consumers name Buzzi–Crovisier–Sarig (2022) and Tsujii–Zhang (2023). Rests on the README's sources and on BowenRuelle1975 as read.

## Not verifiable

- KatokHasselblatt1995, Bowen1975, FH2019, Walters1982, Newhouse1989, BowenWalters1972 and HirschPalisPughShub1970 are recorded as uncertified and were not read; the change alters no locator into them.
- The content of the other open pull request on this folder was not read; only the computed fact that it merges cleanly was used.
- The description's sentence that a script confirmed each declaration in its recorded file was not rerun; the previous review located every name and path at the pin.

## Source issues

- none

## For the human reviewers

- none
