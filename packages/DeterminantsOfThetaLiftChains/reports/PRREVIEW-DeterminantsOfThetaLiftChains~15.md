# Review of DeterminantsOfThetaLiftChains (pull request #7725 at 47e955e)
Folder: `TauCetiRoadmap/ShortGRH/DeterminantsOfThetaLiftChains/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 179 changed lines since `549efe6`. Changes are needed, for one finding: the head removes statement (a) of 3.6, the image of the cone integral, which the README on `main` states and which [ShortProof] proves; a statement of a roadmap on `main` stays under its label when the route stops using it. The mathematics of the changed sections is sound: 3.6 (b), the new 3.7 and 3.8 (a), (b) were read against the files of [CommunityProof] at the cited commit and agree with them hypothesis by hypothesis, the counts of planes, ranks and signs in the proof of 3.8 (b) were recomputed, and the three supplier sections cited state what is used. There are two small corrections and no format note; one fact about the new source is left for the human reviewers.

## R01 (P1) — Statement (a) of 3.6, the image of the cone integral, is removed although the README on `main` states it

The roadmap on `main` is the record of what the family sets out to prove, and a statement it carries keeps its place and its label whether or not the present route uses it; a reader who follows `main`'s 3.6 (a), or its pointer to `New.Exchange.exists_thetaLarge_cone_eq_mul`, finds nothing at this head.

On `main`, 3.6 has two statements. Statement (a) says that for `W′ = W ⊕ H`, `V′ = V ⊕ H` with adapted splittings and `rank W` even there is a positive real-analytic `B` on `ℝ` such that every Schwartz `v` for `(W, V)` has a Schwartz `v′` for `(W′, V′)` whose cone integral at `z > 0` has the theta integral `B(z)` times that of `v`, for every split tame character of weight `μ`, every standard row datum and every point. The head replaces it by the sentence (3.6, lines 687–688) "the label (a) belonged to a statement on the image of the cone integral, which the route does not use, and it is not used again". The statement is still a theorem with a source: `New/Determinant/Exchange/ConeImage.lean` is in [ShortProof] at the commit the References give, and its imports are the smooth Witt theorem (3.5 (a) here), the constant term on the large side (SiegelWeilAndRallisFormulasOnUnitaryGroups §6.8) and the zero term of a target splitting; it does not import the functional equation, so it does not rest on the removed §6.9 of that roadmap.

The smallest change: restore (a) under its label with its statement and its definition of the cone integral as on `main`, with the pointer `[ShortProof], New/Determinant/Exchange/ConeImage.lean (New.Exchange.exists_thetaLarge_cone_eq_mul)`, and replace the sentence of lines 687–688 by one saying that 3.7 and 3.8 do not use (a). The *Needs:* line of the head (3.1, 3.5, §§6.2 and 6.8 of the supplier) already covers it. The new 3.7 and 3.8 stay as they are.

## C01 — 3.7 takes "the change of a space for one with the same signs" from 3.6, where it is a step of the method and not a statement

The *Needs:* line of 3.7 (line 744) reads "3.6 (its first step, the change of a space for one with the same signs that splits)", and the method of 3.8 (b) uses the same step for the return to `W` (line 771). 3.6 states only the descent (b); the change of space appears in its method line and in the two declaration names its pointer gained (`New.Exchange.exists_isBaseAdapted`, `New.Exchange.exists_thetaLarge_thetaSmall_eq_circle_mul`). In [CommunityProof] these are two results: for signs with the rank and the negative signs of `W` plus `p` planes there is a space with those signs and an adapted splitting over `W`; and for spaces with the same signs there is a point `γ` of `U(W)(𝔸)` such that, for every split tame character, `I_large` and `I_small` of one triple at `g` are numbers of modulus one times those of the other at `γg` (by Landherr's theorem, AdelicUnitaryGroupsAndAlgebraicModularForms §3.3 (a)). An implementer of 3.7 has nothing stated to rest on.

It would help to state the two results in 3.6 under a new label (not (a)), with AdelicUnitaryGroupsAndAlgebraicModularForms §3.3 on its *Needs:* line, and to let 3.7 and 3.8 cite that label.

## C02 — "The constants are nonzero" in the *Needs:* line of 3.6 does not say which constants

The added sentence (line 705) "The constants are nonzero, because `L^S(x, ν) ≠ 0` for real `x ≥ 1`" follows a passage whose only constants are `C₊`, `C₋` and `ε₊`, `ε₋`, and those are nonzero by their positive moduli, whatever the L-value. What the route uses is that the whole factor before `I_±(x)`, namely `ε_±·|κ|^x·∏_{w∈S} q_w^{x−1/2}·L^S(x, ν)`, is nonzero for `x ≥ 1`, of modulus `C·L♯(x)` (`New.Exchange.exists_planeConstantTerm_eq_thetaLarge` with `New.Exchange.lSharp_pos`). Saying "the factor of `I_±(x)`" in place of "the constants" would make the sentence exact.

## Previous findings

The previous report, on this folder at another pull request, had no finding and no small correction. Its one format note (the target "Prove the presentation by bases" in the Conventions) lies in text this change neither touches nor affects, and is not raised again.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.6 | SiegelWeilAndRallisFormulasOnUnitaryGroups §6.2 | yes, at this head | yes | (a): `L^S(x, ν) ≠ 0`, `L♯(x) > 0` for real `x ≥ 1`; (b): `L_*(e + 1) = L♯(e + 1)²·L_*(e)` |
| 3.6 | SiegelWeilAndRallisFormulasOnUnitaryGroups §6.8 | yes, at this head | yes | (b) is the statement quoted in the *Needs:* line, same hypotheses (`rk W` even, `u = 1` or `rk V = rk W`); (c), (d) give the size `C·L♯(z + 1)` |
| 3.6 | AdelicUnitaryGroupsAndAlgebraicModularForms §3.5 | yes | yes | splittings along isotropic frames; citation unchanged from `main` |
| 3.6 | WeilRepresentationsOnBanachSpacesOfData §5.1 | yes | yes | isotropic splittings and adapted points; citation unchanged from `main` |
| 3.7 | SiegelWeilAndRallisFormulasOnUnitaryGroups §6.2 | yes | yes | `L♯(x) > 0` for `x ≥ 1`, (a) |
| 3.7 | SiegelWeilAndRallisFormulasOnUnitaryGroups §6.7 | yes, at this head | yes | (b) defines `d_{k,m}(F)` for families of `n × r` matrices, multiples Schwartz, vacuum for `V = 0`; (c) cone integrals under `rk W′ = 2(k + q′)`, `z > 0`, either side |
| 3.7 | SiegelWeilAndRallisFormulasOnUnitaryGroups §6.8 | yes | yes | (c) for `rk V − n/2 ≥ 0`, (d) for `< 0` |
| 3.8 | WeilRepresentationsOnBanachSpacesOfData §6.8 | yes | yes | flipping a dual pair; citation unchanged from `main` |

## Verified sound

| Statement | Instances tried | Roadmap side | Source or supplier side | Result |
|---|---|---|---|---|
| 3.7, descent of vanishing on determinant vectors | the use in 3.8 (b): `W = J` of rank `2k₀`, `V = 0`, `W′ = H^{2k₀} ⊕ Y`, `V′ = J⁻ ⊕ Y`, `Y = H ⊕ X`, `rk X = 2k₀ + 2q` | `rk W = 2(k₀ + 0)`; `rk W′ = 6k₀ + 2q + 2 = 2k₀ + 2j`, `neg W′ = 2k₀ + 1 + q = j`, `rk V′ = 4k₀ + 2q + 2 = 2j`, `neg V′ = j`, with `j = 2k₀ + 1 + q` | `ThetaLargeVanishesOnDetVectors.of_add_planes`: `card n = 2(k + negCount s)`, `card n′ = card n + 2j`, both sign counts `j +` | agrees; `j` is the `2k₀ + 1 + q` of line 766 |
| 3.7, one plane keeps the rank condition and uses L-values at points `≥ 1` only | `(J, 0)` with `k₀ ≥ 1`; `k₀ = 0`; `rk V ≥ rk W/2` | `rk(W ⊕ H) = 2(k₀ + q) + 2 = 2(k₀ + q + 1)`; `e + 1 = 1 − k₀ = 1 − (z + 1)`, `z = k₀ − 1 ≥ 0`; for `k₀ = 0`, `e + 1 = 1`, `z = 0` | `of_add_plane`: `card n′ = 2(k + negCount s′)`; constant of modulus `C·L♯(z + 1)`, `z ∈ ℕ`, nonzero by `lSharp_pos` | agrees; point of the L-value is `k₀` resp. `1` |
| 3.6 (b), the recursion absorbs `L♯` | `e = rk V − n/2 = 0`; `e = −1` | above: `C|c′|² = L_*(e + 1)·ℓ`; below: `L_*(e)·ℓ`; `e = 0`: `L_*(1)/L♯(1)² = 1 = L_*(0)`; `e = −1`: `L_*(0)/L♯(1)² = (Q·|L^S(1)|²)⁻¹ = L_*(−1)` | `exists_rowColExchangeIdentity_removing_planes`: `2 ∣ card n`, `negCount t′ = card p + negCount t`, same `ℓ`; `lValueProd_succ` | agrees on both sides of Poisson's formula |
| 3.8 (a), general `X` | `X = W`, `p = 1`; `X` over `J` with `q` planes, `p = q + 1` | `X = W`: the statement of `main`; ranks `2 + 2k₀ + 2q = 2k₀ + 2(q + 1)` | `exchange_of_matches`: also asks `1 + negCount s₁ = card p + negCount s`: `1 + neg W = 1 + neg W`; `1 + q = (q + 1) + 0` | agrees; the sign count follows from the splitting (inertia at a real place), so the README needs no extra hypothesis |
| 3.8 (b), independence of the character | `(J, J, 0)` and `(J, 0, J)`, `rk J = 2k₀` | exponents `rk V − n/2 = k₀` and `−k₀`; `L_*(k₀)·L_*(−k₀) = 1` | `exists_equalRankThetaRatio_sq_eq`; `exists_equalRankThetaRatio_eq_const` asks `rk W = 2k + 2q`, `k ≤ μ` | agrees; statement (b) unchanged from `main` |
| 3.9 (cites 3.8, untouched) | `X = W`, `p = 1` in 3.8 (a) | ratio `r_{H⊕W}`, constant by 3.8 (b) | `exchange_theorem` deduced from `exchange_of_matches` and `exists_equalRankThetaRatio_eq_const` | the change does not affect 3.9 |
| 3.6 (a) on `main` (R01) | the file at the commit of [ShortProof] | `main`: positive real-analytic `B`, one `v′` for all `z > 0`; head: absent | `exists_thetaLarge_cone_eq_mul` present at `72fead1`; file absent at `bc0e48a` | removed at the head |

- Source locators checked against the text: 18 declaration names of 3.6–3.8 in five files of [CommunityProof] at `bc0e48a` (`RemovingPlanes`, `VanishingDescends`, `TheoremForPartners`, `LargeSideConstantTerm`, `FiniteTateIntegral`), all present; the three statements read in full. Of the seeded sample, 3.6, 3.7 and 3.8 fall in the change and 3.9 is affected by it; the other sampled sections are untouched and unaffected.
- The commit `0ea5c74` named in the References: its title, its author (Ashley Holman) and that `bc0e48a` descends from it were read from the repository's public record.
- README at the merge base against the head: 6 layers and every heading kept; 3.7 keeps its id and subject with another statement and 3.8 (a) is widened, both recorded as strengthened; 3.6 loses statement (a) (R01).
- Fingerprints: three units of this folder change (3.6, 3.7, 3.8), each recorded and read as strengthened; none is called editorial, and strengthened is right for each.
- Cross-roadmap citations resolved: 8 (table above). No other roadmap, on `main` or in an open pull request, cites 3.6 (a), 3.7 or 3.8 of this roadmap beyond the family index and SiegelWeilAndRallisFormulasOnUnitaryGroups §6.8 (which cites §3.6 for the descent (b)).
- Automatic checks: all passed. Dependency check: `depcheck: 83 roadmaps, 324 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 549efe6c2502`. Citation forms on the supplier lines: 0 problems. No new supplier gap.
- Elaboration of `Suggested.lean`: exit 0, no output; the file is unchanged and declares nothing (every headline is named in its docstring as not statable), so there is no signature to compare and no one-tactic probe to run. Library declarations opened: none (the change names none); the pinned Tau Ceti has none of the declarations of 3.6–3.8.
- The pull request's text against the head: each sentence on this folder holds (3.6 (a) removed and its label left vacant; 3.7 on determinant vectors; 3.8 (a) for `H ⊕ X`, (b) unchanged; pointers of 3.6–3.8 to [CommunityProof]; no section renumbered; the three units strengthened). No change outside the pull request's own folders, index and record.
- Downstream use: not repeated in a review of a change; the headline it serves, 3.9, keeps its statement, and its clause "the equal-rank ratio is one nonzero constant" is still provided by 3.8 (b).
- Filed text: none found.

Overlap check: read SiegelWeilAndRallisFormulasOnUnitaryGroups (Layer 6 at this head), NormsOfThetaLiftsAndExchangeIdentities (its ownership list); ThetaLiftChainsAndTheSeesawIdentity, WeilRepresentationsOnBanachSpacesOfData and the open ThetaLiftsForDefiniteUnitaryGroups were searched, with every other open head and `main`, for determinant vectors and the equal-rank ratio; determinant vectors are owned by SiegelWeilAndRallisFormulasOnUnitaryGroups §6.7 and cited here, the descent of vanishing and the ratio are owned here; nothing else shared.

Source independence: changed passages only. 6 passages compared (method lines and statements of 3.6, 3.7, 3.8) with 1 source, the module and declaration docstrings of [CommunityProof]; none shared beyond runs of at most 7 words that the hypotheses force. Largest share: ShortProof, 41 of the 44 pointer lines of the sections (3 are of CommunityProof). The arrangement was not compared: the change adds, removes or reorders no layer.

Research link: Theorem C is the lower bound in the route of [ShortProof] (grh-lean, proof credited to Alpöge, 2026) to the Riemann hypothesis for Dirichlet L-functions; Layer 3 stands beside the first term identity of Kudla and Rallis (1994) and Gan, Qiu and Takeda (2014), and its constant terms beside Rallis (1984). Rests on the README's Summary, 3.9 and References.

Scope: mainstream mathematics — the check is of what this revision of a roadmap on `main` adds: no section; changed statements of 3.7 and 3.8 (a), which the cited formal development states (leanprover-community/riemann-hypothesis, read at the commit; not refereed; not the pull request author's). Field: automorphic forms. No venue was verified this round.

## Filed text

Filed text: none found.

## Not verifiable

- The proofs in [CommunityProof] were not compiled; its statements and docstrings were read at the commit.
- Whether the file of 3.6 (a) in [ShortProof] rests, through its other imports, on anything the sibling folder of this pull request removes beyond what its three imports show.

## Source issues

- none

## For the human reviewers

- Licence: the new source [CommunityProof] is a public Lean repository whose licence field reads Apache-2.0; 3.6–3.8 cite its file paths and declaration names and state its results in the README's own words (README, References and lines 716–718, 748–751, 798–802).
