# Review of IntegralRepresentationsOfGeneralLinearGroups (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `a182f34`, and a check of the pull request's title and description against this head. The change repairs both small corrections of the previous review: the dependency records of 7.1, 7.3 and 5.3 and the remark of 5.2 now agree with the proof routes, and each citation they keep resolves to the section named. Accepted with no finding and no small correction; four format notes, three carried from the previous review and none blocking. Left to the human reviewers: Green (1955), the literature source cited most, could not be read.

## N01 — In the standard-terms paragraph of 6.2, "the preimage of the upper triangular matrices" can be read as describing `I₁`

Carried, unchanged (README, 6.2, lines 1387–1388): the phrase belongs to the Iwahori subgroup, while `I₁` is the preimage of the upper unitriangular matrices (6.1 (a)). A parenthesis right after "Iwahori subgroup" would remove the ambiguity.

## N02 — Untouched text: the Origin of 7.4 gives Carter's identity without a proposition or page

Carried, unchanged (README, 7.4, line 1820): `R_T^G(θ)·St_G = ε_Gε_T·Ind_{T^F}^{G^F}θ` is attributed to "Carter (1985)" with no number. For a separate pull request.

## N03 — Untouched text: three sentences describe Tau Ceti's main branch beyond the pin

Carried, unchanged (README, lines 270, 500 and 1652, in 1.2, 2.3 and 6.8): "On Tau Ceti's main branch, later than the revision pinned here". Restate them as `*In Tau Ceti:*` lines once the pin has the declarations. For a separate pull request.

## N04 — The *Needs:* line of 5.3 omits 5.2, which the remark of 5.2 now says the method of 5.3 uses

The repaired remark of 5.2 (line 1169) reads "the lift itself is used in 5.4 and in the method line of 5.3", and the method line of 5.3 does use 5.2 (a) (line 1189); the *Needs:* line of 5.3 (line 1247) lists "4.2, 4.3, 4.4" and the FiniteReductiveGroups sections, where the README on `main` has "4.2, 4.3, 4.4, 5.1 (a), 5.2". The line is consistent as the needs of the *Proof route*, which does not use the lift. If the method of the formal proof is meant to be covered too, "5.2 (a) (method of the formal proof only)" would say so.

## Previous findings

The previous report (of `a182f34`) had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: 7.1 "*Needs:* … 2.4 (a), (d) and step (1) of its proof route; RepresentationTheory/ClassicalGroups §3.3"; 7.3 "*Needs:* 4.1 (c), 4.3 (b), 4.4, 5.3; …"; closing section "Layer 7c (in 4.4, and in 5.3 through 4.4)".
- C02 — repaired: "the lift itself is used in 5.4 and in the method line of 5.3."
- N01 — not repaired: "`I₁` is the pro-unipotent radical of the Iwahori subgroup at the barycentre of the standard alcove, the preimage of the upper triangular matrices"; carried as N01.
- N02 — not repaired: "(Carter (1985);" with no proposition or page; carried as N02.
- N03 — not repaired: "On Tau Ceti's main branch, later than the revision pinned here" at three places; carried as N03.

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result |
|---|---|---|---|
| 7.1 (a) with its new *Needs:* line (character of `V_{λ_κ}` at `diag(x)` is `s_{λ_κ}`, from 1.3 (d) and ClassicalGroups §3.3 alone) | `N = 2`, `λ = (1, 0)`; `λ = (2, 0)` | trace on `ℂ²`: `x₀ + x₁` / `(x₀² − x₁²)/(x₀ − x₁)`; trace on `Sym²`: `x₀² + x₀x₁ + x₁²` / `(x₀³ − x₁³)/(x₀ − x₁)` | agrees; no step of the route uses §§0.4, 4.1–4.3 |
| 7.3 (a)–(c) with its new *Needs:* line (route: steps (2)–(4) of 4.4 and the route of 5.3) | `q = 2`, `c = X² + X + 1`; `q = 3`, `c = (X − 1)(X − 2)` | degree `(2 − 1)(4 − 1)/(4 − 1) = 1` / cuspidal of `GL₂(𝔽₂)`: `q − 1 = 1`; `2·8/(2·2) = 4` / principal series `q + 1 = 4` | agrees; 7.2 (a) appears nowhere in the route |
| Closing section: ReductiveGroups Layer 7c "in 4.4, and in 5.3 through 4.4" | the route of 5.3 | 5.3 invokes "step (1) of the proof route of 4.4" for the Harish-Chandra induced character; no direct citation of Layer 7c in 5.3 | agrees |
| Closing section: ClassicalGroups "§§3.3, 6.1 (in 7.1 and 7.9)", "§4.2 (in 1.3)" | every occurrence of the roadmap's name in the README | §3.3 in 1.1 (standard terms), 7.1; §6.1 in 3.4 (remark, standard terms), 7.9; §4.2 in the standard-terms paragraph of 1.3 only | agrees |
| Remark of 5.2: lift used "in 5.4 and in the method line of 5.3" | the two passages | 5.3 method: "lifts by 5.2 (a) from the lift of `β_θ`"; 5.4 method: "by 5.2 (a), a lift of `Ξ_c` is the product of lifts" | agrees (N04 on the *Needs:* line) |

