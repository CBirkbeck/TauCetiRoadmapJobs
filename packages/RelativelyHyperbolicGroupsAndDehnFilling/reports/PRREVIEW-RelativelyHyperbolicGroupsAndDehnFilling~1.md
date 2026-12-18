# Review of RelativelyHyperbolicGroupsAndDehnFilling (pull request #7204 at 518a85c)
**Verdict:** needs changes

**Summary.** Changes are needed. Four mathematical statements are false as written: Agol's height-decrease theorem in 10.2, stated without "H infinite"; the accessibility item of 12.3, which says the vertex-group limit sets *are* the components of the boundary; the reduction for finite members in 8.1; and two Checks (4.2, 9.1). Two further findings concern `Suggested.lean`: the Osin07 Corollary 1.2 declaration is narrower than the README and its own docstring, and two headline clauses that can be stated at the pins are missing. There are also eleven small corrections and two format notes, none blocking. The humans have to decide on one author-modified theorem (12.3) and on citing two arXiv-only sources.

## R01 (P2) — Agol's Theorem A.40, as restated in 10.2, is false for finite H, and the overview's version also drops the induced peripheral structure

An implementer is asked to prove a false statement, and CubulatedHyperbolicGroupsAreVirtuallySpecial cites §10.2 for it. Section 10.2 (line 830) says that for G hyperbolic, H quasiconvex and P the induced structure, long H-fillings with finite-index kernels "lower the height of `H` strictly". Take H finite. GromovHyperbolicGroups §9.4 then gives an empty malnormal core, because 9.3 has no infinite intersections, so P = ∅. The only filling is then the identity and the height stays 0, so it cannot drop below 0. Agol's Theorem A.40 (arXiv v1, p. 28) has the same omission. His Theorem A.16, which 10.2 also restates, assumes height k ≥ 1.

The overview (lines 40–44) says that "in the hyperbolic case with finite-index kernels they lower it" for any fully relatively quasiconvex H. This also fails without "P is the structure induced by H". With P = ∅ and H infinite quasiconvex, the identity is again the only filling.

Add "H infinite (height at least 1)" to the 10.2 statement of Theorem A.40. In the overview, say "for the peripheral structure induced by an infinite quasiconvex H".

## R02 (P2) — The accessibility item of 12.3 says the vertex-group limit sets are all the components of ∂(G, P); that is false

The item is listed under "Prove", so it is a target. It ends: "the limit sets of the vertex groups are the components of `∂(G, P)`" (line 986). Take G = F(a, b) and P = ∅. A splitting over finite groups whose vertex groups do not split further has trivial vertex groups, with empty limit sets, but ∂G is a Cantor set whose components are points. A second counterexample is ℤ² ∗ ℤ relative to (ℤ²): the ends of the Bass–Serre tree are one-point components and are not limit sets of vertex groups. Bergeron–Wise, §6.2 (citing Bow99b, Proposition 10.1) claim only that the limit set ∂V_i of each vertex group is *a* component. That weaker claim is all the route of the criterion needs.

Replace the clause with "the limit set of each infinite vertex group is a component of `∂(G, P)`".

## R03 (P2) — In 8.1, the reduction for finite members claims that (1) "holds trivially" for them; it does not

Anyone following the route takes B too small and does not get (1). Lines 709–712 take B to contain every nontrivial element of every finite member, so that N_i = 1 for finite P_i, and then say "(1) holds trivially for finite members". But (1) for a finite member says K(N) ∩ P_i = 1, and K(N) can contain elements of P_i that no N_j contains.

Counterexample: G = (⟨t⟩ × ⟨a⟩) ∗ ⟨s⟩ with a² = 1, and P = (⟨t⟩ × ⟨a⟩, ⟨s⟩, ⟨sas⁻¹⟩). This is a free product, so every filling of P∞ satisfies (1) and (2), and for F = ∅ the set from Osin07 can be empty. That leaves B = {sas⁻¹}. The filling N = (⟨tⁿ, a⟩, ⟨sᵐ⟩, 1) avoids B, yet a ∈ K(N), so K(N) ∩ P₃ = P₃ ≠ N₃.

Replace the clause with "apply Osin07 with F enlarged by the elements of the finite members, so that (3) gives K(N) ∩ P_i = 1 for finite P_i". The Lean `dehn_filling` is unaffected, since B is existential there.

