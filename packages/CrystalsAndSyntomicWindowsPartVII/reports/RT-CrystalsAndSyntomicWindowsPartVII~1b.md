<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48443#issuecomment-8151520383 -->
Red team round 1 pass b (claude) of 04bfb83

Verdict: needs_changes

**Source independence:** the whole of `README.md`, `Suggested.lean` and the addition unit compared by shared seven-word runs with 187 texts of 2 sources (186 cited files of OAI26lib, comments and docstrings, and the full text of OAI26TCD), none shared beyond the manuscript's title and one bibliographic entry; largest share OAI26lib, 457 of 458 locators; contents compared with the folder layout of OAI26lib: independent (its folder SelmerFiltrations is spread over 1.1, 2.2 and 2.3, and the order 1.1 → 2.2 → 2.3 → 3.4 → 3.5 → 3.6 → 3.7 is forced by the needs lines).

**Research link:** The headline 3.7(e) is the hypothesis of the syntomic window comparison used in the formal proof, in the OpenAI Math Release collection (2026), that the Birch–Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; 2.3(e) and 2.8 are forms of Lang's theorem (S. Lang, 1956). Rests on the README Summary and on OAI26lib and OAI26TCD as read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": it meets the tests of published and personal mathematics and of fit for the deep tails, cells and disks, which OAI26lib carries (class `TailPackage` and the cited files, read at commit 25d68c0; unrefereed). The field is arithmetic geometry. 2.8, 3.9 and the added §2.11 are written here from Lang's theorem and standard deformation theory.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 1.10 defines a family with arbitrary abelian schemes `A`, `D`, while the formal library's families, which the Conventions say 1.10 writes out and for which alone the closed terms of 3.4–3.7 exist, require `A` and `D` projective

   A reader takes the headline 3.7(e), with its status "has a declaration with a closed term in the
   collection's Lean development", to be the library's theorem for every family of 1.10; it is the
   library's theorem only for families whose abelian schemes are projective over the window. In the
   Conventions ("Routes and statuses", line 115) the README says "1.10 is the notion of a family that the
   collection's Lean development uses, written out here", and line 113 says every statement of 1.1–3.7
   has a closed term there. The first bullet of 1.10 (line 379) asks only for "a dual pair `(A, D, P)`
   over `U` in the sense of AbelianDualityAndLifting §1.1(b)", that is, abelian schemes with no
   projectivity. In the library the structure `Family` of DualAbelianFamily.lean has the field
   `dual : DualPair A D P`; `DualPair` (AbelianVarieties/Bi.lean) has fields `left : A.AbVar` and
   `right : D.AbVar`; and `AbVar` is `Good` together with `projective : IsProjective G.alg.π`, its
   docstring calling it a strongly projective abelian scheme. The supplier says the same and marks the
   difference: AbelianDualityAndLifting §1.1(b) ends "A dual pair of projective abelian schemes is a dual
   pair in the formal library's sense", and its clause (a3) says that projectivity of every abelian
   scheme over a general base is not asserted. The sibling package FunctionFieldLeadingTerms states the
   same notion from the same library declarations in its §1.27 with the hypothesis "whose abelian schemes
   `A`, `D` are projective over `U`". So 1.10 drops a hypothesis of its source, and the statuses of
   1.1(g), 1.1(h) and 3.4–3.7 are claimed at a generality the library does not have. Nothing cited closes
   the gap: that an abelian scheme over a regular one-dimensional base is projective is a theorem
   (Raynaud) that no section, supplier or pinned declaration named here provides.

   The smallest repair is to add the hypothesis to the first bullet of 1.10: "abelian schemes `A` and `D`
   over `U`, projective over `U` (AbelianDualityAndLifting §1.1(a3))", and to repeat "projective" in the
   parenthesis of 1.1(g) that recalls 1.10. Tested on the instances of the section: the zero family
   (`A = D = U`, the identity of `U` is projective, a closed immersion into `U × Proj ℤ[x₀] = U`) and the
   constant family of an elliptic curve over `𝔽_p` used in the Check of 2.3(e) are still families, and
   the statement and route of 1.10 do not change. If the wider notion is wanted, keep 1.10 as it is and
   change the Conventions instead: say that the library's families are those of 1.10 with `A` and `D`
   projective, and that the closed terms cover those.

