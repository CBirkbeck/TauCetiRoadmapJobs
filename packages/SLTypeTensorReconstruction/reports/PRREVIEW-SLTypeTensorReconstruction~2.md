# Review of SLTypeTensorReconstruction (pull request #6789 at cb2722e)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (§2.3 now applies the pinned twisted graded category and cites the three roadmaps that state the cyclic twist; §2.1 defines `A_r`, `D_r`, `E_r`), and the conventions, the determinant scalars `δ=q^(N−1)`, `λ=q^(N(N−1))`, the cocycle identity for `φ_ζ` against the library's convention, the classification parameters and the braiding criterion were recomputed and agree with Neshveyev–Yamashita, Pinzari–Roberts and Jordans at the cited places. There are three small corrections and three format notes, none blocking, and two questions for the author. The Kazhdan–Wenzl paper itself could still not be read, which is left to the human reviewers.

## C01 — §§2.1–2.2 state again, without saying so, what GenericQuantumGroupTensorCategories §0.3 states

§2.1 (lines 188–192) opens "For the native generators define" and gives `A_r`, `D_r`, `E_r`; §2.2 (lines 214–216) asks to "Compute λ in the concrete vector-space model". GenericQuantumGroupTensorCategories §0.3, added by this pull request, has the same three definitions with `A_r²=D_r A_r` from `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum`, and already asks for "δ=q^(N−1) and λ=δ^N=q^(N(N−1))" in the model. A reader of §2.2 cannot tell whether the model computation is done twice, and the *Needs* line of §2.2 does not name §0.3 (it reaches it only through §2.1).

The smallest change: in §2.1 say "with `A_r`, `D_r`, `E_r` as in GenericQuantumGroupTensorCategories §0.3" before the display (the display can stay as a reminder), and in §2.2 replace "Compute λ in the concrete vector-space model" by "Take the model value of λ from GenericQuantumGroupTensorCategories §0.3", adding that section to the *Needs* line of §2.2.

## C02 — [J] Theorem 5.10 is cited in §§1.2, 2.4 and 3.1 for things its text does not attribute to [KW] Theorem 4.1

The proof of [J] Theorem 5.10 (printed p. 18) attributes to [KW] Theorem 4.1 the value of the Markov trace, the exclusion of nontrivial roots of unity, the description of the kernel and surjectivity onto `End(X^n)`, with the special trace values in [KW] Proposition 3.1. That supports §§1.3 and 1.4 as cited. It does not cover three other uses:

- §1.2 (lines 132–134) calls the extraction of `q` and of the action "the result attributed to [KW] Theorem 4.1 in [J] Theorem 5.10". In [J] the choice of `q` from `γ` is Notation 5.3 (p. 16) and the action on `End(X^n)` is Corollary 5.6 with relations (5.5)–(5.7) (p. 17), following [KW] §4 and Proposition 4.2.
- §2.4 (lines 271–273) calls the mixed-Hom reduction "the reconstruction step attributed to [KW] Theorem 4.1". In [J] this is Theorem 6.7 with Lemma 6.8 (p. 21), whose text points to [KW] §2 and Proposition 2.2 b).
- §3.1 (line 292) locates the classification at "[KW] Theorem 4.1 … through [J] Theorem 5.10". [J] states the classification as Theorem 7.7 (p. 24), and [NY] cites [KW] for it without a theorem number.

Replacing the three locators by these would let a reader find each statement.

## C03 — `metadata.toml` has the topic `math.QA` and no `core = true`

The roadmap builds a classification of semisimple rigid tensor categories, which is algebra; the three roadmaps it rests on most (GenericQuantumGroupTensorCategories, TypeAHeckeAlgebras, QuantumGroupsAtRootsOfUnity) carry `core = true` in `TauCetiRoadmap/<Name>/metadata.toml`. Without the key the roadmap is passed over by workers that choose for themselves. Add the line `core = true` after the topic.

## N01 — Sentences about what was read

"[KW] itself has not been independently read" (§1.1, lines 116–117), "not a claim that the original KW volume was read" (§3.2, line 311) and "Keep the version and locator together" (§2.2, lines 225–226) describe the writing of the text. The fact a reader needs is in the reference list: say there once that the [KW] locators are quoted from [J], [PR] and [NY].

## N02 — "The source's final-section introductory expression" in §1.2 names no source

Lines 136–138 mean the first paragraph of [PR] §8 (p. 20), where the generator is written `qa − (I − a)`, against the relation `g² = (1 − q)g + q` of [PR] §3. Name them.

