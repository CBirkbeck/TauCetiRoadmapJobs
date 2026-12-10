# Review of AbelianSchemesAndArithmeticModuli (pull request #4811 at 07b791c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `5255483`. The change adds the supplier section A6.39 (saturation of Hom under specialization) at the end of Layer A6 and one Downstream consumers line naming FaltingsFinitenessAndIsogenyTheoremsPartII. I recomputed the statement, each step of its proof route and both Checks, and checked the consumer's use at this head, the numbering, the record of the README at the merge base, the build and the dependency direction. A6.39 is correct as stated and its second Check does show that invertibility of `n` is needed. No finding; three small corrections (two about untouched text, for a separate pull request) and one format note, none blocking; nothing is left for a human to decide.

## C01 — A6.25(2) is stated for dense opens, so the generic-fibre sentence of A6.39 also needs spreading out

In A6.39 (line 3508), "if `S` is moreover normal, A6.25(2) identifies `Hom_S(A, B)` with the Hom of the generic fibres" is true, but A6.25(2) (lines 3095–3096) gives the bijection only with `Hom_U` for a dense open `U`. Reaching the generic point also needs that a homomorphism of generic fibres extends over some dense open (finite presentation, as in the route of A1.8), and that a connected, locally Noetherian, normal `S` is integral. FaltingsFinitenessAndIsogenyTheoremsPartII relies on this identification (its supplier contract, line 1137, restates it). Adding "after spreading a homomorphism of generic fibres over a dense open, as in A1.8" makes the step visible.

## C02 — Untouched text: A1.7 (line 495) and the Tau Ceti supplier contract (line 3887) name `TauCeti.GroupScheme.isPullback_kernel_scheme`, which the pinned Tau Ceti does not declare

The pinned `TauCeti/AlgebraicGeometry/GroupScheme/Kernel.lean` declares `isPullback_kernel`, `isPullback_kernel_hom` and `isPullback_kernel_left` in that namespace; the statement on underlying schemes is `isPullback_kernel_left`. Writing that name is the whole repair, in a separate pull request.

## C03 — Untouched text: A1.2 (lines 333–338) says four Tau Ceti base-change declarations do not take `[IsCommMonObj A.toOver]` as a hypothesis, but each of them does

The sentence says statements about an abelian scheme "derive commutativity from this instance rather than take `[IsCommMonObj A.toOver]` as an explicit hypothesis" and gives `isCommMonObj_baseChange`, `commGrpMk_baseChange_toOver`, `endBaseChange` and `endBaseChange_apply_asHom_hom_hom_hom` as examples. In the pinned `TauCeti/AlgebraicGeometry/AbelianScheme/BaseChange.lean` all four take `[IsCommMonObj A.toOver]` as an instance argument. Saying that these declarations take commutativity as an instance argument, which A1.2(2) discharges once it is an instance, would make the sentence true. This belongs in a separate pull request.

## N01 — A6.39's needs line omits what the route and the second Check use

The route uses that the locus where two maps into an unramified separated scheme agree is open and closed (Mathlib `AlgebraicGeometry.isOpenImmersion_diagonal`, `AlgebraicGeometry.IsSeparated.isClosedImmersion_diagonal`) and that a finite étale map to a connected base is surjective (Mathlib `AlgebraicGeometry.UniversallyOpen.of_flat`, with closedness of finite maps); the second Check forms a quotient by A3.3. The needs line lists only "A3.2, A3.4, A6.25". Adding "A3.3 (Check only)" and the Mathlib names would match how A6.25 lists its library inputs.

## Previous review

