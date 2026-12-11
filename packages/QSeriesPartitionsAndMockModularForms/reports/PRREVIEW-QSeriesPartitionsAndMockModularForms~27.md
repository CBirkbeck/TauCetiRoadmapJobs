# Review of QSeriesPartitionsAndMockModularForms (pull request #4856 at e022175)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `d2ef351`. The change replaces the declaration `gap:classical-metaplectic-model`, in the *Needs:* lines of §§5.2, 6.1, 6.3 and 8.1, the Dependencies of Layers 5, 6 and 8, the scope paragraph and the supplier contract, by citations of MetaplecticAutomorphicForms §2.8a; that section exists at this head and states each thing the four sections use (the pair model with its product, the integral preimage, the lifts of S and T, the principal-root cocycle, the positive-T Weil convention), and the cocycle and multiplier laws were recomputed numerically. No finding; two small corrections (one on the description, one on untouched text) and no format note, none blocking. Nothing is left for a human to decide.

## C01 — The description says this pull request updates the two pin lines of this README, which `main` now already has

The description reads: "In QSeriesPartitionsAndMockModularForms, besides the citations of MetaplecticAutomorphicForms §2.8a in place of `gap:classical-metaplectic-model`, the pin lines of the Mathlib and Tau Ceti supplier contracts are updated to the commits the repository pins". At this head the two lines ("Mathlib pin: `9a422c5b…`" under From Mathlib, "Tau Ceti pin: `f98bd9c3…`" under From Tau Ceti) are word for word those of `main`: against `main` the folder differs only in the ten lines that cite §2.8a. A reader who looks for the pin change in the diff finds none. The sentence would be right as: "In QSeriesPartitionsAndMockModularForms the only change is the citations of MetaplecticAutomorphicForms §2.8a in place of `gap:classical-metaplectic-model`." For the same reason the conflict note that lists this README among four "also edited by #4811" can drop it: that revision is on `main` and is merged into this head.

## C02 — Untouched text: README.md, "From TauCetiRoadmap.PDE" (and the *Needs:* line of §8.3, the Layer 8 Dependencies): one supplier gap inherited from `main` remains declared

The README still declares `gap:analytic-elliptic-regularity` with the contract "What PDE must provide", and the scope paragraph (whose count this change lowers from two to one) assigns it to "Part II of its owner", a roadmap that is neither on `main` nor an open pull request. This pull request did not write it and it does not block. The repair offered is the one this change applies to the metaplectic contract: state interior real-analyticity of solutions of linear elliptic operators with real-analytic coefficients in PDE as a new section at the end of its Layer 5 (after §5.7), and cite it; the README's own contract paragraph already gives the statement and its hypotheses.

## Deferred findings

- D01 — resolved: the revision of this README now on `main` and merged into this head removed the extraction line numbers; no locator of README or Lean file carries one.

## Previous findings

- none: the previous report (of `cb1d41f`) had no finding. Its C01 (the description did not mention the two pin lines) is overtaken: the description gained the sentence, and `main` then gained the same pin lines, which is C01 above.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.2 | MetaplecticAutomorphicForms §2.8a | yes, heading "2.8a Classical square-root model of the real rank-one cover" at this head | yes | uses the pair product `(g₁g₂,(φ₁∘g₂)φ₂)`, `Mp₂(ℤ)` as preimage of `SL₂(ℤ)` and the principal-root cocycle σ∈{±1}, all stated there |
| §5.2 | ModularForms §0.2 | yes, "0.2 The eta transformation and eta quotients" (`main`) | yes | unchanged item of the changed line |
| §6.1 | MetaplecticAutomorphicForms §2.8a | yes | yes | the S̃, T̃ lifts and `ω_ψ(S̃)=e^{−πi/4}F_S` fix the roots in the S and T laws of g |
| §6.1 | ThetaSeries Layer 1 | yes, "Layer 1: Poisson summation for a lattice" (`main`) | yes | unchanged item |
| §6.3 | MetaplecticAutomorphicForms §2.8a | yes | yes | the vector law "on the whole metaplectic group" is on `Mp₂(ℤ)` of §2.8a with its generators S̃, T̃ |
| §8.1 | MetaplecticAutomorphicForms §2.8a | yes | yes | `A_k(Γ,ρ)` for Γ of finite index in `Mp₂(ℤ)`, automorphy factor `φγ(τ)^(2k)`; pairs and product as in §2.8a |
| §8.1 | MetaplecticAutomorphicForms §§4.7, 7.1, 7.49 | yes: "4.7 Finite Weil representation", "7.1 Theta multiplier", "7.49 Adelic and classical half-weight comparison" | yes | unchanged items of the changed line |

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / other side | Result |
|---|---|---|---|---|
| §5.2 ν_eta at generators (changed *Needs:*) | T, S, −I, [[1,0],[1,1]] at τ=0.3+0.8i and −1.7+0.4i | exp(πi/12), exp(−πi/4), −i, exp(−πi/12) | η(γτ)/(√(cτ+d)η(τ)), 600 factors: 0.965926+0.258819i, 0.707107−0.707107i, −i, 0.965926−0.258819i at both τ | holds, τ-independent |
| §5.2 cocycle law with root ratio; §2.8a cocycle σ | pairs (S,S), (−I,−I), (T,S), (S,T), (U,S), (G,S), (S,G), (−I,S), G=[[3,1],[5,2]], two τ | ratio ±1, independent of τ; (−I,−I) gives −1 | σ = 1, −1, 1, 1, 1, 1, 1, −1 at both τ; law residual ≤ 2·10⁻¹⁵ | holds; agrees with §2.8a Checks σ(S,S)=1, σ(−1,−1)=−1 |
| §5.2 lifted character on `Mp₂(ℤ)` | product law of §2.8a | χ(γ,φ)=η(γτ)/(φ(τ)η(τ)) is a character | χ of the product = η(γ₁γ₂τ)/(φ₁(γ₂τ)φ₂(τ)η(τ)) = χ(γ₁,φ₁)|_{γ₂τ}·χ(γ₂,φ₂); −φ flips sign | holds; at (−I,i)²=(1,−1): χ=(−i)²=−1, the value of χ(1,−1) |
| §2.8a Gaussian law at S̃ (used by §§5.2, 6.1) | τ=0.3+0.8i, y=0.7 | ∫e(τx²/2)e(−xy)dx=(−iτ)^(−1/2)e(−y²/(2τ))=e^{πi/4}τ^(−1/2)e(−y²/(2τ)) | quadrature 0.1800090−0.0876740i; both closed forms 0.1800090−0.0876740i | holds; so ω_ψ(S̃)G_τ=τ^(−1/2)G_{−1/τ} |
| §2.8a Check θ(−1/τ)=e^{−πi/4}√τ·θ(τ) | τ=0.3+0.8i | right side 1.0176566−0.0614599i | θ(−1/τ)=1.0176566−0.0614599i | holds |
| §6.1 laws of g (changed *Needs:*) | a=1/6, b=0.3, τ=0.3+0.8i | S law: i·e(ab)(−iτ)^(3/2)g(b,−a;τ)=0.2149627+0.0938569i; T law: 0.1015944−0.0360653i | g(a,b;−1/τ)=0.2149627+0.0938569i; g(a,b;τ+1)=0.1015944−0.0360653i; b+1 and (−a,−b) laws also equal | holds |
| §8.1 definition (sampled target; changed *Needs:*) | BruinierFunke2003 §3, printed p. 8; k=0 constant; odd k, −I | F(γτ)=φγ(τ)^(2k)ρ(γ)F(τ); cusp slash φδ^(−2k)F(δτ), growth O(exp(Cy)) | source: same automorphy with φ(τ)^(2k), same cusp function and O(e^{Cv}); (−I,i): φ^(2k)=i^(2k)=−1 for odd k, so constants fail | supported; source's k≠1 concerns its harmonic spaces, not this carrier |
| §6.3 scalar factor uses ν_eta⁻³√(cτ+dγ) | weight 1/2 consistency | μHat has weight 1/2: one root factor | Zwegers2002 Theorem 1.11(2) (line 741): factor v(γ)⁻³(cτ+d)^(1/2), v(γ)=η(γτ)/((cτ+d)^(1/2)η(τ)); at S: e^{3πi/4}√τ | agrees |

