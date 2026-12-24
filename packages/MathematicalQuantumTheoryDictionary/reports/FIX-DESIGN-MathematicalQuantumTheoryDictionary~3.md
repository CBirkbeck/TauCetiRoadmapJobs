# Repair report: FIX-DESIGN-MathematicalQuantumTheoryDictionary~3

Review settled: REV-DESIGN-MathematicalQuantumTheoryDictionary~2 (one review; one finding F01, which
the review also calls R01 in its summary and table; one small correction C01; format notes N01–N02;
two questions for the author). Files changed:
`packages/MathematicalQuantumTheoryDictionary/design/README.md`,
`packages/MathematicalQuantumTheoryDictionary/design/plan.json`,
`packages/MathematicalQuantumTheoryDictionary/sources.toml`.

## F01 (P2) — applied

The finding is right. Planned QuantumFoundations §8.6: "for rotation-invariant `E(p) = E_r(|p|)` with
`E_r` twice differentiable at `0`" → "for a radial `E` … twice differentiable at `0` as a function of
`p ∈ ℝ^d`", with `E_r″(0)` defined via `t ↦ E(te₁)`, plus a gradient-zero/Hessian clause. Added the
review's negative control `|p| + |p|²`. Plan gap entry synced.

## Evidence for F01

- The review's witness, recomputed: `E(p) = |p| + |p|²` has the profile `r + r²`, with second
  derivative `2` at `0`. The quotient is `|p|²/(2(|p| + |p|²)) = |p|/(2(1 + |p|)) → 0`, so
  `M_eff = 0`, not `1/2`. The repaired sentence excludes this `E`, because `t ↦ |t| + t²` is not
  differentiable at `0`.
- Why the repaired sentence is true in every `d ≥ 1`. Radial means `E(tu) = E(te₁)` for every unit
  vector `u` and every real `t`. So `E` is even and `∇E(0) = 0`. Also
  `D²E(0)[u, u] = (d²/dt²)E(te₁)|₀ = E_r″(0)` for every unit `u`, so by polarisation the Hessian is
  `E_r″(0)·I`. Taylor's theorem with Peano remainder, which holds for a function twice differentiable
  at a point, gives `E(p) − E(0) = (E_r″(0)/2)|p|² + o(|p|²)`. If `E_r″(0) > 0`, then `E(p) > E(0)`
  for small `p ≠ 0` and the quotient tends to `1/E_r″(0)`. I wrote "radial" rather than
  "rotation-invariant" because at `d = 1` rotation invariance is empty, while radial means even.
- Source. Dybalski–Spohn (1.7) defines the effective mass as the inverse of the curvature of `E` at
  `P = 0`, so as a function of `P` (DybalskiSpohn20 lines 90–92). The real analyticity of `E_r` in `P`
  comes in the paragraph before (1.9) (line 119). Brooks–Seiringer Part II §1 defines `M_eff` by the
  limit (BrooksSeiringer24 lines 113–116).
- Pattern sweep (`″`, "second derivative", "curvature", `1/E` in the README and the plan): the
  formula occurs only in §8.6 and in the plan's gap entry, and both are repaired. Other uses agree
  with the repaired sentence:
  - 2.3 uses §8.6 only for the defining limit.
  - The zero-coupling fibre `min(κ|p|², ν)` (2.3 Check) is smooth and radial near `0` with
    `E_r″(0) = 2κ`, so `1/(2κ)` as stated.
  - 3.4's expansion `E(P) = E(0) + |P|²/(2m_eff) + o(|P|²)` is the same limit. Its Check `min(|P|²/2, 1)`
    gives `E_r″(0) = 1` and `m_eff = 1`.

## C01 — applied

The planned WienerChaosAndMalliavinCalculus §7.4 now states the identification for the
`d`-dimensional motion as its first step. Every square-integrable `ℝ^d`-valued process adapted to the
joint filtration is in the domain of `δ`, with `δ(u) = Σ_j∫u^j dB^j` and `E[δ(u)δ(v)] = E⟨u, v⟩`.
The route of this step is the argument of §7.2 run with the joint filtration:

- Take `u = G·1_((a,b])·e_j`, with `G` a smooth cylinder functional of Wiener integrals supported in
  `[0, a]`. Then `DG` lives in `[0, a]` (gradient formula, WienerChaosAndMalliavinCalculus §4.2).
- The deterministic-direction product rule (§5.2) gives `δ(u) = G(B^j_b − B^j_a)`.
- The trace term of the Skorokhod isometry (§5.3) vanishes on sums of such processes.
- Density, the closedness of `δ` (§5.1) and the Itô isometry of each coordinate complete the step.
  Each coordinate is a Brownian motion for the joint filtration (StochasticCalculus §§3.2, 3.3 and
  §6.4, whose API gives that vector increments are independent of the coordinate paths up to time
  `s`).

The README also keeps the review's witness, written `u_t = B^2_(t/2)·e₁` (the second coordinate at
time `t/2`, for `d ≥ 2`) so that it cannot be read as a square.

The review's first question (below) showed that the route's other input, the martingale
representation for a Brownian motion in `ℝ^d`, had no owner. So the second step now avoids it:

