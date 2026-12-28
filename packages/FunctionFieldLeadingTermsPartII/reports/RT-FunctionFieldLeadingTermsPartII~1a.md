<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48502#issuecomment-8153801372 -->
Red team round 1 pass a (claude) of a6e2542

Verdict: needs_changes

**Source independence:** 14 passages compared with 3 sources (OAI26TCD: Definition 13.6, the proof of Lemma 13.7 on pp. 65–66, §1.2, §13.2.1; MilneADT: I 3.8, II 5.5, III 9.2; OAI26lib: the declarations behind 1.1, 1.4(b), 3.9(a), 3.9(b), 4.13 and 1.5(c), and the assembly file), none shared beyond phrases the mathematics forces (at most six consecutive words, "open subgroup of fiberwise identity components", OAI26TCD line 3216); largest share OAI26lib, 23 of about 50 locators; contents compared with OAI26lib's folders: independent (its SelmerComplexes folder is spread over Layers 1–3 and its Heights folder over Layers 1–2; Layer 4 covers SelmerFiltrations because 4.14–4.20 feed only 4.21); no table, figure or list is taken over.

**Research link:** The two packages are the arithmetic inputs of the leading-term formula (1.1) of the OpenAI manuscript (2026), Lemma 13.7, for abelian varieties over global function fields; the description of Ш over an open curve is Milne (2006), II 5.5 and III 9.2. Rests on the README's Provenance section and on OAI26TCD and MilneADT as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for the OpenAI collection, whose files state all four headlines (six files read at commit 25d68c0). Field: arithmetic geometry. No cited author matches the pull request's author. The added unit rests on Milne, Arithmetic Duality Theorems (BookSurge, 2006).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The needs lines cite eight sibling roadmaps in a parenthetical form (`Name (its section §1.1, clause (g))`) that the section check does not read, so those supplier edges are lost

   Why it matters. The needs lines are what the tools read to resolve supplier sections and to order the
   merge. A citation they do not read is never checked: if CrystalsAndSyntomicWindowsPartVI renumbers its
   §1.1, or a sibling drops a section, nothing reports it for this roadmap, and nothing holds this roadmap
   behind those suppliers on the strength of its needs lines. This is the defect of a shorthand for another
   roadmap's sections, in a new spelling, and the Conventions bullet "Citations of other roadmaps"
   (lines 143–149) prescribes it for FunctionFieldLeadingTerms, CrystalsAndSyntomicWindows,
   CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartVII, AbelianDualityOnTori,
   AbelianDualityOnToriPartII, AbelianDualityAndLifting and NeronModelsAndHeightsPartII: about sixty
   citations on twenty-two needs lines.

   How I know. The section check, run on the README as it stands, reports that it read citations of two
   roadmaps not on main, NeronModelsAndHeights and DivisorClassesOnSurfacesOverFiniteFieldsPartIII: exactly
   the two that the needs lines cite in the usual form (`NeronModelsAndHeights §1.1`). It does not mention
   AbelianDualityOnTori, AbelianDualityOnToriPartII or AbelianDualityAndLifting, which are open pull
   requests of the roadmap repository and are cited on the needs lines of 1.5, 2.7, 2.8, 2.24, 3.9, 3.11,
   3.12, 4.14 and 4.16. I then rewrote two citations only, in a copy of the README: in 1.5,
   `AbelianDualityOnTori (its section §1.5, clause (a))` as `AbelianDualityOnTori §1.5`, and in 1.1,
   `CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (g))` as
   `CrystalsAndSyntomicWindowsPartVI §1.1`. The same check then reads AbelianDualityOnTori and
   CrystalsAndSyntomicWindowsPartVI at the heads of their open pull requests as well, still with no
   finding. So the usual form resolves, and the parenthetical form is simply skipped.

   Smallest repair. Write each such citation as the Dependencies paragraphs of the same README already do:
   the roadmap's full name, the sign, the id, and the clause in parentheses after it, for example
   `CrystalsAndSyntomicWindowsPartVI §0.8 (clause (a)) and CrystalsAndSyntomicWindowsPartVI §1.1 (clauses
   (h)–(j))`, `CrystalsAndSyntomicWindowsPartVII §§1.1, 2.2 and 2.3`, `AbelianDualityOnTori §§2.14 and 3.9`;
   and delete or rewrite the Conventions bullet that prescribes the parenthetical form. Tested on the two
   instances above: both resolve with no finding. Where a rewritten citation names a roadmap that is not
   yet a pull request of the roadmap repository, the check may hold it until that supplier arrives; that is
   the true state of the dependency and should be shown, not hidden.

