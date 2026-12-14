<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34373#issuecomment-7711822985 -->
Red team round 1 pass a (claude) of a815dee

Verdict: accepted

**Source independence:** 14 passages compared with 9 sources, none shared (the longest common run is the formula-bound phrase on the twist of G by the image of a cocycle in the definition of `H¹_sc`, about 11 words); largest share kaletha-rigid, 19 of 79 full-title citations (more in short form inside §§1.6–1.8); contents compared with kaletha-rigid: independent (only §§1.6, 1.7, 1.8 run parallel to its §3.1, §§3.2–3.3, §§3.4–4, an order forced by the *Needs* lines §1.7 → §1.6 and §1.8 → §1.7; relevance precedes packets here and follows them there; the other seven layers have no counterpart).

**Research link:** Layers 1, 4 and 5 are the vocabulary in which Kaletha (2016, 2018) states the refined local Langlands conjecture and Hansen–Kaletha–Weinstein (2022) the Kottwitz conjecture; Layer 7 is the parameter formalism of Arthur (2013) and Mok (2015) for the endoscopic classification. Rests on the README's sources, read at the locators above.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and two format notes, none blocking. No finding (P1 or P2)
survived verification: every Check was recomputed, every cross-roadmap citation was opened in the
supplier on main, every pinned declaration was opened at the pin, and the locators listed under
"Verified sound" were read in the texts.

## C01 — The identification of `S♮_φ` with `S_φ/(S_φ ∩ Ĝ_der)°` in §4.1 contradicts a remark on the page it cites, and the text does not say so

In the third bullet of §4.1 (README line 739) the README proves that the image in Ĝ of the identity
component of the fixed points of `Ad ∘ φ` on `Ĝ_sc` is `(S_φ ∩ Ĝ_der)°`. The definition (c) cites
Kaletha, *Rigid inner forms vs isocrystals*, §4, p. 13, and that page warns that, when `Z(G)` is
not connected, the quotient by the image of `[S_φ ∩ Ĝ_sc]°` is "slightly different" from the
quotient by `[S_φ ∩ Ĝ_der]°` (`kaletha-rigid-isocrystals` line 580–582). A reader who opens the
locator finds the source denying what the bullet asserts and cannot tell which is meant.

The README is right. Let A be the preimage of `S_φ ∩ Ĝ_der` in `Ĝ_sc`. The fixed points lie in A;
on `A°` each map `x ↦ x⁻¹·Ad(φ(w))(x)` is continuous into the finite kernel of `Ĝ_sc → Ĝ_der` and
trivial at 1, so `A°` is fixed; hence the identity component of the fixed points is `A°`, whose
image is connected and of finite index in `S_φ ∩ Ĝ_der`, that is `(S_φ ∩ Ĝ_der)°`. Instances:
`SL₂` with the Klein-four parameter (both identity components trivial); a regular parameter
through the torus of `PGL₂(ℂ)` (fixed points `T̂_sc`, image `T̂_ad = S_φ`); the order-two element
`diag(i, −i)` (centralizer `O₂` in `PGL₂(ℂ)`, both identity components `T̂_ad`).

Smallest change: one sentence in that bullet, in the manner of the sentence on Corollary 5.4 in
§1.8, saying that this departs from the remark on p. 13 of the cited paper, which calls the two
quotients different for disconnected `Z(G)`.

## C02 — "Compatible with relevance" in §3.2 is said of pairs `(ρ, N)`, for which relevance is not defined

The statement of §3.2 (README line 661) asks for a bijection "compatible with relevance", but §2.4
defines relevance for a homomorphism `H → ᴸG*` over `W_F` only, and a Weil–Deligne pair is not one.
An implementer cannot state the clause. The natural reading is true: call `(ρ, N)` relevant when
every parabolic of `ᴸG*` with a Levi subgroup M such that `ρ(W_F) ⊂ M` and `N ∈ Lie(M ∩ Ĝ)` is
relevant. If `φ(L_F) ⊂ M` then `ρ(w) = φ(w, d(w)) ∈ M` and `N = dφ(e) ∈ Lie M`; conversely, the
construction of Gross–Reeder's Proposition 2.2 inside M gives a `φ′` in M with the same `(ρ, N)`,
conjugate to φ by an element centralizing `(ρ, N)`, and relevance of a parabolic is invariant under
conjugation (§2.3). Smallest change: add that definition of relevance for `(ρ, N)` to the
statement.

