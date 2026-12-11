# Review of GeometricSatakeAndFusionPartII (pull request #4856 at cd43131)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 35 lines changed since `9a2c997`. The three removed contracts on RootSystemsPartII, the removal of the stale pin hashes and file line numbers, and the new description of Tau Ceti's loop groups are all correct. One finding remains in the passages the change rewrote: the module docstring of `Suggested.lean` and the "From Tau Ceti" contract both say that the pinned Tau Ceti has no lattice-chain incidence subscheme of a product of Grassmannians, but it has exactly that scheme (`TauCeti.AlgebraicGeometry.standardChainScheme`), so the GL half of the §2.5 flatness headline is statable at the pins and is absent. There are one small correction and two format notes, carried from the previous review, none blocking. Nothing is left for a human to decide.

## R01 (P2) — The pinned Tau Ceti defines the standard GL lattice-chain incidence scheme, so the GL case of the §2.5 flatness headline is statable and "this file declares nothing" is not justified

An implementer who reads the docstring concludes that the flatness theorem of §2.5 has no carrier and that the acceptance test is empty by necessity. The docstring (rewritten in this change, lines 12–15) says Mathlib and Tau Ceti carry "no lattice-chain incidence subscheme of a product of Grassmannians", its bullet for §2.5 names that subscheme as the missing carrier, and the "From Tau Ceti" paragraph of the README (line 1127, also edited in this change) says "no lattice-chain incidence subscheme of a product of these schemes is at the pin".

At the pinned Tau Ceti (`f98bd9c`), `TauCeti/AlgebraicGeometry/Schubert/AffineFlag/Basic.lean` defines `TauCeti.AlgebraicGeometry.transitionScheme`, the closed subscheme of a finite product of `Module.Grassmannian.scheme`s cut out by transition conditions, with its points over arbitrary test algebras (`transitionSchemeHomEquiv`). `TauCeti/AlgebraicGeometry/LocalModel/StandardChain.lean` defines `TauCeti.AlgebraicGeometry.standardChainScheme O π q a`, the incidence scheme of the standard periodic chain `Λ_{a 0} ⊋ ⋯ ⊋ Λ_{a (r−1)} ⊋ πΛ_{a 0}` in `O^h` with quotient rank `q`. That file's own docstring says it is the Rapoport–Zink local model of `GL_h` and that its flatness is not treated there. The following statement elaborates against the pins with `sorry` as the only warning:

```lean
public import TauCeti.AlgebraicGeometry.LocalModel.StandardChain
theorem flat_standardChainScheme (O : Type u) [CommRing O] [IsDomain O]
    [IsDiscreteValuationRing O] (π : O) (hπ : Irreducible π) {h r : ℕ} [NeZero r] (q : ℕ)
    (a : Fin r → Fin h) (ha : StrictMono a) :
    AlgebraicGeometry.Flat (TauCeti.AlgebraicGeometry.standardChainScheme O π q a).hom := by
  sorry
```

This is the GL statement of §2.5 (GORGL Theorem 4.5.3 and Corollary 4.5.4). I checked it on `r = 1` (the Grassmannian, which is flat; Tau Ceti proves that identification), on `h = 2`, `a = (0,1)`, `q = 1` (two projective lines meeting in a point over the closed point, the two-component curve of the Check of §2.5) and on `q > h` (the empty scheme).

The smallest change: state that theorem in `Suggested.lean`, importing the module; in the docstring replace the clause on lattice-chain incidence subschemes and the §2.5 bullet by what is in fact lacking (the `GSp` model with its annihilator conditions, and the flat closure of the generic diagonal); and in "From Tau Ceti" replace "no lattice-chain incidence subscheme … is at the pin" by a sentence naming `transitionScheme` and `standardChainScheme` and saying that flatness and the symplectic conditions are not there. §2.5 keeps its statement; it would name `standardChainScheme` as the carrier of its GL incidence scheme. Whether the tame GL part of the embeddings of §§2.1–2.4 becomes statable on this carrier I did not test.

