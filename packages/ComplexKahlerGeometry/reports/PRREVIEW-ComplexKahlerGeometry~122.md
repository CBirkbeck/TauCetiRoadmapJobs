# Review of ComplexKahlerGeometry (pull request #9035 at 4113bca)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 36 changed lines since `2115292`. These lines add §1.5 (families of compact complex manifolds and deformation equivalence) as a supplier addition for RicciFlatManifoldsAndSpecialHolonomyDictionary §9.3. Its definitions, its equivalence-relation statement and its three Checks are correct. Its second statement, that the fibres of a family are diffeomorphic, plans again the holomorphic application of Ehresmann's theorem. ComplexComparisonPartII §C5.2 already owns that step, and this roadmap cannot cite it because ComplexComparisonPartII consumes this roadmap (R01, P2). There is also one small correction (the Layer 1 Dependencies, the supplier contracts and the consumer list do not record the new section) and one format note. Nothing is left for the human reviewers.

## R01 (P2) — §1.5's second statement re-plans ComplexComparisonPartII §C5.2's holomorphic Ehresmann theorem, which this roadmap cannot cite

As written, two roadmaps plan the same step, so it would be formalised twice. The step: show that the underlying real map of a proper surjective holomorphic submersion is a smooth submersion, then apply SmoothBundlesConnections B1.5 to make its fibres diffeomorphic. §1.5 states it as "the underlying smooth map of π is a proper surjective submersion onto the connected manifold B, hence a locally trivial fibre bundle with model fibre one of its fibres, by Ehresmann's fibration theorem".

ComplexComparisonPartII §C5.2 on `main` already proves this, in its paragraph "Holomorphic application" (line 2711 at this head). It treats a proper surjective holomorphic submersion of finite-dimensional Hausdorff second-countable complex manifolds. It uses ComplexManifolds Milestone 1's restriction of scalars to show that the map is a submersion of the underlying real manifolds. B1.5 then gives a smooth fibre bundle on each component of the base, with diffeomorphisms between the fibres of one component. Its Scope and ownership table, in the row "Proper-submersion trivialization (Ehresmann's theorem)", says that later roadmaps take this holomorphic application from there. This README's own untouched Scope and ownership (line 3661) lists C5.1–C5.2 as "Owned elsewhere and not consumed".

§1.5 cannot cite §C5.2. ComplexComparisonPartII consumes this roadmap: its README says so at line 54, and the §C-1.6 that this pull request adds to it cites K3 §3.4. A citation from §1.5 would therefore make the two roadmaps cite each other. §1.5's *Needs:* line also leaves out the restriction-of-scalars comparison (ComplexManifolds Milestone 1) that its passage from a holomorphic to a real submersion uses.

Either of two repairs would settle it:

- **Move the section (the cleaner repair).** Move the whole section to the end of ComplexComparisonPartII Layer C5 as §C5.9. That layer ends at §C5.8 both on `main` and at the head of the other open revision of that roadmap. There the second statement cites §C5.2's `ehresmannFibration` instead of deriving it again. RicciFlatManifoldsAndSpecialHolonomyDictionary §9.3 and its supplier contract then cite the new id. That roadmap already takes §§C-1.1 and C5.4 from ComplexComparisonPartII, so no supplier edge is added.
- **Narrow the section.** Keep the two definitions and the first statement in §1.5, and drop the second statement together with the two Checks that rest on it (the projective line against an elliptic curve, and the non-proper projection). The consumer's §9.3 then gets "deformation equivalent manifolds are diffeomorphic" by applying ComplexComparisonPartII §C5.2 to each link of the chain. Its sentence that "ComplexKahlerGeometry §1.5 proves … that deformation equivalent manifolds are diffeomorphic" changes with it.

## C01 — If §1.5 stays in this roadmap, this README's lists do not record what it needs or who uses it

A reader who relies on the Layer 1 Dependencies, the supplier contracts or the consumer list does not learn that Layer 1 now rests on Ehresmann's fibration theorem, or that RicciFlatManifoldsAndSpecialHolonomyDictionary uses it. The gaps:

