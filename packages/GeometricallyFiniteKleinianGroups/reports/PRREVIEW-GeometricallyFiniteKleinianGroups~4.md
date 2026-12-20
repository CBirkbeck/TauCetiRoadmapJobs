# Review of GeometricallyFiniteKleinianGroups (pull request #7236 at fd5f3ee)
**Verdict:** needs changes

**Summary.** Changes are needed. This is an incremental re-review: since `1f504e6` only the list of downstream consumers changed, and it now agrees with what four of its six consumers cite. None of the six findings of the previous review is repaired, since the text they concern is unchanged: the first combination theorem of §8.1 and `first_combination` are still false for two involutions that swap the discs (P1), and the compact core of §6.2, the ownership of boundary values in §10.4, the missing surface-subgroup headline, the torsion-free hypothesis of Maskit's planarity theorem and the locators all stand. There are four small corrections and two format notes; nothing new is left for a human.

## R01 (P1) — The first combination theorem of §8.1 is false as stated: two involutions that swap the discs satisfy every hypothesis and generate a non-discrete group

An implementer is asked to prove `first_combination`, and it has a counterexample. The statement (README lines 1058–1064, `Suggested.lean` lines 289–301) is unchanged.

Take `C = ℝ̂`, `B₁` the upper and `B₂` the lower half-plane, `a(z) = 1/z` and `b = r a r⁻¹` with `r = (cos φ, sin φ; −sin φ, cos φ)`, `φ/π` irrational, `Γ₁ = ⟨a⟩`, `Γ₂ = ⟨b⟩`, both of order 2, so `H = 1`. Recomputed at this head:
- `Im(1/z) = −Im z/|z|²`, so `a` swaps the half-planes; `r` is real and preserves each, so `b` swaps them too. Hence `aB₂ = B₁` is disjoint from `B₂` and `bB₁ = B₂` is disjoint from `B₁`: both precise-invariance hypotheses hold.
- `Ω(Γ₁) = Ω(Γ₂) = Ĉ`, so `C` meets `Ω(Γ₁) ∩ Ω(Γ₂)`.
- `b = (sin 2φ, cos 2φ; cos 2φ, −sin 2φ)` and `ab = (cos 2φ, −sin 2φ; sin 2φ, cos 2φ)`, with `tr² = 4cos² 2φ ∈ [0, 4)`: an elliptic element of infinite order. So `⟨Γ₁, Γ₂⟩` is not discrete, and `Γ₁ * Γ₂ → Γ` is not an isomorphism onto a Kleinian group.

In Lean, `Γ 0 = ⟨a⟩`, `Γ 1 = ⟨b⟩` satisfy `hpi₀`, `hpi₁` and `hΩ`, and the first conjunct of the conclusion fails. The missing hypothesis is that the pair is proper: some point of `B₁` lies in no `Γ₁`-translate of `B₂`, or some point of `B₂` in no `Γ₂`-translate of `B₁` (for the discreteness clause, in the form the route needs, an open set of such points). Add it to §8.1 and to `first_combination`; the second Check of §8.1 then has to show that the added hypothesis fails too, or argue without the theorem.

## R02 (P2) — In §6.2 the complement of the horoball images is not compact when there is a rank-one cusp

The first bullet (lines 912–916) still removes "their open images" of precisely invariant horoballs and calls the rest "a compact 3-manifold `M̄₀`". A horoball `{t > h}` lies in `ℍ³` and its closure in `ℍ³ ∪ Ω(Γ)` does not meet `Ω(Γ)`, so `M̄₀` contains all of `Ω(Γ)/Γ`, closed in `M̄(Γ)`. For the section's own second Check, `Γ = ⟨z ↦ z + 2, z ↦ z/(2z + 1)⟩`, that is two thrice-punctured spheres: closed and not compact; and the horospherical annulus `{t = h}/⟨z ↦ z + 2⟩` is `S¹ × ℝ`.

