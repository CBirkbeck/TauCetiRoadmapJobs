# Review of FourManifolds (pull request #3793 at d5a2fcb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 414 changed lines since `2b467e2`. It checks the new §3.10 (homotopy four-sphere recognition and the topological Poincaré conjecture in dimension four), the new §8.4 (exotic four-spheres and Mathlib's smooth Poincaré statement), the passages that point to them, and the nine new `Suggested.lean` declarations. Every statement is true as stated, including `nonempty_homeomorph_sphere_four` without compactness or second countability, and every proof route rests on an owned input. What remains is five small corrections and two format notes, none blocking — Tau Ceti's orientation inputs exist only for a manifold in universe 0 (C01), a Freedman–Quinn locator can't be found in the recorded copy (C02), van Kampen for unions is credited to a roadmap not on main although AlgebraicTopology on main owns the two-open form (C03), one sentence on §8.4's use of surgery is wrong (C04), one declaration is padding (C05) — and one point for the human reviewers, on which Freedman–Quinn edition the citations should use.

## C01 — The Tau Ceti orientation inputs that §3.10 cites exist only for a manifold in universe 0, but the §3.10 targets are stated for `M : Type u`

At universe u ≠ 0, an implementer can't apply the declarations §3.10 names for H₄(M;ℤ) ≅ ℤ:

- `TauCeti.HomologicalOrientation M E d` takes `M E : Type w` in a single universe (`TauCeti/AlgebraicTopology/Singular/LocalHomology/Orientation/Homological.lean`). With E = `EuclideanSpace ℝ (Fin 4)`, that forces M into universe 0, so `ofSimplyConnectedSpace` has the same restriction.
- `fundamentalClassEquiv` is stated for `M E : Type` (`…/LocalHomology/FundamentalClass.lean`).
- AlgebraicTopology 6.4's `poincareDuality_of_isFundamentalClass` takes `R : Type u`, so "R=ℤ" has to mean `ULift.{u} ℤ`.

These declarations are cited without the restriction in three places: the opening of §3.10 (README lines 1648–1652), item 2 (line 1674) and the supplier contracts (line 3337). The results stay true in every universe. Two possible repairs:

