# Review of PCurvature (pull request #7019 at 9d49247)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 143 lines changed since `4905b70`, with the pull request's title and description read against this head. The repairs of the two earlier small corrections are correct: all 46 declarations named on the eight new *In Tau Ceti:* lines exist at the pinned Tau Ceti and state what their items state, the two pin revisions are the manifest's, and the description's PCurvature row agrees with the change. One finding: the rewritten docstring of `Suggested.lean` now leaves Cartier descent (2.1), a headline theorem of the Summary, unstated for want of one definition, and the theorem elaborates at the pins with that definition written out in nine lines. No small correction, no format note, nothing for a human to decide.

## R01 (P2) — Cartier descent (2.1) and its spanning criterion (2.2) are statable at the pins, and `Suggested.lean` states neither

The roadmap's acceptance test now contains no statement about the `p`-curvature of a connection and none of Cartier descent, the theorem of the title and of the fifth paragraph of the Summary. The docstring (lines 28–32) gives the reason: the pinned Tau Ceti has `TauCeti.ModuleConnection`, `evalDerivation` and `pCurvature`, "but neither the tensor products and `Hom` of connections that 1.3 and 1.5 use nor the horizontal sections as a module over `frobeniusImage R A p` (2.1)". That is true of the library and sufficient for 1.3 and 1.5. For 2.1 it is not a missing carrier: the horizontal sections over the Frobenius image are a submodule with a real body on carriers the file already has, the kind of definition the file keeps for 4.3 (`ratFuncD`, `ratFuncMod`), and the first criterion of 2.2 needs no definition at all.

I wrote both against the pins, with a copy of the file's `frobeniusImage` (imports `Mathlib` and `TauCeti.RingTheory.Derivation.PCurvature.Flat`; variables `R A M` commutative rings and module with `[Module R M] [IsScalarTower R A M]`, `[Fact p.Prime] [CharP A p]`, `c : ModuleConnection (KaehlerDifferential.D R A) M`), and the file elaborates with `sorry` as the only warning:

```lean
def horizontalSections : Submodule (frobeniusImage R A p) M where
  carrier := {m | c m = 0}
  add_mem' := fun {x y} hx hy => by simp_all
  zero_mem' := by simp
  smul_mem' := fun a m hm => by  -- `kd`: `d a = 0` on `frobeniusImage`, by `Algebra.adjoin_induction`
    have : c ((a : A) • m) = 0 := by rw [c.leibniz, kd p (a : A) a.2]; simp_all
    exact this
theorem cartier_descent [CharP R p] [Algebra.Smooth R A] (hc : c.IsFlat)
    (hψ : ∀ D, c.pCurvature p D = 0) : IsBaseChange A (horizontalSections p c).subtype := by sorry
theorem pCurvature_eq_zero_iff_span [CharP R p] [Algebra.Smooth R A] (hc : c.IsFlat) :
    (∀ D, c.pCurvature p D = 0) ↔ Submodule.span A {m : M | c m = 0} = ⊤ := by sorry
```

`IsBaseChange A` of the inclusion says exactly that `A ⊗_{A′} M^∇ → M` is bijective, and `IsFlat` is the bracket form, which for smooth `A` is zero curvature (FormalConnectionsOpers §2.3). The instances `Algebra A′ A`, `Module A′ M` and the scalar tower are found without help; no hypothesis beyond those of 2.1 was needed. The helper `kd` is five lines and is the Kähler form of the file's own `apply_eq_zero_of_mem_frobeniusImage`.

The smallest change: add the import, the definition and the first statement of 2.1 (and, if wanted, the criterion of 2.2) to the Layer 2 section, list them in the docstring's "stated here", and narrow the "Not stated here" bullet to what does lack a carrier: 1.3 and 1.5, the converse construction and the equivalence of 2.1 (which need the canonical connection on `A ⊗_{A′} N` and the operations on connections), and the rank-one correspondence of 2.2. The description's PCurvature row then gains one sentence naming the added declarations.

## Previous findings

