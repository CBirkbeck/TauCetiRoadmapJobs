<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48285#issuecomment-8149891339 -->
Red team round 2 pass b (claude) of b8c6103

Verdict: accepted

**Source independence:** 13 passages compared with 5 sources (the locators above, and the route of the unit for SchemeAndStackFoundations §3.9 against the proof of Corollaire 21.4.11, the regulator sentence of §3.3 against OAI26TCD line 73, the definition of fitted polynomials and §1.1 (b) against OAI26lib), none shared beyond what a statement forces (longest common run 7 words, OAI26TCD line 74); largest share OAI26lib, 16 of 24 citations; contents compared with the folders of OAI26lib as the filed text lists them: independent (three layers meet three folders, Layer 1 before Layer 2 forced by the needs line of §2.2, and §§1.6, 2.1, 2.7, 2.8 and 3.6 have no file there); the library's own folder listing could not be read.

**Research link:** The headline statements are the Frobenius-polynomial, local-factor and Mordell–Weil classes from which OAI26lib (OpenAI, 2026) derives the Birch–Swinnerton-Dyer formula over global function fields once one primary part of Ш is finite, a reduction OAI26TCD (§1.2, p. 2) attributes to Kato and Trihan; rests on the README's Summary and on OAI26TCD, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the notions of OAI26lib (fitted polynomials, local polynomials, heights on all good models). Field: arithmetic geometry. No source author matches the pull request's author. Fit: the pinned Tau Ceti has abelian varieties, line-bundle classes and Tate modules.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. One small correction and one format note, neither blocking. Both
round-1 findings and all round-1 small corrections are repaired at this head, and the repairs
introduced no error. I read every line of `README.md`, `Suggested.lean` and the six units, recomputed
every Check, reopened every cited section at its current place (NeronModelsAndHeights has a new head
since round 1; its §§2.2, 2.3 and 3.4 still state what is used), and reread the printed locators.

## Round 1, finding by finding

| round-1 remark | status | witness at this head |
| --- | --- | --- |
| pass a, F01 (P2): projectivity of an abelian variety and the existence of a polarization had no owner | repaired | Route of (model) in §3.5 (README lines 824–828): "the abelian variety `A × D` is projective over `K` (AbelianSchemesAndArithmeticModuli §A2.8 (1), `Spec K` being Noetherian and normal); for an ample class `H` on it, `P ⊗ H^m` and `H^m` are very ample for large `m` (AlgebraicModuliForArithmeticGeometry §1.4)". Route of §2.8 (lines 585–588): the polarization `φ_L` from §§A2.8 (1) and A2.5. Unit for NeronModelsAndSemistableAbelianVarieties §5.9: "such a polarization exists, as `A` is projective over `K` … (§A2.5)", with §§A2.5, A2.8 on its needs line. Unit for HeightsRationalPointsAndObstructions §1.20 (d): the symmetric ample `L′ ⊗ [−1]^*L′`. On main, §A2.8 (1) reads "An abelian scheme over a Noetherian normal base is projective"; §1.4 of AlgebraicModuliForArithmeticGeometry states that `B ⊗ A^m` is relatively very ample for large `m` when `X → S` is proper over a Noetherian `S`. Both cover the use. |
| pass b, F01 (P2): three needs lines cited NeronModelsAndHeights in a form the tools do not read | repaired | Needs of §2.2 (line 498): `NeronModelsAndHeights §§2.2 and 3.4`; of §3.4 (line 790) and §3.5 (line 843): `NeronModelsAndHeights §§2.2 and 2.3`. The Conventions paragraph (lines 128–132) keeps the parenthetical form for AbelianDualityAndLifting and the six added sections only. The section check now reads NeronModelsAndHeights at its open head (output below). |
| pass a, C01: the Check "Evaluation point" of §2.7 quoted the wrong excluded factor | repaired | Lines 567–569: "which is not the factor `1 − T` of NeronModelsAndSemistableAbelianVarieties §5.6". |
| pass a, C02: the last sentence of the route of §3.6 | repaired | Lines 870–872: scoped to `S = 𝕋_p` and `n` prime to `p`, "a comparison that the route does not use"; the contract says "for comparison in §3.6". |
| pass a, N01 and pass b, C01: "quasi-projective" and (R₀) | repaired | Lines 727–734 and 1017–1022: "H-quasi-projective … under the resolution statement (R₀)_k for the constant field `k`, which (R₀) gives for a base of universe `0`"; this is the wording of NeronModelsAndHeights §§2.2 (b) (2) and 2.3 (c) at its current head. |
| pass a, C03 and pass b, N01: SchemeAndStackFoundations §3.9 has several adders | stands as recorded | One remark for the port, N01 below. |

