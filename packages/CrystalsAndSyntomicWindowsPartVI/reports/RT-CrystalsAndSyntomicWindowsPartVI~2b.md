<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48297#issuecomment-8150749670 -->
Red team round 2 pass b (claude) of cc7530d

Verdict: accepted

**Source independence:** 8 passages compared with 3 sources (OAI26TCD five, OAI26lib two, Stacks one), none shared (longest common run 5 words, a mathematical term); largest share OAI26lib, 8 of 15 locator groups (one block of files and declarations per section); contents compared with OAI26lib through the folders its locators name: independent (Layer 0 has no folder; SyntomicCohomology is spread over 2.2–3.7; the order 1.1, 2.2, 2.3, 2.4, 3.5, 3.6, 3.7 is forced by the needs lines of 2.3, 2.4, 3.5, 3.6, 3.7).

**Research link:** 3.7 is the comparison that the OpenAI formal library (2026) uses in place of the syntomic comparison of Kato and Trihan (2003) for the Birch and Swinnerton-Dyer formula over function fields when one primary part of Ш is finite; rests on README 3.7 and OAI26TCD §1.1 (line 50), §13.2, both read, and OAI26lib ComparisonStatement.lean, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, lean/OAI, commit 25d68c0, not refereed), which carries frames, Euler lifts, the window and the comparison. Field: arithmetic geometry. Authors (OpenAI) do not match the pull request's author. KT03 (Invent. Math. 153, 2003, as OAI26TCD reference [39] gives it) is provenance only.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. One small correction and two format notes, none blocking. All six remarks
of round 1 are repaired at this head and no repair introduced an error. The whole README and all 21
declarations of `Suggested.lean` were read again; the mathematics was recomputed (tables below);
every supplier citation was resolved again, three of them (CrystalsAndSyntomicWindowsPartIII,
CrystalsAndSyntomicWindowsPartIV, NeronModelsAndHeights) for the first time against the texts of
their open pull requests instead of their designs. I ran no Lean.

Source independence: 8 passages compared with 3 sources (OAI26TCD five, OAI26lib two, Stacks one), none shared (longest common run 5 words, a mathematical term); largest share OAI26lib, 8 of 15 locator groups (one block of files and declarations per section); contents compared with OAI26lib through the folders its locators name: independent (Layer 0 has no folder; SyntomicCohomology is spread over 2.2–3.7; the order 1.1, 2.2, 2.3, 2.4, 3.5, 3.6, 3.7 is forced by the needs lines of 2.3, 2.4, 3.5, 3.6, 3.7).

Research link: 3.7 is the comparison that the OpenAI formal library (2026) uses in place of the syntomic comparison of Kato and Trihan (2003) for the Birch and Swinnerton-Dyer formula over function fields when one primary part of Ш is finite; rests on README 3.7 and OAI26TCD §1.1 (line 50), §13.2, both read, and OAI26lib ComparisonStatement.lean, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, lean/OAI, commit 25d68c0, not refereed), which carries frames, Euler lifts, the window and the comparison. Field: arithmetic geometry. Authors (OpenAI) do not match the pull request's author. KT03 (Invent. Math. 153, 2003, as OAI26TCD reference [39] gives it) is provenance only.

## Earlier findings, one by one

Round 1 raised no finding; it raised four small corrections (two of them the same remark) and two
format notes. Each is checked here at this head.