- Source locators checked against the text: 3 (BruinierFunke2003 §3, printed pp. 8–10, line 361 ff. and (3.1), (3.3) at lines 376, 448; Zagier2009 §5, line 621; Zwegers2002 Theorem 1.11, Proposition 1.15, Theorem 1.16, Proposition 4.2 at lines 734, 824, 835, 3542). Of the seeded sample only §8.1 lies in changed text.
- Library declarations opened at the pin: `ModularForm.eta_ne_zero` (`Mathlib/NumberTheory/ModularForms/DedekindEta.lean`), `ModularForm.eta_comp_eq_csqrt_I_inv`, `ModularForm.discriminant_T_invariant` (`Mathlib/NumberTheory/ModularForms/Discriminant.lean`).
- Cross-roadmap citations resolved: 7 (the table above); §2.8a's own needs (0.15, 1.3, 2.4b, 2.4c of its roadmap; AnalyticNumberTheoryPartII §5.3g) exist at this head.
- Record: 11 layers at the merge base, 11 at the head; no heading, item or Lean declaration removed, added or restated; `Suggested.lean`, `metadata.toml`, `PROGRESS.md`, `STATUS.md` equal `main`. Outside the folder the pull request changes only the roadmap folders it names as its own.
- Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. MetaplecticAutomorphicForms is on `main`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QSeriesPartitionsAndMockModularForms/Suggested.lean`: 19 `sorry` warnings, no error, nothing else. The worker's automatic checks all passed. No signature changed, so the `#check` comparison and the one-tactic probe stand as in the earlier full review.
- Overlap check: read HalfIntegralWeightModularForms, HabiroNahmSeries, PartitionFunctionAsymptotics; nothing shared (HalfIntegralWeightModularForms works on subgroups of Γ₀(4) with the theta multiplier and does not state the pair model; the pair model has one owner, MetaplecticAutomorphicForms §2.8a). The one other open pull request touching this folder merges cleanly with this head.
- Downstream use: not rerun (a review of the change; no statement changed). The clause "the square-root cover `Mp₂(ℤ)` with its S, T lifts", which §§5.2 and 8.1 had no provider for on `main`, now has one: MetaplecticAutomorphicForms §2.8a.

Source independence: changed passages only; 5 passages compared (the four *Needs:* lines and the §2.8a contract sentence) with 2 sources (BruinierFunke2003 §3, Zwegers2002 §1.3), none shared; largest share Zwegers2002, 26 of the parenthesised locators; arrangement not compared, as no layer is added, removed or reordered.

Research link: Layers 5–6 and 10–11 state Zwegers' completion of Appell–Lerch sums (Zwegers 2002, Theorem 1.11) and its use by Bringmann–Ono (2006) for rank generating functions as harmonic Maass forms; Layer 8 is the Bruinier–Funke (2003) theory of weak Maass forms; Layer 4 the Watson (1938) and Atkin (1967) congruences. Rests on the README summary and the two sources read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
