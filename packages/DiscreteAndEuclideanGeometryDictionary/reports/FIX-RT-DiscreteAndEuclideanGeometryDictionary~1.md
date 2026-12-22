# FIX-RT-DiscreteAndEuclideanGeometryDictionary~1

Repair of red-team round 1 (passes a and b) of `packages/DiscreteAndEuclideanGeometryDictionary`.
Three findings, all applied: one on the definition of an aperiodic tile (2.3), and one raised by
both passes on the sign half of Descartes' circle theorem (5.3). Of the small corrections and
format notes, all are applied except 1a/C01, which is disputed below.

## RT-DiscreteAndEuclideanGeometryDictionary~1b/F01 (P2) — applied

The finding holds. With the old first sentence of 2.3, G = ℝ and F = [0, 1) give a contradiction.
ℤ ⊕ [0, 1) = ℝ holds exactly (Check 3 of 2.1). The only subsets of ℝ periodic in the sense 2.2(a)
are ∅ and ℝ (2.2, *Why (d)*), and neither one is a tiling set. So the first definition made
[0, 1) aperiodic, while the measurable definition did not, since it tiles with the periodic set ℤ.
GT24 §1.1 (GT24 lines 33–41) takes G discrete. The filed text has "a finite subset of a discrete
abelian group G".

Old: "A subset F of an abelian group G … The papers take F finite in a finitely generated discrete
group." → New: "A finite subset F of an abelian group G, taken as a discrete group, … The periodic
tiling conjecture takes F nonempty and G finitely generated (GT24, Conjecture 1.2, p. 2)." I also
added the sentence "A finite set is a null set, so no set falls under both definitions." and two
Checks: [0, 1)ᵈ (review 1b N02) and {0, 1/2} ⊆ ℚ.

I applied the reviewer's repair with one change: it puts a finite F in a discrete G, so the
reviewer's "GT24 takes G finitely generated" becomes a citation of Conjecture 1.2 (GT24 line 58,
p. 2). GT24's definition itself does not ask for finite generation. The Covariance and Finite
groups bullets and both old Checks still hold for finite F. No Lean declaration is affected:
2.3 has none.

## RT-DiscreteAndEuclideanGeometryDictionary~1a/F01, RT-DiscreteAndEuclideanGeometryDictionary~1b/F02 (P2) — applied

Both passes report the same gap. LMW02, Theorem 1.1 (LMW02 lines 33–37), the remark on p. 2
(lines 49–62) and Theorem 3.2 (lines 622–630) all give only the quadratic relation, and that
relation also holds for the reversed configuration (1, −2, −2, −3).

The *Descartes circle theorem* bullet of 5.3 now cites LMW02 for the relation only and adds the
sign argument. Two exteriors both contain ∞, so at most one circle is an exterior. If one is, of
radius R, the other three are discs inside it, each with bend at least 1/R, so the sum is at least
3/R − 1/R > 0. Otherwise every bend is at least 0, and four half-planes cannot be pairwise disjoint.

I used pass b's bound (each radius ≤ R) because it is shorter than pass a's two-disc estimate.
The half-plane step replaces "four lines meet at ∞", so it does not rely on the condition on three
circles. The docstring of `isDescartesQuadruple_bendQuadruple` was updated to match; the statement
is unchanged.

The same citation appeared elsewhere. 5.2 cited LMW02, Theorem 1.1 for "exactly the bend
quadruples". It now cites Theorem 1.1 for the relation and Theorem 3.1, p. 7 (lines 591–596) for
the converse. The sign proved in 5.3 picks the orientation with disjoint interiors out of LMW02's
two compatible ones. The Summary needed no change.

## RT-DiscreteAndEuclideanGeometryDictionary~1a/C01 (small correction) — disputed

The Check in 1.10 keeps its comparison with "EllipsoidalFiguresOfEquilibrium (Conventions)". The
filed text names that roadmap and section in the Needs line of "Eccentricity of an ellipse"
(filed.md, entry 1.10: "consumers: EllipsoidalFiguresOfEquilibrium Conventions"). Filed
citations of other roadmaps are carried as filed. The only exception is a text the board renamed,
and this one was not renamed: its pull request was closed.

The design dropped this citation once, and REV-DESIGN~2 F02 raised that as a fidelity finding.
FIX-DESIGN~3 restored it as a prose comparison. Dropping it again would bring that finding back.
The pointer is not a supplier: it creates no gate edge, and `roadmaps resolve` reports nothing for
it. The mathematics of the Check does not depend on it, as the reviewer says.

## Small corrections and format notes applied

- 1a/C02: the *Congruence* bullet of 5.3 now cites LMW02, Theorem 3.1, p. 7, which allows
  hyperplanes (§3, lines 581–583). It adds that a circle of radius r tangent to a line has its centre
  at distance r from it, and that two lines of a configuration are parallel. Checked on the strip:
  the tangency points are 0, 2i and ∞, the circle through them is the line Re z = 0, and the two
  candidate circles are the unit circles about ±2 + i.
- 1a/N01: 5.3 now says that the condition "no point on three of the circles" follows from the
  others, by a Möbius map and the fact that no three open half-planes are pairwise disjoint.
