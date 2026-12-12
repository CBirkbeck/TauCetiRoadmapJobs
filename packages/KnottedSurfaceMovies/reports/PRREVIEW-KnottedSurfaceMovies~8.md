# Review of KnottedSurfaceMovies (pull request #3921 at ea0ea68)

**Verdict:** accepted

**Summary.** Accepted: no finding. The change since `d5991d8` repairs all three small corrections and both format notes of the previous review: 1.2 now owns the cornered and unoriented cases that SurfacesInFourManifolds does not state, the corners that gluing creates are rounded by TangentialBordism §2.1, the first specialization of 4.5 bounds the depth, and the canopolis of 4.4 is that of Foams §7.1. Two small corrections remain, none blocking: the independence argument of 1.3 needs the corner collar to lie inside the collar of `∂M`, and the description does not name the two new suppliers. Roseman 1998 and Smale 1959 still could not be read legally, which is left to the human reviewers.

## C01 — The independence of the rounding in 1.3 holds only when the corner collar lies inside the collar of `∂M`, which the text does not say

In 1.3 (lines 206–209) the rounding is done "in a collar of the corner disjoint from `E` and its collar", and the comparison diffeomorphism, "fixed away from the corner collar", is said to fix "therefore … every tangle and cobordism rel `E`". The inference needs every tangle and cobordism to stay out of the corner collar. Convention 2 gives this only inside the image of `c_M`, where a tangle equals `c_M(E × [0, 1))`; a collar of the corner is a neighbourhood of `∂S` in `M` and contains interior points, so if it reaches beyond the image of `c_M` a tangle may pass through it, and a diffeomorphism that is the identity only outside the collar need not fix that tangle. One clause repairs it: take the corner collar inside the image of the collar of `∂M` (the collar of the rounded `M` being chosen to contain it), disjoint from the collar of `E`; then Conventions 2 and 4 keep every tangle and cobordism out of it. The sentence of 4.4, "independent of the rounding as in §1.3", then holds for `F` with `c_F` in the same way.

## C02 — The description does not name the two suppliers this head adds

The description's last prose sentence reads "It builds on KhovanovHomology §§7.5 and 8.4–8.6 for the local analysis, and on the CerfTheory and SurfacesInFourManifolds roadmaps", and its summary block names GeometricTopology and SurfacesInFourManifolds. This head adds TangentialBordism §2.1 (corner rounding; Convention 5, 1.3, 4.4) and Foams §7.1 (canopolis structures; 4.4) to the *Needs:* lines and the supplier contracts. Add, for example, "and on TangentialBordism §2.1 for corner rounding and Foams §7.1 for the canopolis structure". Both are on main, so nothing changes in the merge order.

## Previous findings

The previous report (of `d5991d8`) had no finding (no R-numbered remark). Its small corrections and format notes at this head:

- C01 (SurfacesInFourManifolds cited for cornered and unoriented cases) — repaired: "for `∂M = ∅` and oriented `Σ` they apply as stated, and otherwise the following are this roadmap's own targets: neat embeddings of `Σ` in the cornered `W` …, equivalence rel boundary without orientations, and isotopy extension".
- C02 (gluing produces corners) — repaired: "the face gluing has corners along `∂S` …: round them by TangentialBordism §2.1's corner rounding"; 4.4 likewise. The justification of independence lacks one clause (C01 above).
- C03 (depth in the first specialization of 4.5) — repaired: "contained in `int(F × J) × [0, 1]`", with "`J` a compact interval" and "the affine rescaling `J ≅ I` of the depth".
- N01 (canopolis not tied to Foams) — repaired: "form a canopolis in the sense of Foams §7.1"; the *Needs:* line and a supplier contract name it.
- N02 (garbled phrase in 4.5) — repaired: "the movie theorem for oriented link cobordisms".

## Verified sound

