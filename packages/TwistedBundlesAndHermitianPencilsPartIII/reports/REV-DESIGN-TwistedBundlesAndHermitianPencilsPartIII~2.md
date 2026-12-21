<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41865#issuecomment-7930480365 -->
Review (claude) of 026e1e5

Verdict: accepted

**Source independence:** 20 passages compared with 2 sources (OAI26lib: the 15 sampled declarations; OAI26TCD: Proposition 8.3, Lemmas 8.5 and 9.1, Definitions 10.1–10.2 against the comparison items), none shared beyond standard terms; largest share OAI26lib, 30 of the 30 target Locator lines; contents compared with OAI26lib's folder structure and OAI26TCD sections 8–10: independent. The order Layer 1 before Layer 2 is not forced by dependency, but it follows no chapter order of either source.

**Research link:** The headline 25.1 is the geometric deformation input to the exclusion statement, through which the OpenAI formal development (OAI26lib, Main.lean, Bridge.lean, 2026) derives the Tate conjecture for divisors over finite fields (OAI26TCD). Dilatations relate to the Néron blowups of Mayeux–Richarz–Romagny (MRR20, 2023). Based on the README and the sources I read.

**Scope:** in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the tests of published and personal mathematics and of importance for OAI26lib, which carries every headline (`descend`, `lift`, `eventually_deep`, `travel`, `GeometricDeformation.move`) and the central notions (`Cover`, `Dilation`, `Sprout`, `Hull`, `Echo`, `DeformationData`). Field: algebraic geometry. No author name matches the board's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted: this round finds nothing in the design that is false, unowned or overclaimed. Of the previous round's five findings, four are repaired. The fifth, that the cited sections of TwistedBundlesAndHermitianPencilsPartII do not exist yet, is settled under the rule for findings marked "not actionable in this package", because its reason holds. That ordering question goes to the human reviewers. This review adds three small corrections and one format note, none of them blocking.

## C01 — The Needs lines of 17.4, 18.2, 21.1, 21.2 and 22.4 cite a whole supplier layer where one new section is meant

Once the package writes the three additions, a scheduler reading "EtaleCohomologyFoundations Layer EC.4 (its section on proper excision)" makes 17.4 and 18.2 wait for all of Layer EC.4 instead of one section. The same holds for "SchemeAndStackFoundations Layer 5 (its section on dilatations)" in 21.1, 21.2 and 22.4, and "AdicEtaleGeometry Layer A1 (its section on uniform approximation over a base)" in 22.4. The same wording appears in the Dependencies paragraphs of Layers 1 and 2. At the design stage this wording avoids citing an id that main does not have yet. The prose already names the ids: Conventions (iv), the Scope paragraph and the contracts give §F.2.8, §5.14 and §A1.17.

When the package writes `additions/`, replace each layer citation on those Needs lines and in those Dependencies paragraphs with the section: `EtaleCohomologyFoundations §F.2.8`, `SchemeAndStackFoundations §5.14` and `AdicEtaleGeometry §A1.17`.

## C02 — Two notational slips in the route of 21.4 make it hard to read

In the "flag" step of 21.4, the marks are said to be sections of π^*(r^*Λ_ink ⊗ Λ_h) ≅ π^*Δ "over U_z". The set U_z is defined nowhere in the README. In the same route, "x := y, and y, w the pullbacks of y_M, w_M" gives the letter y two meanings: the dilatation's section and the flag's second coordinate. So "{y = 0}" in the next step can be read either way. It is meant as the zero scheme of the dilatation's section, D_M ×_B C.

Suggested repair: drop "over U_z", or define it. Call the dilatation's section y′ in this route, or say "the new x" where the zero scheme is meant.

## C03 — Conventions (vii) chooses for the acceptance test a statement that belongs to a supplier and is none of the four headlines

Conventions (vii) says the acceptance test will state the existence of dilatations (21.2). But 21.2 has the status "applied": it is SchemeAndStackFoundations §5.14 applied to this roadmap's data. It is also not among the four headline theorems the Summary lists (descent, extension, depth, geometric deformation). A package that follows this sentence would put a supplier's statement into this roadmap's `Suggested.lean` as its own, and leave the headlines unaddressed.

Suggested repair: say that `Suggested.lean` states those headlines that are statable at the pins, and that its docstring names the carriers the others lack. Leave the existence of dilatations to the declaration that goes with the SchemeAndStackFoundations addition, if that roadmap's sections carry signatures.

