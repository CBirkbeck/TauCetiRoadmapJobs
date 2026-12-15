# Review of MeanCurvatureFlowDictionary (pull request #6329 at f2b6b71)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both remarks of the previous review are repaired (the curve-shortening Check of 1.1 now asks for regular curves, and the Lean docstring now gives the true reason for leaving out the shrinking-sphere headline), and the four headline statements, the fifteen sampled sections with their locators, the supplier citations and the Lean file hold as written. There are two small corrections (the description contradicts itself on whether the Varifolds revision must merge first; a Check of 6.4 fails in its boundary case) and no format notes, none blocking. For the human reviewers: the scope cites Varifolds §6.3b, which exists only in the open Varifolds revision, so the order of the two merges is theirs to settle.

## C01 — The description says both that the Varifolds revision must merge first and that nothing must

A reader of the description cannot tell whether this pull request may merge before the Varifolds revision, and the answer matters: the scope paragraph of the README (line 1269) cites "Varifolds §6.3b", a section that Varifolds on main does not have and that only the open revision #6212 adds. The description's prose says "The open pull requests that must merge first are in the merge order below, among them the revision of Varifolds whose §6.3b the README's scope cites", while its merge-order paragraph says "No open pull request must merge before this one".

One of the two sentences should go. If the revision is to merge first, the merge-order paragraph should name it; if this pull request may merge first, the scope sentence would read truthfully on main as, for instance, "of which the range 1 ≤ k ≤ N is that of Varifolds Layer 6", without the section number, until §6.3b is on main.

## C02 — The round-ball Check of 6.4 does not hold when the initial mean curvature already equals H_trig

In the third Check of 6.4 (line 1156) the ball of radius R "with (N − 1)/R ≤ γ and (N − 1)/R ≤ H_trig … shrinks until its mean curvature equals H_trig and is then discarded". If (N − 1)/R = H_trig, item 1 of the (α, δ, H)-flow asks for the discarding at time 0, and the definition above it asks for smooth pieces on intervals [tᵢ₋₁, tᵢ] with t₀ < t₁; there is then no first piece. The example is an (α, δ, H)-flow for (N − 1)/R < H_trig, which is also the case of Haslhofer–Kleiner (surgery) Remark 1.18. Writing "(N − 1)/R < H_trig" repairs the Check.

## Verified sound