| round 1 remark | state | the passage at this head |
|---|---|---|
| pass a C01 and pass b C01 (the Layer 2 example of the zero group displays an exact sequence all of whose terms vanish) | repaired | Layer 2, Examples, second item (lines 855–857): "For the zero group the index set is empty (`n_A = 0`, so `I = ∅`), hence `M̄ = 0`, `Q̄ = 0` and `liftP = 0`: every term of the local resolution, and of the complex … of the square …, is `0`." Recomputed: `I = ∅` gives `M = 0`; `0 → M → Q → A(X.r) → 0` with `A = 0` gives `Q = 0`. True. |
| pass a C02 (3.7(g) calls the Artin–Schreier statement a theorem of its home without the condition its home gives it) | repaired | 3.7(g) (lines 1203–1204): "the Artin–Schreier statement of CrystalsAndSyntomicWindows §3.4 (there given the degree of Verschiebung, AbelianDualityAndLifting §3.5(c))"; the contract for §3.4 (lines 1478–1480) says the same, and the Conventions list AbelianDualityAndLifting §§1.1, 3.5 (line 122). Checked at the supplier: its §3.4 has "the headline T2 given the class of AbelianDualityAndLifting §3.5(c)", and that §3.5(c) is the degree `(pⁿ)^(dim A)` of Verschiebung, proved there from its own homes. The repair does not make (g) conditional on an open statement. |
| pass b C02 (the route of 2.2(e)(ii) takes a ring identity from a section that states stalks of direct images) | repaired | Route of 2.2(e)(ii) (lines 626–631): "applied to the structure sheaf of `Spec S`: its direct image has sections `T′ ⊗_T S` on an affine étale `Spec T′ → Spec T`, so its stalk at `y` … is the strict local ring of `T` at `y` tensored with `S`, while by that section it is the stalk at `x`, one factor for the one lift". Checked against the section at the head of RankGapsOnThickCrosses (`finite_pushforward_stalk`: the stalk of `f_*F` for finite `f` is the product over the geometric lifts with the same field); a closed immersion is finite and universally injective, so one lift. Instance `T = ℤ_p`, `S = 𝔽_p`: `ℤ_p^sh ⊗ 𝔽_p = 𝔽̄_p`, the strict local ring of `𝔽_p`. True. |
| pass b N01 (the letter `c` for `GW → G_c`) | repaired | Conventions (lines 85–86): "`c` also denotes the map `GW → G_c` induced by `ℤ → W` (CrystalsAndSyntomicWindows §1.1(h)), as in `ιᵥ(c(P_ik))` of 3.6(b)(v)". The supplier's §1.1(h) has that map. |
| pass b N02 ("beside §RG2.3.7") | repaired | Contract for ReductiveGroupsPartII (lines 1546–1549): "at the end of that layer (after §RG2.3.10); it contains §RG2.3.7(a) … as a case (after `x ↦ x⁻¹`)". On main §RG2.3.10 is the last section of Layer RG2.3 and §RG2.3.7 is "Lang's theorem and lifting". |

No repair changed a statement, a Lean declaration or a section id.

## C01 — The Check on the constant concludes that the `2b` is used, but its instances do not show it

A reader of the first Check of 3.7 (lines 1285–1289) is told "So both the `2b` and the `+ 2` are
used", and looks in the instances for one where `a + b + 2` is not enough. There is none: the
instance `a = 0`, `b = 1`, `n = 1` refutes `C = a + b = 1` (`j = 1`, `⌊j/2⌋ = 0 < b·n`), but
`C = a + b + 2 = 3` passes it (`j = 3`, `⌊3/2⌋ = 1 ≥ b·n = 1`, `a·n = 0 ≤ 3`, `j ≥ 2`), and the two
instances with `a = b = 0` test only the `+ 2`. In general `a + b + 2` satisfies `b·n ≤ ⌊j/2⌋`
whenever `b ≤ a + 2`. The conclusion is true, and one more instance shows it: `a = 0`, `b = 3`,
`n = 1`, where `C = a + b + 2 = 5` would allow `j = 5` with `⌊j/2⌋ = 2 < b·n = 3`, while
`C = a + 2b + 2 = 8` gives `⌊j/2⌋ ≥ 4 ≥ 3`. Adding that instance (or replacing the first one by it)
makes the sentence follow from what precedes it. No statement changes: the side conditions of
3.7(f) are computed correctly in its route.

## N01 — "the case `n = 0` is the empty power" in the route of 3.6(a)

In the route of 3.6(a) (line 1066) the base case of the induction is called "the empty power". For
`n = 0` the system is `X ↦ (I → T/p⁰T) = 0`, the zero system, whatever `I` is (the second Check of
3.6 says `T_0 = 0`); "the empty power" reads as `I = ∅`. "the case `n = 0` is the zero system" would
say it.

