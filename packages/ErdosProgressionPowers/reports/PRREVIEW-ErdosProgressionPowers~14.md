# Review of ErdosProgressionPowers (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. Three citations change from EllipticCurves Layer 8 to §8.4: two in §1.1 (its text and its *Needs:* line) and one in the Tau Ceti supplier contract. §8.4 is the section of that layer that names the semistable algorithmic–Artin comparison as its milestone, so the citations are correct; no statement and no Lean declaration changes. Every supplier citation of §1.1's *Needs:* line was resolved again at this head, and the build, the one-tactic probe and the dependency check are clean. Accepted with no finding, one small correction (carried over from the previous review, not repaired) and no format note. Nothing is left for a human to decide.

## C01 — Three citations of a single section's object still name the layer, and the description has no entry saying so

The description says: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise; the rest stay layer citations". It has no entry for ErdosProgressionPowers, so a reader expects every such citation in this folder to name its section. Three do not:

- Scope and ownership, line 1554: "Layer 8 owns the semistable algorithmic–Artin conductor comparison".
- The EllipticCurves supplier contract, lines 1779–1780: "Layer 8’s semistable algorithmic–Artin conductor comparison (the Szpiro block)". At this head that object is EllipticCurves §8.4, as §1.1 now cites it.
- The EllipticCurveModularity contract, line 1814: "R29.3's “The newform of an elliptic curve,”". This pull request makes that title §R29.3.5.

All three remain true, since a layer citation reaches every section of the layer. The smallest change is either to write "§8.4" in the first two and "§R29.3.5" in the third, or to add an entry to the description: "ErdosProgressionPowers: no layer is divided; its citations of EllipticCurves Layer 8 in §1.1 and the Tau Ceti contract name §8.4; the scope paragraph and the contracts under “From EllipticCurves” and “From EllipticCurveModularity” stay layer citations."

## Previous findings

The previous review, of this folder at 233ef48, had no finding. The folder is unchanged since that head. Its one small correction, C01 above, is not repaired: lines 1554, 1779–1780 and 1814 read as before, and the description, which now carries the clause "except where an entry below says otherwise", has no entry for this roadmap.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| EllipticCurves §8.4, semistable algorithmic–Artin comparison (cited by §1.1 and the Tau Ceti contract) | 11a1 at 11 (I₅) | Ogg v−m+1 = 5−5+1 = 1; Artin codim V^I + Sw = 1+0 = 1 | agree |
| same | Y²=X(X−1)(X+3) at 3 and 5 | Δ=16·(1·4·3)²=2304=2⁸·3², c₄=16·13=208: at 3, I₂, Ogg 2−2+1=1 = Artin 1; at 5 good, 0 = 0 | agree |
| same, boundary | the same curve at 2 | additive, I₁*: Ogg 8−6+1 = 3 = f₂ of conductor 24; outside the semistable case, supplied by NeronModels §5.3e | "only at semistable primes" true |
| Tau Ceti contract: pinned conductor not identified with the Artin conductor | module docstring of `WeierstrassCurve.algorithmicConductor` | the docstring says the identification with the ramification-theoretic conductor is not made there | true |
| Tau Ceti contract: Ogg via NeronModels §5.3e | y²=x³−x over ℚ₂ (type III) | v(Δ_min)=6, f=5, m=2: 6 = 5+2−1 | true |
| §1.1, changed paragraph: BS20 §3.2 Lemma 3.4 | Δ of Y²=X(X²+2κdX+κA) | 16(κA)²(4κ²d²−4κA) = 64κ³A²(κd²−A) = −64κ³A²B, by A−B=κd² | agrees with the source |
| Headlines of §§1.9, 1.12, 2.7, 6.2, 6.3 (two), 6.5, 7.1 | one-tactic probe `first \| rfl \| simp \| omega \| infer_instance` | 8 of 8 fail (lines 143, 167, 193, 206, 212, 219, 228, 240) | no padding; file unchanged by the PR |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | EllipticCurves Layers 2–4 | yes, at head | yes: torsion and Tate module; Hasse bound; reduction and Tate's algorithm | layer citations |
| §1.1 | EllipticCurves §8.4 | yes, at head | yes: names the semistable case of the algorithmic–Artin comparison (exponents 0 and 1) as its milestone | changed from Layer 8 |
| §1.1 | NeronModelsAndSemistableAbelianVarieties §§5.3g–5.3h | yes, main | yes: elliptic conductor values and bounds; residual elliptic conductors | |
| §1.1 | EllipticCurveModularity R29.3, R29.4, R29.6 | yes, layers at head | yes: §R29.3.5 newform of E; level equals conductor; modularity | R29.3 is §§R29.3.1–R29.3.5 at this head |
| §1.1 | SerreWeightAndLevelOptimisation §§6.1–6.3 | yes, main | yes: M₀, residual weight-two newform, congruences at good and removed primes | |
| §1.1 | AutomorphicGaloisRepresentations §1.5 | yes, at head | yes: rank-two newform realisation | |
| §1.1 | EtaleCohomologyFoundations §F.4.0 | yes, main | yes: stable lattices and integral models | |
| §1.1 | ArithmeticGaloisRepresentations §1.9, §§3.1–3.3 | yes, main | yes: reduction and residual representation; Swan, Artin, global conductors | |
| §1.1 | WeightsInEtaleCohomology R34.5–R34.6 | yes: Layers 5 and 6 at head | yes: eigenform purity for every embedding | |
| §1.1 | ModularForms Layers 2–4, 8, 10 | yes, main | yes: Hecke and newforms; coefficient fields; dimension formulas | |
| §1.1 | EllipticCurveModularityPartII §§1.4–1.8, 2.2, 4.7, 5.4–5.5 | yes, at head | yes: Martin bound, F♯/G♯/H♯, removed-prime bound, Kraus realization, irreducibility | |
| Tau Ceti contract | EllipticCurves §8.4 | yes, at head | yes, at semistable primes only, as the sentence says | changed from Layer 8 |

