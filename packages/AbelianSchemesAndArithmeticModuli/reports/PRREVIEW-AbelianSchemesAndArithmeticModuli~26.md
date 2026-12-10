# Review of AbelianSchemesAndArithmeticModuli (pull request #4811 at 560cf8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 40 changed lines since `8d192db`. The change adds the supplier section A6.40 (saturation of Hom under specialization) at the end of Layer A6, one Downstream consumers line naming FaltingsFinitenessAndIsogenyTheoremsPartII, and rewords one sentence of A1.2 about the commutativity instance. I recomputed the statement of A6.40, each step of its proof route and both Checks, compared the A1.2 sentence with the four Tau Ceti declarations it names at the pin, and checked the consumer's citations at this head, the numbering, the record of the README at the merge base, the build and the dependency direction. No finding; two format notes, neither blocking; nothing is left for a human to decide.

## N01 — The needs line of A6.40 omits what its route and its second Check use

The route uses that the locus where two maps into an unramified separated `S`-scheme agree is open and closed, and that a finite étale map to a connected base is surjective; the normal-base sentence points to A1.8 for spreading out; the second Check forms a quotient by A3.3. The needs line (line 3765) lists "A3.2, A3.4, A6.25". Adding "A1.8 (the spreading step), A3.3 (Check only)" and the Mathlib facts on diagonals of unramified and separated morphisms would match how A6.25 lists its library inputs.

## N02 — In A6.40, "it is integral" can be read of the cokernel

In the sentence "so the cokernel is torsion-free; if `S` is moreover normal, it is integral" (lines 3757–3758), "it" is meant for `S`, but the nearest noun is the cokernel. Writing "`S` is integral" removes the doubt.

## Previous review

The previous AI report read this folder at `07b791c` and had no finding. Its C01 (the generic-fibre sentence needed spreading out) is repaired: the section now reads "if `S` is moreover normal, it is integral, and A6.25(2) identifies `Hom_S(A, B)` with the Hom of the generic fibres, after spreading a homomorphism of generic fibres over a dense open by finite presentation, as in A1.8". Its C02 (a kernel declaration name the pin lacks) no longer applies: A1.7 and the Tau Ceti contract name `TauCeti.GroupScheme.isPullback_kernel_left`, which the pin declares. Its C03 (the A1.2 sentence on `[IsCommMonObj A.toOver]`) is repaired: the sentence now says the declarations "take commutativity as the instance argument `[IsCommMonObj A.toOver]`, which this instance discharges", which is what the pinned file shows. Its N01 is not repaired and is carried as N01. The section itself is now A6.40, since `main` has gained a different A6.39; the consumer and the description cite A6.40.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A6.40 main claim: cokernel of `Hom_S(A,B) → Hom(A_s̄,B_s̄)` has no `n`-torsion | Legendre family over `ℚ[λ,1/(λ(λ−1))]`, `s̄` at `λ=−1`, `n=2` | `End_S = ℤ`, `End_s̄ = ℤ[i]`; `2φ ∈ ℤ ⇒ φ ∈ ℤ`; cokernel `ℤ[i]/ℤ ≅ ℤ` | holds | none |
| A6.40, degenerate cases | relative dimension 0; `n = 1`; `B = 0` | both Hom groups `0`; `n = 1` gives `χ = ψ`; cokernel `0` | holds | none |
| A6.40 route: agreement locus open and closed | `ψ|A[n]` and `0` into `B[n]`, finite étale | locus is the pullback of the diagonal of `B[n]/S`: open immersion (unramified), closed immersion (separated) | holds | N01 |
| A6.40 route: each component meets the fibre | component `C` of `A[n]`, `S` connected locally Noetherian | `C` open and closed, finite étale over `S`; image open and closed, so `S`; its points over `s` lift to `A_s̄[n]`, inside the locus | holds | none |
| A6.40 route: last step | `ψ = nχ` (A3.4), `ψ_s̄ = nφ` | `n(φ − χ_s̄) = 0`; Hom torsion-free gives `φ = χ_s̄` and uniqueness of `χ` | holds | none |
| A6.40, characteristic-zero sentence | `S` over `ℚ`; `S` over `𝔽_p` | over `ℚ` every `n ≥ 1` invertible, torsion-free; over `𝔽_p` only prime-to-`p` torsion excluded, as stated | holds | none |
| A6.40, normal-base sentence | connected, locally Noetherian, normal `S` | local rings domains and `S` connected, so `S` integral; A6.25(2) gives dense opens; spreading reaches the generic fibre | holds; step now stated | N02 |
| Check 1 (Legendre) | `λ = −1` | `x(x−1)(x+1) = x³ − x`, `j = 1728`, `End = ℤ[i]`; `j(λ)` transcendental, so `End_S = ℤ` | true; shows non-surjectivity | none |
| Check 2 (`n = p` not invertible) | supersingular `E/R`, `C` cyclic of order `p²` | closure of order `p²`; only such subgroup of `E_s̄` is `ker F² = E_s̄[p]`; `ψ_s̄ = u∘[p]`; `C ⊉ E[p]` | true; cokernel has `p`-torsion | none |
| A1.2 commutativity sentence (changed) | four declarations of `AbelianScheme/BaseChange.lean` at the pin | instance `isCommMonObj_baseChange`, `commGrpMk_baseChange_toOver`, `endBaseChange`, `endBaseChange_apply_asHom_hom_hom_hom`: each takes `[IsCommMonObj A.toOver]` | sentence true | none |
| Downstream consumers line (lines 3866–3867) | consumer at this head | §8.2 route and needs cite A6.40; Layer 8 Dependencies cite A6.25, A6.40; its contract restates A6.40 with the same hypotheses | true; names only the user and the sections | none |
| Seeded: "Finite étale morphisms over normal bases" (A6.25, cited by A6.40) | Stacks tags 0BQI, 0BN6 | Lemma 58.10.7: irreducible geometrically unibranch, nonempty open, `π₁(U) ↠ π₁(X)`; Lemma 58.4.1: surjective iff fully faithful | locators and hypotheses agree | none |
| A3.4 (cited by A6.40) | statement at line 1222 | `f = [n]∘h` with unique `h` iff `f` kills `A[n]`; Hom torsion-free; any `n ≠ 0` | covers both uses | none |
| A3.2(1) (cited by A6.40) | statement at line 1167 | `A[n]` finite étale where `n` invertible; formation commutes with base change | covers the use | none |
| A6.25(1) (cited by A6.40) | statement at line 3254 | for connected locally Noetherian `S`, Hom embeds into Hom of a geometric fibre | same hypotheses as A6.40 | none |
| Id A6.40 | README on `main` | last unit of Layer A6 on `main` is A6.39 (powers of the Hodge line); no A6.40 | next free id, placed after A6.39 before Examples | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A6.40 | A3.2, A3.4, A6.25 (this roadmap) | yes, lines 1167, 1222, 3229 | yes, as in the rows above | internal |
| A1.2 (changed sentence) | SchemeAndStackFoundations §4.1 | yes, heading "4.1 Thickenings, formally smooth and étale morphisms, the lifting criterion, torsors of lifts" on `main` | yes: formal smoothness; the changed sentence does not use it | untouched needs line |
| Downstream consumers | FaltingsFinitenessAndIsogenyTheoremsPartII §8.2 (a consumer) | yes, at this head | yes: it cites A6.40 and A6.25 | consumer, not supplier |

