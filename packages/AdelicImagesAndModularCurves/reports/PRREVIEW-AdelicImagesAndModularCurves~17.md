# Review of AdelicImagesAndModularCurves (pull request #4629 at f4a0a3a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `ff785d3`, with the title and description read against this head. The five remaining citations of Serre's modularity conjecture in its strong form now name SerreModularityByCompatibleSystems §S6.3, which exists at this head and states the theorem with the hypotheses that 3.4 uses; the description's sentence on section citations now holds for this README. Accepted, with no finding; one small correction (four supplier gaps inherited from `main`, in untouched text) does not block. Nothing is left for a human to decide.

## C01 — Untouched text: four supplier gaps inherited from `main` (README, Supplier gaps)

This change does not touch them; they are for a separate pull request. `gap:abelian-surface-open-image`, `gap:nebentypus-rank-zero`, `gap:x1-16-rational-points` and `gap:x1-18-rational-points` each leave a contract unsupplied. The repair is to state each one as a new section of its supplier and cite that section, or to state it here if it is special to this roadmap:

- the residual `Sp₄(𝔽_ℓ)` containment at the end of ArithmeticGaloisRepresentations Layer 7;
- the any-character rank-zero statement in EllipticCurveModularityPartII, right after the unit §6.0e in its group;
- the two genus-two point lists at the end of EffectiveDiophantineMethods Layer 3.

## Previous findings

The previous review (of `ff785d3`) had no finding (no R01). Its two small corrections:

- C01 (five citations of the strong form still named SMC Layer S6) — repaired: the prose of 3.4, its *Needs:* line, Layer 3's Dependencies, the supplier contract and the row of Consumed, not redefined all read "SMC §S6.3"; no "Layer S6" remains in the README.
- C02 (four inherited supplier gaps) — not repaired, untouched text: written again as C01.

The pull request's title and description, read against this head: the title describes the pull request; the folder's whole change against `main` is six repointings of "Layer S6" to "§S6.3", which the description's sentence "Citations elsewhere that name a single section's title or object now name that section" covers, and its entry "SerreModularityByCompatibleSystems: … S6 → 5" agrees with §§S6.1–S6.5 at this head. No sentence of the description is contradicted by this folder at this head, and the folder removes or renumbers no section, declaration or supplier. The description as quoted is cut inside its generated merge-order block; what follows the cut was not read.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| SMC §S6.3 (strong form) as read by 3.4's Serre invariants | `11.a2`, `ℓ = 11` | `Δ = −11⁵`, multiplicative at 11, `11 ∤ 5`: `k = ℓ+1 = 12`; unramified outside 11: `N(ρ̄) = 1`; mod-11 image surjective (non-maximal primes `{5}`) | level-1 weight-12 newform is `Δ`: `τ(2,3,5,7) = −24, 252, 4830, −16744 ≡ −2, −1, 1, −2 mod 11 = a₂, a₃, a₅, a₇`; `(11, 12, 1) ≠ (2, 11)` is a Serre invariant | none |
| same | `11.a2`, `ℓ = 7` | good at 7: `k = 2`; `7 ∤ ord₁₁Δ = 5`: `N = 11`; irreducible | `11.2.a.a` attains `(2, 11) = (2, N_E)`: not listed; agrees | none |
| Negative control: absolute irreducibility in §S6.3 and 3.4 | `11.a2`, `ℓ = 5` | rational 5-torsion: reducible; `5 ∣ ord₁₁Δ`: `N = 1`, `k = 2`; `dim S₂(SL₂(ℤ)) = 0` | no newform has `(2, 1)`; 3.4 keeps "when `ρ̄_{E,ℓ}` is absolutely irreducible" | none |
| Weight bound of §S6.3 against the first row | `ℓ = 11`, `k = 12` | `2 ≤ 12 ≤ ℓ² − 1 = 120` | within the bound | none |
| CM locators of 3.4 (sample target, untouched text) | `j = 1728`, `ℓ ≥ 3`; `j = 0`, `ℓ > 3` | Theorem 1.2(4): `ℓ ∤ 2Δ_K f = 2·(−4)·1` gives the full normaliser; Theorem 1.4(2),(3): proper images `⟨C³, c⟩` and `a/b` a cube, index 3 | README's two statements follow | none |

