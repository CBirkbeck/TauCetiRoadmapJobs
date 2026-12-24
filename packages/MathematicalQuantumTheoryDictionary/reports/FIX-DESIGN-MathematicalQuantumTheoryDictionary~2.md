# Repair report: FIX-DESIGN-MathematicalQuantumTheoryDictionary~2

Review settled: REV-DESIGN-MathematicalQuantumTheoryDictionary (one review; findings F01–F04,
small corrections C01–C07, format notes N01–N03). Files changed:
`packages/MathematicalQuantumTheoryDictionary/design/README.md`,
`packages/MathematicalQuantumTheoryDictionary/design/plan.json`,
`packages/MathematicalQuantumTheoryDictionary/sources.toml`.

## F01 (P1) — applied

Right. With `ρ = |ψ|²`, `|ψ_α|²(y) = α³ρ(αy)` and `v(x − z/α) = α²v(αx − z)` give
`(v∗|ψ_α|²)(x) = α²(v∗ρ)(αx)`; the field at coupling `α` carries `√α`, so it is `α^(5/2)φ(αx)`
(at `α = 4`: `32φ(4x)`, not `16φ(4x)`). Old → new (1.2, second API item, README and plan):
"`x ↦ α²φ(αx)`" → "`x ↦ α^(5/2)φ(αx)`", with the two-line computation. Added a 1.2 Check (README
and plan test `check5`): `‖φ_α‖² = α²‖φ‖²`, `√α⟨φ_α, v∗|ψ_α|²⟩ = α²⟨φ, v∗|ψ|²⟩`, so
`E_α(ψ_α, φ_α) = α²E_1(ψ, φ)`, and `‖∇φ_α‖² = α⁴‖∇φ‖²`, i.e. `m_LP` scales by `α⁴`; the wrong
power gives `α` and `α³`. Pattern: no other occurrence of the dilated field (grep of README and plan).

## F02 (P2) — applied

