# Review of TamenessAndTheCoveringTheorem (pull request #7244 at 45c6288)
**Verdict:** needs changes

**Summary.** The roadmap is in scope and its statements check out against Calegari–Gabai, Canary's survey and IHP notes, and Agol, but four findings block acceptance. First, the Jørgensen trace identity in §4.4's route to Meyerhoff's tube-radius formula is false for the pair of elements it names. Second, three proof routes cite supplier sections that do not state the result used. Third, the surface-subgroup dichotomy of §8.3, a headline in the Summary, can be stated at the pins but is missing from `Suggested.lean`. Fourth, the README quotes Calegari–Gabai word for word in three places. There are seven small corrections, two format notes and two questions for the author; two points (import policy, an unrefereed source) are left for the human reviewers.

## R01 (P2) — In §4.4 the commutator-trace identity behind Meyerhoff's formula is false for γ and δ; it holds for γ and the conjugate δγδ⁻¹

An implementer who applies Jørgensen's inequality to the pair the text names gets a different inequality, and Meyerhoff's formula does not follow from it. The text at line 855 reads "Jørgensen's inequality … for `γ` and a deck transformation `δ` carrying the axis to a nearest other lift … reads `2k + k²|sinh² D| ≥ 1`, using `|tr[γ, δ] − 2| = k²|sinh² D|`".

The identity fails for γ and δ. Normalize `γ = diag(e^{λ/2}, e^{−λ/2})` and `δ = (a b; c d)`. Then `tr[γ, δ] − 2 = −bc (e^{λ/2} − e^{−λ/2})²`, and the axes `{0, ∞}` and `{b/d, a/c}` satisfy `cosh D = 1 + 2bc`. So `|tr[γ, δ] − 2| = 2k |sinh²(D/2)|`, which depends on δ itself and not only on the two axes. A numerical check confirms this. With `λ = 0.3 + 0.7i` and `δ = (1.3+0.2i, 0.4−0.5i; −0.7+0.3i, ·)`:
- `|tr[γ, δ] − 2| = 0.2736`, which equals `2k|sinh²(D/2)|`;
- `k²|sinh² D| = 0.1518`;
- `|tr[γ, δγδ⁻¹] − 2| = 0.1518`;
- `|tr² γ − 4| = 0.5610 = 2k`, as the text says.

The value `k²|sinh² D|` is the commutator trace of two loxodromics with the same complex length whose axes are at complex distance D, that is, of γ and δγδ⁻¹. That pair is non-elementary, so the hypotheses of GeometricallyFiniteKleinianGroups §1.5 hold for it.

The smallest repair is to say "for `γ` and its conjugate `δγδ⁻¹` by a deck transformation `δ` carrying the axis to a nearest other lift" and "using `|tr[γ, δγδ⁻¹] − 2| = k²|sinh² D|`". Step (ii) already speaks of "its conjugates" and needs no change.

## R02 (P2) — Three proof routes cite supplier sections that do not state what is used

The cited suppliers would not give the implementer these three steps.

- **§5.2, line 940.** The text says: "If the injectivity radius of `M'` is bounded below, Meeks–Simon–Yau in isotopy classes (MinimalSurfacesInThreeManifolds §§7.4, 8.3) gives `S_t`." Both sections are stated for a "mean-convex ambient". That roadmap's Conventions define this as a *compact* Riemannian three-manifold with weakly mean-convex boundary, and its §8.3 also asks for compact `M`. In the applications, `M' = M ∖ N_{f(t)}(Δ)` is noncompact, because `M` is the manifold with the geometrically infinite end. The next bullet's barrier construction works whatever the injectivity radius and reduces to a compact mean-convex region. The repair is to send both cases through it, or to state Meeks–Simon–Yau for complete manifolds of bounded geometry here.
- **§8.1, line 1309 (closed case).** The text cites GeometricTopology §8.3.1 for "the map is homotopic to a homeomorphism". That section is the version for manifolds with "collared nonempty boundary". It calls itself the counterpart of "8.3's closed Waldhausen theorem", and §8.3 is where the closed theorem is stated (`waldhausen_theorem`). The repair is to cite GeometricTopology §8.3 here and add it to the *Needs:* line (line 1357) and to Layer 8's Dependencies.
- **§7.3, line 1183.** The text says `A_i³` and `A_j³` "bound a product (Waldhausen; GeometricTopology §8.3.1)". §8.3.1 gives hierarchies and the realization of homotopy equivalences of pairs that restrict to a homeomorphism of the whole boundary. It does not state that two disjoint homotopic incompressible surfaces cobound a product. Two repairs would work:
  - derive the claim from the product-region corollary of CharacteristicSubmanifoldsOfThreeManifolds §2.3, once π₁ of the region between the surfaces is shown to be carried by either surface; or
  - state the lemma in this roadmap with its source.

## R03 (P2) — The surface-subgroup dichotomy (§8.3), a headline of the Summary, is statable at the pins but neither stated in `Suggested.lean` nor named there as unstatable

The Summary lists §8.3 in the same headline bullet as §§8.2 and 8.4, and both of those are stated. The module docstring's list of results that cannot be stated (lines 27–31) does not mention §8.3. Its carriers exist: Tau Ceti's `TauCeti.SurfaceGroup.Orientable g 0` (in `TauCeti/GroupTheory/SurfaceGroup/Basic.lean`) is the closed surface group, and GeometricallyFiniteKleinianGroups' `Suggested.lean` defines `IsQuasiFuchsian` with a real body. That definition can be copied the way this file already copies four of its definitions. The statement below elaborates with only a `sorry` warning against this module and `TauCeti.GroupTheory.SurfaceGroup.Basic`:

```lean
def IsQuasiFuchsian (Γ : Subgroup PSL(2, ℂ)) : Prop :=
  DiscreteTopology Γ ∧ Group.FG Γ ∧
    (∃ e : Circle → OnePoint ℂ, Continuous e ∧ Function.Injective e ∧ range e = limitSet Γ) ∧
    ∀ g ∈ Γ, ∀ z ∈ (limitSet Γ)ᶜ,
      connectedComponentIn (limitSet Γ)ᶜ (g • z) = connectedComponentIn (limitSet Γ)ᶜ z
