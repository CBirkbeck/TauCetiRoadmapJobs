<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48502#issuecomment-8157775859 -->
Red team round 2 pass b (claude) of 7a2844c

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources (OAI26TCD: §1.2, Definition 13.6, the sequence of Lemma 13.7, four places of its proof on pp. 65–66, §13.2.1; MilneADT: I 3.8, II 5.5, III 9.2; OAI26lib: the structure of SelmerComplexes/Package.lean against 3.9(a)), none shared beyond runs of at most six words that the mathematics forces ("open subgroup of fiberwise identity components", OAI26TCD line 3216); largest share OAI26lib, 21 of 50 locators; contents compared with OAI26lib's folder list as the README's References give it: independent (the files of SelmerComplexes are spread over Layers 1, 2 and 3, those of Heights over Layers 1 and 2; Layer 4 holds SelmerFiltrations because 4.14–4.20 feed only 4.21). Of OAI26lib only Package.lean could be read: see the human reviewers' section.

**Research link:** the two packages are the arithmetic inputs (Selmer complex with local conditions, height as a sum of local orders, volumes of deep local conditions) of the leading-term formula (1.1) for abelian varieties over global function fields as OpenAI (2026) prove it, Theorem 1.2 and Lemma 13.7; `Ш` over an open curve is Milne (2006), II 5.5 and III 9.2. Rests on the README's Provenance and on OAI26TCD and MilneADT as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for OAI26lib and OAI26TCD (OpenAI, github.com/openai/math, 2026, not refereed), which carry all four headlines. Field: arithmetic geometry, mathematics. Personal mathematics: no cited author or owner matches the pull request's author. Fit: the Lean file states its headline on Mathlib's `LaurentSeries`.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Seventeen citations of FunctionFieldLeadingTerms and CrystalsAndSyntomicWindows on the needs lines are still in the form the section check does not read, although both roadmaps can now be opened and the usual form resolves

   Why it matters. A needs line is what the content repository's check opens the supplier with. In the form
   `FunctionFieldLeadingTerms (its section §1.27, clause (a))` the citation is skipped: nothing confirms
   that §§1.27, 5.17 and 5.18 of FunctionFieldLeadingTerms or §§1.1 and 2.3 of CrystalsAndSyntomicWindows
   exist, and nothing will report it if either roadmap renumbers them. These are the sections every layer
   stands on (families over the torus window, the wide map and the goodness of the frame of a sound
   condition). Round 1 raised this for eight roadmaps; five were repaired, and three were left because no
   roadmap of their name existed for the check to open. Two of those three now exist as roadmap pull
   requests.

   How I know. The section check on the README as it stands lists seven roadmaps read at their heads and
   neither of these two (output below). In a copy of the README I rewrote two citations, in 1.1
   `FunctionFieldLeadingTerms §1.27 (clause (a))` and in 1.4 `CrystalsAndSyntomicWindows §1.1 (clause (a))`,
   and added two controls with ids that do not exist, `FunctionFieldLeadingTerms §9.99` and
   `CrystalsAndSyntomicWindows §9.98`. The check then reads both roadmaps at the heads of their pull
   requests (FunctionFieldLeadingTerms at 6edec2e, CrystalsAndSyntomicWindows at fb184d9), reports exactly
   the two controls as unresolved, and accepts the two real citations. So the usual form resolves today,
   and the parenthetical one is skipped. The citations concerned: FunctionFieldLeadingTerms, fourteen, on the
   needs lines of 1.1, 1.2, 1.3, 1.4, 1.23, 2.6, 2.7, 3.9, 3.10, 3.11, 3.12, 4.16, 4.17 and 4.18;
   CrystalsAndSyntomicWindows, three, on those of 1.4, 4.13 and 4.16. I opened every one of the cited
   sections at those heads and each states what is used (table below), so the repair changes form only.

   Smallest repair. Write these seventeen as the other suppliers are written and as the Dependencies
   paragraphs already write them: `FunctionFieldLeadingTerms §1.27 (clause (a))`,
   `FunctionFieldLeadingTerms §5.17 (clause (b)) and FunctionFieldLeadingTerms §5.18 (clauses (b) and (d))`,
   `CrystalsAndSyntomicWindows §2.3 (clause (g))`; and name only CrystalsAndSyntomicWindowsPartVII in the
   Conventions bullet "Citations of other roadmaps" (lines 144–150). CrystalsAndSyntomicWindowsPartVII is
   still a board package with no roadmap pull request, so its twelve citations stay as they are, for the
   reason the repair of round 1 gave.

**Summary.** One finding (P2), one small correction and one format note. The mathematics is sound: every
statement, Check and worked example of the README, the one Lean theorem and the supplier unit were
recomputed (tables below) and none is false; the repairs of round 1 are in place and introduced no
error; the filed text is carried without departure. The finding is the remainder of round 1's finding on
the form of the needs lines: two of the three roadmaps that the repair had to leave in the unread form
are now roadmap pull requests, and their seventeen citations resolve when written in the usual form.

Source independence: 12 passages compared with 3 sources (OAI26TCD: §1.2, Definition 13.6, the sequence of Lemma 13.7, four places of its proof on pp. 65–66, §13.2.1; MilneADT: I 3.8, II 5.5, III 9.2; OAI26lib: the structure of SelmerComplexes/Package.lean against 3.9(a)), none shared beyond runs of at most six words that the mathematics forces ("open subgroup of fiberwise identity components", OAI26TCD line 3216); largest share OAI26lib, 21 of 50 locators; contents compared with OAI26lib's folder list as the README's References give it: independent (the files of SelmerComplexes are spread over Layers 1, 2 and 3, those of Heights over Layers 1 and 2; Layer 4 holds SelmerFiltrations because 4.14–4.20 feed only 4.21). Of OAI26lib only Package.lean could be read: see the human reviewers' section.

Research link: the two packages are the arithmetic inputs (Selmer complex with local conditions, height as a sum of local orders, volumes of deep local conditions) of the leading-term formula (1.1) for abelian varieties over global function fields as OpenAI (2026) prove it, Theorem 1.2 and Lemma 13.7; `Ш` over an open curve is Milne (2006), II 5.5 and III 9.2. Rests on the README's Provenance and on OAI26TCD and MilneADT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for OAI26lib and OAI26TCD (OpenAI, github.com/openai/math, 2026, not refereed), which carry all four headlines. Field: arithmetic geometry, mathematics. Personal mathematics: no cited author or owner matches the pull request's author. Fit: the Lean file states its headline on Mathlib's `LaurentSeries`.