## N02 — One line of `Suggested.lean` is longer than 100 characters

Line 24 of the module docstring has 114 characters.

## Declarations of `Suggested.lean` (21), with the values computed

The section, variable and instance context: the file has no `variable` line; every declaration
carries its own binders (`{C : Type u} [Category.{v} C] [Abelian C]` in Layer 0; explicit rings in
Layer 2). The elaborated types listed for the 21 declarations were compared with the README; none
has lost a binder.

| declaration | README | instances tried and values | result |
|---|---|---|---|
| `fibreδ` (def, real body) | 0.8(a) | `f : 0 → ℤ[0]`: fibre is `ℤ` in degree 1, `δ(1) = [(0, −1)] = −1`; pins: the class of `y` goes to the class of `inr y`, and `inr b = (0, −b)` in relative coordinates | sign as the README |
| `Frame` | 0.8(b) | fields `ar`, `geo`, `Φ`, `res`, `res ≫ Φ = res` | same |
| `Frame.weil` | 0.8(b) | cocone of `𝟙 − Φ`; for the point frame `B → B` in degrees 0, 1 | same |
| `Frame.hs` | 0.8(b) | `lift (𝟙 − Φ) res 0`, legal because `res ≫ (𝟙 − Φ) = res − res = 0` | same |
| `Frame.Good` | 0.8(b) | `(ℤ, ℤ, id, id)`: `coker(id − φ) = ℤ`, `2` not onto, not good; `(ℚ, ℚ, id, id)`: good | same |
| `Frame.Hom` | 0.8(b) | two squares, `res` and `Φ` | same |
| `Frame.cupMod` | 0.8(b) | degrees `i → i + 1 → i + 2`; the inverse exists by `hF n hn` | same |
| `Frame.cup` | 0.8(b) | `cupMod` then `H(fst)` | same |
| `Frame.cup_comp_δ` | 0.8(b) | on cochains: `b` lifts `c`, `db = im e`; `d(0, −b) = (0, db)`, so `∂δ[c] = [(0, e)] = −δ∂[c]`; two fibre connecting maps in `cupMod`: `(−1)² = 1`; `H(res)`, `H(hs ⫽ n)⁻¹`, `H(π)` commute with `∂`; the index hypotheses `i + 1 = i'`, `j + 1 = j'` have the form of the relation of `ComplexShape.up ℤ` | true, no sign |
| `Frame.good_iff` | 0.8(c) | `fibre(hs ⫽ n) ≅ (fibre hs) ⫽ n`: fourth components `ux′ − ny + dy′` and `ny − ux′ + dy″` agree under `y″ = −y′`; `Y = ℤ[0]`, `n = 2`: `H¹(Y ⫽ 2) = ℤ/2 ≠ 0` and `2` is not an automorphism of `H⁰(Y)`; `Y = ℚ[0]`: both sides hold | true |
| `Frame.good_two_out_of_three` | 0.8(d) | the fibres of `hs` form a degreewise short exact sequence; five lemma for `n` on the long exact sequence, three cases | true |
| `pointFrame` (def, real body) | 0.8(e) | `single 0` of `A`, `B`, `φ`, `r`; `comm` by functoriality | same |
| `pointFrame_good_iff` | 0.8(e) | `fibre hs` is `A → B → B` with `±r`, `±(id − φ)`: cohomology `ker r`, `ker(id − φ)/im r`, `coker(id − φ)`; `(ℚ, ℚ, r = 0, id)`: `ℚ, ℚ, ℚ`, good; `(ℤ/ℓ, ℤ/ℓ, id, id)`: `0, 0, ℤ/ℓ`, `ℓ = 0` on it, not good; zero objects: both sides hold | true |
| `Matches` | 0.8(f) | `∃ e : X ≅ Y, f ≫ e = e ≫ g`; reflexive, symmetric | same |
| `fibre_matches_of_shortExact` | 0.8(f)(i) | `u = (l, j)`; `(x, y) ↦ (ix, (y, 0))` is a chain map since `u(ix) = (κx, 0)`; cokernel `fibre(id_Z)`; `Z = 0`: `fibre(A → P) ≃ T = fibre(T → 0)`; `T = 0`: `P = Q`, `fibre(i)` and `fibre(0 → Z)` both `≃ Z[−1]` | true |
| `fibre_matches_shift` | 0.8(f)(ii) | `H¹(Z) = ker H¹(γ)`, `H²(Z) = coker H¹(γ)`; `H¹(fib) = ker H¹(α) = ker d⁰`; `H² = ker d¹/im d⁰`; `H³ = N²/im d¹`; all others `0` on both sides by `hT`, `hM`, `hB`, `hN` | true |
| `IsUnitPBasis` | 2.2(b) | `S = 𝔽_p[T, T⁻¹]`, `t = T`: every element is `Σ_(i<p) c_i^p T^i` once; `S = 0`: holds; a non-reduced `S`: `c ↦ c^p` not injective, fails, as it should | same as CrystalsAndSyntomicWindowsPartII §1.2(a) |
| `IsReduction` | 2.2(a) | onto with kernel `(p)`; `ℤ_p → 𝔽_p` | same |
| `IsCoordBase` | 2.2(b) | `GW → G`, `τ = T`: reduction, `p` regular, `T` a unit `p`-basis | same |
| `EulerLift` (structure, no sorry) | 2.2(b) | every clause of the README is a field; `δ_S` is data with `δ_S t = t`; local lift at `∞`: `sτ = t⁻¹`, `δ_∞(t⁻¹) = t⁻¹`, `σ(t⁻¹) = (t⁻¹)^p`; `L_c` is `p`-adically complete because "periodic" is the `p`-adic notion of the supplier's §1.1(g) (for every `n` some iterate fixes the element modulo `pⁿ`), not "fixed by an iterate" | same |
| `EulerLift.exists_indEtale` | 2.2(h) | relative Frobenius of an étale algebra is bijective, so `B_i = ⊕ B_i^p t^e`; filtered colimits keep existence and uniqueness of the expansion; completion of the colimit: `p x̃_m ∈ p^m T∞ ⇒ x̃_m ∈ p^(m−1) T∞`; `B = 0`: the zero ring is an Euler lift; all rings in one universe, as `TauCeti.Algebra.IndEtale` requires | true |