Repair: at a rank-one point `ξ = ∞` with `Λ ∖ {∞}` in the strip `|Im z| < R` (§4.2), remove `{(z, t) : t ≥ 0, (Im z)² + t² > ρ²}` for some `ρ > R` in place of the horoball. Rank-two cusps keep their horoballs.

## R03 (P2) — The boundary-values item of §10.4 is owned by PlanarQuasiconformalMaps §7.2 on main

§10.4 (lines 1375–1380) still asks to prove that a `K`-quasiconformal self-map of the half-plane has `M(K)`-quasisymmetric boundary values with `M(K) → 1`, and the scope section (line 1674) still claims "boundary values of quasiconformal maps". PlanarQuasiconformalMaps on main states this in §7.2 (`exists_isQuasisymmetric_boundary_values`) and says in its scope section that it owns it and that this roadmap's §10.4 uses it. This README does not name that roadmap anywhere.

Repair: replace the item by a citation of PlanarQuasiconformalMaps §7.2 on the *Needs:* line and in the supplier contracts, and drop it from the ownership list. Its §6.1 (circles are removable) provides "quasiconformal off a circle, hence quasiconformal", used without citation in §§10.1 and 10.4.

## R04 (P2) — A statable headline is missing from `Suggested.lean`: a closed surface subgroup of a cocompact group is quasi-Fuchsian exactly when it is geometrically finite

The overview (lines 47–49) and §10.3 state the equivalence; the file states only `IsQuasiFuchsian.isQuasiconvex`, and the module docstring does not list the equivalence as unstated. With the import `TauCeti.GroupTheory.SurfaceGroup.Basic` the following elaborates at the pins (run again at this head on a copy; `sorry` the only warning):

```lean
theorem probe_surface (hΓ : Γ.IsCofiniteKleinian)
    (hpar : ∀ g ∈ Γ, ¬ ProjectiveSpecialLinearGroup.IsParabolic g)
    (H : Subgroup Γ) (g : ℕ) (hg : 2 ≤ g)
    (e : Nonempty (H ≃* TauCeti.SurfaceGroup.Orientable g 0)) :
    IsGeometricallyFinite (H.map Γ.subtype) ↔ IsQuasiFuchsian (H.map Γ.subtype) := by
  sorry
```

Repair: state it.

## R05 (P2) — Maskit's planarity theorem in §8.2 is stated for every finitely generated Kleinian group, and fails for groups with torsion

Lines 1120–1123 still call `Δ → Δ/Γ_Δ` a "regular covering" given by simple loops "each lifting to a closed curve". For `Γ = ⟨z ↦ e^{2πi/3} z⟩`, `Δ = Ĉ` and `Δ → Δ/Γ` is `z ↦ z³`: branched, of degree 3, onto a sphere with trivial fundamental group, so no family of loops gives it. Its only use here is for torsion-free groups. Repair: add "torsion-free" to the statement.

## R06 (P2) — Books are still cited by a description of a chapter, and fourteen sections cite no source

Unchanged since the previous review. A reader cannot find the statement that is cited:
- books without a chapter, section or page number: "Beardon, the section on classification of elements; Marden" (lines 215–216), and the same form at lines 291–292, 394–395, 427–428, 629, 730–731, 909–910, 961, 967–968, 1058, 1281 and 1376–1377;
- papers by year alone: Jørgensen 1976, Ahlfors 1964 and 1966, Bers 1960 and 1967, Marden 1974, Maskit 1965, 1967 and 1970, Sullivan 1984 and 1985, Beardon 1968, Stratmann–Velani 1995, Earle–Kra–Krushkal 1994, Tukia–Väisälä 1984;
- no source at all: §§1.2, 1.4, 2.1, 2.2, 3.2, 3.3, 3.4, 4.4, 5.2, 5.4, 6.1, 9.1 and 10.3.

Repair: the number of the chapter, section, theorem or page in the edition cited, for each.

## C01 — `metadata.toml` lacks `core = true`