Downstream use: FaltingsFinitenessAndIsogenyTheoremsPartII §8.2, integral equality `End_K̄(A) = End_F̄(A₀)`, 3 clauses: torsion-free specialization cokernel over a characteristic-zero model → A6.40; `End_S(A) = End_K(A)` on the normal model → A6.25(2) with the spreading step A6.40 names; equality of ranks after `⊗ ℤ_ℓ₀` → the consumer's §8.1.

- Source locators checked against the text: 2 (Stacks, Lemma 58.10.7, tag 0BQI; Lemma 58.4.1, tag 0BN6, both in A6.25); the change adds none.
- Library declarations opened at the pin: Tau Ceti `AlgebraicGeometry/AbelianScheme/BaseChange.lean` (4 declarations), `AlgebraicGeometry/GroupScheme/Kernel.lean` (`isPullback_kernel`, `isPullback_kernel_hom`, `isPullback_kernel_left`).
- Cross-roadmap citations resolved: 4 in FaltingsFinitenessAndIsogenyTheoremsPartII at this head (§8.2 route and needs, Layer 8 Dependencies, supplier contract); SchemeAndStackFoundations §4.1 on `main`.
- Record: 7 layers at the merge base, all kept with their titles; 37 lines added; the 3 removed lines are the reworded A1.2 sentence; no heading removed; no Lean declaration changed.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 21 warnings, all `declaration uses sorry`; no `set_option`. The file is unchanged by the pull request, so the one-tactic probe and the `#check` comparison were not rerun.
- Duplication: saturation of Hom under specialization is stated in no other roadmap on `main` nor at the open heads listed for this review (searched by object: cokernel of specialization of Hom, torsion); the only other mention is the consumer's.
- Pull request text: the description says the saturation of Hom under specialization "becomes AbelianSchemesAndArithmeticModuli §A6.40 (no `n`-torsion in the cokernel, `n` invertible)" and describes the A1.2 rewording; the head agrees with both.

Overlap check: read PELModuli, JacobianChallengePartII, FaltingsFinitenessAndIsogenyTheorems; none states specialization of Hom or its saturation; nothing shared. The other open pull requests that conflict with this one do so in other folders, not in this README; no id cited here is dropped and none is added twice in this folder.

Source independence: changed passages only; A6.40, the consumer line and the A1.2 sentence cite no source; the 2 Stacks passages behind the cited A6.25 were compared with 1 source, none shared. No layer added, removed or reordered, so the arrangement was not compared. Largest share of the README's source mentions: Milne, *Abelian varieties* (41 by a count of the name; Faltings–Chai 37); none added.

Research link: A6.40 is the integrality step of endomorphism-preserving specialization (Noot 1995, Proposition 1.3 and Corollary 1.5, as FaltingsFinitenessAndIsogenyTheoremsPartII §8.2 cites them), used to pass Faltings's Tate and isogeny theorems from number fields to finitely generated fields. Rests on the consumer README's §8.2 and this README's Downstream consumers.

## Not verifiable

- The other fourteen seeded-sample targets lie in text the change neither touches nor affects; a review of the change does not re-read them.

## Source issues

- none

## For the human reviewers

- none
