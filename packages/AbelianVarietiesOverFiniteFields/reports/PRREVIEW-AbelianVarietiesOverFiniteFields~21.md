# Review of AbelianVarietiesOverFiniteFields (pull request #5319 at b85e5fc)

**Verdict:** accepted

**Summary.** An incremental re-review of 50 changed lines since `35182ab`: the 25 changed lines are *Needs:* lines in which a bare supplier label such as `A6.21` now reads `AbelianSchemesAndArithmeticModuli §A6.21`, text that `main` already carries and that the merge of `main` brought into the branch. Every one of the 27 section ids so cited exists in AbelianSchemesAndArithmeticModuli and states what the citing section uses; the folder still differs from `main` only by the 79 added lines of §8.8, and the description's sentences about this folder agree with the head. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- none: the previous report (of `35182ab`) had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1, `π_A V_A = V_A π_A = [q]`, `deg π_A = q^g` (its *Needs:* now cites §A6.21, §A3.9) | `g = 1`, `q = 2`, trace 1: `π² − π + 2 = 0`, `V = 1 − π` | `πV = π − π² = 2 = q`; `deg π = N(π) = 2 = q¹`; §A6.21 gives `π^†π = q`, same in commutative `ℚ[π]` | agree | none |
| 1.7, `φ ↦ (1/n) g φ f` is a ring isomorphism `End⁰(B) ≃ End⁰(A)` (its *Needs:* now cites §A3.1, §A3.5, §A6.1, §A6.7) | `g f = [n]_A`, `f g = [n]_B`; images of `1` and of a product `φψ` | `1 ↦ (1/n) g f = 1`; `(1/n²) g φ (f g) ψ f = (1/n) g φψ f` | multiplicative and unital; would fail with `1/n²` or without `f g = [n]` | none |
| 10.5, comparison at `g = 2` (its *Needs:* line names HNR Theorem 2.1 and §5) | hnr2009 lines 197–199 and 515–516 | Theorem 2.1 excludes `|s − t| = 1` and `{q,{s,t}} = {2,{1,−1}}`; §5 opens with the case `|s − t| = 1`, credited to Serre | README's "first exclusion … attributes to Serre" matches | none |

