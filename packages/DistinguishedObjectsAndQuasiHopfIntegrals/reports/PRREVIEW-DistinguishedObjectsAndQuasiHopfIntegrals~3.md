# Review of DistinguishedObjectsAndQuasiHopfIntegrals (pull request #6418 at 0ea6730)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired. The folder now has a `Suggested.lean` that elaborates with `sorry` as its only warning, and the step "a projective tensor unit forces semisimplicity" is stated in §0.1 and cited from §§2.3, 4.1 and 4.2. The new Taft Check, the Nakayama comparison of §1.1 and the new source locators were recomputed or read at their locators and hold. Four small corrections and two format notes remain, none blocking; one point is left for a human.

## C01 — The Lean trace criterion states only the semisimple half of the §4.2 statement, and cosemisimplicity is statable at the pins

§4.2 says that `Tr(S²)≠0` implies semisimplicity and cosemisimplicity, and the docstring of `isSemisimpleRing_of_trace_antipode_sq_ne_zero` cites EGNO Corollary 7.18.10, which has both conclusions; the Lean conclusion is `IsSemisimpleRing H` alone, so the acceptance test does not test the second half and a reader of the docstring is not told. Mathlib's convolution ring on the dual (`Mathlib/RingTheory/Coalgebra/Convolution.lean`, instance `convRing`) makes the full statement writable: the following elaborates at the pins with `sorry` as the only warning, after adding `import Mathlib.RingTheory.Coalgebra.Convolution`.

```lean
theorem probe {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H] [FiniteDimensional k H]
    (h : LinearMap.trace k H
      ((HopfAlgebra.antipode k : H →ₗ[k] H) ∘ₗ HopfAlgebra.antipode k) ≠ 0) :
    IsSemisimpleRing H ∧ IsSemisimpleRing (WithConv (H →ₗ[k] k)) := by
  sorry
```

Either state the conjunction, or say in the docstring that only the semisimple half is stated.

## C02 — The `*Needs:*` line of §4.1 attributes projective multiplicities to Mathlib, which has none

"Mathlib finite-dimensional traces and projective multiplicities" (line 118) sends an implementer to Mathlib for the integers `[P_i:S_j]`; Mathlib at the pin has no multiplicity of a simple object in an object of an abelian category, and the module docstring of `Suggested.lean` itself lists the projective-multiplicity interface as missing. The owner is FiniteTensorAndExactModuleCategories §0.5, which supplies the simple-class basis with Jordan–Hölder multiplicities. The line would be right as "§0.1; FiniteTensorAndExactModuleCategories §0.2 for tensoring projectives and §0.5 for Jordan–Hölder multiplicities; Tau Ceti `doubleDualTrace`; Mathlib `LinearMap.trace`".

## C03 — The supplier contracts place the left-integral identity at EGNO Proposition 7.18.14; it is Proposition 7.18.12

"the left-integral and dual-coproduct versions of EGNO Proposition 7.18.14 remain targets here" (line 137): Proposition 7.18.14 is only the coproduct formula `Δ(I)=Σ S²(b_i)⊗a_i` for a left integral when `H*` is unimodular; the twisted identity `λ(yS²(x))=α(x₂)λ(x₁y)` for a left integral is Proposition 7.18.12. Write "the left-integral identity of EGNO Proposition 7.18.12 and the dual coproduct formula of Proposition 7.18.14".

## C04 — The description names a revision head that is not on the branch

"Revision head: 8990049142e8d2e07abf64bc1409a2634e3f4a84" is not an ancestor of this head (`0ea6730`), and the sentence after it ("remains awaiting-author until the pending signature validation …") describes an earlier state. Replace the head, or drop the two sentences. The rest of the description agrees with this folder at this head: five new `Suggested.lean` modules, 59 numbered sections in the five new roadmaps (11 + 13 + 11 + 14 + 10), the projective-unit step explicit.