The rows for untouched statements stand as in the previous review, of `ff785d3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 prose and *Needs:* (changed) | SerreModularityByCompatibleSystems §S6.3 | yes, at this head (`### S6.3 Serre's modularity conjecture, strong form`) | yes: continuous, odd, absolutely irreducible `ρ̄ : G_ℚ → GL₂(𝔽̄_p)` arises from a newform of weight `k(ρ̄)`, level `N(ρ̄)` | the id comes with this pull request's own sectioning; on `main` the same target stands unsectioned in Layer S6 |
| 3.4 *Needs:* (changed line) | ArithmeticGaloisRepresentations §3.3 | yes ("Weil–Deligne and global conductors") | yes | wording unchanged |
| 3.4 *Needs:* (changed line) | AlgebraicModularFormsAndSerreWeights §§4.1–4.3 | yes (tame inertia alternatives, tame and wild weight tables); §7.6 exists | yes | wording unchanged |
| Layer 3 Dependencies (changed) | SMC §S6.3 | yes | yes | restates 3.4's need |
| Supplier contract (changed) | SMC §S6.3 (`S6/strong-form-of-serre-conjecture`) | yes, the slug is §S6.3's | yes | |
| Consumed, not redefined (changed row) | SMC §S6.3 | yes | yes: the row's object is the section's title | |
| Not owned here (changed against `main`) | SerreModularityByCompatibleSystems §S6.3 | yes | yes | ownership pointer |

- Source locators checked: 3, all in the sampled target 3.4 (Serre 1972 §4.5, `serre1972` line 1690; Lozano-Robledo Theorem 1.2(4) and Theorem 1.4, `lozano2018` lines 113 and 136). The other fourteen sampled targets lie outside the changed text; the README flags no locator as unverified.
- Library declarations opened: `GeometricEnd` and `HasGeometricCM` of 3.4's *Needs:* line, found in the pinned Tau Ceti (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Hom/ComplexMultiplication.lean`, `…/Frobenius/Endomorphism/GeometricOrder.lean`).
- Cross-roadmap citations resolved: 7 (table above).
- Record: the merge-base README has 8 layers; the head keeps all 8 with their titles; no heading or Lean declaration removed or added; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 29 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed; the bare `import Mathlib` note is about form.
- `lake env lean` on `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean`: 25 `declaration uses 'sorry'` warnings, no other warning, no error.
- Outside the folder: against `main` the pull request changes 87 README files and the `Suggested.lean` of CurvesOverFiniteFields and of StringOrientation, each in a folder the pull request owns and reviewed there. The one other open pull request changing this folder (the marking of core roadmaps) merges cleanly with this head; no cited id is dropped by an open pull request. Downstream-use check not run (incremental re-review).

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, BianchiModularForms, ArithmeticGaloisRepresentations, EllipticCurveModularity. Objects shared and their owners, unchanged by this change: gonality, models and isolation applied to `X_H` — CanonicalModelsAndGonality owns the general theory; congruence subgroups as open subgroups of `GL₂(Ẑ)` — this roadmap; adelic Tate modules and open-image predicates — ArithmeticGaloisRepresentations §§6.1, 6.4, cited here; BianchiModularForms and EllipticCurveModularity: nothing shared.

Source independence: changed passages only. Five changed passages (each a citation of a supplier section) compared with 0 sources: they carry no source wording and no locator, so nothing is shared; the three locators of 3.4 checked against 2 sources (`serre1972`, `lozano2018`) share no wording. Contents not compared, since no layer is added, removed or reordered; locator shares not recounted.

Research link: the roadmap is the group theory and arithmetic behind Serre's open image theorem (Serre 1972), the ℓ-adic and adelic image classifications over `ℚ` of Rouse–Sutherland–Zureick-Brown (2022) and Zywina (2022), Mazur's torsion and isogeny theorems (1977) and isolated `j`-invariants (Bourdon–Ejder–Liu–Odumodu–Viray 2019). Rests on the README Summary and References.

## Not verifiable

- none

Automatic checks set aside as false positives: the listing of names found nowhere reports nineteen dotted names such as `ec.q.serre_invariants` and `modcurve.point_degree` as Lean names; they are identifiers of LMFDB knowls quoted in code font, not declarations. The listing of elaborated signatures reports that `adelicTateModule` lost `[CharZero F]` and `[IsSepClosed K]`; that is a definition whose type mentions neither, and the theorem `finrank_adelicTateModule` about it carries both.

## Source issues

- none

## For the human reviewers

- none
