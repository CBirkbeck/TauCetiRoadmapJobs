# Review of GeometricTopology (pull request #7156 at cd2ae56)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 177 changed lines since `84200f8`. I checked the new §6.6 in full (the definition of a slice-torus invariant, the slice genus as cobordism distance to the unknot, `g_s ≤ u`, the Milnor theorem from a sharp slice bound, Livingston's and Lewark's consequences, both Checks), the rewritten sentences of 4.8.3, 6.5, Downstream consumers and Scope and ownership, and the two new `Suggested.lean` theorems against the pinned definitions. Every statement holds on the instances computed, every Livingston and Lewark locator says what it is cited for, and the Lean statements elaborate, match the README and are not closed by one tactic. No finding blocks acceptance. There are six small corrections (the "one proof" sentence, the notation `−T(2, 3)`, the normalisation of `s_N`, the orientation of `K` in the subsurface route, the module docstring, an inherited gap in untouched text) and one format note. Nothing is left for a human to decide.

## C01 — §6.6 is not "the one proof of the Milnor conjecture in the library"

The sentence in the Milnor paragraph of 6.6 (lines 7699–7700), "This is the one proof of the Milnor conjecture in the library", tells a reader that no other derivation exists. Two do. The pinned Tau Ceti proves the grid-link form, `TauCeti.GridLink.unknottingNumber_toGridLink_torusLink`, which CombinatorialHeegaardFloer §3.7 keeps as a separate statement at this head. And GlNLinkHomologyFunctoriality (open, a new roadmap) proves the slice-genus form in its §9.3 from its own "slice-torus bounds", with `sliceGenus_torusKnot_of_isSliceTorusBound` in its `Suggested.lean`; its hypotheses (vanishing on the unknot, the bound along knot cobordisms, the torus values) give `ν ≤ 2g_s` through `cobordismDistance_unknot_eq_sliceGenus`, so §6.6's theorem contains that statement.

This roadmap is on `main` and is a supplier of that one (its §9.3 needs GeometricTopology §§4.3 and 4.11), so §6.6 is the owner and the citation is that roadmap's to add. Here, the sentence would be true as "This is the library's derivation of the slice-genus form for knots in `S³` from such an invariant; the grid-link form of CombinatorialHeegaardFloer §3.7 is a separate statement."

## C02 — The crossing-change route writes the concordance inverse as `−K`, which in this README is the reverse

In the third bullet of "Consequences for slice-torus invariants" (lines 7731–7734), `−T(2, 3)` and `−K₋` are meant as concordance inverses, as in Livingston's proof of Corollary 3, where `−K` is the mirror-reverse. In this README the inverse is `−K̄` (6.1, "the inverse of `[K]` is `[−K̄]`", and the two bullets just above). Read in the README's notation, `−T(2, 3)` is the reverse of the right-handed trefoil, which has no negative crossing to change, and `ν(K₊ # (−T(2, 3)) # (−K₋))` is not `ν(K₊) − 2 − ν(K₋)`. Write `−T̄(2, 3)` (the left-handed trefoil) and `−K̄₋`.

## C03 — The slice-torus `s_N` is the normalised one, not the `q`-shift itself

The opening paragraph of 6.6 (line 7667) says "Rasmussen's `s` and Lobb's `s_N` are slice-torus invariants". In the source the section cites, the invariant read off the filtered `sl_N`-homology is the even `q`-shift `s′_N(K)`, and the slice-torus invariant is its normalisation `s_N = s′_N/(1 − N)` (Lewark, Proposition 2.6 and the statement of Theorem 3). The unnormalised shift takes the value `(1 − N)(p − 1)(q − 1)` on `T(p, q)` and fails (torus) for `N ≥ 3`. A reader who takes `s_N` from the roadmaps that construct it needs to know which is meant: "Lobb's `s_N` in Lewark's normalisation (the `q`-shift divided by `1 − N`)".

## C04 — The subsurface route needs `K` oriented as the boundary of `G`, or the invertibility of torus knots

