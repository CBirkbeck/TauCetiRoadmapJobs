# Review of SemiclassicalAnalysis (pull request #7689 at 4e3348c)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired, and the repairs are correct. The proof route of §4.2 now treats a time-dependent Hamiltonian by differentiating in the initial time, and the Check of §3.2 gives the right ∂_z̄ near the real axis. The four earlier small corrections are done as well. One format note remains, not blocking. As before, Zworski's book and three other sources could not be read legally here, so their locators and the comparison of wording and arrangement against Zworski are left to the human reviewers.

## N01 — TeX-style exponents and subscripts outside code spans

Forms such as `h^{N(1−2δ)}`, `ℝ^{2n}`, `S_{1/2}` still stand in running prose throughout (some three hundred places). Unicode or a code span says the same.

## Previous findings

- R01 — repaired: "For q_t depending on t that equation fails … argue in the initial time instead. Fix t, let κ_{t,s} = κ_t ∘ κ_s⁻¹ … c_s = a ∘ κ_{t,s}, so that ∂_s c_s = −{q_s, c_s}" (§4.2, proof route), with a Check on `q_t = (1 − t)x²/2 + tξ²/2`.
- R02 — repaired: "near ℝ, where χ = 1, its ∂_z̄ f̃ is f′(x)/2, which does not vanish identically" (§3.2, second Check).
- C01–C04, N02 of the previous report: done. §5.4 now says "f ∈ 𝓢 independent of h" and gives `1_{[0,1]}` as the failing case; §§2.1, 5.3, 6.2 say which special case the Lean declaration states; `schrodinger_wkb` is labelled "Check:"; the description gives Simon's three locators and no longer says "following Zworski"; `semiclassicalQuantization` is gone and the five declared names appear in the README. N01 is unchanged (above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2 proof route, time-dependent q_t | README conventions `hD_s F + QF = 0`, `∂_t κ_t = H_{q_t} ∘ κ_t`, `{p, q} = H_p q` | `∂_s F⁻¹ = (i/h)F⁻¹Q`, so `∂_s(F⁻¹CF) = F⁻¹((i/h)[Q, C] + ∂_s C)F`; `c_s ∘ κ_s = a ∘ κ_t` constant in s gives `∂_s c_s = −H_{q_s} c_s`; ends: s = t `F(t)⁻¹a^wF(t)`, s = 0 `(a ∘ κ_t)^w` | sound | none |
| 4.2 full expansion in s | terminal data `c_{t,0} = a`, `c_{t,j} = 0`; support | Duhamel along `κ_{s′,s}`: source at s′ supported in `κ_{t,s′}⁻¹(supp a)`, pulled back gives `κ_{t,s}⁻¹(supp a)`; s = 0: `κ_t⁻¹(supp a)` as the theorem states | sound | none |
| 4.2 third Check | `q_t = (1 − t)x²/2 + tξ²/2`, a = x | `ẋ = tξ`, `ξ̇ = −(1 − t)x`; `x(t) = x + t²ξ/2 − t³x/3`; `∂_t = tξ − t²x`; `H_{q_t}(a ∘ κ_t) = tξ − t²x/2`; defect `−t²x/2` | true | none |
| 3.2 second Check | `f(x)χ(y)`, χ = 1 near 0 | `∂_z̄ = ½(f′χ + i fχ′)`; on χ = 1: `f′(x)/2`; `∫ \|f′\|/2 · \|y\|⁻¹` diverges unless f′ ≡ 0 | true | none |
| 5.4 last Check | `e^{−1/h}f`; `e^{ix}f`, f ∈ 𝓢; f = `1_{[0,1]}` | ∅; frequency 1 is ξ = h → 0; `\|f̂(η)\|² = (2 − 2cos η)/η²`, mass at `\|η\| ∼ ξ₀/h` of order h, norm `h^{1/2}`, not O(h^∞) | true | none |
| 1.3 name `exists_schwartz_weylQuantization` | Lean signature | `SymbolClass n 0 m`, Weyl only: "for t = 1/2 and δ = 0" agrees | agree | none |
| 2.1, 5.3, 6.2 clauses on the Lean names | Lean signatures | δ = 0, second-order remainder in `SymbolClass n 0 (m₁ * m₂)`; `o(h)` hypothesis with support, mass 1, `∫{p, a}dμ = 0` for `‖ξ‖² + V`; leading term, error `h^{k/2+1}` | agree | none |
| Conventions, `poissonBracket_eq_stdSymplecticForm` | Lean statement | Lean: `{f, g}` here = pin's `poissonBracket g f`; README: `{p, q}` is `ω.poissonBracket q p` | agree | none |
| 7.1 first Check, `schrodinger_wkb` | V added | `V e^{iφ/h}a` enters only `(\|∇φ\|² + V)a` | agree | none |

