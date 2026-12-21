# Review of StableReduction (pull request #7690 at dfe5efa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `18fd259`. The change adds §2.9, the H-projective and H-quasi-projective morphisms of the Stacks Project, at the end of Layer 2. Its definitions and clauses (a)–(e) are true as stated. The six Stacks locators say what they are cited for. Every Tau Ceti and Mathlib declaration its route names exists at the pins and says what the route uses. The three Checks are true when computed, and no other roadmap or pinned library states the notion. There are no findings. There are two small corrections, one of them on untouched text for a separate pull request, and one format note. Nothing is left for a human to decide.

## C01 — The downstream consumers do not name ResolutionInPositiveCharacteristic, the roadmap §2.9 is written for

Someone who later revises §2.9 cannot tell from this README that another roadmap depends on each of its clauses. ResolutionInPositiveCharacteristic cites StableReduction §2.9 in the *Needs:* lines of its 8.1, 8.2 and 9.1–9.4 (its README, lines 635, 657, 694, 716, 748, 781). It uses (a) for properness, (b) and (c) to pass between projectivity over a field and H-projectivity, and (d) for the resolution morphism of 8.1. The list under `## Downstream consumers` (lines 1832–1844) names only EllipticCurves, NeronModelsAndSemistableAbelianVarieties and StableReductionPartII.

One bullet would fix this, for example: "ResolutionInPositiveCharacteristic Layers 8–9 use §2.9: H-projectivity of its resolutions and compactifications, (c) to pass between projectivity over a field and H-projectivity, and (b) and (d) for compositions and for morphisms between projective schemes."

## C02 — Untouched text: §1.3 (line 285) and §7.1 (lines 1180 and 1186) call two declarations Tau Ceti's, but the pinned Tau Ceti has neither

This text is untouched, so the repair belongs in a separate pull request. A reader who looks for either name finds nothing. §7.1 names `TauCeti.HasNodalReduction.exists_finrank_le_two_of_genus_eq_zero` in its text and on its *Needs:* line. The pinned Tau Ceti states that result as `TauCeti.HasNodalReduction.exists_finrank_le_two_and_iso_projectiveLine_of_genus_eq_zero`, in `AlgebraicGeometry/Curves/StableReduction/GenusZero.lean`. That theorem gives a finite DVR extension of degree at most two, `C_{K'} ≅ ℙ¹_{K'}`, and nodal reduction over its local ring, so renaming the citation is enough.

§1.3 cites `Scheme.exists_split_singularLocus` for the splitting of the singular locus after a finite separable extension. The pin has only the split-chart isomorphism `TauCeti.NodeAlgebra.splitSingularLocusIso`, in `AlgebraicGeometry/Curves/Node/Branches.lean`. Stating the splitting in prose as part of §1.3's target would remove the dangling name.

## N01 — Layer 2's Dependencies paragraph (lines 622–626) and the Tau Ceti list under `## Exact supplier contracts` do not mention the projective-morphism declarations §2.9 uses

