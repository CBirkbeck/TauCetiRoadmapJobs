# Review of AbelianSurfacesModularity (pull request #4856 at fe8df41)

**Verdict:** accepted

**Summary.** An incremental re-review of the 132 lines changed since `e022175`, together with the pull request's title and description: the README closes its seven remaining supplier contracts, two by new sections of its own (§§1.6 and 2.7, the residual-image criteria for `End(A_K̄) = ℤ`) and five by citations of supplier sections, three of which this pull request adds. The two new arguments were recomputed, every newly cited section states what is used, and the description agrees with the head, so the folder is accepted with no finding. There is one small correction (a sentence of §8.1 still names the removed contract) and one format note, neither blocking; one scope fact is left for the human reviewers.

## C01 — The route of §8.1 still names "the residual endomorphism adapter", which the README no longer has

In the route of §8.1 (line 939) the sentence "The residual endomorphism adapter then supplies geometric End=ℤ without identifying the whole extra-endomorphism locus with a thin set" points at the supplier contract this change removed; the adapter is now §1.6, as the route of §6.3 already says ("gives geometric End=ℤ by §1.6"). A reader looking for the adapter finds nothing. Writing "§1.6 then supplies geometric End = ℤ …" repairs it; §1.6 could also join the *Needs:* line of §8.1, which reaches it only through §6.3.

## N01 — README, line-number locators in Layers 7 to 9, the library contracts and the References

Twenty-nine lines still cite a line of a text extraction or give a line number after a library file; four of them are lines this change edited (the statements of §§9.3 and 9.4, the Weil-restriction seed of §9.3, and the ZARHIN00 entry, "pp.3–4, line 113; Theorem 4.1, p.5, line 186"). A reader holding the arXiv version cannot resolve the first kind and the second drifts with the next commit. Dropping the line numbers and keeping the theorem, page, declaration and file fixes both.

## Previous findings

The previous report has no finding (R). Its two remarks:

- C01 (seven inherited supplier gaps) — repaired: the README has no `gap:` token and no "must provide" contract; §§1.6 and 2.7 state two, and §§0.1, 0.3, 3.1, 4.13, 5.1–5.3, 6.2 and 9.3–9.4 cite supplier sections for five.
- N01 (line-number locators) — not repaired: the same kind of locator stands on 29 lines; written again as N01 above.

