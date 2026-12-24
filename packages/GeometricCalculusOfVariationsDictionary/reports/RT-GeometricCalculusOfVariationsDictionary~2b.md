<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44761#issuecomment-8041737308 -->
Red team round 2 pass b (claude) of a8ba9f8

Verdict: needs_changes

**Source independence:** 33 passages compared with 8 sources (DeLellisSpadaro2011, DeLellisSpadaro2015, DeFilippisMingione2025, MinterWickramasekera2024, MarquesNeves2017, Zhou2020, Guaraco2018, HirschSpolaor2026); one run of seven words shared with DeLellisSpadaro2015 Lemma 1.1 (C02), nothing else beyond formulas and lists of hypotheses; largest share DeLellisSpadaro2011, 24 of 126 citations by key; contents compared with DeLellisSpadaro2011 (Chapters 1–5): independent.

**Research link:** The sections are the definitions in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026), Hirsch–Spolaor (2026) and Bishop (2025) state their main theorems; rests on the README's list of consumers and on the eight texts opened in this pass.

**Scope:** mainstream mathematics — geometric measure theory and calculus of variations; definitions carried by Mem. Amer. Math. Soc. 211 (2011), Acta Math. 237 (2026), J. Amer. Math. Soc. 37 (2024), Ann. of Math. 192 (2020), Invent. Math. 209 (2017), Duke Math. J. 174 (2025); venues from the DOIs filed on board issue 41463 and the manifest, publishers' pages not opened.

1. **F01** (P2) 3.4 uses the filling lemma for cycles, but GeometricCurrents §G4m states it for boundaries only, and 3.4 does not cite it

   The sentence added to 3.4 (lines 842–849) says that B_n(M; ℤ/2) is the path component of 0 in
   Z_n(M; ℤ/2), and proves that it is open "since a cycle within small flat distance of a boundary is
   a boundary by Almgren's isoperimetric lemma (Almgren1962 Theorem 2.4, in the form
   MarquesNeves2017 Section 3.1 uses it)". The step applies the lemma to T − T₀ with T a cycle and T₀
   a boundary: a cycle of small flat norm that is not yet known to bound. The unit the package writes
   for this lemma, GeometricCurrents §G4m, has the hypothesis "every T ∈ B_k(M; ℤ/p) (G4h) with
   F_M^p(T) < ν", so it gives nothing for such a T; the *Needs:* line of 3.4 (lines 863–864) does not
   list §G4m at all; and Almgren1962 is a text nobody here could open. An implementer of 3.4 therefore
   has no section that supplies the step. Instance: on M = ℝ²/ℤ², n = 1, the claim to be proved is
   that the circle S¹ × {0} stays at flat distance at least ν from every boundary; §G4m as written
   says only that boundaries near 0 have small fillings, which is silent about it.

   The form the sources use is the one for cycles: MarquesNeves2017 Section 3.1 takes two cycles
   φ(a_j), φ(a_(j+1)) ∈ Z_n(M; ℤ/2) at flat distance at most ν and obtains A_j with
   ∂A_j = φ(a_(j+1)) − φ(a_j) and M(A_j) ≤ ρ F (MarquesNeves2017 line 425–433), and GeometricCurrents
   §G4a names the integral statement "small-cycle filling/class-closedness". The route of §G4m
   already proves that form: it uses only that A is a cycle modulo p, never that T bounds.

   Smallest repair: in `additions/mod-p-small-fillings.md` replace "every T ∈ B_k(M; ℤ/p) (G4h)" by
   "every T ∈ Z_k(M; ℤ/p) (G4h)", and add "in particular T ∈ B_k(M; ℤ/p)" after the conclusion; in
   3.4 cite that section for the step, add it to the *Needs:* line of 3.4 in the form 3.3 uses, and
   add 3.4 to the Layer 3 Dependencies paragraph and to the line for §G4m under the supplier
   contracts ("used in 3.3 for k = n and p = 2"). Tested: for k = 0 the widened statement is still
   true (δ_x has F_M^p(δ_x) ≥ 1, the 0-dimensional part of any decomposition having augmentation
   ≡ 1 mod p, so no non-boundary is near 0, and the route's k = 0 case does not use T ∈ B_0); on the
   torus instance it gives T − T₀ = ∂S, hence T ∈ B_1, which is the step 3.4 needs.

**Summary.** One finding (P2), three small corrections and three format notes. The finding comes
from a sentence the round-1 repair added to 3.4: it uses the filling lemma for cycles, while the
supplier section the package writes for that lemma (GeometricCurrents §G4m) states it for
boundaries only, and 3.4 does not cite it. Every other round-1 remark is repaired. Every line of
`packages/GeometricCalculusOfVariationsDictionary/README.md`, of `Suggested.lean` and of the two
units under `additions/` was read again; the tables below carry the values recomputed in this
pass. No Lean was run.

Source independence: 33 passages compared with 8 sources (DeLellisSpadaro2011, DeLellisSpadaro2015, DeFilippisMingione2025, MinterWickramasekera2024, MarquesNeves2017, Zhou2020, Guaraco2018, HirschSpolaor2026); one run of seven words shared with DeLellisSpadaro2015 Lemma 1.1 (C02), nothing else beyond formulas and lists of hypotheses; largest share DeLellisSpadaro2011, 24 of 126 citations by key; contents compared with DeLellisSpadaro2011 (Chapters 1–5): independent.

Research link: The sections are the definitions in which De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024), Zhou (2020), Li–Wang (2025), De Filippis–Mingione (2025), Chan–Fernández-Real–Figalli–Serra (2026), Hirsch–Spolaor (2026) and Bishop (2025) state their main theorems; rests on the README's list of consumers and on the eight texts opened in this pass.

