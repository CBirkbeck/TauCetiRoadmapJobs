# Review of AlgebraicCurves (pull request #5304 at bcc3230)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 210 changed lines since `88b1f7a`. The change adds three supplier units (§10.7, §12F, §12G) and nine list lines; I checked every statement and Check in them by computation, opened every cited library declaration at the pins, and resolved the new supplier citation and the three consumer lines. The statements and Checks are correct. One finding: the first item of §10.7 asks for a proof that the projective Weierstrass polynomial is prime, which the pinned Tau Ceti already proves. There are four small corrections (two about the pull request's description, two about untouched text) and one format note. Nothing is left for a human to decide.

## R01 (P2) — The first item of §10.7 restates a theorem that the pinned Tau Ceti already proves

§10.7 asks an implementer to prove "`(G_W)` is prime" again, giving a dehomogenization route through Mathlib's `WeierstrassCurve.Affine.irreducible_polynomial` (README line 1740). A supplier section must cite what the library already has rather than plan it again. Tau Ceti at the pin has `WeierstrassCurve.Projective.prime_polynomial` (`TauCeti/AlgebraicGeometry/EllipticCurve/Projective/Prime.lean`). Its elaborated type is `∀ (W' : WeierstrassCurve.Projective R) [IsDomain R], Prime W'.polynomial`, and `W'.polynomial` is exactly the `G_W` the section writes out.

The smallest repair: replace the route in the first bullet with that citation ("`(G_W)` is prime, Tau Ceti `WeierstrassCurve.Projective.prime_polynomial`") and add the name to the `*Needs:*` line (line 1772). The rest of the bullet can stay: the substitution `X ↦ M·X`, primality of `(G)`, `σ_M` and the chart identifications. If you would rather take `k(H)` to be the function field of Tau Ceti's `TauCeti.AlgebraicGeometry.projectivePlaneCurve`, the chart identifications are also pinned, as `TauCeti.AlgebraicGeometry.projectivePlaneCurve.functionFieldEquiv` (`TauCeti/AlgebraicGeometry/Curves/PlaneCurve/Basic.lean`). That choice is optional.

## C01 — The description does not say that AlgebraicCurves gains a supplier

Through §12G, this change makes SchemeAndStackFoundations §4.13 a supplier of AlgebraicCurves. That means a new row in the supplier table, a new `### From TauCetiRoadmap.SchemeAndStackFoundations` subsection, and a sentence in Layer 12's Dependencies. On `main` this README names SchemeAndStackFoundations only in its scope section. The description says only that "the other changes to suppliers are entries added to their own lists". The AlgebraicCurves row of the table would read correctly with one more clause: "§12G makes SchemeAndStackFoundations §4.13 a supplier of AlgebraicCurves".

## C02 — Seven open pull requests that change this README conflict with this head, and no order is stated

The heads of #4186, #4189, #4349, #4355, #4396, #4628 and #4629 also change `TauCetiRoadmap/AlgebraicCurves/README.md`, and each conflicts with this head. None of them defines §10.7, §12F or §12G or touches Layers 10 and 12, so the conflict is in placement only. The description should say which merges first, and that whichever merges second carries over the three new units and the added list lines (README lines 2428, 2448–2455, 2541 and 2676–2680).

## C03 — Untouched text: §8.7 (line 1272) names a Tau Ceti declaration that the pin does not have

§8.7 lists `TauCeti.Place.ramificationGroup_eq_isLocalRing_ramificationGroup` among the ingredients of Hilbert's different formula. No declaration of that name exists in the pinned Tau Ceti or Mathlib. At the pin, the place's ramification groups are by definition the local-ring filtration (`TauCeti.Place.ramificationGroup_def`, used in `TauCeti/FieldTheory/FunctionField/Place/Extension/LocalRamificationGroup.lean`). Naming that declaration instead would fix the line. This belongs in a separate pull request.

## C04 — Untouched text: the Summary (line 5) and the scope section (line 2469) say the roadmap follows Stichtenoth

