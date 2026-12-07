# Review of HodgeClassesForJacquetLanglands (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `ffd6ddd`. The change replaces five citations of PadicPeriodRings §1.4 by §§1.7–1.9; I read the three new sections at this head against the old §1.4 and against §9.3, the only statement that uses them, and the citation is right: Tate's calculation of `H¹(G_K, ℂ_p)` is stated in §1.9 for finite `K/ℚ_p`, which is the generality §9.3 needs. No finding; one format note and one question for the author, neither blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — the statement consumed is in PadicPeriodRings §1.9 alone

The five citations (§9.3 proof route and *Needs:*, Layer 9 Dependencies, the scope paragraph, the supplier contract) give §§1.7–1.9 for "`H¹(G_K, ℂ_p)` is spanned by `log χ`". That statement is the first paragraph of §1.9; §§1.7 and 1.8 are its proof inputs (finite-cochain approximation and the convergent primitive on `H = Gal(K̄/K(μ_{p^∞}))`) and are already on §1.9's own *Needs:* line. The range is correct as the image of the old §1.4; citing §1.9 would be the narrower dependency, if the author prefers it.

## Questions for the author

- The description names the sectioning and citation pull requests #4628 and #4629 as overlapping consumer files and says their changes are not included, without an order. Do either of them rewrite the same five PadicPeriodRings citations in this README (lines 2227, 2237, 2289, 2702, 3104)? If so, which is rebased on which? I could not check: their heads were not among the files I had, and the computed overlap lists conflicts only in other roadmaps' files.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / source side | Result |
| --- | --- | --- | --- | --- |
| §9.3, `v ∣ ℓ`: extension by `c` is de Rham iff `c` unramified | `c = log χ`, `K = ℚ_ℓ`, `ℓ` odd; `c` unramified, `Frob ↦ 1`; dimension count for general `K` | `log χ` not de Rham; `Frob ↦ 1` crystalline; `H¹_g = Hom(K^×/𝒪_K^×, ℚ_ℓ)` | `log χ(I) = ℓℤ_ℓ ≠ 0`, class nonzero in `H¹(G_K, ℂ_ℓ)` by §1.9; `(Frob − 1)x = 1` solvable in `W(𝔽̄_ℓ)[1/ℓ]`; `dim Hom(K^×, ℚ_ℓ) = n + 1`, unramified part `1`, `dim_{ℚ_ℓ} K·log χ = n` | agrees |
| §9.3, `v ∤ ℓ`: every continuous `c` unramified | residue characteristic `p ≠ ℓ` | `𝒪_v^×` has no nonzero continuous map to `ℚ_ℓ` | `𝒪_v^×` = finite group × pro-`p` group; a compact subgroup of `ℚ_ℓ` that is a pro-`p` or finite image is `0` | agrees |
| Citation PadicPeriodRings §§1.7–1.9 for "`H¹(G_K, ℂ_p)` spanned by `log χ`" | head against merge base | old §1.4 held three items: finite-cochain control, cocycle limit, Tate's calculation | head §1.7, §1.8, §1.9 hold the same three, in that order; §1.9 states `H¹(G_K, ℂ_p(i))` one-dimensional over `K` on `log χ` for `i = 0`, `0` otherwise, `K/ℚ_p` finite | agrees; N01 |
| §9.3 generality against the supplier | `K` finite over `ℚ_ℓ` | finite `K/ℚ_ℓ` | Layer 1 of PadicPeriodRings: finite `K/ℚ_p` inside `PadicAlgCl p`, norm topology on `ℂ_p`, continuous cochains | same generality |
| Previous R01 (projective groups undefined) | `n = 4`, `m = 3` | README lines 697–699: `PGU_E(U) = GU_E(U)/Res_{E/F}𝔾_m`, `PGU_B(X)° = GU_B(X)°/𝔾_m`; Check at line 739 | `17 − 2 = 15 = 16 − 1` | repaired |

- Source locators checked against the text: 1 (the seeded-sample target falling in changed text, §9.3): IP23, Remark 11.10, p. 90 (IP23 lines 4133–4148): the local identities `H¹_f = H¹ = Hom(k_v^×/𝔬_v^×, ℚ_ℓ)` for `v ∤ ℓ` and `H¹_g = Hom(k_v^×/𝔬_v^×, ℚ_ℓ)` for `v ∣ ℓ` are there, on the printed page 90. The other fourteen sampled targets lie in untouched, unaffected text and were not reread.
- Library declarations opened: none; the diff changes no Lean and no library citation.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §§1.7, 1.8, 1.9 (and the merge-base §1.4); PadicHodgeTheory §§3.1, 3.3, 3.6, 4.4, 7.2; SelmerIwasawaCohomology §§2.7, 4.9; AnabelianGeometryAndNonabelianChabauty §4.6 (defines `H¹_g` as the kernel to `B_dR`). All exist with the subject cited; the pull request changes no heading of the last three. No other citation of PadicPeriodRings remains in the README (five occurrences plus one subsection heading, all read).
- Record: 11 layers at the merge base, 11 at the head, no heading or Lean declaration removed, added or retitled.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 51 roadmaps, 250 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings (lines 76, 87, 101) and nothing else. `Suggested.lean` is unchanged from `main`, so the one-tactic probe and the `#check` comparison of signatures were not rerun; the worker's elaborated signatures show no lost binder.
- Pull request text: the title and description concern PadicPeriodRings; the sentence that the reorganisation "updates the affected citations across the roadmaps" covers this folder's change, and nothing in the description is contradicted by this folder at the head. Files changed outside the folder all lie in the roadmap folders the pull request owns.
- Unresolved-name leads (eight backticked names): `IsExteriorStar.map_similitude` is declared in `Suggested.lean`; the seven `TauCeti.Shimura.*` and related names are the proposed names of ShimuraVarieties §§1.3, 4.2, 4.3, 4.9, 6.7, 8.5, 8.6, cited as such in untouched text.

Overlap check: read MetaplecticAutomorphicForms, ExceptionalThetaCorrespondencesForG2, AutomorphicLFunctionsAndLocalFactorsPartII (the closest-roadmap lists are unchanged from the previous review and the list by results is empty) and PadicPeriodRings at this head; nothing shared by the changed passages: Tate's calculation is owned by PadicPeriodRings §1.9 and cited, not restated. Ownership against the heads of #4628 and #4629 was not checked (their files were not provided).

Source independence: changed passages only; 1 passage compared with 1 source (§9.3 with IP23 lines 4133–4148), none shared; largest share IP23, about 120 of the README's locators; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: the roadmap builds toward Ichino–Prasanna (2023), Hodge classes and the Jacquet–Langlands correspondence, whose main theorem produces a Hodge class realising the correspondence on products of quaternionic Shimura varieties; §9.3 is the local step of its Remark 11.10. Rests on the README's summary and IP23.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
