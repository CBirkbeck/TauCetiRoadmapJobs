# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `66d1f26`. The change rewrites 34 citations of AutomorphicGaloisRepresentationsPartII on 21 lines from layer ids to section ids. Every new id exists on `main` with the title the README quotes, and each cited section states what the citing passage uses. No statement, heading, layer or Lean declaration changes, and there is no finding. There are two small corrections, neither blocking: one contract line now attaches a single section id to two titles from different sections, and the four supplier gaps the roadmap already has on `main` stay declared. There are also two format notes. Nothing is left for a human to decide beyond the final approval.

## C01 — The contract line now gives «Temperedness of regular unitary-type cuspidal forms» the id of a different section

A reader who follows the id looks in the wrong section. The entry for AutomorphicGaloisRepresentationsPartII under the supplier contracts (line 726) now reads "§AG2.5.3 «Caraiani’s full away-prime compatibility» and «Temperedness of regular unitary-type cuspidal forms»". Before the change, both titles followed the layer id AG2.5, which covers both sections. Now only §AG2.5.3 is named, but the second title is the supplier's heading `### AG2.5.12`, not part of §AG2.5.3.

Suggested wording: "§AG2.5.3 «Caraiani’s full away-prime compatibility» and §AG2.5.12 «Temperedness of regular unitary-type cuspidal forms»".

## C02 — Four supplier gaps that the roadmap has on `main` stay declared

The README still asks its suppliers for four statements instead of citing sections that state them:

- gap:division-algebra-unitary-base-change, from AutomorphicGaloisRepresentationsPartII Layer AG2.2;
- gap:unitary-discrete-local-comparison, from Layer AG2.7;
- gap:auxiliary-character-finite-avoidance, from EndoscopicTransferAndUnitaryTraceComparison §6.3;
- gap:unitary-torus-igusa-trace, from EndoscopicTransferAndUnitaryTraceComparison §§8.21, 6.25.

All four are on `main` with the same number of occurrences, so this change does not introduce them and they do not block. This change does rewrite the contract of the second gap (line 728) to ask for its two statements "at §AG2.7.15 «Unitary discrete-parameter export»". That section already exists and states less: it keeps the comparison only for a supercuspidal summand whose parameter is given as input.

The repair, here or in a later pull request, is the same as for a new gap. State each gap as a new section at the end of its supplier's layer and cite that section; on `main` the next free ids in AutomorphicGaloisRepresentationsPartII are AG2.7.18 and AG2.2.6. Where a statement is special to this roadmap, state it here instead. The other open pull request that changes this README (#4856) already replaces gap:auxiliary-character-finite-avoidance with EndoscopicTransferAndUnitaryTraceComparison §6.30.

## N01 — A few citations of a single section's object still use the layer id

Line 602 ("the same replacement of AG2.3 in its step 3") and line 728 ("the representation … of AG2.3") mean §AG2.3.14. Line 654 ("implies AG2.7's predicate") means the predicate of §AG2.7.9, and line 609 ("AG2.7's weaker predicate") means that of §AG2.7.5. These are all true, since the layer contains the section. Naming the section ids would match the citations this change rewrote.

## N02 — Untouched text: the locators give line numbers of a text extraction

52 lines of the README cite sources by line numbers of a text extraction, for example "CS17 lines 3950–3966" in the contract for gap:unitary-discrete-local-comparison and "LTXZZ lines 10667–10680" in §11.9. A reader of the published papers cannot resolve these. Each already has its theorem, section or printed page beside it, so the line numbers can simply be dropped in a separate pull request.

## Previous findings