## N03 — Three library names without their namespace

`Gauge`, `Gauge.equivalence` and `nonempty_gauge_iff_isMulCoboundary₃` (§2.3, lines 245–246 and 259–260) are `TauCeti.GradedObject.TwistingCocycle.Gauge`, its `equivalence`, and `TauCeti.GradedObject.TwistingCocycle.nonempty_gauge_iff_isMulCoboundary₃`; `parabolicEigenSum` in the supplier contracts (line 437) is `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum`.

## Questions for the author

- §1.3 asks for "surjectivity onto End(X^n) in every degree", and §1.4, which needs §1.3, then excludes nontrivial roots of unity. In the sketch of [J] Theorem 5.10 (p. 18) the order is the reverse: the comparison of dimensions first gives the trace value and that `q` is not a nontrivial root of unity, and "another dimension argument" then gives surjectivity. At a root of unity the quotient of `H_n(q)` by the trace radical is smaller than `Σ f_λ²` for large `n`, so a dimension count cannot give surjectivity before the exclusion. Is there a route to surjectivity in §1.3 that does not use §1.4, or should the surjectivity sentence stand in §1.4 (or in a section after it)? What stopped me: [KW] Theorem 4.1 could not be read.
- §1.3 owns "the full-block commutant comparison" for the concrete model at general complex `q`. QuantumTypeAWebs §3.4 has `S_q(n,r) ≅ End_(H_r)(V^(⊗r))` over every commutative `ℤ[q,q⁻¹]`-algebra and §3.6 has Jimbo's theorem over `ℚ(q)`. Would citing §3.4 shorten the complex case (with semisimplicity of `H_n(q)` at generic `q` and the double centralizer)? I did not check whether the conventions of the two tensor spaces can be matched without new work.

## Earlier findings

