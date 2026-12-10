# Review of AbelianSchemesAndArithmeticModuli (pull request #4811 at 2af33df)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 33 changed lines since `5255483`. The change adds the supplier section A6.39 (saturation of Hom under specialization) at the end of Layer A6, and one line under Downstream consumers naming FaltingsFinitenessAndIsogenyTheoremsPartII. I checked the statement, its proof route step by step, both Checks (with computed values), the consumer's use at this head, the numbering, the record of the README at the merge base, the build and the dependency direction. A6.39 is correct as stated, and its second Check correctly shows that the hypothesis that `n` is invertible is needed. No finding. Four small corrections (two of them about untouched text, for a separate pull request) and one format note, none blocking; nothing is left for a human to decide.

## C01 — Pull request #5133 adds a different A6.39 to this README, and the description sets no order between the two

This pull request makes A6.39 "Saturation of Hom under specialization" (line 3501). Pull request #5133 makes A6.39 "Powers of the Hodge line and their sections" (line 3664 at its head). The two heads conflict in this README, so whichever merges second must renumber its section and every citation of it. On this side those citations are FaltingsFinitenessAndIsogenyTheoremsPartII lines 1001, 1003, 1085 and 1137 and the Downstream consumers line 3617 here. A sentence in the description saying which of the two merges first would settle it.

## C02 — A6.25(2) is stated for dense opens, so the generic-fibre sentence of A6.39 also needs spreading out

In A6.39 (line 3510), "if `S` is moreover normal, A6.25(2) identifies `Hom_S(A, B)` with the Hom of the generic fibres" is true. But A6.25(2) (lines 3095–3096) gives the bijection only with `Hom_U` for each dense open `U`. Passing to the generic point also needs a homomorphism of generic fibres to spread over some dense open, the finite-presentation argument that A1.8's route already uses (line 547), together with the fact that a connected, locally Noetherian, normal `S` is integral. FaltingsFinitenessAndIsogenyTheoremsPartII §8.2 relies on exactly this identification (its line 1137 restates it). Adding "after spreading a homomorphism of generic fibres over a dense open, as in A1.8" would make the step visible.

## C03 — Untouched text: A1.7 (line 495) and the Tau Ceti supplier contract (line 3887) name `TauCeti.GroupScheme.isPullback_kernel_scheme`, which the pinned Tau Ceti does not declare

The pinned `TauCeti/AlgebraicGeometry/GroupScheme/Kernel.lean` declares `isPullback_kernel`, `isPullback_kernel_hom` and `isPullback_kernel_left` in that namespace. The statement on underlying schemes is `isPullback_kernel_left`. Writing that name is the whole repair, in a separate pull request.

## C04 — Untouched text: A1.2 (lines 333–338) says four Tau Ceti base-change declarations do not take `[IsCommMonObj A.toOver]` as a hypothesis, but each of them does

The sentence says statements about an abelian scheme "derive commutativity from this instance rather than take `[IsCommMonObj A.toOver]` as an explicit hypothesis", and gives `isCommMonObj_baseChange`, `commGrpMk_baseChange_toOver`, `endBaseChange` and `endBaseChange_apply_asHom_hom_hom_hom` as examples. In `TauCeti/AlgebraicGeometry/AbelianScheme/BaseChange.lean`, at the pin and at the linked commit `0c703d5`, all four take `[IsCommMonObj A.toOver]` as an instance argument. The pinned Tau Ceti registers no commutativity instance for abelian schemes. Saying that these declarations take commutativity as an instance argument, which A1.2(2) will discharge once it is an instance, would make the sentence true. This belongs in a separate pull request.

## N01 — A6.39's needs line omits what the route and the second Check use

The route uses the fact that the equaliser of two maps into an unramified separated scheme is open and closed (Mathlib `AlgebraicGeometry.isOpenImmersion_diagonal` and `IsSeparated.isClosedImmersion_diagonal`). It also uses the fact that a finite étale map to a connected base is surjective (Mathlib `UniversallyOpen.of_flat`, plus closedness of finite maps). The second Check forms a quotient by A3.3. The needs line lists only "A3.2, A3.4, A6.25". Adding "A3.3 (Check only)" and the Mathlib names would match how A6.25 lists its library inputs.

