# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `66d1f26`. The folder is the same as at the head the previous review read: 21 README lines on which 34 citations of AutomorphicGaloisRepresentationsPartII move from layer ids to section ids. Each of the 12 section ids was opened in the supplier, which is `main`'s text at this head; each exists under the quoted title and states what the citing passage uses. No statement, heading, layer or Lean declaration changes, and there is no finding. Two small corrections and two format notes remain from the previous review, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — The contract line gives «Temperedness of regular unitary-type cuspidal forms» the id of another section

A reader who follows the id finds only one of the two titles there. The entry for AutomorphicGaloisRepresentationsPartII under the supplier contracts (line 726) reads "§AG2.5.3 «Caraiani’s full away-prime compatibility» and «Temperedness of regular unitary-type cuspidal forms»". On `main` both titles followed the layer id AG2.5, which holds both. In the supplier, the first title is the heading of §AG2.5.3 and the second is the heading of §AG2.5.12.

Suggested wording: "§AG2.5.3 «Caraiani’s full away-prime compatibility» and §AG2.5.12 «Temperedness of regular unitary-type cuspidal forms»".

## C02 — Four supplier gaps that the roadmap has on `main` stay declared

The README still asks its suppliers for four statements instead of citing sections that state them:

- gap:division-algebra-unitary-base-change (AutomorphicGaloisRepresentationsPartII Layer AG2.2);
- gap:unitary-discrete-local-comparison (Layer AG2.7);
- gap:auxiliary-character-finite-avoidance (EndoscopicTransferAndUnitaryTraceComparison §6.3);
- gap:unitary-torus-igusa-trace (EndoscopicTransferAndUnitaryTraceComparison §§8.21, 6.25).

Each occurs as often at this head as at the merge base (5, 8, 13 and 5 times), so the change introduces none and they do not block. The change does reword the contract of the second (line 728) to ask for its two statements "at §AG2.7.15 «Unitary discrete-parameter export»". That section exists and states less: it keeps the comparison of [CS17] Remark 5.5.6 only for a supercuspidal alternating Igusa summand whose labelled parameter is supplied as input, as the same line goes on to say.

The repair, here or in a later pull request, is the one for a new gap: state each as a new section at the end of its supplier's layer and cite that section, or state it in this roadmap where it is special to it. The other open pull request that changes this README (#4856) already replaces gap:auxiliary-character-finite-avoidance by a citation of EndoscopicTransferAndUnitaryTraceComparison §6.30.

## N01 — Four citations of a single section's object keep the layer id

"the same replacement of AG2.3 in its step 3" (§11.9, line 602) and "the representation … of AG2.3" (contract, line 728) mean §AG2.3.14; "AG2.7's weaker predicate" (Check of §11.9, line 609) means that of §AG2.7.5; "implies AG2.7's predicate" (Scope, line 654) means that of §AG2.7.9. All are true, since the layer holds the section; naming the sections would match the citations rewritten beside them.

## N02 — Untouched text: README locators carry line numbers of a text extraction

52 lines of the README cite sources with line numbers of a text extraction, for example "CS17 lines 3950–3966" in the contract for gap:unitary-discrete-local-comparison and "LTXZZ lines 10667–10680" in §11.9. A reader of the published papers cannot resolve them. Each stands beside the theorem, section or printed page, so the line numbers can be dropped in a separate pull request.

## Previous findings

The previous review (of this pull request at `233ef48`) had no finding. The folder has not changed since that head. Its remarks at this head:

- C01 (line 726, "§AG2.5.3 «Caraiani’s full away-prime compatibility» and «Temperedness of regular unitary-type cuspidal forms»"): not repaired; written again as C01.
- C02 (inherited gaps): not repaired; written again as C02.
- N01 (layer ids at lines 602, 609, 654, 728): not repaired; written again as N01.
- N02 (extraction line numbers, untouched text): not repaired; written again as N02.

## Verified sound

