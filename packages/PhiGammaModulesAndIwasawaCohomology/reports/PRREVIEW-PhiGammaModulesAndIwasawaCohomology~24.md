# Review of PhiGammaModulesAndIwasawaCohomology (pull request #6704 at 8118a5d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 243 changed lines since `2eed295`. The new §§6.4–6.6, 6.4a and 6.4b were checked at every locator in Berger 2004 (published numbering), Berger 2002 and Wach 1996, every Check was recomputed, and the mathematics holds; but §6.4's comparison after inverting `t` and §6.6's crystallinity criterion are already stated and owned by WachLatticesOverTheCyclotomicTower 6.4 (6) and (8) on `main`, and this split leaves out the lines of its parent pull request that make those items corollaries (R01). Changes are needed for that one finding; there are also seven small corrections and three format notes, none blocking, and one fact about the split for the human reviewers.

## R01 (P2) — §§6.4 and 6.6 restate theorems that WachLatticesOverTheCyclotomicTower 6.4 (6) and (8) already state and own on `main`, and at this head neither roadmap cites the other for them

**Why it matters.** Once this merges, `main` has two owners for the same two statements, and an implementer cannot tell which target discharges which.

**How we know.** §6.4 (lines 2710–2712) states, for every crystalline `V`, that `B_rig,F^+[1/t] ⊗ N(V) = B_rig,F^+[1/t] ⊗_F D_cris(V)`. WachLatticesOverTheCyclotomicTower 6.4 (6) (its line 81) states the same equality as its own target, under the name "Berger's comparison", for finite unramified `F`. §6.6 (lines 2802–2806) is 6.4 (8) there (its lines 106–109) in the special case `a_i = 0`, `b_i = h` for every `i`. The scope sentences also overlap:
- this roadmap (line 3317) owns "the open-disc comparison and crystallinity criterion of Wach modules";
- WachLatticesOverTheCyclotomicTower (line 842) owns "the crystallinity criterion by heights and the `Γ` condition".

