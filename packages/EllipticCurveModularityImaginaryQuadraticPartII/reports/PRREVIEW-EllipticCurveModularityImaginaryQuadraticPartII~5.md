# Review of EllipticCurveModularityImaginaryQuadraticPartII (pull request #7226 at 001a9d7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 108 changed lines since `f50dae0`. Possibly out of scope: the headline Theorems 2.5, 6.2 and 8.1 rest on unrefereed preprints, as the rewritten Sources paragraph itself states. I checked every new LeHung26 and Caraiani–Newton (arXiv v4) locator against the texts, the renumbered clauses of CN Theorem 5.2 in §§6.1–6.2, the new tetrahedral-clause sentences in §2.2, §6.2 and the parent's supplier contract, and the rewritten Sources paragraph. All of them hold, so no finding remains. There are three small corrections, one of them on untouched text, and no format notes. The scope question is for the human reviewers.

## C01 — Several citation lines this change rewrites still locate CaptainSude26 and ACC23 by lines of a text extraction, which a reader holding the PDF cannot find

The change moves LeHung26 and CN23 to statements and printed pages. In the same rewritten lines it keeps extraction line numbers for the other two sources:

- §2.2, line 338: "CaptainSude26, Proposition 6.2, line 634";
- §5.2, line 849: "ACC23, §6.5, p. 169, lines 6819–6824";
- §5.3, line 894: "ACC23, Theorem 3.1.1, line 2346";
- the same pattern at lines 790, 834, 935, 1011, 1087 and 1296.

The new sentence of References (lines 1812–1814) states this mixed scheme. The References entries already pair each of these lines with its statement and printed page (CaptainSude26 Proposition 6.2, p. 13; ACC23 Theorem 3.1.1, p. 58), so the repair is mechanical: cite the statement and the page in the text, and drop the clause "for the other sources, locators are lines of the line-numbered texts".

## C02 — The description says the pull request adds a Sources paragraph to this roadmap, but main already has one and the change rewrites it

The description says: "This PR adds a Sources paragraph to Scope and ownership in `EllipticCurveModularityTotallyReal`, `EllipticCurveModularityImaginaryQuadratic` and `EllipticCurveModularityImaginaryQuadraticPartII`". At `f50dae0`, this README's Scope and ownership already ends with a **Sources.** paragraph. That paragraph cites CaptainSude26 for the protected route and LeHung26 for making the auxiliary curve modular before base change, and the head replaces it. Accurate text would be: "adds a Sources paragraph to Scope and ownership in EllipticCurveModularityTotallyReal and EllipticCurveModularityImaginaryQuadratic, and rewrites the one in EllipticCurveModularityImaginaryQuadraticPartII".

## C03 — Untouched text: §5.3 (lines 890, 898), the Layer 5 Dependencies (line 964) and the AutomorphicGaloisRepresentationsPartII contract (line 1664) still leave the torsion comparison of ACC23 Theorem 3.1.1 to a supplier as a gap

`gap:acc-torsion-inertial-comparison` and the sentence beginning "What AutomorphicGaloisRepresentationsPartII must provide" are on main, and this change does not touch them. On main, AutomorphicGaloisRepresentationsPartII's Layer AG2.5 covers local normalization, semisimple comparison, monodromy bounds and polarized compatibility. It does not state the torsion local–global compatibility at Iwahori places away from the coefficient prime (ACC23, Theorem 3.1.1, p. 58). A separate pull request would add that statement as a new section at the end of Layer AG2.5 and cite it from §5.3, or state it in this roadmap if it is special to it.

## Questions for the author

- The CN23 entry of References says "to appear in Cambridge Journal of Mathematics". The arXiv listing of v4 says only "accepted version, minor corrections and updates after refereeing", and the text of v4 names no journal. Where is the journal stated? I could not confirm it.

## Verified sound

The previous review (of the pull request that added this roadmap, at `8aabd7a`) left no open finding: its R01 and R02 had already been repaired, so nothing carries over. Its source issue on CN23 v3 is corrected in v4 (see Source issues).