The roadmap's principles say that a roadmap does not describe itself as following a source. "Studies curves through these fields" (line 5) and "the development is function-field-first" (line 2469) say the same thing without the attribution, and Stichtenoth stays cited at each claim. This belongs in a separate pull request.

## N01 — §12G's prerequisites and its Needs line disagree on 12D

The prerequisites line of §12G (line 2354) says "12A–12E", but its `*Needs:*` line (line 2393) says "§§12A–12C, §12E". Nothing in §12G uses 12D, so the prerequisites line could read "12A–12C, 12E".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §10.7 premise: `G` is cubic and `G(p)=0` | cube-sum datum, `6n≠0` | `G_W(M·X)=81n²(X₀−X₁)²(X₀+X₁)+27n²(X₀+X₁)³−216n³X₂³ = 108n²(X₀³+X₁³−2nX₂³)`; `G(1,−1,0)=0` | holds | none |
| §10.7 item 1: `(G_W)` prime | any `W` over a domain | pinned `prime_polynomial` gives `Prime W'.polynomial` with `[IsDomain R]` only | true, already pinned | R01 |
| §10.7 item 2: local rings at `O` and on the affine chart | chart `X₁=1`, `z=−X₀/X₁`, `w=−X₂/X₁` | `G_W(−z,1,−w) = −(w−z³−a₁zw−a₂z²w−a₃w²−a₄zw²−a₆w³) = −f` of §10.3; `G_W(X₀,X₁,0)=−X₀³` gives only `O` at infinity | holds | none |
| §10.7 item 3: `q ↦ toAffine W (M·q)` sends `p` to `0` | `n=1`, `p=(1,−1,0)`, `q=(1,1,1)` | `M·p=(0,18,0)~O ↦ 0`; `M·q=(6,0,2)~(3,0)`, and `0=27−27` on `Y²=X³−27` | holds | none |
| §10.7 Check 1 | `n` with `6n≠0` | `det M = 6n·(9n+9n)=108n²`; `Δ=−432a₆²=−432·729n⁴=−2⁴3⁹n⁴`; `−X₀/X₁ ↦ −6nX₂/(9n(X₀−X₁)) = −2X₂/(3(X₀−X₁))` | holds | none |
| §10.7 Check 1: order one at `P_p` | tangent at `p` | `∇G(p)=(3,3,0)`, tangent `X₀+X₁`; `G(X₀,X₁,0)=(X₀+X₁)(X₀²−X₀X₁+X₁²)`, cofactor at `p` is `3≠0` | simple zero of `X₂` | none |
| §10.7 Check 3, and char 3 | `n=0`; char 3 | `M` has rows `(0,0,0),(0,0,0),(1,1,0)`, singular, and `G_W(M·X)=0` forces `c=0`; in char 3 `Y²=X³` has `Δ=0` | excluded by hypotheses | none |
| CMRankZeroConverse gap vs §10.7 | char 0, smooth cubic (gap) vs every `k` (§10.7) | §10.7 contains the gap's case; the uniformizer pullback agrees with CMRankZeroConverse's Check (`X/Y ↦ 2z/(3(x−y))`) | general enough | none |
| §12F (i)–(ii): sign of the lattices | `ℙ¹`, `a=t` at `0` | `E(a)=[0]`; lattice `tÔ=π^{−(−1)}Ô`; `𝒪(−[0])` has degree `−1`; `a=t⁻¹` gives `𝒪([0])` of degree `1`; germ criterion `−D(x) ≤ ord` | holds | none |
| §12F (iv): weighted degree | `ℙ¹_ℝ`, `x: t²+1=0`, `a=(t²+1)⁻¹` | `E=−[x]`; `deg 𝒪([x]) = [κ(x):ℝ] = 2` | holds | none |
| §12F (iii): uniqueness of `D` | diagonal idele `f=t` | `E=div t=[0]−[∞]≠0`; `t𝒪≅𝒪` unframed, but `D` differs from `0` | not framed-isomorphic | none |
| §12F (iv): hypotheses of the pinned degree theorem | regular proper curve | `eulerDegree_eq_relativeDegree` needs `IsProper`, `coheight ≤ 1`, finite-dimensional `H¹(𝒪)`; the last is `finiteDimensional_cohomology_trivial_of_isCurveOver` | supplied | none |
| §12G (i): separatedness is needed | `ℙ¹` with the origin doubled, `B=𝔾_m` | two extensions `0↦0₁`, `0↦0₂`; universally closed, since every `K`-point lies in one copy of `ℙ¹`; not separated | Check correct | none |
| §12G (i): hypotheses vs the pin | `homOfFunctionField` | needs `IsIntegral`, stalks that are valuation rings, and a target that is universally closed, of locally finite type and separated; matches the text | holds | none |
| §12G (ii) Check | `g=[(S⁴−T⁴)T² : S²(S⁴−T⁴) : T⁶]` | `Y²Z−X²(X+Z)=S⁴T⁶(S⁴−T⁴)²−S⁴T⁶(S⁴−T⁴)²=0`; `Z=0⇒T=0⇒Y=S⁶≠0`; `r=y/x=s²`; `deg h = 6/3 = 2` | holds | none |
| §12G (ii) Check, char 2 | `Y²Z−X³−X²Z` | `F_Y=2YZ=0`; tangent cone `y²=x²=(x)²`, a cusp, not a node | "char ≠ 2" needed | none |
| §12G (iii) | nodal cubic vs `ℙ¹`; `ℂ(t)` over `ℝ` | normalization genus `0` for both; arithmetic genus `(3−1)(3−2)/2=1`; the `TauCeti.genus` clause is asserted only for exact `k`, which `ℂ(t)/ℝ` is not | holds | none |
| Headlines (Suggested.lean, unchanged) | elaboration | two theorems; warnings only for `sorry` at lines 80 and 104 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12G (prerequisites, (ii), *Needs:*) | SchemeAndStackFoundations §4.13 | yes, on main | yes: normalization of an integral, locally Noetherian, dimension ≤ 1 scheme in its function field is regular and a modification, finite when Nagata | curves over a field are Nagata; the roadmap is on main, and SchemeAndStackFoundations lists AlgebraicCurves as later, not an input |
| supplier table row (line 2541) | SchemeAndStackFoundations §4.13 | yes | yes | true list line |
| `### From TauCetiRoadmap.SchemeAndStackFoundations` (lines 2676–2680) | SchemeAndStackFoundations §4.13 | yes | yes | true list line |