New errors from the repairs: none found. I recomputed the three repaired routes on `A = D = 0` (model
`M = X`, `L = 0`) and on `A = D = E` (`P ⊗ H^m` has degree `m` on `E × {y}`, so not very ample at
`m = 0`, very ample for large `m` by the cited section; `(P + mH) − mH = P`).

## C01 — The Check "The exponent in (c) is the residue cardinality" of §2.1 shows less than its title says

A reader may take from the title (line 354) that `q` is the only exponent `m` for which some
automorphism passes the root-of-unity test. The text under it shows that `m = 2` fails for `p` odd,
which is correct (`σ(−1)² = 1 ≠ −1`). But `m = 1` passes with `σ = id`, and `m = q²` passes with
`1 ⊗ φ⁻²` (`φ⁻²(ζ)^(q²) = ζ`). Computed: if `σ(ζ)^m = ζ` for every root of unity, then `σ⁻¹` is
`x ↦ x^m` on the algebraic closure `C` of `𝔽_p`, an automorphism fixing `F ∩ C = 𝔽_q`, so `m` is a
power of `q`; conversely every power of `q` occurs. The title would be true as "Not every exponent
occurs", or the Check could say that the exponents that occur are the powers of `q`. No statement of
§2.1 is affected: (c) asserts existence for `m = q` only.

## N01 — SchemeAndStackFoundations §3.9 is added by this package and by other open work

Four open roadmap pull requests and three other board packages (among them
DivisorClassesOnSurfacesOverFiniteFieldsPartIII, earlier in the merge order) add a §3.9 to the same
layer: the second to merge renumbers its addition and its citations.

## Questions for the author

None.

## Verified sound

**Counts.** Declarations of `Suggested.lean` read: 24 of 24 (6 theorems, 18 definitions with real
bodies). README sections read: 10 (§§1.1, 1.6, 2.1, 2.2 (a)–(g), 2.7, 2.8, 3.3–3.6) and the 6 units.
Locators verified: 13 printed locators in 4 texts, and the one file of the formal library in the
texts I have. Checks tested: 61 (40 in the README, 21 in the units); none false, one mislabelled
(C01). Citations of other roadmaps checked: the 51 rows below. Pinned declarations opened: 22.

**Declarations of `Suggested.lean`.** The file has no `variable` line; every statement carries its
own binders, and the elaborated types show no lost binder. I ran no Lean.

