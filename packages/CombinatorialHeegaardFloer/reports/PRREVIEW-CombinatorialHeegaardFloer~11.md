# Review of CombinatorialHeegaardFloer (pull request #10407 at 56064e8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 14 changed lines since `48c660c`. The changed passage of §5.2, its *Needs:* line, the sentences of §§5.2–5.3 that rest on it, the fingerprint record and the pull request's text were checked against the pinned Tau Ceti, Tau Ceti's `main` and Ozsváth–Stipsicz–Szabó (arXiv:0912.0830). Changes are needed for one finding: the new boundary hypothesis was added to the description of the counted domains, but the next sentence still derives `∂² = 0` for every nice diagram from that description. There are two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## R01 (P2) — The `∂² = 0` target of §5.2 still rests on the description of the counted domains for every nice diagram, which the change has just made conditional

The change says, correctly, that `IsNice` alone does not give the description of the counted domains. The sentence after it (line 1234) was left as it was: "Prove that the hat differential of a nice diagram squares to zero (Theorem 6.11); no admissibility hypothesis is needed, since by the identification above its coefficients count the finitely many empty bigons and rectangles." For a nice diagram without the boundary condition there is no "identification above" any more, so the target and its reason are stated at a generality the section itself now denies; §5.3 then takes `HF̃(D)` of "a nice diagram `D`" as the homology of this complex.

The reason is false on the instance the change describes. Take a region `A` without basepoint whose boundary is two walks, one through corners `p, q` and one through `r, s`, the two `α`-arcs on different `α`-curves and the two `β`-arcs on different `β`-curves, with `χ(A) = 1` as `IsNice` allows. Then `A` is a domain from `x ∋ p, r` to `y ∋ q, s` with Euler measure `1 − 4/4 = 0`, point measures `n_x = n_y = 1/2`, index `1`, and no basepoint, so it is counted; one step along `α` and one along `β` from `p` returns to `p`, so it is not an empty rectangle. The coefficient from `x` to `y` therefore counts something other than "empty bigons and rectangles".

The smallest repair: carry the hypothesis into that sentence ("the hat differential of a nice diagram with this boundary condition squares to zero"), or say once, after the new sentences, that from there on a nice diagram is one satisfying it, so that §5.3's `HF̃(D)` inherits it. The fingerprint of §5.2 moves again with the repair, and its record entry is regenerated with it (still `strengthened`).

## C01 — `TauCeti.HeegaardRegionSystem.IsConnectedCrossingSign` is not in the Tau Ceti this repository pins

§5.2 (line 1225) and its *Needs:* line (line 1247) name the declaration as Tau Ceti's. At the pinned revision `9843f4f` the name occurs nowhere, and neither does the file that defines the boundary walk (`TauCeti/LowDimTopology/Heegaard/RegionBoundary.lean`); `TauCeti/LowDimTopology/Heegaard/Nice.lean` at the pin still says that the embedded-rectangle statement "is not proved here". The declaration and the rectangle theorem (`TauCeti.HeegaardRegionSystem.IsNice.mem_hatDomains_iff_exists_isEmptyRectangle`, `TauCeti/LowDimTopology/Heegaard/Rectangle.lean`) are on Tau Ceti's `main` (read at `2e8097d`). A reader who looks the name up at the pin finds nothing, and the condition has no other definition in the README.

Until the pin has it, define the condition in words where it is introduced (see C02) and say that the name is Tau Ceti's at a later revision than the pin; once the pin has it, add the name to the Heegaard bullet of `### From Tau Ceti`, which the change leaves without it. The description's sentence "Tau Ceti proves the rectangle case in this form" is true of Tau Ceti's `main` and not of the pin; "Tau Ceti's `main` proves …" would be right.

## C02 — The boundary condition is relative to a choice of signs of the crossings, which the sentence does not mention

"The boundary of every region without a basepoint is a single closed walk" reads as a property of the diagram. On the incidence data of `TauCeti.HeegaardRegionSystem` the boundary walk exists only after signs `σ` of the crossings compatible with the corner labels are chosen, and the cited declaration is a predicate on `σ` (`H.IsConnectedCrossingSign σ`: `σ` is compatible, and two sides of arcs on one region without basepoint lie on one cycle of the walk); the empty rectangles of Tau Ceti's theorem are taken for the same `σ`. Since the theorem holds for each such `σ`, the readings "for some signs" and "for given signs" both give true statements, but the README should choose: "for a choice of signs of the crossings compatible with the region labels, the geometric signs on a surface" would do.

## N01 — Untouched text: the *Needs:* line of §5.4 (line 1299) lists §5.5, so Layer 5 is not in build order; this is for a separate pull request.

## Previous findings

