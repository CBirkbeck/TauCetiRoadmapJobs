# Review of Modality (pull request #5800 at 96e522a)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the three findings of the previous review (§§3.2–3.3 are now stated in every characteristic with Knop's p-power lifting, Sumihiro's theorem is a target of its own in §3.0, and §5.5 uses the library's moment map), and a full pass over every statement found nothing false or unsupported. There is one small correction and one format note, neither blocking, and one question for the author. For the human reviewers: three heavily cited texts ([K82], [CB], [dP91]) could not be read, so their locators rest on the author.

## C01 — The torus theorem of §3.1 is stated for affine varieties only, while the source it cites for arbitrary characteristic proves it for every irreducible torus variety.

In §3.1 (line 175) the statement is "For an irreducible affine T-variety X with T a torus, `dim_T X = gen_T X`", with "[P21, Lemma 4] in arbitrary characteristic". That lemma has no affineness hypothesis: it reduces to the affine case by normalising and covering by invariant affine opens ([P21] lines 638–647). In the README the non-affine case exists only as a step inside the sufficiency argument of §3.6 ("Apply §3.1 on each chart and compare their general orbit dimensions"), so a user who wants the torus case alone has to go through the classification theorem.

With §3.0(2) the reduction is three lines: the modality is unchanged by normalisation, it is the maximum over a finite invariant open cover (§1.1), and every chart has the general orbit dimension of X. Would you state §3.1 for every irreducible T-variety, keep the affine case as its main step, and let §3.6 cite it? The line of the module docstring of `Suggested.lean` that calls it "Vinberg's affine torus theorem" would follow.

## N01 — In §5.5 (line 368) "This identifies `moment` in the prototype with the library map" calls `Suggested.lean` "the prototype" without saying so; a reader of the README alone cannot tell what is meant. Name the file, or say "the coordinate moment map of `Suggested.lean`".

## Questions for the author

- In §3.0(1) the step "Establish … the linearisation of a positive power of an ample line bundle" is the whole content of Sumihiro's embedding. Which route is intended, and should its inputs be named as targets (for the usual one: the Picard group of a connected linear algebraic group is finite, and units and line bundles on `H × X` split for normal X)? I could not read [Su] (the publisher's open archive refused the download), so I could not compare with its Theorem 1.

## Earlier findings