The repairs introduced one new problem, C01 above (a sentence left pointing at a removed contract). No heading, layer or Lean declaration was removed; the two headings added since `e022175` are §§1.6 and 2.7, each the next free id of its layer, placed after the layer's last unit.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0h | yes, on `main` and at this head | yes | Kim's exterior square `GL₄ → GL₆` for unitary cuspidal inputs over a number field, with local compatibility at every place (Henniart). |
| §0.1 | ModularityAndLanglandsExtensions §1.11 | yes, on `main` and at this head | yes | Ramakrishnan's `GL₂ × GL₂ → GL₄` with Rankin–Selberg L and ε at every finite place, and the full Weil–Deligne parameters by Kim's Propositions 5.1.3–5.1.5. |
| §0.1 | AutomorphicLFunctionsAndLocalFactors AL.4, Exterior-power factors after an established transfer | yes (AL.4.2.3) | yes | untouched item. |
| §0.3 | GSp4NonregularModularityLifting §§2.5–2.6 and 2.9 | yes; §2.9 is added by this pull request | yes | §2.9: for π ordinary of weight two over totally real `F⁺` with p split, de Rham at v ∣ p gives the semisimplified comparison; general type and purity give it with monodromy, π_v not assumed spherical. Over ℚ, with `ρ_(A,p)` de Rham and pure, all hypotheses hold. |
| §0.3 | NeronModelsAndSemistableAbelianVarieties §6.10 | yes | yes | strict compatibility of `H^i(A)`; carries the comparison at p to every ℓ. |
| §0.3 | ModularityAndLanglandsExtensions §§3.9, 3.26, 3.28; ArithmeticGaloisRepresentations §5.3 | yes | yes | untouched items; §5.3 (recognition from Frobenius polynomials on a density-one set) read again for §§6.2 and 9.4. |
| §1.6 | AbelianSchemesAndArithmeticModuli A3.7–A3.8 and A6.7 | yes, on `main` | yes | A6.7: `Hom(A,B) ⊗ ℤ_ℓ → Hom(T_ℓA, T_ℓB)` injective with torsion-free cokernel for ℓ ≠ char, which gives faithfulness of `O/3O` on `A[3]`; A3.7 the perfect alternating Weil pairing. |
| §2.7 | AbelianSchemesAndArithmeticModuli A6.7 | yes, on `main` | yes | as above at ℓ = 2. |
| §3.1 | OrdinaryAutomorphicFormsAndModularityLifting §2.16 | yes; added by this pull request | yes | a parallel-weight-one eigenform of level prime to 2 lies on a 2-adic Hida family with an ordinary weight-two member π, `det r_π = ε⁻¹ψ`; over the totally real abelian field of ψ the base change is cuspidal, ordinary, of determinant `ε⁻¹`, with the residual representation restricted. With `det ϱ̄ = 1` its third Check gives `r̄ ≅ ϱ̄`. |
| §§4.13, 5.1, 5.2, 5.3, 9.3 | NeronModelsAndSemistableAbelianVarieties §6.15 | yes; added by this pull request | yes | near a point of a polarised family over a p-adic field: `A_y[N] ≅ A_x[N]` with Weil pairing; equal Frobenius-semisimplified Weil–Deligne representations for ℓ ≠ p, hence reduction type, Euler factor and toric rank; near an ordinary integral point, `𝒜_y[p^n] ≅ 𝒜_x[p^n]` over `O`. No constancy of `V_p`. These are the three uses. |
| §§6.2, 9.4 | GSp4NonregularModularityLifting §§2.5–2.6 and 2.9 | yes | yes | §2.6 away from the attaching prime and §2.9 at it give the parameter with monodromy; at a prime of good reduction it is unramified and pure. |
| §§6.2, 9.4 | ModularityAndLanglandsExtensions §3.5 | yes, on `main` and at this head | yes | `χ₁×χ₂⋊σ` is irreducible unless `χ₁`, `χ₂` or `χ₁χ₂^(±1)` is `|·|^(±1)`, and every constituent has the stated semisimplified parameter; a pure unramified parameter has no eigenvalue ratio `q^(±1)`. |
| §§6.2, 9.4 | ArithmeticGaloisRepresentations §5.3 | yes, on `main` | yes | equal Frobenius polynomials on a density-one set give isomorphic semisimplifications. |
| §9.3 | AbelianSchemesAndArithmeticModuli A4.13 | yes, on `main` | yes | untouched item; takes `λ` with `λ^∨ = −λ`, which the statement of §9.3 now assumes. |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.6: `End(A[3])` splits as 1 + 5 + 10 under `Sp₄(𝔽₃)` with irreducible, non-isomorphic summands | `J` of the Conventions; group generated by 8 transvections | group order 51840; *-fixed trace-zero space of dimension 5, *-negated of dimension 10; every one of the 121 and 29524 lines generates its whole summand | true | none |
| §1.6: neither `1 ⊕ 5` nor `1 ⊕ 10` is a subalgebra (Checks 1, 2) | `x = E₁₂+E₃₄`, `y = E₂₁+E₄₃`, `h = diag(1,0,0,−1)` | `x* = x`, `y* = y`, `xy = E₁₁+E₃₃`, `(xy)* = E₂₂+E₄₄ = yx ≠ xy`; `h* = −h`, `h² = diag(1,0,0,1)` is *-fixed and not scalar | true | none |
| §1.6: `R = End(A[3])` is impossible in characteristic 0 | rank of `O` | `dim O/3O = 16 = (2·2)²`; ZARHIN00 Lemma 3.1 gives positive characteristic and supersingular; control `E × E`: commutant `M₂(𝔽₃)` against commutant `𝔽₃` of `Sp₄(𝔽₃)` | true | none |
| §1.6 Check 3: characteristic 2 | trace of the identity | 4 ≠ 0 in 𝔽₃, 4 = 0 in 𝔽₂, so the scalar line lies in the trace-zero *-fixed space and the splitting fails | true | none |
| §2.7: `ι(A₅(b))` on `W` is A₅ on `Q_B`, `#B = 5` | even subsets of five letters in `U⁰/L` | dimension 4 = dim `W`; the all-ones vector has six entries, so the map is injective; ZARHIN00 Theorem 4.1 needs n odd ≥ 5 and `G ≅ A_n` or `S_n`: n = 5 | true | none |
| §2.7 Check 1: the dichotomy fails for `A₅(a)` | Brauer character of `W` on classes 5A, 5B, 3A | permutation character 1, 1, 0 minus 2 gives −1, −1, −2, that of `U ⊕ U^σ`; commutant `𝔽₄`, of dimension 2, neither 1 nor 16 | true | none |
| §2.7 Check 2: rank 16 against 8 | `E × E` | supersingular: 4 · 4 = 16; complex multiplication in characteristic 0: 4 · 2 = 8 | true | none |
| §0.1 Check: equal L-factors, different exterior squares | `χ` ramified with `χ²` ramified | `χ⊕χ⁻¹⊕χ⊕χ⁻¹`: ∧² = 1⁴ ⊕ χ² ⊕ χ⁻², factor `(1−T)⁻⁴`; `χ^⊕4`: ∧² = (χ²)^⊕6, factor 1; both degree-four factors are 1 | true | none |
| §0.1: ∧ⁱ of an isobaric witness | partitions 4, 3+1, 2+2, 2+1+1, 1⁴ | ∧²(⊕) = ⊕∧² ⊕ pairwise ⊗; ranks 6 = 6, 3+3, 1+1+4, 1+2+2+1, six characters; ∧³ = dual ⊗ det, ∧⁴ = det | true | none |
| §0.3 (2): the comparison at v = p | π ordinary at p, `ρ_(A,p)` de Rham and pure | hypotheses of the supplier's §2.9 all met over ℚ; README states Fontaine's Weil–Deligne representation at p | true | none |
| §9.3 Check: a non-symmetric isomorphism `W → W^D` | `W = (ℤ/2)² ⊕ μ₂²`, σ the swap | λ = [[0,1],[1,0]] in blocks is symmetric and `⟨w,w⟩ = m(e)² = 1`; λ∘(σ,1) = [[0,1],[σ,0]] has dual [[0,σ^D],[1,0]], equal only when σ = 1 | true | none |
| §9.4: π spherical at 2 and 3, attached at 2 | A good ordinary at 2 and 3, attached at 3 | §2.6 at 2 (ℓ ≠ 3) and §2.9 at 3 give unramified pure parameters; irreducible unramified principal series; unit roots at 2 give ordinarity; Frobenius polynomials agree off {2,3,N} | true | none |
| Description: counts and the paragraphs on this roadmap | merge base `c62fffa` against this head | 51 `README.md` and 7 Lean files changed, nothing outside `TauCetiRoadmap/`; this folder 10 gap slugs → 0; 114 slugs gone tree-wide = 111 counted + 2 "beyond the declarations counted" + 1 "not needed" | consistent | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `e022175`.

