# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #6292 at 17bb72a)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 480 changed lines since `c50442c`. I checked the four new sections (§§R07.1.42–R07.1.44 and R07.2.30) and the changed §R07.2.23 by working through their Checks and claims, and resolved every supplier citation they make. The mathematics is sound, but two ownership defects need fixing. First, §R07.1.43 proves statements about the relative dual of PELModuliPartII §0.1, although PELModuliPartII §0.1 itself needs Layer R07.1, so each roadmap now supplies the other. Second, §R07.1.44 defines `ω_G` and `Lie(G)` again beside AbelianSchemesAndArithmeticModuli §A4.CR.7.2, which this same pull request makes their owner. There are three small corrections (the new sections cite no sources, the rigidity pointer in §R07.1.42 omits that `p` must be nilpotent, and one sentence of the description) and no format notes. Nothing is left for a human to decide.

## R01 (P2) — §R07.1.43 proves statements about PELModuliPartII §0.1's relative dual, while PELModuliPartII §0.1 needs Layer R07.1, so the two roadmaps supply each other

An implementer of §R07.1.43 would first need PELModuliPartII's relative dual of biformal strict formal `O`-modules, and that dual is itself built on Layer R07.1. The merge order puts this roadmap (position 73) before PELModuliPartII (position 200). The dependency check cannot see the edge, because the *Needs:* line of §R07.1.43 (line 2495) does not list it.

**How I know.** The paragraph at lines 2469–2483 states that the relative dual "with its biduality, is such a duality on these modules with their `O`-action (PELModuliPartII §0.1)". It then asserts results about it:
- `λ ∘ ι(c)` is again a relative quasi-polarisation;
- multipliers may be locally constant `c : S → K^×` acting through `ι : K → End⁰_S(X)`;
- the statements of the section hold for these multipliers.

PELModuliPartII §0.1 needs "FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.1" (its line 197, on main and at this head). At its line 167 it states, on its own side, that its relative dual is a duality in the sense of §R07.1.43. So both roadmaps state the identification and each relies on the other. This README's own Scope section (line 9715) gives the relative dual to PELModuliPartII §0.1.

The mathematics is right. Because `λ` is `O`-linear, `(λ ∘ ι(c))^∨ ∘ κ = ι(c)^∨ ∘ (−λ) = −λ ∘ ι(c)`.

**Smallest change.** State the extension to `K^×`-valued multipliers abstractly in §R07.1.43:
- Take a duality of the kind described at lines 2455–2467 that is `O`-linear on `Hom` groups, where `O` is the ring of integers of a finite extension `K` of `ℚ_p` acting on the class.
- Then locally constant multipliers `c : S → K^×` act by `c·λ = λ ∘ ι(c)`, `λ ∘ ι(c)` is again a quasi-polarisation, and the statements of the section hold with `c` read as `ι(c)`.

Leave the identification of the relative dual to PELModuliPartII §0.1, which already makes it. A sentence naming that section as an application, asserting nothing about its objects, can stay. The pointers to HilbertModularVarietiesAndShimuraCurves §R18.5.4 in §§R07.1.42 and R07.1.44 only name a consumer's notion and need no change.

## R02 (P2) — `ω_G`, its dual `Lie(G)` and their local freeness, for a `p`-divisible group over a base on which `p` is locally nilpotent, are defined twice in this pull request: in §R07.1.44 and in AbelianSchemesAndArithmeticModuli §A4.CR.7.2

Two definitions of the same module in two roadmaps means two formalisations and no single owner. The paragraph at lines 2556–2562 also hands the supplier's own object back to it: it says the Hodge sequence of §A4.CR.7.2 "is formed with these modules", but §A4.CR.7.2 cannot use a section of this later roadmap.

**How I know.** At this head, §A4.CR.7.2 (lines 2107–2110 of its README, added in this pull request) defines `ω_G` for a Barsotti–Tate group over a scheme on which `p` is locally nilpotent:
- on an open where `p^N = 0`, `ω_G` is the module of invariant differentials of `G[p^n]`;
- it is the same for every `n ≥ N` and locally free of finite rank;
- `Lie(G^∨)` is the dual of `ω_{G^∨}`.

§R07.1.44 (lines 2533–2546) does the same:
- it puts `Lie(G)|_U = Hom(ω_{G_n}, O_U)` on an open `U` where `p^n O_U = 0`;
- it sets `ω_G = Lie(G)^∨`, which is `ω_{G_n}` on `U`;
- it asks for a proof that `Lie(G)` is locally free of finite rank.

