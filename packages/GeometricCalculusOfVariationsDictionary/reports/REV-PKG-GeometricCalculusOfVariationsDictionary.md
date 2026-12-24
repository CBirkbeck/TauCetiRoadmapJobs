<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44761#issuecomment-8036204756 -->
Review (claude) of c791452

Verdict: accepted

**Source independence:** 16 passages compared with 8 sources, none shared beyond formulas and lists of hypotheses (longest common run eight symbols, the three conditions on W in 4.3 against Guaraco2018 Section 3.1); largest share DeLellisSpadaro2011, 23 of 111 locators in the layers; contents compared with DeLellisSpadaro2011 (its chapters 1–5: elementary theory, extrinsic theory, regularity, intrinsic theory, improved estimate): independent, Layers 1–2 draw on its Introduction and chapters 1, 2, 3 and 4 out of order and interleave four other sources.

**Research link:** the definitions are those in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026) and Bishop (2025) state their main theorems; rests on the README's Summary and Downstream consumers and on the sources read.

**Scope:** mainstream mathematics — headline statements are in De Lellis–Spadaro, Mem. Amer. Math. Soc. 211 (2011), Marques–Neves, Invent. Math. 209 (2017), and De Filippis–Mingione, Duke Math. J. 174 (2025); venue read in the text for the last (and for Bishop, Annals 202), the others read as arXiv versions, journals as filed.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis and no unsound dependency in the README, in `Suggested.lean` or in the two units it adds to GeometricCurrents. The fifteen sampled targets were read against their sources at the locators, every supplier citation was resolved at the supplier's current text, the Lean file elaborates with `sorry` as its only warning, and none of its eight theorems closes under a one-tactic probe. There are two small corrections (the push-forward cited in 1.8, and the relation of 2.3 to the source's definition) and three format notes, none blocking.

Source independence: 16 passages compared with 8 sources, none shared beyond formulas and lists of hypotheses (longest common run eight symbols, the three conditions on W in 4.3 against Guaraco2018 Section 3.1); largest share DeLellisSpadaro2011, 23 of 111 locators in the layers; contents compared with DeLellisSpadaro2011 (its chapters 1–5: elementary theory, extrinsic theory, regularity, intrinsic theory, improved estimate): independent, Layers 1–2 draw on its Introduction and chapters 1, 2, 3 and 4 out of order and interleave four other sources.

Research link: the definitions are those in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026) and Bishop (2025) state their main theorems; rests on the README's Summary and Downstream consumers and on the sources read.

Scope: mainstream mathematics — headline statements are in De Lellis–Spadaro, Mem. Amer. Math. Soc. 211 (2011), Marques–Neves, Invent. Math. 209 (2017), and De Filippis–Mingione, Duke Math. J. 174 (2025); venue read in the text for the last (and for Bishop, Annals 202), the others read as arXiv versions, journals as filed.

## C01 — In 1.8 the pieces `[[Ω]] ⌞ Ω_k` are not normal currents, and the Lipschitz push-forward of GeometricCurrents §G2 is stated for normal currents only

A reader of the `*Needs:*` line of 1.8 ("GeometricCurrents §G2 (integer-rectifiable currents, push-forward, mass)", line 439) would take the push-forwards in the displayed definition of `G_f` from §G2. GeometricCurrents §G2 extends push-forward "to locally Lipschitz maps on the support for normal currents" and, for integral currents, proves agreement with the tangential construction; the restriction of `[[Ω]]` to a measurable set Ω_k is neither normal nor integral, and the maps f_i^k are Lipschitz on Ω_k only. The module docstring of `Suggested.lean` says exactly this of the pinned library. Nothing stated is affected, because 1.8 goes on to give the action of `G_f` on a form as an integral ("that is, for a compactly supported smooth m-form ω …", lines 410–412), which defines the current without any push-forward.

The smallest change: say in 1.8 that the displayed integral is the definition and the push-forward notation abbreviates it, and let the `*Needs:*` parenthesis read "integer-rectifiable currents and mass".

## C02 — 2.3 cites De Lellis–Spadaro's definition for a definition that is not theirs, without saying how the two are related

The definition of 2.3 asks for minimality on every bounded Lipschitz Ω′ ⋐ Ω (the filed form), and its locator reads "DeLellisSpadaro2011, the definition after Definition 0.7" (line 642). That definition (DeLellisSpadaro2011 line 203) is for a bounded Lipschitz Ω and compares `Dir(f, Ω)` with `Dir(g, Ω)` over all g with the trace of f on ∂Ω. A reader will assume the two agree. One direction is the gluing argument the section already gives, with Ω in place of Ω″: a minimizer in the source's sense is one in the sense of 2.3. The converse (a map in W^(1,2)(Ω, A_Q) minimizing on every Ω′ ⋐ Ω minimizes among maps with its trace on ∂Ω) is true for Q = 1 by testing the weak equation against W^(1,2)_0, and for Q > 1 needs an interpolation near ∂Ω that the section does not state.

