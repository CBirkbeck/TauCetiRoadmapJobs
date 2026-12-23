# Review of AlgebraicVectorBundles (pull request #6894 at 1817a6c)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 34 lines changed since `73174ec`. The previous blocking finding is repaired: `Suggested.lean` now states the Layer 5 headline, that the functor of the affine equivalence `ModuleCat A ≌ QuasicoherentSheaf (Spec A)` carries a braided monoidal structure with the associated-sheaf comparisons, and the statement elaborates, is not already provable at the pins, and determines its structure. The two Stacks tags are corrected. There are no findings, no small corrections and one format note; nothing is left for a human to decide.

## N01 — The new Lean name does not appear in the README

`exists_braided_tildeEquiv_functor` is the only theorem of `TauCetiRoadmap/AlgebraicVectorBundles/Suggested.lean` that the README does not name; the other seven are each named at their section. Item 1 of §5.1 would name it, as the other sections name theirs.

## Previous findings

- R01 — repaired: `Suggested.lean` line 236 states `exists_braided_tildeEquiv_functor`, existence of a `Functor.Braided` structure on `tildeEquiv.functor` whose `μ` and `ε` have underlying sheaf maps `μ (tilde.functor A) M N` and `ε (tilde.functor A)`; the docstring's reason for omission is gone.
- C01 — repaired: the Check of §5.1 (README lines 794–795) now reads "Lemma 30.8.1, Tag 01XT" and "Lemma 27.10.2 (Tag 01MS)", the lemmas' own tags.

## Verified sound

| Statement | Instances tried | Left side computed | Right side computed | Result; change |
| --- | --- | --- | --- | --- |
| `exists_braided_tildeEquiv_functor` (§5.1 item 1), tensor comparison | `A=ℤ`, `M=ℤ²`, `N=ℤ³` | `M~ ⊗ N~` free of rank `2·3=6` | `(M ⊗ N)~` free of rank `6`; `μ` sends `eᵢ⊗eⱼ` to `eᵢ⊗eⱼ` | agree; no change |
| same, unit comparison | `A=k` | `ε.hom : 𝒪 → k~`, sends `1` to `1` | `tildeSelf.inv` (what `simp` reduces `ε (tilde.functor A)` to), sends `1` to `1` | agree |
| same, braiding law | `M=N=ℤ²`, `e₁⊗e₂` | swap then `μ`: `e₂⊗e₁` | `μ` then associated sheaf of swap: `e₂⊗e₁` | agree; sign `+1`, no graded sign |
| same, zero ring | `A=0` | `ModuleCat 0` has only zero objects | `Spec 0` empty, all sheaves zero | holds trivially |
| same, wrong model excluded | `μ' = −μ` on `A=ℤ`, `M=N=ℤ` | `μ'(1⊗1) = −1` | required value `μ(1⊗1)=1` | excluded by the first conjunct; `δ`, `η` are then forced as inverses, so the structure is unique |
| same, not already at the pin | instance search for `tildeEquiv.functor.Monoidal`, `tildeEquiv.functor.Braided`, `(tilde.functor A).Braided` | all three fail to synthesize | `simp` and `⟨inferInstance, by simp, by simp⟩` leave the goal open | a real target, not padding |
| docstring: inverse clause follows from Mathlib | arbitrary `h : tildeEquiv.functor.Braided` | `letI := h.toMonoidal; letI := tildeEquiv.inverseMonoidal` | `tildeEquiv.IsMonoidal` found by `inferInstance` | docstring's claim true at the pin |
| §5.1 Check, `ℙ¹_k` | `𝒪(1)`, `𝒪(−1)` | `Γ(𝒪(1)) ⊗ Γ(𝒪(−1)) = k² ⊗ 0 = 0` | `Γ(𝒪) = k` | comparison `0 → k`; only the tags changed |

The rows for untouched statements stand as in the previous review, of `73174ec`.

No changed section cites another roadmap, so there is no supplier-citation table: the changed Check cites Stacks only, and the new Lean statement uses pinned declarations only.