## C03 — The Check "for `F = ℂ`, Γ is trivial and `W = u`" in §1.6 holds with both groups trivial, so it tests nothing as written

For `F = ℂ` the only finite Galois extension is `ℂ/ℂ`, and `u_{ℂ/ℂ,n} = μ_n/μ_n = 1` for every n,
so `u = 1` and `W = u = Γ = 1` (README line 387). The Check does not say this, and reads as if u
were a nontrivial group. A version that could fail: "for `F = ℂ`, `u = 1`, so
`H¹(u → W, Z → G) = H¹(Γ, G) = 1` for every `[Z → G]`: over `ℂ` there is no rigid inner twist
beyond the trivial one", which also agrees with `H²(Γ, u) = 0` in the statement.

## N01 — The page numbers given for Gross–Reeder are those of the authors' preprint, while the References entry names only the Duke article

Pages 6, 9, 10 and 14–15 (§§0.1, 3.1, 3.2, 4.1) are pages of the 71-page preprint on the first
author's page (`gross-reeder` lines 171, 287, 362); the Duke Math. J. article is paginated from 431. The
section, lemma and proposition numbers suffice, or the References entry can say which version the
pages belong to.

## N02 — Two adders of ReductiveGroups §9D.10

An open revision of ReductiveGroups adds a different unit under the id 9D.10 (unitary groups of
Hermitian spaces); this package adds "Inner twists over an arbitrary field" under the same id. The
second to merge renumbers its addition and its citations.

## Verified sound

Counts: 0 Lean declarations (the file declares nothing; its docstring names the three headlines
and what each lacks); 30 README targets and 2 supplier additions read in full; 29 Checks blocks
recomputed; 68 locators located in the texts (the statement or heading found on the stated page;
the passages behind the remarks above and the two additions read in full); 27 pinned Tau Ceti
declarations and 4 Mathlib names opened at the pins, and the three imported modules exist there;
every cross-roadmap citation (the 55 rows of the table below) opened in the supplier on main.

**Headline theorems.** (1) Weil–Deligne form, §3.2; (2) cohomology of u, §1.6; (3) essential
temperedness, §4.2. None is statable at the pins: neither the dual group Ĝ over `ℂ` with its Galois
action nor the system `u_{E/F,n}` exists in the pinned libraries (searched Mathlib and Tau Ceti
for `LanglandsDual`, `dualGroup` and an L-group carrier: none; the pin has `TauCeti.NormTorus.diagonalRootsOfUnity` for one level of
u only, as the docstring says). The `GLₙ` cases would be special cases standing in for the general
statements; the docstring names them and states nothing in their place. No padding: there is no
declaration.

**Dependency check** (output): `depcheck: 24 roadmaps, 108 edges, 0 problem(s)`. No UPWARD or CYCLE
line. ExceptionalThetaCorrespondencesForG2 and LocalLanglandsCorrespondenceForG2 stand later in the
merge order but are on main, and are cited for agreement Checks only.

**Ownership.** Searched main and the open heads for rigid, pure and extended pure inner twists,
Whittaker data, essential temperedness, Asai signs and inner twists over a general field. Inner
twists in characteristic 0 are EndoscopicTransferAndUnitaryTraceComparison §1.6 (cited as the
special case); discrete global parameters are ModularityAndLanglandsExtensions §3.8 and
EndoscopicTransferAndUnitaryTraceComparison §11.0e (recorded as agreement Checks in §7.2; §7.2 owns
the non-discrete `Ψ(G)`). GanGrossPrasadUnitaryGroups uses a signed Asai factorization that no
roadmap states, so the addition AL.4.1.3 duplicates nothing. The open pull requests that match
these words are multi-roadmap revisions of roadmaps on main, not new owners.

