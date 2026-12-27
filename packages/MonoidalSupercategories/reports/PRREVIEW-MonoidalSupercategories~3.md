# Review of MonoidalSupercategories (pull request #9587 at 642a9d9)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new problem. §0.4 now assumes a homogeneous basis for the dual-basis assertion, and `Suggested.lean` no longer admits the Koszul braiding or anything built on it. There is one small correction (the pull request's description still describes the removed Lean declarations) and one format note, neither blocking. The stated permission to integrate an external formalization remains for a human to verify.

## C01 — The description's account of `Suggested.lean` describes declarations this head no longer has.

A reader of the description expects a file that the head does not contain. Its paragraph on `Suggested.lean` says the file "prototypes the carriers: `SuperModuleCat` with its monoidal structure, its Koszul braiding (a `sorry`ed instance, pinned down by a stated theorem on its components) and the odd line", then products and opposites by instance search, odd supernatural transformations, the data of a monoidal supercategory and the Koszul sign Check on `CliffordAlgebra (0 : QuadraticForm ℤ ℤ)`. At this head the file declares four things only: `SuperModuleCat` with Mathlib's monoidal structure, `Supercategory`, the predicate `IsSymmetricFrobeniusTrace` and the theorem `IsSymmetricFrobeniusTrace.exists_eq_comp_mulLeft`. For the same reason "How it connects" should no longer list `CliffordAlgebra` among what the roadmap builds on: neither file mentions it now.

Text that would be right: "`Suggested.lean` declares `SuperModuleCat` with Mathlib's monoidal structure and `Supercategory` as an enriched category, and states the uniqueness of even symmetric Frobenius traces up to an even central unit of degree zero. The Koszul braiding, the enriched product and opposite, odd supernatural transformations and the data of a monoidal supercategory are README targets (§§0.1, 1.1, 2.1), as its docstring says."

## N01 — The module docstring of `Suggested.lean` keeps the indentation of the list it replaced and one word of process.

Lines 16–17 are indented as the continuation of a bullet that is gone, and "still needs to be constructed" (line 10) would read timelessly as "is a target of README §0.1 and is not constructed here".

## Previous findings

- R01 — repaired: "Given a finite homogeneous basis of `A`, prove that the dual basis for this pairing is homogeneous. Over a general ring the existence of such a basis is an extra hypothesis for this assertion alone." (README §0.4, lines 182–183.)
- R02 — repaired: the admitted `SymmetricCategory` instance, its component theorem, the odd line, the product and opposite examples, `OddSupernaturalTrans` and `MonoidalSupercategoryStruct` are gone; the docstring says they "remain in the README (§§0.1, 1.1, 2.1)". No `sorry` in data remains.
- C01 — repaired: `ExtOne`, `ξ` and the two exterior-algebra theorems are removed; the Check of README §0.2 keeps the example.
- C02 — repaired: the Summary opens "Frobenius Heisenberg categories need the signed string diagrams, envelopes and products built here", then names the basis theorems and the Grothendieck-ring identification.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.4 Dual of a homogeneous basis is homogeneous | `Λ_ℤ(x)`, `x` odd, odd trace `t(a+bx)=b`, basis `{1,x}` | Dual basis `{x,1}`: `t(x·1)=1`, `t(x·x)=0`, `t(1·1)=0`, `t(1·x)=1`; parities `1−0`, `1−1` | Homogeneous, of bidegree `δ − deg` | none |
| 0.4 Same, basis not homogeneous | Same algebra, basis `{1, 1+x}` | Dual of `1` is `−1+x`: `t(−1+x)=1`, `t((−1+x)(1+x))=t(−1)=0`; mixed parity | Hypothesis "homogeneous" is needed | none |
| 0.4 Same, no homogeneous basis | `k=ℚ×ℚ`, `A=ℚ⁴×Λ(x,y)` | Parity dimensions `(4,0)` and `(2,2)`; pairing determinants `(1,−1)` | Hypothesis fails, nothing asserted | R01 repaired |
| 0.4 Trace change (Lean theorem, statement unchanged) | `ℤ[x]/(x²)` even, `t(a+bx)=b`, `t′(a+bx)=a+b`; zero ring | Gram determinants `−1`, `−1`; `z=1+x`, `t(z(a+bx))=a+b`, `z⁻¹=1−x`; zero ring: `z=0` is a unit | True; central, even, degree zero | none |
| Summary: end goal | README "Downstream consumers" and BSW-F abstract | Both name basis theorems and the Grothendieck ring of the Karoubi envelope; consumers use Layers 0, 2, 4–6 | Opening agrees with the files | C02 repaired |