| Statement | Instances tried | Values computed (README side / computed side) | Result |
|---|---|---|---|
| Convention 4, equivalence | `∂M = ∅`, `Σ` oriented; `∂M ≠ ∅`; `Σ` a Möbius band | supplier's relation only in the first case / SurfacesInFourManifolds §5.1 at 0243e35: half-space models, "two oriented neat submanifolds" | sound (repaired) |
| 1.2 own targets and route | isotopy rel boundary in cornered `W` | moving part compact in `int W` / §5.2's route works on boundaryless interiors and extends by the identity; orientation enters §5.1 only as a clause | sound |
| Convention 5, rounding of `F × I` | `F = D²`; `F` closed | rounded by product rounding / TangentialBordism §2.1 rounds `M × N` for manifolds with boundary; closed `F`: no corner | sound |
| 1.3 rounding after face gluing | two balls glued along a disc `S ⊊ ∂M_i`; `S` a union of components | corner circle `∂S ⊂ ∂M`, disjoint from `E` / supplier: "gluing along part of a boundary", independence up to a diffeomorphism fixed off a corner collar; second case: no corner | sound |
| 1.3 independence clause | tangle through an interior point of the corner collar outside `im c_M` | "fixes every tangle" / moved when the collar exceeds `im c_M`; fixed when inside, by Convention 2 | C01 |
| 4.4 gluing along an arc | two discs along a proper arc; annular closure | corners at the two ends, rounded / GeometricTopology §1.3 Check: "a disc with corners at the two ends of the arc"; codimension two in dimension 2 | sound (repaired) |
| 4.4 canopolis | signed and unsigned boundary points | Foams §7.1 structure, both settings / Foams Layer 7: signed points for oriented Bar-Natan, unsigned for unoriented; Bar-Natan §8.2: `Cob⁴` over tangle diagrams | sound |
| 4.5 links in `ℝ³` | unknot at depth 5 over the disc; isotopy leaving a box | in `int(F × J)` for `J ∋ 5`, rescaled to `I` / compact union of the isotopy's surfaces lies in a larger box `F' × J'`; earlier counterexample gone | sound (repaired) |

The rows of the previous review for untouched statements stand as in that review, of `d5991d8`.

- Source locators checked against the text: 1 (Bar-Natan, §8.2 and Definition 8.1, Bar04 lines 1412–1452: the canopoly `Cob⁴` over the planar algebra of tangle diagrams, taken modulo isotopies).
- Library declarations opened at the pin: none new; the change touches no Lean statement.
- Cross-roadmap citations resolved in the changed passages: 9, all present (TangentialBordism §2.1, corner rounding bullet; Foams §7.1 and Layer 7; GeometricTopology §1.3, face gluing and its Check on discs; KhovanovHomology §§7.3, 7.5; SurfacesInFourManifolds §§1.2, 5.1, 5.2 and its scope sentence at 0243e35; CerfTheory §1.3). Neither TangentialBordism nor Foams cites this roadmap. The ids the consumers cite (§§3.1, 3.2, 4.2, 4.4, 4.5) are unchanged.
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no error and no warning (three definitions with real bodies, no `sorry`, no theorem to probe); signatures `MorseEvent : Type`, `MorseEvent.index : MorseEvent → ℕ`, `morseEulerCount : List MorseEvent → ℤ` agree with 2.2.
- Title and description read against this head (the live text): the title is right, the roadmap is new; each sentence holds at this head; the two added suppliers are unstated (C02).

Overlap check: read SurfacesInFourManifolds, GlNLinkHomologyFunctoriality, AnnularKhovanovHomology, EquivariantKhovanovHomology, KhovanovHomology, CerfTheory, and the new suppliers TangentialBordism and Foams; the cornered and unoriented neat embeddings and isotopy extension now owned in 1.2 are excluded by SurfacesInFourManifolds' scope; corner rounding stays with TangentialBordism and the canopolis structure with Foams, this roadmap owning only the instance of tangle cobordisms; nothing shared.

Source independence: changed passages only: 6 passages (Conventions 4 and 5, the paragraph of 1.2, 1.3, 4.4, the first bullet of 4.5) compared with 1 source (Bar-Natan 2005, §8.2), none shared; the other changed passages cite roadmaps only; largest share Bar-Natan 2005, 6 of about 38 locators, contents independent as in the previous review (no layer added, removed or reordered). Roseman 1998, Smale 1959 and the two Carter–Saito texts could not be read.

Research link: Layers 2–4 are the movie presentation and completeness theorems (Carter–Saito 1993; Roseman 1998) that Jacobsson (2004) and Bar-Natan (2005) use for functoriality of Khovanov homology, Ehrig–Tubbenhauer–Wedrich (2018) for colored link homologies, Queffelec–Wedrich (2021) in thickened surfaces, Hughes–Kim–Miller (2020) for surfaces in 4-manifolds; rests on the README's references and the texts read.

## Not verifiable

- Smale 1959, Theorem B (Check of 4.5): the DOI's landing page at the publisher refuses access; no legal copy found (not in a changed passage).
- Roseman 1998, Theorem 1 and §§1–2 (4.2, 4.3): the DOI resolves to a host in no licence class (not in a changed passage).
- Carter–Saito 1993; Carter–Saito, *Knotted surfaces and their diagrams*; Carter–Rieger–Saito 1997; Swenton 2001; Kearton–Kurlin 2008: not readable, as in the previous reviews; not in a changed passage.

## Source issues

- none

## For the human reviewers

- Licence: Roseman 1998 (Banach Center Publ. 42) resolves to a host the sources service does not classify, and Smale 1959 to a page that refuses access; their locators (README §§4.2–4.3, Check of 4.5, References) were not checked against the text.