In "Subsurfaces of torus knot surfaces" (lines 7706–7716) the knot `K` "bounds a subsurface `G ⊂ F`" with no orientation named, and `ν` is a function of oriented knots that is not assumed to be a homomorphism. `F ∖ int(G)`, oriented by `F`, is a cobordism in the sense of 6.5 between `T(n, q)` and `K = ∂G` with the boundary orientation; for the reverse of `K` it joins the reverse of `T(n, q)`, which is `T(−n, −q)` (4.11) and is not covered by the torus values for `p, q ≥ 1`. The statement is true for both orientations, because torus knots are invertible (complex conjugation of `ℂ²` preserves `S³` and its orientation, is isotopic to the identity and reverses `T(p, q)`), and the genus-zero case of the cobordism bound makes `ν` an isotopy invariant. Either say "oriented as `∂G`" or add that clause to the route.

## C05 — The module docstring of `Suggested.lean` does not mention the Layer 6.6 statements

The docstring of `TauCetiRoadmap/GeometricTopology/Suggested.lean` (lines 40–127) lists the statements whose proofs are this roadmap's targets and the headlines not statable at the pins. It names neither `cobordismDistance_unknot_eq_sliceGenus` nor `sliceGenus_torusKnot_of_le_two_mul_sliceGenus`, and does not say that the unknotting half of §6.6 (`g_s ≤ u` and `u(T(p, q)) = (p − 1)(q − 1)/2` for knots in `S³`) is not statable: the pinned unknotting number is that of grid links only, as the docstring's own bullet on Kondo's theorem says. One clause for each would bring it up to date.

## C06 — Untouched text: Scope and ownership names FourManifolds' contract `gap:tangent-microbundle-stable-classifier` and leaves it to nobody

`TauCetiRoadmap/GeometricTopology/README.md`, Scope and ownership (line 10956), says this contract for the stable tangent microbundle and its classifying map, addressed to this roadmap, "is met by neither". The text is on `main` and the change does not touch or affect it. In a separate pull request, state it here as a new section at the end of Layer 11 for FourManifolds to cite, or have FourManifolds state it itself.

## N01 — The bookkeeping lists do not mention §6.6

`### From Tau Ceti` in Exact supplier contracts does not list `TauCeti.torusKnot`, `TauCeti.cobordismDistance` or `TauCeti.KnotCobordism`, which §6.6's *Needs:* line and `Suggested.lean` use, and Layer 6's Examples and Dependencies do not mention §6.6 or its inputs (4.3.5, 4.7.1, 4.11). One line in each would do.

## Previous findings