- The previous review had no finding.
- Its C01 — repaired: "**From Mathlib** (at the pinned revision `9a422c5b`)", "**From Tau Ceti** (at the pinned revision `f98bd9c3`)"; the sentence "Neither pin has restricted Lie algebras …" is gone; 0.1–0.4, 1.1, 1.2, 1.4 and 2.3 each carry an *In Tau Ceti:* line, statements kept.
- Its C02 — repaired: the seven restated theorems and the definitions only they used are gone from `Suggested.lean`; the docstring names `TauCeti.ModuleConnection`. The repair's new "Not stated here" bullet is the subject of R01.

## Verified sound

| Statement | Instances | Values each side | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 line: `TauCeti.LieAlgebra.jacobson` is the README's `Λ_p` | `p = 2`; `p = 3` | pin: `1•⁅y,x⁆`; `1•⁅y,⁅y,x⁆⁆ + 2•(⁅x,⁅y,x⁆⁆ + ⁅y,⁅x,x⁆⁆)`. README Checks: `[y,x]`; `[y,[y,x]] + 2[x,[y,x]]` | agree | none |
| 0.1 line: `add_pow_eq_jacobson`, `lift_jacobsonLie` | `a = E₁₂`, `b = E₂₁`, `p = 3` | `(a+b)³ = a+b`, `a³ = b³ = 0`; `Λ_3 = [b,[b,a]] + 2[a,[b,a]] = −2b + 4a = a + b` | agree | none |
| 0.2 line: `TauCeti.RestrictedLieAlgebra` | its three fields against the item's three axioms | `pMap_smul`: `c^p •`; `ad_pMap`: `ad x ^ p`; `pMap_add`: `+ jacobson p x y` | same class | none |
| 0.3 line: `Derivation.pPow_smul` | `a = x`, `D = d/dx` | pin's term `(⇑(a • D))^[p−1] a • D = (xD)^{p−1}(x)·D = xD`; README sign Check: `xD` | agree | none |
| 0.4 line: `mulLeft_mul_mul_mulLeft_inv` | `u = x` on `k[x, x⁻¹]`, at `1` | left `x·D(x⁻¹) = −x⁻¹`; right `D(1) − x⁻¹·D(x) = −x⁻¹` | agree | none |
| 1.1 line: `ModuleConnection.pCurvature` | body at the pin; exponential characteristic `1` | `(evalDerivation D)^p − evalDerivation (pPow p D)`, valued in `Module.End A M`; for `p = 1` it is `∇_D − ∇_D = 0` | the item's `ψ`, also defined in characteristic `0` | none |
| 1.2 line: eight declarations against the four bullets | hypotheses of each | `pCurvature_smul`: no flatness; `pCurvature_add`, three `commute_*`: `IsFlat`; `commute_pCurvature`, `commute_evalDerivation_pCurvature`, `pCurvature_eq_sum_smul`: `IsFlat`, basis `b i = d(s i)`, finite index | as the bullets; tensor not realised, as the line says | none |
| 1.4 line: `rankOne_pCurvature_eq` | `a = c/x`, `b = 0`, `D = d/dx` | `c^p/x^p + (p−1)!·c/x^p − 0 = (c^p − c)/x^p` | the item's formula with `a = ω(D)`, `b = ω(D^p)` | none |
| 2.3 line: `exists_unit_horizontal_iff` | hypotheses; `a = 0` | pin: `pPow p D = 0`, `D x = 1`, local `A`, `CharP A p`; `u = 1`, `0^p + 0 = 0` | the item's statement | none |
| R01: 2.1 as `IsBaseChange` of the inclusion of `M^∇` | `A = R`; `𝔽_p[x]` with `d`; `d + dx` | `A′ = R`, `M^∇ = M`, identity; `M^∇ = 𝔽_p[x^p] = A′`, identity; `ψ = 1`, hypothesis fails, `M^∇ = 0` and the map is not onto | true on the Checks of 2.1 | state it (R01) |
| R01: 2.2 spanning criterion | `d` and `d + dx` on `𝔽_p[x]` | `ψ = 0`, span of `𝔽_p[x^p]` is `A`; `ψ = 1`, span of `0` is `⊥ ≠ ⊤` | both sides agree | state it (R01) |

