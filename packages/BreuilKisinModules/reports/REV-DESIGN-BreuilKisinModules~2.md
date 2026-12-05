<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/25376#issuecomment-7438175720 -->
Review (claude) of 9a759d2

Verdict: needs_changes

**Source independence:** 10 passages compared with 6 sources (the definitions of 3.1, 4.6 and 7.1, the statements of 4.4 and 4.5, the routes of 1.2, 3.1, 4.6 and 5.2, the new clause of 1.1), none shared beyond definitions and formulas that can be written one way; largest share DuLiu2026, 29 of 92 locators; contents compared with DuLiu2026: independent (its §§2.2–2.4 ↔ 4.1–4.3, an order the *Needs* lines of 4.2 and 4.3 force; its §3 is spread over 5.1, 5.2, 5.4, 5.5 after its §4.2 and §5 material; Layers 1–3 and 6 rest on other sources).

**Research link:** Layers 5 and 7 state the classification of semistable lattices of Liu (2010) and Du–Liu (2026, Theorems 3.3.3, 5.0.18); Layer 6 is Liu (2018, Theorem 2.2.1); Layers 1–2 extend Kisin (2006) and Bhatt–Morrow–Scholze (2018). Rests on the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) In 3.2 (c) the vectors `(1 ⊗ e)B` are not an `S_{K₀}`-basis of `Fil^h 𝒟_𝔐`, because `Fil^h S_{K₀}` is strictly larger than `E^h S_{K₀}`

   An implementer of 3.2 (c) is asked to prove that, with `φ_𝔐(e) = eA` and `AB = E^h`, the vectors `(1 ⊗ e)B` form "an `S_{K₀}`-basis of `Fil^h 𝒟_𝔐`" (`design/README.md`, 3.2, item (c); the same sentence is in the statement of 3.2 in `design/plan.json`). The first half of (c), over `𝔖`, is true: `Av ∈ E^h𝔖^d ⟺ v ∈ B𝔖^d`. The second half is false. Write `x = (1 ⊗ e)v` with `v ∈ S_{K₀}^d`; by the definition of 3.2, `x ∈ Fil^h 𝒟_𝔐` exactly when `Av ∈ (Fil^h S_{K₀})^d`, that is `v ∈ B·(E^{−h}Fil^h S_{K₀})^d`. So the claim is equivalent to `Fil^h S_{K₀} = E^h S_{K₀}`, which fails already for `h = 1`. Every element of `S` is uniquely `Σ_j b_j E^j/j!` with `b_j ∈ W[u]` of degree `< e` and `b_j → 0`. The element `f = Σ_{m≥0} p^{⌊m/2⌋}·E^{p^m}/(p^m)!` lies in `Fil¹S`, and `f/E = Σ_m p^{⌊m/2⌋−m}·E^{p^m−1}/(p^m−1)!` has unbounded denominators, so `f ∉ E·S_{K₀}`.

   Two instances. For `T = ℤ_p ⊕ ℤ_p(−1)` and `h = 1`: `A = diag(1, c^{−1}E)`, `B = diag(E, c)`, and `Fil¹𝒟_𝔐 = Fil¹S_{K₀} ⊕ S_{K₀}`, while (c) gives `E·S_{K₀} ⊕ S_{K₀}`. For `𝔐 = 𝔖{−1}` regarded with `h = 2` (Layer 3 only asks `E`-height `≤ h`): `B = cE`, so (c) gives `Fil²𝒟_𝔐 = E·S_{K₀}·(1 ⊗ e)`, whereas the first Check of 3.2 computes `Fil²𝒟_𝔐 = Fil¹S_{K₀}·(1 ⊗ e)`, correctly, by the division property. The Check and the item disagree. The sentence is taken from Du–Liu, proof of Theorem 3.2.1 (`DuLiu2026` lines 1004–1007), where it is asserted without proof; it is recorded under *Source issues*.

   The smallest change: in (c) keep the `𝔖`-basis statement and replace the second half by what is true and what 5.2 uses: the vectors `α = (1 ⊗ e)B` lie in `Fil^h 𝒟_𝔐`, and `Fil^h 𝒟_𝔐 = ⊕_j (E^{−h}Fil^h S_{K₀})·α_j`, where `E^{−h}Fil^h S ⊆ p^{−h}O_max` (for `j ≥ h`, `E^{j−h}/j! = (E/p)^{j−h}·p^{j−h}/j!` and `v_p(p^{j−h}/j!) ≥ −h`). On the first instance this gives `Fil¹S_{K₀} ⊕ S_{K₀}`, and on the second `Fil¹S_{K₀}·(1 ⊗ e)`, as the Check says. Step (i) of the route of 5.2 then reads: `E^iN^i(α_j) ∈ Fil^h 𝒟_𝔐` has coordinates in `p^{−h}O_max` on `α`, so `Y_g` has entries in `A^{(2)}_st,max[1/p]`; its conclusion is unchanged. The plan statement of 3.2 needs the same change.

