# Review of ShimuraCompactifications (pull request #6292 at c7f9a4f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 550 changed lines since `c50442c`. Checked: the new Layer 9 (9.1–9.6) in full, with every Check recomputed, every [Deligne] locator read at its printed page, every Tau Ceti declaration it names opened at the pin and every supplier section it cites resolved; the changed 7.33 and 8.53; the layer record against the merge base; the dependency check and the elaboration. No finding: the statements, sign conventions and worked examples of Layer 9 agree with each other, with AbelianSchemesAndArithmeticModuli A5.2–A5.3 and with Tau Ceti's polarization sign. Four small corrections and one format note, none blocking; one point (9.6 (b2)–(b4) carry no source locator) is left for the human reviewers.

## C01 — The need A1.6a of 7.33 is still listed neither in Layer 7's Dependencies nor in the supplier contracts

A reader who looks up what Layer 7 takes from AbelianSchemesAndArithmeticModuli finds A2.5, A2.8 and A3.6 in Layer 7's Dependencies (line 3128) and A0.1 through A5.6 in that roadmap's entry of the supplier contracts (lines 5241–5247), which this change extends for Layer 9; A1.6a is in neither, although 7.33 uses it in its text and its *Needs:* line (lines 3069 and 3076). This is the small correction of the previous review, not yet made. Add "A1.6a" to the AbelianSchemesAndArithmeticModuli list of Layer 7's Dependencies and "A1.6a (isotrivial abelian schemes)" to its entry of the supplier contracts.

## C02 — The Tau Ceti contract states a library baseline at which three of the declarations added for Layer 9 do not exist

The contract section opens with "The library baseline is Mathlib `1b1ccf4` and Tau Ceti `2fd255d`" (line 5086), and the bullet this change adds under it (lines 5107–5118) places `TauCeti.Hodge.HodgeStructureOn.dual` in `TauCeti/Geometry/Hodge/Dual/Basic` and `TauCeti.lieExpLattice`, `TauCeti.free_ker_lieExpAddMonoidHom` in `TauCeti/Geometry/Lie/Exponential/CommutativeGroup/Basic`. At Tau Ceti `2fd255d` the first file does not exist (the dual is in `TauCeti/Geometry/Hodge/Dual.lean`) and the second file contains neither name; all of them exist where the bullet says at the commit the repository's lake manifest pins, `f98bd9c` (Mathlib `9a422c5`). An implementer who checks out the stated baseline does not find them. The baseline sentence is older text that the new bullet now contradicts: name the manifest's commits in it, or say in the new bullet at which commit its declarations are read.

## C03 — The module docstring of `Suggested.lean` does not say why Layer 9 has no signature

