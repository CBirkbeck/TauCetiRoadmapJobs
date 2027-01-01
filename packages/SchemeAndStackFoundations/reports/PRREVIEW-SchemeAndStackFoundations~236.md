# Review of SchemeAndStackFoundations (pull request #8015 at 186deeb)
**Verdict:** accepted

**Summary.** §2.31 is ready for human approval. The revised pullback calculation works in every degree using the stated compatibility on constant sheaves. No findings, small corrections, format notes or further questions remain.

## Previous findings

- C01 — repaired: §2.31, lines 7271–7285, computes both composites in `Ext`. Lines 7293–7298 supply the functor composition, natural transformation and pullback formulas.
- N01 — repaired: the sentence spanning line 7270 now ends after “which generate.” The new calculation starts on the same line within the paragraph’s usual width.

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.31 pullback after lifting versus lifting after pullback | Degree zero, two discrete points mapped to one, constant ℤ, section 3 | Lift first gives (↑3, ↑3). Pullback first gives ↑(3, 3), identified with (↑3, ↑3). | Equal. A zero constant comparison gives (0, 0). | none |
| §2.31 moving the comparison through an extension class | Degree one, swap two copies of Spec ℝ, Kummer class of (−1, 1) | Lift then swap sends (1, 0) to (0, 1) in (ℤ/2)². Swap then lift gives (0, 1) too. | Equal. Omitting pullback gives (1, 0). | none |

The rows for untouched statements stand as in the previous review, of `461e0b6`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.31 | §2.1 | yes | yes | Exact inverse image and the specified map from the constant sheaf, lines 4903–4914. |
| §2.31, Check only | §2.11 | yes | yes | Étale Kummer sequence for invertible 2, lines 5642–5652. |
| DivisorClassesOnSurfacesOverFiniteFields §10.2(b) | SchemeAndStackFoundations §2.31 | yes | yes | The consumer needs both pullback and Kummer compatibility at each finite level, lines 1639–1645. |

- Filed text: none found.
- No changed external source locators or seeded targets. The changed Needs paragraph has no cross-roadmap suppliers. One consumer was checked.
- Six formulas at the pins underpin the calculation. See `TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean` line 116, `TauCeti/CategoryTheory/Sites/SheafCohomology/ULift/CoefficientChange.lean` line 243 and `Mathlib/Algebra/Homology/DerivedCategory/Ext/Map.lean` lines 196, 212, 239 and 254.
- A Lean proof without admissions verified the composite equality for four exact additive functors and a natural transformation satisfying the stated identity on constants, with four independent Ext universes.
- The PR description matches the 86-line insertion after §2.30. Removing the insertion reproduces the base byte for byte. No existing fingerprint changed here, and no files outside the declared changes differ.
- All automatic checks passed, including the targeted build and supplier-gap check. Reruns gave `depcheck: 160 roadmaps, 1151 edges, 0 problem(s)` and `sections: 0 finding(s) against bedeb343ae3f (CYCLE, UNRESOLVED and HELD block)`.
- Unchanged `Suggested.lean` elaborated with 66 `sorry` warnings only. All 124 named declarations passed `#check @name`. No Lean signature changed.
- Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII. Tau Ceti supplies `uliftEquiv`, §2.31 owns its compatibilities and EtaleCohomologyFoundations §F.4.3 owns the pro-étale comparison. The PR specifies the rebase order for conflicting heads.

Source independence: changed passages only. One proof paragraph compared with three pinned library files, with no copied prose or examples. No literature locators changed. Mathlib’s `Ext/Map.lean` supplies four of six cited formulas. Layer order and scope are unchanged.

Research link: §2.31 serves DivisorClassesOnSurfacesOverFiniteFields §10.2, which identifies the Kummer packages behind the Tate conjecture for divisors over finite fields (Tate 1966; Milne 1975) with Mathlib's étale cohomology taken one universe up; rests on this README's Layer 2 and the consumer's README.

Scope: mainstream mathematics — §2.31 is the coefficient-universe form of the invariance of cohomology under change of universe. SGA 4 presupposes it (Springer LNM 269, 1972; venue checked via Crossref). The Stacks project proves it for partial universes (Lemma 59.20.6, read in the cached book).

## Not verifiable

- The earlier scope assessment relies on Stacks Lemma 59.20.6. The supplied texts contain no SGA 4 volume for an independent check of its own locator.

## Source issues

- none

## For the human reviewers

- none
