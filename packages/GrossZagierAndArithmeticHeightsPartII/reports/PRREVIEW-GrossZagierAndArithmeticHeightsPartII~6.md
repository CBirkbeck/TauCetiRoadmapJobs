# Review of GrossZagierAndArithmeticHeightsPartII (pull request #6292 at 17bb72a)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 85 changed lines since `c50442c`. I checked every changed passage against BHKRY, LZ, ZZ, Liu11a, K and the cited supplier sections, and the mathematics checks out: the cycles of arbitrary subsets in §§0.2, 4.1, 5.1 and 7.1, the moduli cycle Z(T) and the narrower global/semi-global agreement in §10.1, the explicit ω in §12.1, the new §12.1a, the regularization in §12.4, the restated BHKRY divisor in §12.5(b) and the source corrections. The one blocking finding is that §12.5(b) rests on a supplier gap the change introduces, `gap:ramified-unitary-toroidal-compactification`, assigned to ShimuraCompactifications, which comes before PELModuliPartII in the merge order and so cannot state a compactification of PELModuliPartII's model. Two small corrections and one format note do not block, and nothing is left for a human to decide.

## R01 (P2) — §12.5(b) rests on a supplier gap introduced by this change, and the supplier it names cannot own it

The integral divisor formula of §12.5(b) is proved by reading the Fourier–Jacobi expansions of ψ(f) on the toroidal compactification of the wedge and Krämer models over O_F, including the primes dividing D. No roadmap states that compactification. The change supplies it only as the token `gap:ramified-unitary-toroidal-compactification`, which appears in four places: the route of §12.5(b) (line 1512), its *Needs:* line (line 1534), the Layer 12 Dependencies (line 1642) and the Scope (line 1944). Under the supplier contracts (line 2018) it adds a paragraph opening "What ShimuraCompactifications must provide". So anyone implementing §12.5(b) is blocked on a statement that nobody owns.

ShimuraCompactifications cannot take the statement as written. The contract concerns the global model of PELModuliPartII §7.10, its Krämer enhancement §7.4 and the singular locus of §7.8. ShimuraCompactifications is earlier than PELModuliPartII in the merge order and is already consumed by it: PELModuliPartII §7.6 needs ShimuraCompactifications §7.18, and its Layer 7 Dependencies cite §§7.3 and 7.5. A ShimuraCompactifications section that cited PELModuliPartII §§7.4–7.10 would therefore create a cycle.

The smallest repair is to state the compactification as a new section of PELModuliPartII, the owner of the wedge and Krämer models (on main and changed by this pull request). Put it at the end of its Layer 7, after §7.10; the next free id is §7.11.
- Its statement is the line-2018 paragraph.
- Its *Needs:* line is PELModuliPartII §§7.4, 7.8 and 7.10 and ShimuraCompactifications §§7.3, 7.5 and 7.15.
- It cites the BHKRY locators that paragraph already gives: Theorem 3.7.1 and Remark 3.7.2, pp. 55–57; §3.8, pp. 57–58.

Then cite PELModuliPartII §7.11 in place of the token at lines 1512, 1534, 1642 and 1944, list it under "From TauCetiRoadmap.PELModuliPartII", and delete the "must provide" paragraph. Alternatively, state the compactification in this roadmap as a section of Layer 12 placed before §12.5.

## C01 — Three statements the change adds carry no locator, although sources the README already cites state them

A reader cannot check these against a source as the text stands:

- **§4.1 (line 466).** The locus Y^∨(x) and the inclusions Y(x) ⊂ Y^∨(x) ⊂ Y(ϖx) are ZZ Definition 5.4 and Proposition 5.7(1), pp. 33–34. ZZ's Z(u) and Y(u) on N^[1]_n are the README's Y(x) and Y^∨(x).
- **§12.1 (line 1417).** The formula ω = (Lie A₀ ⊗ Lie A/P)^∨ on the Krämer model, and its restriction to the tautological bundle, are BHKRY §2.4 and Proposition 2.4.2, p. 23.
- **§12.1a (line 1440).** The class [Z(T, φ)]·c₁(ω^∨)^(r−t) is Kudla's special cycle in the form of Liu11a §3 ("Special cycles"), p. 872, where Z(x)_K = Z(V_x)_K·c₁(ℒ^∨_K)^(r − dim V_x).