**Pinned declarations opened** (name and file agree with the README): `WeilGroup`,
`weilToAbsolute`, `weilDegree`, `weilDegree_eq_ofAdd_one_iff`, `ker_weilDegree`
(`WeilGroup/Basic.lean`); `weilArtinMap`, `weilDegreeAbelianization_weilArtinMap` (degree of
`Art(x)` is the normalized valuation, `WeilGroup/ArtinMap.lean`); `localWeilArtinEquiv`;
`WeilGroupReal`, `.j`, `.includeComplex`, `.normHom`, `WeilGroupComplex`; `IsBoundedParameter`
(compact closure of the range in `GLₙ(ℂ)`), `WeilGroupReal.logNormUnipotent`;
`WeilDeligneParameter` (field `conj_N : r w * N * r w⁻¹ = q ^ deg w • N`),
`LocalWeilDeligneParameter`, `WeilDeligneParameter.IsFrobeniusSemisimple` (elements of nonzero
degree act semisimply; with open kernel the degree-0 elements have finite order, so this is the
README's "every w"), `WeilDeligneParameter.special` (`r(w)eᵢ = ω^i eᵢ`, `N eᵢ = e_{i+1}`);
`SpecialLinear.coordinateHopfAlgebra`, `SpecialLinear.pointsMulEquiv`;
`HopfAlgebra.Point.jordanDecomposition`, `.isSemisimple_isUnipotent_unique`;
`PointTopology.instTopologicalSpaceWithConv`, `PointTopology.isTopologicalGroup`;
`NormTorus.diagonalRootsOfUnity`; `zHat`.

### Targets: instances and computed values

| statement | instances tried | values computed | result |
|---|---|---|---|
| 0.1 norm | `ℚ₂`, `ℚ₃`, `W_ℝ` at 2, j, 2j | `‖Fr‖ = q`; `deg Art(3) = 1`, `‖Art(3)‖ = 3 = |3|⁻¹`; `‖2‖ = 4`, `‖j‖ = |−1| = 1`, `‖2j‖ = 4`; uniform rule gives `|N(2)|⁻¹ = 1/4` | holds |
| 0.2 `ι_F`, WD group | `q = 3`; opposite `d` | `Ad(diag(√3, 1/√3)) e = 3e`; opposite gives `e/3` | holds |
| 0.3 `ᴸG` | `GLₙ`, `U(1)` of `ℂ/ℝ` | product; `j·z = z⁻¹`, not a product; kernel of `ᴸG_{K′} → ᴸG_K` is `Gal(K′/K)` | holds |
| 0.4 semisimple | split G, `GL₂` unipotent, `(1, w)` | `K = F` gives g semisimple; `[[1,1],[0,1]]` not; `(1, w)` of finite order in `ᴸG_K` | holds |
| 1.1 L-groups along twists | `GL₂`/`D^×`; `U(n)` vs `GLₙ`, `n = 1, 2` | same `Ψ₀`; `n = 1`: −1 on `X^*`; `n = 2`: `(a, b) ↦ (−b, −a)` nontrivial on X | holds |
| 1.2 pure inner twists | `GL₂`, `SL₂`, `PGL₂` p-adic; `U(1)/ℝ` | `H¹ = 1, 1, ℤ/2, ℤ/2`; automorphism `(f, g)` has `ψ(g) ∈ G′(F)` | holds |
| 1.3 extended pure | `GL₂` slope ½; `SL₂`; `G_m/ℚ₃`, `b = 1, 4` | `J_b = D^×`; `π₁(SL₂)_Γ = 0`; `g ∈ F_n` forces `N(gσ(g)⁻¹) = 1 ≠ 4ⁿ`; a non-decent basic `b` (unipotent in `GL₂(O_F)`, characteristic 0) admits no ψ, which the definition allows and the bijection with `B(G)_basic` survives (decent representatives) | holds |
| 1.4 `B(F, G)` archimedean | `G_m/ℝ`, `U(1)`, `GL₂/ℝ`, `F = ℂ` | `x(j)σ(x(j)) = |x(j)|² = (−1)^m` forces m even, one class each, `≅ ℤ`; `ν = 0` for `U(1)`; `J² = −I = ν(−1)`, `J_b(ℝ) = ℍˣ`; `X_*(Z(G)°)` | holds |
| 1.5 archimedean extended pure | `ℍˣ` | class of 1.4 | holds |
| 1.6 u | `H²(Γ, u_{E/F,n})` nonarchimedean and `ℝ`; `Z = μ₂`; `F = ℂ` | dual to `(ℤ/n[Γ_{E/F}]₀)^Γ ≅ ℤ/(n, [E:F])`; limit `ℤ̂`, resp. `ℤ/2`; `Hom(u, μ₂)^Γ = ℤ/2`; `u = 1` over `ℂ` | holds (C03) |
| 1.7 rigid inner twists | `SL₂` p-adic and real, `Z = μ₂`; `Z = 1`; `Z ⊂ Z′` | 2 classes p-adic; 3 over `ℝ` (1 + 2 over `SU(2)`); `H¹(Γ, G)`; injective because `z|_u` is central | holds |
| 1.8 duality | `SL₂` p-adic; `SU(2)`, `Z = 1`; `SL₂/ℝ`, `Z = μ₂`; `U(1)`; torus characterisation of `Ȳ_{+,tor}` | `π₀(Z(Ĝ̄)⁺) = μ₂`; `H¹_sc` a point, `H¹` two elements; 3 classes onto 2 characters; `Z⁺ = {±1}`; `N y = 0 ⇔ y` torsion mod `IY` | holds |
| 1.9 characters | `GL₂` slope ½; `PGL₂` | `κ = 1` (BunGAndNewtonStrata: κ is the sum of slopes); `Z(Ĝ)^Γ = μ₂` | holds |
| 2.1–2.2 parabolics of `ᴸG` | `GL₂`; `U(3)` | `B̂ × W_F`, `ᴸG`; `P̂_{α₁}` not `(1, γ)`-stable; surjectivity of `N_P(M°) → W_F` automatic | holds |
| 2.3–2.4 relevance | `D^×`, `GL₂`; quasi-split | only `ᴸG` relevant for `D^×`; torus parameter not relevant, irreducible one relevant; Galois-summed cocharacter keeps `⟨α, λ⟩` signs | holds |
| 3.1 L-parameters | `GL₁`; unipotent Frobenius; inertia | characters; excluded; finite image on `I_K` (no small subgroups) | holds |
| 3.2 WD form | `q = 3`, `n = 2`; principal `GLₙ`; geometric Frobenius | `Ad(ρ(Fr))E₁₂ = 3E₁₂`; weights `ω^{i−(n−1)/2}`, the twist of `special n`; `d(Fr_geom) = diag(q^{−1/2}, q^{1/2})`, Gross–Reeder's formula | holds (C02) |
| 3.3 general coefficients | `Λ = ℂ`, `ℚ_ℓ` | finite, resp. infinite, inertia image | holds |
| 4.1 component groups | Klein four in `PGL₂(ℂ)`; `GL₂` irreducible, `Z = μ₂`; `GL₄`, `ρ₁ ⊕ ρ₂`; `PGL₃` principal | `(ℤ/2)²`, `Q₈`; kernel `±(1, 1)`, `S⁺ = μ₂ × ℂˣ`; `S♮ ≅ ℂˣ` via `ab`; `μ₃`, `S̄ = 1` | holds (C01) |
| 4.2 temperedness | `GL₁`; `χ‖·‖^{±s}`; nonsplit torus; principal `GLₙ` | all essentially tempered; image `‖·‖^{2s}` unbounded in `PGL₂`; `a = φ⁻¹` works; polar part lifts through `Z(Ĝ)° → Ĝ/Ĝ_der` equivariantly, `Ĝ → Ĝ_ad × Ĝ/Ĝ_der` proper | holds |
| 5.1 Whittaker data | `SL₂` over p-adic (p odd), `ℝ`, `ℂ`; `GLₙ` | `Fˣ/Fˣ²` of order 4, 2, 1; one datum | holds |
| 5.2 assignments, packets | Klein four `SL₂`; `D^×` | 4 + 1; empty packets over torus parameters | holds |
| 5.3 enhancements | `GLₙ` types (a)–(d); Klein four | `Z(Ĝ) → S♮_φ` surjective (one-dimensional torus, finite kernel); `Q₈`: four characters and one 2-dimensional | holds |
| 6.1 Arthur parameters | principal `ψ` of `GLₙ` | `⊕ ‖·‖^{(n−1)/2−j}`, symmetric under `‖·‖ ↦ ‖·‖⁻¹` | holds |
| 6.2 `S_ψ`, standard embedding | `GLₙ`; split `SO₂` | trivial; χ and χ⁻¹ distinct in `Ĝ`-classes, one `O₂`-class | holds |
| 7.1 formal parameters | `N = 1`; `μ ⊞ μ^∨ ⊞ 1`; strings | quadratic, resp. `χχ^c = 1`; not elliptic; largest exponent e gives length `2e + 1` | holds |
| 7.2 `Ψ(G)` | `SO_{2n+1}`, `Sp_{2n}`, `SO₃`; `m = 1` unitary | `(+1)(−1)^{2n−1} = −1`; two orthogonal of multiplicity one fail; `det = 1`; `As⁺(χ) = L(χ|_{𝔸_F})`, `As⁻(χ) = L(χ|_{𝔸_F} ω)`; Mok's `η = (−1)^{N−1}κ` | holds |
| 7.3 localization | Hecke character; complementary series | `χ_v ∘ Art⁻¹`; `‖·‖^{±β}` unbounded | holds |
| addition 9D.10 | cocycle law; composite; `SL_p`; torus; `U(n)` | `c(στ) = c(σ)σ(c(τ))`; `c_{η∘ψ} = ψ⁻¹(c_η)·c_ψ`; `λ^p t = 1` impossible for `t ∉ F^p`; kernel of `H¹(G*_ad) → H¹(Aut)` is the image of `Out(G*)(F)`, trivial when `Aut(F) → Out(F)` is onto | holds |
| addition AL.4.1.3 | inert `m = 1, 2`; split; twist by χ | block `[[0, ±α_i], [±α_j, 0]]` gives `1 − α_iα_jX²`; product `= ∏_{i,j}(1 − α_iα_jX²)⁻¹`; split factor squared on both sides; `χ_w(ϖ_v) = −1` inert, `χ_wχ_w̄(ϖ_v) = 1` split; `|α_iX| < 1` on `Re s ≥ 1`; pole orders add to one | holds |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ClassFieldTheory Layer 9 | yes | yes | local Weil group |
| 0.3 | ReductiveGroupsPartII §RG2.5.1 (*langlands-dual-group*, *galois-action-on-dual-group*) | yes | yes | open kernel, finite image; `galoisActionOnPoints_finite` named there |
| 0.3 | ReductiveGroupsPartII §RG2.5.2 (*l-group*) | yes | yes | `WeilLGroup`, finite quotient map |
| 0.4 | ReductiveGroups §4.1 | yes | yes | Jordan decomposition |
| 1.1 | ReductiveGroups §9D.10 | addition | yes | unit read in `additions/` |
| 1.1 | ReductiveGroups §7.2 | yes | yes | absolute root datum with Galois action |
| 1.1 | ReductiveGroupsPartII §RG2.5.1 (*dual-based-root-datum*), §RG2.5.2 (*l-group-change-of-pinning*) | yes | yes | |
| 1.2 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | yes | yes | profinite Γ on discrete groups, any characteristic; twisting bijection |
| 1.2 | ReductiveGroups §9D.10 | addition | yes | torsor classes identified with Galois cocycles |
| 1.3 | BunGAndNewtonStrata §§0.6, 1.11, 1.12, 1.13, 1.18, 1.44 | yes | yes | arithmetic Frobenius; κ sum of slopes; `J_b`; connected-centre surjectivity |
| 1.3 | ReductiveGroupsPartII §RG2.1.1 (*steinberg-quasi-split*) | yes | yes | henselian with algebraically closed residue field, reductive in every characteristic: covers `F^nr` |
| 1.4 | EndoscopicTransferAndUnitaryTraceComparison §§1.1, 1.2 | yes | yes | archimedean local case included |
| 1.4 | ReductiveGroupsPartII §RG2.1.5; ReductiveGroups §4.3 | yes | yes | `π₁(G) = X_*(T)/Q^∨` |
| 1.6 | ArithmeticGaloisDuality §§R02.1.2, R02.1.5, R02.4.2 | yes | yes | Tate's inverse limit; Schreier classification and automorphisms; real and complex local terms |
| 1.6 | ClassFieldTheory Layers 5 and 8 | yes | yes | Kummer isomorphism, local duality; local existence |
| 1.6 | ProfiniteCohomology Layer 7 | yes | yes | Shapiro |
| 1.6 | ReductiveGroups §9D.1 | yes | yes | multiplicative type |
| 1.7 | EndoscopicTransferAndUnitaryTraceComparison §§1.1, 1.9, 1.11 | yes | yes | fundamental torus surjectivity in 1.9(b) |
| 1.7 | ReductiveGroups §9D.10 | addition | yes | |
| 1.8 | EndoscopicTransferAndUnitaryTraceComparison §§1.2, 1.9, 1.11 | yes | yes | real image and fibre of `α_G` stated in 1.11 |
| 1.8 | ArithmeticGaloisDuality §R02.1.5 | yes | yes | unbalanced products |
| 1.8 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*, *dual-isogenies-and-products*) | yes | yes | dual isogeny `Ĝ̄ → Ĝ` |
| 1.9 | BunGAndNewtonStrata §§1.11, 1.18 | yes | yes | |
| 1.9 | EndoscopicTransferAndUnitaryTraceComparison §1.11; ReductiveGroupsPartII §RG2.5.2; ReductiveGroups §9D.1 | yes | yes | `X^*(Z(Ĝ)^I) = π₁(G)_I` |
| 2.1 | ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*); ReductiveGroups §7.3 | yes | yes | `LLevi = M̂(R) ⋊ Γ_K` |
| 2.2 | FlagVarieties §§3.1, 3.2 | yes | yes | type, uniqueness, pointwise self-normalization; FlagVarieties' own inherited gaps lie under these |
| 2.2 | ReductiveGroups §7.3; ReductiveGroupsPartII §RG2.5.1 | yes | yes | |
| 2.3 | FlagVarieties §§2.2, 3.1 | yes | yes | |
| 2.3 | ReductiveGroups §§7.1, 7.2, 7.3 | yes | yes | dynamic parabolics compared with `IsParabolic` in 7.3 |
| 2.3 | ModularCurves §0.5 | yes | yes | closed subschemes along affine flat surjective maps |
| 3.1, 3.3 | LanglandsParameterStacks §0.1 | yes | yes | section equivalence |
| 3.3 | ReductiveGroupsPartII §RG2.5.2 (*l-group*, Galois and Weil forms) | yes | yes | `^LG(R) = Ĝ(R) ⋊ Γ` for every commutative coefficient ring R, with `Γ = Γ_K` (`LGroup`) and the pull-back along `W → Γ_K` (`WeilLGroup`); coefficient maps `mapCoeff` lie over Γ |
| 3.2 | NilpotentOrbits Layer 2 | yes | yes | Jacobson–Morozov, conjugacy of triples |
| 3.2 (Check) | LanglandsParameterStacks §1.13 | yes | yes | `q^{−deg}` for the geometric degree |
| 3.3 (Check) | LanglandsParameterStacks §0.2 | yes | yes | finitely generated `ℤ_ℓ`-submodule condition |
| 3.1, 3.2, 4.1, 4.2, 5.3 (Checks) | ExceptionalThetaCorrespondencesForG2 §§0.7, 0.8 | yes | yes | `r_LP` with `|w| = q^{−deg w}` equals `φ(w, d(w))` |
| 4.1 | ReductiveGroups §§3.1, 3.3, 3.5 | yes | yes | |
| 4.1 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | |
| 4.1, 5.3 (Checks) | ModularityAndLanglandsExtensions §3.13 | yes | yes | `S_ϱ = π₀(Cent/Z(Ĝ°)^Γ)` |
| 4.2 | ReductiveGroupsPartII §RG2.5.2; ReductiveGroups §4.3 | yes | yes | |
| 5.1 | SmoothRepresentationsOfLocalGroups SR.2.3 (*whittaker-functionals*) | yes | yes | |
| 5.1 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes | `HasWhittakerModel` on the globalizations of §2.7 |
| 5.1 | ReductiveGroupsPartII §RG2.1.2 | yes | yes | relative root groups |
| 5.2 | SmoothRepresentationsOfLocalGroups SR.0.4; AutomorphicFormsOnReductiveGroups §2.4 | yes | yes | `IrrAdmissible` |
| 6.2 | ReductiveGroups §9B.6 | yes | yes | orthogonal groups |
| 7.1 | AutomorphicFormsOnReductiveGroups §§3.2, 4.2 | yes | yes | |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.R.4, §AL.3.7.2 | yes | yes | constituents recovered with norm twists |
| 7.2 | ModularityAndLanglandsExtensions §3.4 (and §3.8 in a Check) | yes | yes | exactly one of `∧²`, `Sym²` has the pole |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | addition | yes | unit read in `additions/` |
| 7.2 (Check), 7.3 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, 11.0g–11.0h | yes | yes | |
| 7.3 | SmoothRepresentationsOfLocalGroups SR.5.2 (*classical-llc-normalization*) | yes | yes | uniformizer to arithmetic Frobenius; `WD(ρ^∨) ≅ WD(ρ)^∨` |
| 7.3 | AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | `recGL` commutes with contragredients |
| addition 9D.10 | ReductiveGroups §§9D.3–9D.5, 9D.8, Layer 7 | yes | yes | |
| addition 9D.10 | SchemeAndStackFoundations §§1.13–1.16; ModularCurves §0.5 | yes | yes | already suppliers of §9D.8: no new edge |
| addition AL.4.1.3 | AL.4.1.1, AL.4.1.2, AL.3.3.8, AL.3.6.1, AL.3.6.3 | yes | yes | bound `q^{−1/2} < |α| < q^{1/2}` |
| addition AL.4.1.3 | ReductiveGroupsPartII RG2.5.2 | yes | yes | already a supplier of AL.4.1.1: no new edge |