The rows for the untouched statements stand as in the previous review, of `4905b70`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystallineCohomology CR.1.3 | yes, on `main` | yes: the ordinary connection `M → M ⊗_A Ω` with Leibniz rule | *Needs* line unchanged; the section gained a record line |
| 1.1 | FormalConnectionsOpers §2.1 | yes, on `main` | yes: evaluation `Derivation k A A → Module.End k M`, `∇_ξ(am) = a∇_ξ m + ξ(a)m` | as above |
| 1.2 | FormalConnectionsOpers §2.3 | yes, on `main` | yes: zero curvature implies the bracket identity; converse for `Ω¹` finite projective | as above |

- Library declarations opened at the pins: 46 named on the new lines, each elaborated with `#check` against the pinned modules and compared with its item; the bodies of `jacobson`, `jacobsonCoeff`, `jacobsonLie`, `Derivation.pPow`, `ModuleConnection`, `ModuleConnection.pCurvature`, `ModuleConnection.IsFlat` and the fields of `RestrictedLieAlgebra` read. None missing, none weaker than its item.
- Docstring claims checked at the pin: no tensor product, `Hom` or dual of `ModuleConnection` and no horizontal-sections submodule for it is declared (the connection files hold the carrier, contraction, evaluation, flatness and base change only): true.
- Pins: `lake-manifest.json` has Mathlib `9a422c5b…` and Tau Ceti `f98bd9c3…`, as the contracts now say.
- Pull request's text: title ("fifteen roadmaps") matches the fifteen folders changed; the PCurvature row names the eight realised items, the two pins, the removed sentence, the seven removed theorems and the removed definitions and instance (the change removes exactly those ten named declarations and the instance), and the docstring's new content; "changes no remaining statement" holds (the four remaining theorems and five definitions are textually unchanged). No sentence contradicted, no change left unstated.
- Source locators: the changed passages add none; the sampled targets' locators lie in untouched text and were not opened again.
- Dependency check, run for this review: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against cb366628780b`.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PCurvature/Suggested.lean`: four `sorry` warnings, nothing else. Elaborated types of the nine remaining declarations compared with the README: no binder lost.
- Against the merge base: no layer or item removed or retitled, no heading changed; ten Lean declarations removed, each proved at the pin and named in its README item.

Overlap check: read AlgebraicFoliations (open) and GaussManinAndKatzPCurvature (on `main`), as in the previous review; the third list is empty; nothing shared. The change adds no object and moves no ownership: AlgebraicFoliations cites the restricted `p`-th power of vector fields from here and owns none of it; GaussManinAndKatzPCurvature owns the scheme-level globalization and cites the affine theory here.

Source independence: changed passages only; 9 passages compared (the eight record lines and the docstring's two paragraphs), which cite no source and hold declaration names and the roadmap's own words, none shared; the arrangement was not compared, since no layer is added, removed or reordered; largest share Katz 1970.

Research link: Layers 0–2 are the affine `p`-curvature and Cartier descent of Katz 1970, §5, used there for the local monodromy theorem and in Katz 1972 for the `p`-curvature formula; Layer 4 is the rank-one Grothendieck–Katz case (Honda 1981; Bostan–Caruso–Roques 2024). Rests on the README's *Research context* and Katz 1970 as read.

Scope: mainstream mathematics — Katz 1970, Publ. Math. IHÉS 39 (1970), verified on the Numdam scan; Bostan–Caruso–Roques, Bulletin of the AMS (the arXiv record of 2304.05061 says it is to appear there; the volume and year come from the README); Jacobson 1937 and 1941, Trans. AMS, and Honda 1981, Academic Press, as the README gives them, not opened.

## Not verifiable

- Jacobson 1941 (the locator of 0.2) and Katz 1972 (*Invent. Math.* 18): not open to read; both are cited only in untouched text outside the change, and were not sought again this round.

## Source issues

- none

## For the human reviewers

- none
