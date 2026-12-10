# Review of TimeFrequencyAnalysis (pull request #5225 at 3790cc8)

**Verdict:** needs changes

**Summary.** The mathematics of the README is sound: every formula, sign convention and worked value in §§1.1–1.4 was recomputed and agrees, and the cited library declarations exist at the pins. One finding blocks: `Suggested.lean` states none of the roadmap's headline theorems; covariance, Moyal and reconstruction appear only as `Prop`-valued definitions over an arbitrary family of operators, although all three are statable now as `sorry`'d theorems. There are three small corrections (the supplier attribution of the Schrödinger code, the source locators, one statement that closes by `simp`) and three format notes; the open questions for a human are the unread main source and the named prior formalisations.

## R01 (P2) — `Suggested.lean` states no headline theorem: covariance, Moyal and reconstruction are only `Prop`-valued definitions over an arbitrary operator family

The file is the roadmap's acceptance test, and as it stands it tests nothing beyond the shift adapter: it contains no `sorry`, so no statement of §§1.2–1.4 is asserted. `covarianceStatement` is a closed proposition that is defined but never claimed. `crossMoyalStatement A`, `weakSynthesisStatement A` and `mixedReconstructionStatement A` (lines 101–111) take an arbitrary `A : Signal E → Signal E →L[ℂ] PhaseSignal E`, and nothing ties `A` to `stftValue`: `crossMoyalStatement` does not assume `aeAnalysisStatement A`, so it is false for `A = 0` and true for the intended map, and an implementer cannot tell from the file which theorem is to be proved. The module docstring calls these "predicates" whose proofs are future work and names no headline as not statable.

All three headlines are statable at the pins with the definitions the file already has. Elaborated against this head (only `sorry` warnings):

```lean
theorem stftValue_shift (g f : Signal E) (a b x ω : E) :
    stftValue g (shift (a, b) f) (x, ω) =
      Complex.exp (-↑(2 * Real.pi * inner ℝ a (ω - b)) * Complex.I) *
        stftValue g f (x - a, ω - b) := sorry
theorem memLp_stftValue (g f : Signal E) : MemLp (stftValue g f) 2 (phaseVolume E) := sorry
theorem integral_stftValue_mul (g f h k : Signal E) :
    ∫ z, star (stftValue h k z) * stftValue g f z ∂phaseVolume E =
      inner ℂ k f * inner ℂ g h := sorry
theorem exists_analysis_reconstruction :
    ∃ A : Signal E → Signal E →L[ℂ] PhaseSignal E,
      aeAnalysisStatement A ∧ mixedReconstructionStatement A := sorry
```

The smallest change: replace `covarianceStatement` by the first theorem, state square integrability and the Moyal identity on `stftValue` directly (the second and third), and state reconstruction with `A` bound existentially together with its almost-everywhere formula (the fourth; `aeAnalysisStatement` and `mixedReconstructionStatement` can stay as the definitions it needs, the other two `…Statement` definitions then have no use). Adjust the module docstring to say that these are the headline theorems.

## C01 — The Schrödinger code consumed in §1.1 realises MetaplecticAutomorphicForms Layer 0, not OperatorAlgebraDynamics

The Summary says "Operator Algebra Dynamics supplies the general shift action through Tau Ceti’s existing polarized Schrödinger representation". OperatorAlgebraDynamics D1.CentralTwists does state the Schrödinger family on `L²(M)` for a locally compact abelian `M`, but its README, its Lean file and its status pages name no `schroedinger` declaration. `LinearMap.polarizedSchroedingerLp` and its norm and continuity theorems (`TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Lp.lean` and `Continuous.lean`) are the realisation of MetaplecticAutomorphicForms §0.15 (Schrödinger representation) and §0.17 (Hilbert Schrödinger model), as that roadmap's progress page records. A reader who follows the Summary looks for the supplier in the wrong roadmap, and the scope section names no owner for the code actually imported.