- Downstream use: CMRankZeroConverse §6.2 (main) pointed comparison, 4 clauses: plane cubic `G` → §10.7 premise; isomorphism `k(W)→k(G)` → `σ_M`; places at `O` and `p` matched → §10.7 item 2; pointed isomorphism → §10.7 item 3 with `pointEquivDegreeOnePlace` and `pointEquivDegreeZeroDivisorClass`.
- Downstream use: FunctionFieldArithmeticPartII §6.7 (and the route of §6.5) at this head, 3 clauses: lattice `a_xÔ_x` of `𝒪_X(−E(a))` → §12F (i)–(ii); framed equivalence → §12F (iii); sign `π_x⁻¹ ↦ 𝒪_X(x)` → §12F (ii) and Check 1.
- Downstream use: GeometricFreyMazur §§6.2, 6.4, 9.1, 9.8 and 10.2–10.4 at this head, 3 clauses: extension to the smooth proper model → §12G (i); factorization through the normalized image → §12G (ii) with SchemeAndStackFoundations §4.13; equality of normalization genera → §12G (iii).
- Library declarations opened: 39 elaborated with `#check` at the pins. The Tau Ceti files are `EllipticCurve/Projective/Prime.lean`, `EllipticCurve/Affine/FunctionField/PointPlace.lean` and `Divisor/Class.lean`, `RingTheory/MvPolynomial/Homogeneous/Basic.lean`, `FieldTheory/FunctionField/Idele/Basic.lean`, `Place/Completion/Basic.lean`, `WeilDivisor/Scheme/{Sheaf,Germ,Picard,EulerCharacteristic}.lean`, `Birational/{AlgHom,RationalMap/ValuationRing}.lean`, `Curves/{Basic,Image,Morphism,Normalization,Genus/Normalization}.lean` and `Scheme/Place/Proper.lean`. The Mathlib files are `EllipticCurve/Projective/{Basic,Point}.lean`, `EllipticCurve/Affine/Basic.lean`, `EllipticCurve/Affine/Point.lean` and `Normalization.lean`. Every name cited in §§10.7, 12F and 12G exists, with the hypotheses the text uses. Three missing Tau Ceti object files (`Curves/Image`, `Curves/Genus/Normalization`, `Idele/Basic`) were built first.
- Duplication searched at the pins: Mathlib's normalization universal property (`normalizationDesc`) goes the other way, and no pinned declaration gives §12G (i)–(iii) or §12F (ii)–(iii). Only §10.7's primality is pinned (R01).
- Overlap check: read CanonicalModelsAndGonality, GlobalFields and JacobianChallenge. CanonicalModelsAndGonality §2.7 normalizes the image of its own model maps only and consumes Layer 12, so AlgebraicCurves owns §12G's general factorization. GlobalFields §2.4 owns the idele divisor map of global fields, which §12F takes from Tau Ceti without restating. PadicDifferentialEquationsAndRigidCohomologyPartII MS.0.1 uses the extension property as a consumer. Nothing else is shared.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §4.13 and its scope lines 9394–9400 (main); CMRankZeroConverse §6.2 and its AlgebraicCurves contract (main); FunctionFieldArithmeticPartII §§6.5, 6.7 and GeometricFreyMazur lines 866–1298 and 1591 (this head); FunctionFieldArithmetic §§2.1, 4.8 (main). The new ids `10.7`, `12F` and `12G` appear nowhere in the README at the merge base, nor in any roadmap on main.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form, not a remark. Dependency check: `depcheck: 30 roadmaps, 142 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: only the two `sorry` warnings. The pull request leaves `Suggested.lean` unchanged and changes nothing outside the 37 folders it names.
- Seeded sample: none of the fifteen targets lies in the changed or affected text. §§0.3 and 10.5, on which §10.7 relies, were opened. §10.5's Fulton locators check: Ch. 5 is projective plane curves, p. 53; §8.3, pp. 101–102, gives the genus of curves with ordinary multiple points; §8.5, p. 106, gives canonical divisors.

