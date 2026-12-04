# Review of MacaulayHilbertFunctions (pull request #3528 at c3b2628)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, both about proof routes and neither about a statement: every stated result survived the computations below. The route of Gotzmann's persistence theorem (3.5) stops before the step that carries the theorem and hands the missing theory (graded Betti numbers, cancellation, resolutions of lex ideals) to nobody; and the route of Green's theorem (3.4) uses two numerical lemmas that 1.2 does not contain. There are five small corrections and three format notes, none blocking. The humans who approve have two points to decide (a licence line of a prior formalization, and three texts that could not be read).

## R01 (P1) — The route of 3.5 ends at `κ = 0`, which is the content of Gotzmann's persistence theorem, and the theory needed to prove it has no owner

An implementer who follows 3.5 proves everything up to `H(d + 2) = b^⟨d+1⟩ − κ` and is then told that "whoever builds 3.5 supplies either Green's argument for `κ = 0` or these three results". That is a headline theorem resting on prerequisites that no layer, no supplier section and no pinned declaration provides.

How I know. The README says so itself (3.5, *Needs* line and the last sentences of the route). I checked the sources it gives: Dellaca's Theorem 2.2(3) is proved by a bare reference to Green's paper (Dellaca15 line 128); Güntürkün's Theorem 2.8 and Hoefel–Mermin's Theorems 2.8 and 2.9 are stated without proof; the only proof among the sources read is Dellaca's proof of Theorem 6.1 (Dellaca15 lines 659–680), which uses Pardue's deformation of an ideal to its lex ideal (Lemmas 6.6 and 6.7 there), consecutive cancellation of graded Betti numbers (Lemma 6.3) and the linear resolutions of lex ideals. The README lists three missing results; the cited proof needs a fourth, Pardue's theorem, which the route mentions ("by Pardue's operations") but does not list as missing. The step is not a routine reduction: with `V = I_d` and `W` its space of leading monomials, minimal growth of `S_1 V` gives `in(S_1 V) = S_1 W`, but `in(S_2 V) ⊇ S_2 W` bounds `dim S_2 V` from below, which is the direction Macaulay's bound already gives; the upper bound needs that the syzygies of `W` are linear, which is the resolution input above.

The smallest change: give the missing theory an owner. Either add a layer (or sections of Layer 3) whose targets are exactly the inputs of the chosen proof, each with hypotheses and a locator, and list them in the *Needs* line of 3.5: for Dellaca's proof, minimal graded free resolutions and graded Betti numbers of `S/I` (GroebnerGeometry §4.9 on main already owns finite graded free resolutions of finitely generated graded modules over a polynomial ring and can be cited for that part), consecutive cancellation under passage to an initial ideal, Pardue's deformation to the lex ideal, and the resolution of lex ideals; or, for the route through Gotzmann's regularity theorem, that theorem and the regularity notions it needs. Or name a roadmap on main that owns them, by section. The statement of 3.5 and its Lean form need no change.

## R02 (P2) — The route of 3.4 uses a third operator and two numerical lemmas that 1.2 does not state

The *Needs* line of 3.4 is "1.1, 1.2", and the route says "Blancafort uses items 1, 3 and 4 there". An implementer who follows Blancafort's proof reaches a step that none of the five items of 1.2 gives.

How I know. In the inductive step (case (1), subcase (a)) Blancafort's proof concludes by two results quoted from Robbiano's notes, Corollaries 4.11 and 4.12 of the reference he calls [Rob90] (Blancafort95 lines 580–582), about the operator he writes `(n_d)^+ = ∑ C(k_j + 1, j)` (defined at Blancafort95 line 221). Robbiano's notes are not among the README's sources, and neither that operator nor any relation about it is in 1.2: item 3 is his Corollary 4.6(a), items 1, 2 and 4 are Blancafort's Lemma 2.1. The text extraction loses the overlines at that step, so I reconstructed the two facts and tested them: writing `a^+ = ∑ C(m_j + 1, j)` over the expansion of `a` in degree `d`, (i) `a^+ ≤ r` if and only if `a ≤ r_⟨d⟩`, and (ii) `a^+ = a + (a − a_⟨d⟩)^+`, the last operator taken in degree `d − 1`. Both hold for `1 ≤ d ≤ 5` (`2 ≤ d` for (ii)) and all `a, r < 150`, with no exception.

