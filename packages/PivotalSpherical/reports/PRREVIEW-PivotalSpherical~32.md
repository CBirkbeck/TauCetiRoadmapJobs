# Review of PivotalSpherical (pull request #6418 at c6b93de)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `6fe03b7`. The braided pivotalization addition, its sources, dependencies, pinned interfaces and fingerprint classifications were checked; no blocking finding remains. All three earlier small corrections are resolved, and this review has no small corrections or format notes. The folder is ready for a human's final approval.

## Previous findings

The previous review had no blocking findings. Its three corrections are resolved:

- C01 — repaired: §6.8 now cites “Theorem 8.18.1 and Corollary 8.18.2(i)” (README lines 430–431); the References distinguish the Anderson–Moore–Vafa equation from finite order (lines 1322–1323).
- C02 — repaired on main and incorporated: the Layer 2 contract now names “`TauCeti.leftDim_ne_zero_of_surjective`” (line 1237), declared in `TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`, line 59. Commit `dfe497f6a` (#9794) is an ancestor of this head.
- C03 — repaired by integration: the description says “Both sets of source locators are preserved, which settles the integration order with #7706.” Commit `cecc0c320` (#7706) is an ancestor of this head; README lines 1318–1323 retain both the tensor-functor and braided-equivariantization locators.

## Filed text

Filed text: none found.

## Verified sound

Here `ω` is a primitive cube root of unity in ℂ; the pointed example has trivial associator and braiding `c(gᵃ,gᵇ) = ωᵃᵇ`. Its canonical spherical cover has simples `(gᵃ,ε)`, `ε = ±1`, and twist `εω^(a²)`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.8: double right dual preserves the braiding | Pointed `Vec(C₃)`, `a = b = 1`, standard duals | Tensorator is identity; `D²(c(g,g)) = ω`; braiding of the double duals is `ω`. | equal | none |
| §6.8: braiding intertwines the lifts | `(g,+1)`, `(g,−1)` | Both morphism-condition composites are `−ω`; in general naturality and `μ D²(c) = c μ` give the equality. | equal | none |
| §6.8: forward hexagon | Three degree-one objects | `c(g,g²) = ω²`; successive crossings give `ω·ω = ω²`. | equal | none |
| §6.8: reverse hexagon | Three degree-one objects | `c(g²,g) = ω²`; successive crossings give `ω·ω = ω²`. | equal | none |
| §6.8: faithful braided monoidal forgetting | Scalar endomorphisms of `(𝟙,+1)`; `(g,+1)`, `(g,−1)` | Distinct scalars `1,2` remain `1,2`; both tensor comparisons are identities; upstairs and downstairs braidings are `ω`. | faithful and braided | none |
| §6.8: induced twist is balanced | `(g,−1)`, `(g,+1)` | Tensor twist is `−ω⁴ = −ω`; balancing gives `(−ω)ω·ω² = −ω`. All 36 simple-pair combinations agree. | equal | none |
| §6.8: induced twist is ribbon | `(g,−1)` and its dual `(g²,−1)` | Twist on the dual is `−ω⁴ = −ω`; the linear dual of the original scalar twist is `−ω`. | equal | none |
| §6.8: double braidings agree under forgetting | `(g,+1)`, `(g,−1)` | Upstairs double braiding is `ω²`; downstairs it is `ω·ω = ω²`. | equal | none |
| §6.8: cover supports finite-order descent | All six simples of the pointed cover | Every twist has sixth power `1`; double braiding `ω²` has third power `1`, upstairs and downstairs. | compatible with cited use | none |
| §6.8: characteristic restriction and signed unit | `Vec` in characteristic 3; excluded characteristic 2 | In characteristic 3, lifts `1,−1 = 2` are distinct; in characteristic 2, `J² = I` for nonidentity `J=[[1,1],[0,1]]`. | restriction retained | none |
| §6.8 and its unchanged use by §6.9 | Nonbraided `Vec(S₃)` over ℂ | Six simples of norm `1` give dimension `6`; twelve signed lifts give `12 = 2·6`. | braiding remains conditional | none |
| §6.3: its use of the unchanged positive lift | `Vec(C₂)` over ℂ | Both pivotal characters give squared norms `(1,1)` and dimension `2`; only the trivial character gives dimensions `(1,1) = FPdim`. | added braiding changes no input | none |
| §6.9: nonvanishing through the unchanged cover | `Vec`, `Vec(C₂)` over ℂ; characteristic-two control | Dimensions `1` and `2` are nonzero; covers have dimensions `2` and `4`; characteristic-two dimension is `0`. | characteristic-zero hypothesis retained | none |
| §10.1: spherical-to-ribbon converse | Split graded vector spaces over an algebraic closure of 𝔽₃; pivotal character `n ↦ (−1)ⁿ` | In degree `1`, left and right dimensions are `2`; twist on degree `−1` and dual twist both equal `2`. | allows infinitely many simples | none |
| Layer 6 dependency addition | Section graph | New path `6.8 → 10.1 → Layer 2`; zero return paths to `6.8`, zero reported cycles. | acyclic | none |

- Sources: EGNO Definition 8.23.6 and its following paragraph, p. 251; §7.21, pp. 180–181; Theorem 8.18.1 and Corollary 8.18.2(i), pp. 233–234; HPT Proposition A.4 and Lemma A.5, pp. 45–46, read in full at these locators. Also checked EGNO Theorem 7.21.12, ENO Theorem 2.3, Remark 3.1 and Proposition 8.23 for the unchanged uses of §6.8, and DGNO Remark 2.10. Seeded targets covered in the affected chain: §§6.8, 6.9 and 10.1; the other sampled sections are outside this change.
- Pinned interfaces: `TauCeti.doubleRightDualFunctor` and its monoidal instance (`TauCeti/CategoryTheory/Monoidal/Rigid/DualFunctor.lean`, lines 358, 363); `Pivotalization`, its Hom condition, tensor isomorphism, forgetful and pivotal structures (`TauCeti/CategoryTheory/Monoidal/Pivotal/Pivotalization.lean`, lines 89, 107, 170, 145, 352, 356, 551); `balancedOfBraidedPivotal` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Balanced.lean`, line 60); `Functor.LaxBraided` and `Functor.Braided` (`Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean`, lines 381, 526).
- Supplier citations: the changed §6.8 has no cross-roadmap prerequisite; its added inputs are §10.1 and pinned APIs. BraidedFusionAndModularData §4.1, lines 431–438, consumes exactly the finite spherical cover, lifts of simple objects and faithful braided forgetting supplied here.
- Record and fingerprints: all 75 headings match the merge base; no old item or Lean declaration is removed. Of this folder's 10 classified units, §6.8 correctly is `strengthened`; Layer 6 and §§6.1–6.7, 6.9 correctly are `editorial`, since their statements are unchanged and the dependency sentence expressly applies only to the new paragraph.
- Lean: the original file elaborates with 21 `sorry` warnings only; a separate copy prints all 32 actual named declaration types with `#check @name`. The §10.1 signature retains sphericality, split simples, finite semisimplicity and Hom-finiteness. The affected theorem does not close by `simp`, `rfl` or `infer_instance`; no matching pinned spherical-to-ribbon theorem was found.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Independently rerun dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 6fe03b714302 (CYCLE, UNRESOLVED and HELD block)`.
- Pull-request text and boundaries: the current-head description identifies the §6.8 addition and corrected locators accurately; no unlisted folder or other file changes remain after the specified exclusions. Core metadata is present. The addition changes no headline acceptance signature.
- Filed text: none found.

Headline inventory: pivot-independent squared norms and global dimension with characteristic-zero nonvanishing; the unique positive spherical structure of a pseudo-unitary fusion category; fusion and dimension-square results for the centre; the split semisimple spherical-to-ribbon converse. The addition supplies a construction used in the finite-order theorem, owned by BraidedFusionAndModularData §4.1; it does not replace these headlines.

Downstream use: finite order of double braidings without a pivotal structure on the original fusion category, 6 clauses: canonical fourth-dual normalization → §6.7; finite spherical cover and lifts → §6.8; compatible braiding → added §6.8 paragraph; ribbon twist → §10.1 and `TauCeti.balancedOfBraidedPivotal`; common exponent upstairs → BraidedFusionAndModularData §4.1; equality downstairs → §6.8's faithful braided forgetful comparison. The native generic pivotalization carrier exists; its canonical Radford specialization and spherical fusion structure remain construction targets, as the supplier contract distinguishes.

Overlap check: read OcneanuRigidity (main and #6725, #6785, #6810), PresentationsOfMonoidalCategories (main and #6810), BraidedFusionAndModularData (main, #6418 and #7707). PivotalSpherical owns pivotalization, traces, dimensions and ribbon compatibility; OcneanuRigidity owns relative-centre/deformation extensions; PresentationsOfMonoidalCategories owns F/R-symbol models and their comparisons; BraidedFusionAndModularData owns centralizers, modular identities and the finite-order theorem. The ownership search found consumers, not another owner of this added braiding. The two other open changes to this folder (#6759 and #6810) have no reported conflict with this head.

Source independence: changed passages only; 3 passages compared with 2 sources (EGNO and HPT), with no copied expression or reused material found. EGNO supplies all 5 distinct added locators (§7.21, §8.23, Definition 8.23.6, Theorem 8.18.1, Corollary 8.18.2(i)). Arrangement was not re-reviewed: no layer is added, removed or reordered.

Research link: The new paragraph supplies braided equivariantization for the Anderson–Moore–Vafa finite-order argument, EGNO (2015), §§8.18 and 8.23. Its underlying spherical cover also supplies the characteristic-zero nonvanishing argument of Etingof–Nikshych–Ostrik (2005), Theorem 2.3 and Remark 3.1. These uses are stated in the README and the sources read.

Scope: mainstream mathematics — the added target is EGNO, Tensor Categories, AMS Math. Surveys and Monographs 205 (2015), Definition 8.23.6 with §7.21 (title page read), and DGNO, Selecta Math. 16 (2010), Remark 2.10 (venue from EGNO's bibliography); no cited author matches the pull request's author; it serves the Anderson–Moore–Vafa theorem.

The scope determination is retained from the previous review: the change adds no further target or source. The algebraic construction meets the pinned rigid, monoidal and pivotalization APIs directly. EGNO's publication data were also confirmed by the [AMS publication notice](https://blogs.ams.org/beyondreviews/2016/06/20/an-exceptional-review-of-tensor-categories/).

## Not verifiable

- none within the changed and affected passages.

## Source issues

- none

## For the human reviewers

- none