## N01 — The new SchemeAndStackFoundations §5.14 is also the id of a section added by an open revision of that roadmap

An open pull request of the roadmap repository (pull request 6898, which adds Segre classes of cones for DonaldsonThomasTheoryDictionary) adds a §5.14 to SchemeAndStackFoundations at its head. The plan already records this. Whichever merges second renumbers its addition and its citations.

## Questions for the author

- ArcTopologyAndDescent (on main) states h-descent for torsion étale cohomology through abstract blowup squares (its §§1.3–1.4). The isomorphism case of the proper-excision addition, for finitely presented squares, may follow from those sections. Could the README say in one clause how the addition differs? As planned, it covers universal homeomorphisms off Z, any bounded-below torsion complex and no finite-presentation hypothesis. I did not check whether ArcTopologyAndDescent states the long exact sequence for étale cohomology with ℤ/n coefficients, so this is only a question.

## Verified sound

### The previous round's findings

- **F01 (P2), Checks that needed n > 1: repaired.** The 17.4 Check now reads "with n > 1 invertible in k, H¹(Y; ℤ/n) = 0 does not map onto H¹(X; ℤ/n) ≅ (ℤ/n)² ≠ 0, so (b) fails. At n = 1 every group is 0 and (b) holds". The 17.5 Check reads "For P a nodal plane cubic and n > 1 invertible in k". The 22.1 Check reads "while for n > 1 the two points {0, 1} do not … At n = 1 every group is 0 and every E echoes". The same pattern in the Conventions (i) sign Check was also repaired ("a different class when n ≥ 3; for n ≤ 2, −1 = +1"). I found it nowhere else.
- **F02 (P1), Part II's sections: settled as not actionable.** The reason given is that only the design of TwistedBundlesAndHermitianPencilsPartII can create those sections, and that restating them here would re-plan another roadmap. That reason is right. That package still holds only its filed text, its triage and its sources: it has no design, it is not in the merge order, and it is not on main or in an open pull request. Every id cited here matches the frozen alias table D2 of Part II's triage (filed §7 → §1.1, §8 → §1.2, §10 → §2.2, §11 → §2.3, §12 → §3.1, §13 → §3.2, §16 → §4.3). The 18 UNRESOLVED lines below are these citations and nothing else. I do not re-raise it: the decision belongs to the board (see the last section).
- **F03 (P2), gaps in place of sections: repaired as far as a design can.** The prose and contracts now cite §F.2.8, §5.14 and §A1.17. The full text of each unit is in the plan's gap records, which this brief lists as "the statements the design planned for suppliers". The README contains no `gap:` token and no "must provide" wording (grep: none). I checked the ids against main:
  - Layer EC.4 of EtaleCohomologyFoundations ends at §F.2.3, and F.2.4–F.2.7 are taken in Layer EC.5, so the next free id is F.2.8.
  - Layer 5 of SchemeAndStackFoundations ends at §5.13. "5.14" occurs only inside Stacks numbers ("Example 65.14.1").
  - Layer A1 of AdicEtaleGeometry ends at §A1.16, and no "A1.17" occurs in that README.

  The remaining layer citations on Needs lines are C01.
- **F04 (P2), statuses of 17.4 and 17.5: repaired.** The 17.5 status now reads "The formal library proves the case of positive characteristic, with resolution as a class … the statement here, for every algebraically closed k, goes beyond it". `vanish` binds `pos : 0 < ringChar k` and the class `Resolution.Available` (OAI26lib, SurfaceTate/TransportDescent.lean, extraction lines 202–204). The 17.4 status names the algebraically closed case with the lifting condition. `step` sits under `[IsAlgClosed k]` and `[EtExcision]` and takes `h : Over f U` (extraction lines 112, 168–172).
- **F05 (P2), the filed citation of (R₀): repaired.** Conventions (iv) and Scope and ownership now read "the resolution statement (R₀) that the formal library takes as a class, DivisorClassesOnSurfacesOverFiniteFields §5(b)". They name SchemeAndStackFoundations §4.13 as the case in dimension at most one that is used. §4.13 on main is "Regular schemes, resolution of curves, Serre's criterion, Bertini", with the regular, finite normalisation of an integral curve.
- **Further repair (RankGapsOnThickCrosses §0.2 → Conventions (iii)): sound.** At that roadmap's open head, Conventions (iii) defines (EB) as the package of facts on integral direct images and cites SchemeAndStackFoundations §§2.11 and 2.26. SchemeAndStackFoundations §2.11 on main states `finite_pushforward_exact` and base change of integral pushforward.

