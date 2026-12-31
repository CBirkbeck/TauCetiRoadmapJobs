# Review of ProfiniteCohomologyPartII (pull request #9165 at 9d8259e)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains, and the README and Lean signatures are unchanged since the previous accepted review. The 48 changed lines are generated progress and status updates inherited from main. There is one nonblocking correction to that inherited text, no format note, and no question requiring a human decision.

## C01 — Untouched text: PROGRESS.md line 42 and STATUS.md line 19 omit the lower rank bound for the odd outer exponent

The generated summaries claim the outer exponent is “`p` for odd `p`” under only `n ≤ 6`. In `TauCetiRoadmap/ProfiniteCohomologyPartII/PROGRESS.md`, line 42, and `TauCetiRoadmap/ProfiniteCohomologyPartII/STATUS.md`, line 19, take `R = 𝔽₃` and `n = 1`: `U₂(R)` is abelian, its derived subgroup is trivial, and the outer exponent is `1`, not `3`. The linked theorem `TauCeti.UpperUnitriangularGroup.outerExponent_superdiagonalSubgroup_two_eq` in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/OuterPowering.lean`, line 305, explicitly requires `2 ≤ n`. Add that bound to the odd-characteristic clause in a separate correction of the generated summaries. Both files equal their merge-base versions, so this pull request should leave them alone.

## Previous findings

- The previous report had no findings or outstanding corrections. Its verified consumer entry remains at README lines 1936–1938, and ResolutionInPositiveCharacteristicPartVI §1.1 still cites §1.7 at line 180.

## Verified sound

No statement in the two reviewed files changed. The following computations test statements cited by the changed generated text and the inherited passage addressed by C01; they do not reopen the full roadmap review.

| Statement | Instances tried | Computed on one side | Computed on the other | Result | Change |
|---|---|---|---|---|---|
| §3.4 outer powering | `𝔽₂`, `n=4`, `Q=I+E₀₂+E₂₄`, `C=I+E₀₂` | `Q³=I+E₀₂+E₂₄+E₀₄` | `CQC⁻¹=I+E₀₂+E₂₄+E₀₄`; `Q⁴=I` | agrees | none |
| Odd outer exponent in generated summaries | `𝔽₃`, `n=0,1` | derived group `{1}`; exponent `1`; least modulus `1` | stated odd-prime value `3` | fails | C01, separate correction |
| Outer exponent at the first nontrivial rank | `n=2`, `p=2,3` | derived group `C₂`: unit action trivial, modulus `1`; `C₃`: inversion changes generator, modulus `3` | corrected formulas `1`, `3` | agrees | none |
| Reversal formula, filtration and action compatibility | `U₄(𝔽₅)`, `Q₀₂=3,Q₁₃=4,Q₀₃=0`, `a₀=1,a₂=2` | conjugated corner `−3·2+1·4=3`; reversal gives `−3=2` | reversed coordinates `(1,2)`, adjacent entries `(3,4)` give `−1·4+3·2=2` | agrees; distances preserved | none |
| Cyclic restriction criterion and nonzero kernel | `(ℤ/8)ˣ`, `b(1,3,5,7)=(0,4,4,0)` | local solutions to `(u−1)m=b(u)`: all residues; `{2,6}`; odd residues; `{0,4}` | common solution set empty; all 16 cocycle identities hold | cyclically trivial, nonzero | none |
| Cyclic-quotient vanishing and coefficient functoriality | trivial action; zero coefficient map | `(u−1)M={0}` forces `b(u)=0`; zero map sends every value to `0` | zero class; zero class in target cyclic kernel | agrees | none |
| Two-fold Massey sign and restriction | `C₃²`, coordinate characters `α,β`; restrict to trivial group | value on `(e₁,e₂)` is `−1=2`; restricted value `0` | `−(α∪β)(e₁,e₂)=2`; negative restricted cup `0` | agrees | none |
| All-degree cohomology comparison | trivial group, trivial coefficients `𝔽₃` | inhomogeneous differentials alternate `0,id`; homology `𝔽₃,0,0,…` | invariants `𝔽₃`; higher continuous cohomology `0` | agrees | none |

The rows for untouched statements stand as in the previous review, of `00fcf61`.

- Filed text: none found.
- Changes: 0 README/Lean lines since `00fcf61`; the 48 generated lines are already at the merge base. Against that base, this folder has only the previously reviewed 30 README insertions; no layer, item or declaration was removed. No change lies outside the six folders named as this pull request's own; `core = true` is present.
- Source locators reopened (3): HW Introduction, p. 1; Definition 3.2, p. 9; Lemma 4.7, p. 14. Of the seeded sample, §3.4 and §0.2 are cited by the generated updates; no sampled README target or source citation changed.
- Pinned declarations opened: `outerExponent_superdiagonalSubgroup_two_eq` and its characteristic-two companion, `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/OuterPowering.lean:298,305`; `reversal`, sibling `Reversal.lean:115`; `H1Cyc` and `H1pi_mem_H1Cyc_iff`, `TauCeti/RepresentationTheory/Homological/ContCohomology/H1/CyclicallyTrivial.lean:63,90`; `continuousInhomogeneousCochainsHomologyIso`, sibling `Inhomogeneous/Comparison.lean:156`.
- Cross-roadmap consumer citation resolved (1): ResolutionInPositiveCharacteristicPartVI §1.1, lines 163–180, uses the subring specialization of §1.7. There is no changed supplier citation or changed Lean declaration to probe.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Independent reruns: `depcheck: 160 roadmaps, 1123 edges, 0 problem(s)`; `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)`; `lake env lean` exited 0 with exactly eight `sorry` warnings. No check was set aside; no fingerprint classification is due.
- Pull request text: its statement that this folder gains a section and a downstream-consumer entry, with nothing else changed, agrees with the merge-base diff. The generated summary concerns Part VI; the inherited progress updates do not change this folder's advertised contribution.

Overlap check: read the scope of ProfiniteCohomology, ArithmeticGaloisDuality and InverseGaloisAndArithmeticFundamentalGroups on main: continuous cohomology, arithmetic duality and embedding problems remain with those respective owners; §1.7 remains here. The open-roadmap search returns this pull request alone for its new section title. No ownership or cited id changed since the previous review; the other-folder addition collisions belong to those folders' separate reviews.

Source independence: changed passages only; no README or Lean passage changed, and there are 0 new locators. Two inherited outer-powering summaries were compared with one source, HW Definition 3.2 and Lemma 4.7; no copied exposition found. HW remains the principal source; no layer was added, removed or reordered, so the previous arrangement comparison stands.

Research link: Layers 7–8 give the local refined lifting and local Massey vanishing that Harpaz–Wittenberg (2019; Duke 2023) use for Massey vanishing over number fields; Layer 1 is Dwyer's (1975) criterion. The added §1.7 extends to multiplicatively closed `S` the filtration HW §2 (p. 4) describes for `S = 0`. Rests on the README's Summary and References and on HW §2.

Scope: mainstream mathematics — headline targets carried by Harpaz–Wittenberg, Duke Math. J. 172 (2023), no. 1, 1–41 (verified on its arXiv record), and Dwyer, J. Pure Appl. Algebra 6 (1975), 177–190. The change adds a supporting Layer 1 lemma extending HW §2's superdiagonal filtration; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Dwyer, Theorem 2.4, remains settled as uncertified; its locator and use are unchanged.
- Historical completion claims in the inherited generated reports were not independently re-audited; the README and Lean files are the review's specification.

## Source issues

- **Error** in HW at Definition 3.2 and Lemma 4.7, printed pp. 9, 14: the source says the outer exponent is `p` throughout `2 ≤ n ≤ 6`; it should be `1` for `p = 2` under the least-divisor definition, and `p` for odd primes; affects a stated result.

## For the human reviewers

- none
