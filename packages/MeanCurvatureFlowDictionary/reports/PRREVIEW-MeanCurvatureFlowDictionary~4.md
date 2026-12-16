# Review of MeanCurvatureFlowDictionary (pull request #6329 at 77f6fb6)

**Verdict:** accepted

**Summary.** Accepted: no finding. The four new sections (maximal flows 1.6, the stability operator 2.6, smoothly immersed Brakke flows 3.7, the arrival time 5.6), the new notions of limit flows and locally smooth convergence, and the rewriting of 1.5 as an extension of Varifolds §6.3b all hold as written, with their locators and supplier sections checked. There are three small corrections (the description still describes the earlier head; one clause of 5.6 is attributed to places in Lee–Zhu that do not state it; 1.4 and 4.1 use the area measure of Varifolds §3.2a without its hypothesis that the manifold has no boundary) and two format notes, none blocking. Nothing new is left for a human to decide beyond the two preprint-only sources.

## C01 — The description describes the earlier head: the Varifolds paragraph, the list of suppliers and the list of contents no longer match

A reader of the description is told that the README avoids Varifolds §6.3b and that five roadmaps are consumed; the head does the opposite of the first and consumes six. Three passages are affected.

The description says "The README's scope cites Varifolds Layer 6 as it is on main, not §6.3b", and that after both merge "the case 1 ≤ k ≤ N is stated in both roadmaps". At this head 1.5 (lines 272–290), the conventions (line 93), 4.1, 4.2 and the scope (lines 1489–1490) cite Varifolds §6.3b, which is on main, and 1.5 states only the extension to k = 0 and k > N. Text that would be right: "Varifolds §6.3b, on main, states the Gaussian area for 1 ≤ k ≤ N; 1.5 cites it and extends the definition and its statements to k = 0, which the entropy of S⁰ needs, and to k > N. Varifolds §3.2a supplies the area measure of an immersion, through which the entropy and area ratios of immersions, maximal flows and smoothly immersed Brakke flows are read."

The sentences "It consumes Varifolds, RiemannianGeometry, RiemannianManifoldsWithConvexBoundary, GeometricMeasureTheory and CalibratedGeometry" and the Dependencies paragraph leave out GeometricCurrents, whose G4e and G4f the head cites in 4.4 and lists under the supplier contracts (lines 1612–1616); it is on main, so the conclusion that nothing must merge first stands. Add it to both lists.

The list of what the roadmap builds leaves out what this head added: maximal flows (1.6), the stability operator of a shrinker (2.6), limit flows and locally smooth convergence (3.4, 3.5), smoothly immersed Brakke flows (3.7) and the arrival time (5.6). Name them in the paragraph that opens "This roadmap builds".

## C02 — In 5.6, "u is smooth with H = 1/|∇u| on the regular set" is not in the places of Lee–Zhu cited for it

A reader who opens the locator to find the regularity statement finds something weaker. In the text read (arXiv v2), §1 says that the level sets of a solution of the arrival time equation move by mean curvature and that the equation has a unique C^(1,1) solution on a smooth compact mean-convex domain; §2.1 obtains u by separation of variables from the level set equation; Theorem 2.2 has two items, the unique C^(1,1) viscosity solution and non-fattening with each level set the boundary of a compact mean-convex set. None of them says that u is smooth on the regular set. The sentence is among the theorems not stated here, so no target changes.