### Gate outputs

Dependency check:

```text
candidate: TwistedBundlesAndHermitianPencilsPartIII is not in the merge order yet; checked as if placed after TwistedBundlesAndHermitianPencils (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 261 edges, 0 problem(s)
```

The section check exited with status 1. All 18 lines are citations of TwistedBundlesAndHermitianPencilsPartII (settled F02). There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

```text
UNRESOLVED: …/README.md:649: TwistedBundlesAndHermitianPencilsPartII §1.2 / §3.1: no roadmap has that name
UNRESOLVED: …/README.md:679, 841, 1040: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: …/README.md:733, 767, 1003: TwistedBundlesAndHermitianPencilsPartII §1.2 / §3.1: no roadmap has that name
UNRESOLVED: …/README.md:1261: TwistedBundlesAndHermitianPencilsPartII §1.1 / §1.2 / §2.2: no roadmap has that name
UNRESOLVED: …/README.md:1262: TwistedBundlesAndHermitianPencilsPartII §2.3 / §3.1 / §3.2 / §4.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 825b153); RankGapsOnThickCrosses (#7685 at 2ce376f)
sections: 18 finding(s) against 7f39c2bf1390
```

(The tool prints one line per id. I grouped them by line number here; the ids and line numbers are exactly the tool's.)

### Sampled locators (OAI26lib at commit 25d68c0, read through the sources cache)

| target | declaration opened | hypotheses compared | result |
|---|---|---|---|
| 17.1 | SurfaceTate/Transport.lean, `Cover` | B integral, smooth of relative dimension 1, dim 1, projective; f finite, surjective, flat, étale over U; W = f⁻¹U ∪ {m} | same |
| 17.4 | TransportDescent.lean, `Over`, `Over.exc`, `low`, `step` | proper f, irreducible X of dim ≤ 1, `Over f U`, a point over U, NeZero n, IsAlgClosed | README wider (separably closed, universal homeomorphism); its status says so |
| 17.5 | TransportDescent.lean, `remove`, `vanish` | `0 < ringChar k`, `Resolution.Available`, projective, CurveZero | README wider; its status says so |
| 18.1 | Transport.lean, `Transport.descend`; TransportDescent.lean, `descend` | FFAlg, IsAlgClosed, P projective, integral, dim 2, ∂P integral of dim 1, Q of finite type, f finite, f⁻¹∂Q = ∂P, iso over V ∋ f(x), (n : k) ≠ 0 | same |
| 18.2 | `descend`, `correct` | correction through H¹ of the boundary and the boundary map | route matches; the general form is labelled as added |
| 19.1 | Transport.lean, `Transport.lift` | S projective, smooth of relative dimension 1, integral; φ ∉ U; p proper, smooth over U; D smooth over U; `OneAffine`; ℓ prime, ℓ ≠ 0 in k | same |
| 19.2 | as 19.1 | n invertible in place of ℓ^t | labelled as an added form; route checked below |
| 20.1 | SurfaceFlags/Path.lean, `Panel.Path` | affine, smooth of relative dimension 1, τ regular cutting out b; π proper; F split; fibre square; i^*F the flag of P | same |
| 20.2 | SurfaceDeformation/Dilation.lean, `Dilation` | as README, plus `reg_δ` | README admits δ = 0 (as the filed text does); no consequence, since δ = 0 admits no evaluation (20.3 needs ι_1^*π^*δ = 1) and so no travel |
| 21.4 | Hull.lean, `hull_exists` | `[Flat r] [IsFinite r]`, ink pulled back divides δ, good(δ) nonempty | same |
| 22.1 | Echo.lean, `Echo`, `open_iff`, `excise_iff` | quasi-isomorphism of complexes with supports; étale j, S ⊆ range j, unique lifts over S | same |
| 22.3 | Sweep.lean, `Deep` | every base curve C, r, δ with nonempty good locus, an open V ⊇ bad(δ) with δ|_V = (r^*g)^N, f affine, b flat lft, (n : k) ≠ 0 | same; README quantifies over its own dilatations (21.1), as its Locator says |
| 22.4 | Sweep.lean, `eventually_deep` | IsAlgClosed, s separated of finite type, good(g) nonempty, D → B smooth over good(g) | same |
| 23.3 | Travel.lean, `travel` | IsAlgClosed, FFAlg; S smooth with D_S smooth; docks a ≠ b; ℓ prime ≠ 0 in k; R and cost before t | same |
| 24.1 | Shape.lean, `DeformationData` | ν over k, ν^*F_A = F_U, stalk bijections at the 2d marks, R_S smooth of relative dimension 2, S and D_S smooth, lines trivial on D_S, scalar > 0, cost | same |

The OAI26TCD locators of the comparison with the manuscript were checked against its printed running heads. Proposition 8.3 is on p. 41, Lemma 8.5 on p. 44, Lemma 9.1 on p. 45, Definition 10.1 on p. 48, Definition 10.2 on p. 49 and Proposition 10.7 on p. 51: all as cited.

### Adversarial table (sampled targets, headlines, repaired passages)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conv. (i) sign Check | n = 2, 3 | −1 ≡ 1 in ℤ/2; −1 ≡ 2 ≠ 1 in ℤ/3 | separates the signs exactly from n ≥ 3, as now stated | none |
| Conv. (i) root change | n = 5, u = 2 | 2⁻¹ = 3 in ℤ/5; c₁^{ζ∘2} = 3·c₁^ζ, against 2·c₁^ζ for the wrong convention | distinguished | none |
| 17.1 | U = ∅; identity cover | W = {m} would be a closed point that is open in an irreducible curve, impossible; identity: degree 1, W = U ∪ {φ} | both Checks true | none |
| 17.4 (b), (c) | nodal cubic Y, g = normalisation, n invertible | E = 2 points; H¹(E) = 0; H¹(Y) = ℤ/n → H¹(ℙ¹) = 0 is onto; H²(Y) = ℤ/n → 0 ⊕ ℤ/n is injective | true | none |
| 17.4 negative | Y = Spec k, X elliptic, n = 1 and n = 2 | n = 1: 0 → 0 onto; n = 2: 0 → (ℤ/2)² not onto | "n > 1" needed and present | none |
| 17.5 | P = ℙ², char ≠ 2, line class h | h restricted to a line generates H²(ℙ¹; ℤ/2) = ℤ/2, so h ≠ 0 on a curve | not curve-zero; no constraint | none |
| 17.5 degree-1 control | nodal cubic, n = 1 and n = 2 | loop class 0 at n = 1; ℤ/2 at n = 2, pulled back to ℙ¹ = 0 | needs n > 1, present | none |
| 18.2 | ℙ² with a smooth conic, n = 2, char ≠ 2 | H¹(∂P) = 0; H²(ℙ²) → H²(conic) is ×2 = 0; H²(P, ∂P) = ℤ/2 with π(v) = h, not curve-zero | curve-zero subgroup 0; holds | none |
| 18.2 gluing sign | (0, π(v)) in H²(Z) ⊕ H²(P) | image a|_E − b|_E = −π(v)|_{f⁻¹Z} = 0 by 17.5 | the w exists | none |
| 19.2 (1) | X_σ ∖ Z_σ = 𝔸² in ℙ² | H^i_c(𝔸²; ℤ/n) = 0 for i < 4, so H^i(ℙ², line) = 0 for i < 2 | true | none |
| 19.2 (6) | E₂ page with R^0, R^1 supported at m | E₂^{a,b} = 0 for a > 0, b < 2; d₂: E^{0,2} → E^{2,1} = 0; d₃: → E^{3,0} = 0 | edge map onto | none |
| 19.2 negative | Legendre family, n = p | H¹(E_λ; ℤ/p) = ℤ/p (ordinary), 0 (supersingular) | not locally constant | none |
| 20.1 | product path, j = 0, 1, 2; τ = σ² | k[τ]/(1) = 0, k[τ]/(τ) = k, length 2; with σ², length 2 already at j = 1 | Checks true | none |
| 20.2 | Δ = O, δ = 1; Δ = O(−1) on ℙ¹ | degrees 0 and −1 | nonnegativity excludes the second | none |
| 20.4 | deg Δ = 1, κ = 0 | 1 ≤ 0·e false for every e ≥ 1 | no travel, as stated | none |
| 21.1 | x = v, δ = t^N; x = 0, δ = t | k[t, v, u]/(t^N u − v) ≅ k[t, u]; k[t, u]/(tu), whose element u is t-torsion | universal ≠ blow-up of (t); 21.2's flatness control holds | none |
| 21.4 | r = id, ink = 1, δ = 1 | h = 1; marks f^*m·1; Δ = O, deg 0 | hull = M.X | none |
| 22.1 | 𝔸¹ ⊃ {0}, n invertible; {0, 1}, n = 2; n = p | ℤ/n → ℤ/n identity; ℤ/2 → (ℤ/2)² diagonal; H¹(𝔸¹; ℤ/p) ∋ [t] ≠ 0 against H¹(pt) = 0 | Checks true | none |
| 22.3 | good(g) = B | bad(δ) ⊂ V, where δ = (r^*g)^N is good, forces bad(δ) = ∅ | depth automatic | none |
| 22.4 Check | 𝔸²_{t,u} along t = 0; E = {u = 0} along the origin | H^q_{t=0}(𝔸²) = H^{q−1}(𝔾_m) for q ≥ 2: ℤ/n(−1) at q = 2, 0 at q ≥ 3; H^1 = coker(ℤ/n → ℤ/n) = 0; same for H^q_0(𝔸¹) | values agree | none |
| 22.4 (2) | r constant into bad(g); r constant into good(g) | first: δ = 0 on V, contradicting good(δ) ≠ ∅ on the integral C; second: δ good on V ⊇ bad(δ) | r nonconstant, as claimed | none |
| 22.4 (4) | 0 → O/q → O/q^{m+1} → O/q^m → 0 on Z and W | q a nonzerodivisor on both; isomorphism at m = 1 by j ≡ id mod q; five lemma gives every m | local criterion applies; j étale near q = 0 | none |
| 23.1 Check | z² = xy − b·w², char ≠ 2 | at b = 0, the point [0 : 0 : 1 : 0] has gradient (0, 0, 0, 0); at b ≠ 0, smooth | fairness not automatic | none |
| 23.4 (6) | ord_m r^*σ_g^N = μ ≥ 1 | good(δ) = r⁻¹U ∪ {m} = W; deg Δ = eκ − μ ≤ κe − 1 | as stated | none |
| 23.4 Check | V = B, ink = 1, r = id, F = {a} | g = O(a); μ = N; Δ = O(Na − Na) = O; δ = 1; κ = N; 0 ≤ N | holds | none |
| 24.1 Check | H_x restricted to D_S | ample on a projective curve, so of positive degree, so not trivial | excluded, as stated | none |
| 24.2 Check | n = 5, u = 2 | r′ = 3r prime to 5 when r is; c₁^{ζ∘2}(M^r) = 3r·c₁^ζ(M) = c₁^ζ(M^{3r}) | digits transfer | none |
| 25.1 | p = 2, e = 1; ℓ = 3, t = 0 | d = 3 ≥ 2; at ℓ⁰ = 1 every group is 0, but a datum and a travel are still required | as stated | none |
| proper-excision addition | nodal cubic, n invertible; X = 𝔸¹, X′ = Z = {0}, n = 2 | coker((a, b) ↦ (a − b, a − b)) = ℤ/n; at x̄ = 1: K_x̄ = ℤ/2, against 0 | both Checks true | none |
| approximation addition | ℤ[X]/(X² − 7), p = 14 and p = 2 | 14 = X·2X − 2(X² − 7), so h = 1; modulo 7, H + J = (X), and 2^h ∉ (X) | Checks true | none |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (iv), 19.2, 22.2, 22.4 | RankGapsOnThickCrosses Conventions (iii) | yes, at its open head | yes | (EB): integral direct images, base change, universal homeomorphisms |
| Conventions (iv), 19.2, 22.2 | SchemeAndStackFoundations §2.11 | yes, main | yes | `finite_pushforward_exact`, base change of integral pushforward |
| 17.5, 19.2, Scope | SchemeAndStackFoundations §4.13 | yes, main | yes | regular finite normalisation of an integral curve |
| 17.4, 18.2 | EtaleCohomologyFoundations §F.2.8 (Layer EC.4) | layer yes; unit planned | the plan's unit states it | C01 |
| 21.1, 21.2, 22.4 | SchemeAndStackFoundations §5.14 (Layer 5) | layer yes; unit planned | the plan's unit states it | no dilatation stated on main (grep); N01 |
| 22.4 | AdicEtaleGeometry §A1.17 (Layer A1) | layer yes; unit planned | the plan's unit states it | rests on §A1.0.4, heading present |
| 22.4 | AdicEtaleGeometry §A1.0.4 | yes, main | yes | approximate solutions over henselian pairs |
| 22.1, 22.4 | PurityForFlatCohomology §0.2 | yes, main | yes | étale excision when Z ×_X X′ → Z is an isomorphism |
| 22.4 | AdicSpacesPartIII §R2.1 | yes, main | yes | the local flatness criterion, its noetherian case |
| 19.2, 22.1–22.4 | EtaleCohomologyFoundations §0.7 | yes, main | yes | supports and localisation |
| Scope | DivisorClassesOnSurfacesOverFiniteFields §5(b) | no (board triage only) | not a supplier | provenance of the class (R₀), carried as filed |

The other cited sections (EtaleCohomologyFoundations §§F.0.2, F.0.4, F.2.1, F.2.3 and F.3; EtaleDualityAndPerverseSheaves §4.1; LefschetzPencilsAndVanishingCycles §2.5; AlgebraicModuliForArithmeticGeometryPartII §0.1; SchemeAndStackFoundations §§0.12–0.14 and 2.2; TwistedBundlesAndHermitianPencils §§1.1, 4.3, 4.4, 4.5 and its Conventions (i)–(iii), (v) and (vi)) resolve in the section check. I opened the headings of TwistedBundlesAndHermitianPencils at its head: (ii) defines curves and vanishing on curves, (iii) root data, (v) carries the sign Check of the Kummer class, (vi) is the formal statements, and §4.5 is the exclusion statement. All match their uses here.

### Library names opened at the pins

Mathlib:
- `CategoryTheory.Sheaf.H`: CategoryTheory/Sites/SheafCohomology/Basic.lean.
- `Scheme.smallEtaleTopology`: AlgebraicGeometry/Sites/Etale.lean.
- `Algebra.IsSmoothAt.of_formallySmooth_fiber`: RingTheory/Smooth/Fiber.lean.
- `UniversallyInjective`, `UniversallyClosed`, `IsAffineHom` and `SmoothOfRelativeDimension`: their AlgebraicGeometry/Morphisms modules.

Tau Ceti:
- `smallEtaleExtensionByZero`: AlgebraicGeometry/Sites/Etale/ExtensionByZero.lean.
- `totalSpace`: AlgebraicGeometry/VectorBundle/Geometric/Basic.lean.
- `affineBlowup`: AlgebraicGeometry/Blowup and RingTheory/Ideal/AffineBlowup.
- `InvertibleSheaf` and `IsAmple`: the line-bundle modules.

No name the README cites is missing at the pins. There is no `Suggested.lean` at this stage, so the one-tactic probe and the `#check` pass are for the package. Elaboration: not available (this lane does not elaborate).

### Duplication and overlap

- **Dilatations.** No roadmap on main or at an open head states dilatations of a section by a section on the base. The grep for "dilatation" and "Néron blowup" finds only quasiconformal dilatations, and one Needs clause of NeronModelsAndSemistableAbelianVarieties that sends "dilatations and blow-ups" to SchemeAndStackFoundations §§4.11–4.13. Those sections are modifications and contain no dilatation, so the addition duplicates nothing. The local form uses Tau Ceti's `Ideal.affineBlowup` and PerfectoidQuotientsPartII §Q7.5, as cited.
- **Proper excision.** CrystallineCohomologyPartII §1.4 is excision for Witt-vector cohomology, a different object. ArcTopologyAndDescent §§1.3–1.4 is the subject of the question above.

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, ResolutionInPositiveCharacteristic, MinimalModelProgramDictionary, LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheavesPartII, CrystallineCohomologyPartII, DeligneWeightsAndPurityPartII. Shared objects and their owners:
- pairs, curve-zero classes and the exclusion statement: TwistedBundlesAndHermitianPencils §§4.3–4.5 (the proof of the exclusion statement is planned for Part V);
- flags and panels: RankGapsOnThickCrosses §§1.1–1.2;
- homotopy invariance: LefschetzPencilsAndVanishingCycles §2.5.

None of these is owned here. The other roadmaps share no object with this one.

### Downstream use

- **Geometric deformation statement (25.1)**, consumed by the planned Part V for the exclusion statement of TwistedBundlesAndHermitianPencils §4.5. 7 clauses:
  - Y smooth projective integral surface → Mathlib carriers;
  - the positioned sheet U, isomorphic over an open of Y → Part II §2.2(d) (frozen id);
  - the projected sheet A and ν, finite, an isomorphism near the corners → Part II §2.3;
  - the endpoint S with its lattice → Part II §4.3;
  - the pencil M with docks → Part II §3.2(d) and 23.1(a);
  - R and κ before t → 23.3–23.4, using 22.4 and the §A1.17 addition;
  - sufficiency at every ℓ^t → 24.2, 18.1 and 23.3.
- **Descent (18.1–18.2).** 5 clauses:
  - map of pairs → TwistedBundlesAndHermitianPencils §4.3;
  - curve-zero → its §4.4;
  - boundary H¹ onto → 17.4(b);
  - absolute vanishing on f⁻¹Z → 17.5 and §F.2.8;
  - correction → the long exact sequence of §4.3.
- **Extension (19.1–19.2).** 6 clauses:
  - marked cover → 17.1;
  - affine fibre → 17.3 and EtaleDualityAndPerverseSheaves §4.1;
  - lisse R^i over U → EtaleCohomologyFoundations §§F.2.1, F.2.3 and F.3;
  - constant on a finite étale cover → EtaleCohomologyFoundations §F.0.2 and SchemeAndStackFoundations §4.13;
  - germs → 17.6;
  - edge map → SchemeAndStackFoundations §2.2.

Filed text: 10 sections compared (§§17–26, with the Owned-elsewhere and Conventions paragraphs); departures: none. Statuses 18.1, 19.1, 21.2, 21.4, 22.2, 22.4, 23.2, 23.3 and 25.1 are as filed, and §26 is carried in Scope and ownership.

## Not verifiable

- Elaboration and the `Suggested.lean` checks: not available in this lane, and no Lean file exists at the design stage.
- TwistedBundlesAndHermitianPencilsPartII §§1.1, 1.2, 2.2, 2.3, 3.1, 3.2 and 4.3: that roadmap has no design, so its statements were checked only against its filed text and the alias table of its triage.
- OAI26lib was read as text and was not built. The declarations of TransportProof.lean, Tube.lean and Correction.lean were not opened. For 19.2 and the tube step of 22.4 I checked the routes as mathematics.

Automatic checks set aside as false positives: none. The 18 UNRESOLVED lines are real and belong to the settled F02.

Source independence: 20 passages compared with 2 sources (OAI26lib: the 15 sampled declarations; OAI26TCD: Proposition 8.3, Lemmas 8.5 and 9.1, Definitions 10.1–10.2 against the comparison items), none shared beyond standard terms; largest share OAI26lib, 30 of the 30 target Locator lines; contents compared with OAI26lib's folder structure and OAI26TCD sections 8–10: independent. The order Layer 1 before Layer 2 is not forced by dependency, but it follows no chapter order of either source.

Research link: The headline 25.1 is the geometric deformation input to the exclusion statement, through which the OpenAI formal development (OAI26lib, Main.lean, Bridge.lean, 2026) derives the Tate conjecture for divisors over finite fields (OAI26TCD). Dilatations relate to the Néron blowups of Mayeux–Richarz–Romagny (MRR20, 2023). Based on the README and the sources I read.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the tests of published and personal mathematics and of importance for OAI26lib, which carries every headline (`descend`, `lift`, `eventually_deep`, `travel`, `GeometricDeformation.move`) and the central notions (`Cover`, `Dilation`, `Sprout`, `Hull`, `Echo`, `DeformationData`). Field: algebraic geometry. No author name matches the board's author.

## Source issues

- none

## For the human reviewers

- Ordering: the 18 citations of TwistedBundlesAndHermitianPencilsPartII resolve to no roadmap. That package has only a triage, whose frozen alias table D2 they follow. Decide whether this design waits for Part II's design or proceeds against those ids.
- OAI26lib (Apache-2.0, per the filed licence field) was read as source text without a build. Its closed proofs, cited as "proved in the collection's Lean development", were not independently checked.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "026e1e529687cb98d64296d32921fee7d20c9e31", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartIII~2", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
