# Review of HigsonKasparov (pull request #10264 at 0e12853)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: `Suggested.lean` now states the K-theory comparison of the full and the reduced crossed product of an a-T-menable group, with the faithfulness hypothesis, and the docstring no longer says that the pinned Tau Ceti lacks a reduced crossed product. There is no small correction and one format note, not blocking. The provenance and licence questions of the earlier reviews remain for the human reviewers.

## N01 — §10.2 says "a Hilbert space" where the Lean statement fixes its universe

In §10.2 (line 499) ρ is "a faithful representation ρ of B on a Hilbert space"; in `bijective_unitizationK_map_fromFull` the Hilbert space lies in the universe of the coefficient algebra, because `TauCeti.CStarAction.RegularCrossedProduct.fromFull` is declared only there. Nothing is lost (a separable C*-algebra has a faithful representation on a separable space, in any universe), so a clause "in the universe of B" in §10.2 would be enough, if wanted.

## Previous findings

- R01 — repaired: `bijective_unitizationK_map_fromFull` (Suggested.lean, line 97) states the bijections on `UnitizationKZero` and `UnitizationKOne` with `hρ : Function.Injective ρ`; §10.2 (line 499) names it; the docstring bullets no longer say "no reduced crossed product".
- C01 — repaired: the description opens with the summary block; its validation paragraph says the later commits change "the second theorem with its imports, and the docstring" and OperatorKTheory §7.8.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `bijective_unitizationK_map_fromFull` (§10.2) | G trivial; G = ℤ, A = ℂ; G = F₂, A = ℂ; G compact | trivial: both sides A, map the identity; ℤ: C(𝕋) both sides, K₀ = K₁ = ℤ; F₂: K₀ = ℤ, K₁ = ℤ² both sides; compact: λ an isomorphism | bijective in each | none |
| same, hypothesis `hG` | G = SL(3, ℤ), A = ℂ (property T, not a-T-menable) | Kazhdan projection p ∈ C*(G): [p] ≠ 0 in K₀ (trivial representation sends it to 1 ∈ K₀(ℂ)), λ(p) = 0 | K₀ map not injective, so `hG` is used | none |
| same, hypothesis `hρ`; new Check of §10.2 | G = ℤ, trivial action on ℂ, ρ = 0 | full: C*(ℤ) ≅ C(𝕋), K₀ = ℤ; regular algebra: closure of {0} = 0, K₀ = 0 | ℤ → 0 not injective; Check true and separates | none |
| same, context | elaborated type against §10.2 | second countable, locally compact, Hausdorff G; separable A; left Haar μ (`IsHaarMeasure`); H in universe of A; `IsATMenable G` explicit | all binders present; none dropped | N01 |
| §10.2: `UnitizationKOne` is K₁ of OperatorKTheory §2.2 | definition at the pin, 𝕜 = ℂ | kernel of π₀GL_∞(A⁺) → π₀GL_∞(ℂ), topological (stable components), not GL/commutators; §2.1 has the polar deformation x ↦ x(x*x)^(−t/2) | the topological K₁; README sentence true | none |
| §10.2: regular algebra of faithful ρ is B ⋊_r G | ρ degenerate faithful: ρ = ρ_ess ⊕ 0 | Ind ρ = Ind ρ_ess ⊕ 0, same norm on C_c(G, B); `of_injective` needs only injectivity | reduced norm; no nondegeneracy needed | none |
| Docstring: "no Kasparov groups, equivariant or not" | search of the pinned Tau Ceti for definitions named Kasparov or KK | none (only docstring mentions and unrelated `KK` binders) | true | none |

The rows for untouched statements stand as in the previous review, of `b1b3bea`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.2 | OperatorKTheory §1.3 | yes | yes | K₀(A) = ker K₀(ε), functorial for all *-homomorphisms |
| 10.2 | OperatorKTheory §2.1 | yes | yes | polar deformation comparing invertibles with K₁ |
| 10.2 | OperatorKTheory §2.2 | yes | yes | nonunital K₁ as ker(K₁(A⁺) → K₁(ℂ)), functorial |
| 10.2 | OperatorKTheory §5.1 | yes | yes | unchanged since the previous review |
| 10.2 | OperatorKTheory §5.4 | yes | yes | KK_i(ℂ, B) ≃ K_i(B), natural, for trivially graded σ-unital B |
| 10.2 | OperatorKTheory §6.3 | yes | yes | a KK-equivalence induces isomorphisms in both variables |

