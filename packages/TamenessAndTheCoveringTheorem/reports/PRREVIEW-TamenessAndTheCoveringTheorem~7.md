# Review of TamenessAndTheCoveringTheorem (pull request #7244 at 616a152)
**Verdict:** needs changes

**Summary.** This is an incremental re-review: the only change since the previous review is one bullet in the list of downstream consumers, and that bullet is now accurate. The two blocking findings of the previous review are untouched and still stand: the proof of the main technical theorem (§7.2, and §7.4) uses Thurston's hyperbolization of Haken manifolds with no owner, and §1.1 plans the ends of a space although the pinned Tau Ceti has them. Four small corrections, two format notes and one question are carried over; one point on an unrefereed source is left for the human reviewers.

## R01 (P2) — The proof of Theorem 0.9 (§7.2), and of its cusped form (§7.4), uses Thurston's hyperbolization of Haken manifolds, which no section or supplier provides

An implementer of §7.2 cannot produce the surface that §5.5 takes as a hypothesis (a surface in a covering of `W` separating lifted geodesics from the boundary), so the tameness theorem has an input with no owner. The text of §§4.2, 7.2, 7.3 and 7.4 is unchanged at this head.

Calegari–Gabai obtain that surface (§6, proof of Theorem 0.9, pp. 42–43) from the cover `X_i` of the engulfing manifold `W_i` with group the image of `π₁(D)`: `W_i` is a compact atoroidal Haken manifold, and they conclude from Thurston (through Canary 1993, Proposition 3.2, or Morgan) that `int(X_i)` is topologically tame. The same step is in the proof of Theorem 7.7 (p. 55). The route of §7.2 (line 1130) does not name the step, and the *Needs:* lines of §7.2 (`§§2.3, 4.4, 5.5, 7.1`) and §7.4 (`§§1.4, 4.1, 5.5, 7.1–7.3`) cite no hyperbolization. Two further uses stand in parentheses only: §4.2, line 680 ("topologically tame by Canary 1993, Proposition 3.2 (which uses Thurston's hyperbolization, cited there from Morgan)") and §7.3, line 1182 (Souto's Corollary 9, "which uses Thurston's hyperbolization theorem for the relative core").

Two statements are used:

- **(a)** the interior of a compact irreducible atoroidal 3-manifold with a boundary component of genus at least two has a geometrically finite hyperbolic structure. GeometrizationAndItsConsequences §4.2 gives the torus-boundary case and its §§5.1–5.2 the acylindrical case only. The general statement is HyperbolizationOfHakenManifolds §11.4.
- **(b)** a cover with finitely generated `π₁` of a geometrically finite manifold of infinite volume is geometrically finite. Here this is §8.4, whose route goes through §8.1 and §7.5, that is through the theorem being proved.

What changed since the previous review is the other side. HyperbolizationOfHakenManifolds, at its open head, no longer cites sections of this roadmap: it states tameness and the covering theorem itself (its §§0.5–0.6, "these statements belong in TamenessAndTheCoveringTheorem"), and its §11.3, which §11.4 needs, needs its §0.6. Its §0.6 gives (b) with a locator that does not pass through tameness (Thurston; Morgan, Proposition 7.1). So the circle is now mathematical and not a cycle of citations: the two roadmaps must still agree which of them proves (b) first, and by which route.

The smallest change here has three parts. State the input as a target of its own (every cover with finitely generated `π₁` of the interior of a compact atoroidal Haken manifold with a boundary component of genus at least two is topologically tame) and put it on the *Needs:* of §§7.2 and 7.4, naming it also in §§4.2 and 7.3. Give (b) a route that does not use §7.5 (Thurston's, as Morgan's Proposition 7.1 or Canary's survey after Corollary 8.1 record it), in a section before Layer 7 that §8.4 can cite. Cite for (a) an owner whose proof of §11.4 rests on that earlier section and not on Layers 7–8.

## R02 (P2) — §1.1 plans the ends of a space and their inverse-limit description afresh, although the pinned Tau Ceti has both, and `Suggested.lean` says the carrier does not exist

A new roadmap cites what the library has; as written an implementer would build a second notion of end beside the library's. The text is unchanged at this head.

At the pin, `TauCeti/Topology/Connected/Ends/Basic.lean` declares `TauCeti.EndComponents X`, `TauCeti.endComponentsEquivSections` with `CompactExhaustion.endComponentsEquivSections` (the ends are the inverse limit of the complementary components along a compact exhaustion), and `TauCeti.isEmpty_endComponents` (a compact space has none). README §1.1 (line 138) still says "Define the space of ends of a noncompact, locally compact, connected, Hausdorff, second countable space" and makes the inverse-limit description its first target (line 142). The module docstring of `Suggested.lean` still lists "ends of manifolds" among the carriers that "are not in Tau Ceti or Mathlib".

The repair is as before: take an end to be an element of `TauCeti.EndComponents X`; cite the inverse-limit description and nonemptiness instead of proving them; list the declarations under "From Tau Ceti" and AlgebraicTopology §8.5 on the *Needs:* of §1.1; correct the docstring to what is missing (the Freudenthal topology, tame ends, the geometric types of ends). The topology on the ends, exiting sequences, the correspondence with boundary components and tameness remain this roadmap's.

## C01 — §5.5 does not state the conclusion of the main construction lemma that §7.2 uses

Unchanged. §5.5 concludes only that `∂W` is homotopic to a `Δ₁`-minimal surface "with the conclusions of Lemma 2.3". Calegari–Gabai's Lemma 2.3 (p. 24) has more data: a finitely generated `G ≤ π₁(W)` with cover `X`, a nonempty union `B` of lifted geodesics, a closed surface `S ⊂ X ∖ B` that is 2-incompressible rel `B` and separates `B` from `∂X`, and the conclusion that the projection of `S` is homotopic to a `Δ₁`-minimal surface `T'`, which is the `S_i` of §7.2. State `G`, `B`, the 2-incompressibility of `S` and the conclusion on `T'`.

## C02 — The list of downstream consumers omits HyperbolizationOfHakenManifolds

The new bullet for SurfaceSubgroupsOfHyperbolicThreeManifolds is right: that roadmap's §0.11 holds exactly the two statements named (pleated surfaces realizing a finite-leaved maximal lamination, and finitely generated subgroups of geometrically finite groups of infinite covolume), says they belong in Layers 3 and 8 here, and uses them in its Layers 8 and 11. VirtualFibering is gone, as asked. HyperbolizationOfHakenManifolds is a consumer in the same sense and is still not listed: its §§0.5–0.6 hold pleated surfaces, relative cores and ends, tameness, strongly parabolic manifolds, the covering theorem and §8.4's statement, each marked as belonging to Layers 1, 3, 4, 7, 8 and 9 here. Add a bullet for it with §§1.4, 3.3, 4.1–4.3, 7.5, 8.1, 8.4 and 9.4.

## C03 — The Summary says the roadmap builds on algebraic and geometric limits, but no section uses them

Unchanged. Line 36 names GeometricConvergenceOfHyperbolicManifolds for "thin parts, algebraic and geometric limits"; every citation of that roadmap is of §6.1, the thin part. Say "thin parts and Margulis tubes".

## C04 — `metadata.toml` lacks the line `core = true`

Unchanged. The file holds only `topic = "math.GT"`. The roadmap is topology and geometry, so the filing rule asks for `core = true` after the topic; without it, workers that choose roadmaps for themselves pass this one over.

## N01 — Seven names in code font are declared nowhere

Unchanged. `ends_eq_lim`, `ends_interior_equiv`, `isIncompressible_boundary_of_freelyIndecomposable`, `exists_exiting_geodesics_of_bounded_length`, `singular_norm_eq_thurston_norm`, `not_finiteToOne_of_finite_closedGeodesics` and `exists_cap` are not in `Suggested.lean` or the pinned libraries, so a reader cannot tell them from the declared names. Write them as proposed names in prose.

## N02 — §8.3 gives no locator

Unchanged. "(Thurston, Bonahon)" could carry Canary's IHP notes, §4.7, Corollary 4.9, which states the cocompact case.

## Questions for the author

- §7.3 cites Souto's "Theorem 1" for the statement that embedded surfaces incompressible in `N ∖ C`, of bounded Euler characteristic and converging to an end, make it tame. Calegari–Gabai say their Theorem 6.3 follows from the proof of Souto's Theorem 2. Which is it in the published Topology 44 paper? The paper is behind a paywall and was not opened.

## Previous findings

- R01 — not repaired: §7.2 *Needs:* is still "§§2.3, 4.4, 5.5, 7.1"; line 680 still has "topologically tame by Canary 1993, Proposition 3.2 (which uses Thurston's hyperbolization, cited there from Morgan)". Raised again as R01.
- R02 — not repaired: §1.1 still opens "Define the space of ends of a noncompact, locally compact, connected, Hausdorff, second countable space"; the docstring still lists "ends of manifolds" as absent. Raised again as R02.
- C01 — not repaired: §5.5 unchanged. Carried as C01.
- C02 — partly repaired: the bullet now reads "SurfaceSubgroupsOfHyperbolicThreeManifolds: pleated surfaces realizing a given lamination (§3.3) … (§8.4)"; VirtualFibering dropped; HyperbolizationOfHakenManifolds still absent. Carried as C02.
- C03 — not repaired: line 36 still says "thin parts, algebraic and geometric limits". Carried as C03.
- C04 — not repaired: `metadata.toml` is still `topic = "math.GT"` alone. Carried as C04.
- N01 — not repaired: `ends_eq_lim` and the six others still in code font. Carried as N01.
- N02 — not repaired: §8.3 still without a locator. Carried as N02.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| consumer bullet, §3.3 pleated surfaces | closed totally geodesic surface; loop with parabolic image | README §3.3: `π₁`-injective, no parabolics, closed leaves loxodromic; consumer §0.11: every nontrivial element loxodromic. Agree for torsion-free discrete Γ | bullet true | none |
| consumer bullet, §8.4 | Schottky group; fibre group of cocompact Γ | both texts: torsion-free GF, infinite covolume, `H` f.g. ⇒ GF; free subgroups GF; fibre excluded by infinite covolume | bullet true | none |
| 7.2 Theorem 0.9 | route's inputs against *Needs:* | source: `int(X_i)` tame from Thurston; README *Needs:* §§2.3, 4.4, 5.5, 7.1, no hyperbolization | unowned input | R01 |
| 1.1 ends | `ℝ`; compact space; the pin | Tau Ceti: `EndComponents`, inverse-limit equivalence, compact ⇒ empty; README plans the same | duplicate of the pin | R02 |

All other rows stand as in the previous review, of `5f67221`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers | SurfaceSubgroupsOfHyperbolicThreeManifolds (its §0.11) | yes | yes | consumer note, not a need; that roadmap restates the two statements and points here |
| Downstream consumers | GeometrizationAndItsConsequences §8.2 | yes | yes | unchanged line |

- Changed passage: one bullet (3 lines added, 2 removed), read against SurfaceSubgroupsOfHyperbolicThreeManifolds §§0.11, 8 and 11 and its ownership paragraph at its open head, and against README §§3.3 and 8.4.
- HyperbolizationOfHakenManifolds §§0.5, 0.6, 6.3, 11.3, 11.4 read at its open head for R01 and C02; no *Needs:* line of it cites this roadmap.
- Library declarations opened at the pin: `TauCeti.EndComponents`, `TauCeti.endComponentsEquivSections`, `TauCeti.isEmpty_endComponents` (`TauCeti/Topology/Connected/Ends/Basic.lean`).
- Elaboration: `lake env lean` on `Suggested.lean` gives nine `sorry` warnings and nothing else. No Lean statement changed.
- Dependency check: `depcheck: 54 roadmaps, 182 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: 57 lines, all `UNRESOLVED: … no roadmap has that name`, for suppliers that are open pull requests; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- No change outside the folder. The title and description still describe the head; the change of the consumer list touches nothing they say.

Overlap check: read HyperbolizationOfHakenManifolds, SurfaceSubgroupsOfHyperbolicThreeManifolds (open) and, as in the previous review, CharacteristicSubmanifoldsOfThreeManifolds, GeometrizationAndItsConsequences, GeometricTopology, TeichmullerGeometry. Ends of a space: owner Tau Ceti and AlgebraicTopology §8.5 (R02). Pleated surfaces, tameness, the covering theorem, subgroups of geometrically finite groups: owner this roadmap; the two open consumers hold copies marked as belonging here. Hyperbolization of Haken manifolds: owner HyperbolizationOfHakenManifolds (R01). Nothing else shared.

Source independence: changed passages only; 1 passage compared (the consumer bullet, which cites no source), none shared. Largest share Calegari–Gabai, as in the previous review; the arrangement was not compared again, no layer being added, removed or reordered.

Research link: Layers 1–7 prove the tameness theorem of Agol (2004) and Calegari–Gabai (2006), Marden's conjecture; Layers 8–10 give Canary's covering theorem (1996), the Ahlfors measure conjecture and the Kleinian embedding that Agol (2013, Corollary 9.4) uses for LERF. Rests on the README's Summary, Calegari–Gabai §0 and Agol 2013 §9, as read.

Scope: mainstream mathematics — headlines carried by Calegari–Gabai, J. Amer. Math. Soc. (2006), 385–446 (Crossref record read); Canary's survey (arXiv:1008.0118, read) states the corollaries; Canary, Topology 35 (1996), and Agol, Doc. Math. 18 (2013), as cited, venues not opened. No cited author matches the pull request's author.

## Not verifiable

- No source was opened in this round: the change cites none. The items of the previous review stand (Bonahon 1986, Canary 1993 and 1996, McCullough 1986, Meyerhoff 1987, Souto 2005 not readable legally; Thurston's notes, Hatcher, Waldhausen, Morgan, Canary 1994 not opened).
- Morgan's Proposition 7.1, named in R01 as a route for (b), is known here only through HyperbolizationOfHakenManifolds §0.6 and Canary's survey; Morgan's text was not opened.

Automatic checks set aside as false positives: the check that every cited section resolves reported 57 citations as naming no roadmap; the roadmaps named are open pull requests that add them and are listed in the description's dependency block.

## Source issues

- none

## For the human reviewers

- Canary's IHP lecture notes (May 2025, on the author's own page, not refereed) carry route steps of §§3.1, 3.3, 3.4 and 9.2. No headline rests on them alone.
