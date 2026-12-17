# Review of AutomorphicGaloisRepresentations (pull request #6704 at 9c74256)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `2eed295`. The six changed lines each add PhiGammaModulesAndIwasawaCohomology §6.4a to a citation of §§6.0–6.1; they were checked against that supplier at this head (its §6.4a states, for every `p`, the filtered comparison `D_cris(V) ≅ N(V)/πN(V)` that §6.0 now only points to), against Berger's Theorem III.4.4 and Corollary III.4.5, and against the pull request's text, the dependency check and the elaboration. Accepted: no finding, one small correction (carried over from the previous review, where it was not repaired: a prose sentence of §5.2 still names only §§6.0–6.1), no format notes. One ownership question about untouched text is left for the human reviewers.

## C01 — §5.2 still names only PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 as its input at every prime, although the comparison it then uses is now stated in §6.4a

The previous review raised this and the head leaves it as it was. In §5.2 (line 2489) the prose says "Use PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 for all primes and finite coefficient fields", then uses the identification of `N(T)/π` with `D_cris(T[1/p])` after inverting `p` and says "Transport `φ` and filtration". At this head the supplier's §6.0 says only that the filtered comparison "is stated in §6.4a", and the *Needs:* line of §5.2 (line 2491) names 6.4a, so the prose and its *Needs:* line disagree and a reader who follows the prose to §6.0 is sent on. The sentence would read: "Use PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a for all primes and finite coefficient fields." The sentences of §0.5 (line 1035) and of the period-supplier paragraph (line 3843) cite §§6.0–6.1 for the lattice and its construction only and need no change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| PhiGammaModulesAndIwasawaCohomology §6.4a, filtered reduction (cited by §0.5, §5.2, scope, contract) | `V=ℚ_p(−1)`, `n=πe_{−1}`, any `p` | `γ(n)=χ(γ)⁻¹γ(π)e_{−1}≡n mod π`; `φ(n)=qn`, `q≡p mod π`: Frobenius `p`, `Fil¹` all. `D_cris`: `te_{−1}`, `φ=p`, jump 1 | agree | none |
| §6.4a at `p=2`, ramified coefficients | `F=ℚ₂`, `E=ℚ₂(√2)`, `T=O_E` | `N=O_E[[π]]`, `φ(1)=1∉qN` (`q=2+π` not a unit), so `Fil¹=0`; `D_cris=E`, Frobenius 1, jump 0 only | agree | none |
| Contract, "filtered crystalline reduction after inverting `p`" (line 3802) | `T=ℤ_p` against `pT` | `N(pT)/π=pℤ_p≠ℤ_p=N(T)/π`; after inverting `p` both are `ℚ_p=D_cris(ℚ_p)` | integral quotient depends on lattice, rational one does not, as stated | none |
| Contract, "These sections cover all primes, including 2, and ramified coefficient fields" (line 3799), now with §6.4a | hypotheses of §6.4a against Berger-Wach-2004 Thm III.4.4, Cor III.4.5 | §6.4a: `F=W(k)[1/p]`, `k` perfect, `E` finite, no condition on `p`; Berger: `k` perfect of characteristic `p`, no condition on `p` | covered (§6.4b, `p` odd, is not cited) | none |
| §0.5 height convention, read with §6.4a | `ℤ_p(−1)`: weight −1 here (`ε_p` weight +1), weight +1 in the supplier | interval `[−1,0]`, `r=1`: `φ(n)=q¹n`; supplier: positive, weight 1 | consistent | none |
| §5.2 prose, "Use … §§6.0–6.1 for all primes" (C01) | where `N(T)/π[1/p]≅D_cris` is stated at this head | §6.0: "stated in §6.4a"; *Needs:* of §5.2 names 6.4a; prose does not | out of date, nothing false | C01 |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7, headline, unchanged) | elaboration at the pins | exit 0; only warning `declaration uses sorry`, line 89 | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5 | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 | yes, at this head (§6.0 titled "Wach modules") | embedded lattice, interval twist, `φ`, `Γ`, every `p`, finite `E` | lattice part |
| §0.5 | PhiGammaModulesAndIwasawaCohomology §6.4a | yes, added by this pull request | `D_cris(V)≅N(V)/πN(V)` with `Fil^i`, Frobenius kept | new citation |
| §0.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26(ii) | yes, main | Wach and Kisin–Ren comparison on the common domain | unchanged item |
| §0.5 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, main (16 headings) | crystalline carriers and invariant functors | unchanged item |
| §5.2 | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 | yes | Wach lattice of the eigenform lattice; `N(T)[1/p]=N(V)`; coefficient change | |
| §5.2 | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | `N(T)/π[1/p]≅D_cris` with `φ` and filtration | new citation |
| §5.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26(ii) | yes, main | Kisin–Ren comparison, `p` odd, `ℤ_p` coefficients | unchanged item |
| Layer 0 Dependencies | GL2AutomorphicRepresentationsAndTransfer §§R17.3.8a–R17.3.8d | yes, main (4 headings) | quaternionic coefficient modules and Hecke operators | unchanged item of a changed line |
| Layer 0 Dependencies | HilbertModularVarietiesAndShimuraCurves §§R18.5.16a–R18.5.16b | yes, main (2 headings) | Eichler orders, class-set fibres | unchanged item of a changed line |
| Layer 5 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.3–R07.4 | yes, main | Fontaine–Laffaille and crystalline layers | unchanged item |
| scope (line 3481), contract (line 3797) | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a | yes | recovery, twists, duals, base and coefficient change (§§6.0–6.1); filtered reduction (§6.4a) | |

