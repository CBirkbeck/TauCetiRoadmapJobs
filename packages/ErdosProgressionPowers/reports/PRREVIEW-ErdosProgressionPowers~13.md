# Review of ErdosProgressionPowers (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. Two citations change from EllipticCurves Layer 8 to §8.4, in §1.1 and in the Tau Ceti supplier contract. §8.4 is the section of that layer that names the semistable algorithmic–Artin comparison as its milestone, so the citations are correct, and no statement or Lean declaration changes. Every supplier citation of §1.1's *Needs:* line was resolved, and the build, the probe and the dependency check are clean. Accepted with no finding, one small correction and no format note. Nothing is left for a human to decide.

## C01 — Three citations of single sections still name a layer, although the description says such citations now name the section

The description says: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations." In this folder the change narrows two citations of the semistable comparison to §8.4. Three other citations still name the layer although each names a single section's object or title:

- Scope and ownership, line 1554: "Layer 8 owns the semistable algorithmic–Artin conductor comparison".
- The EllipticCurves supplier contract, lines 1779–1780: "Layer 8’s semistable algorithmic–Artin conductor comparison (the Szpiro block)". That object is EllipticCurves §8.4 at this head.
- The EllipticCurveModularity contract, line 1813: "R29.3's “The newform of an elliptic curve,”". This pull request makes that title §R29.3.5, and it already cites it that way in EllipticCurveModularityPartII.

All three are still true, because a layer citation reaches every section. The fix is to write "§8.4" in the first two and "§R29.3.5" in the third, so that the README names one place for each object. If the layer citations are meant to stay, the description's sentence would need "most citations" instead.

## Previous findings

The previous review (of an earlier pull request on this roadmap) had no findings. Its four small corrections are repaired in the text this pull request inherits from `main`:
- C01: §1.7 now says `deletionLevel` "is the rendering of the deletion level on the pinned carriers that EllipticCurveModularityPartII §2.2 defines, restated locally".
- C02: the *Needs:* line of §0.9 now cites AnalyticNumberTheoryPartI §§0.3–0.5, 0.16, 0.25 and 3.1, without §§0.8 and 0.19–0.20.
- C03: the second bullet of §1.7 now says that the prime-to-ell part of `deletionLevel` is the residual conductor, and that the two are equal exactly when ell does not divide `deletionLevel`.
- C04: the three inner locators of §6.4 now read "an elementary step of this roadmap toward the finiteness consequence at BS20, §1, p. 357".

The previous N01 concerned the other pull request's description.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| EllipticCurves §8.4, semistable algorithmic–Artin comparison (cited by §1.1 and the Tau Ceti contract) | 11a1 at 11 (I₅) | Ogg v−m+1 = 5−5+1 = 1; Artin codim V^I + Sw = 1+0 = 1 | agree |
| same | Y²=X(X−1)(X+3) (24a1, the first family at n=d=1) at 3 and 5 | at 3: v₃(Δ)=v₃(2304)=2, v₃(c₄)=v₃(208)=0, so I₂: Ogg 1 = Artin 1; at 5 good: 0 = 0 | agree |
| same, boundary | the same curve at 2 | additive: Ogg 8−6+1 = 3 = f₂ of conductor 24. Outside the semistable case; §5.3e of NeronModels supplies it | sentence "only at semistable primes" true |
| Tau Ceti contract: the pinned conductor is not identified with the Artin conductor | `WeierstrassCurve.algorithmicConductor` docstring | the docstring says the identification with the ramification-theoretic conductor "is not made here" | true |
| Tau Ceti contract: Ogg via NeronModels §5.3e | y²=x³−x over ℚ₂ | v(Δ_min)=6, f=5, m=2: 6 = 5+2−1 | true |
| §1.1, changed paragraph: BS20 §2 (3), §3.2 Lemmas 3.4–3.5 | Δ of E_i; level bound | 16(κA)²(4κ²d²−4κA) = −64κ³A²B, using A−B=κd²; M_i ≤ 2⁷·3⁵·k⁴·e^{2.000162k}, as in §1.8 | numbering and content agree |
| Headline theorems of §§1.9, 1.12, 2.7, 6.2, 6.3 (two), 6.5, 7.1 | one-tactic probe `first \| rfl \| simp \| omega \| infer_instance` | 8 of 8 fail (lines 143, 167, 193, 206, 212, 219, 228, 240) | no padding; file unchanged by the PR |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | EllipticCurves Layers 2–4 | yes, at head | yes: torsion and Tate module; Hasse bound; reduction and Tate's algorithm | layer citations; this PR sections Layer 3 |
| §1.1 | EllipticCurves §8.4 | yes, at head | yes: names the semistable algorithmic–Artin comparison (exponents 0 and 1) as its milestone | changed from Layer 8; EllipticCurveModularity R29.4 places it there too |
| §1.1 | NeronModelsAndSemistableAbelianVarieties §§5.3g–5.3h | yes, main | yes: f=0/1, f₂≤8, f₃≤5; a(E[ℓ]) and the ℓ≥5 deletion formula | |
| §1.1 | EllipticCurveModularity R29.3, R29.4, R29.6 | yes, layers at head | yes: §R29.3.5 newform of E; level equals conductor; modularity | this PR splits R29.3 into §§R29.3.1–R29.3.5 |
| §1.1 | SerreWeightAndLevelOptimisation §§6.1–6.3 | yes, main | yes: M₀, residual newform, good and removed-prime congruences | |
| §1.1 | AutomorphicGaloisRepresentations §1.5 | yes, at head | yes: rank-two realization, cyclotomic determinant, unramified outside Nℓ | this PR changes only its *Needs:* line |
| §1.1 | EtaleCohomologyFoundations §F.4.0 | yes, main | yes: stable lattices of continuous representations | |
| §1.1 | ArithmeticGaloisRepresentations §1.9, §§3.1–3.3 | yes, main | yes: reduction and residual semisimplification; Swan, Artin, global conductors | |
| §1.1 | WeightsInEtaleCohomology R34.5–R34.6 | yes: Layers 5 and 6 at head | yes: §6.1 `newform_ramanujan`, the bound for all embeddings, every level, k≥2 | this PR changes 3 unrelated lines |
| §1.1 | ModularForms Layers 2–4, 8, 10 | yes, main | yes: Hecke and newforms; §8.2 coefficient-field embeddings; dimension formulas | |
| §1.1 | EllipticCurveModularityPartII §§1.4–1.8, 2.2, 4.7, 5.4–5.5 | yes, at head | yes: Martin bound, F♯/G♯/H♯, removed-prime bound, Kraus realization, irreducibility | this PR changes one unrelated line |
| Tau Ceti contract | EllipticCurves §8.4 | yes, at head | yes, at semistable primes only, as the sentence says | changed from Layer 8 |

