# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #6719 at 0c8e708)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 511 changed lines since `5f5a1c8`. The previous review's one finding is repaired: the folder at this head is `main`'s folder file for file, so it no longer conflicts with `main`. I checked the four new sections (§§R07.1.42–R07.1.44, R07.2.30), the §R07.2.23 edit, the two sentences taken over from `main` since the last review and the added scope, supplier and reference lines: statements and Checks recomputed, every cited section opened, the Kim and Hamacher locators read. Accepted: no finding, no small correction, no format note. One fact is left for a human: merging this part now changes nothing in this folder.

## Previous findings

- R01 (P1, the folder's change is already on `main` and the head conflicts with it there): repaired. The two sentences the earlier head lacked now stand in the README: "PELModuliPartII §0.1 applies this to the relative dual of its biformal strict formal `O`-modules" (end of the `K^×`-multiplier paragraph of §R07.1.43) and "The Lie algebra of a group scheme, with its bracket and adjoint action, belongs to ReductiveGroups Layer 2 and JetSchemesAndArcSpaces §5.2, and that of an analytic group to AdicSpacesPartII §R1.10" (Not built here). The folder at this head has no difference from `main` (`3102341`), and a trial merge of the head with `main` reports no conflict in it.
- C01 (the description said #6292 stays open): repaired. It now reads "#6292 is merged into `main` unsplit, so `main` already holds every section this part adds", and of this folder "carries main's `README.md` unchanged, so it merges into `main` without conflict".

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R07.1.42 | ModularCurves Layer 0.2 | yes, on `main` (`### 0.2 Finite locally free group schemes and Cartier duality`) | yes | rank kills the group; Cartier duality of exact sequences |
| §R07.1.42 | ModularCurves Layer 0.3 | yes (`### 0.3 Finite quotients and torsors`) | yes | fppf quotient |
| §R07.1.42 | ModularCurves Layer 0.10 | yes (`### 0.10 Quotients by finite locally free subgroups`) | yes | quotient by a finite locally free subgroup |
| §R07.1.42 (Checks, prose) | AbelianSchemesAndArithmeticModuli §§A3.1, A6.26 | yes | yes | isogenies over a base; one global denominator |
| §R07.1.42 (prose) | PELModuli §M1.1; HilbertModularVarietiesAndShimuraCurves §R18.5.4 | yes | yes | pointers to the abelian and strict-module analogues, not needs |
| §R07.1.43 | AbelianSchemesAndArithmeticModuli §A4.5a | yes (`### A4.5a Truncated Barsotti–Tate groups`) | yes | truncated groups and their Cartier dual |
| §R07.1.43 | ModularCurves Layer 0.2 | yes | yes | the Cartier pairing |
| §R07.1.43 (Checks, prose) | AbelianSchemesAndArithmeticModuli §§A2.5, A3.5, A3.7, A4.12, A6.43 | yes, all five headings | yes | degree, Weil pairings, polarized pairings, odd-prime lifting, Rosati |
| §R07.1.43 (prose) | PELModuliPartII §0.1 | yes, on `main` | yes | §0.1 states its relative dual is a duality "in the sense of" §R07.1.43, with `(κ_X)^∨ ∘ κ_{X^∨} = id`; a consumer pointer |
| §R07.1.44 | AbelianSchemesAndArithmeticModuli §§A4.5a, A4.CR.7.2 | yes | yes | truncation; `ω_G`, level independence, local freeness |
| §R07.1.44 (prose) | AbelianSchemesAndArithmeticModuli §A1.3; ReductiveGroups Layer 2; JetSchemesAndArcSpaces §5.2; HilbertModularVarietiesAndShimuraCurves §R18.5.4 | yes | yes | `Lie(A/S)`; counit-derivation Lie algebra and adjoint; kernel of truncation `𝕍(ω_G)`; strict action |
| §R07.2.30 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes (`### A4.CR.7.2 Crystalline Dieudonné theory`) | yes | crystal, `F`, `V`, base-compatible site, Hodge filtration |
| §R07.2.30 | CrystallineCohomology §CR.1.2 | yes (`### CR.1.2 Crystals, isocrystals and F-crystals`) | yes | tensor products, duals, isogeny category |
| §R07.2.30 | SchemeAndStackFoundations §2.3 | yes (`### 2.3 Torsors and the first cohomology`) | yes | torsors under a sheaf of groups |
| §R07.2.23 (changed) | §R07.1.43; AbelianSchemesAndArithmeticModuli §§A4.5a, A4.CR.7.2 | yes | yes | level-one principal quasi-polarisations; Grothendieck–Messing |
| Not built here (changed) | PELModuliPartII §0.1; AbelianSchemesAndArithmeticModuli §§A6.26, A6.27, A6.43; PELModuli §M1.1; ReductiveGroups Layer 2; JetSchemesAndArcSpaces §5.2; AdicSpacesPartII §R1.10 | yes, each on `main` | yes | ownership pointers; §R1.10 is "the Lie algebra of an analytic group" |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §R07.1.42: `Hom⁰` over quasi-compact `S` is `Hom ⊗ ℚ` | finite cover with non-quasi-compact overlaps | finite equalizer commutes with `⊗ℚ`; presheaf separated on every open since `Hom` is torsion-free | holds | none |
| §R07.1.42: `g` with `g∘f = p^n`, height `n·h(G) − ht(f)` | `f = (p,1)` on `μ_{p^∞} × ℚ_p/ℤ_p`, `n = 1` | `g = (1,p)`; `rk(G_1/ker f) = p²/p = p`; `ht(g) = 1 = 1·2 − 1` | holds | none |
| §R07.1.42: `ht(ρ^D) = ht(ρ)` | `ρ = p^{−1}`; `ρ = (p,1)` | `−h(G^D) = −h(G)`; kernels `μ_p`, `ℤ/p`, heights `1 = 1` | holds | none |
| §R07.1.42 Check: `ht(p^n ρ) = ht(ρ) + n·h(G)` | `[p]`, kernel `G_1` | rank `p^{h(G)}`; `ht(p^{−1}) = −h(G)` | holds | none |
| §R07.1.43: every polarisation alternating | odd `p`; `p = 2` | `ζ² = 1 = ζ^{p^n}`, `gcd(2,p^n) = 1` ⇒ `ζ = 1` over any ring; `p = 2`: `e_n(x,x) = e_{n+1}(x′,x′)² = 1` by skew-symmetry one level up | holds | none |
| §R07.1.43: `O`-compatible iff `i(a)^† = i(a*)` | apply to `a*` | `λ i(a) = i(a*)^D λ` ⇔ `i(a*)^† = i(a)`; involution swaps the two forms | holds | none |
| §R07.1.43: multiplier `c` iff `ρ^†ρ = c`; `†` unchanged by `cλ` | `ρ = (a,b)` on `μ × ℚ_p/ℤ_p` | `λ₀^{−1}ρ^Dλρ = c`; `(cλ)^{−1}a^D cλ = a^†`; `(b,a)(a,b) = ab` | holds | none |
| §R07.1.43 Check: pairing `ζ^{a′}ζ′^{−a}` | swap arguments; diagonal; `(α,β)` | swap gives inverse; diagonal `ζ^aζ^{−a} = 1`; `e(ax,y) = ζ^{αa′}ζ′^{−βa} = e(x,(β,α)y)`; symmetric variant has `λ^D = λ` | holds | none |
| §R07.1.43: `K^×`-multiplier, `λ∘ι_X(c)` quasi-polarisation | `c ∈ K^×` | `ι_{X^D}(c)λ^Dκ = −ι_{X^D}(c)λ = −λι_X(c)`, by `O`-linearity of `λ` | holds | none |
| §R07.1.43: "PELModuliPartII §0.1 applies this" | the duality axioms of both texts | §R07.1.43: contravariant, `O`-linear, `κ` natural, `(κ_X)^D∘κ_{X^D} = id`; §0.1 states the same four for its relative dual | true | none |
| §R07.1.43 Check: `p = 2` truncated | `(ℤ/2)²` over `ℤ[1/2]` | `V(2) = ∅`; `λ^Dκ = λ = −λ`; `⟨(1,0),λ(1,0)⟩ = −1` | holds | none |
| §R07.1.43 Check: no quasi-polarisation | `μ_{p^∞}`, `μ_{p^∞}²`, characteristic `p` | dual étale, `Hom(μ_{p^n}, ℤ/p^n) = 0` (infinitesimal to étale) | holds | none |
| §R07.1.44: rank of `Lie` is the dimension | `μ_{p^∞}`; `ℚ_p/ℤ_p`; `E[p^∞]` | `(1+εa)^{p^n} = 1`: rank `1`; étale: `0`; rank `1` ordinary or supersingular | holds | none |
| §R07.1.44 Check: `Lie(F_G) = 0` | `𝔽_p`-algebra | `d(f^p) = 0`; `Lie(V)Lie(F) = p = 0` | holds | none |
| §R07.2.30: `D(a)` is a tensor in `D ⊗ D^∨` | `(m,n) = (1,1)` | `F∘σ^*D(a)∘V = D(a)FV = p·D(a) = p^{n_j}D(a)` | holds | none |
| §R07.2.30 Check: `μ_{p^∞}`, `ℚ_p/ℤ_p` | generator `e^{⊗m}⊗(e^∨)^{⊗n}` | `μ`: `F = p`, `V^∨ = 1`, factor `p^m` vs `p^n`, `Fil^{m−n}`; `ℚ_p/ℤ_p`: `F = 1`, `V^∨ = p`, factor `p^n`, `Fil⁰` | holds | none |
| §R07.2.30 Check: perfect field, `t` commutes with `F`, `V` | `M` torsion-free | right-multiply `Fσ^*tV = pt` by `F`: `p·Fσ^*t = p·tF` | holds | none |
| §R07.2.30 Check: lifts over `W₂(k)` | odd `p` | `D(1,0)(e₁+ce₂) = e₁`, on the line iff `c = 0` | holds | none |
| §R07.2.30 Check: type is not pointwise over `W(k)` | `x²+y²`, `x²+uy²`, `u` a non-square unit | discriminants `1`, `u`; equal after `√u`, étale as `2` is a unit; `(0,2)`-forms scaled by `p²` | holds | none |
| Not built here: Lie-algebra sentence | the three cited sections | ReductiveGroups Layer 2: Lie algebra and adjoint of affine groups over a field; JetSchemes §5.2: `ker ≅ 𝕍(ω_G)`; AdicSpacesPartII §R1.10: analytic groups | true | none |

- Source locators checked against the text: 3. Kim, *Rapoport–Zink spaces of Hodge type*, Definition 2.3.1, printed pp. 8–9 (Kim2013RZHodge lines 397–424): isogeny category by a Zariski sheaf, quasi-isogenies as invertible sections, heights; the README states the difference in definition. Hamacher, Definition 2.8 and Remark 2.9, p. 6, and Definition 2.10 and Remark 2.11, p. 7 (Hamacher2016AlmostProduct lines 280–304): formally smooth base, Frobenius equivariance, `Fil⁰`, fppf-local type; as the README says.
- Seeded sample: none of the fifteen targets lies in a changed or affected passage; the README flags no locator as unverified.
- Cross-roadmap citations resolved on `main`: 26 sections in 11 roadmaps (table above); PELModuliPartII §0.1, ReductiveGroups Layer 2, JetSchemesAndArcSpaces §5.2 and AdicSpacesPartII §R1.10 read at their statements.
- Record: the merge base and the head have the same 7 layers; 4 headings added, none removed or retitled; no Lean declaration added, removed or restated.
- Dependency check: `depcheck: 41 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. Nothing is changed outside the pull request's four roadmap folders.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 7 warnings, each `declaration uses sorry`; no error. No declaration changed, so the one-tactic probe and the signature comparison stand as in the earlier full review.
- The pull request's text for this folder agrees with the head: four sections gained, §R07.2.23 citing §R07.1.43, both sentences named "as on `main`" present, no Lean change. Its sentence that the ArakelovGeometryAndAbelianHeights README is `main`'s holds at the branch tip `24604c4`, not yet at this head; that folder has its own review.
- Overlaps: #5417 and #6636 also change this roadmap and each merges cleanly with this head; no cited id is dropped, none is defined only by an open revision, and this pull request drops none.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicDifferentialEquationsAndRigidCohomology and LocalGaloisDeformationRings; nothing shared by the changed passages. The abelian-scheme analogues are owned by AbelianSchemesAndArithmeticModuli §§A6.26, A6.27, A6.43 and PELModuli §M1.1, the relative dual of strict formal modules by PELModuliPartII §0.1, each cited as such.

Source independence: changed passages only; 6 passages compared with 2 sources (§R07.1.42's definitions and height with Kim Definition 2.3.1; §R07.2.30's tensor definition, filtration remark, type and comparison sentence with Hamacher Definitions 2.8, 2.10 and Remarks 2.9, 2.11), none shared beyond forced terms of at most three words; largest share Hamacher2016AlmostProduct, 2 of 3 changed locators; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: finite flat group schemes, Dieudonné, Fontaine–Laffaille and Breuil–Kisin theory as used in modularity lifting (Raynaud 1974; Fontaine–Laffaille 1982; Breuil 2000; Kisin 2006); the changed sections give the quasi-isogenies and crystalline Tate tensors of Kim's Rapoport–Zink spaces of Hodge type and Hamacher 2017. From the README's purpose and references and the two texts read.

Scope: mainstream mathematics — Raynaud, Bull. Soc. Math. France 102 (1974); Fontaine–Laffaille, Ann. Sci. ÉNS 15 (1982); Breuil, Ann. of Math. 152 (2000); Kisin, Progr. Math. 253, Birkhäuser (2006); Hamacher, Math. Z. 287 (2017). Venues as the README's reference list and its Numdam links give them; Kim and Hamacher read on arXiv.

## Not verifiable

- none

## Source issues

- **Misprint** in Hamacher2016AlmostProduct at Remark 2.11, p. 7: the source says the second condition holds "if for a unique conjugacy class if" the base is connected, a doubled conditional; it should be that it holds for a unique conjugacy class if `S` is connected; affects nothing.
- **Misprint** in Hamacher2016AlmostProduct at §2.2, the paragraph before Definition 2.8, p. 6: the source says the Frobenius "isnduces" an isomorphism of isocrystals; it should be "induces"; affects nothing.

## For the human reviewers

- The folder at this head is identical to `main` (#6292 merged with the same text), so merging this part changes nothing in `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/`; whether to keep or close the part is yours to decide.