## N01 — Library names without namespace or file
`leftIntegral`, `finrank_leftIntegral` and `antipode_bijective` in the supplier contracts are `TauCeti.leftIntegral`, `TauCeti.finrank_leftIntegral` and `TauCeti.antipode_bijective` of `TauCeti/Algebra/HopfAlgebra/Frobenius.lean` (the pin has six other declarations called `antipode_bijective`); "Integral.Modular" in §4.2 is a file, `TauCeti/Algebra/HopfAlgebra/Integral/Modular.lean`. "Rigid tensor adjunctions" in §1.1 still names no declaration or section.

## N02 — The two Lean names do not appear in the README
§2.3 and §4.2 could name `isSemisimpleRing_iff_counit_ne_zero` and `isSemisimpleRing_of_trace_antipode_sq_ne_zero`, so that the prose statement and the formal one can be matched. In §4.2 the sentence "Give the projective-unit argument" now repeats the clause before it.

## Previous findings

- R01 — repaired: `Suggested.lean` states `isSemisimpleRing_iff_counit_ne_zero` and `isSemisimpleRing_of_trace_antipode_sq_ne_zero`, names the quasi-Hopf and categorical headlines as lacking carriers; elaborates, `sorry` the only warning.
- R02 — repaired: §0.1 "Prove the projective-unit criterion: if 𝟙 is projective, then X≅𝟙⊗X is projective for every X, and the finite category is semisimple"; §§2.3, 4.1, 4.2 list §0.1 in `*Needs:*`.

The small corrections and notes of the previous review: C01 (locators of §3.3), C02 (Tau Ceti integral declarations), C03 (Nakayama formula), C04 (Taft Check), C05 (trace criterion moved to §4.2), C06 (`*Needs:*` of §4.1) and N02 are repaired; N01 is repaired except for "rigid tensor adjunctions" (N01 above); N03 is repaired (two references removed, Etingof–Nikshych–Ostrik cited with locators). The question on multitensor unimodularity is answered in §3.3: blockwise, on each `C_ii`, under `ρ_i≅𝟙_i`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 projective-unit criterion | `Rep k[C_2]` char 2; `Vec`; `Vec⊕Vec` | char 2: `P(𝟙)=k[C_2]` of length 2, `𝟙` not projective, not semisimple. `Vec`, `Vec⊕Vec`: `𝟙` projective, semisimple | true; EGNO Cor. 4.2.13 read | none |
| 1.1 `ν≅ρ⊗L²(−)≅R²(−)⊗ρ` | derived from the socle formula; Taft of dimension 9 | `soc(P_j)=S_i` gives `S_j=ρ⊗L²(S_i)=R²(S_i)⊗ρ`, so `ν(P_i)=ρ⊗L²(P_i)`. Taft: `ν(P_j)=P_(j+1)=χ_1⊗P_j` | true | none |
| 1.2 Check (Taft, `gx=q xg`) | `gΛ`, `xΛ`, `Λg`; `P_j=He_j` | `gΛ=Λ`; `xΛ=(1+q⁻¹g+q⁻²g²)x³=0`; `x²g=q gx²` so `Λg=qΛ`. `P_j`: `χ_j,χ_(j+1),χ_(j+2)`; socle `χ_(j−1)`; `soc(P_0)=L(ρ)` gives `ρ=χ_1` | true; agrees with EGNO Prop. 6.5.5 | none |
| 3.2 one `N` with `(L²)^N≅(R²)^N` | general; Taft of dimension 9 | `L⁴≅D⊗−⊗D⁻¹`; `D^N≅𝟙` gives `L^(4N)≅id`, so `L^(2N)≅R^(2N)` monoidally. Taft: `D=χ_(−1)`, order 3, `N=3` works | true; EGNO Cor. 7.19.2 | none |
| 3.3 blockwise multitensor statement | `Vec⊕Vec`; 2×2 matrices over `Vec` | `C_11=C_22=Vec`, tensor categories with unit `𝟙_i`, `ρ_i=𝟙_i`; canonical algebra of each block `𝟙`, Frobenius | well posed | none |
| `isSemisimpleRing_iff_counit_ne_zero` | `k[C_2]` char 2 and char 0; Sweedler `H₄` | char 2: `Λ=1+g`, `ε(Λ)=0`, not semisimple. Char 0: `ε(Λ)=2`, semisimple. `H₄`: `Λ=(1+g)x`, `ε(Λ)=0`, not semisimple | true over any field | none |
| `isSemisimpleRing_of_trace_antipode_sq_ne_zero` and §4.2 | `H₄`; `k[C_2]` char 0, char 2; `k^(C_2)` char 2 | `H₄`: `S²=diag(1,1,−1,−1)`, trace 0, no conclusion. Char 0: trace 2, semisimple, dual semisimple. `k^(C_2)` char 2: trace 0, semisimple, not cosemisimple: consistent | true; half stated | C01 |

