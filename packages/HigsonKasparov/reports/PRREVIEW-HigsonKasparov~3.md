# Review of HigsonKasparov (pull request #10264 at b1b3bea)
**Verdict:** needs changes

**Summary.** Changes are needed, on one point: the rewritten docstring of `Suggested.lean` says that the pinned Tau Ceti has no reduced crossed product, but it has one, and with it the K-theory half of the K-amenability headline is statable and is not stated. The three findings of the previous review (the descent groups of §11.3, the spectral criterion of §3.3, continuity of cutoff functions in §4.1) are repaired, and the rewritten §11.6 answers the earlier question. There is one small correction and no format note. The provenance and licence questions of the previous review remain for the human reviewers.

## R01 (P2) — The pinned Tau Ceti has the reduced crossed product, so the K-theory comparison of full and reduced crossed products is statable and absent

The module docstring of `TauCetiRoadmap/HigsonKasparov/Suggested.lean` (lines 32–36) now says of the K-amenability headline that there is "no reduced crossed product" and that "the K-theory comparison of full and reduced crossed products lacks only the reduced crossed product"; the Baum–Connes bullet (line 38) repeats "no reduced crossed product". A reader concludes that nothing of the second headline of the Summary ("the two have isomorphic K-groups") can be tested at the pins. That is not so.

At the pin, `TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Full.lean` defines `TauCeti.CStarAction.FullCrossedProduct α μ`, and `TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Regular.lean` defines `TauCeti.CStarAction.regularAlgebra α ρ μ`, the norm closure of the integrated regular representation on L²(G, H) induced from a representation ρ of the coefficient algebra (its module docstring cites Williams, Chapter 7, for this realization of the reduced crossed product), together with the quotient map `TauCeti.CStarAction.RegularCrossedProduct.fromFull α μ ρ : FullCrossedProduct α μ →⋆ₙₐ[ℂ] regularAlgebra α ρ μ`. For faithful ρ this is B ⋊_r G and `fromFull` is λ_B of §10.1. The following elaborates against the pinned libraries, with `sorry` the only warning (the two definitions of the file copied in front of it, and `Mathlib.Analysis.CStarAlgebra.Classes` and the three Tau Ceti modules imported):

```lean
theorem probe_K {G : Type u} {A : Type v} {H : Type v}
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G] [NonUnitalCStarAlgebra A]
    [TopologicalSpace.SeparableSpace A] [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] (α : CStarAction G A) (ρ : A →⋆ₙₐ[ℂ] (H →L[ℂ] H))
    (hρ : Function.Injective ρ) (μ : Measure G) [μ.IsHaarMeasure]
    [μ.InnerRegularCompactLTTop] (hG : IsATMenable G) :
    Function.Bijective (UnitizationKZero.map (R := ℂ) (RegularCrossedProduct.fromFull α μ ρ)) ∧
    Function.Bijective (UnitizationKOne.map (A := FullCrossedProduct α μ)
      (B := ↥(regularAlgebra α ρ μ)) (RegularCrossedProduct.fromFull α μ ρ)) := by
  sorry
```

The hypothesis `hρ` is needed (for ρ = 0 the target is 0), and H lives in the universe of A, as `fromFull` requires. Smallest change: state this theorem in `Suggested.lean` under Layer 10 (README §§10.1–10.2), name it in §10.1 or §10.2 of the README, and correct the two bullets of the docstring: K-amenability itself and the KK-equivalence still lack the equivariant Kasparov groups; the Baum–Connes bullet lacks the equivariant Kasparov groups and RK^G(EG; B), not the reduced crossed product. The supplier list "From Tau Ceti" of the README would then name the three declarations.

## C01 — The pull request's description opens with the output of a command-line tool