2. **F02** (P2) Thirteen citations of NeronModelsAndHeights, CrystalsAndSyntomicWindowsPartIII and CrystalsAndSyntomicWindowsPartIV on the needs lines and in the Dependencies carry no section sign, so the section check does not read them, although all three roadmaps are now open and resolve

   A supplier citation that no tool reads can go wrong without notice: every cited id of these three
   (`1.1`, `2.2`, `3.4`) is also a section number of this roadmap, and the tools take an id without a
   sign for this roadmap's own. The Conventions ("Citations of other roadmaps", line 128) adopt the bare
   form for the whole family because, when the package was written, none of these roadmaps could be read.
   Three of them now can: NeronModelsAndHeights, CrystalsAndSyntomicWindowsPartIII and
   CrystalsAndSyntomicWindowsPartIV are open roadmap pull requests. I tested this on copies of the README.
   With `NeronModelsAndHeights 2.2` replaced by the nonexistent `NeronModelsAndHeights 9.9` on the needs
   line of 1.10 (line 415) and in the Dependencies, the section check reports 0 findings and lists only
   DivisorClassesOnSurfacesOverFiniteFieldsPartIII among the heads it read. With
   `NeronModelsAndHeights §9.9` it reports the citation as unresolved and lists NeronModelsAndHeights
   among the heads read. With all thirteen written with a sign (`NeronModelsAndHeights §1.1`,
   `NeronModelsAndHeights §2.2`, `CrystalsAndSyntomicWindowsPartIII §2.2`,
   `CrystalsAndSyntomicWindowsPartIV §3.4`) it reports 0 findings and reads all three heads.

   The repair is that last form: put the section sign before the id in the thirteen places (needs lines of
   1.1, 1.10, 2.2, 3.4, 3.6, 3.7 and the Dependencies paragraphs of Layers 1, 2 and 3), and say in the
   Conventions paragraph that the bare form is kept only for the four roadmaps that are still board
   packages (CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI, AbelianDualityAndLifting,
   AbelianDualityAndLiftingPartII). The cited sections themselves exist and state what is used (table
   below), so no statement changes.

**Summary.** Two findings (both P2), three small corrections and two format notes. Every statement,
Check and example was recomputed and no stated result was found false; the 454 formal-library
locators were checked by name against the cited files; the filed text is carried section by section.
The findings are a hypothesis of the formal library that 1.10 drops while the Conventions say 1.10 is
the library's notion, and thirteen supplier citations that the section check does not read although
their roadmaps can now be read.

Source independence: the whole of `README.md`, `Suggested.lean` and the addition unit compared by shared seven-word runs with 187 texts of 2 sources (186 cited files of OAI26lib, comments and docstrings, and the full text of OAI26TCD), none shared beyond the manuscript's title and one bibliographic entry; largest share OAI26lib, 457 of 458 locators; contents compared with the folder layout of OAI26lib: independent (its folder SelmerFiltrations is spread over 1.1, 2.2 and 2.3, and the order 1.1 → 2.2 → 2.3 → 3.4 → 3.5 → 3.6 → 3.7 is forced by the needs lines).

Research link: The headline 3.7(e) is the hypothesis of the syntomic window comparison used in the formal proof, in the OpenAI Math Release collection (2026), that the Birch–Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; 2.3(e) and 2.8 are forms of Lang's theorem (S. Lang, 1956). Rests on the README Summary and on OAI26lib and OAI26TCD as read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": it meets the tests of published and personal mathematics and of fit for the deep tails, cells and disks, which OAI26lib carries (class `TailPackage` and the cited files, read at commit 25d68c0; unrefereed). The field is arithmetic geometry. 2.8, 3.9 and the added §2.11 are written here from Lang's theorem and standard deformation theory.

## C01 — Families over a window are stated twice on the board: 1.10 here and FunctionFieldLeadingTerms §1.27

Both sections define a family over a window and prove the unique Cartesian arrows `a_η`, `d_η` and the
duality of the generic fibres, from the same library declarations (DualAbelianFamily.lean: Family, aη,
dη, Pη, isDual). This roadmap is the earlier of the two in the merge order, so 1.10 is the owner and
the later section should cite it; nothing changes here except that, once R01 is repaired, the two
statements have the same hypotheses. FunctionFieldLeadingTermsPartII already cites 1.10, and
FunctionFieldLeadingTermsPartIV cites §1.27, so the consumers are split between the two. The sentence
in "Scope and ownership" (line 1265) that the notion "belongs with TransferToTheTorus" would be more
useful if it also named the second statement.