Say in the Summary and in "Scope and ownership" that the imported representation is the one of MetaplecticAutomorphicForms §§0.15 and 0.17 as realised in Tau Ceti, and keep OperatorAlgebraDynamics D1.CentralTwists as the owner of the general locally compact abelian family, which this roadmap does not use.

## C02 — The targets carry no locators, and the open reference is cited for more than its §2.1 contains

§§1.1–1.4 give no locator at any claim; the only locators are in the reference list. There, Abreu–Gröchenig–Romero §2.1 is cited "for the coefficient, covariance, and weak synthesis, especially equations (2.2)–(2.4)". In the arXiv v3 text, (2.1) is the coefficient, (2.2) the product rule of §1.1, (2.3) the orthogonality relation of §1.3 and (2.4) the isometry; the covariance formula is the unnumbered display after (2.4); the adjoint is not in §2.1 but in §2.3, and only as a formal vector-valued integral. Put the locator at each claim: §1.1 product rule (2.2); §1.2 coefficient (2.1) and the display after (2.4); §1.3 (2.3)–(2.4) and Gröchenig Theorem 3.2.1; §1.4 §2.3 (the adjoint), noting that the roadmap states it weakly.

## C03 — `norm_shift` closes by `simp`, so as a target it asks an implementer for nothing

`example (z : E × E) (f : Signal E) : ‖shift z f‖ = ‖f‖ := by simp [shift]` elaborates: the statement is the library's `LinearMap.norm_polarizedSchroedingerLp_apply` after unfolding. If it is kept as a sanity check on the definition of `shift`, mark it as one in a docstring; `coeFn_shift` is the statement that actually pins the convention. (`norm_positiveChar`, `continuous_positiveChar` and `aestronglyMeasurable_modulation` are arguments of `shift` and are not affected.)

## N01 — Mathematics is written with `$…$` and TeX macros throughout the README

Every formula (lines 3–63) uses `$…$`, `$$…$$`, `\mathrm`, `\mathbb`, `\langle`; the house style is Unicode with code spans, for example `V_g f(z) = ⟨π(z)g, f⟩_H`.

## N02 — Two links into the roadmap repository are pinned to a commit and to line ranges

The links to OperatorAlgebraDynamics D1.CentralTwists and to HeisenbergImprimitivity §§2.2–2.4 (line 67) point at a fixed commit with `#L…` ranges, which drift from main; the roadmap name and section, already in the link text, suffice.

## N03 — Form of `Suggested.lean` and wording