- R01 (§§3.2–3.3 confined to characteristic zero): repaired. Conventions now read "Only §§3.4–3.5 require characteristic zero"; §3.2 states `Λ(Z)[1/p] ⊆ Λ(X)[1/p]` and lifts "after raising them to a common power `q = p^e`"; §3.3 cites "[Kn, Corollaries 2.4–2.6] in arbitrary characteristic". Checked against [Kn] lines 107–108, 128–145, 171–212 and [Kn93] Satz 2.2(2)–(3).
- R02 (Sumihiro's theorem used but not stated): repaired. §3.0 states both forms "over 𝕜 in any characteristic" and §§3.2, 3.5, 3.6 list §3.0 in their *Needs:* lines.
- R03 (second moment map): repaired. §5.5 says "Use `TauCeti.QuiverRep.momentMap`. Prove that the matrix … in the standard basis is" the displayed formula; the pinned definition has the same signs.
- C01–C04, N01–N03 of that review: all applied (§1.3 uses `IsGeometricQuotient` of SchemeAndStackFoundations §1.17; Layer 8 is over an algebraically closed field and the characteristic hypothesis is gone from `endStratum_dim_lt`; the proved lemma is marked as a check; the affine count is proved in §5.1 step 2 through tubes; the namespace is `TauCetiRoadmap.Modality`; the module docstring lists what each unstated theorem lacks).
- The question on [dP91]: answered in the text, which now cites the numbers through [dPS, p. 295] and [G, p. 13].

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 two formulas, `dim S = dim G + dim_G X` | empty Y; 𝔾ₘ trivial on 𝔸¹; point with 𝔾ₘ | −∞ both sides; 1+1 = 1+1; dim S = 1 = 1+0 | holds; [F, §2.3], [P21, §3] read | none |
| 1.2 zero iff finitely many orbits | trivial action on a curve; 𝔾ₘ on 𝔸¹ | 1, infinitely many; 0, two orbits, strata pure of dim 0 and 1 | holds; [F, Lemma 2.3.1] read | none |
| 1.3 Rosenlicht quotient, `μ(Y) = dim_G Y` | one orbit; trivial action; descent of invariant h = a/b | point, 0; Y, dim Y; `a ∈ bO(V)` by faithful flatness, no normality needed | holds; [K80, p. 71], [GN, A.2], Stacks 04AE read | none |
| 1.4 finite-cover lemma | SL₃ pairs: independent, dependent ≠ 0, zero | max(6−6, 4−3, 0−0) = 1 | holds; [P21, Lemma 2] read | none |
| 1.5 `t_G`, additivity over partitions | finitely many orbits; ℤ/2 on two points | t = number of orbits; one orbit, two components | holds; each top component has exactly one dense part | none |
| 2.1 slices | H trivial with finite section; Z a whole orbit | dim Z = dim_G Y; dim orbit ≠ 0, finiteness fails | holds by quotient pieces | none |
| 2.2 Popov's comparisons | identity; X×Y → Y, trivial action on Y | equality; dim Y ≤ modality of source | holds; [P21, Lemma 3] read | none |
| 2.3 family formula | h = id; T a point; orbit map G → X; (x,y) ↦ (x,xy) | X(i); 0 = 0; dim G − dim G = 0; max(2−0, 1−1) = 2 = dim h(T) | holds; [GN, A.5–A.7] read | none |
| 2.4 two bounds | finite section; pairs with scalar centraliser | equality; 2n² − (n²−1) = n²+1 | holds | none |
| 3.0 Sumihiro, torus form | weight component of an equation vanishing on the boundary | ideal of the boundary is T-stable; some component nonzero at the point | holds; [Kn93, Satz 2.1], [P21] lines 217, 646 read | question |
| 3.1 torus theorem | 𝔾ₘ on 𝔸², weights (1,−1) and (1,1) | gen 1, strata 2−1 and 0−0; fixed locus dim 0 ≤ 1 | holds; source is not restricted to affine | C01 |
| 3.2 complexity, items 1–3; lifting lemma | Z = X; d = mq, p ∤ m | equalities; coefficient of `t^(d−q)` in `F(x+tv)` at v is `C(mq,q) ≡ m` | holds; norm multiplies weights by the degree; [Kn, 2.1–2.3] read | none |
| 3.3 Vinberg; intermediate-group Check | rows (1,b),(0,a) on 𝕜² | open orbit y ≠ 0, axis fixed: max(2−2, 1−0) = 1 ≠ 0 | holds; [Kn, Cor. 2.4–2.6] characteristic-free | none |
| 3.4 visible actions, SL₃ Check | SL₃ on 𝕜³⊕𝕜³ | modality 1, quotient a point, not visible | consistent; general fibre has a dense orbit when visible | none |
| 3.5 Akhiezer, SL₂ | m = 0; sheet of 2-dimensional orbits | bound gives equality; (dim X − 1) − 2 ≤ dim X − 3 | holds (characteristic zero) | none |
| 3.6 Popov's classification | torus; orbit closure with open orbit | (F) and (M) as in [P21, Theorem 3], Lemma 1 for subgroups | matches source | none |
| 4.1 module scheme; convention sentence | [CS] modules | [CS] uses right modules (line 172), so the transposition remark is needed | holds | none |
| 4.2, 5.1 roots, `p = 1 − q`, affine count | Kronecker δ, 2δ, (1,2); Ã, D̃ tube ranks | q = 0,0,1; `∑(h−1)` = n−2 in each type; (u+1)+(n−2) = u+n−1 | holds; pinned `titsPolarForm`, `vertexPreReflection` match | none |
| 5.2 Kac B, C (`endStrataSup_indecomposable`, `endTopCount_indecomposable`) | Kronecker δ | stratum s=1 of dim 2: 2+1 = 3 = 2+p; one top component | holds; leading coefficient `∑ a_s` = 1 | none |
| 5.3–5.4 strata, canonical decomposition, Kac's criterion | Kronecker (1,2), (2,2), (2,4); A₁ with α = 2 | (0,0,1); (1,2,2); P⊕P with Hom = 1 = ⟨β,β⟩; S⊕S, sum 4 = ∑α² | holds; pinned `eulerForm` is ∑dᵢeᵢ − ∑_{a:i→j}dᵢeⱼ | none |
| 5.5 moment map, lifting, fibre dimension | Kronecker δ, λ = 0 and (1,−1); x = 0 | `x₁y₁+x₂y₂ = c`: dim 3 = 2+1; x = 0 does not lift, λ·e₁ ≠ 0 | holds in every characteristic (trace of nilpotent is 0); signs equal pinned `momentMap` | N01 |
| 6.1 tame ≤ n, wild ≥ n²+1 | n = 1; block sums over partitions of n | 2; at most n parameters | holds | none |
| 6.2 semicontinuity, threshold formula, degeneration | t = 0; t > n²; exact stratum s; `isoLaws` | whole variety; −∞; `dim E_s + s ≥ dim Mod_s + s`; g is an algebra isomorphism | holds | none |
| 6.3 family count | r = 0; finite type | trivial; empty list | holds by cofinite subsets | none |
| 6.4 components, additivity (`genericCount_directSum`) | fibre of `G × ∏Dⱼ → C` | codim = ∑(dim Dⱼ − βⱼ² + dim End Mⱼ) | holds; [CS, 1.1, 1.2, 4.3] read | none |
| 6.5 de la Peña bounds, three loops (`threeLoops`) | d = 2n, s = n; d = 2; strictly wild | 4s(d−s) = 4n² ≤ d²; End ≥ n²+1; m₂ ≥ 2; (cn)²+n² > (cn)² | holds | none |
| 7.1 local codimension | Ext² = 0, End = 𝕜 | n² − 1 + dim Ext¹ − (n² − 1) = dim Ext¹ | holds; [GP95, §1.9] read | none |
| 7.2 algebra laws | HH¹ = 0 = HH³; unit variation | orbit dim r² − r + dim Z(A); v = −φ(1,1) | matches [GP95, 1.4, 1.6, 1.7] | none |
| 8.1–8.2 inertia, good and very good | point with 𝔾ₘ; stratum s | −1 and 0; `dim_G X_s < dim X − dim G` iff codim X_s > s | holds; [S, 2.2.2–2.2.4, p. 8], Stacks 06PB, 0AFR read | none |
| 8.3 Soibelman's criterion (`endStratum_dim_lt`) | Kronecker δ, 2δ | origin: 0 + 1 < 2; δ+δ gives 2 > 1, hypothesis fails | holds; [S, 3.2.1, 3.2.3], later version 3.1.1 read | none |
| `dimG_eq_of_finite_intersections`, `dimG_of_cover`, `lift_iff`, `dim_fiber`, `isCanonicalDecomposition_iff` | Y = ∅; U = ∅; some βⱼ = 0 | ⊥ = ⊥; empty supremum ⊥; both sides false | Lean statements agree with the README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | SchemeAndStackFoundations §§0.1, 1.17, 4.12 | yes | yes | `IsGeometricQuotient` with the three clauses quoted; `pushforwardAlgebra_baseChange`; `generic_flatness` |
| 1.3, 1.4 | ReductiveGroups §3.5 | yes | yes | identity component |
| 3.0 | ReductiveGroups Layer 1, §§4.2–4.3 | yes | yes | rational modules, torus weights |
| 3.2 | ArithmeticGaloisRepresentations §1.11 | yes | yes | disjoint invariant closed subsets of an integral affine variety have disjoint images, connected reductive G, any field |
| 3.2 | ReductiveGroups Layer 1, §§4.2–4.3, 6.1–6.2, 7.1–7.4, Layers 5, 7C | yes | yes | parabolics in §7.3, Bruhat in §7.4 and 7C |
| 3.4 | ReductiveGroups Layer 1, §§6.1–6.2 | yes | yes | linear reductivity |
| 3.5 | ReductiveGroups Layer 5, §§4.2–4.3, 6.2, 7.2, 10A, 10B | yes | yes | |
| 3.6 | ReductiveGroups §§3.1, 3.3, 3.5, 4.1–4.3, 6.1, 7.1–7.2, Layer 5 | yes | yes | |
| 3.6 | SchemeAndStackFoundations §§1.13, 1.15–1.16 | yes | yes | torsors, contracted products |
| 5.1 | QuiverRepresentations §§2.1, 4.2 | yes | yes | reflection with `d(F⁺ᵢM) = sᵢd(M)` |
| 5.2 | SchemeAndStackFoundations §§0.7, 0.8, 0.9, 0.9a | yes | yes | |
| 5.2 | SieveMethodsAndPrimePatterns §5.4 | yes | yes | "Uniform algebraic point counts", both estimates |
| 5.2 | ExponentialSumsAndCircleMethodPartII §8.10 | yes | yes | uniform counts bound the dimension |
| 5.5 | QuiverRepresentations §§2.1, 4.1; McKaySkewGroup §5.1 | yes | yes | standard resolution with cycles allowed; deformed relation |
| 6.2 | SchemeAndStackFoundations §0.7 | yes | yes | |
| 6.4, 6.5 | QuiverRepresentations §§0.1, 1.1, 2.1, 3.2 | yes | yes | |
| 6.1, 6.3 | BiserialAlgebras §0.2 | yes | yes | tame by finitely many families and finitely many exceptions per dimension |
| 7.2 | HochschildHomologyAndHKR §§1.2, 3.2–3.3 | yes | yes | |
| 8.1 | SchemeAndStackFoundations §§1.14, 1.18–1.21 | yes | yes | |
| 8.2, 8.3 | VirtualFundamentalClass §§0.2–0.3 | yes | yes | `dim [U/G] = dim U − dim G` |
| 8.3 | ReductiveGroups §3.3 | yes | yes | quotient by a normal subgroup |
| 0.2 | SchemeAndStackFoundations §0.7 | yes | yes | local dimension of finite-type schemes over a field, used for orbit and stabiliser dimensions |
| 1.2 | ReductiveGroups §3.5 | yes | yes | identity component and component group |
| 2.1 | ReductiveGroups §3.1 | yes | yes | closed subgroups, for the closed subgroup H of the slice lemma |
| 2.3 | SchemeAndStackFoundations §0.7 | yes | yes | fibre and local dimension for a family given by a morphism |
| 5.3 | QuiverRepresentations §2.1 | yes | yes | decomposition interface: finite decomposition into indecomposables |
| 5.4 | QuiverRepresentations §§2.1, 4.1 | yes | yes | decompositions; projective resolutions and native Ext for the generic Ext |
| 7.1 | HochschildHomologyAndHKR §§1.2, 4.2–4.3 | yes | yes | cochain complex; bar resolution whose contracting homotopy is right A-linear; cochains as bimodule maps out of it |
| 7.1 | SchemeAndStackFoundations §0.7 | yes | yes | local dimension at a point of the module scheme |

- Source locators checked against the text: 52, in [P21], [P18], [F], [GN], [V] (Russian original: Theorems 1–3, the example after Theorem 3, §2 Proposition 1 and Lemma 1), [Kn], [Kn93], [K80], [Hen], [CS], [GP95], [S] (both versions) and Stacks 04AE, 02KH, 06PB, 0AFR; all agree. [Su, Lemma 8 and Corollary 2, p. 8] confirmed through [P21] lines 217 and 646.
- Library declarations opened at the pin: 42 names of the two supplier lists, all present under the stated library (`TauCeti.QuiverRep.momentMap` and `momentMap_def` in `TauCeti/RepresentationTheory/Quiver/Preprojective/MomentMap.lean`, `titsPolarForm` and `eulerForm` in `Quiver/EulerForm.lean`, `vertexPreReflection` in `Quiver/Reflection/DimensionVector.lean`). The pin has Borel subgroups only for Hopf algebras, no dimension of stacks, no `IsGeometricQuotient`: the "not statable" list of the module docstring is right.
- Cross-roadmap citations resolved on main: 12 roadmaps, 58 sections or layers, all present.
- Dependency check: `depcheck: 28 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Elaboration: `Suggested.lean` elaborates with 31 `sorry` warnings and nothing else. One-tactic probe on a copy (`first | rfl | simp | infer_instance` for each `sorry`): 31 of 31 fail, so no sorried statement is padding. Elaborated types compared with the README: every instance binder of the `variable` lines is present.
- Pull request text read against the head: nine layers, 35 sections, 31 `sorry`, the moment map described as the library's: no sentence contradicted.
- Downstream use: modality and the finiteness criterion, 9 clauses: field → Mathlib `IsAlgClosed`; group, variety, action → `GrpObj`, `ModObj` with the file's instance hypotheses; orbit dimension → Tau Ceti `orbitClosure`, §0.2; strata → §0.2; dimension of a locus → §0.1; maximum → §1.1; finitely many orbits → §1.2.
- Downstream use: Kac's count `dim_{G(α)} I(α) = 1 − q(α)`, `t = 1`, 7 clauses: quiver → Mathlib; positive root → §5.1 with `vertexPreReflection`; arrow space and group → §4.2; indecomposable locus → §4.2; count → §5.2; multiplicity → §§1.5, 5.2; coordinate supremum against the action's modality → §4.2.
- Downstream use: `dim_G X = dim I([X/G])`, 5 clauses: quotient stack → Tau Ceti `actionQuotient`, SchemeAndStackFoundations §1.21; inertia → Tau Ceti `StackInGroupoids.inertia`; `I ≃ [S/G]` → §8.1; stack dimension → VirtualFundamentalClass §§0.2–0.3; `dim S` → §1.1 (`dimG_add_groupDim_eq_stabilizerFamily`).

Overlap check: read QuiverRepresentations, BiserialAlgebras, SpeciesAndHereditaryArtinianRings, SchemeAndStackFoundations, ZigzagPreprojective; geometric quotients are SchemeAndStackFoundations' (§1.17, cited), tame families BiserialAlgebras' (§0.2, cited), the Dynkin correspondence QuiverRepresentations' (§5.1, cited), the doubled-quiver moment map the library's (cited); Sumihiro's theorem, Rosenlicht quotients, Kac's theorem beyond finite type and the modality itself have no other owner on main or at any open head searched.

Source independence: 16 passages compared with 10 sources, none shared beyond formulas and phrases of at most seven words; largest share [K82], 11 of 106 locators, not readable; next [P21] and [CB], 10 each; contents compared with [P21] (seven sections): independent, no layer corresponds to a section; [K82] and [CB] contents not compared.

Research link: the layers state Vinberg (1986), Akhiezer (1988), Knop (1995) and Popov (2018, 2021) on modality and complexity, Kac (1980, 1982) and Crawley-Boevey (2001) on quiver parameter counts, Geiß (1995) and Crawley-Boevey–Schröer (2002) on module varieties, Soibelman (2016) on very good quotient stacks; rests on the sources read.

## Not verifiable

- [K82] (Theorems A–C, p. 146, §3, §4; sampled for §§4.2, 5.1, 5.2): publisher page closed.
- [CB] (§3 p. 265, Theorem 3.3, Lemmas 3.4, 4.1–4.3, Theorem 4.4; sampled for §§1.1, 4.2): publisher page closed; the copy on the author's page was refused as not naming the author. [S, §3.2] confirms that Lemma 4.3 is the summand formula.
- [dP91, (1.2), (1.5), §2], [dPS, p. 295], [G, pp. 12–13] (sampled for §6.5): closed. The statements were checked by proof only.
- [G96, §§3.3, 3.7] (sampled for §7.1): the author's page was refused; [GP95, §1.9] read instead.
- [Su, Theorem 1]: the open archive refused the download; Lemma 8 and Corollary 2 confirmed through [P21].
- [Ros], [PV], [LW], [K83], [CB13] (cited in the sampled §§1.3 and 5.2): publisher pages closed, or a copy on a page the service does not accept as the author's.
- [Akh], [CB10], [GS], [GP93], [dP], [CB95], [Gab], [H]: cited only outside the sample and not opened in this round. [V] was read in the Russian original; the page numbers of the translation were not seen.
- Stacks 052A and 01UA (§1.3): the cached chapter text stops before these tags; the statements used (generic flatness; flat and locally finitely presented implies universally open) are standard.
- Ownership against open pull requests was checked by searching all open heads for the objects, not by reading each roadmap.

Automatic checks set aside as false positives: the lead that the cited declaration of SieveMethodsAndPrimePatterns occurs nowhere in the pinned libraries (it is that roadmap's own proposed name, cited as such); the leads that 43 declarations lost a section binder (the binders are present as instance arguments); the lead that `trace` matches a library name (the library's is the matrix trace, another object).

## Source issues

- **Gap** in S at Theorem 3.2.2, case (2), printed p. 11 of the MPIM preprint: the source assumes the maximum over summand types is attained with two or more summands and total below p(α); it should note that this never happens, since the modality is at least dim Rep − dim G(α) = p(α); affects nothing.

## For the human reviewers

- **Not tested.** [K82] has the largest share of the locators (11 of 106) and could not be read; neither could [CB] (10). Wording and arrangement were not compared with either. [P21] (10) was read.
- **Licence.** The section "Reading alongside Crawley-Boevey" (README lines 602–608) links three sets of unpublished lecture notes on the author's own university page, as reading only, not as locators for targets.
