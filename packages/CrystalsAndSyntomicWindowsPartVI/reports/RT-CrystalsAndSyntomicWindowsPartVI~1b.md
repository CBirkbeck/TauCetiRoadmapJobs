<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48297#issuecomment-8148328047 -->
Red team round 1 pass b (claude) of 7d26471

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (OAI26lib in three files, OAI26TCD, Stacks), none shared; largest share OAI26lib, 8 of 16 locators (one for each section); contents compared with OAI26lib's folder listing: independent (Layer 0 has no counterpart there; the order 1.1, 2.2–2.4, 3.5–3.7 is forced by the needs lines of 2.3, 2.4, 3.5, 3.6 and 3.7).

**Research link:** 3.7 is the step that the formal proof of the Birch and Swinnerton-Dyer formula over function fields (OpenAI, 2026) uses in place of the syntomic comparison of Kato and Trihan (2003), for the rank and leading-coefficient formulas when one primary part of Ш is finite; rests on README 3.7 and OAI26lib, SyntomicCohomology/Comparison.lean, line 17.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (repository read at commit 25d68c0, not refereed). Field: arithmetic geometry. The added general forms 0.8(c), 2.2(h) are proved in the text from Mathlib. Kato–Trihan, Invent. Math. 153 (2003), is background, not read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections and two format notes, none blocking. Every statement of
Layers 0–3 was recomputed on instances (table below), every `*Needs:*` citation was opened at its
supplier, every pinned declaration named in the README and in `Suggested.lean` was found at the pins,
and the seven filed sections were compared with the README one by one.

## C01 — The Layer 2 example for the zero group displays a sequence all of whose terms are zero

A reader of the second example under Layer 2 (line 849) takes it as an instance in which the square
complex `0 → M̄ → M̄ ⊕ M̄ → M̄ → 0` of a probe is exact with `M̄ ≠ 0`. For the zero group the
relative dimension is `0`, so the index set of the model is empty (CrystalsAndSyntomicWindowsPartIV
§2.3(c): `Idx_m = {1, …, n} ⊔ {1, …, n}`; the Check "The zero group" of 3.7 says "`A = 0` (so
`I = ∅`)"), hence `M̄ = (T/pⁿ)^∅ = 0` and the sequence is `0 → 0 → 0 → 0`. The sentence is true and
says nothing. The instance with content is the one the third Check of 2.4 already uses: a probe with
`A(X.r) = 0` and `I ≠ ∅`, where `Q̄ = M̄` and exactness of `0 → M̄ → M̄ ⊕ M̄ → M̄ → 0` is the
statement. Either write the example for "`A(X.r) = 0`" or add "all of whose terms are `0`, since
`I = ∅`".

## C02 — The route of 2.2(e)(ii) uses a statement about strict local rings that the cited section states for stalks of direct images

The route (lines 621–627) takes from SchemeAndStackFoundations Layer 2 (its section on étale direct
images along integral morphisms, `finite_pushforward_stalk`) that, for the closed immersion
`Spec S → Spec T`, the strict local ring of `S` at `x` is the tensor product over `T` of the strict
local ring of `T` at `y` with `S`. That section states the stalk of `f_*F` as the product of the
stalks of `F` over the geometric lifts; the ring identity is its case `F = O`, read with the fact that
`f_*O` is the étale sheaf of the quasi-coherent module `S` (sections `O(U) ⊗_T S` on an affine étale
`U`), whose stalk at `y` is `O^sh_(T,y) ⊗_T S`. I checked the derivation: one lift, so the product
has one factor, and the two descriptions of the stalk give the identity. An implementer who opens
the supplier finds no ring statement and has to supply these two lines. Adding the clause "applied to
the structure sheaf, whose direct image is the sheaf of the quasi-coherent module `S`" makes the step
visible. Nothing depends on it for the headline: 2.2(h) gives (e)(ii) by a route that does not use
integral base change, as the README says.

## N01 — The letter `c` in 3.6(b)(v) is the map `GW → G_c`, which the Conventions do not list among its meanings

