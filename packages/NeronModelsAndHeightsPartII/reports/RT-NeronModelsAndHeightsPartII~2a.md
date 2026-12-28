<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48285#issuecomment-8149473408 -->
Red team round 2 pass a (claude) of b8c6103

Verdict: accepted

**Source independence:** 12 passages compared with 5 sources (the definitions of `arithPoly`, `Result` and `Available` against §1.1; EGA 21.4.9, 21.4.11 and 21.4.13 against the unit for §3.9; Milne III 9.2 and C.12 and Conrad 7.2 and 9.9 against the unit for §1.20; OAI26TCD Definition 13.3 and Lemma 13.12 against §§3.4 and 2.8), none shared beyond formulas; largest share OAI26lib, 17 of 29 locators; contents compared with OAI26TCD (the whole roadmap lies inside its §13, no section-to-layer map): independent; the folder listing of OAI26lib could not be read.

**Research link:** The headline targets are the local-factor and height inputs of the Birch–Swinnerton-Dyer formula over global function fields in OpenAI (2026, preprint and formal library); finite generation is Lang–Néron (Conrad 2006), the pairing by Néron models Milne (2006, III §9 and Appendix C). Rests on the README and on those texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): fitted polynomials, local polynomials and heights by good models are carried by the unrefereed OpenAI collection, which meets the tests of published mathematics, personal mathematics and fit. Field: arithmetic geometry. Refereed background, venues as the manifest records them: Conrad, Enseign. Math. 52 (2006); EGA IV₄, Publ. IHÉS 32 (1967).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and two format notes, none blocking. Both findings of
round 1 are repaired at this head and the repairs introduce no error: the three citations they add
(AbelianSchemesAndArithmeticModuli §§A2.5 and A2.8, AlgebraicModuliForArithmeticGeometry §1.4) exist
on main and state what the routes use. The six theorems of `Suggested.lean` were recomputed on the
degenerate instances below and are true as typed; the six supplier units take ids that are free on
main and follow from the sections they cite; every printed locator I opened holds; the dependency
check and the section check report nothing.

## Earlier findings, at this head

| earlier remark | state | witness at this head |
| --- | --- | --- |
| pass a, F01 (P2): projectivity of an abelian variety over a field, and so a polarization, had no owner in §3.5 (model), §2.8 and the unit for NeronModelsAndSemistableAbelianVarieties §5.9 | repaired | §3.5 route, line 824: "the abelian variety `A × D` is projective over `K` (AbelianSchemesAndArithmeticModuli §A2.8 (1), `Spec K` being Noetherian and normal); for an ample class `H` on it, `P ⊗ H^m` and `H^m` are very ample for large `m` (AlgebraicModuliForArithmeticGeometry §1.4)". §2.8 route, line 585: "through a polarization of `A` defined over `K`: `A` is projective over `K` by AbelianSchemesAndArithmeticModuli §A2.8 (1), and an ample class `L` on it gives the polarization `φ_L` of AbelianSchemesAndArithmeticModuli §A2.5". Unit §5.9: "such a polarization exists, as `A` is projective over `K` (… §A2.8 (1)) and an ample `L` on `A` gives the polarization `φ_L` (… §A2.5)", with both on its needs line. Opened on main: §A2.8 reads "(1) An abelian scheme over a Noetherian normal base is projective"; §A2.5 has `Polarization.ofAmple` ("a relatively ample `L` gives the polarization `φ_L`"); AlgebraicModuliForArithmeticGeometry §1.4 has `amplePowersAndFixedTwists` ("If `X→S` is proper over a Noetherian S and B is any fixed invertible sheaf, `B⊗A^m` is relatively very ample for all sufficiently large m"). Tested on the instance of round 1, `A = D = E`: `P ⊗ H^m` has degree `m` on `E × {y}`, so it is not very ample for `m ≤ 2` and is for large `m`, and `(P + mH) − mH = P`. |
| pass b, F01 (P2): three needs lines cited NeronModelsAndHeights in a parenthetical form the section check does not read | repaired | needs of §2.2, line 498: "NeronModelsAndHeights §§2.2 and 3.4"; of §3.4, line 790, and §3.5, line 843: "NeronModelsAndHeights §§2.2 and 2.3". The section check now lists that roadmap among the heads it read and reports no finding (output below). The Conventions paragraph, lines 128–132, keeps the parenthetical form for AbelianDualityAndLifting (still a board design, in no roadmap folder; I confirmed it) and for the six added sections. |
| pass a, C01: the §2.7 Check quoted §5.6 for the wrong excluded factor | repaired | lines 567–569: "which is not the factor `1 − T` of NeronModelsAndSemistableAbelianVarieties §5.6"; §5.6 on main: "A split Tate curve has `P_v = 1 − T`". |
| pass a, C02: §3.6 applied HeightsRationalPointsAndObstructions §1.6 beyond its generality | repaired | lines 870–872: "For `S = 𝕋_p` and `n` prime to `p` … a comparison that the route does not use"; §1.6 on main is "for global K, m≥1 prime to charK". |
| pass a, N01 and pass b, C01: "quasi-projective" and (R₀) where the supplier has "H-quasi-projective" and (R₀)_k | repaired | step (1) of §3.4, lines 731–734, and the contract, lines 1017–1022; NeronModelsAndHeights §2.2 (b) (2) at its head: "given the resolution statement (R₀)_k … every Néron model `N` of `A` is H-quasi-projective over `X`". |
| pass a, C03 and pass b, N01: SchemeAndStackFoundations §3.9 is added by several packages | stands as recorded | still the next free id of Layer 3 on main (the layer ends at §3.8); one remark below, N02. |