## Previous review

The previous AI report on this folder reviewed another pull request's head (#5133). It had no finding. Its C01 (`isPullback_kernel_scheme`) holds at this head in untouched text and is carried as C03 above. Its C02 (Lean headlines on a local copy of the abelian-scheme carrier) concerns `Suggested.lean`, which this change does not touch. Its N01 and N02 concern A1.9 and a different A6.39 that only #5133 adds.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A6.39 main claim: no `n`-torsion in the cokernel of `Hom_S(A,B) → Hom(A_s̄,B_s̄)` | Legendre family over `ℚ[λ,1/(λ(λ−1))]`, `s̄` at `λ=−1`, `n=2` | `End_S = ℤ`, `End_s̄ = ℤ[i]`; `2φ ∈ ℤ ⇒ φ ∈ ℤ`; cokernel `ℤ[i]/ℤ ≅ ℤ` | holds | none |
| A6.39, degenerate cases | `A = B = S` (`g = 0`); `n = 1`; `B = 0` | Hom `0 → 0`; `n = 1` claim trivial; cokernel `0` | holds | none |
| A6.39, route: equaliser open and closed | `ψ|A[n]` and `0` into `B[n]` finite étale | equaliser is pullback of the diagonal: open (unramified, `isOpenImmersion_diagonal`), closed (separated) | holds; inputs at the pin | N01 |
| A6.39, route: components surject | component `C` of `A[n]`, `S` connected | `C` open (locally Noetherian); finite étale ⇒ image open (`UniversallyOpen.of_flat`) and closed ⇒ `= S` | holds | none |
| A6.39, route: last step | `ψ = nχ` (A3.4), `ψ_s̄ = nφ` | `n(φ − χ_s̄) = nφ − ψ_s̄ = 0`; torsion-free `Hom` ⇒ `φ = χ_s̄` | holds; `χ` unique by A3.4 | none |
| A6.39, characteristic-zero corollary | `S` over `ℚ` versus over `𝔽_p` | over `ℚ` all `n ≥ 1` invertible ⇒ torsion-free; over `𝔽_p` only prime-to-`p` torsion excluded | as stated | none |
| A6.39, normal-base sentence | connected locally Noetherian normal `S` | integral (normal with locally finitely many components); A6.25(2) for dense `U`; generic point needs spreading | true; step implicit | C02 |
| Check 1 (Legendre) | `λ = −1` | `x(x−1)(x+1) = x³ − x`; `j(−1) = 256·27/4 = 1728`; `j(λ)` nonconstant ⇒ generic geometric `End = ℤ` | true, tests non-surjectivity | none |
| Check 2 (`n` not invertible) | supersingular `E/R`, `C` cyclic of order `p²` | closure has order `p²`, special fibre `= E_s̄[p] = ker F²`; `ψ_s̄ = u∘[p]`; `C ⊉ E[p](K̄) ≅ (ℤ/p)²` | true; cokernel has `p`-torsion | none |
| Downstream line 3616–3617 | consumer at this head | §8.2 needs cite A6.39 (line 1003); Layer 8 deps cite A6.25, A6.39 (line 1085); contract line 1137 matches | true | none |
| Consumer's former gap contract on main | main line 1137 | asked for: char-0 connected normal base, torsion-free cokernel, compatible with torsion; A6.39 gives this and more | covered | none |
| Seeded: "Finite étale morphisms over normal bases" (A6.25) | Stacks 0BQI, 0BN6 | 58.10.7: irreducible geometrically unibranch, nonempty open ⇒ `π₁(U) ↠ π₁(X)`; 58.4.1: surjective ⇔ fully faithful | locators and hypotheses agree | none |
| `torsionDivisibility` (A3.4 headline, used by A6.39) | Lean signature | `n ≠ 0`; kills `n`-torsion on `T`-points ⇔ `∃! h, h ≫ [n] = f` | covers both uses in A6.39 | none |
| `homRestriction_bijective` (A6.25(2) headline) | Lean signature | locally Noetherian, domain and integrally closed stalks, dense open immersion | agrees with A6.39's normal remark | none |
| Id A6.39 | README on main and open heads | main: last unit A6.38, no A6.39 mention; #5133 adds a different A6.39 | numbered by the rule; collision | C01 |
| A1.2 commutativity sentence (untouched) | four declarations at pin `f98bd9c` and at `0c703d5` | each takes `[IsCommMonObj A.toOver]`; no abelian-scheme instance in Tau Ceti | sentence false | C04 |
| A1.7 kernel name (untouched) | `GroupScheme/Kernel.lean` at the pin | `isPullback_kernel`, `_hom`, `_left` present; `_scheme` absent | name missing | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A6.39 | A3.2 (this roadmap) | yes, line 1006 | yes: `A[n]` finite étale for `n` invertible, base change (1) | internal |
| A6.39 | A3.4 (this roadmap) | yes, line 1061 | yes: `f = [n]∘h` iff `f` kills `A[n]`, unique `h`; `Hom` torsion-free | internal |
| A6.39 | A6.25(1), (2) (this roadmap) | yes, line 3067 | yes for (1); (2) gives dense opens, generic point needs spreading | C02 |
| Downstream line 3616 | FaltingsFinitenessAndIsogenyTheoremsPartII §8.2 (consumer) | yes, at this head lines 997–1003, 1085 | yes: cites A6.39 and A6.25 | consumer, not supplier |