The rows of the previous review for the untouched statements stand as in the previous review, of `44006b4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FiniteTensorAndExactModuleCategories §§0.1–0.3 | yes | yes | §0.2: a projective tensored with any object is projective |
| 0.1 | ArtinAlgebras §2.3 | yes | yes | Artin algebras; envelopes |
| 1.1 | FiniteTensorAndExactModuleCategories §0.2 | yes | yes | exact tensoring; projective ⊗ any object is projective; duality on projectives/injectives |
| 1.2 | FiniteTensorAndExactModuleCategories §0.4 | yes | yes | finite Deligne product: simples `S_i ⊠ T_j`, projective covers `P_i ⊠ Q_j` |
| 1.2 | PivotalSpherical §6.6 | yes | yes | fusion unimodularity: right-module isomorphism `A ≅ Aᘁ`, a `kˣ`-torsor |
| 2.1 | QuasiHopfAlgebrasAndTwists §§0.1–0.2, 1.1–1.2, 2.1 | yes | yes | unchanged citation |
| 2.3 | HopfologicalAlgebra §§1.1–1.3 | yes | yes | semisimplicity step now from §0.1 here |
| 3.1 | FiniteTensorAndExactModuleCategories §§0.3–0.4, 2.1, 3.1–3.2; TensorMoritaAndCentres §§0.1–0.2; PivotalSpherical §6.5 | yes | yes | unchanged citations |
| 3.2 | HopfologicalAlgebra §1.3; PivotalSpherical §§6.6–6.7 | yes | yes | unchanged citations |
| 3.3 | FiniteTensorAndExactModuleCategories §0.6 | yes | yes | blocks `C_ij`, units `𝟙_i` |
| 3.3 | TensorMoritaAndCentres §3.1 | yes | yes | canonical central algebra |
| 4.1 | FiniteTensorAndExactModuleCategories §0.2 | yes | yes | multiplicities are in §0.5, not cited: C02 |
| 4.2 | HopfBraidingAndDoubles §§3.1–3.2 | yes | yes | finite Drinfeld double |

- Source locators read at the text: EGNO Corollary 4.2.13 (EGNO line 3729), Lemma 6.4.2, Corollary 6.4.3, Definition 6.4.4, Propositions 6.5.5–6.5.6, Definition 6.5.7, Theorem 7.18.7, Propositions 7.18.9, 7.18.12, 7.18.14, 7.18.15, Corollary 7.18.10, Theorem 7.19.1, Corollary 7.19.2, Proposition 7.20.1, Exercise 7.20.2, Definition 7.20.3, Corollary 7.20.4, Remark 7.20.5 (EGNO lines 6430–6517, 8690–8907); Etingof–Nikshych–Ostrik arXiv v1 §2, Proposition 2.3, Theorem 3.3 (lines 87, 153, 215). All support the statements as written, C03 apart.
- Library declarations opened at the pin: `TauCeti.leftIntegral` (`TauCeti/Algebra/HopfAlgebra/Integral/Basic.lean`; carrier `h * t = counit h • t`), `TauCeti.finrank_leftIntegral`, `TauCeti.antipode_bijective` (`TauCeti/Algebra/HopfAlgebra/Frobenius.lean`), `LinearMap.IsRightInvariantIntegral.apply_mul_eq_sum_modularCharacter` (`TauCeti/Algebra/HopfAlgebra/Integral/Modular.lean`), `LinearMap.IsFrobeniusFunctional` (`TauCeti/Algebra/Algebra/Frobenius/Basic.lean`), `doubleDualTrace` (`TauCeti/CategoryTheory/Monoidal/Pivotal/SquaredNorm.lean`), Mathlib `convRing`. No Hopf Maschke or Larson–Radford statement was found in the pinned Tau Ceti or Mathlib.
- Elaboration: `Suggested.lean` elaborates; two `sorry` warnings and nothing else. `#check` of the two declarations: every binder (`Field k`, `Ring H`, `HopfAlgebra k H`, `FiniteDimensional k H`) is in the elaborated type; nothing changed.
- One-tactic probe: `simp`, `rfl`, `infer_instance` and `exact?` close neither theorem; nothing is padding.
- Cross-roadmap citations resolved: 13 rows above; all seven suppliers are on main. FusionArithmeticAndLifting cites §§2.1–2.3, 3.2 and 4.2 of this roadmap, with "§§2.3, 4.2 for trace/semisimplicity comparison": correct after the move of the trace criterion to §4.2.
- Dependency check: `depcheck: 35 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the pull request's eight folders is changed.
- Automatic checks: all passed at this head.
- Overlap check: read FiniteTensorAndExactModuleCategories (§§0.1, 0.2, 0.5, 0.6 reread), TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, PivotalSpherical (as in the previous review; no overlap fact changed); the canonical algebra, Hopf bimodules and Radford isomorphism are shared with PivotalSpherical §§6.5–6.7, which owns the fusion case, and this roadmap owns the general finite case and cites it. Ordinary Hopf integrals: owner HopfologicalAlgebra §§1.1–1.4.

Source independence: changed passages only: 6 passages compared with 2 sources (EGNO, Etingof–Nikshych–Ostrik), none shared beyond formulas and a statement of a dozen words (§0.1 against the proof of EGNO Corollary 4.2.13); largest share EGNO, on 11 of 11 source lines; no layer was added, removed or reordered, so the previous comparison of contents stands (EGNO §§6.4–6.6, 7.18–7.20: independent).

Research link: Layers 1 and 3 are the distinguished invertible object and the categorical Radford formula of Etingof–Ostrik (2004) and Etingof–Nikshych–Ostrik (2004), as presented in EGNO §§6.4, 7.18–7.19; Layer 2 is the quasi-Hopf integral theory of EGNO §6.5; rests on the README's references, the Etingof–Nikshych–Ostrik text and EGNO's notes to Chapter 6.

## Not verifiable

- Ownership against the open pull request DrinfeldAssociatorsAndQuantization was not checked beyond its name.
- The published (IMRN) numbering of Etingof–Nikshych–Ostrik was not compared; Proposition 2.3 and Theorem 3.3 were read in arXiv v1, which is the copy the README links.

## Source issues

- **Gap** in EGNO at §7.20 (opening paragraph and Proposition 7.20.1, p. 178): the source assumes a unimodular multitensor category and refers to Definition 6.5.7, which defines unimodularity for finite tensor categories only; it should define the multitensor notion or restrict to tensor categories; affects a stated result.
- **Misprint** in EGNO at Remark 7.18.16, p. 176: the source refers to "Theorem 7.18.15"; it should be Proposition 7.18.15; affects nothing.

## For the human reviewers

- Credit: the README no longer carries the contributor's e-mail address and the names of the AI tools used; the pull request's description still does. Whether that belongs there is for a human.
- Sources: every source line of the README cites one book (EGNO); the only other reference, Etingof–Nikshych–Ostrik (2004), is cited on two of them, by its arXiv version.
