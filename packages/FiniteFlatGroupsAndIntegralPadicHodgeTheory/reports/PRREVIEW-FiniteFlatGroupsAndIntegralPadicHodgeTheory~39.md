# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #6292 at 996d153)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 511 changed lines since `c50442c`. I checked that this head repairs the two findings and three small corrections of the previous review, recomputed the statements the repair changed (the abstract `O`-linear multipliers of §R07.1.43 and the Lie module of §R07.1.44 as the dual of the `ω_G` of AbelianSchemesAndArithmeticModuli §A4.CR.7.2), read the new Kim and Hamacher locators against their arXiv texts, and resolved the supplier citations of the changed sections. All five points are repaired and I found no new defect: accepted, with no small corrections and no format notes. Nothing is left for a human to decide.

## Verified sound

Earlier remarks, at this head:

| earlier remark | passage at this head | status |
|---|---|---|
| R01: §R07.1.43 proved statements about PELModuliPartII §0.1's relative dual | "let such a duality be given on a class whose objects `X` carry ring homomorphisms `ι_X : O → End_S(X)`"; PELModuliPartII §0.1 is named only as an application | repaired |
| R02: `ω_G` and `Lie(G)` defined twice | "let `ω_G` be its module of invariant differentials of AbelianSchemesAndArithmeticModuli §A4.CR.7.2 … The **Lie module** is its dual"; §A4.CR.7.2 on the *Needs:* line and in the supplier contracts | repaired |
| C01: no source locators | Kim, Definition 2.3.1, pp. 8–9 in §R07.1.42; Hamacher, Definitions 2.8 and 2.10, Remarks 2.9 and 2.11, pp. 6–7 in §R07.2.30; both in References | repaired |
| C02: rigidity pointer without `p` nilpotent | "along nilpotent thickenings of affine bases on which `p` is nilpotent" | repaired |
| C03: description sentence on generality | the list of open points now has a bullet on §R07.2.30 (every scheme of characteristic `p`, `Fil⁰` imposed) and on §R07.1.42 (every scheme) | repaired |