Scope: mainstream mathematics — geometric measure theory and calculus of variations; definitions carried by Mem. Amer. Math. Soc. 211 (2011), Acta Math. 237 (2026), J. Amer. Math. Soc. 37 (2024), Ann. of Math. 192 (2020), Invent. Math. 209 (2017), Duke Math. J. 174 (2025); venues from the DOIs filed on board issue 41463 and the manifest, publishers' pages not opened.

## The round-1 remarks at this head

| round-1 remark | state | the passage at this head |
|---|---|---|
| pass a C01 and pass b N01 (the needs line of 3.3 names the two new sections in words) | repaired, in another form | 3.3 *Needs:* reads "GeometricCurrents Layer G4 (its sections G4l on constancy modulo p and G4m on small fillings modulo p, at the end of that layer)": the ids are named, the edge is to the layer. The form with `§§` is for the port, as the repair says |
| pass a C02 (3.5, the formula attached to the equator) | repaired | "the slice at height t has mass \|Sⁿ\|(1 − t²)^(n/2), largest at the equator t = 0, where it is \|Sⁿ\|" (third Check of 3.5); recomputed for n = 2, t = 1/2: 4π·3/4 = 3π < 4π |
| pass a C03 (2.1, the Lipschitz approximation and its locator) | repaired | the bullet cites DeLellisSpadaro2011 Proposition 2.5, which has Lip ≤ λ and the bound C λ^(−p) ∫(\|Df\|^p + G(f, Q[[0]])^p) (DeLellisSpadaro2011 line 1065), and derives it from Proposition 4.4 by λ ↦ λ/C |
| pass a N01 (3.4, B_n against the sources' Z_n) | repaired, and the new sentence carries S01 | "B_n(M; ℤ/2) is the path component of 0 … open and closed in Z_n(M; ℤ/2), since a cycle within small flat distance of a boundary is a boundary by Almgren's isoperimetric lemma" |
| pass a N02 (6.2, what MinimalSurfaces §2.1 is used for) | repaired | third Check of 6.2: "Σ_i ∂_i T_(ji) = −∂_j u · div(∇u/W), so stationarity is the minimal-surface equation"; recomputed below |
| pass b C01 (openness of Ω unused) | repaired | docstring of `hasDerivAt_integral_comp_innerVariation` and the first bullet of 6.2: "the statement does not use its openness" |
| pass b C02 (the half-space theorem as a Check) | disputed by the repair, with a reason the remark itself allowed; settled | both declarations stay |
| pass b N02 (1.7, Ω open where the varifold is formed) | repaired | "When Ω is open and Γ_u is countably m-rectifiable … on the open set Ω × ℝⁿ" |
| pass b N03 (G4m, the case F = 0) | repaired | route of §G4m: "if F_M^p(T) = 0 then T = 0, F_M^p being a metric (G4h), and S = 0 serves" |
| pass a's question (the deformation theorem modulo p) | answered | route of §G4m: "by the deformation theorem for flat chains modulo p, with M^p in place of M, proved as a step of this section" |

No repair made a stated result false. The one new defect is S01.

## C01 — The module docstring says the pieces of the graph current cannot be formed at the pins; the pinned Tau Ceti has them

The docstring of `Suggested.lean` (lines 51–55) gives as the reason that 1.8 is not statable: "the
pushforward, along the Lipschitz graph maps of the pieces, of the restriction of the integration
current to measurable sets, which are not normal currents", with
`Distribution.lipschitzPushforward` as the only pushforward. At the pin,
`Distribution.exists_isIntegerRectifiable_of_bilipschitz`
(`TauCeti/Analysis/Distribution/Rectifiable/LipschitzPatch.lean`) gives, for f Lipschitz on ℝᵏ and
antilipschitz on a measurable s of finite volume, an integer-rectifiable current acting by
`∫_s ω(f x)(Df(x) e₁, …, Df(x) e_k)`: exactly one piece `(x ↦ (x, f_i^k(x)))_♯([[Ω]] ⌞ Ω_k)` of
1.8, a graph map being antilipschitz with constant 1. What the pins lack is the graph current as
a defined object: the locally finite sum over the pieces and its independence of the
decomposition. The conclusion (not statable without a heavy definition) stands. Say that in the
docstring, and name the declaration in 1.8 and under "From Tau Ceti", so that an implementer
starts from it and not from the normal-current pushforward.

## C02 — The decomposition bullet of 1.3 opens with the words of the source

The bullet (lines 224–226) begins "there are a countable partition of M into bounded measurable
sets M_k and Lipschitz f_i^k : M_k → ℝⁿ"; DeLellisSpadaro2015 Lemma 1.1 (DeLellisSpadaro2015 line
132) has the same seven consecutive words, the singular-plural slip included, and the same order
of clauses up to the first comma. The rest of the bullet is in other words, and a statement this
short leaves little room, so this is no finding; would write the opening afresh, for instance
"M splits into countably many bounded measurable pieces M_k, on each of which f = Σ_i [[f_i^k]]
for Lipschitz f_i^k with …".

