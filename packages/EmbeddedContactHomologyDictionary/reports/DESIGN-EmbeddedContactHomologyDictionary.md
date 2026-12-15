# DESIGN-EmbeddedContactHomologyDictionary: design report

## What the design covers

The design is `packages/EmbeddedContactHomologyDictionary/design/README.md` together with
`design/plan.json`. It describes a dictionary roadmap of the vocabulary of embedded contact
homology (ECH) and periodic Floer homology (PFH). The roadmap has 8 layers and 23 targets, one
target per `### k.n` section, and no gap entry. On `plan.json`, `design.validate_plan` reports no
problems. `design_summary` reads "8 layers, 23 targets, 75 tests, 0 gaps". The overview (from
`**Summary.**` to the layer list) has 466 words.

Everything is set up for a stable Hamiltonian structure on an oriented three-manifold, and both
theories are instances of it:
- a contact form `λ` gives the structure `(λ, dλ)`;
- a mapping torus gives `(dt, ω_φ)`.

The analysis is cited with locators and enters only as hypotheses. It covers:
- asymptotics, compactness, transversality and gluing;
- `∂² = 0` and invariance;
- the relative adjunction formula and the index inequality;
- Taubes's isomorphism and the HF = ECH theorems.

| Layer | Sections | Content |
| --- | --- | --- |
| 1 Stable Hamiltonian structures, orbits, relative classes | 1.1–1.5 | positive stable Hamiltonian structures (Tau Ceti's predicate plus `λ ∧ ω > 0`), the mapping-torus structure in every dimension, the same-2-form interpolation; Reeb orbits, linearized return maps, types, Lefschetz signs, finiteness; orbit sets, admissibility, class, action, degree; `H₂(Y, α, β)` between weighted links as a torsor; cobordisms and admissible `J` (four agreeing variants, HS05's weaker one, weakly admissible `J` on mapping tori) |
| 2 Trivializations, Conley–Zehnder indices, braids | 2.1–2.3 | `T(γ)` with Hut09's torsor convention, `CZ_τ` as Tau Ceti's intrinsic index (ECH sign), `μ_τ`, hyperbolic and elliptic formulas, change of trivialization, parity; braids, writhe, linking, winding through Hut09's embedding and GeometricTopology's crossing sign; admissible representatives, `τ`-representatives, asymptotic writhe |
| 3 The ECH index | 3.1–3.4 | `c_τ`, `Q_τ` with the representative formula `c₁(N, τ) = w_τ + Q_τ`; `I = c_τ + Q_τ + μ_τ(α) − μ_τ(β)` with `τ`-independence, additivity, index ambiguity, parity, absolute, `ℤ/2` and twisted gradings, ellipsoid formula; the index in cobordisms with `I(C) = ⟨c₁, C⟩ + C · C` for closed classes |
| 4 Curves and currents | 4.1–4.2 | holomorphic curves with ends at Reeb orbits, multiply covered and simple curves, Fredholm index, positivity of `ω`, Stokes, constancy of closed curves (contact case); currents, `M_k(α, β)`, connectors, twisted currents |
| 5 Chain complexes | 5.1–5.3 | ECH-regular `J`, `ECC` untwisted and twisted, index and sign constraints on `∂`, action filtration; the `U` map and `K_η`; PFH with monotonicity, the energy statement, untwisted, twisted and Novikov-completed complexes |
| 6 Contact class and hat ECH | 6.1–6.2 | `∂∅ = 0` and the contact class (with the `e^{2g}` remark as a cited theorem); hat ECH as the cone of `U_z`, its exact sequence, base-point independence, the kernel comparison, the hat contact class `(∅, 0)` |
| 7 Morse–Bott and boundary tori | 7.1–7.2 | Morse–Bott tori of a stable Hamiltonian field, their sign and its invariance, CZ conventions of `e` and `h`; the page-counting complexes `ECC♭_j`, `ECC_j`, `PFC_j` of a mapping torus with negative boundary torus, `I_j`, direct limits, flux, the perturbed structure on `N⁺` |
| 8 Actions and spectral invariants | 8.1–8.2 | filtered ECH, the ECH spectrum `c_k` and class invariants `c_σ`; the twisted action of any stable Hamiltonian structure, PFH filtration and spectral invariants with attainment and reference-class shifts |

### Map from the triage's targets

| Triage | Design | Change |
| --- | --- | --- |
| §§1.1–1.3 | 1.1–1.3 | none in numbering |
| §1.4 cobordisms and admissible `J` | 1.5 | renumbered (Departure 2) |
| §1.5 relative classes | 1.4 | renumbered (Departure 2) |
| §§2.1–2.3, 3.1–3.3 | same numbers | CZ carrier changed (Departure 1) |
| none | 3.4 cobordism ECH index | new (Departure 3) |
| §4.1 curves and currents | 4.1 curves, 4.2 currents | split (Departure 4) |
| §§5.1–5.3, 6.1–6.2, 7.1–7.2 | same numbers | §7.2 route (Departure 8) |
| §8.1 action and spectral invariants | 8.1 ECH side, 8.2 twisted action and PFH | split (Departure 5) |

No triage target was dropped.

### Departures from the triage, with reasons