The smallest change: one sentence after the locator, "for bounded Lipschitz Ω a Dir-minimizer in the sense of DeLellisSpadaro2011 is one in this sense, by the gluing below; the converse is not used here".

## N01 — The `*Needs:*` line of 3.3 names the two added sections by their layer and titles

Line 821 cites "GeometricCurrents Layer G4 (the sections on constancy modulo p and on small fillings modulo p at the end of that layer)", while the text and the Dependencies paragraph cite §§G4l and G4m. On a copy with `GeometricCurrents §§G4e, G4f, G4h, G4l and G4m` the section check answers that §G4l and §G4m are not in the supplier's README, so the present form is the one that can be checked before the units are in GeometricCurrents; once they are, the line should carry the two ids.

## N02 — Two library names are written without their namespace or outside the supplier list

`Wkp0.extendByZeroₗᵢ` (2.3, line 648, and "From Tau Ceti") is `TauCeti.Wkp0.extendByZeroₗᵢ` at the pin. `Distribution.IsIntegerRectifiable`, used in 1.8, is neither on the `*Needs:*` line of 1.8 nor under "From Tau Ceti".

## N03 — The last Check of 7.1 says "a polygon" and computes a right-angled corner

The computation is for the square of the Examples. For a corner of any angle θ ≠ π the integrand is `(s² + t² − 2st cos θ)⁻¹ − (s + t)⁻²`, again positive and homogeneous of degree −2, so the statement for every polygon is true; a clause saying so would match the claim to the computation.

## Verified sound

**Elaboration.** `lake env lean` on `packages/GeometricCalculusOfVariationsDictionary/Suggested.lean` from the content repository: eight warnings, all "declaration uses `sorry`" (the eight theorems), no error. No `set_option`, no `lemma`, no sorried data: the ten definitions have real bodies.

**One-tactic probe.** On three copies with every `sorry` replaced by `simp`, by `rfl`, and by `exact?`: 8 of 8 theorems fail in each. No padding. The statement "ℱ̄ ≤ ℱ on W^(1,p) ∩ W^(1,q)" of the Summary and of 5.5's first Check is rightly absent: written against the file's definitions it is proved in three lines by the constant sequence (the scratch statement elaborated and closed with `iInf_le_of_le` three times and `simp`).

**Elaborated types against the README (18 declarations).** `exists_qLipschitz_extension`: `∃ C, ∀ n B f K, … ∃ g, EqOn g f B ∧ (∀ x y, G ≤ C·K·dist) ∧ (B.Nonempty → ∀ P M, …)`: C before n, as "the same for every n" in 1.3. `memQW1p_two_iff_sortedValues` and `qDirichletEnergy_eq_sum_of_sortedValues` carry `Bornology.IsBounded ↑U`. `integralFunctional_le_relaxedFunctional` carries `0 ≤ F`, measurability in x, continuity and convexity in z, with p and q free. `hasDerivAt_integral_comp_innerVariation` carries open Ω and D, compact `closure D ⊆ Ω`, `ContDiff ℝ 1 F`, `LipschitzOnWith K u Ω`, smooth ξ with `tsupport ξ ⊆ D`. No binder is lost.

**Headline theorems.** Stated: the isometry of A_Q(ℝ) (1.1), Lipschitz extension (1.3), Rademacher (1.6), the real-valued Sobolev criterion and energy (2.1), ℱ ≤ ℱ̄ for convex integrands (5.6), the first inner variation and the Alt–Caffarelli half-space (6.2). Named as not statable, with the carrier missing: the boundary double cover (3.3), the volume spectrum (3.5), the graph current (1.8). I checked the reasons at the pin: Tau Ceti has `Distribution.IsIntegerRectifiable` on Euclidean open sets (`TauCeti/Analysis/Distribution/Rectifiable/IntegerRectifiable.lean`), currents on a manifold with mass (`TauCeti/Geometry/Manifold/Current/`), `Distribution.lipschitzPushforward` for normal currents with compact support (`TauCeti/Analysis/Distribution/Flat/LipschitzPushforward.lean`), and nothing modulo p.

**Backticked names.** The 18 names the README gives as its own are the 18 declarations of the file. Library names opened at the pin: Tau Ceti `W1p`, `W1p.value`, `W1p.gradient` (`Analysis/Sobolev/W1p/Basic.lean`), `W1p.posPart`, `HasWeakFDerivOn`, `Wkp0`, `Wkp0.extendByZeroₗᵢ` (`Analysis/Sobolev/Wkp/Extension.lean`), `mapDirichletEnergyOn` (density half the squared Frobenius norm, `Geometry/Manifold/Riemannian/ParametricArea/Basic.lean`), `CountablyRectifiable`, `MeasureTheory.boundedLipschitzDist` (supremum over 1-Lipschitz f with |f| ≤ 1, as in 3.2), `TopCat.singularCup`, `riemannianVolume`; Mathlib `Sym.ofVector`, `List.Vector.ofFn`, `LipschitzOnWith.extend_real`, `LipschitzOnWith.ae_differentiableWithinAt` and `LipschitzWith.ae_differentiableAt` (`Analysis/Calculus/Rademacher.lean`), `MeasureTheory.Measure.euclideanHausdorffMeasure`, `MeasureTheory.Measure.toSphere`, `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`, `IsCoveringMap`, `Convex.toWeakSpace_closure`, `naturalParameterization`, `eVariationOn`. All exist.

