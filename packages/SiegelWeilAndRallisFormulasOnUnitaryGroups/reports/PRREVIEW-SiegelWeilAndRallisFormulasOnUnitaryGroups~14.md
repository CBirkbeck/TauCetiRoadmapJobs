# Review of SiegelWeilAndRallisFormulasOnUnitaryGroups (pull request #7725 at 47e955e)
Folder: `TauCetiRoadmap/ShortGRH/SiegelWeilAndRallisFormulasOnUnitaryGroups/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 210 changed lines since `549efe6`. Every changed passage was read against the README at the merge base, the new 6.7 (b), (c) were computed against the supplier's formula for block diagonal points and compared with the cited file of [CommunityProof], and the pull request's text was read against this head. Changes are needed for one finding: the change deletes sections 6.9 and 7.4, which the README on `main` has as numbered sections with statements. The mathematics of the new 6.7 is sound. There is one small correction and two format notes on untouched text; one fact about the new source is left for the human reviewers.

## R01 (P1) — Sections 6.9 and 7.4 of the README on `main` are deleted, and Layer 6 loses part of its subject

A roadmap on `main` keeps every section it has, with its statement, whether or not a later route still uses it: the sections are the record that progress is tracked against, and the family's `STATUS.md` names "the functional equation (§6.9)" among the remaining steps of Layer 6. At the merge base, 6.9 states (a) a real-analytic `Λ` on `(−k, ∞)` with `Λ(x) = L^S(x, ν)` for `x ≥ 1` and `|Λ(1 − z)|·∏_{w ∈ S} q_w^{1/2 − z} = C(z)·L♯(z)` for `1 ≤ z < k + 1`, and (b) `Λ(j) ≠ 0` for integers `j > −k`, with a proof route from `AnalyticNumberTheoryPartI §2.3a`; 7.4 states the four steps (a)–(d) of that route. At this head both are gone (line 1364: "The number 6.9 belonged to a continuation of `L^S(x, ν)` to a real half-line with a functional equation, which the route does not use; it is not used again"; lines 1722–1723 for 7.4), and the layer's title drops "and the functional equation". Both statements remain true consequences of Hecke's theorem, and [ShortProof] at its pinned commit still proves 6.9, so nothing forces the deletion: that the shorter argument for the equal-rank ratio no longer needs them changes who uses them, not whether the roadmap states them.

The smallest change: restore 6.9 and 7.4 under their ids with their statements, *Origin*, proof route, *Needs* and pointer as at the merge base, and restore with them what they rest on in the rest of the file (the layer's title, the count of statements derived from general theorems and `AnalyticNumberTheoryPartI §2.3a` among the suppliers in the Summary, the Conventions and "Results taken from other roadmaps", the bullet of the module docstring of `Suggested.lean`, the paragraph on Tau Ceti's Hecke L-functions). The one thing that has changed is the user: in the Summary's list of users and in a closing sentence of 6.9, say that the exchange identity of `DeterminantsOfThetaLiftChains` uses the determinant vectors of 6.7 and no longer 6.9. The method line of 6.9 refers to "the test vector of 6.7 (b)"; with C01 below it can name the case `W = V = 0`, `k = 0` of the determinant vectors. The entries of the fingerprint record for this roadmap then need to be made again.

## C01 — 6.7 does not say that the former test vector is a case of the determinant vectors

The statement of 6.7 (b) on `main` (the vector `t_m` of `∏_τ ∏_i X_{τ,i,i}^{m_τ}` on a hyperbolic plane, weights `0` and `1 − m`, cone integrand `exp(−Σ_τ |a_τ|²)·|a|^z·∏_τ |a_τ|^{2m_τ}` times the vacuum) is replaced, and a reader comparing with [ShortProof] cannot tell that it is still stated. It is: for `W = V = 0` and `k = 0`, the matrices `F′_τ` of the method line are minus the identity of the plane, `d_{0,m}(F′) = ∏_τ (−X_{τ,+,+})^{m_τ}(−X_{τ,−,−})^{m_τ} = t_m`, the weight `rk W′/2 − μ` is `1 − m`, and (c) gives the same integrand times `d_{0,m}(F) =` the vacuum. One sentence after (c) saying so would keep the earlier statement visible.

## N01 — Untouched text: the *Origin* lines of 3.3, 7.1, 7.2 and 7.5 name their sources with no theorem, section or page

`README.md`, the *Origin* lines of 3.3 and 7.5 (Weil 1965, Braun 1941, Siegel 1935, Gan–Hanke–Yu 2001) and of 7.1 and 7.2 (Weil 1965, Rallis 1987, Li 1992). One locator each would let a reader find the theorem.

## N02 — Untouched text: the module docstring of `Suggested.lean` says nothing about Layer 7

One bullet saying what the sections of Layer 7 lack at the pins would keep the file in step with the README.

## Previous findings

The previous review had no finding. Its three format notes are in untouched text and are carried as N01 and N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 6.7 (b), invariance under block diagonal points of `G_∞(V)` | general `n = 2(k + q)`, `μ = k + m`, weight `γ = n/2 − μ = q − m`, supplier formula `WeilRepresentationsOnBanachSpacesOfData §6.2 (b)` | substitution multiplies `det M_σ` by `det(y_σ)`; exponent of `det(y_+)`: `γ − q + m = 0`; of `det(y_−)`: `γ − (n − q) + m + 2k = 0` | holds |
| 6.7 (b), negative control | exponent `m` on both determinants, `k = 1` | exponent of `det(y_−)` is `−2k = −2 ≠ 0` | the `2k` and `rk W = 2(k + q)` are needed |
| 6.7 (b), `V = 0` | empty index sets | both determinants are `1`, vector is the vacuum | agrees with [CommunityProof] `detVector_of_isEmpty` |
| 6.7 (b), (c) against main's 6.7 (b) | `W = V = 0`, `k = 0`, `q′ = 1`, `rk W′ = 2` | `d_{0,m}(F′) = (−X_{++})^m(−X_{−−})^m = t_m`; weight `1 − m`; integrand `exp(−Σ|a|²)|a|^z∏|a_τ|^{2m_τ}`·vacuum | main's statement is this case (C01) |
| 6.7 (c), phase and size of the integrand | line term factor from [CommunityProof] `lineTermReal_detVector`: `exp(−Σ|a|²)·∏ conj(a_τ)^{2(k+m_τ)}`; character of 6.1 (d) `∏(a_τ/|a_τ|)^{2μ_τ}` | product is `exp(−Σ|a|²)·∏|a_τ|^{2(k+m_τ)}`, positive, with `|a|^z` | agrees with the statement |
| 6.7 (c), ranks of the two floors | `W′ = W ⊥ H` | `rk W′ = rk W + 2`, `q′ = q + 1`, so `rk W′ = 2(k + q′)` iff `rk W = 2(k + q)` | hypotheses of (b) on both floors consistent |
| 6.7 (c), existence of `c′` | `z > 0` | integral of `exp(−Σ|a|²)|a|^z∏|a_τ|^{2(k+m_τ)}` for the Haar measure of `(ℂ^Φ)^×` converges at `0` since `z + 2(k + m_τ) > 0`; positive | divide `c` by it |
| 6.7 against [CommunityProof] | `Lib/SiegelWeil/Tower/TestVector.lean` at the cited commit | entry `Σ_{j: s_j=σ} conj(F_{jl})·X_{i,j}`, exponents `m` and `m + 2k`, hypotheses `card n = 2(k + negCount s)`, `μ = k + m`, all nine declarations present, no `tateVector` | statement as cited |
| 6.9 at the merge base (R01) | `k = 0`; `j ≥ 1` | interval `[1, 1)` empty so (a) only asserts `Λ = L^S` on `x ≥ 1`; (b) is 6.2 (a) | true, non-vacuous for `k ≥ 1`; nothing false in the removed text |
| Summary, item (6) | "every multiple of a determinant vector is such a cone integral" | 6.7 (c) last sentence, for `z > 0` | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | IdelicReciprocityCountsAndCyclotomicClassGroups §8.2 | yes | yes | the finite Tate integral; Needs line unchanged from main |
| 6.2 | IdelicReciprocityCountsAndCyclotomicClassGroups §8.4 | yes | yes | continuation to `s = 1` and non-vanishing for real `s` |
| 6.2 | IdelicReciprocityCountsAndCyclotomicClassGroups §8.5 | yes | yes | L-functions of base changes from `U(1)` |
| 6.2 | AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 | yes | yes | quotient measures |
| 6.2 | AdelicUnitaryGroupsAndAlgebraicModularForms §2.1 | yes | yes | adeles, standard character, Haar measures |
| 6.2 | AdelicUnitaryGroupsAndAlgebraicModularForms §2.4 | yes | yes | module of an idele as the scaling of Haar measure |
| 6.3 | WeilRepresentationsOnBanachSpacesOfData §5.5 | yes | yes | zero terms, slices, theta functional as a sum of slices; unchanged from main |
| 6.3 | WeilRepresentationsOnBanachSpacesOfData §6.9 | yes | yes | mixed models of a pair with one split space |
| 6.4 | AdelicUnitaryGroupsAndAlgebraicModularForms §1.3 | yes | yes | orbit unfolding, integration in Iwasawa coordinates; unchanged from main |
| 6.4 | AdelicUnitaryGroupsAndAlgebraicModularForms §3.6 | yes | yes | Iwasawa decomposition of the adelic unitary group |
| 6.4 | HermitianFormsAndLattices §1.1 (b) | yes | yes | item (b) is Witt extension of isometries between subspaces |
| 6.4 | WeilRepresentationsOnBanachSpacesOfData §6.4 | yes | yes | moderate growth of theta kernels, convergence of lifts |
| 6.5 | WeilRepresentationsOnBanachSpacesOfData §3.9 | yes | yes | tame local Gauss sum; unchanged from main |
| 6.5 | WeilRepresentationsOnBanachSpacesOfData §6.10 | yes | yes | named data read at places in the adapted frame |
| 6.6 | WeilRepresentationsOnBanachSpacesOfData §6.10 | yes | yes | real, named and finite parts of slices; unchanged from main |
| 6.7 | WeilRepresentationsOnBanachSpacesOfData §2.1 | yes | yes | Fock model; citation unchanged from main |
| 6.7 | WeilRepresentationsOnBanachSpacesOfData §2.2 | yes | yes | polynomial vectors `v_P` |
| 6.7 | WeilRepresentationsOnBanachSpacesOfData §2.3 | yes | yes | moments; citation unchanged from main |
| 6.7 | WeilRepresentationsOnBanachSpacesOfData §5.7 | yes | yes | (a) real mixed models and their slices |
| 6.7 | WeilRepresentationsOnBanachSpacesOfData §6.2 | yes | yes | (b) action of block diagonal real points on polynomial vectors, with the character used above |
| 6.7 | WeilRepresentationsOnBanachSpacesOfData §6.10 | yes | yes | real slices of an adapted splitting, (a) |
| 6.8 | WeilRepresentationsOnBanachSpacesOfData §6.4 | yes | yes | growth of kernels; Needs line unchanged from main |
| 6.8 | WeilRepresentationsOnBanachSpacesOfData §6.10 | yes | yes | slices of an adapted splitting |
| 6.8 | WeilRepresentationsOnBanachSpacesOfData §6.12 | yes | yes | terms at rational matrices, laws of theta integrals |
| 7.1 | WeilRepresentationsOnBanachSpacesOfData §3.5 | yes | yes | adelic Weil representation; Needs line unchanged from main |
| 7.1 | WeilRepresentationsOnBanachSpacesOfData §5.1 | yes | yes | isotropic splittings, parabolic elements |
| 7.1 | WeilRepresentationsOnBanachSpacesOfData §6.2 | yes | yes | laws of the Weil action of a pair |
| 7.1 | WeilRepresentationsOnBanachSpacesOfData §6.9 | yes | yes | mixed models of a pair |
| 7.1 | WeilRepresentationsOnBanachSpacesOfData §10.1 (d) | yes | yes | item (d): Schwartz–Bruhat vectors of the Schrödinger model of a rational Lagrangian decomposition |
| 7.1 | WeilRepresentationsOnBanachSpacesOfData §10.2 (a) | yes | yes | comparison map with dense image, as the Summary cites it |
| 7.1 | WeilRepresentationsOnBanachSpacesOfData §10.6 (b) | yes | yes | item (b): the theta functional of the image is a unimodular constant times the theta distribution |
| 7.1 | WeilRepresentationsOnBanachSpacesOfData §10.7 (b), (e) | yes | yes | (b) the pair action on `S(𝒳(𝔸))`; (e) theta kernels and lifts compared through `ℐ` |
| 7.1 | WeilRepresentationsOnBanachSpacesOfData §10.8 (b) | yes | yes | item (b): for `V₀ = 0` the slices of the image of `φ` are the Schrödinger function |
| 7.1 | MetaplecticAutomorphicForms §3.3 | yes | yes | heading "Unitary dual-pair splittings", as cited |
| 7.1 | MetaplecticAutomorphicForms §4.5 | yes | yes | heading "Adelic Weil representation" |
| 7.1 | MetaplecticAutomorphicForms §5.1 | yes | yes | heading "Theta kernel" |
| 7.1 | MetaplecticAutomorphicForms §6.2 | yes | yes | heading "Siegel–Weil section" |
| 7.1 | MetaplecticAutomorphicForms §6.4 | yes | yes | heading "Anisotropic Siegel–Weil formula" |
| 7.1 | ThetaKernelsForUnitaryDualPairs §6.4a | yes | yes | Siegel–Weil formula in Weil's convergent range |
| 7.2 | WeilRepresentationsOnBanachSpacesOfData §3.2 | yes | yes | finite datum and finite multiplier; Needs line unchanged from main |
| 7.2 | WeilRepresentationsOnBanachSpacesOfData §3.6 | yes | yes | theta functionals |
| 7.2 | WeilRepresentationsOnBanachSpacesOfData §3.7 | yes | yes | vacuum projections and the finite part |
| 7.2 | WeilRepresentationsOnBanachSpacesOfData §3.8 | yes | yes | products of data, changes of coordinates |
| 7.2 | WeilRepresentationsOnBanachSpacesOfData §6.1 | yes | yes | Weil representation of a pair |
| 7.2 | WeilRepresentationsOnBanachSpacesOfData §6.3 | yes | yes | finite action, sums, negation |
| 7.2 | AdelicUnitaryGroupsAndAlgebraicModularForms §3.6 | yes | yes | Iwasawa decomposition |
| 7.2 | AdelicUnitaryGroupsAndAlgebraicModularForms §5.1 | yes | yes | Petersson product |
| 7.2 | AdelicUnitaryGroupsAndAlgebraicModularForms §8.2 (b) | yes | yes | item (b) describes the group at a split finite place `w` |
| 7.2 | MetaplecticAutomorphicForms §6.11 | yes | yes | heading "Local doubling zeta integral" |
| 7.2 | MetaplecticAutomorphicForms §6.12 | yes | yes | heading "Factorization of theta pairings" |
| 7.2 | AutomorphicLFunctionsAndLocalFactorsPartII §2.2 | yes | yes | heading "unitary unramified denominator" |
| 7.2 | AutomorphicLFunctionsAndLocalFactorsPartII §2.3 | yes | yes | heading "unramified unitary doubling formula" |
| 7.2 | AutomorphicLFunctionsAndLocalFactorsPartII §3.1 | yes | yes | heading "unitary doubling identity" |
| 7.2 | ThetaKernelsForUnitaryDualPairs §6.13a | yes | yes | Rallis inner product formula in Weil's convergent range |
| 7.5 | AdelicUnitaryGroupsAndAlgebraicModularForms §2.1 | yes | yes | standard character and Haar measures; Needs line unchanged from main |
| 7.5 | GeometryOfNumbersAndQuadraticArithmetic §3.2 | yes | yes | heading "Local densities and Siegel polynomials" |
| 7.5 | HermitianFormsAndLattices §6.4 (b) | yes | yes | item (b) is the ratio of masses in consecutive ranks |

- Removed ids against other roadmaps: on `main` only `DeterminantsOfThetaLiftChains §3.6` cites `§6.9` of this roadmap (its *Needs* line), and nothing cites `§7.4`; at this head no roadmap cites either, and `DeterminantsOfThetaLiftChains §§3.6, 3.7` cite `§6.7`, `§6.7 (b)`, which exist.
- Pull request's text: each sentence about this roadmap was compared with the diff and holds (6.9 and 7.4 removed and their numbers left vacant, 6.7 (b), (c) restated, `[CommunityProof]` in the index and the references, no renumbering).
- Fingerprint record: 6.7 `strengthened` is right; the 47 other units are `editorial` and their own text is unchanged. The entries will change with the repair of R01.
- Dependency check: `depcheck: 83 roadmaps, 327 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 549efe6c2502 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no message; the file declares nothing, so there is nothing to probe with one tactic or `#check`.
- Sources opened: [CommunityProof] `Lib/SiegelWeil/Tower/TestVector.lean` at commit `bc0e48a`; Wu2013 Proposition 3.1 (Wu2013 line 406) and Rallis1984Howe Theorem 1.1.1 of §I (Rallis1984Howe line 435) for the unchanged *Origin* of 6.7. The seeded sample falls in no changed passage.
- Filed text: none found.
- Overlap check: read DeterminantsOfThetaLiftChains, WeilRepresentationsOnBanachSpacesOfData, ThetaLiftChainsAndTheSeesawIdentity; nothing shared. The determinant vectors are stated here (6.7) and cited by DeterminantsOfThetaLiftChains §§3.6–3.8; polynomial vectors and the block diagonal action are owned by WeilRepresentationsOnBanachSpacesOfData §§2.2, 6.2 and cited. No other open pull request changes this folder.