## R04 (P2) — The 4.2 Check calls the end of tⁿ conical for ℤ² ∗ ℤ relative to (ℤ², ℤ); it is the parabolic point of ⟨t⟩

The Check (line 455) says "the end of the ray `tⁿ` is conical". In this structure ⟨t⟩ = ℤ is a peripheral member. The sequence tⁿ stays in the coset ⟨t⟩, and its distance from 1 in the cusped space is about 2 log₂ n, through that coset's horoball. So tⁿ converges to the boundary point of that horoball, a parabolic point with stabiliser ⟨t⟩. By Tukia's theorem, which Hruska uses in the proof of Theorem 9.1, no point is both parabolic and conical. The claim holds for (ℤ²), where t is loxodromic (as the 5.1 Check says).

Either use the structure (ℤ²) in this Check, or name a genuinely conical point, such as the attracting fixed point of t·(1, 0), which is not conjugate into either factor.

## R05 (P2) — The 9.1 Check "for H = G, ι̌ is the identity and the induced filling is the filling" fails when P has finite members

This roadmap allows finite members everywhere. For H = G, the structure D of 6.2 keeps only the infinite members. So ι̌ is the inclusion of the cusped space of (G, P∞) into that of (G, P), not the identity. The induced filling also leaves out the kernels of the finite members. For example, take ℤ² ∗ ℤ/2 with P = (ℤ², ℤ/2) and N = (1, ℤ/2): the filling gives ℤ², while the induced filling of G is G itself. Add "when P has no finite members" (line 765).

## R06 (P2) — `dehn_filling_isHyperbolicGroup` states only the finite-index case of Osin07 Corollary 1.2, while the README and its own docstring state the general corollary

README 8.1 (line 712) and the docstring (line 387) both say that if each P_i/N_i is hyperbolic then G(N) is hyperbolic. The declaration instead assumes `((N i).subgroupOf (P i)).FiniteIndex`, so the README's general statement has no Lean form and the docstring overclaims. The general form can be stated at the pins. Written as follows, it elaborates against this file with only the expected `sorry` warning:

```lean
∀ N : ι → Subgroup G, ∀ hN : IsFillingKernels P N, AvoidsSet N B →
  (∀ i, haveI := (hN i).2; IsHyperbolicGroup (P i ⧸ (N i).subgroupOf (P i))) →
  IsHyperbolicGroup (G ⧸ fillingKernel N)
```

Either state it that way, with the finite-index case as a remark, or narrow the docstring and the README sentence to the finite-index case.

## R07 (P2) — Two headline clauses that can be stated at the pins are missing from `Suggested.lean`

`Suggested.lean` is the acceptance test, so a headline left out of it is never tested.

- The overview's "long `H`-fillings keep the image of `H` fully relatively quasiconvex" is AGM16, Theorem 7.11(1), README 9.2. It needs only the file's own `IsFullyRelQuasiconvex`, applied to `fun i => (P i).map (QuotientGroup.mk' (fillingKernel N))` and `H.map (QuotientGroup.mk' (fillingKernel N))`. Written with the usual `∃ B` prefix, it elaborates against this file.
- "Relatively quasiconvex subgroups have finite relative height" is HW09, Theorem 1.4, README 7.1. It needs a five-line definition of relative height parallel to `height`, with "elliptic or parabolic" written through `Finite` and `Subgroup.map (MulAut.conj x)`. Such a definition, with the theorem, elaborates against this file.

Add the two theorems.

## C01 — The arXiv identifier given for AGM16 is another paper

The reference list gives "arXiv:1405.0331" for AGM16 (line 1228). That identifier is an astrophysics paper on the Lupus I cloud. The Agol–Groves–Manning paper is arXiv:1405.0726, which is also how the other roadmaps cite it.

## C02 — Full relative quasiconvexity in 6.3 is credited to a statement that only gives relative quasiconvexity

Section 6.3 says that H is *fully* relatively quasiconvex in (G, P) and cites Agol, Proposition A.10 (with AGM09, Proposition 3.12 and MP12, Corollary 1.9). Proposition A.10 states relative quasiconvexity only. Fullness is stated in AGM16 §10.1, item (2), which refers to AGM09 and Agol for the proofs, and in GM18, Lemma 6.4(3). Cite one of these as well.