| Target | Instances tried | Values computed (roadmap side / check side) | Result |
| --- | --- | --- | --- |
| 1.2 (sample; locator changed) | LeHung26 §4.4 "All conjugates", p. 8; `K = ℚ ⊂ F = ℚ(ζ₃)`, `r̄ = 1 ⊕ 1` over `𝔽₃` | p. 8 is LeHung26 lines 301–340, passage at 318–321; witness 2 over `ℚ` (`1 ≠ 2 mod 3`), none over `ℚ(ζ₃)` | holds, descent direction only |
| 2.2, new tetrahedral sentence | `F = K(μ₃ₚ)`, `ℓ = 3, p`; control `ℓ = 7` over `ℚ(√−7)` | `[F(ζ_ℓ):F] = 1`, `det ρ̄` trivial, clause (5) vacuous; control `[ℚ(ζ₇):ℚ(√−7)] = 3`, clause binds | holds; rests on `μ_ℓ ⊂ F`, as written |
| 2.2 (sample), locators | LeHung26 §4.3, table of §4.6, Lemma 5.1; CaptainSude26 Prop. 6.2; OpenAI26 Prop. 9.3, Lemma 9.4 | LeHung26 lines 292 (p. 7), 346–351 and 357 (p. 9); CaptainSude26 line 634; OpenAI26 lines 1131 (p. 26), 1163 (p. 27) | hold |
| 2.3 (sample) | CN23 v4 Lemma 6.1.3, p. 90 | v4 lines 4655–4672, page 90 opens at 4625; (1) central character and uniqueness, (2) all `(p, ι)`, (3) WD at `v ∤ p`, (4) ordinarity | holds |
| 2.4 (sample) | LeHung26 §5 CM paragraph, p. 9; `y² = x³ − x`, `y² = x³ + 1` over `ℚ(ζ₈)` | lines 364–366: isobaric if CM field ⊂ K, induction otherwise; `ℚ(i) ⊂ ℚ(ζ₈)`; `ℚ(ζ₈)(√−3) = ℚ(ζ₂₄)`, degree 8 | holds |
| 2.5 (sample, headline) | LeHung26 Thm 1.1, p. 2; every use of CN Thm 5.2(5) | lines 86–88: CM `K ∌ ζ₅`, assuming Inputs 2.1, 2.2, 4.1 of OpenAI; seed at 5 over `K`: order divides 4; lifts over `F`: order 1 | holds |
| 5.2 (sample) | CN23 v4 §5.6, problems `𝒮_{χ,Q}` and `PGL₂` levels, p. 86; ACC23 §6.5, p. 169 | v4 lines 4470, 4476–4477 inside page 86 (4427–4479); ACC23 lines 6819–6824 under printed 169 | hold |
| 6.1 (CN clauses renumbered) | CN Thm 5.2 v3 against v4; choice of `V`, p. 88 | v3 (5) automorphic `π` (line 3861); v4 (5) `A₄` (3962), (6) automorphic (3964); v4 line 4568 gives `ρ̄(G_{F'}) = ρ̄(G_F)` | holds |
| 6.2 (headline; clauses, new parenthetical) | `p = 5`, `𝔽₅^× ≅ ℤ/4`; alternative (4) through the parent's §5.2 | `det ρ̄` has order 1, 2 or 4, never 3; the parent's §5.2 at this head needs (5), automatic at 5 | holds |
| 7.4 (sample) | CN23 v4 Prop. 6.1.5, pp. 91–92; CHT08 Lemma 4.1.2, p. 116 | v4 lines 4686–4720 across pages 91–92; CHT08 line 5723 under printed 116 | hold |
| 8.1 (headline) | `ζ₅ ∈ K` and `ζ₅ ∉ K`; LeHung26 Remark 1.3, item 1, p. 3 | `ζ₅ ∈ K`: Thm 6.2 at 5 with trivial determinant; lifts over `F` trivial; LeHung26 line 125 inside page 3 (95–139) | holds |
| Summary sentence on Thm 6.2 | v4 Thm 5.2 projective-image conditions (4), (5) | Thm 6.2 replaces (4) only; (5) automatic at 5 | holds |
| Parent §5.2 contract line | `p = 3, 5`; `ζ_p ∈ L`; control `p = 7`, `L = ℚ(√−7)` | `[L(ζ_p):L]` divides 2, divides 4, equals 1; control 3, clause binds | holds |
| CrystallineLocalGlobalCompatibilityCM contract, clause (15) | v4 data (15) and Taylor–Wiles selection | (15) at line 4366, p. 84; Taylor–Wiles primes through AKT23 Prop. A.6 at lines 4513–4514, p. 87; CLGC §9.1 (15) on main, same clause | holds |
| Sources paragraph | Layers 3–6 citations; Needs of Thm 6.2; venues | 0 citations of OpenAI26 or LeHung26 in lines 448–1127; ACC23 Ann. of Math. 197 (2023); AKT23 Camb. J. Math. 11 (2023); CN23 v4 "accepted version" | holds |
| References, CN23 entry | CN Thm 5.2 in v3 against v4 | v3 lines 3849–3872: (1)–(5), no `A₄` clause; v4 dated 20 Oct 2026; arXiv names no journal | holds; journal asked |