- Put `X = F − E F − δ(u)` with `u_t = E[D_tF | 𝓕_t]`. Then `X` is orthogonal to `δ(v)` for every
  adapted `v`, by duality (§5.1) and the first step.
- So `X` is orthogonal to `𝓔_T − 1 = Σ_j∫𝓔_t h^j(t) dB^j_t` for every deterministic `h`
  (StochasticCalculus §5.4, the integral equation of the Doléans exponential).
- Hence `X` is orthogonal to every `exp(W(h))`, and `X = 0` because exponentials are total
  (WienerChaosAndMalliavinCalculus §1.2, `IsIsonormal.closure_span_exp`).

The unit's needs line changes from "WienerChaosAndMalliavinCalculus §§4.2, 7.2 and 7.3;
StochasticCalculus §6.1" to "WienerChaosAndMalliavinCalculus §§1.2, 4.2 and 5.1–5.3;
StochasticCalculus §§3.2, 3.3, 5.4 and 6.4". The citation of Bley–Thomas (A.1) for the
representation is dropped, and the manifest locator drops "(A.1)" because nothing cites it now. The
plan's gap entry is synced.

## N01 — applied

"the remark after (1.25)" → "the remark after (1.26)" in 2.1, in the plan statement of 2.1 and in
the Seiringer manifest locator. The remark `(1 + ε)H₀ + C_ε ≥ H_α ≥ (1 − ε)H₀ − C_ε` follows (1.26)
(Seiringer21 lines 283–293). The range "(1.20)–(1.25)" is unchanged.

## N02 — applied

In 2.2, "the Lee–Low–Pines fibre form of the filed text" → "the Lee–Low–Pines fibre form at strong
coupling". In 4.5, the sentence naming "the filed rule" now reads "This section states the minimal
index for factors of every type because Subfactors §2.5 defines it for inclusions of II₁ factors,
while the μ-index and the statistical dimension are minimal indices of inclusions of type III
factors." The plan was synced. No other "filed" remains in the README.

## Questions for the author (answered)

- StochasticCalculus §6.1 and Brownian motion in `ℝ^d`: it does not cover it.
  `brownian_martingaleRepresentation` takes `B : ℝ≥0 → Ω → ℝ` with `IsBrownianReal B P` and the
  natural filtration of that one motion (StochasticCalculus `Suggested.lean`, lines 376–384). The
  Hermite basis of §6.1 is built on one-dimensional increments `ΔBᵢ/√Δtᵢ`. Neither StochasticCalculus
  nor any other roadmap on main states the vector form. The planned §7.4 therefore no longer uses a
  martingale representation (C01 above), and the README says that §6.1 states one for a real Brownian
  motion. This adds no new planned addition.
- Body and soul in 7.1: I could not read DeWitt or Rogers, so I did not adopt "the usual names in the
  literature" (that would be a claim I cannot source). The sentence now says only what can be
  checked: the two cited texts speak of the degree-zero part and do not use the words body and soul,
  and the roadmap uses them as names for the two parts. A search of the BBS19 and BCHS21 extractions
  finds "soul" zero times, and "body" only in "many-body" in one reference title. The plan was synced.

## Adversarial pass (changed and added statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §8.6 curvature formula, repaired | `c + ‖p‖²/(2m)` (`d = 1, 3`); `‖p‖² + ‖p‖³` | `E_r″(0) = 1/m`, `M_eff = m`; `E_r″(0) = 2`, quotient `1/(2(1 + ‖p‖)) → 1/2` | true | F01 |
| §8.6, excluded inputs | `‖p‖ + ‖p‖²`; `‖p‖⁴`; `‖p‖²(2 + sin(1/‖p‖))` | not differentiable at `0` (one-sided slopes `±1`), quotient `→ 0`; `E_r″(0) = 0`, quotient `1/(2‖p‖²) → ∞`; gradient `2p(2 + sin) − cos(1/‖p‖)p/‖p‖` does not tend to `0`, so not twice differentiable, and the quotient ranges over `[1/6, 1/2]` | consistent: each is outside the hypothesis, as its value requires | Check added for `‖p‖ + ‖p‖²` |
| §8.6, Hessian claim | unit `u`, radial `E` | `E(tu) = E(te₁)`, so `D²E(0)[u, u] = E_r″(0)`; polarisation gives `E_r″(0)·I`; `∇E(0) = 0` by evenness | true | F01 |
| §8.6 against 2.3 and 3.4 Checks | `min(κ‖p‖², ν)`; `min(‖P‖²/2, 1)` | `E_r″(0) = 2κ`, `M_eff = 1/(2κ)` (`1/2`, `1/2`, `1`); `E_r″(0) = 1`, `m_eff = 1` | agree | none |
| §7.4 step 1, elementary processes | `G·1_((a,b])·e_j`; pairs of intervals in one partition | `⟨DG, 1_((a,b])e_j⟩ = 0`, `δ(u) = G(B^j_b − B^j_a)`; trace products `⟨DGᵢ, g_k⟩⟨DG_k, gᵢ⟩ = 0`, since the factor with the earlier coefficient vanishes, and `⟨DGᵢ, gᵢ⟩ = 0` | true | C01 |
| §7.4 step 1, witness | `d = 2`, `u_t = B^2_(t/2)e₁` | not adapted to the filtration of `B¹`; `E δ(u)² = ∫₀ᵀ (t/2) dt = T²/4 = E‖u‖²` | true | C01 |
| §7.4 step 2 | `F` constant; `d = 1`; Doléans exponential of `h` | `u = 0`, `X = 0`; reduces to §7.3; `E∫‖𝓔_t h(t)‖²dt = ∫‖h(t)‖²e^(∫₀ᵗ‖h‖²)dt = e^(‖h‖²) − 1`, and `E𝓔_T² = 1 + (e^(‖h‖²) − 1) = e^(‖h‖²)` | true | C01 |
| §7.4 Check | `F = ‖B_T‖²` | `D_t^(j)F = 2B_T^j`, conditional expectation `2B_t^j`, `E F = dT`; Itô `dT + 2Σ∫B^j dB^j` | true | none |
| 4.5 reason sentence | II₁ against type III | Subfactors §2.5 is for II₁ factors; local algebras of a net are type III₁ (CKLW after (44)) | true | N02 |