## C02 — The README calls `ℓ` "the field of periodic series … of that section", but CrystalsAndSyntomicWindows §1.1(a) calls these series returning and keeps "periodic" for another notion

In the Conventions (line 69), in 1.1(g) (line 331), in 2.3(a) and 2.3(b) and in the supplier list
(line 1276), `ℓ` is the field of "periodic series". The cited section defines `ℓ` as the subfield of
series returning under `a` and says "the word *periodic* is kept for the `p`-adic notion of (g)"; its
§1.1(i) then defines `L_c` as the elements of `L_f` periodic in that `p`-adic sense. A reader who
follows the citation finds the word used for a different property, and 3.7(d) of this README uses
both `ℓ` and `L_c`. Either write "returning series" for `ℓ`, or say once in the Conventions that
"periodic series" here means the returning series of that section.

## C03 — The docstring of `Suggested.lean` and the "Acceptance test" paragraph say the tangent module at a ring-valued point is absent from the libraries; Tau Ceti has one for functors of points

The module docstring (the last bullet of "Not statable at the pins") and the Conventions (line 143)
give as the reason that cells and levels cannot be stated that the tangent module of a group over a
base at an arbitrary ring-valued point "with its transports is absent". The pinned Tau Ceti has
`TauCeti.FunctorOfPoints.tangentSpace` (AlgebraicGeometry/FunctorOfPoints/Infinitesimal/TangentSpace.lean):
for a functor on `R`-algebras and a point over an `R`-algebra `A`, the fibre of `F(A[ε]) → F(A)`, with
an `A`-module structure when the functor is infinitesimally linear (InfinitesimallyLinear.lean,
`instModule`), and with `tangentMap` for natural transformations. What it lacks for 2.2(f) is the
semilinear transport along a ring map `A → A′`, an instance of infinitesimal linearity for a scheme
that is not affine, and a base that is a scheme and not a ring. The decision not to state 2.2(f)
stands (grids, matching and cells would still be a long encoding); the sentence should name the
declaration and say what is missing.

## N01 — "Good test ring" is used from 3.4 on (the opening of Layer 3, 3.4(d)) and neither defined nor cited; it is the convention of CrystalsAndSyntomicWindowsPartVI (weakly complete at `p`, with `p` regular), while the cited CrystalsAndSyntomicWindows §1.2(a) says "test ring". One clause in the Conventions would do.

