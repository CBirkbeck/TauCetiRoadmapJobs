# Review of TimeFrequencyAnalysis (pull request #5225 at 185c0ff)

**Verdict:** accepted

**Summary.** Accepted: the one blocking point of the previous review is repaired. `Suggested.lean` now states covariance, square integrability, the mixed-window Moyal identity and reconstruction as `sorry`'d theorems on the concrete coefficient, and each was recomputed and agrees with the README. One small correction (the shift product rule of §1.1 is statable and still has no Lean statement) and one format note remain, neither blocking. The questions left for a human are unchanged: the paywalled main source and the outside formalisations the README names.

## C01 — The product rule of §1.1 is the one named result of the layer with no statement in `Suggested.lean`

§1.1 asks for `π(x, ω) π(y, η) = exp(−2πi ⟨x, η⟩_ℝ) π(x + y, ω + η)`, and §1.2's covariance is derived from it, but the Lean file states `coeFn_shift` and `norm_shift` for the shift and nothing about composition, so the convention that separates this ordering from the swapped product is tested only in the README's Check. It is statable with what the file already has; this elaborates at this head, `sorry` the only warning:

```lean
theorem shift_shift (x ω y η : E) (f : Signal E) :
    shift (x, ω) (shift (y, η) f) =
      Complex.exp (-↑(2 * Real.pi * inner ℝ x η) * Complex.I) • shift (x + y, ω + η) f := sorry
```

Adding it after `norm_shift` would put the fourth result of the layer under the acceptance test. The norm identity `‖A_g f‖₂ = ‖g‖₂ ‖f‖₂` of §1.3 is the case `h = g`, `k = f` of `integral_stftValue_mul` and needs no statement of its own.

## N01 — The module docstring of `Suggested.lean` still describes the file as an illustration

It is titled "suggested interfaces" and says the signatures "illustrate the interface"; the file now states the roadmap's theorems on its own definitions, and the usual form is "<title>: target signatures", saying that these are the headline theorems stated against the pinned libraries and that none is unstatable. In the README, the Check of §1.1 names a Lean declaration (`norm_shift`); a Check is prose.

## Previous findings