theorem isQuasiFuchsian_or_isVirtualFibreSubgroup {Γ H : Subgroup PSL(2, ℂ)} {g : ℕ}
    (hΓ : Γ.IsTorsionFreeKleinian) (hcof : Γ.IsCofiniteKleinian)
    (hpar : ∀ γ ∈ Γ, ¬ Matrix.ProjectiveSpecialLinearGroup.IsParabolic γ) (hH : H ≤ Γ)
    (hg : 2 ≤ g) (e : H ≃* TauCeti.SurfaceGroup.Orientable g 0) :
    (IsQuasiFuchsian H ∨ IsVirtualFibreSubgroup Γ H) ∧
      ¬ (IsQuasiFuchsian H ∧ IsVirtualFibreSubgroup Γ H) := by
  sorry
```

The repair is to add this statement, with `IsQuasiFuchsian` credited to its owner like the other copies. Alternatively, if it is to stay out, name §8.3 in the docstring with the reason.

## R04 (P2) — The README copies Calegari–Gabai's wording in three quotations, and §8.1 follows the survey's statement clause by clause

The roadmap is published under the project's licence, and a source's sentences may not be reproduced in it, quoted or not. The three quotations are:
- **§1.4, lines 218–219:** 27 consecutive words on McCullough's core, the same as Calegari–Gabai §7, p. 49 (CG04 lines 2190–2192).
- **§4.3, lines 765–767:** about 36 words stating Bonahon's criterion, the same as §7, p. 49 (CG04 lines 2211–2213) except that "`∆ = {δi}`" is left out.
- **§4.4, lines 878–879:** 14 words from the start of the proof of Theorem 4.1, p. 29 (CG04 lines 1352–1354).

In addition, the covering theorem in §8.1 (lines 1265–1270) follows the survey's statement (arXiv:1008.0118 lines 580–589) clause by clause. It shares the runs "the cover of `N'` associated to the fibre subgroup", "`N̂` is finitely covered by `N_S`" and "homeomorphic to the interior of a twisted `I`-bundle".

Suggested rewordings:
- **§1.4:** "Prove McCullough's relative core theorem (McCullough 1986, in the form Calegari–Gabai use in §7):", with the quotation dropped. The README already states the theorem in its own words after it.
- **§4.3:** "Prove Bonahon's characterization (Bonahon 1986; Calegari–Gabai, §7): for `ε` small enough, an end `E` of `N₀^ε` is geometrically infinite exactly when some sequence of closed geodesics contained in `N₀^ε` exits `E`."
- **§4.4:** "the consequence used in Layer 6 (the first step of Calegari–Gabai's proof of Theorem 4.1):".
- **§8.1 (b):** "`N` has finite volume, some finite cover `N'` of `N` fibres over the circle, and the cover `N_S` of `N'` given by the fibre group finitely covers `N̂`; when `N_S ≠ N̂` this covering has degree two and `N̂` is the interior of a twisted `I`-bundle."

## C01 — `nonempty_grushkoDecomposition` restates a supplier's headline in a special case

FreeGroupsAndLimitGroups, which is on main, declares `nonempty_grushkoDecomposition (G) [Group G] [Group.FG G] : Nonempty (TauCeti.GrushkoDecomposition G)` in its `Suggested.lean` as its §4.11(3). The declaration at line 166 here is that theorem for `G = ↥Γ`, and its hypothesis `hΓ` is never used. §10.4 itself says that existence "is Grushko's theorem (FreeGroupsAndLimitGroups §4.11)". Either drop the declaration and cite the supplier's declaration under the FreeGroupsAndLimitGroups contract, or mark it as a sanity check.

## C02 — §2.2 restates Calegari–Gabai's Lemma 5.20 more narrowly than the lemma it names