**Sources: the sample.** All fifteen sampled targets were read at their locators; none was flagged unverified by the author.

- 1.3: DeLellisSpadaro2011 Proposition 0.4 (line 144), Section 1.1.1 (275), Proposition 1.6 with the constant 3(Q − 1) (440), Theorem 1.7 and (1.8) (495), Lemma 1.8 and the cone extension (1.10) (515–556); DeLellisSpadaro2015 Lemma 1.1 (a)–(b) (131). The README's remark that (1.10) serves for Q = 1 without Kirszbraun is right: the source's base case appeals to Kirszbraun, but for one sheet (1.6) never holds and (1.10) gives Lipschitz constant at most 3 Lip(h), independent of n.
- 1.5: Corollary 3.16, (3.41) and Remark 3.17 (2256–2265); DeLellisHirschMarcheseSpolaorStuvard2026 Section 3, property (iv) (538).
- 1.6: Definition 1.9 with its condition (ii), Remark 1.10 (629–640), Definition 2.6 (1075), Theorem 1.13 (780); DeLellisSpadaro2015 Lemma 1.1 (c); MinterWickramasekera2024 Remark (2) after Definition 1.3 (line 651).
- 1.7 and 1.10: MinterWickramasekera2024 Section 1.4, the graph `{(f_j(x), x)}`, v(g), Definitions 1.1–1.4 and Remark (1) (lines 505–666).
- 1.8: DeLellisSpadaro2015 Definitions 1.3, 1.6, 1.10, Proposition 1.4, Lemma 1.9, Corollary 1.11, Theorem 2.1 (172–318).
- 2.1: Definitions 0.5–0.7, (0.2), (0.3) (155–200), Propositions 4.1, 4.2, 4.4 (2741–2850), Corollary 2.7, Proposition 2.17. Proposition 4.4 gives Lip ≤ Cλ and measure ≤ C‖Df‖ᵖ/λᵖ; the README's form (Lip ≤ λ, a larger constant) follows by replacing λ with λ/C.
- 2.3: the definition after Definition 0.7 (203; see C02); DeLellisHirschMarcheseStuvard2022 Definition 6.2 (855); DeLellisHirschMarcheseSpolaorStuvard2026 Theorem 3.7 (544).
- 3.1: MarquesNeves2017 Section 3.7 (500); Zhou2020 Definition 1.10 (388).
- 4.1: MarquesNeves2017 Sections 2.1–2.5, Definitions 2.3, 2.4, 2.6 (190–298), fineness as the supremum over adjacent vertices (233); MarquesNeves2016 Definitions 3.1, 3.3–3.5 and the relative form after 3.1 (296–326); Zhou2020 Section 1.1 (268).
- 4.3: Guaraco2018 Section 3.1, assumptions A, B, C (340–362), Section 3.4 with σ = ∫√(W/2) (387–404).
- 4.4: MarquesNeves2017 Definition 2.6, Proposition 2.7; MarquesNeves2016 Theorem 3.8 (341); Zhou2020 Section 5, Definition 5.1 (1378–1394).
- 5.1, 5.2, 5.5: DeFilippisMingione2025 (1.10), (1.11)₂ with lower constant 1, Definitions 1–3, (1.14), the gap functional and (1.15) (128–192).