- Changed passages: 22 hunks, all in the README. No heading, layer, item, Check or Lean line is removed or renumbered. Compared layer by layer with the README at the merge base: 8 layers, the same ids and titles.
- Source locators checked against the texts: LeHung26 11 (page markers equal printed pages), CN23 arXiv v4 18 (page markers equal printed pages), OpenAI26 3, CaptainSude26 4, ACC23 1, CHT08 1.
- Cross-roadmap citations: the 53 Needs items of the 14 changed sections are resolved in the table below. The parent was read at this head, every other roadmap on main; CrystallineLocalGlobalCompatibilityCM §§9.1, 9.11 and 9.12 were read in full.
- Automatic checks: the worker's gate passed. My rerun of the gate put every counter at 0 except the folder check (below). The dependency check printed `depcheck: 42 roadmaps, 152 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file is unchanged by this pull request and declares nothing, so there is no signature to compare and nothing to probe for padding. Its docstring names Theorems 2.5, 6.2 and 8.1 and what each lacks.
- Citation resolver leads: 4. Three are source keys read as roadmap names (LeHung26, OpenAI26, CaptainSude26); the fourth, `ResidualImage.adZeroRep`, is declared in ArithmeticGaloisRepresentations' `Suggested.lean` on main.
- The board manifest's CN23 entry still records arXiv v3 and its pages, while the README now cites v4.
- Overlap: pull request #5417 also changes this roadmap and merges cleanly with this head.

Overlap check: I read EllipticCurveModularityImaginaryQuadratic (on main and at this head), EllipticCurveModularityTotallyReal (on main and at this head) and PotentialAutomorphyInfrastructurePartII. The change adds no object, and its Sources paragraph agrees with the parent's new one, which says that no parent statement rests on LeHung26. Nothing shared.

