<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48297#issuecomment-8150895414 -->
Red team round 2 pass a (claude) of cc7530d

Verdict: accepted

**Source independence:** 10 passages compared with 3 sources (OAI26lib in four files, OAI26TCD, Stacks), none shared (longest common run 4 words, a formula reference); largest share OAI26lib, 8 of 16 locator groups (one block of files and declaration names per section); contents compared with OAI26lib (its folders, as its paths give them): independent, Layer 0 has no folder of its own there, Layers 2 and 3 both draw on one folder mixed with five others, and the order 0.8 → 1.1 → 2.2 → 2.3 → 2.4 → 3.5 → 3.6 → 3.7 is forced by the needs lines of 1.1, 2.3, 2.4, 3.5, 3.6 and 3.7.

**Research link:** 3.7 is the comparison that the OpenAI formal library (2026) uses in place of the syntomic comparison of Kato and Trihan (2003) when it derives the Birch and Swinnerton-Dyer formula over function fields from finiteness of one primary part of Ш; rests on the README (Summary, 3.7) and on OAI26lib, SyntomicCohomology/ComparisonStatement.lean and OAI26TCD §1.1, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, lean/OAI, read at commit 25d68c0, not refereed), which carries frames, Euler lifts, the window and the comparison. Field: arithmetic geometry. Authors (OpenAI) do not match the pull request's author. KT03 (Invent. Math. 153, 2003) is provenance only.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. One small correction and two format notes, none blocking. The six remarks
of round 1 are repaired at this head and no repair introduced an error. The whole README (1563
lines) and all 21 declarations of `Suggested.lean` were read again; the signs, the exact sequences,
the window rule and the constant were recomputed; every supplier citation was resolved again, two
of them (CrystalsAndSyntomicWindowsPartIII and PartIV) now against the heads of their open pull
requests and no longer against board designs; 35 of the 58 files of the formal library named in the
locators were opened.

Source independence: 10 passages compared with 3 sources (OAI26lib in four files, OAI26TCD, Stacks), none shared (longest common run 4 words, a formula reference); largest share OAI26lib, 8 of 16 locator groups (one block of files and declaration names per section); contents compared with OAI26lib (its folders, as its paths give them): independent, Layer 0 has no folder of its own there, Layers 2 and 3 both draw on one folder mixed with five others, and the order 0.8 → 1.1 → 2.2 → 2.3 → 2.4 → 3.5 → 3.6 → 3.7 is forced by the needs lines of 1.1, 2.3, 2.4, 3.5, 3.6 and 3.7.

Research link: 3.7 is the comparison that the OpenAI formal library (2026) uses in place of the syntomic comparison of Kato and Trihan (2003) when it derives the Birch and Swinnerton-Dyer formula over function fields from finiteness of one primary part of Ш; rests on the README (Summary, 3.7) and on OAI26lib, SyntomicCohomology/ComparisonStatement.lean and OAI26TCD §1.1, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, lean/OAI, read at commit 25d68c0, not refereed), which carries frames, Euler lifts, the window and the comparison. Field: arithmetic geometry. Authors (OpenAI) do not match the pull request's author. KT03 (Invent. Math. 153, 2003) is provenance only.

## The remarks of round 1, checked at this head