| statement | instances tried | values computed (README / source or Lean) | result | change |
|---|---|---|---|---|
| Previous R01: 1.1 curve-shortening Check | constant family c(t,x) = p | Head: "A smooth family of regular curves c (nonvanishing velocity)…"; pin lemma `curveCurvatureVector_eq_zero_of_curveVelocity_eq_zero` exists | repaired | none |
| Previous C01: Lean docstring reason | pin search | Head: "The pinned Tau Ceti can express the varifolds… What neither library has is the theory of flows"; `IsIntegerRectifiable.toVarifold` exists | repaired | none |
| Conventions: domain flow | ρ = R² − 2nt − \|x\|² | ∂_tρ = −2n; \|∇ρ\| div(∇ρ/\|∇ρ\|) = 2\|x\|·(−n/\|x\|) = −2n; H = n/\|x\| > 0 | holds | none |
| Conventions: mean curvature sign | sphere of radius 2 | Pin: `immersionMeanCurvatureVector_two_smul_sphere` gives −ν/2 averaged; n times it is −(n/r)ν | holds | none |
| 1.2 rescaled flows | x = e^{τ/2}y(−e^{−τ}); x = e^{−τ/2}y(e^τ); √(−2nt)Sⁿ | speeds x^⊥/2 + H⃗ and H⃗ − x^⊥/2; radius e^{τ/2}√(2n e^{−τ}) = √(2n); LSS Def. 2.6, CDS §2.7 agree | holds | none |
| 1.2 dilation of measures; `parabolicRescale` Check | D₂ on H¹⌞S¹; Q = λ² | mass 2·2π = 4π; pin: g_Q(s) = Q·g(t₀ + s/Q) = λ²F*g; CHHW footnote 3 same formula | holds | none |
| 1.3 ancient, eternal, immortal | sphere continued by 0; zero family; static plane on ℝ | T_e = T, −∞, ∞; only the plane eternal; CHHW Def. 1.1, Cor. 4.5, Thm 6.5 use T_e = ∞ | holds | none |
| 1.4 entropy | S⁰ = {±1}; Lebesgue, n < N; S¹(√2), S²(2) | sup → 2, not attained; (4πt₀)^{(N−n)/2} → ∞; √(2π/e) ≈ 1.520, 4/e ≈ 1.472 (CMS2023 Rem. 1.9) | holds | none |
| 1.5 Gaussian area | plane; circle C_R; k = 0, m points; radial integral | 1; √π u e^{−u²/4}, max √(2π/e) at u = √2; ≤ m; ∫ρᵏ(ρ/2t₀)e^{−ρ²/4t₀}dρ = (4t₀)^{k/2}Γ(k/2+1) | holds | humans: Varifolds §6.3b |
| 2.1 shrinkers | sphere about c; translate by v; Clifford torus | (−n/r + (r+⟨c,ν⟩)/2)ν = 0 ⟺ c = 0, r² = 2n; H⃗ + (x+v)^⊥/2 = v^⊥/2; −x/2 + x/2 = 0 | holds | none |
| 2.2 shrinking sphere | r = √(2n(T−t)); n = 2, T−t = 2 | r′ = −n/r; radius √8; CM §0 radius √(−2nt) before (0.3) | holds | none |
| 2.3 / `isSelfShrinker_iff_of_range_subset_generalizedCylinder` | j = n; j < n; M = ∅; M with boundary | (1/2 − j/r²)y = 0, y ≠ 0 ⟺ r² = 2j; `[Nonempty M]` present; filter i ≤ j gives j+1 coordinates | holds | none |
| 2.3 / `entropy_generalizedCylinder` | j = n; centre (y₀, z₀) | j = n: both sides the same sphere; F_n = F_j(y₀,t₀)(S^j(r))·1 | holds | none |
| 2.4, 2.5 expanders, translators | sphere about c; grim reaper y = −log cos x | −n/r = (r+⟨c,ν⟩)/2 impossible; κ = sec²x/sec³x = cos x = ⟨e₂,ν⟩ | holds | none |
| 3.1 Brakke flows (headline 3) | static circle; plane vanishing at 0; sphere continued by 0; static disc | 0 ≤ −2π(t₂−t₁) false; 0 ≤ ∫_P f(·,0); ∫\|H\|²dμ = n²\|Sⁿ\|r^{n−2}, exponent (n−2)/2 > −1; σ = H¹⌞∂D ≠ 0 | holds | none |
| 3.2–3.4 support, regular points, convergence | P ∪ Q dropping Q at 0; multiplicity-2 plane; planes vanishing at 1/i | −∫_Q f ≤ 0; 2Hⁿ⌞P ≠ Hⁿ of an embedding; pointwise limit is P for t ≤ 0, White's a.e. variant not unique | holds | none |
| 3.5 tangent flows | P(x,t) = (a+λRx, b+λ²t) | D_(P(X₀),μ)∘P(x,t) = (μλR(x−x₀), μ²λ²(t−t₀)) = R∘D_(X₀,λμ) | holds | none |
| 4.1 / three entropy theorems (Lean) | n = 0; N = 0 < n; Λ = 0, ∞; n > N | F_(y,R²) ≥ (4πR²)^{−n/2}e^{−1/4}μ(B_R); ω₀ = 1; N = 0 < n: both sides force μ = 0; Λ = ∞: ∞ ≤ ∞ | holds | none |
| `entropy_affineSubspace` | n = 0 point; n = N | counting measure: sup e^{−d²/4t₀} = 1; Lebesgue: (4πt₀)^{−N/2}(4πt₀)^{N/2} = 1 | holds | none |
| 4.2 density | static plane; shrinking circle at (0,0); off-support bound | k e^{−d²/4r²}; (4πr²)^{−1/2}·2π√2r·e^{−1/2} = √(2π/e); ≤ Λπ^{−n/2}∫_{ε²/4r²}^∞ u^{n/2}e^{−u}du → 0 | holds | none |
| 4.3 unit-regular | v_n, n = 1, 2; general n | 2√π(n/2e)^{n/2}/Γ((n+1)/2): 1.520, 1.472; Wendel + Stirling give ≥ √2 e^{−1/(6n)} ≥ 1.197 | holds | none |
| 4.4 cyclic | triple junction; multiplicity-2 plane | three membership changes around a point impossible; odd set ∅ = ∂*∅; White §4.5 odd half-planes | holds | none |
| 5.1–5.2 classical and weak set flows | static sphere; Γ(0)×{0}; truncation at a; flows starting at a < 0 | √(1.21−2nt) = 1 at t = 0.21/(2n); track meets 𝒦 only inside Γ; restricted heat boundary shrinks | holds | none |
| 5.3 level set flow | point; Sⁿ(R); hyperplane | initial radius √(s²+2nt) ≠ \|p−c\|; √(\|q\|²+2nt) ≠ R off the shrinking sphere; 2nt < 2sd + d² for large s | holds | none |
| 5.4–5.5 outer flows, fattening | F″ = F; ball; cone λC = C | closure(int F) = F; 𝓕′(t) ∩ B_{r(t)} = ∅ by centred spheres; F_t(C) = √t F₁(C); inf ∅ = +∞ | holds | none |
| 6.1 two-convexity | ball; cylinder; B̄^{n−1}×ℝ²; n = 2 | 2 ≥ βn; 1 ≥ β(n−1); λ₁ = λ₂ = 0, H = n−2; Lean filter n ≤ i+2 picks last two of decreasing list | holds | none |
| 6.2 / ball theorem (Lean) | α = n, α > n, α = 0, α < 0 | inner ball centre (1−α/n)p fits iff α ≤ n; point (1−2ρ)p leaves for ρ > 1; {p}; ∅; outer ball has \|x\| ≥ 1 | holds | none |
| 6.2 / cylinder theorem (Lean) | ρ = α/(n−1); n = 2 | fits iff ρ ≤ 1; last two curvatures 0, 1: β(n−1) ≤ 1; Lean has real `↑n − 1`, n ≥ 2 so no division by 0 | holds | none |
| 6.3 necks and caps | shrinking cylinder; K♯ = K⁻ | r² = 1 − 2(N−2)t, H = (N−2)/s at τ = 0; convex set is not two disjoint closed pieces; HK Defs 2.2–2.4 agree | holds | none |
| 6.4 (α, δ, H)-flows | N = 3; ball with (N−1)/R = H_trig | ranges (0, N−2)×(0, 1/(N−2)) inside ball's α ≤ N−1, β ≤ 2/(N−1) iff N ≥ 3; equality case has t₀ = t₁ | boundary case fails | C02 |
| 6.5 weak flows | DH Example 3.21 dropping at H_th | \|H\| = H_th ≠ H_trig violates 3.17(ii); not > H_th violates (iv); README drops at H_trig | README's reading right | source issues |
| Scope sentence on Varifolds §6.3b | main; open Varifolds revision | main has no §6.3b; the revision has it, with "from Layer 6 on, 1 ≤ k ≤ N" | true only after that merge | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, conventions | RiemannianGeometry R5a, R5a.2 | yes (main) | yes: B, averaged H; tr B = −2ν on the unit 2-sphere | |
| 1.1 Check | CalibratedGeometry §5.3 | yes (main) | yes: special Lagrangians, phase and mean curvature | Check only |
| 1.2, 1.5 | Varifolds §3.1, §3.2 | yes (main) | yes: push-forward; ‖V_{x,λ}‖(A) = λ^{−k}‖V‖(x + λA) | |
| 1.4, 1.5 | Varifolds §2.3 | yes (main) | yes: ‖[Σ]‖ = Hᵏ⌞Σ | |
| 2.5 Check | RiemannianGeometry R4.9.6, R4.9.6b | yes (main) | yes: planar curve shortening, translator classification, grim reaper | Check only |
| 3.1 | Varifolds §1.3, §2.1, §2.2 | yes (main) | yes: weight; approximate tangent spaces; integral v(Γ, θ) | |
| 3.1 | Varifolds §4.3, §4.4 | yes (main) | yes: locally bounded first variation; H_V, σ_V, Riesz decomposition | |
| 3.4 | Varifolds §1.4 | yes (main) | yes: varifold convergence | |
| 4.4 | Varifolds §2.2 | yes (main) | yes | |
| 4.4 | GeometricMeasureTheory conventions 7–8, §5.3 | yes (main) | yes: perimeter in Ω, reduced boundary, De Giorgi | |
| 6.1 | RiemannianManifoldsWithConvexBoundary §1.4, §1.5, §2.1, §3.1 | yes (main) | yes: II, Weingarten map, averaged H, convexity predicates, regular domains | |
| 6.1 | RiemannianGeometry R5a | yes (main) | yes | |
| contracts | RiemannianManifoldsWithConvexBoundary §3.6 | yes (main) | yes: comparison with immersion geometry | |
| Scope | Varifolds §6.3b | only in the open Varifolds revision | yes there: Gaussian area for 1 ≤ k ≤ N | C01; not a `*Needs:*` citation |