The previous AI report read this folder at `2af33df`; the folder has not changed since. It had no finding. Its C01 (the description set no order between this A6.39 and the different A6.39 of #5133) is repaired: the description's notes for review now say that #5133 also adds an AbelianSchemesAndArithmeticModuli §A6.39 on another subject and that whichever merges second renumbers its addition and its citations. Its C02 is not repaired (C01 above); its C03 and C04 concern untouched text and are carried as C02 and C03; its N01 is carried as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A6.39 main claim: cokernel of `Hom_S(A,B) → Hom(A_s̄,B_s̄)` has no `n`-torsion | Legendre family over `ℚ[λ,1/(λ(λ−1))]`, `s̄` at `λ=−1`, `n=2` | `End_S = ℤ`, `End_s̄ = ℤ[i]`; `2φ ∈ ℤ ⇒ φ ∈ ℤ`; cokernel `ℤ[i]/ℤ ≅ ℤ` | holds | none |
| A6.39, degenerate cases | `g = 0` (`A = B = S`); `n = 1`; `B = 0` | both Hom groups `0`; `n = 1`: `χ = ψ`; cokernel `0` | holds | none |
| A6.39 route: agreement locus open and closed | `ψ|A[n]`, `0 : A[n] → B[n]`, `B[n]` finite étale | locus is pullback of the diagonal of `B[n]/S`: open immersion (unramified) and closed immersion (separated) | holds; both instances at the pin | N01 |
| A6.39 route: components meet the fibre | component `C` of `A[n]`, `S` connected locally Noetherian | `C` open and closed, finite étale over `S`; image open and closed, `= S`; point over `s` lifts to `A_s̄[n]`, where locus is everything | holds | none |
| A6.39 route: last step | `ψ = nχ` (A3.4), `ψ_s̄ = nφ` | `n(φ − χ_s̄) = nφ − ψ_s̄ = 0`; `Hom(A_s̄,B_s̄)` torsion-free ⇒ `φ = χ_s̄`; `χ` unique likewise | holds | none |
| A6.39, characteristic-zero sentence | `S` over `ℚ`; `S` over `𝔽_p` | over `ℚ` every `n ≥ 1` invertible ⇒ torsion-free; over `𝔽_p` only prime-to-`p` torsion excluded, as stated | holds | none |
| A6.39, normal-base sentence | connected locally Noetherian normal `S` | `S` integral; A6.25(2) reaches dense opens only; generic point needs spreading out | true; step implicit | C01 |
| Check 1 (Legendre) | `λ = −1` | `x(x−1)(x+1) = x³ − x`, `j = 1728`, `End = ℤ[i]`; `j(λ)` nonconstant ⇒ `End_S = ℤ` | true; tests non-surjectivity | none |
| Check 2 (`n = p` not invertible) | supersingular `E/R`, `C` cyclic of order `p²` | closure has order `p²`; only such subgroup of `E_s̄` is `ker F² = E_s̄[p]`; `ψ_s̄ = u∘[p]`; `C ⊉ E[p] ≅ (ℤ/p)²` | true; cokernel has `p`-torsion | none |
| Downstream consumers line 3616–3617 | consumer at this head | §8.2 route and needs cite A6.39 (lines 1001, 1003); Layer 8 Dependencies cite A6.25, A6.39 (line 1085); contract line 1137 | true; names only the user and the sections used | none |
| Seeded: "Finite étale morphisms over normal bases" (A6.25) | Stacks tags 0BQI, 0BN6 | Lemma 10.7 of the chapter (58.10.7): irreducible geometrically unibranch, nonempty open ⇒ `π₁(U) ↠ π₁(X)`; Lemma 4.1 (58.4.1): surjective ⇔ fully faithful | locators and hypotheses agree | none |
| A3.4 (cited by A6.39) | statement at line 1061 | `f = [n]∘h`, unique `h`, iff `f` kills `A[n]`; Hom torsion-free; any `n ≠ 0` | covers both uses | none |
| A3.2(1) (cited by A6.39) | statement at line 1006 | `A[n]` finite étale where `n` invertible; formation commutes with base change | covers the use | none |
| Id A6.39 | README on `main`; #5133 head | `main`: last unit A6.38, no A6.39; #5133 adds "Powers of the Hodge line" as A6.39 | numbered by the rule; collision stated in the description | none |
| A1.2 commutativity sentence (untouched) | four declarations at the pin | each takes `[IsCommMonObj A.toOver]` | sentence false | C03 |
| A1.7 kernel name (untouched) | `GroupScheme/Kernel.lean` at the pin | `isPullback_kernel`, `_hom`, `_left` present; `_scheme` absent | name missing | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A6.39 | A3.2 (this roadmap) | yes, line 1006 | yes: `A[n]` finite étale for invertible `n`, base change | internal |
| A6.39 | A3.4 (this roadmap) | yes, line 1061 | yes: divisibility criterion with unique quotient; Hom torsion-free | internal |
| A6.39 | A6.25(1), (2) (this roadmap) | yes, line 3067 | (1) yes; (2) gives dense opens, the generic point needs spreading out | C01 |
| Downstream consumers, line 3616 | FaltingsFinitenessAndIsogenyTheoremsPartII §8.2 (a consumer) | yes, lines 997–1003, 1085, 1137 at this head | yes: it cites A6.39 and A6.25 | consumer, not supplier |

Downstream use: FaltingsFinitenessAndIsogenyTheoremsPartII §8.2, integral equality `End_K̄(A) = End_F̄(A₀)`, 3 clauses: torsion-free specialization cokernel over a characteristic-zero model → A6.39; `End_S(A) = End_K(A)` on the normal model → A6.25(2) with spreading out (C01); equality of ranks after `⊗ ℤ_ℓ₀` → the consumer's §8.1.

- Source locators checked against the text: 2 (Stacks, Lemma 58.10.7, tag 0BQI; Lemma 58.4.1, tag 0BN6, both in A6.25); the change adds none.
- Library declarations opened at the pin: Mathlib `isOpenImmersion_diagonal` (`AlgebraicGeometry/Morphisms/FormallyUnramified.lean`), `IsSeparated.isClosedImmersion_diagonal` (`Morphisms/Separated.lean`), `UniversallyOpen.of_flat` (`Morphisms/UniversallyOpen.lean`); Tau Ceti `AbelianScheme/BaseChange.lean` (4), `GroupScheme/Kernel.lean` (3).
- Cross-roadmap citations resolved: FaltingsFinitenessAndIsogenyTheoremsPartII lines 1001, 1003, 1085, 1137 at this head.
- Record: 7 layers at the merge base, all kept; 33 lines added, none removed; no Lean declaration changed.
- Dependency check: `depcheck: 30 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 21 warnings, all `declaration uses sorry`; no error; no `set_option`.
- Duplication: saturation of Hom under specialization is stated nowhere else on `main`, at the open heads or at the pins; the README's other saturation statement (A6.7) is the Tate-module one.
- Pull request text: the description lists §A6.39 among the new supplier sections, describes it ("no `n`-torsion in the cokernel, `n` invertible") and names the collision with #5133; nothing the head contradicts.

Overlap check: read PELModuli, JacobianChallengePartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory; none states specialization of Hom or its saturation; nothing shared. Of the other open pull requests that touch this pull request's files, only #5133 changes this README; it drops no id cited here and adds a different A6.39, which the description states.

Source independence: changed passages only; A6.39 and the consumer line cite no source, so no source text stands beside them (0 passages, 0 sources); the route is the standard agreement-locus and components argument in the roadmap's own words. No layer added, removed or reordered, so the arrangement was not compared. Largest share of the README's source mentions: Milne, *Abelian varieties* (41 by a count of names, Faltings–Chai 37); none added.

Research link: A6.39 is the integrality step of endomorphism-preserving specialization (Noot 1995, Proposition 1.3 and Corollary 1.5, as FaltingsFinitenessAndIsogenyTheoremsPartII §8.2 cites them), used to pass Faltings's Tate and isogeny theorems from number fields to finitely generated fields. Rests on the consumer README's §8.2 and this README's Downstream consumers.

## Not verifiable

- The other fourteen seeded-sample targets lie in text the change neither touches nor affects; a review of the change does not re-read them.

Automatic checks set aside as false positives: the check that every backticked name presented as this roadmap's own is declared in `Suggested.lean` flagged `isCommMonObj_baseChange` in A1.2, but the sentence names it as a Tau Ceti declaration, with its namespace and file.

## Source issues

- none

## For the human reviewers

- none