| Statement (changed citation) | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.4 *Needs* → §AG2.0.7 | `n = 2` | supplier `P_v = Σ(−1)^i q^{i(i−1)/2} t_i X^{n−i}`: `X² − t_1X + q t_2`, with `t_1 = q^{1/2}(α_1+α_2)`, `t_2 = α_1α_2`: `(X−q^{1/2}α_1)(X−q^{1/2}α_2)`; README `T_i ≡ q^{−i(i−1)/2}e_i(λ)` gives `∏(X−λ_j)` | agrees |
| §8.5(3) → §AG2.7.4 | `n = 2`, `q_v = 7`, `ℓ = 11`, `λ = {1, 2}` | supplier eigenvalues `q^{n−1}/α_i`: `7`, `7·6 = 42 ≡ 9`; README coefficient exponent `i(n−1)`: `e_1 = 7(1+6) ≡ 5 = 7+9`, `e_2 = 49·6 ≡ 8 = 63 mod 11` | agrees |
| §8.7 → §AG2.7.8 | `{3,3}`, `{1,2}` over `𝔽_11`, `q = 7` | `{3,3}`: ratio `1` excluded by both; `{1,2}`: ratios `2`, `6 ∉ {1,7}`; supplier: `α_i/α_j ∉ {1,q}`, unramified; CS17 Definition 1.9 the same | same predicate |
| §8.8 and Scope → §AG2.7.9 | `{3,3}`, `q ≡ 7 (mod 11)` | ratio `1 ≠ 7`: passes the supplier's ratio-`q` predicate, fails the strong one | strong ⇒ weak, converse false, as the Scope says |
| §9.4 → §AG2.3.14 | `n⃗ = (N)`; `(n₁, n₂)` | rank `n₁ + n₂ = N` on both sides; `r = ⊕ r_i ⊗ ε_i`, unramified off `S ∪ {ℓ}`, polynomials above `Spl_{𝒦/ℚ}`: supplier and README identical | agrees |
| §10.4 → §AG2.3.1, §AG2.5.3 | `n = 1` | supplier: any CM `F`, every rank, `n = 1` by class field theory; compatibility `rec(π_v|det|^{(1−n)/2})` at every `v ∤ ℓ`, the README's normalisation | agrees |
| §11.5 → §AG2.3.14, §AG2.7.2 | reduction of `diag(1,2)` mod 3 | supplier: lattice reduction, semisimplified, unramified at good `v ∤ ℓ` with reduced polynomial `(X−1)(X−2)`; README uses exactly this off `S′_fin ∪ {ℓ}` | agrees |
| §11.9 → §AG2.7.10 | `{1,2}`, `‖w‖ = 7`, `𝔽_11` | other place: `c·λ⁻¹ = {c, 6c}`; ratios `6`, `2` = original `{2, 6}`; supplier states invariance under inversion and scalars, strong form included | agrees |
| §11.9 → §AG2.3.14 "needs `𝒦` and the similitude factor" | `F = ℚ(ζ_5)` | only quadratic subfield `ℚ(√5)`, real: no `𝒦`; supplier assumes "specified imaginary quadratic `𝒦`" and `Π⃗ = ψ ⊗ Π₁ ⊗ Π₂` | does not apply, as stated |
| Scope → §AG2.1a.1, §AG2.1b.2 | smallest `n = 3` | supplier: `n ≥ 3` odd, `(1,n−1)` at `τ`, `(0,n)` elsewhere, quasi-split at finite places, dimension `n−1 = 2`; README paraphrase identical | agrees |
| Scope, contract → §AG2.7.15 | its hypotheses | supplier: given `Π^S` in the supercuspidal alternating Igusa summand, identification "supplied as input" | README's description matches |
| Contract line 726 (C01) | supplier headings | «Caraiani’s full away-prime compatibility» = §AG2.5.3; «Temperedness…» = §AG2.5.12 | C01 |
| §8.8(a) `infinite_setOf_isCompletelySplitStrongGenericPrime` (unchanged) | `n = 0` | no eigenvalues: ratio condition empty; hypothesis `∃ p₀` kept in the elaborated type | consistent with README |
| §8.8(b) `infinite_setOf_isStrongGenericAt_degree_one` (unchanged) | elaborated type | conclusion set `{v | Nat.Prime (Nat.card (𝓞 F ⧸ v)) ∧ IsStrongGenericAt r v}`: degree one as prime residue cardinality | consistent with README |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.4 | AutomorphicGaloisRepresentationsPartII §AG2.0.7 | yes | yes | `P_v`, geometric convention; changed |
| §8.4 | SmoothRepresentationsOfLocalGroups SR.1.2, SR.4.1, SR.4.3; IntegralHeckeAndGaloisDeterminants §3b.1; PELModuli §M1.13 | yes | yes (untouched; as on `main`) | unchanged items of a changed line |
| §8.5 | AutomorphicGaloisRepresentationsPartII §AG2.7.4 | yes | yes | `r_{m^∨} ≅ r_m^∨ ⊗ ε̄^{1−n}`; changed |
| §8.5 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes (`### 1.8 Brauer–Nesbitt`, `### 5.9 Haar-measure Chebotarev`) | yes | uniqueness of `ρ_{𝔪^∨}` in (3); untouched items of the Needs line |
| §8.5 | IgusaVarietiesAndTorsionConcentration §5.1 | yes (`### 5.1 Dual Hecke ideals and their Galois systems`, same on `main` and at this head) | yes | states `ι`, `𝔪^∨ = ι(𝔪)`, `ι(T_{i,v}) = T_{2n,v}⁻¹T_{2n−i,v}` and `ρ_{𝔪^∨}` in rank `2n`; §8.5 is the same formalism at rank `n`; untouched item |
| §8.7 | AutomorphicGaloisRepresentationsPartII §AG2.7.8 (twice) | yes | yes | changed |
| §8.8 | AutomorphicGaloisRepresentationsPartII §AG2.7.9 (twice) | yes | yes | Chebotarev argument for the weak predicate; changed |
| §9.4 | AutomorphicGaloisRepresentationsPartII §AG2.3.14 (twice) | yes | yes | changed |
| §9.4 | ArithmeticGaloisRepresentations §§1.8, 5.9; IgusaVarietiesAndTorsionConcentration §1.8 | yes | yes | untouched items |
| §10.4 | AutomorphicGaloisRepresentationsPartII §AG2.3.1, §AG2.5.3 (twice each) | yes | yes, for the cuspidal pieces | changed |
| §10.4 | AutomorphicGaloisRepresentationsPartII AG2.2 (gap) | layer yes | no: the declared gap | C02 |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.8, 6.9 | yes | yes | untouched items |
| §11.5 | AutomorphicGaloisRepresentationsPartII §AG2.3.14, §AG2.7.2 (twice each) | yes | yes | changed |
| §11.5 | ArithmeticGaloisRepresentations §§1.8, 5.9; IntegralHeckeAndGaloisDeterminants §1.2 | yes | yes | untouched items |
| §11.5 | EndoscopicTransferAndUnitaryTraceComparison §6.3 (gap) | yes | no: the declared gap | C02 |
| §11.9 | AutomorphicGaloisRepresentationsPartII §AG2.7.10 (twice), §AG2.3.14 (as not applying) | yes | yes | changed |
| §11.9 | AutomorphicGaloisRepresentationsPartII AG2.7 (gap) | layer yes | no: the declared gap | C02 |
| §11.9 | IgusaVarietiesAndTorsionConcentration §§1.3–1.8, 3.14, 3.17, 4.4, 4.5, 5.1, 5.5, 7.2; EndoscopicTransferAndUnitaryTraceComparison §13.1; PELModuli §§M0.2, M0.6–M0.8, M2.8, M4.8, M4.9; PerfectoidShimuraVarieties §§2.2, 3.5; BunGAndNewtonStrata §§1.30, 1.32; ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes (untouched; as on `main`) | unchanged items of a changed line |
| §11.9 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.25, 8.21 (gap) | yes | only with the gap | C02 |
| Scope | AutomorphicGaloisRepresentationsPartII §§AG2.1a.1, AG2.1b.2, AG2.7.8, AG2.7.9, AG2.7.15, AG2.3.14 | yes | yes | changed |
| Contracts | AutomorphicGaloisRepresentationsPartII §§AG2.3.14, AG2.3.1, AG2.5.3, AG2.7.15 | yes | yes; «Temperedness…» is §AG2.5.12 | C01 |

