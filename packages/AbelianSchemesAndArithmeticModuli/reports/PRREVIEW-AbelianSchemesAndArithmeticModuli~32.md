# Review of AbelianSchemesAndArithmeticModuli (pull request #6292 at 87e22a8)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1209 changed lines since `c50442c`. The new Layer A7 (semi-abelian schemes, torus extensions, 1-motives, their Hodge realization, Deligne's equivalence, Cartier duality and polarizations, families, symmetric data and the analytic quotient) was read in full: every Check was recomputed, the sign conventions were traced through A5.2, A5.3 and the pinned Tau Ceti, the Deligne and Lan locators were read in the sources, and every supplier section it cites was opened; the earlier additions (A0.4, A1.6a, A4.5, A4.12, A4.CR.7.2, A6.25, A6.41–A6.43) were read again against the head. No statement was found false or unsupported, so the folder is accepted, with two small corrections and three format notes, none blocking; nothing is left for a human to decide.

## C01 — The locally Noetherian base in A7.2 and A7.8 is used by neither the statement nor the cited source

A reader takes the classification of extensions `0 → T → G → A → 0` (A7.2, line 4218) and the symmetric description (A7.8, line 4483) to need a locally Noetherian `S`, while A7.1 and A7.3 define semi-abelian schemes and 1-motives over any scheme, so the two targets cannot be applied to the objects their own layer defines over a non-Noetherian base. The source does not ask for it: Lan, Proposition 3.1.5.1, p. 183, is stated for an abelian scheme over a base scheme `S` and a split group of multiplicative type, with no Noetherian hypothesis, and the route the README gives (the relative spectrum of `⊕_χ c(χ)`, descended along the finite étale cover that splits `T`) is descent of a quasi-coherent algebra, which SchemeAndStackFoundations §1.1 gives over every base. The hypothesis came with the statement from the degeneration setting of Lan 4.2.1, where the base is a complete Noetherian ring. Either drop "locally noetherian" in A7.2 and A7.8 (and in the build guide, line 83), or say in one clause which step uses it.

## C02 — The description does not say that GroupSchemesOverABase becomes a supplier of this roadmap

The README at the merge base does not name GroupSchemesOverABase; the head cites its §§2.1 and 2.3 in the needs of A7.1–A7.3 and lists §§2.1, 2.3 and 2.5 in the supplier contracts (lines 4200, 4233, 4261, 5156). The description's paragraph on Layer A7 names no supplier, and its "Bookkeeping" sentence says only that contracts are added for suppliers the new text uses. A reader should know this one by name, because GroupSchemesOverABase §5.5 in turn needs A0.1 of this roadmap: the two roadmaps now cite each other, and it takes a look at the sections to see that no section needs one that needs it (§§2.1–2.3 there rest on its Layers 1–2, ModularCurves, SchemeAndStackFoundations §2.9 and FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.4, none of which reaches A7). A sentence in the Layer A7 paragraph would do: "A7.1–A7.3 make GroupSchemesOverABase (§§2.1 and 2.3, with the definition of §2.5 restated) a new supplier of this roadmap; that roadmap's §5.5 needs A0.1, and no section needs one that needs it."

## N01 — The locator for `ω_G` in A4.CR.7.2 covers local freeness and the dual, not "the same for every `n ≥ N`" (line 2122)

Carried from the previous report; the sentence is unchanged. Illusie §4.2, pp. 14–15, gives local freeness and the dual for a level `n ≥ N`. A clause would close it: `G[p^n] ⊆ G[p^{n+1}]` induces a surjection `ω_{G[p^{n+1}]} → ω_{G[p^n]}` of locally free modules of the same rank, hence an isomorphism.

## N02 — Untouched text: A6.40's needs line omits what its route and second Check use

Carried. The route uses A1.8 for the spreading step and the second Check forms a quotient by A3.3; adding "A1.8, A3.3 (Check only)" to "A3.2, A3.4, A6.25" would fix it.

## N03 — Untouched text: in A6.40, "it is integral" (line 3938) can be read as referring to the cokernel

Carried. Writing "`S` is integral" would fix it.

## Previous findings