## C03 — 2.3 cites De Lellis–Spadaro for a definition that is not the one they give

2.3 (lines 641–646) calls u Dir-minimizing when Dir(u, Ω′) ≤ Dir(v, Ω′) for every bounded
Lipschitz Ω′ ⋐ Ω and every v with the trace of u on ∂Ω′, and cites "DeLellisSpadaro2011, the
definition after Definition 0.7". That definition (DeLellisSpadaro2011 line 203–205) is on Ω
itself, a bounded Lipschitz open set, with competitors having the trace of u on ∂Ω. The source's
condition implies the one of 2.3 by the gluing 2.3 already describes; the converse needs an
approximation of competitors by ones equal to u near ∂Ω, which the README does not claim. Nothing
stated is false, but a reader who opens the locator finds another condition. Add a clause: "the
source states the condition on a bounded Lipschitz Ω itself, which implies this one by the gluing
below".

## N01 — The needs line of 6.2 omits HarmonicMapsDictionary §4.3, which its last Check uses

The Dependencies paragraph of Layer 6 and the supplier contracts say the Check is the only use; the
*Needs:* line could say the same ("HarmonicMapsDictionary §4.3, used by the last Check only"),
HarmonicMapsDictionary being earlier in the merge order.

## N02 — §G4l cites GeometricMeasureTheory Layer 3 whole where §§3.1 and 3.2 are what it uses

