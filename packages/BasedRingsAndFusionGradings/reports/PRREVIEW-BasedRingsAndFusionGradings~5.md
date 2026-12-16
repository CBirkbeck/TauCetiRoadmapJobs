# Review of BasedRingsAndFusionGradings (pull request #6418 at e7c49fc)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs introduce no new defect. The regular-element morphism statement of 1.2 now carries the hypothesis of EGNO Proposition 3.3.13(2), the universal grading and the cyclotomic character theorem are stated in `Suggested.lean`, and 2.2 and 4.1 are stated on a based-ring carrier that admits multifusion rings. There are two small corrections, both in the sentence added to 0.2, and no format note; the two points for the human reviewers stand.

## C01 — In 0.2, "so §§2.1–2.2 apply" does not say for which C

The sentence added to 0.2 (line 30) proves that `Gr(M)` is irreducible over `Gr(C)` for an indecomposable exact module category and concludes that §§2.1–2.2 apply. But 2.1 is stated "over a fusion ring" and 2.2 "for a fixed finite based ring", and 0.2 itself says two sentences earlier that the Grothendieck ring of a nonsemisimple finite tensor category is only a transitive unital ℤ₊-ring, with `[X⊗X*:𝟙]` possibly greater than one. As written, a reader cannot tell whether the claim is for fusion `C` only or whether 2.1–2.2 are meant to cover transitive unital ℤ₊-rings.

Either say "for a fusion category C, §§2.1–2.2 apply (for multifusion C, §2.2)", or, if the nonsemisimple case is wanted, state 2.2 for a finite-rank ℤ₊-ring whose unit is a sum of basis elements: the argument of 2.2 (`P` strictly positive, `P² ≤ NP`) uses only the unit and nonnegativity, not the involution or the trace law.

## C02 — The *Needs:* line of 0.2 does not list the section that defines exact and indecomposable module categories

The new sentence of 0.2 is about indecomposable exact module categories. In FiniteTensorAndExactModuleCategories these are §2.1 ("Projectivity and components": exactness, and the decomposition into indecomposable module components); §§0.5 and 1.1–1.2, which the *Needs:* line (line 34) and the supplier paragraph (line 141) cite, give Grothendieck rings, module actions and algebra-object modules only. Add §2.1 to both. No cycle arises: that roadmap does not cite this one.

## Previous findings

- R01 — repaired: "If moreover every basis element of B occurs with nonzero coefficient in the image of some basis element of A, prove that f sends regular elements to regular elements", with `ℤ→ℤ[C₂]` as negative control.
- R02 — repaired: `exists_universal_grading` and `cyclotomic_character_values` (on `TauCeti.SplitK0 C`, `k` algebraically closed of characteristic zero) are stated, elaborate, and are named in 3.2 and 4.2; the module docstring is rewritten.
- R03 — repaired: `BasedRingData` (a finite set of unit indices), `PositiveBasedModule`, `positive_based_module_bound` and `basedRing_complexification_isSemisimpleRing` state the general case; the two older theorems are labelled "the fusion-ring case".
- C01 — applied: the source line of 1.2 lists Propositions 3.3.4, 3.3.9, Lemma 3.3.14, Proposition 3.3.15 and Corollary 3.3.16; the two docstrings carry the right locators.
- C02 — applied: 0.2 cites adjunction (7.5) for the dual-adjointness identity and states the irreducibility of Proposition 7.7.2; the added sentence gives C01 and C02 above.
- N01 — applied: every Lean name appears at its target in the README; the docstring is titled "target signatures" and says what is and is not stated.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 regular elements under morphisms | `ℤ[C₂]→ℤ`, `g↦1`; `ℤ→ℤ[C₂]` | first: support hypothesis holds, `1+g ↦ 2`, regular in `ℤ`; second: `g` in no image, `1` not regular (`g·1 = g`) | true; agrees with EGNO 3.3.13(2) | none |
| 1.2 Check (new sentence) | `ℤ→ℤ[C₂]` | regular elements of `ℤ[C₂]` are multiples of `1+g`; image of `1` is `1` | true | none |
| `BasedRingData` | `M₂(ℤ)`, units `{E₁₁,E₂₂}`; `ℤ[C₂]` | `Σ_u coeff_u(E_ab E_cd) = δ_bc δ_ad = [E_cd = E_ba]`; one-unit variant excludes `M₂(ℤ)` | the intended object (EGNO Def. 3.1.3) | none |
| `positive_based_module_bound` | `M₂(ℤ)` on `ℤ²`; `ℤ[C₂]` regular; `ι` empty | `s² = 2s`, `N = 2`, rank `2 ≤ 2`, entries `≤ 1`; `s=1+g`, `N=2`, rank 2; empty: `unit_action` forces `n = 0`, excluded by `0 < n` | true; proof uses unit and nonnegativity only | none |
| `basedRing_complexification_isSemisimpleRing` | `M₂(ℤ)`; zero ring | `M₂(ℂ)`; zero module semisimple; `τ(b_i b_j*) = δ_ij` from `unit_coeff` | true | none |
| `exists_universal_grading` | `ℤ[C₂]`; Ising; Fibonacci; trivial `U` as wrong model | `A_ad = ℤ`, `U = C₂`, `π = id`; `U = C₂`; `U = 1`; trivial `U` fails: `d.degree g = g ≠ π(1)` | true; uniqueness from surjectivity of `u.degree` | none |
| `cyclotomic_character_values` | `Vec_{C₃}`; Fibonacci; `ξ = 1` as wrong model | traces `1, ω, ω²` in `ℤ[ω]`, not in `ℤ`; `φ = −(ζ₅²+ζ₅³) ∈ ℤ[ζ₅]` | true as EGNO 9.3.11; not closed by `ξ = 1` | none |
| 0.2 irreducibility of `Gr(M)` | `Vec` over `Vec_G` | `Gr(M) = ℤ`, rank 1, irreducible | as EGNO 7.7.2 | C01, C02 |

