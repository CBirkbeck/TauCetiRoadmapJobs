<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48297#issuecomment-8148080548 -->
Red team round 1 pass a (claude) of 7d26471

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (OAI26lib, OAI26TCD, Stacks), none shared (longest common run 5 words, a mathematical term); largest share OAI26lib, 8 of 16 locator groups (one block of file and declaration names per section); contents compared with OAI26lib (its folders, as its paths give them): independent, no layer maps onto one folder and the order 0.8 → 1.1 → 2.2 → 2.3 → 2.4 → 3.5 → 3.6 → 3.7 is forced by the *Needs:* lines.

**Research link:** 3.7 is the comparison that the OpenAI formal library (2026) uses in place of the syntomic comparison of Kato and Trihan (2003) when it derives the Birch and Swinnerton-Dyer formula over function fields from finiteness of one primary part of Ш; rests on the README (Summary, 3.7) and on OAI26lib, SyntomicCohomology/Comparison.lean and OAI26TCD §1.1, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, lean/OAI, read at commit 25d68c0, not refereed), which carries frames, Euler lifts, the window and the comparison. Field: arithmetic geometry. Authors (OpenAI) do not match the pull request's author. KT03 (Invent. Math. 153, 2003) is provenance only.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections, none blocking. Every statement of the README and all
21 declarations of `Suggested.lean` were read; the signs, the window rule, the constant and the exact
sequences were recomputed (tables below); every supplier citation was opened; the locators into the
manuscript, the Stacks project and a sample of six files of the formal library were opened.

Source independence: 9 passages compared with 3 sources (OAI26lib, OAI26TCD, Stacks), none shared (longest common run 5 words, a mathematical term); largest share OAI26lib, 8 of 16 locator groups (one block of file and declaration names per section); contents compared with OAI26lib (its folders, as its paths give them): independent, no layer maps onto one folder and the order 0.8 → 1.1 → 2.2 → 2.3 → 2.4 → 3.5 → 3.6 → 3.7 is forced by the *Needs:* lines.

Research link: 3.7 is the comparison that the OpenAI formal library (2026) uses in place of the syntomic comparison of Kato and Trihan (2003) when it derives the Birch and Swinnerton-Dyer formula over function fields from finiteness of one primary part of Ш; rests on the README (Summary, 3.7) and on OAI26lib, SyntomicCohomology/Comparison.lean and OAI26TCD §1.1, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, lean/OAI, read at commit 25d68c0, not refereed), which carries frames, Euler lifts, the window and the comparison. Field: arithmetic geometry. Authors (OpenAI) do not match the pull request's author. KT03 (Invent. Math. 153, 2003) is provenance only.

## C01 — The example of the zero group in Layer 2 has all its terms zero, so it does not show the exactness it names

A reader takes the second example of Layer 2 (line 849) as an instance of the local resolution in
which the square's complex `0 → M̄ → M̄ ⊕ M̄ → M̄ → 0` is exact. For `A = 0` the index set is empty
(two copies of `{1, …, n_A}` with `n_A = 0`, as the Check *The zero group* of 3.7 itself says), so
`M̄ = (∅ → T_n) = 0`, `Q̄ = 0`, and the sequence is `0 → 0 → 0 → 0`. The sentence is true and says
nothing about `top`, `left`, `right`, `bot`. The case the Check of 2.4 already computes is the
informative one: say "for the zero group every term is `0` (`I = ∅`)", or replace the hypothesis by
`A(X.r) = 0`, where the resolution does reduce to the exactness of the square's complex of `X`.

## C02 — In 3.7(g) the Artin–Schreier statement is called a theorem of its home without the condition its home gives it

A reader of 3.7(g) (lines 1194–1197) concludes that the three statements are proved outright in the
sections named. For the Cartier statement that is what the supplier says
(CrystalsAndSyntomicWindowsPartII §2.4, "(Cart) holds … with no class argument"), and for the
restricted Verschiebung statement too (§3.5(e): it "also follows from 2.8 … with no class
argument"). For the Artin–Schreier statement the supplier's status is "T2 given the class of
AbelianDualityAndLifting §3.5(c)", the degree of Verschiebung
(`packages/CrystalsAndSyntomicWindows/design/README.md`, section 3.4, status sentence). No stated
result changes: (g) is "T1 given (f) and its five homes" and stays so. The smallest change is one
clause after "the Artin–Schreier statement of CrystalsAndSyntomicWindows §3.4": "(there given the
degree of Verschiebung, AbelianDualityAndLifting §3.5(c))".

