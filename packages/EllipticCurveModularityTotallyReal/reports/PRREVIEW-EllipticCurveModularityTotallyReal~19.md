# Review of EllipticCurveModularityTotallyReal (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The folder's text is the one the previous review read, so its two changed citations were resolved again at this head: the Layer 1 Dependencies name AutomorphicGaloisRepresentationsPartII §AG2.P.4 for the weak predicate on the shared carrier, §4.1 names §AG2.0.8 for `IsAttached`, and both sections exist and define what is used; §4.1's route and its two LeHung26 locators were read again against the text. Accepted with no finding; the previous review's two small corrections and one format note stand unrepaired (two concern untouched text, one the description), none blocking. Two questions on scope and licence are left to the human reviewers.

## C01 — Untouched text: three supplier gaps inherited from main remain in §§2.2, 2.4 and 4.3 and in the supplier contracts

The totally real weight-two lifting theorem, the solvable residual lift in cohomological weight and the field of definition of CM endomorphisms are still owned by no roadmap, so §§2.2, 2.4 and 4.3 rest on statements that nothing states. The tokens `gap:totally-real-weight-two-lifting`, `gap:totally-real-solvable-residual-cohomological-weight` and `gap:cm-elliptic-endomorphism-field` stand at lines 613, 627, 738, 789–790, 1010, 1045 and 1131, and the "What <Supplier> must provide" contracts at lines 1380, 1468 and 1507. This pull request did not write them.