The file is still the single line `topic = "math.GT"`. The roadmap is geometry and topology, which is core; add `core = true` after the topic.

## C02 — The module docstring gives a reason that does not apply to the qualitative local-to-global criterion

Lines 46–47 of `Suggested.lean` still say that the criterion of §§9.3 and 10.4 lacks "a topology on `Hom(Γ, PSL(2, ℂ))`". Neither statement mentions that topology: both concern one homomorphism `ρ` and an equivariant map `F`. Give the carrier it does lack (quasi-geodesics of `ℍ²` and the equivariant map), or state it.

## C03 — §10.2 uses `Teich(S)` and the marking, which its *Needs:* line omits

The statement maps to `Teich(S) × Teich(S̄)`; the line (1335) lists only TeichmullerGeometry §7.4, and the supplier contract (line 1828) names Teichmüller space with no section. Add the section of TeichmullerGeometry Layer 1 to both.

## C04 — The consumer entry for HyperbolizationOfHakenManifolds names sections that roadmap does not use

The revised list is meant to say what each consumer cites, and for SurfaceSubgroupsOfHyperbolicThreeManifolds, TamenessAndTheCoveringTheorem, CubulatedHyperbolicGroupsAreVirtuallySpecial and GeometricConvergenceOfHyperbolicManifolds it now does. The entry at lines 1644–1645 was left as it was: "takes the combination theorems (§8.1), quasiconformal deformations and stability (§§9.1–9.3) and Bers' simultaneous uniformization (§10.2)". At its open head that roadmap cites no section of this one. Its Layer 0 restates what it needs and says those statements belong in this roadmap's Layers 1–4 (its §0.1), 6 and 7 (§0.2) and 9 (§0.4); it proves its own combination theorem along quasi-Fuchsian subgroups (its §5.4 says Klein's form does not cover its case) and its own form of Bers' theorem for finite-type surfaces. Write the entry by those layers. The entry for VirtualPropertiesOfThreeManifoldGroups (lines 1632–1636) is the same kind: that roadmap restates the statements and assigns them to Layers 2, 4 and 5, without citing §§5.3–5.4.

## N01 — The Dependencies paragraph of Layer 5 still names "RelativelyHyperbolicGroupsAndDehnFilling Layers 2–4 and 6" (line 880); no section of Layer 5 uses its Layer 6, which only the consumer entry at line 1636 mentions.

## N02 — In the new entry for SurfaceSubgroupsOfHyperbolicThreeManifolds, "the cusped theory of §§5.1–5.4" (line 1626) covers §§5.1–5.2, which are about convex cocompact and cocompact groups; "the coarse geometry of §§5.1–5.4" would describe all four.

## Questions for the author

- §8.1: for nontrivial `H`, does Maskit's statement need more than properness (geometric finiteness of `H`, a condition at the parabolic fixed points of `H` on `C`)? The book is paywalled, so I could not compare.
- §9.2: does Earle–Kra–Krushkal's proof use the Douady–Earle extension on component stabilizers, as the route says (lines 1194–1196)? The components of `Ω(Γ)` need not be discs. I could not read the paper.
- Which statement of §9.3 does Sullivan 1985 support; does Beardon 1968 prove the strict inequality `δ > k/2` of §11.6; is Douady–Earle's §9 where `K(M) → 1` is proved? The texts stay unread.

## Previous findings