Line 334 adds the hypothesis that the curves exit an end. It also concludes only that the initial unions `Γ_i` are end nonseparable. Calegari–Gabai's Lemma 5.20 needs no exiting hypothesis, gives (1) every finite subset containing `γ₁`, and also gives (2) that all the curves have one class in `H₁(M; ℤ/2)`. The proof of Theorem 5.21 (§2.3) uses (2) to get 2-incompressibility (CG04 lines 1719–1728). The repair is to state the lemma with both of its conclusions and without the extra hypothesis.

## C03 — The Check of §2.1 on nested balls in the Whitehead manifold reads as contradicting Lemma 5.23

Line 322 says the end reductions "cannot be nested". Lemma 5.23, which §2.3 lists as a target, gives an isotopy rel `J` of `W` into `W'`. Remark 5.24 says only that `W'` cannot in general be isotoped to contain a given `W`. Suggested wording: "the end reduction `W'` of the larger ball cannot in general be isotoped to contain a given end reduction `W` of the smaller, although `W` can be isotoped rel `J` into `W'` (Calegari–Gabai, Lemma 5.23 and Remark 5.24)".

## C04 — The second Check of §4.3 holds only for closed geodesics homotopic into the fibre

Line 833 speaks of "the lifts of a closed geodesic of `M` under the deck group". A closed geodesic of `M` whose class maps to a nonzero element of `ℤ` lifts to lines that cross `S × ℝ`. Those lines are not closed and exit no end. §4.4's Check states it correctly ("homotopic into the fibre"). Add that clause here.

## C05 — The first Check of §1.2 cites the survey's computation for the Whitehead manifold, but the survey computes Tucker's genus-two example

The amalgam `π₁(B) ∗_{π₁(∂H)} π₁(B) ∗ ⋯` in Canary's survey, §3 (p. 5), is for the nested genus-two handlebodies with free `π₁`, not for the Whitehead manifold. The same argument works for the Whitehead manifold, with `π₁(∂H) = ℤ²`. Say "by the argument of Canary's survey, §3, for Tucker's example".

## C06 — In the arXiv version of Brock–Bromberg, the inclusion `CH(Λ) ⊆ N_σ(join(Λ))` is Theorem 3.7, not part of the proof of Theorem 3.10

In arXiv:math/0212189v1, Bowditch's inclusion is Theorem 3.7, and it is used in the proof of Lemma 3.8. The proof of Theorem 3.10 finds closed geodesics in every neighbourhood of a geometrically infinite end by a different argument (§4.3, line 774, and the references entry). If the numbering of the Acta version agrees, cite "Theorem 3.7 (Bowditch) and the proof of Lemma 3.8".

## C07 — The Kleinian embedding (§10.3), a headline, has no source locator

Agol's virtual Haken paper (arXiv v1) cites Morgan, *On Thurston's uniformization theorem for three-dimensional manifolds* (1984), for this embedding in the proof of Corollary 9.4. CharacteristicSubmanifoldsOfThreeManifolds §3.3 also attributes the cap argument to that proof. Add the locator at line 1582 and add Morgan 1984 to the references.

## N01 — `Suggested.lean` imports another roadmap's module

Line 10 imports `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested`, but `Suggested.lean` should import only Mathlib and `TauCeti.*` modules. The import exists only so that `limitSet` can go through the Dictionary. Its owner, GeometricallyFiniteKleinianGroups, now defines `limitSet` by its body `{x | ∃ y : Ĉ, AccPt x (𝓟 (MulAction.orbit Γ y))}`. As a result, the "copied verbatim" claim (line 49, and README line 1775) is no longer accurate. Inlining that body drops the import and makes the claim true; the CoarseGeometryOfGroupsDictionary contract would then name the Dictionary only as the source of the definition.

## N02 — The section comment of the copied definitions has a pull-request number and a process plan

Lines 49–51 say "TauCetiRoadmap PR 7236" and "they are to be replaced by an import once that roadmap is merged". Name the owner roadmap without a pull-request number, and leave out the plan.

## Questions for the author