| declaration | README | instances and values computed | result |
| --- | --- | --- | --- |
| `genericSpec`, `pointOver`, `IsGoodGroup` | Conventions | `𝔾_m`: good; constant `ℤ/2`: fibres not connected, not good | definitions with bodies |
| `IsFittedToCounts` | §1.1 (a) | `𝔾_m`, `d = 1`: `X − 1/q`, `(1/q)² ≤ 1/q`, `1 − q^(−n) = (qⁿ − 1)/qⁿ`; trivial group, `d = 0`: `P = 1`, empty product `1`; `n = 0` never satisfies `#k′ = q⁰` | agrees |
| `transportHom`, `RationalTateModule`, `rationalTateMap` | Conventions | on `𝔾_m(Ω)`: `ζ ↦ σ(ζ)`; `(στ)_* = σ_*τ_*` since `Spec(στ) = Spec τ ∘ Spec σ` | left action, as the README says |
| `existsUnique_isFittedToCounts` | §1.6 (i), (ii) | uniqueness: `f(r) = Σ_m p_(rm)/m`, `Σ_m μ(m) f(rm)/m = p_r`, absolutely convergent as `|α| ≤ q^(−1/2)`; existence: `𝔾_m` `X − 1/q`; norm-one torus `X + 1/q` (`q^r − (−1)^r`); `E` `X² − (a/q)X + 1/q`; `ℤ/2`: `2 ≠ lim ∏(1 − αⁿ) = 1` | true as typed |
| `charpoly_rationalTateModule` | §1.6 (iii), (iv) | `𝔾_m`: `σ_*ζ = ζ^(1/q)`, so `q⁻¹` on `ℚ_ℓ(1)`, characteristic polynomial `X − 1/q = P`; arithmetic `σ` would give `X − q ≠ P`; `𝔾_a`: `V_ℓ = 0`, polynomial `1`; `Ω ⊋ k̄`: `G[ℓ^m]` finite étale, points in `k̄_Ω` | true as typed |
| `isFittedToCounts_abelianVariety` | §1.6 (v), (vi) | `E`: degree `2`, `P(0) = 1/q`; `d = 0`: `P = 1`, degree `0`, `P(0) = 1 = q⁰` | true as typed |
| `InvertsPowOnResidues`, `residueTests` | §2.1 | field `𝔽_q`: both tests read `σ(x)^m = x`; `𝔽_2[[t]]`, `𝔽_8`, `a³ + a + 1 = 0`: `(a⁴)² = a⁸ = a`, `(a²)² = a² + a ≠ a`; (c): `F ∩ C = 𝔽_q` (integrally closed, Hensel), `F ⊗_(𝔽_q) C` a field, `1 ⊗ φ⁻¹`; `ℤ_p` excluded by `CharP`, `𝔽_p + t𝔽_(p²)[[t]]` by `IsIntegrallyClosed` | true as typed |
| `absDeg` | §3.3 (a) | `ℙ¹/𝔽_4`: `Nat.log 2 4 = 2`, `O(1) ↦ 2`; a place of degree `3`: `2·3 = 6 = log_2 64` | agrees |
| `genericFibreMap`, `IsHeight`, `IsHeightWitness` | §3.3 (b), (c) | `A = D = 0`, `G = H = X`: trivial class gives `h(0,0) = 0`, `O(1)` excluded by the zero-section clause; two heights: `mn(h − h′)(x, y) = 0` | agree |
| `IsRegulator` | §3.3 (d) | `n = 0`: `1`; `ℤ ⊕ ℤ/2` against `ℤ`, `h = 2ac`: `(1,0)` and `(1,1)` both give `2`; `M = ℚ`: no basis | agrees |
| `IsAlgebraicallyTrivial`, `IsNeutral`, `IsBased`, `IsPrimitive`, `Represents` | Conventions | bodies compared mechanically with DivisorClassesOnSurfacesOverFiniteFieldsPartII at its open head: identical; `A = D = 0`: a based class on `T` is trivial, one `f` | restated, no drift |
| `mordellWeilPackage` | §3.4 (b) | any good `G′`, `H′` map to `N⁰`, `M⁰`; the difference of two normalized extensions is trivial on the generic fibre, so pulled back from `X`, and trivial along the zero section, so trivial; `A = 0`: `h = 0`, `r = 1`; `r = Reg/(log p)ⁿ > 0` | true as typed |
| `properHeights` | §3.5 | (extend): closure of the `K`-point, valuative criterion, `X` reduced gives uniqueness; non-reduced or non-flat `M`: a section factors through the scheme-theoretic image of `A × D`; (bound): a class on the closure `Z` of the graph trivial on `Z_η` has, after a twist by `π^*O(D)`, a section not vanishing on `Z_η`, so degrees along sections are `≥ −deg D`; twist by `π^*O(v)` shifts every value by `deg v`; `A = D = 0`: `C = 0` | true as typed |