## The findings of round 1 at this head

- **Pass a, F01 (P2), the needs lines cite sibling roadmaps in a form the section check does not read:
  partly repaired.** The citations of the five suppliers that were roadmap pull requests are now in the
  usual form, for example in 1.2 (line 241) "CrystalsAndSyntomicWindowsPartVI §0.8 (clause (a)) and
  CrystalsAndSyntomicWindowsPartVI §1.1 (clauses (h)–(j))" and in 3.12 (line 834)
  "AbelianDualityOnTori §§2.14 and 3.9"; the section check now reads seven roadmaps at their heads
  (output below) where it read two. The three roadmaps that were board packages keep the form
  `Name (its section §id, clause)`, and the Conventions bullet (lines 144–150) now prescribes it for
  those three only. The reason given for leaving them (no roadmap of that name existed for the check to
  open) held when the repair was made and no longer holds for two of them: S01.
- **Pass a, C01, and pass b, C03, the id 6.16 is taken twice: settled as not actionable in this package;
  the reason holds.** Main's Layer 6 of NeronModelsAndSemistableAbelianVarieties still ends at 6.15, and
  the open head of DivisorClassesOnSurfacesOverFiniteFieldsPartIII still adds its own 6.16 (*The
  localization description over a Dedekind scheme of finite type over `ℤ`*). The second to merge
  renumbers its addition and its citations. This README still cites the other unit by its title only.
- **Pass a, C02, and pass b, C02, the route of 3.10 derived one identification twice: repaired.** The
  route now reads (lines 744–747) "The route rests on that clause;
  NeronModelsAndSemistableAbelianVarieties §6.16 (…) is the general form beside it, for the identity
  component of the Néron model over any dense open, and its abelian-scheme clause (d) derives the same
  identification from that form", and the needs line says "whose clause (d) derives that window clause
  from the connected form". Both statements were reopened and agree: clause (b) of
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 and clause (d) of the unit.
- **Pass a, N01, and pass b, N01, Check-only needs: repaired.** 1.2 (line 244) "AbelianDualityOnTori §1.5
  (clauses (a) and (c), for the Check only)", 1.3 (line 298) "for the first Check only", 3.12 (line 837),
  4.18 (line 1129), and 4.25 lists 4.14. The Checks of 4.13 were made self-contained instead of citing
  4.16 and 4.17; I recomputed them: `2j − 1` indices `−j < i < j` (none, `{0}`, `{−1, 0, 1}` for
  `j = 0, 1, 2`), and index `4·3^(j−1)` of the points trivial modulo `u^j` in `E₀(𝔽_3[[u]])`, product
  `16·3^(2j−2) = (16/3)·3^(2j−1)`.
- **Pass a, N02, the fourth headline is a lemma of the filed text: repaired.** Summary, lines 42–43: "A
  lemma on the way to that package, it is the one headline of this part that the pinned libraries can
  state, and the acceptance test states it." True as worded: 1.5(a), 1.5(b) and 4.15(a) are statable too,
  and are lemmas, not headlines.
- **Pass b, C01, "end classes" used in a sense other than the supplier's: repaired.** 1.2(b), lines
  222–224: "sends the class of `(y_v)_v ∈ ∏_v A(L_p)` to the image under the connecting map of the fibre
  of the classes of the `y_v` in `∏_v H⁰(Spec L_p, A)`"; the route of 1.3(b), lines 282–284, names `y`
  and `z` in `H⁰`. Recomputed on the unit condition: the pair with the series variable at the end `0`
  and `1` at the end `∞` has class `(1, 0)` in `Q ≅ ℤ²`, and `Δ` of it is the generator of
  `H¹(D) ≅ ℤ²/{(i, −i)}`; consistent with `Δ = wide∘endPair`.
- **Pass b, N02, letters with two meanings in 4.14: repaired.** `Cost(μ, H, W)` throughout 4.14; the
  Check's slip `#Tan` is now `#Tan_t 𝔾_m`, with the value `((p − 1)/p)·p = p − 1`, which is right.
- **The two questions.** 1.23 now says (lines 430–432) that the assembly file applies the term
  HS.functionBSD, "declared in a file the assembly file imports and this roadmap does not read". The
  Scope sentence on CrystalsAndSyntomicWindowsPartVII §1.10 (lines 1344–1345) now says that it "states
  the same notion of a family over a window, the projectivity of the abelian schemes included"; I read
  that section at the head of its board package and it does ("a dual pair `(A, D, P)` over `U` … whose
  abelian schemes are projective").

No repair introduced an error: each changed sentence was recomputed (rows of 1.2, 1.3, 3.10, 4.13, 4.14,
4.17, 4.25 in the table below).

## C01 — The source line of the supplier unit cites Milne's Lemma 5.5 "for an open subscheme", where that lemma is about an abelian scheme over the open

In the unit for NeronModelsAndSemistableAbelianVarieties (its line 39), the sources read "for `U = B`,
Milne … III, Proposition 9.2 …; for an open subscheme, II, Lemma 5.5 and (5.5.1)". A reader takes the
second as a source for clauses (a)–(c) over an open with bad fibres inside it. Lemma 5.5 stands in
Milne's §II.5, whose standing hypothesis is an abelian scheme over `U` (MilneADT line 7234, printed
p. 197), and its proof uses the vanishing of I, Proposition 3.8 under good reduction (MilneADT lines
7373–7376). So it is the source of clause (d) only; clauses (a)–(c) for a Néron model with component
groups inside `U` are in neither locator and are derived by the unit's own route, which I followed and
found complete. The statement is unaffected. Would read: "for an abelian scheme over an open subscheme
(clause (d)), II, Lemma 5.5 and (5.5.1)".

## N01 — In the Check of 3.12 the pair of local units is written `u = (T, 1)`

`T` is not an element of `L_p = 𝔽_p((u))`; the unit meant at the end `0` is `ι_0(T)`, the series variable
(line 841). Writing `(ι_0(T), 1)` avoids both this and the clash of the pair `u` with the variable `u`.

## The pass: declarations of Suggested.lean