- In §4.4 (lines 862–864), the README says Gabai's announcement "cites the same formula and the consequence that a geodesic of length less than `0.0978` has tube radius greater than `log(3)/2`". The README's own `r(t)` gives `r(0.0978) ≈ 0.391 < log(3)/2 ≈ 0.549`, and reaches `log(3)/2` only near `t ≈ 0.0888`. Gabai's item (iv) attributes the threshold to Meyerhoff §3. Is the constant in `k = cosh √(4πt/√3) − 1` as Meyerhoff prints it, or does Gabai use a sharper estimate than Zagier's lemma? Meyerhoff 1987 could not be read legally here.
- HyperbolizationOfHakenManifolds §4.3, at its open head, cites this roadmap's §3.3 for the realization of every measured lamination `λ ∈ ML(S)` by a pleated surface. §3.3 says measured laminations are not used and realizes only maximal finite-leaved laminations. Which roadmap is meant to state the measured form?

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.2 Tucker | `int(Σ_g×[0,1])`, `C=Σ_g×[1/3,2/3]`; Whitehead `W` | both complements have `π₁≅π₁Σ_g`, f.g.; `π₁(W∖H₀)` is an infinite amalgam | holds; the contrapositive of survey Thm 3.1 | C05 |
| 1.3 cores, incompressibility, facing | `S¹×D²`; genus-2 handlebody; `Σ_g×ℝ` | `ℤ` freely indecomposable with compressible boundary; `F₂` decomposable; two ends, two facing components | holds; CG Lemma 6.1, first paragraph | none |
| 1.4 relative core | parabolic cyclic Γ; `ℤ²` cusp group | `P` one open annulus, core meets it in `S¹×[s,t]`; `N₀≅T²×[0,∞)`, `C=T²×[0,1]` | holds; CG Def 7.9 matches | R04 |
| 2.1 end reductions | ball in `ℝ³`; nested balls in `W` | `W_J` = interior of a ball; Lemma 5.23 nests `W` into `W'`, Remark 5.24 not conversely | Check misreads the Remark | C03 |
| 2.2 Lemma 5.20 | README vs CG | CG: no exiting hypothesis, any finite subset containing `γ₁`, common `ℤ/2` class; README: initial unions only | narrower than named lemma | C02 |
| 3.1 area bound and short curves | genus `g`; cusp displacement | area `4π(g−1)=2π|χ|`; `2arcsinh(eᵗ/2)≤L ⇔ t≤log(2sinh(L/2))`; boundary curve `≤2+4D_L` | holds | none |
| 3.3 simplicial hyperbolic surfaces | Schottky meridian; one-vertex `T` | meridian edge has constant geodesic loop, so not useful; antipodal directions give `a(v)≥2π` (IHP §4.2) | holds | none |
| 4.1 count of rank-one cusps | punctured-torus Fuchsian group | two ends, one annulus; `Σ(3g−3)=(3/2)|χ(∂C_k)|=3|χ(N)|` | holds | none |
| 4.2 (b) parabolic displacement | `z↦z+τ` at height `t` | `sinh(d/2)=|τ|/2t`; gap between horospheres `log(sinh(L/2)/sinh(ε/2))` | holds | none |
| 4.3 Lemma 2.2, two parabolics | `A=(1 1;0 1)`, `B=(1 0;c 1)` | `tr AB=2+c`, `tr AB⁻¹=2−c`; both parabolic would need `c=−4` and `c=4` | holds | R04, C06 |
| 4.3 Check, fibre group | closed geodesic with nonzero image in `ℤ` | lifts are lines through `S×{0}`: not closed, not exiting | false for such γ | C04 |
| 4.4 Meyerhoff `r(t)` | `t=0.1`, `t=0.0978`, range | `r(0.1)=0.3423` (≈0.34 ✓); `k<√2−1 ⇔ t<0.10707` ✓; `r(0.0978)=0.391<0.549` | formula consistent with CG | question |
| 4.4 Jørgensen identity | `λ=0.3+0.7i`, one explicit δ | `|tr[γ,δ]−2|=0.2736=2k|sinh²(D/2)|`; `k²|sinh²D|=0.1518=|tr[γ,δγδ⁻¹]−2|` | false for `(γ,δ)` | R01 |
| 5.1 δ-separation | path of length `≤δ` from γ | stays in the closed δ-tube, which retracts to γ; δ-separated ⇒ `N_{δ/2}` tubes (CG Rem 1.14) | holds | none |
| 5.2 route for Lemma 1.20 | noncompact `M'` | MinimalSurfaces §§7.4, 8.3 assume a compact mean-convex ambient | first case unsupported | R02 |
| 5.4 CG Thm 1.10 | thin torus around one geodesic | meridian disc meets Δ once, so not 2-incompressible; excluded | matches CG Thm 1.10 | none |
| 5.5 CG Lemma 2.3 | hypotheses vs CG p. 24 | frontier separates from `E`; `Δ=int W∩Δ₁` nonempty, proper; `∂W` 2-incompressible | matches | none |
| 6.1 CG Thm 4.1 | fibre cover `S×ℝ` | pleated level surfaces are CAT(−1) and exit | matches | none |
| 7.1 `x_R=x_{R,sg}` | `X=F×[0,1]`, `R=∂F×[0,1]` | `DX=F×S¹` with torus boundary; `H₂(X,R)≅ℤ`, norm `−χ(F)` on both sides | holds | none |
| 7.5 `tameness` | trivial Γ; infinitely generated Fuchsian | `ℍ³≅int B³`; second excluded by `Γ.FG` | Lean = README = CG Thm 0.4 | none |
| 8.1 covering theorem | closed fibred `N`; infinite volume | `N̂=N_S` is (b) with `N'=N`; infinite volume rules out (b) | holds | R02, R04 |
| 8.2 dichotomy (Lean) | `H=⊥`, `H=Γ`, fibre group | ⊥: `Λ=∅`, GF; Γ GF, not VF (`Γ₀/K` finite); fibre VF, `Λ=Ĉ`, not GF | holds | none |
| 8.2 exclusivity (Lean) | finite `K`; GF `H` | `Γ₀` virtually ℤ contradicts `Λ(Γ₀)=Ĉ`; GF ⇒ cofinite ⇒ finite index ⇒ `[Γ₀:K]<∞` | holds | none |
| 8.3 surface dichotomy | scratch Lean statement | elaborates on `TauCeti.SurfaceGroup.Orientable g 0` and copied `IsQuasiFuchsian` | statable, absent | R03 |
| 8.4 `isGeometricallyFinite_of_le` | trivial Γ; Schottky; cofinite Γ | ⊥ GF; free subgroups GF; fibre group excluded by `¬IsCofiniteKleinian` | holds | none |
| 9.1 visual harmonic functions | round disc; `Ĉ`; null set | `h=1/2` over `∂A`; `h≡1`; `h≡0` | holds | none |
| 9.2 minimum principle | closed `N`, `h≡1` | infimum over empty boundary is `+∞≠1`, so the second clause is needed; sign `Δh≤0` | holds; source misprint | none |
| 9.3 `ahlfors_measure` | trivial Γ; `PSL(2,ℤ)`; `PSL(2,ℤ[i])` | `Λ=∅`, measure 0; `ℝ∪{∞}`, null; `Λ=Ĉ` | holds | none |
| 9.3 ergodicity (Lean) | invariant `A` of positive measure | `h_A` constant, `→1` at density points, so `h_{Aᶜ}≡0` | holds | none |
| 10.2 relative core | figure-eight; rank-2 Schottky | `C=N₀` with torus boundary; handlebody boundary compressible | holds | none |
| 10.3 `exists_injective_hom_cofinite` | Γ trivial, `ℤ`, `ℤ²` | `Γ(2+i)` torsion-free (`2,3∉(2+i)`), cofinite, contains translations by `(2+i)ℤ[i]` | holds; no locator | C07 |
| 10.4 Grushko form (Lean) | `F_n`; trivial group | `p=0,q=n`, embeds in `Γ(2+i)` by ping-pong; `p=q=0` | holds | C01 |
| `IsVirtualFibreSubgroup` | fibre group; `H=Γ`; direction of index | `Γ₀=Γ,K=H` ✓; `Γ` fails ✓; `[H:K]<∞` matches (b) | determines object | none |
| `IsTopologicallyTame` | `ℍ³`; drop `CompactSpace` | `int B³` ✓; without compactness every boundaryless `N` qualifies (`M=N`) | determines object | none |
| copied `limitSet` | owner's head vs copy | both unfold to `{x | ∃ y, AccPt x (𝓟 (orbit Γ y))}` | same set, not verbatim | N01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | CharacteristicSubmanifoldsOfThreeManifolds Conventions | yes | yes | atoroidal, homotopically atoroidal |
| Conventions | KleinianGroups §5.2; GeometricTopology §§7.1, 7.3 | yes | yes | quotient manifold, developing map, Margulis |
| Conventions | GeometricallyFiniteKleinianGroups §§2.1, 3.2, 4.1–4.3 | yes | yes | Λ, convex core, Beardon–Maskit GF |
| Conventions | GeometricConvergenceOfHyperbolicManifolds §6.1 | yes | yes | thin part |
| Conventions | CATZeroSpacesPartII §3.1 | yes | yes | CAT(κ) |
| Conventions | VirtualFibering §2.3 | yes | yes | Stallings with f.g. kernel deduced there |
| Conventions | ResidualFinitenessAndSubgroupSeparability §5.2 | yes | yes | group form of virtual fibres |
| 1.1 | GeometricTopology §1.3 | yes | yes | manifolds with boundary, collars |
| 1.2 | GeometricTopology §§8.1, 8.2 | yes | yes | Dehn's lemma, loop theorem; Kneser |
| 1.3 | GeometrizationAndItsConsequences §8.2; GeometricTopology §§8.1, 8.2 | yes | yes | Scott core |
| 1.4 | GeometrizationAndItsConsequences §8.2; GeometricTopology §8.1; FreeGroupsAndLimitGroups §4.11 | yes | yes | route is this roadmap's relative reconstruction |
| 1.5 | CharacteristicSubmanifoldsOfThreeManifolds §2.3; VirtualFibering §2.2 | yes | yes | product-region corollary stated |
| 1.5 | GeometricTopology §8.1; FreeGroupsAndLimitGroups §4.11 | yes | yes | |
| 2.1 | GeometricTopology §8.1 | yes | yes | |
| 3.1 | CATZeroSpacesPartII §§3.1, 6.3, 6.5 | yes | yes | 6.5 applies to smooth surfaces |
| 3.1 | MinimalSurfacesInThreeManifolds §8.5; DifferentialGeometry §12.3 | yes | yes | Gauss equation; 12.3 is a bold label |
| 3.2 | GeometricConvergenceOfHyperbolicManifolds §6.1; GeometricTopology §7.3 | yes | yes | |
| 3.3 | GeometricallyFiniteKleinianGroups §1.4 | yes | yes | closed geodesics and loxodromic classes |
| 4.1 | GeometrizationAndItsConsequences §8.2; GeometricTopology §8.1 | yes | yes | |
| 4.1 | GeometricallyFiniteKleinianGroups §§2.3, 3.3 | yes | yes | ℤ² parabolic follows from §2.3's classification |
| 4.1 | GeometricConvergenceOfHyperbolicManifolds §6.1 | yes | yes | |
| 4.2 | GeometricallyFiniteKleinianGroups §§1.4, 3.1–3.2, 4.3, 6.2 | yes | yes | geodesics in core; Marden |
| 4.2 | GeometricConvergenceOfHyperbolicManifolds §6.1 | yes | yes | |
| 4.3 | GeometricallyFiniteKleinianGroups §§1.4, 2.4, 3.2; GeometricTopology §7.3 | yes | yes | dense loxodromic pairs |
| 4.4 | GeometricallyFiniteKleinianGroups §1.5 | yes | yes | Jørgensen; pair misnamed (R01) |
| 4.4 | GeometricConvergenceOfHyperbolicManifolds §6.1 | yes | yes | tube radius → ∞ |
| 5.2 | MinimalSurfacesInThreeManifolds §§1.2–1.4 | yes | yes | barrier, foliations, flaring extension |
| 5.2 | MinimalSurfacesInThreeManifolds §§7.4, 8.3 | yes | no (noncompact `M'`) | compact ambients only (R02) |
| 5.3 | MinimalSurfacesInThreeManifolds §§1.2, 7.5; CATZeroSpacesPartII §3.1 | yes | yes | 7.5 names CG Lemma 1.24 |
| 7.1 | SuturedManifoldsAndTautFoliations §§1.2, 1.3, 7.1 | yes | yes | `x=x_sg`, toral boundary, reducible included |
| 7.3 | GeometricTopology §§7.3, 8.1 | yes | yes | |
| 7.3 | GeometricTopology §8.3.1 | yes | partly | no product lemma for homotopic surfaces (R02) |
| 8.1 | GeometricallyFiniteKleinianGroups §§3.2, 4.3; GeometricTopology §§7.3, 8.1 | yes | yes | |
| 8.1 | GeometricTopology §8.3.1 | yes | partly | cusped case yes; closed case is §8.3 (R02) |
| 8.2 | GeometricallyFiniteKleinianGroups §§2.4, 4.4 | yes | yes | `Λ(K)=Λ(Γ₀)`; GF with `Λ=Ĉ` ⇒ cofinite |
| 8.3 | GeometricallyFiniteKleinianGroups §10.3 | yes | yes | GF ⇔ quasi-Fuchsian for cocompact |
| 9.1 | SpecialFunctionsRankOneSymmetricSpaces §2.4; GeometricallyFiniteKleinianGroups §3.1 | yes | yes | continuous data, extended here |
| 9.2 | DifferentialGeometry §12.3; GeometricallyFiniteKleinianGroups §3.2 | yes | yes | |
| 9.3 | GeometricallyFiniteKleinianGroups §§2.1, 2.3, 7.4 | yes | yes | |
| 9.3 | ResidualFinitenessAndSubgroupSeparability §3.3 | yes | yes | Selberg for `PSL(2, ℂ)` |
| 9.4 | GeometricallyFiniteKleinianGroups §2.1 | yes | yes | proper discontinuity on Ω |
| 10.1 | CharacteristicSubmanifoldsOfThreeManifolds §§3.3, 8.1–8.2 | yes | yes | arcs meet `∂B³` in `2g≥2` points |
| 10.1 | GeometrizationAndItsConsequences §§5.1–5.2 | yes | yes (by headings) | doubles, totally geodesic boundary |
| 10.2 | CharacteristicSubmanifoldsOfThreeManifolds §2.3; GeometricallyFiniteKleinianGroups §2.4; GeometricTopology §8.4 | yes | yes | |
| 10.3 | CharacteristicSubmanifoldsOfThreeManifolds Conventions, §3.3 | yes | yes | union-lemma hypotheses match |
| 10.3 | GeometrizationAndItsConsequences §§3.5, 4.2; GeometricTopologyPartII §8.2 | yes | yes | interior ↔ compact atoroidality |
| 10.3 | KleinianGroups §§3.3, 4.4; GeometricallyFiniteKleinianGroups §2.3; GeometricTopology §7.1 | yes | yes | `Γ(2+i)` torsion-free, covolume |
| 10.4 | FreeGroupsAndLimitGroups §4.11; GeometricallyFiniteKleinianGroups §2.4 | yes | yes | |
| 10.4 | ResidualFinitenessAndSubgroupSeparability §§1.5, 8.2 | yes | yes | |