## Declarations of `Suggested.lean` (21), with the values computed

I ran no Lean. The elaborated types the worker lists for the 21 declarations were compared, one by
one, with the README statements; none has lost a binder, and nothing in the file changed in this
pass.

| declaration | README | instances and values | result |
|---|---|---|---|
| `fibreδ` (def) | 0.8(a) | pinned `liftCycles_homologyπ_shiftMap_triangle_mor₃`: class of `y` ↦ class of `inr y`; pinned `relativeCoordinates_inr_v`: `inr b = (0, −b)`. For `f : 0 → ℤ[0]`: `1 ↦ −1` | sign as README |
| `Frame` (structure) | 0.8(b) | fields `ar`, `geo`, `Φ`, `res`, `res ≫ Φ = res` | same |
| `Frame.weil` | 0.8(b) | cocone of `𝟙 − Φ`; point frame: `W⁰ = W¹ = B`, `d = id − φ` | same |
| `Frame.hs` | 0.8(b) | `lift (𝟙 − Φ) res 0`; needs `res ≫ (𝟙 − Φ) = 0`, which is `comm` | same |
| `Frame.Good` | 0.8(b) | `∀ n > 0`, quasi-iso of the map of cocones of `n • 𝟙`; `ℤ = ℤ`, `φ = id`: not good; `ℚ`: good | same |
| `Frame.Hom` | 0.8(b) | `a`, `g`, two squares | same |
| `Frame.cupMod` | 0.8(b) | `H(res)`, `δ_W`, `δ_n`, inverse of `H(hs ⫽ n)`; degrees `i → i+1 → i+2` | same |
| `Frame.cup` | 0.8(b) | `cupMod ≫ H(fst)`; `H(hs) ∘ cup = H(π_W) ∘ δ_n ∘ ⋯ = 0`, no contradiction | same |
| `Frame.cup_comp_δ` | 0.8(b) | recomputed `∂ δ c = [(0, e)] = −δ ∂ c` on cochains; two `δ` in `cupMod`, so sign `(−1)² = +1`; hypotheses `F`, `K` good as README | true |
| `Frame.good_iff` | 0.8(c) | `fibre(hs ⫽ n) ≅ (fibre hs) ⫽ n` checked on components (`y″ = −y′`); `Y ⫽ n` acyclic iff `n` iso on all `Hⁱ(Y)` | true |
| `Frame.good_two_out_of_three` | 0.8(d) | five lemma on `Hⁱ(A) → Hⁱ(B) → Hⁱ(C) → Hⁱ⁺¹(A) → Hⁱ⁺¹(B)` with `n` acting, three cases | true |
| `pointFrame` | 0.8(e) | `single 0` of `A`, `B`, `φ`, `r` | same |
| `pointFrame_good_iff` | 0.8(e) | `fibre hs = (A → B → B)`, maps `r`, `−(id − φ)`; `ℚ, r = 0, φ = id`: `ℚ, ℚ, ℚ`, good; `ℤ/ℓ`: coker `ℤ/ℓ`, not good | true |
| `Matches` | 0.8(f) | `∃ e : X ≅ Y, f ≫ e = e ≫ g` | same |
| `fibre_matches_of_shortExact` | 0.8(f)(i) | `Z = 0`: `fibre(A → P) ≃ T = fibre(T → 0)`; `T = 0, P = Q = A`: both acyclic; cokernels `fibre(id_Z)`, `fibre(id_P)` contractible | true |
| `fibre_matches_shift` | 0.8(f)(ii) | `H¹ = ker H¹(α) = ker d⁰`; `H² = ker H¹(γ)/im d⁰`; `H³ = coker H¹(γ) = N²/im d¹`; other degrees `0` on both sides | true |
| `IsUnitPBasis` | 2.2(b) | equals (PB) of CrystalsAndSyntomicWindowsPartII §1.2(a): `p = 0`, `t` a unit, unique `Σ c_i^p t^i`; `T⁻¹` in `ℓ`: holds | same |
| `IsReduction` | 2.2 | onto, kernel `(p)` | same |
| `IsCoordBase` | 2.2(b) | reduction, `p` regular, `π τ` unit `p`-basis; `GW`, `τ = T`: holds | same |
| `EulerLift` | 2.2(b) | every clause of the README present, `δ_S` as data with `δ_S t = t`; local lift at `∞`: `s τ = t⁻¹`, `δ_∞ t⁻¹ = t⁻¹`, `σ t⁻¹ = t⁻ᵖ` | same |
| `EulerLift.exists_indEtale` | 2.2(h) | recomputed: colimit of lifts is `p`-regular, completion keeps `p`-regularity (`p x̃_m ∈ pᵐ ⇒ x̃_m ∈ p^(m−1)`), `T/p = B`; unit `p`-basis passes to filtered colimits; strict henselisation of `k[T, T⁻¹]` at `T = 1` is covered and is not étale | true |