- Sources: four locators read at the text. Stacks Lemma 30.8.1 is Tag 01XT (Stacks, Cohomology of Schemes, line 801; 01XS is the section, line 780); Lemma 27.10.2 is Tag 01MS (`stacks-01M1` text line 795; 01MM is the section, line 754); Lemmas 26.7.2 and 26.7.5 are Tags 01I8 and 01IB (`stacks-01I8` text lines 502 and 614), as the new docstring cites them.
- Library declarations opened at the pin: `Mathlib/CategoryTheory/Monoidal/Functor.lean` (`Equivalence.inverseMonoidal`, `Equivalence.IsMonoidal` and the instance example after it); `TauCeti/AlgebraicGeometry/Modules/Tilde/Monoidal.lean` (`tildeMonoidal`, an instance on `tilde.functor`, not on `tildeEquiv.functor`); `TauCeti/AlgebraicGeometry/VectorBundle/Affine/Dual.lean` (`finiteProjectiveEquivDualIso_naturality`).
- README and Lean agree on the changed statement: item 1 of §5.1 says "strong symmetric monoidal, with tensor and unit comparisons whose underlying morphisms of sheaves are `μ (tilde.functor A) M N` and `ε (tilde.functor A)`", for every commutative ring; the elaborated type is exactly that, for `A : CommRingCat`, with no hypothesis lost and the `letI` inlined.
- Elaboration: `lake env lean` on `Suggested.lean` gives eight `sorry` warnings and nothing else. Dependency check: `depcheck: 96 roadmaps, 413 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`. No change outside the folder other than the pull request's own fingerprint record; `core = true` present.
- Fingerprints: 14 editorial and one strengthened (key 5.1) as before; the delta only updates the target fingerprint of the strengthened entry after the tag correction. No editorial entry covers a changed requirement.
- Pull request text: the description names the added headline, its two new imports, the retained ten sections and Lean declarations and the Stacks lemmas; nothing at this head contradicts it.
- Record: no layer or section removed or renumbered; Layers 1–4 untouched by the delta.
- Filed text: none found.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, AdicSpacesPartIII; nothing shared (as in the previous review; the delta adds no object). The other open pull request touching this roadmap, TwistedBundlesAndHermitianPencilsPartII, merges cleanly with this one.

Source independence: changed passages only; 3 passages (the changed Check, the new theorem docstring, the new module-docstring paragraph) compared with 3 Stacks chapters, none shared; largest share Stacks, 24 tags of 26 locators; arrangement not compared again (no layer added, removed or reordered since `73174ec`).

Research link: the added layer implements the scheme-theoretic monoidal examples in Etingof–Gelaki–Nikshych–Ostrik (2015), Example 2.3.13. The existing determinant comparison supports the Grothendieck-group determinant named in the README's downstream consumers. This connection rests on the README and the cited textbook example.

Scope: mainstream mathematics — algebraic geometry; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015, Example 2.3.13 (publisher/year verified in the authorized final version and [AMS review](https://blogs.ams.org/beyondreviews/2016/06/20/an-exceptional-review-of-tensor-categories/)). Stacks supplies the affine comparisons. These are textbook targets adjoining native library APIs, not the contributor's personal mathematics.

## Filed text

Filed text: none found.

## Not verifiable

- Hartshorne II, Exercise 5.16 remains uncertified, as previously settled; it concerns unchanged material.

Automatic checks set aside as false positives: the rule against `letI` in a theorem's signature flags `exists_braided_tildeEquiv_functor`, where the instance is the existentially bound structure itself, so no instance binder can carry it, and the elaborated statement contains no `letI`; the rule that a backticked name of the roadmap's own be declared in `Suggested.lean` flags `FiniteLocallyFreeSheaf.finiteProjectiveEquivDualIso_naturality`, which is an existing Tau Ceti theorem in `TauCeti/AlgebraicGeometry/VectorBundle/Affine/Dual.lean`.

## Source issues

- none

## For the human reviewers

- none