Downstream use: this is an incremental review; the clauses of Theorem 6.2 that the change touches are: CN conditions (1)–(3) and (6) → CN23 v4 Theorem 5.2 through §§6.1 and 5.4; condition (5) → automatic at `p = 5`; alternative (4) → the parent's §5.2 `potentiallySemistableCM`; descent → PotentialAutomorphyInfrastructure §2.3; genericity → AutomorphicGaloisRepresentationsPartII AG2.7.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use unchanged; only the locator changed |
| 1.2 | ArithmeticGaloisRepresentations §2.1 | yes, "Decomposition groups" | yes | use unchanged |
| 2.1 | EllipticCurveModularityImaginaryQuadratic §§4.2, 5.3, 7.4, 0.3 | yes, at this head | yes | §5.3 at 5 over `K`: det order divides 4, so CN (5) holds |
| 2.1 | PotentialAutomorphyInfrastructure §2.3 | yes | yes | use unchanged |
| 2.1 | FaltingsFinitenessAndIsogenyTheorems R28.6.2–R28.6.3 | yes | yes | use unchanged |
| 2.1 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use unchanged |
| 2.2 | EllipticCurveModularityImaginaryQuadratic §§4.1, 4.4, 6.6, 7.4, 8.1, 8.3, 8.4 | yes, at this head | yes | only page locators changed there |
| 2.2 | EllipticCurveModularityImaginaryQuadratic §5.2 | yes, at this head | yes | now requires CN (5); holds over `F ⊇ μ_ℓ` |
| 2.2 | PotentialAutomorphyInfrastructure §2.3 | yes | yes | use unchanged |
| 2.2 | FaltingsFinitenessAndIsogenyTheorems R28.6.2–R28.6.3 | yes | yes | use unchanged |
| 2.2 | EllipticCurves Layer 5 | yes, twists | yes | use unchanged |
| 2.2 | ClassFieldTheory Layer 11 | yes | yes | use unchanged |
| 2.2 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use unchanged |
| 2.3 | EllipticCurveModularityImaginaryQuadratic §§0.3, 8.5 | yes, at this head | yes | only page locators changed there |
| 2.3 | GL2AutomorphicRepresentationsAndTransfer R16.3.2 | yes | yes | use unchanged |
| 2.4 | EllipticCurveModularityImaginaryQuadratic §8.6 | yes, at this head | yes | use unchanged |
| 2.4 | ComplexMultiplicationAndExplicitReciprocity §4.1 | yes | yes | use unchanged |
| 2.4 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes | yes | use unchanged |
| 2.4 | GL2AutomorphicRepresentationsAndTransfer R17.4.16 | yes, quadratic automorphic induction | yes | use unchanged |
| 2.5 | EllipticCurveModularityImaginaryQuadratic §7.4 | yes, at this head | yes | use unchanged |
| 5.1 | CrystallineLocalGlobalCompatibilityCM §§8.7, 9.1, 9.4 | yes | yes | §9.1 clauses (5)–(15) match CN23 v4 data |
| 5.1 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use unchanged |
| 5.2 | CrystallineLocalGlobalCompatibilityCM §§9.5, 9.6, 9.8, 9.9 | yes | yes | use unchanged |
| 5.2 | GlobalGaloisDeformations §§3.4, 5.5 | yes | yes | use unchanged |
| 5.2 | LocalGaloisDeformationRings §§2.15, 3.14, 4.14–4.15, 6.6 | yes | yes | use unchanged |
| 5.3 | CrystallineLocalGlobalCompatibilityCM §§8.6, 9.4, 9.6, 9.7, 9.9 | yes | yes | use unchanged |
| 5.3 | AutomorphicGaloisRepresentationsPartII AG2.5 | yes | no | the inherited gap (C03), untouched |
| 5.4 | CrystallineLocalGlobalCompatibilityCM §§7.5, 8.2–8.5, 9.6, 9.10 | yes | yes | use unchanged |
| 5.4 | DeformationAndDerivedPatchingAlgebra §§8.1–8.5 | yes | yes | use unchanged |
| 5.4 | LocalGaloisDeformationRings §§2.15, 3.14, 4.14–4.15, 6.6 | yes | yes | use unchanged |
| 5.4 | GlobalGaloisDeformations §3.4 | yes | yes | use unchanged |
| 6.1 | CrystallineLocalGlobalCompatibilityCM §9.11 | yes | yes | the route only; its `A₄` qualification is automatic at 5 |
| 6.1 | GL2ModularityLifting §1.7 | yes | yes | use unchanged |
| 6.1 | PotentialAutomorphyInfrastructure §§2.1, 2.3, 2.5 | yes | yes | use unchanged |
| 6.1 | PotentialModularityAndCompatibleSystems §§2.12–2.16 | yes | yes | use unchanged |
| 6.1 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use unchanged |
| 6.2 | EllipticCurveModularityImaginaryQuadratic §5.2 | yes, at this head | yes | CN (5) automatic at `p = 5` |
| 6.2 | PotentialAutomorphyInfrastructure §2.3 | yes | yes | use unchanged |
| 6.2 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use unchanged |
| 7.4 | EllipticCurveModularityImaginaryQuadratic §§0.2, 0.3 | yes, at this head | yes | only page locators changed there |
| 7.4 | GL2ModularityLifting §1.7 | yes | yes | use unchanged |
| 7.4 | EllipticCurves Layer 4 | yes | yes | use unchanged |
| 7.4 | ShimuraVarieties §5.6 | yes | yes | use unchanged |
| 7.4 | AutomorphicGaloisRepresentationsPartII AG2.7 | yes | yes | use unchanged |
| 8.1 | EllipticCurveModularityImaginaryQuadratic §§4.2, 7.4 | yes, at this head | yes | use unchanged |
| 8.1 | PotentialAutomorphyInfrastructure §2.3 | yes | yes | use unchanged |
| 8.1 | FaltingsFinitenessAndIsogenyTheorems R28.6.2–R28.6.3 | yes | yes | use unchanged |
| Supplier contracts | EllipticCurveModularityImaginaryQuadratic §5.2 | yes, at this head | yes | the tetrahedral clause as stated there |
| Supplier contracts | CrystallineLocalGlobalCompatibilityCM §9.1, clause (15) | yes | yes | the `p = 5` exceptional-field clause |

