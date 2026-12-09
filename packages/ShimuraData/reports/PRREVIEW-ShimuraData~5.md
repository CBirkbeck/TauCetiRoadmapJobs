# Review of ShimuraData (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 88 changed lines since `b1afaa5`. The three new units (§3.19 on bounded-norm Hodge classes and orbit Hodge loci, §4.10 on multiplier sequences of Hodge-type data, §4.11 on matched fibre products) were checked claim by claim on explicit instances. Their three sources were read at the cited locators, and the new supplier and consumer citations were resolved. There is no finding. There is one small correction, because the *Needs:* line of §3.19 names none of the inputs that a proof of its Cattani–Deligne–Kaplan statement uses, and one format note. One licence question about the link to Kisin–Pappas–Zhou is left to the human reviewers.

## C01 — The *Needs:* line of §3.19 names none of the inputs that a proof of its Cattani–Deligne–Kaplan statement requires

An implementer who reads §3.19 (line 709) would conclude that it can be built from §§3.3–3.4, HodgeStructures L1 and ComplexComparisonPartII §C4.5. But `boundedNormHodgeClasses` is stated with "it is not derived in this section" and has no proof route. In CDK (p.3, the proof of 1.5 ⇒ 1.1), Theorem 1.1 comes from the local Theorem 1.5. The argument passes to a finite étale cover whose monodromy is trivial mod k ≥ 3, compactifies with a normal-crossings boundary, and applies GAGA. Theorem 1.5 itself rests on Schmid's nilpotent orbits (CDK §2.2). The statement also uses the analytifications `S^an` and `Z_K^an`, which come from ComplexComparisonPartII §C−1.1. That section appears in the Dependencies of Layer 3 but not in §3.19's own line.

No stated result changes. One sentence naming a route, with its suppliers added to the line, would repair it. For CDK's own route, the sections on main that would supply it appear to be:

- ShimuraVarieties §3.5b.1 (nilpotent-orbit factorization) and §3.5b.2 (ordered-sector Hodge norms);
- ComplexComparisonPartII §C1.9 (GAGA for proper schemes);
- ResolutionOfSingularitiesCharacteristicZero (the compactification);
- §C−1.1 for the analytifications.

## N01 — The guide orders the new Layer 4 sections but does not place §3.19

