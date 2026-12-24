# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4629 at ff00df2)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 56 changed lines since `b25317f`. The change rewrites 45 citations of layers of AutomorphicGaloisRepresentationsPartII by citations of its sections; every section named exists under the quoted title and states what the citing passage uses, and no mathematics is changed. Changes are needed for one finding: on five of the rewritten *Needs:* lines the second cited section is read by none of the repository's tools, so five supplier edges the change means to state are not stated. One small correction about untouched text, no format note; nothing is left for a human to decide beyond the final approval.

## R01 (P2) — Five sections of AutomorphicGaloisRepresentationsPartII named on rewritten *Needs:* lines are read by nothing, because a quoted title stands between the ids of the list

The goals and the merge order are built from the *Needs:* lines, so a section that the line names and the reader does not see is a missing prerequisite: a worker can be given §9.7 before the comparison it rests on is done. The reader stops a list at the title in guillemets after the first id, and what follows the comma is dropped. Running `read_citations` of `.github/scripts/gen_umbrella.py` on each line at this head, and the goal closure of `gen_goals.py` on the roadmap, gives the same five losses:

- §8.5 (line 182), "AG2.0, §AG2.7.4 «…», §AG2.7.8 «Strong local decomposed genericity»": `AG2.0` and `AG2.7.4` are read, `AG2.7.8` is not.
- §9.7 (line 370), "§AG2.3.14 «…», §AG2.5.3 «Caraiani’s full away-prime compatibility»": `AG2.5.3` is not read.
- §10.4 (line 448), "§AG2.3.1 «…», §AG2.5.3 «…»": `AG2.5.3` is not read.
- §11.5 (line 562), "§AG2.3.14 «…», §AG2.7.2 «Residual representation of `π`»": `AG2.7.2` is not read.
- §11.11 (line 656), "§AG2.3.1 «…», §AG2.5.3 «…»": `AG2.5.3` is not read.

The lines that name one section (§§8.4, 8.7, 8.8, 9.4, 11.9) are read whole. The smallest change is to name the roadmap again before each titled id, for instance in §9.7 "AutomorphicGaloisRepresentationsPartII §AG2.3.14 «The Caraiani–Scholze discrete normalization»; AutomorphicGaloisRepresentationsPartII §AG2.5.3 «Caraiani’s full away-prime compatibility»", and in §8.5 "AutomorphicGaloisRepresentationsPartII Layer AG2.0; AutomorphicGaloisRepresentationsPartII §AG2.7.4 «…»; AutomorphicGaloisRepresentationsPartII §AG2.7.8 «…»". I ran the reader on both forms: every id is read (the form "§§AG2.3.14 «…» and AG2.5.3 «…»" still loses the second). AutomorphicGaloisRepresentationsPartII does not cite this roadmap, so the five edges close no cycle. The edit changes the text of these five sections, so the pull request's fingerprint record for this roadmap will need its entry again.

## C01 — Untouched text: fourteen lists of another roadmap's ids on *Needs:* lines and in the Dependencies paragraphs follow a bare opener

In §8.4's *Needs:* line (line 143, "SmoothRepresentationsOfLocalGroups SR.1.2, SR.4.1, SR.4.3"), in §§8.6, 10.2 and 10.3 (lines 193, 406, 420, the ArithmeticLocallySymmetricSpaces lists) and in the Dependencies of Layers 8–11 (lines 280, 386, 493, 678, among them "AutomorphicGaloisRepresentationsPartII AG2.3, AG2.5, AG2.7" and "DiamondEtaleCohomology C0.1, C0.18"), a list of ids follows a roadmap's name with no sign. The repository's reader keeps the first id and is not sure of the others. None of these words is written by this change (on line 143 it rewrites another citation). In a separate pull request each would take a sign: "SmoothRepresentationsOfLocalGroups §§SR.1.2, SR.4.1, SR.4.3", "AutomorphicGaloisRepresentationsPartII Layers AG2.3, AG2.5 and AG2.7".

## Previous findings

The previous review (of `ce091b0`) had no finding. Its two remarks and its question, at this head:

