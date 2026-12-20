# Review of GeometricTopologyPartII (pull request #3784 at 508203d)

**Verdict:** needs changes

**Summary.** Needs changes, for one point of build order that the repair introduced: the needs line of §7.1 now names its supplier as "the TanglesLongKnotsAndSatellites roadmap §6.4", a wording the scheduling tools do not read, so §7.1 loses its need of Riley's polynomial once that roadmap is on main. The earlier finding is repaired: openness has its own §4.7 and the cycle §3.2 → §4.1 → §3.3 → §3.2 is gone; the new §4.7, the rewritten definition of strict boundary slopes in §5.3 and the statement moved to §5.4 are correct against Thurston's notes and Boyer–Zhang. Two small corrections and no format note; one question on §5.3 is carried over, and two points remain for the human reviewers.

## R01 (P2) — The needs line of §7.1 no longer gives §7.1 its need of TanglesLongKnotsAndSatellites §6.4

Work is scheduled section by section from the `*Needs:*` lines, read mechanically. The line of §7.1 (README line 1074) was changed from `TanglesLongKnotsAndSatellites §6.4` to "the TanglesLongKnotsAndSatellites roadmap §6.4". A citation is read only when the roadmap's name stands directly before the sign; with the word "roadmap" between them nothing is read. So §7.1, whose whole content is the dictionary with Riley's polynomial of that section, can be scheduled before it exists, and nothing reports the loss.

I checked this by reading the README with the content repository's own reader, in a copy of main to which this folder and TanglesLongKnotsAndSatellites at its open head were added. At this head §7.1 needs GeometricTopology 4.4.8 and §§2.1–2.4 only. With the line written `TanglesLongKnotsAndSatellites §6.4` it needs TanglesLongKnotsAndSatellites §6.4 as well, and nothing is unresolved.

The smallest change: write the line as it was, `*Needs:* Layer 2; TanglesLongKnotsAndSatellites §6.4; GeometricTopology 4.4.8.` Until TanglesLongKnotsAndSatellites is on main the section check reports that name as no roadmap's; that report is right about main as it is today and ends when that pull request merges, which the description already says happens first. The prose sentences that say "the TanglesLongKnotsAndSatellites roadmap" (lines 1057 and 1107) are not needs and can stay.

## C01 — Two older needs lines lose suppliers in the same way

Not changed by this revision, so not blocking, but the same test shows them. In §7.3 (line 1122) "the TanglesLongKnotsAndSatellites roadmap §§6.1–6.3; GeometricTopology 4.4.8, 4.10" gives §7.3 no need at all; written `TanglesLongKnotsAndSatellites §§6.1–6.3; GeometricTopology §§4.4.8 and 4.10` it gives all five. In §5.3 (line 985) "GeometricTopology 8.1 (loop theorem, Dehn's lemma) and 8.3 (incompressible surfaces, normal position)" gives GeometricTopology 8.1 only: the `8.3` after the parenthesis carries no sign, and this roadmap has a §8.3 of its own. Written `GeometricTopology §§8.1 (loop theorem, Dehn's lemma) and 8.3 (…)` both are read.

## C02 — Boileau–Porti's Theorem 1.1 does not state the openness that §4.7 cites it for

§4.7 (line 894) cites, beside Thurston's proof of Theorem 5.8.2, "Boileau–Porti, Chapter II, Theorem 1.1, in the arXiv version". Thurston's proof does assert it: the image under the trace map of a small neighbourhood of the complete structure is a neighbourhood of `(±2, …, ±2)` (Thurston1979 lines 2651–2662). Boileau–Porti's Theorem 1.1 in the arXiv version (BoileauPorti lines 447–450) is the statement that the deformations are parametrized by generalized Dehn filling coefficients near `(∞, …, ∞)`, attributed to Thurston, with no statement about the trace map and no proof in that version. A reader sent there for openness finds nothing. Would you keep Thurston alone for §4.7, or say that Boileau–Porti is cited for the filling theorem as a whole?

## Questions for the author

- §5.3 (line 959) states that the dual surface can be chosen `∂`-incompressible for every compact orientable irreducible `M̄`. With torus boundary this follows from incompressibility (Hatcher, Lemma 1.11). Boyer–Zhang's essential surfaces (§2) and Proposition 4.7 do not include `∂`-incompressibility. Is the statement meant only for torus boundary, as in the rest of Layer 5? Culler–Shalen's Proposition 2.3.1 could not be read.

## Previous findings