"How to read the build" (line 21) still says that Layer 3 first treats general variations and then passes to compact duals and integral flags. §3.19 now returns to variations after §3.18. A clause saying where §3.19 sits in the build would keep the guide accurate.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §3.19 `integralClassSpace` | constant `ℤ` on `𝔸¹`; rank-one `ℤ` with monodromy `−1` on `G_m` | sheets `{u=n}` with `Q=n²`; component through `(s,1)` is `{(s′,±1)}`, a connected double cover, `Q≡1` | holds |
| §3.19 `boundedNormHodgeClasses` vs CDK Thm 1.1, p.2 | CDK: `S` nonsingular, weight 0, `K` integer; README `K` real | `Q(u,u)∈ℤ`, so `S^(K)=S^(⌊K⌋)`; constant `ℤ`, `K=4`: 5 copies of `𝔸¹`, degree 5; `K=−1`: empty | agrees with source |
| same, nontrivial monodromy | `ℤ`, monodromy `−1` on `G_m`, `K=4` | zero section plus double covers `z↦z²` for `n=1,2`: finite of degree 5 | holds |
| §3.19 `orbitHodgeLocus` vs CDK Cor. 1.3, p.2 | `u₀=1/2`; `u₀=0`; weight-0 `ℤ²` of types `(1,−1),(−1,1)` | `m=2`, `K=1`, `Z=S^an`; `Z(0)` = component; real `u` has `Q(u,u)<0`, never `(0,0)`: `Z=∅`, matching `K≤0` | holds |
| §3.19 positivity at `p=q=0` | §3.3; Conventions; CDK `h(u,v)=Q(Cu,v̄)` | `n=0`, `p=0`: `Q(x,x̄)>0`; `C=1` on `H^{0,0}`; real `u`: `Q(u,u)>0` | consistent |
| §3.19 Checks | constant `ℤ`, `Q=xy` | `u²≤4` gives 5 values; `u²≤1/4` gives `{0}`; all `S^(K)` together: infinitely many sheets | all true |
| §4.10(a) | `GSp_{2g}`; `Res_{K/ℚ}G_m`; `GL₂×_{det}GL₂` | `Z°=w(G_m)`, `Z_{G,0}=1`; `G_m·K¹`, intersection `μ₂`; `Z°={(a,a)}`, `Z_{G,0}=1` | holds |
| §4.10(b) | Siegel; CM torus | `w(t)=t⁻¹` on `V`, `c(w(t))=t⁻²`; `ker ν=Sp_{2g}∋−1`; `ker N=K¹∋−1`; `w(−1)=h(−1)=h(i)²` | holds |
| §4.10(c) | Siegel; `GL₂×_{det}GL₂` | `t↦t²`, kernel `μ₂`; `Z={(a,±a)}`, `(a,b)↦a²`, kernel `μ₂×μ₂=Z_{SL₂×SL₂}` | holds |
| §4.10(d), sign choice | `GL₂×GL₂`, `h₁=h_i`, `h₂=h_{−i}`, standard `ψ` | `ψ(x,Jy)=x₁y₁+x₂y₂`, `ψ(x,−Jy)=−(x₁y₁+x₂y₂)`; unsigned sum indefinite, signed sum positive; `dim Z_G°=1` | holds; sign needed |
| §4.10 vs KPZ Lemma 7.2.5 | arXiv v3 | same two sequences, stated for `G^ad` simple; KPZ write `G^c`, `Z^c_G` for `G^der·Z_{G,0}`, `Z_{G^der}·Z_{G,0}` | agrees |
| §4.11(a) | `G=G₂=GL₂`, `α=id`; CM torus pair | `(g,λg)`, `λ²=1`; `G₃` diagonal `GL₂`, `Z_{G₃,0}=1`; `G₃={N(a)=N(b)}` connected, dim 3, `Z_{G₃,0}=K¹×K¹` | holds |
| §4.11(b) and its torus hypothesis | CM pair; `GL₂` pair | `1→K¹→K¹×K¹→K¹→1` exact; `GL₂`: `Z^κ_{G₃}` order 2 against `μ₂×μ₂` of order 4 | holds; hypothesis needed |
| §4.11 vs KZ Lemma 4.3.8, pp.40–41 | arXiv v2 | KZ: `G₃^der≅G^der`, `Z_{G₃^der}` diagonal, tori from Prop. 4.2.3(4), same exact sequence | agrees |
| Downstream-consumers sentence | ShimuraVarietiesPartII, SheafConvolutionOnAbelianVarieties at this head | §4.10 is cited in §§2.3, 2.4, 2.5, 5.2, 5.3; §4.11 in §§5.2, 5.3, 5.6; §3.19 in §9.3 | true |
| Contract ComplexComparisonPartII §C4.5 | main | `analyticConnectednessComparison`: `π₀(X^an)→π₀(X)` bijective for `X` locally of finite type over `ℂ` | true |
| C01: *Needs:* line of §3.19 | CDK pp.2–3 | proof of 1.1 uses a finite étale cover, an NC compactification, GAGA and Schmid's orbits; the line lists none | small correction |

- Previous review (of the earlier head `6eee3da`): accepted with no finding, so there was nothing to repair.
- Record: comparing the merge-base README with this head, no layer, item or id is removed or retitled. Three lines change only by appended sentences. Three units are added at the ends of Layers 3 and 4, with ids the base did not use.
- Source locators checked: 3 new ones. CDK Thm 1.1 and Cor. 1.3, p.2, are on printed p.2. KZ Lemma 4.3.8 and its proof are on printed pp.40–41. KPZ Lemma 7.2.5 has the same number and statement in arXiv v3, on printed p.81. None of the 15 seeded targets falls in a changed or affected passage, and the README flags no locator as unverified.
- Library declarations opened at the pin:
  - `MonoidAlgebra.Submodule.exists_isCompl` (`Mathlib/RepresentationTheory/Maschke.lean`);
  - the instance `IsFinite → IsIntegralHom` (`Mathlib/AlgebraicGeometry/Morphisms/Finite.lean`);
  - `AlgebraicGeometry.IsIntegralHom.iff_universallyClosed_and_isAffineHom` (`Mathlib/AlgebraicGeometry/Morphisms/Integral.lean`).
  Together these show that a finite morphism is closed.
