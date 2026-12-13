# Review of AdelicImagesAndModularCurves (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed line repoints the ownership pointer for Serre's modularity conjecture in its strong form from SerreModularityByCompatibleSystems Layer S6 to its new §S6.3. That section, which this pull request creates by sectioning the supplier, states exactly that theorem, with hypotheses that cover the reading in 3.4. Accepted, with no finding. Two small corrections do not block: four other citations of the same theorem still name the layer, contrary to a sentence of the description, and four supplier gaps are inherited from `main`. Nothing is left for a human to decide.

## C01 — Four citations of the strong form still name SMC Layer S6, so one sentence of the description does not hold for this README

The description says "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". In this README that is true only of the changed line in Not owned here (line 2974). Four other citations name §S6.3's object and still cite the layer:

- the prose of 3.4 (line 1245, "SMC Layer S6, consumed");
- 3.4's *Needs:* line (line 1252);
- the supplier contract (line 3201), which names the target `S6/strong-form-of-serre-conjecture` itself;
- the row "Serre's modularity conjecture, strong form" of the table Consumed, not redefined (line 3254), whose object column is §S6.3's title word for word.

Nothing breaks, because Layer S6 contains §S6.3. A reader who trusts the description will still expect these four to name the section. The smallest fix is to write `SMC §S6.3` in place of `SMC Layer S6` at the four places, as line 2974 now does. If the layer citations are kept on purpose, the description could instead say that some citations naming a section's object were left as layer citations.

## C02 — Untouched text: four supplier gaps inherited from `main` (README, Supplier gaps, lines 3263–3297)

This change does not touch them; they are for a separate pull request. `gap:abelian-surface-open-image`, `gap:nebentypus-rank-zero`, `gap:x1-16-rational-points` and `gap:x1-18-rational-points` each leave a contract "to be provided". At `main` no supplier states any of them yet: the two genus-two point lists occur only in this README, and EllipticCurveModularityPartII §6.0e still carries its trivial-character hypothesis. The fix is to state each one as a new section of its supplier and cite that section, or to state it here if it is special to this roadmap:

- the residual `Sp₄(𝔽_ℓ)` containment at the end of ArithmeticGaloisRepresentations Layer 7;
- the any-character rank-zero statement in EllipticCurveModularityPartII, right after the unit §6.0e in its group;
- the two genus-two point lists at the end of EffectiveDiophantineMethods Layer 3.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| SMC §S6.3 (strong form), cited by the changed line, read in 3.4 | `37.a1`, `ℓ = 2` | 2-division cubic `4x³−4x+1`, discriminant `592 = 2⁴·37`, non-square: image `S₃ = GL₂(𝔽₂)`; `ord₃₇Δ = 1`: `N = 37`; `a₂ = −2 ≡ 0`: `k = 2` | newform `37.2.a.a` attains `(2, 37) = (2, N_E)`; agrees | none |
| SMC §S6.3, read in 3.4 | `11.a2` (Cremona `11a1`), `ℓ = 3` | image surjective (non-maximal primes `{5}`, 3.4 Check); `Δ = −11⁵`, `3 ∤ 5`: `N = 11`; `a₃ = −1`, ordinary: `k = 2` | `11.2.a.a` attains `(2, 11)`; agrees | none |
| Negative control: absolute irreducibility in §S6.3 and in 3.4's reading | `11.a2` (Cremona `11a1`), `ℓ = 5` | reducible (rational 5-torsion); `ord₁₁Δ = 5`, divisible by 5: `N(ρ̄) = 1`; good at 5: `k = 2`; `S₂(SL₂(ℤ)) = 0` | no newform has `(2, 1)`: the hypothesis is needed, and 3.4 keeps it | none |
| Oddness at `ℓ = 2` in §S6.3 | `37.a1`, `ℓ = 2`, `Δ > 0` | three real 2-torsion points, so `ρ̄(c) = 1`; ClassicalSerreModularity Conventions: oddness automatic in characteristic 2 | §S6.3 applies; 3.4 needs no extra hypothesis | none |
| Changed line 2974: "strong form: SerreModularityByCompatibleSystems §S6.3" | head and merge base of the supplier | head: `### S6.3 Serre's modularity conjecture, strong form`, slug `S6/strong-form-of-serre-conjecture`; base: same slug inside unsectioned Layer S6 | resolves; the id comes with this pull request's own sectioning | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Not owned here, line 2974 (changed) | SerreModularityByCompatibleSystems §S6.3 | yes, at this head (supplier README line 382) | yes: continuous, odd, absolutely irreducible `ρ̄` arises from a newform of weight `k(ρ̄)`, level `N(ρ̄)` | ownership pointer, not a *Needs:* edge |
| same bullet, untouched | ArithmeticGaloisRepresentations §6.1 | yes, `main` | yes, Tate modules and the adelic action | unchanged by this pull request |
| same bullet, untouched | ArithmeticGaloisRepresentations §6.4 | yes, `main` | yes, *IsPGaloisGeneric*, *IsGaloisGeneric* with finite index and base change | unchanged |
| same bullet, untouched | AlgebraicModularFormsAndSerreWeights Layer 4 | yes, `main` ("The local Serre weight", §§4.1–4.3) | yes | unchanged |
| 3.4 *Needs:* (affected) | SMC Layer S6 | yes | yes, through §S6.3 | C01 |
| supplier contract, line 3201 (affected) | SMC Layer S6 (`S6/strong-form-of-serre-conjecture`) | yes, slug in §S6.3 | yes | C01 |