- Downstream use: subgroup dichotomy (§8.2, used by VirtualPropertiesOfThreeManifoldGroups), 7 clauses: `PSL(2, ℂ)` → Tau Ceti/Mathlib; torsion-free → `Subgroup.IsTorsionFreeKleinian`; finite covolume → `Subgroup.IsCofiniteKleinian`; `H ≤ Γ`, f.g. → Mathlib `Subgroup.FG`; geometrically finite → GeometricallyFiniteKleinianGroups §4.3; limit set → GeometricallyFiniteKleinianGroups §2.1; virtual fibre → Conventions, `IsVirtualFibreSubgroup`.
- Downstream use: embedding of the Grushko factors (§§10.3–10.4, used by VirtualPropertiesOfThreeManifoldGroups), 6 clauses: f.g. → `Subgroup.FG`; torsion-free Kleinian → Tau Ceti; freely indecomposable → `TauCeti.IsFreelyIndecomposable`; decomposition → `TauCeti.GrushkoDecomposition`, existence FreeGroupsAndLimitGroups §4.11; cofinite target → `Subgroup.IsCofiniteKleinian`; injective hom → Mathlib `MonoidHom`.
- Downstream use: tameness (§7.5, used by HyperbolizationOfHakenManifolds), 4 clauses: hypotheses → Tau Ceti; `ℍ³/Γ` → Mathlib `MulAction.orbitRel.Quotient`; compact 3-manifold with boundary → Mathlib `ChartedSpace (EuclideanHalfSpace 3)`, `CompactSpace`, `T2Space`; interior → `ModelWithCorners.interior`.
- Source locators checked against the text: about 60. Calegari–Gabai arXiv v3 = version 1.00: Def 0.1, Thms 0.2–0.5, 0.9, Lemmas 1.2–1.4, Defs 1.7–1.9, 1.12, Thm 1.10, Rem 1.11, Lemma 1.15, Lemmas 2.1, 2.3, §2.3, Def 3.1, Prop 3.2, Thm 4.1, Lemmas 5.1–5.6, Cor 5.7, Defs 5.8, 5.13, 5.14, Lemmas 5.11, 5.15–5.20, 5.23, 5.26, Thms 5.21, 5.25, Rems 5.9, 5.24, Lemma 6.1, Thm 6.3, Def 7.9, Thms 7.1–7.4, 7.7. Canary survey: Thm 3.1, Thm 7.1, Cors 7.2–7.4, Covering Theorem, Cor 8.1. Canary IHP notes §§4.2, 4.5, 4.7. Agol 2004, Lemma 8.1. Agol 2013 (arXiv v1), Cor 9.4. Brock–Bromberg (arXiv v1), Thms 3.7, 3.10. Gabai 1994, item (iv).
- Library declarations opened at the pins: Tau Ceti `Subgroup.IsTorsionFreeKleinian` (`Kleinian/Basic.lean`); `Subgroup.IsCofiniteKleinian` and `Subgroup.isCofiniteKleinian_iff_isCofiniteKleinian_and_finiteIndex` (`Kleinian/Covolume.lean`); `TauCeti.IsFreelyIndecomposable`, `.subsingleton_or_subsingleton` and `TauCeti.GrushkoDecomposition` (`Coprod/FreelyIndecomposable/Basic.lean`); `Matrix.ProjectiveSpecialLinearGroup.IsParabolic` (`FinTwo.lean`); `OnePoint.instMulActionPSL` (`ProjectiveLine.lean`); `TauCeti.SurfaceGroup.Orientable` (`SurfaceGroup/Basic.lean`). Mathlib `FreeGroup.injective_lift_of_ping_pong` (`GroupTheory/CoprodI.lean`) and `Besicovitch.ae_tendsto_measure_inter_div` (`MeasureTheory/Covering/Besicovitch.lean`).
- Cross-roadmap citations resolved: about 100 citations into 16 roadmaps, read on main or at the supplier's open head (table above). The four copied definitions were compared with the owner's head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TamenessAndTheCoveringTheorem/Suggested.lean` gives nine `sorry` warnings and nothing else. A scratch file with `#check @name` for all 16 declarations shows every binder in its own signature, with types matching README §§7.5, 8.2, 8.4, 9.3, 10.3 and 10.4; nothing changed. The §8.3 probe elaborates.
- One-tactic probe: the theorems are deep, and none closes from the pinned libraries. `nonempty_grushkoDecomposition` is a special case of a supplier's declaration (C01).
- Dependency check: `depcheck: 47 roadmaps, 155 edges, 0 problem(s)`. No UPWARD or CYCLE line. No change outside the folder.
- Overlap check: read HyperbolizationOfHakenManifolds, CharacteristicSubmanifoldsOfThreeManifolds, GeometrizationAndItsConsequences, VirtualPropertiesOfThreeManifoldGroups and GeometricallyFiniteKleinianGroups (open), and GeometricTopology, TeichmullerGeometry and GraphManifolds (main). Shared objects and their owners:
  - limit set, conical and bounded parabolic points and geometric finiteness: owner GeometricallyFiniteKleinianGroups, copied here with credit;
  - virtual fibre subgroups: owner this roadmap; VirtualPropertiesOfThreeManifoldGroups copies the definition;
  - Grushko existence: owner FreeGroupsAndLimitGroups (C01).

  Nothing else is shared. Ownership against the open pull requests was checked with the repository search over all open heads.