Integer-valued BV functions and their derivative measures are GeometricMeasureTheory §§3.1 and
3.2; the citation of Layer 4 by layer is right, the scalar coarea formula and the relative
isoperimetric inequality standing in that layer's opening text.

## N03 — The double cover of 3.3 is cited through Zhou alone

Zhou2020 Section 5 states the double cover in one sentence and refers for it to Section 5 of
Marques–Neves, "Morse index of multiplicity one min-max minimal hypersurfaces" (Zhou2020 line 439
and its reference [29]). The README gives its own route, so nothing is unsupported; a reference
entry for that paper, cited as Zhou2020 cites it, would point a reader to the proof.

## Verified sound

Counts: 18 declarations of `Suggested.lean` read (10 definitions, 8 theorems; one
`noncomputable section`, no `variable`, every binder in its own signature; the elaborated types
recorded by the worker read for all 18 and equal to the README statements); 32 README sections
and 2 added units read; 33 source locators opened in 8 texts; 122 README Checks and the 4 Checks
of the units read, the values below recomputed; 86 supplier-section citations resolved in 13
roadmaps; 25 pinned library names opened.

Headline theorems (README Summary, statements 1–4). Stated: the isometry of A_Q(ℝ) with its
ordered cone, Lipschitz extension, Rademacher, the W^(1,2) criterion and the energy formula for
real values, ℱ ≤ ℱ̄ for convex integrands, the first inner variation, the half-space example. Not
statable, named in the module docstring with what is missing: the boundary double cover (3.3) and
the volume spectrum (3.5); checked at the pin: `Distribution.IsIntegerRectifiable` and
`Distribution.IsIntegralCurrent` are predicates on currents of an open subset of a
finite-dimensional inner product space, `TauCeti/Geometry/Manifold/Current/Mass.lean` has the mass
of real currents on a manifold, and nothing modulo p exists (C01 for the third item of the
docstring). No statable headline is absent, none is a stand-in; no `set_option`, no sorry'd data,
no `lemma`, no pull-request number, process word, machine path or gap wording in the README, the
Lean file or the units. Every Lean name is in the README and every backticked name of the
roadmap's own is declared.