Adversarial table:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| R07.1.43 `ι_X(a)^D = ι_{X^D}(a)` from `O`-linearity of the duality | `f = id_X`, `a·f = f ∘ ι_X(a)` | `(id ∘ ι_X(a))^D = ι_X(a)^D`; `a·id^D = ι_{X^D}(a)` | holds | none |
| R07.1.43 `K = O ⊗_ℤ ℚ`, `ι_X(c)` invertible | `O = ℤ_p[π]`, `c = π^{−1}` | `O ⊗ ℚ = O[1/p] = K`; `ι(π)·ι(π^{e−1}u^{−1}) = p`, invertible in `End⁰` | holds | none |
| R07.1.43 `λ ∘ ι_X(c)` is a quasi-polarisation | `λ` `O`-linear, `λ^D κ = −λ` | `(λι_X(c))^D κ = ι_{X^D}(c) λ^D κ = −ι_{X^D}(c) λ = −λ ι_X(c)` | holds | none |
| R07.1.43 Rosati involution unchanged by `c ∈ K^×` | `a` `O`-linear; also `a = ι(b)` | `ι(c)^{−1} a^† ι(c) = a^†`; `ι(b)^† = λ^{−1} ι_{X^D}(b) λ = ι(b)`, so `†` fixes `K` | holds | none |
| R07.1.43 `ρ^† ρ = ι_{G₀}(c)` iff multiplier `c` | `ρ^D λ ρ = λ₀ ι(c)` | `ρ^† ρ = λ₀^{−1} ρ^D λ ρ = ι(c)`; for `K = ℚ_p` this is `ρ^†ρ = c` of the list | holds | none |
| R07.1.43 Rosati Check on `μ_{p^∞} × ℚ_p/ℤ_p` | `e = ζ^{a′} ζ′^{−a}`, `ρ = (a, b)` | `(a,b)^† = (b,a)`, `ρ^†ρ = ab`; symmetric variant has `λ^D = λ ≠ −λ` | holds | none |
| R07.1.43 not a mutual supply with PELModuliPartII | *Needs:* line; PELModuliPartII §0.1 needs Layer R07.1 | this README asserts nothing about the relative dual; one direction of supply | holds | none |
| R07.1.44 `Lie(G) = Hom(ω_G, O_S)` | `μ_{p^∞}`, `ℚ_p/ℤ_p`, `p^n = 0` | `ω_{μ_{p^n}}` free of rank 1 for `m ≥ n`; `(1+εa)^{p^n} = 1`; étale levels give `ω = 0`, `Lie = 0` | holds | none |
| R07.1.44 sections `ker(G(T[ε]) → G(T))` | `m ≥ n`, `p^n = 0` on `T` | the kernel is an `O(T)`-module, killed by `p^n`, so it lies in `G_n(T[ε])` | holds | none |
| R07.1.44 against §A4.CR.7.2 | supplier text at this head | supplier: `ω_G` = differentials of `G[p^n]`, same for `n ≥ N`, locally free; `Lie(G^∨)` dual of `ω_{G^∨}`: same objects, one definition | consistent | none |
| R07.1.44 `Lie(F_G) = 0` Check | `𝔽_p`-algebra | `d(f^p) = p f^{p−1} df = 0`; `Lie(V)Lie(F) = Lie([p]) = 0` | holds | none |
| R07.1.42 Kim's height | `ρ = p^{−n} f` | Kim: `h(f) − h([p^n])`; README: `ht(f) − n·h(G)`; `ht([p^n]) = n·h(G)` | agree | none |
| R07.1.42 rigidity pointer | `ℤ_p[ε]/ε² → ℤ_p` (not `p`-nilpotent) | excluded by "on which `p` is nilpotent", as §R07.2.26 assumes | holds | none |
| R07.2.30 `Fil⁰` sentence against Hamacher | Definition 2.8, Remark 2.9 | Hamacher: formally smooth base, Frobenius equivariance, `Fil⁰` a consequence; README: every base, `Fil⁰` imposed and said so | consistent | none |
| R07.2.30 identity tensor | `t = id ∈ D ⊗ D^∨`, `n_j = 1` | `Φ(σ^*t) = F ∘ V = p = p^{n_j}·t`; preserves `ω_G` | holds | none |
| R07.2.23 level-one reading | `p > 2`; `p = 2`, `(ℤ/2)²` with `(−1)^{x₁y₁+x₂y₂}` | odd `p`: alternation automatic; `p = 2`: `⟨e₁, λe₁⟩ = −1`; clause assumes `p > 2` | consistent with §R07.1.43 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R07.1.42 | ModularCurves Layers 0.2, 0.3, 0.10 | yes (main) | yes: Deligne's theorem, Cartier duality, finite quotients | |
| §R07.1.42 | AbelianSchemesAndArithmeticModuli §§A3.1, A6.26; PELModuli §M1.1 | yes (head; main) | yes: isogenies of abelian schemes; isogeny categories | Checks and pointers |
| §R07.1.42, §R07.1.44 | HilbertModularVarietiesAndShimuraCurves §R18.5.4 | yes (main) | yes: strict action, relative height | pointer |
| §R07.1.43 | AbelianSchemesAndArithmeticModuli §A4.5a | yes (head) | yes: `TruncatedBT` with Cartier dual | |
| §R07.1.43 | ModularCurves Layer 0.2 | yes (main) | yes: Cartier pairing | |
| §R07.1.43 | AbelianSchemesAndArithmeticModuli §§A2.5, A3.5, A3.7, A4.12, A6.43 | yes (head) | yes: degree, pairings, level-one quasi-polarisation, Rosati | Checks and prose |
| §R07.1.43 | PELModuliPartII §0.1 | yes (head) | yes: states its relative dual is a duality in the sense of §R07.1.43, `O`-linear on `Hom` | consumer named, nothing asserted of it |
| §R07.1.44 | AbelianSchemesAndArithmeticModuli §A4.5a | yes (head) | yes: truncation into `TruncatedBT` | |
| §R07.1.44 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes (head) | yes: `ω_G`, independence of the level, local freeness, `Lie(G^∨)` as dual | |
| §R07.1.44 | AbelianSchemesAndArithmeticModuli §A1.3; ReductiveGroups Layer 2; JetSchemesAndArcSpaces §5.2 | yes | yes: `Lie(A/S)`; Lie algebras with bracket | scope pointers |
| §R07.2.30 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes (head) | yes: crystal with `F`, `V`, Hodge filtrations, Grothendieck–Messing | |
| §R07.2.30 | CrystallineCohomology §CR.1.2 | yes (head) | yes: tensor products, duals, isogeny category | |
| §R07.2.30 | SchemeAndStackFoundations §2.3 | yes (main) | yes: torsors | |
| §R07.2.23 | §R07.1.43; AbelianSchemesAndArithmeticModuli §§A4.5a, A4.CR.7.2 | yes | yes: level-one principal quasi-polarisations; `TruncatedBT`; Grothendieck–Messing | |