Downstream use: FaltingsFinitenessAndIsogenyTheoremsPartII §8.2, integral equality `End_K̄(A) = End_F̄(A₀)`, 3 clauses: torsion-free specialization cokernel over a characteristic-zero model → A6.39; `End_S(A) = End_K(A)` on the normal model → A6.25(2) with spreading (C02); equality of ranks after `⊗ ℤ_ℓ₀` → consumer §8.1.

- Source locators checked against the text: 2 (Stacks Lemma 58.10.7, tag 0BQI; Lemma 58.4.1, tag 0BN6, in A6.25); the change adds none.
- Library declarations opened at the pin: Mathlib `isOpenImmersion_diagonal` (`AlgebraicGeometry/Morphisms/FormallyUnramified.lean`), `IsSeparated.isClosedImmersion_diagonal` (`Morphisms/Separated.lean`), `UniversallyOpen.of_flat` (`Morphisms/UniversallyOpen.lean`); Tau Ceti `AbelianScheme/BaseChange.lean` (4), `GroupScheme/Kernel.lean` (3).
- Cross-roadmap citations resolved: FaltingsFinitenessAndIsogenyTheoremsPartII lines 1001, 1003, 1085, 1137 at this head, and its gap contract at line 1137 on main.
- Record: 7 layers at the merge base, all kept; 33 lines added, 0 removed; no Lean declaration changed.
- Dependency check: `depcheck: 33 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 21 warnings, all `declaration uses sorry`; no error, no `set_option`.
- Duplication: the object (specialization saturation of Hom) is stated nowhere else on main, at the open heads or at the pins. The README's other "saturation" (A6.7) is the Tate-module one.

Overlap check: read PELModuli, JacobianChallengePartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory; none states specialization of Hom or its saturation; nothing shared. The nine other open pull requests that change this README drop no id it cites; #5133 adds a different A6.39 (C01).

Source independence: changed passages only; A6.39 and the consumer line cite no source, so there was no source text to put beside them; the route is the standard equaliser-and-components argument in the roadmap's own wording. No layer added, removed or reordered, so the arrangement was not compared. Largest share of the README's source mentions: Milne, *Abelian varieties* (41 by a name count, against Faltings–Chai 37); none added.

Research link: A6.39 is the integrality step of endomorphism-preserving specialization (Noot 1995, Proposition 1.3 and Corollary 1.5, as FaltingsFinitenessAndIsogenyTheoremsPartII §8.2 cites them), used to extend Faltings's Tate and isogeny theorems from number fields to finitely generated fields. Rests on the consumer README's §8.2 and this README's Downstream consumers.

## Not verifiable

- The other fourteen seeded-sample targets lie in text that the change neither touches nor affects, so a review of the change does not re-read them.

Automatic checks set aside as false positives: the check that every backticked name presented as this roadmap's own is declared in `Suggested.lean` flagged `isCommMonObj_baseChange` in A1.2, but the sentence names it as a Tau Ceti declaration, with its namespace and file.

## Source issues

- none

## For the human reviewers

- none
