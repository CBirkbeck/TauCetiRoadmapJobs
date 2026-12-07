# Review of FourManifolds (pull request #3793 at d5a2fcb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 414 changed lines since `2b467e2`. It checks the new §3.10 (recognition of homotopy four-spheres and the four-dimensional topological Poincaré conjecture), the new §8.4 (exotic four-spheres and Mathlib's smooth Poincaré statement), the sentences that now point to them, and the nine new `Suggested.lean` declarations. Every statement holds as written, including `nonempty_homeomorph_sphere_four` without compactness or second countability, and every step of the proof routes has an owner, so there is no finding. The head is the one the previous review read, so its five small corrections and two format notes all still stand, none blocking: the cited Tau Ceti orientation declarations cover only a manifold in universe 0 (C01), a Freedman–Quinn locator is not in the recorded copy (C02), the scope section misattributes the two-open van Kampen theorem (C03), one sentence on where surgery is used is wrong (C04), and one declaration is padding (C05). One point is left for the human reviewers: which Freedman–Quinn edition the citations should use.

## C01 — The Tau Ceti orientation declarations §3.10 cites exist only for a manifold in universe 0, while the §3.10 targets are stated for `M : Type u`

An implementer working at a universe other than 0 cannot apply the declarations §3.10 names for `H₄(M;ℤ) ≅ ℤ`:

- `TauCeti.HomologicalOrientation M E d` takes `M E : Type w` in one universe (`TauCeti/AlgebraicTopology/Singular/LocalHomology/Orientation/Homological.lean`). With E = `EuclideanSpace ℝ (Fin 4)` this forces `M : Type`, and `ofSimplyConnectedSpace` inherits the restriction.
- `TauCeti.HomologicalOrientation.fundamentalClassEquiv` is declared for `M E : Type`, with target the homology in `ModuleCat.{0} ℤ` (`…/LocalHomology/FundamentalClass.lean`).
- AlgebraicTopology 6.4's `poincareDuality_of_isFundamentalClass` takes `R : Type u`, so "R=ℤ" in item 2 means `ULift.{u} ℤ`.

The declarations are cited without this restriction in the opening of §3.10 (README lines 1648–1652), in item 2 (line 1674) and in the supplier contracts (line 3337). No result is affected: AlgebraicTopology 6.3, which the *Needs:* line already lists, owns the fundamental class in general. Either say that the two pinned declarations cover `M : Type` and that AlgebraicTopology 6.3 covers `Type u`, or state §3.10 for `M : Type`, as §8.4 already is.

## C02 — "Corollary 7.1B (printed p. 102)" is not where the recorded Freedman–Quinn text has the four-dimensional Poincaré conjecture

A reader holding the copy the roadmap records (the 2013 reformat) finds nothing at this locator. There printed p. 102 is blank, between pp. 101 and 103, and the statement, with the proof by the cone on M with a ball removed that item 4 describes, is Corollary 7.2.1 on printed p. 106 (`freedmanquinn` line 3589). The locator appears in item 4 of §3.10 (line 1735), in the References (line 3558) and in the docstring of `nonempty_homeomorph_sphere_four` (`Suggested.lean` line 190). If 7.1B and p. 102 are first-edition numbers, would you add the reformat's, as §3.6 does for Theorem 11.7B ("which is Theorem 11.11, printed p. 224, in the 2013 reformat")?

## C03 — The scope section gives "the van Kampen theorem for unions" to GraphsOfSpaces, but AlgebraicTopology §1.4 on main owns the two-open form

The sentence at line 3258, "The van Kampen theorem for unions is the GraphsOfSpaces roadmap's (§6.2)", sends a reader to a roadmap that is not on main for a theorem main already has. AlgebraicTopology §1.4 on main owns the two-open theorem (`TauCeti.vanKampenQuotientEquiv`). GraphsOfSpaces §6.2, at the head of its pull request, owns the form for gluing along collared boundary pieces, and it cites AlgebraicTopology §1.4 for the two open sets. The downstream-consumers paragraph (line 3170) already words this correctly. Would you write "the two-open van Kampen theorem is AlgebraicTopology §1.4's, and its form for gluing along collared boundary pieces GraphsOfSpaces §6.2's"?

## C04 — §8.4 says its first equivalence makes the only use of topological surgery in the subsection, but the smooth recognition form uses it too

The sentence at line 3102 reads "The second direction is the only use of topological surgery in this subsection." In the next paragraph the backward direction of `exists_isExoticFourSphere_iff_exists_eulerChar_eq_two` applies §3.10's `nonempty_homeomorph_sphere_four_of_eulerChar_eq_two`, which rests on item 4 and so on §3.8's surgery classification. Suggested wording: "The converse directions of both equivalences use topological surgery, through §3.10."

## C05 — `not_isExoticFourSphere_sphere` closes in one term, so as a target it asks an implementer for nothing