| declaration | context | elaborated type against the README | values computed | result |
|---|---|---|---|---|
| `geomFrob` | no `variable`; binders `(p : ℕ) [Fact p.Prime]` in the signature | `x.map (frobeniusEquiv k_p p).symm` on `LaurentSeries (AlgebraicClosure (ZMod p))`; Conventions, `φ = a⁻¹` | `p = 2`, `α³ = α + 1` in `𝔽_8`: `a(α) = α²`, `a³ = id`, `φ(α) = a²(α) = α⁴ = α·α³ = α² + α`; the arithmetic convention gives `α²` | real body, right direction |
| `geoUnits` | same binders | the set of `x` with `x ∈ periodicPts (geomFrob p) ∧ x ≠ 0 ∧ x.order = 0`; 1.5(c) | `x = 0`: Mathlib's `order 0 = 0`, excluded by `x ≠ 0`; `x = u`: order 1, out; `x = α ∈ 𝔽_4 ∖ 𝔽_2`: period 2, in; aperiodic series: out; closed under products and inverses | the group of units of order 0 of `L_p^g` |
| `unitCondition_sound` | same binders; no `set_option`; `sorry` in the theorem only | injectivity of base change; `φx = x ↔ x` is the base change of a unit of order 0; for `n > 0`, `n` onto and injective on `geoUnits/{z/φ(z)}`; 1.5(c) | `{z/φ z}` is a subgroup (image of a homomorphism); the fixed field of `φ` in `k_p` is `𝔽_p`, so clause 2 holds both ways; constants: `x ↦ x/φ(x)` is onto `k_p^×`, coinvariants trivial; principal units: `x^p = 1 ⇒ x = 1`, and 1.5(a) with Lang gives both halves for every `n > 0`, `n = p` included; negative control `(L_p^g)^×`: coinvariants onto `ℤ`, 2 not onto | true as typed, at the README's generality |

