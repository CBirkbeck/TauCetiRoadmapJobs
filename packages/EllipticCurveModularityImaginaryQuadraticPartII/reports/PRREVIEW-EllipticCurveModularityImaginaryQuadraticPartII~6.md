# Review of EllipticCurveModularityImaginaryQuadraticPartII (pull request #7226 at 001a9d7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 108 changed lines since `f50dae0`. Possibly out of scope: the headline Theorems 2.5, 6.2 and 8.1 rest on unrefereed preprints, as the rewritten Sources paragraph itself states. The head is the one the previous review read, so I checked the change again independently: every new LeHung26 and Caraiani–Newton (arXiv v4) locator against the texts, the renumbered clauses of CN Theorem 5.2 in §§6.1–6.2, the three sentences on the tetrahedral clause (§2.2, §6.2, the parent's supplier contract) and the rewritten Sources paragraph. All hold, and no finding remains. There are three small corrections, one of them on untouched text, and no format notes; the scope question is for the human reviewers.

## C01 — Citation lines this change rewrites still locate CaptainSude26, ACC23 and AKT23 by lines of a text extraction, which a reader holding the PDF cannot find

The change moves LeHung26 and CN23 to statements and printed pages, and in the same rewritten lines keeps extraction line numbers for the other sources: in §2.2 (line 338) "CaptainSude26, Proposition 6.2, line 634"; in §5.2 (line 849) "ACC23, §6.5, p. 169, lines 6819–6824"; in §5.3 (line 894) "ACC23, Theorem 3.1.1, line 2346"; and likewise at lines 790, 834, 935, 1011, 1087 and 1296. The new opening sentence of References (lines 1812–1814) states this mixed scheme as the rule.

The References entries already pair each such line with its statement and printed page (CaptainSude26 Proposition 6.2, p. 13; ACC23 Theorem 3.1.1, p. 58), so the repair is mechanical: cite the statement and the printed page in the text, and drop the clause "for the other sources, locators are lines of the line-numbered texts".

## C02 — The description says the pull request adds a Sources paragraph to this roadmap; `main` already has one, and the change rewrites it

The description says: "This PR adds a Sources paragraph to Scope and ownership in `EllipticCurveModularityTotallyReal`, `EllipticCurveModularityImaginaryQuadratic` and `EllipticCurveModularityImaginaryQuadraticPartII`". At `f50dae0` this README's Scope and ownership already ends with a **Sources.** paragraph (CaptainSude26 for the protected route, LeHung26 for the order of seed and base change), which the head replaces. Accurate text: "adds a Sources paragraph to Scope and ownership in EllipticCurveModularityTotallyReal and EllipticCurveModularityImaginaryQuadratic, and rewrites the one in EllipticCurveModularityImaginaryQuadraticPartII".

## C03 — Untouched text: §5.3 (lines 890, 898), the Layer 5 Dependencies (line 964) and the AutomorphicGaloisRepresentationsPartII contract (line 1664) still leave the torsion comparison of ACC23 Theorem 3.1.1 to a supplier as a gap

`gap:acc-torsion-inertial-comparison` and the sentence beginning "What AutomorphicGaloisRepresentationsPartII must provide" are on `main`; this change does not touch them. On `main`, Layer AG2.5 of AutomorphicGaloisRepresentationsPartII covers local normalization, semisimple comparison, monodromy bounds and polarized compatibility, and does not state the torsion local–global compatibility at Iwahori places away from the coefficient prime (ACC23, Theorem 3.1.1, p. 58). A separate pull request would add that statement as a new section at the end of Layer AG2.5 and cite it from §5.3, or state it in this roadmap if it is special to it.

## Questions for the author

- The CN23 entry of References says "to appear in Cambridge Journal of Mathematics". The arXiv listing of v4 (read today) has the comment "v4: accepted version, minor corrections and updates after refereeing" and no journal reference, and the text of v4 names no journal. Where is the journal stated? If it cannot be cited, "the version accepted after refereeing" alone is what the listing supports.

## Verified sound

The previous review read this same head and left no finding, so nothing carries over as a finding; its three small corrections and its question stand unrepaired (no change since) and are repeated above as C01–C03 and the question.