## C03 — In 11.1, "MMP10, Theorem 3.9, citing its Theorem 1.1" points to the wrong Theorem 1.1

Line 872 says Theorem 3.9 cites "its Theorem 1.1". MMP10's own Theorem 1.1 is AGM09's separability theorem. Theorem 3.9 actually cites Theorem 1.1 of reference [22], Martínez-Pedroza's combination paper (Groups Geom. Dyn. 2009). Name that paper, and add it to the references.

## C04 — `_root_.Subgroup.IsSeparable` has the same fully qualified name as the declaration in ResidualFinitenessAndSubgroupSeparability's `Suggested.lean`

That roadmap declares `_root_.Subgroup.IsSeparable` in its Layer 1 section. This file declares the same global name at line 141, with a body that points to this file's copy of `IsSeparable`. Any file that ever imports both gets a clash. The other copies in this file sit in the roadmap's namespace and do not clash. Moving this one into the namespace too, for example as `IsSeparableSubgroup`, would avoid it.

## C05 — MalnormalSpecialQuotientTheorem and VirtualHakenTheorem are named as consumers and owners, but no such roadmap exists

They appear in the overview (lines 59–60), in 10.2 (line 835), under Downstream consumers and under Scope and ownership ("**VirtualHakenTheorem** owns MMP10, Proposition 5.3 …"; geometrically finite Kleinian subgroups "stated in VirtualHakenTheorem"). Neither is on main, in an open pull request or on the board. Say that these results lie outside this roadmap and belong to planned roadmaps, or name the roadmap that does state them.

## C06 — The module docstring does not name the headline theorems it leaves out as not statable

It says the file gives "some" of the headline theorems but names none of the missing ones or the carrier each lacks. These are:

- Hruska's five forms of relative quasiconvexity, and the weakly geometrically finite form of 3.3. Both need a Gromov boundary, which is not at the pins.
- Agol's Theorem A.31 (height equals multiplicity), which needs hulls and multiplicity.
- Agol's Theorems A.16 and A.40, which need the malnormal core. GromovHyperbolicGroups' docstring already calls that construction unstatable.
- The relative cubulation theorems, which need the cube complexes of CATZeroCubeComplexes.

List each of them in the docstring with its missing carrier.

## C07 — The *Needs:* line of 9.2 omits 6.3, whose definition 9.2's statement uses

Section 9.2 is about a fully relatively quasiconvex H, but its *Needs:* line is "8.2, 9.1; GromovHyperbolicGroups §2.3" (line 785). Neither line leads to 6.3: 9.1 needs only 6.1 and 6.2. Add 6.3.

## C08 — Two Tau Ceti file paths in the supplier contracts are wrong

The contracts give `TauCeti/GraphOfGroups/Basic.lean` and `Path.lean` (line 1169). At the pin these files are `TauCeti/GroupTheory/GraphOfGroups/Basic.lean` and `.../Path.lean`, and that is where `TauCeti.GraphOfGroups.trivial` and `TauCeti.GraphOfGroups.π₁` are defined.

## C09 — `IsHyperbolicWithGenerators` is described as copied verbatim, but it is not

The README (line 1191), the module docstring (lines 22–23) and the pull request description all say the GromovHyperbolicGroups definitions are copied verbatim. Its body here is `letI := P.normedGroup; IsHyperbolicWith G δ`, using the Dictionary's predicate on G. GromovHyperbolicGroups writes `IsHyperbolicWith (WordMetric P) δ`, using its own copy of the predicate on a type synonym. The two say the same thing, but the text should say "adapted" for this one, as it already does for `Subgroup.IsSeparable`.

## C10 — The Conventions say the two cusped spaces agree "up to finitely many rays"; there are infinitely many rays, in finitely many orbits

Line 79 says that (G, P) and (G, P∞) "have quasi-isometric cusped spaces up to finitely many rays". There is one ray for each coset of each finite member, so infinitely many when G is infinite, though in finitely many G-orbits. Section 3.2 says this correctly ("finitely many orbits of rays"); use the same words here.

## C11 — The pull request description omits a supplier and names consumers that do not exist