Headline theorems of the README: the comparison (3.7(e), (g)), the local resolution (2.4(e)), the
window (3.6(b)), frames (0.8(b)–(d)). The first three are named in the module docstring as not
statable, each with the missing carrier (packages and models; Godement cochains on the étale site;
the sheaf of a coefficient system); I confirmed at the pins that `TauCeti.AlgebraicGeometry.AbelianScheme`,
`TauCeti.Dagger.weakCompletion`, `CategoryTheory.NatTrans.resolution` and Godement sheaves on
topological spaces exist and that no package, model or étale Godement object does. The fourth is
stated. Padding: none found by the one-tactic probe (no declaration restates a definition, mirrors a
Check or computes a value; there is no `example`, `#check`, `lemma` or `set_option`).

## README targets, with the values computed

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.8(a) differential and sign | `f : 0 → ℤ[0]` | fibre `= ℤ` in degree 1, `δ 1 = (0, −1)` | agrees with the pins | none |
| 0.8(a) anticommutation | lift `b` of `c`, `db = im e` | `∂ δ c = [(0, e)]`, `δ ∂ c = [(0, −e)]` | `∂δ = −δ∂` | none |
| 0.8(a) `fibre(u ⫽ n) ≅ (fibre u) ⫽ n` | components | `(dx, nx − dx′, ux − dy, ux′ − ny + dy′)` and `(dx, ux − dy, nx − dx′, ny − ux′ + dy″)`, `y″ = −y′` | agree | none |
| 1.1(d) route | point frame | `W ⫽ n = (B → B² → B)`, `x ↦ ((id − φ)x, nx)`, `(y, x) ↦ ny − (id − φ)x`; composite `0` | true | none |
| 1.1(j) boundary Check | `d₀ = (0 → ℤ)`, `d′ = id`, `d = (ℤ → 0)` | `∂ b = [(0, 1)]`, `δ z = [(0, −1)]` | `−∂ b = δ z` | none |
| 1.1(j) cospan | `s = (x, e)` | `q_v(res x − inc e) = loc x`; injectivity from `H⁰(inc)` injective | hypotheses hold | none |
| 1.1 Checks | `A = 0`; `arᵥ = geoᵥ = 0`; `arᵥ = 0, geoᵥ = A(tipᵍ)` | frame `0`; sound; sound iff `φ`-invariants `0` | true | none |
| 2.2(a) Jacobson | `1 + px` | inverse `Σ pⁿ(−x)ⁿ`, linear growth | unit | none |
| 2.2(b) `δσ = pσδ` | at `s τ`; after reduction | `p (sτ)^p` both sides; `0` both sides | true | none |
| 2.2 Checks | `T^i` on `G_c`; end `∞`; `d/dT` | `p i T^(pi)`; `δ_∞ t⁻¹ = t⁻¹`; `pT^(p−1) ≠ p` | true | none |
| 2.3(a) | split case `Q = M ⊕ A` | `liftP_n a = (0, pⁿa)`, reduction of `liftP_(n+1) a = p·liftP_n a` | true | none |
| 2.3(c) square | laws (L4)–(L7) | `∇(Dx − Pσx) = ∇Dx − Vσ∇Dx = bot(left x)` | commutes | none |
| 2.3(d)(1), (2) | `D ≡ pr_vec`, `E ≡ pr_Lie` mod `p` | `ν bot x = νx − P₁(pr_Lie (νx)^(p))`; `d₁ ins v = −P₁((νv)^(p))` | true | none |
| 2.3(d)(7) | `y = z^(p)`, `v` on `I_Lie`, `νv = −z` | `d₁ ins v = H y`, `θ₁ ins v = ν(p∇v) = 0`, also at `p = 2` | true | none |
| 2.4(d) | `F = 0, G = ℤ, H = ℤ/p`, `n = 2`; `n = 0, 1` | hypothesis holds, `p²w = p` has no solution | `p` injective on `H` needed | none |
| 2.4(e) | `n = 0`; `A(X.r) = 0` | `Q̄ = A(X.r)`, `M̄ = 0`; `0 → 0 → M̄ → M̄² → M̄ → 0` | consistent | none |
| Layer 2 example, zero group | `A = 0` | `I = ∅`, `M̄ = 0`, all terms `0` | true, vacuous | C01 |
| 3.5 Checks | `Γ(U, ℤ) ⊕ ℤ`; `Spec 𝔽_p`, `ℤ/p`; constant presheaf on `Spec(𝔽_p²)` | `(0, 1) ↦ 0`; `H¹ = ℤ/p`; `(ℤ/p)²` against `ℤ/p` | true | none |
| 3.6(b)(i) | `j > 0`; `j = 0`, `g = 1`; `n = 0`; `I = ∅` | `g_k = 0` for `k < j` and for `k > −j`, so `g = 0`; `H⁰ ≠ 0`; all `0` | true, `j > 0` needed | none |
| 3.6(b)(iii) | `j = 0`; `n = j = 1` | `Slot = 0 = H¹`; constant of `y_0` minus constant of `y_∞` | true | none |
| 3.6(b)(v) | `p = 2, n = 1, j = 2, D = 0, P = −T` | rule: `(a_W x(−1), 0, a_W x(0))`; direct: exponents `−1, 1, 3` of `Σ a_W(x(l′)) t^(2l′+1)` | agree; end `∞` recomputed: coefficient `−l` is `Σ e_(l − pl′) a_W(y_∞,−l′)` | none |
| 3.6(b)(v) order | `e σ(t_v)` | order `≥ −j + pj ≥ j` | true for `p ≥ 2` | none |
| 3.6(d) | `I = ∅` | square's complex `0`; WinCmp iff `X` acyclic | true | none |
| 3.7(f) side conditions | `a = 0, b = 1, n = 1`; `a = b = 0` | `C = 4`: `j ≥ 4`, `⌊j/2⌋ ≥ 2`; `C = 1` allows `j = 1`, `⌊j/2⌋ = 0`; `C = 0` allows `j = 0` | `a + 2b + 2` needed and enough | none |
| 3.7(f) steps (2), (3) | `κ = point ∘ lift` | `= pⁿ`; `fibre α`: `ker`, `H¹(Z)/im`, `coker H¹(γ)` against `H⁰, H¹, H²` of `N` | shift by one | none |
| 3.7(e) against the source | the class of the formal library | weights `p` on the first block, `1` on the second; `C·n ≤ j`; `geo.mf (pⁿ)`, `Φ.mf (pⁿ)`; instance: `a + 2*b + 2` | same statement | none |
| 3.7(g) | status of the three statements at their homes | (Cart) and (RV) with no class argument; Artin–Schreier given the degree of Verschiebung | true as stated; wording | C02 |