### The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `qPoint`, `qDist`, `sortedValues`, `qDist_eq_dist_sortedValues` (1.1) | Q = 0; [[0]]+[[3]] vs [[1]]+[[1]]; 2[[0]]+[[1]] vs [[0]]+2[[1]] | both index types are one point, 0 = 0; monotone 1 + 4 = 5 on both matchings, sorted vectors (0,3), (1,1) at distance √5; G = 1 with equal supports | holds | none |
| splitting off the barycentre (1.1), G_s and ι (1.2) | T = [[0]]+[[2]], S = 2[[1]]; (T, 1), (S, −1) with T = [[1]]+[[3]], S = [[0]]+[[2]] | 2 = 2 + 2·0; cross formula 2 + 2 + 2·1 = 6, ι gives (‖(−1,1)‖², ‖(−1,1)‖², 2·1) summed = 6; positive part: G(T, 2[[1]])² = 4 ≤ 6 | holds | none |
| `exists_qLipschitz_extension` (1.3) | B = ∅; M < 0 with B nonempty; Q = 1, n = 1, one g for all P | clause guarded by `B.Nonempty`; hypothesis `qDist ≤ M < 0` is empty; \|g − P\| ≤ \|g − P₀\| + \|P₀ − P\| ≤ C(osc/2 + \|P − P₀\|) = C M_P for C ≥ 1 | holds; quantifiers as in DeLellisSpadaro2011 Theorem 1.7 (line 495–502) | none |
| component-wise extension (1.3, last Check) | f(k) = e₁+⋯+e_k on {0,…,n} | g_i(x) = min(min_(k<i) \|x − k\|, 1 + min_(k≥i) \|x − k\|), slope ±1 a.e., g_i(x) = \|x\| for x < 0 | holds | none |
| two-valued sections (1.4), homogeneity (1.5) | [a], [b] with b = −a; α = 0 at 0; special map at 0 | d = 0 and G = 0; u(0) free; (Q[[0]], ±1) one point | holds | none |
| `IsQStronglyDifferentiableAt`, `ae_isQStronglyDifferentiableAt` (1.6) | E = 0; [[x]]+[[−x]] at 0; [[0]]+[[\|x\|]] | 𝓝 0 is pure 0, condition is G(u x, Σ[[v_j]]) = 0; 2x²(1 + L²) ≠ o(x²); slopes {0,1} for h > 0 against {0,−1} for h < 0 | holds | none |
| graph current (1.8) | [[x]]+[[−x]] on [−1,1] | boundary δ_(1,1) − δ_(−1,−1) + δ_(1,−1) − δ_(−1,1); mass 2·2√2; graph maps all orientation preserving over Ω, so no cancellation in the area formula | holds | C01 |
| generalised-C¹ (1.10) | [[x]]+[[−x]] and ±√\|x\| against the remark before MinterWickramasekera2024 Definition 1.2 | (a), (b) hold, (c) Df¹ = −1 ≠ 1 = Df² on the right; for ±√\|x\| the four half-curves (±t, ±t²) are tangent to one line | holds | none |
| `IsQSobolevBound`, `MemQW1p`, `qDirichletEnergy`, `memQW1p_two_iff_sortedValues`, `qDirichletEnergy_eq_sum_of_sortedValues` (2.1) | Q = 0; m = 0; U unbounded with u ≡ Q[[0]]; ⇒ by duality; a(x) on a face a_i = a_(i+1) | both sides true, energy 0 = 0; ψ indexed by Fin 0, sums empty; left false (√Q ∉ L²), right true, and in the energy formula left ∞, right 0: `hU` is needed in both; \|a − sv\| − s\|v\| → −⟨a, v/\|v\|⟩ dominated by \|a\|, the cone spans ℝ^Q; ∇a_i = ∇a_(i+1) a.e. there, so ±∂_j a lies in the tangent cone and sup_T \|∂_j G(u,T)\| = \|∂_j a\| | holds | none |
| special Sobolev maps (2.2), Dir-minimizers (2.3) | ([[x]]+[[−x]], sign x); gluing on Ω″ | 2 + 2 + 0 = 4; Dir(w, Ω″) = Dir(v, Ω′) + Dir(u, Ω″ ∖ Ω′), ∂Ω′ null | holds | C03 |
| frequency (2.4) | square root; x² − y²; H_x(r) = 0 for one r | 2πr·r/(4πr²) = 1/2; D = ∫_(∂B_r) P ∂_r P = (2/r)H, I = 2; zero trace and minimality give u ≡ Q[[0]] on B_r, so the dichotomy is exhaustive | holds | none |
| nonconcentration (3.1), 𝐅 (3.2) | circle of radius s > r; δ_a, δ_b with d = 3 | arc 2s·arcsin(r/s) ≤ πr; f(a) = min(1, 3 − 1) = 1, f(b) = −1 | holds | none |
| double cover (3.3) with §G4l, §G4m | flat norm on 𝐈_(n+1)(M; ℤ/2); two small fillings; continuity of the section | F_M² = inf_Q M(T − 2Q) = M² (no (n+2)-chains); difference of mass ≤ 2C F < vol(M); Q(T) − Q(T′) − Q″ of mass ≤ 2C(F + F′), so the section is continuous on the ball 4C r < vol(M) | holds on a small enough ball, as the route says | none |
| B_n against Z_n (3.4) | S² (n = 1); T²; t ↦ U⌞{f < t} | Z₁ = B₁; S¹ × {0} a cycle off B₁; flat steps ≤ vol{s ≤ f < t} → 0, level sets of a Morse f being null and of finite Hⁿ | true, but the openness step has no supplier | S01 |
| widths (3.5, 4.1) | n = 2, t = 1/2; metric 4g; slices s ≠ s′ | 3π < 4π; masses × 4, balls of radius r/2; disjoint, masses add, → 2\|Sⁿ\| | holds | none |
| almost minimizing (4.2) | change of admissible metric, ε′ ≤ ε | 𝐅′ < ε′ ⇒ 𝐅 < ε, M(T_N) ≥ M(T) − ε′ ≥ M(T) − ε | holds | none |
| Allen–Cahn (4.3) | Guaraco's normalisation; tanh | σ_G = σ_W/2 and weight σ_G⁻¹√(W/2)\|∇u\| = σ_W⁻¹√(2W)\|∇u\| (Guaraco2018 line 397–404); −ε²u″ = u(1 − u²) = −W′(u) | holds | none |
| growth, ellipticity (5.2, 5.3) | \|z\|^p; q′ ≥ q | Hessian p\|z\|^(p−2)(\|ξ\|² + (p − 2)⟨z/\|z\|, ξ⟩²); s^q ≤ s^p + s^(q′) | holds; (1.11)₂ of DeFilippisMingione2025 has ν = 1 as the README says | none |
| `integralFunctional`, `relaxedFunctional`, `integralFunctional_le_relaxedFunctional` (5.1, 5.5, 5.6) | p = 1, p = ∞, q < p; F = 2z⁴ − 2z² + 1; Maniá at u = x | sublevels of a convex norm-lower-semicontinuous functional are weakly closed in any normed space, q plays no part; discriminant 20ν − 4, F(2^(−1/2)) = 1/2 < 1; 1/3 − 2/5 + 1/7 = 8/105 | holds; `W1p.value` and `W1p.gradient` are continuous linear maps into Lᵖ at the pin | none |
| `hasDerivAt_integral_comp_innerVariation` (6.2) | index check; n = 0; u arbitrary off Ω | ∂F[Du Dξ] = Σ (Duᵀ∂F)_(ji) ∂_i ξ_j, so the derivative is −Σ T_(ji) ∂_i ξ_j; both sides 0; Ψ_t(D) = D for small t, `measurable_fderiv` needs no regularity | holds; `hξc` follows from `hξD` and `hDc` | none |
| `altCaffarelliEnergy`, `altCaffarelli_halfSpace_stationary_iff` (6.2) | λ ≠ Q; n = 0 in the Lean indexing | 2λ²∫∂_nξ_n − (λ² + Q²)∫div ξ over {x_n > 0} = −2λ²I + (λ² + Q²)I = (Q² − λ²)I, I = ∫_(x_n=0) ξ_n; (Q² − λ²)ξ(0) | holds | none |
| area integrand, N = 1 (6.2, third Check) | general u ∈ C² | ∂_j W − ∂_j u·div(∇u/W) − Σ_i (∂_i u/W)∂_i∂_j u = −∂_j u·div(∇u/W) | holds | none |
| Möbius energy (7.1) | unit circle; corner | 2[−½cot(θ/2) + 1/θ]₀^π = 2/π, E = 4; 2st/((s² + t²)(s + t)²) > 0 of degree −2 | holds | none |
| §G4l (added unit) | p = 2, 3, 4 on the Möbius band; orientability of Σ; the route's residue sets | [[U]], only 0, c = 2; det TΣ ⊗ ν ≅ det TM restricted to Σ ≅ ν, so Σ is orientable and 2c[[Σ]] is a current; a jump of φ not divisible by p carries multiplicity ≥ 1 of A, so each residue set has perimeter < ε | holds | N02 |
| §G4m (added unit) | k = 0 on S¹, p = 2; T a cycle that is not a boundary | parity of θ constant on each arc and different on the two, F = d; the route never uses T ∈ B_k | holds as stated; stated too narrowly for 3.4 | S01 |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | HarmonicMapsDictionary §7.1 | open head of the pull request that adds it | yes: E/±1, fibre distance, norm, sign cover of a nowhere-zero section | earlier in the merge order; continuous and C^k sections there |
| 1.7 | Varifolds §§2.2, 2.3, 3.1 | main | yes | |
| 1.7 | GeometricMeasureTheory §2.2 | main | yes: graphs in every codimension | |
| 1.8 | GeometricCurrents §§G2, G6.1 | main | yes | |
| 1.8 | GeometricMeasureTheory §2.2 | main | yes | |
| 2.1 | PDE §§1.1, 1.2, 1.6 | main | yes | |
| 2.3 | PDE §§1.2, 1.6 | main | yes | |
| 2.4 | PDE §1.6 | main | yes | |
| 3.1 | GeometricCurrents §§G1, G4e | main | yes: mass measure modulo p | |
| 3.2 | Varifolds §§1.2, 1.3, 1.4, 2.2, 3.1, 5.2 | main | yes | |
| 3.2 | MathematicalStatisticsHigherOrderAndResampling §1.2 | main | yes: finite measures on a pseudometric space | |
| 3.2 | GeometricCurrents §§G4c, G4e, G6.1, G6.7 | main | yes | |
| 3.2 | GeometricMeasureTheory Layer 5 and §7.3 | main | yes | |
| 3.3 | GeometricCurrents §§G4e, G4f, G4h | main | yes: M²(T) = Hᵏ(Γ); B_k = ∂𝐈_(k+1); ∂ flat-continuous | |
| 3.3 | GeometricCurrents Layer G4, the added §§G4l and G4m | units of this package | yes: constancy with its converse; fillings of boundaries | ids free on main and at the three open revisions |
| 3.3 | CharacteristicClasses §1.5 | main | yes: w₁ as a pullback, values on the trivial and Möbius lines | |
| 3.4 | GeometricCurrents §§G4e, G4h | main | yes | |
| 3.4 | GeometricCurrents §G4m (used, not cited) | unit of this package | no: stated for boundaries, used for cycles | S01 |
| 3.4 | AlgebraicTopology §6.2 | main | yes | |
| 3.4 | PolyhedralAndCubicalComplexesDictionary §4.2 | open head of the pull request that adds it | yes: I(m, j), subcomplexes | earlier in the merge order |
| 3.5 | GeometricCurrents §§G1, G4e | main | yes | |
| 4.1 | GeometricCurrents §§G1, G4e, G4h, G6.1, G6.7 | main | yes | |
| 4.1 | Varifolds §1.4 | main | yes | |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §§4.1, 4.2 | open head | yes: X(j), n(i, j) | |
| 4.2 | Varifolds §§1.3, 2.2 | main | yes | |
| 4.2 | GeometricCurrents §§G1, G4e, G4g, G4h, G6.7 | main | yes: spt²(2[[σ]]) = ∅ is a Check of §G4g | |
| 4.3 | GeometricCurrents §G2 | main | yes | |
| 4.3 | Varifolds §§1.3, 1.4 | main | yes | |
| 4.3 | SobolevMapsBetweenManifolds §4.1 | main | yes | |
| 4.4 | Varifolds §§1.4, 2.2, 4.3, 9.1 | main | yes | |
| 4.4 | GeometricCurrents §§G6.1, G6.7 | main | yes | |
| 5.1 | SobolevMapsBetweenManifolds §1.2; PDE §1.1 | main | yes | |
| 5.2 | PDE §1.1 | main | yes | |
| 5.3 | EllipticSystemsAndElasticity §1.1 | main | yes | |
| 5.4 | PDE §1.2; SobolevMapsBetweenManifolds §1.2 | main | yes | |
| 5.5 | PDE §1.1; VariationalMethods §§1.1, 1.2 | main | yes | |
| 5.6 | VariationalMethods §1.2 | main | yes | |
| 6.1 | SobolevMapsBetweenManifolds §2.2; PDE §1.1 | main | yes | |
| 6.2 | MinimalSurfaces §2.1 | main | yes: div(Du/√(1 + \|Du\|²)) = 0 for u ∈ C²(Ω) | the roadmap is the folder RiemannianGeometry/MinimalSurfaces, cited in the README under that full name |
| 6.2 | GeometricMeasureTheory §2.2 | main | yes | |
| 6.2 | HarmonicMapsDictionary §4.3 (a Check) | open head | yes: S_u = ½\|du\|²g − u*h, and the derivative along the flow is minus ∫ S : ∇X, the sign of 6.2 | N01 |
| 7.1 | GeometricMeasureTheory §§1.1, 1.2 | main | yes | |
| §G4l (added unit) | GeometricMeasureTheory Layers 3 and 4 | main | yes | N02; GeometricMeasureTheory is already a supplier of GeometricCurrents and does not consume it |
| §G4m (added unit) | no other roadmap | n/a | n/a | needs GeometricCurrents' own G4a, G4c, G4e, G4f, G4g, G4h, each on main |

