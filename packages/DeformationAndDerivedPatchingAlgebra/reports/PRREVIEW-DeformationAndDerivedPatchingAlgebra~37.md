# Review of DeformationAndDerivedPatchingAlgebra (pull request #3027 at 96d16ca)

**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines changed since `7a67de5`. Accepted: the small correction of the previous review is repaired (the Tau Ceti contracts now name the pinned commit, the pinned modules and the pinned finite-length theorem, each of which was opened at the pin), and the remaining 20 lines are `main`'s new §1.17 on power-invariance with its contract, consumer and reference lines, brought in by the merge of `main`, whose statement was checked against Hamann's paper and by computation. There is no finding and no small correction; two carried format notes, neither blocking. Nothing is left for a human to decide.

## N01 — §2.5's `*Needs:*` line points at supplier contracts "above" that the contracts section does not list

Line 433 still reads "the exact SchemeAndStackFoundations §§4.3–4.4 contracts above (hulls, smooth morphisms of deformation functors)". "Exact supplier contracts" stands after the layers, and what §2.5 consumes is in the paragraph before the line. It would read true as "the SchemeAndStackFoundations §§4.3–4.4 comparisons of the preceding paragraph". The line is the same on `main`.

## N02 — The same supplier sections carry two labels in this README

"PadicMeasuresIwasawaAlgebras Layer 1" beside "PadicMeasuresIwasawaAlgebras L1"; "GroebnerGeometry Layer 4" beside "GroebnerGeometry G4"; "`ModularCurves` §7.4" and "§0.9" beside "§§4D and 7D"; "SchemeAndStackFoundations Layer 5" beside "SF.2" and "SF.5". One spelling per supplier would spare a reader the comparison. These lines are the same on `main`.

## Previous findings

- The previous review (of `7a67de5`) had no finding.
- C01 (previous) — repaired: "At Tau Ceti `f98bd9c3…`" and "`Ideal.isFiniteLength_quotient_of_isMaximal_radical` for an ideal of a Noetherian ring whose radical is maximal"; the paragraph's two module names are also the pinned ones. No new problem.
- N01 (previous) — not repaired: the line (now 433) is unchanged; carried as N01 above.
- N02 (previous) — not repaired: the mixed labels stand; carried as N02 above.

## Verified sound

The diff changes one statement of this pull request's own text (the contract line of the finite-length theorem) and brings in `main`'s §1.17; the rows are for these.

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| Contracts: `A/I` has finite length when `A` is Noetherian and `rad I` is maximal | `A=k[[x,y]]`, `I=(x²,y)`; `I=(x)`; `A=ℤ` (not local), `I=(4)` | length 2; infinite, `rad I=(x)` not maximal; 2 | pinned theorem: finite; hypothesis fails; finite | the README's wording (no local hypothesis) equals the pinned statement |
| §1.17 power-invariance: `A[[X_1..X_n]]≅S[[Y_1..Y_n]]` gives `A≅S`, `A` local or complete Noetherian semilocal | `A=k`, `S=k'` fields, `n=1`; unequal numbers of variables: `A=k[[Z]]`, `S=k` | `k[[X]]≅k'[[Y]]` forces equal residue fields, `k≅k'`; `k[[Z,X]]≅k[[Y_1,Y_2]]` holds | `A≅S`; `k[[Z]]≇k` (dimension 1 against 0) | agrees with Hamann Thms 4, 5, 8; the Check's control shows equal `n` is needed |
| §1.17 induction on `n` | `A'=A[[X_1..X_(n−1)]]`, `S'=S[[Y_1..Y_(n−1)]]` | `A'` local with maximal ideal `(m,X)`; semilocal case: Jacobson radical `(J,X)`, complete, Noetherian | one-variable theorem applies to `A'` and arbitrary `S'` | the step holds; `S'` needs no hypothesis |
| §1.17 coefficient field `{x : x^q=x}` | `A=F_4[[U]]`, `q=4`: constants; `x=U`; `A=F_p[[U]]/(U²)`, `x=a+bU` | `c^4=c` for `c∈F_4`; `U^4≠U`; `x^p=a^p=a`, so `x^p=x` iff `b=0` | coefficient field `F_4`; `U` not in it; `F_p` | the set is the coefficient field; `x∈m`, `x^q=x` gives `x(1−x^(q−1))=0`, so `x=0` |
| §1.17 untwisting; Check with `k=F_4` | `S=F_4[[U]]`, `J=0`, `φ(Σc_I U^I)=Σc_I²U^I`; `c=ω` | `φ(ω·1)=ω²≠ω·φ(1)`: not `k`-linear; `α`=Frobenius | applying `α⁻¹` to coefficients after `φ`: `c_I²↦c_I`, the identity | as the Check says; `J` generated over `F_p` makes the coefficient map preserve `J` (`α(Σa_i g_i)=Σα(a_i)g_i`) |