Source independence: changed passages only. I compared 22 changed passages with 6 sources (LeHung26, CN23 v4, OpenAI26, CaptainSude26, ACC23, CHT08); none shares wording beyond theorem labels and formulas. The largest share of locators is CaptainSude26's, 28 of 87 source citations, unchanged by this pull request. No layer is added, removed or reordered, so the arrangement was not compared again.

Research link: Theorems 2.5 and 8.1 extend Caraiani–Newton's modularity of elliptic curves over imaginary quadratic and CM fields (CN23, Theorems 1.1 and 6.1, arXiv v4, accepted) to all CM fields, with the lifting machinery of ACC23 (2023) and AKT23 (2023). Theorem 6.2 removes the ζ₅ exception of CN23 Theorem 5.2(4). Basis: the README's Summary; CN23 §§5–6.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the headline Theorems 2.5, 6.2 and 8.1 rest on unrefereed sources, as the README's Sources paragraph states: OpenAI26 (a PDF under preprints/ in github.com/openai/math), LeHung26 (Hexagon preprint 2610.00156v1, a discussion draft) and CaptainSude26 (a pseudonymous GitHub release). Only the lifting inputs are refereed: CN23 (arXiv v4, "accepted version"), ACC23 (Ann. of Math. 197, 2023) and AKT23 (Camb. J. Math. 11, 2023). Maintainers' decision 1 does not clearly cover OpenAI26 and does not cover the other two. The change itself adds no target.

## Not verifiable

- The journal of CN23 ("Cambridge Journal of Mathematics"): neither the arXiv listing of v4 nor its text names it, and a web search found no record.
- Seeded sample targets 1.1, 3.2, 3.4, 3.5, 4.1, 7.1, 7.2 and 7.3 lie in untouched text that the change does not affect, so they were not re-verified in this review of the change.

Automatic checks set aside as false positives: the folder-boundary check, rerun by hand on this head, counts the changes to EllipticCurveModularityImaginaryQuadratic and EllipticCurveModularityTotallyReal as changes outside the folder. Both are folders of this pull request, each with its own review, and the worker's run of the check passed.

## Source issues

- **Error** in CN23 (arXiv v3) at Lemma 5.6.5, pp. 85–86: the source says that when the determinant has order three and the projective image is A₄, the restriction to the determinant kernel is reducible because its projective image is (ℤ/2)²; it should say the restriction is absolutely irreducible: a reducible group of order prime to p is diagonalizable, so its projective image is cyclic, and (ℤ/2)² is not; affects a stated result; corrected in print at arXiv v4, Lemma 5.6.5 with Theorem 5.2(5), pp. 76 and 88.
- **Misprint** in CN23 (arXiv v3) at the end of the proof of Theorem 5.2, choice of V, p. 86: the source says V contains every q-adic place of K; it should be of F, the field of the theorem; affects nothing; corrected in print at arXiv v4, end of the proof of Theorem 5.2, p. 88.

## For the human reviewers

- Scope: Theorems 2.5, 6.2 and 8.1 rest on unrefereed OpenAI26, LeHung26 and CaptainSude26, as the README's Sources paragraph (Scope and ownership) says. OpenAI26 is a PDF in github.com/openai/math; I could not settle whether decision 1 covers it.
- Licence: CaptainSude26 states no licence (References entry, unchanged by this pull request).