- Source locators checked against the text: BS20 §2 equation (3), §3.1 Lemma 3.2, §3.2 Lemmas 3.4–3.5, Theorem 4 and Lemma 5.1 (the cache holds arXiv v1). Seeded sample: none of its fifteen targets lies in a changed or affected passage.
- Library declarations opened at the Tau Ceti pin: `WeierstrassCurve.algorithmicConductor` (`TateAlgorithm/Reduction/Conductor.lean` line 103, module docstring), `WeierstrassCurve.minimalDiscriminantIdeal` (`MinimalModel/DiscriminantIdeal.lean` line 182), `TauCeti.inertiaSubgroup` (`LocalField/Unramified/Inertia/Basic.lean` line 122), `TauCeti.wildInertiaSubgroup` (`LocalField/WildInertia/Basic.lean` line 161), `TauCeti.LocalFieldsRamification.lowerRamificationGroup` (`LocalField/RamificationGroup.lean` line 119) and `upperRamificationGroup` (`LocalField/Herbrand/Basic.lean` line 294).
- Cross-roadmap citations resolved: 12 rows above (six suppliers at this head, five on `main`). The overlap report lists no id this README cites that an open pull request drops. #5417 also changes this folder and merges cleanly with this one.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` gives exactly eight `declaration uses sorry` warnings (lines 141, 155, 184, 201, 209, 215, 224, 237) and no error. The file is unchanged since the merge base.
- Automatic checks: all passed. Their one note, the bare `import Mathlib`, is never a finding. No file changes outside the folders this pull request owns.
- Downstream use, for the clause the changed text serves ("the conductor of F_a is the norm of its algorithmic conductor", §1.12). Its providers are Tau Ceti `WeierstrassCurve.algorithmicConductor` and NeronModelsAndSemistableAbelianVarieties §5.3e (Ogg in every residue characteristic). EllipticCurves §8.4 covers the semistable primes only; no clause is left unprovided.

Overlap check: read EllipticCurveModularityPartII (main and the heads of #5337, #5277, #5417), EllipticLegendreCharacterInterfaces and AnalyticNumberTheoryPartI. The changed text's objects have one owner each: the semistable algorithmic–Artin comparison has EllipticCurves §8.4, and EllipticCurveModularity R29.4 points there too. Ogg's formula has NeronModelsAndSemistableAbelianVarieties §5.3e. Nothing has two owners.

Source independence: 3 changed passages compared with 1 source (BS20 §2 and §3.2, the locators of the changed paragraph), none shared (changed passages only); largest share BS20, 71 of 118 source mentions; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 0–6 prove Bennett–Siksek (2020), Theorem 2, under four explicit prime estimates, with Granville's argument of its §12. They give fixed-length finiteness through Darmon–Granville (1995), Corollary 2.1, and Faltings (1983). Layer 7 proves Erdős–Selfridge (1975). This rests on the README's summary and on BS20 as read.

## Not verifiable

- BS20 printed page numbers (pp. 358–359, 362–363 in the changed paragraph of §1.1): the cache holds arXiv v1, whose pages differ from the published version. Only the equation, section and lemma numbers were checked.
- Kraus1997 (§1.1, an unchanged paragraph): not opened; outside the changed passages.

## Source issues

- **Error** in BS20 at Lemma 3.2, §3.1 (arXiv v1, p. 6): the source gives the discriminant of Y²=X(X−a)(X+c) as 64(abc)²; it should be 16(abc)², the discriminant of a cubic with roots 0, a, −c; affects nothing.

## For the human reviewers

- none
