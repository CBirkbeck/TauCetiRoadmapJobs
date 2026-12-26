# Review of SLTypeTensorReconstruction (pull request #6789 at a9a79e2)

**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review had no findings; its three small corrections, three format notes and the question about the order of surjectivity and root exclusion are all taken up at this head (§1.4 now excludes roots first and then proves the kernel identification and surjectivity, as in the sketch of Jordans's Theorem 5.10). The new left-inverse and padding laws of §1.3, the dualities of §2.1, the determinant scalars `δ=q^(N−1)`, `λ=δ^N=q^(N(N−1))`, the classification parameters and the braiding criterion were recomputed and agree with Pinzari–Roberts, Jordans and Neshveyev–Yamashita at the cited places. There are three small corrections and one format note, none blocking. The Kazhdan–Wenzl paper itself could still not be read, which is left to the human reviewers.

## C01 — The module docstring of `Suggested.lean` still places the surjection and kernel in §§1.2–1.3

`TauCetiRoadmap/SLTypeTensorReconstruction/Suggested.lean`, lines 9–10, says "To state §§1.2–1.3's surjection and kernel and §1.4's root exclusion". At this head §1.3 ends with "full kernel identification and surjectivity are conclusions of §1.4" and §0.1 of the README (line 83) already says "§1.4's surjection". A reader who goes from the docstring to §1.3 finds no such target there.

The smallest change: "To state §1.2's action and §1.4's root exclusion, kernel and surjection".

## C02 — §1.2 does not say which idempotent the `a` of [PR] §8 is, and §4.1 calls `a` the complementary one

§1.2 (lines 138–141) says that the negative `(I−a)−κa` of the printed expression satisfies `h²=(1−κ)h+κ`, and asks to translate "the idempotent, inverse generator and parameter". The quadratic relation holds for either idempotent, so it does not fix the translation. If `a` is the exterior idempotent `p`, then `(I−a)−κa = 1−(κ+1)p = h`, the generator of the Conventions. If `a` is the complementary idempotent `1−p`, as the table of §4.1 (line 379) labels it, then the printed `κa−(I−a)` equals `κ−(κ+1)p = g`, the native generator of the Conventions, and its negative is `−g`, which has eigenvalue 1 on the exterior channel where `h` has `−κ`: it satisfies the same quadratic and braid relations but is the other Hecke action. In [J] Notation 5.1 and Lemma 5.2 (p. 16) `a` is the projection onto the exterior square.

Say in §1.2 which channel `a` projects to in each source, and use one letter for one idempotent in §§1.2 and 4.1.

## C03 — The description does not say that this roadmap is new, and "Suggested executable Lean … unchanged" holds only against the previous head

The description says "Specify general semisimple rigid complex-linear SL_N reconstruction, preserving all sixteen targets" and "Suggested executable Lean and all pins are unchanged". Against the base, the pull request adds the folder `TauCetiRoadmap/SLTypeTensorReconstruction/` (a README of 523 lines with sixteen sections, a `Suggested.lean` with two declarations, `metadata.toml`), adds §0.3 to GenericQuantumGroupTensorCategories, a roadmap on main, and adds 21 lines to that roadmap's `Suggested.lean`. The title's "complex determinant model" also describes an earlier state: §0.3 is over every field with `q` of infinite order.

Text that would be right: "Adds the new roadmap SLTypeTensorReconstruction (sixteen sections, two scalar sanity checks in `Suggested.lean`) and adds §0.3 to GenericQuantumGroupTensorCategories, with one declaration block appended to its `Suggested.lean`; no pin changes."

## N01 — Two sentences of §1.4 describe an earlier state of the text

"This section compares those with the abstract category; it does not supply a missing concrete commutant" (lines 207–209) answers a question a reader of this head does not have. "This section compares the supplied concrete commutant with the abstract category" says the same.

## Earlier findings

The previous review (at cb2722e) was an acceptance with no finding. Its remarks at this head:

- C01 (§§2.1–2.2 restating the supplier's definitions): taken up. §2.1 reads "use A_r, D_r, E_r as in GenericQuantumGroupTensorCategories §0.3; recall their formulas", §2.2 reads "Take the model value of λ from GenericQuantumGroupTensorCategories §0.3", and §2.2's *Needs* line names §0.3.
- C02 ([J] Theorem 5.10 cited for three things it does not carry): taken up. §1.2 cites [J] Notation 5.3 (p. 16) and Corollary 5.6 with (5.5)–(5.7) (p. 17); §2.4 cites [J] Theorem 6.7 with Lemma 6.8 (p. 21); §3.1 cites [J] Theorem 7.7 (p. 24). All four were opened and hold.
- C03 (`core = true`): taken up; `metadata.toml` has the line.
- N01, N02, N03: taken up (the statement about reading [KW] stands once, in the references; §1.2 names [PR] §8, first paragraph, p. 20, and [PR] §3; the four library names carry their namespaces).
- Question on the order of §§1.3 and 1.4: answered by the text. §1.3 now builds the left inverses, the statistics parameter and the pairings only; §1.4 "First establish[es] the trace value and root exclusion … without assuming that η_n is onto End(X^n)" and then proves kernels and surjectivity, the order of the proof sketch of [J] Theorem 5.10.
- Question on the concrete commutant at general complex `q`: the object moved. GenericQuantumGroupTensorCategories §0.3 at this head states the commutant and kernel over every field with `q` of infinite order, and this roadmap consumes it (§1.4).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: `g=qT`, `h=qT⁻¹`, `p` | eigenvalues on `p=0`, `p=1` | `g`: `κ`, `−1`; `h=κg⁻¹`: `1`, `−κ`; [PR] §3 has `g²=(1−q)g+q`, eigenvalues `1`, `−q` | agree | none |
| Conventions: `δ` by the h-word, `λ` | [PR] p. 20, (3.3), (8.1) | `τ_C` defined by `η(g_d⋯g_1)` in [PR]'s generator (this `h`); value `μ^(d−1)`; block eigenvalue `μ^(d(d−1))` | `δ=q^(N−1)`, `λ=q^(N(N−1))` | none |
| 0.1 marking, `tensorMultiplicity` description | definition at the pin | `[CharZero K] [IsKilling K L]`, Cartan with triangularizable action; `IsAlgClosed` only from the character section on | as described | none |
| 0.2 `Hom(X^m,X^n)=0` unless `m≡n`; `ν`, `π` | `N=2`: `m=0,n=2`; `m=1,n=2` | trivial summand of `V⊗V` once; central degrees `1≠0` give zero | consistent | none |
| 1.1 `p₁p₂p₁−γp₁=p₂p₁p₂−γp₂`, `γ≠0` | braid relation for `g=κ−(κ+1)p` | difference of the two words: `−a(a+b)/b²` with `a=κ`, `b=−(κ+1)` gives `κ/(κ+1)²`; [J] Lemma 5.2, (5.6) | agree | none |
| 1.2 `γ=κ/(1+κ)²`, `T↦q⁻¹(κ−(κ+1)p)`; [PR] expression | `p=0,1`; `a=p` and `a=1−p` | `T`: `q`, `−q⁻¹`; `(I−a)−κa`: eigenvalues `1`, `−κ` either way; equals `h` for `a=p`, `−g` for `a=1−p` | relation true; channel unstated | C02 |
| 1.3 `φ_r`, `L_n` laws | `f=id_X⊗a`; `f⊗g`; `a⊗νπ` | `(π⊗id)(id_(X^N)⊗a)(ν⊗id)=πν·a=a`; `φ_(r+s)(f⊗g)=φ_r(f)⊗g` by interchange; `L_n(a⊗νπ)=a·(πν)²=a` | hold from `πν=1` alone | none |
| 1.3 statistics parameter, source formula | [PR] p. 21, Prop. 8.2 proof p. 22 | `(1−q)/(1−q^(±d))`, plus sign preferred; same `p⊗1∘1⊗T∘ν⊗1` formula; `κ→κ⁻¹` leaves `φ(p)=(κ−κ^N)/((1−κ^N)(1+κ))` fixed | agree | none |
| 1.4 root exclusion, then kernel and surjectivity | `κ=1`; `κ` of infinite order; [J] Thm 5.10 proof | trace value and exclusion from dimensions first, "another dimension argument" for surjectivity; `q=±1` normalized to `1` | order agrees with the source sketch | none |
| 2.1 `A_r`, `D_r`, `E_r`, `νπ=η(E_N)`, dualities | `r=2`; `q=1`; restriction of `π` | `E₂`: `1` at `T=−q⁻¹`, `0` at `T=q`; `A_r²=D_rA_r`; `D_r=r!` at `q²=1`; `π=π(η(E_(N−1))⊗1)` nonzero on simple `W_X⊗X` | agree | none |
| 2.2 `δ^N=λ`, `w^N=1` | `N=2,q=2`; `N=3,q=2`; `q=1` | `λ=4`; `δ=4`, `δ³=64=κ³`; `λ=1`; h-word carries `1⊗E_N` to `E_N⊗1`, so `c(ν⊗ν)=δ^N ν⊗ν`; [PR] Lemma 8.1 | agree | none |
| 2.3 `φ_ζ` as a twisting cocycle | [NY] §4.2; library structure | same `ζ^(carry(a,b)c)`; exponents differ by a carry coboundary sum equal to 0 (recomputed in the previous round; text unchanged) | holds | none |
| 2.4 mixed Homs by determinant padding | `m≢n`; `n=m+kN`; [J] Thm 6.7, Lemma 6.8 | zero by 0.2; embedding by `α↦α⊗ν`, corner of `End(X^p)`; the supplier's §0.3 has both one-sided kernels | consistent | none |
| 3.1 equivalence with the twisted model | [NY] p. 1; [J] Thm 7.7 | `q_C=q²`, `τ_C=ζ⁻¹q^(n−1)` against `κ=q²`, `δ=wq^(N−1)`, `ζ=w⁻¹` | agree | none |
| 3.2 `κ^(N(N−1)/2)=δ^N`, inversion | `(κ,δ)→(κ⁻¹,δ⁻¹)`; `q→−q` | both sides `q^(N(N−1))`; relation stable; `w→(−1)^(N−1)w`, `(κ,δ)` fixed | agree with [NY] p. 1 | none |
| 3.3 braiding iff `ζ²=1` | `N` odd; `N` even, `ζ=−1` | `ζ^N=1` and `ζ²=1` force `ζ=1` for odd `N`; [NY] Remark 4.4: `F=R_q⁻¹R`, class `Φ₃₂₁Φ ~ ζ²` | agree | none |
| 4.1 `τ_J=q^(N+1)`, `δ=q^(N−1)` | SU §2.1; [PR] (3.3), (3.4) | SU: `τ_J=ωμ^(d+1)`, other scalar `μ^(d−1)`; [PR]: `μ^(d−1)` and `(−1)^dμ^(d+1)` for the dual action | agree | none |
| 4.2 `Θ(τ)=∏τ_i^(−i)`, no braiding for `ζ≠±1` | `N=3`, `τ=(ζ⁻¹,1)` | `Θ=ζ`; primitive cube root has `ζ²≠1`; [NY] Prop. 4.1 | agree | none |
| 4.3 marking change `X↔X*` | parameters | `(κ,δ)→(κ⁻¹,δ⁻¹)`, the identification of [NY] p. 1 | consistent | none |
| Lean `inverse_generator_quadratic` | `T⁻²=1−(q−q⁻¹)T⁻¹` | `h²=q²−(q²−1)h=(1−q²)h+q²` | true; marked sanity check | none |
| Lean `normalized_determinant_phase` | `N=0`, `N=1`, general | `1=1`; `δ=1`; `δ^N/q^((N−1)N)=1`, `N*(N−1)=0` at `N=0` | true; marked sanity check | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | SchurWeyl §8.1 | yes, main | yes | simultaneous decomposition |
| 0.1 | QuantumGroupsAtRootsOfUnity §§1.8, 3.3 | yes, main | yes | comparison at `q=1`; tensor multiplicities |
| 0.1 | GenericQuantumGroupTensorCategories §§0.2–0.3 | yes; §0.3 at this head | yes | highest weights; type-A model |
| 1.2 | TypeAHeckeAlgebras §1.1 | yes, main | yes | carrier, `T²=(q−q⁻¹)T+1` |
| 1.3 | TypeAHeckeAlgebras §§1.2–1.3, 2.1–2.2, 2.4 | yes, main | yes | blocks, branching, Ocneanu trace, radicals, finite-colour action |
| 1.4 | TypeAHeckeAlgebras §§1.2–1.4, 2.2 | yes, main | yes | root-of-unity quotient, trace radicals |
| 1.4 | GenericQuantumGroupTensorCategories §0.3 | yes, this head | yes | commutant and kernel for every field and infinite-order `q`; mixed-Hom presentations; classical `q=1` carrier |
| 2.1 | GenericQuantumGroupTensorCategories §0.3 | yes, this head | yes | `A_r`, `D_r`, `E_r`, `ν`, `π`, `W`, four snake identities |
| 2.2 | GenericQuantumGroupTensorCategories §0.3 | yes, this head | yes | `δ=q^(N−1)`, `λ=q^(N(N−1))` by the h-word |
| 2.3 | SUTypeUnitaryReconstruction §2.1 | yes, open new roadmap | yes | cocycle laws and lift independence of `φ_ζ` |
| 2.3 | TemperleyLieb §8.3 | yes, main | yes | twist by a monoidal involution |
| 2.3 | PivotalSpherical §8.1 | yes, main | yes | `Vec^ω_G` |
| 3.1 | GenericQuantumGroupTensorCategories §§0.1–0.3 | yes | yes | generic and classical models |
| 3.3 | GenericQuantumGroupTensorCategories §§1.1, 2.2 | yes, main and this head | yes | locally finite R action; coquasitriangular form |
| 4.1 | SUTypeUnitaryReconstruction §§0.2, 2.1 | yes, open new roadmap | yes | Hilbert model; `τ_J=ωμ^(d+1)` |
| 4.2 | SUTypeUnitaryReconstruction §§2.1–2.2, 3.1, 4.1 | yes, open new roadmap | yes | classification, braiding iff `ω²=1`, realizations |

- Source locators checked against the text: 17 ([NY] introduction p. 1 with footnote 1, §4.2, Proposition 4.1, Remark 4.4; [PR] §3 relations (3.1)–(3.4), §8 first paragraph p. 20, (8.1), Lemma 8.1, the quasiequivalence paragraph p. 21, the sentence on [KW] Prop. 3.1 and Lemma 4.7, Proposition 8.2 and its proof p. 22; [J] Notation 5.1, Lemma 5.2, Notation 5.3, Corollary 5.6 with (5.5)–(5.7), Theorem 5.10 with proof, Theorem 6.7 with Lemma 6.8, Theorem 7.7).
- Library declarations opened at the pin: `TauCeti.SplitK0.simpleBasis`, `TauCeti.fusionCoeff` (`CategoryTheory/Semisimple/GrothendieckRing.lean`), `TauCeti.GradedObject.TwistingCocycle`, `TauCeti.TwistedGradedObject.instMonoidalCategory` (`CategoryTheory/GradedObject/Twisted/Basic.lean`), `Gauge`, `Gauge.equivalence`, `nonempty_gauge_iff_isMulCoboundary₃` (`Twisted/Equivalence.lean`), `TauCeti.tensorMultiplicity` (`Algebra/Lie/HighestWeight/Tensor.lean`), `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum`. The pin has quantum groups for `sl₂` only, so the model category of §3.1 is not at the pins.
- Cross-roadmap citations resolved: 16 rows above, 7 roadmaps; SUTypeUnitaryReconstruction does not cite this roadmap.
- Dependency check: `depcheck: 143 roadmaps, 714 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, the citations of SUTypeUnitaryReconstruction read at the head of the open pull request that adds it. No change outside the two folders of the pull request and its fingerprint record.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the two elaborated types were compared with §§1.2 and 2.2, no binder lost. One-tactic probe on a copy: neither declaration closes with `simp`, `rfl`, `simp_all` or `field_simp`; both are marked sanity checks in their docstrings and under the README's Checks.
- Headline theorems (§1.4 root exclusion, kernel and surjection; §3.1 equivalence; §3.2 classification; §3.3 braiding criterion): none statable at the pins (no SL_N marking of a category, no type-A model category); the module docstring names each with the missing carrier (C01 for one section number).
- Overlap check: read SUTypeUnitaryReconstruction, TypeAFusionReconstruction, MonoidGradedMonoidalCategories, G2TensorCategoryReconstruction, DrinfeldAssociatorsAndQuantization, GenericQuantumGroupTensorCategories, PresentationsOfMonoidalCategories, TypeAHeckeAlgebras; shared: the cocycle laws of `φ_ζ`, owner SUTypeUnitaryReconstruction §2.1, cited here; the twisted graded category and its gauges, owner the pinned Tau Ceti, cited; the concrete commutant, `A_r`, `D_r`, `E_r` and the model values of `δ`, `λ`, owner GenericQuantumGroupTensorCategories §0.3, cited; the C*-classification, owner SUTypeUnitaryReconstruction; the finite Verlinde case, owner TypeAFusionReconstruction.
- Downstream use: classification of §3.2 (from the Summary), 7 clauses: hypotheses on C → Conventions; marking → §0.1 with `TauCeti.SplitK0.simpleBasis`, `TauCeti.fusionCoeff`; `κ`, `q` → §§1.1–1.2, 1.4; `δ`, `ζ` → §2.2; model → GenericQuantumGroupTensorCategories §§0.1–0.3, QuantumGroupsAtRootsOfUnity §1.8; twisted model → §2.3 on `TauCeti.TwistedGradedObject`; equivalence and inversion → §§3.1–3.2, 4.3. Not in Lean; the docstring's reason holds at the pins.
- Downstream use: braiding criterion of §3.3, 3 clauses: twisted model → §2.3; R action → GenericQuantumGroupTensorCategories §§1.1, 2.2; parameter distinction → §3.2.
- Filed text: none found.

Source independence: 13 passages compared with 3 sources, none shared; largest share PR, 13 of 41 locators (KW 10, J 10, NY 8; KW unread); contents compared with PR (sections 1–8) and J (sections 1–7): independent, the order Hecke action, mixed Homs, equivalence being forced by the *Needs* lines of §§1.4, 2.4 and 3.1; the contents of [KW] could not be read.

Research link: the targets are the Kazhdan–Wenzl classification (1993) with the determinant scalar corrected by Pinzari–Roberts (2011, §8), as restated and realized by compact quantum groups in Neshveyev–Yamashita (2015); Jordans (2014) is its C*-case. Rests on NY, PR and J as read.

Scope: mainstream mathematics — Kazhdan–Wenzl, Adv. Soviet Math. 16 Part 2 (AMS, 1993), from the README only; Neshveyev–Yamashita, J. Math. Soc. Japan 67 (2015); Pinzari–Roberts, Comm. Math. Phys. (2011, DOI on arXiv); Jordans, Int. J. Math. 25 (2014); the last three verified on their arXiv records. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [KW] Kazhdan–Wenzl, Adv. Soviet Math. 16 (2): not read (no open copy); Proposition 4.2, Theorem 4.1, Proposition 3.1, Proposition 2.2 b) and Proposition 5.1 are checked only through Jordans §§5–7, Pinzari–Roberts §8 and Neshveyev–Yamashita's introduction. [J] Remark 7.6 numbers the erroneous statement Proposition 5.2, where [PR] and [NY] say Proposition 5.1; which is right could not be settled.
- Whether the headline of §1.4 could be written against `TauCeti.tensorMultiplicity` for `sl_N` without a long encoding was decided by reading the definition's hypotheses, not by writing the statement.

## Source issues

- **Error** in KW at Proposition 5.1 and p. 135 (as reported by PR §8, p. 20, NY footnote 1 and J Remark 7.6; KW itself not read): the source says the twist of an sl(d)-category is a d-th root of unity; it should be that its d-th power is `μ^(d(d−1))`, `μ² = q`; affects a stated result; corrected in print at PR Lemma 8.1, p. 21.
- **Misprint** in PR at §8, first paragraph, p. 20: the source says `qa − (I − a)` satisfies the relations of its `H_n(q)`, whose eigenvalues would be `q`, `−1`; it should be an element with eigenvalues `1`, `−q`, as its §3 relation `g² = (1 − q)g + q` requires; affects nothing.

## For the human reviewers

- Not tested: [KW], the source of the main theorem (10 of 41 locators), could not be read; §§1.1–1.4, 2.4 and 3.1–3.2 are supported only through NY (introduction), PR (§8) and Jordans (§§5–7).
- Scope: the classification as stated differs from the printed [KW] statement by the corrected determinant scalar (NY footnote 1, PR §8, J Remark 7.6); the README follows the correction.
- Order: §§2.3, 4.1 and 4.2 need SUTypeUnitaryReconstruction, an open pull request by the same author; this roadmap merges after it.