Headline theorems of the README: the comparison (3.7(e), (g)), the local resolution (2.4(e)), the
window (3.6(b)) and frames (0.8(b)–(d)). The fourth is stated. The first three are named in the
module docstring with the missing carriers; at the pins I found abelian schemes
(`TauCeti.AlgebraicGeometry.AbelianScheme`), weak completions (`TauCeti.Dagger.weakCompletion`),
Godement resolutions on topological spaces and `CategoryTheory.NatTrans.resolution`, and no
universal vector extension, model, package or Godement object on the étale site, as the docstring
says. Padding: none by the one-tactic probe (no restated definition, no boundary case, no mirror of
a Check, no `example`, no `#check`). No `lemma`, no `set_option`, no sorry'd data. No declaration
has a near match in the pinned libraries, and no open roadmap declares one of these fully
qualified names (the two other `structure Frame` of open roadmaps are in their own namespaces and
are other objects).

## README targets, with the values computed

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.8(a) differential, sign | `f : 0 → ℤ[0]` | `d(x, y) = (dx, fx − dy)` squares to `0`; `δ(1) = −1` | agrees with the pins | none |
| 0.8(a) `∂δ = −δ∂_Y` | cochain chase | `[(0, e)]` against `[(0, −e)]` | holds | none |
| 0.8(e) and its Checks | four point frames | `(0, 0, ℤ)`, `(0, 0, ℚ)`, `(ℚ, ℚ, ℚ)`, `(0, 0, ℤ/ℓ)` | Checks right | none |
| 1.1(d) | route | `W ⫽ n = (B → B² → B)`, `H² = B/(nB + (id − φ)B) = 0` | true | none |
| 1.1(j) sequence | general; `S = T`, `d = id` | each exactness recomputed from the four hypotheses; `0 → 0 → X → Q → 0 → 0` with `loc` bijective | true | none |
| 1.1(j) cospans | `s = (x, e)` | `right H⁰(d)(u, e) = q(res u) = loc u`; `(0, e)` with `H⁰(inc) e = 0` gives `e = 0` | hypotheses hold | none |
| 1.1(j) boundary Check | `0 → ℤ`, `id_ℤ`, `ℤ → 0` | `∂b = [(0, 1)]`, `δz = [(0, −1)]` | `−∂b = δz` | none |
| 2.2(a) Jacobson radical | `1 + px` | inverse `Σ pⁿ(−x)ⁿ`, linear growth; supplier: `1 − pa` a unit | true | none |
| 2.2(b) `δσ = pσδ` | two maps to `T[ε]/ε²` | both ring maps; reductions `ρ(x)^p + 0·ε`; at `sτ` both `(sτ)^p + εp(sτ)^p` | true | none |
| 2.2(c) | `δ` under `ψ` | `ψδ_S(Σ c_i^p t^i) = Σ i ψ(c_i)^p t′^i = δ_S′ψ(…)` | compatible | none |
| 2.2 Check (h) | strict henselisation of `k[T, T⁻¹]` at `T = 1` | local domain of dimension 1; in a Jacobson ring `(0)` would be the maximal ideal | not of finite type | none |
| 2.3(a) | split case | `liftP_n a = (0, pⁿa)`; reduction of `liftP_(n+1) a` is `p·liftP_n a` | true | none |
| 2.3(c) | laws (L4)–(L7) at the head of CrystalsAndSyntomicWindowsPartIV | `∇(Dx − Pσx) = ∇Dx − Vσ∇Dx`; `VD = PED = pP` | square commutes | none |
| 2.3(d)(1), (2) | `D ≡ pr_vec`, `E ≡ pr_Lie` modulo `p` | `ν(Vσx) = P₁(pr_Lie (νx)^(p)) = F((νx)^(p))`; `d₁ ins v = −P₁((νv)^(p))` | true | none |
| 2.3(d)(3), (4), (6) | laws (M2), (M1), (M3) at that head | same statements, `δ′∘r′ = 0` holds for `r′ = Frob∘r` | true | none |
| 2.4(a) | `x − Lx^(p) = c` over a separably closed field | étale homomorphism of `𝔾_aⁿ`, open image, onto; étale fibre has a rational point; then Hensel | true | none |
| 2.4(d) | `F = 0, G = ℤ, H = ℤ/p`, `n = 2`; `n = 0, 1` | hypothesis holds, `p²w = p` has no solution | injectivity needed | none |
| 2.4(e)(i), (iii), (iv) | the three uses of (d) | (i) `g = 0`: every `y ≡ bot x` mod `p`; (iii) `f = 0`: `q = pⁿw`; (iv) `gf = 0` is `∇d = bot θ` | true | none |
| 2.4(e) first map | `n = 0`; `(pⁿ − 1)a ≠ 0` | `liftP = point̄⁻¹`; `point̄ liftP a = pⁿa ≠ a` | as stated | none |
| 3.5 Checks | `Γ(U, ℤ) ⊕ ℤ`; `Spec 𝔽_p`; constant presheaf | `(0, 1) ↦ 0`; `H¹ = ℤ/p`; `(ℤ/p)²` against `ℤ/p`, and `0` against `ℤ/p` on the empty chart | true | none |
| 3.6(b)(i) | `j > 0`; `j = 0`, `g = 1` | coefficients `k < j` and `k > −j` vanish, so `g = 0`; at `j = 0`, `H⁰ ≠ 0` | `j > 0` needed | none |
| 3.6(b)(iii) | kernel and image of `read_j` | `read_j(ιg) = g_k − g_k`; converse with the `g` of the route, both ends below `j` | bijection | none |
| 3.6(b)(v) | end `∞` written out; `p = 2`, `n = 1`, `j = 2`, `P = −T` | coefficient `−l` at `∞` is `Σ e_(l − pl′) a_W(y_(∞, −l′))`; terms with `|l′| ≥ j` have `|l − pl′| ≥ (p − 1)j + 1 > bn`; Check: `(a_W x(−1), 0, a_W x(0))` both ways | true, also at `p = 2` | none |
| 3.6(d) | `I = ∅` | square's complex `0`; WinCmp iff `X` acyclic | true | none |
| 3.7(c)(iii) on deep | `(y, b)` deep in `Z` | `q ∈ B` with `d̄q = y`; `bot̄ θ̄q = bot̄ b`, `bot̄` injective on tails | onto | none |
| 3.7(e) against the source | the class | `∃ C, ∀ n > 0, ∀ j ≥ Cn, ∀ d`, weights `p` then `1`, `geo ⫽ pⁿ`, `Φ ⫽ pⁿ` (OAI26lib lines 27–37) | same quantifiers | none |
| 3.7(f) steps (2), (3) | `κ = point∘lift`; `N` | `= pⁿ`; `d⁰ = (top, left)`, `d¹ = right − bot`, the square's complex | shift by one | none |
| 3.7(f) side conditions | `(a, b, n) = (0, 1, 1), (0, 3, 1), (0, 3, 2)` | `C = a + 2b + 2`: `⌊j/2⌋ = 2, 4, 8 ≥ bn = 1, 3, 6`; `C = a + b + 2`: passes at `(0, 1, 1)`, fails at `(0, 3, 1)` (`2 < 3`) and `(0, 3, 2)` (`5 < 6`) | constant right; the Check's instance does not isolate `2b` | C01 |
| 3.7(g) | status of the five inputs at their homes | (Cart), (RV) with no class; Artin–Schreier given the degree of Verschiebung, a theorem of its home | true as stated | none |