**The additions.** 9D.10 goes after §9D.9, the last unit of Layer 9D before its Examples and
Dependencies, as a `###` heading like §9D.9; AL.4.1.3 goes after `#### AL.4.1.2`, the last unit of
the group AL.4.1, in that group's form (statement, hypotheses, Checks, source line, needs line).
Both are stated in the supplier's generality; neither carries a record line or a gap. AL.4.1.3
cites Flicker and Mok with the locators the README gives. Its part (ii) is a target taken from the
literature (Langlands–Shahidi for the Siegel parabolic of the quasi-split unitary group), not
derived from the needs line, and the unit says so.

**Locators checked** (all agree): Kaletha 2016: (1.1) p. 1, (1.2) p. 3, (3.2), (3.3) p. 10,
Theorem 3.1 pp. 10–11, §3.2 p. 12, (3.5), Fact 3.4, Propositions 3.5, 3.6 pp. 13–14, Corollary 3.8
and the remark after it p. 15, §3.4 pp. 15–16, §4.1 pp. 16–18, Fact 4.1, Lemma 4.2 p. 17,
Theorem 4.8 p. 24, Lemmas 4.9–4.10 pp. 25–26, Theorem 4.11 p. 26, Fact 5.1 p. 28, Proposition 5.3
p. 33, Corollary 5.4 p. 34, (5.7) and §5.4 p. 41, the `SL₂` remark p. 43, §5.5 p. 44, §5.6
pp. 45–46. Kaletha 2018: §3.1 p. 5, §4 pp. 12–13. Kottwitz: (1.3) p. 2, §1.3.3 p. 3, §§2.3–2.7
pp. 8–9, §10.2 p. 46, Definition 10.2 p. 48, Proposition 10.4 pp. 50–51, §11.5 p. 53, §13.4 p. 66.
Haines: §4 p. 9 (norm `q^{val}`, `val` of a geometric Frobenius −1; relevance through Levi
subgroups), Conjecture 4.0.1 p. 9, Remark 4.0.2 p. 10. Gross–Reeder: §2 (`|Fr| = q⁻¹` for geometric
Fr), Lemma 2.1, Proposition 2.2, §3.2 (anisotropic central torus). Gan–Gross–Prasad: §§3–4
pp. 7–14, §8 p. 26, §9 pp. 30–31, §10 p. 32. Mok: (2.1.6) p. 8, (2.1.9) p. 9, §2.2 p. 10, §2.3
pp. 15–19, (2.3.6) p. 18, Definitions 2.4.3, 2.4.5 pp. 23–24, (2.5.9) p. 35, Theorem 2.5.4(a)
p. 36. Flicker: the paragraph after the Theorem, p. 297. Hansen–Kaletha–Weinstein: §2.1 p. 9, §2.2
p. 9, §2.3 p. 12. Fargues–Scholze: Definition VIII.1.1 p. 278. Dillery: §3, §7.1. Arthur's outline:
§1 p. 3 (bounded parameters).