## Supplier citations

Six suppliers (CrystalsAndSyntomicWindows and its Parts II–IV, AbelianDualityAndLifting and its
Part II) are designs on the board, earlier in the merge order; their sections were opened in
`packages/<Name>/design/README.md`. The others were opened on main or at the head of their open
pull request.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes (open head) | yes | (a) sections and stalks, (c) pull-back; its standing hypothesis `S` locally noetherian holds for `Spec G` |
| 1.1 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | yes, at the head of RankGapsOnThickCrosses (§2.28 there) | yes | `etaleGodement_cohomology`, `etaleGodement_functorial` (strict), products one universe higher |
| 1.1 | NeronModelsAndHeights (§1.1(a), by the Dependencies) | yes (open head) | yes | `G_p`, `L_p`, `ι_e` with `T ↦ T^(±1)` |
| 1.1 | CrystalsAndSyntomicWindows (§1.1(a)) | yes (board design) | yes | `ℓ`, `c`, `φ = a⁻¹`, `φ ∘ c = c` |
| 1.1 | AbelianDualityAndLifting (§1.1(a)) | yes (board design) | yes | groups over a base are group objects (its Conventions) |
| 2.2 | HabiroRings §§0.2 and 0.4 | yes (main) | yes | no condition on `I` in 0.2; `W_L/IⁿW_L ≅ E/IⁿE`, complete, in 0.4 |
| 2.2 | SchemeAndStackFoundations §2.11 | yes (main) | yes | `finite_pushforward_exact` |
| 2.2 | SchemeAndStackFoundations Layer 2 (its section on étale direct images along integral morphisms) | yes, at the head of RankGapsOnThickCrosses (§2.27 there) | yes | `finite_pushforward_stalk`; the strict local ring of 2.2(e)(ii) is its case of the structure sheaf of a closed immersion |
| 2.2 | CrystalsAndSyntomicWindowsPartIII (Conventions) | yes (board design) | yes | good test ring: weakly complete, `p` a nonzerodivisor |
| 2.2 | CrystalsAndSyntomicWindows (§1.1(c), (h), (i)) | yes (board design) | yes | `GW`, `G_c`, `L_c`, `ε_∞ = −1` |
| 2.2 | CrystalsAndSyntomicWindowsPartII (§1.2(a), (b), (e), *Lifting*, *Laurent examples*) | yes (board design) | yes | *Lifting*: source `p`-regular with a `p`-basis modulo `p`, target `p`-adically complete; covers the uses in (b), (c), (d) |
| 2.2 | CrystalsAndSyntomicWindowsPartIV (§3.4(d)) | yes (board design) | yes | `P` and `d` at a good test ring with a Frobenius lift |
| 2.2 | AbelianDualityAndLiftingPartII (§1.1(a)) | yes (board design) | yes | (i): complete and separated is weakly complete; `1 − pa` a unit |
| 2.3 | AbelianDualityAndLifting (§1.1(a)); AbelianDualityAndLiftingPartII (§§1.2(c), 3.5(e)) | yes (board designs) | yes | a universal vector extension asks `A` to be an abelian scheme; models |
| 2.3 | CrystalsAndSyntomicWindowsPartIV (§§2.3(c), 3.4(e)) | yes (board design) | yes | `Idx = {1..n} ⊔ {1..n}`; (L1)–(L7), (D1)–(D4), (M1)–(M3) with the numbers the README uses; `D = diag(p, 1)`, `E = diag(1, p)` |
| 2.3 | CrystalsAndSyntomicWindows (§2.3(h), (i)); CrystalsAndSyntomicWindowsPartII (§§1.1(e), 2.4 clause (5)) | yes (board designs) | yes | `pc`, `ṽ`, `dlog`, `x − L(x^(p))` in the route of clause (5) |
| 2.4 | ReductiveGroupsPartII Layer RG2.3 (the section CrystalsAndSyntomicWindowsPartII adds as its Addition 3) | planned: stated in full in the design of CrystalsAndSyntomicWindowsPartII and in its plan for that layer | yes | case `𝔾_aⁿ`, `q = p`: `x − L(x^(p))` onto |
| 2.4 | CrystalsAndSyntomicWindows (§3.4); CrystalsAndSyntomicWindowsPartII (§§2.4, 3.5(e)); AbelianDualityAndLifting (§1.1(b)) | yes (board designs) | yes | (RV) asks a dual pair over a principal ideal domain: `G` is one |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 3.5 | SchemeAndStackFoundations §2.10 | yes (main) | yes | `quasiCoherent_topology_comparison` |
| 3.5 | SchemeAndStackFoundations Layer 2 (Godement section) | yes, as for 1.1 | yes | |
| 3.6 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | stalks need `A` locally of finite presentation: `A` is an abelian scheme in 3.6 |
| 3.6 | CrystalsAndSyntomicWindows (§1.1(d), (f), (i), (j), (k)) | yes (board design) | yes | (k)(iii) is the rule of 3.6(b)(v); its Check is the README's `(0, 1, 0) ↦ (0, 0, 1)` |
| 3.7 | SchemeAndStackFoundations §§2.10 and 2.11; Layer 2 (integral direct images) | yes | yes | |
| 3.7 | the family (AbelianDualityAndLifting §1.1(b); AbelianDualityAndLiftingPartII §3.5(e); CrystalsAndSyntomicWindows §§1.1(d), (j), 3.4; Part II §§2.4, 3.5(e); Part IV §3.4(e)) | yes (board designs) | yes | see C02 for the status of §3.4 |