## N02 — The last paragraph of the addition unit ("Neighbours, each of another generality") compares §2.11 with HeightsRationalPointsAndObstructions §1.15b, a roadmap the supplier's README names nowhere today; the words "used by no route" would make plain that the supplier takes nothing from it.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (open head) | yes | (a) bases, (b) `O_v`, `Ô_v` complete discrete valuation rings, (c) windows |
| 1.1 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes (main) | yes | `ω_M` finite projective lattice |
| 1.1 | NeronModelsAndHeights 1.1 | yes (open head) | yes | (a) `sgn`, `ι_v`, witness `ι_∞(T + T⁻²)`; (b) `Line_p`, ends of degree one; unsigned (R02) |
| 1.1 | AbelianDualityAndLifting 1.1 | yes (board head) | yes | Conventions: commutative groups, Cartesian arrows; (g) tangent modules and `Hom_R(s^*ω_G, R)` |
| 1.1 | CrystalsAndSyntomicWindows 1.1 | yes (board head) | yes | (a) `φ = a⁻¹`, `ℓ`; wording, C02 |
| 1.1 | CrystalsAndSyntomicWindows 2.3 | yes (board head) | yes | (g) tangent bases, natural in `R` |
| 1.1 | CrystalsAndSyntomicWindowsPartVI 1.1 | yes (board head) | yes | (g) conditions: `ar_v`, `geo_v`, base change and `φ`-stability |
| 1.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (open head) | yes | bases and windows |
| 1.10 | AbelianDualityAndLifting 1.1 | yes (board head) | yes | (b) dual pairs; projectivity, R01 |
| 1.10 | NeronModelsAndHeights 1.1 | yes (open head) | yes | (b) torus window; unsigned (R02) |
| 1.10 | NeronModelsAndHeights 2.2 | yes (open head) | yes | (a) Néron models over a base; unsigned (R02) |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 2 (congruence filtration) | yes (this package's unit, §2.11) | yes | clause (ii) |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle) | yes (unit of NeronModelsAndHeights, §1.13 at its head) | yes | finite locally free, every base change |
| 2.2 | CrystalsAndSyntomicWindowsPartIII 2.2 | yes (open head) | yes | (c) trivial modulo `a`; (a), (e) comparisons; unsigned (R02) |
| 2.2 | AbelianDualityAndLifting 1.1 | yes (board head) | yes | (g) |
| 2.3 | CrystalsAndSyntomicWindows 1.1 | yes (board head) | yes | (a), (f)(ii) Lang property on `k` and `W_n` |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 2 (congruence filtration) | yes (§2.11) | yes | clauses (ii), (iii), (v) |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle) | yes (§1.13) | yes | base change of `Lie` |
| 2.8 | CrystalsAndSyntomicWindows 1.1 | yes (board head) | yes | (f)(ii) |
| 3.4 | CrystalsAndSyntomicWindows 1.1 | yes (board head) | yes | (c), (h), (j), (l) |
| 3.4 | CrystalsAndSyntomicWindows 1.2 | yes (board head) | yes | (a) finite projective algebras, dual numbers |
| 3.4 | CrystalsAndSyntomicWindowsPartIV 3.4 | yes (open head) | yes | (e) packages, (L4), (L5), (N); unsigned (R02) |
| 3.4 | CrystalsAndSyntomicWindowsPartVI 2.2 | yes (board head) | yes | (a) probes, (f) local lifts |
| 3.4 | CrystalsAndSyntomicWindowsPartVI 2.3 | yes (board head) | yes | `Q̄`, `ins̄`, `point̄`, `liftP`, `d̄`, `θ̄`, `bot̄` |
| 3.4 | AbelianDualityAndLiftingPartII 1.1 | yes (board head) | yes | (a) weak completion relative to a subring |
| 3.4 | AbelianDualityAndLiftingPartII 1.2 | yes (board head) | yes | (c) |
| 3.4 | AbelianDualityAndLiftingPartII 3.5 | yes (board head) | yes | (e) models |
| 3.5 | CrystalsAndSyntomicWindows 1.1 | yes (board head) | yes | (f), (h), (j) supports of matrices |
| 3.5 | CrystalsAndSyntomicWindowsPartVI 2.3 | yes (board head) | yes | (c) `bot̄ = x − V·σ(x)` |
| 3.6 | CrystalsAndSyntomicWindows 1.1 | yes (board head) | yes | (h) |
| 3.6 | CrystalsAndSyntomicWindowsPartIV 3.4 | yes (open head) | yes | (e); unsigned (R02) |
| 3.6 | CrystalsAndSyntomicWindowsPartVI 2.3 | yes (board head) | yes | |
| 3.7 | CrystalsAndSyntomicWindows 1.1 | yes (board head) | yes | (i), (k) |
| 3.7 | CrystalsAndSyntomicWindowsPartIV 3.4 | yes (open head) | yes | (e); unsigned (R02) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI 1.1, 2.2, 2.3, 3.6, 3.7 | yes (board head) | yes | 3.7(a): the seven fields of a tail side agree with 3.7(e) here; "depth" there is "order" here, as the contract says |
| 3.7 | AbelianDualityAndLiftingPartII 1.2, 3.5 | yes (board head) | yes | |
| 3.9 | CrystalsAndSyntomicWindowsPartVI 1.1, 3.7 | yes (board head) | yes | `Tail` reads only `geoᵥ` |
| §2.11 (addition) | SchemeAndStackFoundations §3.8 | yes (main) | yes | `ω_G = e^*Ω¹` and its translation invariance |

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, `φ = a⁻¹` | `p = 2`, `α³ = α + 1` in `𝔽_8` | `α⁴ = α² + α`; `a(α² + α) = α⁴ + α² = α` | holds | none |
| 1.1(a) | `v = ∞`; `R = 0` | `ι_∞(toLaur_∞ X) = ι_∞(T⁻¹) = T`; `ι_0(T⁻¹) = T⁻¹ ∉ R[[X]]` for `R ≠ 0`; pinned `torusInclusion = Spec(toLaurent) ≫ polynomialChartι R 1` | holds; Check sound | none |
| 1.1(b) criterion | `t ↦ X²` on `k[[t]]`; `𝔞 = 0` | image `k[[X²]]`, not onto; kernel prime, `0` or `𝔪`; completion of `R` at `0` is `R` | holds; Check separates | none |
| 1.1(d) | `(start, stop)` over `ℤ/4`, `w = 2`; empty family | `start(2ω) = 0`, `stop(2ω) = 4 = 0`; empty family joint only for `R = 0` | holds | none |
| 1.1(e) `Matches` | `𝔾_a`, `𝔾_m`; `w = 0`; `w` a unit | `x − wt ∈ w²R`; `x ≡ 1 + wt`; `w = 0`: `x = 0`, any `t` (path `y = t`); unit: `Pair ≅ R × R`, all match | holds | none |
| 1.1(f) cell of `e = u⁻¹` | `j = 2, 3, 4`; gap `0`, `1` | `t` at depth `j` iff `t = u^(j+1)a`; gap `1` (`u⁰·1` has coordinate `u⁻¹`); `cell_1(j) = u^(j+1)O + u^(2j−2)O = u²O, u⁴O, u⁵O` | holds | none |
| 1.10 | zero family; `a_U = 0`, `A_η ≠ 0` | `a_η = η_w`, `j ∘ η_w = η`; composite zero, Néron arrow not zero | holds; projectivity, R01 | R01 |
| 2.2(a) complete filtrations | `3ⁿℤ` in `ℤ` and `ℤ_3`; `×3` on `ℤ_3`; non-additive `f` on `ℝ[[t]] → ℝ[t]` | limit needs `2a + 1 ∈ 3ⁿℤ` for all `n`; `3ⁿ − 3x ∉ 3^(n+1)ℤ_3`; `f(F(n)) = G(n)`, `G` not complete | holds; pinned `IsCompleteFiltration`, `comp_add_right`, `surjOn` read and agree with the dictionary | none |
| 2.2(b) | `𝔾_a`, `R` local domain; `R = k[s,t]_(s,t)/(st)`, `w = a = s` | `x = wt + w²r ∈ waR` iff `t ∈ aR`; `0 − s·t = 0`, `0 ∈ U(s²)`, `t ≠ 0` in `R/s` | holds; domain needed | none |
| 2.2(c) | `𝔽_p[t]_(t)`, `x² = 1 + t`, `p` odd; `D = 0` | `1 + t` not a square in `𝔽_p(t)`; unit ideal forces `R = 0` | holds | none |
| 2.2(d) | `w = 0`; `𝔾_a` | `Pair(0) = R[ε]`, `Matches 0 0 t`; `U(0ⁿ) = 0`, complete | holds | none |
| 2.2(f) | grid `e = u⁻¹`: `L_j = u^(j+1)O`; `γ = 0`; `γ = j + 1` | `t ∈ L_(n+j)` iff `t = uⁿt′`, `t′ ∈ L_j`; sandwich `u⁵O ≤ u⁵O ≤ u³O` at `j = 4`; `(1 + u^l y)^p = 1 + u^(pl)y^p`; for `γ > j` both cells are `G(s)` | holds | none |
| 2.3(a), (b) | `p = 2`, `𝔽_4`; `c_i` generating `𝔽_(p^(2^i))` | `φ(α) = α + 1`; no iterate fixes all `c_i` | holds | none |
| 2.3(e) and its Check | arithmetic path, `I ≠ ∅`; zero family | `x − φ^d(x) = 0` on `𝔽_p((T))`, disk nonzero; `0 → 0` onto | holds | none |
| 2.8(a) | `𝔾_m`; `ℤ/2`, `j = 0`; `d = 0`; `K = 𝔽_4`, `d = 1`; `e = 0` | graded map `z ↦ z − φ^d(z)`, onto as `y^(p^d) − y = c` has a root; `level_0 = ℤ/2`, map `0`; `φ⁰ = id`; `φ(α) = α² ≠ α`; `p⁰ = 1` is no field order | holds; `j ≥ 1`, `d ≥ 1`, `e ∣ d` needed and in the Lean | none |
| 2.8(b) | `𝔾_a` | fixed series of `φ^d` are those over `𝔽_(p^d)`; `𝔽_(p^d) ⊇ K` as `e ∣ d` | holds | none |
| 2.8, last Check | `𝔾_a` over `𝔽_2[[u]]`, twist by `α ∈ 𝔽_4` | `α·φ(α⁻¹z) = α²φ(z)`, at `z = 1` gives `α² ≠ 1` | holds | none |
| 3.4(c) fast filter | `a(Cn + b) ≤ j`; `2ⁿ ≤ j` | `a(Cn + b) ≤ a(C + b)n`; tick `(n, Cn)` with `2ⁿ > Cn` | holds | none |
| 3.4(d) tubes | `σ(ω)`, `δ(ω)`, `δσ = pσδ` on `ω` | `(w^(p−1)ω)² = w^p·w^(p−1)ω`; `δ(ω²) = 2λwω = δ(wω)`; `δσ(ω) = p w^(p−1)λω`, `pσδ(ω) = p w^(p−1)σ(λ)ω`, and `σ(λ) = λ` follows from `δσ(w) = pσδ(w)` with `p`, `w` regular | holds | none |
| 3.5(b) | `j = 16`; `p = 3`, `n = 1`; `(3 + u)²` in `W_2((u))` | `2⌊3j/4⌋ = 24 ≥ 21`; `3r = 0` in `W_2` gives `r ∈ 3W_2`, reduction `0`; `6u + u²` | holds | none |
| 3.6(a) `key` | `diag(p, 1)` against `diag(1, p)` | digit `0` on `I₁` iff `z_i ∈ pW_n` | holds | none |
| 3.6(c) | the two inequalities | `j − b′ − Cn ≥ 3j/4` iff `4(Cn + b′) ≤ j`; `2j − 2b′ − Cn ≥ j + 1` iff `2b′ + Cn + 1 ≤ j` | holds | none |
| 3.7(d) Extension, Lang | `X = ℤ²`, `f(x, y) = (x, x + y)` | `f^d(1, 0) = (1, d)`; with `N`: `f^(dmN)(x′) = x′ + N·s = x′` | holds; `N` needed | none |
| 3.7(e) headline | library class `TailPackage`; zero family | `∃ C, ∀ n > 0, ∀ j ≥ C·n, Tail c (deep c.aBasis j) n j`, same quantifiers | agrees | none |
| 3.9 | uses of the slack in the library's Layer 3 files | only `Picture.r` and `Picture.gap`, the geometric half of `slack_spec`; lattice identity `M·k̄[[u]]^I ∩ 𝔽_p((u))^I = M·𝔽_p[[u]]^I` | holds | none |
| §2.11 (i)–(v) | `𝔾_m` over `ℤ_p`; `ℤ/2`; `w = 0`; `R = k[w]/(w²)`; `j = 1`, `i = 2` | `G_j = 1 + p^jℤ_p`; `Lie = 0`, `G_j = 1`; both sides `0`; `G_1 ≅ Lie ⊗ wR`; `(1 + pa)(1 + pb) − 1 = p(a + b) + p²ab` | holds; `i ≤ j` used by the route only | none |