**Policy.** No `set_option`, no `lemma`, no `gap:` or "must provide", no pull-request number, no
machine path, no process narrative in the README, the Lean file or the additions. The pull request
changes only the package folder (README, Suggested.lean, additions, manifest, metadata, reports).

Source independence: 14 passages compared with 9 sources, none shared (the longest common run is
the formula-bound phrase on the twist of G by the image of a cocycle in the definition of `H¹_sc`,
about 11 words); largest share kaletha-rigid, 19 of 79 full-title citations (more in short form
inside §§1.6–1.8); contents compared with kaletha-rigid: independent (only §§1.6, 1.7, 1.8 run
parallel to its §3.1, §§3.2–3.3, §§3.4–4, an order forced by the *Needs* lines §1.7 → §1.6 and
§1.8 → §1.7; relevance precedes packets here and follows them there; the other seven layers have no
counterpart).

Research link: Layers 1, 4 and 5 are the vocabulary in which Kaletha (2016, 2018) states the
refined local Langlands conjecture and Hansen–Kaletha–Weinstein (2022) the Kottwitz conjecture;
Layer 7 is the parameter formalism of Arthur (2013) and Mok (2015) for the endoscopic
classification. Rests on the README's sources, read at the locators above.

## Not verifiable

- Borel, *Automorphic L-functions*, §§3, 8, 8.2, 10: the citation is waived and no text is held.
  Haines §4 p. 9 confirms the form of the relevance condition (image in a Levi subgroup of a
  parabolic) that §2.4 attributes to Borel §8.2.