- C01 (§8.8 and `Suggested.lean` restate two theorems the pinned Tau Ceti proves) — repaired in `main`'s text, which this head carries: §8.8 has the line "*In Tau Ceti:* `MonoidHom.IsCompletelySplitStronglyGenericPrime.infinite_setOf_isCompletelySplitStronglyGenericPrime` is (a) and …", and `Suggested.lean` "declares nothing".
- N01 (line numbers of a text extraction in locators) — repaired: no locator of the README carries one.
- Question on the sign of `μ` in the Frobenius trace formula — answered in the text: "`r_μ` is the irreducible representation of `Ĝ` with extreme weight `μ`, `r_μ^∨` is its contragredient".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| R01: ids read from the five *Needs:* lines | reader on lines 182, 370, 448, 562, 656 at head; on the two repaired forms | head: `{AG2.0, AG2.7.4}`, `{AG2.3.14}`, `{AG2.3.1}`, `{AG2.3.14}`, `{AG2.3.1}`. Repaired: `{AG2.3.14, AG2.5.3}`; `{Layer AG2.0, AG2.7.4, AG2.7.8}` | five ids lost; R01 |
| Same lines at the merge base | reader on the base README | `{AG2.0, AG2.7}`, `{AG2.3}`, `{AG2.3}`, `{AG2.3}`, `{AG2.3}`: the second layer was lost there too on four lines | the change rewrites the citation and keeps the loss |
| §8.4, Hecke polynomial against §AG2.0.7 | `n = 2` | `X² − t₁X + q t₂` with `t₁ = q^{1/2}(α₁+α₂)`, `t₂ = α₁α₂`: roots `q^{1/2}α_j`; README: `∏(X − q^{(n−1)/2}x_j)` | agree |
| §8.5(3), dual eigenvalues against §AG2.7.4 | `(n, i) = (2, 1)`, `(3, 2)`; `ε̄(Frob_geom) = q⁻¹` | exponent `i(i−1)/2 + n(n−1)/2 − (n−i)(n−i−1)/2`: `1 = 1·1`, `4 = 2·2`. `r^∨ ⊗ ε̄^{1−n}`: `α⁻¹ q^{n−1}`; §AG2.7.4: `q_v^{n−1}/α_i` | agree |
| §8.5(4), genericity under `λ ↦ q^{n−1}λ⁻¹` (uses §AG2.7.8) | ordered ratios | `λ_i/λ_j ↦ λ_j/λ_i`; the set of ordered ratios is unchanged, so `∉ {1, q}` is kept | sound |
| §8.7, local predicate is §AG2.7.8 | `𝔽_7`, `q = 2`, `(1, 3)`; `𝔽_3`, `q = 2`, `(1, 1)` | ratios `3`, `5` (`3·5 = 1`): strong generic. `(1,1)`: ratio `1 ≠ 2`, generic for §AG2.7.5 only | CS17 Definition 1.9 (`∉ {1, q}`) is §AG2.7.8 |
| §8.8 and Scope, "§AG2.7.9 … excludes only the eigenvalue ratio `q_v`" | §AG2.7.9's predicate | `FiniteModelDecomposedGenericPrime`: complete splitting, trivial inertia, ordered nonratio `q`; no distinctness | as cited; strong form implies it, not conversely (`(1,1)` above) |
| §11.9 Check, "The weaker predicate of §AG2.7.5 accepts them" | `𝔽_11`, `‖w‖ = 7`, roots `{1,2}`, `{3,3}` | `{1,2}`: ratios `2`, `6` (`2·6 = 1`), not `1`, `7`. `{3,3}`: ratio `1 ≠ 7`, `7·3 = 10 ≠ 3`; not distinct | true; §AG2.7.5 asks only `α_i/α_j ≠ q` |
| §11.9, other place above `w` (§AG2.7.10) | roots `↦ c·λ⁻¹` | §AG2.7.10: invariance under scalar and inversion, "Strong local genericity obeys the same rules" | covers the use |
| §9.4 and Scope, "§AG2.3.14 … builds them only for `F = F⁺𝒦` with the similitude factor" | §AG2.3.14 | `r = ⊕ r_i ⊗ ε_i`, `ε_i` from `(ϖ∘N_{F/𝒦})^{ε(N−n_i)}`, imaginary quadratic `𝒦` | as cited |
| Description, on this folder | "only citations change"; "keeps #4856's sections" | diff: 28 lines, each a citation of AutomorphicGaloisRepresentationsPartII; 0 headings and 0 declarations changed | agrees with the head |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.4 | AutomorphicGaloisRepresentationsPartII §AG2.0.7 | yes | yes: the specialized polynomial with roots `q_v^{(n−1)/2}α_j`, geometric convention | title as quoted |
| §8.5 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes (layer) | yes: the geometric-Frobenius normalization | layer citation kept, read |
| §8.5 | AutomorphicGaloisRepresentationsPartII §AG2.7.4 | yes | yes: `r_{m^∨} ≅ r_m^∨ ⊗ ε̄^{1−n}`, eigenvalues `q_v^{n−1}/α_i` | |
| §8.5 | AutomorphicGaloisRepresentationsPartII §AG2.7.8 | yes | yes: the strong predicate over any finite `L/ℚ_p` | not read by the tools: R01 |
| §8.7 | AutomorphicGaloisRepresentationsPartII §AG2.7.8 | yes | yes | |
| §8.8 | AutomorphicGaloisRepresentationsPartII §AG2.7.9 | yes | yes: the Chebotarev argument for the weaker predicate, run here with the strong one | |
| §9.4 | AutomorphicGaloisRepresentationsPartII §AG2.3.14 | yes | yes: the labelled sum `⊕ r_i ⊗ ε_i` and its Frobenius polynomials | |
| §9.7 | AutomorphicGaloisRepresentationsPartII §AG2.3.14 | yes | yes; it leaves Remark 5.5.6 as a separate contract, which §9.7 proves | |
| §9.7 | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes: full Weil–Deligne compatibility at `v ∤ ℓ` for regular algebraic conjugate self-dual cuspidal `π` over a CM field | not read: R01 |
| §10.4 | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes | yes: existence in every rank over any CM field, with the twist for essentially polarized forms | |
| §10.4 | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes | not read: R01 |
| §11.5 | AutomorphicGaloisRepresentationsPartII §AG2.3.14 | yes | yes | |
| §11.5 | AutomorphicGaloisRepresentationsPartII §AG2.7.2 | yes | yes: the semisimple reduction, unramified with the reduced polynomial at good `v ∤ ℓ` | not read: R01 |
| §11.9 | AutomorphicGaloisRepresentationsPartII §AG2.7.10 | yes | yes | §AG2.7.5 and §AG2.3.14 are named in its prose only |
| §11.11 | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes | yes | |
| §11.11 | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes | not read: R01 |
| §8.4 | SmoothRepresentationsOfLocalGroups SR.1.2, SR.4.1, SR.4.3 | yes | yes: the double-coset ring, the Satake transform, and `S([K diag(ϖ^{(r)}, 1) K]) = q^{r(n−r)/2} e_r` for `GL_n` | untouched; bare ids: C01 |
| §8.4 | IntegralHeckeAndGaloisDeterminants §3b.1 | yes | yes: maximal ideals of Galois type, for any commutative ring with finite residue field | untouched |
| §8.4 | PELModuli §M1.13 | yes | yes: level change and the Hecke translates by `g ∈ G(𝔸^{∞,□})` | untouched |
| §8.5 | IgusaVarietiesAndTorsionConcentration §5.1 | yes | yes: the involution `ι`, `𝔪^∨ = ι(𝔪)` and its Galois system, at rank `2n`; §8.5 is the rank-`n` form | untouched |
| §8.5 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: Brauer–Nesbitt over an algebraically closed field; Chebotarev densities | untouched |
| §9.4 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: the two inputs of "depends only on `Π^{S′}`" | untouched |
| §9.4 | IgusaVarietiesAndTorsionConcentration §1.8 | yes | yes: the alternating class in `Groth(G(𝔸_f^p) × J_b(ℚ_p))` and its `S`-unramified part | untouched |
| §9.7 | EndoscopicTransferAndUnitaryTraceComparison §§10.26, 10.30 | yes | yes: the trace-defined Weil–Deligne parameter and its identification with the classical correspondence | untouched |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §§4.9, 5.1, 6.6, 6.8, 6.9, 6.10, 6.18, 8.3, 8.10, 8.14, 10.6 | yes, all eleven | yes: stable base change, the block `ρ⊠b`, BC and `ζ̃`, unramified and all-place transfer, Euler–Poincaré and Lefschetz functions for arbitrary signature, Kottwitz's stabilization, Honda–Tate and `B`-linear isogeny classes, `JL_add` | untouched |
| §10.4 | AutomorphicSpectralTheory §6.17 | yes | yes: the trace formula for compact quotients, `Σ_π m(π) tr π(f)` | untouched |
| §10.4 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2 | yes | yes: strong multiplicity one for isobaric sums over a number field | untouched; bare id: C01 |
| §10.4 | DeligneWeightsAndPurity §7.15 | yes | yes: purity of `H^i` of a proper smooth variety over `𝔽_q`, used for the parity statement | untouched |
| §10.4 | EtaleCohomologyFoundations §§F.2.1, F.2.3 | yes | yes: proper base change for torsion coefficients; local acyclicity | untouched |
| §10.4 | EtaleDualityAndPerverseSheaves §6.5 | yes | yes: contracting correspondences and Frobenius twists, for the Frobenius–Hecke traces of (b) | untouched |
| §11.5 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes | untouched |
| §11.5 | IntegralHeckeAndGaloisDeterminants §1.2 | yes | yes: field structure and semisimple reconstruction of a determinant | untouched |
| §11.5 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.30 | yes | yes: `ϖ` extending the CM quadratic character, and its form with ramification inside `Spl_{F/F⁺} ∩ S` | untouched |
| §11.9 | IgusaVarietiesAndTorsionConcentration §§1.3–1.8, 3.14, 3.17, 4.4, 4.5, 5.1, 5.5, 7.2 | yes, all thirteen | yes: Mantovan's Igusa varieties and their cohomology, the compact PEL stalks, perversity and minimal-stratum concentration, dual ideals, splitting of generic lifts, cohomologically generic `φ` with signature `(N − 1, 1)` | untouched |
| §11.9 | EndoscopicTransferAndUnitaryTraceComparison §§6.30, 13.1 | yes | yes: `ϖ` over a CM field; standard hermitian spaces and weak base change | untouched |
| §11.9 | PELModuli §§M0.2, M0.6–M0.8, M2.8, M4.8, M4.9 | yes, all seven | yes: Albert types, PEL data, the similitude group, representability, the CM moduli torsor and its invariant cohomology | untouched |
| §11.9 | PerfectoidShimuraVarieties §§2.2, 3.5 | yes | yes: the perfectoid Hodge-type tower and the adic `π_HT` | untouched |
| §11.9 | BunGAndNewtonStrata §§1.30, 1.32 | yes | yes: `B(G)` under products and unramified restriction of scalars; the ordinary class is the one with quasi-split `J_b` | untouched |
| §11.9 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes | untouched |
| §11.11 | EndoscopicTransferAndUnitaryTraceComparison §§1.8, 6.6, 6.30, 10.26, 10.30 | yes, all five | yes: the elliptic endoscopic groups `G_{n⃗}`, BC and `ζ̃`, `ϖ`, the Weil–Deligne parameter and its identification | untouched; §§1.8 and 6.6 are the forms with similitude factor over `F = F⁺F₀`; the form without it over a general CM field is restated in §11.10, which §11.11 also needs |