## Suggested.lean

| declaration | context | compared with | result |
| --- | --- | --- | --- |
| `pointOver` | no section variables; `O R : Type u`, `[Algebra O R]` | 2.8, "points over an `O`-algebra" | agrees; needed by `level_lang` |
| `transport` | explicit binders | 2.8, transport along an `O`-algebra map | agrees |
| `congruenceLevel` | `[GrpObj G]`, `I : Ideal R` | 2.8, points trivial modulo `I` | agrees |
| `level_lang` | all hypotheses explicit: `Fact p.Prime`, `Finite K`, `CharP K p`, `IsAlgClosed k`, `Nat.card K = p ^ e`, `0 < d`, `e ∣ d`, `Smooth`, `IsSeparated`, `QuasiCompact`, `1 ≤ j` | 2.8(a) | same generality; `τ` is determined by `hτ`; true on the instances above |

Headlines: deep tails (3.7(e), 3.9), cells and levels (2.2(f)), Lang on disks (2.3(e)) and on levels
(2.8(a)). The last is stated; the other three are named in the docstring with what they lack (C03 on
one reason). No padding: the three definitions are used by the one theorem, which no pinned
declaration proves (`TauCeti.GroupScheme.surjective_langMap` is Lang's theorem for a connected group
over a finite field, not for congruence levels). No `set_option`, no `lemma`, no sorry'd data. I ran
no Lean; the elaborated types are those the worker recorded, compared here with the README.