## Supplier citations of the sections

CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII, AbelianDualityAndLifting and
AbelianDualityAndLiftingPartII are board designs, earlier in the merge order; the others were
opened on main or at the head of their open pull request.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes (open head) | yes | (a) sections and stalks, (c) pull-back |
| 1.1 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | yes, at the head of RankGapsOnThickCrosses | yes | `etaleGodement_cohomology`, `etaleGodement_functorial` (strict), `etaleGodement_structureSheaf`; products one universe higher |
| 1.1 | NeronModelsAndHeights (§1.1(a)) | yes (open head) | yes | `G_p`, `L_p`, `ι_e` with `T^i ↦ T^(±i)` |
| 1.1 | CrystalsAndSyntomicWindows (§1.1(a)) | yes (design) | yes | `ℓ`, `c`, `φ∘c = c` |
| 1.1 | AbelianDualityAndLifting (§1.1(a)) | yes (design) | yes | groups over a base |
| 2.2 | HabiroRings §§0.2 and 0.4 | yes (main) | yes | no condition on `I`; `W_L/IⁿW_L ≅ E/IⁿE`, complete, `I` finitely generated |
| 2.2 | SchemeAndStackFoundations §2.11 | yes (main) | yes | `finite_pushforward_exact` |
| 2.2 | SchemeAndStackFoundations Layer 2 (its section on étale direct images along integral morphisms) | yes, at the head of RankGapsOnThickCrosses | yes | `finite_pushforward_stalk`, geometric points with algebraically closed fields |
| 2.2 | CrystalsAndSyntomicWindowsPartIII (Conventions) | yes (open head) | yes | good test ring: weakly complete at `p`, `p` a nonzerodivisor |
| 2.2 | CrystalsAndSyntomicWindows (§1.1(c), (h), (i)) | yes (design) | yes | `GW`, `G_c`, `L_c` complete, `ε_∞ = −1` |
| 2.2 | CrystalsAndSyntomicWindowsPartII (§1.2(a), (b), (e), *Lifting*, *Laurent examples*) | yes (design) | yes | |
| 2.2 | CrystalsAndSyntomicWindowsPartIV (§3.4(d)) | yes (open head) | yes | names `TauCeti.DisplayFrame.ofFrobeniusLift` for the frame of the lift |
| 2.2 | AbelianDualityAndLiftingPartII (§1.1(a)) | yes (design) | yes | (i): complete and separated is weakly complete; `1 − pa` a unit |
| 2.3 | AbelianDualityAndLifting (§1.1(a)) | yes (design) | yes | |
| 2.3 | AbelianDualityAndLiftingPartII (§§1.2(c), 3.5(e)) | yes (design) | yes | a universal vector extension asks an abelian scheme, `n` its relative dimension; models |
| 2.3 | CrystalsAndSyntomicWindowsPartIV (§§2.3(c), 3.4(e)) | yes (open head) | yes | `Idx_m = {1..n} ⊔ {1..n}`; (L1)–(L7), (D1)–(D4), (M1)–(M3) with the numbers used here; `red`, `pt` |
| 2.3 | CrystalsAndSyntomicWindows (§2.3(h), (i)) | yes (design) | yes | `pc`, `ṽ` |
| 2.3 | CrystalsAndSyntomicWindowsPartII (§§1.1(e), 2.4 clause (5)) | yes (design) | yes | `dlog`; `x − L(x^(p))` |
| 2.4 | ReductiveGroupsPartII Layer RG2.3 (the section that CrystalsAndSyntomicWindowsPartII adds as its Addition 3) | the layer on main; the section in the design of CrystalsAndSyntomicWindowsPartII | yes | case `𝔾_aⁿ`; not yet in ReductiveGroupsPartII (see Not verifiable) |
| 2.4 | CrystalsAndSyntomicWindows (§§2.3(h), (i), 3.4) | yes (design) | yes | Artin–Schreier headline, clauses (1)–(3) |
| 2.4 | CrystalsAndSyntomicWindowsPartII (§§2.4, 3.5(e)) | yes (design) | yes | (Cart), (RV) |
| 2.4 | AbelianDualityAndLifting (§1.1(b)); AbelianDualityAndLiftingPartII (§1.2(c)) | yes (designs) | yes | dual pairs; abelian scheme |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes (open head) | yes | |
| 3.5 | SchemeAndStackFoundations §2.10 | yes (main) | yes | `quasiCoherent_topology_comparison` |
| 3.5 | SchemeAndStackFoundations Layer 2 (Godement section) | yes, as for 1.1 | yes | |
| 3.6 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes (open head) | yes | stalks are points over strict localisations |
| 3.6 | CrystalsAndSyntomicWindows (§1.1(d), (f), (i), (j), (k)) | yes (design) | yes | readings, supports, windows |
| 3.7 | SchemeAndStackFoundations §§2.10 and 2.11; Layer 2 (integral direct images) | yes | yes | |
| 3.7 | AbelianDualityAndLifting (§1.1(b)); AbelianDualityAndLiftingPartII (§3.5(e)); CrystalsAndSyntomicWindows (§§1.1(d), (j), 3.4); CrystalsAndSyntomicWindowsPartII (§§2.4, 3.5(e)); CrystalsAndSyntomicWindowsPartIV (§3.4(e)) | yes | yes | |