1. **No Conley–Zehnder sign adapter.** The triage proposed `μ_τ := −CZ^{HF}_τ`. It said that
   Tau Ceti's `GLSymplectic.conleyZehnderIndex` has HeegaardFloer's sign, and it named
   `frameConleyZehnderIndex` as a carrier. I read the declarations at the pin.
   - `TauCeti.SymplecticForm.conleyZehnderIndex` reads a path in a basis whose Gram matrix is
     Mathlib's `Matrix.J`, so `ω(e₁, e₂) = −1`. By `conleyZehnderIndex_eq_sigNeg_sub`,
     `CZ(exp(tL)) = sigNeg(Q) − n` with `Q(w, u) = ω(Lw, u)`.
   - For `L = εJ₀`, a rotation in the positive direction of `ω`, `Q(w, w) = −ε ω(w, J₀w) < 0`.
     So `sigNeg = 2` and `CZ = 2 − 1 = 1`. This is the ECH sign of Hut09 (2.3).
   - `GLSymplectic.conleyZehnderIndex` gives `−1` only when it is applied to matrices written in a
     basis with `ω(e₁, e₂) = +1`, which is HeegaardFloer F1.4's reading.

   So 2.1 defines `CZ_τ` as the intrinsic index, and the Conventions record `CZ_ECH = −CZ_{F1.4}`.
   `frameConleyZehnderIndex` frames all of `TM` for a two-form on `M`, not the plane field
   `ξ ⊂ TY`, so it is the wrong carrier for `ξ`. HeegaardFloer §3.4 becomes compare-only.
2. **§1.4 and §1.5 swapped.** The three-dimensional objects (orbits, orbit sets, relative classes)
   come first. Relative classes need only 1.3 and are used from 2.3 on. Cobordisms are first used
   in 3.4 and 4.1. No roadmap on main or in an open pull request cites these numbers, and the two
   consumers are not filed.
3. **New 3.4, the ECH index in cobordisms (Hut09 §4.2, Definition 4.3, Example 4.8).** The curves of
   4.1 live in cobordisms, and their classes lie in `H₂(X, α₊, α₋)`. The closed case
   `I(C) = ⟨c₁, C⟩ + C · C` gives a discriminating check: in `ℂP²`, a line has `I = 4` and an
   exceptional sphere has `I = 0`.
4. **§4.1 split into curves (4.1) and currents (4.2).** The carriers differ. Curves are maps
   modulo reparametrization, with a Fredholm index, positivity and Stokes. Currents are weighted
   finite sets of somewhere injective curves, with the ECH index. The union check of 4.2 separates
   them: `I` is not additive under unions.
5. **§8.1 split into 8.1 (ECH side) and 8.2 (twisted action and PFH).**
   - The ECH spectrum `c_k(Y, λ)` of HutLN §1.5 uses `U` (5.2) and `c(ξ)` (6.1), which PFH does
     not, and it gives the ellipsoid check `N(1, √2)` of `U`. ECH capacities of Liouville domains
     (HutLN Definition 1.13) stay out, as the triage decided.
   - The triage's class invariant `c_σ` is stated on both sides. Its twisted action `∫_Z ω` for
     any stable Hamiltonian structure is in 8.2, with the contact descent `∫_Z dλ = A(α) − A(ρ)`.
6. **Admissible `J` variants (1.5).** The triage said the variants agree. HS05 §2 (HS05 lines
   240–243) asks only for `J∂_s = R`, invariance and tameness by `ω + ds ∧ dt`, with no `Jξ = ξ`.
   - 1.5 proves that the other four variants agree with each other and imply HS05's condition.
   - It gives a structure satisfying HS05's conditions that does not preserve `ξ`.
   - It adds CGHS §3.1.1's weakly admissible `J`, which CGHS Section 5 uses, and 4.1 states
     positivity for it (observation 4).
7. **Suppliers.** All seven suppliers are on main.

   | Triage supplier | Design | Reason |
   | --- | --- | --- |
   | SymplecticFieldTheory Conventions, §0.1, §§1.2–1.4 | compared (Scope) | its punctured maps have contact ends, nodes and markers. 1.2 uses Tau Ceti's closed orbits of the stable Hamiltonian flow. 4.1 states curves with stable Hamiltonian ends and notes that its contact-case Stokes and closed-curve statements are SymplecticFieldTheory §1.3's. |
   | HeegaardFloer §2.8 (return germs) | dropped | Tau Ceti's `IsStableHamiltonian.linearizedReturn` gives `P_γ` directly |
   | HeegaardFloer §7.1 | dropped | it served only the Lagrangian-boundary index of CGH1 §4.5, which belongs to the comparison consumer |
   | HeegaardFloer §3.4 | compared | Departure 1 |
   | TaubesGromov §1.1 | compared | nothing here consumes closed configurations |
   | GeometricTopology §4.1, §4.5.4 | Conventions and §4.2 | the Conventions state the crossing sign, linking number and writhe; §4.2 has diagrams and braid closures |
   | AlgebraicTopology Layer 2, §§6.4–6.6 | §2.1, §5.2, §6.4, §6.5 | the Wang sequence (§5.2) is needed for the flux in 7.2. §6.6 (product-ball intersections) is not used. |
   | MorseNovikov Layer 1 | §1.1 | only the completion is used |
   | DGFloer §7.4 | dropped; §10.1 compared | the filtrations are defined directly |
8. **Route of 7.2.** The triage defined the boundary-torus differential through the nondegenerate
   perturbation (CGH1 §3.7; HS06 §11.2.3). The design defines the generators from `P ∪ {e}` and
   `P ∪ {e, h}`, the inclusions `I_j`, the direct limits and the flux. It takes the differentials,
   which count index-one Morse–Bott buildings (CGH0 §4.2 for buildings, §7.3 for the complexes),
   as data, and cites the chain-map property of `I_j` (CGH0, Lemma 7.3.1). CGH1 §3.7's perturbed
   structure `(α₀, ω + λ df ∧ α₀)` is stated separately, with its Reeb field. The roadmap sets up
   no analysis by either route, so the differential would be data either way. HS06 §11.2.3 is not
   used.
9. **Flux.** The triage gave a non-example: the translation of the closed torus, with nonzero
   flux. As posed it is ill-defined. On a closed surface the 2-chain bounded by `ζ − h(ζ)` is
   determined only modulo `[Σ]`, so the flux is defined only modulo the total area.

   The 7.2 Check computes `det(w, v)` modulo `1` and uses it to explain why the definition needs
   `∂S ≠ ∅`. The triage cited CGH1 §3.3 (which cites CHL) for zero flux. The design instead
   proves, from the corrected sign of CGH1 §3.1, that `dα₁ = ω` on `N`, so `ω` is exact and the
   flux vanishes.
