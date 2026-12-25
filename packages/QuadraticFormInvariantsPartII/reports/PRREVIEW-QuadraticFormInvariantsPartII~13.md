# Review of QuadraticFormInvariantsPartII (pull request #7211 at 5a4b330)
**Verdict:** accepted

**Summary.** An incremental re-review of the 39 lines changed since `ef89d56`, and a check of the pull request's title and description against this head. Accepted: no finding. The new headline `exists_milnorK_addEquiv_quotient_fundamentalIdeal_pow`, Milnor's original form `Kₙᴹ(K)/2 ≅ Iⁿ/Iⁿ⁺¹`, is stated correctly on Tau Ceti's Milnor K-theory with the sign convention under which the Steinberg relation holds, it elaborates, and it repairs the earlier remark that the docstring called this headline not statable. One small correction is carried, in untouched text and for a separate pull request; there is no format note, and nothing is left for a human to decide.

## C01 — Untouched text: README §3.3 keeps the inherited supplier gap `gap:rost-cycle-modules`

The *Needs* line of 3.3 (lines 943–944) and the contract sentence "What MotivesAndAlgebraicCycles must provide" (line 2098) ask MotivesAndAlgebraicCycles for Rost's cycle modules over a perfect field, their Gersten resolution, homotopy invariance and contraction, and the cycle-module form of the unramified mod-two Milnor sheaf; no section of that roadmap states them at this head. The repair is to state the cycle-module package in MotivesAndAlgebraicCycles as a new section at the end of its Layer 0, after §0.5b, and cite that section from 3.3; or to state it in this roadmap if it is special to it. This is for a separate pull request.

## Previous findings

- none: the previous report, of `ef89d56`, had no finding (R01, …). Its small correction C01 (the docstring said Milnor K-theory is not at the pins) is repaired: the docstring item is gone and the headline is stated. Its C02 concerns untouched text and is C01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `exists_milnorK_addEquiv_quotient_fundamentalIdeal_pow` (3.5, new) | `n = 0`, any `K` | `degree K 0 = ℤ·1`, so source `ℤ/2`; target `W/I = ℤ/2`; empty symbol `1 ↦` class of `pfisterClass ![] = 1 = ⟨1⟩ ≠ 0` | Agrees | none |
| same | `K = ℝ`, every `n` | `Kₙᴹ(ℝ)/2 = ℤ/2` on `{−1,…,−1}`; `Iⁿ/Iⁿ⁺¹ = 2ⁿℤ/2ⁿ⁺¹ℤ`; image `⟨⟨−1,…,−1⟩⟩ = 2ⁿ ≠ 0` | Agrees | none |
| same | `K = 𝔽₃`, `n = 1, 2` | `n = 1`: `Kˣ/Kˣ² = ℤ/2`, `I/I² = {0,2} ⊂ ℤ/4`, `{−1} ↦ ⟨1,1⟩ = 2`. `n = 2`: `K₂ᴹ = 0`, `I² = 0` | Agrees | none |
| same: well defined on relations | additivity; Steinberg `a + b = 1` | `⟨⟨a⟩⟩ + ⟨⟨b⟩⟩ − ⟨⟨ab⟩⟩ = ⟨⟨a,b⟩⟩ ∈ I²`; `⟨1,−a⟩` represents `1 − a`, so `⟨⟨a,1−a⟩⟩ = 0` | Agrees | none |
| same: sign convention (wrong variant `⟨1, a⟩`) | `K = ℚ`, `a = 3`, `1 − a = −2` | `⟨1,3⟩⊗⟨1,−2⟩` has Clifford class `(−3,2)`, Hilbert symbol `−1` at `3`: nonzero in `I²/I³`. Pinned `oneFoldPfisterClass a = ⟨1⟩ + ⟨−a⟩` | Correct convention at the pin | none |
| Fingerprint kind of 3.5 (`editorial`) | text at the merge base against this head | Base already requires "`sₙ : Kₙᴹ(F)/2 → Iⁿ/Iⁿ⁺¹` is an isomorphism" for every `n ≥ 0`; head adds its Lean name and two library names to *Needs* | Editorial holds | none |