The description begins, before the summary block, with eight lines starting "hint: if you need to wait for this pull request to be reviewed, merged, or closed before continuing", which are instructions printed by a tool to its user and say nothing about the change. Delete them. Its validation paragraph says the last commit "changes prose and a docstring only"; that commit also rewrites OperatorKTheory §7.8 (σ'_B, the Blackadar locators), which the paragraph on supplier additions does describe, so one clause there saying so would be enough.

## Previous findings

- R01 — repaired: §11.3 (line 538) writes Λ_Y and both sides of the descent isomorphism in ℛKK, "for the given C₀(Y)-structure of B", and adds the two-point Check (ℤ² against ℤ⁸, line 543).
- R02 — repaired: §3.3 (line 176) now asks for "only finitely many of them, counted with multiplicity, below each finite bound", and the transcendental-τ example is a Check (line 184).
- R03 — repaired: §4.1 (line 209) says "the continuous functions satisfying `TauCeti.MulAction.IsCutoff`", with the reflection example as a Check (line 218) and "with no continuity condition" in the supplier list.
- C01 — partly repaired: the docstring names `TauCeti.UnitizationKZero` and `TauCeti.UnitizationKOne`, but its new reason, "lacks only the reduced crossed product", is false at the pin: R01 above.
- Question on §11.6 — answered: the comparison map is now x ↦ μ^(A ⊗ F)(x ⊗_F σ_F(η)), with target K_*((A ⊗ F) ⋊ G), and injectivity of μ^F is derived from the naturality of §11.2.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.3 compact-resolvent criterion (reworded) | H = ℝ, h = 2, α = 1/2; h = 0; one infinite-dimensional eigenspace, λ = 1 | energies 4k, finitely many below each bound; h = 0: all energies 0, infinitely many; λ = 1: energy 1 with infinite multiplicity | both directions hold | none |
| §3.3 new Check (τ transcendental) | α = 1/2, λ_j² = 1 + τ^j, j from 0 or from 1 | Σ d_j(1 + τ^j) = 0 gives d_j = 0 for j ≥ 1, then 2d_0 = 0; multiplicity 2^r; 1 + τ^j → 1 | true; h has no compact resolvent, so no clash with the first clause | none |
| §4.1 comparison with `IsCutoff` | Γ proper, K compact, L = supp c ∩ ΓK | L compact ⇒ {g : gK ∩ L ≠ ∅} finite; finitely many g ⇒ L a finite union of closed subsets of compacts | finiteness conditions equivalent; continuity now separate | none |
| §4.1 new Check | ℤ/2 on ℝ, step function | c(x) + c(−x): 1 + 0 for x ≠ 0, 1/2 + 1/2 at 0; nonnegative; group finite; jump at 0 | satisfies the three fields of `IsCutoff`, discontinuous | none |
| §11.3 descent isomorphism | G trivial, Y two points, B = ℂ², i = 0 | ℛKK(Y; C(Y), B) = ℤ ⊕ ℤ; right side ℛKK(Y; C(Y), B) = K₀(ℂ²) = ℤ²; Λ_Y = 1 | agree | none |
| §11.3 new Check | same | RKK(Y; C(Y), B) = ℛKK(Y; ℂ⁴, ℂ⁴): two fibres KK(ℂ², ℂ²) = ℤ⁴ each, ℤ⁸ ≠ ℤ² | true | none |
| §11.6 comparison map | G trivial, A = ℂ², η = (1, 0), D = (1, 0)ᵀ, F arbitrary | γ = 1; E = diag(1, 0); x ↦ (x, 0) ∈ K_*(F)²; E′-part = first summand | isomorphism onto the E′-part; types: σ_F(η) ∈ KK^G(F, A ⊗ F) | none |
| §11.6 injectivity of μ^F | naturality of §11.2 with a = σ_F(η) | μ^F(x) ⊗ j_G(σ_F(η)) = μ^(A ⊗ F)(x ⊗_F σ_F(η)); right side injective in x | μ^F injective | none |
| Docstring: "no reduced crossed product" | pinned `Regular.lean`; G compact; G = F₂, A = ℂ; ρ = 0 | `regularAlgebra`, `fromFull` exist; probe elaborates; compact: `fromFull` bijective; F₂: K-groups agree; ρ = 0: target 0 | claim false at the pin; headline clause statable | R01 |

The rows for untouched statements stand as in the previous review, of `aa2344a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | UnboundedOperators UO-A01–UO-A03 and UO-E01 | yes | yes | unchanged since the previous review |
| 4.1 | HilbertModules §5.1 | yes | yes | C₀(X)-algebras |
| 11.3 | OperatorKTheory §§7.1, 7.2 and 7.8 | yes | yes | §7.8 at this head still defines σ_B and the exterior product |
| 11.6 | OperatorKTheory §§7.1, 7.2 and 7.8 | yes | yes | σ_F of §7.8; descent of §7.2 |

- Source locators: none of the changed locators could be opened (see Not verifiable); the changed passages were checked by computation and against the pinned library.
- Library declarations opened at the pin: `TauCeti.MulAction.IsCutoff` and `isCutoff_div_finsum` (`TauCeti/Topology/Algebra/GroupAction/Cutoff.lean`), `UnitizationKZero` and its `map`, `UnitizationKOne` and its `map`, `FullCrossedProduct`, `regularAlgebra`, `RegularCrossedProduct.fromFull`.
- Automatic checks: all of the worker's checks passed. Run again: `depcheck: 169 roadmaps, 1168 edges, 0 problem(s)`; `sections: 0 finding(s) against 9c8f9799ade2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HigsonKasparov/Suggested.lean` gives the `sorry` warning of `isATMenable_iff_hasHaagerupProperty` and nothing else; the diff changes no declaration, only the module docstring. The statement of R01 elaborates with one `sorry` warning.
- Changes outside the folder: `TauCetiRoadmap/OperatorKTheory/README.md` only, the supplier addition §7.8, which has its own review; the citations of §7.8 from §§10.1, 11.3, 11.6 and 11.7 still resolve. `metadata.toml` has `core = true`.
- Pull request text: title and description read against this head; C01.
- Filed text: none found.

Overlap check: read OperatorKTheory, CStarClassification, FactorRigidity; nothing shared beyond what the previous review recorded (KK products with OperatorKTheory, the Haagerup property with FactorRigidity, both cited); the diff adds no object.

Source independence: changed passages only; 0 passages compared with 0 sources, since no source of a changed locator could be read; the changed sentences are corrections of the roadmap's own statements and three computed Checks. Higson–Kasparov has the largest share of the locators (78 of 117 at the previous count) and remains unread; no layer was added, removed or reordered.
Research link: Kasparov–Skandalis (2003) use A(H), the Dirac extension and Higson–Kasparov's Theorems 6.10 and 7.8 to prove the Novikov conjecture for groups acting on bolic spaces (their §8, read); the README's Summary gives the Baum–Connes conjecture with coefficients for amenable and free groups.
Scope: mainstream mathematics — Higson–Kasparov, Invent. Math. 144 (2001); Kasparov–Skandalis, Ann. Math. 158 (2003); Guentner–Higson–Trout, Mem. AMS 148 (2000), as previously verified. Added Kasparov, Invent. Math. 91 (1988), and Tu, K-Theory 16 (1999), verified through [Kasparov's bibliography](https://as.vanderbilt.edu/math/bio/?who=gennadi-kasparov) and [Numdam's bibliography](https://www.numdam.org/articles/10.24033/asens.2283/).

## Filed text

Filed text: none found.

## Not verifiable

- Kasparov (1988), Theorem 2.14, p. 159, Definition 2.19 and Propositions 2.20–2.21 (§11.3): the source service found no legal copy; the locators are unread.
- Tu (1999), Lemma 5.11 and Proposition 5.12, pp. 163–164, Theorem 5.19, Proposition 5.20, Remark 5.21 and Proposition 5.23 (§11.6): the source service reached only a landing page on a host it could not classify; unread, so the form of the comparison map in §11.6 was checked by its types and on an example, not against Tu.
- Higson–Kasparov, Lemma 3.2, p. 32 (§3.3), and Kasparov–Skandalis, Theorem 5.4, as applied with the reworded hypotheses: Higson–Kasparov is paywalled; Kasparov–Skandalis was not opened again this round (the previous review read it at that theorem).

## Source issues

- none

## For the human reviewers

- Not tested: Higson–Kasparov carries 78 of 117 locator occurrences and could not be read, so the wording and arrangement of Layers 2, 3, 5–9 were not compared with it.
- Licence: the README's Provenance section names FireflySentinel/bost-conjecture (Apache 2.0, by the pull request's author) as a source; the Lean file was not compared with it. Its headline statements are Higson–Kasparov's.
- Licence: the copyright line of `TauCetiRoadmap/HigsonKasparov/Suggested.lean` (line 2) names a person, not the pull request's account or the project.
