# Review of ToeplitzOperators (pull request #10442 at 494b102)
Folder: `TauCetiRoadmap/OperatorTheory/ToeplitzOperators/`

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `9f7510f`. All five replacement links reach the stated suppliers on main, and the change preserves every mathematical statement, section and Lean declaration; no blocking finding remains. There are two small corrections and two format notes about untouched text, for separate work. The source-access limitation below remains for human review.

## C01 — Untouched text: the README's layer headings do not explain consumers' T-labels

A reader following “ToeplitzOperators T3” or “ToeplitzOperators T5” from `TauCetiRoadmap/BanachAlgebras/README.md`, lines 1008–1011, finds only “Layer 3” and “Layer 5” in this README, lines 353 and 666. The correspondence is recoverable but unstated. A separate revision could add the compatibility sentence “References to T1–T6 mean Layers 1–6.” This pull request neither introduced nor changed those headings.

## C02 — Untouched text: Suggested.lean's missing block-carrier explanation is out of date

The reason given for omitting block headlines no longer describes the pins. `TauCetiRoadmap/OperatorTheory/ToeplitzOperators/Suggested.lean`, lines 17–19, says they “lack the constructed block multiplier/compression”. At the Tau Ceti pin, `TauCeti/Analysis/Fourier/Hardy/Block/Basic.lean`, lines 44 and 381, defines `TauCeti.BlockHardySpace` and `TauCeti.BlockSymbol`; `Block/Toeplitz.lean`, line 46, defines `TauCeti.blockToeplitz`, and line 245 proves the block Brown–Halmos theorem. In a separate revision, update the carrier explanation and assess the remaining block signatures against these APIs; retain the README's existing mathematical statements and name implementations where they realise them. This is the surviving subject of the earlier R05, outside this link-only change.

## N01 — Untouched text: README source locators include extraction line numbers

In `TauCetiRoadmap/OperatorTheory/ToeplitzOperators/README.md`, for example lines 109, 247–248 and 548, “park line 20” and “boettcher-survey line 1037” cannot be located in the published texts. A separate cleanup could retain the accompanying theorem/section and printed-page locators and remove these extraction coordinates.

## N02 — Untouched text: Suggested.lean uses three deprecated aliases

In `TauCetiRoadmap/OperatorTheory/ToeplitzOperators/Suggested.lean`, line 89 uses `fourierCoeff`, and lines 137 and 139 use `continuous_subtype_val`. Their replacements are `AddCircle.fourierCoeff` and `continuous_subtypeVal`; both old names remain aliases at the pin. These warnings do not prevent elaboration.

## Questions for the author

- Untouched text, README §2.1, lines 246–248: can the attribution of Brown–Halmos to Böttcher Theorem 4.1 and of the norm equality to Proposition 4.2 be checked in a legally accessible copy? The earlier R02 disputes those locators; the attribution remains, but the source service refused the publisher host in this round, so I have not independently confirmed that objection. This is separate from the present citation repair.

## Verified sound

Let S be the forward unilateral shift, E₀₀ the first-coordinate projection, and Iₙ the identity on ℂ^(n+1). No mathematical statement changes in the diff; the rows test the statements its repaired links supply, the affected §4.1 criterion, and the earlier mathematical concerns discussed above.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §4.1 quotient invertibility iff stability | A₀=0; Aₙ=Iₙ for n≥1 | [A]=[I], inverse [I]; tail inverse norms 1, N=1, C=1 | Both conditions true | None |
| §4.1 uniform inverse bound is necessary | Aₙ=(n+1)⁻¹Iₙ | Quotient norm 0, class nonunit; inverse norms n+1, no common bound | Both conditions false | None |
| §4.1 actual units are necessary | Aₙ=0 | [A]=0, [I] has norm 1; totalized inverse norms 0 but every Aₙ nonunit | Both conditions false | None |
| §4.1 bounded-product quotient norm | Aₙ=2Iₙ | Supremum and limsup norms 2; quotient norm 2; inverse norm 1/2 | Agrees with CStarAlgebras §5.4 | None |
| §4.1 C*-spectral permanence | Diagonal algebra inside M₂; diag(2,1), diag(0,1) | Spectra {2,1}, {0,1} in both algebras; inverse diag(1/2,1), then no inverse | Same-unit comparison holds | None |
| Scope's scalar shift extension | S on e₀ and e₁ | S*S=I; SS*=I−E₀₀; both quotient products 1; symbol products z̄z=zz̄=1 | Correct symbol convention | None |
| Earlier §2.1 concern: shift criterion | T=E₀₀; T=S | S*E₀₀S=0≠E₀₀; S*SS=S; E₀₀ has unequal diagonal entries 1,0 | Mathematical distinction verified; attribution unverified | Question only |
| C02: block symbol and determinant-index statement | diag(z,z⁻¹) | T=S⊕S*; kernel/cokernel dimensions 1,1; index 0; det=1, winding 0 | Existing block carrier has intended object | Separate revision |

