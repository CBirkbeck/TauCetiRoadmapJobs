# Review of SatoTateGroups (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** Accepted: the 25 lines changed since the review of `80333b9` repair its three small corrections, and the repairs are mathematically right (8.2 now separates the endomorphism field `K` from the field `E_A = End⁰_ℚ(A)` of the GL₂-type roadmap and asks for the Galois-descent identification instead; the Chebotarev contract names the general finite Galois case and the correct layers). The pull request's title and description agree with this head for this folder. There are no findings, no small corrections and one format note; two questions remain for the human reviewers (a licence and an untested source comparison).

## N01 — The new milestone of 8.2 names *Abelian varieties of GL₂-type* §1.4, which neither the *Needs:* line of 8.2 nor the Dependencies of Layer 8 lists

The sentence added to 8.2 (`README.md` lines 1597–1600) asks for a statement about that roadmap's `E_A`, but the *Needs:* line that follows it (lines 1600–1601) and the Layer 8 Dependencies (line 1826) name only 8.1, A6.7, A3.2, the Néron-models roadmap and the layer's other suppliers. The supplier contract at lines 2824–2831 does carry it, and that roadmap is on main, so nothing is unowned; adding "*GL₂-type* §1.4 (for the comparison with `E_A`)" to the two lines would make them complete.

## Previous findings

- none to account for: the review of `80333b9` had no finding. Its three small corrections:
- C01 (description: two `Suggested.lean` files, 20 files) — repaired: the description now says "It changes three `Suggested.lean` files", names `realField_descent` and `realField_finrank`, and says "the diff (21 files)"; the head changes 3 and 21.
- C02 (8.2 identified `endField A` with `E_A`) — repaired: 8.2 says `E_A` "is in general not `K`: prove that `End.baseChange` identifies it with the subalgebra of `geomEnd⁰ A` fixed by `Gal(K/ℚ)`"; the Check and the contract follow.
- C03 (Chebotarev contract) — repaired: "Frobenius class in a finite Galois extension (Layer 14; quadratic in 10.6), and the Tauberian theorem `wienerIkehara` of Arithmetic Dirichlet Series Layer 9, which Chebotarev Layer 12 applies".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| 8.2, new milestone: `End.baseChange` identifies `E_A` with `(geomEnd⁰ A)^{Gal(K/ℚ)}` | `27.a`; `J₀(23)`; `11.a` | `27.a`: `geomEnd⁰ = ℚ(√−3)`, `Gal(K/ℚ) = C₂` by conjugation, fixed `ℚ` = `E_A`, degree `1 = dim`. `J₀(23)`: `K = ℚ`, group trivial, fixed `ℚ(√5)` = `E_A`, degree `2 = dim`. `11.a`: `ℚ = ℚ` | pass; follows from 8.1 descent at `L = k` tensored with `ℚ` |
| 8.2, "`E_A` is in general not `K`" and the new non-example Check | `J₀(23)`; `27.a` | `J₀(23)`: prime level, semistable, trivial character, so no inner twist and no CM: `K = ℚ`, `E_A = ℚ(√5)` (`T₂² + T₂ − 1 = 0`, discriminant 5). `27.a`: `K = ℚ(√−3)`, `E_A = ℚ` | pass; both directions of the mismatch shown (`[K:ℚ] < [E_A:ℚ]` and `>`) |
| New Check against the other Checks of 8.1–8.2 | `27.a` | 8.1 Check: nontrivial `σ` on `ℚ(√−3)` acts by conjugation on `ℤ[ζ₃]`, fixed `ℤ`; 8.2 computation Check: `endField = ℚ(√−3)`; new Check: fixed part `ℚ`. Consistent | pass |
| GL₂-type supplier contract, rewritten sentence | `J₀(23)` | contract: "`ℚ` and `ℚ(√5)`"; supplier §1.4 Check: `E_{J₀(23)} = ℚ(√5)`; 8.2: `K = ℚ` | pass |
| Chebotarev contract, general finite Galois case (10.2(iii)) | `ℚ(i)/ℚ`, `p ≤ 100`; `S₃` | `ℚ(i)`: 11 primes `≡ 1 mod 4`, 13 primes `≡ 3 mod 4`, `2` ramified: `0.44`, `0.52` against `1/2`. `S₃`: class sizes `1, 3, 2`, densities `1/6 + 1/2 + 1/3 = 1` | pass; pinned theorem takes any conjugacy class, density `#C/#G` |
| Description against head | diff against the merge base `e4921d5` | stated: 18 READMEs, 3 `Suggested.lean`, 21 files, 20 links, this folder 1 link; head: 18, 3, 21 (139/153 lines), this folder 16/11 lines in `README.md` only, 1 link | pass |