| round-1 remark | repaired passage at this head | status |
|---|---|---|
| pass a C01 and pass b C01: the zero-group example of Layer 2 displayed a sequence all of whose terms vanish as if it showed exactness | Layer 2, Examples, second item (line 855): "For the zero group the index set is empty (`n_A = 0`, so `I = ∅`), hence `M̄ = 0`, `Q̄ = 0` and `liftP = 0`: every term of the local resolution, and of the complex … is `0`." Recomputed: `I = ∅` gives `M̄ = (∅ → T_n) = 0`; `0 → M̄ → Q̄ → A(X.r) = 0` exact (2.3(a)) gives `Q̄ = 0` | repaired |
| pass a C02: 3.7(g) called the Artin–Schreier statement a theorem of its home without the condition its home gives it | 3.7(g) (lines 1203–1204): "the Artin–Schreier statement of CrystalsAndSyntomicWindows §3.4 (there given the degree of Verschiebung, AbelianDualityAndLifting §3.5(c))"; the contract for §3.4 (lines 1478–1480) says the same. Opened: the status sentence of §3.4 in `packages/CrystalsAndSyntomicWindows/design/README.md` reads "T2 given the class of AbelianDualityAndLifting §3.5(c)", and §3.5(c) of `packages/AbelianDualityAndLifting/design/README.md` is the degree of Verschiebung | repaired |
| pass b C02: the route of 2.2(e)(ii) used a ring identity that the cited section states for stalks of direct images | Route of 2.2(e)(ii) (lines 627–631): "applied to the structure sheaf of `Spec S`: its direct image has sections `T′ ⊗_T S` on an affine étale `Spec T′ → Spec T`, so its stalk at `y` … is the strict local ring of `T` at `y` tensored with `S`, while by that section it is the stalk at `x`, one factor for the one lift". Recomputed on `T = ℤ_p`, `S = 𝔽_p`: sections `T′/p`, colimit `ℤ_p^sh/p = 𝔽̄_p`, the strict local ring of `𝔽_p`; the uniqueness of the lift is the supplier's *integral_geometricLifts* for a universally injective integral map | repaired |
| pass b N01: the letter `c` for `GW → G_c` was not among its listed meanings | Conventions (lines 85–86): "`c` also denotes the map `GW → G_c` induced by `ℤ → W` (CrystalsAndSyntomicWindows §1.1(h)), as in `ιᵥ(c(P_ik))` of 3.6(b)(v)" | repaired |
| pass b N02: "beside §RG2.3.7" in the contract for ReductiveGroupsPartII | Contract (lines 1546–1549): "at the end of that layer (after §RG2.3.10); it contains §RG2.3.7(a) … as a case (after `x ↦ x⁻¹`)". Opened: §RG2.3.10 is the last section of Layer RG2.3 on main; the addition as CrystalsAndSyntomicWindowsPartII writes it has `Φ(x) = x·f(x)⁻¹`, and `Φ(x⁻¹) = x⁻¹f(x)` is the Lang map of §RG2.3.7(a) | repaired |

No repair introduced an error: each changed sentence was recomputed (the values are in the table
above), the list of family ids in the Conventions now includes AbelianDualityAndLifting §3.5, which
is cited only as the condition of §3.4 and creates no new need, and `Suggested.lean` is unchanged.

## C01 — The sheaf of a presheaf on charts is built from all geometric points, so it lies one universe higher, and the Conventions list only complexes as doing so