The rows for the untouched statements stand as in the previous review, of `a182f34`.

- Cross-roadmap citations resolved on `main` (at `0568840`): RepresentationTheory/ClassicalGroups §3.3 "Highest weight and the classification", §4.2 "Characters are Schur polynomials", §6.1 "`GLₙ ↓ GLₙ₋₁`"; ReductiveGroups "Layer 7c: Harish–Chandra functors and biadjunctions". All present under the titles quoted.
- Source locators: the diff adds or changes no source locator; of the seeded sample only 7.1 falls in the changed text (its *Needs:* line), checked through the supplier sections above; 7.2 is untouched and still names Layer 7c. Library declarations: none touched.
- Record against the merge base: 7 layers, none removed, retitled or added; 0 headings and 0 Lean declarations removed or added.
- Automatic checks: all passed in the worker's run. Dependency check re-run: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file changed outside the family's folders.
- Elaboration of `Suggested.lean`: exit 0, no output. The file is unchanged since `a182f34`, has the single import `Mathlib` and declares nothing, so the `#check` comparison and the one-tactic probe have no object.
- The pull request's text: the title describes a revision of the family; the row for this roadmap ("2.4: CompactGroups; 4.4, 5.3: FiniteReductiveGroups; 4.4: ReductiveGroups") agrees with the *Needs:* lines of 2.4, 4.4 and 5.3 at this head; "no section of a proof layer is removed, renumbered or reordered" and "no Lean declaration is removed or restated" hold for this folder (0 headings, 0 declarations changed against the base). The quoted description is cut in its section on dependencies; what follows the cut was not checked.
- Overlap facts: no id this README cites is dropped by an open pull request, and this pull request drops none; the open pull requests that conflict with this one do so in sibling folders, not in this roadmap.

Overlap check: read FiniteReductiveGroups (main), IntegralWeylModulesOfGeneralLinearGroups (main), GaloisRepresentationsOfUnitaryEigenforms (this pull request); owners of shared objects, all cited and unchanged by this diff: Green's cuspidal characters and the characteristic map, FiniteReductiveGroups §§5.2, 5.4; Weyl and dual Weyl lattices, IntegralWeylModulesOfGeneralLinearGroups; Harish-Chandra induction, ReductiveGroups Layer 7c.

Source independence: changed passages only. 4 changed passages (the remark of 5.2, the *Needs:* lines of 7.1 and 7.3, the closing section on results taken from other roadmaps) compared with the 2 supplier roadmaps they name (ClassicalGroups, ReductiveGroups); they are dependency records and share nothing but section titles. Largest share: Green (1955), 7 dated citations, not readable. The change adds, removes or reorders no layer, so the arrangement was not compared.
Research link: Layer 7 ties the roadmap to Green's characters of `GL_n(𝔽_q)` (Green 1955), Shintani descent (Shintani 1976), Casselman's Iwahori comparison (Casselman 1980) and Tadić's unitary dual (Tadić 1986); it feeds the ShortGRH family's Galois representations. Rests on the README's Summary and sources list.

## Not verifiable

- Green (1955), Trans. AMS 80 (Origins of 4.4, 5.3 and 7.3): no legal open copy known to the sources service; untouched by this change.
- Goodman and Wallach (2009) and Howe (1995) (Origin of 2.4), Carter (1985) (7.4): books with no legal open copy; untouched by this change.

## Source issues

- none

## For the human reviewers

- Not tested: Green (1955), the literature source cited most in the README (7 dated citations, including the Origins of 4.4, 5.3 and 7.3), could not be read; wording and arrangement were not compared with it.