**Summary.** One finding (P2), two small corrections and two format notes. The mathematics I could
compute is sound: every worked example, Check and numerical witness was recomputed and agrees with its
statement, the one Lean theorem is true as typed and says what 1.5(c) says, the supplier addition is
correct and placed by the rule, and the filed text is carried without departure. The finding is about
how the needs lines cite the sibling roadmaps: the form chosen makes those citations invisible to the
content repository's section check.

## C01 — The id 6.16 of the new unit of NeronModelsAndSemistableAbelianVarieties is also the id of the unit DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds to the same layer

Layer 6 of NeronModelsAndSemistableAbelianVarieties ends at `### 6.15` on main, so 6.16 is the next free
id and the unit is numbered by the rule. But the package of
DivisorClassesOnSurfacesOverFiniteFieldsPartIII, and its open pull request of the roadmap repository,
add `### 6.16 The localization description over a Dedekind scheme of finite type over ℤ` to the same
layer. The second to merge renumbers its addition and its citations. Since
DivisorClassesOnSurfacesOverFiniteFieldsPartIII is a supplier of this roadmap (3.10, 3.12 and the new
unit itself rest on it), it is this roadmap's unit that will move, to 6.17, with the seven places of the
README that write `§6.16` (3.10 route, the Statuses bullet, Provenance (iv), Scope, the Layer 3
Dependencies, the contracts, the references). Until then a reader who opens §6.16 at the head of that
pull request finds the other statement. The unit's own text cites the other unit by its title, which is
right.

## C02 — Clause (d) of the new unit and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(b) state the same identification, and the route of 3.10 needs only the second

For a window `U` and an abelian scheme over `U`, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3,
clause (b), already says that `H¹(U, G) → H¹(K, A)` is injective with image the classes trivial at the
places of `U`, and that `Ш(A/K)` is the subgroup of classes trivial at the places outside `U`. The route
of 3.10 (lines 733–737) is complete from that clause; the sentence "The same identification is the
abelian-scheme case, clause (d), of … §6.16" and the entry on the needs line add a second provider of
the same step. The unit's clauses (a)–(c), with component groups, are new and belong where they are put;
the filed text asks for the unit with its abelian-scheme case, so it stays. It would help an implementer
to say in 3.10 that the route rests on §2.3(b) and that the new unit is the general form beside it (as
the Scope section says of §6.4b), so that the needs line does not read as two independent inputs.

## N01 — Supplier sections used only by a Check are not marked as such

The Checks of 1.2 (AbelianDualityOnTori §1.5, clauses (a) and (c)), 1.3 and 3.12 (AbelianDualityOnTori
§2.8, clause (c)) and 4.18 (CrystalsAndSyntomicWindowsPartVII §2.2, clause (f)) use sections their needs
lines do not list. One phrase on each needs line ("used by the Check only") would close the gap.

## N02 — The docstring list of non-statable headlines and the README agree, but the fourth headline is a lemma of the filed text

The filed text names as headlines of this part the classes of the arithmetic package and of deep local
conditions; the soundness of the unit condition is its §5(c). The Summary promotes it to a headline, and
it is the only statement `Suggested.lean` carries. It is a real theorem on native carriers (Lang for
units of power series), so it is no stand-in and no padding; a sentence in the Summary saying that it is
the one statement of this part statable at the pins would describe it more exactly than "headline".

## Verified sound

Counts: 3 Lean declarations read (2 definitions, 1 theorem); 25 README targets read (1.1–1.5, 1.23,
2.6–2.8, 2.24, 3.9–3.12, 4.13–4.21, 4.25) and the new unit; 22 source locators verified (MilneADT 4,
OAI26TCD 11, OAI26lib 7 files); the 43 Checks of the README and the 3 of the unit read, and every one
with a value recomputed (table below); every supplier citation of the needs lines checked (75 rows
below).

**Mechanical checks.** Dependency check: `depcheck: 160 roadmaps, 1073 edges, 0 problem(s)` (no UPWARD
or CYCLE line). Section check: `sections: citations of roadmaps not on main read against the head of the
open pull request that adds each: NeronModelsAndHeights (pull request 9780 at 2acd001);
DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864 at f01f9a3)` and `sections: 0 finding(s) against
ece7efb6978e`; see R01 for what that output does not cover.