| Target | Instances tried | Values computed (roadmap side / check side) | Result |
| --- | --- | --- | --- |
| 1.2 (sample; locator changed) | LeHung26 §4.4 "All conjugates"; page of the passage | README "p. 8"; LeHung26 lines 308–321 lie in page 8 (lines 301–340) | holds |
| 1.1 Example, Remark 4.2 (locator changed) | fixed group of `ℚ(ζ₁₅+ζ₁₅⁻¹, i)` in `(ℤ/60)ˣ` | `a ≡ 1 mod 4`, `a ≡ ±1 mod 15` gives `{1, 29}`; `29 ≡ 4 mod 5`, `29 ≡ 2 mod 3`; LeHung26 line 352 in page 9 | holds |
| 2.1 (sample), locators | LeHung26 §4.5(1), §4.6; CN23 v4 Theorem 6.1 | LeHung26 lines 336 (p. 8), 342 (p. 9); CN23 v4 line 4623 on p. 89, conditions (1)–(2) on p. 90 | hold |
| 2.2, new tetrahedral sentence | `F = K(μ₃ₚ)`, `ℓ ∈ {3, p}`; control `ℓ = 7`, `F = ℚ(√−7)` | `μ_ℓ ⊂ F`: `[F(ζ_ℓ):F] = 1`, `det ρ̄ = ε̄_ℓ⁻¹` trivial, (5) vacuous; control: degree 3, clause binds | holds |
| 2.3 (sample) | CN23 v4 Lemma 6.1.3 | README "p. 90"; v4 line 4655, page 90 is lines 4625–4668; parts (1)–(4) as used | holds |
| 2.4 (sample) | LeHung26 §5, CM paragraph | README "p. 9"; LeHung26 line 364 in page 9 (341–378) | holds |
| 2.5 (headline) | LeHung26 Theorem 1.1; CN (5) at the seed and the lifts | line 86 in page 2; seed at 5 over `K`: order of `𝔽₅ˣ` is 4, never 3; lifts over `F`: order 1 | holds |
| 5.1 (sample) | CN23 v4 §5.6 data (1)–(15) | README "p. 84"; v4 lines 4337–4368, page 84 is 4328–4374; (15) at 4366 is the `p = 5` clause | holds |
| 5.2 (sample) | CN23 v4 problems `𝒮_{χ,Q}` and `PGL₂` levels | README "p. 86"; v4 lines 4476–4477 (image in `PGL₂` of the ACC groups) in page 86 (4427–4479) | holds |
| 5.3, 5.4 (sample 5.4) | CN23 v4 Props 5.6.1–5.6.3 | 5.6.1 at 4369 (p. 84, runs to p. 85); 5.6.2 at 4445 (p. 86); 5.6.3 at 4493 (p. 87) | hold |
| 6.1 (clauses renumbered; choice of `V`) | CN Thm 5.2 v3 against v4 | v3 lines 3849–3872: five conditions, (5) automorphic; v4 lines 3955–3973: (5) `A₄`, (6) automorphic; `V` at v4 4560–4569, p. 88 | holds |
| 6.2 (headline; new parenthetical) | `p = 5`: orders of `det ρ̄`; protected branch | `|𝔽₅ˣ| = 4`: order 1, 2 or 4, never 3; protected branch has image `SL₂(𝔽₅)`, determinant trivial; Thm 5.2 on p. 76 (line 3952) | holds |
| 6.2 first Check | CN23 v4 Lemma 6.1.4 | README "p. 91"; v4 line 4674 in page 91 (4669–4713) | holds |
| 7.4 | CN23 v4 Prop. 6.1.5 and proof | README "pp. 91–92"; statement at 4686 (p. 91), proof crosses 4714 into p. 92 | holds |
| 8.1 (sample, headline) | LeHung26 Remark 1.3, item 1 | README "p. 3"; line 125 in page 3 (95–139) | holds |
| Summary sentence on Thm 6.2 | which CN condition Thm 6.2 replaces | v4 (4) is the condition at five on the projective field; (5) kept and automatic | holds |
| Parent §5.2 contract line | `p = 3`, `p = 5`, `ζ_p ∈ L`; control `p = 7`, `L = ℚ(√−7)` | `[L(ζ_p):L]` divides 2; divides 4; equals 1; control: 3 | holds |
| CrystallineLocalGlobalCompatibilityCM contract, clause (15) | where v4 uses Taylor–Wiles primes | README "after Lemma 5.6.4, p. 87"; v4 lines 4513–4515 (AKT23 Prop. A.6) in page 87 (4480–4531) | holds |
| Sources paragraph | citations of the three preprints by layer; Needs of 6.1, 6.2 | OpenAI26, LeHung26 cited only in Layers 1–2 and §8.1 (lines 216–423, 1410); none in lines 448–1127; ACC23 venue: Ann. of Math. 197 (LeHung26 line 376) | holds |
| References, CN23 entry | arXiv listing; v3 against v4 | listing: v4 of 20 Oct 2026, "accepted version"; no journal reference; (5) absent from v3 | holds, journal asked |

