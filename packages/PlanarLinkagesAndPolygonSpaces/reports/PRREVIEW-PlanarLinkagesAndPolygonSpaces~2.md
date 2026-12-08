# Review of PlanarLinkagesAndPolygonSpaces (pull request #4790 at fc1d1cd)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the Peaucellier trace at `h = b − a`) is repaired, and the repair, the matching rewrite of the description in 3.4 and the new boundary example were recomputed and are correct. The small correction and both format notes of the previous review are also repaired. There are no findings and no small corrections; one format note, not blocking. The scope and licence questions of the previous review remain for the human reviewers.

## N01 — In 3.4 the letter `h` now names two quantities

The paragraph after the theorem of 3.4 (`TauCetiRoadmap/PlanarLinkagesAndPolygonSpaces/README.md`, lines 406–411) introduces `h = |t (1 − t)(b² − a²)|/(2 dist O X)`, the distance of the line from `O`; the route of the same section (line 425) uses `h = √(a² − ((σ d₂ + d₁)/2)²)`, the height of the antiparallelogram. Another letter for one of them would avoid the clash.

## Previous findings

- R01 — repaired: "one open segment if `b − a < h < b + a`, two open segments symmetric about the foot of the perpendicular if `h ≤ b − a` (that is, `2 dist O X ≥ b + a`)", now under `X ≠ O` and `0 < a`.
- C01 — repaired: the contract reads "`mfderiv% f x` is `fderiv 𝕜 f x` composed on the right with `NormedSpace.fromTangentSpace x` and on the left with `(NormedSpace.fromTangentSpace (f x)).symm`", which is the pinned statement.
- N01 — repaired: "Nonnegativity of the lengths is needed for the formula".
- N02 — repaired: a paragraph "What the layers are for" says that no consumer is declared and what each layer leads to.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 description of the trace (`X ≠ O`, `0 < a < b`) | general `d = dist O X`; `a=1,b=2` with `X=(1,0)`, `(2,0)`, `(3/2,0)`; `a ≤ 0`; `X = O` | `h ≤ b−a ⇔ (b+a)/(2d) ≤ 1`; `h = 3/2, 3/4, 1`: one, two, two segments; `b−a ≥ b+a`: empty; `X = O`: `0 = b²−a²` forces `a = −b < 0`, empty | true, boundary included | none |
| 3.2 new example `X = (3/2, 0)` | `a=1`, `b=2`, `O=0` | `h = 3/3 = 1`; line `x = 1`; `1 < 1+y² < 9` gives `0 < |y| < 2√2`; `inversion O √3 (1,0) = (3,0)`, distance `3 = b+a` | true | none |
| 3.4 description of the trace (`X ≠ O`, `a, b > 0`, `a ≠ b`, `t ≠ 0, 1`) | general `d`; `a ≤ 0` or `b ≤ 0`; `X = O`; `a = −b` | line at distance `|κ|/(2d)`; `h ≤ |1−t||a−b| ⇔ |t|(a+b) ≤ 2d`; inner `> 0`, outer `>` inner; `|a−b| ≥ a+b`: empty; `X = O`: `0 = κ ≠ 0` or bounds empty | true | N01 |
| 1.1 Check (wording) | `ℓ = (−1)`; `ℓ = (0)` | circle of radius 1 vs `∅`; `{0}` both sides, so zero lengths are allowed | "nonnegativity" matches the hypothesis `ℓ i ≥ 0` | none |
| 1.2 route, first sentence | pinned `mfderiv_eq_fderiv` | `mfderiv% f x = (fromTangentSpace (f x)).symm ∘L fderiv 𝕜 f x ∘L fromTangentSpace x`; outer maps are `≃L`, so surjectivity is equivalent | true | none |
| "What the layers are for" | Farber–Schütz §1 | `M_ℓ` is the quotient by rotations, a closed `(n−3)`-manifold for generic `ℓ`; Betti numbers are of `M_ℓ`; quotient by a connected group keeps the component count | consistent with the source and with 1.1, 1.2, 2.2 | none |

The rows for the untouched statements stand as in the previous review, of `ccc4e6c`. The diff changes no Lean statement; `Suggested.lean` is unchanged.

- Source locators checked against the text: 1 reopened (Farber–Schütz §1: definition of `M_ℓ`, the manifold statement, Example 2; `FarberSchutz2006` lines 35–41, 130–150), as cited. The changed passages of 3.2 and 3.4 carry no source locator (computed here).
- Library declarations opened at the pin: `mfderiv_eq_fderiv` (`Mathlib/Geometry/Manifold/MFDeriv/NormedSpace.lean`), `NormedSpace.fromTangentSpace` (`Mathlib/Geometry/Manifold/IsManifold/Basic.lean`); both as the contract now states them.
- Cross-roadmap citations: none added or changed; the citation of SwitchingGamesForestCountsAndBracedGrids 4.0 resolves at its open head as before.
- Dependency check output: `depcheck: 49 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` gives nine `declaration uses sorry` warnings and nothing else.
- Automatic checks: all passed on this head; none set aside.
- Pull request text: title and description read against this head; no sentence is contradicted, and the change (prose only, no section, statement or supplier added or removed) needs no mention.
- Overlap check: read SwitchingGamesForestCountsAndBracedGrids, CATZeroSpaces; `infFlexes` is shared with SwitchingGamesForestCountsAndBracedGrids, which owns it (4.0) and from which it is copied with attribution; nothing else shared.

Source independence: changed passages only; 5 passages compared with 1 source (Farber–Schütz §1), none shared; largest share Kempe, 4 of 10 locators, text and contents not read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 1.2 and 2.2 are the smoothness statement and the `n = 4` case of the component count in Farber–Schütz 2006 (§1, Example 2); Kapovich–Millson 1998 (Theorem E) is named as outside. Rests on the README's scope section and both texts as read.

## Not verifiable

- Kempe, *How to Draw a Straight Line* (1877), Figs. 5–7 and 11–12: not read, as in the previous review (the sources service does not classify the Project Gutenberg host). No changed passage cites it.
- The outside Lean libraries named under "Prior formalization" were not opened; that paragraph is unchanged.

## Source issues

- **Misprint** in Farber–Schütz (arXiv:math/0609140v1) at §1, Example 2, p. 3: the source says the moduli space is empty exactly when no one-element subset is long; it should be nonempty exactly when no one-element subset is long; affects nothing.

## For the human reviewers

- **Scope.** Layer 3 rests on one source, Kempe's 1877 public lecture; 2.1 cites an arXiv note (He–Guest, no journal given). Statements 1.1, 1.3, the converse of 2.1, 3.2 and 3.4 carry no source locator ("proved here"). The README now states that no consumer is declared.
- **Licence.** Kempe's text was read by the author from Project Gutenberg (eBook #25155); the sources service has no licence class for that host.
- **Not tested.** Kempe has the largest share of locators (4 of 10); its text was not read, so wording and arrangement were not compared with it.
- **Licence.** The README lists three outside Lean libraries proving parts of 1.1, 1.3 and 3.1–3.2 (Apache-2.0, CC-BY-4.0, one with no licence stated); `Suggested.lean` was not compared with them.