The rows of the previous reviews for untouched statements stand as in the previous review, of `80333b9`.

- Folder diff since `80333b9`: 25 lines, `README.md` only (8.2 statement, one Check of 8.2, the GL₂-type contract, the Chebotarev contract). No heading, layer or Lean declaration changed; layers at the merge base and at the head: 11 and 11. Changes outside the folder: only in the 17 other roadmap folders the pull request names as its own.
- Seeded sample: none of its fifteen targets lies in the changed passages (8.2 and two supplier contracts); source locators checked this round: 0 (the changed sentences cite no source locator).
- Library declarations opened at the Tau Ceti pin: 2 (`NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet`, `NumberTheory/Chebotarev/PrimeCounting/FrobeniusPrimeCount.lean:108`, for every `C : ConjClasses (L ≃ₐ[K] L)`; `AbelianVariety.End.baseChange : End A →+* End (A.baseChange L)`, `AlgebraicGeometry/AbelianVariety/End/BaseChange.lean:74`).
- Cross-roadmap citations resolved on main: EllipticCurveModularityPartIIGL2TypeAbelianVarieties §1.4 (heading at line 231, `E_A = End⁰_ℚ(A)` and the `J₀(23)` Check) and §1.5 (line 266); Chebotarev (archived) Layer 12 (line 495, applies `wienerIkehara`, line 515) and Layer 14 (line 612); Arithmetic Dirichlet Series (archived) Layer 9: Wiener–Ikehara (line 337).
- Automatic checks: the worker's all passed; rerun here, the only lines were the files of the sibling folders the pull request names as its own. Dependency check: `depcheck: 22 roadmaps, 115 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` of `Suggested.lean` gave 37 `declaration uses sorry` warnings and nothing else. No Lean declaration changed, so `#check @name` was not rerun; the worker's signature listing shows no lost binder.
- Overlaps: no other open pull request changes this roadmap; no dropped id, no second copy.

Overlap check: read CompactGroupsPartII (open), and AbelianSurfacesModularity, EllipticCurveModularityPartIIGL2TypeAbelianVarieties, CompactGroups (main); the change shares nothing new. Owners: `E_A`: the GL₂-type roadmap §1.4, cited here; `endField` and the Galois action on geometric endomorphisms: this roadmap (8.1–8.2); Chebotarev density: Chebotarev (archived), consumed here; Haar measure and `SU(2)`: CompactGroups.

Source independence: changed passages only: 4 changed passages compared with 0 sources (they cite two roadmaps on main and no source text; the wording is the roadmap's own); arrangement not compared (no layer added, removed or reordered); largest share FKRS12 by the earlier rough count, not recounted.

Research link: Layers 5–7 are the classifications of Fité–Kedlaya–Rotger–Sutherland (2012, genus 2) and Fité–Kedlaya–Sutherland (2023, threefolds); Layer 10 specialises Serre's L-function criterion and proves the CM cases (Deuring, Hecke). Rests on the README's summary and References.

## Not verifiable

- The description beyond the point where its quotation was cut (inside "Left for a human decision", item S4): not read.
- The description's repository-wide checker figures: not rerun outside this folder.

## Source issues

- none

## For the human reviewers

- **Licence.** `TauCetiRoadmap/SatoTateGroups/README.md` lines 1069 and 3068 cite the LMFDB file `lmfdb/sato_tate_groups/main.py` and its knowls for the generator and moment conventions of 5.5. The licence of that code and data was not read.
- **Not tested.** No review of this folder records a full comparison of wording and arrangement against FKRS12, the most cited source; this round's changed passages cite no source.