- Source locators checked against the text: about 70, in 13 cached texts (CCMS2020, CCMS2021, CMS2023, Colding–Minicozzi, CHHW, LSS, ADS, CDS, both Hershkovits–White papers, both sources of Layer 6 read here, Lahiri, White, Ilmanen's lectures), covering every locator of the fifteen seeded sections. None is wrong; the README flags none as unverified.
- Library declarations opened at the pins: 22, among them `TauCeti.immersionMeanCurvatureVector`, `TauCeti.immersionPrincipalCurvatures` (`Immersion/MeanCurvature.lean`), `TauCeti.immersionSecondFundamentalFormAt`, `TauCeti.orthogonalNormalSpace`, `TauCeti.boundaryPrincipalCurvatures`, `TauCeti.boundaryMeanCurvature` (`Boundary/Weingarten/Basic.lean`), the two closed-ball lemmas, `TauCeti.inwardUnitNormal`, `TauCeti.IsLocalRiemannianIsometry` (smoothness is a field), `TauCeti.Manifold.parabolicRescale`, `TauCeti.heatKernel`, `Euclidean.weight`.
- Cross-roadmap citations resolved: 26 sections on main, all present and stating what is used; one (Varifolds §6.3b) present only in the open Varifolds revision.
- Duplication: neither pin has a mean curvature flow, Brakke flow, self-shrinker, entropy, level set flow or mean-convexity declaration; on main, Varifolds, SingularRicciFlows and HamiltonJacobiAndConservationLaws name these subjects only as outside their scope or as consumers.
- Dependency check: `depcheck: 26 roadmaps, 113 edges, 0 problem(s)`, no UPWARD or CYCLE line. The automatic checks all passed; nothing changed outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives eight `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `norm_num`): none of the eight theorems closes. The fifteen elaborated types were compared with the README; every hypothesis is in its own signature.
- Downstream use: generic low-entropy flows (CCMS2021 §1.3, pp. 4–5), 8 clauses: closed embedded M → Mathlib `Manifold.IsSmoothEmbedding` + Varifolds §2.3; λ(M) ≤ Λ → 1.4; 𝒮*_n(Λ), 𝒮^gen → 2.1, 2.3; regular minimal cones → 2.4 cones with H⃗ = 0 (1.1) and 1.4; flows from M′ → 3.1, 4.3, 4.4; sing = sing_gen → 3.3, 3.6; non-fattening → 5.3, 5.5; small graphs → conventions' closeness.
- Downstream use: Haslhofer–Kleiner (surgery) Theorem 1.21, 5 clauses: (α, β, γ) and controlled initial condition → 6.4; δ, μ, C_ℓ, δ′, Γ → 6.3; H → 6.4; (α, δ, H)-flow → 6.4 on 6.1–6.3; domain flows → conventions. Summary statement 3, 6 clauses: integral Brakke flow → 3.1; continued by 0 → 3.1 Check; singular → 3.3; spherical → 3.6 on 3.4–3.5; unit-regular → 4.3 on 4.2; cyclic → 4.4. Not statable in Lean at the pins, as the docstring says.

Overlap check: read Varifolds (main and both open revisions), MinimalSurfaces (main and the open revision), SingularRicciFlows (main) and Poincare3D (open). Shared: the Gaussian area of a measure, stated here (1.5, every k ≥ 0) and as Varifolds §6.3b in the open Varifolds revision (1 ≤ k ≤ N; definition, scaling, radial form, area-ratio bound, plane and circle Checks). The head's scope now names §6.3b as that case and keeps 1.5 as the variant with k = 0. A revision of a roadmap on main is not a supplier, so 1.5 keeps its statement; the earlier settlement stands and the matter is with the human reviewers. Nothing else is shared.

Source independence: 24 passages compared with 11 sources; the longest shared run is 7 words, in definition clauses (the standard cap of Haslhofer–Kleiner (surgery) Definition 2.2). The itemised definitions of 6.3–6.5 keep the sources' item order with re-worded clauses. Largest share: Daniels-Holgate, about 20 of about 150 locators, then CCMS2020 with 19. Contents compared with CCMS2020 §2.1–§2.9 and Daniels-Holgate §2–§3: independent (CCMS2020 runs set flows, Brakke flows, density, shrinkers, entropy; the layers put entropy and shrinkers first and set flows after Brakke flows; Layer 6 merges Haslhofer–Kleiner, Daniels-Holgate and Angenent–Daskalopoulos–Sesum).

Research link: Layers 1–4 are the vocabulary of the generic-flow theorems of Chodosh–Choi–Mantoulidis–Schulze (2024) and Chodosh–Mantoulidis–Schulze (2025); Layer 5 that of Hershkovits–White (2020) and Chodosh–Daniels-Holgate–Schulze (2024); Layer 6 that of Haslhofer–Kleiner (2017) and Daniels-Holgate (2022). Rests on the README's Downstream consumers and the sources read.

## Not verifiable

- Ilmanen's memoir (Mem. AMS 1994): paywalled and recorded as uncertified; cited for attribution only (CHHW §2 points to its Definitions 6.2–6.3) and not opened.
- Andrews, Lee–Zhu and Haslhofer–Kleiner (mean convex): outside the seeded sections and not re-opened in this round; the previous round read them.

## Source issues

- **Misprint** in CDS2023 at §2.4, p. 8: the source says the scales run over 0 < r ≤ √(T₀ − t₀) for t₀ > T₀; it should be √(t₀ − T₀); affects nothing.
- **Misprint** in CCMS2021 at §1.3, p. 5: the source says the generic shrinkers are indexed by j = 1, …, k; it should be j = 1, …, n; affects nothing.
- **Misprint** in HershkovitsWhite2020 at §2, before display (2), p. 3: the source says U′ is the complement of U, an open set, while level set flows start from closed sets; it should be the closure of the complement; affects nothing.
- **Misprint** in HershkovitsWhiteAvoidance at Theorem 17(4): the source says, for a flow on [a, b], that M(0) is disjoint from Z(0); it should be M(a) and Z(a); affects nothing.
- **Misprint** in HershkovitsWhiteAvoidance at the proof of Proposition 21, p. 15: the source says Theorem 21 follows; it should be Proposition 21; affects nothing.
- **Misprint** in HershkovitsWhiteAvoidance at Theorem 22, p. 15: the source says U is an open subset of N × [0, t]; it should be N × [0, T]; affects nothing.
- **Misprint** in DanielsHolgate2022 at Definition 3.11(v), p. 14: the source says the necks are those of item (i), which is about smoothness; it should be item (ii), where the necks are chosen; affects nothing.
- **Misprint** in DanielsHolgate2022 at Definition 3.17(v), p. 15: the source says item (iv) of Definition 3.11 holds with the smaller δ̂, but that item is about dropping components; it should be item (4) of Definition 2.19; affects nothing.
- **Error** in DanielsHolgate2022 at Example 3.21, p. 16: the source says the shrinking sphere dropped once its mean curvature reaches H_th is a weak (α, δ, H)-flow; it should be dropped at H_trig, with |H| > H_th (Definition 3.17(ii), (iv)); affects a stated result.

## For the human reviewers

- The scope (README line 1269) cites Varifolds §6.3b, which only the open Varifolds revision #6212 defines; 1.5 here states the same Gaussian area for every k ≥ 0. Which merges first, and whether 1.5 then shrinks to a citation, is yours to decide.
- Two sources are preprints only: Lahiri (arXiv:1705.08789), cited for the list of equivalent formulations in 3.1, and Ilmanen's lectures (arXiv:2601.21952), cited for the subsolution form in 5.2–5.4. Every definition they support also has a refereed source.