An implementer of 3.5(a) who takes "the families of stalk elements over the geometric points of
`U`" (lines 896–898) literally gets groups of sections in the universe above that of `X`: the
geometric points of a scheme, with algebraically closed fields in its universe, form a set one
universe higher, as the supplier's section on Godement cochains says of its own products
(SchemeAndStackFoundations, the section *Godement cochains on the small étale site*, first
paragraph). The Conventions (lines 67–70) name the Godement cochains and "the complexes of
1.1(e)–(i) and of Layer 3" as lying one universe higher, and not this sheaf; yet 3.5(a)(ii) maps it
to "a given abelian sheaf on `X_ét`" and 3.6(c) says that the sheaf of `points(A)` "is `A_r`", whose
sections `Hom_S(U, A)` lie in the universe of `X`. No statement is false: the two sheaves agree
after the evident change of universe, and validity is a bijection of groups in whichever universe.
It would help to say so in one clause of the Conventions ("and so does the sheaf of 3.5(a), which
is compared with sheaves in the universe of `X` after lifting them"), or to take the families over
a set of points meeting every point of `X`, which the same supplier section allows
(*etaleGodement_pointSystem*) and which keeps the sheaf in the universe of `X`.

## N01 — One line of the module docstring of `Suggested.lean` is longer than 100 characters

Line 24 ("`CochainComplex.mappingCocone.mapOfHomotopy` of Tau Ceti, applied to the square. …") has
115 characters; break it after "the square."

## N02 — 2.4 and 3.7 use 2.2 directly, and their needs lines list it only through 2.3

2.4(e) is stated "for an Euler lift `X`" (2.2(b)), and 3.7 names the local probes of 2.2(f) in its
opening and 2.2(h) and 2.2(e)(ii) in clause (g); the needs lines of 2.4 and 3.7, and the sentence
for 3.7 in the Dependencies of Layer 3, list 2.3 and not 2.2. The order does not change (2.3 needs
2.2); adding `2.2` to the two lines would make them say what the statements use.

## Declarations of `Suggested.lean` (21), with the values computed

I ran no Lean. The elaborated type of each declaration, as the worker lists it, was compared with
the README statement; no declaration has lost a binder, each carries its own `[Category C]
[Abelian C]` or ring instances in its signature, and the file is unchanged since round 1.

| declaration | README | context | instances and values | result |
|---|---|---|---|---|
| `fibreδ` (def) | 0.8(a) | `C` abelian, `f : X ⟶ Y`, `i + 1 = j` | body is `shiftMap (triangle f).mor₃ i j`, the form of Tau Ceti's `liftCycles_homologyπ_shiftMap_triangle_mor₃` (class of `y` ↦ class of `inr y`); `relativeCoordinates_inr_v`: `inr b = (0, −b)`. For `f : 0 → ℤ[0]`: `1 ↦ −1` | sign as README |
| `Frame` (structure) | 0.8(b) | `C` abelian | fields `ar`, `geo`, `Φ`, `res`, `res ≫ Φ = res` | same |
| `Frame.weil` | 0.8(b) | | cocone of `𝟙 − Φ`; point frame: `W⁰ = W¹ = B`, differential `id − φ` | same |
| `Frame.hs` | 0.8(b) | | `lift (𝟙 − Φ) res 0`, needs `res ≫ (𝟙 − Φ) = 0`: `res − res = 0` by `comm` | same |
| `Frame.Good` | 0.8(b) | `n : ℕ`, `0 < n` | quasi-isomorphism of the map of cocones of `n • 𝟙` induced by `hs`; `(ℤ, ℤ, id, id)`: `H²` of the fibre of `hs` is `ℤ`, `2` not onto, not good; `(ℚ, ℚ, id, id)`: good | same |
| `Frame.Hom` | 0.8(b) | | `F.res ≫ g = a ≫ G.res`, `F.Φ ≫ g = g ≫ G.Φ` | same |
| `Frame.cupMod` | 0.8(b) | `hF : F.Good`, `0 < n`, `i + 2 = j` | `H^i(res)`, `δ` into `H^(i+1)(W)`, `δ` into `H^j(W ⫽ n)`, inverse of `H^j(hs ⫽ n)`; degrees `i, i+1, i+2` | same |
| `Frame.cup` | 0.8(b) | same | `cupMod ≫ H^j(fst)`; image is `n`-torsion and dies in `H^j(W)` (`H(π)∘δ = 0`): a subgroup of a divisible group, not forced to be `0` | same |
| `Frame.cup_comp_δ` | 0.8(b) | `F`, `K` good, short exact on `ar` and `geo` | on cochains: `b` lifts `c`, `db = im e`; `d(0, −b) = (0, db)`, so `∂δc = [(0, e)]`, `δ∂c = [(0, −e)]`; two fibre `δ` in `cupMod`: `(−1)² = +1`; `∂` commutes with `H(res)`, `H(hs ⫽ n)`, `H(π)` | true |
| `Frame.good_iff` | 0.8(c) | | `fibre(hs ⫽ n) ≅ (fibre hs) ⫽ n`: `(dx, nx − dx′, ux − dy, ux′ − ny + dy′)` against `(dx, ux − dy, nx − dx′, ny − ux′ + dy″)`, equal for `y″ = −y′`; `Y ⫽ n` acyclic iff `n` bijective on every `Hⁱ(Y)` | true |
| `Frame.good_two_out_of_three` | 0.8(d) | three implications | objects with every `n·id` invertible are closed under kernels, cokernels, extensions; long exact sequence of the fibres of `hs` | true |
| `pointFrame` | 0.8(e) | `r ≫ φ = r` | `single 0` of `A`, `B`, `φ`, `r` | same |
| `pointFrame_good_iff` | 0.8(e) | | fibre of `hs` is `A → B → B` in degrees `0, 1, 2`, maps `r`, `−(id − φ)`; `(ℚ, ℚ, 0, id)`: `ℚ, ℚ, ℚ`, good; `(ℤ/ℓ, ℤ/ℓ, id, id)`: `0, 0, ℤ/ℓ`, not good | true |
| `Matches` | 0.8(f) | any category | `∃ e : X ≅ Y, f ≫ e.hom = e.hom ≫ g` | same |
| `fibre_matches_of_shortExact` | 0.8(f)(i) | two short exact sequences through `Q` | `u = (l, j)`: `d(ix, (y, 0)) = (i dx, (κx − dy, jix)) = (i dx, (κx − dy, 0))`; cokernel is `fibre(id_Z)`; other side `(kx, (0, w))`, cokernel `fibre(id_P)`. `Z = 0`: both sides `≃ T`; `T = 0`: both acyclic | true |
| `fibre_matches_shift` | 0.8(f)(ii) | `T, M, B` with `H` in degree 1 | `H¹(fib) = ker H¹(α) ≅ ker d⁰`; `H² = H¹(Z)/im H¹(α) ≅ ker d¹/im d⁰`; `H³ = H²(Z) = coker H¹(γ) ≅ N²/im d¹`; `Hⁱ(fib) = 0 = H^(i−1)(N)` for `i ∉ {1, 2, 3}`; all zero: both `0` | true |
| `IsUnitPBasis` | 2.2(b) | `S` a commutative ring | `p = 0`, `t` a unit, `c ↦ Σ c_i^p t^i` bijective: (PB) of CrystalsAndSyntomicWindowsPartII §1.2(a). Not Tau Ceti's `TauCeti.IsPBasis`, which is for fields and families | same |
| `IsReduction` | 2.2 | | onto, kernel `(p)` | same |
| `IsCoordBase` | 2.2(b) | | reduction, `p` regular, `π τ` a unit `p`-basis; `GW`, `τ = T` | same |
| `EulerLift` | 2.2(b) | `R k S T : Type u` | every clause of the README; `δ_S` as data with `δ_S t = t`; at the end `∞`: `sτ = t⁻¹`, `δ_∞ t⁻¹ = −(−1)t⁻¹ = t⁻¹`, `σ t⁻¹ = t⁻ᵖ` | same |
| `EulerLift.exists_indEtale` | 2.2(h) | `Fact p.Prime`, `hb : IsCoordBase`, `B : Type u`, `TauCeti.Algebra.IndEtale S B` | colimit of lifts `p`-regular with quotient `B`; completion: `p x̃_m ∈ pᵐ ⇒ x̃_m ∈ p^(m−1)`; unit `p`-basis passes to the filtered colimit (two expansions agree at a finite stage). `hb` is used: the structure map `s` and rigidity need the `p`-basis of `k`. `S = 0`: `B = 0`, `T = 0` | true |

Headlines of the README: the comparison (3.7(e), (g)), the local resolution (2.4(e)), the window
(3.6(b)), frames (0.8(b)–(d)). The first three are named in the module docstring as not statable,
each with its missing carrier; confirmed at the pins that `TauCeti.AlgebraicGeometry.AbelianScheme`
and `TauCeti.Dagger.weakCompletion` exist and that no model, package, étale Godement object or sheaf
of a coefficient system does. The fourth is stated. Padding: none by the one-tactic probe; no
`example`, `#check`, `lemma`, `set_option`, sorry'd data or `True` placeholder. No declaration is
already in the pinned libraries (Tau Ceti's `quasiIso_lift_of_shortExact` and
`δ_comp_homologyMap_lift` are neighbours of 0.8(a), not statements of it).

## README targets, with the values computed

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.8(a) sign of `δ` | `f : 0 → ℤ[0]` | fibre `ℤ` in degree 1; `δ1 = [(0, −1)] = −1`; convention `(0, y)` gives `+1` | Check right | none |
| 0.8(a) exact sequence | lift `(x, 0)` of a cycle `x` | `d(x, 0) = (0, fx)`: connecting map of the split sequence is `H(f)` | true | none |
| 0.8(e) sufficient form | `r` mono, `im r = ker(id − φ)` | `ker r = 0`, middle `0`, `coker` uniquely divisible | follows from the iff | none |
| 1.1(d) route | point frame | `W ⫽ n`: `x ↦ ((id − φ)x, nx)`, `(y, x) ↦ ny − (id − φ)x`, composite `0`; `H² = B/(nB + (id − φ)B)` | true | none |
| 1.1(e) exactness | stalkwise short exact sequence | `Γ(G(F)) = ∏_p F_p`; stalk of `G(F)` a filtered colimit of products; both exact on abelian groups | true | none |
| 1.1(j) sequence | `S = T`, `d = id` | hypotheses force `loc` bijective: `0 → 0 → X → Q → 0 → 0` | exact | none |
| 1.1(j) boundary | `0 → ℤ`, `id_ℤ`, `ℤ → 0`, `b = 1` | lift `1`, `d1 = (0, 1)`, `∂b = [(0, 1)]`; `y = z = 1`, `δz = [(0, −1)]` | `−∂b = δz` | none |
| 1.1(j) cospans | `s = (x, e)` | `q(res x − inc e) = loc x`; `(0, e)` with `inc e = 0` gives `e = 0` | hypotheses hold | none |
| 1.1 Example 2 | `Dᵥ = Lᵥ`, `inc = id` | `(u, e) ↦ res u − e` onto with kernel `{(u, res u)} ≅ U` | `tot ≃ U` | none |
| 2.2(b) `δσ = pσδ` | at `sτ`; after reduction | `p(sτ)^p` on both sides; `δ_S(ρ(y)^p) = 0` and `p·(…) = 0`; both maps into `T[ε]/ε²` multiplicative | true; the uniqueness used is the *Lifting* paragraph of CrystalsAndSyntomicWindowsPartII §1.2 (source `p`-torsion-free with (PB) modulo `p`, target `p`-adically complete) | none |
| 2.2 Checks | `T^i` on `G_c`; end `∞`; `d/dT`; strict henselisation of `k[T, T⁻¹]` at `T = 1` | `pi·T^(pi)` twice; `δ_∞ t⁻¹ = t⁻¹`; `pT^(p−1) ≠ p`; a Jacobson local domain is a field, so dimension one excludes finite type | Checks right | none |
| 2.2(e)(ii) route | `T = ℤ_p`, `S = 𝔽_p` | `ℤ_p^sh ⊗ 𝔽_p = 𝔽̄_p` | agrees | none |
| 2.3(a) | split `Q = M ⊕ A` | `liftP_n a = (0, pⁿa)`; reduction of `liftP_(n+1) a` is `p·liftP_n a`; `liftP(point̄(m, a)) = pⁿ(m, a)` | true | none |
| 2.3(c), (d)(1), (2) | laws (L4)–(L7) as CrystalsAndSyntomicWindowsPartIV §3.4(e) writes them at its open head | `∇(Dx − Pσx) = ∇Dx − Vσ∇Dx`; `ν(bot x) = νx − P₁(pr_Lie(νx)^(p))`; `ν(Dv) = 0` when `νv` vanishes on `I_vec` | square commutes | none |
| 2.4(d) | `F = 0`, `G = ℤ`, `H = ℤ/p`, `n = 2`; induction step | hypothesis holds, `p²w = p` unsolvable; `p^(n+1)w = y − f(x₁ + px₂)` | `p` injective on `H` needed | none |
| 2.4(e)(i)–(iv) | each use of (d) | (i) `f = bot`, `g = 0`: `y − bot x ∈ pⁿM`; (ii) `pⁿq = pⁿ ins x ⇒ q = ins x`; (iii) `f = 0`: `(dq, θq) ∈ pⁿ ⇒ q ∈ pⁿQ`; (iv) `f = (d, θ)`, `g = ∇ − bot` | exact | none |
| Layer 2 example, zero group | `A = 0` | `I = ∅`, `M̄ = Q̄ = 0` | true | none |
| 3.5(a)(i) | the two halves of the route | germ of `fa + d` is `b`; `gb′ = 0` by validity of `F″`; `s = germs(fr + b)`; no injectivity of `f` on charts needed | valid | none |
| 3.5 Checks | `Γ(U, ℤ) ⊕ ℤ`; `Spec k`, `k` separably closed; constant presheaf on `Spec 𝔽_p` | `(0, 1) ↦ 0`; charts are finite products of `k`; `(ℤ/p)²` against `ℤ/p` on `Spec(𝔽_p × 𝔽_p)`, `H¹ = ℤ/p` | Checks right | none |
| 3.6(a) | `n = 0`; step `n → n + 1` | `M̄_0 = 0`; `0 → M̄_n → M̄_(n+1) → S^I → 0`, `p^(n+1) ∣ px ⇒ pⁿ ∣ x` | triple at every probe | none |
| 3.6(b)(i) | `j > 0`; `j = 0`, `g = 1` | `g_k = 0` for `k < j` and for `k > −j`; `H⁰ ≠ 0` at `j = 0` | `j > 0` needed | none |
| 3.6(b)(iii) | kernel of `read_j`; `j = 0` | `g_k` from `y_0` for `k < 0`, from `y_∞` at `−k` for `k ≥ 0`; residual coefficients vanish on `0 ≤ k < j` and `0 < m < j`; `j = 0`: `Slot = 0 = H¹` | unique isomorphism | none |
| 3.6(b)(v) | `p = 2`, `n = 1`, `j = 2`, `D = 0`, `P = −T` | rule `(a_W x(−1), 0, a_W x(0))`; direct: exponents `−1, 1, 3`; order of `e·σ(t)` is `≥ (p − 1)j ≥ j`; `x² = x^(1/2)` iff `x ∈ 𝔽_4` | agrees | none |
| 3.6(d) WinCmp | `I = ∅`; against the formal library's definition | square's complex `0`; the library's `WinCmp` has the same square, rules, `φWn` on both rows and the shift `i − 1` | same predicate | none |
| 3.7(a) | against the formal library's `TailSide` | ten fields, depths `j` and `j/2`, in the README's order | same | none |
| 3.7(e) | against the formal library's class | `∃ C, ∀ n > 0, ∀ j ≥ C·n, ∀ d`, weights `p` then `1`, `geo.mf (pⁿ)`, `Φ.mf (pⁿ)` | same quantifier order | none |
| 3.7(f) | `a = 0, b = 1, n = 1`; `a = b = 0` | `C = 4`: `j ≥ 4`, `⌊j/2⌋ ≥ 2`; `C = 1` admits `j = 1`, bottom depth `0`; `C = 0` admits `j = 0`; `κ = point∘lift = pⁿ`; `N` is the square's complex with `(top, left)` and `right − bot` | side conditions hold exactly for `a + 2b + 2` | none |
| 3.7(g) | status of the three statements at their homes | (Cart), (RV) with no class argument; Artin–Schreier given the degree of Verschiebung, now said | true as stated | none |
| 3.5(a) universe | geometric points of `U` | a set one universe above `X` | no statement false | C01 |

## Supplier citations

CrystalsAndSyntomicWindows, its Part II, AbelianDualityAndLifting and its Part II are designs on the
board (unchanged since round 1); CrystalsAndSyntomicWindowsPartIII and PartIV, NeronModelsAndHeights,
DivisorClassesOnSurfacesOverFiniteFieldsPartIII and RankGapsOnThickCrosses were read at the heads of
their open pull requests; the others on main. Where a needs line names a family roadmap without an
id, the ids are those the Dependencies of the layer give.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a) sections and stalks `A(O^sh)`, (c) pull-back; its base is locally noetherian, as `Spec G` is |
| 1.1 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | yes, added by RankGapsOnThickCrosses (§2.28 at that head) | yes | `etaleGodement_cohomology`, `etaleGodement_functorial`, products one universe higher |
| 1.1 | NeronModelsAndHeights (§1.1(a)) | yes | yes | `G_p`, Laurent series, `ι_e` |
| 1.1 | CrystalsAndSyntomicWindows (§1.1(a)) | yes | yes | returning elements, `Gᵍ`, `ℓ`, `φ = a⁻¹` |
| 1.1 | AbelianDualityAndLifting (§1.1(a)) | yes | yes | groups over a base |
| 2.2 | HabiroRings §§0.2 and 0.4 | yes | yes | no condition on `I`; completion complete with `W_L/IⁿW_L ≅ E/IⁿE`, `I` finitely generated |
| 2.2 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact` |
| 2.2 | SchemeAndStackFoundations Layer 2 (its section on étale direct images along integral morphisms) | yes, added by RankGapsOnThickCrosses (§2.27 at that head) | yes | `finite_pushforward_stalk`, *integral_geometricLifts*; geometric points with algebraically closed fields |
| 2.2 | CrystalsAndSyntomicWindowsPartIII (Conventions) | yes | yes | good test ring: weakly complete at `p`, `p` a nonzerodivisor; its consumer list names this roadmap for it |
| 2.2 | CrystalsAndSyntomicWindows (§1.1(c), (h), (i)) | yes | yes | `GW`, `G_c`, `L_c` |
| 2.2 | CrystalsAndSyntomicWindowsPartII (§1.2(a), (b), (e), *Lifting*, *Laurent examples*) | yes | yes | (e) covers étale algebras, towers and strict local rings |
| 2.2 | CrystalsAndSyntomicWindowsPartIV (§3.4(d)) | yes | yes | `P`, `d` at a good test ring with a Frobenius lift, over `TauCeti.DisplayFrame.ofFrobeniusLift` |
| 2.2 | AbelianDualityAndLiftingPartII (§1.1(a)) | yes | yes | weak completeness; (i) complete and separated implies weakly complete |
| 2.3 | AbelianDualityAndLifting (§1.1(a)) | yes | yes | points of a group |
| 2.3 | AbelianDualityAndLiftingPartII (§§1.2(c), 3.5(e)) | yes | yes | universal vector extensions, models |
| 2.3 | CrystalsAndSyntomicWindows (§2.3(h), (i)) | yes | yes | `pc`, the lift `ṽ` of Verschiebung |
| 2.3 | CrystalsAndSyntomicWindowsPartII (§§1.1(e), 2.4 clause (5)) | yes | yes | `dlog`; `x − L(x^(p))` |
| 2.3 | CrystalsAndSyntomicWindowsPartIV (§§2.3(c), 3.4(e)) | yes | yes | `Idx_m = {1..n} ⊔ {1..n}`; (L1)–(L7), (D1)–(D4), (M1)–(M3) with the numbers and contents the README uses; `red`, the three-term complex |
| 2.4 | ReductiveGroupsPartII Layer RG2.3 (the section CrystalsAndSyntomicWindowsPartII adds as its Addition 3) | written in full in the design of CrystalsAndSyntomicWindowsPartII; not yet in ReductiveGroupsPartII | yes | case `𝔾_aⁿ`, `q = p` |
| 2.4 | CrystalsAndSyntomicWindows (§§2.3(h), (i), 3.4) | yes | yes | §3.4: (1)–(3) are the three clauses used |
| 2.4 | CrystalsAndSyntomicWindowsPartII (§§2.4, 3.5(e)) | yes | yes | (Cart); (RV) over a principal ideal domain |
| 2.4 | AbelianDualityAndLifting (§1.1(b)) | yes | yes | pairings and dual pairs |
| 2.4 | AbelianDualityAndLiftingPartII (§1.2(c)) | yes | yes | |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 3.5 | SchemeAndStackFoundations §2.10 | yes | yes | `quasiCoherent_topology_comparison`, Zariski equals étale for quasi-coherent sheaves |
| 3.5 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | yes, as for 1.1 | yes | |
| 3.6 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | stalks need `A` locally of finite presentation; `A` is an abelian scheme |
| 3.6 | CrystalsAndSyntomicWindows (§1.1(d), (f), (i), (j), (k)) | yes | yes | (j) supports; (k)(i)–(iii) window, kernel, rule with hypothesis `c·n ≤ j` |
| 3.7 | SchemeAndStackFoundations §§2.10 and 2.11 | yes | yes | |
| 3.7 | SchemeAndStackFoundations Layer 2 (its section on étale direct images along integral morphisms) | yes, as for 2.2 | yes | |
| 3.7 | AbelianDualityAndLifting (§1.1(b)); AbelianDualityAndLiftingPartII (§3.5(e)) | yes | yes | |
| 3.7 | CrystalsAndSyntomicWindows (§§1.1(d), (j), 3.4); CrystalsAndSyntomicWindowsPartII (§§2.4, 3.5(e)); CrystalsAndSyntomicWindowsPartIV (§3.4(e)) | yes | yes | §3.4 carries the condition now stated in 3.7(g) |

The dependency check printed, for this roadmap:

    depcheck: 157 roadmaps, 1032 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The section check printed:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Ownership: searched main and the open roadmap pull requests whose heads were given, by object, for
frames with a Weil complex, Euler lifts, unit `p`-bases of rings, coordinate bases, dossiers and
window slots. None states them. SelmerIwasawaCohomology §2.21 has the mapping-fibre Selmer complex
for Galois cochains under the names the README gives it; the README says so and owns the form for
arbitrary complexes with two ends. AbelianDualityOnToriPartII, the closest open roadmap, cites this
part for pockets and does not restate them. The package adds nothing to a supplier, and the pull
request changes nothing of the package outside its folder.

## Verified sound

- Declarations read: 21 of 21 (14 definitions and structures, 7 theorems), each against its
  elaborated type and its README statement.
- README targets read: all of 0.8, 1.1, 2.2, 2.3, 2.4, 3.5, 3.6, 3.7 with every route; 28 rows
  recomputed above.
- Checks tested: 27 of 27; examples: 8 of 8.
- Pinned declarations opened at the pins: 20 of Tau Ceti and 17 of Mathlib named in the README or the
  module docstring, all present under the names given; the other Mathlib names of the README
  (`CochainComplex.mappingCone.map`, `HomologicalComplex.single`, `IsAdicComplete`, `Derivation` and
  the like) are used by `Suggested.lean` or by the Tau Ceti lemmas read, and were not opened
  separately (`CochainComplex.mappingCocone.mapOfHomotopy_comp` and
  `CochainComplex.quasiIso_iff_acyclic_mappingCone` in their namespaces; `TauCeti.Algebra.IndEtale`
  is a small filtered colimit of étale algebras in one universe;
  `TauCeti.DisplayFrame.ofFrobeniusLift` asks `p` regular and in the Jacobson radical, as 2.2(a)
  supplies).
- Locators verified: OAI26TCD 6 of 6 (OAI26TCD lines 50, 3135, 3215, 3399–3433, 3445–3468, 3845,
  on pages 2, 63, 65, 68–69, 69–70, 77); Stacks 1 of 1 (Stacks line 1441, Definition 9.1 of the
  chapter, Tag 014E); OAI26lib 35 files of 58 opened, every declaration name the README gives for
  them found, and the statements of `Frame`, `cupMod`, `cup`, `TailSide`, `Tail`, `WinCmp`, the class
  `Comparison`, the lemmas of ProbeMod.lean and of ProbeResolution.lean agree with the README.
- Sibling citations checked: 32 rows above; the comparisons that are not needs (SelmerIwasawaCohomology
  §2.21, ArithmeticGaloisDuality §D7.7, PurityForFlatCohomology §2.1,
  DivisorClassesOnSurfacesOverFiniteFields §§5.3 and 10.7, SchemeAndStackFoundations §§2.2 and 2.6,
  NeronModelsAndSemistableAbelianVarietiesPartII §1.9, the section on the Frobenius fibre sequence
  that DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds to GaloisActionOnEtaleCohomology Layer 2)
  all exist under these ids and titles, and §1.9 does state the lifting of étale algebras along a
  quotient.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option`, gap or "must
  provide" in the README or the Lean file; every target has a locator; no computational algorithm.