## C01 — The README still declares 39 supplier gaps inherited from `main`

The pull request removes three of the gaps `main` had (the minuscule tests, now owned by §§4.4, 4.7 and 4.9) and is not asked to close the others. The README has 40 distinct `gap:` labels, one of them the placeholder `gap:name` of the Conventions. The repair for each, in a separate pull request, is the one this pull request applies elsewhere: state the statement in the supplier as a new section at the end of the layer the contract names and cite it, or state it in this roadmap when it is special to it.

## N01 — §7.9's route (line 1001) writes `t_μ` and "the Weyl orbit of μ", where the RG2.4.3 it cites writes `μ̄ ∈ X_*(T)_I` and `W₀·μ̄`. Writing `μ̄`, `W₀·μ̄` and "the image of `Adm(μ)` in `W_K\W̃/W_K`" would match the supplier. "p.43" and "p.49" lack the space used elsewhere. Carried, untouched text.

## N02 — 117 lines of the README give locators by line number in a text extraction (for example "KZ line 952" in §7.8), which no reader can resolve; the theorem numbers and printed pages beside them already locate the statements. The docstring's "no Schubert variety" would read more exactly as "no affine Schubert variety", since Tau Ceti has the Schubert rank subschemes of the finite Grassmannian (`Module.Grassmannian.schemeSchubertLocus`). Carried, untouched text.

## Previous findings

The previous report (of `9a2c997`) had no finding (no R-numbered remark). Its small corrections and format notes:

- C01 (inherited supplier gaps) — partly repaired: three contracts on RootSystemsPartII are gone, "This roadmap owns the modular minuscule tests of §4.4 and the root and Cartan coefficient calculations of §§4.7 and 4.9"; 39 remain, written again as C01.
- C02 ("no loop group") — repaired: "no Witt-vector or twisted loop group … Tau Ceti's loop groups are the equal-characteristic ones of an affine group over a ring"; the same sentence keeps a false claim on incidence subschemes, raised as R01.
- C03 (stale pins and file line numbers) — repaired: both paragraphs now give each declaration's name and file only; no "Use the pin" sentence and no `.lean:N` remains.
- N01, N02 — not repaired (untouched text): written again above.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| Docstring and "From Tau Ceti": no lattice-chain incidence subscheme at the pin | pinned Tau Ceti `f98bd9c` | `transitionScheme`, `standardChainScheme` present; flatness statement elaborates, `sorry` only | claim false | R01 |
| §2.5 GL flatness on `standardChainScheme` | `r=1`; `h=2,a=(0,1),q=1`; `q>h` | Grassmannian; fibre two `P¹` meeting in a point, as §2.5 Check; empty scheme | flat in each | state it (R01) |
| §4.4 dominance test, now owned here (contract removed) | B₃, μ=(r,0,0), ν=(a,b,c) dominant in coset | spin test `(r−a−b−c)/2 ≥ 0`; ν≤μ iff partial sums `r−a, r−a−b, r−a−b−c ≥ 0`: same condition | iff holds | none |
| same, wrong variant | C₂ Check: μ=(1,1), ν=(2,0) | ω₁-test −1 rejects; ω₂ gives 0 and would accept | S_C={ω₁} separates | none |
| Scope sentence: RootSystemsPartII excludes minuscule detection | its Scope and ownership, §§4.3–4.4 | "integral representation bounds and minuscule detection, are not part of this roadmap"; §§4.3–4.4 hold orbit-sum step and lattice export only | true | none |
| Docstring: Tau Ceti loop groups and coset presheaves | `LoopGroup/Basic.lean`, `Polynomial.lean`, `PoleBounded/Representable.lean`, `CategoryTheory/CosetPresheaf.lean` | `loopGroup`, `positiveLoopGroup`, `polynomialLoopGroup`, `poleBoundedAlgebra`, `cosetPresheaf` present; `IwahoriCoset.lean` is pointwise, before sheafification | true | none |
| "From Mathlib"/"From Tau Ceti" without pins | both paragraphs | 0 hashes, 0 `.lean:N` | consistent with any pin | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `9a2c997`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4 | ReductiveGroupsPartII RG2.1 | yes, at this head ("Layer RG2.1: relative roots and valued root data") | yes (unchanged citation; root data and coweight order, RG2.1.4) | the removed label asked nothing further: the test is §4.4's own third property |
| §4.7 | ReductiveGroupsPartII RG2.1 | yes | yes (unchanged) | |
| §4.7 | ReductiveGroups §10B “Induction, Weyl modules and simple heads” | yes, on `main` | yes (unchanged; Weyl modules and their lattices) | `j_α = k_α` is stated in §4.7 itself (KPZ Proposition 4.2.13) |
| §4.9 | ReductiveGroupsPartII RG2.1 | yes | yes (unchanged) | |
| §4.9 | ReductiveGroups §10B | yes, on `main` | yes (unchanged) | detecting-weight calculation stated in §4.9 with the `Dᴴ`, `p≠2` hypothesis |

