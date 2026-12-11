# Review of ModularCovariantDifferentialEquations (pull request #5350 at 660f85f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 70 changed lines since `58d726f`. The new §3.6 was read in full against Knopp–Mason (arXiv:0910.3976v1) at its locators and recomputed (weights, the weight semigroup, the determinant identity, two worked instances); its mathematics is correct and the source supports it as cited. Changes are needed for one reason: the frame-existence theorem of §3.6 is statable at the pins on the carriers `Suggested.lean` already uses, and the file neither states it nor says why not. There are two small corrections and two format notes, none blocking, and two points for the human reviewers.

## R01 (P2) — The frame-existence theorem of §3.6 is statable at the pins and `Suggested.lean` does not state it

§3.6 is the one existence theorem of the roadmap, the subject of this change, and it is already consumed by name (PrincipalPartsOfVectorValuedModularForms §1.2e, at its open head, takes "§3.6's compatible-weight weak frame G"). The acceptance file is unchanged, so nothing tests the finished roadmap against it, and its module docstring names only the bundled map of §1.3 as not statable.

It is statable in the file's own style (scalar component functions and a matrix representation, as in `wronskian_slash`). This elaborates against the pinned Mathlib with `sorry` as its only warning:

```lean
theorem exists_weak_frame {d : ℕ} (w : ℤ) (ρ : SL(2, ℤ) →* GL (Fin d) ℂ)
    (hT : ∃ (P : GL (Fin d) ℂ) (c : Fin d → ℂ), (∀ i, ‖c i‖ = 1) ∧
      (P * ρ ModularGroup.T * P⁻¹ : Matrix (Fin d) (Fin d) ℂ) = Matrix.diagonal c)
    (hneg : (ρ (-1) : Matrix (Fin d) (Fin d) ℂ) = ((-1 : ℂ) ^ w) • 1) :
    ∃ G : Fin d → Fin d → ℍ → ℂ,
      (∀ i j, MDifferentiable 𝓘(ℂ) 𝓘(ℂ, ℂ) (G i j)) ∧
      (∀ (γ : SL(2, ℤ)) i j, (G i j) ∣[w] γ =
        fun τ => ∑ l, (ρ γ : Matrix (Fin d) (Fin d) ℂ) i l * G l j τ) ∧
      (∀ i j, ∃ C : ℝ, (G i j) =O[atImInfty] fun τ => Real.exp (C * τ.im)) ∧
      (fun τ => Matrix.det (fun i j => G i j τ)) ≠ 0
```