The rows of the previous reviews stand for every untouched statement, as in the previous review, of `35182ab`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AbelianSchemesAndArithmeticModuli §A6.21 | yes | yes | `π` central, `π^†π = q` for every polarization |
| 1.1 | AbelianSchemesAndArithmeticModuli §A3.9 | yes | yes | Rosati adjoint `α^† = λ⁻¹ α^∨ λ` on `End⁰` |
| 1.2 | AbelianSchemesAndArithmeticModuli §A6.1 | yes | yes | degree of a homomorphism |
| 1.2 | AbelianSchemesAndArithmeticModuli §A6.10 | yes | yes | `P_α` and trace |
| 1.3 | AbelianSchemesAndArithmeticModuli §A6.21 | yes | yes | Rosati acts on `ℚ[π]`, product of fields |
| 1.4 | AbelianSchemesAndArithmeticModuli §A6.11 | yes | yes | `P_α = det(X − V_ℓ α)` |
| 1.5 | AbelianSchemesAndArithmeticModuli §A4.1 | yes | yes | `T_ℓ A` on `A(K^{sep})` with Galois action |
| 1.6 | AbelianSchemesAndArithmeticModuli §A0.2 | yes | yes | field and elliptic carrier comparison |
| 1.6 | AbelianSchemesAndArithmeticModuli §A6.10 | yes | yes | trace as coefficient of `P_α` |
| 1.7 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | isogenies, finite flat surjective |
| 1.7 | AbelianSchemesAndArithmeticModuli §A3.5 | yes | yes | dual isogeny |
| 1.7 | AbelianSchemesAndArithmeticModuli §A6.1 | yes | yes | degree, multiplicative in equal dimension |
| 1.7 | AbelianSchemesAndArithmeticModuli §A6.7 | yes | yes | `Hom` free of finite rank |
| 1.8 | AbelianSchemesAndArithmeticModuli §A6.11 | yes | yes | charpoly on `V_ℓ` |
| 2.1 | AbelianSchemesAndArithmeticModuli §A4.1 | yes | yes | integral Tate module |
| 2.1 | AbelianSchemesAndArithmeticModuli §A6.11 | yes | yes | `charpoly (T_ℓ π_A) = P_A` |
| 2.1 | AbelianSchemesAndArithmeticModuli §A6.21 | yes | yes | `π` semisimple on `V_ℓ A`, `ℓ ≠ p` |
| 2.8 | AbelianSchemesAndArithmeticModuli §A3.4 | yes | yes | `Hom` torsion-free, torsion detects divisibility |
| 2.8 | AbelianSchemesAndArithmeticModuli §A6.7 | yes | yes | finite rank, so a finite endomorphism field |
| 3.3 | AbelianSchemesAndArithmeticModuli §A6.14 | yes | yes | positivity of Rosati |
| 3.4 | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | Poincaré reducibility with uniqueness |
| 3.4 | AbelianSchemesAndArithmeticModuli §A6.8 | yes | yes | `End⁰(A) ≅ ∏ M_{n_i}(D_i)` |
| 5.1 | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | simple varieties |
| 5.1 | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | decomposition and multiplicities |
| 5.3 | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | simplicity, `End⁰` a division algebra |
| 5.3 | AbelianSchemesAndArithmeticModuli §A6.7 | yes | yes | finite rank of `Hom` |
| 5.4 | AbelianSchemesAndArithmeticModuli §A3.4 | yes | yes | torsion-freeness |
| 5.4 | AbelianSchemesAndArithmeticModuli §A6.7 | yes | yes | rank comparison of `End` over extensions |
| 5.6 | AbelianSchemesAndArithmeticModuli §A6.7 | yes | yes | finite rank of `Hom` |
| 5.6 | AbelianSchemesAndArithmeticModuli §A6.34 | yes | yes | quadratic twists |
| 6.1 | AbelianSchemesAndArithmeticModuli §A3.5 | yes | yes | Cartier-dual kernels of dual isogenies |
| 6.1 | AbelianSchemesAndArithmeticModuli §A4.5 | yes | yes | `A[p^∞]` of height `2g` |
| 6.2 | AbelianSchemesAndArithmeticModuli §A4.5 | yes | yes | Barsotti–Tate group of `A` |
| 6.3 | AbelianSchemesAndArithmeticModuli §A4.5 | yes | yes | Barsotti–Tate group of `A` |
| 7.2 | AbelianSchemesAndArithmeticModuli §A4.1 | yes | yes | `T_ℓ A` |
| 7.2 | AbelianSchemesAndArithmeticModuli §A4.5 | yes | yes | `p`-part through `A[p^∞]` |
| 7.2 | AbelianSchemesAndArithmeticModuli §A6.11 | yes | yes | determinant on `T_ℓ` |
| 8.3 | AbelianSchemesAndArithmeticModuli §A6.7 | yes | yes | `End A` a finite free `ℤ`-module |
| 9.2 | AbelianSchemesAndArithmeticModuli §A4.9 | yes | yes | Serre–Tate equivalence |
| 9.2 | AbelianSchemesAndArithmeticModuli §A4.10 | yes | yes | ordinary coordinates, canonical lift `q = 1` |
| 9.2 | AbelianSchemesAndArithmeticModuli §A5.1 | yes | yes | lattice of a complex abelian variety |
| 10.2 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | polarizations, principal ones |
| 10.2 | AbelianSchemesAndArithmeticModuli §§A6.30–A6.33 | yes (four sections) | yes | Weil restriction, abelian for finite étale, Tate module |
| 10.3 | AbelianSchemesAndArithmeticModuli §A2.4 | yes | yes | `χ(L) = c₁(L)^g/g!`, `h⁰ = χ` for ample `L` |
| 10.3 | AbelianSchemesAndArithmeticModuli §§A6.30–A6.33 | yes (four sections) | yes | Weil restrictions of elliptic curves |
| 10.5 | AbelianSchemesAndArithmeticModuli §A3.9 | yes | yes | Rosati involution |
| 10.5 | AbelianSchemesAndArithmeticModuli §A6.3 | yes | yes | images are abelian subvarieties |
| 10.5 | AbelianSchemesAndArithmeticModuli §A6.21 | yes | yes | `π^† = V` |
| 1.1 | DeligneWeightsAndPurity §1.1 | yes | yes | Frobenius as an element of `End(A)`, degree `q^g`, `π_A^m` after degree-`m` extension |
| 1.1 | SchemeAndStackFoundations §0.29 | yes | yes | `qPowerFrobenius` over `k` with `frobenius_naturality` for every morphism |
| 1.2 | DeligneWeightsAndPurity §1.1 | yes | yes | Frobenius of the constant extension is `π_A^m` |
| 1.2 | DeligneWeightsAndPurity §1.5 | yes | yes | `#A(𝔽_{q^m}) = deg(1 − π^m) = P_{π^m}(1) = ∏(1 − a_i^m)` |
| 1.2 | DeligneWeightsAndPurity §1.9 | yes | yes | `P_{π^m} = ∏(X − a_i^m)` under finite base extension |
| 1.3 | DeligneWeightsAndPurity §1.3 | yes | yes | `α^†α = r` gives `ℚ[α]` a product of fields with Rosati as conjugation, `|a|² = r` |
| 1.3 | DeligneWeightsAndPurity §1.4 | yes | yes | roots of `P_{π_A}` have every conjugate of modulus `q^{1/2}` |
| 1.3 | AbelianSchemesAndArithmeticModuliPartII §F0.2 | yes | yes | `a_{2g−i} = q^{g−i} a_i`, `a_0 = 1`, `a_{2g} = q^g` |
| 1.3 | CurvesOverFiniteFields §1.1 | yes | yes | `IsWeilPolynomial q P` |
| 1.3 | CurvesOverFiniteFields §1.4 | yes | yes | `IsWeilSymmetric q g P`, `realWeilPolynomial q g P`, `P(0) = q^g` |
| 1.4 | DeligneWeightsAndPurity §1.9 | yes | yes | roots of the Frobenius polynomial over `𝔽_{q^m}` are the `a_i^m` |
| 1.4 | CurvesOverFiniteFields §1.10 | yes | yes | `weilPower`, whose roots are the powered roots with multiplicity |
| 1.4 | CurvesOverFiniteFields §1.11 | yes | yes | `virtualAbvarCount = (weilPower r).eval 1 = ∏(1 − α_i^r)` |
| 1.5 | DeligneWeightsAndPurity §1.1 | yes | yes | arithmetic Frobenius on the Tate module, geometric on `H¹` |
| 1.5 | DeligneWeightsAndPurity §1.6 | yes | yes | `#C(𝔽_{q^m}) = 1 − Σ a_i^m + q^m`, `Z(C,t) = P^{rev}_{π_J}/((1−t)(1−qt))` |
| 1.5 | DeligneWeightsAndPurity §1.7 | yes | yes | `H¹(C) ≅ H¹(J) ≅ (V_ℓ J)^∨`, Frobenius-equivariant, no rational point needed |
| 1.5 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T1 | yes | yes | `H¹(C_k̄, ℤ/ℓⁿ) ≅ Hom(J_C[ℓⁿ](k̄), ℤ/ℓⁿ)` with stated orientation |
| 1.5 | SchemeAndStackFoundations §2.9 | yes | yes | the sheaf `μ_n` |
| 1.5 | SchemeAndStackFoundations §2.11 | yes | yes | Hilbert 90 and the Kummer sequence |
| 1.5 | SchemeAndStackFoundations §3.6 | yes | yes | `jacobian X = Pic⁰_{X/k}` as an abelian variety without a rational point |
| 1.5 | EtaleCohomologyFoundations §F.0.3 | yes | yes | finite Tate twists `Λ(m)` from `μ_n`, the twist the Checks pin |
| 1.5 | JacobianChallenge Layers D–E | yes | yes | Picard scheme and Jacobian (D), abelian varieties and duals (E) |
| 1.5 | FunctionFieldArithmetic §5.3 | yes | yes | `L_F` a polynomial of degree `2g` with `a_{2g−j} = q^{g−j} a_j` |
| 1.5 | FunctionFieldArithmetic §5.4 | yes | yes | `L_F = P^{rev}_{π_J}`, `#J(𝔽_q) = L(1) = h` |
| 1.8 | AbelianSchemesAndArithmeticModuliPartII §F0.5 | yes | yes | isogenous varieties have equal point counts over every `𝔽_{q^r}` |
| 2.1 | DeligneWeightsAndPurity §1.1 | yes | yes | `π_A` acts on the prime-to-`p` Tate module as arithmetic Frobenius |
| 2.8 | ArithmeticStatisticsPartI, Supporting constructions, *Tate's theorem over a finite field* (cited as "AS Tate") | yes | yes | `Hom(A,B) ⊗ ℤ_ℓ ≅ Hom_Gal(T_ℓ A, T_ℓ B)` for `ℓ ≠ p`, and the `p`-part |
| 3.3 | AbelianSchemesAndArithmeticModuliPartII §F1.11 | yes | yes | `inv_v(E) = [K:ℚ_p] ord_v(π)/ord_v(q)` at `v ∣ p` for simple `A` |
| 3.3 | AbelianSchemesAndArithmeticModuliPartII §F3.2 | yes | yes | Honda–Tate: `2 dim A = [ℚ(π):ℚ] √[End⁰:ℚ(π)]`, invariants prescribed by `π` |
| 3.3 | CurvesOverFiniteFields §1.5 | yes | yes | real roots are `±√q`; the real-rooted irreducibles |
| 3.3 | CurvesOverFiniteFields §1.8 | yes | yes | `weilNumberField`, CM field in the non-real case |
| 3.4 | ArithmeticStatisticsPartI, Supporting constructions, *Tate's theorem over a finite field* (cited as "AS Tate") | yes | yes | `Hom(A,B) ⊗ ℤ_ℓ ≅ Hom_Gal(T_ℓ A, T_ℓ B)` for `ℓ ≠ p`, and the `p`-part; gives the centre `ℚ[π]` of `End⁰` |
| 3.4 | AbelianSchemesAndArithmeticModuliPartII §F1.11 | yes | yes | local invariant at `v ∣ p` |
| 3.4 | AbelianSchemesAndArithmeticModuliPartII §F3.2 | yes | yes | division algebra of each simple factor |
| 5.1 | AbelianSchemesAndArithmeticModuliPartII §F0.2 | yes | yes | `P_{A×B} = P_A P_B` |
| 5.1 | AbelianSchemesAndArithmeticModuliPartII §F3.2 | yes | yes | simple classes ↔ conjugacy classes of Weil numbers |
| 5.1 | ArithmeticStatisticsPartI, Supporting constructions, *Tate's theorem over a finite field* (cited as "AS Tate") | yes | yes | equal `P` implies isogenous, so factors are read off `P_A` |
| 5.1 | CurvesOverFiniteFields §1.9 | yes | yes | irreducible, squarefree and isotypic predicates; factor multiset over `ℚ[X]` |
| 5.3 | CurvesOverFiniteFields §1.10 | yes | yes | geometric irreducibility and the power polynomial `P_{A,d}` |
| 5.4 | CurvesOverFiniteFields §1.10 | yes | yes | geometric extension degree from torsion root ratios |
| 5.6 | AbelianSchemesAndArithmeticModuliPartII §F3.2 | yes | yes | classification of the twisted simple classes |
| 5.6 | ArithmeticStatisticsPartI, Supporting constructions, *Tate's theorem over a finite field* (cited as "AS Tate") | yes | yes | `Hom` over extensions from Galois-equivariant maps |
| 5.6 | CurvesOverFiniteFields §1.6 | yes | yes | Newton polygon and `p`-rank of the twist |
| 5.6 | CurvesOverFiniteFields §1.7 | yes | yes | Frobenius angles |
| 5.6 | CurvesOverFiniteFields §1.10 | yes | yes | polynomial twists |
| 6.1 | JacobianChallenge Layer E | yes | yes | the dual abelian variety (E.3, E.4) |
| 6.1 | EllipticCurves Layer 3 | yes | yes | ordinary and supersingular defined by `E[p](K̄)`; agrees with `p`-rank at `g = 1` |
| 6.2 | AbelianSchemesAndArithmeticModuliPartII §F1.3 | yes | yes | charpoly on the Dieudonné module is the image of the integer one |
| 6.2 | AbelianSchemesAndArithmeticModuliPartII §F1.5 | yes | yes | `C(π_A) = F^a` on the isocrystal, charpoly `P_A` |
| 6.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.15 | yes | yes | integral consequences of Dieudonné–Manin |
| 6.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.16 | yes | yes | slope sequence, Newton polygon and a-number of a Dieudonné module |
| 6.2 | CrystallineCohomology §CR.4.7 | yes | yes | the bold unit *Slope decomposition on the existing isocrystal carrier* is in it: `V = ⊕ V_λ` |
| 6.2 | CurvesOverFiniteFields §1.6 | yes | yes | Newton polygon of `P` with `v(q) = 1`, slopes, `p`-rank |
| 6.3 | AbelianSchemesAndArithmeticModuliPartII §F3.2 | yes | yes | Honda–Tate for the supersingular Weil numbers |
| 6.3 | CurvesOverFiniteFields §1.6 | yes | yes | slopes all `1/2` |
| 6.3 | CurvesOverFiniteFields §1.7 | yes | yes | angle rank |
| 6.3 | EllipticCurves Layer 3 | yes | yes | supersingular elliptic curves |
| 8.3 | CurvesOverFiniteFields §1.4 | yes | yes | symmetric polynomial and its real Weil polynomial |
| 10.2 | JacobianChallenge Layer E | yes | yes | duals and the Poincaré bundle |
| 10.3 | AbelianSchemesAndArithmeticModuliPartII §F3.1d | yes | yes | `P_{Res B}(T) = P_B(T^N)` for `Res_{𝔽_{q^N}/𝔽_q}` |
| 10.3 | JacobianChallenge Layer E | yes | yes | duals |