Beyond the sample: Theorem 3.15 for 2.4, (1.12)–(1.13) for 5.3 and 5.6, ChanFernandezRealFigalliSerra2026 (3.2)–(3.3) and Definition 3.1 for 6.2, Bishop2025 (1.1), Theorem 1.2, Definition 8 for 7.1, MarquesNeves2017 Sections 3.1 and Lemma 3.2 and DeLellisHirschMarcheseSpolaorStuvard2026 Section 12.4 (2337–2345) for 3.3 and the added units.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 splitting of G by barycentres | T = [[0]] + [[2]], S = 2[[1]] | G² = 1 + 1 = 2; centred: [[−1]] + [[1]] against 2[[0]] gives 2, Q\|Δη\|² = 0 | holds | none |
| 1.1 isometry onto the cone (`qDist_eq_dist_sortedValues`) | Q = 0; Q = 2; A₃: 2[[0]] + [[1]], [[0]] + 2[[1]] | Q = 0: 0 = 0; crossing matching exceeds monotone by 2(b − a)(d − c) ≥ 0; sorted (0,0,1), (0,1,1): distance 1 | holds | none |
| 1.2 G_s and the identification | (S, ±1), S = [[a]] + [[−a]]; (Q[[P]], 1) against (S, −1) | G_s² = 2a² + 2a² + 0, so 2a; cross formula 0 + \|S ⊖ η\|² + Q\|P − η\|² = G(Q[[P]], S)² | consistent | none |
| 1.3 extension (`exists_qLipschitz_extension`) | B = ∅; K = 0; Q = 1 with f(k) = e₁ + … + e_k on {0, …, n} | B = ∅: sup clause switched off, needed since M = 0 holds for every P; K = 0: constant; componentwise McShane: slopes ±1 a.e., \|g′\| = √n, g(x) = \|x\|(1,…,1) unbounded for x < 0, sup_B \|f\| = √n | holds; Check true | none |
| 1.3 splitting threshold | source | 3(Q − 1) Lip(f) diam B as in Proposition 1.6 | agrees | none |
| 1.5 ball form of homogeneity | α = 0; α > 0 with u(0) = Q[[e]]; square root with r = 1/4 | α = 0: u(0) free, formula suffices; α > 0: formula holds off 0, u(0) = tᵅu(0) fails; (4\|z\|)^(1/2) √(z/(4\|z\|)) = √z | condition at 0 needed and stated | none |
| 1.6 uniqueness of the jet | {L₁h, L₂h} = {L₁′h, L₂′h} for all h | ∏(s − ⟨ζ, L_j h⟩) factors uniquely into linear forms, so the multisets of L_j agree | holds | none |
| 1.6 crossing map, square root | u = [[x]] + [[−x]]; Σ_(w²=z)[[w]] | G(u(x), 2[[Lx]])² = (1 − L)²x² + (1 + L)²x² = 2x²(1 + L²); G(u(h), 2[[0]]) = √2\|h\|^(1/2) | differentiable, not strongly; not differentiable | none |
| 1.6 Rademacher (`ae_isQStronglyDifferentiableAt`) | Q = 0, m = 0, Q = 1 | Q = 0 and m = 0: trivially true; Q = 1: Mathlib's Rademacher on the open Ω | holds | none |
| 1.7 graph varifold | crossing map; Lipschitz bound | multiplicity 2 only at one point, H¹-null; eigenvalues of DfᵀDf ≤ Lip², so J ≤ (1 + Lip²)^(m/2) | holds | none |
| 1.8 graph current | crossing map on [−1, 1] | boundary δ_(1,1) − δ_(−1,−1) + δ_(1,−1) − δ_(−1,1); mass 2 · 2√2 = 4√2 | Checks true | C01 |
| 1.10 generalised-C¹ | [[x]] + [[−x]]; [[0]] + [[\|x\|]]; [[√\|x\|]] + [[−√\|x\|]] | four half-lines, transversal: 0 ∈ C_f; slopes {0, 1} for h > 0 and {0, −1} for h < 0: not differentiable in 1.6; curves (±t, ±t²) all tangent to one line: 0 ∉ C_f, sheets not differentiable | Checks true | none |
| 2.1 Sobolev class, real values (`memQW1p_two_iff_sortedValues`) | Q = 0; U of infinite measure; m = 0 | Q = 0: both sides true; infinite measure, Q ≥ 1: left side false (G(u, Q[[e]]) ≥ √Q/2 on {\|u\| ≤ √Q/2}, of infinite measure) while a_i = 0 satisfies the right: boundedness needed, and present | holds | none |
| 2.1 energy (`qDirichletEnergy_eq_sum_of_sortedValues`) | crossing map; square root; coinciding sheets | 4; \|D√z\|² = 2\|(√z)′\|² = 1/(2\|z\|), two sheets, ∫_(B₁)\|z\|⁻¹ = 2π; on {a_i = a_(i+1)}, ∇a_i = ∇a_(i+1) a.e., so a − ε∂_j a stays in the cone and the supremum over T reaches \|∂_j a\| | holds | none |
| 2.2 energy of special maps | (w, 1); ([[x]] + [[−x]], sign x) | Dir(w ⊖ η) + Q Dir(η) = Dir(w); 2 + 2 + 0 = 4 | holds | none |
| 2.3 equivalence with compactly supported competitors | glued map on Ω″ | G(v, T) − G(u, T) ∈ W^(1,2)_0(Ω′), zero extension, ∂Ω′ null; bounds ψ^v on Ω′, ψ^u outside | holds | C02 |
| 2.4 frequency | square root; zero map; scaling | D = 2πr, H = 4πr², I = 1/2; H ≡ 0, no frequency; ρ^(2−m)D(ρr), ρ^(1−m)H(ρr), I(ρr) | holds; alternative stated | none |
| 3.1 nonconcentration | Dirac family; circles of radius s ≤ 1 | sup = 1 for every r; arc in a ball of radius r at most 2πs ≤ 2πr (s ≤ r) or 2s·arcsin(r/s) ≤ πr | Checks true | none |
| 3.2 𝐅 on Dirac varifolds | d ≤ 2, d > 2 | f(a) − f(b) = d/2 + d/2 = d; 1 − (−1) = 2 | min(2, d) | none |
| 3.3 double cover | two fillings; small fillings; M two spheres | difference a mod-2 top cycle, 0 or [[M]]; two fillings of mass ≤ C·F differ by mass ≤ 2C·F < vol(M); flat norm of a top-dimensional chain is its mass, so the sheets are ≥ vol(M) − C·F apart; four cycles, four sheets | covering map as stated | none |
| 3.5 widths | scaling by c²; round sphere | masses × cⁿ, balls of radius r become radius r/c; slices of mass \|Sⁿ\|(1 − t²)^(n/2) ≤ \|Sⁿ\| | holds | none |
| 4.1 mass discontinuity of slices | s ≠ s′ | M = \|Sⁿ\|((1 − s²)^(n/2) + (1 − s′²)^(n/2)) → 2\|Sⁿ\| | Check true | none |
| 4.3 normalisation | W = (1 − u²)²/4; tanh profile | W″(±1) = 2, W″(0) = −1; σ_W = (4/3)/√2 = 2√2/3, Guaraco's √2/3; εu′²/2 = W/ε, ε²u″ = W′(u), ∫σ_W⁻¹√(2W)\|u′\| = 1 | multiplicity one | none |
| 4.4 critical set | bounded masses on compact M | limit has mass L | Check true | none |
| 5.2 growth | double phase; \|z\|ᵖ log(e + \|z\|); q → q′ | L = max(1, ‖a‖_∞); log(e + t) ≤ L(t^(q−p) + 1), unbounded ratio; H^(q/2) ≤ H^(p/2) + H^(q′/2) | Checks true | none |
| 5.3 ellipticity | \|z\|ᵖ; Marcellini | eigenvalues p\|z\|^(p−2) and p(p − 1)\|z\|^(p−2); along te₁ ratio of order t^(q−p), needs n ≥ 2 | Checks true | none |
| 5.5 relaxation | constant sequence; restriction to U′ | ℱ̄ ≤ ℱ on W^(1,p) ∩ W^(1,q); restrictions converge weakly | Checks true | none |
| 5.6 no negative gap (`integralFunctional_le_relaxedFunctional`) | p = 1, p = ∞; nonconvex F = 2z⁴ − 2z² + 1 | sublevel sets of g ↦ ∫F(x, g) convex and norm closed, hence weakly closed, for every p; discriminant 20ν − 4 ≤ 0 iff ν ≤ 1/5, F(2^(−1/2)) = 1/2 < 1 = F(0) | holds; convexity needed | none |
| 5.6 Maniá | u = x | 1/3 − 2/5 + 1/7 = 8/105 | Check true | none |
| 6.1 sign convention | E = ∫u′² | ∫u′(y)²(1 + tξ′) dy: +∫u′²ξ′ along u ∘ Ψ_t | as in Conventions | none |
| 6.2 first inner variation (`hasDerivAt_integral_comp_innerVariation`) | n = N = 1, F(p) = p², u = x²/2 | direct: ∫(2xξ + 2x²ξ′) = −2∫xξ; formula: ∫(2x²ξ′ − x²ξ′) = −2∫xξ | agree | none |
| 6.2 half-space (`altCaffarelli_halfSpace_stationary_iff`) | n = 1, u = λx⁺ | zero of Ψ_t at −tξ(0) + O(t²); Dirichlet part −λ²ξ(0), volume part +Q²ξ(0) | (Q² − λ²)ξ(0), zero iff λ = Q | none |
| 6.2 area integrand | F = √det(I + PᵀP) | ∂F = F P g⁻¹, F I − Pᵀ∂F = F(g − PᵀP)g⁻¹ = √det g · g⁻¹ | Check true | none |
| 7.1 circle | unit circle | 2[−½cot(θ/2) + 1/θ]₀^π = 2/π, E = 4 | Check true | N03 |
| G4l (added) constancy modulo p | oriented; Möbius band with p = 2, 3, 4 | c unique mod p; ∂T = −2[[c]]: ≡ 0 mod 2, not mod 3; 2T has multiplicity 2 ∈ (−2, 2], nonzero class with boundary −4[[c]] ≡ 0 mod 4 | statement and Checks consistent with §§G4e–G4f | none |
| G4m (added) small fillings modulo p | k = 0; S¹ with two points at distance d < 1 | M(A) < 1 forces A = 0, S = B, C = 2; fillings of length d and 2π − d, the second excluded once (C + 1)d < 2π | holds | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | HarmonicMapsDictionary §7.1 | open head | yes | E/±1, d = min(\|a − b\|, \|a + b\|), norm, sign cover |
| 1.7 | Varifolds §2.2 | main | yes | v(Γ, θ) |
| 1.7 | Varifolds §2.3 | main | yes | varifold of a C¹ submanifold |
| 1.7 | Varifolds §3.1 | main | yes | push-forward |
| 1.7 | GeometricMeasureTheory §2.2 | main | yes | graph area in every codimension, Lipschitz maps |
| 1.8 | GeometricCurrents §G2 | main | partly | integer rectifiability and mass yes; push-forward for normal currents only (C01) |
| 1.8 | GeometricCurrents §G6.1 | main | yes | associated varifold |
| 1.8 | GeometricMeasureTheory §2.2 | main | yes | graph Jacobian |
| 2.1 | PDE §1.1 | main | yes | `TauCeti.W1p`, weak derivatives |
| 2.1 | PDE §1.2 | main | yes | zero-boundary spaces |
| 2.1 | PDE §1.6 | main | yes | trace, kernel W^(1,p)_0 for p < ∞ |
| 2.3 | PDE §1.2 | main | yes | zero extension |
| 2.3 | PDE §1.6 | main | yes | kernel of the trace |
| 2.4 | PDE §1.6 | main | yes | trace on spheres |
| 3.1 | GeometricCurrents §G1 | main | yes | mass measure |
| 3.1 | GeometricCurrents §G4e | main | yes | mass measure modulo p |
| 3.2 | Varifolds §1.2 | main | yes | Grassmann bundle |
| 3.2 | Varifolds §1.3 | main | yes | varifolds, mass |
| 3.2 | Varifolds §1.4 | main | yes | convergence |
| 3.2 | Varifolds §2.2 | main | yes | multiplicity-one varifold |
| 3.2 | Varifolds §3.1 | main | yes | push-forward |
| 3.2 | Varifolds §5.2 | main | yes | M ⊆ ℝ^L |
| 3.2 | MathematicalStatisticsHigherOrderAndResampling §1.2 | main | yes | same supremum; min(a, 2) on Dirac masses |
| 3.2 | GeometricCurrents §G4c | main | yes | flat norm |
| 3.2 | GeometricCurrents §G4e | main | yes | flat norm modulo p |
| 3.2 | GeometricCurrents §G6.1 | main | yes | varifold of a current |
| 3.2 | GeometricCurrents §G6.7 | main | yes | varifold modulo p |
| 3.2 | GeometricMeasureTheory Layer 5 | main | yes | finite perimeter, reduced boundary |
| 3.2 | GeometricMeasureTheory §7.3 | main | yes | Riemannian reduced boundary |
| 3.3 | GeometricCurrents §G4e | main | yes | mass modulo 2 |
| 3.3 | GeometricCurrents §G4f | main | yes | class depends on the carrier only, M² = Hᵏ(Γ) |
| 3.3 | GeometricCurrents §G4h | main | yes | B_k = ∂𝐈_(k+1), flat topology, ∂ continuous |
| 3.3 | GeometricCurrents Layer G4, the added sections G4l and G4m | this package | yes | constancy with converse; filling with M ≤ C·F (N01) |
| 3.3 | CharacteristicClasses §1.5 | main | yes | w₁ on the trivial and Möbius lines over S¹ |
| 3.4 | GeometricCurrents §G4e | main | yes | |
| 3.4 | GeometricCurrents §G4h | main | yes | |
| 3.4 | AlgebraicTopology §6.2 | main | yes | cup product, `TopCat.singularCup` |
| 3.4 | PolyhedralAndCubicalComplexesDictionary §4.2 | open head | yes | I(m, j) |
| 3.5 | GeometricCurrents §G1 | main | yes | |
| 3.5 | GeometricCurrents §G4e | main | yes | |
| 4.1 | GeometricCurrents §G1 | main | yes | |
| 4.1 | GeometricCurrents §G4e | main | yes | |
| 4.1 | GeometricCurrents §G4h | main | yes | Z_k(M; G), G = ℤ or ℤ/p |
| 4.1 | GeometricCurrents §G6.1 | main | yes | |
| 4.1 | GeometricCurrents §G6.7 | main | yes | |
| 4.1 | Varifolds §1.4 | main | yes | |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §4.1 | open head | yes | cube complexes |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §4.2 | open head | yes | X(j), n(i, j) |
| 4.2 | Varifolds §1.3 | main | yes | |
| 4.2 | Varifolds §2.2 | main | yes | |
| 4.2 | GeometricCurrents §G1 | main | yes | |
| 4.2 | GeometricCurrents §G4e | main | yes | |
| 4.2 | GeometricCurrents §G4g | main | yes | spt², with the same simplex example |
| 4.2 | GeometricCurrents §G4h | main | yes | |
| 4.2 | GeometricCurrents §G6.7 | main | yes | |
| 4.3 | GeometricCurrents §G2 | main | yes | weighted coarea on rectifiable sets |
| 4.3 | Varifolds §1.3 | main | yes | |
| 4.3 | Varifolds §1.4 | main | yes | compactness |
| 4.3 | SobolevMapsBetweenManifolds §4.1 | main | yes | W^(1,p)_loc(M) |
| 4.4 | Varifolds §1.4 | main | yes | |
| 4.4 | Varifolds §2.2 | main | yes | |
| 4.4 | Varifolds §4.3 | main | yes | stationarity |
| 4.4 | Varifolds §9.1 | main | yes | regular and singular sets |
| 4.4 | GeometricCurrents §G6.1 | main | yes | |
| 4.4 | GeometricCurrents §G6.7 | main | yes | |
| 5.1 | SobolevMapsBetweenManifolds §1.2 | main | yes | W^(1,p)_loc(Ω; F) |
| 5.1 | PDE §1.1 | main | yes | |
| 5.2 | PDE §1.1 | main | yes | |
| 5.3 | EllipticSystemsAndElasticity §1.1 | main | yes | Legendre condition |
| 5.4 | PDE §1.2 | main | yes | |
| 5.4 | SobolevMapsBetweenManifolds §1.2 | main | yes | |
| 5.5 | PDE §1.1 | main | yes | |
| 5.5 | VariationalMethods §1.1 | main | yes | energies |
| 5.5 | VariationalMethods §1.2 | main | yes | norms and norm powers weakly lower semicontinuous |
| 5.6 | VariationalMethods §1.2 | main | yes | route through `Convex.toWeakSpace_closure` |
| 6.1 | SobolevMapsBetweenManifolds §2.2 | main | yes | D(u ∘ Φ) = Du(Φ) ∘ dΦ |
| 6.1 | PDE §1.1 | main | yes | |
| 6.2 | MinimalSurfaces §2.1 | main | yes | the nested roadmap RiemannianGeometry/MinimalSurfaces, cited under that name; area integrand √(1 + \|Du\|²) and the minimal-surface equation |
| 6.2 | GeometricMeasureTheory §2.2 | main | yes | √det(I + A*A) |
| 7.1 | GeometricMeasureTheory §1.1 | main | yes | arclength factorization |
| 7.1 | GeometricMeasureTheory §1.2 | main | yes | arclength integral |
| G4l (added) | GeometricMeasureTheory Layer 3 | main | yes | BV |
| G4l (added) | GeometricMeasureTheory Layer 4 | main | yes | scalar coarea, relative isoperimetric inequality |