The smallest change: add to 1.2 the item or items that this step needs (the two above are what my reconstruction gives; check them against Robbiano's statements or prove them in the style of items 3–5), with a Check, and correct the sentence "Blancafort uses items 1, 3 and 4 there" to name them. If another proof of Green's theorem is meant instead, name its numerical inputs.

## C01 — 3.2 is called "not a target" because another library proves it, but the roadmap states it, proves it and uses it

The heading "3.2 Macaulay's bound (not a target)", the sentence "This is already formalised in a maintained public library … so it is not a target here", the last sentence of the first headline in the Summary and the module docstring of `Suggested.lean` all remove Macaulay's bound from the plan on the ground that `facebookresearch/atlas-lean` proves it. That library is neither Mathlib nor Tau Ceti, so the result is not available to anything built here; and the roadmap needs it: the forward half of 3.3 is this bound, and 3.5 applies it to `R'` ("Macaulay's bound for `R'` (3.2)"). A reader is told that a statement the routes depend on is nobody's work.

Nothing is missing mathematically, since 3.2 has its argument (from 3.1 and 2.1) and 3.3 contains it. It would be enough to say that 3.2 is a corollary of 3.1 and 2.1, stated on its own because 3.3 and 3.5 use it, and to keep the credit to the prior formalization in Scope where it already stands.

## C02 — Scope says GroebnerGeometry owns the Hilbert functions "of toric rings"; it also owns the Hilbert function, series and eventual polynomial of graded modules over a polynomial ring

GroebnerGeometry §4.9 on main ("Hilbert functions, Hilbert series and syzygies of graded modules") defines, for every finitely generated graded module over `κ[x₀, …, x_N]`, its Hilbert function `n ↦ dim M_n`, its Hilbert series and its eventual Hilbert polynomial, and proves the graded syzygy theorem. `hilbertFunction I` here is that function for the cyclic module `S/I`, and the existence of the eventual polynomial in 3.6 is the same fact for `S/I`. The Scope line names only the toric case (§2.6 there), and the description's "Boundaries" repeats it.

Would you cite §4.9 in Scope, with one clause on how the definition here relates (the dimension of the image of `S_d` in `S/I`, which is the degree-`d` piece of `S/I` for homogeneous `I`) and on what 3.6 adds (the Gotzmann shape of the polynomial, proved without the syzygy theorem)?

## C03 — The hypothesis `1 ≤ a` of `isMacaulayExpansion_iff`, and `a ≥ 2` in item 4 of 1.2, are implied by the rest

For `d ≥ 1` and `a = 0` both sides of 1.1 say `s = []`: every term `C(s_k, d − k)` of an admissible nonempty list is at least `1`, and `macaulayCoeffs d 0 = []`. (Enumerated for `1 ≤ d ≤ 4`, every admissible list with entries at most `9`, every `a` from `0`: the only expansion of each `a` is the greedy list.) In item 4, `m_δ > δ` already excludes `a = 1`, whose list is `[d]`. Neither hypothesis is wrong; if they are kept because the sources state the range `a ≥ 1`, a clause saying so would stop an implementer from looking for the case that needs them.

## C04 — Item 4 of 1.2 is attributed to Blancafort's Lemma 2.1, which states only a strict inequality

Blancafort's Lemma 2.1(ii) says that if `k_δ > δ` then `((n − 1)_d)^− < (n_d)^−` (Blancafort95 line 267). Item 4 claims the equality `(a − 1)_⟨d⟩ = a_⟨d⟩ − 1`, which is true (the README's own hockey-stick argument proves it; checked for `1 ≤ d ≤ 6`, `a < 300`) but is not what the source lists. "Blancafort, Lemma 2.1 (items 1, 2 and, as an inequality, 4); the equality in item 4 is proved here" would be accurate.

## C05 — Two sentences of the description are not what the head shows

