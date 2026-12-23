<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43627#issuecomment-7992658003 -->
Review (claude) of 294726b

Verdict: needs_changes

**Source independence:** 21 passages compared with 12 sources (the definitions of §§1.1, 2.3, 3.1–3.3, 4.1, 4.2, 5.1, 5.2, 6.1, 7.2, 8.1–8.4, 9.1, 9.2, 9.4, 9.7 and three cited-fact paragraphs), none shared beyond formulas and hypothesis lists; §4.1 tracks HHN15 Definition 1.1 most closely (N03); largest share CHNP15, 47 of 174 locators; contents compared with CHNP15 (Sections 2–7): independent, its Sections 2 and 3 feeding parts of Layers 1, 4, 5, 6 and 8 with no one-to-one run.

**Research link:** the sections are the vocabulary of Crowley–Goette–Nordström 2025 (ν̄-invariant, disconnected G₂ moduli), Conlon–Hein 2024 (AC Calabi–Yau classification), Liu 2024, Debarre–Huybrechts–Macrì–Voisin 2024, Maulik–Shen–Yin–Zhang 2025 and Charles 2016; rests on the README's Downstream consumers and on the opened texts.

**Scope:** mainstream mathematics — Invent. Math. 239 (2025) and 241 (2025), Duke Math. J. 173 (2024) and 164 (2015), J. Amer. Math. Soc. 37 (2024), Ann. of Math. 184 (2016), Acta Math. 232 (2024); venues read from the DOIs the manifest and the filed text record, publisher pages not opened.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The Euclidean-ends statement of §3.1 is refuted by the first Check of §3.1

   An implementer who proves "M with this single end is finite-ended" (§3.1, second bullet under Prove, line 379) will fail on the manifold the section itself exhibits. Take the first Check (line 391) with L the round sphere `S^(m−1)`: `M = ℝ × S^(m−1)`, `g = dt² + f(t)² g_L`, `f = |t|` for `|t| ≥ 1`, and `Φ(r, x) = (ψ(r), x)` with ψ a diffeomorphism of `(R, ∞)` onto ℝ equal to the identity on `[R + 2, ∞)`. The Check concludes, correctly for the definition as written, that M is AC with cone `ℝᵐ ∖ 0` and K = ∅. But PositiveMass §0.1 asks an end to satisfy `|∂^α(g_ij − δ_ij)| ≤ C|x|^(−t−|α|)` on its whole domain, and a finite-ended structure to have compact complement. On `(R, R + 2)` one has `Φ*g = ψ′(r)² dr² + f(ψ)² g_L` with ψ′ unbounded (ψ maps a bounded interval onto a half-line), so Φ is not an end there on `{r > R}`; restricted to `{r > R + 2}` it is an end, but the complement of its image is `(−∞, R + 2] × S^(m−1)`, not compact. So M with this single end is not finite-ended (it is finite-ended with two ends).

   The same instance shows that the definition, read with `O(·)` as r → ∞, controls nothing off the region where r is large: replacing f by 1 on `t ≤ −1` gives a manifold with one conical and one cylindrical end that is still "AC with K = ∅". CH13 says after Definition 1.11 that its definition allows one end only (CH13 line 150), and §4.2 of this README already guards the analogous statement by the hypothesis "when `V ∖ Ψ([1, ∞) × S¹_ζ × Σ)` is bounded".

   Smallest change: in the bullet, restrict Φ to `{r > R′}` for some R′ > R and add the hypothesis that `M ∖ Φ({r > R′})` is compact, as §4.2 does; on the instance above the hypothesis fails and the statement no longer applies. Alternatively the definition could ask that `M ∖ Φ({r > R′})` be compact for every R′ > R, which matches CH13's intent; the first Check then becomes a non-example and the cited one-end fact needs no change. Either way the section should say whether `O(r^(−λ−j))` means a bound on all of `{r > R}` or as r → ∞: the two readings differ exactly on this example.

2. **F02** (P2) The equivalence in §7.2 between torsion-freeness and a torsion-free G₂-structure fails for a definite triple that is not positive

   The definition paragraph of §7.2 (line 805) says that ω is torsion-free "equivalently (a lemma)" when `dt¹²³ − Σ ω_a ∧ dtᵃ` is a torsion-free G₂-structure, for every hypersymplectic ω. The README's own non-example refutes it: the constant triple `(ω_I, ω_J, −ω_K)` on ℝ⁴ is closed and definite with Q = Id, so `d(Q⁻¹ω) = 0` and it is torsion-free; but §1.3 (second Check) computes `β(∂₀, ∂₀) = −dx⁰¹²³`, and for the 3-form built from it I get `B(∂_(t¹), ∂_(t¹)) = +dt¹²³ ∧ dx⁰¹²³` and `B(∂_(x⁰), ∂_(x⁰)) = −dt¹²³ ∧ dx⁰¹²³`, so B is indefinite and the form is not a G₂-form for either orientation. The second Prove bullet of §7.2 states the lemma correctly, for positive ω; only the definition paragraph overclaims.

   This sentence is carried from the filed text (board issue 41467, "Torsion-free hypersymplectic structure"), and the design's report lists it as a doubt; a filed statement that is false is still a finding. Smallest change: "equivalently, for a positive ω (§1.3), the 3-form … is a torsion-free G₂-structure (a lemma)". With that hypothesis the instance above is excluded and the bullet below proves the sentence. The repair's filed-text row for this section reads `corrected: R02`.