Padding: none. Headlines of the Summary: Frobenius polynomials (three theorems), residue tests
(`residueTests`), heights and Mordell–Weil (`mordellWeilPackage`, `properHeights`; finite generation
is the declaration of HeightsRationalPointsAndObstructions §5.13b and is cited, not restated), local
factors (not statable; the module docstring names the missing `ℓ`-adic carrier). At the pin,
`AlgebraicGeometry.Scheme.EllAdicCohomology` is a type with an `AddCommGroup` instance and a
subsingleton lemma and nothing else, as the docstring says.

**Adversarial pass on the README and the units.**

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.1 (a) reverse and arithmetic polynomial | `𝔾_m`; `E` | `P(0)⁻¹·rev = (−q)(1 − X/q) = X − q`, value `1 − q` at `1`; `q(1 − (a/q)X + X²/q) = X² − aX + q` | true; `#G(k)` claimed for abelian varieties only | none |
| §1.1 (d) inverse Frobenius | `n × n` matrix `M` | `det(X − M⁻¹) = (−1)ⁿ det(M)⁻¹ det(1 − XM)`; `P(0) = (−1)ⁿ det M` | true | none |
| §1.1 (d) extension | `q = 2`, `a = 1`, `𝔽_4` | sum of squares `(1 − 4)/4 = −3/4`, product `1/4`, `P(1) = 2 = 8/4`, `#E(𝔽_4) = 5 + 3 = 8` | Check holds | none |
| §2.1 (b), (c) | `m = 1`, `q`, `q²`, `2` (`p` odd) | `id` passes `m = 1`; `1 ⊗ φ⁻ʲ` passes `m = qʲ`; `m = 2`: `σ(−1)² = 1 ≠ −1` | statement true; one Check title loose | C01 |
| §2.1 Checks | `ℤ_p`, `ζ_(p²)` (`i` for `p = 2`); `𝔽_p + t𝔽_(p²)[[t]]` | degree `p(p − 1) ≥ 2`, totally ramified; `ζ^p ≠ ζ` on `𝔽_(p²) ∖ 𝔽_p` | Checks hold | none |
| §2.2 (a), (b) action and normalization | `𝔾_m`, Kummer class of the coordinate | `g^* i_z = i_(σ(z))`, `z = σ(z)^q`, so `g^*c = q·c`; `det(1 − (t/q)·q) = 1 − t` | Check holds | none |
| §2.2 (c) | split `I_n`; nonsplit; additive; good; `A = 0` | `1 − t/q`, `P(1)c_v = n(q − 1)/q`; `1 + t/q`, `(q + 1)/q = #T(k)/q`; `P = 1`, volume `c_v·q/q`; `#E(k)/q`; `1 = 1·1` | consistent | none |
| §2.2 (d) twist | `g = id × Spec σ` | `g^*ε_z⁻¹(w) = q·ε_z⁻¹(g^*w)`, `g^*(row y) = row(σ_*y)`, so `σ(e(x)) = q·e(σ_*x)`; `E`: `q·α⁻¹ = ᾱ`; `q = 0` admits no `σ`; a `σ` is a Frobenius for at most one `q` | sign and direction right | none |
| §2.2 (e1)–(e5) | `Ô_v = k_v[[t]]` | `R = ∪ k′[[t]]`; fixed field of `Aut(K_v^alg/F)` is the perfect closure of `F`, same `ℓ^n`-torsion; `#G(k_v) = c_v·#G⁰(k_v)` | true | none |
| §2.7 | split `I_n`; nonsplit `I_3` over `𝔽_2`; split `I_2` over `ℚ_3`; good | `1 − T`; `(3/2)·1 = 3/2` (geometric count: `9/2`); `(2/3)·2 = 4/3`; `1 − aT + qT²` | true | none |
| §2.8 | split; good | `det(1 − T·qΦ | V^I)` at `T = t/q` is `det(1 − tΦ | V^I)`; `1 − t/q_v = P_v(A, t/q_v)` | true | none |
| §3.4 (b) route | `G × G × J`; rank `n` | both sides of biadditivity agree on the generic fibre and along zero sections; `absdeg = λ/log p`, `r = Reg/(log p)ⁿ` | true | none |
| §3.5 route of (model) | `A = D = 0`; `E × E` | `M = X`, `L = 0`; `(P + mH) − mH = P` | true | none |
| §3.6 | `E₀ × 𝕋_p`; `n = 0` on `E₀ × E₀ → E₀` | sections `E₀(𝔽_p)`; the diagonal has infinite order | true | none |
| AbelianVarietiesOverFiniteFields §1.9 | torus with `φ = −1`; abelian `B`; Möbius step | `det(q^r − φ^r) = q^r − (−1)^r`; `∏(1 − α_i^(−r)) = ∏(1 − α_i^r)/q^(rg)`; eigenvalues of `φ` closed under inversion, so `{ζ/q} = {ζ⁻¹/q}` | true | none |
| SchemeAndStackFoundations §3.9 | identity; two-component fibre; `ℙ¹ × 𝔾_a` | `N = L`; `C₁·C₂ > 0`; `π^*O(1) ≠ 0`, trivial on `X_η` | true; hypotheses those of the source | none |
| NeronModelsAndSemistableAbelianVarieties §5.8 | `𝔾_m/ℤ_3`, `n = 2`; `𝔾_m/ℤ_2`; `𝔾_a/ℤ_p`, `n = p`; `𝔽_3[ε]` | `{±1} → {1, 2}`; `{±1} → {1}`; `0 → 𝔽_p`; `0 → 0` | true; invertibility needed | none |
| NeronModelsAndSemistableAbelianVarieties §5.9 | split, nonsplit, additive, good; a torsion point of `K^sh` | `1 − T`, `1 + T`, `1`, `(1 − ᾱT)(1 − αT)`; the point lies in a finite unramified extension, where §1.10 applies as stated | true | none |
| AbelianSchemesAndArithmeticModuli §A4.15 | `σ ↦ g_σ^*` and `χ ↦ χ ∘ σ_*⁻¹` | both left actions; `E`: eigenvalues `α` on `Hom(V, ℚ_ℓ)` | direction right | none |
| HeightsRationalPointsAndObstructions §1.20 | `ĥ_L(x) = 1` over `𝔽_4`; `A = 0` | `ĥ_L(2x) − 2ĥ_L(x) = 2`, `[2]^*L − 2L = 2L`, `⟨x, fx⟩ = 2 log 4`; `0` | Checks hold | none |