These are `TauCeti.AlgebraicGeometry.IsProjective`, `AlgebraicGeometry.Scheme.IsProjectiveOver` and the Segre embedding. One clause in each list would keep the two lists complete.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.9 definition, H-projective | `n = 0`; `X = ∅`; `S = ⊔ₙ Spec k` | `ℙ⁰_S = S ×_ℤ Spec ℤ = S`, so closed immersions qualify; `∅ ↪ ℙ⁰_S`; Stacks Def. 29.44.1(2) is the same clause | agrees with source | none |
| §2.9 definition, H-quasi-projective | `𝔸¹_k ⊂ ℙ¹_k`; closed `Z ⊂ 𝔸ⁿ_k ⊂ ℙⁿ_k` | Noetherian source, so the immersions are quasi-compact; Stacks Def. 29.41.1(2): quasi-compact immersion into `ℙⁿ_S` | agrees with source | none |
| (a) H-projective ⇒ `IsProjective` ⇒ proper | `F = 𝒪_S^{n+1}` | Tau Ceti `IsProjective`: closed immersion into `projectiveBundle S F`, F quasi-coherent of finite type (locally finitely generated); `IsProjective.isProper` instance | true; Stacks 29.44.3, 29.44.5 | none |
| Check 1 (converse of (a) fails) | `S = ⊔ₙ sₙ`, `X = ⊔ ℙⁿ_k` | F of rank `n+1` on `sₙ` is locally of finite type, so X → S is `IsProjective`; `ℙⁿ_k ↪ ℙᴺ_k` forces `n ≤ N`, which fails for `n > N` | true | none |
| (b) composition, base change, closed immersions | `n = m = 1`; `n = 0` | `(n+1)(m+1) − 1 = 3 = nm+n+m`, the Segre `ℙ¹×ℙ¹ ↪ ℙ³`; `n = 0` gives `ℙᵐ` | true; Stacks 29.44.7, 29.44.8 | none |
| (c) over `Spec R` ⇔ `IsProjectiveOver R` | `R = k`, `X = ℙⁿ_k`; `X = ∅`; `R = ℤ` | ⇒ take `M = R^{n+1}`; ⇐ `exists_isClosedImmersion_pi` embeds in `Proj Sym_R R^{n+2} = ℙ^{n+1}_R` | true at pin | none |
| (d) `Y → X` H-projective when X → S is separated | separated `X`; `X` = `ℙ¹` with doubled origin, `Y = ℙ¹` | `(φ,h)` closed by `IsClosedImmersion.of_comp`; non-separated case: one copy `ℙ¹ ⊂ X` is open, not closed, so not proper | true; separatedness needed | none |
| (e) and Check 3 | `I = ∅`; `#I = n+1` | `Proj ℤ = ∅` (every prime contains `R₊ = 0`), so X = ∅; `S × Proj ℤ[x_I] = ℙⁿ_S` | true | none |
| Check 2 | `𝔸¹_k → Spec k` | open, quasi-compact `𝔸¹ ⊂ ℙ¹`; not universally closed: `V(xy−1) ⊂ 𝔸²` projects onto `𝔸¹ ∖ 0` | true | none |
| Locators of §2.9 | tags 01W8, 01VW, 01W9, 01WC, 01WE, 01WF; section 01W7 | Def. 29.44.1(2), Def. 29.41.1(2), Lemmas 29.44.3, 29.44.5 (locally projective ⇒ proper), 29.44.7, 29.44.8 | each supports its claim | none |
| §2.5, cited by §2.9 | what §2.9 uses | projective morphisms over a general base, relative `Proj`, its base change (Stacks 27.16.10), affine-base comparison with `Proj A(S)` | states what is used | none |
| §7.1 name (untouched) | pinned Tau Ceti | `…exists_finrank_le_two_of_genus_eq_zero` absent; `HasNodalReduction.exists_finrank_le_two_and_iso_projectiveLine_of_genus_eq_zero` present | name wrong | C02 |
| §1.3 name (untouched) | pinned Tau Ceti | `exists_split_singularLocus` absent; only `NodeAlgebra.splitSingularLocusIso` on the split chart | name dangling | C02 |
| `Suggested.lean` (unchanged) | elaborated at this head | warnings: `sorry` at lines 61, 79, 104 only, plus one `#check` output | stands | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.9 | StableReduction §2.5 (own) | yes | yes | relative `Proj`, base change, projective morphisms; §2.9 cites no other roadmap |
| ResolutionInPositiveCharacteristic 8.1 | StableReduction §2.9 | yes | yes | (a), (c), (d): properness, projective ⇔ H-projective over k, the resolution morphism |
| ResolutionInPositiveCharacteristic 8.2 | StableReduction §2.9 | yes | yes | the closed immersion `i : X → ℙⁿ_S` and the form (e) |
| ResolutionInPositiveCharacteristic 9.1–9.4 | StableReduction §2.9 | yes | yes | (a), (b), (c); H-quasi-projectivity used straight from the definition |