Source independence: changed passages only; 5 passages compared with 1 source (Fulton2008), with only forced formulas shared: §10.7's definition of `k(H)` and `𝒪_{H,q}` against §4.2, pp. 46–47; §12F (i) against §8.2, p. 99; §12G (i), (ii) and (iii) against §7.1, Corollaries 1–3, p. 82. Largest share of the locators is Stichtenoth2009, about 167 of roughly 230 numbered locators; it is uncertified and was not read. Contents were not compared, since no layer is added, removed or reordered.

Research link: Layer 11's finiteness of `Aut(F/k)` is Rosenlicht's theorem (1955), whose scheme form is Deligne–Mumford (1969), Theorem 1.11. The added §12F is the idele–line-bundle dictionary that FunctionFieldArithmeticPartII §6.7 uses for the idele gluing of Yun–Zhang (YZ19), Appendix A, Lemma A.5. Based on the README's summary, references and downstream consumers, and on FunctionFieldArithmeticPartII's summary and §6.7.

## Not verifiable

- Stichtenoth2009 locators of §0.3 (Def. 1.1.4, Thm. 1.1.6, 1.1.13; relied on by §10.7): the source is uncertified (paywalled), so it was cited by locator and not read.
- The other seeded targets (0.2, 2.1, 2.2, 4.2, 5.1, 5.3, 7.3, 8.1, 8.8, 8.10, 9.1, 11.2, 11.6) are untouched and unaffected by the change, so they are outside this review.

## Source issues

- none

## For the human reviewers

- none