- Cross-roadmap citations resolved:
  - on main: ComplexComparisonPartII §§C4.5, C−1.1 and C1.9; ShimuraVarieties §P.1 (Hodge type is a closed immersion into a Siegel datum), §§3.5b.1–3.5b.2 and 3.5c–3.5d; ReductiveGroups Layers 4 and 6; HodgeStructures L1;
  - the three gap contracts on main (multiplier sequences, matched fibre products, bounded-norm orbit Hodge loci), each matched clause by clause by §4.10, §4.11 and §3.19.
- Automatic checks on this head: all pass. The dependency check prints `depcheck: 34 roadmaps, 163 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The citation resolver's five Lean-name leads are suppliers' names in untouched text. The overlap tool reports no dropped or revision-only id, and seven broad open pull requests that conflict with this one only in other folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at 50:8. The pull request changes no Lean file and adds no declaration, so the headlines and the signature check stand as in the previous review.
- Overlap check: I read ShimuraVarieties, PerfectoidShimuraVarieties and ReductiveGroupsPartIII (the closest lists), plus ShimuraVarietiesPartII, SheafConvolutionOnAbelianVarieties and LogicAndDefinabilityInNumberTheory for the new objects. Nothing is shared:
  - this roadmap owns the Cattani–Deligne–Kaplan statement, `Z_{H,0}`, `H^κ`, `Z_H^κ` and the sequences of §§4.10–4.11;
  - ReductiveGroupsPartIII §1.5's common-multiplier fibre product is that of a Weil restriction, a different object;
  - none of the 36 open roadmap folders listed for this review contains these objects.
- Source independence: changed passages only. I compared 9 passages with 3 sources (CDK p.2; KPZ §7.2.4–Lemma 7.2.5 and its proof; KZ §4.3.7–Lemma 4.3.8 and its proof). The longest shared run is 6 words ("Let G₃ be the identity component of"), and the mathematics forces it. The largest share of locators is Milne, *Introduction to Shimura varieties*, with 26 of 74 linked source locators. Contents were not compared, because no layer is added, removed or reordered.
- Research link: §3.19 states the theorem of Cattani, Deligne and Kaplan (1995) that SheafConvolutionOnAbelianVarieties §9.3 uses for period fibres. §§4.10–4.11 are Kisin–Pappas–Zhou's Lemma 7.2.5 and Kisin–Zhou's Lemma 4.3.8 (independence of ℓ, Annals 2025), which ShimuraVarietiesPartII uses for auxiliary Hodge covers. This rests on the README and the sources read.

## Not verifiable

- KPZ, Lemma 7.2.5 "p.78" of the published version: the README's link is on a host the sources service does not classify. I read the arXiv version 2409.03689v3, where the lemma has the same number and statement on printed p.81. The published pagination was not checked.
- The earlier items in untouched text (Jantzen, which is paywalled; Milne–Shih and Deligne 1979, read from scans) were not revisited.

Automatic checks set aside as false positives: my own run of the full gate on this head, made without the pull request's list of its own folders, reported the 22 other roadmap folders that this pull request changes as edits outside the folder. Each of them is named as this pull request's own, and nothing outside them changes.

## Source issues

- **Gap** in KZ at §4.3.7, p.40: the source says the matched datum carries the Hodge embedding on `V⊕V₂` given by the plain sum of the two alternating forms, with no sign choice; it should negate one form where needed so that both are definite of one sign at `h₃` (with `ψ₂=−ψ₁` on `GL₂` the unsigned sum is indefinite); affects the proof.

## For the human reviewers

- Licence: the README's reference entry for Kisin–Pappas–Zhou II (References, last entry) links a Cambridge Core PDF, a host the sources service does not classify. This review read the arXiv version 2409.03689v3 instead.
