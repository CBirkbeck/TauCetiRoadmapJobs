# Review of ShimuraData (pull request #5059 at 89b57a9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 88 changed lines since `b1afaa5`. The three new units (§3.19 on bounded-norm Hodge classes and orbit Hodge loci, §4.10 on multiplier sequences of Hodge-type data, §4.11 on matched fibre products) were recomputed claim by claim on explicit instances, their three sources were read at the cited locators, and every new supplier and consumer citation was resolved. There is no finding. One small correction and one format note remain from the previous review, neither blocking: the *Needs:* line of §3.19 names none of the inputs of its Cattani–Deligne–Kaplan statement, and the build guide does not place §3.19. One licence question about the link to Kisin–Pappas–Zhou is left to the human reviewers.

## C01 — The *Needs:* line of §3.19 names none of the inputs that a proof of its Cattani–Deligne–Kaplan statement requires

An implementer who reads the *Needs:* line of §3.19 (line 709) would conclude that the section can be built from §§3.3–3.4, HodgeStructures L1 and ComplexComparisonPartII §C4.5. That is true of `orbitHodgeLocus`, which the section derives. It is not true of `boundedNormHodgeClasses`, which the heading asks to be proved and the text leaves with "it is not derived in this section" and no route. In CDK (p.3, the proof that 1.5 implies 1.1) Theorem 1.1 is obtained by passing to a finite étale cover with trivial monodromy mod `k≥3`, compactifying with a normal-crossings boundary, applying the local Theorem 1.5 at the boundary, and concluding by GAGA; Theorem 1.5 rests on Schmid's nilpotent orbits (CDK §2). The statement also uses the analytifications `S^an` and `Z_K^an` of ComplexComparisonPartII §C−1.1, which the Layer 3 Dependencies list but the section's own line does not.

No stated result changes. One sentence naming a route, with its suppliers added to the line, would repair it. For CDK's route the sections on `main` that would supply it are ShimuraVarieties §3.5b.1 (nilpotent-orbit factorization) and §3.5b.2 (ordered-sector Hodge norms), ComplexComparisonPartII §C1.9 (GAGA for proper schemes) and §C−1.1, and ResolutionOfSingularitiesCharacteristicZero for the compactification.

## N01 — The guide orders the new Layer 4 sections but does not place §3.19