In "`ι_v(c(P_ik))`" (line 1032, and in the route at line 1085) `c` carries an element of `GW` into
`G_c`. The Conventions give `c` for the base-change maps `G → Gᵍ` and `Lᵥ → Lᵍᵥ`, and "Local letters"
adds only the package. One clause in the Conventions (or "the map `GW → G_c` of
CrystalsAndSyntomicWindows §1.1(h)" at its first use) would settle it.

## N02 — "beside §RG2.3.7" in the supplier contract for ReductiveGroupsPartII

The contract (line 1538) places the section on Lang's theorem over a strictly henselian ring "beside
§RG2.3.7". CrystalsAndSyntomicWindowsPartII plans it at the end of Layer RG2.3, after §RG2.3.10, and
compares it with §RG2.3.7. "at the end of the layer; it contains §RG2.3.7(a) as a case" would say
where a reader finds it.

## Adversarial pass: statements, instances and values

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.8(a) fibre, sign of `δ` (`fibreδ`) | `f : 0 → ℤ[0]` | fibre is `ℤ` in degree 1; `δ(1)` = class of `(0, −1)` = `−1`; pin: `inr b = (0, −b)` (`relativeCoordinates_inr_v`), `δ[x] = [x ≫ inr]` (`liftCycles_homologyπ_shiftMap_triangle_mor₃`) | agrees | none |
| 0.8(a) `∂∘δ = −δ∘∂_Y` | general element chase | `d(0, −b) = (0, db)`, so `∂(δc) = [(0, e)]`; `δ(∂c) = [(0, −e)]` | holds | none |
| 0.8(a) `fibre(u ⫽ n) ≅ (fibre u) ⫽ n` | general | left `d = (dx, nx − dx′, ux − dy, ux′ − ny + dy′)`; right `d = (dx, ux − dy, nx − dx′, ny − ux′ + dy″)`; under `y″ = −y′` both fourth components are `ny − ux′ − dy′` | chain isomorphism | none |
| 0.8(b) `Frame.cup_comp_δ` | sign count | `∂` commutes with `H(res)`, `H(hs ⫽ n)⁻¹`, `H(π)` (maps of short exact sequences); anticommutes with the two fibre `δ`; `(−1)² = 1`; with `δ′ = −δ` the count is unchanged | no sign | none |
| 0.8(c) `Frame.good_iff` | `Y ⫽ n` for `Y = ℤ[0]`, `n = 2`; `Y = ℚ[0]` | `H⁰ = 0`, `H¹ = ℤ/2 ≠ 0`; for `ℚ` both `0` | iff holds on both | none |
| 0.8(d) two out of three | class of objects with all `n·id` invertible | closed under kernels, cokernels (inverse of `n` commutes with maps) and extensions (five lemma) | all three cases | none |
| 0.8(e) `pointFrame_good_iff` | `(ℤ, ℤ, id, id)`; `(ℚ, ℚ, id, id)`; `(ℚ, ℚ, r = 0, id)`; `(ℤ/ℓ, ℤ/ℓ, id, id)` | fibre `hs` is `A → B → B` with `r`, `−(id − φ)`; cohomology `(0, 0, ℤ)`: not good; `(0, 0, ℚ)`: good; `(ℚ, ℚ, ℚ)`: good; `(0, 0, ℤ/ℓ)`: `ℓ = 0` on it, not good | the four Checks are right | none |
| 0.8(f)(i) `fibre_matches_of_shortExact` | general | `(x, y) ↦ (ix, (y, 0))` is a chain map because `j∘i = 0`; cokernel has differential `(q̄, z) ↦ (dq̄, jq − dz)`, the fibre of `id_Z`, acyclic | holds | none |
| 0.8(f)(ii) `fibre_matches_shift` | all degrees | `H¹(fib) = ker H¹(α) = ker d⁰`; `H² = H¹(Z)/im H¹(α) = ker d¹/im d⁰`; `H³ = H²(Z) = coker H¹(γ) = N²/im d¹`; `Hⁱ(fib) = 0` for `i ∉ {1, 2, 3}`, as is `H^(i−1)(N)` | shift by one | none |
| 1.1(d) point frame, sufficient form | route recomputed | `W ⫽ n`: `x ↦ ((id − φ)x, nx)`, `(y, x) ↦ ny − (id − φ)x`; `H⁰`: `n`-torsion of `ker(id − φ) ≅ A`; `H¹` injective and onto as written; `H² = B/(nB + (id − φ)B) = 0` | holds | none |
| 1.1(j) low degrees | `S = T`, `d = id` | hypotheses force `left` onto and `loc` bijective; sequence `0 → 0 → X → Q → 0 → 0` | exact | none |
| 1.1(j) boundary | `0 → ℤ`, `id_ℤ`, `ℤ → 0` | `y = z = 1`; `∂b = [(0, 1)]`; `δz = [(0, −1)]` | `−∂b = δz` | none |
| 1.1(j) cospans | general | `right∘H⁰(d)(u, e) = q(res u) = loc u`; `(0, e)` with `H⁰(inc) e = 0` gives `e = 0` | hypotheses hold | none |
| 2.2(b) `δσ = pσδ` | `G_c`, `Tⁱ`; `d/dT` on `ℤ_p[T]` | `δ(σ Tⁱ) = pi·T^(pi) = pσ(δ Tⁱ)`; with `d/dT`: `pT^(p−1)` against `p` | Euler normalisation needed | none |
| 2.2(b) route | the two maps into `T[ε]/ε²` | both multiplicative (`σ(xy) + εp(σx·σδy + σy·σδx)`); reductions both `x ↦ ρ(x)^p`; at `sτ` both `(sτ)^p + εp(sτ)^p`; uniqueness is the *Lifting* paragraph of CrystalsAndSyntomicWindowsPartII §1.2 with target the dual numbers of a complete ring | holds | none |
| 2.2(d) existence | `δ` from the lift into `T[ε]` | first component is a lift of `ρ` fixing `sτ`, so the identity; second is a derivation with `δ(sτ) = sτ`, `ρδ = δ_S ρ` | holds | none |
| 2.2(f) local lifts | `Σ pⁿ[ζ_n]` with `ζ_n` generating `𝔽_(p^(n!))` | returning elements of `W` are not `p`-adically closed; the supplier's `L_c` is the ring of elements periodic modulo every `pⁿ` (§1.1(g), (i)), which is complete | `L_c` is an Euler lift | none |
| 2.2(h) `EulerLift.exists_indEtale` | `S = 0`; strict henselisation of `k[T, T⁻¹]` at `T = 1` | `S = 0`: `B = 0`, `T = 0` works; second: local domain of dimension 1 is not Jacobson, so not étale over `Gᵍ`; `p`-regularity of the completion: `p x̃_m ∈ p^m T∞` gives `x_(m−1) = 0` | holds; Check right | none |
| 2.3(a) `liftP` | split `Q = M ⊕ A` | `liftP_n(a) = (0, pⁿa)`; reduction of `liftP_(n+1)(a)` is `p·liftP_n(a)` | as stated | none |
| 2.3(c), (d)(1), (2) | laws (L4)–(L7) | `∇(Dx) − ∇(Pσx) = ∇(Dx) − Vσ∇(Dx)` gives (L7); `ν(bot x) = νx − P₁((νx)^(p)_Lie, 0) = ψ(νx)`; `ν(Dv) = 0` when `νv` vanishes on `I_vec` | consistent | none |
| 2.4(d) passing to `pⁿ` | `F = 0`, `G = ℤ`, `H = ℤ/p`, `n = 2`; `n = 0, 1` | hypothesis holds, `p²z = g(p)` with no `w`; induction step recomputed: `p^(n+1)w = y − f(x₁ + px₂)` | `p` injective on `H` needed | none |
| 2.4(e) resolution | `n = 0`; `A(X.r) = 0` | `0 → A → A → 0 → 0 → 0`; `0 → 0 → M̄ → M̄² → M̄ → 0` | exact given (a)–(c) | C01 |
| 3.5 Checks | `Γ(U, ℤ) ⊕ ℤ`; constant presheaf on `Spec 𝔽_p` | `(0, 1)` has zero germs; `Spec(𝔽_p × 𝔽_p)`: sheaf `(ℤ/p)²`, presheaf `ℤ/p`; `H¹(𝔽_p, ℤ/p) = ℤ/p` | Checks right | none |
| 3.6(b)(i) | `j = 0`, `n > 0`, `g = 1`; `j > 0` | `(1, (ι_0 1, ι_∞ 1))` is a nonzero class in `H⁰`; for `j > 0`, `g_m = 0` for `m < j` and for `m > −j` gives `g = 0` | `j > 0` needed and sufficient | none |
| 3.6(b)(iii) window | kernel of `read_j`; `j = 1`, `n = 1`; `j = 0` | `g_k` from `y_0` for `k < 0`, from `y_∞` for `k ≥ 0`; the four ranges of coefficients vanish; `j = 0`: both sides `0` | unique isomorphism | none |
| 3.6(b)(v) rule | `p = 2`, `n = 1`, `j = 2`, `P = −T`, `D = 0` | rule: `(a_W x(−1), 0, a_W x(0))`; direct: exponents `−1, 1, 3` of `T·σ(y_0)`, same projection; `φ_W` in place of `a_W` differs off `𝔽_4`; order of `e·σ(t)` is `≥ (p − 1)j ≥ j` | agrees with CrystalsAndSyntomicWindows §1.1(k)(iii) | none |
| 3.6(d) WinCmp | `I = ∅` | square's complex `0`; WinCmp iff `X` acyclic | as stated | none |
| 3.7(c) exactness | deep parts | `ins̄` field and 2.3(a) give (i); `bot̄` bijective on tails gives (ii); `bot̄ θ̄ q = ∇̄ y = bot̄ b` gives `θ̄ q = b` in (iii) | holds given 2.4, 3.5(d) | none |
| 3.7(e)–(g) comparison | `a = 0, b = 1`; `a = b = 0`; `A = 0` | `C = 4`: `j ≥ 4`, `⌊j/2⌋ ≥ 2 ≥ bn`; `C = a + b`: `j = 1`, bottom depth `0`; `C = a + 2b + 1`: `j = 1`, depth `0`; `κ = point∘lift = pⁿ`; `N` = square's complex with `(top, left)`, `right − bot` | constant right; statement equals the formal library's class (opened) | none |

## Supplier citations of the sections

The family's suppliers (CrystalsAndSyntomicWindows and its Parts II–IV, AbelianDualityAndLifting and
its Part II) were read in their accepted designs on the board; NeronModelsAndHeights,
DivisorClassesOnSurfacesOverFiniteFieldsPartIII and RankGapsOnThickCrosses at the heads of their open
pull requests; the others on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes: `A_s`, sections, stalks `A(O^sh)`, pull-back (clauses (a), (c)) | base locally noetherian there; `Spec G` is |
| 1.1 | SchemeAndStackFoundations Layer 2 (Godement cochains on the small étale site) | yes, added by RankGapsOnThickCrosses | yes: `etaleGodement_cohomology`, `etaleGodement_functorial`; one universe higher | degreewise exactness is proved in 1.1(e)'s route |
| 1.1 | NeronModelsAndHeights §1.1(a) | yes | yes: `G`, `𝔽_p((T))`, `ι_0`, `ι_∞` | |
| 1.1 | CrystalsAndSyntomicWindows §1.1(a) | yes | yes: `k[T, T⁻¹]`, `ℓ`, `a`, `φ = a⁻¹`, inclusions fixed by `a` | |
| 1.1 | AbelianDualityAndLifting §1.1(a) | yes | yes: commutative groups over a base | |
| 2.2 | HabiroRings §0.2 | yes | yes: étale lift over any ideal | |
| 2.2 | HabiroRings §0.4 | yes | yes: completion complete, quotients kept, `I` finitely generated | |
| 2.2 | SchemeAndStackFoundations §2.11 | yes | yes: `finite_pushforward_exact` | |
| 2.2 | SchemeAndStackFoundations Layer 2 (étale direct images along integral morphisms) | yes, added by RankGapsOnThickCrosses | yes, for `F = O` after the step of C02 | |
| 2.2 | CrystalsAndSyntomicWindowsPartIII, Conventions | yes | yes: good test rings | |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.2 | yes | yes: (a) (PB), (b) Euler derivation, (e) stability (étale, towers, strict local rings), *Lifting*, *Laurent examples* | |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes: (d) `P`, `d` over the `p`-frame of a Frobenius lift | |
| 2.2 | CrystalsAndSyntomicWindows §1.1 | yes | yes: (c) `GW`, (h) `G_c`, `δ_v` with `ε_∞ = −1`, (i) `L_c` complete | |
| 2.2 | AbelianDualityAndLiftingPartII §1.1 | yes | yes: (a) weak completeness, (i) complete implies weakly complete, `1 − pa` a unit | |
| 2.3 | AbelianDualityAndLifting §1.1 | yes | yes: (a) | |
| 2.3 | AbelianDualityAndLiftingPartII §1.2 | yes | yes: (c) universal vector extensions (of abelian schemes) | |
| 2.3 | AbelianDualityAndLiftingPartII §3.5 | yes | yes: (e) models | |
| 2.3 | CrystalsAndSyntomicWindowsPartIV §2.3 | yes | yes: (c) `Idx_m`, two copies of `{1, …, n}` | |
| 2.3 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes: (e) packages, (L1)–(L7), (D1)–(D4), (M1)–(M3), `red`, `pt` | |
| 2.3 | CrystalsAndSyntomicWindows §2.3 | yes | yes: (h) `pc`, (i) `ṽ` | |
| 2.3 | CrystalsAndSyntomicWindowsPartII §1.1 | yes | yes: (e) `dlog` | |
| 2.3 | CrystalsAndSyntomicWindowsPartII §2.4 | yes | yes: clause (5), whose route uses `x ↦ x − L(x^(p))` | |
| 2.4 | ReductiveGroupsPartII Layer RG2.3 (Lang's theorem over a strictly henselian ring) | in the design of CrystalsAndSyntomicWindowsPartII, as its Addition 3; not on main | yes: the case `𝔾_aⁿ`, `q = p` | see Not verifiable |
| 2.4 | CrystalsAndSyntomicWindows §2.3 | yes | yes: (h), (i), `ṽ(A(Frob)(q x)) = p·x` | |
| 2.4 | CrystalsAndSyntomicWindows §3.4 | yes | yes: `ṽ` injective with image `ker pc`, `pc` onto over strictly henselian rings | status there: given AbelianDualityAndLifting §3.5(c) |
| 2.4 | CrystalsAndSyntomicWindowsPartII §2.4 | yes | yes: (Cart) (1), (2), (4), stated as a theorem | |
| 2.4 | CrystalsAndSyntomicWindowsPartII §3.5 | yes | yes: (e) (RV), over a principal ideal domain | |
| 2.4 | AbelianDualityAndLifting §1.1 | yes | yes: (b) dual pairs | |
| 2.4 | AbelianDualityAndLiftingPartII §1.2 | yes | yes: (c): `A` is an abelian scheme | |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 3.5 | SchemeAndStackFoundations §2.10 | yes | yes: `quasiCoherent_topology_comparison` | |
| 3.5 | SchemeAndStackFoundations Layer 2 (Godement cochains) | yes | yes | |
| 3.6 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes: (a) stalks | |
| 3.6 | CrystalsAndSyntomicWindows §1.1 | yes | yes: (d) `c_i`, (f) `W_n`, `a_W`, `φ_W`, (i) readings, (j) supports, (k)(i)–(iii) | |
| 3.7 | SchemeAndStackFoundations §§2.10 and 2.11 | yes | yes | |
| 3.7 | SchemeAndStackFoundations Layer 2 (étale direct images) | yes | yes | |
| 3.7 | AbelianDualityAndLifting §1.1 | yes | yes: (b) | |
| 3.7 | AbelianDualityAndLiftingPartII §3.5 | yes | yes: (e) | |
| 3.7 | CrystalsAndSyntomicWindows §1.1 | yes | yes: (d), (j) | |
| 3.7 | CrystalsAndSyntomicWindows §3.4 | yes | yes | |
| 3.7 | CrystalsAndSyntomicWindowsPartII §2.4 | yes | yes | |
| 3.7 | CrystalsAndSyntomicWindowsPartII §3.5 | yes | yes: (e); unconditional through §2.8 there | |
| 3.7 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes: (e) | |

## Headline theorems and `Suggested.lean`

Headlines of the README: the syntomic window comparison (3.7(e)–(g)), the local syntomic resolution
(2.4(e)), the window (3.6(b)), and the frame statements (0.8(b)–(d)). The first three are named in the
module docstring as not statable, each with the carriers the pins lack; I confirmed at the pins that
there is no universal vector extension in cocycle form, model or package, and no Godement
construction on the small étale site (Tau Ceti has it for topological spaces and has
`CategoryTheory.NatTrans.resolution`). The frame statements are stated (`Frame.cup_comp_δ`,
`Frame.good_iff`, `Frame.good_two_out_of_three`), with `pointFrame_good_iff`, the two lemmas on fibres
and `EulerLift.exists_indEtale`. None of the seven theorems follows by one tactic or one library
lemma; the ten definitions are each used by a stated theorem; no `sorry` in a definition, no
`set_option`, `theorem` throughout. The 21 elaborated signatures were compared with the README: no
binder lost, and each is at the README's generality (abelian category; rings in one universe).

## Dependency and section checks

Direction check: `depcheck: 161 roadmaps, 1044 edges, 0 problem(s)`; no UPWARD or CYCLE line.
Section check: `sections: 0 finding(s)` (it read DivisorClassesOnSurfacesOverFiniteFieldsPartIII at
the head of its open pull request).

## Verified sound

- Declarations read: 21 of 21 in `Suggested.lean`, with their elaborated types.
- Targets read: all 8 sections (0.8, 1.1, 2.2, 2.3, 2.4, 3.5, 3.6, 3.7) with every lettered clause, the
  Conventions, the consumers, the scope and the supplier contracts.
- Pinned declarations: all 18 Tau Ceti names of the supplier contracts, the three the Lean docstring
  adds (`TauCeti.AlgebraicGeometry.AbelianScheme`, `TauCeti.Dagger.weakCompletion`,
  `CategoryTheory.NatTrans.resolution`) and 14 Mathlib names of the routes found at the pins (the basic
  Mathlib carriers such as `Derivation`, `WittVector`, `LaurentSeries` were not looked up), among them
  `CochainComplex.mappingCocone.relativeCoordinates`, `…relativeCoordinates_inr_v`, `…prodModel`,
  `…prodModelIsoMappingCocone`, `…liftCycles_homologyπ_shiftMap_triangle_mor₃`, `…mapOfHomotopy` with
  `_ofEq`, `_fst`, `_comp`, `…acyclic_mappingCocone_id`, `CochainComplex.quasiIso_iff_acyclic_mappingCone`,
  `TauCeti.DisplayFrame.ofFrobeniusLift` (hypotheses: `p` regular, in the Jacobson radical, a Frobenius
  lift), `TauCeti.Algebra.IndEtale`, `TauCeti.StrictHenselization.algebra` and `.indEtale`,
  `TauCeti.IsStrictlyHenselianLocalRing`,
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`, and Mathlib's
  `AffineEtale.sheafEquiv`, `pointSmallEtale`, `isConservative_pointSmallEtale`,
  `AdicCompletion.isAdicComplete`, `ShortExact.δ`, `homology_exact₁`–`₃`, the five lemma.
- Locators verified: OAI26TCD 6 of 6 (§1.1, p. 2, line 50; §13.2, p. 63, line 3135; Definition 13.6,
  p. 65, line 3215; §13.3.1, pp. 68–69, lines 3399 and 3431–3433; §13.4, pp. 69–70, lines 3447 and
  3467–3468; reference [39], p. 77, line 3845); Stacks 1 of 1; OAI26lib: three files opened at the
  commit (SyntomicCohomology/ComparisonStatement.lean, the class, which is 3.7(e) quantifier for
  quantifier; SyntomicCohomology/Comparison.lean, the instance with its five class arguments, the
  constant `a + 2*b + 2` and the docstring on Kato and Trihan; SelmerComplexes/Frame.lean).
- Checks tested: 27 of 27, and the 8 examples (one remark, C01).
- Sibling citations checked: 43 rows above, and the comparison-only citations
  (SelmerIwasawaCohomology §2.21, ArithmeticGaloisDuality §D7.7, PurityForFlatCohomology §2.1,
  DivisorClassesOnSurfacesOverFiniteFields §§5.3 and 10.7, SchemeAndStackFoundations §§2.2 and 2.6,
  NeronModelsAndSemistableAbelianVarietiesPartII §1.9, ReductiveGroupsPartII §RG2.3.7, the section on the
  Frobenius fibre sequence that DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds to
  GaloisActionOnEtaleCohomology Layer 2): each exists and has the content named.
- Ownership: no declaration of the pinned libraries and no roadmap on main or open states frames, the
  generic Selmer complex of a cospan, probes, Euler lifts, dossiers or the window comparison;
  SelmerIwasawaCohomology §2.21 owns the Galois-cochain form and is cited as a comparison.
- Policy: the change is the package folder alone; `additions.json` is empty and the README leaves no
  gap; no pull-request number, machine path or process narrative in the README or the Lean file.
- Filed text: 7 sections compared; departures: none

Source independence: 9 passages compared with 3 sources (OAI26lib in three files, OAI26TCD, Stacks), none shared; largest share OAI26lib, 8 of 16 locators (one for each section); contents compared with OAI26lib's folder listing: independent (Layer 0 has no counterpart there; the order 1.1, 2.2–2.4, 3.5–3.7 is forced by the needs lines of 2.3, 2.4, 3.5, 3.6 and 3.7).

Research link: 3.7 is the step that the formal proof of the Birch and Swinnerton-Dyer formula over function fields (OpenAI, 2026) uses in place of the syntomic comparison of Kato and Trihan (2003), for the rank and leading-coefficient formulas when one primary part of Ш is finite; rests on README 3.7 and OAI26lib, SyntomicCohomology/Comparison.lean, line 17.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (repository read at commit 25d68c0, not refereed). Field: arithmetic geometry. The added general forms 0.8(c), 2.2(h) are proved in the text from Mathlib. Kato–Trihan, Invent. Math. 153 (2003), is background, not read.

## Not verifiable

- The family's suppliers exist on the board as accepted designs, not yet as packages: their section ids
  and clause letters were checked as they stand there and may move when those roadmaps are packaged.
  The same holds for the section on Lang's theorem over a strictly henselian ring, which exists only
  as the addition CrystalsAndSyntomicWindowsPartII plans for ReductiveGroupsPartII Layer RG2.3.
- 3.7(g) calls the Artin–Schreier statement a theorem of CrystalsAndSyntomicWindows §3.4. That section
  gives its status as "given the class of AbelianDualityAndLifting §3.5(c)"; I read that
  AbelianDualityAndLifting states that class as its own target and did not follow its route further.
- OAI26lib: 3 of the 58 files of the locator were opened; the other declaration names in the source
  lines were not checked one by one. No build was run, as the README says of itself.
- KT03 is behind a paywall and is cited by the locator the manuscript gives (p. 541); not read.
- The consumers' use of the clauses listed under "Downstream consumers" was not checked: those roadmaps
  have no README on the board yet.
- No Lean build was run in this pass; the comparison of signatures used the elaborated types supplied.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` declares `Frame` (fields `ar`, `geo`, `Φ`, `res`, `comm`), `hs`, `Good`, `cupMod`, `cup` with the names and binder shapes of SelmerComplexes/Frame.lean in github.com/openai/math (Apache-2.0), on Mathlib's complexes instead of that library's own.
- **Licence.** Both sources that carry the headline (OAI26lib, OAI26TCD) are unrefereed and machine-written by the repository's own account; the README says so in its References.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7d26471c96e9e6ff67e9acec80cbc43250ec3e68", "job": "RT-CrystalsAndSyntomicWindowsPartVI~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
