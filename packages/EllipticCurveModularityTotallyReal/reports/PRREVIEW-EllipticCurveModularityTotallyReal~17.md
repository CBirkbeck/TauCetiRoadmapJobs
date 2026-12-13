# Review of EllipticCurveModularityTotallyReal (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The two changed citations, the Layer 1 Dependencies naming AutomorphicGaloisRepresentationsPartII §AG2.P.4 for the weak predicate on the shared carrier and §4.1 naming §AG2.0.8 for `IsAttached`, both resolve on main to the sections that define what this roadmap uses. §4.1's statement, route and locators (LeHung26 §3.4, p.7; Lemma 5.1, p.9) were checked again against its changed *Needs:* line. Accepted with no finding; there are two small corrections (one on gaps inherited from main, one on the description's retargeting rule) and one format note on untouched text, none blocking. Two questions on scope and licence, unchanged from earlier rounds, are left to the human reviewers.

## C01 — Untouched text: three supplier gaps inherited from main remain in §§2.2, 2.4 and 4.3 and in the supplier contracts

With these gaps, the totally real weight-two lifting theorem, the solvable residual lift in cohomological weight and the field of definition of CM endomorphisms are owned by no roadmap, so §§2.2, 2.4 and 4.3 rest on statements that nothing states. The three tokens are `gap:totally-real-weight-two-lifting`, `gap:totally-real-solvable-residual-cohomological-weight` and `gap:cm-elliptic-endomorphism-field`. They appear at lines 613, 627, 738, 789–790, 1010, 1045 and 1131, and the "What <Supplier> must provide" contracts are at lines 1380 (GL2AutomorphicRepresentationsAndTransfer), 1468 (GL2ModularityLifting) and 1507 (ComplexMultiplicationAndExplicitReciprocity). This pull request did not write them.