No repair changed a statement carried by a Lean declaration; `Suggested.lean` is byte-identical to the
head of round 1.

## C01 — The unit for AbelianVarietiesOverFiniteFields §1.9 uses geometric Frobenius in a roadmap whose Conventions say it appears in one place only

A reader of AbelianVarietiesOverFiniteFields after the port finds two sentences that disagree: its
Conventions table, row "Frobenius", says "Geometric Frobenius never appears except as `π_A⁻¹` on
`V_ℓ A` in 2.1", and the new §1.9 defines its polynomial by geometric Frobenius on `V_ℓ G` for every
smooth connected commutative group. The unit already warns that it "is stated with geometric
Frobenius, while the Frobenius `π_A` of the Conventions is arithmetic", so no statement is wrong; but
the old row cannot be edited by an addition and becomes out of date. The smallest change is inside
the unit: extend that sentence to say that §1.9 is, with 2.1, where geometric Frobenius appears in
that roadmap.

## N01 — The unit for NeronModelsAndSemistableAbelianVarieties §5.9 writes `N`, `N⁰` where that roadmap writes `M`, `M⁰`

Its §2.1 and its Conventions (6) write the Néron model `M` and `Φ_A = M_k/M_k⁰`; the unit would read
as part of the supplier with the same letters.

## N02 — SchemeAndStackFoundations §3.9 is the id of several additions

DivisorClassesOnSurfacesOverFiniteFieldsPartIII, two parts of TwistedBundlesAndHermitianPencils and
this package each add a §3.9 to that layer: the second to merge renumbers its addition and its
citations.

## Declarations of `Suggested.lean`

The file has one `universe u`, no `variable` line and no `include`, so every binder is in the
declaration's own signature and none can be lost. Namespace
`TauCetiRoadmap.NeronModelsAndHeightsPartII`. I ran no Lean; I compared each type as written with its
README statement.