Comparison-only citations, also opened: SelmerIwasawaCohomology §2.21, ArithmeticGaloisDuality
§D7.7, PurityForFlatCohomology §2.1 and SchemeAndStackFoundations §§2.2, 2.6 on main;
NeronModelsAndSemistableAbelianVarietiesPartII §1.9 on main (it lifts an étale algebra along a
quotient, Stacks 04D1); DivisorClassesOnSurfacesOverFiniteFields §§5.3 and 10.7 at its open head;
the section on the Frobenius fibre sequence that DivisorClassesOnSurfacesOverFiniteFieldsPartIII
adds to GaloisActionOnEtaleCohomology Layer 2, at that head. All exist under the names cited.

The dependency check printed

    depcheck: 157 roadmaps, 1032 edges, 0 problem(s)

with no UPWARD, CYCLE or `moved:` line. The section check printed

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The package adds nothing to a supplier (its list of additions is empty) and changes nothing outside
its folder. Citations of the form the tools misread: none (every list of another roadmap's sections
carries the roadmap's name and a section sign). No gap, no "must provide".

## Verified sound

- Declarations read: 21 of 21, each against its elaborated type and its README statement.
- README targets read: 0.8, 1.1, 2.2, 2.3, 2.4, 3.5, 3.6, 3.7 with every route, the 27 Checks and
  the 8 examples; 29 rows recomputed above. Checks tested: 27; one whose conclusion outruns its
  instances (C01), none false, none vacuous.
- Pinned declarations: every dotted library name of the README was searched at the pins and found
  (the five not found are this roadmap's own); the statements a claim rests on were opened: the
  sign of the connecting map of the cocone, the relative coordinates, the frame of a Frobenius
  lift (`p` regular and in the Jacobson radical), ind-étale algebras (one universe).
- Locators verified: OAI26TCD 6 of 6 (§1.1, p. 2, line 50; §13.2, p. 63, line 3135; Definition
  13.6, p. 65, line 3215; §13.3.1, pp. 68–69, lines 3399–3433; §13.4 and equation (13.4), pp.
  69–70, lines 3445–3468; reference [39], p. 77, line 3845; printed page numbers read from the
  running heads); Stacks 1 of 1 (Definition 13.9.1, Tag 014E, line 1441); OAI26lib: the class of
  the comparison (ComparisonStatement.lean), read in full.
- Sibling citations checked: 29 rows above and 9 comparison-only citations, none missing.
- Policy: no pull-request number, no process narrative, no machine path, no `lemma`, no
  `set_option`.
- Filed text: 7 sections compared (with the scope, the statuses, the conventions, the two notes of §7 and the sources); departures: none. The first map of the local resolution (filed §4(e), board issue 45406) is carried as corrected in an earlier round ("a lift followed by `pⁿ`", with the cases where it equals the identity), and the correction is right: at `n = 0` the map is the inverse of `point̄`. The filed citations of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2, of GaloisActionOnEtaleCohomology §2.5 and of the addition of RankGapsOnThickCrosses follow their texts to the names these have now.

## Not verifiable

- The final texts of CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII,
  AbelianDualityAndLifting and AbelianDualityAndLiftingPartII: they exist as designs only, so
  clause letters were checked against the designs and may move when those are packaged.
- The section on Lang's theorem over a strictly henselian ring: it is written in the design of
  CrystalsAndSyntomicWindowsPartII and is not yet in ReductiveGroupsPartII.
- The files of OAI26lib other than ComparisonStatement.lean were not opened in this pass; the
  T2 routes of 2.2(c)–(e), 2.3(c)–(d), 2.4(a)–(c), 3.5(a) and 3.6(c) rest on that library's proofs,
  which were not built.
- KT03, p. 541: paywalled, recorded as uncertified; checked only that OAI26TCD §1.1 gives this
  page for this statement.
- The folder listing of OAI26lib was not opened; the comparison of arrangement used the folders
  that its locators name.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` gives `Frame` (fields `ar`, `geo`, `Φ`, `res`), `hs`, `Good`, `cupMod`, `cup` and `EulerLift` the names of github.com/openai/math (SelmerComplexes/Frame.lean, SyntomicCohomology/EulerLift.lean, Apache-2.0); statements are restated on Mathlib's carriers.
- Scope: 0.8 in an abelian category, the criterion 0.8(c), 2.2(h) and 3.7(g) are the roadmap's own general forms with written routes; the formal library has their special cases, and no refereed source is cited for them.
- Not tested: four suppliers of this roadmap are board designs without a package text; the arrangement was compared with OAI26lib through the folders its locators name, not its full listing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "cc7530da0b4cf809f389f593be4880e04c3f8b1c", "job": "RT-CrystalsAndSyntomicWindowsPartVI~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