- say that the pinned inputs cover `M : Type`, and name what covers `Type u` (for instance Tau Ceti's universe-general `TauCeti.existsUnique_singularHomology_localHomologyRestriction_eq_of_invariant`, with coefficients `ULift.{u} ℤ` on a chart model lifted to `Type u`);
- or state §3.10 for `M : Type`, as §8.4 already does.

## C02 — The Freedman–Quinn locator for the four-dimensional Poincaré conjecture can't be found in the copy the roadmap records

The README cites "Corollary 7.1B (printed p. 102)" at item 4 of §3.10 (line 1735) and in the References (line 3558). The docstring of `nonempty_homeomorph_sphere_four` (`Suggested.lean` line 190) cites Corollary 7.1B. The recorded copy is the 2013 reformat. There, printed p. 102 is a blank page between the Part II title and its introduction. The statement, with the cone-minus-a-ball h-cobordism proof that item 4 describes, is Corollary 7.2.1 on printed p. 106. If 7.1B and p. 102 are first-edition numbers, would you also give the reformat's numbers? §3.6 already does this for Theorem 11.7B ("which is Theorem 11.11, printed p. 224, in the 2013 reformat").

## C03 — The scope section credits "the van Kampen theorem for unions" to GraphsOfSpaces, a roadmap not on main, when AlgebraicTopology on main owns the two-open form

The scope sentence at line 3258 says "The van Kampen theorem for unions is the GraphsOfSpaces roadmap's (§6.2)". AlgebraicTopology §1.4 on main owns the two-open van Kampen theorem (`TauCeti.vanKampenQuotientEquiv`). GraphsOfSpaces §6.2, at the head of its pull request, owns only the form for gluing along collared boundary pieces, and it cites AlgebraicTopology §1.4 for the two-open form. After this pull request merges, `main` would also cite a §6.2 that isn't on main. The downstream-consumers paragraph (line 3170) already computes χ for two open sets, so AlgebraicTopology §1.4 serves that consumer as well. Would you write "the two-open van Kampen theorem is AlgebraicTopology §1.4's, and the collared-gluing form GraphsOfSpaces §6.2's", or cite only AlgebraicTopology §1.4 in both places?

## C04 — §8.4 says its first equivalence makes the only use of topological surgery in the subsection, but the smooth recognition form uses it too

The sentence at line 3103 reads "The second direction is the only use of topological surgery in this subsection." In the next paragraph, the backward direction of `exists_isExoticFourSphere_iff_exists_eulerChar_eq_two` uses §3.10's `nonempty_homeomorph_sphere_four_of_eulerChar_eq_two`. That rests on item 4, which uses §3.8's surgery classification. Suggested wording: "The converse directions of both equivalences use topological surgery, through §3.10."

## C05 — `not_isExoticFourSphere_sphere` holds in one term, so as a target it asks an implementer for nothing

`fun h => h.2.false (Diffeomorph.refl _ _ _)` closes it against the pinned Mathlib. It also mirrors the first §8.4 Check (line 3120), which names it. If it's a sanity check of the definition, would you say so in its docstring? Alternatively, leave it to the README Check and drop the Lean name from that Check.

## N01 — `Suggested.lean` puts the §3.10 block (line 146) after the Layer 7 declarations; under its Layer 3 heading, after `freedmanSliceTheorem`, it would be in README order.

## N02 — Untouched text: README, Layers 1–3 and 7 and the supplier contracts (for example §1.1, line 157, `gompfnotes2018 line 56`) carry about forty line numbers of a text extraction that no reader holds; the printed page or theorem number next to each one is enough.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| `finiteCWType_of_simplyConnected` (§3.10.1) | S⁴, CP²; `infer_instance` probe | mapping cone cells: S⁴ 1+0+1, CP² 1+1+1; the instance does not synthesize | true, not padding; second countability comes from compactness, as the CW-type gap requires |
| `homologySphere_of_simplyConnected_of_eulerChar_eq_two` (§3.10.2) | S⁴, CP², S²×S² | χ=2+b: S⁴ b=0; CP² χ=3, b=1; S²×S² χ=4, b=2; UCT gives H¹=0; PD gives H₃=H¹=0 | true; hypotheses match AlgebraicTopology 8.7's `nonempty_homotopyEquiv_sphere_of_homologySphere` exactly |
| Remark after item 2 (H₁=0 enough for homology) | X = surgery on {p}×S¹ in Σ×S¹ | π₁ of order 120, H₁=0, χ=0−0+0+2−0=2, so b=0 | true; X is not ≃ S⁴, so item 3 needs π₁=1 |
| `nonempty_homotopyEquiv_sphere_four_of_eulerChar_eq_two` (§3.10.3) | n=4 against hn : 2 ≤ n; CWType instance | 4 ≥ 2; `TauCeti.FiniteCWType.toCWType` is an instance at the pin | true |
| `nonempty_homeomorph_sphere_four` (§3.10.4) | noncompact M; M not second countable; Mathlib `proof_wanted` at n=4 | H₄(M)=ℤ, against H₄(U)=0 for connected noncompact U (Hatcher's manifolds are Hausdorff and locally Euclidean); compact, hence second countable; binders match the `proof_wanted` | true without extra hypotheses |
| Item 4, KS step | rank-zero form | σ=0, H²(M;ℤ/2)=0 so w₂=0, KS=σ/8=0 mod 2 (freedmanquinn line 6087) = KS(S⁴) | true; §4.2 states the F=∅ case |
| `nonempty_homeomorph_sphere_four_of_eulerChar_eq_two` (§3.10.5) | S⁴; S¹×S³#S²×S²; CP² | χ=2, π₁=ℤ excluded; χ=3 excluded; one `exact` from items 3 and 4 | true; headline corollary, kept |
| §3.10 Checks | S⁴, CP², S²×S², S¹×S³#S²×S², X | χ = 2, 3, 4, 0+4−2=2, 2; H₁ = 0, 0, 0, ℤ, 0 | all true |
| `IsExoticFourSphere` (§8.4) | S⁴, CP², ℝ⁴; homotopy-equivalence variant | S⁴ fails (identity diffeomorphism); CP² fails (χ=3); ℝ⁴ noncompact; variant coincides by §3.10.4 | determines its object |
| `not_isExoticFourSphere_sphere` | one-term probe | closes with `h.2.false (Diffeomorph.refl _ _ _)` | padding (C05) |
| `exists_isExoticFourSphere_iff_not_nonemptyDiffeomorphSphere` | ⇒ exotic M; ⇐ counterexample M, T2 only | ⇒: homeomorphism gives ≃ₕ, which contradicts IsEmpty; ⇐: §3.10.4 gives ≃ₜ | true in both directions; both sides in `Type` |
| `exists_isExoticFourSphere_iff_exists_eulerChar_eq_two` | ⇒ via `Homeomorph.eulerChar_eq`; ⇐ via §3.10.5 | χ(S⁴)=1+(−1)⁴=2; `FiniteCWType` is a `Prop` class, so the existential instance can't change χ | true |
| Overview paragraph (lines 33–43) | §3.10 and §8.4 statements | same hypotheses and conclusions | true |
| Freedman–Quinn remark, item 4 | reformat Corollary 7.2.1 | cone on M with a ball removed gives a 5-dimensional h-cobordism; number and page differ | C02 |
| §8.4 "only use of surgery" sentence | backward direction of the second equivalence | §3.10.5 → item 4 → §3.8 | C04 |
| Scope sentence on van Kampen | AlgebraicTopology §1.4 on main; GraphsOfSpaces §6.2 at its head | §1.4 owns the two-open form; §6.2 defers to it | C03 |
| Universe of the §3.10 route | u=0, u>0 | `HomologicalOrientation` needs M and E in one universe; `fundamentalClassEquiv` needs M : Type | C01 |
| Sample §3.9 (changed sentence) | §3.10 and §8.4 at the head | both exist with the subjects named | true |
| Sample §4.2 (affected, F=∅) | Freedman–Quinn §10.2, reformat p. 175 | closed spin TOP: σ/8 ≡ ks mod 2 | supported |

Downstream use: `nonempty_homeomorph_sphere_four_of_eulerChar_eq_two`, 7 clauses: topological 4-manifold → Mathlib `ChartedSpace (EuclideanSpace ℝ (Fin 4))` + `T2Space`; closed → `CompactSpace`; π₁=1 → `SimplyConnectedSpace`; finite CW type → `TauCeti.FiniteCWType`, discharged by §3.10.1; χ → `TauCeti.eulerChar`; S⁴ → `Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1`; homeomorphism → `≃ₜ`.

- Source locators checked against the text: Hatcher, 7 (Theorem 3.2, p. 195; Theorem 3.26(c), p. 236; Proposition 3.29, p. 239; Theorem 3.30, p. 241; Theorem 4.32, p. 366; Corollary 4.33, p. 367; Theorem 4.37, p. 371), all correct, plus the definition of a manifold on p. 231; Freedman–Quinn, 3 (Corollary 7.1B, giving C02; §10.1, p. 172; §10.2, p. 175).
- Mathlib declarations opened at the pin: 8 (`ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere`, the `proof_wanted` `ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere` and `exists_homeomorph_isEmpty_diffeomorph_sphere_seven` in `Wanted/Geometry/Manifold/PoincareConjecture.lean`, `ContinuousMap.HomotopyEquiv.simplyConnectedSpace`, `ChartedSpace.secondCountable_of_sigmaCompact`, `Module.free_of_finite_type_torsion_free'`, `Homeomorph.toHomotopyEquiv`, `Diffeomorph.refl`).
- Tau Ceti declarations opened at the pin: 18, every one the change names, plus the universe-general section lemma of C01.
- Cross-roadmap citations resolved: AlgebraicTopology 1.4, 6.3, 6.4, 8.3 and 8.7, with its `Suggested.lean` signatures; GeometricTopology §1.4; HomotopySpheres §9A.4 on main; GraphsOfSpaces §6.2 at its head.
- README at the merge base against the head: all 8 layers and every item kept; the Layer 8 title is extended with the same id and subject; no roadmap links to its old anchor.
- Elaboration: `lake env lean` on `Suggested.lean` gives only 15 `sorry` warnings. `#check @` of the 9 new declarations matches the README statements, with no dropped binders; one-tactic probes were run on all three candidates.
- Dependency check: `depcheck: 49 roadmaps, 241 edges, 0 problem(s)`. The gate passes every check except the dropped-names scanner (set aside below).
- Overlap check: read HomotopySpheres (main and the open revision), GeometricTopology (main and two open revisions), SurfacesInFourManifolds, TangentialBordism and GraphsOfSpaces. One object is shared: van Kampen for unions, owned by AlgebraicTopology §1.4 on main in its two-open form and by GraphsOfSpaces §6.2 in its collared-gluing form. FourManifolds consumes neither (C03). Recognition of homotopy four-spheres, the four-dimensional topological Poincaré conjecture and exotic four-spheres are owned only here; GeometricTopology owns the three-dimensional case and credits Freedman's work to FourManifolds.

Source independence: changed passages only; 9 passages compared with 4 sources (hatcher2002, freedmanquinn, the docstrings of Mathlib's PoincareConjecture files, HomotopySpheres §9A.4); nothing shared beyond wording the mathematics forces (at most 3 consecutive words, with the Freedman–Quinn proof of Corollary 7.2.1). Largest share freedmanquinn, 44 of about 160 source citations by name. Contents not compared: the change adds no layer, only one subsection at the end of each of Layers 3 and 8.

Research link: §3.10 states Freedman's 1982 topological Poincaré conjecture in dimension four (Freedman–Quinn 1990; reformat Corollary 7.2.1). §8.4 ties exotic four-spheres to the open smooth four-dimensional Poincaré conjecture as Mathlib records it. Rests on the README overview and on freedmanquinn.

## Not verifiable

- Freedman–Quinn "Corollary 7.1B, printed p. 102" in the first (1990) printing: the copy in the manifest is the 2013 reformat, so the first-edition number and page could not be read.

Automatic checks set aside as false positives: the scanner for names that may not be cited flagged the mention of HomotopySpheres in the last §8.4 Check. That mention says where the seven-dimensional exotic sphere is constructed, is accurate (HomotopySpheres §9A.4 on main), and is not a supplier citation: §8.4's *Needs:* line does not list it.

## Source issues

- **Misprint** in freedmanquinn (2013 reformat) at §10.8, printed p. 183, and §11.13, printed p. 235: the text appeals to "version 7.1C" of the h-cobordism theorem, a first-edition number with no counterpart in the reformat's own numbering; it should point to the reformat's Theorems 7.2–7.3; affects nothing.

## For the human reviewers

- The manifest's freedmanquinn copy is the 2013 reformat. Its preface asks publications to use first-edition numbering. The README mixes reformat pages (§10.1, printed p. 172) with first-edition numbers (7.1B, 11.7B). First-edition pages could not be checked.