The namespace is `TimeFrequencyAnalysisSuggested` rather than `TauCetiRoadmap.TimeFrequencyAnalysis`; no declaration has a docstring; the README names none of the Lean declarations (`shift`, `stftValue`, …), so prose and formal statements cannot be matched by name. In the README, "code that already exists", "the existing …" and "A later ambiguity-function file should be able to import" are process wording; the last sentence of the Check of §1.1 ("Import the adapter on ℝ and on Euclidean ℝ²") is an instruction, not a Check.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 product rule | apply both sides to f at t | `e^{2πitω}e^{2πi(t−x)η}f(t−x−y)` = `e^{−2πixη}·π(x+y,ω+η)f(t)` | holds; equals AGR (2.2) | none |
| §1.1 Check on ℝ | x=1, η=1/4; reversed order | `e^{−πi/2} = −i`; reversed phase `e^0 = 1` | holds | none |
| §1.1 formula vs Lean `coeFn_shift` | lift `(0,−x,ω)` | `exp(2πi⟪t,ω⟫)·f(t−x)`, proved in file | agrees with Conventions | none |
| §1.1 strong continuity | library lemma at `B = innerₗ E`, `p = 2` | `continuous_polarizedSchroedingerLp_apply` elaborates with `continuous_positiveChar`, `innerSL` | supported | none |
| §1.2 definition, wrong models | g ↦ ig; indicator pair at (1,1/4) | factor `conj(i) = −i`; `∫₀¹e^{−πit/2}dt = 2(1−i)/π`; reversed translation 0; reversed sign `2(1+i)/π` | Check true, separates | none |
| §1.2 covariance | `π(a,b)⁻¹π(x,ω)` via product rule | `π(a,b)⁻¹ = e^{−2πiab}π(−a,−b)`; phase `e^{2πia(ω−b)}`, conjugated: `e^{−2πia(ω−b)}` | holds; equals AGR display after (2.4) | none |
| §1.2 slice integrability | f, g ∈ L², fixed x | Cauchy–Schwarz: `‖f·conj(T_x g)‖₁ ≤ ‖f‖₂‖g‖₂` | every shift, true | none |
| §1.3 Moyal identity | Plancherel in ω, then x | `∫conj(k)f dt · ∫h·conj(g) = ⟨k,f⟩⟨g,h⟩` | holds | none |
| §1.3 Check h = ig | both sides | `A_{ig} = −iA_g` gives `conj(−i) = i`; `⟨g,ig⟩ = i‖g‖²` | consistent | none |
| §1.3 Check `t^{−1/3}1_{(0,1)}` | shift 0 | `∫t^{−2/3} = 3` (in L², product in L¹); `∫t^{−4/3} = ∞` | true | none |
| §1.3 a.e.-shift L² | Tonelli | `∬|f(t)|²|g(t−x)|² = ‖f‖²‖g‖²` | finite, so a.e. x | none |
| §1.4 weak synthesis, composition | adjoint identity; h = ig; h ⊥ g | `⟨k,A_g^*F⟩ = ∫conj(V_g k)F`; `A_h^*A_g = ⟨g,h⟩`; `+i‖g‖²`; `⟨ig,g⟩ = −i‖g‖²`; 0 | holds | none |
| Worked example | (1,1/4) | `e^{πi/4}·2(1−i)/π = 2√2/π` | true | none |
| Lean `crossMoyalStatement A` | A = 0, g = h, f = k ≠ 0 | left 0, right `‖f‖²‖g‖²` | predicate, not a theorem | R01 |
| Lean statable headlines | four scratch theorems | elaborate, `sorry` the only warning | statable | R01 |
| Lean `norm_shift` | `simp [shift]` | closes | padding | C03 |
| Carrier on ℝ and ℝ² | `Signal ℝ = Lp ℂ 2 volume`, same for `EuclideanSpace ℝ (Fin 2)` | both by `rfl` | native carrier | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary, Scope | OperatorAlgebraDynamics D1.CentralTwists | yes, on main | states the Schrödinger family on `L²(M)`; not the Tau Ceti declarations of §1.1 | C01 |
| Summary, Scope | HilbertModules/HeisenbergImprimitivity §§2.2–2.4 | yes, on main | yes: coefficient closure 2.2, orthogonality and Poisson 2.3, Euclidean lattice identity 2.4, all for Schwartz–Bruhat vectors | boundary only, not consumed |