The repair is to state each one in its supplier, as a new section at the end of the layer whose subject it is, and to cite that section. The open pull request that closes 47 declared supplier gaps (#5277) already does this for all three: at its head no gap token or "must provide" line remains in this README. This pull request can leave them to that one.

## C02 — The description's retargeting rule is not applied to two citations in this README that name a single object

The description says: "Citations elsewhere that name a single section's title or object now name that section". This README has two citations that do so and still cite the layer. The first is the Conventions entry **Modular** (line 86), which cites "predicate `IsAttached` of AutomorphicGaloisRepresentationsPartII AG2.0". That is the object of §AG2.0.8, and the changed §4.1 now cites it there. The second is §1.4 (line 348), which cites "the weak predicate of AutomorphicGaloisRepresentationsPartII AG2.P". That is the object of §AG2.P.4, and the changed Layer 1 Dependencies now cite it there. The layer citations are still valid, so nothing is false. However, the section-level needs of §1.4 still reach the whole AG2.P layer, while its layer's Dependencies paragraph names only §AG2.P.4. Either change those two to §AG2.0.8 and §AG2.P.4, or reword the sentence as "…now name that section where the tool resolved them".

## N01 — Untouched text: 43 locators in the README point into the project's line-numbered extractions

Throughout the README there are locators such as "LeHung26 lines 270–271", "FLHS15 line 87" and "OpenAI26 line 480". The References section adds (line 1533) that "line references use the line-numbered extractions of those versions". A reader with the published or arXiv text cannot resolve these. Each one sits next to the source's own theorem or printed page, so removing the `<id> line(s) N` parentheticals and that sentence would lose nothing.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §AG2.0.8 `IsAttached`, as §4.1 uses it | 11a1 over ℚ, v = 3; weight-zero unitary π | `H¹` geometric Frobenius: `X² + X + 3`; `P_3(π;X) = ∏(X − 3^{1/2}α_j)`, `α₁α₂ = 1`: constant term 3 = `ε⁻¹(Frob_geom)` | agrees with §1.4 (`det = ε_ℓ⁻¹`) and the §2.1 Check | none |
| §AG2.P.4 `Weak`, as §1.4 uses it | clause by clause; Hodge sign via the Tate line | unramified with common `P_v` ↔ §1.4 outside S; pst ⇒ de Rham, labels `{0,1}`; crystalline off S ↔ same; cyclotomic label −1, so `det = ε⁻¹` has label 1 = 0+1 | every Weak clause supplied by §1.4 | none |
| §4.1 descent (sampled) | `L = K` (K ⊇ `ℚ(ζ_n)⁺`); LeHung26 Lemma 5.1 hypotheses | trivial descent; source: F/K abelian totally real, `r|G_F` absolutely irreducible, automorphic ⇒ r automorphic; README: residual abs. irreducible on `G_M ⊆ G_L` | hypotheses covered | none |
| §4.1 locators | printed page feet in LeHung26 | foot "6" ends the page before §3.4 (LeHung26 line 261), so §3.4 is on p.7; Lemma 5.1 is above foot "9" (lines 357–378) | p.7 and p.9 correct | none |
| PotentialAutomorphyInfrastructure §2.3(2), as §4.1 uses it | n = 2, F = K, E = L | both totally real; `Gal(L/K)` abelian, so soluble; `ρ|G_L` irreducible, `≅ r_ι(Π)` ⇒ `ρ ≅ r_ι(π_K)`, weight `λ_K` | applies | none |
| `realCyclotomic_isCMField` (headline, §1.1) | k = ℚ, n = 3, 5; k = ℚ(√2), n = 4, 8; n = 2 | n=3: `ζ+ζ⁻¹ = −1`, L = ℚ, M = ℚ(√−3); n=5: L = ℚ(√5) = M⁺, [M:L]=2; ℚ(√2), n=8: `ζ+ζ⁻¹ = √2`, L = k, M = k(i); n=2: M = k totally real | holds; `2 < n` needed | none |
| `three_five_switch` (headline, §2.3) | change of basis; Weil pairing | SL₂(𝔽₃) is normal in GL₂(𝔽₃), so "every basis" equals "one basis"; symplectic α forces `det ρ̄_{W′,5} = ε₅ = det ρ̄_{W,5}` | consistent | none |
| §4.4 endpoint (headline) | K = ℚ, E = 11a1 | `π_E` of level 11, `a₃ = −1`; `L(E,s) = L(π_E, s − 1/2)` under unitary normalization; constant term 3 at v = 3 | consistent with §§2.1, 4.1 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes; identical on main and this head | yes: `Weak` and `Strict` on the §5.0d carrier, any number field, rank `n ≥ 1` | changed citation |
| Layer 1 Dependencies | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: the shared raw carrier that §AG2.P.4 itself takes | unchanged |
| Layer 1 Dependencies | EllipticCurveModularityImaginaryQuadratic Layers 1–4 | yes | yes: covers, marking, character systems | unchanged |
| Layer 1 Dependencies | ModularCurves §0E | yes, through its label table (0E is Layer 0.5) | yes: descent | unchanged |
| Layer 1 Dependencies | JacobianChallenge Layers D–F | yes | yes: Picard, abelian varieties, Abel–Jacobi | unchanged |
| Layer 1 Dependencies | EllipticCurves Layer 5 | yes | yes: twists | unchanged |
| Layer 1 Dependencies | EtaleCohomologyFoundations §0.11 | yes | yes: trace and curve duality | unchanged |
| Layer 1 Dependencies | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes | yes: semisimplicity | unchanged |
| Layer 1 Dependencies | AbelianSchemesAndArithmeticModuli A4.1, A6.11 | yes | yes: Tate module; characteristic polynomial | unchanged |
| Layer 1 Dependencies | NeronModelsAndSemistableAbelianVarieties §5.1 | yes | yes: Néron–Ogg–Shafarevich | unchanged |
| §4.1 | PotentialAutomorphyInfrastructure §2.3 `soluble_base_change_and_descent` | yes; this pull request changes only a table row elsewhere in that README | yes: part (2) for totally real F, E | unchanged |
| §4.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.8 `IsAttached` | yes | yes: definition by the geometric good-place polynomial, uniqueness for semisimple r | changed citation |
| §4.1 | AutomorphicGaloisRepresentationsPartII AG2.P | yes, as a layer | yes: §AG2.P.5 Hilbert member `X² − t_vX + q_vs_v` | unchanged |
| §4.1 | AutomorphicGaloisRepresentations §3.10 | yes; untouched by this pull request's edits there | yes: Hilbert constructor with its twist normalization | unchanged |
| §4.1 | GL2AutomorphicRepresentationsAndTransfer R16.6.3–R16.6.4 | yes | yes: Hilbert weights; weight conversion | unchanged |

- Previous review (of this roadmap at another pull request's head): it raised no finding, small correction or format note, so there was nothing to check for repair.
- Source locators checked against the text: 2 (LeHung26 §3.4, p.7, at line 263; Lemma 5.1, p.9, at lines 357–360). The other sampled targets lie in untouched text that the change does not affect.
- Library declarations opened: none, because no changed passage names one. `Suggested.lean` is unchanged, and its elaborated signatures were compared with §§1.1 and 2.3: no binder is lost.
- Cross-roadmap citations resolved: the 15 rows above, at this head. AutomorphicGaloisRepresentationsPartII is the same on main and at this head.
- Record against main: 4 layers, none removed or retitled; no heading and no Lean declaration changed. This pull request drops no id that another roadmap cites, and no open pull request drops an id cited here.
- Dependency check: `depcheck: 35 roadmaps, 163 edges, 0 problem(s)`; there is no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` gives two `declaration uses sorry` warnings (lines 58 and 80) and nothing else.
- Pull request text: the rule sentence is C02. The AutomorphicGaloisRepresentationsPartII bullet (main's ids are cited) matches this head.

Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII and EllipticCurveModularityPartIIGL2TypeAbelianVarieties. Nothing is shared: the first owns the covers, systems and congruences that this roadmap imports; the second treats CM fields and names this roadmap for totally real bases; the third owns GL₂-type abelian varieties. The change adds no object. Of the open pull requests changing this folder, #5277 conflicts with this one only in two other folders and #5417 merges cleanly. The description already says that whichever merges second is rebased.

Source independence: changed passages only. 2 passages (the changed Dependencies sentence of Layer 1; the changed *Needs:* line of §4.1 with its statement and route) were compared with 1 source (LeHung26 §3.4 and Lemma 5.1), and none is shared. The largest share is LeHung26, with 17 of 44 linked locators. Contents were not compared, because no layer is added, removed or reordered.

Research link: The endpoint (§4.4) extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to every totally real field through Le Hung's 2026 prime switch, using the geometric inputs of OpenAI 2026 and the lifting theorems of Breuil–Diamond 2014, Kisin 2009 and Barnet-Lamb–Gee–Geraghty 2012–13. Over ℚ it recovers Breuil–Conrad–Diamond–Taylor 2001. This rests on the README and on LeHung26 as read.

## Not verifiable

- None in the changed passages. Dieulefait–Freitas, Lemma 4.2, as FLHS15 quote it, lies in untouched text and is not among the texts recorded for this roadmap.

## Source issues

- none

## For the human reviewers

- Scope: the most cited source, LeHung26, is a discussion draft dated 7 October 2026. Its §5.1 states its Theorem 1.1 conditionally on the geometric inputs of OpenAI26, which is also an unrefereed 2026 preprint.
- Licence: OpenAI26 is read from a file in a public code repository (README References); no licence is stated in the copy read.
