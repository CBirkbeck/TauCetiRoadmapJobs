# Review of AutomorphicGaloisRepresentations (pull request #6704 at 8118a5d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `2eed295`. All six lines add PhiGammaModulesAndIwasawaCohomology §6.4a to citations of §§6.0–6.1; they were checked against that supplier at this head (§6.4a now states, for every `p`, the filtered comparison `D_cris(V) ≅ N(V)/πN(V)` that §6.0 stated on `main`) and against Berger's Theorem III.4.4 and Corollary III.4.5, together with the pull request's text, the dependency check, the automatic checks and the elaboration. Accepted, with no finding, one small correction (a prose sentence of §5.2 still names only §§6.0–6.1) and no format notes. One ownership question about untouched text is left for the human reviewers, as in the previous review.

## C01 — §5.2 still names only PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 as its input at every prime, although the comparison it goes on to use is now in §6.4a

Line 2489 of §5.2 says "Use PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 for all primes and finite coefficient fields". It then uses the identification of `N(T)/π` with `D_cris(T[1/p])` after inverting `p`, and says "Transport `φ` and filtration". Before this change, §6.0 stated that filtered comparison. At this head §6.0 only says that it "is stated in §6.4a", and the *Needs:* line of §5.2 (line 2491) now names 6.4a. A reader who follows the prose to §6.0 for the comparison at every prime has to make a detour. The sentence would read: "Use PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a for all primes and finite coefficient fields." Two similar sentences need no change, because they cite §§6.0–6.1 only for the lattice or the construction: §0.5 (line 1035) and the paragraph on period suppliers (line 3843).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| PhiGammaModulesAndIwasawaCohomology §6.4a, filtered reduction (cited by §0.5, §5.2, scope, contract) | `T=ℤ_p(−1)`, `n=πe_{−1}`, any `p` | `φ(n)=qn`, `q≡p mod π`: reduction has Frobenius `p`, `Fil¹` spanned by `n̄`. `D_cris`: basis `te_{−1}`, `φ=p`, jump 1 | agree; matches §0.5's third Check | none |
| §6.4a at `p=2`, ramified coefficients | `K=ℚ₂`, `E=ℚ₂(√2)`, `T=O_E` | `N=O_E[[π]]`, `N/π=O_E`; `q=2+π` not a unit, so `Fil¹=0`. `D_cris=E`, Frobenius 1, jump 0 only | agree; matches §0.5's first Check | none |
| Contract: "filtered crystalline reduction after inverting `p`" (line 3802) | `T=ℤ_p` against `pT` | `N(pT)/π=pℤ_p≠ℤ_p`; after inverting `p`, both are `ℚ_p=D_cris(ℚ_p)` | the integral quotient depends on the lattice, the rational one does not, as stated | none |
| Contract: "These sections cover all primes, including 2, and ramified coefficient fields" (line 3799), now including §6.4a | hypotheses of §6.4a; Berger-Wach-2004 Thm III.4.4, Cor III.4.5 | §6.4a: `F=W(k)[1/p]` with `k` perfect, finite `E`, no condition on `p`. Berger: same `F`, no condition on `p` | covered | none |
| §0.5 height convention, read with §6.4a | `ℤ_p(−1)`: weight −1 in §0.5's convention, +1 in the supplier's | in `[−1,0]` so `r=1`; `φ*N=qN`, height `q¹`; supplier weight 1 ≥ 0, so positive | consistent | none |
| §5.2 prose, "Use … §§6.0–6.1 for all primes" (C01) | where the identity `N(T)/π[1/p]=D_cris` is stated at this head | §6.0: "stated in §6.4a"; §5.2 *Needs:* names 6.4a; the prose does not | out of date; nothing false | C01 |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7, headline, unchanged) | elaboration at the pins | exit 0; only warning is `declaration uses sorry`, line 89 | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5 | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 | yes, at this head (§6.0 retitled "Wach modules") | embedded lattice, interval twist, `φ`, `Γ`, every `p`, finite `E` | now supplies the lattice part only |
| §0.5 | PhiGammaModulesAndIwasawaCohomology §6.4a | yes, added by this pull request | `D_cris(V)≅N(V)/πN(V)` with `Fil^i`, crystalline and coefficient Frobenius kept | new citation |
| §0.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26(ii) | yes, main | `p>2`, `d=0`, nonpositive weights, Wach and Kisin–Ren comparison | unchanged item |
| §0.5 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, main | crystalline carriers, invariant modules, comparison predicates | unchanged item |
| §5.2 | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 | yes | Wach lattice of the fixed eigenform lattice; coefficient change | |
| §5.2 | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | `N(T)/π[1/p]≅D_cris` with `φ` and filtration (with §6.0's `N(T)[1/p]=N(V)`) | new citation |
| §5.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26(ii) | yes, main | Kisin–Ren comparison where the two constructions overlap (`p` odd, `ℤ_p` coefficients) | unchanged item |
| Layer 0 Dependencies | GL2AutomorphicRepresentationsAndTransfer §§R17.3.8a–R17.3.8d | yes, main (four headings) | quaternionic coefficient modules, forms, Hecke operators | unchanged item of a changed line |
| Layer 0 Dependencies | HilbertModularVarietiesAndShimuraCurves §§R18.5.16a–R18.5.16b | yes, main (two headings) | Eichler orders, class-set fibres | unchanged item of a changed line |
| Layer 5 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.3–R07.4 | yes, main | Fontaine–Laffaille and weight-two crystalline layers | unchanged item |
| scope (line 3481), contract (line 3797) | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a | yes | lattice recovery, twists, duals, base and coefficient change (§§6.0–6.1); filtered reduction (§6.4a) | |

- Change: 6 lines. Each adds "and 6.4a" after a citation of the supplier's §§6.0–6.1. No heading, statement, *Needs:* item of this roadmap's own or Lean declaration changed, and there are 8 layers before and after. `main` has not changed the folder since the merge base. The copy of this README in #3027 is identical to this head. The change to it in #4629 merges with this one without conflict (three-way merge, 0 conflicts). The previous review (of another pull request's head, `2722446`) had no finding and no open correction, so nothing needed repair.
- Source locators checked: Berger-Wach-2004 (author manuscript) Theorem III.4.4 and Corollary III.4.5, printed p. 22 (Berger-Wach-2004 lines 764–796), and the paper's standing hypotheses, `k` perfect of characteristic `p` with no condition on `p` (Berger-Wach-2004 lines 53–55). None of the 15 targets of the seeded sample lies in a changed or affected passage.
- Cross-roadmap citations resolved: 11, listed in the table above. Each is a heading on `main` or, for §6.4a, at this head.
- Library: this change cites no new declaration. The citation resolver's two Lean-name leads (README lines 2853 and 2886, untouched) are declarations in the `Suggested.lean` of IntegralHeckeAndGaloisDeterminants on `main` (its lines 241 and 397).
- Dependency check: `depcheck: 38 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the one note of form, on `import Mathlib`, is not a remark. `lake env lean` on `Suggested.lean`: exit 0; the only warning is `declaration uses sorry`.
- `Suggested.lean` is unchanged and no statement changed, so the following were not repeated: the padding probe, the `#check` binder pass and the downstream-use check.
- Pull request text: the description says "AutomorphicGaloisRepresentations and PadicHodgeTheory now cite §6.4a for the filtered reduction", and the six lines bear it out. Its count "changes citations in two more" includes this roadmap. Its claims "carried unchanged" and "cites nothing outside main and itself" hold for this folder.

Overlap check: read PadicFamilies, ClassicalSerreModularity and QuaternionicModularForms (all on `main`). None of them mentions Wach modules or the filtered reduction. The object of this change, the filtered reduction of Wach modules, is owned by PhiGammaModulesAndIwasawaCohomology (§6.4a) and is cited here and by PadicHodgeTheory. The untouched §§0.2a–0.2f here and QuaternionicModularForms Layers 1–3 share the analytic quaternionic forms, as recorded in the previous review (question for the human reviewers below).

Source independence: changed passages only. The six changed lines add only the words "and 6.4a" to citations, so 0 passages were compared, with 0 sources. Largest share by mentions: Carayol, 91 (Skinner 66). The arrangement was not compared, because no layer is added, removed or reordered.

Research link: the targets are the Galois representations of modular and Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence; compatibility away from ℓ), Scholl 1990 (motives), Saito 1997/2009 and Kisin 2008 (compatibility at ℓ). The changed citations feed §5.2's crystalline Wach factors. This rests on the README's summary and sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Ownership, in untouched text: README §§0.2a–0.2f and QuaternionicModularForms Layers 1–3 (on `main`) both state the analytic quaternionic forms, their slash action and the compact Hecke theory. That roadmap's consumer list (line 1954) names this roadmap's §0.3. This change touches neither.