The growth clause is the form in which the pinned Tau Ceti states weak holomorphy at the cusp (`TauCeti.IsWeakForm`, field `exists_isBigO_exp`, in `TauCeti/NumberTheory/ModularForms/WeakForm.lean`); for semisimple unit-circle `ρ(T)` it is equivalent to a finite principal part in any basis. The smallest change: add this declaration (or the author's own form of it) with a docstring under the Layer 3 statements, and give the "compatible-weight weak frame" row of the interface table its name. If the author holds that the faithful statement needs the bundled carrier of QSeriesPartitionsAndMockModularForms §8.1, the alternative is one sentence in the module docstring saying that §3.6 is not stated and which carrier it lacks.

## C01 — The opening summary does not mention the existence theorem the roadmap now contains

The summary still describes the roadmap as derivatives, cusp preservation, iterates, Wronskians and annihilators "starting from" a given form, so a reader of the overview does not learn that §3.6 now proves that full-rank forms and frames exist. One sentence would do, for example: "For the full modular group, semisimple `ρ(T)` with unit-circle eigenvalues and `ρ(-I)=(-1)^w I`, §3.6 gives d weakly holomorphic forms of weight w whose determinant is not identically zero."

## C02 — Untouched text: VectorValuedModularFunctions is called an open supplier (README §2.2 *Needs* line and the first row of the ownership table)

"VectorValuedModularFunctions §1.2 (open supplier)" and "§1.2 (open)" describe an earlier state: that roadmap is on `main`, with §1.2 "Central compatibility on the value span" as cited. The words "(open supplier)" and "(open)" can go, in a separate pull request; this change did not write them.

## N01 — §3.6 is typeset differently from the rest of the README

The new text writes `rho`, `Delta`, `E4`, `>=` and runs words into numbers ("sections2.1 and3.1", "Theorem3.11", "pages15–17"), and its two displayed formulas are bare paragraphs, where §§1.1–3.5 use ρ, Δ, E₄, ≥, "§2.1" and code spans. "RH target" in the dependency paragraph is an undefined abbreviation (Riemann–Hilbert; the target meant is PrincipalPartsOfVectorValuedModularForms §1.2a). The native inputs "scalar E4, E6 and nonvanishing Delta" have names at the pin that the *Needs* line could give: `E₄`, `E₆` (`Mathlib/NumberTheory/ModularForms/EisensteinSeries/Basic.lean`) and `discriminant_ne_zero` (`Mathlib/NumberTheory/ModularForms/Discriminant.lean`). Phrases such as "this source reading" and "the unread 2004 Poincare-series paper" narrate how the text was written; "the 2009 paper; Theorem 3.13 is not used" says the same timelessly.

## N02 — The page range in the new reference entry starts one page late

The entry gives "sections 3.1–3.4, Theorems 3.3, 3.10–3.11 (PDF pages 10–17)". §3.1 begins on p. 9 and §3.4 runs to p. 20; pp. 10–17 is the range of the three theorems only (3.3 on p. 10, 3.10 on p. 16, 3.11 on pp. 16–17). The printed page numbers agree with the PDF's, so "pp." would serve. A Check for §3.6 would also be cheap: for the trivial character, w=0 and F=E₄ (k=4, m=1), the construction gives `E₄³/Δ = j`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §3.6 input: Knopp–Mason Theorem 3.11 gives F in H(k,ρ), k large and compatible, with independent components | source p. 16–17 (KnoppMason2009 lines 829–855); semisimple case t=p | hypotheses there: `ρ(S²)=εI`, `|λ|=1` (§3.2, line 516), `(−1)^k=ε`; F=Δ^v ΣP, weight k+12v, component m leads with `q^(ν_m+μ_m)`, exponents distinct | supported; "may increase weight by a Delta power" is the proof's Δ^v |
| §3.6 weight semigroup: every even integer ≥ 4 is `4a+6b`, a,b ≥ 0 | n=2, 4, 6, 8, 10, 12, 14 | 2: none; 4=4; 6=6; 8=4·2; 10=4+6; 12=6·2; 14=4·2+6; then add 4 | true; the bound 4 (not 2) is needed |
| §3.6 parity: `K−(k+2j)` even | k≡w mod 2 from `ρ(−I)=(−1)^k I=(−1)^w I`, d>0 | K−k−2j = (w−k)+12m−2j, even | true; uses parity on the whole carrier, as stated |
| §3.6 column weight of `G_j=E₄^a E₆^b Δ^(−m) ∂_k^[j]F` | general j | `4a_j+6b_j−12m+k+2j = K−12m = w` | true |
| §3.6 determinant identity, weight and multiplier | general d; d=1; d=2 | weight `Σ_j(K−k−2j)−12md+d(k+d−1)=dK−12md=dw`; multiplier det ρ from W_F (§3.1); Δ^(−m) once per column gives Δ^(−md) | true |
| §3.6 instance, d=1 | trivial ρ, w=0, F=E₄, k=4, m=1 | K=12, K−k=8, a=2, b=0: G₀=E₄³/Δ=j, weight 0, not zero | agrees |
| §3.1 as used by §3.6, d=2 | ρ=1⊕1, F=(E₄³, Δ), k=12 | W=E₄³∂₁₂Δ−Δ∂₁₂(E₄³)=Δ·E₄²·E₆ (∂₁₂Δ=0, ∂₄E₄=−E₆/3); weight 26=2·(12+1); not identically zero | agrees with §3.1's weight `s(k+s−1)` |
| §3.6 cusp condition of the columns | F holomorphic at ∞, exponents `n+μ≥0` | §1.3 keeps the lower bound 0; E₄, E₆ holomorphic; Δ^(−m) shifts by −m: principal part of length ≤ m | finite principal part; Δ has no zero on ℍ (`discriminant_ne_zero`) |
| Frame statement in Lean (scratch) | the declaration of R01 | elaborates; only warning `sorry`; needs no hypothesis the README lacks; d=0 holds trivially (empty determinant 1) | statable at the pins |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.6 (boundary sentence, not a *Needs* item) | PrincipalPartsOfVectorValuedModularForms, "general realization/index and obstruction targets" | yes, at its open head: §§1.2a–1.2d, 2.1, 3.2 | yes; its §1.2e consumes this §3.6 and attributes the high-weight input to Knopp–Mason Theorem 3.11 | named as a boundary; no supplier edge; the *Needs* line of 3.6 cites only this roadmap's §§1.1–1.3, 2.1, 3.1 |

- Previous findings: the previous report had none, and its one small correction concerned the description of another pull request; nothing to carry.
- Record: the README at the merge base against the head: 70 insertions, 0 deletions; no layer, item or id removed or retitled; one heading added (§3.6); `Suggested.lean` and `metadata.toml` unchanged; nothing changed outside the folder.
- Source locators checked against the text: 6, all in KnoppMason2009 (§2.3 semisimplicity, line 380; §2.5 (17)–(18), lines 438–443; §3.2 unit-circle assumption, line 516; Theorem 3.3, line 526; Theorem 3.10, line 817; Theorem 3.11 and proof, lines 829–855). Transformation convention there, `ρ(γ)F = F|_kγ`, is the README's.
- Library declarations opened at the pin: `discriminant_ne_zero`, `serreDerivative_discriminant` (`Mathlib/NumberTheory/ModularForms/Discriminant.lean`); `E₄`, `E₆` (`Mathlib/NumberTheory/ModularForms/EisensteinSeries/Basic.lean`); `serreDerivative_E₄` (`Mathlib/NumberTheory/ModularForms/RamanujanFormula.lean`); `TauCeti.IsWeakForm` (`TauCeti/NumberTheory/ModularForms/WeakForm.lean`).
- Duplication: no roadmap on main or open states the Knopp–Mason existence theorem or a vector-valued Poincaré series; VectorValuedModularFunctions (main) says the general existence problem is owned elsewhere; ModularRepresentationCertificates and VectorValuedModularFunctions cite the same paper for §2.2 only.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ModularCovariantDifferentialEquations/Suggested.lean`: six `sorry` warnings, nothing else; no `set_option`, no sorried data. Automatic checks: all passed on this head.
- The pull request's text: title and 14 descriptive sentences read against the head; none contradicted (README only; §§3.1–3.5 untouched; Theorem 3.13 not used); the linked CI run reports this head, completed, success. It has no summary block.
- Downstream use: frame existence of §3.6, 6 clauses: full group and ρ → Mathlib `SL(2, ℤ) →* GL (Fin d) ℂ`; semisimple unit-circle ρ(T) → stated as a hypothesis; central parity → hypothesis; holomorphic covariant columns → §§1.2, 2.1; cusp growth → §1.3 and `TauCeti.IsWeakForm`'s growth clause; determinant not identically zero → §3.1 with Knopp–Mason Theorem 3.11.
- Overlap check: read VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms, ModularFormsPartII, ModularRepresentationCertificates; the compatible-weight frame is owned here and consumed by PrincipalPartsOfVectorValuedModularForms §1.2e; the Riemann–Hilbert and Levelt frames, the index and obstruction theorems are owned there; nothing owned twice. No open pull request changes this folder or drops an id it cites.
- Source independence: changed passages only; 6 passages compared with 1 source (KnoppMason2009), none shared beyond the forced phrase on independent component functions; largest share Gannon2013, 11 of 15 lines naming a source; no layer added, removed or reordered, so the contents were not compared again.
- Research link: §3.6 rests on the existence theorem of Knopp–Mason (2009), Theorem 3.11, and feeds the principal-part surjectivity step of the vector-valued theory in Gannon (2013); Layers 2–3 are the modular Wronskian of Gannon's Lemma 2.2. Rests on the two texts as read and on the README.

## Not verifiable

- The published version of Knopp–Mason: the README cites the arXiv v1 preprint only, and that is the version read; its numbering was not compared with a journal version.
- The description's closing sentence on who selected the scope and how the text was drafted: a credit, not checkable against the files.

## Source issues

- none

## For the human reviewers

- Sourcing: §3.6 cites only the preprint arXiv:0910.3976v1 for its existence input; the frame assembly (derivatives, E₄/E₆/Δ weight adjustment) is the roadmap's own argument with no published source (README §3.6 and References).
- Scope: §3.6 makes this roadmap the owner of the matrix-valued Poincaré series construction and its convergence proof (Knopp–Mason §§3.1–3.3), a substantial analytic target stated in one paragraph inside a roadmap about differential operators.
