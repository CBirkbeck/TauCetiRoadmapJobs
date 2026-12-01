# Review of SatoTateGroups (pull request #3391 at 80333b9)

**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the review of `673e3d9` (0 lines), its one change against `main` is the repaired link to the archived Chebotarev roadmap, and the build, the dependency check and every automatic check pass. There are no findings, three small corrections and no format notes. The new correction is about the pull request's description, which still says the change touches two `Suggested.lean` files and 20 files, where the head touches three and 21; the other two are carried from the previous review and concern untouched text (8.2's identification of `endField A` with the field `E_A` of the GL₂-type roadmap, and the wording of the Chebotarev contract). Two questions are left for the human reviewers: a licence and an untested source comparison.

## C01 — The description says the pull request changes two `Suggested.lean` files and 20 files; at this head it changes three and 21, and removes two Lean declarations it does not mention

A reader who relies on the description to know which Lean files to read misses one. It says "It changes two `Suggested.lean` files: `LinearFormsInLogarithms` … and `ExpanderGraphs`", and "a human should read the diff (20 files)". The diff of the head against the merge base `e4921d5` has 21 files (121 insertions, 139 deletions), and the third Lean file is `TauCetiRoadmap/LocalVariationalFieldTheory/Suggested.lean`: it loses the section "Real fields" with the theorems `realField_descent` and `realField_finrank` (its docstring now names `TauCeti.realPointsEquiv` and `TauCeti.finrank_selfAdjoint_submodule` as realising them). The same commit drops SmoothBundlesConnections B8.1–B8.2 from the needs and the supplier contract of the Yang–Mills comparison in the `LocalVariationalFieldTheory` README and states the comparison there against `|F_A|²`; the visible part of the description mentions only that folder's link repairs.

Text that would be right: "It changes three `Suggested.lean` files: … and `LocalVariationalFieldTheory` (the two real-field restatements `realField_descent` and `realField_finrank` are dropped; the pinned Tau Ceti proves them)", "the diff (21 files)", and one sentence under the finding that covers `LocalVariationalFieldTheory` saying that its §4.1 comparison no longer consumes SmoothBundlesConnections B8.1–B8.2. What the description says of this folder ("`SatoTateGroups` (1)" repaired link) agrees with the head.

## C02 — Untouched text, carried: 8.2, its compatibility Check and the GL₂-type supplier contract identify `endField A` with `E_A = End⁰_ℚ(A)`, and for `J₀(23)` the two differ

An implementer is asked to prove a comparison that fails. 8.2 (`README.md` line 1597) says that for a `ℚ`-simple `GL₂`-type variety its field "is the endomorphism field of *Abelian varieties of GL₂-type* §1.4; prove the two agree"; the Check at line 1615 and the contract at lines 2824–2827 repeat it. 8.2's `endField A` is an intermediate field of `k̄/k`, the smallest over which every geometric endomorphism is defined. EllipticCurveModularityPartIIGL2TypeAbelianVarieties §1.4 (its line 237) defines `E_A = End⁰_ℚ(A)`, the endomorphism algebra, and its Check (line 248) gives `E_{J₀(23)} = ℚ(√5)`. `J₀(23)` comes from a newform of trivial character and prime level, with no CM and no inner twist, so all its geometric endomorphisms are defined over `ℚ`: `endField J₀(23) = ℚ ≠ ℚ(√5)`. For `11.a` both are `ℚ`, which hides the mismatch.

The true relation would be: `End⁰(A)` over `k` is the subalgebra of `End⁰(A_k̄)` fixed by `Gal(endField A / k)` (descent, 8.1), and for a `ℚ`-simple `GL₂`-type variety over `ℚ` that fixed algebra is §1.4's `E_A`. A Check that separates the two: `endField J₀(23) = ℚ` while `E_{J₀(23)} = ℚ(√5)`. This belongs in a separate change; it does not block this one.

## C03 — Untouched text, carried: the Chebotarev contract (lines 2849–2851) names only quadratic extensions, and its "(Layer 12)" reads as a layer of Arithmetic Dirichlet Series

The contract states less than the roadmap consumes: 10.2(iii) (line 2301) applies Chebotarev Layer 14 to an arbitrary finite `Gal(L/k)`; only 10.6 needs the quadratic case. The supplier is general (`NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet`, `TauCeti/NumberTheory/Chebotarev/PrimeCounting/FrobeniusPrimeCount.lean:108`, for every conjugacy class of a finite Galois group), so nothing stated is false. Separately, "`wienerIkehara` it consumes from Arithmetic Dirichlet Series (Layer 12)" can be read as that roadmap's Layer 12; its Wiener–Ikehara layer is Layer 9, and the Layer 12 meant is Chebotarev's. Suggested wording: "natural density of the primes with prescribed Frobenius class in a finite Galois extension (Layer 14; quadratic in 10.6), and the Tauberian theorem `wienerIkehara` of Arithmetic Dirichlet Series Layer 9, which Chebotarev Layer 12 applies".

## Previous findings