- Source locators checked against the text: 9 in the changed passages. ZARHIN00 §3 and Lemma 3.1, pp. 3–4 (lines 97–135), Theorem 4.1, p. 5 (line 186); BCGP25 §9.5 opening, p. 206 (line 9561), proof of Theorem 8.3.2, p. 186 (line 8572), proof of Lemma 9.4.2, p. 205 (line 9547), Definition 1.8.25, p. 16 (lines 750–757), Lemma 10.3.1 and Lemma 10.3.6 (lines 9981, 10182); BCGP21 Definition 9.1.1, p. 249 (line 11983), proof of Theorem 9.3.1, p. 258 (lines 12428–12444). Sampled targets in changed passages (§§0.3, 5.3, 6.2, 9.4): their source locators are unchanged and the changed routes are the rows above.
- Cross-roadmap citations resolved at this head: 14 rows above, in eight suppliers; three cited sections (NeronModelsAndSemistableAbelianVarieties §6.15, GSp4NonregularModularityLifting §2.9, OrdinaryAutomorphicFormsAndModularityLifting §2.16) are supplier additions of this pull request, each listed with this roadmap among the supplier's consumers.
- Record against the merge base: 10 layers, none removed, retitled or added; headings 0 removed, 3 added (§§1.6, 2.7 and the supplier subsection for ArithmeticStatisticsPartVIII); no Lean declaration removed or added.
- Supplier order: `depcheck: 35 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass; the only note is the bare `import Mathlib`, which is form and not raised. Elaboration of `Suggested.lean`: exit 0, no output; the file has no declaration, no `sorry` and no `set_option`, so no signature comparison and no one-tactic probe applies. Its docstring names no removed contract.
- Overlaps: #4628 and #4629 conflict with this pull request in this README and others, #5417 merges cleanly; the description states the order for each. No id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids. None of the ids that several pull requests add (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) is cited by this README: the second to merge renumbers its addition and its citations.
- Pull request text: read from the live body (65,489 characters, live head `fe8df41`). The bullet "16 declarations closed by statements of the consumer" (§§1.6 and 2.7; the symmetric self-duality assumed in §§9.3–9.4), the paragraph "The rest of AbelianSurfacesModularity" (§6.15, §2.9, §2.16, §3.5, §11.0h with §1.11, "Two of the seven are closed by statements of the roadmap") and "README files (51) and seven Lean files" each agree with the head. No correction.

Downstream use: not repeated; this is an incremental re-review. The one headline statement whose hypothesis changed is §9.3 (and §9.4 through it): the Cartier self-duality of `W` is now assumed symmetric, as A4.13 needs, and the description says so.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared. The residual-image criteria of §§1.6 and 2.7 are stated nowhere else: FaltingsFinitenessAndIsogenyTheorems R28.4 owns semisimplicity and the isogeny criterion, and the Scope and ownership says so.

Source independence: changed passages only; 4 passages compared with 3 sources (the route of §1.6 with BCGP25 §9.5, opening paragraph; the route of §2.7 with ZARHIN00 §3; the exterior-power bullet of §0.1 with BCGP25 Definition 1.8.25 and the proof of BCGP21 Theorem 9.3.1; the statement of §9.3 with BCGP25 Lemmas 10.3.1 and 10.3.6), none shared: the sources assert the first in a clause and the README's argument is its own; the second uses Zarhin's reduction in the README's words. Largest share BCGP25, as in the previous review. No layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text. KIS99 is now cited only through NeronModelsAndSemistableAbelianVarieties §6.15, which was read.
- Kim (2003), Henniart (2009) and Ramakrishnan (2000), cited by the supplier sections §11.0h and §1.11: not read; this README cites the supplier sections, which were read.

## Source issues

- **Gap** in BCGP25 at the proof of Theorem 8.3.2, p. 186: the source says `End = ℤ` for an arbitrary abelian surface with mod-2 image containing A₅(b) follows from Zarhin's Theorem 2.1; it should be Zarhin's Theorem 4.1 with the argument of his §3 and Lemma 3.1, Theorem 2.1 being stated for hyperelliptic Jacobians; affects nothing.
- **Gap** in BCGP25 at Lemma 10.3.6, p. 219, and Theorem 10.3.9, p. 221: the source says a finite flat model isomorphic to its Cartier dual suffices; it should be a model with an isomorphism `λ` satisfying `λ^∨ = −λ`, which Lemma 10.3.1, applied in the proof, requires; affects a stated result.
- **Misprint** in BCGP25 at §1.8.22, p. 15: the source says the Galois representations of a non-general-type π are reducible for regular algebraic π; it should be for weights `k_v ≥ l_v ≥ 2`, as the cited BCGP21 Lemma 2.9.1 states and the paper's weight-two use needs; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with the largest share of the locators, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.