Right: Check 2 of 4.10 and the Summary headline used, without saying so, that `A ⊗ B` is a
conformal net (recorded in 4.3) and Kawahigashi–Longo–Müger, Proposition 5. Repair (the review's
option (b), sharpened): the Check now opens "By two recorded results, that `A ⊗ B` is a conformal
net (4.3) and that the two-interval inclusions of a split, strongly additive net are irreducible
(Proposition 5 (b))", and derives the rest: irreducibility of the tensor inclusion
(`(A ⊗ B)(E) ∨ (A ⊗ B)(E′) ⊇ B(H_A) ⊗ 1, 1 ⊗ B(H_B)`), hence `μ_(A⊗B)(E) = μ_A·μ_B` at every
`E`, so Proposition 5 (a) is not needed for `A ⊗ B` (the review's third input drops out). It also
says what holds without the recorded results (split, strong additivity, `μ_(A⊗B)(E) ≤ μ_A(E)μ_B(E)`).
The Summary headline keeps its statement and adds which part rests on the two recorded results.

## F03 (P2) — applied differently

Right: the route of 3.2 uses the Clark–Ocone formula and an exponential-martingale bound
(Bley–Thomas, Lemma 4.1: BleyThomas17 lines 623–684) that the Needs line omitted.
WienerChaosAndMalliavinCalculus §7.3 states Clark–Ocone for a real Brownian motion only, and
StochasticCalculus §5.4 states the supermartingale bound and Novikov. Changes: 3.2 Needs, Layer 3
Dependencies, Scope, contracts and plan prerequisites gain StochasticCalculus §5.4 and
WienerChaosAndMalliavinCalculus §7.3; the route names its inputs (Lemma 4.1, Lemma 4.2). Because
the route needs the three-dimensional formula, which no roadmap states, it is planned as
WienerChaosAndMalliavinCalculus §7.4 (gap `clark-ocone-brownian-rd`, layer "Layer 7: the Brownian
realization (prose)", last unit 7.3), cited on the Needs line by layer and description.

## F04 (P2) — applied differently

Right: VonNeumannAlgebras §11.4 (main, lines 3489–3531) defines operator-valued weights and spatial
derivatives and has no tensor law; no roadmap states one (grep of main and open heads for tensor
products of operator-valued weights or spatial derivatives: no match). The review's second
placement, the end of VonNeumannAlgebras Layer 11, would make a cycle. The tensor product of
operator-valued weights is built with Haagerup's theorem, which Subfactors §2.5 states ("the two
operator-valued weight statements that VonNeumannAlgebras V11 does not make"). Subfactors §2.5
needs VonNeumannAlgebras Layer 11. So the three facts are planned at the end of Subfactors Layer 2
as Subfactors §2.7 (gap `tensor-operator-valued-weights`; 2.7 is free, Layer 2 ends at 2.6).
They are the tensor product `T₁ ⊗ T₂`, the tensor law of spatial derivatives, and
`(E₁ ⊗ E₂)⁻¹ = E₁⁻¹ ⊗ E₂⁻¹`, each with a route and a Check (`25`). The 4.5 API item now cites
Subfactors §2.7 and no longer attributes the laws to §11.4; the Needs line keeps
Subfactors §2.5 and VonNeumannAlgebras §§11.2, 11.4 and adds the planned section.

## Small corrections and format notes

All applied; none disputed. C01: 2.4 now says that Brooks–Seiringer Part II's displayed potential
`−2(−Δ)^(−1/2)Re φ` (BrooksSeiringer24 line 69) is to be read as `−2v∗Re φ` (Part I (1.2), Brooks
(1.5), Brooks26 line 62), `v∗ = 2√π(−Δ)^(−1/2)`. C02: 4.5 cites Kawahigashi §2.4 for Kosaki's
index and Kawahigashi–Longo–Müger §2 for the name only, noting that their Pimsner–Popa index of
`ℂ ⊂ M_n(ℂ)` is `n` (best constant `1/n`, KLM01 lines 223–229) against Kosaki's `n²`. C03: 4.9
defines `μ_A(E)` at each `E` where `A(E)` and `A(E′)` are factors; Check 1 adds that an
irreducible inclusion forces both. C04: 3.2 says the tilt is by `α·(I_T).toReal`, a.s. `αI_T`,
and `tilted` is `0` when not integrable (`Measure.tilted`, `tilted_of_not_integrable`,
`Mathlib/MeasureTheory/Measure/Tilted.lean` lines 44, 48). C05: the planned §8.6 defines `σ(P, H)`
as the support of the joint measure of UnboundedOperators §2.5, `E(p) = ∞` above an empty fibre,
effective mass for real `E` near `0`, plus the Check `P = 0`. C06: 7.1 cites the two sources for
the degree-zero decomposition and calls body and soul this roadmap's names. C07: done in prose,
not by marking the Needs line as 4.7 does. 3.3's Needs line is now Mathlib only, and a paragraph
after it says the Checks use §3.2 and StochasticCalculus §§1.2 and 1.4. This removes the scheduling
edge 3.3 → 3.2, which a Check-only marking would keep. N01: NoncompactQuantumSymmetry §P.5 added to
the contracts and plan suppliers. N02: the bridge Check uses `TauCeti.brownianBridge` coordinatewise
(real-valued: `TauCeti/Probability/BrownianMotion/Bridge/Basic.lean` line 85). N03: the locator
now points into the paragraph headed "Proof strategy of Theorem 1.1" (BrooksSeiringer22a lines
112–119); same fix in plan and `sources.toml`.

## Questions for the author (answered, no change)

- 4.9, is `A(I₁) ∨ A(I₃)` always a factor? Not settled by the sources read (KLM01 line 236 gives it
  for split nets of factors). The C03 restriction makes the definition independent of the answer.
- 2.2, pointwise infimum against the joint spectrum: on the common form domain,
  `⟨ψ, H(p)ψ⟩ = ⟨ψ, H(0)ψ⟩ − 2κp·⟨ψ, P_fψ⟩ + κ|p|²`, so `E(p) − κ|p|²` is an infimum of affine
  functions of `p`, hence concave and continuous; the lower semicontinuity the question asks for
  holds, and the recorded statement stands as the sources give it.

## Adversarial pass (changed and added statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 field of `ψ_α` | `α = 4`; `α = 1` | `√4·4²φ(4x) = 32φ(4x)`; `φ(x)` | true | F01 |
| 1.2 Check, pair scaling | Gaussian `φ = e^(−|x|²)` | `‖φ_α‖² = α⁵(π/(2α²))^(3/2) = α²(π/2)^(3/2)`; cross term `α^(1/2+5/2+2−3) = α²`; gradient `α^(5+2−3) = α⁴`; wrong power `α`, `α³` | true | added |
| 2.4 C01 clause | kernels on `ℝ³` | `π^(−3/2)/(2π²)^(−1) = 2√π`; square `4π` matches Check 4 | true | C01 |
| 3.2 tilt by `α·(I_T).toReal` | `α = 0`; Lipschitz paths | `tilted 0 = W_T`; `I_T = ∞` on a null set, `toReal = 0` there | true | C04 |
| 3.2 route, Lemma 4.1 | `ρ ≡ 0`; `p = 2` | `E e^A = e^(EA)`, bound `e^(EA)·1`; exponent `p²/(2(p−1)) = 2` | true | F03 |
| 3.2 `A = αI_T` | `f(r) = 2αe^(−r)`, ordered times | `2α∫∫_(s<t) = αI_T` (3.1 halving) | true | none |
| planned WCMC §7.4 | `F = |B_T|²`; `F` constant; `d = 1` | `D_t^(j)F = 2B_T^j`, conditional `2B_t^j`, `EF = dT`, Itô `dT + 2Σ∫B^j dB^j`; `D = 0`; reduces to §7.3 | true | F03 |
| 3.3 Needs | definition alone | uses only expectations on path space | true | C07 |
| 3.3 bridge Check | `d = 1`, coordinatewise | `B_T = 0`, `σ² = 0` | true | N02 |
| 4.5 Pimsner–Popa vs Kosaki | `ℂ ⊂ M_2`, trace | rank-one `p`: `tr(p) = 1/2`, PP index `2`; `Tr(h⁻¹) = 4` | true | C02 |
| 4.5 tensor law | `ℂ ⊂ M_2` (`h = diag(1/5, 4/5)`) ⊗ `ℂ ⊂ M_2` (trace); `E₂ = id`; `Ind(E₁) = ∞` | `Tr(diag(5, 5/4) ⊗ diag(2, 2)) = 25 = (25/4)·4`; `Ind(E₁)·1`; `∞·Ind(E₂) = ∞` | true | F04 |
| planned Subfactors §2.7 | `T₂ = id`; `M_i = B(ℂ^(n_i))`, `φ_i = Tr(k_i·)`; change of `ψ₁` | `(ψ₁∘T₁) ⊗ ψ₂`; density `k₁ ⊗ k₂` (a sum rule fails); cocycle `(Dψ₁′:Dψ₁)_t ⊗ 1` on both sides, so independent of `ψ_i` | true | F04 |
| 4.9 restriction | trivial net; irreducible inclusion | `A(E) = ℂ`, `μ = 1`; centres in `A(E)′ ∩ A(E′)′ = ℂ` | true | C03 |
| 4.10 Check 2 | `A = B` trivial; `B` trivial | `μ = 1·1`; `(A(E) ∨ A(E′)) ⊗ 1 = B(H_A ⊗ ℂ)`, `μ_(A⊗B) = μ_A` | true | F02 |
| planned QF §8.6 | `P = 0`; free particle; `|p|²(2 + sin(1/|p|))` | `{0} × σ(H)`, `E(p) = ∞` for `p ≠ 0`; `E = |p|²/(2m)`, `M_eff = m`; quotient in `[1/6, 1/2]` | true | C05 |

## Checks run

- Dependency check (`gate --candidate … --only MathematicalQuantumTheoryDictionary`):
  `candidate: MathematicalQuantumTheoryDictionary is not in the merge order yet; checked as if placed
  after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)`;
  `depcheck: 96 roadmaps, 423 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check (`gate --sections`): `sections: citations of roadmaps not on main read against the
  head of the open pull request that adds each: SegalBargmannSpaceAndCoherentStates (#3282 at
  9e20527)`; `sections: 0 finding(s) against 6dad4c3fe763`.
- Plan: `validate_plan` → `[]`; `design_summary` → "7 layers, 29 targets, 103 tests, 4 gaps (4 for
  suppliers)".
- `roadmaps resolve`: three leads, all planned additions: QuantumFoundations §8.6,
  WienerChaosAndMalliavinCalculus §7.4, Subfactors §2.7.
- No elaboration: a design has no `Suggested.lean`. No source fetched; every locator added is in a
  text the manifest already records (Bley–Thomas Appendix A.1 and Lemmas 4.1–4.2, Kawahigashi §2.4,
  Brooks–Seiringer Part I §1); no `needs-references.toml` written.

## Filed text

| Filed entry | Where | Status |
|---|---|---|
| L1 Pekar minimizer | §1.2 | same as filed; an API item corrected (F01, not a filed sentence), a Check added, locator fixed (N03) |
| L1 Landau–Pekar effective mass | §2.4 | reworded: citation clause on the source's displayed potential (C01) |
| L1 Fröhlich polaron path measure | §3.2 | reworded: tilt wording (C04), route inputs and Needs (F03); filed statement and Checks unchanged |
| L1 Effective diffusion coefficient | §3.3 | reworded: Needs line (C07), bridge Check coordinatewise (N02); filed Checks unchanged |
| L2 μ-index of a conformal net | §4.9 | corrected: C03. Filed "the minimal (Jones–Kosaki) index of the two-interval inclusion … It is defined for each E"; now "defined at each `E` for which `A(E)` and `A(E′)` are factors" (that index exists only for factors) |
| L2 Completely rational conformal net | §4.10 | reworded (F02): filed Check 2 kept unconditional, the two recorded results it rests on named, `μ_(A⊗B) = μ_A·μ_B` derived at each `E` |
| L4 Function of an even element of a Grassmann algebra (body and soul) | §7.1 | reworded: attribution of body and soul (C06) |
| Builds on | contracts | reworded: StochasticCalculus §5.4, WienerChaosAndMalliavinCalculus §7.3, NoncompactQuantumSymmetry §P.5 added |

## Beyond the filed text

- Planned supplier additions (design stage, `gaps` entries and contract entries): Subfactors §2.7
  (tensor products of operator-valued weights, spatial derivatives and inverse weights) and
  WienerChaosAndMalliavinCalculus §7.4 (Clark–Ocone formula for a Brownian motion in `ℝ^d`).
- New Checks: 1.2 pair scaling; 4.9 irreducible inclusion forces factors; §8.6 `P = 0`.
- New suppliers: WienerChaosAndMalliavinCalculus (main), StochasticCalculus §5.4,
  NoncompactQuantumSymmetry §P.5.

## For the maintainer

- The design now plans four supplier additions. At the package stage the section check does not
  apply additions, so their citations stay UNRESOLVED there until the units reach main; the
  QuantumFoundations §§8.5–8.6 entries already have this staging question.
- Ownership against open pull requests was checked with `roadmaps grep` (main and the 462 open
  heads) for tensor products of operator-valued weights and spatial derivatives, the Clark–Ocone
  formula, and new `### 2.7` / `### 7.4` headings in Subfactors and WienerChaosAndMalliavinCalculus:
  none found. `overlaps.md` lists no open pull request that changes this roadmap.
- No name or id another roadmap cites changed (the roadmap is not on main).
- Unverified, so not stated in the README: the review's remark that the Pimsner–Popa and Kosaki
  indices agree for the infinite factors of nets.
