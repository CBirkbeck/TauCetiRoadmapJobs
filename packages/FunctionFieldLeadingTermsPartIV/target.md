Verdict: part-ii
Name: FunctionFieldLeadingTermsPartIV
Base: FunctionFieldLeadingTerms
Owner: none

# Function-field leading terms, Part IV: Euler products and rational continuation, the sign of the leading coefficient over the torus, and the rank and leading-coefficient formula from one finite primary part of Ш

## Scope

FunctionFieldLeadingTerms (FFLT) is filed as four board targets, one per part: Part I (#45410),
Part II (#45411), Part III (#45412) and Part IV (#45413, this entry). Part I was triaged as a new
roadmap (verdict `design`, now DESIGN #45669), Part II as its Part II (DESIGN #45684); Part III's
triage is submitted. This part is the last one and continues Part I in the same direction:

- it proves the class of the sign on the torus that Part I states (FFLT 1.5(b), filed "Part I
  §5(b)"; the instance is filed §9(b) here) with Part I's ghost-component and lead calculus (FFLT
  1.1(b), 1.3(a));
- it turns the incomplete L-fraction in `z = p^(1−s)` of TransferToTheTorus 1.3 into an Euler
  product over all places in `q^(1−s)` with a computed leading term, which the TransferToTheTorus
  triage assigned to this part ("owned by FunctionFieldLeadingTermsPartIV, prose only");
- it derives the formal library's one-primary class and internal statement from the classes of
  the family, and compares the internal objects with those of the statement file
  (DivisorClassesOnSurfacesOverFiniteFields §10.4).

So the new roadmap is "FunctionFieldLeadingTerms, Part IV: Euler products and rational
continuation, the sign of the leading coefficient over the torus, and the rank and
leading-coefficient formula from one finite primary part of Ш". No open target or design plans
this theory; TransferToTheTorus, NeronModelsAndHeightsPartII and DivisorClassesOnSurfacesOverFiniteFields
(DIV) are boundaries, not merges (report, §1). Like its siblings it restates statements of the formal
library OAI26lib in the shape that library gives them, each with a route through the tree.

**What this part owns.** Filed `§N` becomes the section with minor id `N`, the layer as major,
clause letters kept: Layer 1 1.1–1.2, Layer 2 2.3–2.5, Layer 3 3.6–3.9, Layer 4 4.10–4.11, Layer 5
5.12–5.14. So `§9(b)` = 3.9(b), `§10(e)` = 4.10(e), `§12(h)` = 5.12(h). The family's triages cite this
part by filed §§9, 10, 11, 12(e), 12(h) (Consumers), so the README's Conventions must print the map.

- **Layer 1, the internal statement (filed §§1–2).**
  - 1.1: the predicates of the internal statement: (a) values at the shift `q^(1−s)`; (b)
    continuations; (c) `Leading(L, r, a)` (no meromorphy, no order); (d) `FiniteCoh(M)`; (e) local
    polynomials at every place and `rank A`; (f) regulators with the factor `log p`; (g) the formula
    with `Nat.card` and `finprod`; (h) `Heights`; (i) `Finiteness(N)`; (j) `Claim(A)`, ten fields;
    (k) `Covers`; (l) the class of the internal statement.
  - 1.2: the one-primary class: one finite `ℓ`-primary part of `Ш(A)` (`ℓ = p` allowed) gives
    `Claim(A)`. Headline (class).
- **Layer 2, Euler products and rational continuation (filed §§3–5).**
  - 2.3: (a) a crude point-count bound and its form for a dense open; (b) points over a window by
    inner places and embeddings; (c) the incomplete Euler product converges near `0` to `L(z)` for
    `IsL(p, A, L)`, given the Frobenius-polynomial hypothesis.
  - 2.4: ghost components and the principal logarithm near `0`; bounded ghost components give
    nonnegativity on `(−1, 1)`; the lead as a limit at `1`; positivity of leads (d) and after removal
    of a positive factor (e).
  - 2.5: germs; (a) rotation by roots of unity and `Polynomial.contract`; (b) a germ gives a
    continuation in `q^(1−s)`; (c) any continuation of a germ with lead `(r, a)` has
    `Leading(L′, r, a·(log p)^r)`.
- **Layer 3, the sign over the torus (filed §§6–9).**
  - 3.6: (a) `|#A_x(k)/(#k)^d − (1 − tr A_x)| ≤ 3^(2d)/#k`; (b) its sum over the torus.
  - 3.7: the degree-one correction: a fraction `L` over `ℚ` with `L(1) > 0` and
    `gh_n L = −(#k)^n·tr((f^*)^n | H¹)`.
  - 3.8: (a) the class of Weil's theorems in the library's normalisation (fields high, semi,
    arith); (b) two main terms for a smooth projective variety over `𝔽_p`.
  - 3.9: (a) the same for a smooth quasi-projective variety, given the resolution statement;
    (b) the instance of the class of the sign (FFLT 1.5(b)). Headline (instance).
- **Layer 4, the deductions (filed §§10–11).**
  - 4.10: the one-primary class 1.2 from six classes, with the restoration of the end factors (e)
    and the comparison of the transferred leading value with the formula (f). Headline.
  - 4.11: the internal statement 1.1(l) from 1.2, the minimal finiteness statement and coverage.
    Headline.
- **Layer 5, comparison (filed §§12–14).**
  - 5.12: the comparison of the internal objects with the statement file, clause by clause (a)–(j),
    and the headline proposition given the internal statement. Headline.
  - 5.13: prose only: the headline is DIV §10.8, cited and not restated (Boundaries).
  - 5.14: prose only: which closed term of OAI26lib's assembly file gives each class, and the
    section of the tree that states it (provenance, never a Needs item).
- **General forms G0–G3** (Final targets), beside the filed statements.
- **One addition** (A1, the residue of the filed Addition 1, at WeilConjectures Layer WC.3); the
  filed Addition 2 is not needed (Suppliers).

The filed layers follow the dependencies and are named by their mathematics. Layer 2 needs of
Layer 1 only the predicates 1.1(b), (c); Layer 3 needs nothing of Layers 1–2 except 2.3(a) and
2.4(e). 2.3(a), 2.4, 2.5(a) and 3.6(a) are general analysis and algebra (any finite field, any
fraction over `ℂ`, `ℝ`, `ℚ`); the design may keep them where they are or move them into an earlier
layer, keeping the minor ids.

**Boundaries.** Each item is imported by name and id and never planned again. While a supplier is
board-only, use the ids its triage fixed and re-read them at design time.

| Filed | Use |
|---|---|
| "the top §3", "DIV §3(a)–(f)" (bases, completions, degrees, abelian varieties, duals, local data, local polynomials, continuations, Néron models, volume data, restriction data, the formula) | DIV §10.4 (PR #8015) |
| "DIV §2(a)" (the Picard package, the Kummer packages) | DIV §§10.1–10.2; 5.12(i) takes the standard packages of §10.2 |
| "(1)–(9) of DIV §12", "the top's joint §12(a)", "§12(b)" | DIV §10.7 (1)–(9), §10.7(a), §10.7(b) |
| "DIV §13" (the headline) | DIV §10.8 |
| "(P_L)", "(R)" | DIV §6.3, §10.6 |
| "the Picard-variety class (DIV-II §8(b))" | DivisorClassesOnSurfacesOverFiniteFieldsPartII 3.8(b) (`exists_picVar`), a theorem there (PR #8589) |
| "DIV-II §§3, 4, 8" (in §14) | DIV-II 2.3, 2.4, 3.8, provenance |
| "DIV-III §1(a), (b)", "§1(c)" (bases, windows) | DivisorClassesOnSurfacesOverFiniteFieldsPartIII 1.1(a)–(b), 1.1(c) (PR #8864) |
| "DIV-III §2(b)" (commutative groups, abelian varieties) | AbelianDualityAndLifting 1.1; DIV-III Conventions |
| "DIV-III §2(d)", "§2(e)" (`Ш(A)`, its comparison) | DIV-III 1.2, 1.2(e) |
| "the class of one finite primary part (DIV-III §3)" | DIV-III 1.3 (the minimal finiteness statement); `ShaOpen` is DIV-III 2.3(b) |
| "ResolutionInPositiveCharacteristic §3, its consequence §4(g)" | ResolutionInPositiveCharacteristic §8.1 ((R₀)_k) and §9.4(c) (compactification given (R₀)_k) (PR #7690); DIV §10.6 |
| "NH I §1", "§2(a)", "§4(c)" | NeronModelsAndHeights 1.1, 2.2(a), 3.4(c) (DESIGN #45513) |
| "NH II §1", "§1(a), (b), (d)", "the Frobenius-polynomial hypothesis" | NeronModelsAndHeightsPartII 1.1, 1.1(a), (b), (d), 1.1(c) (DESIGN #45529) |
| "NH II §§2(b), (c), (g), 3, 4(b), 5" | NeronModelsAndHeightsPartII 2.2(b), 2.2(c), 2.2(g), 3.3, 3.4(b), 3.5 |
| "ADL §1", "§1(a)", "§4", "§§1, 4", "Addition 8" | AbelianDualityAndLifting 1.1 (with the coverage statement), 2.4, Addition 8 (home SchemeAndStackFoundations §3.8) (DESIGN #45481) |
| "TransferToTheTorus §1(a)–(f)", "§2(f)" | TransferToTheTorus 1.1–1.6, 2.6 (DESIGN #45527) |
| "Part I §§1(a), 1(b), 3(a), 5, 5(b), 7, 15, 20" | FunctionFieldLeadingTerms 1.1(a), 1.1(b), 1.3(a), 1.5, 1.5(b), 2.7, 4.15, 5.20 (DESIGN #45669) |
| "Part II §§7, 9, 12, 13, 21" | FunctionFieldLeadingTermsPartII 2.7, 3.9, 3.12, 4.13, 4.21 (DESIGN #45684), provenance only |
| "Part III §10" | FunctionFieldLeadingTermsPartIII filed §10 (TARGET #45412), provenance only |
| "CSW VI §1(e)", other CSW, ADL-II, AbelianDualityOnTori ids in §14 | provenance only; the design maps each to the id its home's triage fixed |
| "ASM:n–m", "LF/…", "KC/…", "StC/…", "AGFF/…" | OAI26lib files at commit 25d68c0, by the files' own line numbers (checked; report, §4) |
| manuscript "l.n" | printed pages of OAI26TCD: Theorem 1.2 and the reference to [39] (p. 2); §13.2 (p. 63); §13.4 (p. 70); §13.5 (p. 74) |

- Not here: bases, windows and `Ш` (DIV-III); groups, duality and coverage (AbelianDualityAndLifting);
  Néron models, `c_v`, the Lie bundle and volumes (NeronModelsAndHeights); Frobenius polynomials,
  local polynomials, heights, regulators, the Mordell–Weil package and the proper-height class
  (NeronModelsAndHeightsPartII); fractions, ghost components, leads, `IsL`, families, `KT(f)` and the
  transfer class (TransferToTheTorus); the calculus of ghost components and leads and the statement of
  the class of the sign (FunctionFieldLeadingTerms); the statement-file notions, the joints and the
  headline (DIV §§10.4, 10.7, 10.8).
- **Definitions DIV already owns are recalled, not defined again.** 1.1(a)–(b) are DIV §10.4's
  continuations, clause for clause (`den ≠ 0`; on a right half-plane no factor vanishes, `den(q^(1−s)) ≠ 0`,
  `L(s) ≠ 0`, and the product over all places converges unconditionally to `L(s)`, Mathlib `HasProd`).
  1.1(f) is DIV §10.4's regulator of the real pairing `log p·h` (the two agree whenever `A(K)` is
  finitely generated, which `Claim(A)` asserts first). 1.1(k) is the coverage statement of
  AbelianDualityAndLifting 1.1 (JacobianChallenge §E.2 with Mathlib
  `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`).
- **The headline is DIV's.** Filed §13 restates DIV §10.8 (given `(P_L)`, (R) and §10.7(a), (b)).
  5.13 says in prose that OAI26lib's term `birch_swinnerton_dyer` applies 5.12 to the closed terms of
  the local setup, the proper-height class and the internal statement, and cites DIV §10.8; it states
  nothing. Likewise 5.14 is a provenance table: the homes it names are suppliers or siblings, and none
  of them may become a Needs item through it.
- **DIV is upstream, never downstream.** The filing says this part "supplies" DIV at its joint
  §12(a). In the tree this is provenance: DIV proves §10.7(a) from §10.7(c) (Kato–Trihan, DIV §5.3),
  is earlier in the merge order and cites nothing of this family. DIV, DIV-II and DIV-III are
  suppliers here, and the link to DIV §10.7(a) is prose.
- Comparisons only, as filed: DIV §4.3(c) (rationality of the complete L-function through the trace
  formula) against 2.5; WeilConjectures §1.2 (the formal Euler product of a zeta function) against
  2.3(c); HeightsRationalPointsAndObstructions §0.31 and NH II's addition (5) at §1.11a against 5.12(d);
  OAI26TCD §§13.2, 13.5 against 3.9; Milne's Corollary 9.7 against 1.2.

**What the pinned libraries and the tree already state.** These sections keep their ids (the
siblings and later sections cite them), but their routes become citations (each checked; report, §2):

- 2.3(a): SieveMethodsAndPrimePatterns §5.4, *Uniform algebraic point counts*
  (`SieveLangWeil.lang_weil_uniform`): its upper bound `#W(𝔽_q) ≤ C·q^e` for every affine variety of
  dimension `≤ e` in a fixed presentation class, applied to the finitely many affine charts of `Y`
  base-changed to each finite field; the second clause is the first applied to the complement of
  `U`. The filed route (Noether normalisation, Mathlib `exists_finite_inj_algHom_of_fg`,
  `Ideal.exists_ideal_over_prime_of_isIntegral`, `linearIndependent_algHom_toLinearMap`) stays a
  self-contained alternative.
- 2.3(b): WeilConjectures §0.2 (closed points as Frobenius orbits, an orbit of length `m`
  contributing `m` points over `k_r` exactly when `m | r`), EtaleCohomologyFoundations §F.10.1 (Tau
  Ceti `AlgEquiv.fromSpecFixedFieldEquiv`) and Mathlib `FiniteField.natCard_algHom_of_finrank_dvd`.
- 3.6(a): the expansion in the proof of DeligneWeightsAndPurity §1.5, written in the normalised
  roots `α = π^(−1)`, gives `(2^(2d) − 2d − 1)/#k`, a sharper constant than the filed `3^(2d)/#k`.
- 3.7: its hypothesis, the Picard-variety class, is DIV-II 3.8(b), a theorem (OAI26lib's term
  `PicVar.functionBSD` has no class argument but `Picard`).
- 3.8(a): high is EtaleCohomologyFoundations §F.3.0 with §F.4.5; semi is
  GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a, R17.6.3b with EtaleCohomologyFoundations
  §F.10.1, along the filed route; arith is A1 below, whose clauses are all stated except the
  arithmetic normalisation itself.
- 3.9(a): the compactification is ResolutionInPositiveCharacteristic §9.4(c), given (R₀)_k of its
  §8.1 (DIV §10.6), not a route of this roadmap.
- 4.10(a): SchemeAndStackFoundations §2.6 (coherent cohomology of a proper scheme over a field is
  finite-dimensional) and §2.5 (`noetherianSpace_vanishing`).
- 5.12(c): DIV-III 1.2(e): the sheaves `A_K`, `A_(K_v)` are restriction data in DIV §10.4's sense and
  `Ш(A/K)` is `Ш(A/K; R)`. DIV-III states `Ш` on Mathlib's small étale site, so the library's
  transport of its own étale cohomology (StC/EtalePullback.lean) is provenance.
- 5.12(e), duals: DIV-II 1.2(d) (DIV §10.4's `0`-families are the neutral classes based at `0`, and its
  `Dual(D, L)` is "D is dual to A with Poincaré class L").
- 5.12(f), the setup: DIV §10.4 proves that every place satisfies `Setup(v)`; NH II 2.2(g) is the
  library's form.
- 5.12(h), cohomology: Tau Ceti `AlgebraicGeometry.Scheme.Modules.Cohomology` is defined as Mathlib's
  `CategoryTheory.Sheaf.H` of the underlying abelian sheaf, and NeronModelsAndHeights 3.4(c) takes `χ`
  through `AlgebraicGeometry.Scheme.Modules.eulerCharBelow`; so the volume data of DIV §10.4 and the
  library's `χ(Lie N)` meet through AbelianDualityAndLifting's Addition 8 (sections of `Lie(G)` over
  affine opens are the dual-number points reducing to zero) alone, with no Godement comparison.
- 5.12(i): DIV §10.2 (the standard packages exist and are unique up to isomorphism).

**Statuses as filed.** T1: the route is complete from Mathlib, Tau Ceti, the cited sections, the
addition and earlier sections, the classes named as hypotheses being hypotheses. T2: the statement is
exact and the library's route is named in order. "Proved in the collection's Lean development" is said
only of declarations with a closed term in OAI26lib Assembly/BirchSwinnertonDyer.lean (GmSign at
lines 408–415, KatoTrihan at 471–479, TheoremA at 512–516; checked). The library works in universe 0
(`Scheme.{0}`, `k : Type`), and such a statement is about the library's objects; it reaches the tree's
objects through the comparisons of 5.12 and of the family's suppliers.

## Final targets

Locators are files of OAI26lib at commit 25d68c0, folder lean/OAI/AlgebraicGeometry/FunctionFieldBSD
(LF = LFunctions, KC = KummerCohomology, StC = StatementComparison, ASM =
Assembly/BirchSwinnertonDyer.lean). Every filed file:line locator that was read is exact (report, §4).

**As filed (the library's shape).**

1. *The internal statement (1.1; BirchSwinnertonDyer.lean: atShift, lValue, Continuation, Leading,
   FiniteCoh, LocalPolynomials, rank, Regulator, formula, Heights, Finiteness, Claim, Covers, class
   TheoremA).* Definitions, with the recalls under Boundaries. `Claim(A)`: `Ш(A)` finite; `A(K)`
   finitely generated; `torOrd A(K) ≠ 0`; a dual `(D, P)` exists; `Heights(A, D, P)` for every dual;
   a Néron model exists; `Finiteness(N)` for every Néron model; exactly one family of local
   polynomials; each has a continuation; and for every dual, height `h`, regulator `reg` of `h`, local
   polynomials, continuation `(num, den)` and Néron model `N`,
   `Leading(num(q^(1−s))/den(q^(1−s)), rank A, formula(A, D, N, reg))`. The class 1.1(l): `Covers`;
   `FiniteCoh` of every line on every base; `Claim(A)` for every base and abelian variety `A` over `K`.
   Check: `A = 0`.
2. *The one-primary class (1.2; LF/KatoTrihan.lean, class KatoTrihan).* For every base `B`, every
   abelian variety `A` over `Spec K` and every prime `ℓ` (`ℓ = p` allowed) with
   `AddCommGroup.primaryComponent (Ш(A)) ℓ` finite: `Claim(A)`. A statement; its instance is 4.10.
3. *The incomplete Euler product near `0` (2.3(c); LF/Euler.lean incomplete).* Given the
   Frobenius-polynomial hypothesis (NH II 1.1(c)): for a window `w` with open `U`, an abelian scheme
   `A` over `U`, `P_v` the reverse of the Frobenius polynomial of the fibre at every inner place, and
   `L` with `IsL(p, A, L)` (TransferToTheTorus 1.3), for `z` near `0` in `ℂ` the product over the
   inner places of `P_v(z^(deg v))^(−1)` converges unconditionally (`HasProd`) to `L(z)`. T1.
4. *Ghost components and positivity (2.4; LF/Analytic.lean eventually_hasSum_log, exp_sum_eq,
   summable_of_bounded_ghost, eval_nonneg_of_bounded_ghost, IsLead.tendsto, IsLead.pos, pos_rat,
   lead_of_nonzero, IsLead.pos_rat_mul).* For a fraction `F` with `num(0) = den(0) = 1`: (a) near `0`,
   `Σ gh_n(F)/n·z^n` converges to the principal `log F(z)`, and `den·exp(Σ gh_n/n z^n) = num` on any
   disc of convergence; (b) bounded ghost components give convergence on `|z| < 1` and `F(x) ≥ 0` for
   real `|x| < 1`; (c) `IsLead(F, r, a)` (`r ∈ ℤ`) gives `F(z)/(1 − z)^r → a`; (d) bounded ghost
   components and `IsLead(F, r, a)` give `a > 0` over `ℝ` and `ℚ`; (e) the same after removing a
   factor `G` with `G(1) > 0`. T1.
5. *Continuation and the leading term (2.5; LF/Continue.lean Germ, rotation, descend,
   Germ.continuation, Germ.leading).* (a) For `ζ` a primitive `d`-th root of unity,
   `Σ_(i<d) Q(ζ^i z) = d·(Polynomial.contract d Q)(z^d)`. (b) If the Euler product over all places of
   `P_v(z^(deg v))^(−1)` converges to `F(z)` near `0` (`Germ(P, F)`), then
   `Continuation(P, contract_(deg B) num F, contract_(deg B) den F)`. (c) If `Germ(P, F)`,
   `Continuation(P, N′, D′)` and `IsLead(F, r, a)` with `r ∈ ℕ`, `a ∈ ℚ`, then
   `Leading(N′(q^(1−s))/D′(q^(1−s)), r, a·(log p)^r)`. T1.
6. *Point counts on the torus (3.6; LF/Sign.lean product_estimate, fiber_estimate, total_estimate).*
   As listed under Scope, given the Frobenius-polynomial hypothesis. T1.
7. *The degree-one correction (3.7; LF/Correction.lean correction; KC/PicTate.lean toPicQ,
   toPicQ_pull, toPicQ_bijective).* For `X` smooth projective geometrically connected over a finite
   `k` with a `k`-point, `Ω` algebraically closed over `k`, `f` the base change of the identity of `X`
   along `Spec σ`, `σ(a) = a^(#k)`, and `ℓ` invertible in `k` with `H¹(X_Ω, ℚ_ℓ)` finite-dimensional:
   a fraction `L` over `ℚ` with `L(1) > 0` and `gh_n(L) = −(#k)^n·tr((f^*)^n | H¹)` for `n > 0`. Route
   as filed, with DIV-II 3.8(b) for the Picard variety, SchemeAndStackFoundations §2.11 for the Kummer
   step and NH II 1.1(d) for the characteristic polynomial. T1.
8. *Two main terms (3.8(b); LF/MainTerms.lean two_terms, LF/Arith.lean arith_power_lift).* For `X`
   smooth projective geometrically connected of relative dimension `d + 1` over `𝔽_p` with an
   `𝔽_p`-point: a fraction `L` over `ℚ` with `L(1) > 0` and `C ≥ 0` with
   `|#X(K)/(#K)^d − (#K + gh_n L)| ≤ C` for every finite `K` with `#K = p^n`, `n > 0`. Given the class
   of Weil's theorems (3.8(a); KC/Weil.lean class Weil), the Frobenius-polynomial hypothesis, the
   Picard-variety class and the finiteness class, as filed. T1 given the classes.
9. *The sign (3.9; LF/NonProper.lean smooth_qp, LF/Sign.lean the instance of GmSign; closed term
   ASM:408–415).* (a) The conclusion of 8 for `U` quasi-projective, geometrically connected and smooth
   of relative dimension `d + 1` over `𝔽_p` with an `𝔽_p`-point, given also (R₀) (DIV §10.6) through
   ResolutionInPositiveCharacteristic §9.4(c). (b) Given the five classes, the class of the sign on
   the torus (FFLT 1.5(b)): for every prime `p`, abelian scheme `A` over the torus over `𝔽_p`, `L` with
   `IsL(p, A, L)` and `IsLead(L, r, a)` (`r ∈ ℤ`, `a ∈ ℚ`): `a > 0`. T1 given the classes.
10. *The one-primary class from the torus (4.10; LF/BirchSwinnertonDyer.lean, private lemmas
    finiteCoh to claim, the instance of KatoTrihan; LF/KT.lean; closed term ASM:471–479).* Under the
    local factors class (NH II 2.2(c)), the Frobenius-polynomial hypothesis (NH II 1.1(c)), the
    Mordell–Weil package (NH II 3.4(b)), the class of Néron models (NeronModelsAndHeights 2.2(b)), the
    transfer class (TransferToTheTorus 1.5) and the class of the dual (AbelianDualityAndLifting 2.4):
    the class 1.2. Its steps (a)–(i) are owned here; (e), the restoration of the end factors
    `R = ∏_(v∈ends) P_v(X^(deg v))` with `IsLead(L·R^(−1), r, a/u)`, and (f), the identity
    `(f.leading(d)/u)·(log p)^r = formula(A_η, D_η, N, (log p)^r·d)`, are the new mathematics. T1 given
    the classes.
11. *The internal statement (4.11; LF/BirchSwinnertonDyer.lean theoremA; closed term ASM:512–516).*
    The class 1.2 and the minimal finiteness statement (DIV-III 1.3) give 1.1(l); coverage is
    AbelianDualityAndLifting 1.1 and lines are 4.10(a). T1 given the two.
12. *The comparison (5.12; StC/BirchSwinnertonDyer.lean formula_eq, result, for_curve, birch).*
    Given the local setup (NH II 2.2(g)), the proper-height class (NH II 3.5) and 1.1(l): there are a
    Picard package and a system of `H¹`-packages such that every base of DIV §10.4 is good and, with
    completions, degrees and `Setup(v)`, every abelian variety over `K` has restriction data and volume
    data with (1)–(9) of DIV §10.7. The clause comparisons (a)–(j) are final targets one by one; with
    the citations under Scope, (a), (b), (c), (e), (f), (g), (h), (i) are complete and (d) is
    complete given NH II 3.3–3.5. T2 as filed; T1 once (d) is.

**General forms (final targets beside the filed ones).**

- **G0, small generalities at no cost.**
  - 2.4 and 2.5 are statements about fractions and families of polynomials: 2.5(b), (c) hold for any
    countable index set `V` with degrees `deg v`, all divisible by one `e > 0`, and families `P_v` with
    `P_v(0) = 1`, the places of a base being one case (`e = deg B`). 2.5(a) holds over every domain
    containing a primitive `d`-th root of unity.
  - 2.3(a), 3.6, 3.8(b) and 3.9(a) hold over every finite field `𝔽_q` in place of `𝔽_p` (counting over
    the finite extensions of `𝔽_q`).
  - 2.3(c), 3.6, 3.7 and 3.8(b) hold without the Frobenius-polynomial hypothesis once NH II's G1 (the
    hypothesis is a theorem, through its addition (1)) is in place; 3.7 holds without the
    Picard-variety class (DIV-II 3.8(b)).

  The design states each at that generality and derives the filed form.
- **G1, the one-primary class with no class hypothesis but those of the comparison.** Given the local
  setup (NH II 2.2(g)), the Mordell–Weil package (NH II 3.4(b), for the witness) and the proper-height
  class (NH II 3.5), the class 1.2 holds: for every base `B`, every abelian variety `A` over `K` with
  one finite primary part of `Ш(A)`, `Claim(A)`.
  - Route: DIV §10.7(c), the theorem of Kato and Trihan in the notions of DIV §10.4 (DIV §5.3, KT03
    main theorem of Chapter I, p. 541, uncertified), read back through 5.12: every comparison of
    5.12(a)–(i) is an equivalence (bases, abelian varieties by coverage, `Ш` by DIV-III 1.2(e), duals by
    DIV-II 1.2(d), local polynomials, continuations, Néron models, `c_v` and `χ`), except (d), where
    `NT(h)` for the statement's `h` and `IsHeight(h₀)` with `h = log p·h₀` correspond through NH II
    3.3–3.5; the statement's `Leading` drops to 1.1(c); 4.10(a) gives `FiniteCoh(Lie N)`.
  - Consequence: the internal statement 1.1(l) holds given these three and DIV-III 1.3 alone, and
    DIV-III 5.2(c) proves 1.3 given its Strong(p) and JR(K).
  - Why it is a general form: it replaces the six classes of 4.10 and the whole torus route by the
    published theorem. (Four of the six are theorems in their homes' general forms, or reduce to the
    class of Néron models: the Frobenius-polynomial hypothesis by NH II G1, the local factors class by
    NH II G2, the Mordell–Weil package by NH II G4, the class of the dual by the T1 route the
    AbelianDualityAndLifting triage records for 2.4.) The filed 4.10 stays a final target as filed: it is the formal library's
    route, independent of Kato–Trihan.
- **G2, the sign from the resolution statement alone.** The class of the sign (FFLT 1.5(b)) holds
  given (R₀) (DIV §10.6), with no other class:
  - the class of Weil's theorems is G3 below;
  - the Frobenius-polynomial hypothesis is NH II G1;
  - the Picard-variety class is DIV-II 3.8(b);
  - the finiteness class is EtaleCohomologyFoundations §§F.3, F.4.5.

  The filed 3.9(b) stays a final target as filed. Removing (R₀) as well is not offered as a target
  (Risks).
- **G3, the class of Weil's theorems in the tree's ℓ-adic cohomology.** For every field `Ω`
  algebraically closed and `ℓ` invertible in it: (high) `H^i(X, ℚ_ℓ) = 0` for `i > 2d`, `X` smooth
  projective of relative dimension `d` over `Ω`; (semi) the semilinear fixed points of `f` over
  `Spec σ`, `σ(x)^(p^n) = x`, are finite in number and counted by the alternating trace of `f^*`;
  (arith) for `X₀` smooth projective of relative dimension `d` over a finite `k`, `Ω ⊇ k` and `g` the
  base change of the identity of `X₀` along `Spec τ`, `τ(a) = a^(#k)`:
  `Σ_i (−1)^i tr(g^* | H^i(X₀ ⊗ Ω, ℚ_ℓ)) = #X₀(k)/(#k)^d`, and every eigenvalue of `g^*` on `H^i` has
  absolute value `(#k)^(−i/2)` under every embedding into `ℂ`. Route: high and semi as under Scope;
  arith is A1. This is 3.8(a) with the library's cohomology replaced by EtaleCohomologyFoundations
  §F.4's rational realisation.

## Suppliers

On main (each section read):

- DeligneWeightsAndPurity §§1.4, 1.5 (the Weil estimate and point counts of abelian varieties over
  finite fields; through NH II 1.1 in 2.3(c) and 3.6), §4.3 (smooth projective purity), §4.4.
- WeilConjectures §0.2 (closed points as Frobenius orbits; 2.3(b)), §§0.3, 1.4, 2.1 (the geometric
  Frobenius as pullback by `q`-Frobenius, the cohomological expression of point counts, the duality
  pairing `α ↔ q^d/α`; A1), §1.2 (comparison).
- EtaleCohomologyFoundations §F.2.2 (invariance under extension of separably closed fields),
  §F.3.0 (dimension bound), §§F.3, F.4.5 (finiteness, rational realisation), §§F.5–F.6 (Poincaré
  duality), §F.10.1 (rational points as Frobenius-fixed points), §F.10.2 (absolute Frobenius acts as
  the identity on étale cohomology; the geometric action is the inverse of the arithmetic Galois
  action).
- InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 (through WeilConjectures §1.4).
- GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a, R17.6.3b (Lefschetz–Verdier; the field semi).
- SchemeAndStackFoundations §2.5 (Grothendieck vanishing), §2.6 (coherent cohomology), §2.11
  (Kummer sequences; 3.7), §4.13 (regular schemes over a perfect field are smooth; 3.9(a)).
- SieveMethodsAndPrimePatterns §5.4 (*Uniform algebraic point counts*; 2.3(a)).
- JacobianChallenge §E.2 (coverage, through AbelianDualityAndLifting 1.1).
- HeightsRationalPointsAndObstructions §0.31 (comparison in 5.12(d)); §1.11a is NH II's addition (5),
  prose in 5.12(d) only.
- AdicCoefficientsAndComparisonsPartII §§0.11, 0.12 (resolution of surfaces and threefolds), for the
  check under Risks only.

Open roadmap pull requests earlier in the merge order (cite at their heads):

- DivisorClassesOnSurfacesOverFiniteFields (#8015, order 545): §4.3 (comparison), §5.3 (Kato–Trihan;
  G1), §6.3 (prose), §§10.1, 10.2, 10.4, 10.6, 10.7, 10.8 (Boundaries).
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864, order 546): 1.1(a)–(c), 1.2 with (e), 1.3,
  2.3(b) (provenance), 5.2(c) (in G1's consequence).
- DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589, order 547): 1.1 (Lie algebras by dual
  numbers), 1.2(d) (duals), 3.8(b) (the Picard variety).
- ResolutionInPositiveCharacteristic (#7690, order 468): §8.1, §9.4(c).

Board designs, earlier in the merge order once ordered (not yet roadmap PRs): FunctionFieldLeadingTerms
(1.1(a), (b), 1.3(a), 1.5, 1.5(b), 4.15, 5.20), TransferToTheTorus (1.1–1.6, 2.6), NeronModelsAndHeights
(1.1, 2.2(a), (b), 3.4(c)), NeronModelsAndHeightsPartII (1.1(a)–(d), 2.2(b), (c), (g), 3.3, 3.4(a), (b),
3.5), AbelianDualityAndLifting (1.1, 2.4, Addition 8). A supplier that is neither on main nor in a
content PR is unresolved on a Needs line in every form (signed, bare, layer): cite these off the Needs
lines, signed per section in the Dependencies "uses" sentences and in prose. FunctionFieldLeadingTermsPartII
and PartIII, AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows I–VII and AbelianDualityOnTori I–II
enter only 5.14's provenance table and are not suppliers.

Merge order: after all of the above, last of the family.

Pinned libraries (each checked at the pin):

- Mathlib: `Complex.hasSum_taylorSeries_on_ball` (Analysis/Complex/TaylorSeries.lean),
  `Complex.hasSum_taylorSeries_neg_log` (Analysis/SpecialFunctions/Complex/LogBounds.lean),
  `Polynomial.contract` (Algebra/Polynomial/Expand.lean), `HasProd`, `meromorphicOrderAt`
  (Analysis/Meromorphic/Order.lean, for 5.12(f)), `exists_finite_inj_algHom_of_fg`
  (RingTheory/NoetherNormalization.lean), `Ideal.exists_ideal_over_prime_of_isIntegral`,
  `linearIndependent_algHom_toLinearMap`, `FiniteField.natCard_algHom_of_finrank_dvd`,
  `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`,
  `AddCommGroup.primaryComponent`, `Module.finrank`, `finprod`.
- Tau Ceti: `AlgebraicGeometry.Scheme.Modules.Cohomology` (Mathlib's `Sheaf.H` of the underlying
  abelian sheaf) and `AlgebraicGeometry.Scheme.Modules.eulerCharBelow`; `AlgEquiv.fromSpecFixedFieldEquiv`;
  `TauCeti.AlgebraicGeometry.AbelianVariety`; `TauCeti.Topology.rightDerivedΓIsoGodement` and
  `TauCeti.Topology.moduleCohomologyForgetComparison` (Topology/Sheaves/Cohomology/Forget.lean), cited
  only in the account of the filed Addition 2.

**Additions.** The filing requests two. Each was searched in the pinned libraries, the home's own
text and all roadmaps (report, §3).

- *A1, the residue of the filed Addition 1 (filed home DeligneWeightsAndPurity §4.3).* Stated
  already: the geometric-Frobenius trace formula (InverseGaloisAndArithmeticFundamentalGroups
  §IG.0.T3, WeilConjectures §1.4), smooth projective purity (DeligneWeightsAndPurity §4.3), the
  duality pairing `α ↔ q^d/α` on `H^i × H^(2d−i)` (WeilConjectures §2.1), the triviality of absolute
  Frobenius and the geometric action as the inverse of the arithmetic one (EtaleCohomologyFoundations
  §F.10.2), and invariance under extension of algebraically closed fields (§F.2.2). Not stated
  anywhere: the conjunction in the arithmetic normalisation, the field arith of G3 (for `X₀` smooth
  projective of pure dimension `d` over a finite `k`, every algebraically closed `Ω ⊇ k` and `g` the
  base change of the identity along `Spec τ`: the alternating trace of `g^*` is `#X₀(k)/(#k)^d` and
  the eigenvalues of `g^*` on `H^i` have absolute value `(#k)^(−i/2)`). Record that residue. Home: not
  DeligneWeightsAndPurity §4.3 as filed, because its route uses WeilConjectures §§1.4 and 2.1 and
  DeligneWeightsAndPurity is a supplier of WeilConjectures (merge order 92 against 152; WeilConjectures
  cites DeligneWeightsAndPurity throughout), so the filed home would make a cycle. Home:
  WeilConjectures Layer WC.3, the next free id after §3.2 (3.3 is free on main and at the two open
  heads that touch WeilConjectures, #4629 and #6810). Cite it as "WeilConjectures Layer 3" on Needs
  lines until applied. If that home is refused, it becomes a clause of 3.8 here.
- *The filed Addition 2 (filed home SchemeAndStackFoundations §2.5): not an addition.* The tree states
  the family's cohomology as Mathlib's `Sheaf.H` directly: DIV-III 1.2 on the small étale site, and
  Tau Ceti `AlgebraicGeometry.Scheme.Modules.Cohomology` on the Zariski site. So the only uses the filing
  makes of the Godement comparison, 5.12(c) and 5.12(h), are DIV-III 1.2(e) and the definition of
  `Scheme.Modules.Cohomology` respectively (Scope). What the filing names as already stated is stated:
  SchemeAndStackFoundations §2.5 plans `sheafH_iso_godement`, `_exact` and `_restrict`; Tau Ceti's
  `TauCeti.Topology.rightDerivedΓIsoGodement` and `moduleCohomologyForgetComparison` (with
  `moduleCohomologyForgetComparison_restriction`) give the isomorphism naturally in the module sheaf
  and compatibly with restriction to opens. Compatibility with connecting maps and with pullback along
  morphisms of schemes is stated nowhere, and no route of this roadmap uses it: it enters only the
  library's transport of its own étale site (StC/EtalePullback.lean), which is provenance.
- NH II's addition (5) at HeightsRationalPointsAndObstructions §1.11a and AbelianDualityAndLifting's
  Addition 8 are their filers' additions, cited here, not requested here.

## Consumers

No roadmap cites this part on a Needs line, and none may: it is the last part of the family.

- DIV §10.7(a) and §10.8 are the statement-file forms of 1.2 and of 5.12's conclusion. DIV proves
  them otherwise (Kato–Trihan) and is earlier in the order: provenance only.
- The family's triages name this part in prose: FunctionFieldLeadingTerms (the instance of 1.5(b) is
  3.9 here; §10), TransferToTheTorus (§10, and the passage to `q^(1−s)` owned here),
  NeronModelsAndHeights (§§2(a), 4(c) compared in 5.12(g), (h)), AbelianDualityAndLifting (remarks of its
  §§1(a), 4 naming §§11, 12(e)), NeronModelsAndHeightsPartII (§1), CrystalsAndSyntomicWindows II–VII,
  AbelianDualityOnTori I–II and FunctionFieldLeadingTermsPartII (closed terms in 5.14). All of these
  are suppliers or siblings of this part; their mentions belong under their Downstream consumers only.

## Sources

All four are recorded in `packages/FunctionFieldLeadingTermsPartIV/sources.toml`; `sources check`
reports no problem.

- **OAI26lib.** OpenAI, the formal library of github.com/openai/math, folder lean/OAI, commit 25d68c0
  (Apache-2.0, machine-written, not refereed; author page). Keyed by LF/BirchSwinnertonDyer.lean; same
  key as the family's other manifests. The files of the filed Source lines were read at that commit,
  except the StatementComparison files other than BirchSwinnertonDyer.lean and KC/AdicCoord.lean, which
  the host refused (HTTP 503) during this run; every locator read is exact (report, §4).
- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, December 19,
  2026 edition (author page). Cited by printed numbers: Theorem 1.2 and the citation of [39] (p. 2);
  §13.2 (p. 63: Kato and Trihan cited, and the positivity of the factor R); §13.4 (p. 70: the identity
  derived without the leading-coefficient formula); §13.5 (p. 74: positivity of `N(1/q)` by purity and
  conjugate pairing). The filing's "l.n" are line numbers of the filer's own text and must not be cited.
- **MilneADT.** J. S. Milne, *Arithmetic Duality Theorems*, 2nd ed. (author's electronic copy,
  open-repository): III, Corollary 9.7 (p. 298), with the hypotheses stated before Proposition 9.6
  (p. 297): for the Jacobian of the generic fibre of a proper map from a regular connected surface
  with smooth geometrically connected generic fibre of index one at every place, one finite
  `ℓ`-primary part of `Ш` (`ℓ = p` allowed), the order of `L` at `1` equal to the rank, and finiteness
  of `Ш` with the conjecture are equivalent. Comparison for 1.2 only. Same key as the family.
- **KT03.** K. Kato, F. Trihan, *On the conjectures of Birch and Swinnerton-Dyer in characteristic
  p > 0*, Invent. Math. 153 (2003), 537–592, DOI 10.1007/s00222-003-0299-2: paywalled, recorded
  `uncertified` by the service and cited by its locator alone (the main theorem of Chapter I, p. 541),
  with the key DIV uses. Comparison for 1.2 and G1 (through DIV §5.3).

No text is missing: every known theorem the routes use has a home in the tree, and
`needs-references.toml` is not written.

## Risks

- **Family suppliers are board-only.** FunctionFieldLeadingTerms, TransferToTheTorus,
  NeronModelsAndHeights and Part II, and AbelianDualityAndLifting are blocked designs, not roadmap
  PRs and not in ORDER.txt. Their ids may move at design time: re-read each before writing it, and keep
  them off Needs lines (Suppliers). This part must come last in the family's order.
- **Two owners of DIV's definitions.** If the design defines continuations, regulators or coverage
  again instead of recalling DIV §10.4 and AbelianDualityAndLifting 1.1, two roadmaps own one
  definition. The library's `Regulator` agrees with DIV's at `log p·h` only for finitely generated
  `A(K)`; say so where it is recalled.
- **The headline must not be restated.** 5.13 cites DIV §10.8. A section here asserting the headline
  would duplicate DIV and, through 5.14's list, draw Needs edges to every sibling.
- **(R₀) stays in the sign route.** 3.9(a) compactifies a smooth quasi-projective variety of dimension
  `g + 1`, `g` the relative dimension of `A`, and RPC §9.4(c) needs (R₀)_k, a named input of DIV §10.6
  in every dimension. For `g ≤ 2` the design should check whether AdicCoefficientsAndComparisonsPartII
  §§0.11–0.12 give the open immersion into a smooth projective variety that 3.9(a) uses (they give a
  regular projective modification; that it is an isomorphism over the smooth locus must be checked);
  if so, G2 holds with no hypothesis for those `g`, and the design may add it. A route free of
  resolution in general would need either the weight-one part of `H¹` of a smooth variety over a finite
  field as the Tate module of an abelian variety (Serre's Albanese), or the parity of the real Frobenius
  eigenvalues `±√p` on `H²_c(𝔾_(𝔽̄_p), V_ℓA)`. Neither is stated in the tree; do not plan either here.
- **Normalisations.** The library uses the arithmetic Frobenius pullback (eigenvalues of absolute
  value `q^(−i/2)`), heights weighted by `deg v` with the factor `log p` put into the regulator, and
  `(s − 1)^r`, while DIV §4.4 weights by `log q_v` and DIV §4.5 records the `(1 − q^(1−s))^r` form. The
  design must fix each conversion once (A1 for the Frobenius, 1.1(f) and 5.12(d) for the heights, 2.5(c)
  for the factor `(log p)^r`) and check them on the Checks: `A = 0`, and a constant elliptic curve over
  `𝔽_p(T)`, where `L(1) = 1/p` on the torus with `r = 0`.
- **The comparison read backwards (G1).** G1 needs each clause of 5.12 as an equivalence. (d) is the
  delicate one: the statement's Néron–Tate functions use proper, possibly non-flat models, and the
  correspondence with the library's heights goes through NH II 3.5, a class there. If NH II does not
  make 3.5 a theorem, G1 keeps it as a hypothesis, as stated.
- **Acceptance test.** Most headlines concern the family's objects (bases, the library's abelian
  varieties, `Ш`, Néron models), which are not in the pinned libraries. `Suggested.lean` should state
  the headlines that need only simple definitions: 2.4 and 2.5 on Mathlib polynomials (a structure of
  two polynomials with constant term `1`, ghost components through Tau Ceti `PowerSeries.xLogDeriv` or
  directly, `IsLead`, `HasProd` over an index type with degrees, as in G0); 3.6(a) on multisets of
  complex numbers; 2.3(a) on schemes locally of finite type over `ZMod p`; and 3.8(b)'s conclusion for
  smooth projective `X` over `ZMod p` as a theorem with `sorry` (it is true by G3). No sorry'd data, no
  `set_option`, imports of the modules used.
- **Machine-written sources.** OAI26lib and the manuscript are not refereed. The closed terms pass
  through `Resolution.Available` (into `GmSign`, `FFPoly.Available`, `Neron` and `MinSha`), so "proved in
  the collection's Lean development" is relative to the library's resolution term; say so in the
  statuses.
- **Locators not re-read.** The StatementComparison files other than BirchSwinnertonDyer.lean, and
  KC/AdicCoord.lean, could not be fetched in this run (HTTP 503); the design should read them before
  citing their line numbers.
- **Size.** Five layers, fourteen sections, one addition. The heaviest pieces are 3.7–3.8 (on the tree's
  ℓ-adic cohomology and Picard varieties) and 5.12 (ten comparisons, several through board-only
  suppliers).