- Changed passages checked: 8 README lines (three *Needs:* lines, the Layer 4 Dependencies, the Scope paragraph, two supplier paragraphs, three removed contract paragraphs) and the docstring paragraph of `Suggested.lean`.
- Source locators checked against the text: 0 new (the change adds none); no target of the seeded sample has a changed statement, and the README flags no locator as unverified.
- Library declarations opened at the pin (`f98bd9c`): `TauCeti/AlgebraicGeometry/LocalModel/StandardChain.lean`, `TauCeti/AlgebraicGeometry/Schubert/AffineFlag/Basic.lean`, `TauCeti/Algebra/AlgebraicGroup/LoopGroup/Basic.lean`, `Polynomial.lean`, `PoleBounded/Representable.lean`, `TauCeti/CategoryTheory/CosetPresheaf.lean`, `TauCeti/AlgebraicGeometry/AffineGrassmannian/IwahoriCoset.lean`, `TauCeti/AlgebraicGeometry/Grassmannian/Schubert.lean`.
- Cross-roadmap citations resolved: 5 (table above), plus RootSystemsPartII's scope; RootSystemsPartII is not changed by this pull request.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The automatic checks all passed. Nothing outside `TauCetiRoadmap/` changes; the other folders changed are the pull request's own roadmap folders.
- Elaboration of `Suggested.lean`: exit 0, no output; it declares nothing, so there is no signature to compare and no one-tactic probe. The statement displayed in R01 elaborates with `sorry` as its only warning.
- The pull request's text: the title's count (89 citations and 7 statements of the consumer, 96) and the paragraphs on this folder (three contracts removed, labels leaving the *Needs:* lines and the Layer 4 dependencies, Scope naming §§4.4, 4.7, 4.9 as owner, §7.9, the docstring's loop-group wording) agree with this head. The quoted description is cut inside the last paragraph on this folder; what follows was not read.
- Overlap check: read RootSystemsPartII, GeometricSatakeAndFusion, ShimuraVarietiesPartII and DiamondsAndVStacksPartII (scope sections); the minuscule tests are owned here alone (RootSystemsPartII excludes them); nothing shared. No open pull request drops an id this README cites.
- Source independence: changed passages only; 2 passages compared with 1 source (the Scope sentence and §4.4's test statement against KPZ Definition 4.1.2 and §4.2.15), none shared; largest share KPZ, 88 of 431 source mentions as counted earlier; contents not compared again, since no layer is added, removed or reordered.
- Research link: §7.9 is the local integrality at very special level that Kisin–Zhou (2025, KZ Theorem 4.4.4 and §5.2.1) use for the ordinary locus and Kottwitz–Rapoport strata, following Pappas–Zhu (2013). Its generality at every p rests on the Gleason–Lourenço normality theorem (GL 2024) of §7.6. This rests on the README and on KZ and PZ, as read in an earlier review.

## Not verifiable

- The part of the pull request's description after the cut of the quoted text (it ends inside the paragraph on this folder's docstring): not read.

## Source issues

- none

## For the human reviewers

- none
