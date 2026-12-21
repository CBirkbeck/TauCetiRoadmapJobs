<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41277#issuecomment-7919850371 -->
Red team round 2 pass a (claude) of 72ed390

Verdict: needs_changes

**Source independence:** 11 passages compared with 3 sources (KLE05 at three locators; OAI26TCD at Lemma 3.1 with its proof, Definitions 3.2–3.3 and Theorem 3.11; OAI26lib at five files), none shared beyond four consecutive words, each a forced phrase; largest share OAI26lib, 15 of 21 locators outside the References (cited by file and declaration); contents compared with the sections of OAI26TCD and with the file list of OAI26lib's KummerCohomology and SurfaceTate folders: independent, the order of Layers 1, 2, 4, 5 being forced by the *Needs:* lines (1.1 → 1.2 → 1.3 → 2.4 → 5.1 → 5.2 → 5.3), Layer 0 having no counterpart in either.

**Research link:** Layer 5 reduces the Tate conjecture for divisors on smooth projective schemes of dimension at most two over finite fields (the predicate of MotivesAndAlgebraicCycles §7.2) to a uniform bound on orders of Brauer classes, the form used by Lemma 3.1 and Theorem 3.11 of OpenAI 2026 (OAI26TCD, pp. 18–21) and its formal library; rests on the README's Scope section and on both sources as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for 5.1–5.3 and the notions of Layer 4, carried only by OAI26TCD and OAI26lib (openai/math, an unrefereed preprint and its Lean library, both opened). Field: arithmetic geometry. Authors: OpenAI, no match with the pull request's author. Fit: Layers 0–3 rest on sections of roadmaps on main and on Kleiman, arXiv math/0504020 (read).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The routes of 2.3(c) and 5.3 take "divisors on a smooth surface are Cartier" and "CH¹ = Pic" from SchemeAndStackFoundations §5.1, which states its comparison for locally factorial schemes only, and the section that supplies local factoriality is not cited

   An implementer of 2.3(c) who opens the cited section does not find the step the route takes from it,
   so the inclusion A₁(X) ⊆ N(X), on which the orthogonal decomposition, 2.4 and 5.1 rest, is written as
   if supplied. The route of 2.3(c) (README lines 451–454) says that on a surface every line bundle is
   O(D) for a Weil divisor D = Σ n_i D_i "(SchemeAndStackFoundations §5.1)" and that
   cl(D) = c₁(O(D)), and concludes A₁(X) = N(X). The inclusion N(X) ⊆ A₁(X) needs only a rational
   section. The other inclusion needs each prime divisor D_i to be Cartier, so that O(D_i) is a line
   bundle and cl(D_i) = c₁(O(D_i)) lies in N(X). SchemeAndStackFoundations §5.1 on main states its
   comparison `picardToClassGroup` "for `X` integral separated of finite type" and says it "is an
   isomorphism for locally factorial `X`"; it has no statement for smooth or regular schemes. That a
   smooth surface is locally factorial is PurityForFlatCohomology §7.4 (regular local rings are
   factorial), with Tau Ceti's `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` for
   regularity; 2.3 cites neither, and its *Needs:* line (460–462) and the Layer 2 Dependencies
   (516–519) have no PurityForFlatCohomology entry. The route of 5.3 (lines 917–918) uses the same
   section the same way ("CH¹(X₀) = Pic(X₀) (SchemeAndStackFoundations §5.1)"). The contract line for
   SchemeAndStackFoundations (1095–1096) reads "§5.1: CH¹ = Pic for regular schemes", which is not what
   §5.1 says, and the contract of PurityForFlatCohomology (1133–1134) reads "Used in 3.1" only. The
   hypothesis is not decorative: on the quadric cone in ℙ³, normal and not factorial at the vertex, a
   line through the vertex is a prime divisor that is not Cartier (twice it is a hyperplane section), so
   the step fails without factoriality; on ℙ² the nodal cubic D is cut out locally by one equation
   because the local rings are regular of dimension two, O(D) = O(3) and cl(D) = 3·c₁(O(1)) ∈ N.

   The filed text cites exactly this: the route of its §2(c) (board issue 40654) reads "on the smooth
   surface X every prime divisor is Cartier (its local rings are factorial, PFC §7.4)", and the Needs
   of its §2 list PFC §7.4; the package kept that citation in 3.1 and dropped it here. The statements of
   2.3 and 5.3 are true as they stand.

   The smallest repair: in the route of 2.3(c) write "a smooth surface is locally factorial, its local
   rings being regular (Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`) and
   hence factorial (PurityForFlatCohomology §7.4), so each D_i is Cartier and
   SchemeAndStackFoundations §5.1 applies"; say the same in one clause in the route of 5.3; add
   "PurityForFlatCohomology §7.4" to the *Needs:* lines of 2.3 and 5.3 and to the Dependencies
   sentences of Layers 2 and 5; change the two contract lines to "§5.1: the comparison of Pic with
   CH_(n−1), an isomorphism for locally factorial schemes; for 2.3 and 5.3" (§3.5 is used in 5.3 only)
   and "§7.4 … Used in 2.3, 3.1 and 5.3". PurityForFlatCohomology is on main and earlier in the merge
   order, and its §7.4 needs nothing of this roadmap, so no direction changes. Tested on the two
   instances above: with the hypothesis, the nodal cubic gives cl(D) ∈ N; the cone is excluded because
   it is not smooth.

**Summary.** One finding (P2), one small correction and two format notes. Every finding and remark of
round 1 that was applied is repaired at this head, and no repair introduced an error. Every statement,
Check and example of the README and of the two supplier additions was recomputed and none is false.
The finding is of the same kind as the one round 1 raised on 2.3(a): a step of the routes of 2.3(c)
and 5.3 rests on a supplier section at a hypothesis that section does not have, and the filed text's
citation for exactly that step was not carried.

Source independence: 11 passages compared with 3 sources (KLE05 at three locators; OAI26TCD at Lemma 3.1 with its proof, Definitions 3.2–3.3 and Theorem 3.11; OAI26lib at five files), none shared beyond four consecutive words, each a forced phrase; largest share OAI26lib, 15 of 21 locators outside the References (cited by file and declaration); contents compared with the sections of OAI26TCD and with the file list of OAI26lib's KummerCohomology and SurfaceTate folders: independent, the order of Layers 1, 2, 4, 5 being forced by the *Needs:* lines (1.1 → 1.2 → 1.3 → 2.4 → 5.1 → 5.2 → 5.3), Layer 0 having no counterpart in either.

Research link: Layer 5 reduces the Tate conjecture for divisors on smooth projective schemes of dimension at most two over finite fields (the predicate of MotivesAndAlgebraicCycles §7.2) to a uniform bound on orders of Brauer classes, the form used by Lemma 3.1 and Theorem 3.11 of OpenAI 2026 (OAI26TCD, pp. 18–21) and its formal library; rests on the README's Scope section and on both sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for 5.1–5.3 and the notions of Layer 4, carried only by OAI26TCD and OAI26lib (openai/math, an unrefereed preprint and its Lean library, both opened). Field: arithmetic geometry. Authors: OpenAI, no match with the pull request's author. Fit: Layers 0–3 rest on sections of roadmaps on main and on Kleiman, arXiv math/0504020 (read).

## C01 — Two pointers of the filed text are not carried: PurityForFlatCohomology §8.10 in 3.1 and SchemeAndStackFoundations §3.4 in 2.3

The filed §3 (board issue 40654) lists PFC §§7.9 and 8.10 in its Needs, with the remark in its route
that §8.10 describes the image of H²(X, 𝔾_m) in H²(K, 𝔾_m); the filed §2 lists SSF §§3.4 and 5.1.
The README cites §7.9 and §5.1 and names neither §8.10 nor §3.4. Both sections exist on main
(PurityForFlatCohomology §8.10 "The Brauer group as an intersection over codimension one";
SchemeAndStackFoundations §3.4, which owns `picardToClassGroup`, the map §5.1 composes). No route
step uses either beyond what §7.9 and §5.1 already give, so neither belongs on a *Needs:* line; this
is why it is not graded as a departure. One clause in the prose of 3.1 ("PurityForFlatCohomology
§8.10 describes the image") and, with the repair of S01, "(the comparison of
SchemeAndStackFoundations §3.4)" in the route of 2.3(c) would carry them.

## N01 — A line of the docstring of `exists_pow_eq_pow_of_numericallyTrivial` begins with the word `structure`

Line 54 of `Suggested.lean` reads "structure morphism `x`. …" at the margin of the docstring, and a
reader or a tool that lists declarations by their opening keyword finds a second declaration named
`morphism` that does not exist. Reflow so that the line begins "with structure morphism `x`".

## N02 — 0.1 states a consequence in H²(X, ℤ_ℓ(1)) and its *Needs:* line lists nothing that builds the limit class

The limit c₁ : Pic(X) → H²(X, ℤ_ℓ(1)) exists by the compatibility of c₁ with the transition maps
(1.1(c), Conventions (v)). §1.1 does not need §0.1, so "§1.1" can stand on the *Needs:* line of 0.1.

## Round 1, finding by finding

| round-1 remark | what the head has | status |
|---|---|---|
| pass a F01, pass b C04 (2.3(a) cited EtaleCohomologyFoundations §F.6 for a projection formula it states only for smooth pairs) | route of 2.3, lines 444–450: "Let h_* be the pushforward along h of MotivesAndAlgebraicCycles §2.2, the adjoint of h^* for the Poincaré pairings, defined for every morphism of smooth projective schemes"; *Needs:* line 460–462, Dependencies 516–519 and contract 1143–1147 list MotivesAndAlgebraicCycles §§2.2 and 2.7 and EtaleCohomologyFoundations §F.4.2 | repaired; §2.2 on main constructs the pushforward "as Poincaré adjoint of pullback, with degree `2(e-d)` and twist `e-d`" with projection formula and agreement with cycle pushforward, and extends "to all smooth projective schemes by products over components"; recomputed on the nodal cubic (3 = 3) and a constant h (0 = 0) |
| pass a C01 (2.1(d), "Both follow") | line 364–366: "The first follows from H²(C, 𝔾_m) = 0" | repaired |
| pass a C02, pass b C03 (second end goal) | Summary, lines 5–7: "From that divisor statement DivisorClassesOnSurfacesOverFiniteFields is planned to deduce, for abelian varieties over global function fields, finite Tate–Shafarevich groups and the Birch and Swinnerton-Dyer formula." | repaired |
| pass a N01, pass b N04 (long Lean line) | no line of `Suggested.lean` exceeds 100 characters | repaired |
| pass b C01 (2.2 Check and WeilConjectures §7.12) | line 418–420: "the base change of a smooth proper geometrically connected surface over that finite field" | repaired |
| pass b C02 ("a route independent of") | lines 998–1001: "§5.3 reaches the same predicate from the strong property"; line 1011–1013: "All of them are planned on the cochain model of RankGapsOnThickCrosses" | repaired |
| pass b C05 (5.2 in the library paragraph) | lines 1024–1027 name 5.2, `surface_piece` and the instance of `SurfaceStrong`; checked at OAI26lib lines 124–154 | repaired |
| pass b N01 (*Needs:* lines of 0.1, 1.1–1.3 cite the new sections by layer and title) | unchanged, with a reason (the ids resolve only once the additions are in the suppliers) | not changed; the reason holds: §2.26 and §4.10 are in no README on main today. To be written as ids at the port |
| pass b N02 ("the section this roadmap adds") | lines 977 and 1089, 1126: "at the end of SchemeAndStackFoundations Layer 2", "at the end of Layer 4" | repaired |
| pass b N03 (owners of results used by Checks) | 4.2, second Check, line 707–708: "(DeligneWeightsAndPurity §4.3, for a model of X over a finite field)"; the other Checks name their owners at the claim | repaired (applied differently); §4.3 on main is the Weil theorem for smooth projective X₀ over 𝔽_q |
| pass b N05 (`sources.toml`) | `cited_for` lists only citing sections; both version notes name roadmaps, not board paths | repaired |
| pass b N06 (italic names in the §2.26 unit) | `kummer_transition`, `ellAdic_kummer_sequence`, `ellAdic_tower_strict`, `ellAdic_kummer_kernel` in code font in the unit and the contract | repaired |
| pass b N07 (twists j ≠ 1; the title) | Conventions (v), lines 109–113, define Hⁱ(X, ℤ_ℓ(j)) for every integer j; "Section ids", lines 143–145, explains the title | repaired; j = 1 gives the earlier groups (reduction of μ_(ℓⁿ⁺¹) is ζ ↦ ζ^ℓ), j = d on a d-fold is the source of tr_X |
| pass b, question on 3.2's Example | line 592: "For a noetherian regular integral X" | repaired |

## Supplier citations

Every row was opened again in this round, in the roadmap on main, or, for the two new sections, in
the package's `additions/`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | finite pullback law deg π^*L = [κ(C′):κ(C)]·deg L |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | numerical triviality on integral closed curves; names `NumericallyTrivial` |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes | yes | Num(X/k) = Pic(X)/`numericallyTrivialClasses` |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | yes | yes | Pic_(X/k) for every proper X: separated, commutative, locally of finite type |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.4 | yes | yes | 0 → Pic(X) → Pic_(X/k)(k) → Br(X^aff); with §2.5, Pic_(X/k)(k̄) = Pic(X_k̄) |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | yes | yes | Pic^τ = ⋃[n]⁻¹(G⁰), open, closed, of finite type, for proper X; points are the numerically trivial classes |
| 0.1 | GroupSchemesOverABase §4.6 | yes | yes | G⁰ open, quasi-compact, geometrically irreducible |
| 0.1 | GroupSchemesOverABase Layer 4 (the new §4.10) | in `additions/` | yes | n-divisibility of G(k), G connected, locally of finite type, k algebraically closed; 4.9 is the layer's last unit and "4.10" occurs nowhere in that README |
| 0.1 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90` |
| 0.1 | EtaleCohomologyFoundations §0.9 | yes | yes | Kummer c₁ for n invertible on a qcqs scheme; trace of c₁(O(1)) is +1 |
| 1.1 | SchemeAndStackFoundations §2.1 | yes | yes | `Sheaf.H.pullback`, `pullback_δ` |
| 1.1 | SchemeAndStackFoundations §2.11 | yes | yes | étale exactness of the Kummer sequence for n invertible |
| 1.1 | SchemeAndStackFoundations §2.22 | yes | yes | `brauer_kummer_sequence` with Br′(X)[n]; Br′ the torsion of H²(X_ét, 𝔾_m); `pullback` |
| 1.1 | SchemeAndStackFoundations Layer 2 (the new §2.26) | in `additions/` | yes | `kummer_transition`, both directions; 2.25 is the layer's last unit and "2.26" occurs nowhere in that README |
| 1.1 | EtaleCohomologyFoundations §0.9 | yes | yes | as above |
| 1.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | pullback identities of Λ(1) built on `muEtale` |
| 1.2 | SchemeAndStackFoundations Layer 2 (the new §2.26) | in `additions/` | yes | `ellAdic_kummer_sequence`, `ellAdic_tower_strict` |
| 1.2 | EtaleCohomologyFoundations §F.3 | yes | yes | finite Hⁱ(X, K) for proper X over a separably closed field |
| 1.3 | SchemeAndStackFoundations Layer 2 (the new §2.26) | in `additions/` | yes | `ellAdic_kummer_kernel` |
| 2.1 | EtaleCohomologyFoundations §0.11 | yes | yes | smooth trace normalised by c₁(O(1)) ↦ 1; curve duality |
| 2.1 | EtaleCohomologyFoundations §F.0.3 | yes | yes | coefficient reductions of twists |
| 2.1 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl(D) = c₁(O(D)) for Cartier D; Tr ∘ cl = deg on 0-cycles |
| 2.1 | SchemeAndStackFoundations §2.16 | yes | yes | `curve_Gm_cohomology` |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | every invertible sheaf on a regular integral proper curve is O(D) |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | normalisation form; smooth test curves over a perfect field |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes | yes | Num |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes | yes | Num(X/k) free of finite rank, any proper X, any field |
| 2.2 (statement and Checks, comparison only) | WeilConjectures §7.12; SchemeAndStackFoundations §5.10; AlgebraicModuliForArithmeticGeometryPartII §2.12(b) | yes | yes | injectivity of Num ⊗ ℚ_ℓ → H² for smooth proper surfaces; `Num.free_finiteRank`; torsion over algebraic extensions of finite fields |
| 2.3 | EtaleCohomologyFoundations §0.11 | yes | yes | tr_X |
| 2.3 | EtaleCohomologyFoundations §F.3 | yes | yes | finite levels |
| 2.3 | EtaleCohomologyFoundations §F.4.2 | yes | yes | RΓ of the limit is the derived limit of the levels |
| 2.3 | EtaleCohomologyFoundations §F.6 | yes | yes | smooth purity, Poincaré duality, Gysin maps of smooth pairs |
| 2.3 | MotivesAndAlgebraicCycles §2.2 | yes | yes | pushforward as Poincaré adjoint, projection formula, agreement with cycle pushforward |
| 2.3 | MotivesAndAlgebraicCycles §2.7 | yes | yes | étale realisation with §0.11's trace |
| 2.3 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cl(f_*α) = f_*cl(α) for f proper between smooth schemes |
| 2.3 | SchemeAndStackFoundations §5.1 | yes | **no** | S01: an isomorphism "for locally factorial `X`"; local factoriality of a smooth surface is PurityForFlatCohomology §7.4, not cited in 2.3 |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | yes | yes | normalisation of an integral curve |
| 2.4 | EtaleCohomologyFoundations §F.3 | yes | yes | finite generation for 1.3 |
| 3.1 | PurityForFlatCohomology §7.4 | yes | yes | regular local rings and their strict henselisations are factorial |
| 3.1 | PurityForFlatCohomology §7.9 | yes | yes | (b): injectivity at the generic point and torsion, X noetherian integral |
| 3.1 | SchemeAndStackFoundations §2.22 | yes | yes | Br′ |
| 4.1 | SchemeAndStackFoundations §0.9 | yes | yes | `finite_presentation_limits`: schemes, morphisms and the property "isomorphism" descend to a finite stage |
| 4.1 | SchemeAndStackFoundations §0.29 | yes | yes | Tau Ceti's absolute and q-power Frobenius |
| 4.1 | EtaleCohomologyFoundations §F.0.4 | yes | yes | Frobenius interfaces; topological invariance |
| 4.1 | EtaleCohomologyFoundations §F.10.2 | yes | yes | absolute Frobenius is the identity on étale cohomology; geometric action inverse to arithmetic; q⁻¹ on μ_(ℓⁿ) |
| 4.2 (prose and Check, comparison only) | MotivesAndAlgebraicCycles §7.2; DeligneWeightsAndPurity §4.3 | yes | yes | "Strong Tate adds a `G_k`-stable complement"; Weil numbers of weight i on Hⁱ |
| 4.3 | EtaleCohomologyFoundations §0.7 | yes | yes | abelian j_!, `openClosedShortComplex` short exact, any scheme |
| 4.3 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness for constructible sheaves |
| 4.3 | SchemeAndStackFoundations §2.1 | yes | yes | pullback |
| 4.3 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact`; `artinSchreier_sequence` in the Check |
| 4.3 (Checks) | EtaleCohomologyFoundations §0.9; SchemeAndStackFoundations §2.16 | yes | yes | projective bundle formula; `tsen_theorem` |
| 5.1 | DeligneWeightsAndPurity §0.12 | yes | yes | weights under a finite extension |
| 5.1 | DeligneWeightsAndPurity §1.7 | yes | yes | H¹ of a geometrically connected curve over 𝔽_q pure of weight 1 |
| 5.1 | EtaleCohomologyFoundations §§F.3, F.10.2 | yes | yes | as above |
| 5.3 | MotivesAndAlgebraicCycles §2.7 | yes | yes | étale realisation |
| 5.3 | MotivesAndAlgebraicCycles §7.2 | yes | yes | Tate in codimension p for a smooth projective variety over a finitely generated field |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §2.8 | yes | yes | Nm ∘ pr^* = [n]; on classes it is `lineBundleNorm` |
| 5.3 | SchemeAndStackFoundations §§2.11, 2.15, 3.5 | yes | yes | `hilbert90`; `etale_cohomology_limits`; `lineBundleNorm` with `_baseChange` |
| 5.3 | SchemeAndStackFoundations §5.1 | yes | **no** | S01, as for 2.3 |
| 5.3 | EtaleCohomologyFoundations §§F.3, F.4.2 | yes | yes | as above |
| 5.3 | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | cycle class of a divisor is c₁ |
| new §4.10 of GroupSchemesOverABase | its 4.5, 4.6 | yes | yes | `exists_reduced_subgroup` over a perfect field; connected components of finite type, formation of G⁰ commutes with field extension |
| new §2.26 of SchemeAndStackFoundations | its §2.11, §2.22 | yes | yes | Kummer sequence, `hilbert90`, `brauer_kummer_sequence` |

3.2, 4.4, 4.5 and 5.2 cite no other roadmap on their *Needs:* lines.

## The mechanical checks

Direction of supply:

```
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

Needs of sections:

```
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. All nine suppliers are on main; those the merge order lists stand
before this roadmap, AlgebraicModuliForArithmeticGeometryPartII immediately before it.

## The adversarial pass

Declarations (1 in `Suggested.lean`, 2 in the GroupSchemesOverABase addition):

| declaration | context | compared with | instances and values | result |
|---|---|---|---|---|
| `exists_pow_eq_pow_of_numericallyTrivial` | no section variable; `k` explicit with `[Field k] [IsAlgClosed k]`, `x : X ⟶ Spec k`, `[IsProper x]`, all in the signature; elaborated type on record has every binder | README 0.1; the pinned definition `NumericallyTrivial k x a` (intersection number 0 with every integral closed subscheme of Krull dimension 1 over k) | X = ∅: Pic = 1, m = 1. n = 0: `(0 : k) ≠ 0` false, excluded. Enriques, char ≠ 2, a = ω, n = 2: ω ∉ 2·Pic = (2ℤ)¹⁰ ⊕ 0, so m = 1 fails; m = 2: ω² = 1 = 1². Elliptic curve: E(k) n-divisible, m = 1. O(1, −1) on ℙ¹ × ℙ¹: degree 1 on ℙ¹ × {y}, hypothesis fails | true as typed, at the README's generality; not provable in one step from the pins (the pinned file has only the subgroup laws) |
| `surjective_zsmul_id` (addition) | all binders in the signature; `n : ℤ`, `(n : k) ≠ 0` | unit 4.10 | 𝔾_a, char p, n = p: [p] = 0, excluded. Constant ℤ/2, n = 2: image {0}, not connected, excluded. μ_p over 𝔽_p, n = p + 1: t^(p+1) = t, the identity. n = −1: inversion | true |
| `etale_zsmul_id` (addition) | `[Smooth G.X.hom]`, no connectedness | unit 4.10 | 𝔾_m, n invertible: d(tⁿ) = n tⁿ⁻¹ dt ≠ 0, étale. 𝔾_m, char p, n = p: differential 0, excluded. Constant ℤ/2, n = 2: étale and not surjective | true |

README statements (19 targets, the Conventions, both additions):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions (iii) | Spec ℚ, n = 3; Spec ℝ, n = 2; Spec ℂ ⊔ Spec ℂ, n = 3 | 1 section of μ₃ against 3 of ℤ/3; H²(ℝ, μ₂) = Br(ℝ)[2] = ℤ/2 ↪ Br(ℝ); ζ₂ = ζ₁ ∘ (1, 2) with 2·1 ↦ ω² | hold; equivalent to the filed form (ζⁱ − 1 a unit for n ∤ i) when n is invertible | none |
| Conventions (v) | Spec ℝ, ℓ = 2; ℙ¹_ℂ, limit against colimit; j = 0, 1, d | levels ℤ/2, transition ×2 = 0, limit 0 = T₂Br(ℝ); ℤ_ℓ against ℚ_ℓ/ℤ_ℓ; ℤ/ℓⁿ, μ_(ℓⁿ), μ^(⊗d) | hold | none |
| 0.1 | as in the Lean row; route: Pic^τ of finite type gives finitely many G⁰-cosets | m = #(Pic^τ(k)/G⁰(k)); G⁰(k) = n·G⁰(k) | holds | N02 |
| 1.1(a), (c) | Spec ℚ_p, n = 2; ℙ¹; both morphisms of Kummer sequences | ℤ/2 = Br[2], Br/2 = 0; (ζ ↦ ζ^m, u ↦ u^m, id) gives c₁ ↦ c₁ and ×m on H²(𝔾_m); (incl, id, u ↦ u^m) gives c₁ ↦ m·c₁; trace 1 ↦ ℓ in ℤ/ℓ² | hold | none |
| 1.2(a) | ℙ¹; Spec ℝ | ℤ_ℓ ≅ ℤ_ℓ, T_ℓ = 0; 0 → 0 → 0 | exact; right exactness from the surjective transitions of Pic/ℓⁿ | none |
| 1.2(b) | route recomputed for x with x_m = 0; components below m | preimages W_n of x_(n+m) are cosets of im δ_n; (ζ^ℓ, ζ^ℓ, id) maps the sequence at n + 1 to that at n since (ζ^ℓ)^(ℓⁿ) = ζ^(ℓⁿ⁺¹), so W_(n+1) ↠ W_n; ℓᵐ·w_(n+m) = incl(w_n) = x_(n+m); for j < m, x_j = 0 = ℓᵐ w_j | holds for every scheme and every i | none |
| 1.2(c) | Spec ℂ(t), i = 1 | ℂ(t)^×/ℓ = ⊕_a ℤ/ℓ infinite; the limit contains ⊕_a ℤ_ℓ | hypothesis needed | none |
| 1.3 | Enriques, ℓ = 2; ⊔_ℕ ℙ¹_ℂ; E × E′ | T₂ = 0, S = H² with torsion; ∏ℤ_ℓ against elements with coordinates in Σ c_jℤ; ranks 6, 2 + r, 4 − r | holds; finite generation needed | none |
| 2.1 | ℙ¹; ℙ¹ ⊔ ℙ¹; degree-0 L | c₁(O(1)) ↦ 1; ℤ_ℓ² with (1, −1) ≠ 0 of total degree 0; c₁(L) = 0 at level ℓⁿ so L = M^(ℓⁿ) | holds | none |
| 2.2 | X = ∅; Enriques integrally; abelian surface, ρ < 6 | Num = 0; c₁(ω) ≠ 0 with every curve degree 0; N^⊥ of dimension 6 − ρ > 0 | holds; ℚ_ℓ and the restriction to N needed | none |
| 2.3 | ℙ²; ℙ¹ × ℙ¹; nodal cubic; quadric cone (outside the hypotheses) | 1; (a − b)(a + b) = 0, (a − b)·a = −1; 3 = 3; a ruling line is not Cartier | holds for smooth X | S01 (citation) |
| 2.4 | ℙ², ℙ¹ × ℙ¹; E × E′ with Hom = 0; [m]; d ≥ 3 | W = 0; 6 − 2 = 4; m² on x and on its lift; W ∩ N = 0 always, dim W = b₂ − dim A₁, so (a) iff dim A₁ = ρ | holds | none |
| 3.1 | DVR; closed point of ℙ¹_ℝ with residue field ℂ; flat Spec L → X | Br(R) ↪ Br(K); a class from Br(ℝ) dies in Br(ℂ) = 0; flat local O_(X,x) → L forces 𝔪_x = 0, then K → L is an epimorphism of fields | holds for every prime ℓ | C01 |
| 3.2 | Spec ℂ → Spec ℝ; dense open immersion | ℤ/2 → 0 not injective; V the image | holds | none |
| 4.1 | 𝔸¹; Spec k ⊔ Spec k with two models; ℙ¹ over 𝔽̄₂, ℓ = 3; converse of "ν fixes x iff F x = pⁿx" | T ↦ T^(pⁿ) and scalars ↦ pⁿ-th powers; F₁ = id against the swap, equal for even n; F₁^*c₁(O(1)) = 2c₁ = p·(ν₁^*)⁻¹c₁; pⁿ(ν^*x − x) = 0 and torsion-freeness | holds | none |
| 4.2 | n = 0; variant F_n^*x = x; ν_e^* = −1 on ℤ₃ | ν₀ = id; eigenvalues of absolute value pⁿ ≠ 1; Fix(ν_e) = 0, Fix(ν_(2e)) = ℤ₃ | holds; "every positive multiple of e" is the right quantifier | none |
| 4.3 | (ℙ¹, {0, ∞}), m invertible; the same over 𝔽̄₂ with m = 2; (ℙ¹, {0}) → (ℙ¹, {0, ∞}); Z = ∅, X | 0, coker(ℤ/m → (ℤ/m)²) = ℤ/m, π an isomorphism on H²; H¹ = H² = 0 of ℙ¹ so H²(X, Z) = 0 and H¹(X, Z) = ℤ/2; ℤ/m → 0; π an isomorphism, 0 | holds | none |
| 4.4 | ℓ = char k; b = 0 allowed; B depending on t; ℙ², Z = ∅; change of root datum | only t = 0, group 0, B = 1; vacuous; b = ℓᵗ always works; class a has degree a on a line, so only v = 0; β_(ζ∘u)(v) = β_ζ(u·v), same order | holds; quantifiers as in the library's `Bound` (∃ B ∀ t ∀ ζ ∀ v … ∃ b, 0 < b ≤ B) | none |
| 4.5 | one algebraic closure against all; Y = ℙ², X = Y, D a line | all isomorphic; curve-zero forces π(v) = 0, B = 1 | holds; agrees with the library's `Exclusion` | none |
| 5.1 | weights on H¹(Z, ℚ_ℓ(1)); n = 0; root datum under the k-morphism F_n; Z = ∅ | pⁿ·p^(−n/2) = p^(n/2) ≠ pⁿ for n ≥ 1, equal at n = 0; F_n^*(ζ⁻¹z_t) = pⁿ ζ⁻¹z_t; no correction term | holds; B!·ℓ^(a+b)·x = 0 gives x = 0 | none |
| 5.2 | components of dimension 0, 1, 2; X = ∅ | H²(k, 𝔾_m) = 0; 2.1(d); 5.1 with 3.2 and 4.2; T_ℓ = 0 | holds | none |
| 5.3 | Spec F ⊔ Spec F; non-split quadric; converse under semisimplicity | H² = 0; invariants ℚ_ℓ(a + b) = ℚ_ℓ·c₁(Nm O(1, 0)); invariants of H² map onto those of H²/N | holds in every dimension | S01 (citation) |
| addition §2.26 | Spec ℝ; ℙ¹; Spec ℂ(t); ⊔_ℕ ℙ¹_ℂ | as in Conventions (v), 1.1, 1.2, 1.3 | hold | none |
| addition §4.10 | 𝔾_a, n = p; ℤ/2, n = 2; 𝔾_m, n = p; 𝔾_m over ℝ; μ_p | [p] = 0; image {0} and étale; homeomorphism with differential 0; −1 not a square; [p + 1] = id and (μ_p)_red trivial | hold; every pinned name of the route exists at the pin | none |

## Headline theorems and padding

Headlines of the README (its Summary): the divisibility of numerically trivial classes and the
injectivity of Num ⊗ ℚ_ℓ → H² with the eigen-lift (0.1, 2.2, 2.4); the bound gives the strong
property (5.1); the strong property, and the exclusion statement, give the Tate conjecture for
divisors (5.2, 5.3). Stated in `Suggested.lean`: the divisibility of 0.1, the only one whose carriers
exist at the pins. The module docstring names the others with what each lacks; the lacks hold at the
pins (`GmEtale` and `muEtale` are defined in one Tau Ceti file with no comparison of f⁻¹μ_n or
f⁻¹𝔾_m; the Kummer sequence is on the big site only). Nothing is padding: one theorem, no definition,
no `set_option`, no sorry'd data, no `lemma`.

## Verified sound

- Declarations read: 3 (1 in `Suggested.lean`, 2 in the GroupSchemesOverABase addition). Targets
  read: 19 sections, the Conventions and both addition units, every line.
- Checks and examples tested: 56 Checks and 14 examples of the README, 9 Checks of the two units;
  none false, none vacuous.
- Locators verified: 13. KLE05 Remark 5.25 (p. 51, KLE05 line 2417), Theorem 6.3 (pp. 52–53, line
  2498), Proposition 6.12 (p. 57, line 2724) with Remark 6.14 for proper X; OAI26TCD Lemma 3.1 and
  display (3.1) (p. 18, lines 928 and 940), Definitions 3.2–3.3 (p. 19, lines 973 and 978), Theorem
  3.11 (p. 21, line 1105); OAI26lib `strong_of_bound`, `surface_piece` and the instance of
  `SurfaceStrong` (OAI26lib lines 64, 124, 149), and, read in the repository at the recorded commit,
  `Generic`, `br_birational`, `motion` and `StrongTate`, `Bound`, `Exclusion` and `absBr`,
  `curve_detect` and `surface_lift` (both under the hypothesis of a field algebraic over a finite
  field, as the Scope section says). All agree with the README.
- Sibling citations checked: 62 rows above; 60 hold, 2 are S01.
- Library names: every name of the README's Mathlib and Tau Ceti contract lists that a route uses,
  and every pinned name in the two units, found at the pin under the stated namespace
  (`WeierstrassCurve.Affine.zsmul_surjective` is over a separably closed field with n invertible;
  `TauCeti.GroupScheme.surjective_of_isOpen_range` asks an algebraically closed field and a connected
  target).
- Ownership: the Tate module of H²(X, 𝔾_m), the ℓ-adic Kummer limit, the strong property and
  curve-zero classes were searched by object on main and at the open heads: no other owner.
  PadicDifferentialEquationsAndRigidCohomology §RD.1.69 uses the words "Frobenius germ" for a
  different object. The two new supplier sections take the next free ids of their layers and are
  added by no other open pull request.
- The additions: each stands after the last unit of its layer, in that unit's form, with a title, a
  statement, a route from its own needs and a needs line; no source line, no record line, no gap
  wording. The elaborated types of the two Lean declarations are on record from the repair that
  added them.
- Policy: the pull request changes only the package folder; no pull-request number, process word or
  machine path in the README, the Lean file or the units.
- A point settled earlier and not raised again: the filed §6 (classes carried by cochain gerbes) is
  not carried; a repair of the package review marked it not actionable in this package because
  RankGapsOnThickCrosses, on whose cochain model it is stated, is neither on main, nor an open pull
  request, nor in the merge order. I checked each of the three; the reason holds.
- Filed text: 6 sections compared, with the Conventions and the two closing paragraphs; departures: S01 (the filed citation of PurityForFlatCohomology §7.4 in the route of §2(c)); §6 settled as above; two unused pointers are C01.

## Not verifiable

- Elaboration: no Lean was run in this pass; the elaborated types are those on record.
- The instances by which the formal library supplies the class hypotheses of its
  `strong_of_bound` and `surface_piece` (finiteness, purity, cycle classes and the like, OAI26lib
  lines 41, 61–62, 122): the assembly file the filed text names for them was not opened, so "proved
  in the collection's Lean development" is carried as filed.
- The texts of DivisorClassesOnSurfacesOverFiniteFields and RankGapsOnThickCrosses: neither has a
  README at any head, so what the Scope section plans with them could not be compared.
- The numbering of Kleiman's chapter in the printed book: the arXiv version was read and is the one
  cited.

## Source issues

- none

## For the human reviewers

- Filed §6 of board issue 40654 (classes carried by cochain gerbes, with its addition to AlgebraicModuliForArithmeticGeometry) is absent; README lines 1003–1015 defer it to a planned Part IV, since RankGapsOnThickCrosses is not in the merge order.
- Licence: `sources.toml` records OAI26TCD and OAI26lib as `author-page`, files of the repository openai/math, Apache-2.0 by its version note; neither is refereed. Nothing of them is reproduced.
- Ownership: the ℓ-adic Kummer limit is added to SchemeAndStackFoundations as §2.26, as filed, and multiplication by n to GroupSchemesOverABase as §4.10; whether those suppliers take them is their maintainers' decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "72ed3900abf91857fc8ebf9e7eab847286a38cc8", "job": "RT-TwistedBundlesAndHermitianPencils~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