The rows for every other statement stand as in the previous review, of `7a67de5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.17 (and the consumer line after "Downstream consumers") | LocalGaloisDeformationRingsPartII §6.3, as a consumer | yes, on `main`: §6.3 "Reduced special fibres", and its contracts list §1.17 as "Used in 6.3" | yes | a consumer, not a supplier: §1.17's `*Needs:*` cites no roadmap, only Tau Ceti and Mathlib |

- Source locators checked against the text: 3 (Hamann75, the publisher's copy in the sources cache: Theorem 4 at line 101 on printed p. 155, proof to p. 156; Theorem 5 at line 157 on p. 156; Theorem 8 at line 235 on p. 158). "Quasi-local" there is local without Noetherian hypothesis and `S` is arbitrary, as §1.17 says; the definition before Theorem 8 has the same `n` on both sides.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, the commit of `lake-manifest.json`): `Ideal.isFiniteLength_quotient_of_isMaximal_radical` and `TauCeti.length_self_eq_top_of_ringKrullDim_pos` in `TauCeti/RingTheory/Length.lean`; `Matrix.length_quotient_range_mulVecLin_eq_ord_det` in `TauCeti/RingTheory/Length/Determinant.lean`; `TauCeti.residueFieldSection` and `TauCeti.eq_residueFieldSection` in `TauCeti/RingTheory/LocalRing/CoefficientField.lean` (formally smooth residue field for the section, formally unramified in addition for uniqueness, `IsAdicComplete (maximalIdeal R) R`: as the contract line says); the module `TauCeti/RingTheory/MvPowerSeries/Evaluation/Basic.lean`; Mathlib `Algebra.FormallyEtale.of_isSeparable` in `Mathlib/RingTheory/Etale/Field.lean`. The other names of the re-dated paragraph (`TauCeti.ArtinRees.exists_controlled_lift`, `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul`, `TauCeti.IsInjectiveEnvelope.exists_linearEquiv`, `TauCeti.fittingIdeal`, `TauCeti.fittingIdeal_baseChange`, `TauCeti.linearHomComplexEnrichedCategory`) are all declared at that commit.
- Folder against `main`: the README alone (32 insertions, 5 deletions): §3.12a with its contract lines, the two reworded sentences, and the two repaired contract lines. §1.17, its consumer line, its contract paragraph and the Hamann reference are identical to `main`'s. `Suggested.lean` unchanged.
- Cross-roadmap citations: the resolver finds none missing; its two name leads (`HeckeImage.derived_hom_finite`, `HeckeImage.ghost_nilpotence`) are declared in IntegralHeckeAndGaloisDeterminants `Suggested.lean`, as before.
- Seeded sample: none of the fifteen targets lies in a changed line or cites one (§1.16 is untouched; §1.17 follows it and does not use it).
- Against the other open pull requests: three-way merges of this head with the heads of #5277 (`e68a414`) and #5417 (`0cf3975`) leave this folder without conflict. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, which this pull request and #4856 both add, is not cited by this README (the second to merge renumbers its addition and its citations; a matter for that folder's review).
- Dependency check: `depcheck: 24 roadmaps, 104 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every path the pull request changes lies in a roadmap folder or family index it owns.
- Automatic checks: all passed on this head. Elaboration: `lake env lean` on `Suggested.lean` gives 18 `sorry` warnings and nothing else; no declaration changed, so the one-tactic probe has nothing new to test. Pull request text: its sentence on this folder ("DeformationAndDerivedPatchingAlgebra §3.12a from a Tau Ceti determinant formula") agrees with the head; the repaired contract names change nothing it describes.

Overlap check: read DirectSummandsAndBigCohenMacaulay, LocalGaloisDeformationRings, DeformationAndDerivedPatchingAlgebraPartII (as in the previous review); the one new object, power-invariance (§1.17), is owned here and cited by LocalGaloisDeformationRingsPartII; nothing shared.

Source independence: changed passages only: 2 passages (the two paragraphs of §1.17) compared with 1 source (Hamann75), none shared beyond the statement the mathematics forces; the pull request's own two changed lines cite no source. Arrangement not compared: no layer is added, removed or reordered.

Research link: The roadmap is the commutative algebra of Taylor–Wiles–Kisin and derived patching (Kisin; Khare–Wintenberger 2009; Calegari–Geraghty 2018), used in modularity lifting (Boxer–Calegari–Gee–Pilloni 2021; Allen et al. 2023); §1.17 (Hamann 1975) serves the special fibres of LocalGaloisDeformationRingsPartII §6.3. Rests on the README's summary and References.

## Not verifiable

- Conflicts of this pull request with other open pull requests outside this folder belong to those folders' reviews and were not examined here.

## Source issues

- none

## For the human reviewers

- none