The previous review read this same head and had no finding. Its remarks stand as they were, the head being unchanged: its C01 ("This is the one proof of the Milnor conjecture in the library", line 7699) not repaired, C01 here; its C02 (`−T(2, 3)`, line 7733) not repaired, C02 here; its C03 (module docstring) not repaired, C05 here; its C04 (untouched text, line 10956) not repaired, C06 here; its N01 not repaired, N01 here. C03 and C04 here are new.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.6 definition, (slice) and (torus), against Lewark's Definition in §1 | `2τ`; `−σ` | `2τ(T(2,3)) = 2 = 1·2`; `−σ(T(3,7)) = 8 ≠ 12`, so `−σ` excluded | matches lewark2014 lines 71–75; Livingston Theorem 1 is `ν/2` (lines 51–55) | none |
| Convexity, pointwise limits | `½(2τ) + ½s` at `T(2,3)` | `½·2 + ½·2 = 2`; `≤ 2g_s` preserved | true (lewark2014 line 80) | none |
| "Lobb's `s_N` are slice-torus" | unnormalised shift at `T(2,3)`, `N = 3` | `s′₃ = (1−3)·2 = −4 ≠ 2`; `s₃ = −4/(1−3) = 2` | true only after normalisation (lewark2014 lines 99, 223–224) | C03 |
| `cobordismDistance_unknot_eq_sliceGenus` at the pinned definitions | unknot; `T(2,3)`; a slice surface tangent to `S³` along `K` | `0 = 0`; `1 = 1`; inward conormal `v` has `⟨v, x⟩ ≤ 0`, so the crease with a radial collar has angle in `[π/2, π]` and smooths | true; both sides depend on images only | none |
| Crossing change as a genus-one cobordism; `g_s ≤ u` | `T(2,3) → U`; `T(2,5)` | `χ = −1 − 1 = −2`, connected, two boundary circles → genus 1; `2 ≤ 2` | true (Lewark, Lemma 5.2, Figure 5) | none |
| Milnor theorem, README and Lean | `(1,1)`; `(1,q)`; `(2,3)`; `(3,5)`; `ν = −σ` at `(3,7)` | `0`, `toNat(0/2) = 0`; `2 ≤ ν ≤ 2g_s ≤ 2 → 1`; `8/2 = 4`; `8 < 12`, hypothesis fails | true; Lean omits the immediate second conclusion | none |
| Integer division and `hν` at `g_s = ⊤` | parities of coprime `p, q`; a knot with no slice surface | one of `p − 1`, `q − 1` even unless both odd, then both even; `hν` is empty at `⊤` and `g_s ≤ g` keeps `T(p,q)` finite | no junk value | none |
| Subsurfaces of torus-knot surfaces | `G = F` minus a collar on `T(2,3)`; `G` a disc; reversed `K` | `2g(G) = 2 = ν`; disc → `0`; reverse joins `T(−n,−q)` | true for `K = ∂G`; reverse needs invertibility | C04 |
| Positive-braid formula | `σ₁³`; `σ₁σ₂`; empty word, `n = 1`; `10₁₃₉` | `1+3−2 = 2`; `1+2−3 = 0`; `1+0−1 = 0`; `1+10−3 = 8` | true (Lewark, Lemma 5.4; Livingston, Corollary 7); `χ = n − k` (4.3.5) | none |
| `|ν| ≤ 2g_s`; cobordism bound | left trefoil; `U → T(2,3)` | `|−2| ≤ 2`; `|0 − 2| ≤ 2·1` | true (Lewark, Proposition 5.1) | none |
| Crossing-change inequality | `T(2,3) → U`; `4₁ → U` | `2 − 0 ∈ [0, 2]`; `0 − 0 ∈ [0, 2]`; from `|d| ≤ 2` and `|d − 2| ≤ 2`, `0 ≤ d ≤ 2` | true; notation of the route | C02 |
| Slice-Bennequin for braids | `σ₁⁻³`; `σ₁σ₂⁻¹σ₁σ₂⁻¹` | `−2 ≥ 1−3−2 = −4`; `0 ≥ 1+0−3 = −2`; `1+k₊+k₋−n − 2k₋ = 1+w−n` | true (Livingston, Corollary 11; Lewark, proof of Proposition 5.6) | none |
| Check: `−σ(T(3,7)) = 8` | exponents `i/3 + j/7` | outside `(½, 3/2)`: `10/21 ≈ 0.476` and `32/21 ≈ 1.524`; ten inside; `σ = 2 − 10 = −8` | true | none |
| Check: `−σ` on `T(2,3)`, `T(3,4)` | same rule | `5/6, 7/6 → −2`; six exponents `7/12 … 17/12`, all inside → `−6` | true | none |
| Check: `10₁₃₉` | Livingston, Example 8 | 3 strands, 10 letters; `ν = 8`, `g_s = g = 4`; `k − n = 7` odd | true | none |
| "the one proof in the library" | pinned Tau Ceti; GlNLinkHomologyFunctoriality §9.3 | grid form proved at the pin; a second slice-genus derivation at that open head | overstated | C01 |
| 4.8.3, 6.5 Check, Scope, Downstream consumers (rewritten) | against 6.6 and CombinatorialHeegaardFloer §3.10 | all four: Milnor consumed as stated, derived in 6.6, `ν = 2τ` from §3.10; `8 < 12` for the signature | consistent | none |
| 4.11 (supplier of 6.6) | what 6.6 uses | closure of `(σ₁⋯σ_{p−1})^q`, genus `(p−1)(q−1)/2`, unknot for `|p| ≤ 1` | states what is used | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.8.3 | CombinatorialHeegaardFloer §3.10 | yes, at this head | yes: `2τ ≤ 2g_s`, the torus value, then §6.6 applied | a consumer named, not a *Needs:* item |
| Scope and ownership (Milnor bullet) | CombinatorialHeegaardFloer §3.10 and its Lane K | yes (Lane K is its Layer 2) | yes | "not a supplier here" |
| Downstream consumers | CombinatorialHeegaardFloer §3.10 | yes | yes | |
| 6.6 | no other roadmap; Tau Ceti `torusKnot`, `sliceGenus`, `cobordismDistance`, `unknot`, `BraidWord.closure` | all at the pin | yes | |