Prose citations outside the needs lines: AllenCahnPhaseTransitions §1.1 (an open roadmap, not a
supplier) states the class and the surface tension as 4.3 reports them, and no energy varifold;
LocalVariationalFieldTheory Layer 4 is "Noether I and symmetry currents"; DifferentialGeometry's
section "Rectifiable curves and geometric measure theory" names GeometricMeasureTheory as the
owner of arclength.

The added units: §§G4l and G4m take the next two ids after G4k, in the form of G4k (heading,
`*Needs:*`, `Checks:`); GeometricCurrents on main states constancy over ℝ and ℤ and a twisted
form for nonorientable submanifolds (G1, G2, G3) and nothing modulo p; they cite sources only by
locators the README gives; they carry no record line and no gap wording.

Ownership: searched main and the open heads by object for Q-valued maps, the frequency function,
sweepouts, the volume spectrum, almost minimizing varifolds, the Lavrentiev gap, inner variations,
the Möbius energy, constancy and fillings modulo p: no other owner.

Dependency check: `depcheck: 119 roadmaps, 537 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Section check: `sections: citations of roadmaps not on main read against the head of the open pull
request that adds each: HarmonicMapsDictionary …; PolyhedralAndCubicalComplexesDictionary …` and
`sections: 0 finding(s) … (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to
main) block)`.

Filed text: 25 sections compared; departures: none (board issue 41463; the rows `corrected: F01` for the frequency of the zero map, `corrected: N01` for the constant sequence of the relaxation and `corrected: N01` for the sign of the harmonic Check were checked against the mathematics in the table above; the filed two-valued sections are carried as the citation of HarmonicMapsDictionary §7.1, which has continuous and C^k sections and not measurable ones; the filed "support is the closure of the graph" of the graph current is carried as "carrier the graph", the same set relative to Ω × ℝⁿ for continuous f).

## Not verifiable

- Almgren1962 Theorem 2.4, DePauwHardt2014 Theorem 7.6, OHara1991 and HutchinsonTonegawa2000:
  recorded as uncertified; only the passages that cite them were opened (MarquesNeves2017 Section
  3.1, Guaraco2018 Section 3.4).
- The paper of Marques–Neves that Zhou2020 cites for the double cover is not among the sources;
  the statement of 3.3 was checked through the README's own route.
- Bishop2025, ChanFernandezRealFigalliSerra2026, DeLellisHirschMarcheseStuvard2022,
  DeLellisHirschMarcheseSpolaorStuvard2026, MarquesNeves2014 and MarquesNeves2016 were not opened
  again in this pass; the round-1 passes read them.
- No Lean was run. That the file elaborates rests on the worker's record of the elaborated types.

## Source issues

- **Gap** in Zhou2020 at Section 5, first paragraph (and the proofs in Section 1.3 that lift through it): the source says the Caccioppoli sets form a double cover of the mod 2 cycles Z_n(M; ℤ₂) under ∂; it should be a double cover of the boundaries, the component of 0, when H_n(M; ℤ₂) ≠ 0; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8ba9f84bcf7d5ec9c92fd69de7eb25680352925", "job": "RT-GeometricCalculusOfVariationsDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