The rows marked untouched are the citations of other roadmaps on the *Needs:* lines of the changed sections that the pull request leaves as they were at the merge base; each was opened at this head (the cited heading and the opening of its statement).

- Change read: all 24 hunks (28 lines replaced), README only; 45 section ids written, each compared with the heading of AutomorphicGaloisRepresentationsPartII on `main` (identical at this head): all 44 quoted titles equal the heading of the id beside them. The Scope paragraph and the contract list (§§AG2.1a.1, AG2.1b.2, AG2.5.12, AG2.7.15) were read against those sections.
- Source locators checked in the changed sections: CS17 Definition 1.9, p. 652 (CS17 line 149); Theorem 5.5.4, Corollary 5.5.5, Remark 5.5.6 (lines 3851, 3899, 3950); LTXZZ Definition D.1.2 with its footnote, p. 365, and Proposition D.1.3 (LTXZZ lines 10575–10590). Of the seeded sample, §§8.5, 8.7, 8.8, 9.7, 11.5 and 11.9 fall in the change; the rest is untouched.
- Record: four layers and every heading of the README at the merge base are kept; no item removed.
- Dependency check: `depcheck: 118 roadmaps, 546 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: no message (it declares nothing; the one-tactic probe and the signature comparison have nothing to read).
- Nothing outside `TauCetiRoadmap/` is changed by the pull request except its fingerprint record; `metadata.toml` has `core = true`.
- Downstream use: not repeated; the change adds or alters no statement, and CS17 Theorems 1.1 and 6.3.1 are provided as before by §§8.1–8.8 and 11.5–11.7.
- Filed text: none found.

Overlap check: read IgusaVarietiesAndTorsionConcentration, AutomorphicGaloisRepresentationsPartII, EndoscopicTransferAndUnitaryTraceComparison; nothing shared. No other open pull request changes this README, and none drops an id it cites. The ids two pull requests add to ReductiveGroups (§3A.8) and SchemeAndStackFoundations (§§0.32–0.34) are not cited here.

Source independence: changed passages only; 28 changed lines compared with 2 sources (CS17, LTXZZ), none shared: the change writes section ids and titles of another roadmap and no prose of a source; largest share of locators CS17; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §§11.9–11.11 are Proposition D.1.3 of Liu–Tian–Xiao–Zhang–Zhu 2022, used for Rankin–Selberg motives. Rests on the README's Summary and on CS17 and LTXZZ as read.

Scope: mainstream mathematics — Caraiani–Scholze, Annals of Mathematics 186 (2017), 649–766, and Liu–Tian–Xiao–Zhang–Zhu, Invent. math. 228 (2022), 107–375, state the headline targets; both venues read on the first page of each text. The change adds no section, target or source; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the report of them could not be made for this head, so the kinds the pull request's record gives for this roadmap were not checked.
- [Kot92a], cited in §10.4 (untouched): behind a paywall and cited by its locator alone.

## Source issues

- none

## For the human reviewers

- none