The rows for the untouched statements stand as in the previous review, of `c76164b`.

Supplier citations of the changed sections, each opened on main:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | TimeFrequencyAnalysis §3.1 | yes, "3.1 The weak Weyl correspondence" | yes | Kernel there `∫ a((s+t)/2, p) e((s−t)·p) dp`, `e(s) = exp(2πis)`, for Schwartz symbols; substituting `ξ = 2πhp` in the README's kernel `(2πh)^{−n} ∫ e^{i⟨x−y,ξ⟩/h} a((x+y)/2, ξ) dξ` gives it for `a(x, 2πhω)`, as §1.3 says. |
| 6.2 | AsymptoticExpansions §6.3 | yes, "6.3 The quadratic phase" | yes | Expansion of `∫ e^{iλxᵀQx/2} u` for real symmetric Q, `det Q ≠ 0`, Schwartz u, with `\|det Q\|^{−1/2} e^{iπ sgn Q/4}`: the factor of §6.2 with `λ = 1/h`, `m − d` normal variables. |
| 6.2 | AsymptoticExpansions §6.5 | yes, "6.5 Stationary phase with parameters" | yes | `φ(x, y)` with `∇ₓφ(0,0) = 0`, `det ∂ₓ²φ(0,0) ≠ 0`, bound uniform in y and in the amplitude (x-derivatives up to 2k); covers `½⟨Q(c)v, v⟩` with parameter c locally, which the partition of unity of the route uses. |
| 7.1 | GeometricQuantization §5.1 | yes, "5.1 Cotangent and Schrödinger polarization" | yes | Real half-density bundle, pullback, L² pairing and `L_v`; its Check `L_v^(1/2)φ = qφ′ + φ/2` for `v = q∂_q` is `v·∇a + ½(div v)a` of §7.1. |

- Changed passages read in full: Conventions (bracket), §§1.1, 1.3, 2.1, 3.2, 4.2, 5.3, 5.4, 6.2, 7.1 and the docstring of `schrodinger_wkb`; no Lean statement changed. The supplier citations of the changed sections are in the table above; §4.2 needs only §§2.1–2.3, 4.1 and Mathlib.
- Seeded sample within the changed passages: §§1.1, 1.3, 3.2, 5.3, 5.4 (rows above); the locators in them are unchanged and remain under Not verifiable.
- Dependency check: `depcheck: 169 roadmaps, 953 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The only automatic check that failed is the one on TeX-style syntax (N01). No file outside the folder changes; `metadata.toml` has `core = true`.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (14 theorems).
- Pull request text against this head: the nine layers, the list of `Suggested.lean` statements, the suppliers and the Simon locators agree with the files; nothing contradicted.
- Overlap check: read GeometricQuantization, QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups, AsymptoticExpansions (and HamiltonianSystems, TimeFrequencyAnalysis, TurningPointsAndUniformAiryExpansions in the previous review); nothing shared beyond the one-dimensional Bohr–Sommerfeld rule, split by design (eigenvalue side TurningPointsAndUniformAiryExpansions §7.1, quasimode side here). The diff adds no object.
- Filed text: none found.

Source independence: changed passages only; 0 passages compared with a source (the changed text adds no locator, and its one attributed route, Zworski's for autonomous q, could not be read); largest share Zworski, 60 of 85 locators; contents not compared with Zworski's table of contents, which could not be read; the diff adds, removes or reorders no layer.

Research link: The calculus, Egorov's theorem and defect measures are the tools of quantum ergodicity and spectral asymptotics (Zworski 2012, per the README); the harmonic approximation is the semiclassical step of Witten's proof of the Morse inequalities (Simon 1983, introduction, read).

Scope: mainstream mathematics — Zworski, Semiclassical Analysis, AMS GSM 138, 2012 (venue as the README gives it; AMS page not readable here); Simon, Ann. Inst. H. Poincaré A 38 (1983), read on Numdam; Guillemin–Sternberg (International Press 2013), Bates–Weinstein (AMS 1997), Robbin–Salamon (Bull. LMS 1995) as the README gives them. No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Zworski, *Semiclassical Analysis*: no legal copy found; every Zworski locator is unverified, including the attribution of the autonomous route of §4.2 to Theorem 11.1 and its conventions for F and κ_t. The route as now written is checked from the README's own definitions and does not depend on the answer.
- Guillemin–Sternberg, Bates–Weinstein, Robbin–Salamon 1995, Duistermaat, Dimassi–Sjöstrand: not read, as in the previous review; their locators are unverified.

## Source issues

- none

## For the human reviewers

- Not tested: Zworski's book carries 60 of the 85 locators and could not be read; neither the wording nor the arrangement was compared with it, and none of its theorem and page numbers was checked.