The dependency check printed `depcheck: 161 roadmaps, 1044 edges, 0 problem(s)`: no UPWARD, CYCLE or
`moved:` line. The section check printed `sections: 0 finding(s)` (it read
DivisorClassesOnSurfacesOverFiniteFieldsPartIII at the head of its open pull request): no CYCLE,
UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

Ownership: I searched main and the open roadmap pull requests for unit `p`-bases, Euler lifts,
coordinate bases, point frames, frames as structures and Weil complexes. No roadmap states these
objects (the Weil complexes of EtaleDualityAndPerverseSheaves §5.11 are complexes of Weil sheaves,
another notion), and no `Suggested.lean` declares a fully qualified name of this file. The search
for `Matches` failed on one open head that the tool could not resolve; the other searches completed.

## Verified sound

- Declarations read: 21 of 21, each compared with its elaborated type and its README statement.
- README targets read: all of 0.8, 1.1, 2.2, 2.3, 2.4, 3.5, 3.6, 3.7 (49 lettered clauses), every
  route, every Check (27) and every example (8); 27 rows recomputed above.
- Pinned declarations located at the pins: the 18 of Tau Ceti and 19 of Mathlib that the README
  names in its routes and *Needs:* lines, all present; the statements of the ones a claim rests on
  were read (the sign of the connecting map, the relative coordinates, the map of fibres of a
  square, the cone criterion, the frame of a Frobenius lift, ind-étale algebras and the strict
  henselisation, Serre vanishing on affines, completeness of the adic completion).