The rows for the untouched statements stand as in the previous review, of `ef89d56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | NormResidueIsomorphism §§7.3–7.5 | yes | yes | that README is unchanged since `ef89d56` |
| 3.5 | KTheoryFiniteLocalFields §3.0a | yes | yes | the one line changed there since `ef89d56` is in the tame-coordinate text, not §3.0a |

- Changed lines read: 39 (README §3.5, its Check, the Mathlib and Tau Ceti contracts; `Suggested.lean` import, module docstring, one theorem).
- Source locators checked for the new docstring: EKM Fact 5.15 (`ekm` line 1843, printed p. 31; `ekm` line 10260 gives symbol ↦ Pfister class), OVV Theorem 4.1 (`ovv` line 402, characteristic zero), Morel Theorem 1.1 (`morel` lines 90–99). The seeded sample has no target in a changed passage.
- Library declarations opened at the pin: `TauCeti.MilnorK.symbol`, `TauCeti.MilnorK.degree`, `TauCeti.MilnorK.symbol_ofFn_mem_degree`, `TauCeti.MilnorK.degreeZeroEquiv` (`TauCeti/RingTheory/MilnorK/Basic.lean`); `TauCeti.pfisterClass`, `TauCeti.pfisterClass_zero`, `TauCeti.pfisterClass_mem_fundamentalIdeal_pow` (`Witt/Pfister/Basic.lean`); `TauCeti.oneFoldPfisterClass` (`Witt/FundamentalIdeal.lean`); Mathlib `ModN`, `ModN.mkQ` (`LinearAlgebra/FreeModule/ModN.lean`). No library statement matches the new headline.
- Dependency check: `depcheck: 138 roadmaps, 687 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed; notes are the bare `import Mathlib` and the inherited gap (C01). No change outside the pull request's own folders and record.
- Elaboration of `Suggested.lean`: exit 0, 20 `sorry` warnings and nothing else. The new theorem is no padding: it is the Milnor conjecture, and the README and Lean agree (char ≠ 2 as `Invertible (2 : K)`, every `n ≥ 0`).
- Fingerprint record: 65 units of this folder, all recorded and read as editorial, none unclassified.
- Pull request text: title and the `QuadraticFormInvariantsPartII` bullet read against the change from the merge base (one heading added, one declaration added, none removed): the supplier change, the new contract, the new headline, the contract entries and the editorial record for §3.5 are all stated and match the head.

Filed text: none found.

Overlap check: read NormResidueIsomorphism, KTheoryFiniteLocalFields, LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariants and RealSurfacePeriodIndex as in the previous review; ownership is unchanged (NormResidueIsomorphism owns the norm-residue isomorphism, this roadmap the Witt-ring Milnor conjecture; Milnor K-theory itself is the pinned Tau Ceti's); nothing else shared. The two other open pull requests that change this folder merge cleanly with this one.

Source independence: changed passages only; 3 passages (the §3.5 sentence, the new docstring, the contract entries) compared with 3 sources (EKM, Orlov–Vishik–Voevodsky, Morel), none shared; no layer added, removed or reordered, so shares and arrangement were not compared again.

Research link: Layer 3 states the Milnor conjecture on the Witt ring as Morel (2005) and Orlov–Vishik–Voevodsky (2007) prove it; Layers 4–6 give the inputs Dittmann–Pop (2023) use to characterise finitely generated fields, with Jannsen's Hasse principle (2016). Rests on the README overview and the cached texts.

Scope: mainstream mathematics — the change adds no section and no source; its one new target is the statement §3.5 already had. Headline sources: Morel, Rend. Sem. Mat. Univ. Padova 114 (2005); Orlov–Vishik–Voevodsky, Ann. of Math. 165 (2007); Jannsen, Ann. of Math. 183 (2016) (each venue read from the page header of the cached text); Dittmann–Pop, Ann. of Math. 198 (2023) (journal reference on the arXiv record); EKM, AMS 2008.

## Not verifiable

- `kato82`, `arason75`, `milnor70`: settled as uncertified and cited by locator only; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
