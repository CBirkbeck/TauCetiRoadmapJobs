# Review of SatoTateGroups (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. The one change repoints the Chebotarev supplier link to the archived roadmap. The new link resolves, and the Layers 14 and 12 it cites there say what the bullet claims. The build, the dependency check and every automatic check pass. There are no findings. There are three small corrections and no format notes. Two corrections are about untouched text and belong in a separate pull request; the more serious of these is the identification in 8.2 of `endField A` with the field `E_A` of the GL₂-type roadmap, which is false. The third asks that the description's diff count be corrected. Two questions are left for the human reviewers: a licence and an untested source comparison.

## C01 — Untouched text: 8.2, its compatibility Check and the GL₂-type supplier contract identify `endField A` with `E_A = End⁰_ℚ(A)`, and for `J₀(23)` the two differ

An implementer is asked to prove a false comparison. 8.2 (line 1597) says that for a `ℚ`-simple `GL₂`-type variety its field "is the endomorphism field of *Abelian varieties of GL₂-type* §1.4; prove the two agree". The Check at line 1615 and the contract at lines 2824–2827 repeat this. But 8.2's `endField A` is an intermediate field of `k̄/k`: the smallest one over which every geometric endomorphism is defined. EllipticCurveModularityPartIIGL2TypeAbelianVarieties §1.4 defines `E_A` as `End⁰_ℚ(A)`, the endomorphism algebra, and its own Check gives `E_{J₀(23)} = ℚ(√5)`.

`J₀(23)` belongs to a newform with no CM and no inner twist (trivial character, prime level 23). So `End⁰(J₀(23)_ℚ̄) = ℚ(√5)` is already defined over `ℚ`, and `endField J₀(23) = ℚ ≠ ℚ(√5)`. For `11.a` both are `ℚ`, which hides the mismatch.

The true relation would be: `End⁰(A)` over `k` is the subalgebra of `End⁰(A_k̄)` fixed by `Gal(endField A / k)` (descent, 8.1). For a `ℚ`-simple `GL₂`-type variety over `ℚ` this fixed algebra is §1.4's `E_A`. A Check that separates the two objects: `endField J₀(23) = ℚ` while `E_{J₀(23)} = ℚ(√5)`.

## C02 — Untouched text: the Chebotarev contract (lines 2849–2851) mentions only quadratic extensions, though the roadmap uses Chebotarev for other extensions too, and its "(Layer 12)" reads as a layer that Arithmetic Dirichlet Series does not have

A reader who checks the contract against its uses finds less in it than the roadmap consumes. 10.2(iii) (line 2301) applies Chebotarev Layer 14 to an arbitrary finite `Gal(L/k)`. The joint CM case (line 2456) uses Chebotarev for the field cut out by a finite-order character `ε`. Only 10.6 needs the quadratic case. The supplier is general: `NumberField.Chebotarev.hasNaturalDensity_frobeniusPrimeSet` (`TauCeti/NumberTheory/Chebotarev/PrimeCounting/FrobeniusPrimeCount.lean:108`) gives density `#C/#Gal(L/K)` for every finite Galois `L/K`. Nothing stated is false.

Separately, "`wienerIkehara` it consumes from Arithmetic Dirichlet Series (Layer 12)" can be read as Arithmetic Dirichlet Series Layer 12. That roadmap has Layers 0–10, and Wiener–Ikehara is its Layer 9. The Layer 12 meant is Chebotarev's.

Suggested wording: "natural density of the primes with prescribed Frobenius class in a finite Galois extension (Layer 14; quadratic in 10.6), and the Tauberian theorem `wienerIkehara` of Arithmetic Dirichlet Series Layer 9, which Chebotarev Layer 12 applies".

## C03 — The description's diff size is not that of this head

