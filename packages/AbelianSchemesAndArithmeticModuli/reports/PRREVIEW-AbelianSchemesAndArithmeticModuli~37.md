# Review of AbelianSchemesAndArithmeticModuli (pull request #6719 at 0c8e708)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1282 changed lines since `5f5a1c8`. The previous finding is repaired: this head's `README.md` and `Suggested.lean` are byte for byte those of `main`, so the folder adds nothing to `main` and merges into it without conflict. I still read the whole change since the merge base (A0.4, A1.6a, A6.39a, A6.41–A6.43, Layer A7 and the sections altered with them), recomputed their Checks, resolved their supplier citations on `main` and checked the Deligne, Lan and Illusie locators against the texts; no finding. There is one small correction, on two sentences of the description about the other folders, and one format note on untouched text; nothing is left for a human to decide.

## C01 — Two sentences of the description about the other folders do not hold at this head

A reader of the description expects ArakelovGeometryAndAbelianHeights to merge cleanly and one FiniteFlatGroups sentence to be absent; at this head neither is so.

The description says ArakelovGeometryAndAbelianHeights "carries main's `README.md` unchanged, so it merges into `main` without conflict", and that "as on `main`, §2.0 also identifies its semi-abelian families with the semi-abelian schemes of A7.1". At this head that README differs from main's in four lines: the statement and the needs line of §2.0, the Layer 2 Dependencies and the AbelianSchemesAndArithmeticModuli supplier contract all lack main's A7.1 citation (the file cites A1.6a but never A7.1), and a trial merge of this head into `main` stops on a content conflict in that file, the only one. The description also lists under "Not in this part" the FiniteFlatGroups Scope sentence that cites AdicSpacesPartII §R1.10; this head's FiniteFlatGroups README is main's and contains that sentence (the merge base did not).

The smallest change: bring the Arakelov README to main's text, as was done for this folder, so that the bullet becomes true; and drop the FiniteFlatGroups item from "Not in this part", or say that the folder now carries main's README with that sentence. The bullet about this folder is accurate.

## N01 — Untouched text: in A6.40 of `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, the needs line omits A1.8 and "it is integral" has an unclear subject

Carried from the earlier reports and the same on `main`: A6.40 spreads a homomorphism of generic fibres "as in A1.8" without listing A1.8 in its needs line, and in "if `S` is moreover normal, it is integral" the base `S` is meant. For a separate pull request.

## Previous findings