- Change since `35182ab`: 25 lines of `README.md`, each a *Needs:* line (sections 1.1–1.8, 2.1, 2.8, 3.3, 3.4, 5.1, 5.3, 5.4, 5.6, 6.1–6.3, 7.2, 8.3, 9.2, 10.2, 10.3, 10.5) where a bare `A…` label gains the supplier's name and a section sign. The same lines are on `main`: the folder's diff against `main` is still 79 insertions, 0 deletions (§8.8 with its Downstream and From Tau Ceti entries). No layer or item removed or retitled; `Suggested.lean` unchanged; no statement changed.
- Cross-roadmap citations resolved: 48 rows above, 27 distinct section ids of AbelianSchemesAndArithmeticModuli, each opened at this head (its folder is identical to `main`'s); AbelianSchemesAndArithmeticModuli is on `main` and earlier in the merge order. The last 61 rows are the citations of the other suppliers on those *Needs:* lines (unchanged by the diff, read again at this head): every cited roadmap is on `main`.
- Source locators checked against the text: 2 (HNR Theorem 2.1, hnr2009 line 197; the opening of its §5, line 516), the only source locators on a changed line. The other seeded targets whose *Needs:* line changed (1.1, 1.7, 5.1, 5.3, 6.1, 6.3, 10.2, 10.3) have no source locator in the changed text.
- Pull request text against this head, for this folder: the table row "AbelianVarietiesOverFiniteFields | §8.8 | ComplexMultiplicationAndExplicitReciprocityPartII (token kept)" holds (the token is at lines 768, 803, 821 and 1042 of that README); "each at the end of its layer", "No existing statement of a supplier is moved or renumbered" and the "Library declarations" note hold as in the previous review; the description says `main` is merged into the branch, which accounts for the 25 rewritten lines. No change outside the ten folders the pull request owns (the diff against the merge base has 14 files, all in them).
- Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head. `lake env lean` on `Suggested.lean`: four `declaration uses sorry` warnings, nothing else. No statement of `Suggested.lean` changed, so no one-tactic probe was run.
- Overlap check: read CurvesOverFiniteFields, FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli; nothing shared (the changed lines cite AbelianSchemesAndArithmeticModuli for what it owns). No id dropped, none defined only by an open revision, none doubly added; the one other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 25 changed lines compared with 0 sources, since they consist of supplier section ids and hold no prose from a source; arrangement not compared (no layer added, removed or reordered).

Research link: The headlines are Waterhouse's elliptic trace list (Waterhouse 1969) and the classification of isomorphism classes in an isogeny class by ideals of orders (Deligne 1969, Centeleghe–Stix 2015, Marseglia 2018); §8.8 feeds the CM discriminant comparison of ComplexMultiplicationAndExplicitReciprocityPartII 12.1. Rests on the README's Summary and References and on that section.

## Not verifiable

- The seeded targets outside the changed lines (6.5, 7.5, 9.3, 9.4, 9.5, 11.1) are untouched text that the earlier reviews read; they were not read again.
- The description's statements about the other nine folders were not checked here; each has its own review.
- The description as read is cut inside its generated merge-order block; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- none