The smallest change, in lines 1120–1123: keep the locator for the first two clauses, and either give the third its own source (Colding–Minicozzi's papers on the arrival time, which Lee–Zhu cite for the regularity) or reduce it to what the cited equation gives, namely that H = 1/|∇u| wherever u is C² with ∇u ≠ 0, since H = −div(∇u/|∇u|).

## C03 — 1.4 and 4.1 read immersions through the area measure of Varifolds §3.2a without its hypothesis that the manifold has no boundary

1.4 (line 241) defines λ(f) "for an immersion f of an n-manifold into ℝ^N" as the entropy of A_f, and 4.1 (line 843) does the same for the area ratios of "a smooth family of immersions F_t". Varifolds §3.2a defines A_f for a C¹ immersion of a manifold without boundary, and 1.1 allows flows of manifolds with boundary, so for those the measure these two sentences use is not supplied. 1.6 and 3.7 already say "without boundary". The two readings a reader could supply agree (the boundary has measure zero), so no value changes: add "without boundary" in both sentences, or say that A_f is taken on the interior M°.

## N01 — Two sections use a section their *Needs:* line does not list

4.4 states White's form of cyclicity in the terms of GeometricCurrents G4e and G4f (lines 931–935); the layer's Dependencies list them and the *Needs:* line of 4.4 (line 937) does not. 5.6 describes Lee–Zhu's domains as weakly mean convex "(6.1)", a forward reference its *Needs:* line omits. Each would be listed as used by the recorded form, or the commentary, only.

## N02 — A docstring of `Suggested.lean` still attributes the area-ratio bound to 1.5

The docstring of `entropy_le_div_of_measure_ball_le` says "with the area-ratio bound of 1.5"; in the README the bound is now that of Varifolds §6.3b, with 1.5 for n = 0 and n > N (4.1, lines 850–852).

## Previous findings

The previous review, of `41616f9`, had no findings, no small corrections and no format notes; nothing was carried. Its one question for the human reviewers (the Gaussian area stated both here and in the Varifolds revision) is settled at this head: Varifolds §6.3b is on main and 1.5 cites it.

## Verified sound

| statement | instances tried | values computed (README / source, supplier or Lean) | result | change |
|---|---|---|---|---|
| 1.1 flows of immersions | Sⁿ, n = 2, R = 1; grim reaper; constant curve | ∂_tF = −(n/r)p = H⃗; extinct at 1/4 (averaged: 1/2); normal speed cos x = curvature; constant family fails immersion | holds | none |
| 1.2 similarities, rescaled flows | D_2 on S¹; √(−2nt)Sⁿ | mass 2·2π = 4π; rescaled radius e^{τ/2}√(2ne^{−τ}) = √(2n) / LSS Defs 2.5, 2.6 | holds | none |
| 1.3 ancient, eternal, immortal | sphere continued by 0 on ℝ; zero family; static plane | T_e = T, −∞, ∞; only the plane eternal / CHHW Def. 1.1, Cor. 4.5, Thm 6.5 | holds | none |
| 1.4 entropy | S⁰ (n = 0); S¹(√2), S²(2); f(z) = z² | sup → 2, never attained; √(2π/e) ≈ 1.520, 4/e ≈ 1.472; A_f = 2H¹⌞S¹ so λ(f) = 2λ(S¹) by homogeneity | holds | C03 |
| 1.5 extension to k = 0, k > N | radial integral; scaling; k > N | ∫ρᵏ(ρ/2t₀)e^{−ρ²/4t₀}dρ = (4t₀)^{k/2}Γ(k/2+1) ⇒ Λ/ω_k; μ_(x,r)(A) = r⁻ᵏμ(x+rA) = D_(X₀,1/r) | holds; 1 ≤ k ≤ N is Varifolds §6.3b | none |
| 1.6 maximal flows | sphere on [0, R²/2n); plane on [0, ∞), [0, 1) | extension F′: area on C positive at T, ≤ \|Sⁿ\|(R²−2ns)^{n/2} → 0, contradiction; T = ∞ maximal; restriction extended by the plane | holds / LSS Cor. 1.3, HK Prop. 3.8 proof | none |
| 2.1 translates of shrinkers | Σ + v; sphere about c ≠ 0 | H⃗ + (x+v)^⊥/2 = v^⊥/2; x^⊥ = (r + ⟨c,ν⟩)ν forces c = 0, r² = 2n | holds | none |
| 2.2 shrinking sphere | r = √(2n(T−t)); n = 2, T − t = 2 | r′ = −n/r; radius √8 / CM §0, radius √(−2nt) | holds | none |
| 2.3 headline 2 (Lean, two theorems) | S^j(r) × ℝ^{n−j}; M = ∅ | (1/2 − j/r²)y = 0 ⟺ r² = 2j; `[Nonempty M]` present; Euclidean factor integrates to 1 | holds | none |
| 2.6 stability operator | Sⁿ(√(2n)); hyperplane; C_j | \|A\|² = 1/2, L = Δ + 1; H_ν = √(2n)/2 = ⟨f,ν⟩/2; Δ⟨v,ν⟩ = −½⟨v,ν⟩ ⇒ L = ½; C_j: H_ν = √(j/2) / CM (3.7), (4.13), (5.1), Thm 5.2, Lemma 4.23 proof | holds | none |
| 3.1 Brakke flows, headline 3 | sphere continued by 0; static disc | \|H\|²μ_t = n²\|Sⁿ\|r^{n−2}, exponent (n−2)/2 > −1; σ_V = H¹⌞∂D ≠ 0; sphere √(R²−4t) meets ∂D at (R²−1)/4 | holds | none |
| 3.3 regular, singular points | extinction point; plane of multiplicity 2 | fixed Σ: nonempty after T or empty before; density 2 ≠ 1 / CMS2023 Defs 1.10–1.11 | holds | none |
| 3.4 convergence, locally smooth | planes x_N = 1/i; pairs ±1/i; plane vanishing at 1/i | Ψ = translation, Ψ − id = e_N/i; pair meets a normal line twice, a graph once; two limits under White's variant | holds | none |
| 3.5 tangent, limit, blowdown | sphere along (a, t_j); regular point | radius² = 2n(λ_j²(T−t_j) − s) → 2n(τ − s); special: τ ≥ 0; planes at distance lim λ_j dist / Lee–Zhu Def. 2.3, CHHW Def. 1.3 | holds | none |
| 3.6 cylindrical points | j = n − 1; sphere of multiplicity 2; shrinking neck | neck ↔ Lee–Zhu Def. 2.5 (k = 1); multiplicity 2 not cylindrical; CHHW Def. 1.16 uses solid cylinders | holds | none |
| 3.7 smoothly immersed flows | two planes; F = √(−2t)z²; Lagrangian pair in ℂ² | μ = Hⁿ⌞P₁ + Hⁿ⌞P₂, entropy 2; ∂_tF = −F/r² = H⃗, μ_t = 2H¹; ω((e^{iθ},0),(0,1)) = 0, intersection {0}×ℝ / LSS Def. A.1, Rem. 1.2, Thm 1.1 | holds | none |
| 4.1 headline 1 (Lean, four theorems) | n = 0; n > N; plane | F_(y,R²) ≥ (4πR²)^{−n/2}e^{−1/4}μ(B_R); ω₀ = 1; plane: e^{−d²/4t₀}, sup 1 | holds | C03, N02 |
| 4.2, 4.3 density, unit-regular | circle at (0,0); v_n | (4πr²)^{−1/2}·2π√2r·e^{−1/2} = √(2π/e); v_n ≥ √2e^{−1/(6n)} ≥ 1.197 | holds | none |
| 4.4 cyclic flows, White's form | G4e, G4f read | class mod 2 fixed by the odd set; F_K^(2,loc) defined for locally integral flat chains | consistent with GeometricCurrents | N01 |
| 5.1 classical flows | flat disc; sphere on [a, T] | heat boundary D×{a} ∪ ∂D×[a,b]; slice at T a point / CCMS2020 §2.2 | holds | none |
| 5.6 arrival time | K ⊆ B̄_R; ball; point; λK | sphere of initial radius √(\|x\|²+2nt) > R has radius \|x\| at t; ∇u = −x/n, \|∇u\|div(∇u/\|∇u\|) = (\|x\|/n)(−n/\|x\|) = −1; ρ = u − t gives ∂_tρ = −1 | holds | C02, N01 |
| 6.2 headline 4 (Lean, two theorems) | α = n, α > n, α ≤ 0; cylinder | inner ball radius α/n fits iff α ≤ n; α ≤ 0: point or ∅; cylinder H = n − 1, β ≤ 1/(n−1); Lean `α ≤ ↑n − 1` real | holds / HK Def. 1.1 | none |
| 6.3 caps, necks, replacement | cylinder, Ψ = id; K♯ = K⁻ | δ-neck of radius 1 for every δ; item 4 forces two disjoint closed pieces, K⁻ ∩ B convex / HK Conv. 1.2, 2.1, Defs 2.2–2.4 | holds | none |
| 6.4 (α, δ, H)-flows | ball of radius R, N ≥ 3 | α < N−2 < N−1; β < 1/(N−2) ≤ 2/(N−1) iff N ≥ 3; t₁ > 0 iff (N−1)/R < H_trig / HK Defs 1.3, 1.15, 1.17, Rem. 1.18 | holds | none |
| 6.5 weak (α, δ, H)-flows | sphere dropped at H_trig; item 3 second alternative | \|H\| = H_trig > H_th satisfies items 2, 4; DH 3.11(iii) allows 𝓜ⁱ ∩ ∂Ω_j = ∅, 𝓜ⁱ ∩ Ω_j ≠ ∅; Rem. 3.13 gives C^⌊1/δ⌋ | README's reading right | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.5, 4.1, 4.2 | Varifolds §6.3b | yes (main) | yes: F for a Borel measure, 1 ≤ k ≤ N (Layer 6), scaling, radial form with no finiteness, bound Λ/ω_k, plane and circle Checks | |
| 1.4, 1.6, 3.7, 4.1 | Varifolds §3.2a | yes (main) | yes: A_f = f_*vol_f, A_(f∘φ) = A_f, A_f = Hᵏ⌞f(Σ) for embeddings, V_f = f_#[Σ] for proper f, doubly covered circle | Σ without boundary there (C03) |
| 1.4 | Varifolds §2.3 | yes (main) | yes: weight Hᵏ⌞Σ | |
| 1.2, 3.7 | Varifolds §3.1, §3.2 | yes (main) | yes: push-forward, integral varifolds go to integral varifolds; ‖V_(x,λ)‖(A) = λ⁻ᵏ‖V‖(x+λA) | |
| 3.1, 4.4 | Varifolds §1.3, §2.1, §2.2, §4.3, §4.4 | yes (main) | yes | |
| 3.4 | Varifolds §1.4 | yes (main) | yes | |
| 4.4 | GeometricCurrents G4e, G4f | yes (main) | yes: F_K^(p,loc), class mod 2 determined by the odd set, local representatives | not in the *Needs:* line (N01) |
| 4.4 | GeometricMeasureTheory conventions 7–8, §5.3 | yes (main) | yes | |
| 1.1, 6.1 | RiemannianGeometry R5a, R5a.2 | yes (main) | yes | |
| 2.5 Check | RiemannianGeometry R4.9.6, R4.9.6b | yes (main) | yes | Check only |
| 1.1 Check | CalibratedGeometry §5.3 | yes (main) | yes | Check only |
| 6.1, contracts | RiemannianManifoldsWithConvexBoundary §1.4, §1.5, §2.1, §3.1, §3.6 | yes (main) | yes | |

- Source locators checked against the text this round: 46, in 9 cached texts: all of the new sections (LSS Thm 1.1, Rem. 1.2, Cor. 1.3, Def. A.1; CM (0.5), (0.6), (2.1), Lemma 2.2, (3.7), (4.13), Thm 4.14, (5.1), Thm 5.2, Lemma 4.23; Lee–Zhu §1, §2.1, Thm 2.2, Defs 2.3, 2.5; CHHW Def. 1.16; DH Def. 3.11, Rem. 3.13; HK Prop. 3.8) and the locators of the fifteen seeded sections (HK Defs 1.1, 1.3, 1.15, 1.17, Rems 1.4, 1.18, Convs 1.2, 2.1, Defs 2.2–2.4; DH Defs 2.15, 2.16, 3.3, 3.6, 3.10, 3.17, Exs 3.20, 3.21, Rem. 3.2; CHHW Defs 1.1, 1.3, 1.4; CMS2023 Defs 1.6, 1.8, 1.10, 1.11; Hershkovits–White (avoidance) Defs 1, 2, 20, Thms 17, 19, 22, Prop. 21). One supports less than is attributed to it (C02). The README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.Manifold.laplaceBeltrami` (`Geometry/Manifold/Riemannian/Laplacian.lean`, divergence of the gradient), `TauCeti.Manifold.mgradient` (`Gradient/Basic.lean`), `TauCeti.immersionSecondFundamentalFormNormSq` (`Immersion/SecondFundamentalForm/Norm.lean`, Hilbert–Schmidt), `TauCeti.Manifold.curveCurvatureVector` and its vanishing lemma, `TauCeti.Manifold.parabolicRescale`, `TauCeti.imInnerSymplecticForm`, `IsLagrangianMap`, `TauCeti.heatKernel`; Mathlib `IsIntegralCurve`.
- Cross-roadmap citations resolved on main: 27 sections of Varifolds, GeometricCurrents, GeometricMeasureTheory, RiemannianGeometry, RiemannianManifoldsWithConvexBoundary and CalibratedGeometry; none missing. The branch predates the Varifolds sections §3.2a and §6.3b, which are on main.
- Duplication: no roadmap on main and none of the open pull requests whose folders were searched states a self-shrinker, Brakke flow, level set flow, drift Laplacian or arrival time; MinimalSurfaces §7.8 is the stability of minimal hypersurfaces, a different operator.
- Dependency check: `depcheck: 35 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. Nothing is changed outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives eight `sorry` warnings and nothing else. With each `sorry` replaced by `first | rfl | simp | infer_instance | norm_num | positivity | trivial`, all eight fail: none is padding. `#check` of the declarations shows every hypothesis in its signature; no binder is lost. The Lean file is unchanged since the head the second review read.
- Downstream use: CCMS2021 Theorem 1.7, 9 clauses: closed embedded M → Mathlib `Manifold.IsSmoothEmbedding` + Varifolds §2.3; λ(M) ≤ Λ → 1.4; Λ ∈ (λ(Sⁿ), λ(Sⁿ⁻²)] → 1.4 with 1.5 for k = 0 (the three entropy clauses elaborate against `entropy` in a probe definition, with no extra hypothesis); regular minimal cones → MinimalSurfaces §7.8; 𝒮*_(n−1)(Λ) ⊆ 𝒮^gen_(n−1) → 2.1, 2.3; small C^∞ graphs → GeometricTopology §1.5; the flows from M′ → 3.1, 4.3, 4.4; generic singular points → 3.3, 3.6; non-fattening → 5.3, 5.5.
- Downstream use: Lee–Zhu Theorem 1.3, 5 clauses: bounded mean-convex domain → 6.1 (weakly mean convex) on the conventions' regular domains; arrival time function → 5.6 on 5.3; gradient flow line → Mathlib `IsIntegralCurve` with `gradient`; limit point → Mathlib cluster points; convergence of unit tangents → Mathlib `Filter.Tendsto`. Haslhofer–Kleiner (surgery) Theorem 1.21, 5 clauses: (α, β, γ) → 6.4; δ, μ, C_ℓ, δ′, Γ → 6.3; H → 6.4; (α, δ, H)-flow → 6.4 on 6.1–6.3; controlled initial condition → 6.4. Summary statement 3, 6 clauses: integral Brakke flow → 3.1; continued by 0 → 3.1 Check; singular → 3.3; spherical → 3.6, 3.5, 3.4; unit-regular → 4.3, 4.2; cyclic → 4.4. The module docstring's reason for not stating it (the flow theory of 3.1–3.6 and 4.2–4.4 is absent from both libraries) still holds at the pins.

Overlap check: read Varifolds, MinimalSurfaces and SingularRicciFlows (main), and searched the open pull requests' folders for the objects; shared: the Gaussian area of a measure, owned by Varifolds §6.3b for 1 ≤ k ≤ N and cited from there, with 1.5 owning only the dimensions k = 0 and k > N; nothing else shared.

Source independence: 9 passages compared with 6 sources (3.7 with LSS Def. A.1; 1.6 with LSS Cor. 1.3; the first Check of 2.6 with the proof of CM Lemma 4.23; 5.6 with Lee–Zhu §2.1; 3.6 with CHHW Def. 1.16; 6.5 with DH Def. 3.11 and Def. 3.17; 6.4 with HK Def. 1.3 and Def. 1.17), none shared beyond definition clauses of a dozen words that the mathematics forces (HK Def. 1.17(1)); largest share Daniels-Holgate, 23 of about 180 locators; contents compared with Daniels-Holgate §§2–6: independent (its definitions enter 6.1–6.5 only, and the layers are ordered by what the definitions need).

Research link: Layers 1–4 are the vocabulary of the generic-flow theorems of Chodosh–Choi–Mantoulidis–Schulze (2024) and Chodosh–Mantoulidis–Schulze (2025) and of Lotay–Schulze–Székelyhidi (2024); Layer 5 that of Hershkovits–White (2020) and Lee–Zhu (2026); Layer 6 that of Haslhofer–Kleiner (2017) and Daniels-Holgate (2022). Rests on the README's Downstream consumers and the sources read.

## Not verifiable

- Ilmanen's memoir (Mem. AMS 1994): paywalled, recorded as uncertified; cited for attribution only and not opened.
- Lee–Zhu footnote 3 (cited in 2.3): the extraction of that page is OCR and the footnote's text is not legible in it; the footnote mark after "Euclidean factor" is.

## Source issues

- **Misprint** in LeeZhu2024 at §2.1, before Definition 2.3, p. 5: the source says the generalized cylinders S^(n−k)(√(2(n−k))) × ℝᵏ run over k = 0, …, n; it should be k = 0, …, n − 1, since k = n gives radius 0; affects nothing.
- **Misprint** in DanielsHolgate2022 at Definition 3.17(v), p. 15: the source says item (iv) of Definition 3.11 holds with the smaller δ̂, but that item is about dropping components; it should be the cap-closeness item (4) of Definition 2.19; affects nothing.
- **Error** in DanielsHolgate2022 at Example 3.21, p. 16: the source says the shrinking sphere dropped once its mean curvature reaches H_th is a weak (α, δ, H)-flow; it should be dropped at H_trig, with |H| > H_th (Definition 3.17(ii), (iv)); affects a stated result.

## For the human reviewers

- Two sources are preprints only: Lahiri (arXiv:1705.08789), cited for the equivalent formulations in 3.1, and Ilmanen's lectures (arXiv:2601.21952), cited for the subsolution form in 5.2–5.4. Every definition they support also has a refereed source.