- Source locators checked against the text: 4 in Abreu–Gröchenig–Romero (arXiv:1704.03042v3: (2.1), (2.2), (2.3)–(2.4), the covariance display; AbreuGrochenigRomero lines 541–568) and the adjoint at lines 604–609; Gröchenig not readable.
- Library declarations opened at the pin: 14 (`polarizedSchroedingerLp`, `coeFn_…`, `norm_…_apply` in `Schroedinger/Lp.lean`; `continuous_polarizedSchroedingerLp_apply` in `Schroedinger/Continuous.lean`; `memLp_fourier_two`, `eLpNorm_fourier_two_eq`, `integral_inner_fourier_fourier` in `Analysis/Fourier/LpSpace.lean`; `trivialMulDistribMulAction`; Mathlib `L2.inner_def`, `L2.integrable_inner`, `Real.fourier_eq`, `MemLp.coeFn_toLp`, `ContinuousLinearMap.adjoint_inner_right`, `Real.fourierChar`).
- Cross-roadmap citations resolved: 2 (table above); MetaplecticAutomorphicForms §§0.15, 0.17 and FractionalFourierTransform §3.2 read for ownership.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with no warning (it has no `sorry`); `#check @name` run for the nine declarations of the second section: every type keeps its five instance binders; `lift` is private and keeps only the two its type mentions, correctly.
- Automatic checks: the build passes; the two failures (TeX delimiters, commit-pinned links) are real and are N01 and N02.
- Headline theorems (from the README): shift product rule (§1.1), covariance (§1.2), mixed-window Moyal with the norm identity (§1.3), reconstruction `A_h^*A_g = ⟨g,h⟩` (§1.4).
- Downstream use: Moyal identity, 6 clauses: E with volume → Mathlib; `L²(E)` → Mathlib `Lp`; `π(z)` → §1.1 `shift`; `V_g f` → §1.2 `stftValue`; square integrability on `E×E` → §1.3; the identity → §1.3. Downstream use: reconstruction, 4 clauses: `A_g` → §1.3; adjoint → Mathlib `ContinuousLinearMap.adjoint`; `⟨g,h⟩` → Mathlib inner product; identity → §1.4. No extra hypothesis was needed in the scratch statements.

Overlap check: read CertifiedPermutationComputation, FrobeniusGeometry, FractionalFourierTransform (no closer roadmap on main listed); with FractionalFourierTransform the pointwise formula `M_ξT_x` on ℝ is shared as a helper definition there, the `L²(E)` operator and the STFT are owned here; Schwartz–Bruhat orthogonality on a locally compact abelian group is owned by HeisenbergImprimitivity §2.3, the all-`L²` Euclidean identity here; nothing has two owners.

Source independence: 6 passages compared with 1 source (Abreu–Gröchenig–Romero §§2.1, 2.3), none shared beyond formulas; largest share Gröchenig 2001, 3 of 5 locators; its text and table of contents could not be read, so contents were compared only with Abreu–Gröchenig–Romero §2: independent (the order shifts → coefficient → Moyal → adjoint is forced by the `*Needs:*` lines §1.1 → §1.2 → §1.3 → §1.4).

Research link: §1.3 is the orthogonality relation of Gröchenig (2001, Theorem 3.2.1), which Abreu, Gröchenig and Romero (arXiv 2017, §2.1, (2.3)) use for finite Weyl–Heisenberg ensembles; the README's Summary names ambiguity functions, localization operators and Gabor analysis as consumers. Rests on the README's references and the arXiv text read.

## Not verifiable

- Gröchenig, *Foundations of Time-Frequency Analysis*, Chapter 3, pp. 37–58 and Theorem 3.2.1: the DOI resolves only to a paywalled page; the statements were checked by computation and against Abreu–Gröchenig–Romero instead.
- The description's sentence that separate importing examples checked the adapter on ℝ and ℝ²: those files are not in the pull request; the carriers were checked here by `rfl` only.
- Ownership against open pull requests was checked only through the search of their READMEs and Lean files at their heads.

## Source issues

- **Misprint** in AbreuGrochenigRomero at equation (2.3), p. 14 of arXiv v3: the source says the inner product of two transforms is the product of the signal pairing and the window pairing, both unconjugated; it should be the signal pairing times the complex conjugate of the window pairing (window g₁ = i·g₂ gives −i, not +i); affects nothing.

## For the human reviewers

- Not tested: Gröchenig 2001 has the largest share of the locators (3 of 5) and is paywalled; wording and arrangement were not compared with it.
- Licence: `README.md` line 69 names three outside formalisations (ATLAS blueprint, Ambiguity-Zeros, Schwartz_Gabor_Frames) as reference points; `Suggested.lean` was not compared with them.
- Scope: the pull-request description states that an AI system assisted with the library survey, drafting and checks; the roadmap is one layer of four sections with two sources, one refereed textbook and one arXiv article.