`exact fun h => h.2.false (Diffeomorph.refl _ _ _)` proves it against the pinned Mathlib (elaborated on a copy of the file). It also mirrors the first Check of §8.4 (line 3120), which names it. If it is kept as a sanity check of the definition, would you say so in its docstring? The alternative is to leave it to the README Check and drop the Lean name there.

## N01 — In `Suggested.lean` the §3.10 block (line 146) stands after the Layer 7 declarations; placed after `freedmanSliceTheorem` it would be in README order.

## N02 — Untouched text: README, Layers 1–3 and 7 (for example §2.1, line 399, "`gompfstipsicz` lines 730–734") cite line numbers of a text extraction no reader holds; the printed page or theorem number beside each is enough.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| `finiteCWType_of_simplyConnected` (§3.10.1) | S⁴, CP², S²×S²; `infer_instance` probe | mapping-cone cells 1+r+1 with r = 0, 1, 2; transport lemma has both spaces in one universe; instance does not synthesize | true; not padding |
| `homologySphere_of_simplyConnected_of_eulerChar_eq_two` (§3.10.2) | S⁴, CP², S²×S² | H¹=Ext(H₀)×Hom(H₁)=0; H₃≅H¹=0; H³≅H₁=0 so Ext(H₂,ℤ)=0; χ=2+b: b = 0, 1, 2 for χ = 2, 3, 4 | true; conclusion is verbatim the hypotheses of AlgebraicTopology 8.7's corollary |
| Remark after item 2 (H₁=0 suffices for homology) | X = surgery on {p}×S¹ in Σ×S¹ | π₁(X)=π₁(Σ), order 120, perfect; χ=(0−0+0)+2−0=2; b=0 | true; X not ≃ S⁴, so item 3 needs π₁=1 |
| `nonempty_homotopyEquiv_sphere_four_of_eulerChar_eq_two` (§3.10.3) | n=4 against `hn : 2 ≤ n`; `CWType` instance | 4 ≥ 2; `TauCeti.FiniteCWType.toCWType` is an instance at the pin | true |
| `nonempty_homeomorph_sphere_four` (§3.10.4) | noncompact M; M not second countable; Mathlib's `proof_wanted` at n=4 | H₄(M)=ℤ against H₄(U)=0 for connected noncompact U (Hatcher 3.29, no countability used); compact ⇒ second countable; binders equal the `proof_wanted`'s | true with no further hypothesis |
| Item 4, Kirby–Siebenmann step | rank-zero form | H²(M;ℤ/2)=0, w₂=0, σ=0, KS=σ/8=0 (`freedmanquinn` line 6087), equal to KS(S⁴) | true; §4.2 states the F=∅ case |
| Item 4, classification step (§3.8, affected) | h: 0→0 between rank-zero forms | Freedman–Quinn §10.1 uniqueness, printed p. 172 (`freedmanquinn` line 5935): forms and ks agree ⇒ homeomorphism | supported |
| `nonempty_homeomorph_sphere_four_of_eulerChar_eq_two` (§3.10.5) | S⁴; S¹×S³#S²×S²; CP² | χ=2, π₁=1 holds; χ=0+4−2=2 with π₁=ℤ excluded; χ=3 excluded | true; headline, kept |
| §3.10 Checks | S⁴, CP², S²×S², S¹×S³#S²×S², X | χ = 2, 3, 4, 2, 2; Betti sum 1−1+2−1+1=2 for the fourth | all true |
| `IsExoticFourSphere` (§8.4) | S⁴; CP²; ℝ⁴; variant "homotopy equivalent" | S⁴ fails second clause (identity); CP², ℝ⁴ fail first; variant agrees by §3.10.4 | determines its object |
| `not_isExoticFourSphere_sphere` | one-term probe | closes with `h.2.false (Diffeomorph.refl _ _ _)` | padding (C05) |
| `exists_isExoticFourSphere_iff_not_nonemptyDiffeomorphSphere` | ⇒ exotic M; ⇐ counterexample M | ⇒: ≃ₜ gives T2 and ≃ₕ, contradicting `IsEmpty`; ⇐: §3.10.4 gives ≃ₜ; both sides in `Type` | true both ways |
| `exists_isExoticFourSphere_iff_exists_eulerChar_eq_two` | ⇒ exotic M; ⇐ closed, π₁=1, χ=2 | ⇒: χ(S⁴)=1+(−1)⁴=2 through the homeomorphism, finite CW type from 8.7; ⇐: §3.10.5 | true both ways |
| Changed sentences in the overview, §3.1, §3.9, §8.3 | §3.10 and §8.4 at the head | sections exist with the subjects named; overview hypotheses equal the layers' | true |
| Universe of the §3.10 route | u=0, u>0 | `HomologicalOrientation` has M, E in one universe; `fundamentalClassEquiv` has `M : Type` | C01 |
| Freedman–Quinn locator, item 4 | reformat pp. 101–106 | p. 102 blank; statement is Corollary 7.2.1, p. 106 | C02 |
| Scope sentence on van Kampen | AlgebraicTopology §1.4 on main; GraphsOfSpaces §6.2 at its head | §1.4 owns two-open form; §6.2 owns collared gluing and cites §1.4 | C03 |
| §8.4 "only use of surgery" | backward direction of second equivalence | §3.10.5 → item 4 → §3.8 | C04 |