"It added 1.2 so that every route input is owned": the head's own 3.5 says one step has no owner (R01), and the route of 3.4 needs lemmas outside 1.2 (R02). "Toric Hilbert functions (GroebnerGeometry)" under Boundaries leaves out GroebnerGeometry §4.9 (C02). Text that would be right: "It added 1.2 for the arithmetic used by 3.3 and 3.5; the routes of 3.4 and 3.5 have inputs listed as open", and the boundary as in C02.

## N01 — Three Checks reuse a source's worked example without a locator at the Check

The ideal `(x³, xy, y⁴, yz, z²)` of the Check of 3.1 with its list of surviving monomials is Güntürkün's Example 2.3; `21^⟨4⟩ = 28` is his example on p. 3; `7^⟨3⟩ = 9` is Favacchio's in §1. The References name the first two; a locator at each Check would say where they come from.

## N02 — Several Checks report random experiments that a reader cannot repeat

"1000 cases (random homogeneous monomial and binomial ideals …)" in 3.4 and "2884 random monomial ideals" in 3.5 state the outcome of a run, not a computation a reader can redo. One determinate instance each (an ideal, a form, the two numbers) would test the same thing.

## N03 — The README names no consumer of its headline theorems

The Summary places the roadmap "beside" Hilbert–Serre but says nothing that uses Macaulay's, Green's or Gotzmann's theorems. One sentence on what they are for (the sources read give the Eisenbud–Green–Harris conjecture, reductions of ideals, and embeddings of Quot schemes) would help a reader place it.

## Questions for the author

- 3.4 and 3.5 pass from `S/(I + (ℓ))` to a quotient of a polynomial ring in `n − 1` variables ("after a change of variables" in Blancafort, "a quotient of a polynomial ring in `n − 1` variables" in 3.5). No target says that a linear change of coordinates preserves `hilbertFunction` and the generation degree, or identifies `hilbertFunction (I ⊔ (ℓ))` with a `hilbertFunction` in `Fin (n − 1)` variables. Is that meant to be part of 3.4, or an item of its own? I could not tell from the *Needs* lines.
- The locators into Mermin–Peeva, Mermin's thesis and Gasharov could not be opened (see below). Do the numbers cited for Mermin–Peeva (Lemmas 2.5, 2.7, 2.10, 2.19, Theorems 2.18, 2.20) agree with the published version in J. Algebra, or only with the copy on the author's page?

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `isMacaulayExpansion_iff` | `1 ≤ d ≤ 4`, lists with entries ≤ 9, `a` from 0; `d = 0`, `a = 1` | unique expansion = greedy list in every case, 0 failures; `d = 0`: only `a = 0` has one (hypothesis `d ≥ 1` needed) | true | C03 |
| 1.1 operators, Lean `#eval` | `(4,21)`, `(3,7)`, `(1,3)`, `(2,3)`, `(0,1)`, `(2,0)` | coeffs `[6,4,2,1]`; `28`, `6`; `9`; `6`; `4`; `0`; `0` | agree with Checks | none |
| 1.2 items 1–5 | `1 ≤ d ≤ 6`, `0 ≤ a < 300`, `b < a + 60` | 0 failures; `21 − 6 = 15`; `28 = 21 + 7`; `3_⟨2⟩ = 4_⟨2⟩ = 1` | true | C03, C04 |
| 2.1 `lexSegment_upperShadow` | `0 ≤ n ≤ 5`, `0 ≤ d ≤ 4`, every segment (282 cases) | shadow a segment always; count `= a^⟨d⟩` for `d ≥ 1`; `d = 0`, `L = ∅`: `n` outside vs `1^⟨0⟩ = 0` | true, `d ≥ 1` needed for the count | none |
| 2.2 `card_upperShadow_lexSegment_le` | `n ≤ 3`, `e ∈ {0,1,2,3,⊤}ⁿ`, `d ≤ 4`, box ≤ 12, all `A` (22936 cases) | monotone `e`: 0 failures; non-monotone: 910 failures; `e = (3,2)`, `d = 1`: `2` vs `1` | true, monotonicity needed | none |
| 3.1 lex ideal | `(x³,xy,y⁴,yz,z²)`; `n = 0`; `I = 0`, `⊤` | `H = (1,3,3,2,0,0)`; lex sizes `0,3,8,all`; zero and unit ideals are lex | consistent | none |
| 3.2 bound | `(1,2,4)`; `I = 0` | `2^⟨1⟩ = 3 < 4`; `C(n+d−1,d)^⟨d⟩ = C(n+d,d+1)` | consistent | C01 |
| 3.3 characterisation | every O-sequence `h(0..4)`, `h(1) ≤ n ≤ 3` (239); `n = 0`; `(1,3,5,8)` | shadows nested, 0 failures; `n = 0` forces `(1,0,0,…)`; `5^⟨2⟩ = 7 < 8` | true | none |
| 3.4 Green | `n = 0`, `n = 1`; `𝔽₂`, `(xy(x+y))`, `d = 3`; `I = 0` | `0 ≤ 0`; `0 ≤ 0`; `H = 3`, `3_⟨3⟩ = 0`, forms give `3,1,1,1`; `C(n+d−1,d)_⟨d⟩ = C(n+d−2,d)` | statement consistent; Blancafort Thm 2.2 with `R₀ = k` gives it | R02 |
| 3.5 persistence | `(x²)`; `(x², y⁴)`, `d = 2`; `I = 0`; `I = ⊤`; numerical chain of the route | `H = (1,2,2,2,1,0)`, `2^⟨2⟩ = 2^⟨3⟩ = 2`, `H(4) = 1 < 2`; chain `b ≤ a + (a_⟨d⟩)^⟨d⟩ = b` checked by item 5 | statement true in instances; route incomplete | R01 |
| 3.6 representation | `(x²)`; a quadric in 3 variables; `I = 0`; 462 lists at `d = 40..47` | `(0,0)`; `2d+1 = (d+1) + d`, `(1,1)`; `(n−1)`; pairwise different | true | C02 |
| facts needed by Blancafort's proof | `1 ≤ d ≤ 5`, `a, r < 150` | `a^+ ≤ r ⇔ a ≤ r_⟨d⟩`: 0 failures; `a^+ = a + (a − a_⟨d⟩)^+`: 0 failures | not in 1.2 | R02 |