- Changed passages: 22 hunks, all in the README; no heading, layer, item, Check or Lean line removed or renumbered (8 layers at the merge base, the same 8 at the head).
- Source locators checked against the texts this round: CN23 arXiv v4 14 (its page markers carry the printed page in the running head), LeHung26 9, CN23 arXiv v3 2 (Theorem 5.2 for the clause comparison; Lemma 5.6.5, lines 4435–4450).
- Cross-roadmap citations: opened this round on `main` (which is the merge base) or at this head: the parent's §§5.2–5.3; CrystallineLocalGlobalCompatibilityCM summary, §§9.1, 9.11, 9.12; AutomorphicGaloisRepresentationsPartII AG2.5, AG2.7; PotentialAutomorphyInfrastructure §2.3; FaltingsFinitenessAndIsogenyTheorems R28.6.2–R28.6.3; GL2AutomorphicRepresentationsAndTransfer R16.3.2; GL2ModularityLifting §1.7. The remaining Needs items of the changed sections exist (the citation resolver reports none missing) and their use is word for word that of `main`.
- Automatic checks: the worker's run passed. My rerun: every counter 0 except the folder check (set aside below); one inherited supplier gap (C03). Dependency check: `depcheck: 42 roadmaps, 152 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file is unchanged, declares nothing, and its docstring names Theorems 2.5, 6.2 and 8.1 with what each lacks; nothing to probe for padding and no signature to compare.
- Citation resolver leads: 4. Three are source keys read as roadmap names; `ResidualImage.adZeroRep` is declared in `TauCetiRoadmap/ArithmeticGaloisRepresentations/Suggested.lean` on `main`.
- Overlap: pull request #5417 also changes this roadmap and merges cleanly with this head; no id dropped or added twice.

Overlap check: read EllipticCurveModularityImaginaryQuadratic (at this head), EllipticCurveModularityTotallyReal and PotentialAutomorphyInfrastructurePartII (scope sections); the change adds no object; nothing shared.