- Arthur, *The endoscopic classification*, §1.4 of the monograph (§§7.1, 7.2): cited by locator
  alone; only the author's outline was read.
- Arthur, *Unipotent automorphic representations*, the printed pages 24–26 and 37–38: the
  extraction shows no printed page numbers; §4 and §6 are where the README says, and the sentence
  that no relevance condition is imposed is in §4.
- Elaboration: no Lean was run. The file has no declaration, only three imports and a docstring.

## Source issues

- **Error** in kaletha-rigid at Corollary 5.4, p. 34: the source says the left kernel of the pairing on `H¹(u → W, Z → G)` is trivial for every local field; it should be trivial on `H¹_sc` only, the left kernel on `H¹` being the image of `H¹(F, G_sc)` (two classes for `SU(2)` over `ℝ`); affects a stated result.
- **Error** in kaletha-rigid-isocrystals at §4, p. 13: the source says the quotient of `S_φ` by the image of `[S_φ ∩ Ĝ_sc]°` differs from `S_φ/[S_φ ∩ Ĝ_der]°` when `Z(G)` is disconnected; it should say the two coincide, the image being `(S_φ ∩ Ĝ_der)°`; affects nothing.

## For the human reviewers

- Licence: `gross-reeder` was read as the preprint on the first author's page, while the README cites the Duke article; the page numbers are the preprint's (N01).
- Not tested: §1.4 of Arthur's monograph and Borel's Corvallis article are cited without text (uncertified and waived); the wording of §§2.1–2.4, 7.1 and 7.2 was not compared with them.
- Scope: the roadmap proves no correspondence; its targets are definitions with basic theorems, and its three headline statements are §§1.6, 3.2 and 4.2. Whether a dictionary of this kind is a roadmap is for the humans.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a815dee9516527e8739216fac1ec71149bcca6cb", "job": "RT-LanglandsParametersAndPacketsDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