Source independence: 22 passages compared with 6 sources (Calegari–Gabai, Canary's survey, Canary's IHP notes, Brock–Bromberg, Agol 2004, Agol 2013). Three are verbatim quotations of Calegari–Gabai, and one follows the survey's statement of the covering theorem (R04). The largest share is Calegari–Gabai, about 57 of about 150 named source citations. The contents were compared with Calegari–Gabai §§0–7 and are independent: end reductions (their §5) come before shrinkwrapping (their §§1–2) and Canary's theorem (their §4). The *Needs:* lines of §§5.5, 7.2 and 7.3 force that order.

Research link: Layers 1–7 prove the tameness theorem of Agol (2004) and Calegari–Gabai (J. Amer. Math. Soc. 2006), which settles Marden's conjecture. Layers 8–10 are its consequences: Canary's covering theorem (1996), the Ahlfors measure conjecture, and the Kleinian embedding that Agol (2013, Cor. 9.4) uses to prove that Kleinian groups are LERF. This rests on the README's motivation, Calegari–Gabai §0 and Agol 2013 §9.

Scope: mainstream mathematics — headlines carried by Calegari–Gabai, J. Amer. Math. Soc. 19 (2006) (journal reference verified on arXiv); Canary's survey (conference proceedings, verified from its arXiv record); Canary, Topology 35 (1996), and Agol, Doc. Math. 18 (2013), as cited (not opened). No cited author matches the pull request's author.