"How to read the build" (line 21) says that Layer 3 first treats general variations and then passes to compact duals and integral flags; §3.19 returns to variations after §3.18. A clause saying that §3.19 follows §3.4 and uses nothing of §§3.7–3.18 would keep the guide accurate.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §3.19 `integralClassSpace` | constant `ℤ` on `𝔸¹`; rank-one `ℤ` with monodromy `−1` on `G_m` | sheets `{u=n}`, `Q=n²` constant on each; component through `(s,1)` is `{(s′,±1)}`, a connected double cover | holds |
| §3.19 positivity at `p=q=0` | §3.3 inequality `i^{2p−n}Q(x,x̄)>0`, `n=0`, `p=0`; CDK `h(u,v)=Q(Cu,v̄)` | `i⁰Q(u,u)>0` for real `u≠0` in `H^{0,0}`; CDK: `C=1` on type `(0,0)`, `h(u,u)=Q(u,u)` | consistent |
| §3.19 `boundedNormHodgeClasses` vs CDK Theorem 1.1, p.2 | CDK: `S` nonsingular, weight 0, `K` integer; README: `K` real | `Q(u,u)∈ℤ` so `S^(K)=S^(⌊K⌋)`; constant `ℤ`, `K=4`: 5 copies of `𝔸¹`; `K=−1`: empty | agrees with source |
| same, nontrivial monodromy | `ℤ`, monodromy `−1` on `G_m`, `K=4` | zero section plus the double covers `z↦z²` for `n=1,2`; finite of degree 5 | holds |
| §3.19 `orbitHodgeLocus` vs CDK Corollary 1.3, p.2 | `u₀=1/2`; `u₀=0`; `ℤ²` of types `(1,−1),(−1,1)` | `m=2`, `K=1`, `Z=S^an`; `Z(0)` = component of `s₀`; real `u≠0` never in `F⁰`: `Z=∅`, the case `K≤0` | holds |
| §3.19 derivation, closedness | `Z_K` finite over `S` | `O∩S^(K)` open-closed, so a union of components by `π₀(Z_K^an)≅π₀(Z_K)`; image under finite `π_K` closed | holds |
| §3.19 Checks | constant `ℤ`, `Q=xy` | `u²≤4`: 5 values; `u²≤1/4`: `{0}`; `m=2` gives `K=1`, section `u=1`; all `K`: infinitely many sheets | all true |
| §4.10 weight convention | Conventions: type `(p,q)` has character `(−p,−q)`, `w(t)=h(t⁻¹)` | types `(−1,0),(0,−1)`: `w(t)=t⁻¹` on `V`; `c(w(t))=t⁻²`; `c(h(z))=zz̄`; `w(−1)=h(−1)=h(i)²` | consistent |
| §4.10(a) | `GSp_{2g}`; `Res_{K/ℚ}G_m`; `GL₂×_{det}GL₂` | `Z°=w(G_m)`, `Z_{G,0}=1`; `G_m·K¹`, intersection `μ₂`; `Z°={(a,a)}`, `Z_{G,0}=1` | holds |
| §4.10(a), maximality | `N=ℚw⊕N′`, `σ_∞=+1` on `w`, `−1` on `N′` | `(−1)`-eigenspace of `σ_∞` is exactly `N′`, so every `ℝ`-anisotropic subtorus lies in the one with cocharacters `N′` | holds |
| §4.10(b) | Siegel; CM torus; `T¹·G_m` torus datum | `ker ν=Sp_{2g}∋−1`; `ker N=K¹∋−1`; `h(S¹)` dies in the split quotient `G/G^κ`, so `h(i)∈G^κ(ℝ)` | holds |
| §4.10(c) | Siegel; `GL₂×_{det}GL₂` | `t↦t²`, kernel `μ₂`; `Z={(a,±a)}`, `(a,b)↦a²`, kernel `μ₂×μ₂=Z_{SL₂×SL₂}` | holds |
| §4.10(d) | two `GL₂`, `(h_i,h_i)` and `(h_i,h_{−i})`, standard `ψ` | `ψ(x,Jy)=x₁y₁+x₂y₂`, `ψ(x,−Jy)` its negative: unsigned sum indefinite, signed sum positive; `Z_G°={(a,a)}`, `dim 1=0+0+1` | holds; sign choice needed |
| §4.10 vs KPZ Lemma 7.2.5 | arXiv v3, printed p.81 | same two sequences, `G^ad` simple there; `G^c`, `Z^c_G` are `G^der·Z_{G,0}`, `Z_{G^der}·Z_{G,0}`; KZ p.40 applies it to `G₃` | agrees |
| §4.11(a) | `GL₂` pair, `α=id`; CM torus pair | fibre product `{(g,λg):λ²=1}`, `G₃` diagonal `GL₂`, `Z_{G₃,0}=1=1×1`; `{N(a)=N(b)}` connected of dimension 3, `Z_{G₃,0}=K¹×K¹`, `dim Z_{G₃}°=1+1+1` | holds |
| §4.11(b) and its torus hypothesis | CM pair; `GL₂` pair | `1→K¹→K¹×K¹→K¹→1` exact; `GL₂`: `Z^κ_{G₃}` of order 2 against `μ₂×μ₂` of order 4 | holds; hypothesis needed |
| §4.11 vs KZ Lemma 4.3.8, pp.40–41 | arXiv v2 | KZ: `G₃^der≅G^der`, `Z_{G₃^der}` diagonal in `Z^c_{G₂}×Z^c_G`, same exact sequence of tori | agrees |
| Downstream-consumers sentence (line 1531) | ShimuraVarietiesPartII and SheafConvolutionOnAbelianVarieties at this head | §4.10 cited in §§2.3, 2.4, 2.5, 5.2, 5.3; §4.11 in §§5.2, 5.3, 5.6; §3.19 in §9.3 | true |
| Contract line for ComplexComparisonPartII §C4.5 (line 1605) | `main` | `analyticConnectednessComparison`: `π₀(X^an)→π₀(X)` bijective for `X` locally of finite type over `ℂ` | true |
| C01: *Needs:* line of §3.19 | CDK pp.2–3 | proof of 1.1 uses a finite étale cover, an NC compactification, Theorem 1.5 and GAGA; the line lists none | small correction |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.19 | §3.3, §3.4 (local) | yes | yes | Hodge–Riemann positivity; integral variation with parallel form on a complex manifold |
| §3.19 | HodgeStructures, L1 | yes, completed roadmap on `main` | yes | `IsPolarization`, the Hodge–Riemann relations |
| §3.19 | ComplexComparisonPartII §C4.5 | yes, `main` | yes | `analyticConnectednessComparison`, locally of finite type covers `S` and `Z_K` |
| §4.10 | §1.1, §4.2, §4.3 (local) | yes | yes | rational weight; Hodge type gives `SV2*` and compact `Z(ℝ)/w(ℝ^×)`; the weight `w_X` |
| §4.10 | ShimuraVarieties §§P.1–P.5 | yes, at this head | yes | P.1: pure datum, Hodge type as closed immersion into a Siegel datum, products, adjoint data; tori admitted |
| §4.10 | ReductiveGroups, Layer 4 | yes, `main` | yes | tori, splitting over a finite Galois extension, character groups with Galois action |
| §4.10 | ReductiveGroups, Layer 6 | yes, `main` | yes | centre, derived group, central isogenies, reductive and semisimple groups |
| §4.11 | §4.10 (local) | yes | yes | (a) for both factors, notation |
| §4.11 | ShimuraVarieties §§P.1–P.5 | yes, at this head | yes | Hodge type, adjoint data, central derived isogeny |
| §4.11 | ReductiveGroups, Layers 4 and 6 | yes, `main` | yes | as for §4.10 |

