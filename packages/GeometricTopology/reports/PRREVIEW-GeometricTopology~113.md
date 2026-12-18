# Review of GeometricTopology (pull request #7156 at cd2ae56)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 177 changed lines since `84200f8`. I checked the new §6.6 in full: the definition of a slice-torus invariant, the identification of the slice genus with the cobordism distance to the unknot, the Milnor theorem from a sharp slice bound, Livingston's and Lewark's consequences and both Checks. I also checked the rewritten sentences in 4.8.3, the 6.5 Check, Downstream consumers and Scope and ownership, and the two new `Suggested.lean` theorems. Every statement holds on the instances I computed, and every Livingston and Lewark locator says what it is cited for. The Lean statements match the README, elaborate, and none of them can be closed with one tactic. No finding blocks acceptance. There are four small corrections: the claim that §6.6 is "the one proof" of the Milnor conjecture, the notation `−T(2, 3)` in one proof route, an out-of-date module docstring, and an inherited gap in untouched text. There is also one format note. Nothing is left for a human to decide.

## C01 — §6.6 is not "the one proof of the Milnor conjecture in the library"

The sentence at lines 7699–7700 ("This is the one proof of the Milnor conjecture in the library") would lead a reader to think no other proof exists. Two exist. First, the pinned Tau Ceti already proves the grid-link form: `TauCeti.GridLink.unknottingNumber_toGridLink_torusLink` (`KnotTheory/Grid/TorusLink/Milnor.lean`) computes the unknotting number of the standard grid of `T(p + 1, q + 1)` from `|τ| ≤ u`. CombinatorialHeegaardFloer §3.7 keeps that form at this head as a separate argument. Second, GlNLinkHomologyFunctoriality (open, #3771) proves the slice-genus form from its own hypotheses: see its README §9.3 and its `sliceGenus_torusKnot_of_isSliceTorusBound` in `Suggested.lean`, Layer 9.

That roadmap consumes this one: its §9.3 needs GeometricTopology §§4.3, 4.11 and Layer 6.1. So §6.6 is the earlier owner, and GlNLinkHomologyFunctoriality should cite it rather than the other way round. Its hypotheses (`ν(unknot) = 0` and the bound along knot cobordisms) give `ν ≤ 2g_s` through `cobordismDistance_unknot_eq_sliceGenus`, so §6.6's theorem contains its statement.

Two edits would make this right:
- In the README: "This is the library's derivation of the slice-genus form for knots in `S³` from such an invariant; the grid-link form of CombinatorialHeegaardFloer §3.7 is a separate statement."
- Optionally, a sentence in the description saying that GlNLinkHomologyFunctoriality §9.3 is to cite §6.6 when it is rebased.

## C02 — The crossing-change route writes the concordance inverse as `−K`, which in this README means the reverse

In the third bullet of "Consequences for slice-torus invariants" (lines 7731–7734), `−T(2, 3)` and `−K₋` are meant as concordance inverses. But in 6.1 (lines 7105–7106), and in the two bullets just above, the inverse is `−K̄` and `−K` is the reverse. Read that way, `−T(2, 3)` is `T(−2, −3)`, the reverse of the right-handed trefoil (4.11). That knot is again right-handed and has no negative crossing to change. The value `ν(K₊) − 2 − ν(K₋)` holds only for the mirror-reverse. Livingston's `−K` in Corollary 3 is this README's `−K̄`. Write `−T̄(2, 3)` (the left-handed trefoil) and `−K̄₋`.

## C03 — The module docstring of `Suggested.lean` does not mention the two Layer 6.6 statements

Lines 40–127 of `TauCetiRoadmap/GeometricTopology/Suggested.lean` list the statements whose proofs are this roadmap's targets, and the headlines that cannot be stated at the pins. The docstring does not name `cobordismDistance_unknot_eq_sliceGenus` or `sliceGenus_torusKnot_of_le_two_mul_sliceGenus`, both §6.6's own. It also does not say that the unknotting half of §6.6 cannot be stated: that is `g_s ≤ u` and `u(T(p, q)) = (p − 1)(q − 1)/2` for knots in `S³`. The reason is that the pinned unknotting number belongs to grid links only (`TauCeti.GridLink.unknottingNumber`), as the docstring's own bullet on Kondo's theorem says. One clause for each would bring it up to date.

## C04 — Untouched text: Scope and ownership names FourManifolds' contract `gap:tangent-microbundle-stable-classifier` and leaves it to nobody

The README on `main` already says (line 10956) that this contract for the stable tangent microbundle and its classifying map, addressed to this roadmap, "is met by neither". The change does not touch or affect that text. In a separate pull request, either state it here as a new section at the end of Layer 11 for FourManifolds to cite, or have FourManifolds state it itself.

## N01 — The bookkeeping lists do not mention §6.6

`### From Tau Ceti` in Exact supplier contracts (line 11036) does not list `TauCeti.torusKnot` or `TauCeti.cobordismDistance`, which §6.6's *Needs:* line and `Suggested.lean` use. Layer 6's Examples and Dependencies (lines 7760–7783) do not mention §6.6 or its inputs (4.3.5, 4.11). One line in each would do.

## Previous findings

The previous review on file for this folder is of another pull request's change (#6794 at 108139c). The sections it reviewed (1.7.3, 1.7.4, 9.3.1) are not in this head. A search for their headings and for "Wall nonadditivity" and "AxiomsMF" finds nothing.

- R01, R02, C01, C02, C03, N01 of that review: not applicable. They concern text this pull request does not contain.
- C04 (the inherited gap `gap:tangent-microbundle-stable-classifier`, line 10956): not repaired. The text is untouched, so it is carried here as C04.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.6 definition (slice), (torus) vs Lewark, Definition in §1 | `2τ`, `−σ` | `2τ(T(2,3)) = 2 = 1·2`; `−σ(T(3,7)) = 8 ≠ 12 = 2·6`, so `−σ` is excluded | matches lewark2014 lines 71–75 | none |
| Convexity and pointwise limits | `½·2τ + ½·s` | homomorphism; `≤ 2g_s`; value at `T(2,3)`: `½·2 + ½·2 = 2` | true | none |
| `cobordismDistance_unknot_eq_sliceGenus` | unknot; trefoil; reversed knot | U: `0 = 0` (`cobordismDistance_self`, `sliceGenus_unknot`); `T(2,3)`: `1 = 1`; both sides depend only on the image | true; Tau Ceti says it is not formalized | none |
| Crossing change is a genus-one cobordism; `g_s ≤ u` | `T(2,3) → U`; `T(2,5)` | `χ = −1 + −1 = −2`, connected, two circles → genus 1; `g_s(T(2,5)) = 2 ≤ u = 2` | true (Lewark, Lemma 5.2, Fig. 5) | none |
| Milnor theorem, README and Lean | `(1,q)`; `(2,3)`; `ν = −σ` at `(2,5)`, `(3,7)` | `(1,q)`: `0`, `toNat 0`; `(2,3)`: `2 ≤ ν ≤ 2g_s ≤ 2 → 1`; `−σ(T(2,5)) = 4 → g_s = 2`; `8 < 12`, so it does not apply at `(3,7)` | true; Lean drops `ν(T) = (p−1)(q−1)`, which follows at once | none |
| Integer division in the Lean conclusion | parities of coprime `p, q` | both odd → both factors even; one even → the other factor even; `(2,3) → 2`, `(3,5) → 8` | no junk value | none |
| `hν` when `g_s = ⊤` | knot with no slice surface | `hν` says nothing there; `g_s ≤ g` (6.1) makes `g_s(T(p,q))` finite | true | none |
| Subsurfaces of torus-knot surfaces | `F` of `T(2,3)` with `G` = `F` minus a collar; `G` a disc | `g(G) = 1 → ν = 2`, the torus value; disc → unknot, `ν = 0`; `χ(F∖G) = −2(g(F) − g(G))` | true; `F∖int G` connected (every component meets `K`) | none |
| Positive-braid formula | `σ₁³`; `σ₁σ₂`; `10₁₃₉` | `1+3−2 = 2`; `1+2−3 = 0` (unknot); `1+10−3 = 8`, `g = 4` | true (Lewark, Lemma 5.4; Livingston, Cor. 7) | none |
| `|ν| ≤ 2g_s`; cobordism bound | left trefoil; `U → T(2,3)` | `|−2| ≤ 2`; `|0 − 2| ≤ 2·1` | true (Lewark, Prop. 5.1) | none |
| Crossing-change inequality | `T(2,3) → U`; `4₁ → U` | `2 − 0 = 2 ∈ [0,2]`; `0 − 0 = 0` | true; notation of the route | C02 |
| Slice-Bennequin for braids | `σ₁⁻³`; `σ₁σ₂⁻¹σ₁σ₂⁻¹` | `−2 ≥ 1−3−2 = −4`; `0 ≥ 1+0−3 = −2` | true; route of Lewark, Prop. 5.6 | none |
| Check: `−σ(T(3,7)) = 8` | exponents `i/3 + j/7` | in `(½, 3/2)`: 10 of 12 (not `≈0.476`, `≈1.524`); `σ = −10 + 2 = −8` | true | none |
| Check: `−σ` on `T(2,3)`, `T(3,4)` | same rule | `5/6, 7/6 → −2`; six exponents in `0.58–1.42 → −6` | true | none |
| Check: `10₁₃₉` | Livingston, Example 8 | 3 strands, 10 letters; `ν = 8`, `g_s = g = 4` | true | none |
| "the one proof in the library" | pinned Tau Ceti; GlNLinkHomologyFunctoriality §9.3 | grid form proved at the pin; `sliceGenus_torusKnot_of_isSliceTorusBound` at #3771's head | overstated | C01 |
| Module docstring | new 6.6 statements | not named; no smooth unknotting number at the pin | out of date | C03 |
| 4.8.3, Scope and Downstream consumers (rewritten) | against 6.6 and CombinatorialHeegaardFloer §3.10 | all three: Milnor consumed as stated, derived in 6.6 from `ν`, with `ν = 2τ` from §3.10 | consistent | none |
| 6.5 Check (rewritten) | signature at `T(3,7)` | `8 < 12` | true | none |
| 4.11 (sample; supplier of 6.6) | what 6.6 uses | closure of `(σ₁⋯σ_{p−1})^q` for `p, q ≥ 2`; genus `(p−1)(q−1)/2`; unknot for `|p| ≤ 1` | states what is used | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.8.3 | CombinatorialHeegaardFloer §3.10 | yes, at this head | yes: `2τ ≤ 2g_s` and `2τ(T(p,q)) = (p−1)(q−1)`, then applies §6.6 | a consumer named; not a *Needs:* item |
| Scope and ownership (Milnor bullet) | CombinatorialHeegaardFloer §3.10, Lane K | yes (Lane K is its Layer 2) | yes | "not a supplier here" |
| Downstream consumers | CombinatorialHeegaardFloer §3.10 | yes | yes | |
| 6.6 | no other roadmap; Tau Ceti `torusKnot`, `sliceGenus`, `cobordismDistance`, `unknot`, `BraidWord.closure` | all at the pin | yes | |

Downstream use: CombinatorialHeegaardFloer §3.10's application of `sliceGenus_torusKnot_of_le_two_mul_sliceGenus` to `ν = 2τ`, 5 clauses. `ν` on every smooth knot → CombinatorialHeegaardFloer §§2.1–2.3, 3.5; `ν ≤ 2g_s` → its §3.10 (`|τ| ≤ g_s`); torus value → its §3.10 with Tau Ceti `GridDiagram.two_mul_tau_torusLink`; coprime `p, q ≥ 1` and `T(p,q)` → `TauCeti.torusKnot`; conclusion → `TauCeti.sliceGenus` in `ℕ∞`.

- Source locators checked against the text: 14 (Livingston, Theorem 1, Corollaries 2, 3, 7, 11, Theorem 4, Example 8; Lewark, Definition in §1, Proposition 5.1 (i)–(ii), Lemma 5.2, Proposition 5.3, Lemma 5.4, proof of Proposition 5.6). Venues: Geom. Topol. 8 (2004) 735–742 from the article's header; Adv. Math. 260 (2014) 59–83 from the arXiv journal reference.
- Library declarations opened at the pin: `TauCeti.torusKnot` (`KnotTheory/TorusKnot.lean`), `TauCeti.sliceGenus` and `TauCeti.SmoothSliceSurface` (`KnotTheory/Slice/Genus.lean`), `TauCeti.cobordismDistance`, `TauCeti.KnotCobordism`, `cobordismDistance_self` and `cobordismDistance_comm` (`KnotTheory/Cobordism/Basic.lean`), `TauCeti.unknot` (`KnotTheory/SmoothCircle.lean`), `TauCeti.BraidWord.closure` (`KnotTheory/BraidWord/PDCode.lean`), `GridLink.unknottingNumber_toGridLink_torusLink` and `GridDiagram.two_mul_tau_torusLink` (`KnotTheory/Grid/TorusLink/`).
- Record: 11 layers at the merge base, none removed, retitled or added. The 11 deleted lines only reword who proves the Milnor conjecture; no item, Check or statement is removed.
- Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: exit 0, 40 warnings, all "declaration uses `sorry`"; no `set_option`. Elaborated types of the two new theorems compared with the README: same hypotheses; Lean omits the immediate second conclusion.
- One-tactic probe (`simp`, `rfl`, `exact?`) on both new theorems: none closes (`exact?` finds only the probe's own sorried copies).
- Dependency check: "depcheck: 41 roadmaps, 145 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Automatic checks: all passed at the worker; one supplier gap inherited from `main` (C04).
- Other open pull requests changing this folder (#1791, #5417, #6794): none conflicts with this one inside the folder.

Overlap check: I searched for the shared objects in GeometricTopologyPartII, TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations and SurfacesInFourManifolds (open), and in GraphManifolds, SurfacesInFourManifolds and TeichmullerGeometry (main). By object, I read GlNLinkHomologyFunctoriality and EquivariantKhovanovHomology (open). Shared: the slice-torus axioms and the Milnor conjecture derived from them. GeometricTopology §6.6 owns them, because this roadmap is on `main` and is a supplier of GlNLinkHomologyFunctoriality, whose §9.3 should cite §6.6 (C01). Nothing else is shared.

Source independence: changed passages only; 6 passages of §6.6 compared with 2 sources (the definition, the routes of Theorem 4, Corollaries 3 and 7, Proposition 5.6, and the docstring). The longest shared run is 6 words, "two double points of opposite signs", which the mathematics forces. Largest share of the new locators: Livingston, 7 of 14. No layer is added, removed or reordered, so the contents were not compared.

Research link: §6.6 is the axiomatic slice-torus theory of Livingston (2004) and Lewark (2014), with which `2τ`, Rasmussen's `s` and Lobb's `s_N` give the Milnor conjecture of Kronheimer–Mrowka (1993); it rests on the README's sources and on Lewark §§1, 5 read.

Scope: mainstream mathematics — the added section states Livingston, Geom. Topol. 8 (2004) 735–742 (article header read), and Lewark, Adv. Math. 260 (2014) 59–83 (arXiv journal reference, DOI 10.1016/j.aim.2014.04.003); the roadmap is on `main`; no cited author is the pull request's author.

## Not verifiable

- The published numbering of Lewark's article was not compared with arXiv v3; the README cites v3, which is the version read.

Automatic checks set aside as false positives: when I reran the automatic checks, the rule that a pull request changes nothing outside the roadmap folder under review (it keeps other roadmaps from receiving unreviewed edits) flagged the changes to CombinatorialHeegaardFloer and EquivariantGlNLinkHomology; this pull request owns those two folders, and each has a review of its own.

## Source issues

- **Misprint** in lewark2014 at the proof of Proposition 5.6, p. 13: the source says `1 + w − n` equals the slice genus of the closure by Proposition 5.5; it should be twice the slice genus, as Proposition 5.5 states; affects nothing.

## For the human reviewers

- none