- R01 — not repaired: "such that `C` contains a point of `Ω(Γ₁) ∩ Ω(Γ₂)`. Then `Γ = ⟨Γ₁, Γ₂⟩` is a Kleinian group" (lines 1063–1064), with no properness hypothesis; `first_combination` unchanged. R01 above.
- R02 — not repaired: "the complement in `M̄(Γ)` of their open images is a compact 3-manifold `M̄₀`" (line 913). R02 above.
- R03 — not repaired: the boundary-values item stands at lines 1375–1380 and PlanarQuasiconformalMaps is cited nowhere. R03 above.
- R04 — not repaired: `Suggested.lean` has `IsQuasiFuchsian.isQuasiconvex` and no equivalence; the docstring does not list it. R04 above.
- R05 — not repaired: "for a finitely generated Kleinian group `Γ` and a component `Δ` of `Ω(Γ)`" (line 1120). R05 above.
- R06 — not repaired: for example "Beardon, the section on classification of elements; Marden" (lines 215–216). R06 above.
- C01 — not repaired: `metadata.toml` is `topic = "math.GT"` alone. C01 above.
- C02 — not repaired: "a topology on `Hom(Γ, PSL(2, ℂ))`" (docstring, lines 46–47). C02 above.
- C03 — not repaired: "*Needs:* §§9.1, 9.3, 10.1; TeichmullerGeometry §7.4." (line 1335). C03 above.
- C04 — repaired: CATZeroCubeComplexes and PositivityOfUniversalPairings are no longer listed; the entry reads "**CubulatedHyperbolicGroupsAreVirtuallySpecial** takes finite covolume (§4.4) and `∂Γ ≃ₜ Ĉ`…(§5.2)", which is what that roadmap cites. A neighbouring entry is C04 above.
- N01 — not repaired: line 880. N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 8.1 first combination, `first_combination` | `a = 1/z`, `b = r a r⁻¹`, `φ/π` irrational | `b = (sin 2φ, cos 2φ; cos 2φ, −sin 2φ)`; `ab` rotation, `tr² = 4cos² 2φ < 4`; hypotheses hold | false | R01 |
| 6.2 Marden, compact core | `⟨z + 2, z/(2z + 1)⟩` | `Ω/Γ` two thrice-punctured spheres inside the complement; annulus `S¹ × ℝ` | false | R02 |
| 8.2 planarity | `⟨e^{2πi/3} z⟩` | `z ↦ z³`, degree 3, branched; `π₁` of the quotient trivial | false with torsion | R05 |
| 10.3 surface subgroups (headline) | Lean probe; fibre subgroup; subgroup swapping the two sides | elaborates; fibre: neither side holds; swap gives a non-orientable surface group, excluded by `Orientable g 0` | headline absent | R04 |
| 10.4 boundary values | PlanarQuasiconformalMaps §7.2 on main | same statement with `M(K) → 1`, declared there | two owners | R03 |
| consumers: SurfaceSubgroupsOfHyperbolicThreeManifolds | sections cited at its open head | 1.2, 1.4, 2.1, 3.1, 3.3, 4.3, 4.4, 5.1–5.4, 9.2, 10.1, 10.3, 10.4: all listed | agrees | N02 |
| consumers: TamenessAndTheCoveringTheorem | sections cited at its open head | 1.4, 1.5, 2.1, 2.3, 2.4, 3.1–3.3, 4.3, 4.4, 6.2, 7.4, 10.1, 10.3: equal to the entry; 6.1 and 7.3 not cited | agrees | none |
| consumers: CubulatedHyperbolicGroupsAreVirtuallySpecial | sections cited at its open head | 4.4, 5.2 | agrees | none |
| consumers: GeometricConvergenceOfHyperbolicManifolds | sections cited at its open head | 1.1, 1.3, 1.4, 1.5, 2.3, inside the entry's §§1.1–1.5, 2.3 | agrees | none |
| consumers: HyperbolizationOfHakenManifolds | mentions at its open head | five, none with a section; Layers 1–4, 6, 7, 9 named; entry says §§8.1, 9.1–9.3, 10.2 | differs | C04 |

The rows of the previous review, of `1f504e6`, stand for every statement not listed here: no statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | RelativelyHyperbolicGroupsAndDehnFilling §6.1 | open head | yes | relative quasiconvexity, definitions; unchanged line |
| Downstream consumers | SurfaceSubgroupsOfHyperbolicThreeManifolds, TamenessAndTheCoveringTheorem, CubulatedHyperbolicGroupsAreVirtuallySpecial, GeometricConvergenceOfHyperbolicManifolds (as consumers) | open heads | yes | each cites the sections listed |
| Downstream consumers | VirtualPropertiesOfThreeManifoldGroups, HyperbolizationOfHakenManifolds (as consumers) | open heads | in part | by layer, not by the sections listed (C04) |