- R01 — repaired: §3.2 `*Needs:* §§1.2, 1.5, 3.1; Layer 2; SchemeAndStackFoundations §0.7`; openness is "### 4.7 Openness of the meridian traces at the complete structure", `*Needs:* §§3.2, 4.1` and the Mathlib lemma. The section check reports no cycle. The same revision reworded the needs line of §7.1, raised above as R01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 4.7 openness of `(I_{μ_i})` at `χ₀` | `k = 1`, figure-eight; general `k` | `2 cosh(u/2) = 2 + u²/4 + …`: nonconstant, open in `u`; a product of `k` one-variable open maps is open; image of a neighbourhood contains the image of its preimage in the cover | true; Thurston, proof of 5.8.2, asserts it | C02 (second locator) |
| 3.2 after the move | needs of the three remaining statements | dimension, isolated fibre point, independence of lift use §§1.2, 1.5, 3.1, Layer 2 and the fibre-dimension formula; edges read: 1.2, 1.5, 2.1–2.4, 3.1, SchemeAndStackFoundations 0.7 | no need of Layer 4; 3.3 → 3.2 only | none |
| 5.3 strict boundary slope | Boyer–Zhang §2, Definition 4.5, Proposition 4.7 (2); solid torus | definition: essential surface, not a fibre, boundary of that slope (lines 432–435); hypothesis "irreducible character, not index 2 virtually abelian" as in 4.7 (2) | agrees with the source | none |
| 5.3 Check, solid torus | `X(ℤ) = 𝔸¹`, generator ↦ `diag(t, t⁻¹)`, place `t = ∞` | trace `t + t⁻¹` has a pole; meridian trivial, trace `2`; essential surfaces are meridian discs (Hatcher 1.10); `n` parallel discs are the fibre of `(z, w) ↦ zⁿ` | meridian is a boundary slope, not strict; curve has no irreducible character | none |
| 5.4 two strict boundary slopes | figure-eight; general one-cusped hyperbolic | norm ball in `ℝ²` balanced with interior: at least 4 vertices, 2 pairs; figure-eight: `±(4μ + λ)`, `±(−4μ + λ)`, slopes `±4`, fibre slope `0` not among them; `ρ₀(Γ₀)` of finite index in a lattice, not abelian | true; Boyer–Zhang 5.2 (4), (5) | none |
| 7.1 needs line | reader run with the supplier present | head wording: no edge to TanglesLongKnotsAndSatellites; plain form: edge to its §6.4 | edge lost | R01 |
| GeometricTopology 8.5.2, new paragraph | this roadmap's §§8.4, 9.1 | §9.1 proves the cyclic surgery theorem; §8.4 takes hyperbolicity of atoroidal pieces from geometrization | the paragraph is true of this roadmap | none |

The rows for untouched statements stand as in the previous review, of `10d27b2`.

- Source locators read at the text: 6 (Thurston Theorem 5.6 and proof of 5.8.2; Boyer–Zhang §2, Definition 4.5, Propositions 4.7 and 5.2 with the remark after it; Hatcher Lemma 1.10; Boileau–Porti Chapter II Theorem 1.1).
- Library declaration opened: `AnalyticAt.eventually_constant_or_nhds_le_map_nhds`, in `Mathlib/Analysis/Complex/OpenMapping.lean` at the pin.
- Section check on this head: `sections: 0 finding(s)`; no CYCLE, UNRESOLVED or HELD line. It does not see R01, because the reworded citation is not read at all.
- Dependency check: `depcheck: 51 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Cross-roadmap citations resolved: TanglesLongKnotsAndSatellites §§6.1–6.4 at its open head; GeometricTopology 4.4.8, 4.10, 8.1, 8.3 on main.
- Elaboration: `Suggested.lean` is unchanged and elaborates at the pins with ten `sorry` warnings and nothing else; no `set_option`.
- Pull request text against this head: it states the edit of GeometricTopology 8.5.2 and its record as editorial; no sentence is contradicted. The record classifies a change that removes one remark from a needs paragraph and adds none, so `editorial` is right.
- Seeded sample in the changed passages: §§3.2, 3.3, 4.7 and the needs line of §7.1, checked as above. Nothing uses §4.7's openness through §3.2: no other needs line or route cites openness.

Overlap check: read TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs and GeometricTopology (main and this pull request's edit of 8.5.2); nothing shared changed, owners as in the previous review (Riley's polynomial: TanglesLongKnotsAndSatellites §6.4; Gordon–Luecke filling theorem and CGLS Theorem 2.0.1: DehnSurgeryIntersectionGraphs; theorem on complements: GeometricTopology 8.1).

Source independence: changed passages only: 5 passages compared with 4 sources (Thurston's notes, Boyer–Zhang, Hatcher's notes, Boileau–Porti), none shared; no layer was added, removed or reordered, so the arrangement was not compared again; largest share Thurston's notes, as in the previous review.

Research link: Layers 3–7 and 9 prove the deformation and character-variety theory of Thurston 1979, Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Boyer–Zhang 1998 and Macasieb–Petersen–van Luijk 2011; §12.3 proves Piccirillo 2020. Basis: the README, and Thurston's notes, Boyer–Zhang and Macasieb–Petersen–van Luijk, which I read.

Scope: mainstream mathematics — three-manifold topology: Culler–Shalen, Ann. of Math. 117 (1983); Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987); Gordon–Luecke, J. Amer. Math. Soc. 2 (1989); Piccirillo, Ann. of Math. 191 (2020), venues verified through Crossref; Boyer–Zhang, Ann. of Math. 148 (1998), from its running heads. No cited work is by the pull request's author.

The one section the change adds, §4.7, is a statement moved out of §3.2 at the previous review's request and is asserted in Thurston's proof of Theorem 5.8.2; it adds no target.

## Not verifiable

- Culler–Gordon–Luecke–Shalen 1987, Proposition 1.3.9 (cited in §5.4 for the two strict boundary slopes): waived, not read; the statement was checked against Boyer–Zhang's Propositions 4.7 and 5.2 instead.
- Culler–Shalen 1983, Proposition 2.3.1 (the question on §5.3): waived, not read.
- The Astérisque version of Boileau–Porti: not read; C02 rests on the arXiv version, which is the one the README cites.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders reports the record of the change to GeometricTopology 8.5.2 under `goals/fingerprint-changes/`; the repository requires that record of every pull request that changes what an existing section's needs paragraph says, so it belongs to the edit of GeometricTopology that the pull request carries.

## Source issues

- none

## For the human reviewers

- Scope: §8.4 derives the hyperbolicity of atoroidal pieces from `TauCeti.GeometrizationConjecture`, so the proof of the cyclic surgery theorem rests on geometrization, which GeometricTopology states and whose proof no roadmap plans. GeometricTopology 8.5.2 now says so, by this pull request's edit.
- Not tested: Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Goldman's book, Thurston's norm memoir and Milnor 1966 could not be read; their locators and wording were not compared. Thurston's notes, the largest share, were read.