- Source locators: none opened this round; the one changed locator (Higson–Kasparov, p. 26) is under Not verifiable.
- Library declarations opened at the pin: `TauCeti.UnitizationKOne` and its `map` (`TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Basic.lean`), `TauCeti.UnitizationKZero` and its `map` (`TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Unitization/Basic.lean`), `regularAlgebra`, `RegularCrossedProduct.of_injective` and `fromFull` (`TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Regular.lean`), `FullCrossedProduct` (`.../CrossedProduct/Full.lean`).
- Automatic checks: all of the worker's checks passed. Run again: `depcheck: 165 roadmaps, 1146 edges, 0 problem(s)`; `sections: 0 finding(s) against 9c8f9799ade2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HigsonKasparov/Suggested.lean` gives two `sorry` warnings (lines 80 and 97) and nothing else. One-tactic probe of the new theorem (`first | simp | rfl | infer_instance | exact?`): not closed, so it is no padding.
- Headlines: γ = 1, K-amenability with its KK-equivalence and Baum–Connes are named in the docstring as not statable (no Kasparov groups at the pin); the two statable ones are stated.
- Changes outside the folder: `TauCetiRoadmap/OperatorKTheory/README.md` only (the supplier addition §7.8, which has its own review; one line of it changed since `b1b3bea`, adding naturality in B). `metadata.toml` has `core = true`. No fingerprint of an existing unit changes.
- Pull request text: title and description read against this head; nothing contradicted, the second theorem and its imports are described.
- Filed text: none found.

Overlap check: read OperatorKTheory, CStarClassification, FactorRigidity; nothing shared beyond what the earlier reviews recorded (KK products with OperatorKTheory, the Haagerup property with FactorRigidity, both cited); the diff adds no object, only a statement on pinned Tau Ceti carriers.

Source independence: changed passages only; 0 passages compared with 0 sources, since the one source of the changed locator could not be read; the changed text is a consequence stated on library carriers and one computed Check. Higson–Kasparov has the largest share of the locators and remains unread; no layer was added, removed or reordered.
Research link: Kasparov–Skandalis (2003) use A(H), the Dirac extension and Higson–Kasparov's Theorems 6.10 and 7.8 to prove the Novikov conjecture for groups acting on bolic spaces (their §8, read); the README's Summary gives the Baum–Connes conjecture with coefficients for amenable and free groups.
Scope: mainstream mathematics — Higson–Kasparov, Invent. Math. 144 (2001); Kasparov–Skandalis, Ann. Math. 158 (2003); Guentner–Higson–Trout, Mem. AMS 148 (2000), as previously verified. Added Kasparov, Invent. Math. 91 (1988), and Tu, K-Theory 16 (1999), verified through [Kasparov's bibliography](https://as.vanderbilt.edu/math/bio/?who=gennadi-kasparov) and [Numdam's bibliography](https://www.numdam.org/articles/10.24033/asens.2283/).

## Filed text

Filed text: none found.

## Not verifiable

- Higson–Kasparov, p. 26, cited in §10.2 and in the new docstring for the K-theory consequence of K-amenability: the article is paywalled and unread; the statement was checked by its derivation from §10.1 and OperatorKTheory §§5.4 and 6.3 and on the instances of the table.
- Kasparov (1988) and Tu (1999), at the locators of §§11.3 and 11.6, remain unread, as in the previous review; those passages did not change.

## Source issues

- none

## For the human reviewers

- Not tested: Higson–Kasparov carries the largest share of the locator occurrences (78 of 117 at the earlier count) and could not be read, so the wording and arrangement of Layers 2, 3, 5–9 were not compared with it.
- Licence: the README's Provenance section names FireflySentinel/bost-conjecture (Apache 2.0, by the pull request's author) as a source; the Lean file was not compared with it. Its headline statements are Higson–Kasparov's.
- Licence: the copyright line of `TauCetiRoadmap/HigsonKasparov/Suggested.lean` (line 2) names a person, not the pull request's account or the project.
