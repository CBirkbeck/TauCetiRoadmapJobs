# Review of SelfDualAutomorphicRepresentationsWithPrescribedRamification (pull request #9839 at 89ebcd2)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review accepted (`00c9248`), and it is identical, file for file, to the head of pull request #9949, as the description says. The title and description, read against this head, say nothing about this folder that the head contradicts: §7.5 states Chenevier–Clozel's Theorem 5.1 over `ℚ` as the description uses it, and nothing changes outside the two roadmap folders. The two small corrections and the one format note of the previous review stand unrepaired; none blocks. Nothing is left for a human beyond the final approval.

## C01 — §7.2 cites `CharacterTheory Layer 1` for the fact that the kernels of the irreducible representations of a finite group intersect trivially, but that layer is about class sums; the fact comes from CharacterTheory §2.1

An implementer of §7.2(iii) who opens the cited layer finds the centre of the group algebra, class sums and structure constants, and nothing about irreducible representations. The statement used follows from the Wedderburn isomorphism `k[G] ≃ ∏ Mat_{n_i}(k)` of CharacterTheory §2.1 (the group embeds in the units of the product, so the irreducible representations are jointly faithful), or directly from Maschke's theorem in Mathlib.

The smallest change: write `CharacterTheory §2.1` on the `*Needs:*` line of §7.2 (line 1219) and in the contract entry (line 1455), described as the Wedderburn decomposition of `ℂ[G]`. Of the same kind, the contract entry for ArithmeticLocallySymmetricSpaces (line 1465) describes §§ALS.F.6–ALS.F.7 as "`(𝔤, K)`-cohomology with algebraic coefficients"; ALS.F.6 is automorphic forms and cusp forms, and relative Lie algebra cohomology is ALS.F.5.

## C02 — §6.3 obtains the auxiliary prime "by Chebotarev", which no `*Needs:*` item supplies and which the argument does not need

The sentence "such `ℓ` exist by Chebotarev" (line 1091) names a theorem that neither the `*Needs:*` line of §6.3 nor the supplier contracts list. Only the existence of one prime with a degree-one place in a totally real cubic field is used, and that is elementary: a non-constant integer polynomial has a root modulo infinitely many primes, and at an unramified such prime a simple root gives a place of degree one. Either say this in place of "by Chebotarev", or add the supplier section that states Chebotarev's theorem to the `*Needs:*` line and the contracts.

## N01 — The reference list carries locators that the text never uses

[BLS] Prop. 8.4, [A2] p. 508, [La1] §2.7, §3.8 and Lemma 3.1.4, [Clo1] Thm. 1 and [K1] §2 appear only in the References. Drop them, or cite them where they are used.

## Previous findings

- The previous review, of `00c9248`, had no finding (no R01). Its small corrections C01 and C02 and its format note N01 are not repaired, the folder being unchanged; they are written again above, with the same line numbers, re-read at this head.

## Supplier citations

No section changed. The one section the pull request's description cites:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.5 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | `G_{K,S}` and monotonicity in `S`; as resolved in the previous review, on main |
| 7.5 | ArithmeticGaloisRepresentations §2.1 | yes | yes | decomposition groups; as resolved in the previous review, on main |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.5 full local Galois groups and Lean `decompositionGroup_inf_fixingSubgroup_maxUnramifiedOutside_eq_bot` (cited by the description as "#9949 §7.5") | `S` all primes; `S = {p}`; `S ⊇ {ℓ, p}` infinite | `ℚ_S = ℚ̄`, fixing subgroup `⊥`, so `D_Q ⊓ ⊥ = ⊥`; excluded by `v ≠ w`; `ℚ_{{ℓ,p}} ⊆ ℚ_S` so the fixing subgroup shrinks | README, Lean and the description's use (`K = ℚ`, `S` possibly infinite, two primes) agree | none |
| 7.5 degree corollary, Lean `exists_finiteDimensional_le_maxUnramifiedOutside_dvd_finrank` | `m = 1`; `S = {2,3}`, `m = 2`; `m = 5` | `L = ℚ`, `1 ∣ 1`; `ℚ(i)`, `2 ∣ 2`; `φ(2^a 3^b) = 2^a 3^{b−1}` has no factor `5`, so no abelian witness | consistent with the Check; `m = 0` excluded by `hm` | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `00c9248`.

- Changed lines in the folder since `00c9248`: 0. The folder's `README.md` and `Suggested.lean` at this head were compared with those at the head of pull request #9949 (`cb5d1c5`): identical.
- Pull request text, each sentence about this folder against the head: "stacked on #9949's branch … the diff shown here includes that roadmap" (the folder is #9949's, unchanged); "This PR's own changes are confined to" the other folder (nothing changes outside the two roadmap folders; this folder equals #9949's head); "Chenevier–Clozel 2009, Thm. 5.1, over `ℚ`, which #9949 §7.5 supplies" (§7.5 states it for every `S`, finite or not, containing `p` and a prime `ℓ ≠ p`); "It edits no existing roadmap" (both folders are new to main); fullness over totally real fields out of scope (§7.5: "Only the case `F = ℚ` is a target here"); the arXiv v2 numbering of [CC09] (the Conventions use it). No sentence is contradicted, and the stacking is stated, so no remark. The description has no summary block.
- Automatic checks: all passed at this head. The dependency check prints `depcheck: 169 roadmaps, 1175 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s)`; no fingerprint of this folder changes; no new supplier gap.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (four theorems, lines 66, 73, 91, 103).
- Cross-roadmap citations: none found nowhere; the other roadmap of the pull request cites this one only as §7.5 (its lines 35, 751, 1460), which exists and states what is used.
- Overlaps: pull request #9949 carries the same folder and merges cleanly with this head; no id cited here is dropped by an open pull request.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Filed text: none found.

Overlap check: read EndoscopicTransferAndUnitaryTraceComparison, AutomorphicSpectralTheory, BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared (as in the previous review; the lists are the same and the folder is unchanged).

Source independence: changed passages only: none changed, 0 passages compared; the previous review's result stands (12 passages compared with 4 sources, none shared; largest share CC09, 89 of 128 locators; contents compared with CC09: independent).

Research link: The headline targets are Theorems 3.2, 3.3/4.3 and 5.1 of Chenevier–Clozel (2009), read in the arXiv version; Theorem 5.1 over `ℚ` is the fullness input of Shimizu (2022) on the Neukirch–Uchida theorem with restricted ramification, as the README says and as the roadmap for that theorem in this pull request uses it.

Scope: mainstream mathematics — number theory; headline targets are in Chenevier–Clozel, J. Amer. Math. Soc. 22 (2009), 467–519, and rest on Chenevier, Compos. Math. 143 (2007), 1359–1373; both venues verified in the Crossref records; no cited author matches the pull request's author; the lowest rung cites roadmaps on main.

## Filed text

Filed text: none found.

## Not verifiable

- [A2] (Thms. 3.3, 4.4, §7, Cor. 7.5, pp. 528, 541): no legal copy was read; §§5.1–5.2 rest on it.
- [HC66, pp. 33–34], [Zel80, Prop. 1.11], [BZ77, Thm. 4.2], and [Ro], [Bou], [BW], [La1], [A3], [K1], [KS], [S1], [Clo1], [AC], [BLS], [Hitta]: not read; their locators are those [CC09] gives.
- [Shimizu 2022, Prop. 2.2]: no legal copy read; the description of it in §7.5 could not be compared with it.
- The numbering of the published version of [CC09] against arXiv v2: not compared; the Conventions say which is used.

## Source issues

- none

## For the human reviewers

- none