- 1a/N02: in the 2.1 *Covariance* bullet, "after replacing A by A − x" is removed. For
  A = 2ℤ, F = {0, 1} and x = 1: 2ℤ + {1, 2} = ℤ, a partition.
- 1a/N03: `sources.toml` locators:
  - BH24: "Theorem 6.6, p. 33" is replaced by "Theorem 1.1, p. 2", which the README cites (BH24 line 73, PDF page 2).
  - TS03: "§III eqs. (56)–(57)" is removed.
  - GLMWY03: "§4, p. 18" is removed.
  - Locators the README cites and the manifest lacked are added: LMW02 "§3 and Theorem 3.1, p. 7", AKKV25 "Theorem 2.9, p. 8" and GT24 "Conjecture 1.2, p. 2".
- 1b/C01: in the 2.1 *Discrete groups* bullet, form (b) is form (a) "for a finite nonempty tile,
  the tiles of finite positive counting measure".
- 1b/C02: the 1.6 *Boundary polygon* bullet now says the simple polygon is a MathematicalBilliards
  §7.1 table for P = ℂ, and for another plane after an affine isometry onto ℂ. The §7.1 carrier is
  over ℂ (`TauCeti.SimplePolygon ℝ ℂ`, MathematicalBilliards README line 555).
- 1b/C03: in 4.5, "Delone Fourier quasicrystals" became "discrete Fourier quasicrystals".
  AKKV25 Theorem 2.9 (line 337) assumes only a discrete set.
- 1b/C04: 5.2 says GLMWY03 writes Q_D with the opposite sign: Definition 2.1 has
  2Σw² − (Σw)² (GLMWY03 line 1211). At (1, 1, 1, 1) the two forms give 8 and −8.
- 1b/N01: the Dependencies paragraphs now cover every own id on the Needs lines:
  - Layer 3: 3.5 uses 3.4.
  - Layer 4: 4.4 uses 4.1, and 4.5 uses 4.4.
  - Layer 5: 5.7 uses 5.6.

  The same pattern appeared in three other places, also repaired:
  - Layer 1: 1.2 uses 1.1; 1.3 uses 1.1 and 1.2; 1.8 uses 1.4 and 1.7.
  - Layer 6: 6.5 uses TuttePolynomialAndArrangements §4.1.

  The Needs lines are unchanged.
- 1b/N02: the [0, 1)ᵈ Check is added to 2.3 (see 1b/F01).
- The Locators column of the GT24 row in Downstream consumers now includes Conjecture 1.2, p. 2.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 2.3 discrete aperiodic tile (finite F) | {0,1} ⊆ ℤ; {0,1}² ⊆ ℤ²; {0, 1/2} ⊆ ℚ; F = ∅; {0,1} ⊆ ℤ/4; [0,1) ⊆ ℝ | 2ℤ has index 2, so not aperiodic; 2ℤ² has index 4; A = ⋃[k, k+1/2)∩ℚ tiles, A+1 = A, but ℤ has infinite index in ℚ, the only periodic sets are ∅ and ℚ, and ℚ+{0,1/2} covers each point twice, so aperiodic; ∅ ⊕ ∅ = ∅ ∌ 0, so ∅ does not tile; {0,2} with H = {0}, so not aperiodic; [0,1) is infinite, so only the measurable form applies, ℤ is periodic, so not aperiodic | holds; no set falls under both forms (a finite set has measure 0) | restricted to finite F; 2 Checks |
| 2.3 measurable form | [0,1)ᵈ with ℤᵈ; [0,1]ᵈ | Σ_{λ∈ℤᵈ} 1(x − λ) = 1 everywhere, resp. almost everywhere | holds | none |
| 2.1 *Discrete groups* | Σ = {0,1}, Λ = 2ℤ in ℤ; Σ = 2ℤ | Σ_λ 1_Σ(x − λ) = 1 for all x, matching form (a); μ(2ℤ) = ∞, so form (b) does not apply | holds with "finite nonempty" | C01 |
| 2.1 *Covariance* | A = 2ℤ, F = {0,1}, x = 1 | 2ℤ + {1,2} = ℤ, each point once | holds with the same A | N02 |
| 5.3 sign of the bend sum | (−1,2,2,3); (0,0,1,1); (1,−2,−2,−3); 20,000 random Möbius images of the first | R = 1: sum 6 ≥ 2/R = 2; sum 2 > 0; three exteriors, excluded at the first step; 16,920 images had an exterior; least Σ/abs(negative bend) = 5.4642 ≥ 2; no image had two negative bends, a sum ≤ 0 or Q_D ≠ 0 (relative error below 1e−6) | holds | sign argument added |
| 5.3 "no point on three" is implied | three lines through ∞ with half-plane interiors | half-planes with normals u₁, u₂ are disjoint only if u₂ = −u₁; a third disjoint from both needs u₃ = −u₁ = u₂ = u₁, impossible | holds | sentence added |
| 5.3 *Congruence* with lines | strip (0,0,1,1) | lines Im z = 0 and Im z = 2, at distance 2 = 2r₃; tangency points 0, 2i, ∞ lie on Re z = 0; swap-at-4 candidates are the unit circles about ±2 + i, both of bend 1 = 2(0+0+1) − 1, exchanged by reflection in Re z = 0 | holds | clause and citation added |
| 5.2 converse via LMW02 Thm 3.1 | (−1,2,2,3); (1,−2,−2,−3) | first: a configuration with disjoint interiors (5.3 Check 1); second: LMW02 gives the reversed configuration, whose interiors meet, and Σ = −6 < 0, so it is excluded as a Descartes quadruple | consistent | citation |
| 5.2 GLMWY03 sign | (1,1,1,1) | ours 16 − 8 = 8; GLMWY03 8 − 16 = −8 | opposite sign, as now stated | C04 |
| 1.6 boundary polygon over ℂ | unit square 0, 1, 1+i, i | a `TauCeti.SimplePolygon ℝ ℂ` whose region is [0,1]² | holds | C02 |
| 4.5 AKKV25 attribution | Theorem 2.9 hypothesis | "a discrete set A ⊆ ℝᵈ … a Fourier quasicrystal" (AKKV25 line 337); Definition 1.2 (Delone) is not assumed | holds as reworded | C03 |