Adding these three locators is enough.

## C02 — Untouched text: eight supplier gaps inherited from main remain

These eight tokens are in text this change does not touch: the Exact supplier contracts (lines 1982–2054) and the *Needs:* lines that cite them.
- `gap:ramified-hermitian-densities`
- `gap:nonaffine-formal-filtration-product`
- `gap:arithmetic-chow-star-products`
- `gap:jr-zhang-formulation-fl`
- `gap:jr-smooth-transfer-existence`
- `gap:jr-transfer-weil-compatibility`
- `gap:relative-fundamental-lemma`
- `gap:relative-finite-transfer`

The repair is the same as for R01, in a separate pull request. State each as a new section at the end of the supplier layer its contract names (GeometryOfNumbersAndQuadraticArithmetic §3.2's layer; SchemeKTheoryOperationsPartII §2.4's; ArakelovGeometryAndAbelianHeights §§1.8–1.10's; EndoscopicTransferAndUnitaryTraceComparison Layers 2 and 4), or state it here, and cite it.

## N01 — "Chern-completed" is not the literature's term

The term appears in the heading of §12.1a (line 1438), in the Scope and in the SchemeAndStackFoundations contract (line 1996). Kudla and Liu call these special cycles Z(x)_K. A heading such as "Special cycle classes in every codimension", or a sentence saying the name is this roadmap's own, would help a reader who searches the literature.

## Verified sound

| statement | instances tried | values computed (README side / source or computation) | result | change |
|---|---|---|---|---|
| §0.2 Z(Σ) of subsets; Check on isotropic span | n = 3 nonsplit V₃, Σ = F·e, h(e,e) = 0; n = 2 | Hermitian dim ≥ 3 over local F isotropic; span F·e not f.g.; k̄-point lattice Hom(Ē,X) f.g., so Z(Σ) = ∅; nonsplit V₂ anisotropic, so n ≥ 3 needed | holds | none |
| §4.1 Y^∨(x), chain Y ⊂ Y^∨ ⊂ Y(ϖx) | rank one, ker λ_X = X[ϖ]; val h(x,x) = 0 | Y^∨(x) = Y(ϖx); val h(ϖx,ϖx) = 0 + 2 = 2 ⇒ Int_Y = 1 (existing Check) while Y(x) = ∅; ZZ Prop 5.7(1) same chain | holds | locator (C01) |
| §§5.1, 7.1 N(Σ), Z(Σ); needs gain §0.2 | Σ = ∅, {0}, unbounded span | N(∅) = N^exo, Z(∅) = N_n; unbounded ⇒ ∅ by §0.2 argument | holds | none |
| §10.1 moduli cycle Z(T): entries in a⁻¹O_F | λ₀ with ker A₀[a], α ∈ a | λ₀⁻¹ = α⁻¹μ_α, so h ∈ ⋂ α⁻¹O_F = a⁻¹O_F; a = O_F₀ gives O_F | holds | none |
| §10.1 a = O_F₀ when F/F₀ ramified somewhere | F₀ = ℚ | LZ §11.2 (M6), p. 75: trivial a allowed, unique ξ; PELModuliPartII §6.6 same | holds | none |
| §10.1 Gram matrix vs A6.43 | ⟨x_j,x_i⟩ = x_j^†x_i | x_j^† = λ₀⁻¹x_j^∨λ ⇒ λ₀⁻¹x_j^∨λx_i = h(x_i,x_j) | holds | none |
| §10.1 Check Z(0_r), semidefinite T | x ≠ 0 | h(x,x) ∈ End⁰_{O_F}(A₀) = F, Rosati-fixed ⇒ F₀, totally positive; Gram 0 ⇒ x = 0 | holds | none |
| §10.1 Check nonsingular T of size n | char 0 | positive definite subspace of signature (n−1,1) has dim ≤ n−1 < n ⇒ generic fibre empty | holds | none |
| §10.1 narrowed agreement at inert primes | almost self-dual inert v | LZ §14.5, p. 86 asserts without proof; ZZ Rem 5.6 p. 33, Rem 11.5 p. 69: divisors need not be flat | supported | none |
| §10.1 Krämer vertical components | r = 1, s ∈ π₀(Sing) | BHKRY Thm 2.6.3: 2Z = Y + Σ_s #{x ∈ L_s : h = m}·Exc_s; Exc_s ⊂ Z((m)) if count > 0 | holds | none |
| §12.1 ω = (e₀Lie A₀ ⊗ ē₀Lie A)^∨ | ranks; n = 2, 3 | ranks 1, 1; e₀Lie A rank n−1 (≥ 2 for n ≥ 3); BHKRY §2.4 p. 23: ω⁻¹ = Lie A₀ ⊗ Lie A/F_A | holds | locator (C01) |
| §12.1a definition and Checks | r = 1; T = diag(ξ,0); a ∈ GL_r(F) | 𝒵((0),φ) = φ(0)c₁(ω^∨) = Z(0,φ); 𝒵(diag(ξ,0), φ₁⊗φ₂) = φ₂(0)Z(ξ,φ₁)c₁(ω^∨) = Z(ξ,φ₁)·Z(0,φ₂); Gram(x·a) = a^tTā; Liu11a p. 872 identical | holds | locator (C01) |
| §12.4 regularizability | constant term in u | m = −Q(x) leaves e^(4πvQ(x_z)); only x ⊥ z survive ⇒ c·v + O(e^(−δv)); fits §6.19a (α = 1); BHKRY Rem 6.1.1: conj(ω_L) = ρ_L, so ω_L = ρ_(L⁻) | holds | none |
| §12.5(b) divisor formula | restrict BHKRY Thm 5.3.3 to open model | −k·div δ + Σ_(r∣D) γ_r c_r(0) Σ_(p∣r) M_𝔭 = Σ_p (c̃(0,μ_p) − k)M_𝔭 by Prop 6.1.2 (r_μp = p) | matches | none |
| §12.5(b) route via Thm 5.3.4 + Thm 2.6.3 | halve ψ² divisor on Krämer | (Σc_mY(m) + 2Σ(c(0)(μ_p)−k)M_𝔭 + k·Exc)/2 with Y = 2Z − Σ_s #·Exc_s gives stated formula | matches | none |
| §12.5 Check: lattice 2Λ | m = 4, 5 | label in 2Λ̂ is 2y, h(y,y) = m/4 ∈ ℤ only if 4 ∣ m | holds | none |
| §12.5 Check: section is a choice | c = (2+√−3)/(2−√−3) | N(2+√−3) = 7; 2² = 4 ≡ −3 mod 7; abs value 1 at both embeddings; div c = M_𝔭 − M_𝔭̄ | holds | none |
| LZ Thm 10.4.3 correction | rank one, a = 0, 2 | LZ p. 68 prints "non-empty unless val(x) ≥ 2"; lengths a/2 = 0, 1 | correction right | none |
| LZ §§14.1/14.5 correction | p ∣ a split | §14.1 p. 85: a divisible by split primes; §11.2 (M6) p. 75: a prime to p | correction right | none |
| §13.3 (seeded; cites §10.1) | (G0)–(G5), (H1)–(H4) | K §10.2 pp. 77–79 lists exactly these conditions; H1 uses unit ideal | holds | none |
| Headlines (§§3.5, 4.5, 6.8, 8.7, 12.6b–12.7, 12.9, 13.8, 13.10, 14.5) | §12.9 input from §12.5 | relation Σ Ẑ_B = 0 over O_E[1/d] unchanged (diff only adds "ψ(f) chosen as in (b)"); §13.6 deĝ_T uses §10.4 local degrees, not the narrowed agreement | unaffected | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | PELModuliPartII §§1.1–1.5 | yes | yes | N_n, representability, ℰ̄, δ (§1.4), V_n and h (§1.5) |
| §0.2 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | Dieudonné crystal and Grothendieck–Messing: lifting locus closed |
| §0.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.20 | yes | yes | covariant M of rank the height, over §R07.2.10's classification: Hom over k̄ lies in a finite free W-module, so bounded |
| §4.1 | PELModuliPartII §§2.1–2.4 | yes | yes | ker λ ⊂ Y[ϖ] of order q² (§2.1); W_n split (§2.3); Z(x₀) and π₂ (§2.4) |
| §4.1 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | lifting criterion for x and for λ_X ∘ x into X^∨ |
| §5.1 | §0.2 | yes | yes | subset argument |
| §5.1 | PELModuliPartII §§3.3–3.7 | yes | yes | N^exo (§3.3), smooth of dim n−1 (§3.4), h with u⁻² (§3.6), components (§3.7) |
| §5.1 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | lifting criterion on N^exo |
| §7.1 | §0.2 | yes | yes | subset argument |
| §7.1 | PELModuliPartII §§5.1–5.3, 5.5, 5.7, 5.8 | yes | yes | Krämer filtration and space, parity classes, regularity, special Hom space |
| §7.1 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | lifting criterion on the Krämer space |
| §7.1 | GeometryOfNumbersAndQuadraticArithmetic 2.7.1 | yes (main) | yes | hermitian integral lattices; citation unchanged by the diff |
| §10.1 | PELModuli §§M1.3, M3.8 | yes (main) | yes | unitary O_F-abelian schemes; hermitian Hom space from a CM object |
| §10.1 | PELModuliPartII §6.6 | yes | yes | M₀^a, principal for a = O, nonempty when ramified |
| §10.1 | PELModuliPartII §§6.7, 7.2, 7.10 | yes | yes | §7.10: localization at ν prime to a is §7.2 |
| §10.1 | PELModuliPartII §§6.1, 7.1, 7.6 | yes | yes | PEL datum, canonical model, Kottwitz condition |
| §10.1 | PELModuliPartII §§7.4, 7.8 | yes | yes | Krämer filtration; isolated singularities, blow-up for n ≥ 3 |
| §10.1 | AbelianSchemesAndArithmeticModuli §A1.8 | yes | yes | Hom extends over Dedekind base |
| §10.1 | AbelianSchemesAndArithmeticModuli §A4.7 | yes | yes | Grothendieck–Messing for abelian schemes: lifting locus closed |
| §10.1 | AbelianSchemesAndArithmeticModuli §A6.14 | yes | yes | Rosati positivity |
| §10.1 | AbelianSchemesAndArithmeticModuli §A6.43 | yes (this pull request) | yes | ⟨x,y⟩ = x^†∘y |
| §12.1 | PELModuli §§M1.3, M3.4 | yes (main) | yes | unitary O_F-abelian schemes; complex uniformization for the fibre z |
| §12.1 | PELModuliPartII §§6.1, 6.6, 7.1, 7.4, 7.6, 7.10 | yes | yes | E ⊃ φ₀(F); Kottwitz; P filtration |
| §12.1 | MetaplecticAutomorphicForms §4.5 | yes (main) | yes | adelic Weil representation for the series |
| §12.1 | SchemeAndStackFoundations §5.3 | yes (main) | yes | c₁ of the line bundle ω |
| §12.1a | PELModuli §§M3.4, M3.8 | yes (main) | yes | complex points; hermitian Hom space |
| §12.1a | SchemeAndStackFoundations §§5.1–5.3 | yes (main) | yes | Chow, proper pushforward, c₁ |
| §12.4 | GrossZagierAndArithmeticHeights §6.19a | yes (this pull request) | yes | admits a₀ = c·v + b, b = O(v^(1−ε)) |
| §12.4 | GrossZagierAndArithmeticHeights §6.19b | yes (this pull request) | yes | signature (p,2), type ρ_(L⁻), p = 2n − 2 |
| §12.4 | QSeriesPartitionsAndMockModularForms §§8.3, 8.5, 8.6 | yes (main) | yes | H_k(Γ,ρ), Fourier parts and ξ_k, surjectivity of ξ_k |
| §12.4 | MetaplecticAutomorphicForms §4.5 | yes (main) | yes | adelic Weil representation |
| §12.4 | PELModuli §§M3.4, M6.1 | yes (main) | yes | complex points; level maps finite étale |
| §12.5 | GrossZagierAndArithmeticHeights §6.20a(e) | yes | yes | Borcherds products on (p,2), ρ_Λ⁻, Ψ² divisor |
| §12.5 | PELModuliPartII §§6.6, 7.1, 7.4, 7.6, 7.8, 7.10 | yes | yes | regular for E_ν = F_v₀ unramified |
| §12.5 | ShimuraCompactifications §§7.3, 7.5, 7.15 | yes | partly | toroidal model, properness, Fourier–Jacobi over Lan's base; primes dividing D not covered (R01) |
| §12.5 | gap:ramified-unitary-toroidal-compactification | no | no | R01 |
| §12.5 | ArakelovGeometryAndAbelianHeights §§1.8–1.9 | yes | yes | ĈH¹ with Green functions on regular flat X, not necessarily proper; ĉ₁ of metrized bundles |
| §12.5 | QSeriesPartitionsAndMockModularForms §8.6 | yes (main) | yes | ξ surjective; obstruction space for the criterion |
| §12.5 | PELModuli §M3.4 | yes (main) | yes | complex points |

- Source locators checked against the text: 28 (BHKRY 16, LZ 7, ZZ 3, K 1, Liu11a 1).
- Library declarations opened: none needed (no Lean change; `Suggested.lean` states no declaration).
- Cross-roadmap citations resolved in the *Needs:* lines of the changed sections: 55 sections (PELModuliPartII 29, AbelianSchemesAndArithmeticModuli 5, PELModuli 4, GrossZagierAndArithmeticHeights 3, ShimuraCompactifications 3, QSeriesPartitionsAndMockModularForms 3, SchemeAndStackFoundations 3, ArakelovGeometryAndAbelianHeights 2, FiniteFlatGroupsAndIntegralPadicHodgeTheory 1, GeometryOfNumbersAndQuadraticArithmetic 1, MetaplecticAutomorphicForms 1), one missing (R01).
- Dependency check: `depcheck: 26 roadmaps, 130 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- Elaboration of `Suggested.lean` (unchanged by the diff): exit 0, no warning.
- Files changed outside the pull request's own folders: none.
- Comparison with the README at the merge base: no layer or item removed, retitled or renumbered; §12.5(b) restated in place under its id.
- Overlap check: read PELModuliPartII, GrossZagierAndArithmeticHeights, ComplexMultiplicationAndExplicitReciprocityPartII and HermitianFormsAndLattices. Nothing is shared. PELModuliPartII owns the integral models and this roadmap cites them; GrossZagierAndArithmeticHeights owns §§6.19a–6.19b and 6.20a, which are cited here; no other roadmap defines unitary special cycle classes in higher codimension or ω on these models.

Source independence: 9 changed passages compared with 5 sources (changed passages only), none shared beyond formulas; largest share LZ, 69 of 307 locators; contents not compared (the diff adds, removes or reorders no layer).

Research link: §12.5(b) is BHKRY's (2020) integral Borcherds divisor theorem behind unitary Kudla modularity; §10.1's global cycles and their semi-global agreement follow Li–Zhang (2022, Kudla–Rapoport conjecture) and Z. Zhang (2025); §12.1a gives Liu's (2011) cycle classes for arithmetic theta lifting. Rests on the README's sources and the texts read.

## Not verifiable

- none (ZZ was read from the operator-held copy of arXiv 2112.11994v3; all other texts are in the sources cache)

## Source issues

- **Misprint** in LZ at proof of Theorem 10.4.3, p. 68: the source says Y(x) on N_1^1 is nonempty unless val(x) ≥ 2; it should be empty unless val(x) ≥ 2; affects nothing.
- **Gap** in LZ at §14.1, p. 85: the source identifies the base change of the global model at every place ν with the semi-global models while allowing the ideal a to contain split primes; §11.2 (M6) needs a prime to the residue characteristic; affects a stated result.
- **Gap** in LZ at §14.5, p. 86: the source asserts without proof that the global cycle above an inert prime is the semi-global moduli cycle; this needs flatness of the moduli divisors, which can fail at almost self-dual primes (ZZ Remark 5.6); affects a stated result.

## For the human reviewers

- none