- R01 — repaired: `stftValue_shift`, `memLp_stftValue`, `integral_stftValue_mul` and `exists_analysis_reconstruction` are `sorry`'d theorems; the analysis family is bound existentially together with its almost-everywhere formula, weak synthesis and reconstruction.
- C01 — repaired: "MetaplecticAutomorphicForms §§0.15 and 0.17 supply the polarized Schrödinger action and its Hilbert model in Tau Ceti. OperatorAlgebraDynamics D1.CentralTwists owns the general locally compact abelian family."
- C02 — repaired: (2.2) at the product rule, (2.1) and the display following (2.4) at §1.2, Gröchenig Theorem 3.2.1 and (2.3)–(2.4) at §1.3, §2.3 at §1.4, stated as a weak formulation of the formal adjoint.
- C03 — repaired: `norm_shift` carries the docstring "Sanity check inherited from the norm-preserving Schrödinger action", and the README lists norm preservation as a Check.
- N01 — repaired: formulas are Unicode in code spans; no TeX delimiter remains.
- N02 — repaired: the three roadmap links are relative paths to the READMEs, with the section in the text.
- N03 — partly repaired: namespace `TauCetiRoadmap.TimeFrequencyAnalysis`, a docstring on every declaration, the README names the Lean declarations, the process wording is gone; the module docstring is N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `stftValue_shift` vs §1.2 | `π(a,b)⁻¹π(x,ω)` by the product rule | `π(a,b)⁻¹ = e^{−2πi⟨a,b⟩}π(−a,−b)`; phase `e^{2πi⟨a,ω−b⟩}` on the window side, conjugated: `e^{−2πi⟨a,ω−b⟩}` | Lean = README = source display after (2.4) | none |
| `memLp_stftValue` | Tonelli on `|V_g f|²`; f = g = 0 | `∬|f(t)|²|g(t−x)|² dt dx = ‖f‖²‖g‖²`; zero function for g = 0 | true, all of L² | none |
| `integral_stftValue_mul` vs §1.3 | Plancherel in ω, then x; h = ig; g = 0 | `∫conj(k)f · ∫h·conj(g) = ⟨k,f⟩⟨g,h⟩`; `⟨g,ig⟩ = i‖g‖²` (the Check's `+i`); 0 = 0 | Lean = README; integrand integrable, no junk value | none |
| `exists_analysis_reconstruction` vs §1.4 | A = 0; h = ig; h ⊥ g | A = 0 fails the a.e. formula unless coefficients vanish; `⟨k,A_h^*A_g f⟩ = ⟨A_h k,A_g f⟩ = ⟨k,f⟩⟨g,h⟩`; `i‖g‖²f`; 0 | not vacuous; Lean = README | none |
| `weakSynthesisStatement` | adjoint identity | `⟨k,A_g^*F⟩ = ⟨A_g k,F⟩_K = ∫conj(V_g k)F`; integrable by Cauchy–Schwarz in K | holds | none |
| §1.1 product rule (C01) | apply both sides at t; scratch theorem | `e^{2πi⟨t,ω⟩}e^{2πi⟨t−x,η⟩}f(t−x−y)` = `e^{−2πi⟨x,η⟩}π(x+y,ω+η)f(t)`; elaborates | true, equals (2.2); statable | C01 |
| §1.1 Check on ℝ | x = 1, η = ¼; reversed | `e^{−πi/2} = −i`; reversed phase `e^0 = 1` | true | none |
| Worked example | (1, ¼) | `e^{πi/4}·2(1−i)/π = 2√2/π` | true | none |
| One-tactic probe | `simp` with the definitions unfolded on the four `sorry`'d theorems | none closes (unsolved goals or no progress) | not padding | none |

The rows for the untouched statements stand as in the previous review, of `3790cc8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary, Scope | MetaplecticAutomorphicForms §§0.15, 0.17 | yes, on main | yes: 0.15 the Schrödinger representation by translation and phase, 0.17 its unitary extension to L²; the Tau Ceti declarations of §1.1 realise them | not in a `*Needs:*` line; §1.1 needs the library declarations |
| Scope | OperatorAlgebraDynamics D1.CentralTwists | yes, on main | boundary only, not consumed | none |
| Scope | HilbertModules/HeisenbergImprimitivity §§2.2–2.4 | yes, on main | boundary only: 2.2 coefficients, 2.3 orthogonality and Poisson, 2.4 Euclidean phase space | none |

- Source locators checked against the text: 5 in Abreu–Gröchenig–Romero, arXiv v3: (2.1) at AbreuGrochenigRomero line 543, (2.2) line 557, (2.3)–(2.4) lines 560–563, the covariance display line 566, the formal adjoint of §2.3 lines 604–609; all support the README as cited.
- Library declarations: the pinned declarations named in the changed `*Needs:*` lines are those opened in the previous review; none was added.
- Cross-roadmap citations resolved: 3 (table above); the three relative links point at files present at this head.
- Dependency check: `depcheck: 33 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings and nothing else. `#check @name` on the eight declarations the change adds or moves: each type keeps all five instance binders and matches its README statement; the private `lift` keeps the two its type mentions.
- Automatic checks: all passed at this head.
- Pull request text: title and description agree with this head (four `sorry`'d theorems, the adapter proved, the Schrödinger representation attributed to MetaplecticAutomorphicForms); no file outside the folder changes.

Overlap check: read FractionalFourierTransform (the only roadmap in the three lists); the pointwise formula `M_ξ T_x` on ℝ is a helper there, the `L²(E)` shift and the STFT are owned here; nothing shared.

Source independence: changed passages only; 5 passages compared with 1 source (Abreu–Gröchenig–Romero §§2.1, 2.3), none shared beyond formulas; largest share Abreu–Gröchenig–Romero, 5 of 7 locators; no layer added, removed or reordered, so the arrangement was not compared again; Gröchenig 2001 could not be read.

Research link: §1.3 is the orthogonality relation of Gröchenig (2001, Theorem 3.2.1), which Abreu, Gröchenig and Romero (arXiv 2017, §2.1, (2.3)) use for finite Weyl–Heisenberg ensembles; the README's Summary names ambiguity functions, localization operators and Gabor analysis as consumers. Rests on the README's references and the arXiv text read.

## Not verifiable

- Gröchenig, *Foundations of Time-Frequency Analysis*, Theorem 3.2.1 and pp. 37–58: paywalled; the theorem number is confirmed only through its citation at (2.3) of Abreu–Gröchenig–Romero, and the statement by computation.
- The description's sentences that separate import examples instantiate the adapter on ℝ and ℝ², and that Lean reports module-system advisories: the examples are not in the pull request, and the elaboration here printed only the four `sorry` warnings.
- Ownership against open pull requests was checked only through the search of their READMEs and Lean files at their heads.

## Source issues

- **Misprint** in AbreuGrochenigRomero at equation (2.3), p. 14 of arXiv v3: the source says the inner product of two transforms is the product of the signal pairing and the window pairing, both unconjugated; it should be the signal pairing times the complex conjugate of the window pairing (window g₁ = i·g₂ gives −i, not +i); affects nothing.

## For the human reviewers

- Not tested: Gröchenig 2001 (Chapter 3, Theorem 3.2.1) is paywalled; wording and arrangement were not compared with it.
- Licence: the README's "Scope and ownership" names three outside formalisations (ATLAS blueprint, Ambiguity-Zeros, Schwartz_Gabor_Frames) as reference points; `Suggested.lean` was not compared with them.
- Scope: the pull-request description states that AI systems assisted with the library survey, drafting, revision and checks; the roadmap is one layer of four sections with two sources, one refereed textbook and one arXiv article.
