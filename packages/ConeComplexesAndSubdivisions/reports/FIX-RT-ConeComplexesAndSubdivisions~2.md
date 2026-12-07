# FIX-RT-ConeComplexesAndSubdivisions~2: repair of red-team round 2 (passes a and b)

Both passes accepted the roadmap and raised no finding (no R or F item) and no small correction. They raised three format notes and one question for the author. I checked each note against the README and the cited sibling before editing, and all three are applied. One applies in two places (the pattern repair is named below). The question is answered below; it changes nothing.

Only `packages/ConeComplexesAndSubdivisions/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml` and `design/plan.json` are unchanged, and the plan's `gaps` list stays empty.

## RT-ConeComplexesAndSubdivisions~2a/N01 (format note) — applied

Heading of 7.1. Old: "7.1 The normal fan of a rational polyhedron". New: "7.1 The normal fan of a rational-normal polyhedron". The new heading matches the section's own text, the Summary, `rationalNormalPolyhedron` and the ScatteringDiagrams contract. The id 7.1 is unchanged. The old anchor is cited nowhere: `roadmaps grep 'normal-fan-of-a-rational'` finds nothing on main or at the open heads, and nothing in the board's packages. The roadmap is not on main, so no anchor line is kept.

Pattern: "rational polyhedr" also occurs in the scope bullet on ScatteringDiagrams §1.1 ("owns rational-normal and rational polyhedra"). That bullet names both of the supplier's classes on purpose and stays. It occurs nowhere in `Suggested.lean`.

## RT-ConeComplexesAndSubdivisions~2a/N02 (format note) — applied

9.2. Old: "`c_0` a common multiple of the values of ℓ on the primitive ray generators". New: "`c_0` a positive common multiple …". 0 is a common multiple, and `N^(0) = ker ℓ` has infinite index; 2.4 defines `N^(c)` only for `c ≥ 1`.

Pattern: the route of 11.1 had the same phrase: "let `c_0` be a common multiple of the numbers of vertices of the cells". It now says "a positive common multiple". The other uses already exclude 0:
- 11.1 ("the least common multiple of their constants") and 11.2 ("the least common multiple of the values of ℓ") take least common multiples of positive integers. An empty family has lcm 1.
- 10.2, 10.3 and the second Check of 10.3 already say "a positive multiple".
- `Suggested.lean` quantifies `0 < c`.

I rewrapped the paragraph of 9.2 so that no code span is split across lines.

## RT-ConeComplexesAndSubdivisions~2b/N01 (format note) — applied

Scope bullet on WeilConjectures. Old: "§6.3 owns the regular absolutely projective subdivision of every complete fan (through a toric Chow lemma)". New: "… (through a projective subdivision and a regular refinement)".

Evidence: on main, `TauCetiRoadmap/WeilConjectures/README.md` §6.3, third API bullet, describes the route as constructing "a regular projective subdivision of every complete fan, using a projective subdivision and regular refinement". "Chow" occurs there only as Chow rings.

Pattern: the other mention of §6.3 (third Check of 8.2) describes no route. "relative Chow lemma" in 4.4 and in the scope paragraph is this roadmap's own target and stays.

## Question for the author (RT-ConeComplexesAndSubdivisions~2b): a published version of Abramovich–Rojas?

I found no published version. The README and the manifest stay as they are:
- The arXiv record of math/9804058 (v1 only, 9 April 1998, "8 pages") has no journal reference and no publisher DOI.
- The first author's own paper list (Brown) gives the paper with no venue.
- Abramovich–Karu, Invent. Math. 139 (2000), cite it as a preprint (abramovich-karu2000 line 1013).
- No other text among the roadmap's sources cites it.
- A web search returned one unconfirmed mention of a conference-proceedings appearance. No legal text or record of it was found, so I cite nothing from it.

The README cites the version read, "preprint 1998, arXiv:math/9804058v1", with that version's numbering, which the brief allows. The manifest's `version_note` already says "preprint; no journal record found". If a published version turns up, it is the same key `abramovich-rojas1998` with a second locator and a `version_note` on the numbering, never a new key.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 9.2, positive `c_0` | quadrant, `ℓ = a + 2b` (generator heights 1, 2), `c_0 = 2, 4, 0`; zero cells only | `c_0 = 2`: slice from `(2,0)` to `(0,1)`, as in the second Check. `c_0 = 4`: `N^(4)` has generators `(4,0)`, `(0,2)` at height 4 and lattice point `(2,1)` between them (`2 + 2 = 4`). `c_0 = 0`: `N^(0) = {a + 2b = 0}`, rank 1 in rank 2, not a lattice of the cell, so excluded. No rays: every `c_0 ≥ 1` qualifies | true |
| 11.1 route, positive `c_0` | a cell with n vertices, `g = b(σ)/k` primitive for N | the height of g is `n/k`. In `N^(c_0)` the primitive generator of the ray is the least multiple `t·g` with `c_0 ∣ t·n/k`, at height `lcm(c_0, n/k) = c_0`, since `n/k ∣ n ∣ c_0`. `c_0 = 0` would give no generator | true |
| 7.1 heading | the section's class against ScatteringDiagrams §1.1 | rational normals, real offsets: rational-normal; `[√2, ∞)` is in the class and is not rational in the supplier's sense | heading now names the class used |
| WeilConjectures §6.3 description | the text of §6.3 on main | route "a projective subdivision and regular refinement"; no Chow lemma | matches |

No statement of `Suggested.lean` changed, so no Check or worked example needed recomputing.

## Checks

- **Elaboration.** `lake env lean packages/ConeComplexesAndSubdivisions/Suggested.lean`, run from the content checkout: no errors, exactly four warnings "declaration uses `sorry`", at lines 215, 238, 264 and 276. These are the four headline theorems. The three `TauCeti.Geometry.Toric.Algebraic.*` imports were already built at the pin.
- **Elaborated signatures.** The Lean file is unchanged, so the elaborated types in the worker's signature listing still hold for all 20 declarations, and no binder was lost. Every README sentence I changed concerns prose only, with no Lean name in it.
- **Dependency check:**

  ```
  depcheck: 51 roadmaps, 227 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line.
- **Full gate on a scratch copy** of the three package files: every check returned 0 except `git=1`, which reads "not a git repository" and only reflects that the copy sits outside git.

## For the maintainer

- No Lean name, layer id or section id changed. The only heading change is 7.1's wording; its id and subject are unchanged, and no roadmap cites its anchor.
- No new target and no new construction, so ownership against open work is unchanged from the previous round. No supplier gap is declared and none is needed.
- No suspicious text was found in the reviews.