The previous AI review of this folder read another pull request (#7156 at `4fca7de`) and raised no finding. Of its remarks on text this change does not touch: C01 (a crossing-change name absent from the pin) is no longer in the README; N03 (§5.4 needs §5.5) stands and is N01 above; N01 and N02 (`TauCeti.torusKnot` in the contract, the namespace of `sliceGenus_torusKnot_of_le_two_mul_sliceGenus`) concern §3.10 and were not reread.

## Filed text

Filed text: none found.

## Verified sound

| # | Statement | Instances tried | Values computed (one side / other) | Result | Change |
|---|---|---|---|---|---|
| 1 | §5.2: with `IsNice` and the boundary condition, counted domains = empty bigons and rectangles (Props 6.9, 6.10) | one square region; one bigon; the annular "square" `A` | square: `e = 0`, `p = 1`, `μ = 1`, four distinct corners; bigon: `e = 1/2`, `p = 1/2`, `μ = 1`; `A`: two boundary walks, excluded | holds on instances; rectangle half proved on Tau Ceti `main` | none |
| 2 | §5.2: `IsNice` alone does not exclude an annulus with two corners on each circle | `A` with declared `χ = 1` | pin: `IsNice χ := ∀ r, (no basepoint) → χ r = 1 ∧ (cornerCount r = 2 ∨ 4)`, `χ` free; `A`: `e = 0`, `n_x = n_y = 1/2`, `μ = 1`, counted, grid corner `F(1,1) = F(0,0)` | true | none |
| 3 | §5.2: the boundary condition holds on every nice diagram on a surface | disc; annulus | disc: one boundary circle, one walk; annulus: two circles, two walks, and true `χ = 0 ≠ 1` so not nice on a surface | true (geometric signs) | C02 |
| 4 | §5.2: `∂² = 0` on "a nice diagram", "since by the identification above" | instance `A` of row 2 | coefficient `x → y` counts `A`, not an empty rectangle; the reason fails without the boundary condition | reason unsupported at stated generality | R01 |
| 5 | §5.2: nonzero coefficient ⇒ Hamming distance 1 or 2 (Tau Ceti) | pin declaration | `IsNice.hammingDist_eq_one_or_eq_two_of_hatCoefficient_ne_zero (h : H.IsNice χ) (hW : H.WeaklyAdmissible) (hc : hatCoefficient ≠ 0)`, `HatDifferential.lean`; no boundary hypothesis needed | holds at the pin as stated | none |
| 6 | §5.3: `HF̃(D)` of a nice diagram is the homology of the hat complex of §5.2 | lens space diagram; instance `A` | `lensSpace p q r` on the torus: regions are squares (discs), condition holds; general nice incidence data: complex not guaranteed by §5.2 as written | inherits row 4 | R01 |
| 7 | Fingerprint record: §5.2 `strengthened` | base text against head | base: no boundary hypothesis; head: hypothesis added and a *Needs:* item added | not a rewording; kind right | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.2 | no other roadmap (§5.1, Tau Ceti declarations, one source) | — | — | the changed section has no cross-roadmap citation |

- Source locators checked against the text: OSS09 Definition 3.1 (line 519), Proposition 6.9 (line 1787), Proposition 6.10 (line 1848), Theorem 6.11 (line 1879), Theorem 3.8 (line 661), Definition 4.2 and Proposition 4.3 (lines 782, 794); each states what §5.2 cites it for, for diagrams on a surface. Of the seeded sample only §5.3 is affected (through §5.2); its own locators are untouched and were not reopened.
- Library declarations opened at the pin (`9843f4f`): `HeegaardRegionSystem.IsNice` (`Heegaard/Nice.lean`), `IsNice.hammingDist_eq_one_or_eq_two_of_hatCoefficient_ne_zero` (`Heegaard/HatDifferential.lean`); `IsConnectedCrossingSign` absent. On Tau Ceti `main` (`2e8097d`): `IsConnectedCrossingSign` (`Heegaard/RegionBoundary.lean`), `IsNice.exists_isEmptyRectangle`, `IsNice.mem_hatDomains_iff_exists_isEmptyRectangle` (`Heegaard/Rectangle.lean`).
- Cross-roadmap citations: the change adds, removes and alters none; no heading, layer or id changes against the README at the merge base; `Suggested.lean` is unchanged.
- Automatic checks: all pass. Dependency check: `depcheck: 164 roadmaps, 1138 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 48c660cd03f8`. Outside the folder the pull request changes only its own fingerprint record.
- Elaboration of `Suggested.lean`: four `sorry` warnings and nothing else; the five signatures are unchanged, so the one-tactic probe was not rerun.
- Fingerprint changes: one unit, `CombinatorialHeegaardFloer.5.2`, recorded and read as `strengthened`; no unit is called `editorial`.
- The pull request's text: the title and each sentence of the description hold at this head (the failure under `IsNice` alone is row 2), except the pin of the last sentence (C01). It states that the change revises §5.2; no section, declaration or supplier is added or removed.
- Filed text: none found.

Overlap check: read HeegaardFloer (main), GeometricTopology (main), OddKhovanovHomology (main); HeegaardFloer cites this roadmap's Lane H for the nice-diagram count and owns the holomorphic comparison; nothing shared. One other open pull request changes this roadmap and its head merges cleanly with this one.

Source independence: changed passages only; 3 passages (the new hypothesis, the two explanatory sentences, the *Needs:* item) compared with 1 source (OSS09, Definition 3.1 and Propositions 6.9–6.10), none shared; largest share of the changed passage's locators OSS09; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 is Ozsváth–Stipsicz–Szabó's combinatorial `HF̂` from nice diagrams (2012), after Sarkar–Wang (2010); Layer 3 is grid homology after Manolescu–Ozsváth–Sarkar and the Ozsváth–Stipsicz–Szabó monograph (2015); Layer 4 is Némethi's lattice cohomology (2008) with Zemke (2021). Rests on the README and the sources read.

Scope: mainstream mathematics — the change adds no section, target or source; it corrects a hypothesis of §5.2, whose statements are in Ozsváth–Stipsicz–Szabó, Adv. Math. 231 (2012), read in its arXiv version 0912.0830; venue as given in the pinned Tau Ceti's references, not reverified with the publisher.

## Not verifiable

- That the full description of §5.2 (the bigon half included) holds for incidence data with the boundary condition: Tau Ceti's `main` proves the rectangle half only; the source proves both for diagrams on a surface.
- Whether `∂² = 0` actually fails on some nice incidence data without the boundary condition: no instance was computed; R01 rests on the reason given, which fails.

## Source issues

- none

## For the human reviewers

- none