**Citations of other roadmaps.** Read on main, at the open heads of NeronModelsAndHeights,
DivisorClassesOnSurfacesOverFiniteFields and its Parts II and III, and, for AbelianDualityAndLifting,
in its text on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | open head | yes | points and transport |
| 1.6 | AbelianVarietiesOverFiniteFields Layer 1 (its section §1.9) | unit; layer ends at 1.8 on main | yes | (a)–(c) |
| 2.1 | SchemeAndStackFoundations §0.14 | main | yes | idempotents of integral algebras over a henselian pair |
| 2.2 | NeronModelsAndHeights §§2.2 and 3.4 | open head (new since round 1) | yes | §2.2 (a) `c_v`, (b) (4) with `φ(m_v)R = m_R`; §3.4 (c) local volume |
| 2.2 | AbelianDualityAndLifting (its section §2.4) | board | yes | existence, isogenous, injective rows, torsion, multiplication |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | representing predicate |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | bases, places, completions |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§2.1 and 2.2 | main | yes | projection to `π₀(G/k)`, Galois-fixed components |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 5 (its section §5.8) | unit; layer ends at 5.7 | yes | |
| 2.2 | ReductiveGroupsPartII §RG2.3.7 | main | yes | (c): smooth terms, connected kernel |
| 2.2 | SchemeAndStackFoundations §§0.14, 2.1 and 2.11 | main | yes | lifting, pullback, Kummer |
| 2.2 | EtaleCohomologyFoundations §F.3a | main | yes | inertia of a henselian trait |
| 2.7 | NeronModelsAndSemistableAbelianVarieties §§2.1 and 2.2 | main | yes | |
| 2.7 | NeronModelsAndSemistableAbelianVarieties Layer 5 (its section §5.9) | unit | yes | |
| 2.7 | RelativeJacobiansAndIntegralCurveModels §4.1 | main | yes | `H¹(k, N⁰_k) = 0` for finite `k` makes the component map onto |
| 2.7 | ArithmeticGaloisRepresentations §6.3 | main | yes | **Local Euler factors** |
| 2.8 | AbelianDualityAndLifting (its section §2.4) | board | yes | through §2.2 (d) |
| 2.8 | AbelianSchemesAndArithmeticModuli §§A2.5 and A2.8 | main | yes | (1) projective over a Noetherian normal base; `Polarization.ofAmple` |
| 2.8 | AbelianSchemesAndArithmeticModuli Layer A4 (its section §A4.15) | unit; layer ends at A4.14 | yes | |
| 2.8 | ArithmeticGaloisRepresentations §6.3 | main | yes | |
| 2.8 | NeronModelsAndSemistableAbelianVarieties §5.6 | main | yes | independence of `ℓ` |
| 2.8 | EtaleCohomologyFoundations §F.3a | main | yes | |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | |
| 3.4 | NeronModelsAndHeights §§2.2 and 2.3 | open head | yes | §2.3 (c): every clause of (b) after the first; H-quasi-projective when `N` is |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §2.1 | main | yes | |
| 3.4 | SchemeAndStackFoundations §3.4 | main | yes | |
| 3.4 | SchemeAndStackFoundations Layer 3 (its section §3.9) | unit; layer ends at 3.8 | yes | N01 |
| 3.4 | HeightsRationalPointsAndObstructions §5.13b | main | yes | any characteristic |
| 3.4 | HeightsRationalPointsAndObstructions Layer 1 (its section §1.20) | unit; layer ends at 1.19 | yes | (a), (b), (d) |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §4.4 | open head | yes | (b) `log q` times the form of §0.21; (c), (d); that roadmap does not cite this one |
| 3.5 | NeronModelsAndHeights §§2.2 and 2.3 | open head | yes | |
| 3.5 | HeightsRationalPointsAndObstructions §0.34 | main | yes | |
| 3.5 | HeightsRationalPointsAndObstructions Layer 1 (its section §1.20) | unit | yes | (c) |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | |
| 3.5 | AbelianSchemesAndArithmeticModuli §A2.8 | main | yes | |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | fixed twists, proper over Noetherian |
| 3.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | main | yes | connected Dedekind base |
| 3.6 | HeightsRationalPointsAndObstructions §5.13b | main | yes | |
| AbelianVarietiesOverFiniteFields §1.9 | NeronModelsAndSemistableAbelianVarieties §2.3 | main | yes | commutative case over a perfect field, for all such groups |
| AbelianVarietiesOverFiniteFields §1.9 | ReductiveGroupsPartII §RG2.3.7 | main | yes | (b), (c) |
| AbelianVarietiesOverFiniteFields §1.9 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | main | yes | |
| AbelianVarietiesOverFiniteFields §1.9 | AdelicAlgebraicGroups §2.4 | main | yes | `#T(𝔽_q) = |det(F* − 1 | X*(T) ⊗ ℚ)|` |
| AbelianVarietiesOverFiniteFields §1.9 | WeightsInEtaleCohomology §2.1 | main | yes | geometric Frobenius is `π_A⁻¹` on `V_ℓ A` |
| NeronModelsAndSemistableAbelianVarieties §5.8 | SchemeAndStackFoundations §§0.14, 3.8 and 4.1 | main | yes | |
| NeronModelsAndSemistableAbelianVarieties §5.9 | ArithmeticGaloisRepresentations §6.3 | main | yes | |
| NeronModelsAndSemistableAbelianVarieties §5.9 | AbelianSchemesAndArithmeticModuli §§A2.5, A2.8 and A4.1 | main | yes | |
| AbelianSchemesAndArithmeticModuli §A4.15 | EtaleCohomologyFoundations §F.0.4 | main | yes | |
| HeightsRationalPointsAndObstructions §1.20 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.8; NeronModelsAndSemistableAbelianVarieties §§1.1, 1.8, 1.9, 2.1, 2.2 | main | yes | |
| HeightsRationalPointsAndObstructions §1.20 | SchemeAndStackFoundations §3.4 and Layer 3 (its section on Picard groups of faithfully flat families) | main; unit | yes | |

