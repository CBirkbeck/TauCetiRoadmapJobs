<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43469#issuecomment-7978661407 -->
Red team round 2 pass b (claude) of 35f77c9

Verdict: needs_changes

**Source independence:** 11 passages compared with 10 sources, none shared beyond the six words a definition forces (the closest are §10.1 beside Man03 §5 and §6.1 beside EHK16 Definition 1.1, the same conditions in the same order); largest share KMOS07, 31 of 250 locators; contents compared with KMOS07 §4: independent (§§8.1, 8.2, 9.4 have no counterpart there, its §§4.4 and 4.6 have none here, and the functional precedes the blow-up here).

**Research link:** Layers 1–3 state the capacities and embedding functions of Abbondandolo–Benedetti–Edtmair 2025, Haim-Kislev–Ostrover 2026 and McDuff–Siegel 2025; Layers 5–6 the fillings and merodromies of Casals–Gao 2024; Layers 8–10 the monopole groups and homotopy types of Konno–Lin–Mukherjee–Muñoz-Echániz 2026 and Kang–Park–Taniguchi 2026. Rests on the README's references and the texts opened.

**Scope:** mainstream mathematics — Ekeland–Hofer, Math. Z. 203 (1990); Artstein-Avidan–Ostrover, IMRN (2014); Kronheimer–Mrowka–Ozsváth–Szabó, Ann. of Math. 165 (2007); Manolescu, Geom. Topol. 7 (2003). Only the last was verified, on the article's own running head; the others are as the manifest records them. No cited author is the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The filed citation of CotangentLagrangian §2.3 for symplectic embeddings is carried nowhere in the package

   A reader who follows the filed text to its suppliers finds one of them missing, and nothing in the
   package says why. The filed text (board issue 41461, "Builds on", and the Needs line of "Gromov
   width") cites "SymplecticGeometry/CotangentLagrangian §2.3 (symplectic embeddings)". The README
   names CotangentLagrangian throughout Layer 6 and in its contracts (§§1.4, 2.2, 4.1, 4.2, 4.5 and 4.7) and §2.3 nowhere; §1.2
   defines symplectic embeddings from `TauCeti.SmoothTwoForm.IsSymplecticMap` and Mathlib's
   `Manifold.IsSmoothEmbedding` and is silent on that section. The design's report lists the citation
   among its doubts ("that section is tangent-image predicates"), and the package's table of the filed
   text gives the Gromov width the row "reworded" with no word of it. A doubt is reported, and the
   citation stays: this is the case of the two citations the first round restored (SymplecticFieldTheory
   §6.1 and CombinatorialHeegaardFloer), and the same treatment settles it.

   I opened the section on main. CotangentLagrangian §2.3, "Tangent-image predicates and embeddings",
   states the predicates of a map into a manifold with a nondegenerate two-form (symplectic, isotropic,
   coisotropic and Lagrangian tangent images; the first is
   `TauCeti.SmoothTwoForm.IsNondegenerate.HasSymplecticTangentImages`, which I read at the pin: every
   tangent image meets its symplectic orthogonal in zero) and Lagrangian embeddings and immersions. It
   does not state form-preserving embeddings between manifolds of the same dimension, so the design is
   right that it cannot stand on a Needs line as the supplier of the definition. It is the neighbouring
   notion, though, and the two meet: a symplectic embedding in the sense of §1.2 has symplectic tangent
   images in the sense of that section.

   The smallest repair is one sentence of comparison, as §5.2 has for CombinatorialHeegaardFloer §3.11.
   In §1.2, after the definition: CotangentLagrangian §2.3 states the tangent-image predicates of a map
   into a symplectic manifold and Lagrangian embeddings; a symplectic embedding here has symplectic
   tangent images in its sense, each tangent image being the whole tangent space, whose orthogonal is
   `0`, and is not defined there. Add §2.3 to the contract entry of CotangentLagrangian as a comparison
   of which nothing is used, and give the citation its row in the table of the filed text. Tested on
   both sides: for the inclusion `B(1) ⊂ ℂⁿ` the differential is the identity, the tangent image is
   `ℂⁿ` and its `ω₀`-orthogonal is `0`, so the sentence holds; and `ℝⁿ ⊂ ℂⁿ` is a Lagrangian
   embedding of that section that pulls `ω₀` back to `0`, so the section's embeddings are not those of
   §1.2 and the citation is a comparison, not a supplier.

**Summary.** One finding (P2), a citation of the filed text that the package carries nowhere; one
small correction and three format notes, none blocking. The three findings of the first round are
repaired at this head, and the repairs introduced no error I could find: the new existence
statement of §6.2 was recomputed step by step and its four new supplier sections were opened. No
stated result was found false; the two Lean theorems are true as typed; every supplier section and
every pinned declaration exists where it is cited; the dependency and section checks are clean.

Source independence: 11 passages compared with 10 sources, none shared beyond the six words a definition forces (the closest are §10.1 beside Man03 §5 and §6.1 beside EHK16 Definition 1.1, the same conditions in the same order); largest share KMOS07, 31 of 250 locators; contents compared with KMOS07 §4: independent (§§8.1, 8.2, 9.4 have no counterpart there, its §§4.4 and 4.6 have none here, and the functional precedes the blow-up here).

Research link: Layers 1–3 state the capacities and embedding functions of Abbondandolo–Benedetti–Edtmair 2025, Haim-Kislev–Ostrover 2026 and McDuff–Siegel 2025; Layers 5–6 the fillings and merodromies of Casals–Gao 2024; Layers 8–10 the monopole groups and homotopy types of Konno–Lin–Mukherjee–Muñoz-Echániz 2026 and Kang–Park–Taniguchi 2026. Rests on the README's references and the texts opened.

Scope: mainstream mathematics — Ekeland–Hofer, Math. Z. 203 (1990); Artstein-Avidan–Ostrover, IMRN (2014); Kronheimer–Mrowka–Ozsváth–Szabó, Ann. of Math. 165 (2007); Manolescu, Geom. Topol. 7 (2003). Only the last was verified, on the article's own running head; the others are as the manifest records them. No cited author is the pull request's author.

## The findings of the first round, at this head

| earlier remark | state | witness at this head |
|---|---|---|
| pass a, F01 (§3.3 gave the filed name "infinite staircase" to CGHMP's weaker notion) | repaired | §3.3, lines 534–541: "has an infinite staircase if on some bounded interval it is piecewise linear with infinitely many corners, its pieces alternate … and the corners accumulate at a single point `a_acc`"; CGHMP's notion is "an infinite staircase in CGHMP's sense". The second Check (lines 545–547) is the filed Check 3. MSi25 §1.2b exists under that label (MSi25 line 191) and describes the zigzag, its accumulation point and the outer and inner corners (MSi25 lines 203–219). Model recomputed: `½ + ⅛ + ⋯ = ⅔`, limit `5/3`, `a_acc = 2` |
| pass b, F01 (§6.2 asserted surgery data for every compressing disk on supports that do not state it) | repaired | lines 1048–1094: "The section states, to be proved: surgery data exist for every `L`-compressing disk `D` that meets the closure of `L` only in `γ`", in two steps with routes. I opened the four new supplier sections (table below) and recomputed the route (adversarial table, rows 6.2) |
| pass b, F02 (SymplecticFieldTheory §6.1 and CombinatorialHeegaardFloer not carried) | repaired | the Needs line of §5.5 (line 962) has SymplecticFieldTheory §6.1 and the last Check of §5.5 compares the two notions; §5.2, lines 783–786, cites CombinatorialHeegaardFloer §3.11, and both have contract entries |
| pass a, C01 (scaling Check of §2.5) | repaired | lines 462–466; `h_s(y) = s h(y/s)` recomputed (adversarial table); one question on the attribution, below |
| pass a, C02 (Lipschitz) | repaired | line 288: "`C¹` on each of finitely many closed intervals covering a period" |
| pass a, N01 and pass b, N03 (Layer 10 Dependencies) | repaired | line 1904: "Layer 8; FourManifolds §4.1; …" |
| pass a, N02 (HeegaardFloer §4.6f on the Needs line of §1.1) | disputed; the reason holds | §1.1 defines the ball and the cylinder in `(ℂⁿ, ω₀)`, and Convention 1 takes `ω₀` "as in HeegaardFloer §4.6f"; the entry is true |
| pass b, C01 (gloss of `TauCeti.IsHZNormalized`) | repaired | lines 209–210: "vanishes on a nonempty open subset of `U`"; the field `exists_isOpen_eqOn_zero` at the pin asks `U ⊆ W` (`TauCeti/Geometry/Symplectic/Capacity/HoferZehnder.lean`) |
| pass b, C02 (GH18 locator) | repaired | line 450: "GH18 §1, (1.3) and Example 1.8 (1.12)"; Example 1.8 and (1.12) are at GH18 lines 260–287 |
| pass b, C03 | settled with pass a, F01 | as above |
| pass b, C04 (which way the twist goes) | repaired | lines 700–701: "the trivialization whose section `s_{τ′}` is `z` times the product one gives `1`" |
| pass b, N01, N02, N05 | repaired | line 933 ("every homogeneous `x`"); lines 87–88 (closed ball, cylinder, polydisc); line 1173 (`ℰ` for the local system) |

## C01 — "Full packing" is attributed to MSi25, which does not use the word

In §3.2 (line 519) the sentence "For a full packing, `D` is a finite disjoint union of balls" ends
with the citation "(MSi25 Theorem A and §1.2)". MSi25 Theorem A(i) has "full filling", glossed there
as domain and target of arbitrarily close volume (MSi25 lines 304–305), and that supports the
definition before it; the word "packing" occurs nowhere in the text of MSi25 (searched whole). The
term is the filed text's (board issue 41461, "Full filling") and standard. Put the citation after
the first sentence, which it supports, and leave the sentence on packings without it, or give it a
source that has the term.

## N01 — Three contract headings (`From TauCetiRoadmap.CotangentLagrangian`, `…ContactGeometry`, `…HamiltonianReduction`) drop the namespace `SymplecticGeometry` under which these roadmaps stand; CotangentLagrangian's own README writes `TauCetiRoadmap.SymplecticGeometry.ContactGeometry`.

## N02 — §1.2 rests the failure of "`1`-normalized implies normalized" on a Check of §1.4, and §1.4 needs §1.2; the pointer is a remark and creates no cycle, but saying "(used by this remark only)" there, or moving the capacity `d` into §1.2, would keep a consumer of §1.2 from reading §1.4 as a prerequisite.

## N03 — Four rows of the package's table of the filed text record a correction the design made on its own doubt, without a review to point to ("Liouville manifold", the first Check of "Monopole Floer chain complex", the pseudo-index, the merodromy form). I checked each on the mathematics (under Verified sound), so the port's rows can say that the filed wording was found false or imprecise there and name this review.

## Declarations of `Suggested.lean`

Context: section `ClosedCharacteristics` has `variable {ι : Type*} [Fintype ι]` and nothing else;
`closedEllipsoid` carries its own binders. The elaborated types supplied with the package were
compared with the statements below; no declaration needs a standing hypothesis that is not in its
own signature.

| declaration | section and context | README | values computed on each side | result |
|---|---|---|---|---|
| `closedEllipsoid a` (def) | Layer 1; `{ι} [Fintype ι] (a : ι → ℝ)` | §1.1, `Ē(a)` for finite positive `a` | `ι` one point, `a = π`: `π‖z‖²/π ≤ 1`, the closed unit disc of area `π = a`; `ι` empty: the sum is `0 ≤ 1`, the whole space | agrees |
| `IsGeneralizedClosedCharacteristic K γ T` (structure, six `Prop` fields) | Layer 2 | §2.1 | unit disc, `γ = e^{2πit/T}`: `γ̇ = i·(2π/T)γ`, `v = (2π/T)γ`, `Re⟪v, y − γ⟫ ≤ (2π/T)(‖y‖ − 1) ≤ 0`; reversed loop: `v = −(2π/T)γ`, value `+2π/T` at `y = 0`, excluded; constant loop excluded by `exists_ne` | orientation `J N_K` pinned |
| `closedCharacteristicAction γ T` (def) | Layer 2 | §2.1 | same loop: `−i γ̇ = (2π/T)γ`, integrand `2π/T`, `½ · T · 2π/T = π`; over `[0, 2T]`: `2π` | agrees |
| `ehzCapacity K` (def) | Layer 2 | §2.2 | `Ē(1, 2)`: infimum of `{1, 2, 2, 3, …}` is `1`; a set with no such loop: `sInf ∅ = 0` (outside the convex bodies the README uses) | agrees |
| `exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid` | `ha : ∀ j, 0 < a j` explicit; `hγ` | §2.1 | frontier is `{q = 1}`; normal cone the ray of `∇q`, so `γ̇ = s J∇q(γ)`, `s ≥ 0`; `Re⟪∇q(z), z⟫ = 2q = 2`, action `σ(T) = ∫₀ᵀ s`; `σ(T) = 0` would make `γ` constant on `[0, T]`, hence everywhere; `z_j(T) = z_j(0)` gives `σ(T)/a_j ∈ ℤ` where `z_j(0) ≠ 0`, and some `z_j(0) ≠ 0` on the frontier. `ι` empty: frontier of the whole space is empty, vacuous | true as typed |
| `ehzCapacity_closedEllipsoid` | `[Nonempty ι]`, `ha` | §2.2 | circle of an index `j₀` of least `a_j`: `‖z‖² = a/π`, period `a`, action `½ · (2π/a)(a/π) · a = a`; lower bound from the theorem above; `⨅` over a finite nonempty type is the minimum | true as typed |

Neither theorem follows from one tactic or one library lemma (the first needs uniqueness of
absolutely continuous solutions of `ż_j = (2πi s/a_j) z_j`; Mathlib's
`AbsolutelyContinuousOnInterval.ae_differentiableAt` is for real-valued functions only, so even the
almost-everywhere derivative of the vector-valued loop is work). Nothing mirrors a Check, restates a
definition or computes a small value: no padding. Headline facts, from the Summary: the ellipsoid
value (stated); the gauge change of §8.4 and the exclusion of §9.2 (named in the module docstring
with the missing carriers: at the pin `TauCeti.SpinCStructure.halfSpinorBundle` is the rank-four
construction, and there is no blown-up configuration space). No `set_option`, no sorry'd data, no
`lemma`; four Mathlib imports.

## Adversarial pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions 1–2 | `ω₀(1, i)`; `H = π‖z‖²` | `Im(1̄·i) = 1`; `X_H = −J∇H = −2πi z`, period `1`; DGFloer §7.5 writes the same field as `2π(p∂_q − q∂_p)` | agree, also with the supplier | none |
| Convention 8, §8.4 | `F = −2πi ϕ` | `c₁ = [(i/2π)F] = [ϕ]` | agree | none |
| 1.1 | `N_k(1, 2)`; ball; cylinder; volume | `1, 2, 2, 3, 4, 4`; `⌈k/n⌉πr²`; `kπr²`; `vol E(1, x) = x/2` | agree | none |
| 1.2 normalized ⇒ `1`-normalized; converse for `n = 1` | `E(a)`, `m = min a_j`; `n = 1` | `m ≤ c(E(a)) ≤ m`; `Z²(1) = B²(1) = E(π)`, so `c = π` | agree | none |
| 1.2 inscribed-ball function | `S = diag(2, ½)` on the first factor | `ρ(S(B(1))) = ½`, would give `π ≤ π/4` | not a capacity, as said | none |
| 1.3 | `(M, sω)`; `B²(r)` | `B(r) ↪ (M, sω)` iff `B(r/√s) ↪ (M, ω)`; area `πs² ≤ πr²` | agree | none |
| 1.4 the capacity `d` | bounded→bounded, bounded→unbounded, unbounded→unbounded; unbounded→bounded | `c_Z ≤ c_Z`, `c_Z ≤ 2c_Z`, `2c_Z ≤ 2c_Z`; impossible; `d(B) = π`, `d(Z) = 2π`, `d(E(a)) = min a_j` | `1`-normalized, not normalized | N02 |
| 1.5 | `F = f(π‖z‖²)`; scaling; flipped convention | angular speed `2πf′`, period `1/|f′| > 1`; `X_{sF}` for `sσ` is `X_F`; `max F − F` is the usual admissible function, same supremum | agree with the pinned predicate | none |
| 2.1 Checks | ball; ellipsoid flow; polydisc face; linear symplectic `A`; reversal | `πr²`; `½ · 2 · T = T`; `½ · 2π = π`; `J A^{−T} = A J` from `AᵀJA = J`; `⟨−Jγ̇, γ⟩ = ω₀(γ, γ̇)` | agree | none |
| 2.2 sandwich; `P̄(π, π)`; `c_SH` | `K_s ⊂ K′ ⊂ int K ⊂ int K″ ⊂ K_t`; DGFloer's conventions | `s²c ≤ c(int K) ≤ t²c`; `B⁴(1) ⊂ P ⊂ Z(1)` gives `π`; DGFloer §7.4: `c = 0` for `∂_s H_s ≥ 0`, `𝒜_{H+δ} = 𝒜_H − δ`; §7.5: `SH^{=0}_n(D²ⁿ) = ℤ` in degree `n` | agree with the supplier's signs and degree | none |
| 2.3 | fixed point; sphere of `ℂᵏ`; `S¹/(ℤ/2)` | section of `X_{hS¹} → BS¹`, all `u^j ≠ 0`; `u^{k−1} ≠ 0 = u^k` in `H*(ℂP^{k−1}; ℚ)`; `ℤ[x]/(2x)`, all powers nonzero over `ℤ`, `1` over `ℚ` | agree; GR24 line 93 has the convention one less, as said | none |
| 2.4 | mode `k` of either sign | `−Jẋ = 2πk x`; `πk‖x_k‖² = ±½ · 2π|k|‖x_k‖²` | agree | none |
| 2.5 | `H_s = s²H(z/s)`; `h_s(y) = s h(y/s)`; cylinder | slope `a` kept; `A_{H_s}(sx) = s²A_H(x)`; `h_s` has the form of `Γ_{H_s}` and vanishes where `A_{H_s}(y) ≤ 0` or `‖y‖ ≥ sρ`; `sξ ∩ h_s(S⁺) = s(ξ ∩ h(s⁻¹S⁺))`; `E(πr², R, …) ⊂ Z ⊃` bounded sets in `P(πr², R, …)`, both `kπr²` for large `R` | agree | question below |
| 3.1–3.2 | rescaling; ball; MS12; `P(1, 1)` | `(E(1, x), sω₀) ↪ X` iff `E(1, x) ↪ (X, ω/s)`, volume `s²x/2`; `√x ≤ c ≤ x`; `Ē(π, πa) ↪ Ē(πµ, πµ)`; ball volume `≤ ½ < 1` | agree | C01 |
| 3.3 | dyadic model; integer corners; constant | `5/3`, outer corners `2 − 2^{−k−1}`, `k` even; one corner per unit interval, none accumulate; no corner | yes; CGHMP's sense only; neither | none |
| 3.4 | `λω ⊕ ω₀` | rescale by `1/λ`: `E(1/λ, x/λ) × ℂ^N ↪ (X × ℂ^N, ω ⊕ ω₀/λ) ≅ (…, ω ⊕ ω₀)` | agree | none |
| 4.1 | disc, `z^d`; twist; conjugate | `d` zeros of index `+1`; `+d`; `−1` for `z̄` | agree | none |
| 4.2 | difference of two chains; `S³`; `S¹ × S²` | a cycle, torsor over `H₂(M)` in every dimension; one point; empty | agree with the open EmbeddedContactHomologyDictionary §1.4 | none |
| 4.3 | change of `τ`; independence of the representative | `+Σ m_i d_i − Σ n_j e_j` (boundary covers `β_j` with degree `−n_j`); the number is the relative Euler class of `(det E, s_τ)` on the class of `f` in `H₂(M, |α| ∪ |β|)` | agree; same sign as the supplier's (2.6) form | none |
| 5.1 | unknot; triple point | `y = ∓3x(1 − x²)^{1/2}`, `(f₊ − f₋)″(0) = −6`; second derivatives `2, 4, 2`, chords `1, 1, 2` | agree | none |
| 5.2–5.3 | unknot; one base point; two base points; the `4/3` front | `tb = 0 − 1`, `rot = 0`; cusps give `U − D = −2 rot`, so the jumps `m(t⁻) − m(t⁺)` sum to `−2 rot`; jumps `−2, 2`, degree `3 − 0 + 1 − 1 = 3`; `z = z₀ + y₀(x − x₀) − ¾|x − x₀|^{4/3}` | agree | none |
| 5.3 crossing degree | branches of slopes `s₁ < s₂` | left of the crossing `s₁x > s₂x`: the more negative slope is on top, `I = 1`, degree `m(a₋) − m(a₊)` | agree | none |
| 5.4 | `|t| = 1`; odd `a`; unknot | `∂(ta − at) = −t∂a − (∂a)t`; `[a, a] = 2a²`, nonzero mod 2; `|∂a| = 0 = |a| − 1` | agree | none |
| 5.5 | unknot over `𝔽₂`, `ℚ`; ungraded `ε(a) = 1` | `1 + ε(t)⁻¹ = 0` gives `ε(t) = 1`, resp. `−1`; `ε([a, a]) = 2 ≠ 0` | agree; the new comparison Check holds | none |
| 6.1 | direction of a cobordism | EHK16 Definition 1.1 says "from `Λ₊` to `Λ₋`" and a filling is "from `Λ` to `∅`" (EHK16 lines 55–68) | same direction as the README | none |
| 6.2 local model | `x = ae^{iφ₁}`, `y = ae^{iφ₂}`; `(I, θ)` coordinates | `λ₀ = ½a² d(φ₁ + φ₂) = ½|w| d arg w`; `dI₂ ∧ d(θ₁ + θ₂) + d(I₁ − I₂) ∧ dθ₁ = dI₁ ∧ dθ₁ + dI₂ ∧ dθ₂`; on `µ = 0`, `|y|²/2 = |w|/2` | agree | none |
| 6.2 normal form | linear data at `p ∈ γ`; the two translations | `T_pD + T_pL = (T_pγ)^ω`, of dimension 3; `ω(n_D, n_L)` depends on `n_L` mod `γ̇` and is nonzero, so its sign picks a side; the choices of `f` form an affine space, so the bundle map exists; in `T*(ℝ × S¹)` with coordinates `(s, θ; p_s, p_θ)`, exchanging `(s, p_s)` for `(p_s, −s)` makes the conormal bundle `{s = 0, p_θ = 0}` the zero section, whose fibres over the circle `{p_s = 0}` contain `{p = 0}`; each translation is by `−df` with `df = 0` and vanishing Hessian on the circle, so it fixes the other surface pointwise | the route holds | none |
| 6.2 closure hypothesis | `L` accumulating at an interior point `q` of `D` | `Φ⁻¹(q)` would be a limit of the closed set `A_{ℓ₊}` inside `int A_{δ₊}`, which is disjoint from it | needed, as said | none |
| 6.2 balanced model; assembly | graphs `h`, `g`; tube of width `η` | winding `−1` on `Ω₁`, `+1` on `Ω₂(s)`, `∫_{Ω₂(s)} ≥ ∫∫ dy dx/(4ε² + y²)^{1/2} → ∞`; tube weight `O(η log(ε/η))`; `(|x|² + |y|²)² = 4µ² + 4|π|²`, so `(π, µ)` is proper; `(rx, ry)` scales `π` and `µ` by `r²`, so `U` is contractible | agree | none |
| 6.2 exactness | `∮_C ½|w| d arg w` | `= ½∫ wind_C |w|⁻¹ dA`, the circle `|w| = δ` contributing `wind_C(0)πδ → 0` | agree | none |
| 6.3 | disc with two marked points; triple `(L, ∂L, P)` | `H₁ ≅ H̃₀(two arcs) = ℤ`, `A_η = v₁/v₂`; `H₀(∂L, P) = 0`, so onto; rank `b + t − 1`; CW Definition 4.10 uses `H₁(L ∖ T, Λ ∖ T)` and framings on the components of `Λ ∖ T` (CW lines 2344–2363) | agree with the source's form | none |
| 7.1 | `ℂⁿ`; `T*M`; `T*ℝ`; symplectization; open disc | flow `e^{t/2}z`; `(q, e^t p)`; `Z = 0` on the zero section, which a domain boundary cannot cross; at a minimum of `s` on a domain `ds` is a nonnegative multiple of the inward conormal, against `ds(∂_s) = 1` with `∂_s` outward; exit in finite time | agree | none |
| 7.2 | exact polygon; `R_{k+1}` | `Σ_i (f_i(x_{i+1}) − f_i(x_i)) = Σ_j (f_{j−1} − f_j)(x_j)`; `k − 2` | agree | none |
| 8.1–8.3 | `e₁e₂e₃`; Coulomb projection; `S³ ⊔ S³` | `(e₁e₂)²e₃² = (−1)(−1) = 1`; `d*(a − dGd*a) = 0`; stabilizer `(1, e^{iθ})` | agree | none |
| 8.4 gauge change | `β ↦ β − 2h` | `¼∫h ∧ (2F₀ + dβ) = ½∫h ∧ F₀`; `½(2πi)(−2πi) = 2π²` | agree | none |
| 8.4 gradient | variation `c` | `−¼∫c ∧ (F + F₀) − ¼∫c ∧ (F − F₀) = −½∫c ∧ F = ½⟨c, ∗F⟩`; `D_{B−u⁻¹du}(uΨ) = uD_BΨ` | agree | none |
| 8.5, 9.1 | blow-down; `m`-fold eigenvalue; two flat connections | inverse `(B, ‖Ψ‖, Ψ/‖Ψ‖)`; `ℂP^{m−1}`, normal Hessian `λ′ − λ` and `λ`; `u = e^{−f}` | agree | none |
| 9.2 | `λ₁ > λ₂`; normal operator | `ψ → φ₁` at `−∞`, `φ₂` at `+∞`; `λ₁ > 0 > λ₂`: kernel `0`, cokernel spanned by `exp(∫Λ)`; both positive: invertible | agree | none |
| 9.3–9.4 | type of every matrix entry; `S³` | `∂^u_o ∂̄^s_u : C^s → C^u → C^o`; `i : C^s ⊕ C^u → C^o ⊕ C^s`, `p : C^o ⊕ C^u → C^s ⊕ C^u`; gradings force `j = 0`; countable against uncountable | agree | none |
| 10.1 | linear flow; fixed points | `e^{−tA}` expands `V⁻`, `N/L ≃ (V⁻)⁺`; `(N/L)^G = N^G/L^G` with the convention for `∅` | agree | none |
| 10.2 | `(V_i⁺ ∧ X, q + e_i)`; Man03's `Σ^{−E}` | `[kV⁺ ∧ V⁺ ∧ X, (k + 1)V⁺ ∧ X]` contains the identity; `(E⁺ ∧ X, 2 dim E, 0) ≅ (X, dim E, 0)` | agree | none |
| 10.3 | `V = ℝ`, `l = −1`; flat ball; splitting; `n` | `ẋ = x`, index `S¹`, desuspended `S⁰`; `(ρ̂(e₁) + iρ̂(e₂))v = 0` iff `ρ̂(e₁)ρ̂(e₂)v = −iv`, and `e₁e₂` anticommutes with `e₁e₃`; `(zg̃)^p = z^pc = 1`; `H¹(Y; ℚ) = H²(Y; ℚ) = 0` gives `H²_c ≅ H²` over `ℚ` | agree | none |

## Supplier citations

Read this round on main, and for EmbeddedContactHomologyDictionary at the head of its open pull
request (ad50762), which stands directly before this roadmap in the merge order.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.3, 1.4 | HeegaardFloer §4.6f | yes | yes | "4.6f Nonsqueezing"; heading and title read |
| 1.2 | HeegaardFloer §4.1 | yes | yes | "Symplectic and almost-complex foundations" |
| 1.5 | DGFloer §§6.0–6.1, 6.5 | yes | yes | Hamiltonian fields, periodic orbits, almost existence and capacities |
| 1.5 | HamiltonianReduction §R1a.4 | yes | yes | "Common compact-support flux" |
| 2.1 | ConvexAnalysisAndDuality §3.7 | yes | yes | "Tangent and normal cones" |
| 2.1, 2.4 | DGFloer §§6.1, 6.4 | yes | yes | action functional; hypersurfaces |
| 2.2 | DGFloer §§7.4–7.5 | yes | yes | read in full: `FC^{<b}(H)`, the estimate with `c = 0` when `∂_s H_s ≥ 0`, the zero-energy part with the windows `(−ε, ε)` and `(ε, ∞)`, the ball Check |
| 2.3 | GeneralizedCohomology §5.7 | yes | in part | its Borel cochains are for torus actions with coefficients in ring spectra; the rational singular cohomology of the Borel space rests on AlgebraicTopology §2.1, which the line also cites |
| 2.3, 4.1, 4.3, 8.2 | CharacteristicClasses §§2.2–2.3, 3.0 | yes | yes | Euler class and primary obstruction; local indices and the Euler number; `c₁` as an Euler class |
| 2.3, 4.1, 4.2, 6.2, 6.3, 8.1 | AlgebraicTopology §§2.1, 2.6, 6.4, 6.5 | yes | yes | relative chains, local systems, Poincaré–Lefschetz duality, linking forms |
| 4.2 | ContactGeometry §2.1 | yes | yes | the Reeb field |
| 4.2 | EmbeddedContactHomologyDictionary §§1.3, 1.4 | yes (open head) | yes | §1.4 read: weighted links, `H₂(Y, α, β)`, the chain-level set, nonemptiness, the free transitive action, concatenation |
| 4.3 | EmbeddedContactHomologyDictionary §3.1 | yes (open head) | yes | read: zeros of a section of `f*ξ` with winding zero relative to `τ`, for positively transverse weighted links |
| 5.1 | ContactGeometry §5.3 | yes | yes | "Legendrian submanifolds and one-jet spaces" |
| 5.4 | DGAInfinity §1.1 | yes | yes | DG algebras |
| 5.4 | SymplecticFieldTheory §§0.3, 0.5 | yes | yes | free supercommutative algebra; odd derivations |
| 5.5 | SymplecticFieldTheory §6.1 | yes | yes | read: augmentations `ε : A → ℚ` of a chain algebra and `I/I²`; only the notion is used |
| 5.2 (prose) | CombinatorialHeegaardFloer §3.11 | yes | yes | read: bidegrees of `λ±` through the Thurston–Bennequin and rotation numbers of the grid; comparison only |
| 6.1, 6.2 | CotangentLagrangian §2.2 | yes | yes | "Exact Lagrangians and basic examples" |
| 6.1, 7.1 | ContactGeometry §§4.1, 4.3 | yes | yes | symplectization; Liouville collars |
| 6.2 | CotangentLagrangian §1.4 | yes | yes | read: fibre translation by `α` changes `ω` by `−π*dα`, symplectic exactly when `dα = 0` |
| 6.2 | CotangentLagrangian §4.1 | yes | yes | read: `dβ = η − r*(i*η)` on a fibrewise star-shaped tube, `β` zero as a full tensor along `Q` |
| 6.2 | CotangentLagrangian §4.2 | yes | in part | read: stated for a compact embedded `Q`; the route says so and uses the argument for a disk whose forms already agree near its boundary |
| 6.2 | CotangentLagrangian §4.5 | yes | yes | read: compact boundaryless `Q` (here the circle `γ`), a symplectic bundle isomorphism over a diffeomorphism, realized by a symplectomorphism of neighbourhoods with that derivative |
| 6.2 | HamiltonianReduction §§R1a.1, R1a.4 | yes | yes | Hamiltonian paths; common compact support |
| 6.3 | SmoothBundlesConnections §B5.2 | yes | yes | holonomy and flat connections |
| 6.3 | ClusterAlgebras §§1.1–1.2 | yes | yes | exchange matrices; seeds |
| 7.1 | WrappedFukayaCategoriesDictionary §§1.1, 3.1 | yes | yes | Liouville manifolds; sectors |
| 7.1 | DGFloer §6.2 | yes | yes | Liouville domains |
| 7.2 | FukayaTheory §§2.1–2.2 | yes | yes | "Universal domains and gluing data"; "Nonlinear CR section and linearization" |
| 7.2 | WrappedFukayaCategoriesDictionary §§3.1, 4.1, 6.2 | yes | yes | sectors; stops; Floer data for stopped sectors |
| 7.2 | HamiltonianFloerOperations §2.2; PseudoholomorphicCurveAnalysis §2.2; HeegaardFloer §5.2 | yes | yes | perturbation data; totally real embeddings; the strip complex |
| 8.2, 8.4, 9.2, 10.3 | SpinGeometry §§3.1–3.3, 6.1, 6.3 | yes | yes | Clifford bundles and modules, compatible connections, Dirac operators, Lichnerowicz |
| 8.2, 10.3 | FourManifolds §4.1 | yes | yes | "Spinᶜ, Wu and torsion" |
| 8.2 | SeibergWittenTheory §§1.2–1.4 | yes | yes | "The spinor bundles", "Spinᶜ connections", "Curvature normalization" |
| 8.3 | SeibergWittenTheory §§1.2, 4.1, 4.3 | yes | yes | "The spinor bundles", "Sobolev completions", "Global Coulomb gauge" (four-dimensional; used for the determinant-line identification, the completions and as the model of the gauge fixing) |
| 8.4 | SeibergWittenTheory §1.4 | yes | yes | "Curvature normalization": the convention `F_{B^t}` against `c₁(s)` that the functional's gauge change uses |
| 8.5 | SeibergWittenTheory §10.1 | yes | yes | "The parametrized real blowup" |
| 9.2 | SeibergWittenTheory §1.2 | yes | yes | "The spinor bundles" |
| 8.3 | SmoothBundlesConnections §B4.2 | yes | yes | the gauge group |
| 9.2, 9.3 | HeegaardFloer §§2.4, 2.2 | yes | yes | trajectory path charts; determinant lines |
| 10.2 | GeneralizedCohomology §§2.4, 5.1 | yes | yes | stable category; finite spectra |

Where a row says "heading and title read" or gives only the title, I confirmed this round that the
section exists under that title; its content was read by the first round, whose tables I did not
find wrong at any section I reopened.

Dependency check:

    depcheck: 86 roadmaps, 346 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
    sections: 0 finding(s) against 50296bc5508d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 6 of 6 (4 definitions, 2 theorems), with their elaborated types; table above.
- Targets read: all 39 numbered sections with every Check, the Conventions, Scope and ownership,
  the supplier contracts and the references; every line of the README and of the Lean file.
- Checks tested: every Check with computable content recomputed (the adversarial table gives the
  values); none false, none vacuous for the wrong object.
- Locators opened this round: 14, in 11 sources: MSi25 §1.2b, (1.2.3) and Theorem A; GH18
  Example 1.8 (1.11)–(1.12); CW §4.5, §4.6.1 and Definition 4.10, Theorem 1.1 (printed pp. 3–4),
  §1.2 (printed pp. 3 and 5); EHK16 Definition 1.1; AAO08 Theorem 1.3; CHLS07 §2.3.1; GR24 §1.2 and
  Theorem 1.2; KMOS07 §4.1 and its table of contents; Man03 §5 and Theorem 4; PT20 Lemma 4.11. All
  support what they are cited for, C01 aside.
- Pinned declarations: the 24 Tau Ceti and 4 Mathlib declarations the contracts name were found in
  the files named; `TauCeti.IsHZNormalized`, `TauCeti.SmoothTwoForm.IsContractibleHZAdmissible`
  and `TauCeti.SmoothTwoForm.IsNondegenerate.HasSymplecticTangentImages` were read in full.
- Sibling citations: 38 rows above, 22 roadmaps, every cited section id found.
- The five statements planned for suppliers stand as §§4.1, 4.2, 8.1, 10.1 and 10.2, each with a
  Needs line and a sentence saying where it belongs; `additions.json` has the five records with
  this roadmap as supplier; no gap wording anywhere.
- Ownership, by object, on main and at the open heads: Gromov width, Ekeland–Hofer capacities,
  Chekanov–Eliashberg algebra, Conley index, infinite staircase, merodromy, Chern–Simons–Dirac
  functional and Maslov potential have no other owner. "Rational homology sphere" is used on main
  (HeegaardFloer, GraphManifolds, CombinatorialHeegaardFloer) and defined nowhere. "Relative Euler
  number" is GraphManifolds §2.4 (a Seifert invariant) and SurfacesInFourManifolds §2.4 (normal
  bundles), as §4.1 says. The section the open EmbeddedContactHomologyDictionary adds to
  SurfacesInFourManifolds (§5.4, intersection numbers of neat surfaces) does not overlap.
- Policy: the pull request changes only the package folder; no pull-request number, process word,
  machine path, extraction line number, `lemma` or `set_option` in the README, the Lean file or the
  manifest.
- Filed statements the package corrects, checked on the mathematics: a symplectization has
  `ds(∂_s) = 1`, so it contains no Liouville domain and is not exhausted by them; `T*U` over an open
  `U` has no boundary and is not a sector; with `C^o = 0` the term `∂^u_s ∂̄^s_u` of `∂̌` still counts
  irreducible trajectories; `h(ξ) ∩ S⁺` and `ξ ∩ h(S⁺)` have the same index only through `h⁻¹`; CW
  frames arcs, not marked points. Each correction stands.

Filed text: 25 sections compared; departures: S01

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 are uncertified; nothing cited from them was read.
- No Lean was elaborated in this pass; the elaborated types are those supplied with the package.
- The venues of the reference list, other than Man03's, were not checked at the publishers.
- GR24 and CW are listed with arXiv numbers and no journal; whether they have appeared was not
  checked. They carry comparison remarks and the cited theorem of §6.3, no headline fact.
- STZ19, ENS02, Ng03, Lin18, KLMM26, KPT26, Man16, LM18, ABE25, HK19, AAO14, AK22, CG24, GPS20,
  Hut14, CGHMP, CGHM18 and MS12 were not reopened this round; the first round's two passes list the
  locators they opened there, and the head changes none of those citations.

## Questions for the author

- §2.5, third Check (lines 462–466): the step is now rested on "the cited fact that this radius
  does not change the pseudo-index (EH90)". EH90 is uncertified and I could not open it. Is the
  independence of the radius a statement of EH90, or a step inside its proof of conformality? If
  the latter, "the two identities reduce the scaling law to that independence, which this Check
  does not prove; conformality is cited (EH90)" says no more than is known.

## Source issues

- none

## For the human reviewers

- **Licence.** The filed text gives the licence class of the sources as unknown. Every text read is the arXiv copy recorded in `sources.toml`; EH90, FR78, Che02, HZ94 and KM07 are cited by locator only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "35f77c9df57b9a8c14632014761ad6494ad5584c", "job": "RT-SymplecticContactAndFloerTopologyDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
