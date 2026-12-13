# Review of AdelicImagesAndModularCurves (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed line repoints the ownership pointer for Serre's modularity conjecture in its strong form from SerreModularityByCompatibleSystems Layer S6 to §S6.3, the section this pull request creates in that supplier; I checked that the section exists at this head, states that theorem with hypotheses covering the reading in 3.4, and recomputed the instances below. Accepted, with no finding. Two small corrections do not block: five other citations of the same theorem still name the layer, contrary to a sentence of the description, and four supplier gaps are inherited from `main`. Nothing is left for a human to decide.

## C01 — Five citations of the strong form still name SMC Layer S6, so one sentence of the description does not hold for this README

The description says "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations". In this README that is true only of the changed line in Not owned here (line 2974). Five other citations are there for §S6.3's object alone and still cite the layer:

- the prose of 3.4 (line 1245, "SMC Layer S6, consumed");
- 3.4's *Needs:* line (line 1248);
- Layer 3's Dependencies (line 1380), which restates that need;
- the supplier contract (line 3201), which names the target `S6/strong-form-of-serre-conjecture` itself;
- the row "Serre's modularity conjecture, strong form" of the table Consumed, not redefined (line 3254), whose object column is §S6.3's title word for word.

Nothing breaks, because Layer S6 contains §S6.3. A reader who trusts the description will still expect these to name the section, and an implementer of 3.4 is told to wait for all of Layer S6 (the level-one case and the finiteness theorem included) when only §S6.3 is used. The smallest change is to write `SMC §S6.3` in place of `SMC Layer S6` at the five places, as line 2974 now does. If the layer citations are kept on purpose, the description could instead say that some citations naming a section's object were left as layer citations.

## C02 — Untouched text: four supplier gaps inherited from `main` (README, Supplier gaps, lines 3263–3297)

This change does not touch them; they are for a separate pull request. `gap:abelian-surface-open-image`, `gap:nebentypus-rank-zero`, `gap:x1-16-rational-points` and `gap:x1-18-rational-points` each leave a contract unsupplied. The repair is to state each one as a new section of its supplier and cite that section, or to state it here if it is special to this roadmap:

- the residual `Sp₄(𝔽_ℓ)` containment at the end of ArithmeticGaloisRepresentations Layer 7;
- the any-character rank-zero statement in EllipticCurveModularityPartII, right after the unit §6.0e in its group;
- the two genus-two point lists at the end of EffectiveDiophantineMethods Layer 3.

## Verified sound

Previous review (at 233ef48): it had no finding. Its C01 (layer citations of the strong form) is not repaired: lines 1245, 1248, 3201 and 3254 read as before, and line 1380 is a fifth; raised again as C01. Its C02 lies in untouched text and is repeated as C02. The folder's text is the same at both heads.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| SMC §S6.3 (strong form), cited by the changed line, read in 3.4 | `37.a1`, `ℓ = 2` | 2-division cubic `4x³−4x+1`, no rational root, discriminant `1024−432 = 592 = 2⁴·37`, non-square: image `S₃ = GL₂(𝔽₂)`; `#E(𝔽₂) = 5`, `a₂ = −2`; good at 2: `k = 2`, `N = 37` | newform `37.2.a.a` attains `(2, 37) = (2, N_E)`; agrees | none |
| SMC §S6.3, read in 3.4 | `11.a2`, `ℓ = 3` | mod-3 image surjective (3.4 Check: non-maximal primes `{5}`); `Δ = −11⁵`, `3 ∤ 5`: `N = 11`; good at 3: `k = 2` | `11.2.a.a` attains `(2, 11)`; agrees | none |
| Negative control: absolute irreducibility in §S6.3 and in 3.4's reading | `11.a2`, `ℓ = 5` | rational 5-torsion: reducible; `ord₁₁Δ = 5 ≡ 0 mod 5`: `N(ρ̄) = 1`; `k = 2`; `dim S₂(SL₂(ℤ)) = 0` | no newform has `(2, 1)`: the hypothesis is needed, and 3.4 keeps it ("when `ρ̄_{E,ℓ}` is absolutely irreducible") | none |
| Oddness at `ℓ = 2` in §S6.3 | `37.a1`, `ℓ = 2` | cubic discriminant `592 > 0`: three real roots, `ρ̄(c) = 1`; in characteristic 2, `det ρ̄(c) = 1 = −1` | §S6.3's "odd" holds; 3.4 needs no extra hypothesis | none |
| Changed line 2974: "strong form: SerreModularityByCompatibleSystems §S6.3" | supplier at this head, at the merge base and on `main` | head: `### S6.3 Serre's modularity conjecture, strong form`, slug `S6/strong-form-of-serre-conjecture`; base and `main`: same slug inside unsectioned Layer S6 | resolves at this head; the id comes with this pull request's own sectioning | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Not owned here, line 2974 (changed) | SerreModularityByCompatibleSystems §S6.3 | yes, at this head (supplier README line 382) | yes: continuous, odd, absolutely irreducible `ρ̄` arises from a newform of weight `k(ρ̄)`, level `N(ρ̄)` | ownership pointer, not a *Needs:* edge |
| same bullet, untouched | ArithmeticGaloisRepresentations §6.1 | yes ("The Tate module") | yes | unchanged by this pull request |
| same bullet, untouched | ArithmeticGaloisRepresentations §6.4 | yes ("Coefficients and images") | yes | unchanged |
| same bullet, untouched | AlgebraicModularFormsAndSerreWeights Layer 4 | yes ("The local Serre weight", §§4.1–4.3) | yes | unchanged |
| 3.4 *Needs:* (affected) | SMC Layer S6 | yes | yes, through §S6.3 | C01 |
| Layer 3 Dependencies, line 1380 (affected) | SMC Layer S6 | yes | yes, through §S6.3 | C01 |
| supplier contract, line 3201 (affected) | SMC Layer S6 (`S6/strong-form-of-serre-conjecture`) | yes, slug in §S6.3 | yes | C01 |