- Previous review: no finding; its one small correction (C01) is not repaired and is carried above. This folder and its supplier PhiGammaModulesAndIwasawaCohomology are byte-identical to the head that review read; the commit since touches only AnabelianGeometryAndNonabelianChabauty.
- Change: 6 lines, each adding "and 6.4a" after a citation of the supplier's §§6.0–6.1. No heading, statement or Lean declaration changes; no layer or item of the README at the merge base is removed or retitled. `main` has not changed the folder since the merge base; the head merges with `main` without conflict.
- Source locators checked: 2 (Berger-Wach-2004 Theorem III.4.4 and Corollary III.4.5, printed p. 22, Berger-Wach-2004 lines 764–796; standing hypotheses, lines 53–55). None of the 15 seeded targets lies in a changed or affected passage; §5.2 is affected only through its citation, checked above.
- Cross-roadmap citations resolved: 11 (table above).
- Library declarations: none new. The two Lean names of lines 2853 and 2886 that are in neither pinned library are untouched text and belong to IntegralHeckeAndGaloisDeterminants' own `Suggested.lean` on `main`.
- Dependency check: `depcheck: 39 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; `lake env lean` on `Suggested.lean`: exit 0, `sorry` the only warning. `Suggested.lean` and every statement are unchanged, so the padding probe, the binder pass and the downstream-use check were not repeated.
- Pull request text: "changes citations in three more (AutomorphicGaloisRepresentations, PadicHodgeTheory and … WachLatticesOverTheCyclotomicTower)" and "AutomorphicGaloisRepresentations and PadicHodgeTheory now cite §6.4a for the filtered reduction" agree with the six lines; the shared-folder list names #3027, #4629 and #5417 for this folder, none of which conflicts in it.

Overlap check: read PadicFamilies, ClassicalSerreModularity, QuaternionicModularForms (all on `main`); none mentions Wach modules or the filtered reduction, whose single owner is PhiGammaModulesAndIwasawaCohomology §6.4a, cited here. Untouched §§0.2a–0.2f here and QuaternionicModularForms Layers 1–3 share the analytic quaternionic forms (see the human reviewers' section).

Source independence: changed passages only; the six changed lines add only the words "and 6.4a" to citations, so 0 passages compared with 0 sources, none shared; largest share Carayol (91 mentions); arrangement not compared, since no layer is added, removed or reordered.

Research link: the targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986, Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ). The changed citations feed §5.2's crystalline Wach factors. Rests on the README's summary and sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Ownership, in untouched text: README §§0.2a–0.2f and QuaternionicModularForms Layers 1–3 (on `main`) both state the analytic quaternionic forms, their slash action and compact Hecke theory. This change touches neither.