No *Needs:* line changed.

- Changed passage: the six entries of the consumer list, each compared with the consumer's README at its open head (all mentions of this roadmap in 11 open roadmaps and one on main were read).
- Library and roadmap declarations opened: PlanarQuasiconformalMaps §7.2 and `exists_isQuasisymmetric_boundary_values` on main; `TauCeti.GroupTheory.SurfaceGroup.Basic` at the pin.
- Elaboration of `Suggested.lean`: 27 `sorry` warnings and nothing else. The targeted build passed in the worker's run. No file changed, so signatures stand as in the previous review.
- Dependency check: `depcheck: 52 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: 27 lines, all `UNRESOLVED … no roadmap has that name`; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Nothing changed outside the folder; no unit changes fingerprint.
- Pull request's title and description read against this head: no sentence contradicted (they do not describe the consumer list beyond GeometricConvergenceOfHyperbolicManifolds, which is right).
- Seeded sample: no sampled target lies in the changed passage.

Overlap check: read SurfaceSubgroupsOfHyperbolicThreeManifolds, HyperbolizationOfHakenManifolds, GeometricConvergenceOfHyperbolicManifolds, VirtualPropertiesOfThreeManifoldGroups, GromovHyperbolicGroups (open), CoarseGeometryOfGroupsDictionary, TeichmullerGeometry, KleinianGroups and PlanarQuasiconformalMaps (main). Shared objects: quasisymmetric boundary values, owner PlanarQuasiconformalMaps §7.2 (R03); the limit set and quasiconvexity, owner CoarseGeometryOfGroupsDictionary, restated in Lean with the owner named. HyperbolizationOfHakenManifolds and VirtualPropertiesOfThreeManifoldGroups restate statements of Layers 1–7 and 9 in their own sections and name this roadmap as their owner.

Source independence: changed passages only: the changed passage cites no source and takes no wording from one; the previous review's comparison (10 passages, 6 sources, none shared; largest share Marden 2016, about 7 of roughly 60 locators; contents not compared, the text being unreadable) stands.

Research link: Layers 5 and 10 supply the quasiconvexity and the local-to-global criteria for quasi-Fuchsian surface subgroups used by Kahn–Markovic (Ann. of Math. 2012) toward Agol's virtual Haken theorem. Layer 11 is the Patterson–Sullivan theory of Sullivan (Publ. IHÉS 1979), Bishop–Jones (Acta 1997) and Stratmann–Velani (1995). This rests on the README's consumers section and on Sullivan 1979, Theorems 1 and 7.

Scope: mainstream mathematics — Kleinian groups: Sullivan and Bowen, Publ. Math. IHÉS 50 (1979), verified on Numdam; Beardon–Maskit, Acta Math. 132 (1974), by DOI; Kapovich–Liu, Ann. Acad. Sci. Fenn. Math. 44 (2019), read on arXiv; Marden, Cambridge UP (2016), as cited; no source by the pull request's author.

## Not verifiable

- The locators of the carried findings' sources (Maskit's book for §8.1, Marden 1974 for §6.2, Maskit 1965 for §8.2) are paywalled; the findings rest on the computations above, not on the texts.
- Everything listed as not verifiable in the previous review stays so: no source was added or changed.

Automatic checks set aside as false positives: the 27 unresolved citations of the section check, each of a roadmap that is still an open pull request (named in the description's list of suppliers) and so absent from the tree the check reads.

## Source issues

- none

## For the human reviewers

- Not tested: Marden, *Hyperbolic Manifolds* (Cambridge, 2016), the source with the largest share of locators, could not be read, so wording and arrangement were not checked against it.
- Locators into the other paywalled books and papers (listed under Not verifiable in the previous review) were not checked against their texts.