- The previous report (of `a7e15cf`) had no finding; its verdict was accepted.
- Its C01 (Illusie's paper under two titles in A4.CR.7.2) — repaired: lines 2098 and 2146 now read "Illusie, *Grothendieck at Pisa: crystals and Barsotti–Tate groups*", the title of the References entry (line 5359); the old title occurs nowhere in the README.
- Its N01 — not repaired; written again as N01. Its N02 and N03 — not repaired, in untouched text the change does not affect; written again as N02 and N03.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A7.1 definition and extension theorem | `𝔾_a`; `𝔾_m × E`; `(ℤ/2) × E`; `y² = x³ + x² + t` over `ℚ[t, 1/(4+27t)]` | `b₂ = 4, b₄ = 0, b₆ = b₈ = 4t`, `Δ = −64t − 432t² = −16t(4+27t)`; fibre at `t = 0` is `y² = x²(x+1)`, tangents `y = ±x`; toric rank 0, 1 | holds; Lan 3.3.1.1, 3.3.1.9, 3.3.1.10 state it over any `S` | none |
| A7.2 sign: `c(χ)` is the line of the pushout along `−χ` | sections of `L = P ×^{𝔾_m} 𝔸¹` as functions on `P` | functions of weight `−1` on `L^×` are sections of `L`; so weight-`χ` functions on `G` are sections of the line of the `−χ` pushout; `m`-th power pushout has `c(1) = mP` | agrees with Lan, proof of 3.1.5.1 | C01 (base) |
| A7.3 morphisms | `[1 ↦ 2] → [1 ↦ 3]` over `ℚ`; endomorphisms of `[1 ↦ 2]` | `2^n = 3^m` only for `(0,0)`; `2^n = 2^m` gives `m = n` | holds | none |
| A7.4 Hodge realization | abelian variety; `𝔾_m^r`; Kummer `q`; `q = −1`; `𝔾_a` | `F⁰` on `H₁(A)⊗ℂ` is the `−i`-eigenspace of `J`; Kummer: `α_ℂ(ae₀+be₁) = aL + 2πib`, kernel `2πi·e₀ − L·e₁`; `2e₀ − e₁ = (0,2)` for `L = πi`; `𝔾_a`: `F⁰ = 0` in weight 0 | holds; types as Deligne (10.1.3) | none |
| A7.5 equivalence and quasi-inverse | Kummer; `z ↦ log z/2πi` into `ℂ/(ℤ+ωℤ)` | `F⁰ ∩ W₋₁H_ℝ = 0` (pure pieces); `e₀ ≡ (L/2πi)e₁`, character gives `exp L = q`; `2πi ↦ 1` moves weight `−2` to `−1` | holds | none |
| A7.6 twisted dual, forms, polarizations | filtration indices; `[0 → A]`; Kummer; dual of Kummer | `W_k(H^∨(1)) = ann W_{−k−3}`, `F^p = ann F^{−p}`; `ψ(v,v) = 2πi[2πiψ(e₀,e₀) − L(ψ(e₀,e₁)+ψ(e₁,e₀))]`; `i·ψ(x,x̄) = 2ψ(v,Jv)`, positive for `ψ = −E`; dual: `F⁰ = ℂ(Le₀^*+2πie₁^*)`, `−e₁^* ≡ (L/2πi)e₀^*`, value `q` | holds; lattice part equals character map when `ψ` is alternating | none |
| A7.7 families | Kummer family over `𝔾_m` | `L ↦ L + 2πi` gives `e₀ ↦ e₀ + e₁`, `e₁` fixed; `F⁰` unchanged | holds | none |
| A7.8 symmetric data, dual and polarization | Kummer; `[ℤ → C]`; `C` with `φ_L`, `φ = 1` | `(z,w) = (a − pb, c − ωb)` kill `(p,1,ω)`; `c₁(P)([μ,λ]) = −Im μ(λ)`; `w = (Im ω)m`; factors differ by `exp(−2πi(Im p)m)`, linear; for `−P` the exponent `2p₁m₂ + ip₂m₂ − m₁p₂` is not; `ψ(v₀,v₁) = (a_ω − (1−ε)p₁) − ω(a₁ + (1−ε)p_ω)` | holds; `ε = 1` gives `a = 0` | C01 (base) |
| A7.9 positivity and quotient | Tate curve; `A = C`; rank-two torus; `|q| = 1` | `i·ψ(v,v̄) = −4π log|q|`; `Im ϖ = −log|q|/2π`; `h(v₁,v₁) = 2 Im ω`, `h(v₀,v₀) = −Re σ/π`, `h(v₀,v₁) = i(−p₁ − ω̄p_ω + p̄) = 0`; `h(v_j,v_k) = −log|q_jk|/π`; `det[[2,3],[3,2]] = −5` | holds; Tau Ceti positivity is `i·Q(x,x̄) > 0` on `H^{0,−1}` | none |
| A6.25 isotriviality over a normal base (sample) | Legendre family; `A_K ≅ B_K` | `j = 256(λ²−λ+1)³/(λ²(λ−1)²) ∉ k`; `n = 3` or `4` invertible on a `k`-scheme | holds | none |
| A4.CR.7.2 `ω_G` and evaluation on `(U,T)` (sample) | `μ_{p^n}` over a base with `p^N = 0` | `ω = O/p^n`, free of rank 1 exactly for `n ≥ N` | holds | N01 |
| A1.6a isotrivial abelian schemes | `y² = x³ + t` over `𝔾_m`; Legendre over `k(t)` | `Δ = −432t²`; `t = s⁶`, `x = s²X`, `y = s³Y` gives `Y² = X³ + 1`; `t = u⁶c` has no solution in `k(t)` | holds | none |
| Description: 62 sections in seventeen roadmaps, 38 in twelve, 24 in eight | the table's rows | 14+1+5+6+2+1+4+5+5+3+3+3+2+3+3+1+1 = 62 in 17 rows; route sections 9+1+2+3+2+3+3+1 = 24 in 8; 62 − 24 = 38 in 12 | true | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A7.1 | GroupSchemesOverABase §2.1 | yes (main) | yes: `IsTorus`, stable under base change | new supplier (C02) |
| A7.2 | GroupSchemesOverABase §§2.1, 2.3 | yes | yes: tori; the character sheaf and the anti-equivalence | isotriviality is §2.5, restated, as the contracts say |
| A7.2 | AlgebraicVectorBundles §4.2 | yes | yes: relative spectrum of a quasi-coherent algebra | |
| A7.2 | SchemeAndStackFoundations §§1.1, 1.15, 1.16 | yes | yes: descent of quasi-coherent modules, torsors, `pushforwardTorsor` | |
| A7.3 | GroupSchemesOverABase §2.3 | yes | yes | |
| A7.4, A7.5, A7.7, A7.9 | ComplexComparisonPartII C-1.1 | yes | yes: analytification of schemes locally of finite type over `ℂ` | |
| A7.5, A7.7 | ComplexComparisonPartII C0.3, C0.4 | yes | yes: bundles as locally free modules on a manifold; coherent analytification with tensor products | |
| A7.5 | ComplexComparisonPartII C1.9 | yes | yes: proper coherent GAGA | |
| A0.4 | SchemeAndStackFoundations §§4.7–4.8 | yes | yes: adic thickening systems, formal completion | |
| A6.25 | SchemeAndStackFoundations §0.9; EtaleCohomologyFoundations §F.0.2 | yes | yes: spreading out; finite étale Galois categories | |
| A3.9 | JacobianChallenge Layer E | yes (main) | yes: abelian varieties over a field, the dual with its Poincaré bundle, the dual homomorphism and biduality | untouched by this pull request |
| A4.CR.7.2 | CrystallineCohomology Layer CR.1; §§CR.4.7, CR.7.1, CR.7.3 | yes (this pull request's head) | yes: crystalline sites and *Quasi-coherent and finite locally free crystals* (CR.1.2); *Finite projective crystalline coefficients* and *Filtered Frobenius coefficients on semistable models* (both in CR.7.1) | CR.4.7 and CR.7.3 are named only as separate constructions, not used |
| A6.25 | AlgebraicModuliForArithmeticGeometry §§2.1, 3.4 | yes (main) | yes: the Hilbert functor with its fixed-polynomial subfunctors `Hilb^P`; the relative Hom functor `Mor_B(Z,X)` for a scheme-representable source | |

- Source locators checked against the text: 14 (Deligne (10.1.1)–(10.1.4), (10.1.3.1), (10.1.3.2), (10.1.3.3), (10.1.10), (10.2.3), (10.2.3.4), (10.2.3.8)–(10.2.3.9), (10.2.10), (10.2.11), (10.2.12)–(10.2.14) with their printed pages 53–56, 59, 61–63, 66–69; Lan 3.1.5.1 p. 183, 3.3.1.1–3.3.1.3 pp. 191–192, 3.3.1.9–3.3.1.10 p. 193, 4.2.1.7 p. 210, 4.2.1.13 p. 213). All agree.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 12. `MixedHodgeStructure` (`Geometry/Hodge/Mixed/Basic`), its `Hom` (`Mixed/Morphism`, a rational map), `tateMixed`, `IsPolarization` and `IsPolarizable` (`Hodge/Polarization`), `HodgeStructureOn.dual` (`Dual/Basic`), `HodgeStructureOn.tateTwist` (`Tate/Twist`), `lieExp` (`Lie/Exponential/Basic`), `lieExpAddMonoidHom`, `lieExpLattice`, `discreteTopology_ker_lieExpAddMonoidHom`, `lieExp_surjective_of_preconnectedSpace`, `free_ker_lieExpAddMonoidHom` (`Lie/Exponential/CommutativeGroup/Basic`). Names, namespaces and files are as the contracts give them.
- Cross-roadmap citations resolved: 19 supplier citations (table above); the consumers' citations of A7.1–A7.9 in ShimuraCompactifications, ArakelovGeometryAndAbelianHeights and PELModuliPartII name sections with the subjects they use. The citation resolver reports no cross-roadmap citation found nowhere.
- Change against the base: 0 headings removed, 17 added; the 7 layers of the base kept with their titles, one layer added (A7); 0 Lean declarations added, removed or restated; only the module docstring of `Suggested.lean` changes, naming what A7 lacks at the pins (no semi-abelian scheme or 1-motive in either library).
- Dependency check: `depcheck: 33 roadmaps, 132 edges, 0 problem(s)`, no UPWARD or CYCLE line. By hand: GroupSchemesOverABase §5.5 needs A0.1 and A7.1–A7.3 need its §§2.1, 2.3; the needs of those two sections do not reach Layer A7.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form. Elaboration of `Suggested.lean`: exit 0, 21 warnings, all `declaration uses sorry`.
- Changes outside the folders the pull request owns: none.
- Downstream use: PELModuliPartII §10.2(i), the complex boundary charts as analytic quotients of polarized 1-motives, 5 clauses: 1-motive → A7.3; realization and form → A7.4, A7.6; symmetric data with `(λ_A, φ)` → A7.8; positivity and quotient → A7.9; family over a complex base → A7.7, A7.8(c), A7.9(iv).

Overlap check: read JacobianChallengePartII, NeronModelsAndSemistableAbelianVarieties, PELModuli; nothing shared. Semi-abelian schemes and torus extensions were stated by ShimuraCompactifications §§6.1 and 6.3 and ArakelovGeometryAndAbelianHeights §2.0 on `main`; at this head those sections take them from A7.1 and A7.2, so each has one owner, here. No roadmap on `main` or in an open pull request defines 1-motives. NeronModelsAndSemistableAbelianVarieties §3.1 keeps its predicate on the special fibre over the residue field. The two other open pull requests changing this folder (the pin bump and the core-roadmaps marking) merge cleanly with this one.

Source independence: changed passages only; 7 passages compared with 2 sources (Deligne, Lan), none shared; largest share in the changed passages Deligne, 9 of 12 locators of Layer A7; contents compared with Deligne §10: independent (A7.1–A7.2 rest on Lan, A7.7 and A7.9 are not in Deligne, and Deligne's ℓ-adic and de Rham realizations, biextension calculus and §§10.3–10.4 have no section here; the order A7.3, A7.4, A7.5, A7.6, A7.8 is forced by the needs lines).

Research link: Layer A7 states Deligne's 1-motives and their Hodge realization (Deligne 1974, §10) and the abelian variety of a positive polarized 1-motive, which PELModuliPartII §10.2 uses for the boundary charts of unitary Shimura varieties after Bruinier–Howard–Kudla–Rapoport–Yang, and ShimuraCompactifications for Mumford's construction after Faltings–Chai 1990. Rests on the README's downstream consumers and those sections.

## Not verifiable

- Faltings–Chai I, Definition 2.3 and Remark 2.4, p. 8 (cited beside Lan in A7.1): paywalled volume; the statement was checked against Lan, who quotes Faltings–Chai I, Theorem 2.10 and Corollary 2.11.
- Messing, Lecture Notes in Math. 264, Chapter V, Theorem 1.6, and Berthelot–Breen–Messing, Lecture Notes in Math. 930, 3.3.6 and 3.3.10: paywalled volumes, as in the previous reviews.
- The seeded-sample targets other than A4.CR.7.2's three and "Isotriviality over normal bases" lie in text the change does not touch or affect and were not re-read.
- The pull request's branch has moved past the head reviewed here (to `ac3193e`); the difference is one line of ArakelovGeometryAndAbelianHeights and nothing in this folder. The description was read in full from the pull request, not only up to the cut of the quoted copy.

## Source issues

- none

## For the human reviewers

- none