**Supplier additions.** Each of the six ids is the next free one of its layer on main and is named
nowhere in its supplier's README as a bare section sign. Each unit is a `###` heading like the last
unit of its layer, has a needs line in the layer's form, no record line, no gap wording, and cites
sources only at locators the README's References give. No statement of the six was found on main or
at an open head (searched by object). After the port, the Conventions table of
AbelianVarietiesOverFiniteFields will still say that geometric Frobenius appears only as `π_A⁻¹`; the
unit for §1.9 says in its first paragraph that it is stated with geometric Frobenius, which is the
most a unit may do.

**Sources.** Read at their locators: EGA4-4, Proposition 21.4.9 (printed p. 358, EGA4-4 line 14692),
Corollaire 21.4.11 (p. 360, line 14771) and Corollaire 21.4.13 (p. 361, line 14791), with the
hypotheses the unit states; MilneADT, Chapter III, Proposition 9.2 (p. 295, line 10583: the sequence
starting with the sections of the identity component and a finite sum of component groups) and
Appendix C, Proposition C.12 (p. 323, line 11568); Conrad06, Theorem 7.1 and Corollary 7.2 (lines
1079, 1090), Remark 9.9 and Theorem 9.10 (lines 1631, 1644); OAI26TCD, §1.2 (p. 2, line 52),
Definition 13.3 with its citation of the Lang–Néron theorem (p. 63, lines 3145–3152), Lemma 13.7 and
its proof (from p. 65, line 3226; the extension over the Néron model and an identity component at
line 3241, very ample differences at line 3249), Lemma 13.12 and its proof (p. 70, line 3476; lines
3488 and 3495); OAI26lib, FrobeniusPolynomials/Spec.lean: `arithPoly`, `Result` and `Available` agree
clause by clause with §1.1 (a)–(c).