- Source locators checked: 0. The change carries no locator, the README flags no locator as unverified, and none of the fifteen seeded sample targets (0.1, 0.3, 1.3, 1.5, 2.3, 2.5, 2.8, 3.1, 4.3, 5.1, 5.2, 5.7, 5.9, 6.3, 6.5) lies in changed or affected text.
- Record: the merge-base README has 8 layers; the head keeps all 8 with their titles. No heading or Lean declaration is removed or added; `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 7 (table above).
- Dependency check: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed; the bare `import Mathlib` note is about form.
- `lake env lean` on `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean`: 25 `declaration uses 'sorry'` warnings, no other warning, no error.
- Outside the folder: 87 README files changed in all against `main`, each in a folder this pull request owns; no other file. The description's "against `main` it changes 87 READMEs" agrees.
- Overlap: trial merges of this head with `main` (72913d2), with #5337 and with #5417 are clean (0 conflicts each); no cited id is dropped by an open pull request. Downstream-use check not run (review of a change).

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, ArithmeticGaloisRepresentations, BianchiModularForms, EllipticCurveModularity. Objects shared and their owners: gonality, models and isolation applied to `X_H` — CanonicalModelsAndGonality owns the general theory and names this roadmap as the one applying it to modular curves; congruence subgroups as open subgroups of `GL₂(Ẑ)` — this roadmap, as NoncongruenceModularForms' ownership list says; adelic Tate modules and open-image predicates — ArithmeticGaloisRepresentations §§6.1, 6.4, cited here; BianchiModularForms and EllipticCurveModularity: nothing shared.

Source independence: changed passages only. One passage, the changed citation, compared with 0 sources: it carries no source wording and no locator, so nothing is shared. Contents not compared, since no layer is added, removed or reordered; locator shares not recounted.

Research link: the roadmap is the group theory and arithmetic behind Serre's open image theorem (Serre 1972), the ℓ-adic and adelic image classifications over `ℚ` of Rouse–Sutherland–Zureick-Brown (2022) and Zywina (2022), Mazur's torsion and isogeny theorems (1977) and isolated `j`-invariants (Bourdon–Ejder–Liu–Odumodu–Viray 2019). Rests on the README Summary and References.

## Not verifiable

- none

Automatic checks set aside as false positives: the listing of elaborated signatures reports a declaration named "," at line 23 of `Suggested.lean`, with a parse error; line 23 is prose inside the module docstring, not a declaration. It also reports that `adelicTateModule` lost `[CharZero F]` and `[IsSepClosed K]`; that is a definition whose type mentions neither, and the theorem `finrank_adelicTateModule` about it carries both.

## Source issues

- none

## For the human reviewers

- none