- Source locators checked: 0. The change carries no locator, and none of the fifteen seeded sample targets (0.1, 0.4, 1.1, 1.3, 2.3, 2.8, 3.6, 4.2–4.4, 5.3, 5.4, 6.4, 6.6, 7.1) lies in changed or affected text.
- Record: the merge-base README has 8 layers; the head keeps all of them with their titles. No heading or Lean declaration is removed or added, and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 6 (table above). The strong form has a single owner: EllipticCurveModularityPartIIGL2TypeAbelianVarieties, GlobalGaloisDeformationsPartII and AutomorphicCongruences also cite SerreModularityByCompatibleSystems for it.
- Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed. The bare `import Mathlib` note is about form.
- `lake env lean` on `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean`: 25 `declaration uses 'sorry'` warnings, no error.
- Outside the folder: 87 README files changed in all, each in a folder this pull request owns; no other file.
- Overlap: #5337 and #5417 also change this README and merge cleanly with this head; no cited id is dropped by any open pull request. Downstream-use check not run (review of a change).

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, BianchiModularForms, ArithmeticGaloisRepresentations, EllipticCurveModularityPartII. The objects they share with this roadmap, with their owners:

- the modular-curve dictionary at `X_H`: this roadmap, as CanonicalModelsAndGonality's Not owned here says;
- the coset invariants of finite-index subgroups of `PSL₂(ℤ)`: NoncongruenceModularForms, cited here;
- congruence subgroups as open subgroups of `GL₂(Ẑ)`: this roadmap, as NoncongruenceModularForms says;
- adelic Tate modules and the open-image predicates: ArithmeticGaloisRepresentations §§6.1, 6.4, cited here;
- the isogeny and rank-zero theorems: EllipticCurveModularityPartII §§5.0a–6.0f, cited here;
- BianchiModularForms: nothing shared.

Source independence: changed passages only. One passage, the changed citation, was compared with 0 sources: it carries no source wording and no locator, so nothing is shared. Contents were not compared, since no layer is added, removed or reordered. Mentions in the README are led by the LMFDB knowls (42) and Mazur (26); these were not recounted as locators.

Research link: the roadmap is the group theory and arithmetic behind Serre's open image theorem (Serre 1972), the ℓ-adic and adelic image classifications over `ℚ` of Rouse–Sutherland–Zureick-Brown (2022) and Zywina (2022), Mazur's torsion theorem (1977) and isolated `j`-invariants (Bourdon–Ejder–Liu–Odumodu–Viray 2019). This rests on the README Summary and its References.

## Not verifiable

- none

Automatic checks set aside as false positives: the listing of elaborated signatures reports a declaration named "," at line 23 of `Suggested.lean` that lost a binder, with a parse error after it. Line 23 is prose inside the module docstring ("…Kenku's theorem, and the order of…"), not a declaration.

## Source issues

- none

## For the human reviewers

- none