## Checks run

- Dependency check (`gate --candidate … --only MathematicalQuantumTheoryDictionary`):
  `candidate: MathematicalQuantumTheoryDictionary is not in the merge order yet; checked as if placed
  after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)` and
  `depcheck: 108 roadmaps, 503 edges, 0 problem(s)`. No UPWARD or CYCLE line. An earlier run in this
  round, with the same edits, printed 499 edges. The unedited README, gated now, also gives 503, so
  the four extra edges come from the corpus, not from this repair.
- Section check (`gate --sections`): `sections: citations of roadmaps not on main read against the
  head of the open pull request that adds each: SegalBargmannSpaceAndCoherentStates (#3282 at
  9e20527)` and `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and
  UNSECTIONED (a roadmap new to main) block)`.
- Plan: `validate_plan` → `[]`; `design_summary` → "7 layers, 29 targets, 103 tests, 4 gaps (4 for
  suppliers)".
- `roadmaps resolve`: the same three leads as before, all planned additions:
  QuantumFoundations §8.6, WienerChaosAndMalliavinCalculus §7.4 and Subfactors §2.7.
- No elaboration was run, because a design has no `Suggested.lean`. No source was fetched: every
  locator used is in a text the manifest already records, and no `needs-references.toml` was written.

## Filed text

| Filed entry | Where | Status |
|---|---|---|
| Fröhlich Hamiltonian | §2.1, §2.2 | reworded: in 2.1 the locator now reads "remark after (1.26)" (N01). In 2.2 the fibre form is now "at strong coupling" rather than "of the filed text" (N02). The filed statement is unchanged. |
| Builds on: QuantumFoundations "planned momentum and dispersion units" | contracts, planned §8.6 | reworded: the differentiability hypothesis of the derived formula `M_eff = 1/E_r″(0)` now sits on `E` (F01). That formula is not a filed sentence. The filed definitions are unchanged. |
| Rules: "One place per notion" | §4.5 | reworded: the reason sentence of 4.5 no longer names the rule (N02), and the rule is still followed. |
| Function of an even element of a Grassmann algebra (body and soul) | §7.1 | reworded: only the attribution sentence for the words body and soul changed (answer to a question). The filed body/soul split is unchanged. |
| Fröhlich polaron path measure | §3.2 | same: the text of 3.2 is unchanged. Only the route of the planned WienerChaosAndMalliavinCalculus §7.4, which 3.2 cites, changed (C01). |

## Beyond the filed text

- In the planned QuantumFoundations §8.6: the gradient and Hessian clause, and the negative-control
  Check `E(p) = |p| + |p|²`.
- In the planned WienerChaosAndMalliavinCalculus §7.4: its first step, the identification of the
  divergence with the Itô integral for adapted processes of the joint filtration, together with the
  isometry, plus a route that needs no martingale representation.

## For the maintainer

- The planned WienerChaosAndMalliavinCalculus §7.4 now rests on WienerChaosAndMalliavinCalculus
  §§1.2, 4.2 and 5.1–5.3 and on StochasticCalculus §§3.2, 3.3, 5.4 and 6.4. At the package stage:
  - The unit's needs line in WienerChaosAndMalliavinCalculus writes its own sections without the
    roadmap's name.
  - That roadmap's supplier list (which names StochasticCalculus §§1.2–1.3, Layer 3 and §6.1) takes a
    sentence for §§5.4 and 6.4.
  - StochasticCalculus cites nothing of WienerChaosAndMalliavinCalculus, so no cycle arises.
- Ownership against open pull requests was re-checked with `roadmaps grep` over main and the open
  heads:
  - Clark–Ocone: only WienerChaosAndMalliavinCalculus §7.3 on main.
  - Effective mass: no definition; QuantumFoundations at its open revision still ends Layer 8 at 8.4.
- No name or id that another roadmap cites changed, since this roadmap is not on main.