**Suggested.lean.** Elaborated types compared with README 1.5(c); nothing lost (no section variables;
every binder explicit). `geomFrob p x = x.map (frobeniusEquiv k_p p).symm`; `geoUnits p` = periodic
points of `geomFrob p` that are nonzero of order `0`. The theorem is true as typed: (1) coefficientwise
`algebraMap` is injective; (2) the fixed field of Frobenius on `k_p` is the prime field, so a series is
`φ`-fixed exactly when it is a base change, and base change keeps the order; (3) is the bijectivity of
`n` on `X/(1 − φ)X` in its two halves, which I checked independently of the README's lemma: for
`X_m = 1 + u𝔽_(p^m)[[u]]` the coinvariants are `1 + u𝔽_p[[u]]` through the norm (cohomological
triviality), the transition `X_m → X_(mm′)` becomes the `m′`-th power, and the colimit is
`(1 + u𝔽_p[[u]]) ⊗ ℚ`, uniquely divisible; on constants `z ↦ z/φ(z)` is onto `k_p^×`. No `set_option`,
no sorry'd data, `theorem` not `lemma`, one docstring per declaration, imports by module. Not padding:
neither definition nor a library lemma gives it in one step (the library's Lang theorem is the input of
1.5(b), not the statement). The three headlines not stated are named in the module docstring with what
the pins lack, which I confirmed by search: no frames, Selmer conditions, biextensions, grids or
`IsHeight` at the pins. The formal library states the result as `units_sound : (units p).Sound`, a
different form; no declaration is taken over.