The docstring lists, layer by layer for Layers 0–8, the headline results that have no signature and the carrier each lacks; the README now has a Layer 9 whose targets (Deligne's equivalence 9.2, the polarized equivalence 9.3(d), the analytic quotient 9.6) are likewise absent, and nothing says why. They are not statable at the pins: the pinned Tau Ceti has mixed Hodge structures, polarizations and the Lie exponential, but no semi-abelian varieties, hence no 1-motives. One bullet saying so, in the form of the others, completes the list.

## C04 — 9.5 cites Deligne's symmetric description for a statement over a base, while Deligne states it over an algebraically closed field

9.5 states the equivalence between symmetric data and 1-motives over a locally noetherian scheme `S` with isotrivial lattices, and then says that "[Deligne] gives the symmetric description in (10.2.12)–(10.2.13) … and leaves the proof of the equivalence (10.2.14), p. 69, to the reader; that proof, the comparison with the dual of 9.3 and the polarization statements are part of this target" (lines 4674–4676). Deligne's (10.2.11)–(10.2.14) concern 1-motives over an algebraically closed field: the objects of (10.2.13) are two abelian varieties in duality and two free `ℤ`-modules of finite rank (Deligne lines 2187–2189 and 2238–2250). A reader takes the sentence to mean that only the proof is missing from the source, when the relative statement is not there either. The route 9.5 gives (the extension of 6.3 and the reading of a point of `G` as linear forms on the lines `c(χ)`) does cover a base; add "over an algebraically closed field" to the sentence and the statement over `S` to the list of what is part of the target.

## N01 — The Examples of Layer 9 cite ModularForms §10D, which the supplier contracts do not name

The last example of Layer 9 (line 4886) compares with "the complex Tate curve of ModularForms §10D". The section exists and states that curve, but ModularForms appears nowhere else in the README, so the contracts give a reader no entry for it. One line under the supplier contracts, or "(used in the Examples of Layer 9 only)", would do.

<details>
<summary>What was checked</summary>

- Previous review: its one remark, a small correction (A1.6a missing from Layer 7's Dependencies and the supplier contracts), is not repaired; it is C01 above. It had no findings.
- The automatic checks all passed on this head. The check of the direction of supply (every roadmap this one cites must come before it in the merge order, so that no roadmap waits on a later one) read 29 roadmaps and 133 edges and reported no problem: no upward citation and no cycle. `Suggested.lean` is unchanged and elaborates with `declaration uses 'sorry'` at line 42 as its only warning.
- Record: the 9 layers of the README at the merge base are all present with their titles; Layer 9 is new; no heading, item or Lean declaration is removed.
- Another open pull request (#4856) changes this README and its head conflicts with this one in a single place, the AbelianSchemesAndArithmeticModuli entry of the supplier contracts, where both append to the same list item. The description states the rule for that case (whichever merges second is rebased onto the first), so no remark.
- The pull request's title and description were read in full against the head for this folder (the table row for 9.1–9.6, the paragraph on Layer 9, the sentences on 7.33 and 8.53, and the open point on 9.6 (b2)–(b4)): each agrees with the head.
- Not verifiable: see below.

</details>

## Verified sound

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.33 | AbelianSchemesAndArithmeticModuli A1.6a | yes, line 545 (added by this pull request) | yes: constant after a finite étale cover | as in the previous review |
| 7.33 | AbelianSchemesAndArithmeticModuli A2.5, A3.6 | yes, lines 1012, 1373 | yes | unchanged citations |
| 7.33 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes, line 10918 | yes: Zarhin's trick | unchanged |
| 7.33 | ArakelovGeometryAndAbelianHeights §5.0b | yes, line 1291 | yes | unchanged |
| 7.33 | NeronModelsAndSemistableAbelianVarieties §§1.8, 1.9 | yes, lines 389, 416 | yes | unchanged |
| 8.53 | ModularCurvesPartII §§3.6, 4.8, 9.1 | yes, lines 817, 1363, 2495 | yes: Tate n-gons; `q = q_w^w` at width `w`; compactified degeneracy maps | only the list form changed |
| 8.53 | AdicSpacesPartIII F0, R2 | yes, lines 192, 3234 | yes | unchanged |
| 9.1 | AbelianSchemesAndArithmeticModuli A5.1, A5.2, A5.5 | yes, lines 2400, 2447, 2551 | yes: `Λ = ker exp ≅ H₁`; weight `−1`, `H^{−1,0}` the `+i`-eigenspace, `Q = −E`; polarized equivalence | |
| 9.2 | AbelianSchemesAndArithmeticModuli A5.5 | yes, line 2551 | yes: polarized complex abelian varieties ↔ polarizable weight `−1` structures of types `(−1,0)`, `(0,−1)`, with homomorphisms ↔ integral Hodge morphisms | 9.2 uses both: the abelian part `A` of the quasi-inverse and algebraicity on the abelian quotients |
| 9.1, 9.2, 9.4, 9.6 | ComplexComparisonPartII C-1.1 | yes, line 191 | yes: analytification; convergent germ rings noetherian with completion `ℂ[[z]]` | germ statement is for coordinate stalks; 9.6 uses smooth `S` |
| 9.2, 9.4 | ComplexComparisonPartII C0.3, C0.4 | yes, lines 533, 584 | yes: bundle dictionary on manifolds; coherent analytification with tensor products | |
| 9.2, 9.6 | ComplexComparisonPartII C1.9 | yes, line 1166 | yes: `properSchemeGagaEquivalence`, nilpotents allowed | |
| 9.6 | ComplexComparisonPartII C4.4 | yes, line 1931 | yes: maps out of proper schemes, nilpotents allowed | |
| 9.3, 9.5, 9.6 | AbelianSchemesAndArithmeticModuli A2.2, A2.3, A2.5 | yes, lines 896, 938, 1012 | yes: dual, rigidified Poincaré bundle, biextension identities, polarizations | |
| 9.3, 9.5, 9.6 | AbelianSchemesAndArithmeticModuli A5.3 | yes, line 2500 | yes: factor `α(λ)exp(πH(z,λ)+πH(λ,λ)/2)`, `c₁([λ,μ]) = −E(λ,μ)`, `φ_L(v) ↔ exp(2πiE(v,·))` | the three conventions the Checks use |
| 9.4, 9.6 | AbelianSchemesAndArithmeticModuli A5.6 | yes, line 2571 | yes: polarized weight `−1` variations ↔ analytic families | |
| 9.6 | SchemeAndStackFoundations §4.10 | yes, line 7601 | yes: Grothendieck existence over a noetherian adic ring | |
| 9.6 | AlgebraicModuliForArithmeticGeometry Layer 6 | yes, line 8571 | yes: approximation in a henselian noetherian local G-ring | 9.6 lists henselian and G-ring for the germ ring as part of its target |

Adversarial table:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.1 Hodge realization | `[0 → A]`; `[0 → G_m^r]`; Kummer `[ℤ → G_m, 1 ↦ q]`, `q = 1, −1`; `[ℤ → G_a]` | `F⁰` = `−i`-eigenspace; type `(−1,−1)`, `F⁰ = 0`; `F⁰ = ℂ(2πi·e₀ − L·e₁)`, split iff `L ∈ 2πiℤ`; `q = −1`: `2e₀ − e₁ = (0,2) ∈ F⁰`; `G_a`: weight 0 with `F⁰ = 0` | all four Checks true | none |
| 9.1 ranks | general `M` | `rank H_ℤ = rank Y + 2 dim A + dim T`; `dim F⁰ = rank Y + dim A`; `W₋₂ ⊆ W₋₁` saturated (quotients `H₁(A)`, `Y` free) | consistent | none |
| 9.2 Deligne's equivalence | types forced by `F^{−1} = H_ℂ`, `F¹ = 0`; Kummer inverse; `z ↦ log z/2πi` to `ℂ/(ℤ+ωℤ)` | `p, q ∈ {−1, 0}`, weights `−2..0`; `u(1) = exp(L) = q`; the map sends weight `−2` generator to weight `−1`, not a morphism | holds; matches Deligne (10.1.3) | none |
| 9.3 twisted dual | `W_k`, `F^p` of `H^∨(1)` from dual and twist | `W_k = ann W_{−k−3}`, `F^p = ann F^{−p}`, `Gr_k = Hom(Gr_{−k−2}, ℤ)` | as stated | none |
| 9.3(b) | `[0 → A]`; Kummer, `q` not a root of unity; `q = 1` | `F⁰`-isotropy ⇔ `J`-invariance; `ψ(e₀,e₀) = 0 = ψ(e₀,e₁) + ψ(e₁,e₀)`, `Hom ≅ ℤ`; `q = 1`: `ℤ²` | Checks true | none |
| 9.3 lattice sign | Kummer dual, both signs | with `χ ↦ −h(χ)/2πi`: `−e₁^* ≡ (L/2πi)e₀^*`, period `q`; opposite sign gives `q⁻¹` | self-dual as stated | none |
| 9.3(c) abelian part | `λ_A = φ_L` | `Im μ(λ) = E(v,λ)`, identification gives `−E(v,λ) = Q`; Tau Ceti positivity `i·Q(x,x̄) = 2Q(v,Jv) > 0` on `F⁰` iff `Q = −E` | `ψ = −E`, not `E` | none |
| 9.4 Kummer family | loop around `q = 0` | `L ↦ L + 2πi`, `e₀ ↦ e₀ + e₁` | Check true | none |
| 9.5(a), second Check | `[ℤ → C, 1 ↦ P]` | `F⁰(H^∨(1)) = ℂ(p,1,ω)`; lattice `⟨(1,0),(p,ω),(0,1)⟩`; `w = (Im ω)m`; factors differ by `exp(−2πi(Im p)m)`, `ℂ`-linear exponent | `c(1) = P`, not `−P` | none |
| 9.5(b), third Check | `A = C`, `X = Y = ℤ`, `φ = 1` | `v₁ = ℓ_ω − ωℓ₁ − p·e_T`; `ψ(v₁,v₀) = −a_ω + ωa₁ + (1−ε)p`; `ε = 1 ⇒ a = 0`; `ε = −1` needs `2P = 0` | as stated | none |
| 9.5(b) alternating | general `(λ_A, φ)` | `ψ + ψ^t` satisfies (b) with zero lattice, torus and abelian parts, so is `0` | unique alternating `λ` | none |
| 9.6(a) Tate curve | Kummer, `ψ(e₁,e₀) = 1` | `i·ψ(v,v̄) = −4π log|q|`; `B = −log|q|`, `h = B/π` on the lift `v/2πi`; `Im ϖ = −log|q|/2π`; `E(ϖ,1) = 1` | positive iff `|q| < 1` | none |
| 9.6(a), second Check | third Check of 9.5 | `h(v₁,v₁) = 2 Im ω`, `h(v₀,v₀) = −Re σ/π`, `h(v₀,v₁) = p̄ − p̄ = 0` | as stated | none |
| 9.6(a)(ii) | rank count; `B = [[2,3],[3,2]]`; `|q| = 1` | `dim F⁰ = rank/2 ⇔ rank Y = dim T`; `det = −5`, signature `(1,1)`, `log|u|` vectors `(−2,−3)`, `(−3,−2)` independent; `q^ℤ` dense or `{±1}` | Checks true | none |
| 9.6(b1) | integral `m` positive on `Y ∖ 0` | semidefinite on `Y ⊗ ℝ` by density, radical rational, hence `0`; `B = −log|t|·m + C` | positive definite | none |
| 9.6(b2), last Check | `q = t`, `q = t²` | region `|q|^{1/2} < |z| < |q|^{−1/2}` open and injective; `j` poles 1 and 2; `(xy − t, t²)` tangent dim 2, `(xy, t²)` dim 3 | Check true | none |
| 7.33 | as in the previous review | twist by a double cover: `n = 2` needed; `ℙ¹`: isotrivial = constant | holds | none |
| 8.53 | width `w`; `Γ(N)` at infinity | `q_Tate = t^w`; `w = N` | agrees with ModularCurvesPartII 4.8 | none |
| Headline 8.55 (unchanged) | `id`; `Spec k[ε]`; `Spec(k × k)` | bijective; excluded by reducedness; excluded by connectedness | holds | none |

- Source locators read at the text: 12 of [Deligne], all correct with printed page = file page + 3: (10.1.1)–(10.1.4) pp. 53–56 (Deligne lines 1697–1805), (10.1.3.1), (10.1.3.2), Lemma (10.1.3.3) pp. 55–56, (10.1.10) p. 59 (line 1902), (10.2.3) and (10.2.3.4) p. 61, (10.2.3.8)–(10.2.3.9) pp. 62–63, (10.2.10) p. 66, (10.2.11) p. 67, (10.2.12)–(10.2.13) p. 68, (10.2.14) p. 69 with "left to the reader" (line 2251).
- Seeded sample: 9.5 and 8.53 fall in the change and were checked (rows above; 8.53 has no source locator); the other thirteen targets lie in untouched text the change does not affect.
- Library declarations opened at the pin (`f98bd9c`): `TauCeti.Hodge.MixedHodgeStructure` and `tateMixed` (`Geometry/Hodge/Mixed/Basic`, weight filtration rational, Tate lattice `ℤ ⊂ ℂ`), `MixedHodgeStructure.Hom` (`Mixed/Morphism`, a rational map), `IsPolarization` and `IsPolarizable` (`Polarization`; positivity `0 < i^{2p−n}Q(x, x̄)` on `H^{p,q}`), `HodgeStructureOn.dual` (`Dual/Basic`), `HodgeStructureOn.tateTwist` (`Tate/Twist`), `lieExp` (`Lie/Exponential/Basic`, root namespace), and the five names of `Lie/Exponential/CommutativeGroup/Basic`. No semi-abelian or 1-motive carrier in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations resolved: 34 section citations in 17 table rows; also ModularForms §10D (line 1177, complex Tate curve) and the consumer PELModuliPartII §10.2, which cites §§9.1–9.6 and 9.6(b4) as stated here.
- Downstream use: PELModuliPartII §10.2(i), 6 clauses: polarized 1-motive of boundary data → 9.5(b); its Hodge realization → 9.1; recovery from the polarized structure → 9.2, 9.3(d); holomorphic family → 9.4, 9.5(c); positivity and quotient → 9.6(a); comparison with a semi-abelian family on another base → 9.6(b4).
- Automatic checks: all passed; `depcheck: 29 roadmaps, 133 edges, 0 problem(s)`; elaboration: `sorry` at line 42 the only warning; the elaborated type of the one declaration matches 8.55.
- Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups; nothing shared. They use polarized 1-motives at the boundary and own none of 9.1–9.6. NeronModelsAndSemistableAbelianVarieties 3.14 owns the Raynaud 1-motive over a complete discrete valuation ring, a different object; no roadmap on main or open states the Hodge realization, Deligne's equivalence or the analytic quotient.

Source independence: changed passages only. 6 passages (9.1 construction and route, 9.1 over a scheme, 9.2 quasi-inverse, 9.2 algebraization, 9.3 Cartier dual, 9.5 symmetric data) compared with 1 source ([Deligne] §10), none shared: the README is English prose with its own normalization and routes, the source French. Largest share [Dimitrov], 54 of about 180 citations by key; the new Layer 9 compared with the contents of [Deligne] §10: independent (it omits the ℓ-adic and de Rham realizations, biextensions and curves of 10.1.5–10.4 and adds polarizations, families and the analytic quotient; 9.1 → 9.6 is the order its *Needs:* lines force).

Research link: Layer 9 is Deligne's theory of 1-motives (1974, §10); with Mumford's construction of 6.5 (Faltings–Chai 1990, Lan 2013) it gives the complex boundary charts that PELModuliPartII §10.2 uses for the toroidal compactifications of unitary Shimura varieties. Rests on the README (Layer 9, Downstream consumers) and on [Deligne] §10.

## Not verifiable

- 9.6 (b2)–(b4), the comparison of the analytic quotient with Mumford's algebraic construction: the README gives no source locator and states them as its own targets with a route. The route was read for consistency (each cited supplier states what it is used for, and the inputs no section states are listed as part of the target); the statements were not compared with any published text.
- Faltings–Chai, Chapter V, Proposition 2.2 (cited in 7.33, unchanged): no legal copy, as in the previous review.
- [Lan] locators quoted from 6.1–6.6 in Layer 6 (untouched, used by Layer 9 only through those sections) were not reopened.

## Source issues

- none

## For the human reviewers

- Not tested: 9.6 (b2)–(b4) cite no source; the pull request's description says the published comparison of analytic and algebraic boundary constructions that BHKRY §3.9 relies on could not be opened. `TauCetiRoadmap/ShimuraCompactifications/README.md`, lines 4745–4833.