The description asks a human to read "the diff (64 insertions, 40 deletions)". Against `e4921d5`, the pull request's merge base and the base the description names, the 18 changed READMEs total 60 insertions and 37 deletions. The words "(60 insertions, 37 deletions)" would be right.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| Changed line: link to Chebotarev | path from `TauCetiRoadmap/SatoTateGroups/` | `../../Completed/Chebotarev/README.md` → `Completed/Chebotarev/README.md`: exists; old `TauCetiRoadmap/Chebotarev/README.md`: absent; Layer 14 at :612, Layer 12 at :495 | pass |
| Chebotarev Layer 14, quadratic case (cited) | `K = ℚ`, `L = ℚ(i)`, `p ≤ 100` | `#C/#G = 1/2` per class; 11 split (`p ≡ 1 mod 4`), 13 inert, `2` ramified excluded: `11/25 = 0.44`, `13/25 = 0.52`; denominator all primes (`NaturalDensity.lean:96`) | pass |
| 10.6 consumer of the cited density | `y² = x³ − x`, CM by `ℚ(i)` | inert `p = 3`: 4 points, `a_3 = 0`; inert `p = 7`: 8 points, `a_7 = 0`; split `p = 5`: 8 points, `a_5 = −2`; trace-zero density `1/2` = split density `1/2` | pass |
| 10.2(iii) consumer (C02) | `L` = splitting field of `x³ − 2`, `G = S₃` | class densities `1/6, 1/2, 1/3`, sum `1`; not a quadratic extension, covered by the pinned general theorem | contract understates (C02) |
| `wienerIkehara` (cited, C02) | `a = Λ`, `κ = 1` | hypotheses `a ≥ 0`, sum on `Re s > 1`, `G` continuous on `Re s ≥ 1`, `G = F − κ/(s−1)` give `ψ(x)/x → 1`; `SharpCutoff.lean:300`; ADS Layer 9 (:337), ADS has Layers 0–10 | pointer reads wrong (C02) |
| 8.2 vs GL₂-type §1.4 (C01) | `J₀(23)`; `11.a` | `J₀(23)`: `endField = ℚ`, `E_A = ℚ(√5)`, `[E_A:ℚ] = 2 = dim`; `11.a`: both `ℚ` | false identification (C01) |
| Description vs head (C03) | numstat against `e4921d5` | 60/37 vs stated 64/40; 18 READMEs = 18; link counts `3+1+1+3+1+1+1+9 = 20`; this folder: 1 link; no `Suggested.lean` in the diff | count wrong (C03) |

- Folder diff since `e4921d5`: 1 line changed (1 insertion, 1 deletion), `README.md` only. Outside the 18 folders the pull request names: nothing. Layers at the merge base and at the head: 11 and 11; none removed or retitled.
- Previous review (of the folder at `1cfaaba`): no finding outstanding. Its unposted remark on `endField A` is raised here as C01.
- Seeded sample: none of its fifteen targets lies in the changed or affected text, so none was checked this round.
- Library declarations opened at the Tau Ceti pin: 3: `FrobeniusPrimeCount.lean:108`, `ArithmeticDirichletSeries/NaturalDensity.lean:96`, `LSeries/WienerIkehara/SharpCutoff.lean:300`.
- Cross-roadmap citations resolved: Chebotarev Layers 12 and 14, Arithmetic Dirichlet Series Layer 9 (both archived on main), EllipticCurveModularityPartIIGL2TypeAbelianVarieties §1.4 (main). All 15 relative links in the README (10 targets) resolve.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 366 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` of `Suggested.lean` exited 0 with 37 `declaration uses sorry` warnings and nothing else. No Lean declaration changed, so `#check @name` was not rerun; the worker's signature listing shows no lost binder.
- Overlaps: no other open pull request changes this roadmap; no dropped id, no second copy.

Overlap check: read AbelianSurfacesModularity, SiegelModularForms, CompactGroupsPartII (open), and EllipticCurveModularityPartIIGL2TypeAbelianVarieties, CompactGroups, AdelicImagesAndModularCurves (main). The change shares nothing new. Owners:
- Chebotarev density: Chebotarev (archived), consumed here and by GL2Type and AdelicImagesAndModularCurves.
- Sato–Tate groups and Galois endomorphism types: owned here, consumed by AbelianSurfacesModularity, SiegelModularForms and AdelicImagesAndModularCurves.
- `E_A`: GL2Type §1.4 (see C01).
- Haar measure, Peter–Weyl and `SU(2)`: CompactGroups.

Source independence: changed passages only: 1 changed line (a relative link), no source wording in it; 0 passages compared; arrangement not compared (no layer added, removed or reordered); largest share FKRS12 by a rough count, not recounted as locators this round.

Research link: Layers 5–7 are the classifications of Fité–Kedlaya–Rotger–Sutherland (2012, genus 2) and Fité–Kedlaya–Sutherland (2023, threefolds). Layer 10 specialises Serre's L-function criterion and proves the CM cases (Deuring, Hecke). AbelianSurfacesModularity consumes §§8.7, 9.1–9.10. Sources: the README's summary and References.

## Not verifiable

- The description's repository-wide checker figures (broken links 28 → 8, unmatched citations 710 → 710): not rerun outside this folder; only this folder's links were checked.

## Source issues

- none

## For the human reviewers

- **Licence.** `TauCetiRoadmap/SatoTateGroups/README.md` lines 1069 and 3063 cite the LMFDB file `lmfdb/sato_tate_groups/main.py` and its knowls for the generator and moment conventions of 5.5. The licence of that code and data was not read.
- **Not tested.** No review of this folder records a full comparison of wording and arrangement against FKRS12, the most cited source; this round compared only the changed line.