10. **Sign check of 7.1.** The triage computed `Dh = [[1, 0], [−1, 1]]` in `(∂_y, ∂_θ)`. For
    CGH1's contact form `g(y) dθ + f(y) dt` with `f > 0`, `∂_θ` is not in `ξ`. In the oriented
    basis `(∂_y, f∂_θ − g∂_t)` of `ξ`, with `dα = dy ∧ dθ` at `y = 0`, the return map is
    `[[1, 0], [−1/f, 1]]`. The sign agrees (negative torus), but the entry is `−1/f`, not `−1`.

## Catches recorded in the adversarial pass

Errors in the sources, with the version read. Line numbers refer to the extracted texts.

| Source | Where | Printed | Correct, with the computation | Effect |
| --- | --- | --- | --- | --- |
| CGH1 | §3.1, CGH1 line 636 | `dβ_t/dt = −d_S f_t` | `+d_S f_t`. Contracting `d(f_t dt + β_t)` with `∂_t` gives `−d_S f_t + ∂_t β_t`; with the printed sign the contraction is `−2 d_S f_t ≠ 0` | 1.1 Check; 7.2 exactness |
| CGH0 | Remark 4.3.2, CGH0 line 763 | "as `ε → 1`" | `ε → 0`, by (P4) of §4.1 (CGH0 line 675) | 7.1 Check |
| HutLN | §3.8, HutLN line 1874 | `K_η` counts `(C, y) ∈ M₁(α, β) × Y` | `y ∈ η`. With `y ∈ Y` every index-one curve meets `{0} × Y` along a curve, so the set is infinite | 5.2 statement and note |
| LT12 | Corollary 6.7, LT12 lines 3353–3355 | Novikov ring of functions on `H₁(M; ℤ)` supported on `[w_f]⁻¹(−∞, κ]`, with `[w_f]` regarded on `H₂(M; ℤ)` | the support condition only makes sense on `H₂`. 5.3 uses LT12 §6.2, (6.4) and (6.6) with `Π = H₂` | none |
| CGHS | §3.1, CGHS line 1095 | "[LT12, Corollary 1.1]" | in LT12 v3 the invariance statement is Corollary 1.3 | 5.3 says so |
| CGH3 | §6, CGH3 lines 1223–1286 | "[CGH1, Section ??]" and similar | unresolved cross-references in the arXiv version | version note; no locator depends on them |
| Hut02 | §2.3 (7); Hut09 line 304 (footnote 5) | Hut02 states Hut09's torsor convention but uses the opposite one | the formulas are read with `τ − τ′` replaced by `τ′ − τ` | Conventions |
| Hut02 | §3.1, Hut02 lines 441–443 | its writhe convention is "opposite from much of the knot theory literature" | numerically Hut02 and Hut09 agree: counterclockwise twists count positively. Under Hut09's embedding a counterclockwise half twist is a right-handed crossing (cross product `r/2 > 0`) | Conventions; 2.2 Check |
| Hut02 / Hut09 | Hut02 §1.2; Hut09 §2.2 | "elliptic" means a nonreal spectrum (Hut02) or a spectrum on the unit circle (Hut09) | they differ only at the eigenvalue `−1`, which the nondegeneracy of `γ²` excludes | 1.2 Check |

Not errors, but recorded:
- HT07 Definition 1.1 asks for `dλ(v, Jv) ≥ 0`, which is equivalent to `> 0` for `v ≠ 0`.
- The admissibility of HS05 §2 is weaker (Departure 6).
- CGH0's Morse–Bott definition is for contact forms; 7.1 uses only the return map, so it carries
  over.

## Adversarial pass