| # | declaration | kind | README | context that matters | compared |
| --- | --- | --- | --- | --- | --- |
| 1 | `genericSpec` | def, real body | Conventions | `[IsIntegral X]` | `fromSpecStalk` at the generic point; agrees |
| 2 | `pointOver` | abbrev | Conventions | `i : k →+* R` | `Spec R` over `Spec k`; agrees |
| 3 | `IsGoodGroup` | def | Conventions | none | smooth, geometrically connected, separated, quasi-compact; agrees |
| 4 | `IsFittedToCounts` | def | §1.1 (a) | `d` explicit | `𝔾_m`, `d = 1`: `∏ = 1 − q⁻ⁿ = (qⁿ − 1)/qⁿ`; `n = 0` never occurs (`#k′ ≥ 2`) |
| 5 | `transportHom` | def | Conventions | `σ ∘ i = i` | `(στ)_* = σ_* τ_*`: a left action; on `μ_n`, `ζ ↦ σ(ζ)` |
| 6 | `RationalTateModule` | abbrev | Conventions | `[Fact ℓ.Prime]` | `ℚ_ℓ ⊗_{ℤ_ℓ} T_ℓ M`; `M` finite gives `0` |
| 7 | `rationalTateMap` | def | Conventions | — | base change of `TateModule.mapLinearMap` (opened at the pin) |
| 8 | `existsUnique_isFittedToCounts` | theorem | §1.6, (i)–(ii) | `[Finite k]`, group, commutative, smooth of dimension `d`, geometrically connected, separated, quasi-compact | row 1 of the pass below |
| 9 | `charpoly_rationalTateModule` | theorem | §1.6, (iii)–(iv) | as 8, `hℓ : (ℓ : k) ≠ 0`, `σ ∘ i = i`, `σ(x)^q = x` | row 2 |
| 10 | `isFittedToCounts_abelianVariety` | theorem | §1.6, (v)–(vi) | `A.dim = d` | row 3 |
| 11 | `InvertsPowOnResidues` | def | §2.1 | scalar tower `O → F → F^alg` | field case: `σ(x)^m = x` for all `x` |
| 12 | `residueTests` | theorem | §2.1 | domain, henselian local, `CharP O p`, integrally closed, finite residue field, `IsFractionRing`, `IsAlgClosure` | rows 4–6 |
| 13 | `absDeg` | def | §3.3 (a) | `π` explicit | `ℙ¹/𝔽_4`: `Nat.log 2 4 = 2`, `O(1) ↦ 2` |
| 14 | `genericFibreMap` | def | §3.3 (b) | `[IsIntegral X]` | source `A ×_K D` over `X` through `η`, target `G ×_X H` |
| 15 | `IsHeight` | def | §3.3 (b) | groups commutative; `h` biadditive | row 8 |
| 16 | `IsHeightWitness` | def | §3.3 (c) | — | `m, n > 0`, section over `(x^m, y^n)` |
| 17 | `IsRegulator` | def | §3.3 (d) | — | `n = 0`: `1`; `ℤ ⊕ ℤ/2` against `ℤ`, `h = 2ac`: `2` on both bases |
| 18–21 | `IsAlgebraicallyTrivial`, `IsNeutral`, `IsBased`, `IsPrimitive` | defs | Conventions (dual triples) | — | the bodies of DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (a) |
| 22 | `Represents` | def | Conventions | `[GrpObj D]` | based classes modulo isomorphism are rigidified bundles; the dual represents them over every `T` |
| 23 | `mordellWeilPackage` | theorem | §3.4 (b) | base: `[Finite k]`, smooth of relative dimension `1`, projective, geometrically connected, integral | rows 8–9 |
| 24 | `properHeights` | theorem | §3.5 | as 23 | rows 10–12 |