3. **F03** (P2) "Integral and primitive" in §9.2 does not determine q_X, and the natural reading contradicts the K3 Checks

   §9.2 (line 1035) defines q_X as "the positive real multiple of f that is integral and primitive (not divisible) on `H²(X; ℤ)`", with f a quadratic form and Mathlib `QuadraticForm` named as the carrier. Read for the quadratic form (integer values, not all divisible), a K3 surface gives `q_X = f = ½ ∫ α²`: the lattice is even, so f is integer-valued, and `f(e + f′) = 1` on a hyperbolic plane. Then `∫ α² = 2 q_X(α)` and the Fujiki constant is 2, against the Checks of §9.2 and §9.4 ("the cup product form, with Fujiki constant 1") and `P_X(t) = t/2 + 2` in §9.5. For K3^[n]-type, whose lattice `Λ ⊕ ⟨2 − 2n⟩` is also even, the same reading gives `c_X = (2n)!/n!` instead of the `(2n)!/(n! 2ⁿ)` of §9.4 (3 becomes 12 for n = 2). The intended reading, which all the Checks and Cha16, eq. (2.1) use, is that the associated symmetric bilinear form is integral and not divisible.

   Smallest change: say that the bilinear form `q_X(α, β)` with `q_X(α, α) = q_X(α)` takes integer values on `H²(X; ℤ)` and is not divisible there. On a K3 surface this gives `q_X(α, β) = ∫ αβ` (f's bilinear form `½ ∫ αβ` takes the value ½), hence c_X = 1, as the Checks say.

4. **F04** (P2) The cited fact of §2.3 that the completed cone has "one singular point" is false for flat ℂⁿ

   §2.3 (line 336) says the completion `C ∪ {o}` is a normal affine variety with one singular point. The first Check of the same section takes flat ℂⁿ as a Calabi–Yau cone; its completion is ℂⁿ, with no singular point. The wording is CH13's (Theorem 1.8, CH13 line 122), which is loose there too; CH24 (the paragraph before Definition 1.3) states the fact without it. Smallest change: "a normal affine variety, smooth away from the apex o".

5. **F05** (P2) Flat ℂⁿ is not asymptotically conical with K = ∅

   The Examples of Layer 3 (line 497) describe flat ℂⁿ as AC "with K = ∅ and Φ the identity off a ball". A diffeomorphism of `{r > R}` onto `ℂⁿ ∖ K` with K = ∅ cannot exist: `{r > R}` is homotopy equivalent to `S^(2n−1)` and ℂⁿ is contractible. With Φ the identity on `{r > R}` the set K is the closed ball of radius R. Smallest change: "with K a closed ball and Φ the identity".

6. **F06** (P2) §9.6 takes the cospecialisation isomorphism from sections that do not state it

   §9.6 (line 1145, and its Needs line 1164) cites EtaleCohomologyFoundations §§F.2.1 and F.2.2 for "the cospecialisation isomorphism of the smooth proper family". On main, §F.2.1 is proper base change and §F.2.2 smooth base change with invariance under extension of separably closed fields; the cospecialisation map is constructed in §F.2.3 ("Construct cospecialization with coherent specialization and path composition"), which the Needs line does not list. An implementer looking for the map in the cited sections finds none, and the scheduling edge to §F.2.3 is lost. Smallest change: cite `EtaleCohomologyFoundations §§F.2.1–F.2.3` in the sentence, on the Needs line, in the Dependencies paragraph and in the supplier contracts, saying that §F.2.3 gives the map and §§F.2.1–F.2.2 that it is an isomorphism for a smooth proper family.

7. **F07** (P2) The planned spin-diffeomorphism section says each such diffeomorphism has exactly two lifts, which holds only on a connected manifold

   The entry under SpinGeometry in the supplier contracts (line 1368, and the plan's `spin-diffeomorphism` entry) states "each admits exactly two lifts" for an oriented Riemannian manifold with a spin structure. The isomorphisms of a spin structure with its transport form a torsor under `H⁰(M; ℤ/2)`: for `M = S⁷ ⊔ S⁷` and the identity there are four. The section is planned for SpinGeometry in its generality, and §6.2 applies it to closed seven-manifolds with no connectedness hypothesis. Smallest change: "on a connected manifold each admits exactly two lifts (in general a torsor under `H⁰(M; ℤ/2)`)". The entry is otherwise sound: SpinGeometry is on main, Layer 4 is its layer of spin lifts, and nothing on main or in an open pull request defines the notion (TangentialBordism and FourManifolds use the words without a definition).

**Summary.** The design is careful and almost entirely sound: every convention carries a computed witness that I recomputed, the 69 sampled locators hold up to two slips, the dependency and section checks are clean, and nothing is planned twice. Changes are needed for seven findings, all local and each repaired by a sentence: one statement of §3.1 is refuted by a Check of the same section (P1), and six sentences assert something false or leave a normalisation open (the unqualified equivalence of §7.2, the "primitive integral" normalisation of §9.2, a cited fact of §2.3, an example of Layer 3, a supplier citation of §9.6, and the lift count of the planned spin-diffeomorphism section). There are seven small corrections and three format notes, none blocking.

## C01 — Two locators of §2.1 point beside the passage

§2.1 cites "HHN15 (Remark 1.2)" for the definition of Calabi–Yau by holonomy in SU(n); the definition stands in the terminology paragraph after Remark 1.2 (HHN15 line 89). It also cites CH13, Definition 1.9 for the structure of a Calabi–Yau manifold; that definition is of a Calabi–Yau cone. Say "HHN15, the paragraph after Remark 1.2", and keep CH13, Definition 1.9 for §2.3 only.

## C02 — The parallel-spinor fact of §6.1 needs "for some spin structure"

§6.1 (line 700) says that on a spin seven-manifold the holonomy lies in G₂ exactly when g carries a nonzero parallel spinor. Read with a fixed spin structure, as §5.1 fixes one, this fails on the flat T⁷ with a spin structure that is non-trivial along one circle: the holonomy is trivial and no spinor is parallel. CHNP15 says "for some spin structure" (the remark after Theorem 2.35, CHNP15 line 747), which is also the right locator; Remark 2.30 holds the pointwise correspondence only.

## C03 — Two non-example Checks argue for one chart while the definitions quantify over all charts

The second Check of §3.1 concludes that `(1 + h) g_(ℝᵐ)` "is AC of no rate", and the first Check of §4.1 that `dt² + (1 + t⁻¹) h` "is ACyl for no δ", each from the failure of the estimate for the displayed Φ. Both conclusions are true as far as I can see, but the reason given does not exclude another Φ. An invariant reason does: an AC metric has `|∇^j Rm| = O(r^(−2−j))`, while here `∇^j Rm` is of size `|x|^(−λ−2)` for every j; in §4.1 the radial curvature `−f″/f` is of size `t⁻³`, not exponentially small. Either add that sentence or say "with this Φ".

## C04 — The lifting datum of §9.6 does not name the geometric generic point

The transport uses `𝔛_η̄` and "the extension of algebraically closed fields to ℂ given by ι", but the datum lists only R, 𝔛, the isomorphism of the special fibre and `ι : Frac(R) → ℂ`. A separable closure of Frac(R) with its specialisation to k̄ (the trait of EtaleCohomologyFoundations' Conventions) and an extension of ι to it are further choices. Since the section's purpose is to keep the data explicit, list them in the datum.

## C05 — Three items on the Needs lines of §§9.4 and 9.5 are used by neither statement nor route

§9.4 lists §9.3, which only its third Check uses, and HyperkahlerAndQuaternionKahlerGeometryDictionary §1.1, which nothing in the section uses. §9.5 lists SchemeAndStackFoundations §5.8 (the algebraic Riemann–Roch theorem) while its route is IndexTheory §7.3 on a compact complex manifold that need not be projective. Drop them from the Needs lines, or mark §9.3 as used by the Check only; the comparison with the algebraic theorem can stay in the supplier contracts.

## C06 — The positivity of definite triples is planned inside §1.3 and has no section of its own

The plan's entry `positive-definite-triples` names this roadmap as the place, and §1.3 says where the notion belongs, but it shares §1.3 with the `ℝ ⊕ ℂ³` splitting. §§7.1, 7.2 and 8.3 need only the positivity, and a consumer cannot cite it alone. It would be cleaner as §1.4 at the end of Layer 1 (no published number changes), with §1.3 keeping the SU(3) splitting.

## C07 — The Fujiki constant and the coefficients a_i are defined only through a theorem that no roadmap owns

§9.4 defines c_X as "the unique positive rational number with …" and §9.5 the a_i likewise, their existence being Fujiki's relation, cited from Huy99, 1.11 and not a target, as the filed text asks. A formal definition then has no value to return until that theorem is proved. The sections would lose nothing by stating the notion as a property of a number ("c is the Fujiki constant of X when c > 0 and `∫ α²ⁿ = c q_X(α)ⁿ` for all α"), with uniqueness proved here as it already is; the Riemann–Roch statement of §9.5 then takes the a_i as given with that property.

## N01 — Four sentences refer to "the filed text"

Conventions (Cones; the hypersymplectic 3-form), §1.1 and the heading "The filed instance" in §9.6 name a document that a reader of the roadmap does not have. Say "also written `(1/2) dd^c r²`", "some authors call them positive", "The instance of sheaf moduli", or similar.

## N02 — Two references lack their journal

Nor23 (Ann. Global Anal. Geom.) and HHN15 (J. Differential Geom. 101 (2015)) are listed by arXiv number only, unlike the other entries.

## N03 — The definition sentence of §4.1 follows HHN15, Definition 1.1 clause for clause

The content is forced by the definition, and the shared run is about a dozen words plus the formula (HHN15 line 63), so this is no finding; the sentence would still read better rearranged in the roadmap's own order (the cross-section first, then the end and the estimate).

## Questions for the author

- The Summary names no end goal, and neither the filed text nor the plan's consumers name a roadmap that states one. Is there a headline result this dictionary was written for, or is it to stand as general vocabulary?
- Is §3.1 meant to admit manifolds with several ends (its first Check suggests so)? CH13 excludes them. The answer decides which repair of R01 is right.
- Liu24's introduction defines torsion-free hypersymplectic by the G₂ condition and Definition 2.1 by `d(Q⁻¹ω) = 0`; I could not find where Liu24 fixes the sign of the triple. If it does, the locator belongs in §7.2 beside the corrected sentence.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, B_φ witness | φ₀, u = v = e₁ | `ι_(e₁)φ₀ = e²³+e⁴⁵+e⁶⁷`; square `2(e²³⁴⁵+e²³⁶⁷+e⁴⁵⁶⁷)`; wedge φ₀ = `6 e¹²³⁴⁵⁶⁷` (three terms, each sign +) | true | none |
| Conventions, ψ₀ = ω₀²/2 − dx¹∧Im Ω₀ | term by term | `ω₀²/2 = e²³⁴⁵+e²³⁶⁷+e⁴⁵⁶⁷`; `Im Ω₀ = e²⁴⁷+e²⁵⁶+e³⁴⁶−e³⁵⁷`; total = ψ₀ | true | none |
| Conventions, Ω normalisations | n = 1, 2, 3 | `(−1)^(n(n−1)/2) iⁿ` = i, 1, i = `i^(n²)`; factor `(n!/2ⁿ)^(1/2)` = 2^(−1/2), 2^(−1/2), (3/4)^(1/2); n = 3: `(−1)³(i/2)³ = i/8` | true | none |
| Conventions, cone potential | ℂ | `(1/2)dd^c` with `d^c = (i/2)(∂̄−∂)` gives `(i/2)∂∂̄`; ComplexKahlerGeometry has `d^c = i(∂̄−∂)` (its Conventions), giving 1/4 | true | none |
| Conventions, hypersymplectic 3-form | standard triple | φ₀ = `dt¹²³ + dt¹ω_I + dt²ω_J − dt³ω_K`; pullback by (−t¹, −t², t³): `dt¹²³ − Σ dtᵃω_a`, det +1 | true | none |
| same, wrong sign | `dt¹²³ + Σ dtᵃθ_a`, θ oriented | `B(∂_(t¹),∂_(t¹)) = +dt¹²³∧vol`, `B(∂_(x⁰),∂_(x⁰)) = −dt¹²³∧vol`: signature (3, 4) | the sign in φ_ω is forced | none |
| Conventions, cylinder G₂-form | standard triple | `Re Ω_∞ = du∧ω_J + dt∧ω_K`; coordinates (dθ, du, −dt): `e¹²³ = dθ∧dt∧du`, det +1 | true | none |
| §1.1 scaling | 8φ₀ = (2 Id)*φ₀; −φ₀ | `a^(9/2) = c³` gives `a = c^(2/3)`; metric 4g₀ = 8^(2/3)g₀, volume 2⁷ = 8^(7/3); `B_(−φ) = −B_φ` | true | none |
| §1.2 dimension and non-membership | Lie algebra; −Id; diag phases (π, 0, 0) | 21 − 7 = 14; 49 − 14 = 35; `(−Id)*φ₀ = −φ₀`; `e²⁴⁶ ↦ −e²⁴⁶` | true | none |
| §1.3 ℝ ⊕ ℂ³ | Ω₀ and iΩ₀ | `Re(dz₁dz₂dz₃) = e²⁴⁶−e²⁵⁷−e³⁴⁷−e³⁵⁶`; `z ↦ e^(−iπ/6)z` multiplies by −i | true | none |
| §1.3 β_ω | θ; (ω_I, ω_J, −ω_K) | `β_θ(∂₀,∂₀) = (1/3)(dx¹²⁰³+dx²³⁰¹+dx³¹⁰²) = dx⁰¹²³`; the other triple gives `−dx⁰¹²³` | true | none |
| §1.3 metric of φ_ω | ω = 2θ; ω = (aθ₁, θ₂, θ₃) | 2θ: Q = Id, μ = 4vol, g = 2g₀. diag case: Q = diag(a^(4/3), a^(−2/3), a^(−2/3)), μ = a^(2/3)vol, g_ω = a^(1/3)g₀; direct rescaling gives `a^(4/3)dt₁² + a^(−2/3)(dt₂²+dt₃²) + a^(1/3)dx²` | true | none |
| §2.1 scaling and non-examples | `(c²g, cⁿΩ)`; `2dz`; `e^(z₁)dz₁∧dz₂` | modulus on unitary frames 1, 2, `|e^(z₁)|` | true | none |
| §2.2 Ricci-flat cone | S^(m−1); S² of radius 2; circle of length 2πβ | (m−2)g; (1/4)g against 1·g; 0 = 0·g | true | none |
| §2.3 homogeneity; quotients; conifold | ℂⁿ; ℂ⁴/±; ℂ³/±; conifold | `e^(nt)`; det(−Id₄) = 1, det(−Id₃) = −1; degree 2 in z, r ∝ |z|^(2/3), degree 3 in r | true | none |
| §2.3 cited fact "one singular point" | flat ℂⁿ | completion ℂⁿ, no singular point | false | R04 |
| §3.1 Euclidean ends | first Check with L = S^(m−1) | ψ′ unbounded on (R, R+2); complement of Φ({r > R+2}) non-compact | false | R01 |
| §3.1 second Check | h = |x|^(−λ−2) sin|x| | `∂^α h = O(|x|^(−λ−2))`; fails `O(|x|^(−λ′−j))` iff j > λ − λ′ + 2 | true for the chart | C03 |
| §3.3 phase Check; incomplete cone | `e^(iθ)Ω` against Ω₀ | limit `(e^(iθ) − 1)Ω₀`, length constant | true | none |
| Layer 3 Examples, ℂⁿ with K = ∅ | n ≥ 1 | `{r > R} ≃ S^(2n−1)`, ℂⁿ contractible | false | R05 |
| §3.4 conifold change of variables; scaling | given linear change; δ_λ | `xy − zw = z₁²+z₂²+z₃²+z₄²`; `δ_λ*g₀ = λ^(4/3)g₀`, `∫_E` unchanged, size `λ^(−4/3)a`; agrees with MinimalModelProgramDictionary §6.2 (x = as, y = bt, z = at, w = bs) | true | none |
| §4.1 scaling; Checks | c²g; ℝ × X | t′ = ct, rate δ/c; cross-section X ⊔ X | true | C03 for the non-example |
| §4.2 normalisation | model | `ω_∞³ = 6 dt∧du∧vol`; `Ω_∞∧Ω̄_∞ = −8i dt∧du∧vol`; (i/8)(−8i) = 1 | true | none |
| §5.3 | φ₀, −φ₀ on ℝ⁷; cφ | opposite orientations; path ((1−s)+sc)φ stays in the orbit | true | none |
| §6.1 | T⁷; S¹ × V | holonomy {1}; inside the stabiliser SU(3) of ∂_θ | true | C02 on the spinor fact |
| §7.1 closedness | `dt¹²³ ± Σ dtᵃ∧ω_a` | `d(dtᵃ∧ω_a) = −dtᵃ∧dω_a`, summands independent | true | none |
| §7.2 ∗φ_ω | θ; (aθ₁, θ₂, θ₃) | `∗(dt¹∧θ₁) = dt²³∧θ₁`; general: `μ_ω − a^(−1/3)dt²³θ₁ − a^(2/3)(dt³¹θ₂ + dt¹²θ₃)`, equal to the formula with `Q⁻¹ω` | true | none |
| §7.2 "equivalently (a lemma)" | (ω_I, ω_J, −ω_K) | torsion-free; B of signature (3, 4) | false without positivity | R02 |
| §7.2 last Check | f = 1 + ½ sin x⁰ | q = diag(1, 1, f); `(Q⁻¹ω)₁ = f^(1/3)ω_I`; d = `(1/6)f^(−2/3) cos x⁰ dx⁰²³` | true | none |
| §8.1, §8.2 Checks | blow-up of ℙ³ along a quartic pencil's base curve | `−K_Z = 4H − E`, the fibre class; `N = ℤH|_S`, H² = 4, signature (1, 0) | true | none |
| §8.3 | A_ϑ; ϑ = π/2; flat example | det A_ϑ = 1, A_ϑ² = Id; `i(ω^I − iω^J) = ω^J + iω^I`; the linear map pulls (ω_I, ω_J, ω_K) to (ω_J, ω_I, −ω_K), det +1 | true | none |
| §8.4 matching (headline 3) | F(θ, t, u, x) = (u, −t, θ, r(x)) | `F*(dθ∧dt∧du) = dθ∧dt∧du`; terms `du∧r*ω^I₋ + dθ∧r*ω^J₋ − dt∧r*ω^K₋` | true | none |
| §8.4 extra-twisted | t(z) = e^(iϑ)z̄ | `φ_∞ = dv∧ω^I + du∧ω^J + dt∧ω^K + dv∧dt∧du`; pullback equals φ_∞,₊ iff (1.7); ϑ = π/2: v + iu ↦ u + iv | true | none |
| §9.2 f | α = λσ + β + λ̄σ̄; 2σ | `nλλ̄ + (1−n)λλ̄ = λλ̄`; factors 4^(n−1), 4^(2n−1) | true | none |
| §9.2 normalisation | K3; K3^[2] | quadratic reading: q = ½∫α², c = 2 (resp. 12); bilinear reading: c = 1 (resp. 3) | open between two readings | R03 |
| §9.4 | polarisation; Cha16 (2.1) | coefficient of tⁿ: `(2n choose n)∫αⁿβⁿ = 2ⁿ c q(α,β)ⁿ`; (2n)!/(n!2ⁿ) = 1, 3 | true | none |
| §9.5 (headline 4) | K3; K3^[2] | a₁ = 1/2, a₀ = 2; (t+6)(t+4)/8, value 3 at 0, leading 1/8 = 3/4!; odd-degree Todd classes involve an odd Chern class | true | none |
| §9.6 | n = 1 | transported form is the ℓ-adic cup product | true | R06, C04 |
| §9.7 Checks | elliptic K3; S₁ × S₂ | 2-forms vanish on curves; σ restricts to σ₂ ≠ 0 | true | none |
| planned spin diffeomorphisms | S⁷ ⊔ S⁷, identity | four lifts | false as stated | R07 |

## Verified sound

- Dependency check, run on the design's README: `candidate: RicciFlatManifoldsAndSpecialHolonomyDictionary is not in the merge order yet; checked as if placed after HyperkahlerAndQuaternionKahlerGeometryDictionary (the intake inserts it when its design is accepted)` and `depcheck: 93 roadmaps, 397 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (pull request 6774 at dcb1c3c); LengthSpacesAndPointedLimitsDictionary (pull request 6314 at 53b7c0e); MinimalModelProgramDictionary (pull request 6482 at 392e33b)` and `sections: 0 finding(s)`.
- Sources, the seeded sample (15 sections, 69 locators opened, 67 correct, 2 slips in C01): §1.2 (Bry05 Definition 1, Sections 2.1, 2.4–2.5; CHNP15 Proposition 2.4, Remark 2.7); §1.3 (CHNP15 (2.16)–(2.18); FY17 (5), (6), Lemmas 2.2, 2.5); §2.1 (CH24 Definition 1.4); §2.3 (CH24 Definition 1.3 and the lines after it, Theorem C (1); CH13 Definition 1.9, Theorem 1.8, Example 4.1); §3.1 (CH13 Definition 1.11; LZ26 Definition 2.5); §3.3 (CH24 Definition 1.4, Remark 1.5, Proposition 1.6); §4.2 (CHNP15 Definitions 3.1, 3.3 and the remark after; CGN25 Section 2.1, (7)); §5.3 (CGN25 Introduction, Section 1.1); §7.2 (Liu24 (1), Definition 2.1, (45)); §8.1 (CHNP15 Theorem 3.4, Definition 3.5, Lemma 3.6; Nor23 Theorem 1.1); §8.2 (CGN25 Definitions 2.2, 2.3); §9.3 (MSYZ25 Section 1, footnote 1; Cha16 Theorem 2.4; Mat99 Example); §9.4 (DHMV24 (3), (4); Huy99 1.11 (2); Cha16 (2.1)); §9.6 (Cha16 Definition 2.3, Theorem 2.4); §9.7 (DHMV24 Section 3; Mat99 Definition 2, Theorem 2; Mat01 Theorem 1 and Remark; Mat00 Theorem 1, Corollaries 1–2). Outside the sample I also opened CHNP15 Definitions 2.11, 2.12, 2.29, 2.31, 2.32, Proposition 2.33, Theorem 2.35, Definition 3.9, (3.7), (3.10), (3.11); Nor23 (1.3)–(1.7), Definition 1.8, Theorem 1.9, Construction 1.10; Kov03 Theorem 5.34; HHN15 Definition 1.1; Huy99 1.1, 1.9; DHMV24 Theorem 1.7, Section 2.2.
- Supplier sections resolved on main (heading opened): CalibratedGeometry §§1.1, 4.3, 5.3 (the predicate `IsNormalizedHolomorphicVolumeForm`, with the normalisation the Conventions quote and parallelism on Kähler manifolds); ComplexKahlerGeometry §§2.5, 4.1, 5.3 (all smooth sections of every finite-rank bundle on a second-countable Hausdorff manifold), 5.5, 6.1, Layer 1; RiemannianGeometry §§1.1, 1.3 (warped products), Layer 1; SpinGeometry §§4.2, 5.0, Layer 4; ComplexComparisonPartII §§C-1.1, C5.4, C6.6, Layer C-1; SmoothBundlesConnections §§B1.5, B2.5, B3.3, B5.2; DifferentialGeometry Layers 0, 1; PositiveMass §0.1 (text read; used in R01); K3Surfaces §§2.1, 3.1, 5.2; GeometricTopology §§1.3, 3.1; SchemeAndStackFoundations §§4.14, 5.8; IndexTheory §7.3; CharacteristicClasses §§3.2, 6.1; EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2 (F.4.2 lies in Layer EC.6, the layer the filed text names); ComplexTori §1.1; AlgebraicTopology Layer 6; ExceptionalThetaCorrespondencesForG2 §0.1; RepresentationTheory/SpinRepresentations Layer 4; ComplexCurveModuli Layer 2; IntegralLattices Layers 0 and 5; Completed/IntegralLattices Layer 1; Completed/HopfRinow Layer 3. At the heads of their open pull requests: HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2, 1.1, 1.2, 1.3, 2.2, 4.1 (text read; the normalisation `ω_a ∧ ω_b = 2Q_ab μ` and the oriented condition are as this README says); MinimalModelProgramDictionary §6.2 (text read); LengthSpacesAndPointedLimitsDictionary §3.1 (text read).
- Library names at the pins (declaration opened): Mathlib `CovariantDerivative.leviCivitaConnection` (Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita.lean), `IsRiemannianManifold` (Geometry/Manifold/Riemannian/Basic.lean), `Bundle.RiemannianBundle` (Topology/VectorBundle/Riemannian.lean), `ContinuousAlternatingMap.curryLeft` (Analysis/Normed/Module/Alternating/Curry.lean), `Matrix.specialOrthogonalGroup` (LinearAlgebra/UnitaryGroup.lean), `Matrix.GeneralLinearGroup`, `SimplyConnectedSpace`; Tau Ceti `CovariantDerivative.ricciTensor`, `TauCeti.SmoothForm`, `TauCeti.mextDeriv`, `TauCeti.SmoothForm.IsClosed`, `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm`, `CovariantDerivative.iteratedCovariantDerivative`, `TauCeti.Diff` (weak Whitney topology, as the contracts say), `TauCeti.IntegralLattice.k3Lattice`, `TauCeti.IntegralLattice.IsPrimitiveEmbedding`, `TauCeti.ComplexAnalyticSpace`, `TauCeti.DivisionOctonionReal`. `ContinuousAlternatingMap.wedge` and `Orientation.hodgeStar` I found by their uses, not their definitions.
- Planned supplier additions, reviewed as statements: Riemannian holonomy (RiemannianGeometry Layer 1; RiemannianGeometry mentions holonomy only inside Synge's theorem, SmoothBundlesConnections §B5.2 has principal holonomy; general; listed in the contracts); spin diffeomorphisms (R07); deformation equivalence (ComplexKahlerGeometry Layer 1; no roadmap on main or open defines it; general; listed); normal complex spaces (ComplexComparisonPartII Layer C-1, which uses the term in §C4.5 without defining it; general; listed); positivity of definite triples (this roadmap, its owner being a roadmap still in a pull request; C06). Every `gap:` prerequisite has a `gaps` entry; no "must provide" line.
- Duplication by object: no roadmap on main or in an open pull request states G₂-structures, hypersymplectic structures, the Beauville–Bogomolov–Fujiki form, the Fujiki constant or Lagrangian fibrations (searched). "Asymptotically conical/cylindrical" occurs in MeanCurvatureFlowDictionary for hypersurfaces and flows, another object. K3SurfacesAndSymplecticBoundedness has no IHS manifolds. CalibratedGeometry's scope leaves exceptional holonomy out.

Overlap check: read HyperkahlerAndQuaternionKahlerGeometryDictionary, CalibratedGeometry, K3Surfaces, PositiveMass (and MeanCurvatureFlowDictionary for its two matching headings); definite triples, hyperkähler structures, triples and rotations: HyperkahlerAndQuaternionKahlerGeometryDictionary; normalised holomorphic volume forms: CalibratedGeometry; hyperkähler K3 surfaces and the K3 lattice: K3Surfaces; asymptotically Euclidean ends: PositiveMass; all cited here, none restated. That roadmap's scope puts compact IHS manifolds and higher-dimensional AC Calabi–Yau metrics outside it, which this roadmap takes. The low-score open neighbours (SymplecticContactAndFloerTopologyDictionary, PositiveScalarCurvature, DonaldsonThomasTheoryDictionary, StringOrientation) were searched by object, not read in full.
- Organisation: nine layers named by their mathematics; the order is forced by the Needs lines (1 → 5 → 6, 2 → 3, 2 → 4 → 8, 1 and 5 → 7), and Layer 9 is independent.

Downstream use: moduli space of G₂-metrics (CGN25, the result of its abstract), 5 clauses: closed seven-manifold → Mathlib `IsManifold`; holonomy equal to G₂ → §6.1 with §1.2 and the planned RiemannianGeometry section; C^∞ topology → ComplexKahlerGeometry §5.3; quotient by Diff(M) → `TauCeti.Diff`, GeometricTopology §3.1; homotopy and spin variants → §5.3 and the planned SpinGeometry section (R07).

Downstream use: AC Calabi–Yau manifold with a given tangent cone (CH24, Theorem C), 6 clauses: complete → `IsRiemannianManifold`, HopfRinow Layer 3; Calabi–Yau → §2.1 (CalibratedGeometry §§4.3, 5.3); Calabi–Yau cone → §§2.2–2.3; Φ and K → §3.1 (R01: the meaning of O(·) and the control of M off the end); decay of g, J, Ω → `CovariantDerivative.iteratedCovariantDerivative`; rates → Conventions.

Downstream use: `χ(X, L) = P_X(q_X(c₁(L)))` (DHMV24, (6)), 5 clauses: IHS → §9.1; q_X → §9.2 (R03); Todd classes → CharacteristicClasses §6.1; the a_i → §9.5 through the cited Fujiki relation (C07); χ → IndexTheory §7.3.

Filed text: 22 sections compared; departures: none. One filed statement is false as filed (R02). Filed citations followed to the names the board gave them (three "proposed" roadmaps to their Dictionary names); "CanonicalKahlerMetrics (proposed)" exists nowhere and §§2.1 and 3.3 state what it was named for; the filed "Layer EC.6" is carried by its section §F.4.2.

Source independence: 21 passages compared with 12 sources (the definitions of §§1.1, 2.3, 3.1–3.3, 4.1, 4.2, 5.1, 5.2, 6.1, 7.2, 8.1–8.4, 9.1, 9.2, 9.4, 9.7 and three cited-fact paragraphs), none shared beyond formulas and hypothesis lists; §4.1 tracks HHN15 Definition 1.1 most closely (N03); largest share CHNP15, 47 of 174 locators; contents compared with CHNP15 (Sections 2–7): independent, its Sections 2 and 3 feeding parts of Layers 1, 4, 5, 6 and 8 with no one-to-one run.

Research link: the sections are the vocabulary of Crowley–Goette–Nordström 2025 (ν̄-invariant, disconnected G₂ moduli), Conlon–Hein 2024 (AC Calabi–Yau classification), Liu 2024, Debarre–Huybrechts–Macrì–Voisin 2024, Maulik–Shen–Yin–Zhang 2025 and Charles 2016; rests on the README's Downstream consumers and on the opened texts.

Scope: mainstream mathematics — Invent. Math. 239 (2025) and 241 (2025), Duke Math. J. 173 (2024) and 164 (2015), J. Amer. Math. Soc. 37 (2024), Ann. of Math. 184 (2016), Acta Math. 232 (2024); venues read from the DOIs the manifest and the filed text record, publisher pages not opened.

## Not verifiable

- CdlO90 (Nuclear Phys. B 342, pp. 246–268): paywalled, recorded as uncertified; the explicit potential and the meaning of "size a" rest on CH13, Example 4.4 alone.
- The published numbering of CHNP15 (the README cites arXiv v3 and says so), and the published versions of the other sources: only the arXiv texts were read.
- Joyce's book for "holonomy G₂ iff π₁ finite" and Fujiki's 1987 paper: not opened; the README cites CHNP15, Proposition 2.33 and Huy99, 1.11, which I read.
- No Lean was elaborated: this is a design and the lane does not elaborate.
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in CH13 at Theorem 1.8, printed page 3: the source says every Kähler cone is the smooth part of a normal variety with one singular point; it should be with at most one singular point, the apex (flat ℂⁿ has none); affects nothing.
- **Gap** in FY17 at Lemma 2.2, printed page 5: the source says the 3-form (2) is a G₂-structure exactly when the triple spans a maximal definite subspace; it should also require the triple to be a positive-determinant combination of an oriented hyperkähler triple, since (θ₁, θ₂, −θ₃) gives signature (3, 4); affects a stated result.

## For the human reviewers

- Venues: the journals named in the scope line above were read from the DOIs recorded in `sources.toml` and the filed text; I did not open the publishers' pages.
- Licence: all 21 texts read are arXiv copies (open repository); CdlO90 is cited by pages without its text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "294726b9180fd86193c4368bb7629a31a2926e40", "job": "REV-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