2. **F02** (P2) The clause added to 1.1 says `ℤ_p(1)` has no finite `E`-height in the sense of §R07.4.12, where it has `E`-height `1`

   A reader who passes between 1.1 and the supplier is told the opposite of what the supplier says. The sentence (`design/README.md`, 1.1, first paragraph) reads: `T` has finite `E`-height here "exactly when some twist `T(−n)`, `n ≥ 0`, is `T(𝔑)` for an effective `𝔑`, which is finite `E`-height in the sense of Gao 2023, Definition 1.1.15, and of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.12; so `ℤ_p(1) = T(𝔖{1})` has finite `E`-height here but not in that effective sense". For Gao this is right: Definition 1.1.15 uses the covariant `(𝔐 ⊗ W(Fr R))^{φ=1}` (`Gao2023` lines 216–219). For §R07.4.12 it is not: that section, with §R07.4.13 (b), attaches a lattice `L` to a module by Kisin's contravariant `L = V_𝔖(𝔑) = T(𝔑)^∨`, and its own Check reads "`ℚ_p(1)`: the `G_{K∞}`-stable lattices `pⁿℤ_p(1)` correspond … to `p^{−n}𝔖e ⊂ ℰe`, all of `E`-height `1`" (`TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md`, §R07.4.12, *Checks*). So in the sense of §R07.4.12 `ℤ_p(1)` has finite `E`-height and `ℤ_p(−1)` has not, the dual of what the clause states. The same wording is in the statement of 1.1 in `design/plan.json`. The rest of the roadmap has the duality right (1.2 (b): `V_𝔖(𝔐(T)) = T^∨`).

   The smallest change: "…for an effective `𝔑`, which is finite `E`-height in the sense of Gao 2023, Definition 1.1.15; in the contravariant sense of §R07.4.12 it says that `T(−n)^∨ = V_𝔖(𝔑)` has finite `E`-height. So `ℤ_p(1) = T(𝔖{1})` has finite `E`-height here but not in Gao's effective sense, while in the sense of §R07.4.12 it is `ℤ_p(1) = V_𝔖(𝔖{−1})` that has `E`-height `1`." On the instance: `𝔖{−1}` has `φ(e) = c^{−1}Ee`, `T(𝔖{−1}) = ℤ_p(−1)`, `V_𝔖(𝔖{−1}) = ℤ_p(1)`, which is the supplier's Check.

**Summary.** The three findings of the first round are repaired, and the repairs were recomputed and hold. Two points still need a change. The second half of 3.2 (c) is false: the vectors `(1 ⊗ e)B` are not an `S_{K₀}`-basis of `Fil^h 𝒟_𝔐`, and the README's own Check of 3.2 contradicts it. The clause added to 1.1 says that `ℤ_p(1)` has no finite `E`-height in the sense of the supplier's §R07.4.12, where it has `E`-height `1`. There are two small corrections and three format notes, none blocking.

## C01 — In 4.5 (b) the base change of `c` along `e_γ` goes in the direction opposite to the linearised action of `γ`