**Pinned declarations** (opened at the pins): `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`
(`A * B.map σ = B`, `f ≠ 0`; with `A = x⁻¹` it gives `σ(y) = y·x`, as 1.5(b) uses it);
`IsAlgClosed.exists_root` (needs `degree ≠ 0`: here `q > 0`), `IsAlgClosed.exists_pow_nat_eq`;
`TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact`;
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen` and
`…subsingleton_cohomology_succ_of_isAffine` (root namespace, as written);
`AlgebraicGeometry.Scheme.Modules.eulerCharBelow` (declared with `_root_`, as written);
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`; `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`;
`TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`; Mathlib `frobeniusEquiv`,
`Function.periodicPts`, `AddCommGroup.primaryComponent`,
`CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact`, `Opens.mayerVietorisSquare`,
`CategoryTheory.ShortComplex.SnakeInput`, `CategoryTheory.Sheaf.H`,
`AlgebraicGeometry.Scheme.smallEtaleTopology`. All exist with the stated content.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `ι_v`, `φ` | `T + T⁻²` at `∞`; `p = 2`, `α³ = α + 1` | `u⁻¹ + u²`; `a(α) = α²`, `φ(α) = α⁴ = α·α³ = α² + α` | agree | none |
| Conventions: sign of the fibre | `0 → ℤ` in degree `0` | `d(0, y) = (0, −dy)`; `y ↦ (0, −y)` is a chain map `Y[−1] → fibre`; `δ(1) = −1` | agrees with CrystalsAndSyntomicWindowsPartVI §0.8(a) | none |
| 1.1 near zero | zero condition; constant `E₀ × 𝕋_p` with `P ≠ 0` | `z = 0` works; only lift of `P` is the constant section, reduction `P ≠ 0` | defined, with a failing example | none |
| 1.2(b) low-degree sequence | unit condition on `𝔾_m` | `H⁰(S) = A(𝕋) × ∏ar_v`, `H⁰(T) = ∏A(L)`; `ker = 𝔽_p^×`, `loc(cT^i) = (i, −i)`, coker `ℤ` by `a + b`, `Pic G_p = 0`, `H¹(D) ≅ ℤ`; one end only: coker `0` | agrees | none |
| 1.3(a)–(c) | `A₁ = 0`, `A₂ = A₃ = 𝔾_m`, units against all of `L^×`; `u` global | `H⁰(D₃) = G_p^×`, `H⁰(D₂) = 𝔽_p^×`, `H¹(D₁) = 0`: not exact; global `u`: `endPair = 0`, `x − f(w) ∈ ker loc`, `∂b = 0` | agree | none |
| 1.4(a), (HS) | series with coefficients generating `𝔽_(p^(2^i))`; `σ = a` against `σ = φ` | in no `L_p ⊗ 𝔽_(p^m)`; `1 − a = −a(1 − φ)`, `a` bijective and commuting, same kernel and image; `Φ` is determined by `res` (`π∘φ_Y = π`) | agree; (HS) is true for every abelian sheaf modulo `n` on a qcqs `X` | none |
| 1.5(a) coinvariants | `X = M = ℤ`, `f = id`; the proof line by line | `X/(1 − f)X = ℤ`, `2` not onto; `(1 − φ)(nz − i y) = 0`, `n(z − φ^d z) = 0`, `z − φ^(nd)z = n c = 0` | lemma and its negative control hold | none |
| 1.5(b) Lang for units | `a = b = 0`; `p = 2`, `x = α ∈ 𝔽_4` | only root `0`; `z = α²`, `φ(z) = α`, `φ(z)x = α² = z` | agree | none |
| 1.5(c) | all units of `L^g` | `ord` is `φ`-invariant onto `ℤ`: coinvariants map onto `ℤ`, `2` not onto | order `0` is needed | none |
| 1.23 | `Spec κ` with `ℤ`, with `ℤ/m` | `Hⁱ(κ, ℤ) = ℤ, 0, ℚ/ℤ`; `W`: `ℤ, ℤ`; `H²(fibre hs)` is an extension of `ℚ/ℤ` by `ℤ`, equal to `ℚ` by the `ℚ`-coefficient comparison; `ℤ/m`: both sides `ℤ/m, ℤ/m` | good, not a quasi-isomorphism; quasi-isomorphism for torsion | none |
| 2.6 | constant family; `𝔾_m` | `A(𝕋_p) = E₀(𝔽_p) = A_η(K)`; `T + 1 ∈ K^×` not in `G_p^×` | agree | none |
| 2.7 calibration | zero family | `ord ι_0(cT^i) + ord ι_∞(cT^i) = i − i = 0 = h`; with `ι_∞ = ι_0`: `2i` | the orientation of the ends is pinned | none |
| 2.7(b) surjective | any extension by `𝔾_m` over `𝕋_p` | the fibre over a point of `A′(𝕋_p)` is a `𝔾_m`-torsor on `Spec G_p`, trivial as `Pic G_p = 0` | true | none |
| 2.8 bands | `t(a, b′) = a + 2b′`; `v = 2·id`, `t = 2a + b′` | strip `ℤ(−2, 1) ≅ Z₀`, `ker v = 0`; second: strip `ℤ(1, −2)` maps onto `2ℤ` | agree | none |
| 2.24 | constant family; rigidifying twist | `s_x^*𝒫_y` trivial, `val_0 = i`, `val_∞ = −i`, sum `0 = h`; `IsHeight` asks good `G`, `H` and a class trivial along the zero section, which `N⁰`, `M⁰`, `𝒫` are without (R₀) (NeronModelsAndHeights §2.3(c)) | route consistent (T2 as stated) | none |
| 3.9 package | zero frame; `h = 1/2`; `n = 1` | all clauses hold with zero maps; no integer `z`; `frac_1 = 0` | agree; matches the library's structure field by field | none |
| 3.11, 3.12 signs | `z = 1`, `n = 3`; `u = (T, 1)`; global `cT^i` against `ord_0 − ord_∞` | `1/3 ≠ 2/3`; order sum `1`; `frac_4(2) ≠ 0` | agree; `−d(x)(y) = tr(−δ_E x) = tr(cup_n endPair u)` follows from 1.3(c) | none |
| 4.13 order | `E₀ : y² = x³ − x` over `𝔽_3` | points: `x = 0, 1, 2` and `∞`, so `4`; `vol_v = 4/3`; `volume = 3·(4/3)² = 16/3`; `#Q = 16·3^(2j−2)`; index per end `4·3^(j−1)`, product equal; `j = 0`: exponent `0` | agree | none |
| 4.14 cost | `𝔾_m`; `𝔾_a` with coordinate map `u⁻¹`, `j ≥ 4` and `j = 2`; constant group `ℤ` | `p − 1 = ((p − 1)/p)·p`; `t` at depth `j` iff `t = u^(j+1)a`, gap `1`, `cell_1(j) = u^(j+1)O + u^(2j−2)O`, `lattice(j) = u^(j+1)O`: equal for `j ≥ 3`, `u²O` against `u³O` at `j = 2`; `ℤ` would have infinite index, excluded because groups are of finite type by AbelianDualityAndLifting, Conventions | agree | none |
| 4.15 cut | `ℤ → ℤ` by `2`; `O` on `ℙ¹`; `P = 0` | `1·2 = 2·1`; `#κ^χ = #κ`, `χ = 1`; without injectivity the count gives `1` | agree | none |
| 4.16 Euler characteristic | constant family; a line bundle `O(a)` with `Tan_v = u^(m_v)O` in coordinates | `p^(1 + 2j − 1) = p^j·p^j`; general: gap `≥ |m_v|`, `#Q_v(j) = p^(j − m_v)`, `χ = 1 − m_0 − m_∞`, both sides `p^(2j − m_0 − m_∞)` | agree | none |
| 4.17, 4.19 | `E₀ × 𝕋_3` | index `(4/3)·3^j = 4·3^(j−1)`; `A(𝕋_3)` finite, nonzero constant points not in level `1`, `ker loc = 0` | agree | none |
| 4.18 | `p` on levels | `p·level(l) ⊂ level(2l)`; `2(j − c) > j + c` iff `j > 3c`, so `p` is not onto the cell | agree | none |
| 4.20 room and killing | the chain of inequalities; `(ℓ, p, N₁, r) = (2, 3, 12, 5)` and `(2, 2, 3, 3)` | `(C + c)(s₀ + 1)⁴ = K₀(s₀ + 1)⁴/2^(N₁+1) ≤ 2^(s₀ − N₁) = 2^r`; `v_2(12) = 2`; order `8 = 2^(3+0)` attained | agree | none |
| new unit, Check 3 | `E₀ : y² = x³ − x` over `𝔽_3`, `H = ⟨(0, 0)⟩ ≅ μ₂`, torsor `z² = T` | classes from `(E₀/H)(K_0) = (E₀/H)(O_0)` are unramified, the class of `T` has odd valuation, so its image in `H¹(K_0, A)` is nonzero; `Ш = 0` | (d) needs the condition outside `U` | none |
| new unit, (a)–(c) | `U = B` | the sequence is Milne's III 9.2 with `L_B(A) = Ш` | agrees with the source | none |