- Source locators checked against the text: BS20 §2 equation (3) (BS20 line 160), Lemma 3.2 (line 268), Lemmas 3.4–3.5 (lines 310, 316); the cache holds arXiv v1. Seeded sample: none of its fifteen targets lies in a changed or affected passage (the changed text is §1.1 and the Tau Ceti contract, and no sampled section cites EllipticCurves Layer 8 or §8.4).
- Library declarations opened at the Tau Ceti pin: `WeierstrassCurve.algorithmicConductor` and its module docstring (`TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Conductor.lean`).
- Cross-roadmap citations resolved: 12 rows above. EllipticCurves changed by 20 lines since the previous head, all in *Needs:* lines of Layers 3–4.5b and 8.7; §8.4 is unchanged. No id this README cites is dropped by an open pull request; #5417 also changes this folder and merges cleanly.
- Record: 7 layers at the merge base, 7 at the head, none removed or retitled; no heading and no Lean declaration added or removed.
- Dependency check: `depcheck: 34 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` gives exactly eight `declaration uses sorry` warnings (lines 141, 155, 184, 201, 209, 215, 224, 237) and no error. The file is unchanged since the merge base.
- Automatic checks: all passed; their one note, the bare `import Mathlib`, is never a finding. Every file the pull request changes is a README of a folder it owns.
- Downstream use, for the clause the changed text serves ("the conductor of the Frey curve is the norm of its algorithmic conductor", §1.12), 2 clauses: algorithmic conductor → Tau Ceti `WeierstrassCurve.algorithmicConductor`; identification with the Artin conductor → NeronModelsAndSemistableAbelianVarieties §5.3e (every residue characteristic), EllipticCurves §8.4 (semistable primes).

Overlap check: read EllipticLegendreCharacterInterfaces, EllipticCurveModularityPartII and AnalyticNumberTheoryPartI; nothing shared. The objects of the changed text have one owner each: the semistable algorithmic–Artin comparison is EllipticCurves §8.4, and Ogg's formula is NeronModelsAndSemistableAbelianVarieties §5.3e.

Source independence: 3 changed passages compared with 1 source (BS20 §2 and §3.2, the locators of the changed paragraph), none shared (changed passages only); largest share BS20, 19 of 40 parenthesised locators; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 0–6 prove Bennett–Siksek (2020), Theorem 2, under explicit prime estimates, and fixed-length finiteness through Darmon–Granville (1995) and Faltings (1983); Layer 7 proves Erdős–Selfridge (1975). This rests on the README's summary and on BS20 as read.

## Not verifiable

- BS20 printed page numbers (pp. 358–359, 362–363 in the changed paragraph of §1.1): the cache holds arXiv v1, whose pages differ from the published version. Only the equation, section and lemma numbers were checked.

## Source issues

- **Error** in BS20 at Lemma 3.2, §3.1 (arXiv v1, p. 6): the source says the discriminant of Y²=X(X−a)(X+c) is 64(abc)², with a power 2⁸ in its expanded form; it should be 16(abc)², the discriminant of a cubic with roots 0, a, −c, giving 2⁶; affects nothing.

## For the human reviewers

- none