## Not verifiable

- Bonahon 1986 (Ann. of Math.): only on JSTOR. Propositions 1.2, 1.3, 1.5, 2.3 and Lemmas 1.10, 1.11, 2.1, 2.2 were checked by computation only.
- Canary 1993 (J. Amer. Math. Soc.): the publisher's site refused the automated fetch. Propositions 3.2, 5.1, Lemmas 3.1, 5.2, 5.4, 5.5, 7.1 and Corollary 3.5 were not opened.
- Canary 1996 (Topology 35): paywalled. Lemmas 3.3, 4.2, 4.5, 5.1–5.5, 6.1, 7.1–7.3 were not opened.
- McCullough 1986 (Quart. J. Math.): paywalled. The general statement of §1.4 was not checked against it.
- Meyerhoff 1987 (Canad. J. Math.): host not classified as open. See the question on §4.4.
- Souto 2005, Thurston's notes ch. 8–9, Hatcher 1991, Waldhausen 1968: not in the sample, not opened.
- Agol 2013 and Brock–Bromberg: arXiv v1 read; the published numbering was not compared.

Automatic checks set aside as false positives: the process-word scanner flagged "so far" in §4.2 (a), line 630, where the words mean "far out in the end", not narrative.

## Source issues

- **Misprint** in Canary, *Marden's tameness conjecture* (arXiv:1008.0118) at Theorem 7.1, p. 11: the source says a positive superharmonic function satisfies div(grad h) ≥ 0; it should be div(grad h) ≤ 0; affects nothing.
- **Misprint** in Canary, *IHP lectures on hyperbolic 3-manifolds* at Theorem 4.1, §4.5, p. 30: the same sign, div(grad h) ≥ 0 for superharmonic; it should be ≤ 0; affects nothing.
- **Misprint** in Canary, *IHP lectures* at §4.2, p. 28: the source says the area of a simplicial hyperbolic surface is −2ξ(S) minus the angle excesses; it should be −2πξ(S); affects nothing.
- **Misprint** in Canary, *IHP lectures* at the proof sketch of the Covering Theorem, §4.7, p. 33: the source says choosing L so that a hyperbolic disc of radius L has area above 2π|ξ(S)| gives an essential curve of length at most L; it should be radius L/2, or length less than 2L; affects nothing.
- **Misprint** in Calegari–Gabai (arXiv v3, version 1.00) at Definition 1.7, p. 6: the source says S̃ is the universal cover of S̃; it should be the universal cover of S; affects nothing.

## For the human reviewers

- `TauCetiRoadmap/TamenessAndTheCoveringTheorem/Suggested.lean` line 10 imports another roadmap's module. The house rules allow only Mathlib and `TauCeti.*` imports, yet 21 `Suggested.lean` files on main import roadmap modules (for example `AdicEtaleGeometry`, `SymplecticGeometry`).
- Canary's IHP lecture notes (May 2025, on the author's own page, not refereed) carry route steps of §§3.1, 3.3, 3.4 and 9.2. No headline rests on them alone.