One row for each convention and statement. "Change" names what the README does with the result.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conv. orientation and positivity | `(dt, σ)`, `(dt, −σ)` on `S¹ × S²` oriented by `dt ∧ σ` | `λ ∧ ω = ±dt ∧ σ`; both satisfy Tau Ceti's predicate; characteristic field `∂_t` for both | the predicate fixes no orientation | positivity added, witness |
| Conv. symplectization | `d(e^s λ)` at `s = 0`; ContactGeometry's `−dλ′`, `λ′ = −e^s λ` | `ds ∧ λ + dλ`; square `2 ds ∧ λ ∧ dλ > 0`; `−d(−e^s λ) = d(e^s λ)` | same form | witness |
| Conv. mapping tori | Tau Ceti `(t, x) ∼ (t + 1, φ⁻¹x)`; Hut09/CGHS `(1, x) ∼ (0, φ x)`; CGH1 `(x, 1) ∼ (h(x), 0)` | `[1, x] = [0, φ x]` (`mk_add_one`); time-one map `φ` (`flow_one_mk`); CGH1 return map `h`; opposite identification gives `φ⁻¹` | all agree; opposite flips the 7.1 sign | witness |
| Conv. trivializations | `τ′ = ρ⁻¹ ∘ τ` | `τ′ − τ = deg(τ ∘ τ′⁻¹) = deg ρ = 1`; `CZ` drops by `2k`, `w` by `m(m − 1)` | Hut09 (2.1); Hut02 (7) is the negative of Hut09 (2.4) | Conventions note |
| Conv. CZ sign | `exp(εtJ₀)`; `∂E(1, √2)` | intrinsic `sigNeg(Q) − 1 = 2 − 1 = 1`; F1.4 `−1`; `I(γ₁, ∅) = 1 + 0 + 1 = 2` against `1 + 0 − 1 = 0` | intrinsic index has the ECH sign | Departure 1 |
| Conv. writhe | half twist, full twist, reversed identification | crossing at `θ = π`, over-strand `y = −r` at height `r/2`; directions `(r/4, 1)` and `(−r/4, 1)`, cross product `r/2`; full twist `w = 2`, `ℓ = 1`; reversed map Jacobian determinant `−1` | Hut09's map preserves orientation (Jacobian `1/4` at the core); right-handed = `+1` | witness, 2.2 Checks |
| Conv. Lefschetz sign | `diag(2, 1/2)` | `det(1 − P) = (−1)(1/2) = −1/2` | `ε = −1`; Hut02 uses an exponent in `{0, 1}` | witness |
| Conv. intersections | `[S²] · [S¹ × pt]` in `S¹ × S²` | frame `(e₁, e₂, ∂_t)` is a cyclic, even permutation of `(∂_t, e₁, e₂)` | `+1` | witness |
| Conv. monotonicity | `S²` of area `A`, degree `d`; HS05 (8); LT12 (6.4), (6.6) | `ρ = A/(2 + 2d)`; `κ = −ρ < 0` | LT12 calls it negative monotone; HS05 allows `ρ = 0`, LT12 needs `κ ≠ 0` | Conventions |
| Conv. filtrations | `ζ₁` on `∂E(1, √2)` | strict `(1, ∞)`, non-strict `[1, ∞)` | same infimum `1` | 8.1 Check |
| Conv. mapping cones | `D(a, b) = (∂a, fa + ∂b)` | `D² = (∂²a, f∂a + ∂fa + ∂²b)`, zero over `𝔽₂` iff `f` is a chain map | CGH3 §6.1 convention | 6.2 |
| Conv. gradings | identity of genus two, `Γ = [S¹ × pt]` | `⟨c(Γ), [Σ]⟩ = −2 + 2 = 0`; on tori `S¹ × c`: `c₁(V) = 0`, `Γ · (S¹ × c) = 0` | `d(Γ) = 0`, grading by `ℤ` | 3.3 Check |
| 1.1 positivity not implied (vacuity) | `(dt, 0)` on `S¹ × S²` | `dω = 0`; `Ker ω = TY ⊂ Ker dλ = TY`; `λ ∧ ω = 0` | kernel condition alone is satisfied by a degenerate pair | Check |
| 1.1 orientation from `R` | `(λ ∧ ω)(R, u, v)` with `u, v ∈ ξ` | `λ(R)ω(u, v) − λ(u)ω(R, v) + λ(v)ω(R, u) = ω(u, v)` | `R` followed by an `ω`-positive basis is positive | Prove list |
| 1.1 CGH1 interpolation | `α_ς = C dt + ς(f_t dt + β_t)`; `β_t = β − t d_S f` | `ι_{∂_t} d(f_t dt + β_t) = −d_S f_t + ∂_t β_t`; printed sign gives `−2 d_S f`; correct sign gives `0` and `dα₁ = d_S β_t = ω` | CGH1 sign catch; `ω` exact | Check, used in 7.2 |
| 1.1 same 2-form | `(α₀, ω)`, `(α₁, ω)` with the same orientation | `R₀ = ηR₁`, `η > 0`; `α_t(R₁) = (1 − t)/η + t > 0`; `dα_t` kills `Ker ω` | convex family (CGHS §3.1.1, obs. 1–2) | Prove list |
| 1.1 round sphere | `λ₀ = ½ Σ (x_j dy_j − y_j dx_j)` | `R = 2 Σ (x_j ∂_{y_j} − y_j ∂_{x_j})`, `λ₀(R) = |z|² = 1`; flow is rotation by angle `2t`, period `π` | holds | Check |
| 1.1 mapping torus, all dimensions | `isStableHamiltonian_of_isClosed`, `isClosed_timeForm` | `dλ = d(dt) = 0`, so the kernel condition is empty | holds without dimension restriction | Prove list |
| 1.2 types and signs | `diag(2, 1/2)`, `diag(−2, −1/2)`, rotation by `2π/5`, `P = −1` | `det(1 − P) = 2 − tr P`: `−1/2`, `9/2`, `2 − 2cos 72° ≈ 1.38`; `(−1)² = 1` degenerate | positive hyperbolic iff `tr > 2` iff `ε = −1`; square of negative hyperbolic is positive hyperbolic | Checks |
| 1.2 ellipsoid and rotation | `∂E(a, b)`, `a/b ∉ ℚ`; `a = b`; irrational rotation of `S²` | two orbits of actions `a`, `b`; `a = b`: all orbits of period `a`, `P = 1`; two fixed points, both elliptic of degree `1` | degenerate case excluded by nondegeneracy | Checks |
| 1.3 orbit sets below `3` on `∂E(1, √2)` | all `γ₁^i γ₂^j` | actions `0, 1, 1.414, 2, 2.414, 2.828`; `γ₁³` has action exactly `3` | six sets; strict bound excludes `γ₁³` | Check |
| 1.3 admissibility | positive hyperbolic `h` | `{(h, 2)}` not admissible; `{(h, 1)}` has `ε = −1`; `h · h` not admissible | products need not stay admissible | Check |
| 1.3 degenerate | `∅`; rotation of `S²` in degree `d` | `[∅] = 0`, `A = 0`, `ε = 1`, degree `0`; `d + 1` sets `γ₊^m γ₋^{d−m}` | holds | Checks |
| 1.4 relative classes | `S³`; `S¹ × S²` with `γ₊` | `H₂(S³) = 0`: one class; `H₂(Y, γ₊, γ₊) ≅ ℤ[S²]`; `H₂(Y, γ₊, ∅) = ∅` since `[γ₊] · [S²] = 1` | torsor, possibly empty | Checks |
| 1.4 chains vs homology | Hut09 Definition 2.5 against relative homology | `H₂(S¹) = 0`, so fundamental chains agree up to boundaries in the circle | bijection | Prove list |
| 1.5 compatibility in rank two | `J₀`, `−J₀` on `(ℝ², dx ∧ dy)` | `ω₀(e₁, J₀e₁) = 1`; `−1` for `−J₀`; `J² = −1` forces `det J = 1` | compatibility = positivity | Check |
| 1.5 tameness formula | `v = a∂_s + bR + w` | `(ds ∧ λ + ω)(v, Jv) = a² + b² + ω(w, Jw)` | tameness ⇔ positivity on `ξ` | Prove list |
| 1.5 HS05 variant | `J∂_s = R`, `Je₁ = e₂ + εR`, `Je₂ = −e₁ + ε∂_s` | `J²e₁ = −e₁`, `J²e₂ = −e₂`; `Ω(v, Jv) = a² + b² + x² + y² + ε(ax − by) > 0` for `|ε| < 1`; `Je₁ ∉ ξ` | HS05's conditions are strictly weaker | Check, Departure 6 |
| 1.5 weakly admissible | `(2 dt, ω_φ)` | Reeb field `∂_t/2`; `J∂_s = ∂_t/2 ≠ ∂_t` | weakly admissible, not admissible | Check |
| 1.5 energy kernel | `ω(v, Jv)` against `(ds ∧ λ + ω)(v, Jv)` | first vanishes on `span(∂_s, R)`, second only at `0` | the `ω`-energy of trivial cylinders is `0` | Check |
| 2.1 elliptic indices | `θ = 1/√2` | `⌊kθ⌋ = 0, 1, 2, 2` for `k = 1, …, 4`, indices `1, 3, 5, 5` | holds | Check |
| 2.1 change of trivialization | `τ′ = ρ⁻¹ ∘ τ`, `m = 2` | `θ′ = θ − 1`, `CZ_{τ′}(γ) = 2⌊−0.29⌋ + 1 = −1`; `μ_τ = 4`, `μ_{τ′} = −1 + (2⌊−0.59⌋ + 1) = −2`; difference `6 = (4 + 2) · 1` | Hut09 (2.4), (2.12) | Checks |
| 2.1 parity | elliptic, `n` even and odd hyperbolic | elliptic `CZ` odd, `det(1 − P) > 0`; positive hyperbolic `n = 0`: `CZ = 0`, `ε = −1`; negative hyperbolic `n = 1`: `CZ(γ) = 1`, `CZ(γ²) = 2` | `(−1)^{CZ + 1} = ε` in all three | Checks |
| 2.2 writhe change | full twist, `τ′ = ρ⁻¹ ∘ τ` | `2 − m(m − 1) = 2 − 2 = 0` | (2.7) | Check |
| 2.2 one strand | `m = 1` | `m(m − 1) = 0`, no self-crossings | writhe `0` in every `τ` | Prove list |
| 2.3 trivial cylinder | `[−1, 1] × γ`; bands `γ(t) + ε(1 − s²)v(t)` in two directions | projection of rank one; bands meet only on the boundary; `Q_τ(0) = 0` | admissible, not a `τ`-representative; bands are | Check |
| 2.3 doubled cylinder | `2([−1, 1] × γ)` | interior not embedded | not admissible; two bands represent `0 ∈ H₂(Y, γ², γ²)` | Check |
| 2.3 sign of ends | half twist at a positive and at a negative end | `+1`, `−1` | `w_τ(S) = Σ w(ζ⁺) − Σ w(ζ⁻)` | Check |
| 3.1 `c_τ` | zero class; ellipsoid; `τ′` on `γ₁`; `S¹ × S²` | `0`; `m₁ + m₂`; `c_{τ′}(γ₁) = 1 + 1 = 2`; `Z + [S²]` adds `χ(S²) = 2` | (2.5), (2.6) | Checks |
| 3.2 `Q_τ` | zero class; ellipsoid; `S¹ × S²`; `τ′` | `0`; `2m₁m₂`, `γ₁γ₂`: `2 = 2 lk(Hopf)`; `+2d`; `Q_{τ′}(γ₁) = 0 + 1 = 1` | (2.10), (2.11) | Checks |
| 3.3 `τ`-independence | positive end of multiplicity `m` | changes `m`, `m²`, `−(m² + m)`; sum `0`; `τ′` on `γ₁`: `2 + 1 − 1 = 2` | holds | Prove list, Check |
| 3.3 ellipsoid | `γ₁, γ₂, γ₁², γ₁γ₂, γ₂², γ₁³` on `∂E(1, √2)` | `2(1 + 0) = 2`, `2(1 + 1) = 4`, `2(2 + 1) = 6`, `2(3 + 1) = 8`, `2(2 + 3) = 10`, `2(3 + 3) = 12`; `γ₁γ₂`: `c + Q + μ = 2 + 2 + 4 = 8` | bijection onto `2ℕ`, ordered as actions | Check |
| 3.3 wrong CZ sign | F1.4 sign | `I(γ₁, ∅) = 0 = I(∅, ∅)` | bijection fails | Check |
| 3.3 index ambiguity | rotation of `S²`, `Z ↦ Z + [S²]` | `c` adds `2`, `Q` adds `2d`, `μ` unchanged; `⟨c₁(ξ) + 2PD(Γ), [S²]⟩ = 2 + 2d` | consistent | Check |
| 3.3 fibre values | `S²`, `T²`, genus two, `d = 1` | `χ + 2d = 2 + 2d`, `2d`, `0` | holds | Check |
| 3.3 parity | ellipsoid | all generators elliptic, `ε = 1`, indices even | holds | Check |
| 3.4 closed classes | line `L`, exceptional `E` in `ℂP²` | `3 + 1 = 4`; `1 − 1 = 0`; adjunction `3 = 2 + 1`, `1 = 2 − 1` | Hut09 Example 4.8, (4.2) | Checks |
| 4.1 Fredholm index | trivial cylinder; plane at `γ₁` | `χ = 0`, `c = 0`, `μ⁰ = 0`, `ind = 0`; `−1 + 2 · 1 + 1 = 2 = I(γ₁, ∅)` | holds | Checks |
| 4.1 `τ`-independence | end of multiplicity `q` | `2q(τ − τ′) + 2q(τ′ − τ) = 0` | holds | Prove list |
| 4.1 adjunction (cited) | plane at `γ₁` | `1 = 1 + 0 + 0 − 0` | consistent | Check |
| 4.1 closed curves | `S¹ × S²` with `(dt, σ)` | fibres `{(s, t)} × S²` have tangent planes `ξ` | nonconstant closed curves exist without the contact condition | Check |
| 4.2 multiple current | `{(ℝ × γ, 2)}` | `I = 0`, class `0`, `d = 2` | not somewhere injective | Check |
| 4.2 unions | plane at `γ₁` ∪ `ℝ × γ₂` | `I(γ₁γ₂, ∅) − I(γ₂, ∅) = 8 − 4 = 4 ≠ 2 + 0`; excess `2 = 2 lk(γ₁, γ₂)` | `I` not additive under unions | Check |
| 5.1 sign constraint | `⟨∂α, β⟩ ≠ 0` | `I = 1` odd, `(−1)¹ = ε(α)ε(β)` | `ε(β) = −ε(α)` | Prove list, Check |
| 5.1 ellipsoid | `∂E(a, b)` | all indices even, so `∂ = 0` | one generator in each even degree (HutLN (3.13)) | Check |
| 5.1 twisting | `S³` | `H₂ = 0` | twisted = untwisted | Check |
| 5.2 `U` on `∅` | current from `∅` | `0 ≤ ∫ dλ = −A(β)`, so `β = ∅`, no ends, empty | `U_z ∅ = 0` | Prove list, Check |
| 5.2 action steps | index-two steps on `∂E(1, √2)` | `1 → 0`, `1.414 → 1`, `2 → 1.414`, `2.414 → 2`, `2.828 → 2.414` | all lower the action | Check |
| 5.2 `K_η` | HutLN line 1874 | `y ∈ Y` makes the count infinite | `y ∈ η` | note |
| 5.3 energy under monotonicity | `Z, Z′` with `I(Z) = I(Z′)` | `⟨[ω], Z − Z′⟩ = ρ⟨c(Γ), Z − Z′⟩ = ρ(I(Z) − I(Z′)) = 0` | equal area for fixed ends only | Prove list |
| 5.3 monotone classes | `S²`; `T²`, `φ = id`, `Γ = d[S¹ × pt]`; genus two, `d = 1` | `ρ = A/(2 + 2d)`; on tori `S¹ × c` both classes vanish, `ρ = A/(2d)`; `⟨c, [Σ]⟩ = 0` against `A > 0` | monotone, monotone, not monotone | Checks |
| 5.3 irrational rotation | all generators elliptic | index differences even, `∂ = 0` | matches CGHS (24) | Check |
| 6.1 contact class | ellipsoid; overtwisted `ξ` (HutLN §1.4, item 2) | `[∅]` nonzero in degree `0`; `∂γ = ∅` | cycle ≠ nonzero class | Checks |
| 6.2 model | `ζ_k` in degree `2k`, `Uζ_k = ζ_{k−1}` | cycles `𝔽₂ζ₀ ⊕ ECC`; `(0, b) = D(b′, 0)` with `Ub′ = b` | homology `𝔽₂` in degree `0` | Check |
| 6.2 base point | `(a, b) ↦ (a, b + Ka)` | second components `U_{z′}a + ∂Ka` and `U_z a + K∂a` | chain map iff `∂K + K∂ = U_z − U_{z′}` | Check |
| 6.2 hat contact class | `(∅, 0)` against `(0, ∅)` | `D(∅, 0) = (0, U∅) = 0`; `(0, ∅) = D(ζ₁, 0)` | the class is `(∅, 0)` | Prove list, Check |
| 7.1 sign invariance | `v₁′ = cv₁ + ev₂`, `v₂′ = fv₂`, `cf > 0` | `Pv₁′ = v₁′ + (ca/f)v₂′` | sign of `a` invariant | Prove list |
| 7.1 `ω`-test | `v = xv₁ + yv₂`, `x ≠ 0` | `ω(v, Pv) = ax²ω(v₁, v₂)` | positive iff `a > 0` | Prove list, Check |
| 7.1 boundary shear | CGH1 shear `(y, θ) ↦ (y, θ − y)` | `ξ = span(∂_y, f∂_θ − g∂_t)`, `dα(∂_y, f∂_θ − g∂_t) = f > 0`; return map `[[1, 0], [−1/f, 1]]` | negative; opposite shear positive | Check, Departure 10 |
| 7.1 degenerate | `h = id` near `∂S` | return map `1`, `a = 0` | not Morse–Bott | Check |
| 7.1 CGH0 typo | Remark 4.3.2 | (P4) | `ε → 0` | Check |
| 7.2 inclusions | `∅ ∈ ECC_0` | `I_j(∅) = e`; image at stage `j` is `e^j` | page count rises by one; `[e] = 0` in `H₁(N, ∂N)` | Check |
| 7.2 Wang and flux | torus `(ζ × [0, 1]) ∪ B` | `ι_{∂_t}ω = 0` kills `ζ × [0, 1]`; integral `F_h(ζ)` | `H₂(N) ≅ ker(h_* − 1)` pairs with `F_h` | Prove list |
| 7.2 closed surface | translation by `v` on `T²`, loop of class `w` | swept parallelogram of signed area `det(w, v)`, defined modulo `1` | flux needs `∂S ≠ ∅` | Check, Departure 9 |
| 7.2 perturbed structure | `R′ = R₀ + λX`, `α₀(X) = 0`, `ι_Xω = df − df(R₀)α₀` | `(ω + λ df ∧ α₀)(R′, ·) = λ²df(X)α₀`, and `df(X) = ω(X, X) = 0` | stable Hamiltonian when `dα₀ = 0` | Check |
| 8.1 ECH spectrum | `∂E(1, √2)` | `c₁, …, c₆ = 1, √2, 2, 1 + √2, 2√2, 3` (`2√2 ≈ 2.83 < 3`) | `N(1, √2)`, HutLN (1.19) | Check |
| 8.1 class invariants | `[ζ_k]` | `[ζ_k] ∈ im ι_L` iff `L > A(ζ_k)`; `c_{[ζ_k]} = 0, 1, √2` for `k = 0, 1, 2` | equals `c_k` on the ellipsoid | Check |
| 8.1 attainment | strict filtration | `ECC^L` constant for `L` between consecutive actions | infimum is an action | Prove list |
| 8.2 twisted action | contact form on `S¹ × S²`; `(dt, ω_φ)` on `S¹ × S²` | `∫_{[S²]} dλ = 0`; `∫_{[S²]} ω_φ = A` | exact vs non-exact | Check |
| 8.2 reference shift | rotation of `S²`, `d = 1` | action `+A`, grading `+(2 + 2d) = +4`; `c_{σ′} = c_σ + A` | holds | Checks |
| 8.2 differential | `⟨∂(α, Z), (β, Z′)⟩ ≠ 0` | `A(β, Z′) = A(α, Z) − ∫_C ω ≤ A(α, Z)` | filtration is a subcomplex | Check |