Citations outside `*Needs:*` lines, also resolved: HarmonicMapsDictionary §4.3 (stress–energy tensor ½|du|²g − u*h), LocalVariationalFieldTheory Layer 4, DifferentialGeometry's section "Rectifiable curves and geometric measure theory" (it names GeometricMeasureTheory as owner of arclength), AllenCahnPhaseTransitions §1.1 (C², W ≥ 0, zeros exactly ±1, W″(±1) > 0; surface tension ∫√(2W)).

**The two added units.** The layer G4 of GeometricCurrents ends at G4k on main and at both open heads that carry the roadmap, so G4l and G4m are the next free ids; neither head adds them. The units have the form of G4k (heading, statement, `*Needs:*`, `Checks:`), no record line and no gap. Neither is already stated: GeometricCurrents has the real and the integral constancy theorems (G1, G2), a twisted integral one in G3, and small-cycle filling over ℤ in G4a; nothing modulo p; the pinned Tau Ceti has no constancy modulo p. Both are stated for every p and every k, not for this roadmap's case p = 2, k = n. Their source lines repeat locators the README's 3.3 gives.

**Duplication audit.** Searched the roadmaps on main and the open heads for Q-valued and multiple-valued functions, Dir-minimizers, the frequency function, sweepouts, the volume spectrum, Almgren–Pitts, almost minimizing varifolds, (p, q)-growth, Lavrentiev, inner or domain variations, Alt–Caffarelli, the Möbius energy: no roadmap states any of them (Varifolds and MinimalSurfacesInThreeManifolds name Almgren–Pitts theory as outside themselves; the sweep-outs of MinimalSurfacesInThreeManifolds Layer 10 are Simon–Smith families of surfaces, another object). The pinned libraries have none of the eighteen declarations.