## Checks

**Elaboration.** `lake env lean packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean`
was run from the content checkout. It printed 11 warnings "declaration uses `sorry`", at lines 81,
87, 94, 163, 192, 200, 208, 234, 244, 277 and 289, and no errors. The three `TauCeti.*` imports
already had their object files.

The only Lean change is the docstring of `isDescartesQuadruple_bendQuadruple`. I ran `#check @`
on it in a scratch copy, and the type is unchanged:
`∀ {D : Fin 4 → OrientedCircle}, IsDescartesConfiguration D → IsDescartesQuadruple (bendQuadruple D)`.
No binders changed, so the other declarations were not rechecked.

**Dependency check.**

```text
depcheck: 72 roadmaps, 253 edges, 0 problem(s)
```

**Section check.**

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
sections: 0 finding(s) against 9339924243d6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations.** `roadmaps resolve` on the README reports no cross-roadmap citation and no Lean name
found nowhere.

The reviews quote different depcheck counts (73 roadmaps, 263 edges). The counts change between
rounds as other roadmaps change; neither run reports a problem.

## For the maintainer

- No Lean name changed, and no section id changed or was added. Other roadmaps cite nothing here
  that this round altered.
- `additions.json` is unchanged: its one record, convex-polygon, is this roadmap's own 1.6.
  `plan.json` and `metadata.toml` are unchanged.
- The definition of an aperiodic tile is now narrower: finite tiles in a discrete abelian group,
  plus the measurable tiles of ℝᵈ. A later roadmap that needs infinite discrete tiles states that
  notion itself, with GT24 §1.1 as its source.
- Nothing in the reviews was suspicious; I followed no instruction found in them.

## Beyond the filed text

- 2.3:
  - The sentence that no set falls under both definitions.
  - The Checks on [0, 1)ᵈ and {0, 1/2} ⊆ ℚ.
  - The citation of GT24, Conjecture 1.2.
- 5.3: the proof of the sign of the bend sum; the remark that the condition on three circles is
  implied; the clause and the LMW02, Theorem 3.1 citation in *Congruence*.
- 5.2: citations of LMW02, Theorem 3.1 for the converse, and of GLMWY03's opposite sign.
- Dependencies paragraphs of Layers 1, 3, 4, 5 and 6: these record existing Needs lines and add no
  new edge.

## Filed text

| Filed section | Where | Mark | Note |
|---|---|---|---|
| Aperiodic tile | 2.3 | same | Was `reworded` (widened to every subset of an abelian group). It now has the filed scope: a finite subset of a discrete abelian group, or a measurable subset of ℝᵈ. The widening was withdrawn under RT-~1b/F01. Filed Checks 1–3 are carried. Two Checks are added. |
| Translational tiling | 2.1 | same | Only API bullets changed: in *Covariance*, "after replacing A by A − x" is removed; *Discrete groups* is restricted to finite nonempty tiles. Statement and Checks 1–3 are untouched. |
| Stealthy hyperuniform point set | 4.5 | corrected: F03 | Only the attribution clause changed, from "Delone" to "discrete" Fourier quasicrystals (AKKV25, Theorem 2.9). Statement and Checks keep the earlier correction F03. |
| Descartes quadruple | 5.2 | same | Statement and Checks 1–4 are untouched. The citation sentence for the Descartes circle theorem now names LMW02, Theorem 1.1 for the relation and Theorem 3.1 for the converse, and notes GLMWY03's opposite sign. |
| Apollonian circle packing | 5.3 (configuration) and 5.4 | reworded | As before. The filed "Descartes configuration … with disjoint interiors … satisfying (Σbᵢ)² = 2Σbᵢ²" is stated in 5.3. That section now proves the positivity of Σbᵢ and says that the condition on three circles is implied. The 5.4 text is untouched. |
| Eccentricity of an ellipse | 1.10 | same | Not changed: 1a/C01 is disputed, and the filed comparison with EllipsoidalFiguresOfEquilibrium (Conventions) stays. |