- Previous review of this folder: no findings. Its two small corrections on §8.8 are repaired on main. §8.8 now gives very ampleness "for every `n ≥ 3`" and the `n = 3` case over an arbitrary field (Stacks 0E8X). It now says to "Prove it as they do (pp. 77–78)", with *Needs:* §§2.3–2.4, §§3.1–3.2.
- Source locators read: six Stacks tags (01W8, 01VW, 01W9, 01WC, 01WE, 01WF) and the section list 01W7. All six are among the locators the consumer README's references already give.
- Library at the pins: Tau Ceti `TauCeti.AlgebraicGeometry.IsProjective` (`AlgebraicGeometry/Morphisms/Projective.lean`). `AlgebraicGeometry.Scheme.IsProjectiveOver`, `isProjectiveOver_proj`, `IsProjectiveOver.of_isClosedImmersion` and `IsProjectiveOver.exists_isClosedImmersion_pi` (`ProjectiveSpectrum/ProjectiveOver/Basic.lean`). `Proj.isClosedImmersion_segre` (`ProjectiveSpectrum/Segre.lean`) and `Proj.isPullback_baseChange` (`ProjectiveSpectrum/BaseChange.lean`). `GradedQuasicoherentAlgebra.isPullback_relativeProjPullbackHom` (`RelativeProj/BaseChange/Basic.lean`). Mathlib `IsClosedImmersion.of_comp` (`Morphisms/Separated.lean`). Neither library has an H-projective notion or a `ℙⁿ_S`.
- Automatic checks: all passed. Dependency check: `depcheck: 70 roadmaps, 255 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 18fd259ddd45`. Elaboration of `Suggested.lean`: `sorry` is the only warning. `metadata.toml` has `core = true`.
- Placement and record: 49 insertions, 0 deletions. `2.9` occurs nowhere at the merge base. §2.9 follows §2.8 and precedes `### Examples`. All 12 layers are kept with their titles. There is no record line, gap, HTML comment or hidden character, and no other file of the folder or outside the named folders changes. Of the fifteen sampled targets only §2.9 lies in changed text; §2.5 was read for what §2.9 uses, and the rest is untouched and unaffected.
- The pull request's text: the supplier-additions sentence names StableReduction "new sections at the end of a layer, cited from this roadmap". The head shows exactly §2.9 at the end of Layer 2, and no sentence about this folder is contradicted.
- Downstream use: ResolutionInPositiveCharacteristic 8.1 step 4, an H-projective resolution of a projective X over k, 4 clauses. X projective over k is H-projective → §2.9 (c); X separated → §2.9 (a); Y projective over k is H-projective → §2.9 (c); `f : Y → X` H-projective → §2.9 (d). Its 9.2 composition step → §2.9 (b).
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations (main), AlgebraicModuliForArithmeticGeometry (main), ModularCurves (main), JacobianChallenge (main) and StableReductionPartII (main), and searched AlgebraicGromovWittenTheory (open) and every open head for H-projective notions and `ℙⁿ_S`. Nothing is shared. SchemeAndStackFoundations defers projective morphisms to StableReduction Layer 2 (its README, lines 8862 and 10166). ModularCurves and AlgebraicModuliForArithmeticGeometry use the Stacks notion of projectivity and projective bundles without defining H-projectivity. ResolutionInPositiveCharacteristic cites §2.9.

Source independence: changed passages only; 7 passages compared with 1 source (the Stacks tags above). Nothing is shared beyond forced definitional clauses such as "a closed immersion `X → ℙⁿ_S` over `S`". The Stacks Project has the largest share, 79 of about 92 locators. The diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: §2.9 is the projectivity of Hartshorne (1977, §II.4) and of the Stacks Project (§29.44). ResolutionInPositiveCharacteristic uses it for H-projective resolutions and compactifications toward Jannsen's (RS)_k. The roadmap's headlines are the stable reduction theorems of Deligne–Mumford (1969) and Artin–Winters (1971). This rests on the README and the Stacks Project.

Scope: mainstream mathematics — §2.9 states the H-projective morphisms of the Stacks Project (read at the tags), which are Hartshorne's projective morphisms (Springer GTM 52, 1977, §II.4; venue known, text not opened). The headlines are unchanged: Deligne–Mumford, Publ. Math. IHÉS 36 (1969), and Artin–Winters, Topology 10 (1971).

## Filed text

Filed text: none found.

## Not verifiable

- Hartshorne, §II.4, is named only for the scope line. Its text was not opened (paywalled), and no locator of the roadmap rests on it.

## Source issues

- none

## For the human reviewers

- none