- Locators verified: OAI26TCD 6 of 6 (§1.1, p. 2; §13.2, p. 63; Definition 13.6, p. 65; §13.3.1,
  pp. 68–69; §13.4, pp. 69–70; reference [39], p. 77; printed page numbers read from the running
  heads); Stacks 1 of 1 (Definition 13.9.1, Tag 014E); OAI26lib: 7 files opened of 58
  (ComparisonStatement, Comparison, Frame, EulerLift, WinCmp, Tail, ProbeResolution), every
  declaration name the README gives for them found, and the statements agree (frame, cupMod, cup,
  Euler lift, WinCmp, tail side field by field, the class, the instance with its five class
  arguments and `a + 2*b + 2`).
- Sibling citations checked: 25 rows above, none missing.
- Policy: no pull-request number, no process narrative, no `lemma`, no `set_option`, no gap, no
  "must provide"; the package adds nothing to a supplier and changes nothing outside its folder.
- Filed text: 7 sections compared (with the scope, statuses, conventions, the two notes of §7 and the sources); departures: none. The row `corrected` for §4(e) (the first map of the local resolution, "not the identity") was checked against its findings and is right: at `n = 0`, and when `(pⁿ − 1)A(X.r) = 0`, the filed sentence is false. The filed citations of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2, of GaloisActionOnEtaleCohomology §2.5 and of the addition of RankGapsOnThickCrosses follow their texts to the names these have now (§1.2; the section on the Frobenius fibre sequence, §2.7 at that head; the two sections of SchemeAndStackFoundations Layer 2).

## Not verifiable

- The final texts of the six family suppliers. They exist as designs on the board only, so clause
  letters and law numbers were checked against the designs and may move when those are packaged.
- The section on Lang's theorem that CrystalsAndSyntomicWindowsPartII plans for ReductiveGroupsPartII
  Layer RG2.3: it is written in that design, not yet in ReductiveGroupsPartII.
- 51 of the 58 files of OAI26lib named in the locators were not opened in this pass.
- KT03, p. 541: paywalled, recorded as uncertified; checked only that OAI26TCD §1.1 gives this page.
- The T2 routes of 2.2(c)–(e), 2.3(c)–(d), 2.4(a)–(c), 3.5(a) and 3.6(c) rest on the formal
  library's proofs, which were not built or read in full.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` gives `Frame` (fields `ar`, `geo`, `Φ`, `res`, `comm`), `hs`, `Good`, `cupMod`, `cup` and `EulerLift` the names and field names of github.com/openai/math, `SelmerComplexes/Frame.lean` and `SyntomicCohomology/EulerLift.lean` (Apache-2.0); statements are restated on Mathlib's carriers.
- Scope: 0.8 in an abelian category, the criterion 0.8(c), 2.2(h) and 3.7(g) are the roadmap's own general forms with written routes; the formal library has only their special cases, and no refereed source is cited for them.
- Not tested: six suppliers of this roadmap are board designs without a package text; their citations were read against the designs.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7d26471c96e9e6ff67e9acec80cbc43250ec3e68", "job": "RT-CrystalsAndSyntomicWindowsPartVI~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