Downstream use: 3.3 (Macaulay's characterisation, from the Summary), 7 clauses: field → Mathlib `Field`; `S` → `MvPolynomial (Fin n) k`; homogeneous → `Ideal.IsHomogeneous`, `MvPolynomial.homogeneousSubmodule`; proper → `I ≠ ⊤`; Hilbert function → `hilbertFunction` (Convention 3, Tau Ceti `TauCeti.GradedAlgebra.quotientPiece`); O-sequence → `IsOSequence`, 1.1; `h 1 ≤ n` → stated. Elaborates as written.

Downstream use: 3.5 (Gotzmann persistence, from the Summary), 5 clauses: generated in degrees ≤ `d` → `Ideal.span`, `MvPolynomial.IsHomogeneous`; `d ≥ 1` → stated; maximal growth → `macaulayUpper`, 1.1; conclusion for all `j ≥ d` → stated; proof of the step `κ = 0` → no provider (R01).

- Source locators checked against the text: 24 (Güntürkün 7, Favacchio 5, Blancafort 6, Dellaca 5, Hoefel–Mermin 4, Caviglia 1; all found where cited), 9 not openable (below).
- Library declarations opened at the pin: 14 (Mathlib `Finsupp.Lex.single_lt_iff` in `Data/Finsupp/Lex.lean`, `Finset.kruskal_katona`, `MvPolynomial.gradedAlgebra`, `weightedHomogeneousSubmodule_one`, `Finsupp.degree_eq_weight_one`, `mem_ideal_span_monomial_image`, `MvPolynomial.funext`, `linearIndependent_algebraMap_comp_iff`, `Nat.multichoose_eq`, `MvPolynomial.isNoetherianRing`, `MonomialOrder.degLex`; Tau Ceti `quotientPiece`, `finrank_map_weightedHomogeneousSubmodule` and its `_span_leadingTerm`, `standardMonomials`, `finrank_quotientPiece_span_singleton_add`); all exist as described. No Macaulay expansion, lex ideal, O-sequence or Hilbert function of an ideal in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: 4 (AlgebraicModuliForArithmeticGeometry §1.5, PadicLocalLanglandsForGL2Qp §0.5, GroebnerGeometry, CanonicalModelsAndGonality §2.2); a search of main and the open heads for Gotzmann, lex ideals, O-sequences, Clements–Lindström and Macaulay's theorem found no other owner.
- Overlap check: read ToricIdealsAndMarkovBases, GroebnerGeometry, ZeroDimensionalIdeals; the Hilbert function of a graded module over a polynomial ring is shared with GroebnerGeometry §4.9, owner GroebnerGeometry (C02); nothing else shared.
- Dependency check output: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (8 declarations). `#check @name` for all 18 declarations compared with the README: every binder present, generality equal. One-tactic probe (`rfl`, `simp`, `simp_all`, `omega`, `infer_instance`, `aesop`, `decide`) on all 8 theorems: none closes; no padding.
- The automatic checks all passed on this head.
- Prior formalization: two of the atlas-lean files named in Scope were opened on the web (`MacaulayPow.lean`, `ProjectiveHilbertGrowthWanted.lean`); they are as the README describes.

Source independence: 17 passages compared with 6 sources, none shared (Dellaca's proof of Theorem 6.1 is summarised in the README's own words); largest share Blancafort, 8 of 36 locators; contents compared with Blancafort: independent (his sections are Hilbert functions over Artinian rings, bounds on Hilbert polynomials, their characterisation; the README's layers are arithmetic, monomial combinatorics, Hilbert functions). Mermin–Peeva, Mermin's thesis and Gasharov could not be read.

Research link: Macaulay's theorem and Clements–Lindström are the known cases behind the Eisenbud–Green–Harris conjecture (Güntürkün 2021, §2); Caviglia 2021 strengthens Green's theorem for reductions of ideals; Dellaca 2015 uses Gotzmann persistence to embed Quot schemes. Rests on the sources read; the README names no consumer.

## Not verifiable

- Mermin–Peeva (Lemmas 2.5, 2.7, 2.10, 2.19, Theorems 2.18, 2.20), cited for 2.1, 2.2, 3.1: the DOI is paywalled and the author's page did not answer (two timeouts). The statements of 2.1 and 2.2 were checked by enumeration instead; the locators and the route of 2.2 were not.
- Mermin's thesis (Proposition 1.2.5, Theorem 2.2.8), cited for 2.1: same host, not reachable.
- Gasharov (§1, §2 displays (1) and (2), Theorem 2.2(1)), cited for 1.1, 3.4, 3.5: the publisher's page is on a host the sources service does not classify; not read.
- The contents of formal-conjectures and LeanPool described under "Prior formalization" were not opened.
- Ownership against open pull requests was checked through the search of their heads, not by reading each.

## Source issues

- **Misprint** in Güntürkün (arXiv:2103.14106v2) at Theorem 2.8, p. 3: the source says persistence holds as `H(j) = H(j − 1)^⟨d⟩` for all `j ≥ d`, with the fixed exponent `d`; it should be `H(j + 1) = H(j)^⟨j⟩` for all `j ≥ d`; affects nothing.
- **Misprint** in Favacchio (arXiv:1710.09358v3) at §1, the display defining `h^⟨i⟩`, p. 1: the source says the second term is `C(m_i, i)`; it should be `C(m_{i−1} + 1, i)`; affects nothing.

## For the human reviewers

- **Licence.** `macaulayCoeffs` uses the same greedy `Nat.findGreatest` rule as atlas-lean's `Nat.macaulayPow` (`MathlibExt/Combinatorics/Enumerative/MacaulayPow.lean`, header "All rights reserved", root LICENSE not read), and `gotzmann_persistence` shares its name with that library's wanted statement; shapes differ.
- **Not tested.** Mermin–Peeva, Mermin's thesis and Gasharov (9 of 36 locators) could not be read; wording and arrangement were not compared with them. Blancafort, the largest share, was read.