Downstream use: not repeated; this is a review of a change that alters no statement, and `Suggested.lean` is as on `main`.

- Change read: 21 lines, 34 ids rewritten (12 distinct sections); 0 headings, layers or Lean declarations removed or added; Layers 8–11 keep every item.
- Supplier sections opened: 13 of AutomorphicGaloisRepresentationsPartII (the 12 cited and §AG2.5.12), statement and *Needs* line each; that README is identical to `main`'s at this head.
- Source locators re-read in the changed passages: 7, all matching (CS17 Definition 1.9, p. 652; Theorem 5.5.4; Corollary 5.5.5; Remark 5.5.6 and the paragraph after it, p. 746; LTXZZ Definition D.1.2; LTXZZ p. 367 test functions; Shin-BCU Theorem 1.1).
- Dependency check: `depcheck: 29 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: two `sorry` warnings (lines 89, 104), nothing else. The four elaborated signatures were compared with §§8.7–8.8: no binder lost.
- Changes outside the folder: 87 READMEs, all in roadmap folders the pull request names as its own; no other file.
- Overlaps: #4856 conflicts with this README on the same citation lines and #5417 merges cleanly; the description's shared-folder paragraph lists both and says whichever merges second is rebased onto the first. No open pull request drops an id this README cites.
- Description against the head: "Citations elsewhere that name a single section's title or object now name that section" describes this folder's change, up to the four layer citations of N01.

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII; nothing shared anew. The change adds no object. The local strong predicate (§AG2.7.8), the weak-predicate prime existence (§AG2.7.9) and the discrete normalization (§AG2.3.14) belong to AutomorphicGaloisRepresentationsPartII and are cited here; `IsStrongGenericAt` at a prime of a number field and §8.8 are this roadmap's, as its Scope says.

Source independence: changed passages only; the 21 changed lines differ from `main` in section ids alone, so 0 passages needed comparing; the 7 locators re-read (3 sources) stand beside prose in the roadmap's own words; largest share CS17; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §11.9 is Proposition D.1.3 of Liu–Tian–Xiao–Zhang–Zhu 2022, used for Rankin–Selberg motives. Rests on the README's references and on CS17 and LTXZZ as read.

## Not verifiable

- The counts the description gives for its section checker (48 unsectioned layers to 0, unresolved citations 3188 to 3142): they concern the whole repository and were not recomputed.
- The proofs inside the cited supplier sections: only their statements and *Needs* lines were read.
- A name-resolution lead on `LocallySymmetric.FrankeInput` (contract lines 769 and 779, untouched): it is cited as a hypothesis of ArithmeticLocallySymmetricSpaces ALS.5b.4, a roadmap name and not a library declaration; not pursued further.

## Source issues

- none

## For the human reviewers

- none