The three elaborated types (the worker's record) were compared with 1.5(c) and the Conventions: none
lost a binder. Padding: none (two definitions the theorem needs; the theorem is the fourth headline).
The other three headlines are named in the module docstring as not statable, with the carriers they
lack; the pins have no frames with a Frobenius, Selmer conditions, biextensions or deep conditions.

## The pass: statements of the README and of the unit

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, end maps | `ι_∞(T + T⁻²)` | `u⁻¹ + u²` | agrees | none |
| Conventions, fibre sign | `f = 0 : 0 → ℤ` | fibre `ℤ` in degree 1, `δ(1) = [(0, −1)] = −1`; supplier §0.8(a) has `δ = −H(ι)` | agrees | none |
| 1.1 | zero condition; constant `E₀ × 𝕋_p`, `P ≠ 0` | `z = 0`; only lift is the constant section, reduction `P ≠ 0` | definition separates | none |
| 1.2(a), (b) | unit condition on `𝔾_m` | `H⁰(D) = ker loc = 𝔽_p^×`; `loc(cT^i) = (i, −i)`; `coker loc = ℤ²/{(i, −i)} ≅ ℤ`; `Pic G_p = 0`; `H¹(D) ≅ ℤ`; one end only: cokernel 0 | exact | none |
| 1.3(b), (c) | `u_v = res_v(w)`; chain of (c) | `endPair(u) = 0`, `b` lifts, `∂b = 0`; `wide(−∂_c z) = −∂ cup_n b = −cup_n ∂b = cup_n wide endPair u`, `wide` injective on `H³` since `H²`, `H³` of the degree-0 term vanish | holds | none |
| 1.3 control | `A₁ = 0`, `D₂` units, `D₃` full | `H⁰(D₃) = G_p^×`, `H⁰(D₂) = 𝔽_p^×`, `H¹(D₁) = 0` | not exact, as claimed | none |
| 1.4(a) | `L_p ⊗ 𝔽_(p^m)`; `c_i` generating `𝔽_(p^(2^i))` | `𝔽_(p^m)((u))`, union `L_p^g`; aperiodic series in none | bijective onto `L_p^g` | none |
| 1.4(b), 1.23 | `ℤ`, `ℤ/m` on `Spec κ` | `Hⁱ(κ, ℤ) = ℤ, 0, ℚ/ℤ`; `W`: `ℤ, ℤ`; `H¹(fib hs) = 0`, `H²(fib hs) = ℚ`; `ℤ/m`: `ℤ/m, ℤ/m` on both sides; the supplier's clause (a) gives the statement modulo every `m` for every sheaf | good; quasi-isomorphism only for torsion | none |
| 1.5(a) | proof redone; `X = M = ℤ`, `f = id` | `c = z − φ^d z` is fixed and `n·c = 0`, so `z − φ^(nd)z = n·c = 0`; `Σ_(j<n) φ^(jd) y = z − φ^(nd) z = i(x)`; control: `ℤ`, 2 not onto | true | none |
| 1.5(b) | `b ≠ 0`, `b = 0`, `a = b = 0`; `p = 2`, `x = α ∈ 𝔽_4` | nonzero root; root of `x^(q−1) = a`; only 0; library form `A·σ(B) = B` with `A = x⁻¹`: `σ(y) = yx`, `z = σ(y)`, `φⁿ(z)x = yx = z`; `z = α²`: `φ(z)x = α·α = α²` | true | none |
| 2.6 | constant family; `𝔾_m` | `E₀(𝔽_p)` both sides; `T + 1 ∉ G_p^×` | bijective; Néron property needed | none |
| 2.7 | zero family | `ord ι_0(cT^i) + ord ι_∞(cT^i) = i − i = 0`; with `ι_∞ = ι_0`: `2i` | consistent | none |
| 2.8 | `t = a + 2b′`; `v = 2`, `t = 2a + b′`; (c) | strip `ℤ(−2, 1) ≅ Z₀`; image `2ℤ`; `val(y − i(u)) = val(y) − ord(u) = 0`, `p_E(i(u)) = 0 ∈ geo_v(C)` | exact; `v` onto needed | none |
| 2.24 | the rigidification on `𝕋_p`; constant family | `r̃ ⊗ π^*ℓ⁻¹` restricts to `r_y ⊗ π^*e^*r_y⁻¹ ≅ r_y` through the rigidification, also when that differs from a constant by `cT^i`; `IsHeight` asks only good models, which `N⁰`, `M⁰` are unconditionally (NeronModelsAndHeights §2.3(c)); constant family: `val_0 + val_∞ = i − i = 0 = h` | route sound at its status T2; no hidden use of (R₀) | none |
| 3.9(a) | zero frame; `n = 1`; `h = 1/2` | all 0, `Splits(0)`; `frac_1 = 0`; no integer | as the library's structure, field by field | none |
| 3.10 | constant `E₀ × 𝕋_3`; the torsor `z² = T` | `Ш = 0`; class ramified at 0, not in the kernel | consistent both ways | none |
| 3.11 | `z = 1`, `n = 3`, sign `+d` | `1/3 ≠ 2/3` | sign pinned | none |
| 3.12 | local units `(ι_0(T), 1)`; global `cT^i`; `ord_0 − ord_∞` | `frac_n(1)`; `0`; `frac_4(2) ≠ 0`; every hypothesis of 1.3(c) is supplied in step (5) | holds | N01 |
| 4.13 | `E₀ : y² = x³ − x` over `𝔽_3` | points `(0,0), (1,0), (2,0), ∞`; `volume = 3·(4/3)² = 16/3`; `#Q = 16·3^(2j−2)`; exponent 0 at `j = 0` | agree | none |
| 4.14 | `𝔾_m`; `𝔾_a`, grid `u⁻¹`, `j ≥ 4`, `j = 2`; step lemma | `((p−1)/p)·p = p − 1`; coordinate `t·u⁻¹`, `L_j = u^(j+1)`, `cell_1(j) = u^(j+1) + u^(2j−2)`; `j = 2`: `u²` against `u³`; `[G : cell] = μ[Tan : u^(j−c)Tan][u^(j−c)Tan : L_j] = μ[Tan : L_j]` | true in range | none |
| 4.15 | `ℤ →2 ℤ`; `ℙ¹`, `O` | `1·2 = 2·1`; `#κ^χ = #κ`; without injectivity `#κ^χ = 1` | true | none |
| 4.16 | constant family; `Lie N = O(a)`, `d = 1` | `p·p^(2j−1) = p^(2j)`; `p^(a+1)·p^(2j−1) = p^(j+a)·p^j` | agree | none |
| 4.17 | `E₀ × 𝕋_3` | `(4/3)·3^j = 4·3^(j−1)` | agree with 4.13 | none |
| 4.18, 4.19 | `p` on `1 + u^l`; `2(j − γ) > j + γ ⇔ j > 3γ`; constant point | into `1 + u^(pl)`; `p·cell ⊊ cell`; `ker loc = 0` | hypotheses needed | none |
| 4.20 | room; `(ℓ, p, N₁, r) = (2, 3, 12, 5)`, `(2, 2, 3, 3)` | `Cm² + c ≤ (C + c)(s₀ + 1)⁴ ≤ 2^(s₀+1)/2^(N₁+1) = 2^r`; killed by `4`; by `8` and no less | holds, attained | none |
| 4.21, 4.25 | clause (4) of NeronModelsAndHeights §2.2(b); `γ = 1, 2` on `𝔾_a` | (4) is unconditional there; same cell `u^(j+1)` for `j > 6` | (b) holds; order independent of `γ` | none |
| unit (a)–(d) | `U = B`; `A = 0`; `𝔽_3(T)`, `U = ℙ¹ ∖ {0, ∞}` | Milne III 9.2 at `U = B`; all 0; `H¹(U, M)` is the classes unramified in `U`, those trivial at every `κ(v)` are `L_U(A)`, and they are the image of `H¹(U, G)` by the component sequence; `z² = T` in `L_U(A) ∖ Ш` | (a)–(d) hold | C01 |

## Supplier citations

Heads opened this round. FunctionFieldLeadingTerms and CrystalsAndSyntomicWindows are now roadmap pull
requests; the heads of AbelianDualityAndLifting and NeronModelsAndHeights moved since round 1 and the
cited sections were reread. Where the note says "read", I read the clause this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FunctionFieldLeadingTerms §1.27 | open head 6edec2e | yes | families over windows; (a) definition, (b) unique generic arrows and generic duality; read |
| 1.1 | NeronModelsAndHeights §1.1 | open head 5ba7b08 | yes | (a) Laurent rings and ends, (b) the line; labels read |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head 9fd16aa | yes | clauses (a)–(k) present under the titles the README uses; (g), (i), (j) as read in round 1, head unchanged |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.1 | board package head 0b65900 | yes | (a) charts, (c) ends, (d) joint families, (e) matching, (f) grids and cells, (g) ends of a family, (h) deep condition; read whole |
| 1.1 | CrystalsAndSyntomicWindowsPartVII §1.10 | board package head 0b65900 | yes | families over a window, projective; read whole |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §0.8 | open head 9fd16aa | yes | (a) fibre and sign `δ[y] = [(0, −y)]`, (c) goodness is unique divisibility; read |
| 1.2 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head 9fd16aa | yes | clauses (a)–(k) present under the titles the README uses; (g), (i), (j) as read in round 1, head unchanged |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head f01f9a3 | yes | (a) sections and stalks, (c) pull-back, `Ш(A/K)`; labels read |
| 1.2 | SchemeAndStackFoundations Layer 2 (Godement …) | open head of RankGapsOnThickCrosses (its §2.28 there) | yes | by title; heading read |
| 1.2 | FunctionFieldLeadingTerms §5.18 | open head 6edec2e | yes | (b) wide map, (c) sound + good compact frame gives good frame, (d) bijective on Hⁱ, i ≥ 2; read |
| 1.2 | AbelianDualityOnTori §1.5 | open head 3f6cbd8 | yes | (a) orders and unit condition, (b) PID, (c) trivial Pic; clause labels read |
| 1.3 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head 9fd16aa | yes | clauses (a)–(k) present under the titles the README uses; (g), (i), (j) as read in round 1, head unchanged |
| 1.3 | FunctionFieldLeadingTerms §5.17 | open head 6edec2e | yes | (b) fibre of a map of good frames and product of two good frames are good; read |
| 1.3 | FunctionFieldLeadingTerms §5.18 | open head 6edec2e | yes | (b) wide map, (c) sound + good compact frame gives good frame, (d) bijective on Hⁱ, i ≥ 2; read |
| 1.3 | AbelianDualityOnTori §2.8 | open head 3f6cbd8 | yes | (a) extensions, (c) global sections and `endPair`; labels read |
| 1.4 | CrystalsAndSyntomicWindows §1.1 | open head fb184d9 | yes | (a) returning elements, `a`, `ℓ`; read |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head 9fd16aa | yes | clauses (a)–(k) present under the titles the README uses; (g), (i), (j) as read in round 1, head unchanged |
| 1.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head f01f9a3 | yes | (a) sections and stalks, (c) pull-back, `Ш(A/K)`; labels read |
| 1.4 | FunctionFieldLeadingTerms §5.17 | open head 6edec2e | yes | (b) fibre of a map of good frames and product of two good frames are good; read |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head 9fd16aa | yes | clauses (a)–(k) present under the titles the README uses; (g), (i), (j) as read in round 1, head unchanged |
| 1.5 | CrystalsAndSyntomicWindowsPartVII §2.3 | board package head 0b65900 | yes | (a) fixed, (b) returning, (c) disks and `n` bijective, (d) descent, (e) Lang on disks; read whole |
| 1.5 | AbelianDualityOnTori §1.5 | open head 3f6cbd8 | yes | (a) orders and unit condition, (b) PID, (c) trivial Pic; clause labels read |
| 1.5 | ReductiveGroupsPartII §RG2.3.7 | main | yes | Lang's theorem and lifting; heading |
| 1.23 | CrystalsAndSyntomicWindowsPartVI §0.8 | open head 9fd16aa | yes | (a) fibre and sign `δ[y] = [(0, −y)]`, (c) goodness is unique divisibility; read |
| 1.23 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head 9fd16aa | yes | clauses (a)–(k) present under the titles the README uses; (g), (i), (j) as read in round 1, head unchanged |
| 1.23 | SchemeAndStackFoundations Layer 2 (Godement …) | open head of RankGapsOnThickCrosses (its §2.28 there) | yes | by title; heading read |
| 1.23 | GaloisActionOnEtaleCohomology Layer 2 (Frobenius fibre …) | open head f01f9a3 (its §2.7 there) | yes | (a): fibre of `1 − φ^*` for torsion stalks, and for every sheaf modulo every `m`; read |
| 1.23 | FunctionFieldLeadingTerms §5.17 | open head 6edec2e | yes | (b) fibre of a map of good frames and product of two good frames are good; read |
| 2.6 | FunctionFieldLeadingTerms §1.27 | open head 6edec2e | yes | families over windows; (a) definition, (b) unique generic arrows and generic duality; read |
| 2.6 | NeronModelsAndHeights §2.2 | open head 5ba7b08 | yes | (a) mapping property, sections; (b)(1)–(4), with (1), (3), (4) unconditional; read |
| 2.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | main | yes | abelian schemes are Néron models; heading |
| 2.7 | FunctionFieldLeadingTerms §1.27 | open head 6edec2e | yes | families over windows; (a) definition, (b) unique generic arrows and generic duality; read |
| 2.7 | AbelianDualityAndLifting §3.6 | open head f3fbafb | yes | (a) frames, (b) bends, (c) classes, (d) row extensions; labels read |
| 2.7 | AbelianDualityOnTori §1.5 | open head 3f6cbd8 | yes | (a) orders and unit condition, (b) PID, (c) trivial Pic; clause labels read |
| 2.7 | AbelianDualityOnTori §3.9 | open head 3f6cbd8 | yes | (a) extensions at a point, (b) calibrated trace, (c)–(e) duality class; read whole |
| 2.7 | NeronModelsAndHeights §2.3 | open head 5ba7b08 | yes | (b) identity models, (c) `N⁰` satisfies every clause but H-quasi-projectivity unconditionally; read |
| 2.7 | NeronModelsAndHeightsPartII §3.3 | open head ec8eeec | yes | (b) `IsHeight`, quantified over good models (no quasi-projectivity asked); read |
| 2.8 | AbelianDualityOnTori §1.5 | open head 3f6cbd8 | yes | (a) orders and unit condition, (b) PID, (c) trivial Pic; clause labels read |
| 2.8 | AbelianDualityOnTori §2.8 | open head 3f6cbd8 | yes | (a) extensions, (c) global sections and `endPair`; labels read |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head 9fd16aa | yes | clauses (a)–(k) present under the titles the README uses; (g), (i), (j) as read in round 1, head unchanged |
| 2.24 | NeronModelsAndHeights §2.2 | open head 5ba7b08 | yes | (a) mapping property, sections; (b)(1)–(4), with (1), (3), (4) unconditional; read |
| 2.24 | NeronModelsAndHeights §2.3 | open head 5ba7b08 | yes | (b) identity models, (c) `N⁰` satisfies every clause but H-quasi-projectivity unconditionally; read |
| 2.24 | NeronModelsAndHeightsPartII §3.3 | open head ec8eeec | yes | (b) `IsHeight`, quantified over good models (no quasi-projectivity asked); read |
| 2.24 | HeightsRationalPointsAndObstructions Layer 1 (Néron–Tate …) | open head ec8eeec (its §1.20 there) | yes | (a) extension of `P`, unique once rigidified, (e) the row at a point; read |
| 2.24 | SchemeAndStackFoundations §3.4 | main | yes | Picard groups: divisor classes, excision; heading |
| 2.24 | AbelianDualityAndLifting §3.6 | open head f3fbafb | yes | (a) frames, (b) bends, (c) classes, (d) row extensions; labels read |
| 2.24 | AbelianDualityOnTori §1.5 | open head 3f6cbd8 | yes | (a) orders and unit condition, (b) PID, (c) trivial Pic; clause labels read |
| 2.24 | AbelianDualityOnTori §3.9 | open head 3f6cbd8 | yes | (a) extensions at a point, (b) calibrated trace, (c)–(e) duality class; read whole |
| 2.24 | CrystalsAndSyntomicWindowsPartVII §1.1 | board package head 0b65900 | yes | (a) charts, (c) ends, (d) joint families, (e) matching, (f) grids and cells, (g) ends of a family, (h) deep condition; read whole |
| 3.9 | FunctionFieldLeadingTerms §1.27 | open head 6edec2e | yes | families over windows; (a) definition, (b) unique generic arrows and generic duality; read |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head 9fd16aa | yes | clauses (a)–(k) present under the titles the README uses; (g), (i), (j) as read in round 1, head unchanged |
| 3.9 | AbelianDualityOnTori §2.6 | open head 3f6cbd8 | yes | (b) `Splits`; label read |
| 3.9 | NeronModelsAndHeightsPartII §3.3 | open head ec8eeec | yes | (b) `IsHeight`, quantified over good models (no quasi-projectivity asked); read |
| 3.9 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head f01f9a3 | yes | (a) sections and stalks, (c) pull-back, `Ш(A/K)`; labels read |
| 3.10 | FunctionFieldLeadingTerms §1.27 | open head 6edec2e | yes | families over windows; (a) definition, (b) unique generic arrows and generic duality; read |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head f01f9a3 | yes | (a) sections and stalks, (c) pull-back, `Ш(A/K)`; labels read |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | open head f01f9a3 | yes | (a) torsion, (b) windows, (c) transfer; labels read |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §1.1 | board package head 0b65900 | yes | (a) charts, (c) ends, (d) joint families, (e) matching, (f) grids and cells, (g) ends of a family, (h) deep condition; read whole |
| 3.10 | NeronModelsAndHeights §1.1 | open head 5ba7b08 | yes | (a) Laurent rings and ends, (b) the line; labels read |
| 3.10 | NeronModelsAndSemistableAbelianVarieties Layer 6 (connected Néron …) | the unit of this package (6.16) | yes | (d), with (a)–(c); read whole |
| 3.10 | SchemeAndStackFoundations Layer 2 (Godement …) | open head of RankGapsOnThickCrosses (its §2.28 there) | yes | by title; heading read |
| 3.11 | FunctionFieldLeadingTerms §5.18 | open head 6edec2e | yes | (b) wide map, (c) sound + good compact frame gives good frame, (d) bijective on Hⁱ, i ≥ 2; read |
| 3.11 | AbelianDualityOnTori §2.6 | open head 3f6cbd8 | yes | (b) `Splits`; label read |
| 3.12 | FunctionFieldLeadingTerms §5.18 | open head 6edec2e | yes | (b) wide map, (c) sound + good compact frame gives good frame, (d) bijective on Hⁱ, i ≥ 2; read |
| 3.12 | AbelianDualityAndLifting §3.6 | open head f3fbafb | yes | (a) frames, (b) bends, (c) classes, (d) row extensions; labels read |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | (1) `O_T → π_*O` an isomorphism for every `T → S`; read |
| 3.12 | AbelianDualityOnTori §2.14 | open head 3f6cbd8 | yes | the top class; heading |
| 3.12 | AbelianDualityOnTori §3.9 | open head 3f6cbd8 | yes | (a) extensions at a point, (b) calibrated trace, (c)–(e) duality class; read whole |
| 3.12 | AbelianDualityOnToriPartII §3.12 | open head a882d7d | yes | (b) the duality class given (RE), and with no hypothesis; read |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | open head f01f9a3 | yes | (a) torsion, (b) windows, (c) transfer; labels read |
| 3.12 | SchemeAndStackFoundations Layer 2 (torsion of cohomology …) | open head f01f9a3 (its §2.28 there) | yes | by title; heading read |
| 3.12 | AbelianDualityOnTori §2.8 | open head 3f6cbd8 | yes | (a) extensions, (c) global sections and `endPair`; labels read |
| 4.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head 9fd16aa | yes | clauses (a)–(k) present under the titles the README uses; (g), (i), (j) as read in round 1, head unchanged |
| 4.13 | CrystalsAndSyntomicWindowsPartVII §1.1 | board package head 0b65900 | yes | (a) charts, (c) ends, (d) joint families, (e) matching, (f) grids and cells, (g) ends of a family, (h) deep condition; read whole |
| 4.13 | CrystalsAndSyntomicWindows §2.3 | open head fb184d9 | yes | (g) tangent bases; clause label and its use in CrystalsAndSyntomicWindowsPartVII §1.1(g) read |
| 4.13 | NeronModelsAndHeights §3.4 | open head 5ba7b08 | yes | (b) Lie bundle, (c) `χ`, `vol_v`, `volume`; the Check `3·(4/3)² = 16/3` read |
| 4.14 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head f01f9a3 | yes | (a) bases, (b) completions, (c) windows; labels read |
| 4.14 | CrystalsAndSyntomicWindowsPartVII §1.1 | board package head 0b65900 | yes | (a) charts, (c) ends, (d) joint families, (e) matching, (f) grids and cells, (g) ends of a family, (h) deep condition; read whole |
| 4.14 | CrystalsAndSyntomicWindowsPartVII §2.2 | board package head 0b65900 | yes | (b) congruence subgroups, (c) smooth lifting, (e) base change, (f) levels, lattices, cells, sandwich, `n·level(l) ≤ level(2l)`; (f) read |
| 4.14 | AbelianDualityAndLifting §1.1 | open head f3fbafb | yes | (a)/(a3), (b) dual pairs, (g) tangent modules; labels and the dual-pair definition read |
| 4.14 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle …) | open head 5ba7b08 (its §1.13 there) | yes | by title; heading read |
| 4.15 | NeronModelsAndHeights §3.4 | open head 5ba7b08 | yes | (b) Lie bundle, (c) `χ`, `vol_v`, `volume`; the Check `3·(4/3)² = 16/3` read |
| 4.15 | SchemeAndStackFoundations §2.6 | main | yes | quasi-coherent cohomology; heading |
| 4.16 | FunctionFieldLeadingTerms §1.27 | open head 6edec2e | yes | families over windows; (a) definition, (b) unique generic arrows and generic duality; read |
| 4.16 | CrystalsAndSyntomicWindowsPartVII §1.1 | board package head 0b65900 | yes | (a) charts, (c) ends, (d) joint families, (e) matching, (f) grids and cells, (g) ends of a family, (h) deep condition; read whole |
| 4.16 | CrystalsAndSyntomicWindowsPartVII §2.2 | board package head 0b65900 | yes | (b) congruence subgroups, (c) smooth lifting, (e) base change, (f) levels, lattices, cells, sandwich, `n·level(l) ≤ level(2l)`; (f) read |
| 4.16 | AbelianDualityAndLifting §1.1 | open head f3fbafb | yes | (a)/(a3), (b) dual pairs, (g) tangent modules; labels and the dual-pair definition read |
| 4.16 | NeronModelsAndHeights §3.4 | open head 5ba7b08 | yes | (b) Lie bundle, (c) `χ`, `vol_v`, `volume`; the Check `3·(4/3)² = 16/3` read |
| 4.16 | CrystalsAndSyntomicWindows §2.3 | open head fb184d9 | yes | (g) tangent bases; clause label and its use in CrystalsAndSyntomicWindowsPartVII §1.1(g) read |
| 4.17 | FunctionFieldLeadingTerms §1.27 | open head 6edec2e | yes | families over windows; (a) definition, (b) unique generic arrows and generic duality; read |
| 4.17 | NeronModelsAndHeights §2.2 | open head 5ba7b08 | yes | (a) mapping property, sections; (b)(1)–(4), with (1), (3), (4) unconditional; read |
| 4.17 | NeronModelsAndHeights §3.4 | open head 5ba7b08 | yes | (b) Lie bundle, (c) `χ`, `vol_v`, `volume`; the Check `3·(4/3)² = 16/3` read |
| 4.17 | CrystalsAndSyntomicWindowsPartVII §1.1 | board package head 0b65900 | yes | (a) charts, (c) ends, (d) joint families, (e) matching, (f) grids and cells, (g) ends of a family, (h) deep condition; read whole |
| 4.18 | FunctionFieldLeadingTerms §1.27 | open head 6edec2e | yes | families over windows; (a) definition, (b) unique generic arrows and generic duality; read |
| 4.18 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head 9fd16aa | yes | clauses (a)–(k) present under the titles the README uses; (g), (i), (j) as read in round 1, head unchanged |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §1.1 | board package head 0b65900 | yes | (a) charts, (c) ends, (d) joint families, (e) matching, (f) grids and cells, (g) ends of a family, (h) deep condition; read whole |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §2.3 | board package head 0b65900 | yes | (a) fixed, (b) returning, (c) disks and `n` bijective, (d) descent, (e) Lang on disks; read whole |
| 4.18 | CrystalsAndSyntomicWindowsPartVII §2.2 | board package head 0b65900 | yes | (b) congruence subgroups, (c) smooth lifting, (e) base change, (f) levels, lattices, cells, sandwich, `n·level(l) ≤ level(2l)`; (f) read |
| 4.19 | CrystalsAndSyntomicWindowsPartVII §1.1 | board package head 0b65900 | yes | (a) charts, (c) ends, (d) joint families, (e) matching, (f) grids and cells, (g) ends of a family, (h) deep condition; read whole |
| 4.19 | CrystalsAndSyntomicWindowsPartVII §2.2 | board package head 0b65900 | yes | (b) congruence subgroups, (c) smooth lifting, (e) base change, (f) levels, lattices, cells, sandwich, `n·level(l) ≤ level(2l)`; (f) read |
| 4.19 | CrystalsAndSyntomicWindowsPartVII §2.3 | board package head 0b65900 | yes | (a) fixed, (b) returning, (c) disks and `n` bijective, (d) descent, (e) Lang on disks; read whole |
| 4.20 | CrystalsAndSyntomicWindowsPartVII §2.2 | board package head 0b65900 | yes | (b) congruence subgroups, (c) smooth lifting, (e) base change, (f) levels, lattices, cells, sandwich, `n·level(l) ≤ level(2l)`; (f) read |
| 4.21 | NeronModelsAndHeights §2.2 | open head 5ba7b08 | yes | (a) mapping property, sections; (b)(1)–(4), with (1), (3), (4) unconditional; read |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §1.1 | board package head 0b65900 | yes | (a) charts, (c) ends, (d) joint families, (e) matching, (f) grids and cells, (g) ends of a family, (h) deep condition; read whole |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §2.3 | board package head 0b65900 | yes | (a) fixed, (b) returning, (c) disks and `n` bijective, (d) descent, (e) Lang on disks; read whole |
| 4.25 | CrystalsAndSyntomicWindowsPartVII §3.9 | board package head 0b65900 | yes | deep tails for every pair of geometric gaps; read whole |
| 6.16 | ReductiveGroupsPartII §RG2.3.7 | main | yes | the unit this package adds to NeronModelsAndSemistableAbelianVarieties; (b) `H¹(F_q, H) = 1` for `H` smooth connected over a finite field, which is what the closed fibre `G_v` needs; read |
| 6.16 | AbelianSchemesAndArithmeticModuliPartII §F5.1 | main | yes | same unit; `H¹(F_q, B) = 0` for an abelian variety `B`, the good-reduction case of the same step; read |
| 6.16 | SchemeAndStackFoundations §0.14 | main | yes | same unit; `henselian_smooth_lifting`: a map from a smooth algebra to `R/I` lifts to `R` for a henselian pair, used on an affine étale chart of the torsor; read |
| 6.16 | SchemeAndStackFoundations §1.15 | main | yes | same unit; `torsorRepresentability`: an fppf torsor sheaf under a flat, locally finitely presented group is an algebraic space; read |
| 6.16 | SchemeAndStackFoundations Layer 2 (cohomology of henselian local rings with arbitrary coefficients) | open head f01f9a3 (its §2.27 there) | yes | same unit; restriction `H^q(Spec R, K) → H^q(Spec κ, i⁻¹K)` is an isomorphism with no torsion hypothesis, which gives "trivial at `Spec κ(v)` iff `0` on `Spec O^h_v`"; read whole |