The rows for untouched statements stand as in the previous review, of `8990049`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | FiniteTensorAndExactModuleCategories §§0.5, 1.1–1.2 | yes | partly | Grothendieck rings and actions yes; exact and indecomposable module categories are its §2.1 (C02) |
| 4.2 | PivotalSpherical §§6.8, 11.1–11.5 | yes | yes | pivotalization; induction, averaging, finiteness, dimension, ribbon centre |
| 4.2 | BraidedFusionAndModularData §§1.1–1.2, 2.1–2.3, 3.1–3.2, 4.1–4.2 | yes | yes | all nine headings present at this head |

- Source locators checked against the text (changed passages): EGNO Propositions 3.3.4, 3.3.9, 3.3.13(2), 3.4.4, 3.4.6, Corollary 3.6.6, adjunction (7.5), Proposition 7.7.2, Theorem 9.3.11 (EGNO lines 3012, 3070, 3121, 3209, 3232, 3425, 6691, 7075, 14198); all support the statements.
- Elaboration: `Suggested.lean` at this head, `sorry` the only warning (11 theorems). Elaborated types of the 19 declarations compared with the README: no lost binder; the eleven instance binders reported for `cyclotomic_character_values` are all present in its type.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `decide`, `exact ⟨1, 1, by simp⟩`) on a copy of the file: closes none of the eleven.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; none set aside. No change outside the pull request's own folders.
- Pull request text: the description states this round's changes to the folder (target-basis support with the `ℤ→ℤ[C₂]` control, `BasedRingData`, universal grading, cyclotomic characters on `SplitK0`); nothing in it contradicts this head.
- Overlap check: read PivotalSpherical, BraidedFusionAndModularData, ConcreteFusionCategories, TensorMoritaAndCentres; categorical Grothendieck ring, Frobenius–Perron character and categorical universal grading → Tau Ceti / PivotalSpherical (cited, not restated); fusion-rule carrier → Tau Ceti `FusionRules`; exact module categories → FiniteTensorAndExactModuleCategories §2.1; ring-level theory → this roadmap; nothing owned twice.
- Source independence: changed passages only; 6 passages compared with 1 source (EGNO), none shared beyond formulas and standard names; largest share EGNO, 10 of 11 target source lines; no layer added, removed or reordered, so the arrangement stands as in the previous review: independent.
- Research link: the ring-level theory behind Etingof–Nikshych–Ostrik 2005 (cyclotomic characters, EGNO Theorem 9.3.11), Gelaki–Nikshych 2008 (square-class grading, universal grading and nilpotence; EGNO §3.9 attributes Proposition 3.5.7 to it) and Ostrik 2009 (formal codegrees, Lemmas 2.3 and 2.6 read); rests on the README's references and those texts.

## Not verifiable

- Gelaki–Nikshych 2008 and Etingof–Nikshych–Ostrik 2005 are listed in the References and cited at no target; not opened (the statements were read in EGNO).
- Positivity of formal codegrees (4.2) is not in Ostrik's Lemmas 2.3 or 2.6; it follows from 4.1 and was checked by that argument, not at a locator.

## Source issues

- **Gap** in EGNO at the paragraph after Proposition 7.7.2, printed page 141: the source says Proposition 3.4.6 gives finiteness over `Gr(C)` for a finite multitensor category; it should be noted that 3.4.6 is stated for based rings, which `Gr(C)` need not be, though its proof extends; affects nothing.
- **Misprint** in EGNO at §3.5, the paragraph before Theorem 3.5.2, printed page 58: the source says the regular element is that of "Definition 3.3.11"; it should be Proposition 3.3.11 (or Definition 3.3.12); affects nothing.
- **Misprint** in EGNO at the proof of Proposition 3.4.6, printed page 57: the source takes the minimising index in the basis index set of the ring; it should be in the index set of the module's basis; affects nothing.

## For the human reviewers

- Scope/licence: ten of the eleven target source lines are to one textbook (EGNO, read from an author's page carrying the AMS notice); the two research papers besides Ostrik's in the References are cited at no target.
- Arrangement: Layers 1–4 follow the order of EGNO §§3.2–3.7 with two merges; judged independent because the *Needs:* lines force Layers 0–3; the place of Layer 4 is not forced.