Imported lemmas checked at the pins:
- Tau Ceti
  - `TauCeti.SymplecticForm.conleyZehnderIndex_eq_sigNeg_sub`: the statement is the `sigNeg − n`
    formula above.
  - `TauCeti.GLSymplectic.sign_det_one_sub_eq_negOnePow`: gives `(−1)^{CZ + 1} = ε` for `n = 1`.
  - `TauCeti.SmoothForm.isStableHamiltonian_of_isClosed`: a closed `λ` with a closed `ω`
    nondegenerate on `Ker λ`.
  - `TauCeti.SmoothForm.characteristicVectorField_mextDerivₗ`: `rfl`.
  - `TauCeti.SmoothMappingTorus.flow_one_mk` and `mk_add_one`.
  - `TauCeti.SmoothMappingTorus.isClosed_fiberForm_iff`.
- Mathlib: `Matrix.J` is `fromBlocks 0 (−1) 1 0`, so `ω(e₁, e₂) = −1`.

Duplication at the pins:
- `TauCeti.SmoothForm.IsStableHamiltonian` is used, with positivity added on top.
- `Flow.ClosedOrbit` and `IsStableHamiltonian.linearizedReturn` are used, not redefined.
- Tau Ceti's `cylinderClutchingNumber` covers only the cylinder, so the relative first Chern
  number of 3.1 is new.