"Owned here" (line 9556) then claims the Lie module. AbelianSchemesAndArithmeticModuli is at position 47 of the merge order and this roadmap at 73, so §A4.CR.7.2 is the earlier owner.

**Smallest change.** In §R07.1.44:
- take `ω_G` from §A4.CR.7.2, with its independence of `n` and its local freeness, and define `Lie(G)` as its dual (or say the definition is that section's);
- add §A4.CR.7.2 to the *Needs:* line (line 2575);
- keep as this section's own what §A4.CR.7.2 does not state: the fibre rank, base change, functoriality and `ℤ_p`-linearity, the connected part, and the `p`-adically complete case;
- in the last sentence of the paragraph (line 2561), say that §A4.CR.7.2's Hodge sequence uses that section's own `ω_G` and `Lie(G^D)`, which this section extends.

## C01 — The four new sections cite no source for their definitions, so a reader cannot match them with the literature, and §R07.2.30 silently widens one

§§R07.1.42–R07.1.44 and R07.2.30 carry no locator. Two arXiv texts match them:

| Source | Locator | Matches | What it gives |
|---|---|---|---|
| Kim, *Rapoport–Zink spaces of Hodge type* (arXiv `1308.5537v6`) | Definition 2.3.1, p. 8 | §R07.1.42 | the isogeny category as global sections of the Zariski sheaf `Hom ⊗ ℚ`, quasi-isogenies and their height |
| Hamacher, *The almost product structure of Newton strata in the deformation space of a Barsotti–Tate group with crystalline Tate tensors* (arXiv `1601.03131v3`) | Definitions 2.8 and 2.10, Remarks 2.9 and 2.11, pp. 6–7 | §R07.2.30 | crystalline Tate tensors, and the fppf-local type condition on the big crystalline site |

Both texts work over formally smooth bases in characteristic `p`, where the `Fil⁰` condition is automatic (Hamacher, Remark 2.9). §R07.2.30 is stated over every scheme of characteristic `p` and imposes `Fil⁰` instead.

Two additions would let a reader see which notion is meant:
- these locators, and the Rapoport–Zink book cited by locator for §§R07.1.42–R07.1.43 if wanted;
- one clause in §R07.2.30 on the wider base.

## C02 — The rigidity pointer in §R07.1.42 omits that `p` must be nilpotent on the base, which §R07.2.26 assumes; without it the lift does not exist

Line 2369 says "§R07.2.26 lifts them uniquely along nilpotent thickenings of affine bases". §R07.2.26 (line 4031) assumes `p` nilpotent in `S`.

A counterexample, for odd `p`:
- Let `G̃` be the lift of `μ_{p^∞} × ℚ_p/ℤ_p` to `ℤ_p[ε]/(ε²)` whose Hodge filtration over each `ℤ/p^n[ε]` is spanned by `e₁ + εe₂` (Grothendieck–Messing level by level).
- `p^N·(p, 1) = (p^{N+1}, p^N)` preserves that filtration modulo `p^n` only for `n ≤ N`.
- So the quasi-isogeny `(p, 1)` over `Spec ℤ_p` has no lift in `Hom⁰`.

Write "nilpotent thickenings of affine bases on which `p` is nilpotent".

## C03 — One sentence of the description does not hold for §R07.2.30

The description says "Each new section states the definition in the generality those papers use, except as listed at the end". §R07.2.30 defines crystalline Tate tensors over every scheme of characteristic `p`, while Kim and Hamacher use formally smooth bases (see C01), and the list at the end does not mention this.

A bullet under "Not included, and open points" would fix it: "FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.30 defines crystalline Tate tensors over every scheme of characteristic `p`, adding the condition `t_S ∈ Fil⁰` that Kim and Hamacher obtain from the formal smoothness of the base."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| R07.1.42 height of isogenies | `G = μ_{p^∞} × ℚ_p/ℤ_p` over `F̄_p`; `(p,1)`, `(1,p)`, `[p]` | kernels `μ_p`, `ℤ/p`: height 1 each; `[p]` height 2 = `h`; `ht(a,b) = v_p(a)+v_p(b)` | holds | none |
| R07.1.42 `Hom⁰` as Zariski sheaf | `S = ⨿_{n≥1} Spec k`, `ρ = (p^{−n})_n` on `μ_{p^∞}` | height `−n` on component `n`; not in `(∏ℤ_p)⊗ℚ`; quasi-compact `S`: sections = `Hom⊗ℚ` (Hom torsion-free) | holds | none |
| R07.1.42 isogeny iff inverse up to `p^N` | `f = (p,1)`, `g = (1,p)` | `g∘f = f∘g = p`, `N = 1`; `ht f + ht g = 2 = N·h` | holds | none |
| R07.1.42 `ht(ρ^D) = ht(ρ)` | `ρ = p^{−n}f`, `f` isogeny | `ker f^D ≅ (ker f)^D`, same rank; `h(H) = h(G)` | holds | none |
| R07.1.42 Check on abelian schemes | `ker f` of rank `p^m r`, `p ∤ r` | `K = K[p^m] × K[r]`, rank `K[p^m] = p^m`; `f[p^∞]` epi of height `m` | holds | none |
| R07.1.42 rigidity pointer | odd `p`, `ℤ_p[ε]/ε² → ℤ_p`, lift with filtration `⟨e₁+εe₂⟩` | `p^N(p,1)` lifts mod `p^n` only for `n ≤ N`; `(p,1)` has no lift | fails without `p` nilpotent | C02 |
| R07.1.43 skew-symmetry ⟺ `λ^Dκ = −λ` | `⟨x, λy⟩ = ⟨λy, κx⟩′ = ⟨y, λ^Dκx⟩` | `e(x,y) = e(y,x)^{−1}` exactly when `λ^Dκ = −λ` | holds | none |
| R07.1.43 alternation | odd `p`; `p = 2` via `e_n(jx′,jy′) = e_{n+1}(x′,y′)^p` | `μ_{p^n} ∩ μ₂ = 1`; `e_n(x,x) = e_{n+1}(x′,x′)² = 1` | holds | none |
| R07.1.43 truncated `p = 2` Check | `(ℤ/2)²` over `ℤ[1/2]`, pairing `(−1)^{x₁y₁+x₂y₂}` | symmetric, so `λ^D = λ = −λ`; `⟨(1,0), λ(1,0)⟩ = −1` | holds | none |
| R07.1.43 Rosati on `μ_{p^∞} × ℚ_p/ℤ_p` | `e = ζ^{a′}ζ′^{−a}`; symmetric variant `ζ^{a′}ζ′^{a}` | `(a,b)^† = (b,a)`; `ρ^†ρ = ab`; symmetric variant has `λ^D = λ ≠ −λ` | holds | none |
| R07.1.43 `a^{††} = a` | `λ^D = −λκ^{−1}`, `(λ^{−1})^D = −κλ^{−1}`, `a^{DD} = κaκ^{−1}` | product of the five factors is `a`; the two signs cancel | holds | none |
| R07.1.43 multipliers that are not locally constant | `S = Spec LC(ℤ_p, k)`, `c = 1 + px` | `|S| = ℤ_p`, components not open; `c mod p^n` factors through `ℤ/p^{n−1}`; `e(ρx,ρy) = e^c` | holds | none |
| R07.1.43 Check 1 (abelian schemes) | degree `d`, `ker λ` of rank `d²` (A2.5) | `ht λ[p^∞] = v_p(d²) = 2v_p(d)`; principal iff `p ∤ d` | holds | none |
| R07.1.43 relative-dual paragraph | `λ∘ι(c)` with `λ` `O`-linear | `(λι(c))^∨κ = −λι(c)`: true, but uses PELModuliPartII §0.1, which needs Layer R07.1 | cycle | R01 |
| R07.1.44 `Lie(μ_{p^∞})`, `Lie(F_G)` | `p^n = 0` | `(1+εa)^{p^n} = 1`: rank 1; `Lie(ℚ_p/ℤ_p) = 0`; `d(f^p) = 0` | holds | none |
| R07.1.44 independence of `n` | `m ≥ n`, `p^n = 0` | tangent group is an `O(T)`-module killed by `p^n`, so it lies in `G_n(T[ε])` | holds | none |
| R07.1.44 `ω_G = ω_{G_n}` | compared with A4.CR.7.2, lines 2107–2110 | same module, same generality; both assert local freeness | two owners | R02 |
| R07.2.30 `Φ` on `End(D)` | `t = id`, `t = D(a)` | `Φ(σ*t) = F∘σ*t∘V`: `FV = p·id`; `D(a)FV = p·D(a)` | holds | none |
| R07.2.30 `Fil⁰(D⊗D^∨)` | split `D_S = ω ⊕ C` | `ω⊗D^∨ + D⊗(D/ω)^∨` = the endomorphisms preserving `ω` | holds | none |
| R07.2.30 tensors of `μ_{p^∞}`, `ℚ_p/ℤ_p` | `e^{⊗m} ⊗ (e^∨)^{⊗n}` | factor `p^m` (`μ`), invariant iff `m = n`, in `Fil^{m−n}`; factor `p^n` (`ℚ_p/ℤ_p`), always invariant | holds | none |
| R07.2.30 Grothendieck–Messing Check | odd `p`, `W₂(k)`, `ω̃ = ⟨e₁+ce₂⟩`, `c ∈ pW₂` | `D(1,0)` projects to `e₁`; it preserves `ω̃` iff `c = 0` | holds | none |
| R07.2.30 the type condition is étale-local | odd `p`, `(ℚ_p/ℤ_p)²` over `F_p`, `s = x²+y²`, `t = x²+uy²` | `diag(1,√u)` étale-locally; discriminants `u`, `1`: no `ℤ_p`-isomorphism; one over `W(F_{p²})` | holds | none |
| R07.2.30 Hodge filtration of type `μ` | empty family, weight 1 on rank `r`; `μ_{p^∞}` | type `μ` iff `dim G̃ = r`; `μ_{p^∞}` has `μ(a) = a`; `s_α⊗1` of weight 0, in `Fil⁰` | holds | none |
| R07.2.30 isomorphism at a point with `k = k̄` | `𝒢` smooth, torsors over `W_n(k)` | smooth torsor has a `k`-point, lifts along `W_n → W_{n−1}`; `𝒢(W(k))` simply transitive | holds | none |
| R07.2.23 level-one quasi-polarised `BT₁` | `p > 2`; `p = 2`, `B = [[1,1],[1,0]]` | alternation automatic for odd `p`; `B(e₁,e₁) = 1` at `p = 2` | consistent with §R07.1.43 | none |
| R07.2.30 against Hamacher, Definition 2.8 | formally smooth `S`: `Fil⁰` automatic (Remark 2.9) | README: every characteristic-`p` `S`, with `Fil⁰` imposed | wider | C01, C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R07.1.42 | ModularCurves Layers 0.2, 0.3, 0.10 | yes (main) | yes: Deligne's theorem (killed by its rank), finite quotients | |
| §R07.1.42 | AbelianSchemesAndArithmeticModuli §§A3.1, A6.26 | yes (head) | yes: §A6.26 arrows have one global denominator | used by Checks |
| §R07.1.42 | PELModuli §M1.1 | yes (main) | yes: sheafified quasi-isogenies of abelian schemes | pointer |
| §R07.1.42, §R07.1.44 | HilbertModularVarietiesAndShimuraCurves §R18.5.4 | yes (main) | yes: strict action, relative height | pointer to a consumer |
| §R07.1.43 | AbelianSchemesAndArithmeticModuli §A4.5a | yes (head) | yes: `TruncatedBT.cartierDual` with biduality | |
| §R07.1.43 | ModularCurves Layer 0.2 | yes (main) | yes: Cartier duality of finite locally free groups | |
| §R07.1.43 | PELModuliPartII §0.1 | yes (head) | yes: relative dual with biduality | not on the *Needs:* line; mutual: R01 |
| §R07.1.43 | AbelianSchemesAndArithmeticModuli §§A2.5, A3.5, A3.7, A4.12, A6.43 | yes (head) | yes: rank `d²`, strongly alternating `e_{λ,n}`, level-one quasi-polarisation, Rosati over a base | used by Checks and prose |
| §R07.1.44 | AbelianSchemesAndArithmeticModuli §A4.5a | yes (head) | yes: truncation into `TruncatedBT` | |
| §R07.1.44 | AbelianSchemesAndArithmeticModuli §§A4.CR.7.2, A1.3 | yes (head) | yes: defines `ω_G`, `Lie(G^∨)` itself; `Lie(A/S) = ω_A^∨` | R02 |
| §R07.1.44 | ReductiveGroups Layer 2; JetSchemesAndArcSpaces §5.2; AdicSpacesPartII §R1.10 | yes | yes: Lie algebra with `Ad`/`ad`; `𝕍(ω_G)` with adjoint action; analytic Lie algebra | scope pointers |
| §R07.2.30 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes (head) | yes: crystal on the big base-compatible site, `F`, `V`, Hodge filtrations, Grothendieck–Messing | |
| §R07.2.30 | CrystallineCohomology §CR.1.2 | yes (head) | yes: tensor products, duals, isocrystals as `Hom ⊗ ℚ` | |
| §R07.2.30 | SchemeAndStackFoundations §2.3 | yes (main) | yes: torsors on a site | |
| §R07.2.23 | §R07.1.43 | yes | yes: level-one principal quasi-polarisations | |
| §R07.2.23 | AbelianSchemesAndArithmeticModuli §§A4.5a, A4.CR.7.2 | yes (main and head) | yes: `TruncatedBT` with height and Cartier duality; Grothendieck–Messing for Barsotti–Tate groups | Needs clause untouched; `BT_n` unobstructedness is Illusie via §R07.1.11, not §A4.CR.7.2 |

- Record against the merge base: no layer and no item removed, retitled or renumbered (0 headings removed, 4 added at the ends of Layers R07.1 and R07.2); `Suggested.lean` unchanged.
- Library declarations opened at Tau Ceti `f98bd9c`:
  - `Module.Flat.of_faithfullyFlat_of_flat` (`RingTheory/Flat/Tower.lean:45`);
  - `Module.Flat.of_flat_fiber` (`RingTheory/Flat/Fiber/Basic.lean`);
  - `TauCeti.Comodule.isInternal_weightSpace` (`Algebra/Coalgebra/Comodule/MonoidAlgebra/Basic.lean:454`, over a commutative semiring).
- Source locators checked: none, since the changed passages carry none (C01).
- Cross-roadmap citations resolved: 21 sections in 10 roadmaps, on main or at this head.
- Automatic checks: all passed. Dependency check output: `depcheck: 24 roadmaps, 113 edges, 0 problem(s)`. It cannot see R01, whose edge is on no *Needs:* line.
- Elaboration: `lake env lean` on the unchanged `Suggested.lean` gives seven `sorry` warnings and nothing else.
- Seeded sample: all 15 targets lie in untouched text that the change does not affect (README lines 1129–9192), so this review does not re-check them.
- Downstream use: not run, since this is a review of a change. The new §R07.1.43 is consumed by PELModuliPartII §0.1 (R01).
- Overlap check: I read the closest roadmaps: PadicHodgeTheory (main, and the heads of #4856 and #3027), BreuilKisinModules, PadicDifferentialEquationsAndRigidCohomology (main, and the head of #4629) and LocalGaloisDeformationRings. None shares an object with the four new sections. Objects shared elsewhere, with their owners:
  - `ω_G` and `Lie` of a Barsotti–Tate group: AbelianSchemesAndArithmeticModuli §A4.CR.7.2, the earlier owner (R02).
  - Relative-dual quasi-polarisations: PELModuliPartII §0.1 (R01).
  - Principal quasi-polarisations of Barsotti–Tate and level-one groups: AbelianSchemesAndArithmeticModuli §A4.12, for its theorem. Line 2452 records them as the case `n = 1` of §R07.1.43.
  - `ω_G` over `O_C`: HodgeTateAndCanonicalSubgroups §0.25, a later roadmap's special case of §R07.1.44, which owns the general notion.
  - The tensor datum, full fixer and tensor frames for displays: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §2.1, a later roadmap working with displays rather than crystals.
  - The open pull request #5417 also changes this folder and merges cleanly with this head.
- Source independence: changed passages only. I compared 5 passages with 2 sources (Kim2018RZHodge lines 397–421 and 1557–1569; Hamacher2017 lines 280–304) and found nothing shared beyond phrases the mathematics forces. The changed passages carry no source locator, so no source has a largest share. The arrangement was not compared, because no layer was added, removed or reordered.
- Research link: §§R07.1.42–R07.1.43 and R07.2.30 supply the quasi-isogenies, quasi-polarisations and crystalline Tate tensors on which Rapoport–Zink spaces of Hodge type rest (Kim 2018, Definition 2.3.1; Hamacher 2017, Definitions 2.8 and 2.10). The roadmap's headline theorems are Raynaud's uniqueness theorem (1974) and Kisin's classification (2006). This rests on the README's Summary and the two texts I read.

## Not verifiable

- Rapoport–Zink, *Period spaces for p-divisible groups* (1996): not in an open repository, so §§R07.1.42–R07.1.43 were not compared with it.
- Berthelot–Breen–Messing (1982) and Illusie (1985), the usual sources for the Lie module and the Hodge filtration: not in open repositories, not opened.
- Kim (arXiv v6) and Hamacher (arXiv v3) were read in their arXiv versions; their numbering was not checked against the published versions.

## Source issues

- none

## For the human reviewers

- none