The rows for the untouched statements stand as in the previous review, of `6fcce81`.

- Source locators checked: BSW-F Remark 10.8 and the choice of a homogeneous basis before (4.1) (BSW-F lines 3065 and 543); the source fixes a homogeneous basis as a choice, as §0.4 now does. No sampled section other than these passages changed.
- Library declarations opened: `IsFrobeniusFunctional.exists_unit_apply_eq_apply_mul` in Tau Ceti `Algebra/Algebra/Frobenius/Basic.lean` (present at the pin, named in the docstring only; the file no longer imports Tau Ceti).
- Cross-roadmap citations: the changed passages (Summary, §0.4) cite no other roadmap on a needs line, so no citation table is owed; the 17 of the previous review are untouched.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 180 roadmaps, 1073 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7517a90cb069 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No supplier gap; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates with the one `sorry` warning (line 77). `#check @` of the theorem shows all binders (`CommRing`, `Ring`, `Algebra`, `GradedAlgebra 𝒜`) retained. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) does not close it.
- Fingerprints: no unit of an existing roadmap changes; `metadata.toml` unchanged (`topic = "math.CT"`, `core = true`).
- Headline coverage: the trace-change theorem is stated; the docstring names the Koszul braiding and the constructions of Layers 1–6 as not constructed at the pins, with nothing stated in their place.
- Filed text: none found.

Overlap check: read TwoKacMoodyAlgebras, EnrichedCategories and TensorGroupActionsAndEquivariantization as in the previous review; the change adds no object, so nothing shared.

Source independence: changed passages only: 2 passages (Summary opening, §0.4) compared with 1 source (BSW-F), none shared; largest share BE, 99 of 120 locators, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Brundan–Ellis (2017) develops these comparisons for super Kac–Moody categorification. Brundan–Savage–Webster (2021) uses the diagrams, completions and products for Frobenius Heisenberg basis and Grothendieck-ring theorems. This is supported by the README Summary and BE's introduction and BSW-F §§2–6, Theorems 7.2 and 10.5.

Scope: mainstream mathematics — BE: Comm. Math. Phys. 351 (2017), verified from [Brundan’s publication page](https://pages.uoregon.edu/brundan/) and BSW-F’s bibliography; BSW-F: J. Algebra 578 (2021), [publisher record](https://www.sciencedirect.com/science/article/pii/S002186932100137X); EGNO: AMS Mathematical Surveys and Monographs 205 (2015), [AMS review](https://blogs.ams.org/beyondreviews/2016/06/20/an-exceptional-review-of-tensor-categories/) and author’s text. All are algebra/category theory.

## Filed text

Filed text: none found.

## Not verifiable

- The permission for integrating `apellis/string-diagrams-lean` stated in the README and the description cannot be checked independently; the public repository identifies Apache-2.0.
- Publisher-version pagination of BE and BSW-F was not compared; checks use the arXiv v3 texts the README cites.

## Source issues

- none

## For the human reviewers

- `TauCetiRoadmap/MonoidalSupercategories/README.md`, lines 850–851, says integration of Ellis's formalization is "permitted by its author"; the description says by email. The public repository is Apache-2.0; the permission itself was not available to verify.