- No Tau Ceti declaration defines orbit sets, braids, writhe around an orbit, `c_τ`, `Q_τ`, the ECH
  index, currents or Morse–Bott tori.

## Notions moved down from later roadmaps

None. The two consumers named in the README (Heegaard Floer = ECH through open books; the
simplicity conjecture) are not filed. The README names them only by their papers. Open book
decompositions, `H₁(M) ≅ H₁(N, ∂N)` of CGH1 Lemma 2.3.1, and the HF-curve index of CGH1 §4.5
stay with the open-book consumer.

## Ownership

**Main and open pull requests.** I searched with `roadmaps grep -i --readme-only` over main and
the open roadmap pull requests.

| Pattern | Hits |
| --- | --- |
| `embedded contact` | none |
| `periodic Floer` | none |
| `ECH index` | none |
| `Morse.Bott tor` | none |
| `relative first Chern` | none |
| `symplectic cobordism` | none |
| `stable Hamiltonian` | only QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups line 719, "Stable Hamiltonian reduction for GGP pairs", an unrelated notion (main, #4352, #4856, #5417) |
| `admissible almost complex` | only TaubesGromov §1.3, "Count-admissible almost complex structures", for closed symplectic four-manifolds |
| `orbit sets?` | group-action orbit sets in algebraic roadmaps. SymplecticFieldTheory lines 373 and 1490 use "orbit set" for sets of Reeb orbits without multiplicities. HeegaardFloer line 2052 says "finite orbit set" in a compactness hypothesis. MorseNovikov line 321 concerns Novikov modules. None defines orbit sets with multiplicities. |
| `writhe` | knot-diagram writhe in GeometricTopology and the Khovanov family. No braid around an orbit, and no writhe relative to a trivialization. |
| `flux` | HamiltonianReduction §R1a.0 (main, #4352), SymplecticGeometry #2696, IncompressibleFlows #237 (a forbidden supplier, not used), PDE roadmaps |

The flux of 7.2 is compared with HamiltonianReduction §R1a.0 in the README's Scope. That flux
belongs to a path on a closed manifold. The flux here belongs to one map of a surface with
boundary.

`roadmaps overlaps` on the final README (main `d750872`, 319 open roadmap pull requests) reports:
- no open pull request that changes this roadmap;
- no cited id that an open pull request drops or that only an open revision defines;
- no roadmap close in results or headings.

The roadmaps closest in vocabulary are DGFloer (0.19) and SymplecticFieldTheory (0.19). Both are
compare-only in the README's Scope.

The 29 open roadmap pull requests on the board are listed in `open-pull-requests.md` in the job's
scratch directory (data). None of them is symplectic or contact.

**Board.** The board target SymplecticAlmostComplexStructures has the verdict "duplicate". It
names HeegaardFloer §4.1 (F2.1) as owner of the spaces of tame and compatible `J`, which is the
section 1.5 consumes. Its scope has no cylindrical ends or Reeb fields. The other symplectic and
Floer packages on the board are all on main:
- CombinatorialHeegaardFloer
- DGFloer and DGFloerPartII
- FukayaTheory
- HamiltonianFloerOperations
- InstantonFloerTheory
- SeibergWittenTheory
- SymplecticFieldTheory
- TaubesGromov
- K3SurfacesAndSymplecticBoundedness
- SymplecticReidemeisterTorsionModSquares

**Supplier sections in open pull requests.** I compared each cited section at the head of every
open pull request that touches its roadmap with main.

| Supplier | Pull requests | Cited sections | Result |
| --- | --- | --- | --- |
| AlgebraicTopology | #2772, #5314, #5417 | §2.1, §5.2, §6.4, §6.5 | identical |
| CharacteristicClasses | #2772, #5314, #5417 | Conventions, §2.2, §2.3 | identical |
| GeometricTopology | #5314, #5417 | Conventions, §4.2 | identical |
| GeometricTopology | #1791 | Conventions, §4.2 | changed. The consumed rules are kept verbatim: right-handed `+1`, linking number half the mixed crossing count, positive Hopf link `+1`. Main's sentence "the writhe of a diagram is the sum of its crossing signs" is absent from #1791's Conventions; its §4.2 still uses the writhe of a diagram (type I moves change it by `±1`). If #1791 merged as it stands, 2.2 would take the writhe from there. |
| MorseNovikov | #5417 | §1.1 | identical |
| HeegaardFloer | #4352 | §3.4, §4.1, §4.6b, §4.6e | identical |
| HeegaardFloer | #5417 | §4.6b | its *Needs* line renames "§4.2" to "F2.2a–c"; the statement is unchanged |
| HeegaardFloer | #6212 | §4.1 | a downstream sentence about HamiltonianSystems is removed; the statement is unchanged |

No open pull request touches ContactGeometry or SurfaceBundlesAndMappingClassGroupsOfSpheres.
Every supplier is on main, so the gate's open-pull-request flag does not apply.

## Proposed Part IIs

None. The analytic foundations are the content of research papers (HT07, Hut02, Taubes, CGH0's
Morse–Bott analysis), not of a dictionary:
- asymptotics, compactness, transversality and gluing;
- `∂² = 0`, invariance, the relative adjunction formula and the index inequality.

A consumer that needs them would plan them itself. PseudoholomorphicCurveAnalysis and
SeibergWittenTheory are named in the README as not suppliers. Coherent orientations and ECH over
`ℤ` (HS06 Definition 11.7) and ECH cobordism maps are out of scope and recorded as such.

## Gaps

None. Every prerequisite is a Tau Ceti or Mathlib declaration at the pin, a section of a roadmap
on main, or a target of this roadmap.

## Sources

The manifest `packages/EmbeddedContactHomologyDictionary/sources.toml` (schema
`tauceti-roadmap-sources/v1`) has one key per work: 12 entries, all `certified`, all arXiv
versions fetched through `sources fetch`.

| Key | Version read | What was read |
| --- | --- | --- |
| HutLN | arXiv v2 | §§1.3–1.5, §3, §4.1, §5.3–5.4 at the locators |
| Hut09 | arXiv v3 | §§1, 2, 4 |
| Hut02 | arXiv v1 | §§1.2, 2, 3.1 |
| HS05 | arXiv v2 | §2 |
| HS06 | arXiv v3 | §11.2.1 |
| HT07 | arXiv v3 | §1.1, Theorem 7.20 |
| LT12 | arXiv v3 | §1.1, §6.2, Corollary 6.7 |
| CGHS | arXiv v2 | §§3.1–3.3, Theorems 1.10–1.11 |
| CGH0 | arXiv v9 | §§4.1–4.3, §7.3 |
| CGH1 | arXiv v2 | §§1.1, 2.1–2.4, 3.1–3.3, 3.7, 4.5, 6.2 |
| CGH2 | arXiv v2 | Theorems 1.0.1–1.0.2 only |
| CGH3 | arXiv v2 | Theorem 1.0.1, §§6.1, 6.3 |

Not read:
- the published versions of CGH0–CGH3. The version notes say the published numbering was not
  checked.
- Taubes's ECH = HM papers. They are cited only through HutLN Theorem 1.6, and are not in the
  manifest.
- HT09 (gluing II), BEHWZ and Bourgeois's Morse–Bott thesis. They are not needed for any
  statement.
- CHL (the zero-flux lemma CGH1 §3.3 cites). The design proves exactness directly instead.
- Hutchings, *Quantitative embedded contact homology*. 8.1's class invariant `c_σ` is attributed
  to the pattern of CGHS (25), not to a locator in that paper.

No `needs-references.toml` was written.

## Checks run

Dependency check (the brief's command, after the last README edit):

```
candidate: EmbeddedContactHomologyDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
depcheck: 27 roadmaps, 113 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The README cites these roadmaps:
- suppliers, all on main: ContactGeometry, AlgebraicTopology, CharacteristicClasses,
  GeometricTopology, HeegaardFloer, MorseNovikov, SurfaceBundlesAndMappingClassGroupsOfSpheres;
- compare-only, all on main: SymplecticFieldTheory, TaubesGromov, DGFloer, HamiltonianReduction.

Further checks:
- **Full gate on a scratch copy** of the final README, with a placeholder `Suggested.lean`
  (`import Mathlib`) and a `metadata.toml`:

  ```
  gate EmbeddedContactHomologyDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  ```

  The only failure is `git=1`, because the scratch copy is not a git repository.
- **`roadmaps resolve`** on the README, against main `d750872` and 319 open roadmap pull
  requests: no cross-roadmap citation and no Lean name was found nowhere. The resolver does not
  check library names, so I checked by hand that every backticked Tau Ceti and Mathlib name in
  the README has a declaration at the pins. The pins are Mathlib `9a422c5b` and Tau Ceti
  `f98bd9c3`.
- **`design.validate_plan`**: no problems.
- **House style**: no README line over 100 characters, no `$…$`, and no proposed Lean name in
  backticks. The manifest parses with `tomllib`.

## Untrusted text

The sources, the supplier READMEs I read and the board target SymplecticAlmostComplexStructures
contained no instructions addressed to the worker.