Downstream use: CombinatorialHeegaardFloer §3.10's application of `sliceGenus_torusKnot_of_le_two_mul_sliceGenus` to `ν = 2τ`, 5 clauses: `ν` on every smooth knot → CombinatorialHeegaardFloer §§2.1–2.3, 3.5; `ν ≤ 2g_s` → its §3.10; torus value → its §3.10 with §3.8; coprime `p, q ≥ 1` and `T(p, q)` → `TauCeti.torusKnot`; conclusion → `TauCeti.sliceGenus` in `ℕ∞`.

- Source locators checked against the text: 14 (Livingston, Theorem 1, Corollaries 2, 3, 7, 11, Theorem 4, Example 8; Lewark, the Definition in §1, Proposition 5.1 (i)–(ii), Lemma 5.2, Proposition 5.3, Lemma 5.4, the proof of Proposition 5.6), all found as cited. Venues: Geom. Topol. 8 (2004) 735–742 from the article's first page; Lewark by arXiv v3, as the README says.
- Library declarations opened at the pin: `TauCeti.torusKnot` (`KnotTheory/TorusKnot.lean`), `TauCeti.SliceSurfaceData`, `TauCeti.SmoothSliceSurface`, `TauCeti.sliceGenus`, `sliceGenus_unknot` (`KnotTheory/Slice/Genus.lean`), `TauCeti.KnotCobordism`, `TauCeti.cobordismDistance`, `cobordismDistance_def` (`KnotTheory/Cobordism/Basic.lean`, whose module text says the comparison with the slice genus is not formalized).
- Record: 11 layers at the merge base, none removed, retitled or added; the 11 deleted lines only reword who proves the Milnor conjecture.
- Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: exit 0, 40 warnings, all "declaration uses `sorry`"; no `set_option`. The two new elaborated types compared with the README: same hypotheses, explicit binders, no section variable to lose.
- One-tactic probe (`rfl`, `simp`, `simp_all`, `exact?`) on a copy of both new theorems: none closes.
- Dependency check: "depcheck: 45 roadmaps, 161 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Automatic checks: all passed; one supplier gap inherited from `main` (C06). No file changes outside the three folders the pull request owns.
- Other open pull requests changing this folder: four merge cleanly with this head; the fifth conflicts only in another roadmap's folder.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations, SurfacesInFourManifolds, DehnSurgeryIntersectionGraphs (open), GraphManifolds and TeichmullerGeometry (main), and, by object, GlNLinkHomologyFunctoriality and EquivariantKhovanovHomology (open). Shared: the slice-torus axioms and the Milnor conjecture derived from them, with GlNLinkHomologyFunctoriality §9.3; owner GeometricTopology §6.6, on `main` and that roadmap's supplier, which that roadmap cites when it is rebased (C01). Nothing else shared.

Source independence: changed passages only; 7 passages of §6.6 compared with 2 sources (the definition, the routes of Theorem 4, Corollaries 3, 7 and 11, Proposition 5.6, the Lean docstring); longest shared run 7 words, "with two double points of opposite signs", which the mathematics forces; largest share of the new locators Livingston, 7 of 14; no layer added, removed or reordered, so contents not compared.

Research link: §6.6 is the axiomatic slice-torus theory of Livingston (2004) and Lewark (2014), through which `2τ`, Rasmussen's `s` and the `sl_N` invariants give the Milnor conjecture of Kronheimer–Mrowka (1993); rests on the README's sources and on Livingston and Lewark §§1, 2, 5 as read.

Scope: mainstream mathematics — the added section states Livingston, Geom. Topol. 8 (2004) 735–742 (article header read), and Lewark, Adv. Math. 260 (2014) 59–83 (arXiv journal reference, DOI 10.1016/j.aim.2014.04.003); the roadmap is on `main`; no cited author is the pull request's author.

## Not verifiable

- The published numbering of Lewark's article was not compared with arXiv v3; the README cites v3, the version read.
- Lobb's own normalisation of `s_N` was not read; C03 rests on Lewark's Proposition 2.6.

## Source issues

- **Misprint** in lewark2014 at the proof of Proposition 5.6, p. 13: the source says `1 + w − n` equals the slice genus of the closure by Proposition 5.5; it should be twice the slice genus, as Proposition 5.5 states; affects nothing.
- **Misprint** in lewark2014 at Proposition 5.8, p. 13: the source says a positive diagram with `k` crossings and `n` Seifert circles has slice genus `1 + k − n`; it should be twice the slice genus equal to `1 + k − n`; affects nothing.

## For the human reviewers

- none