- Source sample: §4.1 is the only seeded section changed; its Böttcher §7, p.82 locator was attempted, not certified; 5 links to 3 CStarAlgebras sections were opened and resolved on main.
- Pinned Mathlib: 4 declarations opened—`lp.inftyCStarRing`, `lp.evalCLM` (`Analysis/Normed/Lp/lpSpace.lean:899,1273`), and both deprecated aliases (`Analysis/Fourier/AddCircle.lean:695`, `Topology/Constructions.lean:388`).
- Pinned Tau Ceti: 4 block declarations opened—`BlockHardySpace`, `BlockSymbol` (`Analysis/Fourier/Hardy/Block/Basic.lean:44,381`), `blockToeplitz`, `existsUnique_blockToeplitz_eq_iff_adjoint_comp_comp_eq` (`Block/Toeplitz.lean:46,245`).
- Elaboration: targeted `lake build TauCetiRoadmap.OperatorTheory.ToeplitzOperators.Suggested`, original Suggested.lean and a copy with `#check @name` for all 37 declarations exit 0; all 14 admitted theorem signatures retain their stated hypotheses; only `sorry` and the 3 alias warnings occur.
- Automatic checks: dependency and section checks rerun with zero problems; no reported supplier-gap failure or other scanner failure; the targeted-build warning classification is addressed below.
- Record: all 6 layer headings and all items preserved; all 37 Lean declarations unchanged; no unrelated outside change; parent metadata has `core = true`.
- Fingerprint: the sole transition, `ToeplitzOperators.4.1`, is correctly `editorial`; both old and new text demand the same quotient, norm-null ideal and spectral permanence.
- Filed text: none found.

The supplied earlier report is headed pull request #1684 at `2bb6259`; its five remarks were checked against this head individually, rather than treated as new defects of #10442.

| Earlier remark | Status at this head | Passage or evidence |
| --- | --- | --- |
| R01, duplicate companion file | Repaired | The folder contains only README.md and Suggested.lean; StableInverseTargets.lean is absent. |
| R02, Böttcher attributions | Not repaired in the text; objection not independently certified | §2.1 still says “norm equality in Proposition 4.2”; see the question and access limitation. |
| R03, process text and extraction locators | Partly repaired | The opening no longer contains the extension-history sentence; Scope still says “It extends the existing finite-section target”. Extraction coordinates remain (N01). The Mathlib design citation is consistent with the repository's deference rule. |
| R04, T-label compatibility | Not repaired; untouched | “Layer 3: the shift algebra and Fredholm symbols” has no T3 correspondence; C01. |
| R05, absent matrix headline | Not repaired; untouched | The docstring still says “lack the constructed block multiplier/compression”; current pinned carriers make that explanation obsolete (C02). |

The changed section's supplier citations resolve as follows; the final three rows account separately for the links in Scope and ownership.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | CStarAlgebras Layer 5 / linked C5 | Yes, §5.4 | Yes | `TauCetiRoadmap/CStarAlgebras/README.md:1065–1090`: native bounded product, norm-null closed ideal, quotient norm and operations. |
| 4.1 | CStarAlgebras C1 | Yes, §1.3 | Yes | Same README, lines 184–191: closed-ideal quotients, quotient C*-norm, injective isometry and spectral permanence. |
| Scope and ownership | CStarAlgebras C8 | Yes, §8.4 | Yes | Same README, lines 1538–1559: shift, exact sequence, symbol z, and this roadmap's Hardy comparison. |
| Scope and ownership | CStarAlgebras C1 | Yes, §1.3 | Yes | Same quotient and spectral-permanence supplier as §4.1. |
| Scope and ownership | CStarAlgebras C5 | Yes, §5.4 | Yes | Same bounded-product and norm-null supplier as §4.1. |