Overlap check: read Varifolds, GeometricCurrents, GeometricMeasureTheory, MinimalSurfacesInThreeManifolds, MinimalConesAndBernsteinProblem, HarmonicMapsDictionary, AllenCahnPhaseTransitions; shared objects: two-valued sections, owner HarmonicMapsDictionary §7.1 (cited by 1.4); double-well potentials and surface tension, owner AllenCahnPhaseTransitions §1.1 (4.3 states Guaraco's narrower class on a manifold with its varifold, says it belongs there and proves the inclusion); currents modulo p and cycle spaces, owner GeometricCurrents (cited).

**Dependency check.** Output: `depcheck: 118 roadmaps, 530 edges, 0 problem(s)`. No UPWARD, no CYCLE. **Section check.** Output: 0 findings; it read the citations of HarmonicMapsDictionary and PolyhedralAndCubicalComplexesDictionary, which are not on main, against the heads of the open pull requests that add them.

**Completeness and form.** Every section has a `*Needs:*` line and locators; every layer ends with Examples and Dependencies; the four strands are the roadmap's own division and no layer is named for a source. No process words, pull-request numbers or machine paths in the README, the Lean file, the manifest or the units. `metadata.toml` has `topic = "math.DG"` and `core = true`. All 22 works of the References are in the manifest.

Downstream use: a locally Dir-minimizing, α-homogeneous special Q-valued map with a frequency (DeLellisHirschMarcheseSpolaorStuvard2026 Theorem 3.7), 5 clauses: special Q-points → 1.2; W^(1,2)_loc into them → 2.2; locally Dir-minimizing → 2.3; α-homogeneous → 1.5; frequency → 2.4.

Downstream use: ω_k(M) is the area with multiplicity of a min-max minimal hypersurface (Zhou2020 Section 5), 6 clauses: closed connected M → Conventions; mod-2 cycles and boundaries with the flat topology → GeometricCurrents §§G4f, G4h; the class λ̄ → 3.3 with the added G4l and G4m; k-sweepouts without concentration → 3.4 and 3.1; ω_k → 3.5; the hypersurface and its multiplicities → 4.4 with Varifolds §§2.2, 4.3, 9.1.

Downstream use: a relaxed minimizer under (p, q)-growth and ellipticity with vanishing Lavrentiev gap (DeFilippisMingione2025 Definitions 1–3), 5 clauses: growth → 5.2; ellipticity → 5.3; local minimizer relative to W^(1,p)_0 → 5.4; ℱ̄ → 5.5 (`relaxedFunctional`); gap → 5.6. In Lean: `relaxedFunctional 2 (fun _ z => ‖z‖ ^ 2) U w = integralFunctional (fun _ z => ‖z‖ ^ 2) U w` for `w : W1p volume U 2` elaborates against the file with no further instance or hypothesis.

Filed text: 25 sections compared; departures: none. The frequency function (2.4) is carried as corrected by F01 of the first design review, the first Check of 5.5 by N01 of the third and the first Check of 6.2 by N01 of the fourth, as the package's report records; I recomputed each (the zero map has H ≡ 0; the constant sequence needs w ∈ W^(1,p) ∩ W^(1,q); the sign along u ∘ Ψ_t is +). Two-valued sections are carried as the citation of HarmonicMapsDictionary §7.1 with their comparison and Checks in 1.4. The Check "for Q = 1 this is the classical W^(1,p)" is carried for bounded Ω, where it is true; the filed text itself asks that a Check found false be dropped, and on a domain of infinite measure it is false for p < ∞. The filed citation of DifferentialGeometry for rectifiable curves follows that roadmap's own statement that GeometricMeasureTheory owns arclength. The filed citation of TotalCurvatureAndFaryMilnor Layer 4 is not carried; I read that layer at its open head (the hemisphere lemma, inscribed polygons, total curvature as a limit, Fáry–Milnor for smooth knots) and 7.1 uses none of it.

## Not verifiable

- OHara1991, HutchinsonTonegawa2000, DePauwHardt2014 and Almgren1962 are recorded as uncertified and were not read; the README cites each as another source cites it, and I confirmed those citing passages (Bishop2025 Section 1; Guaraco2018 Section 3.4; DeLellisHirschMarcheseSpolaorStuvard2026 Section 12.4; MarquesNeves2017 Section 3.1).
- Printed page numbers: the sources were read as arXiv versions; the README cites by theorem, definition, equation and section only, so no page was to be checked. Agreement of the arXiv numbering with the journal versions was not checked.
- The routes of G4l and G4m are proof sketches; I checked their steps for consistency with GeometricCurrents §§G4c, G4e and G4f, not a full proof.

## Source issues

- **Misprint** in DeLellisSpadaro2011 at Corollary 3.16, (3.41): the source says that on the ball of radius ϱ a homogeneous map equals |y|ᵅ times its value at ϱy/|y|; it should be (|y|/ϱ)ᵅ times that value, as the two agree only for ϱ = 1; affects nothing.

## For the human reviewers

- Venues: only Bishop2025 (Annals of Mathematics 202) and DeFilippisMingione2025 (Duke Math. J., to appear) state their journal in the text read; the other sources were read as arXiv versions and their journals are those of the DOIs filed on the board.
- Licence: Bishop2025 was read from its author's page (`licence_class = "author-page"` in `sources.toml`); four sources are cited by locator without a text (`status = "uncertified"`).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c791452e6d1f160e0d45dbfdba013e71433c1763", "job": "REV-PKG-GeometricCalculusOfVariationsDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