- Filed text: 7 sections compared; departures: none. The row `corrected` for §4(e) of the filed text of board issue 45406 (the first map of the local resolution) stands: at `n = 0` the composite with `point̄` is the identity, so the filed "not the identity" is false there. The filed citations of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2, of GaloisActionOnEtaleCohomology §2.5 and of the addition of RankGapsOnThickCrosses follow their texts to the names these have now (§1.2; the section on the Frobenius fibre sequence; the two sections of SchemeAndStackFoundations Layer 2). Beyond the filed text and reviewed like the rest: 0.8, 1.1(k), 2.2(h), 3.7(g), the Checks and the reference KT03.

## Not verifiable

- The final texts of CrystalsAndSyntomicWindows, its Part II, AbelianDualityAndLifting and its
  Part II: they are designs on the board, so clause letters were checked against the designs.
- The section on Lang's theorem that CrystalsAndSyntomicWindowsPartII plans for ReductiveGroupsPartII
  Layer RG2.3: written in that design, not yet in ReductiveGroupsPartII, so it has no id to check.
- 23 of the 58 files of OAI26lib named in the locators were not opened.
- KT03, p. 541: paywalled and recorded as uncertified; checked only that OAI26TCD §1.1 gives this
  page.
- The T2 routes of 2.2(c)–(e), 2.3(c)–(d), 2.4(a)–(c), 3.5(a) and 3.6(c) rest on proofs of the formal
  library that were read as text in part and not built.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` gives `Frame` (fields `ar`, `geo`, `Φ`, `res`, `comm`), `hs`, `Good`, `cupMod`, `cup` and `EulerLift` the names of github.com/openai/math, `SelmerComplexes/Frame.lean` and `SyntomicCohomology/EulerLift.lean` (Apache-2.0); the statements are restated on Mathlib's carriers.
- Scope: 0.8 in an abelian category, the criterion 0.8(c), 2.2(h) and 3.7(g) are the roadmap's own general forms with written routes; the formal library has their special cases only, and no refereed source is cited for them.
- Not tested: four suppliers of this roadmap are board designs without a package text; their citations were read against the designs.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "cc7530da0b4cf809f389f593be4880e04c3f8b1c", "job": "RT-CrystalsAndSyntomicWindowsPartVI~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
