# Review of CombinatorialHeegaardFloer (pull request #10407 at a1d245b)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `a1d245b`, whose subject is the pull request's title and description as they stand now. Both describe the change at this head: the description now says that the boundary condition becomes part of the meaning of "nice diagram" for the rest of Layer 5, which was the one small correction of the previous review. No finding and no small correction; two format notes carried over, none blocking; nothing is left for a human to decide.

## N01 — In §5.2 (line 1227), "This holds on every nice diagram on a surface" comes right after the sentence that makes the condition part of "nice diagram", so read literally it is a tautology; "on every diagram on a surface whose regions without a basepoint are bigons and squares" (or "on every diagram on a surface satisfying `IsNice`") says what is meant.

## N02 — Untouched text: the *Needs:* line of §5.4 (line 1301) lists §5.5, so Layer 5 is not in build order; this is for a separate pull request.

## Previous findings

- C01 (earlier small correction) — repaired: the description now ends "The condition becomes part of the meaning of "nice diagram" for the rest of Layer 5, so the `∂² = 0` target of §5.2 and the statements of §§5.3–5.5 carry it." No new problem.
- N01 (earlier format note) — not repaired: "This holds on every nice diagram on a surface, where these regions are discs." N01 above.
- N02 (earlier format note) — not repaired, untouched text: N02 above.

The previous report had no finding (R).

## Filed text

Filed text: none found.

## Verified sound

| # | Statement | Instances tried | Values computed (one side / other) | Result | Change |
|---|---|---|---|---|---|
| 1 | Description: `IsNice` "takes the Euler characteristics of the regions as given, so it does not exclude a 'square' that is really an annulus" | pinned definition; annular region `A` with two corners on each boundary circle, declared `χ = 1` | pin: `IsNice χ := ∀ r, (no basepoint in r) → χ r = 1 ∧ (cornerCount r = 2 ∨ cornerCount r = 4)`, `χ` a free function; `A`: `χ = 1`, 4 corners, so `IsNice` holds; `e = 1 − 4/4 = 0`, `μ = 1`, yet not a rectangle | sentence true | none |
| 2 | Description: the added condition "holds for diagrams on a surface" (§5.2: for regions without a basepoint of a nice diagram) | lens space diagram on the torus; `S¹ × S²` diagram, basepoint in the annulus | `L(p, q)`: `p` points, `2p` arcs, `p` squares, `χ = p − 2p + p = 0`, all discs, one boundary walk each; `S¹ × S²`: two bigon discs, the annulus (two walks) holds the basepoint and is exempt | true as §5.2 states it | none |
| 3 | Description: the condition is a convention of Layer 5, so `∂² = 0` of §5.2 and §§5.3–5.5 carry it | README at head, §5.2 and the headings of Layer 5 | §5.2: "In the rest of this layer a nice diagram is one with such signs for which, in addition, the boundary … is a single closed walk"; sections after it: 5.3, 5.4, 5.5, each on nice diagrams | description agrees with the head | none (earlier C01 repaired) |
| 4 | §5.2: Tau Ceti proves Hamming distance 1 or 2 "on a weakly admissible diagram satisfying `IsNice`" | pinned declaration | `(h : H.IsNice χ) (hW : H.WeaklyAdmissible) (hc : H.hatCoefficient χ x y ≠ 0)`; no boundary hypothesis | matches the pin | none |
| 5 | Title: "connected region boundaries for counted domains in CombinatorialHeegaardFloer 5.2" | the pull request's diff against the merge base | one hunk, in §5.2 only: 12 lines added, 4 removed; no heading, declaration or supplier changes | title describes the change | none |

The rows of the previous review for untouched statements stand as in the previous review, of `a1d245b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.2 | no other roadmap (§5.1, Tau Ceti declarations at the pin, one source) | — | — | the section the pull request changes has no cross-roadmap citation |

- Source locators: none reopened; the folder is unchanged since the head the previous review read, and no target of the seeded sample lies in a changed passage.
- Library declarations opened at the pin (`9843f4f`): `TauCeti.HeegaardRegionSystem.IsNice` (`TauCeti/LowDimTopology/Heegaard/Nice.lean`), `IsNice.hammingDist_eq_one_or_eq_two_of_hatCoefficient_ne_zero` (`TauCeti/LowDimTopology/Heegaard/HatDifferential.lean`); `IsConnectedCrossingSign` absent at the pin, as §5.2 says.
- Cross-roadmap citations: none added, removed or altered; no id of this roadmap is dropped; one other open pull request changes this roadmap and its head merges cleanly with this one.
- Automatic checks: all pass. Dependency check: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 48c660cd03f8`. Outside the folder the pull request changes only its own fingerprint record.
- Elaboration of `Suggested.lean`: four `sorry` warnings (lines 80, 92, 114, 126) and nothing else; the file is the one `main` has, so the one-tactic probe was not rerun.
- Fingerprint changes: one unit, `CombinatorialHeegaardFloer.5.2`, recorded and read as `strengthened` (`22517e5f095f` → `a584a42eaf7b`); the head adds a hypothesis to the counted-domain and `∂² = 0` targets, so the kind is right. No unit is called `editorial`.
- The pull request's text: the title and each sentence of the description hold at this head (rows 1, 2, 3, 5); it is a revision of a roadmap on main that removes or renumbers no section, removes no declaration and changes no supplier, so nothing a reader must know is left unstated.
- Filed text: none found.

Overlap check: read HeegaardFloer (main), GeometricTopology (main), OddKhovanovHomology (main); HeegaardFloer cites this roadmap's Lane H for the nice-diagram count and owns the holomorphic comparison; nothing shared.

Source independence: changed passages only; no passage changed since `a1d245b`, so none was compared in this round (the previous review compared the 3 passages of the pull request's §5.2 text with 1 source, OSS09, none shared); largest share of that passage's locators OSS09; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 is Ozsváth–Stipsicz–Szabó's combinatorial `HF̂` from nice diagrams (2012), after Sarkar–Wang (2010); Layer 3 is grid homology after Manolescu–Ozsváth–Sarkar and the Ozsváth–Stipsicz–Szabó monograph (2015); Layer 4 is Némethi's lattice cohomology (2008) with Zemke (2021). Rests on the README and the sources read.

Scope: mainstream mathematics — the change adds no section, target or source; it corrects a hypothesis of §5.2, whose statements are in Ozsváth–Stipsicz–Szabó, Adv. Math. 231 (2012), read in its arXiv version 0912.0830; venue as given in the pinned Tau Ceti's references, not reverified with the publisher.

## Not verifiable

- The description's sentence that Tau Ceti's `main` proves the rectangle case with the added condition, and the pull-request number it links: no checkout of Tau Ceti's `main` was read in this round; the previous review found `IsConnectedCrossingSign` there (`TauCeti/LowDimTopology/Heegaard/RegionBoundary.lean`).
- That the full description of §5.2 (the bigon half included) holds for incidence data with the boundary condition: the source proves both halves for diagrams on a surface.

## Source issues

- none

## For the human reviewers

- none