Downstream use: review of a change; the clauses of Theorem 6.2 it touches: CN conditions (1)–(3), (6) → §6.1 and CN23 v4 Theorem 5.2; condition (5) → automatic at `p = 5`; alternative (4) → the parent's §5.2 `potentiallySemistableCM`; descent → PotentialAutomorphyInfrastructure §2.3; genericity → AutomorphicGaloisRepresentationsPartII AG2.7.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | `IsDecomposedGenericPrime`, `decomposedGenericPrime_local` listed there |
| 1.2 | ArithmeticGaloisRepresentations §2.1 | yes | yes | use as on `main`; only the locator changed |
| 2.1 | EllipticCurveModularityImaginaryQuadratic §§4.2, 5.3, 7.4, 0.3 | yes, at this head | yes | §5.3 at 5 over `K` with `ζ₅ ∉ K` |
| 2.1 | PotentialAutomorphyInfrastructure §2.3 | yes | yes | soluble base change and descent |
| 2.1 | FaltingsFinitenessAndIsogenyTheorems R28.6.2–R28.6.3 | yes | yes | use as on `main` |
| 2.1 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use as on `main` |
| 2.2 | EllipticCurveModularityImaginaryQuadratic §§4.1, 4.4, 6.6, 7.4, 8.1, 8.3, 8.4 | yes, at this head | yes | use as on `main` |
| 2.2 | EllipticCurveModularityImaginaryQuadratic §5.2 | yes, at this head | yes | now carries CN (5); holds over `F ⊇ μ_ℓ` |
| 2.2 | PotentialAutomorphyInfrastructure §2.3 | yes | yes | use as on `main` |
| 2.2 | FaltingsFinitenessAndIsogenyTheorems R28.6.2–R28.6.3 | yes | yes | use as on `main` |
| 2.2 | EllipticCurves Layer 5 | yes | yes | use as on `main` |
| 2.2 | ClassFieldTheory Layer 11 | yes | yes | use as on `main` |
| 2.2 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use as on `main` |
| 2.3 | EllipticCurveModularityImaginaryQuadratic §§0.3, 8.5 | yes, at this head | yes | use as on `main` |
| 2.3 | GL2AutomorphicRepresentationsAndTransfer R16.3.2 | yes | yes | Steinberg monodromy |
| 2.4 | EllipticCurveModularityImaginaryQuadratic §8.6 | yes, at this head | yes | use as on `main` |
| 2.4 | ComplexMultiplicationAndExplicitReciprocity §4.1 | yes | yes | use as on `main` |
| 2.4 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes | yes | use as on `main` |
| 2.4 | GL2AutomorphicRepresentationsAndTransfer R17.4.16 | yes | yes | use as on `main` |
| 2.5 | EllipticCurveModularityImaginaryQuadratic §7.4 | yes, at this head | yes | use as on `main` |
| 5.1 | CrystallineLocalGlobalCompatibilityCM §§8.7, 9.1, 9.4 | yes | yes | §9.1 is the fifteen prepared hypotheses, as CN23 v4 (1)–(15) |
| 5.1 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use as on `main` |
| 5.2 | CrystallineLocalGlobalCompatibilityCM §§9.5, 9.6, 9.8, 9.9 | yes | yes | use as on `main` |
| 5.2 | GlobalGaloisDeformations §§3.4, 5.5 | yes | yes | use as on `main` |
| 5.2 | LocalGaloisDeformationRings §§2.15, 3.14, 4.14–4.15, 6.6 | yes | yes | use as on `main` |
| 5.3 | CrystallineLocalGlobalCompatibilityCM §§8.6, 9.4, 9.6, 9.7, 9.9 | yes | yes | use as on `main` |
| 5.3 | AutomorphicGaloisRepresentationsPartII AG2.5 | yes | no | the inherited gap (C03), untouched |
| 5.4 | CrystallineLocalGlobalCompatibilityCM §§7.5, 8.2–8.5, 9.6, 9.10 | yes | yes | use as on `main` |
| 5.4 | DeformationAndDerivedPatchingAlgebra §§8.1–8.5 | yes | yes | use as on `main` |
| 5.4 | LocalGaloisDeformationRings §§2.15, 3.14, 4.14–4.15, 6.6 | yes | yes | use as on `main` |
| 5.4 | GlobalGaloisDeformations §3.4 | yes | yes | use as on `main` |
| 6.1 | CrystallineLocalGlobalCompatibilityCM §9.11 | yes | yes | its `A₄` qualification is automatic at 5 |
| 6.1 | GL2ModularityLifting §1.7 | yes | yes | soluble extensions with prescribed completions |
| 6.1 | PotentialAutomorphyInfrastructure §§2.1, 2.3, 2.5 | yes | yes | use as on `main` |
| 6.1 | PotentialModularityAndCompatibleSystems §§2.12–2.16 | yes | yes | use as on `main` |
| 6.1 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use as on `main` |
| 6.2 | EllipticCurveModularityImaginaryQuadratic §5.2 | yes, at this head | yes | CN (5) automatic at `p = 5` |
| 6.2 | PotentialAutomorphyInfrastructure §2.3 | yes | yes | use as on `main` |
| 6.2 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use as on `main` |
| 7.4 | EllipticCurveModularityImaginaryQuadratic §§0.2, 0.3 | yes, at this head | yes | use as on `main` |
| 7.4 | GL2ModularityLifting §1.7 | yes | yes | use as on `main` |
| 7.4 | EllipticCurves Layer 4 | yes | yes | use as on `main` |
| 7.4 | ShimuraVarieties §5.6 | yes | yes | use as on `main` |
| 7.4 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use as on `main` |
| 8.1 | EllipticCurveModularityImaginaryQuadratic §§4.2, 7.4 | yes, at this head | yes | use as on `main` |
| 8.1 | PotentialAutomorphyInfrastructure §2.3 | yes | yes | use as on `main` |
| 8.1 | FaltingsFinitenessAndIsogenyTheorems R28.6.2–R28.6.3 | yes | yes | use as on `main` |
| Supplier contracts | EllipticCurveModularityImaginaryQuadratic §5.2 | yes, at this head | yes | the tetrahedral clause as stated there |
| Supplier contracts | CrystallineLocalGlobalCompatibilityCM §9.1, clause (15) | yes | yes | the `p = 5` exceptional-field clause |