Headlines of the Summary and where they stand: Frobenius polynomials (8–10); residue tests (12);
heights and Mordell–Weil (23, 24; the clause on finite generation is
`AbelianVariety.finitelyGeneratedField_points_fg` of HeightsRationalPointsAndObstructions §5.13b,
cited and not restated); local factors (§§2.2 (c), 2.2 (d), 2.8) are named in the module docstring
as not statable, with the missing carrier: I confirmed at the pin that Mathlib's
`AlgebraicGeometry.Scheme.EllAdicCohomology` exists as a bare group and that Tau Ceti has pullback
on `Sheaf.H` and `smallEtalePullbackConstantSheafIso` at finite level only. The 18 definitions have
real bodies and each is used by a theorem; nothing is padding; no `set_option`, no `lemma`, no
sorry'd data.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `existsUnique_isFittedToCounts` | `𝔾_m`; `𝔾_a`; `d = 0` (trivial group); norm-one torus; elliptic curve; `ℤ/2` | `1 − q⁻ⁿ` gives `X − 1/q`; counts `1` give `P = 1`; `1 − (−1/q)ⁿ` gives `X + 1/q`; `X² − (a/q)X + 1/q`; `ℤ/2`: left side tends to `1`, right side is `2`. Uniqueness: `−Σ_α log(1 − αʳ)` is real and equals minus the real logarithm of the count, Möbius inversion returns the power sums | true; connectedness needed | none |
| `charpoly_rationalTateModule` | `𝔾_m`, `Ω` of infinite transcendence degree; `σ ∘ i = i` | `σ(x)^q = x` and `x^q = x` on `i(k)` force `σ = id` there, so the hypothesis is consistent; `σ_*ζ = ζ^{1/q}`, characteristic polynomial `X − 1/q` | agrees with row 1 | none |
| `isFittedToCounts_abelianVariety` | elliptic curve; `d = 0` | degree `2`, `P(0) = 1/q`; `P = 1`, degree `0`, `P(0) = q⁰` | true | none |
| `residueTests` (a), (b) | `O = 𝔽_q`; `𝔽_q[[t]]`, `m = 1` and `m = q`; `x` a non-unit | field: both sides read `σ(x)^m = x`; `r(σ(x)^m) = r(σ(z)^m) = r(z) = r(x)`; `z = 0` trivially | true both ways | none |
| `residueTests` (c) | `𝔽_q[[t]]`; `𝔽_p + t𝔽_{p²}[[t]]`; `ℤ_p`; `p` odd, `m = 2` | `F ∩ C = 𝔽_q`, `F ⊗ C` a field as `C/𝔽_q` is Galois, `1 ⊗ φ⁻¹` extends; `ζ^p ≠ ζ` on `𝔽_{p²} ∖ 𝔽_p`; inertia moves `ζ_{p²}`; `(−1)² = 1²` so squaring has no inverse | true; the three controls fail as the Checks say | none |
| §2.1 Check, direction | `𝔽_8`, `a³ = a + 1` | `(a⁴)² = a⁸ = a`; `(a²)² = a⁴ = a² + a ≠ a` | holds | none |
| §2.2 (a), (b), (d): a geometric Frobenius for `q` | characteristic `0`; characteristic `p`; `q = 0`; `𝔾_m` | `χ_cyc(σ)·q = 1` in `Ẑ` forces `q = 1`; in characteristic `p`, `q` a power of `p`; `q = 0` needs `1 = x` for every root of unity, false; on the Kummer class, `ι_{σ(z)}⁻¹ = q·ι_z⁻¹`, so `σ` is `q` on `ℚ_ℓ(−1)` and `det(1 − (t/q)q) = 1 − t` | consistent; the twist is `V(−1)` | none |
| §2.2 (c) | split `I_n`; nonsplit; additive; good; `A = 0` | `n(q − 1)/q`; `(q + 1)/q = #T(k)/q`; `c_v`; `#E(k)/q·1`; `1 = 1·1` | consistent | none |
| §2.7, §2.8 and unit §5.9 | split `I_n`; nonsplit `I_3/𝔽_2`; `I_2/ℚ_3`; good | reverse of `X − 1/q` at `qT` is `1 − T`; `(3/2)·1 = 3/2`; `(2/3)·2 = 4/3`; `(1 − ᾱT)(1 − αT)`; `P_v(A, t/q) = det(1 − tΦ ∣ V^I)` from `Hom(V, ℚ_ℓ) ≅ V(−1)` | true | none |
| `IsHeight`, `mordellWeilPackage` | every good `G′`, `H′` with normalized `L′`; `A = D = 0`; constant curve | `G′ × H′ → N⁰ × M⁰`, the difference `L′ − φ^*𝒫` is trivial on the generic fibre, the fibres are geometrically integral, so it is `π^*` of a class that the zero section kills; `A = 0`: a flat separated model with generic fibre `Spec K` is `X`, `L = 0`, `h = 0`, `r = 1`; constant points: `s^*𝒫` pulled back from `Spec k`, degree `0` | true; no good model makes the condition contradictory | none |
| regulator in step (5) of §3.4 | normalizations | `absdeg = log_p q·deg_k`, `λ = log q·deg_k`, so `h = ⟨ , ⟩/log p` and `r = Reg/(log p)ⁿ`; DivisorClassesOnSurfacesOverFiniteFields §4.4 (b): `⟨P, φ_L(P′)⟩ = (log q)·b_L`, the same as unit §1.20 (d) | agree | none |
| `properHeights` (extend) | non-flat `M`; extra component over a place | spread out, valuative criterion at each remaining point, separatedness; `X` connected | true | none |
| `properHeights` (bound) | twist by `π^*O(v)`; vertical class on the graph closure `Z` | degree shifts by `deg v` for every section; `Γ(Z ∖ Z_v, E) = colim Γ(Z, E(n·π^*v))` as `Z` is quasi-compact, so a twist has a section not vanishing on horizontal curves | true; `C` depends on `(M, L)` | none |
| `properHeights` (model) | `A = D = E`; `A = D = 0` | `P ⊗ H^m`, `H^m` very ample for large `m`, difference `P`; `M = X`, `L = 0` | true, owned | none |
| §3.6 | `E₀ × 𝕋_p`; `S = E₀`, `n = 0` | `A(𝕋_p) = E₀(𝔽_p)`; the diagonal has infinite order | true | none |
| unit AbelianVarietiesOverFiniteFields §1.9 | torus; abelian part; (c) | `det(1 − φʳ/qʳ) = #T(𝔽_{qʳ})/q^{r·dim}`, eigenvalues of `φ` closed under inversion; `∏(1 − α⁻ʳ) = ∏(1 − αʳ)/q^{rg}`; `q⁻¹X²P_E(1/X) = X² − (a/q)X + 1/q` | true | C01 (wording against the supplier's Conventions) |
| unit SchemeAndStackFoundations §3.9 | points of depth at most `1` of `X`; two-component fibre | flatness and `Y` normal put them over generic points or at the generic point of an integral fibre, where the divisor is trivial; `O(C₁)·C₂ > 0` | true as EGA states it | none |
| unit NeronModelsAndSemistableAbelianVarieties §5.8 | `𝔾_m/ℤ_3`, `n = 2`; `𝔾_m/ℤ_2`, `n = 2`; non-separated `G` | `{±1} → {1, 2}`; `{±1} → {1}`; the equaliser of two sections in an affine étale chart is open and closed and contains the closed point | true; invertibility needed, separatedness not | none |
| unit AbelianSchemesAndArithmeticModuli §A4.15 | direction of the action | pull-back of the torsor `[ℓʳ]` along `g = id × Spec σ` is the same scheme with `a` acting by translation by `σ_*a`, so the push-out along `χ` goes to that along `χ ∘ σ_*⁻¹`; eigenvalues of geometric Frobenius on `Hom(V, ℚ_ℓ)` are `(α⁻¹)⁻¹ = α` | direction correct | none |
| unit HeightsRationalPointsAndObstructions §1.20 | `A = 0`; `ĥ_L(x) = 1` over `𝔽_4` | `0`; `Δ^*(m^*L − p₁^*L − p₂^*L) = [2]^*L − 2L = 2L`, `⟨x, fx⟩ = 2 log 4` | holds | none |

## Supplier citations

Read on main, at the open heads of NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFields
and its Parts II and III, and, for AbelianDualityAndLifting, in its design on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | points, transport |
| 1.6 | AbelianVarietiesOverFiniteFields Layer 1 (§1.9, added) | unit; layer ends at 1.8 | yes | (a)–(c) |
| 2.1 | SchemeAndStackFoundations §0.14 | yes | yes | integral algebras over a henselian ring, idempotents |
| 2.2 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes | `c_v`, clause (4), local volume |
| 2.2 | AbelianDualityAndLifting (§2.4) | design | yes | existence, isogenous, injective rows, torsion, multiplication |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§2.1 and 2.2 | yes | yes | projection faithfully flat with kernel `G⁰`; rational components Galois-fixed |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 5 (§5.8, added) | unit; layer ends at 5.7 | yes | |
| 2.2 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | (c): smooth terms, connected kernel |
| 2.2 | SchemeAndStackFoundations §§0.14, 2.1 and 2.11 | yes | yes | |
| 2.2 | EtaleCohomologyFoundations §F.3a | yes | yes | henselian traits, inertia |
| 2.7 | NeronModelsAndSemistableAbelianVarieties §§2.1 and 2.2; Layer 5 (§5.9, added) | yes; unit | yes | |
| 2.7 | RelativeJacobiansAndIntegralCurveModels §4.1 | yes | yes | henselian `R`, finite `k`: `A(K)/A₀(K) ≅ Φ(k)` |
| 2.7 | ArithmeticGaloisRepresentations §6.3 | yes | yes | "Local Euler factors": `H¹_ℓ = V_ℓA^∨`, geometric `Φ_v`; local fields of equal characteristic are within that roadmap's usage |
| 2.8 | AbelianDualityAndLifting (§2.4) | design | yes | |
| 2.8 | AbelianSchemesAndArithmeticModuli §§A2.5 and A2.8 | yes | yes | new in this round |
| 2.8 | AbelianSchemesAndArithmeticModuli Layer A4 (§A4.15, added) | unit; layer ends at A4.14 | yes | |
| 2.8 | ArithmeticGaloisRepresentations §6.3; NeronModelsAndSemistableAbelianVarieties §5.6; EtaleCohomologyFoundations §F.3a | yes | yes | §5.6: integer coefficients independent of `ℓ` |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | |
| 3.4 | NeronModelsAndHeights §§2.2 and 2.3 | yes | yes | §2.3 (b), (c) |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2; NeronModelsAndSemistableAbelianVarieties §2.1 | yes | yes | |
| 3.4 | SchemeAndStackFoundations §3.4; Layer 3 (§3.9, added) | yes; unit, layer ends at 3.8 | yes | N02 |
| 3.4 | HeightsRationalPointsAndObstructions §5.13b; Layer 1 (§1.20, added) | yes; unit, layer ends at 1.19 | yes | §5.13b: every field finitely generated over its prime field, any characteristic |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §4.4 | yes | yes | (b)–(d) |
| 3.5 | NeronModelsAndHeights §§2.2 and 2.3; HeightsRationalPointsAndObstructions §0.34 and Layer 1 (§1.20, added); DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 3.5 | AbelianSchemesAndArithmeticModuli §A2.8; AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | new in this round |
| 3.6 | NeronModelsAndSemistableAbelianVarieties §1.8; HeightsRationalPointsAndObstructions §5.13b | yes | yes | |
| AbelianVarietiesOverFiniteFields §1.9 (unit) | NeronModelsAndSemistableAbelianVarieties §2.3; ReductiveGroupsPartII §RG2.3.7; AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3; AdelicAlgebraicGroups §2.4; WeightsInEtaleCohomology §2.1 | yes | yes | §2.3 states the commutative case for every smooth connected commutative group over a perfect field |
| SchemeAndStackFoundations §3.9 (unit) | its own §3.4 | yes | yes | |
| NeronModelsAndSemistableAbelianVarieties §5.8 (unit) | SchemeAndStackFoundations §§0.14, 3.8 and 4.1 | yes | yes | |
| NeronModelsAndSemistableAbelianVarieties §5.9 (unit) | ArithmeticGaloisRepresentations §6.3; AbelianSchemesAndArithmeticModuli §§A2.5, A2.8 and A4.1 | yes | yes | |
| AbelianSchemesAndArithmeticModuli §A4.15 (unit) | EtaleCohomologyFoundations §F.0.4 | yes | yes | that roadmap already cites EtaleCohomologyFoundations; no new edge |
| HeightsRationalPointsAndObstructions §1.20 (unit) | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.8; NeronModelsAndSemistableAbelianVarieties §§1.1, 1.8, 1.9, 2.1, 2.2; SchemeAndStackFoundations §3.4 and Layer 3 (§3.9, added) | yes | yes | |

## Mechanical checks

Dependency check:

    depcheck: 156 roadmaps, 1031 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
    sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The three citations that resolve nowhere are as in round 1: AbelianDualityAndLifting §1.1 (a design
on the board) and the two added sections §A4.15 and §1.20.

## Verified sound

- Declarations read: 24 of 24, every line of the file. Targets read: §§1.1, 1.6, 2.1, 2.2 (a)–(g),
  2.7, 2.8, 3.3–3.6, every line of the README, and the six units.
- Locators verified: 12 printed locators in 5 texts. EGA4-4: Proposition 21.4.9, p. 358 (EGA4-4
  line 14692), Corollaire 21.4.11, p. 360 (line 14771), Corollaire 21.4.13, p. 361 (line 14791), with
  the hypotheses of the unit (faithfully flat, quasi-compact or open, locally Noetherian, `Y` normal,
  integral fibres in codimension one). MilneADT: III Proposition 9.2, p. 295 (line 10583), which
  gives the finite index used; Proposition C.12, p. 323 (line 11568). Conrad06: Theorem 7.1 and
  Corollary 7.2 (lines 1079, 1090), Remark 9.9 and Theorem 9.10 (lines 1631, 1644). OAI26TCD:
  Definition 13.3 (line 3145), Lemma 13.7 (line 3226), Lemma 13.12 (line 3476). OAI26lib,
  FrobeniusPolynomials/Spec.lean: `arithPoly` (line 27), `Result` (line 29), `Available` (line 46),
  the inverse constant term times the reverse as §1.1 (a) says.
- Checks tested: 40 in the README and 21 in the units; every one with a numerical value was
  recomputed (the values are in the table of the adversarial pass) and the others were tested
  against the statement they stand under; none false, none vacuous
  beyond the identity-map Check of the unit for SchemeAndStackFoundations §3.9, which stands beside
  two that can fail.
- Sibling citations checked: the 34 rows above, each resolved at main or at the head named. I read
  the statement in full for the sections of ArithmeticGaloisRepresentations,
  AbelianSchemesAndArithmeticModuli, AlgebraicModuliForArithmeticGeometry,
  NeronModelsAndSemistableAbelianVarieties, NeronModelsAndHeights, AbelianVarietiesOverFiniteFields,
  WeightsInEtaleCohomology, ReductiveGroupsPartII, RelativeJacobiansAndIntegralCurveModels,
  HeightsRationalPointsAndObstructions, AbelianDualityAndLifting and
  DivisorClassesOnSurfacesOverFiniteFields §4.4; for the sections of SchemeAndStackFoundations,
  EtaleCohomologyFoundations, AdelicAlgebraicGroups, AdditivePolynomialsAndWoundUnipotentGroups and
  DivisorClassesOnSurfacesOverFiniteFields Parts II and III I confirmed the heading and the sentence
  used, and did not reread the whole section.
- Pinned declarations located at the pin this round (the statements of `AbelianVariety`,
  `TateModule.mapLinearMap` and `surjective_langMap` read, the others found by name in their files): `Polynomial.Splits.nextCoeff_eq_neg_sum_roots_of_monic`,
  `Matrix.charpoly_inv`, `Matrix.reverse_charpoly`, `Polynomial.coeff_zero_reverse`,
  `FiniteField.algEquivExtension`, `IsAdicComplete.henselianRing`, `AddCommGroup.fg_of_descent`,
  `AlgebraicGeometry.IsProper.eq_valuativeCriterion`, `TauCeti.TateModule` with `mapLinearMap`,
  `TauCeti.AlgebraicGeometry.AbelianVariety` (fields: group object, proper, geometrically integral),
  `TauCeti.GroupScheme.surjective_langMap`, `Scheme.Hom.pullback_genericFiberι_eq_one_iff`,
  `weilToLineBundleClassHom_surjective`, `LineBundleClass.eulerDegree`.
- Ownership: the downstream roadmaps the README names (TransferToTheTorus, FunctionFieldLeadingTerms
  and its parts, CrystalsAndSyntomicWindowsPartV) are packages on the board; the overlaps with
  DivisorClassesOnSurfacesOverFiniteFields §§4.3–4.5 and 10.4 are named under Scope and ownership.
  Ownership against the open pull requests was checked through the closest-roadmap lists only; none
  owns fitted polynomials, local polynomials or heights by all good models.
- Policy: no pull-request number, machine path, gap wording, `set_option`, `lemma` or record line
  in the README, the Lean file or the units; the change touches only the package's folder.
- Filed text: 34 sections compared; departures: none. The added targets §§1.6, 2.1, 2.7, 2.8 and
  3.6 stand beside the filed statements, which stay; the second half of the filed addition (5) (d) is
  carried as the citation of DivisorClassesOnSurfacesOverFiniteFields §4.4 (c)–(d), which states it;
  "acts on residues by the `m`-th power" is carried as "inverts the `m`-th power on residues", a
  rewording an earlier repair recorded; statuses T1, T2 and "proved in the collection's Lean
  development" are as filed (board issue 45399, §§1–5).

## Not verifiable

- The files of OAI26lib other than FrobeniusPolynomials/Spec.lean: the classes `LocalFactors`,
  `MWPackage`, `ProperHeights`, `WeakMW`, `LocalSetup`, their closed terms and the arguments those
  terms take were not in the texts I had, so the statuses "proved in the collection's Lean
  development" of §§2.2 (c), 2.2 (g), 3.4 (b) and 3.5 stand as filed.
- The last page of the proof of OAI26TCD Lemma 13.7 ("pp. 65–67"); its start is where the README
  says.
- Whether the pagination of Conrad06 in the journal agrees with the author's preprint; the README
  says it cites the preprint's.
- AbelianDualityAndLifting has no README beyond its design on the board; §§1.1 and 2.4 were read
  there.

## Source issues

- none

Source independence: 12 passages compared with 5 sources (the definitions of `arithPoly`, `Result` and `Available` against §1.1; EGA 21.4.9, 21.4.11 and 21.4.13 against the unit for §3.9; Milne III 9.2 and C.12 and Conrad 7.2 and 9.9 against the unit for §1.20; OAI26TCD Definition 13.3 and Lemma 13.12 against §§3.4 and 2.8), none shared beyond formulas; largest share OAI26lib, 17 of 29 locators; contents compared with OAI26TCD (the whole roadmap lies inside its §13, no section-to-layer map): independent; the folder listing of OAI26lib could not be read.

Research link: The headline targets are the local-factor and height inputs of the Birch–Swinnerton-Dyer formula over global function fields in OpenAI (2026, preprint and formal library); finite generation is Lang–Néron (Conrad 2006), the pairing by Néron models Milne (2006, III §9 and Appendix C). Rests on the README and on those texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): fitted polynomials, local polynomials and heights by good models are carried by the unrefereed OpenAI collection, which meets the tests of published mathematics, personal mathematics and fit. Field: arithmetic geometry. Refereed background, venues as the manifest records them: Conrad, Enseign. Math. 52 (2006); EGA IV₄, Publ. IHÉS 32 (1967).

## For the human reviewers

- Licence: `Suggested.lean` models `IsFittedToCounts`, `IsHeight`, `IsRegulator` and `absDeg` on the OpenAI library (github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD; Spec.lean read), which the manifest records as Apache-2.0.
- Not tested: the folder listing of OAI26lib, the source with the largest share of locators, was not available; the arrangement was compared with the manuscript OAI26TCD only.
- The pull request's author (CBirkbeck) matches no author of a cited source; every cited manuscript and library is OpenAI's.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b8c610363fd4300aa75b35c4a6a443284a6cf3eb", "job": "RT-NeronModelsAndHeightsPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