CStarAlgebras explicitly identifies Ck with Layer k in its Scope and ownership, lines 1838–1841. Thus the unchanged C1/C5/C8 link labels still name their parent layers; the new fragments select the precise supplying sections. No supplier is added, dropped or replaced. The standing contracts at ToeplitzOperators lines 944–948 and uses in §§3.1, 3.3, 3.4 and 5.2 remain compatible with those sections. The pull request's title and sentence “Five links to CStarAlgebras use stale fragments” describe exactly the diff, and its stated destinations agree with main.

Dependency-check output:

```text
depcheck: 163 roadmaps, 1127 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against 9f7510f0781b (CYCLE, UNRESOLVED and HELD block)
```

Headline inventory, unchanged: disk/boundary Hardy comparison and least-majorant norm; boundary uniqueness; Brown–Halmos and symbol isometry; Hankel products and compactness; scalar and matrix Fredholm/index results; Coburn and scalar invertibility; quotient stability; stable inverse convergence and error bounds; section-algebra representation and scalar/block two-limit stability. The 14 existing Lean theorem signatures and the module's omitted-headline list are unchanged. No new theorem requires a one-tactic padding probe in this review of the diff.

Overlap check: read IndexTheory, OperatorKTheory and OrthogonalPolynomialsOnTheUnitCircle on main and at #6810, OperatorKTheory at #10264, and OperatorTheory's family scope at #6810 and this head. CStarAlgebras owns the abstract quotients and scalar shift extension; OperatorKTheory owns Atkinson and K-theoretic index comparisons; ToeplitzOperators owns the Hardy realization, symbol index and stability. OrthogonalPolynomialsOnTheUnitCircle explicitly leaves these operators here and studies moment determinants instead. IndexTheory consumes the Toeplitz index. The change introduces no second owner.

Source independence: changed passages only; 5 link edits compared with 3 supplier sections, with no new source prose, formula, example or arrangement. CStarAlgebras accounts for all 5 changed links. Among unchanged external citation occurrences before References, Böttcher's survey has the largest share, 11 of 23; its text was unavailable. No layer is added, removed or reordered, so no new arrangement comparison is required.

Research link: the README's Summary and §§4–5 connect bounded-product quotients to stable finite sections and inverse convergence. Its cited survey is Albrecht Böttcher, “C*-Algebras in Numerical Analysis” (2000); the [publisher's issue contents](https://www.irishmathsoc.org/bull45/) confirm the article and venue. This describes the README's stated purpose, not a fresh certification of the survey's theorems.

Scope: mainstream mathematics — citation repair only, with no new target, section or source; it passes the change-only scope test. The existing subject is operator theory and mathematical numerical analysis. Böttcher's survey venue, Irish Mathematical Society Bulletin 45 (2000), is verified from the publisher's issue contents.

## Not verifiable

- Böttcher, *C*-Algebras in Numerical Analysis*, §7, printed p.82, and the earlier §2.1 concern at Theorem 4.1, p.67 / Proposition 4.2, p.68: the source service refused the publisher's PDF host as unclassified; no alternate host was tried. Publisher metadata alone was read.
- The other fourteen seeded sections are untouched and unaffected by these link destinations; their external sources were not recertified in this review of the change.

Automatic checks set aside as false positives: the targeted build — its three reported hits are deprecated aliases, not compilation failures; the targeted build and direct elaboration exit 0, and the pinned library explicitly aliases each old name to its replacement. The actual warning cleanup is the nonblocking untouched-text note N02.

## Source issues

- none

## For the human reviewers

- Böttcher's survey is the most-cited external source. Its text could not be retrieved through the source service; §4.1's locator and the earlier §2.1 attribution concern remain uncertified here. The changed links themselves were verified against main.