- Record against the merge base: 0 headings removed, 4 added at the ends of Layers R07.1 and R07.2; no layer or item removed, retitled or renumbered; `Suggested.lean` unchanged.
- Source locators checked against the text: 5 (Kim2013RZHodge lines 397–421, Definition 2.3.1 on printed pp. 8–9; Hamacher2016AlmostProduct lines 280–304, Definition 2.8 and Remark 2.9 on p. 6, Definition 2.10 and Remark 2.11 on p. 7).
- Library declarations opened at Tau Ceti `f98bd9c`: `Module.Flat.of_faithfullyFlat_of_flat` (`RingTheory/Flat/Tower.lean`), `TauCeti.Comodule.isInternal_weightSpace` (`Algebra/Coalgebra/Comodule/MonoidAlgebra/Basic.lean`).
- Cross-roadmap citations resolved: 21 sections in 10 roadmaps, on main or at this head.
- Automatic checks: all passed. Dependency check output: `depcheck: 27 roadmaps, 126 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on the unchanged `Suggested.lean` gives seven `sorry` warnings and nothing else.
- Seeded sample: all 15 targets lie in untouched text that the change does not affect, so this review does not re-check them. Downstream use: not run (a review of a change); the new sections are consumed by PELModuliPartII §0.1 and AbelianSchemesAndArithmeticModuli §A4.12 as pointers.
- Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicDifferentialEquationsAndRigidCohomology, LocalGaloisDeformationRings; nothing shared with the changed sections. Elsewhere: `ω_G` of a Barsotti–Tate group is owned by AbelianSchemesAndArithmeticModuli §A4.CR.7.2 and cited here; the relative dual by PELModuliPartII §0.1; quasi-isogenies of abelian schemes by PELModuli §M1.1 and AbelianSchemesAndArithmeticModuli §A6.26; HeckeStacksAndLocalShtukasPartII only lists Hamacher's paper as a reference. The open pull request #5417 also changes this folder and merges cleanly with this head.

Source independence: changed passages only; 5 passages compared with 2 sources (Kim2013RZHodge, Hamacher2016AlmostProduct), none shared beyond what the mathematics forces; the changed passages carry 5 locators, 4 of them to Hamacher2016AlmostProduct; arrangement not compared, since no layer is added, removed or reordered.

Research link: §§R07.1.42–R07.1.43 and R07.2.30 state the quasi-isogenies, quasi-polarisations and crystalline Tate tensors used for Rapoport–Zink spaces of Hodge type (Kim, Definition 2.3.1; Hamacher 2017, Definitions 2.8 and 2.10); the roadmap's headline theorems are Raynaud's uniqueness theorem and Kisin's 2006 classification. Rests on the README's Summary and the two texts read.

## Not verifiable

- Rapoport–Zink, *Period spaces for p-divisible groups* (1996): not in an open repository; §§R07.1.42–R07.1.43 were not compared with it (the README cites no locator into it).
- Illusie, *Grothendieck at Pisa: crystals and Barsotti–Tate groups*, §4.2, the supplier's source for `ω_G`: not opened; §R07.1.44 takes the statement from AbelianSchemesAndArithmeticModuli §A4.CR.7.2.
- Kim and Hamacher were read in the arXiv versions the README cites (`v6`, `v3`); the published numbering was not compared, and the README says it cites the arXiv numbering.

## Source issues

- none

## For the human reviewers

- none