4.5 fixes `c : M ⊗_{i₁} B^{(2)} ≅ M ⊗_{i₂} B^{(2)}` and an evaluation `e_γ` extending `ι^{(2)}_γ`, which by 4.3 sends the first copy of `u` to `[π♭]` and the second to `γ([π♭])`. The base change of `c` is then a map `W ⊗_{ι₀} M → W ⊗_{γ∘ι₀} M`, while the linearised action of `γ` is `W ⊗_{γ∘ι₀} M → W ⊗_{ι₀} M`, `a ⊗ m ↦ a·γ(m)`. Du–Liu have the other order (their diagram (14) sends `i₁` to `ι_γ`; Theorem 4.2.11 (2) writes `f_γ : M ⊗_{ι̃_γ} W ≅ M ⊗ W`; `DuLiu2026` lines 1502–1509, 1586–1592). Either say that the linearised action of `γ` is the inverse of the base change of `c`, or take `c` from `i₂` to `i₁`; the same wording then serves 5.2 (iii) and 7.3 (b). No stated result changes.

## C02 — The 5.2 route cites 3.2 (c) for "the basis `(1 ⊗ e)B`" of `Fil^h 𝒟_𝔐`

Once R01 is applied, step (i) of the route of 5.2 should say "the vectors `(1 ⊗ e)B` of 3.2 (c)" and name the bound `E^{−h}Fil^h S ⊆ p^{−h}O_max` as the reason `Y_g` has entries in `A^{(2)}_st,max[1/p]`. This is the consequence of R01 for a second section, listed so that it is not missed.

## N01 — "`(φ ⊗ 1)(N) = N`" in the fourth Check of 2.1 means the `ι₀(𝔖)`-span

For `N = ι₀(𝔖)·x` with `φ(x) = ax`, the set `(φ ⊗ 1)(N)` is `ι₀(φ(𝔖))·x`, a proper subset; its `ι₀(𝔖)`-span is `N`. "spans `N`" would say it.

## N02 — Du–Liu's formulas (5)–(6) of §3.1 carry the opposite sign

3.3 (b) cites Du–Liu, §3.1 (5)–(6), beside Liu's formula with `γ_i(−log[ε(g)])`. Du–Liu write `γ_i(log ε(g))` because their `N_S` is `u·d/du` (§3.1, first paragraph), minus the `N` of *Conventions*. A clause "with `N` of the opposite sign" would spare a reader the comparison.

## N03 — The pin hashes in the headings of the supplier contracts were not compared with the manifest

"pinned at `1b1ccf4`" and "pinned at `2fd255d`" stand in two headings; the package stage will check them when it writes the Lean file.

## Repairs of the first round

- **F01 (sign in 5.3 (iii)): repaired.** "so `log A(t) = −N·t` defines `N` with `Nφ = pφN`, with the sign of 3.3 (a): `τ` acts on `D̄` by `exp(−tN)`, while `τ(log[π♭]) = log[π♭] + t`." Recomputed: `τ(exp(ℓN)x) = exp((ℓ + t)N)exp(−tN)x = exp(ℓN)x`, `ℓ = log[π♭]`. It agrees with Liu 2018, (3.1.2), whose inverse map is `y ↦ Σ N^n(y)γ_n(log[π])` (`Liu2018` lines 373–375), and with (2.3.1).
- **F02 (equivalence of 3.1): repaired.** "`D ↦ 𝒟(D)` is fully faithful; `D` with `φ` and `N` is recovered … Hence the essential image consists of the filtered `(φ, N)`-modules `𝒟` over `S_{K₀}` with `f_π(Fil^i 𝒟) = 0` for large `i` and `Fil^{i+1}𝒟 = {x : N(x) ∈ Fil^i 𝒟 and f_π(x) ∈ f_π(Fil^{i+1}𝒟)}`". Recomputed below; the witness of the first round is now a Check and is excluded.
- **F03 (`Â_st` for general `K`): repaired** by the declared gap `breuil-ast-general-K` on PadicHodgeTheory §0.6, stated in 3.1, in the *Needs* lines of 3.1 and 3.3, in the scope and in the contracts, with the same slug in the plan.
- The small corrections C01–C07 and notes N01–N03 of the first round are applied. C06 introduced the sentence of R02.

