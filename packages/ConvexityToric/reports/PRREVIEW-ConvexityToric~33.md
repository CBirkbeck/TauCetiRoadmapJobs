# Review of ConvexityToric (pull request #4352 at 36aec1b)
Folder: `TauCetiRoadmap/SymplecticGeometry/ConvexityToric/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `22651bd`: main was merged into the branch, and with it four `*Needs:*` lines (the Liouville measure of 4.1, the level bundles of 4.1, 4.2 and 5.2) cite DifferentialGeometry and Orbifolds by their present section numbers instead of the former ones. Each new citation exists in the cited roadmap and states what the section uses, the file elaborates with `sorry` as its only warning, and the dependency check reports no problem. Accepted, with no finding, no small correction and no format note. Two points remain for the human reviewers: the choice of terminology and the host of one source.

## Previous findings

The previous review, of `22651bd`, had no finding (R), no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement (cited by the changed passage) | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Liouville measure normalisation and scaling by r^n (4.1, Checks above the changed `*Needs:*` line, README lines 676–683) | unit square, ω = dx∧dy and 2dx∧dy; n = 1, r = 2; a point (n = 0) | ωⁿ/n! gives mass 1 and 2; r^n = 2 agrees with the second; ω⁰/0! = 1 on a point; product of two unit squares 1·1 = 1 | true; densities are what DifferentialGeometry 5.5a supplies | none |
| Weighted-circle Check of 4.2 (README lines 761–762), resting on Orbifolds Layer 5's full-isotropy integral | ℂ², common weight k, level c; k = 1, 2 | level is the sphere \|z\|² = 2c/k, effective quotient CP¹ of area 2π(c/k); divided by the kernel order k: 2πc/k²; k = 1: 2πc, 2πc; k = 2: πc, πc/2 | true, both values as stated | none |
| Reduced-area Check of 4.2 (README lines 757–758) | reversed diagonal circle on ℂ², levels c and c+δ | area 2πc and 2π(c+δ); difference +2πδ; the opposite curvature sign would give −2πδ | true | none |

The rows for the untouched statements stand as in the previous review, of `22651bd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 (Liouville measure) | DifferentialGeometry §5.5a | yes: "5.5a Densities, for every finite-dimensional real model" | yes: densities, their integral and its agreement with the integral of top forms | DifferentialGeometry's opening says a citation of the former 5.5 resolves to 5.5a (densities) and 5.5b |
| 4.1 (level bundles) | Orbifolds §4.1 | yes: "4.1 Orbibundles" | yes: real, complex and principal orbibundles, pullbacks, connections | former label "O4, item 1"; Orbifolds' table of former labels gives the same section |
| 4.1 (level bundles) | Orbifolds O4-N/S/R/K/W/T and O5 (wording unchanged) | yes: §§4.3, 4.4, 4.5, 4.7, 4.8, 4.9–4.9c and Layer 5, whose headings keep the letters | yes | resolved through Orbifolds' former-numbering paragraph |
| 4.2 | Orbifolds §4.8 | yes: "4.8 The simplicial Chern–Weil comparison (O4-W)" | yes: curvature class of an invariant connection on the nerve | was "O4-W" |
| 4.2 | Orbifolds §§4.9–4.9c | yes: 4.9, 4.9a, 4.9b, 4.9c, each marked O4-T | yes: fat–thin comparison, rational coarse comparison, principal torus bundles and their classifier (4.9c names ConvexityToric's character lattice as the datum) | was "O4-T" |
| 4.2 | Orbifolds Layer 5 | yes: "Layer 5: Weighted integration, Thom classes and rational duality" | yes: integration weighted by the full isotropy order | was "O5" |
| 4.2 | HamiltonianReduction R3; SmoothBundlesConnections B6.2–B6.3; DifferentialGeometry Layer 6 (unchanged in the line) | yes: R3 and R3.0e; B6.2, B6.3; Layer 6 | yes | at this head |
| 4.1 | SmoothBundlesConnections B2.4; HamiltonianReduction R3 (unchanged in the lines) | yes: "B2.4 Measures from smooth densities"; R3 | yes | at this head |
| 5.2 | HamiltonianReduction R3 | yes: "R3: regular reduction and its universal property", with "R3.0e Locally free levels: the orbifold presentation" | yes: reduction at a locally free level as an orbifold with its reduced form, which the weighted-oscillator slice charts consume | unchanged in the line; read at this head |
| 5.2 | Orbifolds Layers 1–5 | yes: Layers 1 to 5 | yes: presentations, charts, orbibundles, forms, weighted integration | was "O1–O5" |

- Change read line by line: 4 lines replaced (README lines 685, 717, 766, 949), each a supplier citation inside a `*Needs:*` line; all four are identical to the same lines of the README on main, so they are main's own text arriving by the merge. No statement, Check, locator or Lean line changed.
- Cross-roadmap citations resolved at this head: 9 rows above (DifferentialGeometry 2, Orbifolds 5, HamiltonianReduction 1, SmoothBundlesConnections 2 sections), all found. The former Orbifolds labels the untouched text still uses (O1–O5, O4-T, O5 in lines 694–698, 777, 958–980, 1119–1156) resolve through Orbifolds' "Former label | Now" table and need no change.
- Elaboration of `Suggested.lean` at the pins: exit 0, five `sorry` warnings, nothing else; no Lean line changed since `22651bd`, 0 declarations removed, added or restated.
- Dependency check output: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`.
- Record kept: the 5 layers of the README at the merge base are at the head with their ids and subjects (Layer 2's title differs only by the renamed term); the three kept anchor lines before Layer 2, 2.1 and 3.3 are in place.
- Changes outside the pull request's own roadmap folders against main: none (the diff against main, with the pull request's folders and the family index excluded, is empty).
- Pull request text against the head: the change since `22651bd` is main merged in and alters nothing the title or description describes; "Lines are not rewrapped" and "Only comments change in the Suggested.lean files" still hold for this folder.
- Overlap facts: no other open pull request changes this roadmap, no cited id is dropped by one or defined only by an open revision, and this pull request drops none of this roadmap's ids.

Overlap check: read HamiltonianReduction, GeometricQuantization, SymplecticGeometry (family index); nothing shared: the change moves no ownership, and Orbifolds §4.9c itself says ConvexityToric supplies only the character-lattice datum.

Source independence: changed passages only; the 4 changed lines are supplier citations with no prose and no source locator, so 0 passages were compared with 0 sources; largest share Cannas da Silva, 13 of about 63 locators, as in the previous review; arrangement not compared (the change adds, removes and reorders no layer).

Research link: the headline targets are the convexity theorems of Atiyah (1982), Guillemin–Sternberg (1982) and Kirwan (1984), the Duistermaat–Heckman theorem (1982), and the classifications of Delzant (1988) and Lerman–Tolman (1997); from the README's references and overview.

## Not verifiable

- The seeded sample of source locators falls in no changed passage (the changed lines carry no locator), so no source was opened in this round.
- The Hilgert–Neeb–Plank and Kirwan locators stand in sentences the change does not touch and were not opened.

Automatic checks set aside as false positives: the scan for leftover HTML anchor lines flagged the three `<a id="…"></a>` lines before the Layer 2, 2.1 and 3.3 headings, which hold those headings' former anchors and are the form a kept anchor takes.

## Source issues

- none

## For the human reviewers

- **Terminology.** The pull request replaces the term "moment map" by "momentum map" across the symplectic roadmaps while Tau Ceti's declarations keep `MomentMap` in their names; README prose and library names then differ. Whether to adopt the term is yours.
- **Licence.** Cannas da Silva's notes were read (in an earlier review) from the ETH page the README links (`~acannas`); the sources service accepted it as an author's page only after the account name was supplied as a name variant. Please confirm the host.
