<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48558#issuecomment-8156865232 -->
Red team round 1 pass a (claude) of 98edd33

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources (MilneADT, OAI26TCD, one file of OAI26lib), none shared beyond standard names and formulas; largest share OAI26lib, 21 of 33 locators; contents compared with OAI26lib through the README's own list of its files only (the library's folder listing was not read): the sections correspond to files of the library, and their order is the one the needs lines force (2.3 and 2.5 need 2.4; 3.9 needs 3.6 and 3.8; 4.10 needs Layer 2 and 4.16–4.17; 5.12 needs 4.10).

**Research link:** The headline is the rank and leading-coefficient formula from one finite primary part of `Ш`, the theorem of Kato and Trihan (2003), with Milne's equivalence for Jacobians (2006) and the OpenAI manuscript's Theorem 1.2 (2026); it feeds the function-field headline of DivisorClassesOnSurfacesOverFiniteFields. Rests on README 1.2, MilneADT III 9.7 and OAI26TCD §§1, 13.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection (not refereed) carries every headline, which meets the tests of published mathematics, personal mathematics and importance. Field: arithmetic geometry. Refereed statements of the formula: Kato–Trihan, Invent. Math. 153 (2003), venue read in OAI26TCD's reference list, text not read; Milne, Arithmetic Duality Theorems, BookSurge 2006, read. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) On the `*Needs:*` lines the sections of AbelianDualityAndLifting, NeronModelsAndHeightsPartII and FunctionFieldLeadingTerms are written as a shorthand in parentheses, so the section check reads none of them.

   A reader of the merge order, and the tool that builds it, lose every section-level edge to three
   suppliers that carry most of the roadmap's objects (groups and duality, Frobenius polynomials, local
   polynomials, heights, fractions, leads, `IsL`, families). The Conventions bullet "Citations" (README
   lines 80–84) says that these sections "are named in parentheses after the roadmap's name", and
   some two dozen places on the `*Needs:*` lines of 1.1, 2.3, 2.4, 2.5, 3.6, 3.7, 3.8, 3.9, 4.16, 4.17, 4.10,
   4.11, 5.12 and 5.15 have the form `NeronModelsAndHeightsPartII (its sections §§1.1 and 1.6)`,
   `AbelianDualityAndLifting (its section §1.1, clauses (a1), (a2) and (b))`,
   `FunctionFieldLeadingTerms (its sections §§1.1 and 1.26)`. How I know they are not read: the section
   check, run on the README as it stands, reports that it read the cited sections of four roadmaps at the
   heads of their open pull requests (DivisorClassesOnSurfacesOverFiniteFields and its Parts II and III,
   and NeronModelsAndHeights) and names neither NeronModelsAndHeightsPartII nor AbelianDualityAndLifting,
   although both have open heads now and both are cited on ten or more `*Needs:*` lines. NeronModelsAndHeights,
   cited in the signed form (`NeronModelsAndHeights §§2.2 and 3.4`), is read; its Part II, cited in the
   parenthesised form, is not. This roadmap also has a section 1.1 of its own, which is the number most
   of these shorthands carry. The smallest repair is the form the Dependencies paragraphs already use:
   `NeronModelsAndHeightsPartII §§1.1 and 1.6`, `AbelianDualityAndLifting §1.1` (the clause letters after
   it, in words), `FunctionFieldLeadingTerms §§1.1 and 1.26`, and likewise
   `DeligneWeightsAndPurity §4.8` and `SchemeAndStackFoundations §2.27` for the two added sections on the
   `*Needs:*` lines of 3.8 and 5.12; the Conventions bullet "Citations" then goes. I opened every one of
   these sections (table below): each exists and states what is used, so the repair changes the form of
   the citations only. I tested it on a copy of the README with the three roadmaps rewritten in the signed
   form: the section check then reads AbelianDualityAndLifting and NeronModelsAndHeightsPartII at their
   open heads and resolves every section cited from them, and it reports the eleven citations of
   FunctionFieldLeadingTerms as unresolved ("no roadmap has that name"), that roadmap being a package on
   the board, earlier in the merge order, with no pull request of the roadmap repository yet. So: the
   signed form for AbelianDualityAndLifting and NeronModelsAndHeightsPartII now; the parenthesised form
   kept for FunctionFieldLeadingTerms alone until it has a head, with the Conventions bullet narrowed to
   say so.