## Adversarial table

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 1.1, new clause | `ℤ_p(1)`, `ℤ_p(−1)` | `T(𝔖{1}) = ℤ_p(1)`, not effective; `V_𝔖(𝔖{−1}) = ℤ_p(1)`, `E`-height `1` in §R07.4.12 | false for §R07.4.12: R02 |
| 1.1, "allows poles" | pole order `≤ n` | `φ` on `𝔐 ⊗ 𝔖{−n}` is `c^{−n}E^nφ_𝔐`, effective | true |
| 1.2 (headline) | weights `{1}`; `{−1, 1}`; `{0, 1}` Tate curve; route `T^∨(b)` | orders `(0, 1)`; `(1, 1)`; `(0, 1)`; weight `−a` of `V` ↦ jump `a + b` of `D*_st(V^∨(b))`, so `E^{a+b−1}` does not kill the cokernel | true |
| 1.2, Check 4 | `T_π` | Kummer cocycle `g ↦ g(π_n)/π_n` trivial on `G_∞` | true |
| 2.1 (a), (b) (headline) | `u^k𝔐`; `𝔐 + v𝔐`; `ι₀(𝔖)(1 + [π♭]^{1/p})`; `ι₀(𝔖)x`, `φ(x) = ax` | not Frobenius-surjective up to `E`; rank `2d`; (ii) fails; `g(x) = a^{fν}x`, `φ^f(x) = a^fx ≠ x`, so `x ∉ W(k)` | true; N01 |
| 2.1 route | uniqueness of the `𝒪_ℰ`-lattice | base change of étale `φ`-modules to `W(C♭)` is fully faithful, so the identity descends: two embedded étale lattices coincide | true |
| 3.1, full faithfulness and essential image | `S_{K₀}` with constant filtration; `D = K₀e`, jump `1`; `v ∈ Fil^i D_K` | `f_π(Fil^i) = K` for all `i`, excluded; `Fil² = Fil¹S·e`; lift `exp(ℓN_D)v`, `N(ℓ) = −1`, `N` of it is `0` modulo `Fil^{i−1}S·𝒟` | true |
| 3.1, `Â_st` | `u ↦ [π♭](1 + X)^{−1}` | `g` fixes it; `N = −u`; `N(log(1 + X)) = 1`; Liu 2008 has `g(X) = ε(g)X + ε(g) − 1` with `ε(g) = g([π])/[π]` | consistent with §0.6 and *Conventions* |
| 3.2 (c) | `ℤ_p ⊕ ℤ_p(−1)`, `h = 1`; `𝔖{−1}`, `h = 2` | `Fil¹ = Fil¹S_{K₀} ⊕ S_{K₀}` against `ES_{K₀} ⊕ S_{K₀}`; `Fil² = Fil¹S_{K₀}e` against `ES_{K₀}e`; `f = Σ p^{⌊m/2⌋}γ_{p^m}(E) ∈ Fil¹S ∖ ES_{K₀}` | false: R01 |
| 3.2 Check 1 | `𝔖{−1}` | `sE ∈ Fil² ⟺ s ∈ Fil¹` | true, refutes (c) |
| 3.3 (a) | `f = u`; `s(y) = exp(−ℓN)y` | `Σ γ_i(−c)u(N − 1)^i = u·e^c·exp(−cN)`, `e^c = [ε(g)]`; `g(s(y)) = exp(−cN)s(y)`; `N_{B_st}(s(y)) = 0 ⟺ N(ℓ) = 1` | true |
| 4.4 (d), Check 1 | `φ(w)`; `t^n/n!` | `((1 + μ)^p − 1)/(pν)`; `v_p(p^{q}q!/n!) = (q − s_p(q) + s_p(n) − r)/(p − 1) ≥ 0`, `→ ∞` | true |
| 4.5 (b) | direction of `c_γ` | base change `W ⊗_{ι₀} M → W ⊗_{γι₀} M`; action `W ⊗_{γι₀} M → W ⊗_{ι₀} M` | inverse of each other: C01 |
| 4.6 (c) | product with `(B, J, ℕ)^a` | `C = B⟦u⟧[u_B/u, u/u_B]{(u_B/u − 1)/J}^∧_δ`, as Du–Liu, proof of Proposition 5.0.16 | agrees |
| 4.6 Check 1 | trivial log structure on `𝔖` | restriction to `𝒪_K` trivial, `f*M_X` generated by `π` | not an object, true |
| 5.1 Check 2 | `K = ℚ_p(ζ_p)`, `T = 𝒪_{K₁}` | (1), (2) hold, action on `W(k) ⊗ T` nontrivial | true |
| 5.2 | `ℤ_p(−1)`; route (i) | `g(𝔱) = χ(g)𝔱` on `G_∞`; coordinates of `Fil^h𝒟` on `α` lie in `p^{−h}O_max` | statement true; route wording C02 |
| 5.3 (iii) (headline) | rank two, `N e₁ = e₀` | `τ(e₁ + ℓe₀) = e₁ − te₀ + (ℓ + t)e₀` | fixed, true |
| 5.4 (headline) | `T_π` against `ℤ_p(1) ⊕ ℤ_p`; order of dependencies | same `𝔖{1} ⊕ 𝔖`, both `Hom_{G_∞}` vanish; 5.2 needs neither 5.1 nor 5.3 | true, acyclic |
| 7.3 (headline) | crystal with poles; finite ramified character | value at `𝔖` is free with bounded pole order, so a twist is effective; finite-order semistable ⇒ unramified | true |
| gap `breuil-ast-general-K` | §0.6 at main | "For finite `K/ℚ_p`"; has `g`, `φ`, `N_π`, `z ↦ [π̄_l](1 + X_l)^{−1}`, no filtration | precise, minimal |