- Previous review (same folder text, head `55cb48f`): accepted with no finding. Its small correction C01 and format note N01 are not repaired, since the folder's text has not changed since that head; both are repeated above and neither blocks.
- Record: comparing the README at the merge base with this head, no layer, item or id is removed or retitled (83 headings at the base, 86 here). Three old lines change only by a sentence appended at their end (the build guide, the Layer 3 Dependencies, the downstream consumers); three units are added at the ends of Layers 3 and 4 under ids the base did not use; one contract line and three reference entries are added.
- Source locators checked against the text: 3 (CDK Theorem 1.1 and Corollary 1.3 on printed p.2, proof on p.3; KZ §4.3.7 and Lemma 4.3.8 with its proof on printed pp.40–41; KPZ §7.2.4 and Lemma 7.2.5 in arXiv v3, printed p.81). Of the 15 seeded targets, §§3.19, 4.10 and 4.11 lie in the change and were checked in full; the other twelve lie in untouched text the change does not affect. The README flags no locator as unverified.
- Cross-roadmap citations resolved: 6 supplier citations (table above), 2 consumer roadmaps at this head, and the suppliers suggested in C01 (ShimuraVarieties §§3.5b.1–3.5b.2, ComplexComparisonPartII §§C1.9 and C−1.1, ResolutionOfSingularitiesCharacteristicZero, all on `main`).
- Dependency check: `depcheck: 34 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. ComplexComparisonPartII and ShimuraVarieties precede ShimuraData in the merge order; HodgeStructures and ReductiveGroups are on `main`.
- Automatic checks on this head: all pass. Elaboration of `TauCetiRoadmap/ShimuraData/Suggested.lean` gives the single warning `declaration uses sorry` at 50:8. The pull request changes no Lean file: the one declaration, `kostantInvolution`, and its elaborated type are as on `main`, so the headline list, the signature comparison and the one-tactic probe were not repeated. The new sections are not statable at the pins for the reason the module docstring gives for Layers 3 and 4 (no pure Shimura datum, no variation carrier).
- Outside the folder the pull request changes only the 22 other roadmap folders named as its own.
- Overlap check: read ShimuraVarieties, PerfectoidShimuraVarieties and ReductiveGroupsPartIII (the closest lists), and for the new objects ShimuraVarietiesPartII, SheafConvolutionOnAbelianVarieties, LogicAndDefinabilityInNumberTheory and PELModuli; nothing shared. ShimuraVarieties cites Cattani–Kaplan–Schmid for nilpotent orbits and Bakker–Klingler–Tsimerman only by title, and states no algebraicity of Hodge loci; PELModuli §M0.8's common-multiplier group is that of a PEL datum; a search of every open roadmap pull request for the CDK theorem, KPZ Lemma 7.2.5, KZ Lemma 4.3.8 and the seven new names finds them only in this pull request and in its two consumers. The overlap tool lists no dropped or revision-only id; the seven broad open pull requests it names conflict with this one in other folders only.
- Source independence: changed passages only; 8 passages compared with 3 sources (CDK p.2 and the proofs of 1.2–1.3; KPZ §7.2.4 and Lemma 7.2.5 with its proof; KZ §4.3.7 and Lemma 4.3.8 with its proof), none shared; the longest common run is 6 words, forced by the definition of `G₃`, and the proof of §4.10(b) does not follow KPZ's (which cites Deligne 1.1.18 for `h(U₁)⊂G^c`). Largest share Milne, *Introduction to Shimura varieties*, 26 of 74 linked locators; contents not compared, since the diff adds, removes or reorders no layer.
- Research link: §3.19 states the theorem of Cattani, Deligne and Kaplan (1994 preprint) on loci of Hodge classes, used by SheafConvolutionOnAbelianVarieties §9.3; §§4.10–4.11 are Kisin–Pappas–Zhou's Lemma 7.2.5 and Kisin–Zhou's Lemma 4.3.8 (independence of ℓ), used by ShimuraVarietiesPartII for integral models of abelian type. Rests on the README and the sources read.

## Not verifiable

- KPZ, Lemma 7.2.5, "p.78" of the published version: the README's link is on a publisher host the sources service does not classify, and it refused the fetch. The arXiv version 2409.03689v3 was read instead; the lemma has the same number and statement there, on printed p.81. The published pagination was not checked.
- The twelve seeded targets in untouched text (§§0.1, 1.4, 2.1, 2.2, 3.7, 3.13, 5.2, 5.3, 5.5, 5.6, 5.9, 5.12) were not re-read against their sources: the change does not affect them.

## Source issues

- **Gap** in KZ at §4.3.7, p.40: the source says the matched datum carries the Hodge embedding on `V⊕V₂` induced from the two given embeddings, with no choice of sign for the forms; it should negate one alternating form where the two are definite of opposite signs at `h₃` (for `GL₂` with `ψ₂=−ψ₁` the plain sum is indefinite); affects the proof.

## For the human reviewers

- Licence: the reference entry for Kisin–Pappas–Zhou II (`TauCetiRoadmap/ShimuraData/README.md`, References, last entry, and the source line of §4.10) links a Cambridge Core PDF, a host the sources service does not classify. This review read arXiv 2409.03689v3 instead.