The previous report was written for another pull request on this README (#4856, at `4276caa`). It had no findings. Its remarks, checked against this head:

- C01, on the description of #4856: does not concern this pull request.
- C02, inherited supplier gaps: not repaired. Gap tokens on `main` (13, 8, 5, 5 occurrences) are unchanged here. Written again as C02, which now lists four gaps, because this head does not carry #4856's §6.30 citation.
- N01, extraction line numbers: not repaired. Untouched text, written again as N02.

## Verified sound

| Statement (changed citation) | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.4 *Needs* → §AG2.0.7 «Automorphic specialization of the integral Hecke polynomial» | `n = 2` | supplier: `t_i = q^{i(n−i)/2}e_i(α)` gives `t_1 = q^{1/2}(x_1+x_2)`, `t_2 = x_1x_2`, `P = (X−q^{1/2}x_1)(X−q^{1/2}x_2)`; README Check: `S(T_1)`, `S(T_2)` identical | agrees |
| §8.5(3) → §AG2.7.4 «Dual and character-twist Hecke comparison» | `n = 2`, `q_v = 7`, `ℓ = 11`, roots `{1,2}` | supplier: dual eigenvalues `q^{n−1}/α`; `7·1⁻¹ = 7`, `7·2⁻¹ = 7·6 ≡ 9`; README Check gives `{7, 9}`; `ε̄^{1−n}(Frob_geo) = q^{n−1}` | agrees |
| §8.7 → §AG2.7.8 «Strong local decomposed genericity» | `{3,3}` at `q=7, ℓ=11`; supplier's `(1,3)` over `𝔽_7`, `q=2` | `{3,3}`: ratio 1 fails strong, `7·3 ≡ 10 ≠ 3` passes ACC+; `(1,3)`: ratios 3, 5, neither in `{1,2}` | same predicate as `IsStrongGenericAt` |
| §8.8 and Scope (line 654) → §AG2.7.9 «Infinitely many decomposed generic primes» | `F = ℚ`, trivial rank-2 `r`, `k = 𝔽_3`, `p = 5` | `5 ≡ 2 ≢ 1 (mod 3)`: eigenvalues `{1,1}` pass the ratio-`q` test only; strong form fails | strong ⇒ AG2.7.9's predicate, converse false, as stated |
| §9.4 → §AG2.3.14 «The Caraiani–Scholze discrete normalization» | `n⃗ = (N)`; `n⃗ = (n₁,n₂)` | rank `n₁+n₂ = N`; for `n₂ = 0`: twist `|det|^0(ϖ∘N)^{ε(0)}` trivial, `r = r_1` | states `r = ⊕ r_i⊗ε_i` and split-place polynomials |
| §10.4 → §AG2.3.1, §AG2.5.3 | `n = 1` | supplier normalisation `rec(π_v|det|^{(1−n)/2})` = README's; `n = 1`: `rec(π_v)`, class field theory | agrees |
| §11.5 → §AG2.3.14, §AG2.7.2 «Residual representation of `π`» | `S′ = S∪{p,∞}∪Ram(ϖ)` | AG2.7.2: unramified at good `v ∤ ℓ` with reduced `P_v`; README: off `S′_fin∪{ℓ}`, `S′_fin = S∪{p}∪Ram(ϖ)` | agrees |
| §11.9 → §AG2.7.10 «Genericity transfer and projective qualification» | roots `{1,2}`, `‖w‖ = 7`, `N = 2`, `𝔽_11` | other place: `7·λ⁻¹` gives `{7, 9}`; ratios `7·9⁻¹ ≡ 2`, `9·7⁻¹ ≡ 6` = original `{2, 6}` | invariance under inversion and scalar is stated |
| §11.9 → §AG2.3.14 needs `𝒦` and `ψ` | `F = ℚ(ζ_5)` | `Gal = ℤ/4`, only quadratic subfield `ℚ(√5)` is real: no `𝒦`; supplier assumes "specified imaginary quadratic `𝒦`", `Π⃗ = ψ⊗Π₁⊗Π₂` | does not apply, as stated |
| Scope (line 654) → §AG2.1a.1, §AG2.1b.2 | smallest `n = 3` | supplier: `n ≥ 3` odd, `(1,n−1)` at `τ`, `(0,n)` elsewhere, quasi-split at all finite places; README paraphrase identical | agrees |
| Scope (665), contract (728) → §AG2.7.15 «Unitary discrete-parameter export» | its hypotheses | supplier: Π^S in a supercuspidal alternating Igusa summand, identification "supplied as input" | README description matches |
| Contract (726): §AG2.5.3 and «Temperedness…» (C01) | supplier headings | «Caraiani’s full away-prime compatibility» is §AG2.5.3; «Temperedness…» is §AG2.5.12 | C01 |
| §8.8(a) `infinite_setOf_isCompletelySplitStrongGenericPrime` (unchanged) | `n = 0`, `F = ℚ` | empty charpoly `= 1`; `primesOver` count `1 = finrank ℚ ℚ`; every prime `≠ ℓ` qualifies, infinitely many | true |
| §8.8(b) `infinite_setOf_isStrongGenericAt_degree_one` (unchanged) | `n = 0`, `F = ℚ` | every maximal `v ∌ ℓ` qualifies; `#(ℤ/p) = p` prime | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.4 | AutomorphicGaloisRepresentationsPartII §AG2.0.7 | yes, Layer AG2.0 | yes | `P_v` and the geometric convention; changed |
| §8.4 | SmoothRepresentationsOfLocalGroups SR.1.2, SR.4.1, SR.4.3 | yes: «Level algebras and the double-coset ring», «The Satake transform and isomorphism», «The general linear group» | yes (titles) | untouched |
| §8.4 | IntegralHeckeAndGaloisDeterminants §3b.1; PELModuli §M1.13 | yes: «Galois-type and non-Eisenstein maximal ideals», «Level change and the Hecke action» | yes (titles) | untouched |
| §8.5 | AutomorphicGaloisRepresentationsPartII §AG2.7.4 | yes, Layer AG2.7 | yes | `r_{m^∨} ≅ r_m^∨⊗ε̄^{1−n}` at rank `n`; changed |
| §8.5 | AutomorphicGaloisRepresentationsPartII AG2.0, AG2.7 «…», «…» (*Needs*) | yes (§§AG2.7.4, AG2.7.8 by title) | yes | layer citation, untouched |
| §8.5 | IgusaVarietiesAndTorsionConcentration §5.1; ArithmeticGaloisRepresentations §§1.8, 5.9 | yes: «Dual Hecke ideals and their Galois systems», «Brauer–Nesbitt», «Haar-measure Chebotarev» | yes | untouched |
| §8.7 | AutomorphicGaloisRepresentationsPartII §AG2.7.8 (twice) | yes | yes | `α_i/α_j ∉ {1,q}`, unramified; changed |
| §8.8 | AutomorphicGaloisRepresentationsPartII §AG2.7.9 (twice) | yes | yes | the Chebotarev argument for the weak predicate; changed |
| §9.4 | AutomorphicGaloisRepresentationsPartII §AG2.3.14 (twice) | yes, Layer AG2.3 | yes | changed |
| §9.4 | ArithmeticGaloisRepresentations §§1.8, 5.9; IgusaVarietiesAndTorsionConcentration §1.8 | yes | yes | untouched |
| §10.4 | AutomorphicGaloisRepresentationsPartII §AG2.3.1, §AG2.5.3 (twice each) | yes | yes for cuspidal pieces | the assembly is the declared gap (C02); changed |
| §10.4 | AutomorphicGaloisRepresentationsPartII AG2.2 (gap) | layer yes | no: the declared gap | C02 |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.8, 6.9 | yes: «Unramified transfers …», «Base-change transfer of test functions at every place» | yes (titles) | untouched |
| §11.5 | AutomorphicGaloisRepresentationsPartII §AG2.3.14, §AG2.7.2 (twice each) | yes | yes | changed |
| §11.5 | ArithmeticGaloisRepresentations §§1.8, 5.9; IntegralHeckeAndGaloisDeterminants §1.2 | yes («Field structure and semisimple reconstruction») | yes | untouched |
| §11.5 | EndoscopicTransferAndUnitaryTraceComparison §6.3 (gap) | yes | no: the declared gap | C02 |
| §11.9 | AutomorphicGaloisRepresentationsPartII §AG2.7.10 (twice) | yes | yes | changed |
| §11.9 | AutomorphicGaloisRepresentationsPartII §AG2.3.14 (named as not applying) | yes | yes | changed |
| §11.9 | AutomorphicGaloisRepresentationsPartII AG2.7 (gap) | layer yes | no: the declared gap | C02 |
| §11.9 | IgusaVarietiesAndTorsionConcentration §§1.3–1.8, 3.14, 3.17, 4.4, 4.5, 5.1, 5.5, 7.2 | yes: all 13 headings | yes (titles) | untouched; this pull request changes that README only in citations |
| §11.9 | EndoscopicTransferAndUnitaryTraceComparison §13.1; §§6.3, 6.25, 8.21 (gap) | yes: all four headings | §13.1 yes; the rest only with the gap | C02 |
| §11.9 | PELModuli §§M0.2, M0.6–M0.8, M2.8, M4.8, M4.9; PerfectoidShimuraVarieties §§2.2, 3.5; BunGAndNewtonStrata §§1.30, 1.32 | yes: all headings | yes (titles) | untouched; BunGAndNewtonStrata changed only in citations |
| §11.9 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes: «Brauer–Nesbitt», «Haar-measure Chebotarev» | yes: semisimple representations with equal Frobenius polynomials on a density-one set are isomorphic, in any characteristic | the step of §11.6 for `ρ̄_φ`; citation untouched on a changed *Needs* line |
| Scope | AutomorphicGaloisRepresentationsPartII §§AG2.1a.1, AG2.1b.2, AG2.7.8, AG2.7.9, AG2.7.15, AG2.3.14 | yes | yes | changed |
| Contracts | AutomorphicGaloisRepresentationsPartII §§AG2.3.14, AG2.3.1, AG2.5.3, AG2.7.15 | yes | yes; «Temperedness…» is §AG2.5.12 | C01 |

Downstream use: not repeated. This is a review of a change that alters no statement, and `Suggested.lean` is unchanged since `main`.

- Change read: 21 lines, 34 citation ids rewritten from layer to section (12 distinct ids). Diff against the merge base: 0 headings, 0 layers and 0 Lean declarations removed or added. All four layers (8–11) are kept with their items.
- Supplier at the pin of the citation: AutomorphicGaloisRepresentationsPartII on `main` (`39dc396`) is identical to this head's copy. All 12 headings are present with the quoted titles. 38 further sections of other roadmaps cited in the changed sections were resolved by heading.
- Seeded sample: the changed lines fall in §§8.4, 8.5, 8.7, 8.8 (rows 1–4) and change only supplier ids. As spot checks, four CS17 locators there were re-read: Definition 1.9 (p. 652), Definition 6.2.1, Theorem 6.3.1(1)–(2) (p. 757), and Remarks 6.3.2–6.3.3 (p. 758). All match.
- Dependency check: `depcheck: 35 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. The four inherited gaps appear as C02, and a note about the bare `import Mathlib` is not a remark. Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 89, 104) and nothing else. The four elaborated signatures match the README (§§8.7–8.8).
- Changes outside the folder: none outside the roadmap folders the pull request names as its own. The pull request changes 87 READMEs, as the description says.
- Overlaps: #4856 conflicts with this README on the same citation lines (it keeps the layer ids and adds §6.30 citations); #5417 merges cleanly. The description's merge-order paragraph states that whichever of the two merges second is rebased onto the first. No open pull request drops an id this README cites.
- Description against the head: "this branch takes main's README and cites its sections by main's ids" and "Citations elsewhere that name a single section's title or object now name that section" describe this folder's change. The four single-section citations of N01 remain layer citations.

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII; nothing shared anew. The change adds no object. The local strong predicate (§AG2.7.8), the weak-predicate prime existence (§AG2.7.9) and the discrete normalization (§AG2.3.14) are owned by AutomorphicGaloisRepresentationsPartII and only cited here. `IsStrongGenericAt` at a prime of a number field and §8.8 are this roadmap's, as its Scope says.

Source independence: changed passages only. The 21 changed lines differ from `main` only in section ids, so 0 passages needed comparing with the sources. The four CS17 passages re-read in §§8.4, 8.7, 8.8 are in the roadmap's own words. Largest share: CS17, 76 of 107 bracketed source citations. No layer was added, removed or reordered, so the contents were not compared again.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties. §11.9 is Proposition D.1.3 and Corollary D.1.4 of Liu–Tian–Xiao–Zhang–Zhu 2022, the genericity input for Rankin–Selberg motives. This rests on the README's references and on CS17 as read.

## Not verifiable

- The counts the description gives for its section checker (48 unsectioned layers to 0, unresolved citations 3188 to 3142): they concern the whole repository and were not recomputed.
- The proofs inside the cited supplier sections: only their statements were read.

## Source issues

- **Misprint** in CS17 at Theorem 6.3.1(1), p. 757: the source writes the similitude factor at a split prime `q` as `ℤ_p^×` inside `ℚ_p^×`; it should be `ℤ_q^×` inside `ℚ_q^×`; affects nothing.

## For the human reviewers

- none