**Summary.** One finding (R01, P2: supplier sections on `*Needs:*` lines written in a form the section
check does not read), five small corrections and three format notes. No stated result was found false:
every worked example and Check that carries numbers was recomputed, the four theorems of
`Suggested.lean` were checked by hand against their README statements, and every supplier section cited
on a `*Needs:*` line was opened.

## C01 — Section 5.15 is labelled T1, but its route passes through clauses of 5.12 that 5.12 itself calls outlines.

The Conventions define T1 as a route that is complete from the cited sections and earlier sections.
The route of 5.15 (a) reads the clauses (1)–(9) back "through 5.12, each step of which is an
equivalence", and uses 5.12 (c), (d) and (h) by name (README lines 1295–1306); 5.12 states its own
status as T2 "with (c), (d), (h) and (i) outlines" (lines 1183–1184). The statement 5.15 (a) is true
(it is the theorem of Kato and Trihan as DivisorClassesOnSurfacesOverFiniteFields §10.7 (c) has it), so
only the label is off: write "Route (T1 given 5.12; T2 through its clauses (c), (d) and (h))", or the
status of 5.12.

## C02 — "A `k`-vector space" in 1.1 (d) is not what the named declaration is.

1.1 (d) (README lines 212–214) says that `H^i(X, M)` is Tau Ceti's
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, "a `k`-vector space", and asks that it be
finite-dimensional over `k`. At the pin that declaration (TauCeti/AlgebraicGeometry/Cohomology/Basic.lean)
is Mathlib's `Sheaf.H` of the underlying abelian sheaf, an additive group in `Type u` with no module
instance. An implementer has to be told where the `k`-action comes from: one clause would do ("with
`k` acting through the endomorphisms of `M` by functoriality"), or a citation of the section that
NeronModelsAndHeights §3.4 (c) uses for `dim_k H^i(X, Lie G)`.

## C03 — Countability of `V` is not used in 2.5 (d) nor in the two Lean theorems.

2.5 (d) takes "a countable set" `V`, and `continuation_of_germ` and `leading_of_germ` carry
`[Countable V]`. The route of 2.5 (b), (c) uses only that a `HasProd` has one limit and that a zero
factor makes it `0`; neither needs `V` countable (and a convergent product with nonzero limit over any
index set has countably many factors different from `1` anyway). Would drop the word and the instance,
or say that it is kept because the places of a base are countable.

## C04 — "Its Addition 8" in 5.12 (h) points to a label AbelianDualityAndLifting does not carry.

5.12 (h) cites "AbelianDualityAndLifting §1.1, clause (g), with its Addition 8" (README line 1146), and
the supplier contract repeats it (line 1503). AbelianDualityAndLifting at its open head has clause (g)
of §1.1 (tangent modules as the kernel of reduction on dual-number points, identified with
`Hom_R(s^*ω_G, R)` through SchemeAndStackFoundations §3.15), which is what 5.12 (h) uses, and no label
"Addition 8" anywhere. Cite clause (g) alone, or the section of the roadmap the addition went to.

## C05 — The Downstream consumers and 5.14 cite section numbers of two roadmaps that have no text yet.

"FunctionFieldLeadingTermsPartIII derives the torus class … from twelve classes; TransferToTheTorus
reduces …" (README lines 1357–1360) and "the closed term of GmKT (FunctionFieldLeadingTermsPartIII
§3.10)" (line 1262) are written in the present tense about roadmaps that are filed on the board with no
design and no line of the merge order (TransferToTheTorus) or no design (Part III), so a reader who
looks for §3.10 finds nothing. The Scope section already has the right wording ("not treated here;
4.10 takes the transfer class as a hypothesis"). Say "planned" in these two places and drop the
section number until the text exists. The other provenance citations of 5.14 that are not on main or
in an open pull request (FunctionFieldLeadingTermsPartII §§2.7, 3.12, 4.21; AbelianDualityAndLiftingPartII
§§1.2, 2.3, 3.5; CrystalsAndSyntomicWindowsPartVII §3.7) do have those section headings in their
accepted designs on the board.

## N01 — Several open pull requests and board packages add a section 2.27 to SchemeAndStackFoundations.

The second to merge renumbers its addition and its citations. At the head of the pull request of
RankGapsOnThickCrosses, SchemeAndStackFoundations §2.27 is another section and the section on Godement
cochains on the small étale site, which the unit `additions/godement-sheafh-naturality.md` needs, is
§2.28.

## N02 — "Which RankGapsOnThickCrosses adds to it" and "the section NeronModelsAndHeightsPartII adds to HeightsRationalPointsAndObstructions" are process wording.

In the supplier contract for SchemeAndStackFoundations (README lines 1545–1548), in 5.12 (d) (lines
1110–1112) and in the unit's needs line the section is named by its title and by who adds it. Once the
section has an id on main, cite the id.

## N03 — One line of the Conventions is over 130 characters.

The sentence beginning "*Proved in the collection's Lean development*" (README line 157) is not wrapped.

## The adversarial pass: values computed

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `ghost`, `IsLead` (Lean), 2.4 Checks | `(1, 1−X)`; `(1+X, 1)`; `(1−X, 1)`; `(1−2X, 1)` | `gh_n = 1`; `(−1)^(n−1)`, lead `(0, 2)`; `gh_n = −1`, lead `(1, 1)`; `gh_n = −2^n`, `F(0.9) = −0.8`, lead `(0, −1)` | agree with README and docstring | none |
| 1.1 (c) uniqueness of `Leading` | `L = s − 1`, `r = 0, 1`; `r′ > r` | limit `0` at `r = 0` (excluded by `a ≠ 0`), `1` at `r = 1`; quotient by `(s−1)^(r′−r) → 0` diverges | holds | none |
| 1.1 Check, constant `E/ℙ¹` | `p = 2`, `a = 1`, `N₀ = 2` | `den(1) = (1 − a + p)(1 − a/p + 1/p) = N₀·N₀/p = 2`; `L(1) = 1/2`; formula `p/N₀² = 1/2` | equal | none |
| 1.1 (g) junk values | `Ш` infinite; a torsion order `0`; infinitely many `c_v ≠ 1` | `Nat.card = 0`; division by `0` is `0`; `finprod = 1` | formula `0` in the first two, excluded by `a ≠ 0` of `Leading` | none |
| 2.3 (a) | `Y = 𝔸¹`, `d = 1`; `𝔾_m ⊂ 𝔸¹`, `d = 0`; `Y` empty; `k` of another characteristic | `p^n ≤ 1·p^n`; `q − (q − 1) = 1 ≤ 1·q⁰`; `0 ≤ 0`; `0 ≤ C` | holds | none |
| 2.3 (b) | place `T² + T + 1` of `ℙ¹_(𝔽₂)` | `2` maps to `𝔽₄`, `0` to `𝔽₂`, `𝔽₈` | holds | none |
| 2.3 (c), torus Check | `E × 𝕋_p`; `E : y² + y = x³` over `𝔽₂` at the place of degree `2` | `gh_n(L) = −a_n/p^n + a_n = (p^n − 1)a_n/p^n`; `Z(𝕋, z/α)Z(𝕋, z/β) = (1 − z/α)(1 − z/β)/((1 − βz)(1 − αz)) = L(z)`; factor `(1 + z²/2)^(−2) = 64/81` at `z = 1/2`, multiplicity-free `8/9` | agree | none |
| 2.4 (e), `lead_pos_of_bounded_ghost_add` | `G = 1`; `F = (1−2X, 1)`, `G = F⁻¹`; `denG(1) = 0` | reduces to (d); `gh` sum `0`, `G(1) = −1`, lead `(0, −1)` (hypothesis `G(1) > 0` fails, as it must); `0 < 0` false, vacuous | true as typed | none |
| 2.5 (a) rotation | `d = 2`, `Q = 1 + X + X²`; `d = 1` | `Q(z) + Q(−z) = 2 + 2z² = 2·(1 + z²)`; `Q = Q` | holds | none |
| 2.5 (b), `continuation_of_germ` | `e = 2`, `F = (1, 1 − X²)`; `V` empty; a zero factor | `contract₂ den = 1 − X`, `1/(1 − z²) = F(z)`; `num = den`, product `1`; partial products eventually `0 ≠ F(z)` near `0` | true as typed; `shiftValue (p^e)` of the contraction is `N(z^e)` since `log(p^e) = e log p` | none |
| 2.5 (c), `leading_of_germ` | `e = 2`, `F = (1 − X², 1)` | lead `(1, 2)`; `L′ = 1 − q^(1−s)`, `L′/(s − 1) → log q = 2 log p = a·log p` | true as typed (`r : ℕ` cast to `ℤ` in `IsLead`) | none |
| 3.6 (a) induction | `n = 0`; `{1/2, 1/2}`; elliptic curve | `0 ≤ ρ²`; `1/4 ≤ 9/4`; `#E/q − (1 − a/q) = 1/q ≤ 9/q`; step `2·3^n ρ² + 3^n ρ² = 3^(n+1) ρ²` | holds | none |
| 3.6 (b) | `E × 𝕋_p` | difference `(p^n − 1)/p^n ≤ 1 ≤ 9` | holds | none |
| 3.7 | elliptic curve; `ℙ¹`; `Spec k` | `p^n(α^(−n) + β^(−n)) = α^n + β^n`, `gh_n(L) = −(α^n + β^n)`, `L(1) = #E(𝔽_p)`; `L = (1, 1)` | holds; the geometric convention gives size `p^(3n/2)` against `p^(n/2)` | none |
| 3.8 (b), (c), `two_main_terms` | curve (`d = 0`); `ℙ¹ × ℙ¹` (`d = 1`); general `X` by Poincaré duality | `1 = dim H²`; `(q+1)²/q − q = 2 + 1/q ≤ 3`; `q^(−nd)·tr(F^n \| H^(2d+1)) = Σ ᾱ_j^n = −gh_n(L)`, the rest bounded by `Σ_(i≥2) dim H^i` | true as typed (`K : Type u`, `n = finrank k K ≥ 1`) | none |
| 3.8 (a) arith, Conventions witness, unit 4.8 | `ℙ¹`; elliptic curve; `Spec 𝔽₄/𝔽₂`; `𝔾_m/𝔽₂` | `1 + 1/q = (q+1)/q`; `1 − a/p + 1/p = (p + 1 − a)/p`; swap of two lines, trace `0 = #X₀(𝔽₂)`; `f^* = 1/2` on `H¹`, weight `2 ≠ 1` (purity needs projective) | holds | none |
| 3.9 (b) | `E × 𝕋_p ⊂ E × ℙ¹` | `gh_n(L) + gh_n(F) = (p^n − 1)a_n/p^n − a_n = −a_n/p^n`, bounded by `2`; lead `(0, 1/p)`; general bound `C + 3^(2d) + 1` from the two estimates | holds | none |
| 4.16, 4.10 (e), (f) | `E × 𝕋_p`; zero family | `volume = p·(N₀/p)² = N₀²/p`, `lead(f, 1) = 1/p`, `u = (N₀/p)²`, `a/u = p/N₀²` = formula; `lead(f, d) = d`, `u = 1` | holds | none |
| 4.10 (c) | rank one, `h(x, y) = 2` | `d = 2`, `r = 2 log p` | holds | none |
| 4.17 (b) | `Φ` = "is the generic data of a family with `KT`" | the class is then the statement that every dual triple with Néron models is such data | determines the intended object | none |
| 5.12 (f) | `L′ = 1 − p^(1−s)` | `Leading(L′, 1, log p)`, meromorphic order `1` | holds | none |
| 5.12 Check, degrees | `O(1)` on `ℙ¹_(𝔽₄)` | absolute degree `2`, statement-file degree `2 log 2 = log 4` | holds | none |
| 5.15 Check | nonsplit `I₅` | Frobenius acts by `−1` on `ℤ/5`: one fixed component, three orbits | holds | none |
| unit 2.27 Checks | one-point space, `0 → ℤ → ℤ → ℤ/2 → 0`; `Spec 𝔽_p` with all geometric points | no retraction (`2m = 1`), extension `m ↦ m/2` into `ℚ`; `Γ(X, G(ℤ))` a product of copies of `ℤ` against `H⁰ = ℤ` | holds | none |

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes, open head | yes | bases, places, `deg B` divides `deg v`; `Ш(A/K)` and (e) |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§4.2 and 10.4 | yes, open head | yes | continuations and regulators of §10.4 are the predicates recalled |
| 1.1 | AbelianDualityAndLifting §1.1, clauses (a1), (a2), (b) | yes, open head | yes | shorthand form on the line (R01) |
| 1.1 | NeronModelsAndHeights §§2.2 and 3.4 | yes, open head | yes | (a) Néron models and `c_v`; (b), (c) Lie bundle, `χ`, volumes |
| 1.1 | NeronModelsAndHeightsPartII §§2.2 and 3.3 | yes, open head | yes | shorthand form (R01) |
| 1.1 | JacobianChallenge §E.2 | yes, main | yes | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes | yes | last bullet: étale and fppf `H¹` agree for smooth `A` |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | `K` infinite, windows |
| 2.3 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes | yes | (b) (i), (v), (d); shorthand form (R01) |
| 2.3 | FunctionFieldLeadingTerms §§1.1 and 1.26 | yes, board package | yes | shorthand form (R01) |
| 2.3 | AbelianDualityAndLifting §1.1 | yes | yes | shorthand form (R01) |
| 2.3 | WeilConjectures §0.2 | yes, main | yes | |
| 2.3 | DeligneWeightsAndPurity §1.5 | yes, main | yes | |
| 2.3 | SieveMethodsAndPrimePatterns §5.4 | yes, main | yes | the bold unit *Uniform algebraic point counts* |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 1.3 (a) | yes | yes | additivity, ring maps, products of leads; shorthand form (R01) |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 2.5 | FunctionFieldLeadingTerms §§1.1 (a) and 1.3 (a) | yes | yes | shorthand form (R01) |
| 3.6 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes | yes | shorthand form (R01) |
| 3.6 | NeronModelsAndHeights §1.1 | yes | yes | the torus |
| 3.6 | AbelianDualityAndLifting §1.1 | yes | yes | shorthand form (R01) |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes, open head | yes | (b) `exists_picVar`: injective, equivariant, `n·L` in the image for torsion `L` |
| 3.7 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes | yes | (b) (iv), (d) |
| 3.7 | FunctionFieldLeadingTerms §§1.1 (a) and 1.2 | yes | yes | `gh_n(Det(A)) = −tr(A^n)` |
| 3.7 | SchemeAndStackFoundations §§2.1 and 2.11 | yes, main | yes | |
| 3.7 | EtaleCohomologyFoundations §§F.3 and F.4.5 | yes, main | yes | headings and opening statements read |
| 3.8 | DeligneWeightsAndPurity §4.3 | yes, main | yes | |
| 3.8 | DeligneWeightsAndPurity Layer DWP.4, §4.8 | the package's unit; next free id of the layer on main (last unit 4.7) | yes | derivation checked (below) |
| 3.8 | EtaleCohomologyFoundations §§F.3.0, F.3, F.4.2, F.4.5 and F.10.2 | yes, main | yes | F.3.0 is for torsion sheaves of order invertible in `k`, as used |
| 3.8 | GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a and R17.6.3b | yes, main | yes | stated for separated schemes of finite type, not only curves |
| 3.8 | NeronModelsAndHeightsPartII §1.6 | yes | yes | |
| 3.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | |
| 3.8 | FunctionFieldLeadingTerms §1.1 (a) | yes | yes | |
| 3.9 | ResolutionInPositiveCharacteristic §§8.1 and 9.4 | yes, main | yes | 9.4 (c) |
| 3.9 | FunctionFieldLeadingTerms §§1.5 (b) and 1.26 | yes | yes | 1.5 (b) names this roadmap as the place of its proof |
| 3.9 | NeronModelsAndHeights §1.1; AbelianDualityAndLifting §1.1 | yes | yes | |
| 4.16 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes | yes | |
| 4.16 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes | `volume(G, E)` of (c) |
| 4.16 | NeronModelsAndHeightsPartII §§3.3 and 3.4 | yes | yes | |
| 4.16 | FunctionFieldLeadingTerms §§1.3 (a), 1.26 and 1.27 | yes | yes | |
| 4.17 | FunctionFieldLeadingTerms §1.27; NeronModelsAndHeights §§1.1 and 2.2; AbelianDualityAndLifting §1.1 (b); DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 4.10 | NeronModelsAndHeightsPartII §§1.1, 1.6, 2.2, 3.3 and 3.4 | yes | yes | 2.2 (c) has the five conclusions that 4.10 (f) lists; 3.4 (b) is stated with no hypothesis |
| 4.10 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes | (b) clause (1) takes no hypothesis |
| 4.10 | AbelianDualityAndLifting §2.4 | yes | yes | (existence) |
| 4.10 | FunctionFieldLeadingTerms §§1.3 (a), 1.26 and 1.27 | yes | yes | |
| 4.10 | SchemeAndStackFoundations §§2.5 and 2.6 | yes, main | yes | |
| 4.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 4.11 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3 | yes | yes | one prime `ℓ ≠ p`, existence only |
| 4.11 | AbelianDualityAndLifting §1.1 (a2) | yes | yes | |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4, 10.7 and 10.8 | yes | yes | 10.1 and 10.2 by heading only |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes | yes | |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | (d) |
| 5.12 | NeronModelsAndHeightsPartII §§2.2, 2.8, 3.3, 3.4 and 3.5 | yes | yes | (g), (model), (extend), (bound) |
| 5.12 | NeronModelsAndHeights §2.2 | yes | yes | (d), with the statement file |
| 5.12 | AbelianDualityAndLifting §1.1 (a1), (a2), (b), (g) | yes | yes | "Addition 8" is no label there (C04) |
| 5.12 | SchemeAndStackFoundations Layer 2, the section on Godement cochains on the small étale site | at the head of the pull request of RankGapsOnThickCrosses (as §2.28); not on main | yes | *etaleGodement_cohomology*, *etaleGodement_pointSystem*, *etaleGodement_functorial* |
| 5.12 | SchemeAndStackFoundations §2.27 | the package's unit; next free id of Layer 2 on main (last unit 2.26) | yes | N01 |
| 5.13 | DivisorClassesOnSurfacesOverFiniteFields §10.8 | yes | yes | |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 5.3 and 10.7 | yes | yes | 5.3 (a): one primary part, `ℓ = p` allowed; 10.7 (c) |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.3 and 5.2 | yes | yes | 5.2 (c) |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8; NeronModelsAndHeightsPartII §§2.2, 3.4 and 3.5; NeronModelsAndHeights §2.2 | yes | yes | |
| unit 4.8 | DeligneWeightsAndPurity §4.3; EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.2 and F.10.2b; InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, main | yes | F.2.2 has invariance under extension of separably closed fields |
| unit 2.27 | SchemeAndStackFoundations §§2.1 and 2.5; the section on Godement cochains | main; the open head for the last | yes | |

## Verified sound

- **Declarations read: 12 of 12** (8 definitions, 4 theorems), each against its elaborated type and its
  README statement. The four theorems are true as typed by the arguments recorded in the table above;
  none is a one-tactic consequence of the library, none has a `sorry`'d definition, a `set_option`, a
  `lemma` or a lost binder. No statable headline is missing: 2.3 (c), 3.9 (b), 4.10, 4.11, 5.12 and
  5.15 need Frobenius polynomials of fibres, Néron models, local polynomials, heights or `Ш`, which the
  pins lack, and the module docstring names each.
- **Targets read: 17 sections** (1.1, 1.2, 2.3–2.5, 3.6–3.9, 4.16, 4.17, 4.10, 4.11, 5.12–5.15), every
  clause, and the two units under `additions/`.
- **Checks: 46 in the README and 8 in the two units read; every one that carries numbers recomputed**
  (table above). None is false; none is a restatement of its definition.
- **Locators verified: 7.** MilneADT III, Corollary 9.7 (p. 298) with the hypotheses before Proposition
  9.6 (p. 297) (MilneADT lines 10655–10685); OAI26TCD Theorem 1.2 and the reference to Kato and Trihan
  (p. 2, lines 49–84), §13.2 (p. 63, lines 3134–3154), §13.4 (p. 70, lines 3459–3468), §13.5 (pp. 73–74,
  lines 3652–3668); OAI26lib, LFunctions/BirchSwinnertonDyer.lean, the fourteen names 4.10 and 4.11 list
  (lines 42–243), with `kt` applied as 4.16 (b) states `KT(f)` and `SpreadKT.spread` as 4.17 (b) states
  the transfer class.
- **Pinned declarations: 31 opened** (22 of Mathlib, 9 of Tau Ceti), all present under the names the
  README and the units give; `rightDerivedΓIsoGodement` and `moduleCohomologyForgetComparison` have the
  directions 5.12 (h) says.
- **Sibling citations: 64 rows above, all resolved** at main, at an open head or (for
  FunctionFieldLeadingTerms) in its package on the board.
- **The unit DeligneWeightsAndPurity §4.8.** Its derivation from §4.3 holds: `g^* = (Φ^*)^(−1)`,
  `⟨g^*a, b⟩ = q^(−d)⟨a, Φ^*b⟩`, hence `tr(g^* | H^i) = q^(−d) tr(Φ^* | H^(2d−i))` and the alternating
  trace is `#X₀(k)/q^d`; the three Checks give `(q+1)/q`, `(p + 1 − a)/p` and `0`. It belongs to the
  layer of §4.3, is not stated in DeligneWeightsAndPurity (which has purity for the geometric Frobenius
  only), carries no record line and no gap, and takes the next free id (4.8 after 4.7) in the form of
  the last unit.
- **The unit SchemeAndStackFoundations §2.27.** Naturality and connecting maps on the Zariski site
  (horseshoe, two corrections by homotopy, the second extended along a non-split injection into
  injectives) and the pullback clause on both sites (two maps of `δ`-functors out of a universal one
  that agree in degree `0`) are correct as written; the étale half of naturality is cited, not restated.
  It takes the next free id of Layer 2 on main (2.27 after 2.26).
- **Policy.** The pull request changes only the package folder; no pull-request number, date of work or
  machine path in the README, the Lean file or the units; every section has a `*Needs:*` line and a
  locator.
- **Dependency check** (output): `depcheck: 163 roadmaps, 1081 edges, 0 problem(s)`.
- **Section check** (output): `sections: citations of roadmaps not on main read against the head of the
  open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (at f01f9a3);
  DivisorClassesOnSurfacesOverFiniteFields (at a9f7fc6); NeronModelsAndHeights (at 2acd001);
  DivisorClassesOnSurfacesOverFiniteFieldsPartII (at b7db0ce)` and `sections: 0 finding(s) against
  ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Ownership.** FunctionFieldLeadingTerms §4.23 states the Euler product of an abelian scheme as an
  identity of formal power series over `ℚ_ℓ`; 2.3 (c) is its analytic form near `0` for windows and is
  no second copy. `ghost` and `IsLead` restate FunctionFieldLeadingTerms §§1.1 (a) and 1.3 (a) under this
  roadmap's namespace, as the README says. No declaration shares a fully qualified name with a roadmap I
  could read.
- Filed text: 14 sections compared; departures: none. The filed citations of TransferToTheTorus §1 are
  not carried as citations: that roadmap is in no line of the merge order, so fractions, leads, `IsL`
  and families are cited where the board placed them (FunctionFieldLeadingTerms §§1.1, 1.3, 1.26, 1.27)
  and `KT(f)`, the leading value and the two classes are stated here (4.16, 4.17), as the package's
  report records; each statement agrees with the filed one. §14's lists (all named terms, the ten known
  results and the twenty-two surface terms) are complete in 5.14.

Source independence: 12 passages compared with 3 sources (MilneADT, OAI26TCD, one file of OAI26lib), none shared beyond standard names and formulas; largest share OAI26lib, 21 of 33 locators; contents compared with OAI26lib through the README's own list of its files only (the library's folder listing was not read): the sections correspond to files of the library, and their order is the one the needs lines force (2.3 and 2.5 need 2.4; 3.9 needs 3.6 and 3.8; 4.10 needs Layer 2 and 4.16–4.17; 5.12 needs 4.10).

Research link: The headline is the rank and leading-coefficient formula from one finite primary part of `Ш`, the theorem of Kato and Trihan (2003), with Milne's equivalence for Jacobians (2006) and the OpenAI manuscript's Theorem 1.2 (2026); it feeds the function-field headline of DivisorClassesOnSurfacesOverFiniteFields. Rests on README 1.2, MilneADT III 9.7 and OAI26TCD §§1, 13.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection (not refereed) carries every headline, which meets the tests of published mathematics, personal mathematics and importance. Field: arithmetic geometry. Refereed statements of the formula: Kato–Trihan, Invent. Math. 153 (2003), venue read in OAI26TCD's reference list, text not read; Milne, Arithmetic Duality Theorems, BookSurge 2006, read. No cited author matches the pull request's author.

## Not verifiable

- KT03, the main theorem of Chapter I (p. 541): the text is paywalled and settled as uncertified. The
  page is the one OAI26TCD cites for the same theorem (p. 2 and §13.2).
- The files of OAI26lib other than LFunctions/BirchSwinnertonDyer.lean (the locators of 1.1, 1.2,
  2.3–3.9, 4.16, 4.17, 5.12–5.14): only that one file was available to me as text, so the declaration names
  in the other locator lines, and the table of closed terms of 5.14, were not checked against the library.
- FunctionFieldLeadingTermsPartIII §3.10 and the description of TransferToTheTorus in 5.14 and in the
  Downstream consumers: neither roadmap has a text (C05).
- No Lean was run in this pass: the theorems were checked by hand against their elaborated types.

## Questions for the author

- 1.1 (j), field 8 asks exactly one family with `LocalPolynomials(A, P)` and field 10 then quantifies
  over every family `P′`: is the second quantifier kept only because the formal library's `Claim` has
  it? Nothing depends on the answer.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` reuses names of the OpenAI library (`Continuation`, `Leading`, `lValue`, `Germ`, `IsLead`; repository github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD), which `sources.toml` records as Apache-2.0; I read one of its files.
- **Not tested.** OAI26lib has the largest share of the locators (21 of 33) and I could read only one of its files: wording and arrangement were compared with that file and with the README's own list of files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "98edd33838b4430722f4210b8288fe42836aa7a7", "job": "RT-FunctionFieldLeadingTermsPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