## Duplication audit

Searched by object in the pinned Mathlib and Tau Ceti and over the roadmaps on main and at the open heads. `PreTilt` (`Mathlib/RingTheory/Perfection.lean`), `WittVector.fontaineTheta` (`Mathlib/RingTheory/Perfectoid/FontaineTheta.lean`), `BDeRhamPlus`, `BDeRham` (`Mathlib/RingTheory/Perfectoid/BDeRham.lean`) and `Polynomial.IsEisensteinAt` exist at the pin; the pinned Tau Ceti has no Breuil–Kisin or Kisin-module file. `(φ, Ĝ)`-modules are named only in a historical remark of FiniteFlatGroupsAndIntegralPadicHodgeTheory; `A^{(2)}_st`, the rings `S_{π,π′}` and log prismatic F-crystals of semistable lattices are stated nowhere else. AInfCohomology's "uniformizer-choice transport" concerns cohomology complexes, not lattices. PrismaticCohomologyPartIV §8.20 has the integral site with the flat topology and names a strict variant; 4.6 states the strict flat topology on it and says so. §§8.73–8.74 are Laurent F-crystals on the saturated site, set apart in the scope. CrystallineRepresentationsAndKisinModules states in its own scope that it does not compare its `N(L)` with Breuil–Kisin modules; its §§5.6, 5.8 (c), (h), (i), 5.9 and 7.6 exist as cited, and so does §3.3a of SelmerBoundsForAnticyclotomicTwists. No open pull request drops an id cited here, changes this roadmap or adds a second copy of it.

Overlap check: read PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, CohomologyComparisons, CrystallineRepresentationsAndKisinModules, SelmerBoundsForAnticyclotomicTwists, SelmerLengthBoundsAndLocalLifting, WachLatticesOverTheCyclotomicTower, RationalAnalyticPrismatization; the log prismatic site is PrismaticCohomologyPartIV's (§8.20), used here in its strict variant; Laurent F-crystals on the log site are PrismaticCohomologyPartIV's (§§8.73–8.74); `Â_st` and `B̂⁺_st` are PadicHodgeTheory's (§0.6, with the gap); nothing else shared.