**Pinned declarations.** `Polynomial.aroots`, `Polynomial.coeff_zero_reverse`,
`Polynomial.Splits.nextCoeff_eq_neg_sum_roots_of_monic`, `Matrix.charpolyRev`,
`Matrix.reverse_charpoly`, `Matrix.charpoly_inv`, `FiniteField.algEquivExtension`,
`FiniteField.pow_card_sub_one_eq_one`, `IsAdicComplete.henselianRing`,
`AlgebraicGeometry.IsProper.eq_valuativeCriterion` (the four-fold meet the contract describes),
`AddCommGroup.fg_of_descent` (the additive form of `CommGroup.fg_of_descent`, with a `Northcott`
instance), `WeierstrassCurve.localPolynomial` (its four values), `AlgebraicGeometry.GeometricallyConnected`,
`AlgebraicGeometry.Scheme.fromSpecStalk`, `AlgebraicGeometry.Scheme.smallEtaleTopology`,
`AlgebraicGeometry.Scheme.EllAdicCohomology`; Tau Ceti `AbelianVariety` (group object, proper,
geometrically integral) with `dim`, `TauCeti.GroupScheme.surjective_langMap`,
`Scheme.CartierDivisor.weilToLineBundleClassHom_surjective`,
`AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff`, `CategoryTheory.Sheaf.H.pullback`,
`smallEtalePullbackConstantSheafIso`.

**Dependency check** (output):

```
depcheck: 157 roadmaps, 1036 edges, 0 problem(s)
```