Source independence: changed passages only; 22 changed passages compared with 2 sources (CN23 arXiv v4, LeHung26), none shared beyond statement labels and formulas; largest share CaptainSude26, 28 of 87 locators, unchanged by this pull request; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Theorems 2.5 and 8.1 extend Caraiani–Newton's modularity of elliptic curves over CM fields not containing `ζ₅` (CN23, Theorem 6.1, accepted version) to all CM fields, on the lifting machinery of ACC23 (2023) and AKT23 (2023); Theorem 6.2 removes the exception of CN23 Theorem 5.2(4). Basis: the README's Summary and CN23 §§5–6.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the headline Theorems 2.5, 6.2 and 8.1 rest on unrefereed sources, as the README's Sources paragraph states: OpenAI26 (a PDF under preprints/ in github.com/openai/math), LeHung26 (Hexagon preprint 2610.00156v1, a discussion draft) and CaptainSude26 (a pseudonymous GitHub release). Only the lifting inputs are refereed: CN23 (arXiv v4, "accepted version"), ACC23 (Ann. of Math. 197, 2023) and AKT23 (Camb. J. Math. 11, 2023). Maintainers' decision 1 does not clearly cover OpenAI26 and does not cover the other two. The change itself adds no target.

## Not verifiable

- The journal of CN23 ("Cambridge Journal of Mathematics"): the arXiv listing of v4 gives no journal reference and the text names none.
- The venue of AKT23 was not read from the publisher this round; the scope line repeats the previous review's reading.
- Seeded sample targets 3.1, 3.3, 3.4, 4.1, 7.2, 7.3 and 7.5 lie in untouched text that the change does not affect; they were not re-verified in this review of the change.

Automatic checks set aside as false positives: the folder-boundary check, rerun by hand, counts the changes to the folders EllipticCurveModularityImaginaryQuadratic and EllipticCurveModularityTotallyReal as changes outside the folder; both are this pull request's own folders, each with a review of its own, and the worker's run of the check passed.

## Source issues

- **Error** in CN23 (arXiv v3) at Lemma 5.6.5, pp. 85–86: the source says that when the determinant has order three and the projective image is A₄, the restriction to the determinant kernel is reducible because its projective image is (ℤ/2)²; it should say that restriction is irreducible: the image of a Borel subgroup in PGL₂ in odd characteristic has one involution class modulo its unipotent part, so contains no (ℤ/2)²; affects a stated result; corrected in print at arXiv v4, Lemma 5.6.5, p. 88, with Theorem 5.2(5), p. 76.
- **Misprint** in CN23 (arXiv v3) at the end of the proof of Theorem 5.2, the choice of V, p. 86: the source says V contains every q-adic place of K; it should be of F, the field of the theorem; affects nothing; corrected in print at arXiv v4, end of the proof of Theorem 5.2, p. 88.

## For the human reviewers

- Scope: Theorems 2.5, 6.2 and 8.1 rest on unrefereed OpenAI26, LeHung26 and CaptainSude26, as the README's Sources paragraph (Scope and ownership) says. OpenAI26 is a prose PDF in github.com/openai/math, not a Lean development; whether decision 1 covers it is yours.
- Licence: CaptainSude26 states no licence (References entry, unchanged by this pull request).