The comparisons and name warnings outside the needs lines were opened as well and exist under the ids
given: FunctionFieldLeadingTerms §2.7; CrystalsAndSyntomicWindows §1.1, clause (k);
CrystalsAndSyntomicWindowsPartIV §3.4; CrystalsAndSyntomicWindowsPartVII §3.5; AbelianDualityAndLifting
§2.4; ResolutionInPositiveCharacteristic §8.1; DivisorClassesOnSurfacesOverFiniteFields §10.6;
SelmerIwasawaCohomology §2.21; ArithmeticGaloisDuality §D7.7; GrossZagierAndArithmeticHeights §1.1;
HeightsRationalPointsAndObstructions §§0.10, 1.11 and 5.13b (the last states the finite generation the
README quotes); NeronModelsAndSemistableAbelianVarieties §§1.2, 1.9, 1.10, 2.1, 2.2, 6.4b, and its §2.11,
which is the unit CrystalsAndSyntomicWindowsPartVII adds under that id.

## The supplier addition

The unit for the end of Layer 6 of NeronModelsAndSemistableAbelianVarieties was reviewed as part of the
package. It belongs to that roadmap and layer (the function-field form of its §6.4b); it is stated for
every dense open of a curve over a finite field and every abelian variety; clauses (a)–(c) are stated
nowhere else on main or at an open head; its derivation from the sections of its needs line is visible
and complete (table above); its locators are ones this README's References and the supplier's own
§6.4b give, and each was verified in MilneADT (I, Proposition 3.8 at line 1767, printed p. 46; II,
Lemma 5.5 and (5.5.1) at lines 7365–7379, printed pp. 201–202; III, Proposition 9.2 at line 10583,
printed p. 295, proof on p. 296); it has a needs line in the form of §6.4b's, no record line, no gap and
no hidden text; 6.16 is main's next free id (the remark on the second adder of that id is above). C01 is
its one remark.

