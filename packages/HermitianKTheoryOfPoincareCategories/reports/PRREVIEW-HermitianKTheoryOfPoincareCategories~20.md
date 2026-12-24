# Review of HermitianKTheoryOfPoincareCategories (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 78 lines changed since `70f8b4d`. All of them came with the merge of `main`: the Arf algebra of §7.9 is now cited from the pinned Tau Ceti instead of being asked of GeometricTopology, §0.1 names the library's coefficient carrier, and the pins are named correctly; every declaration so named was opened at the pin and states what the text says. The pull request's own change to this folder is still the three section-id refinements of the EnhancedDerivedSheaves citations, which hold at this head. There is no finding. One small correction on text the pull request did not write and one format note are left, neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, §8.3's *Needs* line (line 1261) lists two sections of GeometryOfNumbersAndQuadraticArithmetic after a singular sign

The line reads "GeometryOfNumbersAndQuadraticArithmetic §6.10b, 6.10.6". The second id carries no sign of its own, and the repository's reader of *Needs* lines takes such an id for this roadmap's own as soon as this roadmap has a section of that number, so the supplier edge to §6.10.6 can be lost without a trace. Today no section here is numbered 6.10.6 and the edge resolves (GeometryOfNumbersAndQuadraticArithmetic cites its own §6.10.6 in its build order and in §6.8a's text). Writing "GeometryOfNumbersAndQuadraticArithmetic §§6.10b and 6.10.6" makes it safe. The line is `main`'s; this pull request does not change it, and the repair belongs in a separate pull request.

## N01 — README line 1340 sets EnhancedDerivedSheaves' proposed names in code font

`eilenbergMacLane`, `moduleSpectra_equiv_derived` and `ClassicalDerived.enhancedCategory` are in code font on the line whose section id this pull request refines. EnhancedDerivedSheaves writes the first two in italics as proposed names (its §E5:spectra-comparison.1), and neither its `Suggested.lean` nor the pinned libraries declare any of the three. Italics, or "the proposed names of EnhancedDerivedSheaves", would tell a reader not to search for them.

## Previous findings

- The previous review (at `70f8b4d`) had no finding. Its C01 (the Arf gap) is repaired: §7.9, the scope paragraph, *From Mathlib and Tau Ceti* and the docstring cite `QuadraticMap.arf` and its companions, and *From GeometricTopology* is gone. Its C02 (pins and the coefficient carrier) is repaired: Mathlib `9a422c5`, Tau Ceti `f98bd9c`, and an *In Tau Ceti* line on §0.1. Its N01 is not repaired and is N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §7.9 import: `Z(q) − O(q) = (−1)^Arf(q)·2^m` via `gaussSum_eq_of_finrank_eq` and the zero/one count lemma | `xy`; `x²+xy+y²`; `m = 0`; sum of two anisotropic planes | `xy`: 3 − 1 = 2 = (+1)·2; anisotropic: 1 − 3 = −2 = (−1)·2; `m=0`: 1 − 0 = 1 = 2⁰; sum: 10 − 6 = 4 = (+1)·2² | holds; matches the library statements |
| Binary form `[a,b]`, `ax²+xy+by²`, Arf `ab` (`TauCeti.arf_binaryQuadraticForm`) | `[0,0]`, `[1,1]`, `[1,0]` | `[0,0]`: 0, hyperbolic; `[1,1]`: 1, anisotropic; `[1,0]`: 0, and `x²+xy` vanishes on (0,1), so isotropic | holds; `binaryQuadraticForm_apply` gives this formula |
| Lagrangian criterion `Arf = 0 ⇔ q` vanishes on an `m`-dimensional subspace | `m = 0`; `xy`; `x²+xy+y²`; `q = x²` on `𝔽₂²` | `m=0`: empty sum 0, `U = 0` works; `xy`: line `y=0`; anisotropic: no nonzero zero, Arf 1; `x²`: polar form zero, excluded by nondegeneracy | holds; library hypothesis `polarBilin.Nondegenerate` matches |
| §0.1 against `TauCeti.ModuleWithInvolution.IsInvertible` | `R=M=ℤ`, `J=id`; zero module, `R≠0`; `𝔽₂`-algebra; `R(ε)` with `J = ε⁻¹x̄` | ℤ: `s ↦ s·` bijective onto `End(ℤ)`; zero module: `R → 0` not injective; char 2: `−J = J`; `J²(x) = ε⁻¹εxε⁻¹ε = x` | library carrier is §0.1's object |
| §5.1a *Needs* → EnhancedDerivedSheaves §E5:spectra-comparison.2 | sphere; `H(ℤ/p)` over `Hℤ` | sphere ↦ `Σ^∞S⁰`; relative tensor square has `π₀ = π₁ = ℤ/p`, equal to `Tor^ℤ_{0,1}(ℤ/p,ℤ/p)` | still the right section |

The rows for the untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1a | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this head | yes: concrete-to-abstract spectra, with the tower and completion comparison | section text unchanged since `70f8b4d` |
| *From the other roadmaps* | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, at this head | yes: `Mod_{HR}(Sp) ≃ D(R)` for commutative `R`, with the unit comparison | unchanged since `70f8b4d` |
| *From the other roadmaps* | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, at this head | yes: symmetric monoidal comparison used for `ko` | |
| §7.9 | GeometryOfNumbersAndQuadraticArithmetic §§6.8a, 6.4 | yes, `main` and head | yes: quadratic forms on projectives; the exact Witt quotient | *Needs* line changed only in its Tau Ceti item |
| §7.9 | QuadraticFormInvariants Layer 4 | yes, on `main` (the same text at this head) | yes: §4A states the Witt ring `W(K)` of a field with 2 invertible as `TauCeti.WittRing K` (`TauCeti/LinearAlgebra/QuadraticForm/Witt/Ring.lean` at the pin) | used only in characteristic different from two, as the line says; this item of the *Needs* line is unchanged since `70f8b4d` |
| §0.1 | GeometryOfNumbersAndQuadraticArithmetic §6.8a | yes | yes: `DerivedCoefficientLine` | only the *In Tau Ceti* line is new |

- Change since `70f8b4d`: 78 lines in five files, all from the merge of `main`; against `main` the folder differs in three README lines (lines 769, 1340, 1342). Same 9 layers and headings as the merge base; `metadata.toml` has `core = true`.
- Library declarations opened at the pin `f98bd9c`: 13 Arf declarations (`CharTwo.lean`, `Arf/Basic.lean`, `Arf/Classification.lean`, `Binary.lean` under `TauCeti/LinearAlgebra/QuadraticForm/`) and 16 of `TauCeti/Algebra/Module/Involution.lean`; each exists under the namespace the README writes and states the cited fact.
- Source locators checked against the text: 6, for the sampled §0.1, the one sampled target in a changed passage (Paper III Definition R.1 and Example R.2, p. 7; Proposition R.6, p. 9; Remark R.9, p. 10; Remark R.11, p. 11; Remark 1.3.16, p. 32; paper-iii lines 303, 326, 401, 456, 484, 1459). The README flags no locator as unverified.
- Automatic checks: all passed; a bare `import Mathlib` noted, no remark. Dependency check: `depcheck: 118 roadmaps, 528 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd`. No gap remains in the folder.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, no message; it declares nothing, so there was nothing for `#check @` or the one-tactic probe.
- Files outside the pull request's own folders: none in the diff against the merge base.
- Other open pull requests changing this README: none at this index. No cited id is dropped, and none is defined only by an open revision.
- Pull request text: "EnhancedDerivedSheaves: E5:spectra-comparison → 2" and the sentence that this roadmap takes `main`'s text where an earlier version had its own agree with the head.
- Filed text: none found.

Overlap check: read GeometryOfNumbersAndQuadraticArithmetic (§§6.1a, 6.8a), GeometryOfNumbersAndQuadraticArithmeticPartII and KTheoryFiniteLocalFields; the change adds no owned object. Poincaré foundations and GW/L spectra: GeometryOfNumbersAndQuadraticArithmetic §6.8a; the `HR`-module and concrete-spectrum comparisons: EnhancedDerivedSheaves §§E5:spectra-comparison.1–2; the finite `𝔽₂` Arf algebra and the discrete coefficient carrier: Tau Ceti at the pin. All consumed here.

Source independence: changed passages only; 1 passage compared with 1 source (§0.1 against paper-iii Definition R.1 and Example R.2), none shared; the other changed lines cite library declarations only; largest share paper-iii, 91 of the README's named source references; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 4, 7 and 8 state the main theorems of Calmès, Dotto, Harpaz, Hebestreit, Land, Moi, Nardin, Nikolaus and Steimle, *Hermitian K-theory for stable ∞-categories III* (2026): Ranicki's short-complex comparison, the classical GW fibre sequence, the genuine-to-symmetric ranges. §5.1a's Segal–Lin input is cited from Nikolaus–Scholze. Rests on the README summary and references.

Scope: mainstream mathematics — hermitian K-theory (math.KT). Headlines are the theorems of Calmès et al., Hermitian K-theory for stable ∞-categories III, Ann. of Math. (2) 204(1) (2026), 119–220, verified in Crossref by its DOI; Ranicki, Proc. London Math. Soc. 40 (1980), as the README gives it. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the report of them could not be made at this head, so the kinds given in `goals/fingerprint-changes/section-remaining-layers.toml` were not checked.
- The declarations that the generated `STATUS.md` and `PROGRESS.md` link for §0.4 belong to a Tau Ceti commit later than the pin; they are generated text, identical to `main`, and were not checked against a library.

## Source issues

- none

## For the human reviewers

- none