**Section check** (output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (pull request 8589 at b7db0ce); NeronModelsAndHeights (pull request 9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (pull request 8015 at a9f7fc6)
sections: 0 finding(s) against 7f2558799851 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Policy.** The pull request changes only the package folder; the six units and their records are
the supplier additions. No gap, no pull-request number, no process narrative, no machine path and no
line number of a text extraction in the README, the docstrings or the units; no `lemma`,
`set_option`, `#eval` or sorry'd data.

**Ownership.** NeronModelsAndHeights, AbelianDualityAndLifting and the three roadmaps of
DivisorClassesOnSurfacesOverFiniteFields are earlier in the merge order; none cites this roadmap as a
supplier. DivisorClassesOnSurfacesOverFiniteFields §10.4 identifies its own families of local
polynomials (defined with residue tests, on its Picard packages) with `P_v(A, t/q_v)`; §2.8 here does
so for the predicate of §2.2 (b), and the scope section says which is which. The consumers named
(TransferToTheTorus, FunctionFieldLeadingTerms and its parts, CrystalsAndSyntomicWindowsPartV) are
packages on the board. No declaration of `Suggested.lean` has the fully qualified name of a
declaration in a roadmap I could read.

Filed text: 5 sections compared (§§1–5 of board issue 45399, with the seven statements under the needs of its §1); departures: none. Addition (4) and the second half of clause (d) of addition (5) are carried as citations of sections that state them (RelativeJacobiansAndIntegralCurveModels §4.1 with NeronModelsAndSemistableAbelianVarieties §2.2; DivisorClassesOnSurfacesOverFiniteFields §4.4 (c)–(d)), which I reopened. The statuses T1, T2, "a hypothesis" and "proved in the collection's Lean development" stand where the filed text has them; §§1.6, 2.1, 2.7 and 3.6 are additions beside the filed statements.

Source independence: 13 passages compared with 5 sources (the locators above, and the route of the unit for SchemeAndStackFoundations §3.9 against the proof of Corollaire 21.4.11, the regulator sentence of §3.3 against OAI26TCD line 73, the definition of fitted polynomials and §1.1 (b) against OAI26lib), none shared beyond what a statement forces (longest common run 7 words, OAI26TCD line 74); largest share OAI26lib, 16 of 24 citations; contents compared with the folders of OAI26lib as the filed text lists them: independent (three layers meet three folders, Layer 1 before Layer 2 forced by the needs line of §2.2, and §§1.6, 2.1, 2.7, 2.8 and 3.6 have no file there); the library's own folder listing could not be read.

Research link: The headline statements are the Frobenius-polynomial, local-factor and Mordell–Weil classes from which OAI26lib (OpenAI, 2026) derives the Birch–Swinnerton-Dyer formula over global function fields once one primary part of Ш is finite, a reduction OAI26TCD (§1.2, p. 2) attributes to Kato and Trihan; rests on the README's Summary and on OAI26TCD, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the notions of OAI26lib (fitted polynomials, local polynomials, heights on all good models). Field: arithmetic geometry. No source author matches the pull request's author. Fit: the pinned Tau Ceti has abelian varieties, line-bundle classes and Tate modules.

## Not verifiable

- The files of OAI26lib other than FrobeniusPolynomials/Spec.lean (the classes `LocalFactors`,
  `MWPackage`, `ProperHeights`, `WeakMW`, `LocalSetup`, their closed terms and the class arguments the
  README lists for each): only Spec.lean is among the texts I have. The statuses "proved in the
  collection's Lean development" are as filed.
- The folder listing of OAI26lib itself: the arrangement was compared with the list of folders in
  the filed text.
- Whether the printed second edition of MilneADT and the journal pages of Conrad06 carry the page
  numbers of the authors' online texts; the README says so for Conrad06.
- AbelianDualityAndLifting was read on the board, not in a roadmap folder; its section numbers may
  change before it reaches the roadmap repository.

## Source issues

- none

## For the human reviewers

- Licence: `IsFittedToCounts`, `IsHeight`, `IsHeightWitness`, `IsRegulator` and `absDeg` in `Suggested.lean` follow, clause by clause, definitions of github.com/openai/math (lean/OAI/AlgebraicGeometry/FunctionFieldBSD), which the filed text and the manifest record as Apache-2.0.
- Not tested: OAI26lib has the largest share of the locators and only one of its files was readable here; wording and arrangement were checked against that file and the filed list of folders only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b8c610363fd4300aa75b35c4a6a443284a6cf3eb", "job": "RT-NeronModelsAndHeightsPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