- R01 (the folder's change was already on `main`, and the head conflicted with `main` in five places of this README and lacked Layer A7 and the `m ≥ 1` of A6.39a): repaired. `README.md` and `Suggested.lean` at this head are identical to main's (no differing line); Layer A7 (§§A7.1–A7.9) is present; the last Check of A6.39a reads "for `m ≥ 1`, `π_*𝒥_{0,m}` has rank `4m² = (2m)²`"; a trial merge of the head into `main` has no conflict in this folder. The description now says that the parent merged first and that the folder drops out once `main` is merged into the branch.
- Earlier C01 (`m ≥ 1` in A6.39a): repaired with main's text. Earlier N01 and N04 (the `ω_G` locator in A4.CR.7.2 and the elliptic index convention of A6.39a): unchanged, as on `main`; Illusie §4.2, p. 14, does give `ω_G` as the invariant differentials of a level `n ≥ N`, locally free, so nothing stated is wrong. The A6.40 notes are N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Head against `main` | `README.md`, `Suggested.lean` compared with main at cb36662 | 0 differing lines in both; `PROGRESS.md`, `STATUS.md` differ only by main's later generated reports | folder adds nothing to main | none |
| A0.4 FormalAbelianScheme | `k[ε]/(ε²)`, `I = (ε)`; `I = 0`; `y² + y = x³ − x` over `ℤ_p` | levels `n ≥ 1` all `Spec A`; constant system gives ofConstant; discriminant 37, good for `p ≠ 37`; `f_n − g_n` zero on geometric fibres | Checks hold | none |
| A1.6a IsIsotrivial | `y² = x³ + t` over `𝔾_m`; Legendre curve; `E₁ ⊔ E₂` | `Δ = −432t²`; `t = s⁶` gives `Y² = X³ + 1`; `t = u⁶c` needs `6·v(u) = 1`; `j = 256(t²−t+1)³/(t²(t−1)²) ∉ k`; `j(E_i) = j(B)` forced | isotrivial, not Zariski-locally constant; non-examples fail | none |
| A4.5 BarsottiTate, locally constant height | `Eⁿ` on `⨿_{n≥1} Spec k`; dimension 0 | rank of `A[p^r]` is `p^{2nr}`, height `2n`, unbounded; height 0 | constant `h` would exclude it | none |
| A4.12 principal quasi-polarization | level `n = 1` | `λ^∨ ∘ κ = −λ` gives `λ₁^∨ = −λ₁`, the earlier level-one notion | consistent with line above it | none |
| A6.25 isIsotrivial_iff_genericFibre | (iii) ⇒ (i) with `n = 3`, `n = 4` in characteristic 3; Legendre family | `n` invertible; `K₁(A[n], B[n]) = K₁` so A6.20 (needs `n ≥ 3`) applies; closed fibres constant, generic `j ∉ k` | each implication uses a stated input; (iii) fails for Legendre | none |
| A6.39a SiegelJacobiLine | `g = 0`; elliptic, `m = 1`; `E × E′`; `m ≤ −1`; `f = [−1]` | all `𝒥 = O_S`; degree of `(id,[−1])^*𝒫` is `4 − 1 − 1 = 2`; `φ = 2mλ`, degree `(2m)^{2g}`, rank `(2m)^g`, `4m²` for `g = 2`; no sections; sign `(−1)^{gk}` | Checks hold, with `m ≥ 1` | none |
| A6.41 isIsogenyFactor_iff | `y² = x³ − x` and twist over `𝔽₅`; `E`, `E′` non-isogenous | point counts 8 and 4 (traces −2, 2); `Hom⁰(E, E′×E′) = 0`; multiplicity 1 in `E × E′`, 2 in `E × E` | not a factor over `𝔽₅`, geometric factor | none |
| A6.42 HasCM | `E₁ × E₂`; `E⁸`; `ℚ(i)(√(1+i))`; proof of (2) | dimension 4 = `2g`, no quartic field; `1 + 16 = 17 > 16`; `x⁴ − 2x² + 2` has no real root, `−i` not a square in `ℚ(i)`; `2n·dim B ≤ nde`, `de` divides `2 dim B` | bound, non-CM field and (2) correct | none |
| A6.43 LocalizedHom.adjoint | `E × E`, `λ_E × nλ_E`, `α(x,y) = (y,0)`; pairing laws | `α^† = (0, x/n)`, no common denominator; `⟨x,y⟩^† = y^†x`; `(cλ)^{-1}α^∨(cλ) = α^†`; kernel of rank `d²` killed by `d²` | not a `ℚ`-polarization; laws hold | none |
| A7.1 semiAbelianExtension | `y² = x³ + x² + t`; `𝔾_a`; `(ℤ/2) × E` | `b₂ = 4, b₆ = b₈ = 4t`, `Δ = −64t − 432t² = −16t(4+27t)`; nodal at `t = 0`, toric rank 0 then 1 | jump example correct; (2) is Lan Cor. 3.3.1.10 over any `S` | none |
| A7.2 TorusExtension.classification | `c = 0`; `c(1) = P` of order `n`, pushout by `z ↦ z^m` | split; `c′(1) = mP`, zero iff `n ∣ m`; pushout along `−χ` as in Lan 3.1.5.1 | sign matches source | none |
| A7.3 OneMotive | `[ℤ → 𝔾_m, 2] → [ℤ → 𝔾_m, 3]` over `ℚ` | `2ⁿ = 3ᵐ` only for `(0,0)`; endomorphisms `(m, m)` | Check holds | none |
| A7.4 hodgeRealization | Kummer motive, `q = 1`, `q = −1`; `Y = T = 0`; `𝔾_a` | `F⁰ = ℂ(2πi·e₀ − L·e₁)`, unchanged by `L ↦ L + 2πik`; `2e₀ − e₁ = (0, 2) ∈ F⁰` for `q = −1`; `F⁰` the `−i`-eigenspace; `𝔾_a` gives weight 0 with `F⁰ = 0` | Checks hold | none |
| A7.5 hodgeEquivalence | Kummer motive; `z ↦ log z/2πi` to `ℂ/(ℤ+ωℤ)` | `e₀ ≡ (L/2πi)e₁` mod `F⁰`, character gives `exp L = q`; `2πi ↦ 1` moves weight −2 to −1 | quasi-inverse recovers `q`; non-algebraic map excluded | none |
| A7.6 cartierDual, Polarization | twisted dual filtrations; Kummer motive, `q` not a root of unity, `q = 1` | `Gr_k(H^∨(1)) = (Gr_{−k−2}H)^∨`, `F^p = ann F^{−p}`; `2πi·ψ₀₀ = L(ψ₀₁ + ψ₁₀)` forces `ψ₀₀ = 0`, `Hom ≅ ℤ`; `ℤ²` for `q = 1` | consistent | none |
| A7.7 hodgeFiltration_holomorphic | Kummer family over `𝔾_m` | `L ↦ L + 2πi` gives `e₀ ↦ e₀ + e₁`, `e₁ ↦ e₁` | monodromy as stated | none |
| A7.8 ofSymmetricData | `A = 0`, `X = Y = ℤ`, `τ(1,1) = q` | `u(1) = q`; dual data `(0, Y, X, 0, 0, τ^t)` is Kummer of `q` again, as A7.6 | agrees with A7.6 | none |
| A7.9 abelianQuotient | Tate curve; rank-two torus; `|q| = 1` | `ψ(v, v̄) = 4πi·log|q|`, `h = −4π log|q|`, `h/(2π)² = B/π`; `Im ϖ = −log|q|/2π`, `E(ϖ,1) = 1`; `det[[2,3],[3,2]] = −5` | positive iff `|q| < 1`; signature `(1,1)` case excluded | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A0.4 | SchemeAndStackFoundations §§4.7–4.8 | yes, lines 7448, 7497 | yes: adic thickening systems, `Spf`, formal completion | |
| A1.6a (comparison) | ShimuraCompactifications §7.33; ArakelovGeometryAndAbelianHeights §5.0b; EllipticSurfacesAndUniruledness Convention 10 | yes, lines 3054; 1291; 157 | yes: isotriviality on curves; §5.0b cites A1.6a; `j` convention | prose comparison |
| A4.5 | ModularCurves 0.2, 7.1 | yes | yes: Cartier duality; `p`-divisible groups | carried from the base |
| A4.12, A6.43 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43 | yes, line 2401 | yes: quasi-polarisations and Rosati involutions | pointer to a consumer |
| A3.9 | JacobianChallenge Layer E | yes, line 900 (E.3 at 955, E.4 at 976, E.5 at 992) | yes: dual abelian variety with its Poincaré bundle, duality API and polarizations over a field, which the Rosati involution `λ⁻¹ ∘ α^∨ ∘ λ` uses | on `main`; A3.9 is over a field, as Layer E is |
| A4.CR.7.2 | CrystallineCohomology Layer CR.1; CrystallineCohomology §CR.7.1 | yes, lines 644 (*Quasi-coherent and finite locally free crystals* at 1012); 11731 (*Finite projective crystalline coefficients* at 11733, *Filtered Frobenius coefficients on semistable models* at 11773) | yes: big fppf crystalline site and finite locally free crystals; evaluation, pullback, tensor, dual and the Frobenius and filtration twist calculus | on `main`; cited by unit title, each title found |
| A6.25 | AlgebraicModuliForArithmeticGeometry §§2.1, 3.4 | yes, lines 890, 1493 | yes: Hilbert functors with fixed Hilbert polynomial (graphs of homomorphisms); `ModuliDescent.relativeHom` for a scheme-representable source | on `main` |
| A6.25 | SchemeAndStackFoundations §0.9 | yes, line 767 | yes: limits and spreading out | |
| A6.25 | EtaleCohomologyFoundations §F.0.2 | yes, line 268 | yes: `GaloisCategory` instance for connected `X` | |
| A6.42 (comparison) | ComplexMultiplicationAndExplicitReciprocity §1.2; ShimuraVarieties §5.3; EllipticCurves §1.3 | yes, lines 141; 1538; 437 | `HasGeometricCM` defined at 437; the other two by heading only | prose comparison |
| A7.1 | GroupSchemesOverABase §2.1 | yes, line 269 | yes: `IsTorus` over a base | |
| A7.2, A7.3 | GroupSchemesOverABase §2.3 | yes, line 317 | yes: character sheaf and anti-equivalence | |
| A7.2, A7.8 | GroupSchemesOverABase §2.5 | yes, line 349 | yes: `IsIsotrivial`, finite étale surjective cover | definition only |
| A7.2 | AlgebraicVectorBundles §4.2 | yes, line 693 | yes: relative Spec of a quasi-coherent algebra | |
| A7.2 | SchemeAndStackFoundations §§1.1, 1.15, 1.16 | yes, lines 2712, 3463, 3553 | yes: descent, torsors, `pushforwardTorsor` | |
| A7.4, A7.5, A7.7, A7.9 | ComplexComparisonPartII C-1.1 | yes, line 191 | yes: scheme analytification | |
| A7.5, A7.7 | ComplexComparisonPartII C0.3, C0.4 | yes, lines 533, 584 | yes: bundle dictionary; coherent analytification | |
| A7.5 | ComplexComparisonPartII C1.9 | yes, line 1166 | yes: GAGA for closed subschemes of `P^r_ℂ`; covers `A` and `A × A`, which are projective | |
| Downstream consumers | ShimuraCompactifications 6.1, 6.3, 6.4, 9.1, 9.2; ArakelovGeometryAndAbelianHeights §2.0; PELModuliPartII; ModularCurvesPartII §18.1 | yes on `main`: 28, 4, 16 citations of A7 and A6.39a at line 4600 | yes | read on `main`; this branch's copies of the other three predate them |

- Source locators checked against the text: 22 in 3 sources. [Deligne] (Numdam copy, printed page = file page + 3): (10.1.1)–(10.1.4) pp. 53–56, (10.1.3.3) p. 55, (10.1.10) p. 59, (10.2.3) and (10.2.3.4) p. 61, (10.2.3.8)–(10.2.3.9) pp. 62–63, (10.2.10) p. 66, (10.2.11) p. 67, (10.2.12)–(10.2.13) p. 68, (10.2.14) p. 69. [Lan] (author's revision, printed page = file page − 28): Definition 3.3.1.1 p. 191, Remarks 3.3.1.2–3.3.1.3 p. 192, Theorem 3.3.1.9 and Corollary 3.3.1.10 p. 193 (arbitrary `S`), Proposition 3.1.5.1 p. 183 (pushout along `−χ`), 4.2.1.7 p. 210, 4.2.1.13 p. 213. Illusie: the corrected title, §2.2 pp. 3–5, §4.2 pp. 14–15, §4.2(v) pp. 17–18.
- Seeded sample: the targets in changed text are "Grothendieck–Messing deformation theory", "Dieudonné variance and Tate twists" and "The crystalline Dieudonné crystal of a Barsotti–Tate group" (Illusie locators above) and "Isotriviality over normal bases" (no source locator; proof checked step by step). The other eleven lie in untouched text the change does not affect.
- Library declarations opened at the pins (Tau Ceti f98bd9c): `MixedHodgeStructure` and `tateMixed` (Hodge/Mixed/Basic), `MixedHodgeStructure.Hom` (Mixed/Morphism), `IsPolarization`, `IsPolarizable` (Hodge/Polarization), `HodgeStructureOn.tateTwist` (Tate/Twist), `dual` (Dual/Basic), `lieExp`, `lieExpAddMonoidHom`, `lieExpLattice`, `discreteTopology_ker_lieExpAddMonoidHom`, `free_ker_lieExpAddMonoidHom`, `lieExp_surjective_of_preconnectedSpace`, `finrank_le_deg`, `deg_matrix`, `exists_subalgebra_isField_isSeparable_finrank_eq_deg`, `pow_eq_one_of_finrank_of_mono`; Mathlib `variableChange_j`, `ofJ`, `ofJ_j`, `exists_variableChange_of_j_eq` (separably closed field). All present where the README says.
- Dependency check: `depcheck: 42 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` re-run: exit 0, `sorry` the only warning. The change touches only its module docstring, so the one-tactic probe and the signature comparison were not repeated.
- Record: 0 headings removed, 18 added; the 7 layers of the merge base kept, Layer A7 added; 0 Lean declarations removed, added or restated; no file changed outside the four folders of the pull request.
- Headline theorems: unchanged by this change; the docstring names the A7 statements as not statable at the pins (no semi-abelian scheme, torus extension or 1-motive carrier there), which the pin confirms.
- Downstream use: not repeated; this is a review of a change, and the statements A7 exists for are consumed on `main` by ShimuraCompactifications 6.1–6.4, 9.1–9.2 and PELModuliPartII as listed.

Overlap check: read NeronModelsAndSemistableAbelianVarieties, FiniteFlatGroupsAndIntegralPadicHodgeTheory and ShimuraCompactifications on `main`, searched by object (semi-abelian schemes, 1-motives, formal abelian schemes, isotriviality, CM as a property) rather than scope section by scope section; semi-abelian schemes, torus extensions and 1-motives are owned here (A7.1–A7.3) and cited by ShimuraCompactifications 6.1–6.4; quasi-isogenies and Rosati involutions of `p`-divisible groups are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43 and only pointed to here; nothing has two owners. The three other open pull requests that change this folder merge cleanly with this head.

Source independence: changed passages only; 9 passages compared with 3 sources (A7.1, A7.2, A7.3, A7.4, A7.5, A7.6, A7.8 against [Deligne] §10 and [Lan] §§3.1.5, 3.3.1; A4.CR.7.2 against Illusie §4.2), none shared; largest share of the new locators [Deligne], 12 of 22; contents compared with [Deligne] §10: independent (A7 adds families, polarizations, symmetric data over a base and the analytic quotient, which the source does not have, and orders them by dependency).

Research link: Layer A7 states Deligne's equivalence of complex 1-motives with mixed Hodge structures (Deligne 1974) and the torus-extension and degeneration-data formalism of Faltings–Chai (1990) and Lan (2013), used by ShimuraCompactifications and PELModuliPartII for boundary charts; the earlier layers carry Serre–Tate and Grothendieck–Messing theory. Rests on the README and the three texts read.

Scope: mainstream mathematics — Deligne, *Théorie de Hodge III*, Publ. Math. IHÉS 44 (1974); Lan, *Arithmetic compactifications of PEL-type Shimura varieties*, Princeton University Press (2013); Faltings–Chai, Springer (1990). Deligne's venue read from the Numdam copy's running heads; the two books' publishers taken from the README's references, not verified at the publishers.

## Not verifiable

- Faltings–Chai I, Definition 2.3 and Remark 2.4, p. 8 (A7.1), and I.3, pp. 14–15 (A4.5): a paywalled volume, not read; the same statements were read in [Lan] 3.3.1.1–3.3.1.10, which cites them.
- Katz, *Serre–Tate local moduli*, §§1.1–1.2 (A4.5): locator carried from the base, not reread this round.

## Source issues

- none

## For the human reviewers

- none