The sentence "It consumes the CoarseGeometryOfGroupsDictionary (imported), … and CATZeroCubeComplexes" leaves out FreeGroupsAndLimitGroups, which 2.1 needs (§4.7). The sentence "It supplies MalnormalSpecialQuotientTheorem, …, VirtualHakenTheorem, …" names two roadmaps that exist nowhere (C05). A correct version would read: "It also consumes FreeGroupsAndLimitGroups §4.7, and supplies CubulatedHyperbolicGroupsAreVirtuallySpecial, GeometricallyFiniteKleinianGroups and VirtualPropertiesOfThreeManifoldGroups."

## N01 — `Suggested.lean` imports another roadmap's module, `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested` (line 5). The house rule allows only Mathlib and `TauCeti.*` imports. Copy `IsHyperbolicWith` and `IsQuasiconvex` into the marked Dictionary section, as is already done for the other suppliers. `IsConvergenceAction` and `IsParabolicPoint`, which the docstring lists as imported, are not used.

## N02 — Pull-request numbers and process words should come out of the README and `Suggested.lean`. Examples: "Pull request #7168." (lines 1185, 1196, 1215), "Written alongside this one; its section numbers are those of its draft." (line 1203), "(open pull request #7168)", "(PR #7164)" and "mathlib4#44339" in the docstrings. Also, line 1206 has a sentence starting in lower case: "(12.3). the definition of bounded packing".

## Questions for the author