Its 6.4 Needs line (line 172) cites only §§6.0–6.1 of this roadmap. This pull request changes that README only to repoint eight citations to §6.4a. The pull request this one is split from (#3027) has the missing lines in the same README: `*Corollary of:*` lines citing §6.4 and §6.6, and a scope sentence narrowed to the labelled criterion.

**Smallest repair.** This roadmap is the supplier, so keep §§6.4 and 6.6 here. In this pull request, make WachLatticesOverTheCyclotomicTower 6.4 (6) cite §6.4 for the comparison and 6.4 (8) cite §6.6 for the single-height criterion. Its labelled form and its localisations stay its own. Add §§6.4 and 6.6 to its Needs line and narrow its scope sentence to match. These are the lines the companion pull request already has.

## C01 — §§6.5 and 6.6 are stated only for finite unramified `F/ℚ_p`, although their sources, and §6.4 beside them, work over `F = W(k)[1/p]` with `k` perfect

The opening of §6.4 (lines 2690–2691) restricts 6.5 and 6.6 to finite unramified `F`. This restriction comes from neither the sources nor the suppliers:
- Berger works with `k` perfect throughout (introduction, p. 2; §I, p. 5), and that covers Propositions III.2.2 and III.4.2.
- Wach's Théorème (p. 380) assumes `K` complete for a discrete valuation with perfect residue field and `K ⊂ K_{0,∞}`. `F = K_0` satisfies both.
- PadicPeriodRings §1.9 and this roadmap's §1.0 are stated on the general base (the Conventions say so for §1.0).

Neither route uses finiteness. Stating 6.5 and 6.6 for `F = W(k)[1/p]` with `k` perfect, as §6.4 is, would also make the description's sentence "Each section keeps the generality of its source" true of these two sections.

## C02 — The cited proof of §6.4 (2) goes through the `Γ_s`-eigenvalue computation and Sen theory, which neither the route nor the Needs line of §6.4 names

Berger proves Proposition III.2.1 (`β_{n,j} = r_j`, p. 17) in three steps:
- Proposition III.2.2 with the exponents `β_{n,j}` still unknown (p. 18);
- Proposition III.1.2 on `D_Sen` (p. 16);
- a semisimplicity step through `(C⊗V)^{H_F}` (p. 19).

§6.4 says its route "takes two inputs" (lines 2714–2717), and its Needs line (lines 2718–2720) does not list PadicPeriodRings §§1.1–1.9. Meanwhile §6.5, which states III.2.2 with the exponents already equal to `r_j`, needs §6.4 (2). An implementer who follows the cited proof therefore needs a step that §6.4 does not give. Two fixes would work:
- add PadicPeriodRings §§1.1–1.9 to §6.4's Needs line and say that the action of `Γ_s` on `N(V)/φ^{s−1}(q)N(V)`, with the exponents still unknown, is proved inside §6.4; or
- name a route for (2) that avoids that step.

## C03 — §6.4b holds by unfolding the definitions of §6.2

For `F = ℚ_p`, `E⊗_{ℚ_p}B_F^+` is the ring `B_E^+` of §6.2. Expanding in a `ℚ_p`-basis of `E` shows that `E⊗_{ℚ_p}B_rig,ℚ_p^+` is `B_rig,E^+`, which §6.4's opening already asserts (line 2695). So the module in §6.4b is `B_rig,E^+⊗_{B_E^+}N(V)`, which is how §6.2 defines `N_Wach,rig^+(V)` (line 2584). As a target it asks for nothing beyond that identification of rings. If §6.4b is meant as a sanity check, mark it as one. Otherwise its content would be the ring identification itself, compatible with `φ` and `Γ`.

## C04 — In the route of §6.5, "(§3.3)" and "(§1.9)" mean sections of PadicPeriodRings but read as sections of this roadmap

In line 2786, this roadmap's §3.3 is "Resolvent, corrected section and homotopy", and this roadmap has no §1.9. Writing "PadicPeriodRings §3.3" and "PadicPeriodRings §1.9" removes the ambiguity.

## C05 — The supplier contracts and Layer 1's Dependencies still take coherent sheaves from RigidAnalyticGeometry and name only AdicSpacesPartIII §R3.4, while the changed Needs lines of §§1.1a and 7.7 take them from AdicSpacesPartIII §§R3.2–R3.4

These untouched passages now contradict the changed Needs lines:
- Under "From analytic roadmaps" (lines 3510–3512), the contract says RigidAnalyticGeometry "§§6.1–6.3 and 7.3 supply the admissible site, properness tests, coherent sheaves and their affinoid equivalence". On `main`, RigidAnalyticGeometry §7.3 is the identity principle, and its coherent cohomology is planned in AdicSpacesPartIII Layer R3.
- Line 3515 names AdicSpacesPartIII §R3.4 alone.
- Layer 1's Dependencies (line 911) gives only "AdicSpacesPartIII §R3.4 for §1.1a".

Add AdicSpacesPartIII §§R3.2–R3.3 (Kiehl's theorem, coherent sheaves and their operations) to both places, and drop "coherent sheaves" from the sentence on RigidAnalyticGeometry.

## C06 — The heading of §6.0 changes its words and the old anchor is not kept

The heading "6.0 Wach modules and filtered crystalline reduction" becomes "6.0 Wach modules" (line 2493). Nothing links to the old anchor today (searched on `main` and at every open head). A line `<a id="60-wach-modules-and-filtered-crystalline-reduction"></a>` placed before the heading would keep it. This point is carried from the previous review.

## C07 — The description leaves out three changes to this roadmap

For this roadmap it names §§6.4–6.6, the retitled §6.0 and the roadmaps that now cite §6.4a. It does not mention:
- the Needs line of §1.1a now cites AdicSpacesPartIII §§R3.2–R3.4 for coherent sheaves and describes RigidAnalyticGeometry §§6.1–6.3 as G-topologies, sheaves and rigid spaces;
- the two Needs lines of §7.7 change in the same way;
- the contract "From Mathlib and Tau Ceti" now names `LinearMap.dualTransferEquiv`, `LinearMap.dualTransferEquiv_apply` and `Algebra.isPerfPair_mul_compr₂_trace` in place of `Module.Dual.traceCompEquiv`, which the pinned Tau Ceti does not declare.

One added sentence would cover it, for example: "In PhiGammaModulesAndIwasawaCohomology the Needs lines of §§1.1a and 7.7 cite AdicSpacesPartIII §§R3.2–R3.4 for coherent sheaves, and the Tau Ceti contract names `LinearMap.dualTransferEquiv`."

## N01 — The overview (lines 55–56) cites §§6.4–6.6 by number, the only section numbers in the guide to the layers

"Layer 6 also compares Wach modules with `D_cris` over the open disc and proves Wach's crystallinity criterion" would say the same thing. Carried from the previous review.

## N02 — The reference key Berger-Wach-2004 names Wach, although Berger wrote the paper alone

With the new Wach-1996 entry beside it, a reader may take the 2004 paper for joint work. A key such as Berger-2004 would avoid this, if the author wishes. Carried from the previous review.

## N03 — §6.4 refers to §6.2 in two parentheses (lines 2695 and 2703), but §6.2 is not on §6.4's Needs line

Adding §6.2 to that Needs line would close a cycle (§6.2 needs §6.4a, which needs §6.4). The two parentheses could be marked as remarks or moved to §6.4b. Carried from the previous review.

## Previous findings

The previous review read this folder's text at the head of the pull request this one is split from. The text is byte-for-byte the same here. That review had no finding. Its remarks at this head:
- C01, the §6.0 anchor: not repaired; it is C06 above.
- N01: not repaired; it is N01 above.
- N02: not repaired; it is N02 above.
- N03: not repaired; it is N03 above.

That review read the change against an earlier state of the companion branch. Against `main`, as here, the change also includes R01 and C05, which are new.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.4 opening: `t = π∏_{s≥1}φ^{s−1}(q)/p` | `p = 2`; general `s` | `φ^{s−1}(q) = Φ_{p^s}(1+π)`, value `p` at `π = 0`, simple zeros at primitive `ζ_{p^s}−1`; `q = π+2` at `p = 2` | holds (Exemple I.3.3, p. 10) | none |
| §6.4 opening: `B_F^+/φ^{s−1}(q) ≅ F_s` compatibly with `Γ_F` | `p = 3, s = 1` | `q = π²+3π+3`; at `π = ζ₃−1` gives `ζ₃²+ζ₃+1 = 0`; quotient `F(ζ₃)` | holds (Remarque I.3.1, p. 9) | none |
| §6.4 (1) | `V = ℚ_p(−1)`, `n = πe₋₁` | `γ((t/π)n) = (χt/γπ)(γπ/π)χ⁻¹n = (t/π)n`; invariants `ℚ_p·te₋₁ = D_cris` | holds (Prop. II.2.1, p. 14) | none |
| §6.4 (2) | `V = E`; `ℚ_p(−1)`; `[F:ℚ_p]=2`, `(k₀,k₁)=(5,0)` | divisors `1`; `t/π`; `f₀ = ∏_{s odd}`, `f₁ = ∏_{s even}`, coprime, `f₀f₁ = (t/π)⁵`, giving `1, (t/π)⁵` each `[E:F]` times | holds (Props. II.3.1, III.2.1, pp. 15, 17) | none |
| §6.4 weight convention | source vs README | Berger: `r_j` are opposites of weights with `ℚ_p(1)` of weight `+1`; README: `ℚ_p(1)` weight `−1`, `r_j` the weights | same integers | none |
| §6.4 consequence, after inverting `t` | positive `V`; twist | `(t/π)^r·π^r = t^r`; `π` and `t/π` divide `t`, so are units in `B_rig^+[1/t]` | holds | R01 (duplicate) |
| §6.4 inputs | Berger-diffeq Thm 3.6, Prop. 3.7, Prop. 4.12 (5) | Prop. 3.7, last sentence: negative weights (Berger's convention) give `D_st ⊂ B†_log⊗D†`; 4.12 (5): `M = P·diag(f_i)·Q` on `B^I_K`, `I = [0,1)` | holds; the route also needs III.2.2 and Sen theory | C02 |
| §6.4a filtered comparison | `ℚ_p(−1)`; trivial lattice | `φ(n) = qn ∈ q¹N`, `qn ∉ q²N`; `Fil²N = πN` (`φ(f) ∈ qB^+` iff `f(0) = 0`); jump `1`; trivial: jump `0` | holds (Thm III.4.4, Cor. III.4.5, p. 22) | none |
| §6.4b | `F = ℚ_p` | `E⊗B_F^+ = B_E^+`; `E⊗B_rig,ℚ_p^+ = B_rig,E^+`; module is §6.2's definition | true by definition | C03 |
| §6.5 statement and sign | `V = E`; `ℚ_p(−1)`, `s = 1`, `p` odd and `p = 2` | trivial action; `γ(π)/π` at `ζ_p−1` is `1` (at `p=2`: `((−1)^χ−1)/(−2) = 1`); eigenvalue `χ(γ)⁻¹`; wrong sign gives `χ(γ)` | holds (Prop. III.2.2, p. 18) | none |
| §6.5 route | Berger's proof, pp. 18–19 | transition `ΛM`, `M ∈ GL_d(B_rig^+)`; `(t/π)/γ(t/π) = γ(π)/(χ(γ)π) → χ(γ)⁻¹` at `ζ_{p^s}−1` | matches | C04 |
| §6.6 statement | Wach, p. 380 item 4 with `r = 0`, Remarque a) p. 381; Berger Déf. III.4.1 with `[a;b] = [−h;0]` | `φ(N) ⊂ N`, `N/φ^*N` killed by `q^h` ⇔ README's weights in `[0,h]`; spanning `D(T)` gives étale | holds | C01 (base narrower than source) |
| §6.6 Check, `Γ` condition | `N = πO_E[[π]]`, `χ(γ) = 1+p`; `p = 2` | `φ^*N = qN`, `h = 1`; `(γ−1)π = pπ+⋯`; at `p=2`: `2π+3π²+π³ ∉ π²O_E[[π]]` | true, discriminating | none |
| §6.6 Check `ℤ_p(−1)` | `N = πe₋₁ℤ_p[[π]]` | `φ(n) = qn`; `(γ(π)/π)χ⁻¹ ≡ 1` mod `π`; weight `1 ∈ [0,1]` | holds | none |
| §6.0 split into §6.4a | diff lines | removed sentence, API bullet, half of one Check, one Check and the III.4.4/III.4.5 locator reappear verbatim in §6.4a | nothing lost | C06 (anchor) |
| Layer 6 order from Needs lines | every Needs line of 6.0–6.6 | 6.4→6.0, 1.2; 6.4a→6.0, 6.4; 6.1→6.0, 6.4a; 6.2→6.0, 6.1, 6.4a; 6.4b→6.2, 6.4, 6.0; 6.5→6.4, 6.0; 6.6→6.0, 6.4a, 1.0 | acyclic | none |
| Ownership vs WachLatticesOverTheCyclotomicTower | its 6.4 (6), (8), scope | equation of (6) = §6.4 consequence; (8) with `a_i=0, b_i=h` = §6.6; both scopes claim the criterion | two owners | R01 |
| Tau Ceti contract, `dualTransferEquiv` | pinned Tau Ceti | `CommSemiring R A`, `IsScalarTower R A M`, `[((mul R A).compr₂ t).IsPerfPair]`; trace instance needs `FiniteDimensional`, `IsSeparable`; apply `t (f m)` by `rfl` | as stated | C07 (description) |
| Headline `wittProjective_of_flat_phi` (unchanged) | elaboration | binders as in README §0.4; only warning `declaration uses sorry` | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1a | RigidAnalyticGeometry §§1.1–1.4 | yes, on `main` | yes: presentations, tensor products, fraction algebras | clause unchanged |
| §1.1a | RigidAnalyticGeometry §§6.1–6.3 | yes, on `main` | yes: G-sites and sheaves, classical presentation, relative compactness | gloss changed |
| §1.1a | AdicSpacesPartIII §§R3.2–R3.4 | yes, on `main` | yes: Kiehl's theorem, coherent ideals and finite algebras, quasi-Stein spaces | widened from §R3.4 |
| §1.1a | PadicFunctionalAnalysis §§1.3–1.4 | yes, on `main` | yes: finite-dimensional spaces, finite Banach modules | clause unchanged |
| §1.1a | DerivedModuleAlgebra §1.1 | yes, on `main` | yes: derived limits of towers | clause unchanged |
| §6.0 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, on `main` | yes: `B_dR`, `B_cris`, `D_cris`, crystalline predicate | clause unchanged |
| §6.4 | PadicPeriodRings, same sections | yes, on `main` | yes: `D_cris` (6.1), crystalline (7.3), periods (Layer 5) | Tate–Sen missing for the cited proof: C02 |
| §6.4a | PadicPeriodRings, same sections | yes, on `main` | yes: `Fil` on `B_dR` (3.3), `D_cris` | none |
| §6.5 | PadicPeriodRings §§1.1–1.9 | yes, on `main` | yes: Tate's `H⁰` (1.9), Ax–Sen–Tate (1.2) | bare "§1.9": C04 |
| §6.5 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, on `main` | yes: `grⁱB_dR ≃ C(i)` (3.3), crystalline ⇒ de Rham (7.3) | none |
| §6.6 | PadicPeriodRings, same sections | yes, on `main` | yes: crystalline predicate (7.3) | none |
| §7.7 (two Needs lines) | RigidAnalyticGeometry §§6.1–6.3 | yes, on `main` | yes, as for §1.1a | gloss changed |
| §7.7 (two Needs lines) | AdicSpacesPartIII §§R3.2–R3.4 | yes, on `main` | yes: coherent sheaves (R3.2–R3.3) | added |

- Source locators checked against the text: 19. Berger-Wach-2004 (author manuscript, published numbering): Remarque I.3.1, Exemple I.3.3, Propositions II.1.1, II.2.1, II.3.1, III.1.2, III.2.1, III.2.2, Théorème III.3.1, Définition III.4.1, Proposition III.4.2, Théorème III.4.4, Corollaire III.4.5, and the errata §3. Berger-diffeq (arXiv v3): Théorème 3.6, Proposition 3.7, Proposition 4.12 (5). Wach-1996: Théorème p. 380, Remarque a) p. 381.
- Printed pages agree with the README: III.4.2 on p. 21, III.4.4 and III.4.5 on p. 22, II.1.1 on pp. 11–13. Wach's Bull. SMF 124 (1996), 375–400.
- Library declarations opened at the pins: `LinearMap.dualTransferEquiv` and `LinearMap.dualTransferEquiv_apply` (`TauCeti/LinearAlgebra/Dual/Transfer.lean`); `Algebra.isPerfPair_mul_compr₂_trace` (`TauCeti/RingTheory/Trace/Dual.lean`); `TauCeti.ModuleTower.derivedLimit`. `traceCompEquiv` occurs nowhere in Tau Ceti or Mathlib at the pins.
- Cross-roadmap citations resolved: 13 rows above, on `main`. The citers of §6.0 and §6.4a at this head (WachLatticesOverTheCyclotomicTower, PadicHodgeTheory, AutomorphicGaloisRepresentations, SelmerLengthBoundsAndLocalLifting, CongruenceModulesOfThetaLifts) were read. No citer outside WachLatticesOverTheCyclotomicTower uses §6.0 for the filtered comparison. Three sentences there still attribute it to §6.0, as the description says.
- Record: 8 layers at the merge base and at the head. No layer or section is removed, retitled or renumbered; §6.0 keeps its id, and its filtered comparison moved verbatim to §6.4a.
- Automatic checks: all passed on the worker's run. A rerun flags the pull request's other folders (set aside below). Dependency check output: `depcheck: 37 roadmaps, 149 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/Suggested.lean` gives `declaration uses sorry` (line 65) as its only warning. The file is unchanged against `main`, so the one-tactic probe and the `#check` comparison were not repeated.
- This folder's text equals the text at the head of the companion pull request byte for byte, so the two heads cannot conflict here. The other open change to this roadmap (marking the core roadmaps) merges cleanly.

Overlap check: read PadicHodgeTheory, SelmerIwasawaCohomology, AInfCohomology, WachLatticesOverTheCyclotomicTower. Berger's comparison after inverting `t` and the crystallinity criterion are shared with WachLatticesOverTheCyclotomicTower 6.4 (6) and (8). The owner should be this roadmap, which supplies that one (R01). PadicHodgeTheory consumes §§6.0–6.1 and 6.4a and owns none of these objects. SelmerIwasawaCohomology and AInfCohomology share nothing.

Source independence: changed passages only. 9 passages compared with 3 sources (Berger-Wach-2004, Berger-diffeq, Wach-1996), and none shares wording beyond formulas and statements of a dozen words; the sources are in French and the routes are the README's own. Largest share: KPX, 90 mentions of the key in the README. Contents not compared, because the change adds sections inside Layer 6 and adds, removes or reorders no layer.

Research link: Layers 3–7 are the finiteness, duality and triangulation theorems of Kedlaya–Pottharst–Xiao. Layer 6's Wach modules (Wach 1996, Berger 2004) and their comparison with `D_cris` underlie the Iwasawa theory of modular forms of Lei–Loeffler–Zerbes (2010, 2011). This rests on the README's References and on Berger's and Wach's texts as read.

## Not verifiable

- Berger-diffeq is cited as Inventiones 148 (2002). The arXiv v3 text was read, and Théorème 3.6, Proposition 3.7 and Proposition 4.12 were found under those numbers; the published numbering was not compared.
- The seeded sample outside the change (1.0c, 2.1, 2.2, 2.4, 2.7, 2.8, 3.2, 3.3, 3.4a, 5.0, 7.1, 7.2a, 7.3, 7.6) was not re-read: that text is untouched and the change does not affect it. §6.4b, the sampled section inside the change, carries no locator (C03).

Automatic checks set aside as false positives: a rerun of the checks on this folder reports the other roadmap folders of the pull request as changes outside it. Those folders are the pull request's own, and each has a review of its own.

## Source issues

- **Gap** in Berger-Wach-2004 at Définition III.4.1, p. 21: the source defines a Wach module over `B_F^+` with no condition making it étale, although `p` is a unit there; it should require that its extension to `B_F` be an étale `(φ,Γ)`-module; affects a stated result; corrected in print at the author's errata, §3.
- **Gap** in Berger-Wach-2004 at Théorème III.4.4, p. 22: the last step takes `y ∈ D_cris(V)` with image in `Fil^i(N/πN)` to lie in `Fil^iN(V)`, but only `Fil^iN + πN` follows; it should apply `γ − χ(γ)^j` for `j = 1, …, i−1`; affects the proof; corrected in print at the author's errata, §3.

## For the human reviewers

- R01 comes from the split. The pull request this one is split from has the WachLatticesOverTheCyclotomicTower lines that make its 6.4 (6) and (8) corollaries of §§6.4 and 6.6, together with the narrower scope sentence. If this part merges alone, both statements stand on `main` until that one merges.
- On `main`, §6.0 is "Wach modules and filtered crystalline reduction". At this head §6.0 keeps the Wach modules, and the filtered comparison moves, with its API bullet and two Checks, to the new §6.4a. Nothing is deleted, and §6.0 points to §6.4a.