The repair is to state each in its supplier (GL2ModularityLifting, GL2AutomorphicRepresentationsAndTransfer, ComplexMultiplicationAndExplicitReciprocity) as a new section at the end of the layer whose subject it is, and to cite that section. The open pull request that closes 47 declared supplier gaps (#5277) does so for all three: this README at its head holds no gap token and no "must provide" line. This pull request can leave them to that one.

## C02 — The description's retargeting rule is not applied to two citations in this README that name a single object

The description says "Citations elsewhere that name a single section's title or object now name that section". Two citations here name one object and still cite its layer: the Conventions entry **Modular** (line 86), "predicate `IsAttached` of AutomorphicGaloisRepresentationsPartII AG2.0", which is the object of §AG2.0.8 that the changed §4.1 now cites; and §1.4 (line 348), "the weak predicate of AutomorphicGaloisRepresentationsPartII AG2.P", the object of §AG2.P.4 that the changed Layer 1 Dependencies now cite. The layer citations resolve, so nothing is false; but §1.4's own needs (line 368) still reach all of AG2.P while its layer's Dependencies name §AG2.P.4 alone. Either change the two to §AG2.0.8 and §AG2.P.4, or word the description's sentence as "…now name that section where the tool resolved them".

## N01 — Untouched text: 43 locators in the README point into the project's line-numbered extractions

Locators such as "LeHung26 lines 270–271", "FLHS15 line 87" and "OpenAI26 line 480" occur throughout, and the References add (line 1533) that "line references use the line-numbered extractions of those versions". A reader holding the published or arXiv text cannot resolve them. Each stands beside the source's own section, theorem or printed page, so dropping the `<id> line(s) N` parentheticals and that sentence loses nothing.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §AG2.0.8 `IsAttached`, as §4.1 uses it | 11a1 over ℚ, v = 3; unitary π of type (2,0) | `H¹` geometric Frobenius `X² + X + 3` (`a₃ = −1`); `X² − t_vX + q_vs_v` with `t = −1, q = 3, s = 1`: constant term 3 on both sides | agrees with Conventions (`det = χ ε_ℓ⁻¹`) | none |
| §AG2.P.4 `Weak`, as §1.4 uses it | clause by clause; Tate line | unramified + common `P_v` off S, `v ∤ ℓ` ↔ §1.4 `P_{θ,v}`, constant term `q_v ≠ 0`; de Rham labels `{0,1}`; `det = ε⁻¹` label 1 = 0+1 | every Weak clause supplied by §1.4 | none |
| §4.1 descent (sampled) | `L = K`; Lemma 5.1 hypotheses | `L = K`: trivial descent. Source: F/K abelian, both totally real, `r|G_F` absolutely irreducible automorphic ⇒ r automorphic; README: irreducible on `G_M ⊆ G_L` | hypotheses covered | none |
| §4.1 locators | printed page feet | foot "6" at LeHung26 line 261, §3.4 at line 263: p.7; Lemma 5.1 at line 357, foot "9" at line 378: p.9 | both correct | none |
| PotentialAutomorphyInfrastructure §2.3(2), as §4.1 uses it | n = 2, F = K, E = L | needs `n ≥ 2`: 2; F, E totally real: yes; `Gal(L/K)` abelian ⇒ soluble; `ρ|G_L` irreducible `≅ r_ι(Π)` ⇒ `ρ ≅ r_ι(π_K)` | applies | none |
| `realCyclotomic_isCMField` (headline, §1.1) | k = ℚ, n = 3, 5; k = ℚ(√2), n = 8; n = 2 | n=3: `ζ+ζ⁻¹ = −1`, L = ℚ, M = ℚ(√−3); n=5: L = ℚ(√5), [M:L] = 2; n=8: `ζ+ζ⁻¹ = √2 ∈ k`, M = k(i); n=2: M = k, not CM | holds; `2 < n` needed and present | none |
| `three_five_switch` (headline, §2.3) | change of basis; Weil pairing | SL₂(𝔽₃) normal in GL₂(𝔽₃): "every basis" = "one basis"; symplectic α gives `det ρ̄_{W′,5} = ε₅` on both sides | consistent | none |
| §4.4 endpoint (headline) | K = ℚ, E = 11a1 | level 11, `a₃ = −1`; `L(E,s) = L(π_E, s − 1/2)` (LeHung26 line 363); constant term 3 at v = 3 | consistent with §4.1 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes; this pull request leaves that README as on main | yes: `Weak` and `Strict` on the §5.0d carrier, any number field, rank `n ≥ 1` | changed citation |
| Layer 1 Dependencies | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: the raw carrier §AG2.P.4 itself takes | unchanged |
| Layer 1 Dependencies | EllipticCurveModularityImaginaryQuadratic Layers 1–4 | yes | yes: covers, marking, character systems | unchanged |
| Layer 1 Dependencies | ModularCurves §0E | yes, through its former-label table (0E is Layer 0.5) | yes: descent | unchanged |
| Layer 1 Dependencies | JacobianChallenge Layers D–F | yes | yes: Picard functor, abelian varieties, Abel–Jacobi | unchanged |
| Layer 1 Dependencies | EllipticCurves Layer 5 | yes | yes: twists | unchanged |
| Layer 1 Dependencies | EtaleCohomologyFoundations §0.11 | yes | yes: trace and curve duality | unchanged |
| Layer 1 Dependencies | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes | yes: semisimplicity | unchanged |
| Layer 1 Dependencies | AbelianSchemesAndArithmeticModuli A4.1, A6.11 | yes | yes: Tate module; its characteristic polynomial | unchanged |
| Layer 1 Dependencies | NeronModelsAndSemistableAbelianVarieties §5.1 | yes | yes: Néron–Ogg–Shafarevich | unchanged |
| §4.1 | PotentialAutomorphyInfrastructure §2.3 `soluble_base_change_and_descent` | yes; this pull request changes one table row elsewhere in that README | yes: part (2), F and E totally real | unchanged |
| §4.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.8 `IsAttached` | yes | yes: good-place geometric Frobenius polynomial, uniqueness for semisimple r | changed citation |
| §4.1 | AutomorphicGaloisRepresentationsPartII AG2.P | yes, as a layer | yes: §AG2.P.5 Hilbert member `X² − t_vX + q_vs_v` | unchanged |
| §4.1 | AutomorphicGaloisRepresentations §3.10 | yes | yes: the unrestricted Hilbert constructor | unchanged |
| §4.1 | GL2AutomorphicRepresentationsAndTransfer R16.6.3–R16.6.4 | yes | yes: Hilbert weights; weight conversion | unchanged |

- Previous review: C01 (gaps, untouched text) not repaired; C02 (lines 86 and 348 against the description's rule) not repaired; N01 (line locators, untouched text) not repaired. None was a finding; the folder's text is the same as at the head that review read.
- Source locators checked against the text: 2 (LeHung26 §3.4, p.7; Lemma 5.1, p.9). The other sampled targets lie in untouched text the change does not affect.
- Library declarations opened: none; no changed passage names one. `Suggested.lean` is unchanged; its two elaborated signatures were compared with §§1.1 and 2.3, no binder lost.
- Cross-roadmap citations resolved: the 15 rows above, at this head.
- Record against main: 4 layers, none removed or retitled; no heading and no Lean declaration changed; no id dropped that another roadmap cites; no changed file of this pull request lies outside `TauCetiRoadmap/`.
- Dependency check: `depcheck: 35 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `declaration uses sorry` warnings (lines 58 and 80), nothing else.
- Pull request text: the rule sentence is C02; the AutomorphicGaloisRepresentationsPartII bullet (main's ids are cited) agrees with this head.

Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared. The first owns the covers, systems and congruences imported here, the second treats CM fields, the third GL₂-type abelian varieties; the change adds no object. Of the open pull requests changing this folder, #5277 conflicts with this one in another folder only and #5417 merges cleanly; the description states that whichever merges second is rebased.

Source independence: changed passages only; 2 passages (the changed Layer 1 Dependencies sentence; §4.1's changed *Needs:* line with its statement and route) compared with 1 source (LeHung26 §3.4 and Lemma 5.1), none shared; largest share LeHung26, 17 of 44 linked locators; contents not compared, no layer added, removed or reordered.

Research link: The endpoint (§4.4) extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to every totally real field by Le Hung's 2026 prime switch, on the geometric inputs of OpenAI 2026 and the lifting theorems of Breuil–Diamond 2014, Kisin 2009 and Barnet-Lamb–Gee–Geraghty 2012–13; rests on the README and LeHung26 as read.

## Not verifiable

- None in the changed passages.

## Source issues

- none

## For the human reviewers

- Scope: the most cited source, LeHung26, is an unrefereed 2026 draft; its §5.1 states its Theorem 1.1 conditionally on the geometric inputs of OpenAI26, also an unrefereed 2026 preprint.
- Licence: OpenAI26 is read from a file in a public code repository (README References); no licence was found stated for the copy read.