Source independence: changed passages only; 3 passages (6.7 method line, (b), (c)) compared with 1 source ([CommunityProof], docstrings of the cited file), none shared; largest share [ShortProof], about 52 of 110 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2 and 4 are the Siegel–Weil and Rallis inner product formulas (Weil 1965; Rallis 1984, 1987; Li 1992); 6.7–6.8 adapt the tower property of theta lifts (Rallis 1984; Wu 2013) with Tate's integrals (Tate 1950). Rests on the README's Origins and References.

Scope: mainstream mathematics — the Siegel–Weil formula, Rallis' inner product formula and the tower property: Rallis, Compositio Math. 51 (1984), venue read from the article's first page; Weil (Acta Math. 1965), Li (Crelle 1992), Wu (2013) as the README gives them. The change adds no section; the restated 6.7 is carried by [CommunityProof], a Lean development.

## Filed text

Filed text: none found.

## Not verifiable

- The Lean proofs of [CommunityProof] were not elaborated; the statements of the nine cited declarations were read at the cited commit, not their proofs.
- Tate (1950), Weil (1965), Li (1992) and the other texts of the untouched *Origin* lines: not in the cache, not read.

## Source issues

- none

## For the human reviewers

- Licence: `[CommunityProof]` (README References; github.com/leanprover-community/riemann-hypothesis at `bc0e48a`) is an unpublished Lean repository and now carries 6.7 (b), (c); its licence was not read. No Lean declaration of this folder is adapted from it (`Suggested.lean` declares nothing).
- R01 applies the rule that a roadmap on `main` keeps its sections. If the maintainers prefer that statements the formal proof no longer uses leave the ShortGRH roadmaps, that is their decision; the removed 6.9 and 7.4 are true and derived from `AnalyticNumberTheoryPartI §2.3a`.