**Supplier citations of the needs lines.** "Found" names the copy opened: main; the head of the open
pull request of the roadmap repository that adds the roadmap or the unit (written "open"); the board
package at its branch head ("package"); or the accepted design ("design"), where no later text could be
read.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FunctionFieldLeadingTerms §1.27(a) | package | yes | families; zero and constant families are its Checks |
| 1.1 | NeronModelsAndHeights §1.1 | open | yes | line, torus window, ends |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1(g) | open | yes | conditions, sound |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.1(d), (g) | design | yes | joint families, geometric path |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.10 | not found in the design | not checked | see Not verifiable |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §0.8(a), §1.1(h)–(j) | open | yes | fibre and sign, frame of a condition, low degrees with cospans |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open | yes | sheaf of points, sections |
| 1.2 | SchemeAndStackFoundations Layer 2, Godement cochains | open (unit added with RankGapsOnThickCrosses) | yes | |
| 1.2 | FunctionFieldLeadingTerms §5.18(b) | package | yes | wide map |
| 1.3 | CrystalsAndSyntomicWindowsPartVI §1.1(c), (e), (j) | open | yes | two out of three, sign-free cup, boundary clause |
| 1.3 | FunctionFieldLeadingTerms §5.17(b), §5.18(b), (d) | package | yes | (d): bijective for `i ≥ 2` |
| 1.4 | CrystalsAndSyntomicWindows §1.1(a) | package | yes | |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1(e), (i) | open | yes | |
| 1.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open | yes | clauses (a), (c) |
| 1.4 | FunctionFieldLeadingTerms §5.17(b) | package | yes | fibre and product of good frames |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1(g) | open | yes | |
| 1.5 | CrystalsAndSyntomicWindowsPartVII §2.3(a), (b) | design | yes | fixed and returning points |
| 1.5 | AbelianDualityOnTori §1.5(a) | open | yes | unit condition |
| 1.5 | ReductiveGroupsPartII §RG2.3.7 | main | yes | has the form for pro-algebraic groups |
| 1.23 | CrystalsAndSyntomicWindowsPartVI §0.8(c), §1.1(a), (e), (i) | open | yes | goodness as unique divisibility |
| 1.23 | SchemeAndStackFoundations Layer 2, Godement cochains | open | yes | |
| 1.23 | GaloisActionOnEtaleCohomology Layer 2, Frobenius fibre sequence | open (unit added with DivisorClassesOnSurfacesOverFiniteFieldsPartIII) | yes | clause (a): every abelian sheaf after reduction modulo `m`; 1.23 is its form on frames, not a restatement |
| 1.23 | FunctionFieldLeadingTerms §5.17(b) | package | yes | |
| 2.6 | FunctionFieldLeadingTerms §1.27 | package | yes | |
| 2.6 | NeronModelsAndHeights §2.2 | open | yes | mapping property |
| 2.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | main | yes | |
| 2.7 | FunctionFieldLeadingTerms §1.27 | package | yes | |
| 2.7 | AbelianDualityAndLifting §3.6(a)–(d) | open | yes | row extensions, lifting criterion in (d) |
| 2.7 | AbelianDualityOnTori §1.5(c), §3.9(a) | open | yes | extension of `P` at `y` for a biextension of `(D, A)`: matches the flip |
| 2.7 | NeronModelsAndHeights §2.3 | open | yes | |
| 2.7 | NeronModelsAndHeightsPartII §3.3(b) | open | yes | `IsHeight` |
| 2.8 | AbelianDualityOnTori §1.5(a), §2.8(a) | open | yes | onto on points over local rings |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1(g) | open | yes | |
| 2.24 | NeronModelsAndHeights §§2.2, 2.3 | open | yes | `N⁰` good with clauses of (b) after the first, with no hypothesis |
| 2.24 | NeronModelsAndHeightsPartII §3.3(b) | open | yes | |
| 2.24 | HeightsRationalPointsAndObstructions Layer 1, Néron–Tate pairing by Néron models | open (unit §1.20 added with NeronModelsAndHeightsPartII) | yes | clauses (a), (e) |
| 2.24 | SchemeAndStackFoundations §3.4 | main | yes | excision for an integral closed subscheme of codimension one |
| 2.24 | AbelianDualityAndLifting §3.6(d) | open | yes | |
| 2.24 | AbelianDualityOnTori §1.5(b), (c), §3.9(a) | open | yes | |
| 2.24 | CrystalsAndSyntomicWindowsPartVII §1.1(g) | design | yes | |
| 3.9 | FunctionFieldLeadingTerms §1.27 | package | yes | |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | open | yes | |
| 3.9 | AbelianDualityOnTori §2.6(b) | open | yes | `Splits` |
| 3.9 | NeronModelsAndHeightsPartII §3.3(b) | open | yes | |
| 3.9 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open | yes | `Ш(A/K)` |
| 3.10 | FunctionFieldLeadingTerms §1.27 | package | yes | |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2, 2.3 | open | yes | §2.3(b) is the window clause; its Check has `Ш = 0` for the constant curve |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §1.1(c) | design | yes | ends |
| 3.10 | NeronModelsAndHeights §1.1 | open | yes | |
| 3.10 | NeronModelsAndSemistableAbelianVarieties Layer 6, connected Néron localization over an open of a curve | the unit of this package | yes | C01, C02 |
| 3.10 | SchemeAndStackFoundations Layer 2, Godement cochains | open | yes | |
| 3.11 | FunctionFieldLeadingTerms §5.18(d) | package | yes | |
| 3.11 | AbelianDualityOnTori §2.6(b) | open | yes | |
| 3.12 | FunctionFieldLeadingTerms §5.18(c) | package | yes | |
| 3.12 | AbelianDualityAndLifting §3.6(c) | open | yes | |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | clause (1) |
| 3.12 | AbelianDualityOnTori §§2.14, 3.9 | open | yes | (RE) is in its Conventions |
| 3.12 | AbelianDualityOnToriPartII §3.12(b) | open | yes | |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | open | yes | |
| 3.12 | SchemeAndStackFoundations Layer 2, torsion above the non-torsion locus | open (unit added with DivisorClassesOnSurfacesOverFiniteFieldsPartIII) | yes | |
| 4.13 | CrystalsAndSyntomicWindowsPartVI §1.1(g) | open | yes | |
| 4.13 | CrystalsAndSyntomicWindowsPartVII §1.1(h) | design | yes | deep condition |
| 4.13 | CrystalsAndSyntomicWindows §2.3(g) | package | yes | tangent bases |
| 4.13 | NeronModelsAndHeights §3.4 | open | yes | `16/3` is its Check |
| 4.14 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open | yes | finiteness of points, last clause of (c) |
| 4.14 | CrystalsAndSyntomicWindowsPartVII §1.1(e), (f), §2.2(b), (c), (e), (f) | design | yes | |
| 4.14 | AbelianDualityAndLifting §1.1(g) | open | yes | |
| 4.14 | NeronModelsAndSemistableAbelianVarieties Layer 1, Lie bundle of a smooth group scheme | open (unit §1.13 added with NeronModelsAndHeights) | yes | |
| 4.15 | NeronModelsAndHeights §3.4; SchemeAndStackFoundations §2.6 | open; main | yes | |
| 4.16 | FunctionFieldLeadingTerms §1.27; CrystalsAndSyntomicWindowsPartVII §1.1(a), (f), (g), §2.2(e), (f); AbelianDualityAndLifting §1.1(g); NeronModelsAndHeights §3.4; CrystalsAndSyntomicWindows §2.3(g) | package; design; open; open; package | yes | |
| 4.17 | FunctionFieldLeadingTerms §1.27; NeronModelsAndHeights §§2.2, 3.4; CrystalsAndSyntomicWindowsPartVII §1.1(c), (g) | package; open; design | yes | §2.2(b)(4) is proved there with no hypothesis, as 4.21(b) says |
| 4.18 | FunctionFieldLeadingTerms §1.27; CrystalsAndSyntomicWindowsPartVI §1.1(g); CrystalsAndSyntomicWindowsPartVII §1.1, §2.3(b)–(e) | package; open; design | yes | |
| 4.19, 4.20 | CrystalsAndSyntomicWindowsPartVII §1.1, §2.2(f), §2.3(c) | design | yes | |
| 4.21 | NeronModelsAndHeights §2.2 | open | yes | |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §§1.1, 2.3, 3.9 | design | yes | its Check: arithmetic and geometric gaps agree |
| NeronModelsAndSemistableAbelianVarieties 6.16 | ReductiveGroupsPartII §RG2.3.7 | main | yes | Lang's theorem, clause (b): `H¹(F_q, H) = 1` for `H` smooth connected over a finite field, used for the closed fibre `G_v`; the section's non-example `ℤ/2` shows why the unit takes `G` with connected fibres |
| NeronModelsAndSemistableAbelianVarieties 6.16 | AbelianSchemesAndArithmeticModuliPartII §F5.1 | main | yes | `H¹(F_q, B) = 0` for an abelian variety `B`, itself drawn from §RG2.3.7(b); it covers the fibres of good reduction only, the general `G_v` rests on §RG2.3.7 |
| NeronModelsAndSemistableAbelianVarieties 6.16 | SchemeAndStackFoundations §§0.14, 1.15 | main | yes | §1.15: a torsor sheaf under a group algebraic space is an algebraic space; §0.14: a point of a smooth algebra over the residue field of a henselian pair lifts (stated for algebras, so the unit's lift for the torsor passes through an étale affine chart at the rational point) |
| NeronModelsAndSemistableAbelianVarieties 6.16 | SchemeAndStackFoundations Layer 2, cohomology of henselian local rings with arbitrary coefficients | open (unit §2.27 added with DivisorClassesOnSurfacesOverFiniteFieldsPartIII; not on main) | yes | restriction to the closed point is an isomorphism in every degree with no torsion hypothesis, which is the use (a class is trivial at `Spec κ(v)` exactly when it is `0` over `O^h_v`) |

**The supplier addition.** `additions.json` has one record, for the one entry of the plan's `gaps`; the
other entry of the design (families over the torus window) left the plan because
FunctionFieldLeadingTerms §1.27 states it, and its `gap:` prerequisite left with it. The unit is a `###`
heading like the layer's last unit, `### 6.15`, carries the next free id on main, has a title, a
statement, a route, an inline `*Needs:*` as 6.4b has, no record line, no gap wording and no HTML
comment. It is general (any dense open of any smooth projective geometrically connected curve over a
finite field, any abelian variety), belongs beside 6.4b, and is not stated already: 6.4b is over number
rings, and the unit of DivisorClassesOnSurfacesOverFiniteFieldsPartIII is about `H¹(B, η_*A)` with no
component groups. Its three Milne locators are ones 6.4b on main already gives. Its needs cite
AbelianSchemesAndArithmeticModuliPartII §F5.1, which does not cite
NeronModelsAndSemistableAbelianVarieties, so no cycle arises. No other file outside the folder changes.

**Ownership.** Searched the roadmaps on main and the open heads for the unit condition's soundness, the
height calibration, the arithmetic package and the depth package, by object: no second owner. Ownership
against board packages that are not yet pull requests of the roadmap repository was checked only for
those I could read (FunctionFieldLeadingTerms, CrystalsAndSyntomicWindows).

**Policy.** No pull-request number, process narrative, machine path, `lemma`, `set_option` or gap token
in the README, the Lean file or the unit; every target has a locator; no algorithm.

Filed text: 22 sections compared (§§1–22 of board issue 45411, with its scope, statuses, conventions and
imports paragraphs); departures: none. Statuses are carried as filed (2.7(c), 3.12(a), 4.21(a) as closed
terms in the library, which the assembly file bears out for `Sel.Arithmetic.functionBSD` and
`Depth.Package.functionBSD`); filed citations follow their texts to the names they have now
(TransferToTheTorus §1(a) to FunctionFieldLeadingTerms §1.27; the new section of
HeightsRationalPointsAndObstructions to its §1.20; the addition at §6.4b to the new unit); 1.23, 2.24,
3.10(b), 3.12(b), 4.21(b) and 4.25 are additions beside the filed statements, which stay.

## Not verifiable

- CrystalsAndSyntomicWindowsPartVII §1.10 (families over a window; cited in the Conventions, 1.1 and
  the contracts). The only text of that roadmap I could open is its accepted design, which has no §1.10
  and takes families from another roadmap; the package that would carry §1.10 was not readable from
  here. The clauses of its §§1.1, 2.2, 2.3 and 3.9 were checked against the design only.
- NeronModelsAndSemistableAbelianVarieties §2.11 (the congruence filtration, cited in the route of 4.14
  and in the contracts as added with CrystalsAndSyntomicWindowsPartVII). The design of that roadmap
  plans it at the end of Layer 2; the written unit was not readable. No needs line depends on the
  number.
- The proof of the library's `HS.functionBSD`: the assembly file uses the term and does not define it,
  so the sentence of 1.23 that the library states no proof "in the files this roadmap reads" could not
  be tested beyond that file.
- The homonyms listed under Names (CrystalsAndSyntomicWindowsPartIII, PartIV §3.4) were not opened.

## Questions for the author

- Does CrystalsAndSyntomicWindowsPartVII, as packaged, state §1.10 for abelian schemes that need not be
  projective, as Scope says ("the same families without the projectivity")? If it still takes families
  from the roadmap of the transfer, which comes later, the sentence of the Conventions that a family
  here "is in particular a family … in the sense of" that §1.10 has nothing to stand on.

Source independence: 14 passages compared with 3 sources (OAI26TCD: Definition 13.6, the proof of Lemma 13.7 on pp. 65–66, §1.2, §13.2.1; MilneADT: I 3.8, II 5.5, III 9.2; OAI26lib: the declarations behind 1.1, 1.4(b), 3.9(a), 3.9(b), 4.13 and 1.5(c), and the assembly file), none shared beyond phrases the mathematics forces (at most six consecutive words, "open subgroup of fiberwise identity components", OAI26TCD line 3216); largest share OAI26lib, 23 of about 50 locators; contents compared with OAI26lib's folders: independent (its SelmerComplexes folder is spread over Layers 1–3 and its Heights folder over Layers 1–2; Layer 4 covers SelmerFiltrations because 4.14–4.20 feed only 4.21); no table, figure or list is taken over.

Research link: The two packages are the arithmetic inputs of the leading-term formula (1.1) of the OpenAI manuscript (2026), Lemma 13.7, for abelian varieties over global function fields; the description of Ш over an open curve is Milne (2006), II 5.5 and III 9.2. Rests on the README's Provenance section and on OAI26TCD and MilneADT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for the OpenAI collection, whose files state all four headlines (six files read at commit 25d68c0). Field: arithmetic geometry. No cited author matches the pull request's author. The added unit rests on Milne, Arithmetic Duality Theorems (BookSurge, 2006).

## Source issues

- none

## For the human reviewers

- Licence: the manifest gives the class `author-page` to two files fetched from a corporate GitHub repository (OAI26lib, OAI26TCD) under Apache-2.0 with an unfilled copyright line; whether that class fits is yours to settle (`sources.toml`).
- Licence: Layers 1–4 restate declarations of the Apache-2.0 library OAI26lib in the roadmap's words; `Suggested.lean` takes over none (the library's `units_sound` in SelmerComplexes/UnitSound.lean has another form).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a6e25425551a4989b56df202179824af99fbfce7", "job": "RT-FunctionFieldLeadingTermsPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
