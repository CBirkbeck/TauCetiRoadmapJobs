# Review of CombinatorialHeegaardFloer (pull request #10407 at a1d245b)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 22 lines of §5.2 changed since `56064e8`. The one finding of the previous review is repaired: the boundary condition is now part of what "nice diagram" means in the rest of Layer 5, so the `∂² = 0` target and `HF̃(D)` of §5.3 carry it, and the two small corrections on the declaration name and the choice of signs are applied. One small correction (the description does not say that the condition is now a convention of the whole layer) and two format notes remain, none blocking; nothing is left for a human to decide.

## C01 — The description does not say that the condition is now a standing convention of Layer 5

The description says "This adds the condition that every region without a basepoint has connected boundary", after speaking only of the counted domains. At this head §5.2 (line 1225) says "In the rest of this layer a nice diagram is one with such signs for which, in addition, the boundary of every region without a basepoint is a single closed walk", so the `∂² = 0` target of §5.2, `HF̃(D)` and the invariance statements of §5.3, and the complexes of §§5.4–5.5 are all for diagrams with the condition, although their own text did not change. A sentence would do: "The condition is made part of the meaning of 'nice diagram' for the rest of Layer 5, so the `∂² = 0` target of §5.2 and the statements of §§5.3–5.5 carry it."

## N01 — In §5.2 (line 1227), "This holds on every nice diagram on a surface" comes right after the sentence that makes the condition part of "nice diagram", so read literally it is a tautology; "on every diagram on a surface whose regions without a basepoint are bigons and squares" (or "on every diagram on a surface satisfying `IsNice`") says what is meant.

## N02 — Untouched text: the *Needs:* line of §5.4 (line 1301) lists §5.5, so Layer 5 is not in build order; this is for a separate pull request.

## Previous findings

- R01 — repaired: "In the rest of this layer a nice diagram is one with such signs for which, in addition, the boundary of every region without a basepoint is a single closed walk"; `∂² = 0` and §5.3 now inherit it. No new problem found.
- C01 (earlier small correction) — repaired: the name is given as Tau Ceti's "at a later revision than the one pinned here" and has left the *Needs:* line; the condition is defined in words. The description already says "Tau Ceti's `main` proves".
- C02 (earlier small correction) — repaired: "after a choice of signs of the crossings compatible with the region labels, on a surface the geometric signs"; the diagram comes with its signs.
- N01 (earlier format note) — not repaired, untouched text: N02 above.

## Filed text

Filed text: none found.

## Verified sound

| # | Statement | Instances tried | Values computed (one side / other) | Result | Change |
|---|---|---|---|---|---|
| 1 | §5.2: on a nice diagram (with the boundary condition) the counted domains are the empty bigons and rectangles | square; bigon; annular "square" `A` with declared `χ = 1` | square `e = 1 − 4/4 = 0`, bigon `e = 1 − 2/4 = 1/2`, both `μ = 1`; `A`: `e = 0`, `μ = 1`, but two boundary walks, so not a nice diagram now | consistent; `A` excluded by the convention | none |
| 2 | §5.2: `∂² = 0` on a nice diagram, "by the identification above" | `A` of row 1 | under the convention the identification of row 1 applies to every diagram the sentence covers; `A` is outside it | reason now supported | none (R01 repaired) |
| 3 | §5.2: the condition holds on every diagram on a surface with bigon and square regions; restricted to regions without a basepoint | lens space diagram on the torus; `S¹ × S²` diagram, basepoint in the annulus | `L(p, q)`: `p` points, `2p` arcs, `p` squares, `χ = p − 2p + p = 0`, all discs, one walk each; `S¹ × S²`: two bigon discs, the annulus (two walks) holds the basepoint and is exempt | true; the restriction to basepoint-free regions is needed and present | N01 (wording) |
| 4 | §5.2: Tau Ceti proves Hamming distance 1 or 2 "on a weakly admissible diagram satisfying `IsNice`" | pinned declaration | `(h : H.IsNice χ) (hW : H.WeaklyAdmissible) (hc : H.hatCoefficient χ x y ≠ 0)`; no boundary hypothesis | the reworded sentence matches the pin exactly | none |
| 5 | §5.2: "(Tau Ceti states the condition as `IsConnectedCrossingSign`, at a later revision than the one pinned here)" | pin `9843f4f`; Tau Ceti `main` `2e8097d` | pin: name absent; `main`: `IsConnectedCrossingSign σ := H.IsCrossingSign σ ∧ ∀ s t, (no basepoint in sideRegion s) → sideRegion s = sideRegion t → (boundaryNext σ).SameCycle s t` | true; agrees with the README's wording (signs compatible, one closed walk per basepoint-free region) | none |
| 6 | §5.3: `HF̃(D)` of a nice diagram; Checks on `lensSpace p q r` and `circleTimesSphere r` | rows 3's two diagrams | both satisfy the condition with geometric signs (row 3), so both are nice in the layer's sense; classes `[𝔽^p, 1]`, `[𝔽², 1]` unchanged | Checks stay true under the convention | none |
| 7 | §5.2: nice moves take nice diagrams to nice diagrams (Thm 3.8); convenient diagrams are nice (Prop 4.3) | diagrams on a surface | the moves and Algorithm 4.1 produce diagrams on a surface; there bigon/square regions are discs, so the added condition is automatic | unchanged in content by the convention | none |
| 8 | Fingerprint record: §5.2 `strengthened` | text at the merge base against head | base: counted domains and `∂² = 0` for `IsNice` alone; head: both under the added hypothesis | kind right; note describes the head | none |