## Supplier-order audit

    candidate: BreuilKisinModules is not in the merge order yet; checked as if placed after HardSphereDynamicsAndKineticLimits (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 242 edges, 0 problem(s)

No UPWARD and no CYCLE line. All nine suppliers are on main. Headings resolved at main this round: PrismaticCohomologyPartIII §§7.1, 7.4–7.6, 7.8, 7.12–7.14, 7.21–7.25; PrismaticCohomologyPartIV §§8.7, 8.20, 8.73, 8.74; AInfCohomology §§AI.0.2, AI.2.1–AI.2.3, AI.7.1; PrismaticCohomology §§0.62, 0.73, 0.76; PrismaticCohomologyPartII §3.9; PadicPeriodRings §§1.5, 3, 4.1–4.3; PadicLocalLanglandsForGL2Qp §0.2; PadicHodgeTheory §§0.5, 0.6, 3.4, 3.5; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.1, R07.4.1, R07.4.2, R07.4.5, R07.4.6, R07.4.10–R07.4.13, R07.4.15, R07.4.16, R07.4.18, R07.4.19, R07.4.21, R07.4.26, R07.4.31, R07.4.34. The monodromy dictionary of *Conventions* was read against §0.5 (`N(u_π) = −1/e_K`) and §0.6 (`N = −N_π/e`).

Both declared gaps are precise, minimal and declared under the same slug in the plan and the README. `breuil-ast-general-K` asks one construction at one generality; ProetaleCohomologyOfPAdicCurvesAndTowers asks the same section for `B̂⁺_st` over the same fields.

## Headline theorems and downstream use

Headlines (from the *Summary*): 1.2; 2.1 (a) with 2.2 (a); 5.4 with 5.5; 7.3 with 6.2. There is no Lean file at the design stage, and this lane does not elaborate.

## Copyright, licences and scope

Source independence: 10 passages compared with 6 sources (the definitions of 3.1, 4.6 and 7.1, the statements of 4.4 and 4.5, the routes of 1.2, 3.1, 4.6 and 5.2, the new clause of 1.1), none shared beyond definitions and formulas that can be written one way; largest share DuLiu2026, 29 of 92 locators; contents compared with DuLiu2026: independent (its §§2.2–2.4 ↔ 4.1–4.3, an order the *Needs* lines of 4.2 and 4.3 force; its §3 is spread over 5.1, 5.2, 5.4, 5.5 after its §4.2 and §5 material; Layers 1–3 and 6 rest on other sources).

Research link: Layers 5 and 7 state the classification of semistable lattices of Liu (2010) and Du–Liu (2026, Theorems 3.3.3, 5.0.18); Layer 6 is Liu (2018, Theorem 2.2.1); Layers 1–2 extend Kisin (2006) and Bhatt–Morrow–Scholze (2018). Rests on the sources read.

## Verified sound

- Locators read at their place this round, for the sampled targets the first round had not read: 1.2 (Kisin 2006, Proposition 2.1.5, Lemmas 2.1.15, 1.2.2; Liu 2010, Theorem 2.1.1; Gao 2023, §7.1 and the footnote of Theorem 1.1.11), 2.1 (Kisin, Proposition 2.1.12), 3.1 (Liu 2008, §2.2, Theorem 2.2.1; Liu 2018, §2.3 and proof of Lemma 3.1.1), 3.3 (Liu 2008, Lemmas 3.4.3, 5.1.1, 5.2.1, Corollary 5.2.2; Liu 2018, (2.3.1), Theorem 2.3.2, (3.1.2); Liu 2010, (3.2.1); Du–Liu, §3.1), 4.4 (Liu 2010, §2.2, Lemma 2.2.1, Remark 2.2.2; Du–Liu, Lemma 3.3.1), 4.5 (Du–Liu, Theorem 4.2.11, Lemmas 4.2.6–4.2.8, 4.3.3), 4.6 (Du–Liu, Definition 5.0.6, Proposition 5.0.8, Example 5.0.9, Lemma 5.0.10, Proposition 5.0.16), 5.2 (Du–Liu, Theorem 3.2.1, Proposition 3.2.2, Lemma 3.2.3), 7.3 (Du–Liu, Theorems 1.1.3, 5.0.18, Definition 5.0.17). The other sampled targets (1.1, 1.4, 3.2, 4.1, 4.7, 5.4) carry computed rows from the first round; 3.2 (c) was recomputed and fails (R01). No locator is flagged as unverified by the author.
- 21 rows of computed instances above; the Checks of the 27 targets were read, and none is false (the first Check of 3.2 is true and refutes 3.2 (c)).
- The manifest records the 17 cited works; no machine path in the README, the plan or the manifest.
- Downstream use: 2.1 (a) as CrystallineRepresentationsAndKisinModules applies it, 7 clauses: finite `E`-height → 1.1; `ι₀` → §R07.4.16; `𝔐₀(T)`, `M₀(T)` → 1.3; `W(C♭)`, `A_inf` → Mathlib `PreTilt`, `WittVector`; `G_∞` and its action → §R07.4.1; `φ ⊗ 1` → the Witt Frobenius; pointwise fixedness → 2.1 (i).
- Downstream use: 5.4, 8 clauses: Breuil–Kisin module → *Conventions*, PrismaticCohomologyPartIII §7.4; `A^{(2)}_st` → 4.2; `ι_st`, `I₊`, `G_K`-stability → 4.3; `Ĝ`, `H_K`, `τ` → *Conventions*; `T̂` → 5.1; semistable, weights → PadicPeriodRings §§4.2–4.3; quasi-inverse → 5.2 (route through 3.2 (c), R01) with 3.3 (`Â_st` by the declared gap); semistability of the realisation → 5.3.
- Downstream use: 7.3, 6 clauses: the site → 4.6 with PrismaticCohomologyPartIV §§8.7, 8.20; crystals, `O_Δ{n}` → 7.1; evaluation → 7.2; self-product → 4.7; lattices → 5.4; crystalline compatibility → PrismaticCohomologyPartIII §7.22.

## Not verifiable

- Breuil 1997 (§6, Proposition 6.2.1.1) and Liu 2007 (Lemmas 7.1.2, 7.1.3, 7.3.1): uncertified, texts not available; read only through Liu 2008, 2010 and 2018.
- Elaboration: not available in this lane; the design has no Lean file.
- Ownership against open pull requests was checked through the search over their heads and by reading the eight roadmaps named in the overlap line, not every folder.
- The pin hashes in the contract headings (N03).

## Source issues

- **Error** in DuLiu2026 at the proof of Theorem 3.2.1 (§3.2): the source says the vectors `(e*)B` are also a basis of `Fil^h` of the Breuil module over `S[1/p]`; it should be that `Fil^h` is the sum of the `E^{−h}Fil^hS[1/p]·α_j`; affects the proof.
- **Gap** in Liu2008 at Theorem 2.2.1 with the definition of §2.2: the source says the functor to filtered modules over `S_{K₀}` is an equivalence; it should exclude objects such as `S_{K₀}` with constant filtration; affects a stated result.

## For the human reviewers

- **Not tested.** Breuil1997 and Liu2007 are uncertified; the recovery statement of 3.1 and the lemmas behind 4.4 (c) were read only as later papers quote them.
- **Scope.** The gap `bk-twist-frobenius-pole` asks a roadmap on main to correct a sign of an exponent in its §R07.4.15; whether that is a supplier gap or a direct correction is a maintainer's choice.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9a759d20c5b0b082da2100d8dab0bf7fb8c8c71f", "job": "REV-DESIGN-BreuilKisinModules~2", "model": "fable", "worker": "chris-x29"} -->