## Dependency check

```
depcheck: 165 roadmaps, 1122 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 2acd001); CrystalsAndSyntomicWindowsPartVI (#9837 at 9fd16aa); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); AbelianDualityOnTori (#9832 at 3f6cbd8); AbelianDualityAndLifting (#9810 at 0da11d3); NeronModelsAndHeightsPartII (#9835 at ec8eeec); AbelianDualityOnToriPartII (#9800 at a882d7d)
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

On the copy with the two rewritten citations and the two controls (S01):

```
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:192: FunctionFieldLeadingTerms §9.99: not in the README
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:340: CrystalsAndSyntomicWindows §9.98: not in the README
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FunctionFieldLeadingTerms (#9842 at 6edec2e); NeronModelsAndHeights (#9780 at 5ba7b08); CrystalsAndSyntomicWindowsPartVI (#9837 at 9fd16aa); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); AbelianDualityOnTori (#9832 at 3f6cbd8); CrystalsAndSyntomicWindows (#9840 at fb184d9); AbelianDualityAndLifting (#9810 at f3fbafb); NeronModelsAndHeightsPartII (#9835 at ec8eeec); AbelianDualityOnToriPartII (#9800 at a882d7d)
sections: 2 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: 3 of 3. Targets read: 24 sections of the README and 1 supplier unit, every line.
  Checks tested: 43 of the README and 3 of the unit, each recomputed or set against the supplier's
  definition; none false, none vacuous, none a restatement. Sibling citations checked: 106 rows of
  `*Needs:*` citations (table above) and 20 others (comparisons, name warnings, the route of the unit).
  Locators verified: 3 of MilneADT; 14 of OAI26TCD, with the printed page read from each running head
  (§1.2 and (1.1) on p. 2; §13.1 on 62; Definition 13.3 on 63; §13.2.1 and Definition 13.5 on 64;
  Definition 13.6, Lemma 13.7 and the embedding in an integral dual on 65; integral duality and the
  cited arithmetic calculation on 66; §13.3 from 67; §13.4 on 69; §13.4.1 on 70); 1 of OAI26lib
  (Package.lean, the structure `Package`, field by field against 3.9(a)).
- Pinned declarations, each opened at the pin under the name and file the README gives: Tau Ceti
  `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq` (its statement is `A * B.map (map σ) = B` for
  `σ` the `p^f`-power map, `f ≠ 0`, the form the route of 1.5(b) uses),
  `TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact`,
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen`,
  `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`,
  `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, `AlgebraicGeometry.Scheme.Modules.eulerCharBelow`,
  `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`, `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`;
  Mathlib `IsAlgClosed.exists_root`, `IsAlgClosed.exists_pow_nat_eq`, `frobeniusEquiv`,
  `Function.periodicPts`, `HahnSeries.map`, `AddCommGroup.primaryComponent`,
  `CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact`, `Opens.mayerVietorisSquare`,
  `CategoryTheory.ShortComplex.SnakeInput`, `AlgebraicGeometry.Scheme.smallEtaleTopology`.
- A fresh class tested this round: whether an unconditional statement leans on a supplier clause that
  is conditional. 2.24 and 3.12(b) use the identity components `N⁰`, `M⁰`; NeronModelsAndHeights §2.3(c)
  gives an identity model in full only given (R₀)_k, but every clause other than H-quasi-projectivity
  unconditionally, and the route of 2.24 uses only those ("good, with the extension, finite-index and
  lifting clauses"), while `IsHeight` (NeronModelsAndHeightsPartII §3.3(b)) is quantified over good
  models with no projectivity asked. 4.21(b) uses clause (4) of NeronModelsAndHeights §2.2(b) only, which
  that section proves with no hypothesis. So no hypothesis is missing.
- Ownership: families over a window are stated by CrystalsAndSyntomicWindowsPartVII §1.10 and by
  FunctionFieldLeadingTerms §1.27, both earlier in the merge order than this roadmap; this README cites
  the second and names the first in its Conventions and Scope, and owns neither. No roadmap on main or
  at an open head states near zero, height calibrations, bands and strips, the arithmetic package, the
  depth package or counting with a cut. No declaration of `Suggested.lean` has the fully qualified name
  of a declaration of another roadmap.
- Policy: no `lemma`, no `set_option`, no sorry'd data, no machine path, no pull-request number and no
  process narrative in the README, the Lean file, the unit or the manifest; every target has a locator;
  the pull request changes only the package folder (README, Lean file, manifest, metadata, the unit and
  its record, the plan, the reports). Merge order: no UPWARD or CYCLE line; every supplier is on main or
  earlier in the order.
- Headlines: four in the Summary; one statable at the pins and stated; three named in the module
  docstring with the carriers they lack. Nothing in the Lean file is padding.

Filed text: 22 sections compared; departures: none

- The filed conventions paragraph and the filed sentence on the end goal were compared as well (the
  Summary names that end goal and the two roadmaps through which it is reached). The changes of the
  repair of round 1 touch wording, needs lines and Checks only; the statements, statuses (T1, T1 given
  the named classes, the collection's instances of filed §§7, 12 and 21, board issue 45411) and
  citations are as filed, each citation following its text to the place the board gave it, as round 1
  recorded.

## Beyond the filed text

Unchanged since round 1: the general forms 1.23, 2.24, 3.10(b), 3.12(b), 4.21(b) and 4.25, the Checks,
the comparisons, and the unit of NeronModelsAndSemistableAbelianVarieties in place of the filed addition
beside §6.4b.

## Doubts about the filed text

- The filed statuses "proved in the collection's Lean development" (filed §§7, 12 and 21, board issue
  45411) name the library's assembly file, which I could not open (below). The statuses stay as filed.

## Not verifiable

- The declaration names and files of OAI26lib other than SelmerComplexes/Package.lean, and the closed
  terms of its assembly file: the sources cache holds that one file. Nothing was asked for: the
  manifest records the source as certified.
- The clauses of CrystalsAndSyntomicWindowsPartVI §1.1 were not reread line by line this round; its
  head is the one round 1 read, and the clause titles (a)–(k) were checked against the README's uses.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib carries 21 of 50 locators; only SelmerComplexes/Package.lean was readable. Wording and arrangement were compared with that file and with the folder list in the README's References, not with the other files.
- **Licence.** `sources.toml` gives the class `author-page` to two files of a corporate public repository (OAI26lib, OAI26TCD) under Apache-2.0 with an unfilled copyright line; 3.9(a) follows the fields of the library's structure `Package`, in prose.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7a2844cfda286cf325c54734b4f5546c68a1e599", "job": "RT-FunctionFieldLeadingTermsPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