- R01 (the twisted category planned again): repaired. §2.3 now reads "prove that this supplies `TauCeti.GradedObject.TwistingCocycle` on ℤ/Nℤ", applies `TauCeti.TwistedGradedObject.instMonoidalCategory` and the gauge equivalence, and cites SUTypeUnitaryReconstruction §2.1, TemperleyLieb §8.3 and PivotalSpherical §8.1 on its *Needs* line; all resolve.
- R02 (antisymmetrizers undefined): repaired. §2.1 defines `A_r`, `D_r=[r]!_(q⁻²)`, `E_r=D_r⁻¹A_r` and cites `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum`; values recomputed below.
- C01 (free-scalar Lean identities): repaired by marking; both docstrings and the README's Checks call them sanity checks of the convention adapter.
- C02 (docstring names no headline): repaired; the module docstring names the surjection and kernel, the root exclusion, the equivalence, the classification and the braiding criterion, each with the missing carrier.
- C03 ([KW] locators): repaired for §§1.3, 1.4, 2.2; over-applied in §§1.2, 2.4, 3.1 (C02 above).
- C04, C05, N01, N02, N03: repaired (Tau Ceti `SplitK0` cited and §0.1 on the *Needs* line of §3.2; "admits no braiding (§3.3)"; no brace exponents outside code; the closing line removed; both Lean names appear under Checks; EGNO removed from the references).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: `g=qT`, `h=qT⁻¹`, `p` | eigenvalues at `p=0,1` | `g`: `κ`, `−1`; `h=κg⁻¹`: `1`, `−κ`; `(h−1)(h+κ)=0` gives `h²=(1−κ)h+κ`; PR §3 has `g²=(1−q)g+q` | agree | none |
| Conventions: `δ` by the h-word | `N=2`, zigzag scalar `c`, `c²=γ` | `h₂h₁`: `c(1−2(κ+1)+(κ+1)²γ)=−c(1+κ)=q`; g-word: `−cκ(κ+1)=q³`; PR p. 20 has `μ^(d−1)` | `δ=q^(N−1)` | none |
| 0.1 based semiring, `tensorMultiplicity` description | definition at the pin | `isotypicMultiplicity` of `L(nu)` in `L(lam)⊗L(mu)`; `[CharZero K] [IsKilling K L]`, triangularizable Cartan; closure only in the character section | as described | none |
| 0.1 `SplitK0.simpleBasis` with infinitely many simples | hypotheses at the pin | `IsFiniteSemisimpleCategory`: each object a finite biproduct of simples; `Finite (SimpleClasses C)` is a separate hypothesis of later lemmas | applies | none |
| 0.2 `Hom(X^m,X^n)=0` unless `m≡n`, unit in `X^N` | `N=2`, `m=0,n=2`; `m=1,n=2` | trivial in `V⊗V` once; degrees `1≠0 mod 2` give zero | consistent | none |
| 1.1 relation in `End(X³)`, `γ≠0` | `N=2` and `N≥3` blocks | `Λ³` block: both sides `1−γ`; `M₂` block: `f₁f₂f₁=γ₁f₁`, `γ₁=γ₂` unless `f₁f₂=0`; J Lemma 5.2 (line 836) | agree | none |
| 1.2 `γ=κ/(1+κ)²`, `T↦q⁻¹(κ−(κ+1)p)` | `γ=1/4`; general `γ≠0` | roots have product 1; `κ=−1` would need `1=0`; `T` eigenvalues `q`, `−q⁻¹`; J Notation 5.3, Cor. 5.6 | agree; locator | C02 |
| 1.3 trace value, kernels, surjectivity | PR p. 21; J Thm 5.10 | statistics parameter `(1−q)/(1−q^(±d))`, plus sign; `tr(g₁)=q^d/[d]_q`; kernel = trace radical | supported by [J], [PR]; order with 1.4 | question |
| 1.4 no nontrivial root of unity | `κ=1`; `κ` of infinite order | `q=±1` normalized to `1`, else `q` of infinite order; J line 951 | agree | none |
| 2.1 `A_r`, `D_r`, `E_r`, `νπ=η(E_N)` | `r=2`; `q=1`; `q²` of order `≤r` | `E₂=(1−q⁻¹T)/(1+q⁻²)`: `1` at `T=−q⁻¹`, `0` at `T=q`; `D_r=∏(1+…+q^(−2(j−1)))`, `r!` at `q²=1`, zero only at excluded roots; pin has `parabolicEigenSum_univ_mul_self_eq_prod` | agree | C01 |
| 2.2 `δ^N=λ=q^(N(N−1))`, `w^N=1`, `z` | `N=2,q=2`; `N=3,q=2`; `q=1` | `λ=4`; `δ=4`, `δ³=64=κ³`; `λ=1`; `z^(N²)=λ` and `(δ/z^N)^N=1` give `δ^N=λ`; PR Lemma 8.1 (line 839) | agree | C01 |
| 2.3 `φ_ζ` is a `TwistingCocycle` | library identity `ω(i₁+i₂,i₃,i₄)ω(i₁,i₂,i₃+i₄)=ω(i₂,i₃,i₄)ω(i₁,i₂+i₃,i₄)ω(i₁,i₂,i₃)` | exponents differ by `d·[carry(a+b,c)+carry(a,b)−carry(b,c)−carry(a,b+c)]=0`; lift `a+N` leaves carry unchanged; `ω(a,0,c)=1`; NY §4.2 (line 523) | holds in the library's convention | none |
| 2.4 mixed Homs by determinant padding | `m≢n`; `n=m+kN` | zero by 0.2; `(id⊗π^(⊗k))∘η_n(x)` as in the supplier's §0.3; J Thm 6.7, Lemma 6.8 | consistent; locator | C02 |
| 3.1 equivalence with `Rep(SL_q(N))^ζ` | NY lines 24–29 | `q_C=q²`, `τ_C=ζ⁻¹q^(n−1)` against `κ=q²`, `δ=wq^(N−1)`, `ζ=w⁻¹` | agree; locator | C02 |
| 3.2 `κ^(N(N−1)/2)=δ^N`, inversion | `(κ,δ)→(κ⁻¹,δ⁻¹)`; `q→−q` | `q^(N(N−1))` both sides; relation stable; `q→−q` sends `w` to `(−1)^(N−1)w`, `(κ,δ)` fixed | agree with NY line 26 | none |
| 3.3 braiding iff `ζ²=1` | `N` odd; `N` even, `ζ=−1`; `q=1` | `ζ^N=1`, `ζ²=1` force `ζ=1` for odd `N`; `(−q)^(N−1)=−q^(N−1)` for even `N`; NY Remark 4.4 (lines 680–700): `F=R_q⁻¹R`, class `Φ₃₂₁Φ` | agree | none |
| 4.1 `τ_J=q^(N+1)`, `δ=q^(N−1)` | `N=2` | `q³` and `q` from the two words above; SU §2.1 has `μ^(d+1)`, `μ^(d−1)` | agree | none |
| 4.2 `Θ(τ)=∏τ_i^(−i)`, no braiding for `ζ≠±1` | `N=3`, `τ=(ζ⁻¹,1)` | `Θ=ζ`; primitive cube root has `ζ²≠1`; NY Prop. 4.1 (line 544) | agree | none |
| 4.3 marking change `X↔X*` | parameters | `(κ,δ)→(κ⁻¹,δ⁻¹)`, the identification of NY line 26 | consistent | none |
| Lean `inverse_generator_quadratic` | eigenvalues of `qT⁻¹` | `1`, `−q²`: `h²=(1−q²)h+q²` | true; marked sanity check | none |
| Lean `normalized_determinant_phase` | `N=0,1`, general | `1=1`; `δ/1=1` from `δ=1`; `δ^N/q^(N(N−1))=1` | true; marked sanity check | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | SchurWeyl §8.1 | yes, main (under RepresentationTheory) | yes | simultaneous decomposition |
| 0.1 | QuantumGroupsAtRootsOfUnity §§1.8, 3.3 | yes, main | yes | comparison at `q=1`; tensor multiplicities |
| 0.1 | GenericQuantumGroupTensorCategories §§0.2–0.3 | yes; §0.3 at this head | yes | highest weights; type-A model |
| 1.2 | TypeAHeckeAlgebras §1.1 | yes, main | yes | carrier and convention `T²=(q−q⁻¹)T+1` |
| 1.3 | GenericQuantumGroupTensorCategories §0.3 | yes, this head | yes | supplied commutant instances, left inverses |
| 1.3 | TypeAHeckeAlgebras §§1.2–1.3, 2.1–2.2, 2.4 | yes, main | yes | semisimplicity, branching, Ocneanu trace, radicals, finite-colour action |
| 1.4 | TypeAHeckeAlgebras §§1.2–1.4, 2.2 | yes, main | yes | root-of-unity quotient, trace radicals |
| 2.1 | GenericQuantumGroupTensorCategories §0.3 | yes, this head | yes | `A_r`, `D_r`, `E_r`, `ν`, `π`, snake identities (C01) |
| 2.3 | SUTypeUnitaryReconstruction §2.1 | yes, open new roadmap | yes | cocycle identity and lift independence of `φ_ζ` |
| 2.3 | TemperleyLieb §8.3 | yes, main | yes | twist by a monoidal involution, `TL(R,−δ)≅TL(R,δ)^z` |
| 2.3 | PivotalSpherical §8.1 | yes, main | yes | `Vec^ω_G`, cohomologous cocycles |
| 3.1 | GenericQuantumGroupTensorCategories §§0.1–0.3 | yes | yes | generic and classical models |
| 3.3 | GenericQuantumGroupTensorCategories §§1.1, 2.2 | yes, main | yes | locally finite R action; coquasitriangular form |
| 4.1 | SUTypeUnitaryReconstruction §§0.2, 2.1 | yes, open new roadmap | yes | Hilbert model; `τ_J=ωμ^(d+1)`, `h`/`g` comparison |
| 4.2 | SUTypeUnitaryReconstruction §§2.1–2.2, 3.1, 4.1 | yes, open new roadmap | yes | classification by `(μ,ω)`, braiding iff `ω²=1`, realizations with `ζ=∏t_i^(−i)` |