- The Layer 1 Dependencies paragraph (line 355) names SmoothBundlesConnections B2 but neither B1.5 nor Mathlib's `IsProperMap`.
- The SmoothBundlesConnections contract (line 3830) describes B1 only as "principal bundles, for K8's torus bundles".
- The Layer 1 entry of the Mathlib contract and the Downstream consumers list do not mention the new section.

A sentence appended at the end of each would make them right. For example: "1.5 needs 1.2, SmoothBundlesConnections B1.5 and Mathlib `IsProperMap`." and "RicciFlatManifoldsAndSpecialHolonomyDictionary §9.3 consumes 1.5's families and deformation equivalence." Under R01's first repair this correction does not arise.

## N01 — §1.5's properness Check uses non-compact fibres

A further Check would show that properness asks more than compact fibres: for an elliptic curve E, `(E × ℂ) ⊔ (E × ℂ*) → ℂ` is a surjective holomorphic submersion with compact fibres (one torus over 0, two over every other point). It is not proper, since the preimage of a closed disc about 0 is not compact, and its fibres are not diffeomorphic.

## Previous findings

The previous report reviewed another pull request (at `11ff040`).

- C01 (that pull request's description left out edits to §§2.1, 2.3, 4.4 and 6.1): does not apply here. This pull request's description says only that this folder gains new sections at the end of a layer and nothing else changes, which is true at this head.
- N01 (§§3.5a and 4.2a added by two pull requests): settled for this folder. §§3.5a and 4.2a are on `main` at the merge base, and the other open pull request that still carries them is rebased on its own. Nothing to change here.
- D02 (ShimuraData's citation of §4.2a): outside this folder and untouched by this change; not raised.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.5, definition of a family | `X×B→B` with X compact; the tori family over ℍ; `ℂ²∖{0}→ℂ` | product: proper as X compact, `d pr` onto; tori: preimage of compact `K⊂ℍ` is the image of `[0,1]²×K`, compact; `ℂ²∖{0}`: `dπ=(1,0)` onto, fibre over 0 not compact | determines the intended object; non-proper map excluded | none |
| 1.5, fibre dimension `dim 𝒳 − dim B` | tori family; `X×pt→pt` | `2−1=1`, a torus; `n−0=n` | true | none |
| 1.5, first statement (equivalence relation) | k=0; `X≅X′` through `X×pt→pt`; chains of lengths k and l | reflexive (k=0); biholomorphic gives k=1; reversed chain is a chain; concatenation has length k+l | true | none |
| 1.5, second statement (fibres diffeomorphic) | tori family; base `ℂ⊔ℂ`; non-proper projection | all fibres T², b₁=2; disconnected base excluded by hypothesis; non-proper: fibres `ℂ∖{0}`, ℂ | true; restates ComplexComparisonPartII §C5.2 | R01 |
| Check 1 (tori over ℍ) | `ℤ+iℤ`; `ℤ+ωℤ`, `ω=e^(2πi/3)` | stabilisers of 0: units `{±1,±i}`, order 4; `{±1,±ω,±ω²}`, order 6; every `ℂ/Λ ≅ ℂ/(ℤ+τℤ)`, τ ∈ ℍ | true | none |
| Check 2 (ℙ¹ against E) | first Betti numbers | `b₁(ℙ¹)=0`, `b₁(E)=2` | true | none |
| Check 3 (properness) | `(z,w)↦z` on `ℂ²∖{0}` | fibre over 0 `ℂ∖{0}`, π₁=ℤ; over `z≠0` ℂ, π₁=0; `dπ=(1,0)` onto, base connected | true | N01 |
| SmoothBundlesConnections B1.5 against 1.5's use | its hypotheses | proper surjective submersion; finite-dimensional, boundaryless, Hausdorff, second-countable; connected base: this README's Conventions give each | covers the use | none |
| Huy99 §1.12 against 1.5's definition | analytic-space base against manifold base | Huy99 line 381: smooth proper holomorphic map over an analytic space; 1.5: chains over connected manifolds; curves through two points, normalised, pull a family back to manifold bases | the same relation | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | SmoothBundlesConnections B1.5 | yes: heading `### B1.5 Ehresmann connections and Ehresmann's fibration theorem`, line 654, on `main` and at this head | yes: a proper surjective submersion onto a connected base is locally trivial with model fibre `π⁻¹(b₀)` | the step from a holomorphic to a real submersion is not B1.5's (R01) |

- Filed text: none found.
- Downstream use: RicciFlatManifoldsAndSpecialHolonomyDictionary §9.3, "X is of K3^[n]-type", 4 clauses: family → 1.5; deformation equivalence by chains → 1.5; equivalence relation → 1.5 first statement; deformation equivalent ⇒ diffeomorphic, same Betti numbers → 1.5 second statement through B1.5, with its holomorphic-to-real step owned by ComplexComparisonPartII §C5.2 (R01).
- Record audit: 8 layers at the merge base, none removed or retitled. One heading is added (1.5), at the end of Layer 1 before its Examples, so the numbering of the existing units is untouched. No Lean declaration is added, removed or restated, and no unit's fingerprint changes.
- Library declarations opened at the pins:
  - `IsProperMap` (Mathlib, `Topology/Maps/Proper/Basic.lean`);
  - `Manifold.IsSubmersionAt` (Mathlib, `Geometry/Manifold/Submersion.lean`);
  - the pinned Tau Ceti has Ehresmann connections (`Geometry/Manifold/Submersion/EhresmannConnection`) but no Ehresmann fibration theorem and no deformation equivalence.
- Cross-roadmap citations resolved: SmoothBundlesConnections B1.5; ComplexComparisonPartII §C5.2 with its ownership row, on `main` and at this head; the consumer's §9.3 and its contract cite §1.5 for exactly what it states. No roadmap on `main` or in an open pull request defines deformation equivalence of compact complex manifolds (searched "deformation equivalen" everywhere).
- Checks run here: dependency check `depcheck: 138 roadmaps, 686 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 211529247972`; the worker's checks all passed at this head. `Suggested.lean` elaborates with 27 `sorry` warnings and nothing else. The citation resolver's one lead, `TauCeti.Analysis.Distribution.DeltaSeries` in the untouched 5.2, is a module that exists at the pin.
- Other open pull requests on this folder: #3027 also changes this README but adds no §1.5 (its Layer 1 ends at 1.4), so the two do not add the same id. The description's shared-folder paragraph says that whichever merges second is rebased.
- The pull request's text: the title and the sentence on this folder ("new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes") agree with the head.

Overlap check: read ComplexComparisonPartII (on `main` and at this head), SmoothBundlesConnections and RealAnalyticGeometry. The holomorphic application of Ehresmann's theorem is shared with ComplexComparisonPartII, whose §C5.2 owns it (R01). B1.5 belongs to SmoothBundlesConnections and is cited. Nothing is shared with RealAnalyticGeometry.

Source independence: changed passages only. §1.5 cites no source. Its definition and three Checks were compared with Huy99 §1.12 (Huy99 line 381) and with the real properness Check of SmoothBundlesConnections B1.5: 4 passages against 1 source and 1 roadmap, nothing shared beyond the words "proper" and "holomorphic". Largest share: none, since the changed passages carry no locator. Contents not compared, since no layer is added, removed or reordered.

Research link: §1.5's deformation equivalence is the relation in which Huybrechts (Invent. Math. 1999, §§1.12 and 2) states the basic results on irreducible symplectic manifolds and the K3^[n] deformation type, going back to Kodaira–Spencer (Ann. of Math. 1958). This rests on the consumer README's citations and on Huy99, which was read.

Scope: mainstream mathematics — families of compact complex manifolds and deformation equivalence: Kodaira–Spencer, Ann. of Math. 67 (1958); Huybrechts, Invent. Math. 135 (1999), §1.12 (arXiv text read); venues from the zbMATH/MaRDI records; no cited author matches the pull request's author.

## Not verifiable

- Kodaira–Spencer 1958 and the published version of Huybrechts 1999: not opened. Their venues come from bibliographic records, and no statement of §1.5 rests on them.
- Kolář–Michor–Slovák, Lemma 9.2 (the source of B1.5): not opened; it lies outside this folder's change.

## Source issues

- none

## For the human reviewers

- none