Downstream use: `nonempty_homeomorph_sphere_four_of_eulerChar_eq_two`, 7 clauses: topological 4-manifold → Mathlib `ChartedSpace (EuclideanSpace ℝ (Fin 4))` and `T2Space`; closed → `CompactSpace`; π₁=1 → `SimplyConnectedSpace`; finite CW type → `TauCeti.FiniteCWType`, discharged by §3.10.1; χ → `TauCeti.eulerChar`; S⁴ → `Metric.sphere (0 : EuclideanSpace ℝ (Fin 5)) 1`; homeomorphism → `≃ₜ`.

- Previous review: no findings to repair; this head is the one it read, so its C01–C05, N01 and N02 are unrepaired and restated above.
- Source locators checked against the text: Hatcher 7 (Theorem 3.2, p. 195; 3.26, p. 236; 3.29, p. 239; 3.30, p. 241; 4.32, p. 366; 4.33, p. 367; 4.37, p. 371), all correct; Freedman–Quinn 3 (Corollary 7.1B, giving C02; §10.1, p. 172; §10.2 spin relation).
- Mathlib declarations opened at the pin: 7 (`ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere`, the `proof_wanted` statements `ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere` and `exists_homeomorph_isEmpty_diffeomorph_sphere_seven`, `ContinuousMap.HomotopyEquiv.simplyConnectedSpace`, `ChartedSpace.secondCountable_of_sigmaCompact`, `Module.free_of_finite_type_torsion_free'`, `Homeomorph.toHomotopyEquiv`).
- Tau Ceti declarations opened at the pin: 18, every one the change names; all exist.
- Cross-roadmap citations resolved: AlgebraicTopology 1.4, 6.3, 6.4, 8.3, 8.7 and its three cited `Suggested.lean` signatures; GeometricTopology §1.4; HomotopySpheres §9A.4; GraphsOfSpaces §6.2 at its head.
- README at the merge base against the head: all 8 layers and every item kept; Layer 8's title is extended, same id and subject; no roadmap on main links to its old anchor.
- Elaboration: `lake env lean` on `Suggested.lean` gives 15 `sorry` warnings and nothing else; `#check @` on the new declarations shows no lost binder; one-tactic probes run on two candidates.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`. No file changed outside the folder.

Overlap check: read HomotopySpheres, GeometricTopology, TangentialBordism and GraphsOfSpaces; one object shared, the van Kampen theorem for unions, owned by AlgebraicTopology §1.4 (two-open form) and GraphsOfSpaces §6.2 (collared gluing), consumed by neither §3.10 nor §8.4 (C03). Homotopy four-sphere recognition, the four-dimensional topological Poincaré conjecture and exotic four-spheres are stated nowhere else, on main or at an open head.

Source independence: changed passages only; 8 passages compared with 3 sources (hatcher2002, freedmanquinn, the docstrings of Mathlib's Poincaré conjecture files), none shared beyond statements the mathematics forces; largest share freedmanquinn, 44 citations by name in the README; contents not compared, since the change adds no layer.

Research link: §3.10 states Freedman's 1982 topological Poincaré conjecture in dimension four (Freedman–Quinn 1990; reformat Corollary 7.2.1); §8.4 ties exotic four-spheres to the open smooth four-dimensional Poincaré conjecture as Mathlib states it. Rests on the README overview and on freedmanquinn.

## Not verifiable

- Freedman–Quinn "Corollary 7.1B, printed p. 102" in the first (1990) printing: the recorded copy is the 2013 reformat, so the first-edition number and page could not be read.

Automatic checks set aside as false positives: the scanner for roadmap names that may not be cited as suppliers flagged the mention of HomotopySpheres in the last Check of §8.4. That sentence says where the seven-dimensional exotic sphere is constructed (HomotopySpheres §9A.4 on main does state it) and is not a supplier citation: the *Needs:* line of §8.4 does not list it.

## Source issues

- **Misprint** in freedmanquinn at §10.8, printed p. 183, and §11.13, printed p. 235 (2013 reformat): the source says the h-cobordism theorem is "7.1C", a number the reformat's own Chapter 7 does not have; it should be the reformat's Theorem 7.2 and its variants; affects nothing.

## For the human reviewers

- Licence/edition: the recorded freedmanquinn copy is the 2013 reformat. The README mixes its pages (§10.1, printed p. 172) with numbers absent from it (7.1B, 11.7B). First-edition pages could not be checked.