- none to account for: the review of `673e3d9` had no finding. Its small corrections C01 (8.2 and `E_A`) and C02 (Chebotarev contract) are not repaired, the folder being unchanged; they are C02 and C03 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| Chebotarev Layer 14, quadratic case (cited by the one changed line) | `K = ℚ`, `L = ℚ(√−3)`, `p ≤ 100` | `#C/#G = 1/2` each; 13 primes `≡ 2 mod 3` (inert), 11 `≡ 1 mod 3` (split), `3` ramified: `13/25 = 0.52`, `11/25 = 0.44` | pass |
| 10.6, consumer of that density | `y² = x³ + 1`, CM by `ℚ(√−3)` | `p = 5` (inert): `x ↦ x³` bijective, 6 points, `a_5 = 0`; `p = 7` (split): 12 points, `a_7 = −4`, `4 ≤ 2√7 ≈ 5.29`; trace-zero density `1/2` = inert density | pass |
| Link in the changed line | path from `TauCetiRoadmap/SatoTateGroups/` | `Completed/Chebotarev/README.md` exists; `### Layer 12` at :495, `### Layer 14` at :612; Arithmetic Dirichlet Series `### Layer 9: Wiener–Ikehara` at :337 | pass (wording: C03) |
| 8.2 against GL₂-type §1.4 (C02) | `J₀(23)`; `11.a` | `J₀(23)`: `endField = ℚ`, `E_A = ℚ(√5)`, `[E_A:ℚ] = 2 = dim`; `11.a`: both `ℚ` | false identification (C02) |
| 10.2(iii), consumer (C03) | splitting field of `x³ − 2`, `G = S₃` | class sizes `1, 3, 2`: densities `1/6, 1/2, 1/3`, sum `1`; not quadratic, covered by the pinned general theorem | contract understates (C03) |
| Description against head (C01) | diff against `e4921d5` | stated: 2 `Suggested.lean`, 20 files; head: 3 `Suggested.lean`, 21 files (18 READMEs), 121/139 lines; link repairs `3+1+1+3+1+1+1+9 = 20` = stated 20; this folder 1 = stated 1 | description out of date (C01) |

The rows of the previous review for untouched statements stand as in the previous review, of `673e3d9`.

- Folder diff since `673e3d9`: 0 lines. Against the merge base: 1 line changed (the Chebotarev link), `README.md` only; layers at the merge base and at the head: 11 and 11, none removed or retitled. Changes outside this folder: only in the 17 other roadmap folders the pull request names as its own.
- Seeded sample: none of its fifteen targets lies in changed or affected text; source locators checked this round: 0.
- Library declarations opened at the Tau Ceti pin: 1 (`FrobeniusPrimeCount.lean:108`).
- Cross-roadmap citations resolved: Chebotarev Layers 12 and 14 and Arithmetic Dirichlet Series Layer 9 (archived on main), EllipticCurveModularityPartIIGL2TypeAbelianVarieties §1.4 (main, lines 237 and 248).
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 366 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` of `Suggested.lean` gave 37 `declaration uses sorry` warnings and nothing else. No Lean declaration changed, so `#check @name` was not rerun; the worker's signature listing shows no lost binder.
- Overlaps: no other open pull request changes this roadmap; no dropped id, no second copy.

Overlap check: read AbelianSurfacesModularity, SiegelModularForms, CompactGroupsPartII (open), and EllipticCurveModularityPartIIGL2TypeAbelianVarieties, CompactGroups, AdelicImagesAndModularCurves (main); the change shares nothing new. Owners: Chebotarev density: Chebotarev (archived), consumed here; Sato–Tate groups and Galois endomorphism types: this roadmap; `E_A`: the GL₂-type roadmap §1.4 (see C02); Haar measure, Peter–Weyl and `SU(2)`: CompactGroups.

Source independence: changed passages only: no passage changed since `673e3d9` and the one line changed against main is a relative link with no source wording; 0 passages compared with 0 sources; arrangement not compared (no layer added, removed or reordered); largest share FKRS12 by the earlier rough count, not recounted.

Research link: Layers 5–7 are the classifications of Fité–Kedlaya–Rotger–Sutherland (2012, genus 2) and Fité–Kedlaya–Sutherland (2023, threefolds); Layer 10 specialises Serre's L-function criterion and proves the CM cases (Deuring, Hecke). Rests on the README's summary and References.

## Not verifiable

- The description beyond the point where its quotation was cut: not read, so whether it mentions the `LocalVariationalFieldTheory` Lean change further down is unknown; the sentences quoted in C01 are contradicted either way.
- The description's repository-wide checker figures: not rerun outside this folder.

## Source issues

- none

## For the human reviewers

- **Licence.** `TauCetiRoadmap/SatoTateGroups/README.md` lines 1069 and 3063 cite the LMFDB file `lmfdb/sato_tate_groups/main.py` and its knowls for the generator and moment conventions of 5.5. The licence of that code and data was not read.
- **Not tested.** No review of this folder records a full comparison of wording and arrangement against FKRS12, the most cited source; this round had no changed passage to compare.