The rows of the previous review for untouched statements stand as in the previous review, of `56064e8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.2 | no other roadmap (§5.1, Tau Ceti declarations at the pin, one source) | — | — | the changed section has no cross-roadmap citation |

- Source locators: the changed passage keeps the locators the previous review read in OSS09 (Definition 3.1, Propositions 6.9 and 6.10, Theorem 6.11); none was added or altered, and they were not reopened. Of the seeded sample no target lies in the changed passage.
- Library declarations opened: at the pin (`9843f4f`) `IsNice.hammingDist_eq_one_or_eq_two_of_hatCoefficient_ne_zero` (`TauCeti/LowDimTopology/Heegaard/HatDifferential.lean`), `IsConnectedCrossingSign` absent; on Tau Ceti `main` (`2e8097d`) `IsConnectedCrossingSign` (`TauCeti/LowDimTopology/Heegaard/RegionBoundary.lean`).
- Cross-roadmap citations: the change adds, removes and alters none; no heading, layer or id changes; `Suggested.lean` is unchanged.
- Automatic checks: all pass. Dependency check: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 48c660cd03f8`. Outside the folder the pull request changes only its own fingerprint record.
- Elaboration of `Suggested.lean`: four `sorry` warnings and nothing else; the signatures are unchanged, so the one-tactic probe was not rerun.
- Fingerprint changes: one unit, `CombinatorialHeegaardFloer.5.2`, recorded and read as `strengthened` (`22517e5f095f` → `a584a42eaf7b`); no unit is called `editorial`. §§5.3–5.5 inherit the convention without a change of their own text, so they have no transition.
- The pull request's text: the title and each sentence of the description hold at this head; what it leaves unstated is C01.
- Filed text: none found.

Overlap check: read HeegaardFloer (main), GeometricTopology (main), OddKhovanovHomology (main); HeegaardFloer cites this roadmap's Lane H for the nice-diagram count and owns the holomorphic comparison; nothing shared. One other open pull request changes this roadmap and its head merges cleanly with this one.

Source independence: changed passages only; 3 passages (the convention sentence, the sentence on the signs, the parenthesis on the Tau Ceti name) compared with 1 source (OSS09, Definition 3.1 and Propositions 6.9–6.10), none shared; largest share of the changed passage's locators OSS09; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 is Ozsváth–Stipsicz–Szabó's combinatorial `HF̂` from nice diagrams (2012), after Sarkar–Wang (2010); Layer 3 is grid homology after Manolescu–Ozsváth–Sarkar and the Ozsváth–Stipsicz–Szabó monograph (2015); Layer 4 is Némethi's lattice cohomology (2008) with Zemke (2021). Rests on the README and the sources read.

Scope: mainstream mathematics — the change adds no section, target or source; it corrects a hypothesis of §5.2, whose statements are in Ozsváth–Stipsicz–Szabó, Adv. Math. 231 (2012), read in its arXiv version 0912.0830; venue as given in the pinned Tau Ceti's references, not reverified with the publisher.

## Not verifiable

- That the full description of §5.2 (the bigon half included) holds for incidence data with the boundary condition: Tau Ceti's `main` proves the rectangle half only; the source proves both for diagrams on a surface.

## Source issues

- none

## For the human reviewers

- none