## Checks run

```text
depcheck: 158 roadmaps, 1040 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864 at f01f9a3)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: 4 of 4. Targets read: 10 sections (1.1, 1.10, 2.2, 2.3, 2.8, 3.4–3.7, 3.9), every
  clause, and the addition unit §2.11 with its five clauses.
- Locators verified: 454 declaration names of OAI26lib matched by script against their cited files (one
  name with a prime and the four entries written in words checked by hand: `sig'`, `side`, the class
  and instance of `TailPackage`, `Depth.TailPackage.functionBSD`); hypotheses of 31 library statements
  compared with the README (among them `realize`, `exists_matches`, `Matches.finer`, `complete_U`,
  `smooth_lift`, `Gap.cell_bij`, `level_double`, `disk_lang`, `disk_fixed`, `returns_pt`,
  `per_extension`, `per_lang`, `extension`, `onto_subgroup`, `TailSide`, `Tail`, `BothGaps`, `slack`,
  `deep`, `Family`, `TailPackage`). OAI26TCD: §13.2.2, the proof of Lemma 13.7, printed page 67, reference [45, Theorem 1]
  (OAI26TCD lines 3226–3321 and 3857).
- Checks tested: 48 (43 in the README, 5 in the addition unit), all recomputed, none false or vacuous.
- Sibling citations checked: 38 rows above, and the comparisons ReductiveGroupsPartII §§RG2.0.3 and
  RG2.3.7, HeightsRationalPointsAndObstructions §§1.15a and 1.15b, AlgebraicCurves §5.7,
  NeronModelsAndSemistableAbelianVarieties §2.6, on main.