- Source locators checked against the text: 14 (NY introduction p. 1 with footnote 1, p. 2, §4.2, Proposition 4.1, Remark 4.4; PR §8 pp. 20–21, (8.1), Lemma 8.1, the quasiequivalence paragraph, the [KW] Prop. 3.1 and Lemma 4.7 sentence; J Lemma 5.2, Notation 5.3, Corollary 5.6, Theorem 5.10 with proof, Theorem 6.7).
- Library declarations opened at the pin: `TauCeti.GradedObject.TwistingCocycle`, `TauCeti.TwistedGradedObject.instMonoidalCategory` (`CategoryTheory/GradedObject/Twisted/Basic.lean`), `Gauge`, `Gauge.equivalence`, `nonempty_gauge_iff_isMulCoboundary₃` (`Twisted/Equivalence.lean`), `TauCeti.tensorMultiplicity` (`Algebra/Lie/HighestWeight/Tensor.lean`), `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum` and `parabolicEigenSum_univ_mul_self_eq_prod`, `TauCeti.SplitK0.simpleBasis`, `TauCeti.fusionCoeff`, `IsFiniteSemisimpleCategory`.
- Cross-roadmap citations resolved: 15 rows above, 7 roadmaps; SUTypeUnitaryReconstruction does not cite this roadmap.
- Dependency check: `depcheck: 96 roadmaps, 398 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, the citations of SUTypeUnitaryReconstruction read at the head of the open pull request that adds it. No change outside the two folders of the pull request.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the two elaborated types were compared with §§1.2 and 2.2, no binder lost; the Lean code is unchanged since the previous round, where the one-tactic probe was run, and both declarations are now marked as sanity checks.
- Overlap check: read SUTypeUnitaryReconstruction, TypeAFusionReconstruction, MonoidGradedMonoidalCategories, QuantumTypeAWebs, TypeAHeckeAlgebras, GenericQuantumGroupTensorCategories; shared: the cocycle identity of `φ_ζ`, owner SUTypeUnitaryReconstruction §2.1, cited here; the twisted graded category, owner the pinned Tau Ceti, cited; `A_r`, `D_r`, `E_r` and the model value of `λ`, owner GenericQuantumGroupTensorCategories §0.3 (C01); the C*-classification, owner SUTypeUnitaryReconstruction; the finite Verlinde case, owner TypeAFusionReconstruction.
- Downstream use: classification of §3.2 (from the summary), 7 clauses: hypotheses on C → Conventions; marking → §0.1 with Tau Ceti `SplitK0.simpleBasis`, `fusionCoeff`; `κ`, `q` → §§1.1–1.2, 1.4; `δ`, `ζ` → §2.2; model → GenericQuantumGroupTensorCategories §§0.1–0.3, QuantumGroupsAtRootsOfUnity §1.8; twisted model → §2.3 on `TauCeti.TwistedGradedObject`; equivalence and inversion → §§3.1–3.2, 4.3. Not in Lean; the docstring's reason (no marking, no model category at the pins) holds. Braiding criterion of §3.3, 3 clauses: twisted model → §2.3; R action → GenericQuantumGroupTensorCategories §§1.1, 2.2; parameter distinction → §3.2.
- Filed text: none found.

Source independence: 12 passages compared with 3 sources, none shared; largest share KW, 11 of 31 locators, unread; among the texts read PR, 8 of 31; contents compared with PR (sections 1–8) and J (sections 1–7): independent; the contents of [KW] could not be read.

Research link: the targets are the Kazhdan–Wenzl classification (1993) with the determinant scalar corrected by Pinzari–Roberts (2011, §8), as restated and realized by compact quantum groups in Neshveyev–Yamashita (2015); Jordans (2014) is its C*-case. Rests on NY, PR and J as read.

Scope: mainstream mathematics — Kazhdan–Wenzl, Adv. Soviet Math. 16 Part 2 (AMS, 1993), from the README only; Neshveyev–Yamashita, J. Math. Soc. Japan 67 (2015); Pinzari–Roberts, Comm. Math. Phys. (2011, DOI on arXiv); Jordans, Int. J. Math. 25 (2014); the last three verified on their arXiv records. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [KW] Kazhdan–Wenzl, Adv. Soviet Math. 16 (2): not read (no open copy); Proposition 4.2, Theorem 4.1, Proposition 3.1 and Proposition 5.1 are checked only through Jordans §§5–6, Pinzari–Roberts §8 and Neshveyev–Yamashita's introduction.
- Whether the headline of §§1.2–1.3 could be written against `TauCeti.tensorMultiplicity` for `sl_N` without a long encoding was decided by reading the definition's hypotheses, not by writing the statement.

## Source issues

- **Error** in KW at Proposition 5.1 and p. 135 (as reported by PR §8, p. 20, and NY footnote 1; KW itself not read): the source says the twist of an sl(d)-category is a d-th root of unity; it should be that its d-th power is `μ^(d(d−1))`, `μ² = q`; affects a stated result; corrected in print at PR Lemma 8.1, p. 21.
- **Misprint** in PR at §8, first paragraph, p. 20: the source says the Hecke generator built from the idempotent `a` is `qa − (I − a)`, with eigenvalues `q` and `−1`; it should be `(I − a) − qa`, matching the relation `g² = (1 − q)g + q` of its §3; affects nothing.

## For the human reviewers

- Not tested: [KW], the source with the largest share of the locators (11 of 31) and of the main theorem, could not be read; §§1.1–1.4, 2.4 and 3.1–3.2 are supported only through NY (introduction), PR (§8) and Jordans (§§5–6).
- Scope: the classification as stated differs from the printed [KW] statement by the corrected determinant scalar (NY footnote 1, PR §8); the README follows the correction.
- Order: §§2.3, 4.1 and 4.2 need SUTypeUnitaryReconstruction, which is an open pull request by the same author; this roadmap merges after it.