- Do the published IJAC numbers of Bow12 agree with the locators used here: Theorem 7.11 (5.2), and Propositions 10.1–10.2, which Bergeron–Wise cite from the 1999 preprint (12.3)? No legal copy was reachable (the publisher page returned 403), so these were not checked.
- GM18 is cited by its arXiv v5 numbering. Is there a published version whose numbering should be cited instead?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 relative Dehn function (Osin Def 1.2, Thm 1.1, Thm 2.34, Cor 2.57) | ℤ² relative to ⟨a⟩, S = {b}; G relative to ∅ | [aⁿ, b] has relative length 4 and area of order n, so δ^rel(4) = ∞; relative to ∅ it is the Dehn function | matches Osin pp. 6–7, 23, 38 | none |
| 2.3 Osin form, Thm 1.7 | ℤ² relative to ℤ × 0 | relative Cayley graph quasi-isometric to ℤ (hyperbolic); δ^rel not well defined, so the theorem does not apply | Check true | none |
| 3.3, `isRelativelyHyperbolic_iff_cuspedSpace` | G finite, P = (1, 1); ℤ with P = (ℤ, ℤ); ℤ² relative to ℤ × 0 | finite: finite graph plus quasi-rays, hyperbolic, both sides true; (ℤ, ℤ): bigon width ≥ 2 log n, both false; ℤ²: both false | holds | none |
| 4.1 proper ⇒ convergence (Hruska §3.1) | trivial group on three rays; ℤ on its horoball | three boundary points, finite group, convergence; one boundary point, vacuous | holds | none |
| 4.2 Check | ℤ relative to ∅ and to (ℤ); ℤ² ∗ ℤ relative to (ℤ², ℤ) | 2 and 1 boundary points; tⁿ tends to the parabolic point of ⟨t⟩, not a conical point | Check false | R04 |
| 6.1 definitions (Osin Def 4.9, Prop 4.10; Hruska QC-1 to QC-5) | P = (G); P = ∅ | relative Cayley graph of diameter 1, so every H qualifies; P = ∅ gives the Cayley graph | matches Osin p. 71, HW09 p. 3 | none |
| 6.2 (Hruska Thm 9.1, Cors 9.2, 9.3, 9.5, Thm 1.5) | ℤ² ∗ ℤ relative to (ℤ²), H = ⟨(1, 0), t⟩ | H ∩ ℤ² = ⟨(1, 0)⟩; other infinite conjugate intersections are H-conjugate to it | holds | none |
| 7.3 HW09 Thm 9.3 | P = ∅, ⟨a⟩ ≤ F₂ | ⟨a⟩ ∩ g⟨a⟩g⁻¹ = 1 for g ∉ ⟨a⟩, so K = G | holds | none |
| 7.4 Agol A.27–A.31 | G hyperbolic, P = ∅, H finite | no infinite τ-images: multiplicity 0; height 0 | holds | none |
| 9.3 Check (AGM16 Thm 7.11(3)) | ⟨a²⟩ ≤ F₂ relative to (⟨a⟩), N = ⟨a³ᵐ⟩, m odd | not an H-filling; a^(1−3m) ∈ H, so φ(a) ∈ φ(H) | Check true | none |
| 10.2 Agol A.40 | H finite; H = ⟨a⟩ ≤ F₂ with P = (⟨a⟩), N = ⟨aⁿ⟩ | finite H: P = ∅, height stays 0, so "0 < 0" fails; ⟨a⟩: height 1 drops to 0 | false at finite H | R01 |
| 10.3 AGM09 Thm 0.1 | H finite; reduction to torsion-free | base case by residual finiteness; finite-index torsion-free subgroup (AGM09 p. 3) | holds | none |
| 12.1 HW14 Thm 7.10, Cor 3.31 | P = ∅; ℤ² relative to (ℤ²) | Sageev's cocompactness; square tiling; HW14 requires H_i finitely generated, as stated | holds | none |
| 12.2 HW14 Cor 8.4, Ex 9.2, Thm 9.3, Cors 9.4–9.5 | square tiling with the diagonal ℤ | no cocompact convex subcomplex; diagonal line convex and cocompact (HW14 p. 54) | holds | none |
| 12.5 GM18 Cor 6.6 | P = ∅ | trivial filling only, K\X = X; statement matches GM18 p. 45 | holds | none |
| 5.1 `finite_inf_conj` | ℤ² ∗ ℤ with P = (ℤ², 1, 1); P_i finite | finite members give finite intersections; infinite ones by Osin Prop 2.36 | holds | none |
| 5.2 `isRelativelyHyperbolic_iff_of_isHyperbolicGroup` | ℤ with (2ℤ); F₂ with (⟨a⟩, ⟨a⟩); G finite | g = 1 ∉ 2ℤ gives infinite intersection, both sides false; repeated member: both false; finite G: both true | holds | none |
| 5.2 `isHyperbolicGroup_of_isRelativelyHyperbolic` | all P_i finite | finite groups are hyperbolic; Osin Cor 2.41 | holds | none |
| 6.2 `IsRelQuasiconvex.inf`, `exists_isRelativelyHyperbolic` | H = K; H finite; H = G | trivial; D empty; D = P∞; `hfg` needed because the definition includes `Group.FG` | holds | none |
| 6.3 `isRelQuasiconvex_of_isQuasiconvex` | P = ∅ | relatively quasiconvex = quasiconvex | holds (AGM16 Prop 7.5) | none |
| 7.2 `IsRelQuasiconvex.hasBoundedPacking` | P = (G); Rubinstein–Wang graph manifold | hypothesis equals conclusion; HW09 Ex 2.19 shows it is needed | holds | none |
| 8.1 `dehn_filling` | F₂ with (⟨a⟩, ⟨[a, b]⟩), N = (⟨a⟩, ⟨[a, b]²⟩); A ∗ B | short filling breaks (1); free product: (1) and (2) for every filling | holds (B existential) | none |
| 8.1 finite-member reduction | (ℤ × ℤ/2) ∗ ℤ, P = (A, ⟨s⟩, ⟨sas⁻¹⟩), B = {sas⁻¹} | N = (⟨tⁿ, a⟩, ⟨sᵐ⟩, 1) avoids B; K(N) ∩ P₃ = P₃ ≠ 1 | sentence false | R03 |
| 8.1 `dehn_filling_isHyperbolicGroup` | N_i of finite index; P_i/N_i hyperbolic and infinite | first case: G(N) hyperbolic relative to finite groups; second case: not stated | narrower than README | R06 |
| 9.1 Check | ℤ² ∗ ℤ/2, P = (ℤ², ℤ/2), N = (1, ℤ/2) | D = (ℤ²): ι̌ is an inclusion; filling gives ℤ², induced filling gives G | Check false | R05 |
| 9.2 `inf_fillingKernel_of_long_hFilling` | H = G; H finite | B ⊇ nontrivial elements of finite members forces their N_i = 1; finite H: both sides trivial | holds | none |
| 9.3 `not_mem_map_of_long_hFilling` | H finite | every filling is an H-filling; injectivity on H ∪ {g} | holds | none |
| 10.1 `height_map_le_of_long_hFilling` | H = G | height 1 for infinite G; image height ≤ 1 | holds | none |
| 11.2–11.3 MMP10 Thms 1.7, 1.9, 1.2 | P = ∅ | H = Q; Thm 1.2 reduces to AGM09 Thm 0.1; torsion-freeness kept for Thm 1.9 only | holds | none |
| 12.3 accessibility item | F₂ with P = ∅; ℤ² ∗ ℤ relative to (ℤ²) | trivial vertex groups vs Cantor-set point components; ends of the tree are point components | target false | R02 |
| `IsRelativelyHyperbolic` (definition) | G finite; G infinite with P = (G); P = ∅ and G not hyperbolic | one-vertex graph; one vertex with stabiliser G; locally finite graph forces G hyperbolic, so false | determines the object | none |
| `cuspedSpace` (definition) | P = ∅; G = ℤ with P = (ℤ) | Cayley graph; horizontal edges at depth k + 1 at distance ≤ 2^(k+1), matching GM08 Def 3.1 | correct | none |
| `height` (definition) | H finite; H infinite and almost malnormal | 0; 1, matching AGM16 Def 3.23 | correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | CoarseGeometryOfGroupsDictionary §§6.1, 6.2 | yes (main) | yes | graph and family forms as written in the Lean |
| 2.1 | FreeGroupsAndLimitGroups §4.7 | yes (main) | yes | Bass–Serre tree, stabilisers |
| 2.2 | CoarseGeometryOfGroupsDictionary §§1.3, 3.1, 6.1 | yes | yes | |
| 2.3, 3.1 | CoarseGeometryOfGroupsDictionary §3.1 | yes | yes | |
| 3.3 | CoarseGeometryOfGroupsDictionary §§3.1, 3.3, 6.2 | yes | yes | |
| 3.3 | GromovHyperbolicGroups §§1.3, 3.3 | yes (open PR #7168) | yes | |
| 3.4 | CoarseGeometryOfGroupsDictionary §3.2; GromovHyperbolicGroups §§4.1, 4.3 | yes | yes | |
| 4.1 | CoarseGeometryOfGroupsDictionary §§2.2, 3.2, 5.1; GromovHyperbolicGroups §§4.1, 7.1 | yes | yes | GromovHyperbolicGroups §7.1 assigns the proper case to this roadmap's §4.1 |
| 4.2 | CoarseGeometryOfGroupsDictionary §§5.2, 5.3, 5.4 | yes | yes | |
| 5.1 | CoarseGeometryOfGroupsDictionary §5.2; GromovHyperbolicGroups §§4.4, 7.2 | yes | yes | |
| 5.2 | CoarseGeometryOfGroupsDictionary §§4.1, 4.2; GromovHyperbolicGroups §§8.1, 9.1 | yes | yes | |
| 6.1 | CoarseGeometryOfGroupsDictionary §4.2 | yes | yes | |
| 6.3 | GromovHyperbolicGroups §§8.1, 8.3, 9.2, 9.4 | yes | yes | §9.4 assigns relative hyperbolicity of (G, P) to this roadmap |
| 7.1, 7.4 | GromovHyperbolicGroups §9.1 | yes | yes | |
| 7.2 | CATZeroCubeComplexes §8.3 | yes (open PR #7208) | yes | `HasBoundedPacking` copied verbatim |
| 7.3 | ResidualFinitenessAndSubgroupSeparability §1.2 | yes (open PR #7164) | yes | |
| 8.1 | GromovHyperbolicGroups §5.1 | yes | yes | |
| 8.2 | GromovHyperbolicGroups §5.2 | yes | yes | linear isoperimetry bounds δ in terms of K and M |
| 9.2 | GromovHyperbolicGroups §2.3 | yes | yes | |
| 10.3 | GromovHyperbolicGroups §5.5; ResidualFinitenessAndSubgroupSeparability §§1.2, 1.3 | yes | yes | |
| 11.2 | ResidualFinitenessAndSubgroupSeparability §1.5 | yes | yes | |
| 12.1 | CATZeroCubeComplexes §§6.1, 6.2, 8.1, 8.3, 9.1 | yes | yes | |
| 12.2 | CATZeroCubeComplexes §8.2; CATZeroSpacesPartII §§9.4, 10.3, 11.1 | yes (open PR #7160) | yes | flat torus theorem in §11.1 |
| 12.3 | CATZeroCubeComplexes §§8.1, 8.2, 9.3 | yes | yes | §9.3 is in wall form |
| 12.4 | CATZeroSpacesPartII §9.4; CATZeroCubeComplexes §§6.2, 7.4 | yes | yes | |
| 12.5 | CATZeroSpacesPartII §§9.3, 9.4 | yes | yes | |

- Downstream use: Dehn filling theorem (8.1; consumer CubulatedHyperbolicGroupsAreVirtuallySpecial §§4–5), 7 clauses: relatively hyperbolic pair → 2.1 `IsRelativelyHyperbolic`; finite F → Mathlib `Finset`; sufficiently long → Conventions, `AvoidsSet`; kernels → 1.3 `IsFillingKernels`; K(N) → 1.3 `fillingKernel`; quotient pair → Mathlib `QuotientGroup.mk'`; (1)–(3) → `dehn_filling`.
- Downstream use: AGM16 Theorem 7.11 (9.2–9.3; consumers CubulatedHyperbolicGroupsAreVirtuallySpecial, VirtualPropertiesOfThreeManifoldGroups), 6 clauses: fully relatively quasiconvex → 6.3 `IsFullyRelQuasiconvex`; H-filling → 1.3 `IsHFilling`; long → Conventions; image fully relatively quasiconvex → README 9.2, statable but not stated (R07); kernel equals induced kernel → `inf_fillingKernel_of_long_hFilling`; φ(F) ∩ φ(H) = φ(F ∩ H) → `not_mem_map_of_long_hFilling`, applied to each g ∈ F ∖ H.
- Downstream use: Agol Theorem A.16 (10.2; consumer CubulatedHyperbolicGroupsAreVirtuallySpecial §5), 6 clauses: G hyperbolic → copied `IsHyperbolicGroup`; H quasiconvex → Dictionary `IsQuasiconvex`; height ≥ 1 → copied `height`; induced D, P → GromovHyperbolicGroups §9.4, which has no Lean carrier at the pins (C06); long H-fillings with finite-index kernels → Conventions and 1.3; conclusion → 8.1 Cor 1.2 and 9.2.
- About 160 source locators were checked against the text in 15 sources: Osin06 (19), Osin07 (1), GM08 (7), Hruska (30), Agol appendix (30), AGM09 (8), AGM16 (16), HW09 (11), HW14 (15), MMP10 (7), MP12 (3), GM18 (6), BW12 (6), EG20 (4), CC07 (1). AGM16 was read at arXiv:1405.0726.
- Library declarations opened at the pins: Mathlib `Group.Generators` (`Mathlib/GroupTheory/Generators.lean`), `SimpleGraph.mulCayley` (`Mathlib/Combinatorics/SimpleGraph/Cayley.lean`, right multiplication), `Group.ResiduallyFinite` (`Mathlib/GroupTheory/ResiduallyFinite.lean`); Tau Ceti `conedOffCayleyGraph`, the `IsFinitelyPresentedRel` family, `IsTISubgroup`, `SerreGraph.quotient`, `GraphOfGroups.trivial` and `GraphOfGroups.π₁`; the Dictionary's `IsHyperbolicWith`, `IsQuasiconvex`, `IsConvergenceAction` and `IsParabolicPoint`.
- About 60 cross-roadmap citations were resolved, against main (Dictionary, FreeGroupsAndLimitGroups) and against the heads of #7168, #7164, #7208 and #7160. All exist and state what is used.
- Overlap check: read CubulatedHyperbolicGroupsAreVirtuallySpecial, CubicalHierarchiesAndCombination, GromovHyperbolicGroups, VirtualPropertiesOfThreeManifoldGroups, CATZeroCubeComplexes, GeometricallyFiniteKleinianGroups and CoarseGeometryOfGroupsDictionary; shared: the relative HW09 Theorem 9.3 (owner here; CubicalHierarchiesAndCombination states the hyperbolic case and cites §7.3), proper actions inducing convergence actions (owner here, §4.1, handed over by GromovHyperbolicGroups §7.1), the family forms of Agol's A.31 and A.40 (owner CubulatedHyperbolicGroupsAreVirtuallySpecial, which generalises §7.4 and cites it); nothing else.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` gave only `sorry` warnings (18 theorems), exit 0. A `#check @name` was run for 43 declarations (all except `graphPseudoMetricSpace`, `CuspedVertex` and the anonymous instance): every binder each statement needs is present and matches the README, apart from R06. One-tactic probes (`rfl`, `simp`, `infer_instance`, `decide`, `aesop`) fail on `cuspedSpace_connected`, `finite_inf_conj` and `IsRelQuasiconvex.inf`, so there is no padding.
- Automatic checks: the one failure was the import rule (another roadmap's module imported; N01). The bare `import Mathlib` is only a note about form.

Source independence: 21 passages compared with 13 sources; the shared wording is only what the statements force (hypothesis lists, definitions of a dozen words). Largest share of locators: the Agol appendix (Ago13), about 35 of 192. Contents compared with Ago13's sections A.1–A.4: independent. Four layers draw on it, interleaved with eight others, in an order the *Needs:* lines force (4.2 before 7.4 before 10.2).

Research link: Layers 8–10 are the Dehn filling, quasiconvex filling and height-reduction theorems that Agol (2013, appendix with Groves and Manning) uses for the virtual Haken theorem, and that Agol–Groves–Manning (2016) use for Wise's malnormal special quotient theorem. Layer 11 is Manning–Martínez-Pedroza (2010). Based on the README overview and on Ago13 and AGM16 as read.

Scope: mainstream mathematics — headline targets are stated in Osin (Mem. AMS 2006), Groves–Manning (Israel J. Math. 2008), Hruska (AGT 2010), Hruska–Wise (Geom. Topol. 2009; Compos. Math. 2014), AGM (Geom. Topol. 2009; Forum Math. Pi 2016), Agol (Doc. Math. 2013), Manning–Martínez-Pedroza (Pacific J. Math. 2010). Venues cross-checked in source bibliographies and AGM16's DOI page.

## Not verifiable

- Bow12 (Internat. J. Algebra Comput. 22 (2012)): Theorem 7.11 and Propositions 10.1–10.2. Through the sources service the DOI landing page returned HTTP 403, and no open copy was found.
- Yam04, Tuk94, Fre95, Far98, GMRS, Sag97, RW97, DGO17, GM20 and BH were not opened. They are outside the sample and cited through the sources above.

## Source issues

- **Misprint** in Ago13 at Definition A.14, p. 19 (arXiv v1): the source says long fillings are those whose kernels' union "does not contain" B; it should say the union contains no element of B, as AGM16 Definition 7.1; affects nothing.
- **Error** in Ago13 at Theorem A.40, p. 28 (arXiv v1): the source says height strictly decreases under long peripherally finite H-fillings, with no hypothesis on H; it should assume H infinite (height at least 1), as Theorem A.16 does; affects a stated result.
- **Error** in AGM16 at Theorem 10.3, p. 38 (arXiv): the source restates Agol's Theorem A.47 with the same omission; it should assume H infinite; affects a stated result.
- **Gap** in GM08 at Lemma 3.11, p. 21 (arXiv v4): the source says every combinatorial horoball has one boundary point, while Definition 3.1 allows any 1-complex; it should assume the base graph connected and nonempty; affects nothing.
- **Misprint** in Osin06 at Definitions 1.8 and 4.9, pp. 8 and 71: the source names the vertex v and then bounds the distance from u; it should bound the distance from v; affects nothing.

## For the human reviewers

- Section 12.3 states a "relative wall form" of Bergeron–Wise, Theorem 6.1 that no cited source states as written. The README explains that it replaces BW's components by walls because BW do not justify that passage. Whether a theorem modified by the author belongs in the roadmap is for you to decide.
- GM18 (cited for 12.5's headline) and GM20 are cited only as arXiv preprints. GM18's Corollary 6.6 is also stated, citing it, as Einstein–Groves, Proposition 2.3 (Compos. Math. 156 (2020)).
- The pull request's author, kim-em, is not an author of any cited source; no cited manuscript or repository is theirs.