- Pinned declarations opened: `TauCeti.IsCompleteFiltration`, `comp_add_right`, `surjOn`,
  `TauCeti.isCompleteFiltration_pow_smul_top`, `torusInclusion`, `polynomialChartι`, the four
  congruence-subgroup declarations of the contract, `kerReduction`; 17 Mathlib names of the needs
  lines found at the pin.
- The addition: Layer 2 of the supplier on main ends with 2.9; NeronModelsAndHeights adds 2.10; 2.11 is
  free. The unit has the form of the supplier's units, cites only SchemeAndStackFoundations §3.8 and
  Mathlib, carries no record line and no gap, and its route derives each clause.
- Ownership: searched the open heads and the board packages for cells, grids, disks, deep conditions,
  the pair ring and joint families; only families over a window have a second statement (C01).
- Filed text: 7 sections compared (board issue 45407, §§1–7, with the addition of its §1); departures: none. The family of §1(g), filed as from TransferToTheTorus §1(a), is stated in 1.10 because that roadmap is not in the merge order (R01 is about its hypotheses, not about the move); 2.8, 3.9, clause (v) of §2.11 and the uniqueness in 1.1(c) are additions.

## Not verifiable

- The elaboration of `Suggested.lean`: I ran no Lean, by the rules of this pass.
- The routes marked T2 (3.4–3.7) against the library's proofs line by line: statements and hypotheses
  were compared, the proof terms were not replayed.
- Lang's 1956 article was not opened; it is cited through the manuscript's reference [45].
- The four suppliers that are still board packages cannot be read by the section check in either
  citation form; their sections were read by hand at their heads.

## Questions for the author

- 2.8 assumes `G` commutative. The route through §2.11 (ii), (iii), (v) and successive approximation
  seems not to use it (the map `x ↦ x·G(φ^d)(x)⁻¹` is not a homomorphism without it, so 2.2(a) (onto)
  would need its non-abelian form). Is commutativity kept only for that reason?

## Source issues

- none

## For the human reviewers

- 2.8(a), the only theorem `Suggested.lean` states, is not in the formal library (README line 114, "written here"); it is derived from Lang's theorem for the additive group, and Lang's 1956 article was not opened.
- `Suggested.lean` shares no declaration name or statement with OAI26lib; README 1.1–3.7 restate that library's statements (Apache License 2.0 by its LICENSE file) in prose.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "04bfb8340f4ec2b0b61f97dd273e4a8f766e1732", "job": "RT-CrystalsAndSyntomicWindowsPartVII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
