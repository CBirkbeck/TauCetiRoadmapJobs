# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 3c6be32)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: two inputs of the routes added since the last review have no provider. The weak meromorphic frame of §1.2f is neither a target of this roadmap nor a cited section, and the finiteness of coherent cohomology used by the coherent-bundle route of §2.1 is named only in words. The mathematics of the new passages was recomputed and no false statement was found; the previous review had nothing open. There are two small corrections and two format notes, none blocking, and the questions for the human reviewers concern the Röhrl translation and the sources not read.

## R01 (P2) — Two inputs of the new routes have no provider: the weak meromorphic frame of §1.2f and the finiteness of coherent cohomology in the coherent-bundle route of §2.1

An implementer of either route cannot tell whether these inputs are theirs to prove or someone else's, and no section of any roadmap is named for them, so the conclusions drawn from them (the actual weak frame Θ for a general complex semisimple T; finite kernel and cokernel by the coherent route) rest on nothing the plan owns.

In §1.2f the paragraph on the weak frame (line 484) says "消費或證明下列 weak supplier", its *Needs:* line (line 528) lists "weak meromorphic-frame／共同 certainty supplier", and the dependency section (line 1950) has the edge "Röhrl weak meromorphic-frame/certainty supplier → Existence weak Θ"; the table of proposed modules lists that frame among the predecessors of `Existence.lean`, not among its targets. The only thing named for it is Röhrl's paper, and a paper is not a supplier. I searched the roadmaps on main: none states the existence of a meromorphic matrix with prescribed monodromy on `P¹∖{0,1,∞}`; ComplexComparisonPartII §C5.6 and §C1.9 state the ingredients, and the subsection "Logarithmic-bundle supplier and actual holomorphic clearing" of this README already derives the frame from them. The smallest change: say in §1.2f that the weak frame (B meromorphic on the cover, `det B` not identically zero, left monodromy µ, a common logarithmic gauge at each puncture) is a target of this section, proved by the logarithmic-bundle route from ComplexComparisonPartII §C5.6 and §C1.9 or by the Röhrl route; replace "消費或證明" and "supplier" in the *Needs:* line and the dependency edge accordingly, and list the frame among the targets of `Existence.lean`.

In the coherent-bundle route of §2.1, the *Needs* paragraph (line 675) asks for "獨立 finite proper coherent H⁰/H¹ theorem" and the next sentence calls the geometric inputs "待供應的 roadmap 契約". ComplexComparisonPartII §C1.6 states that every `H^q(T, F)` of a coherent analytic module on a compact complex space is finite dimensional, and §C1.9 (ii) compares algebraic and analytic coherent cohomology on a closed subscheme of projective space. Cite §C1.6 (with §C1.9 (ii) when E is taken algebraic) in place of the unnamed theorem, and drop "待供應": what the supplier sections state is cited, and the lattice, section and finite-jet dictionary is this section's own target, as the paragraph above it already says.

## C01 — The supplier contracts still describe ComplexComparisonPartII as used by §1.2a only

In `## Exact supplier contracts`, the paragraph "Logarithmic extension" (line 2041) says "Section 1.2a consumes this extension on P¹\{0,1,∞}". At this head §1.2f (the logarithmic-bundle route) and the coherent-bundle route of §2.1 also consume §C5.6, and both consume §C1.9 `projectiveComplexGaga` (ii), which the contracts do not list at all. Add: "Sections 1.2f and 2.1 also consume §C5.6, together with §C1.9 (ii) for the algebraization of the logarithmic bundle and the comparison of coherent cohomology (and §C1.6 for its finiteness)".

## C02 — Two new *Needs* lines cite FuchsianOrbifolds without a section

The *Needs:* line of §1.2f (line 529) and the *Needs* paragraph of the coherent-bundle route in §2.1 (line 671) cite "FuchsianOrbifolds 的 normalized J、elliptic charts 與 cusp coordinate" and "FuchsianOrbifolds 的 normalized quotient／elliptic／cusp chart" with no section. §1.2c and the supplier contracts already give them: §§1.2 and 6.1 for the elliptic charts and stabilizer orders, §§3.4–3.5 for the cusp coordinate, §§6.2–6.4 for the coordinate J. Write those numbers in the two lines.

## N01 — The new passages narrate their own state

The text added to §§1.1, 1.2a, 1.2b, 1.2f, 2.1 and the references records what was read and when, and what is not yet done: a pull-request number of the library ("候選 native PR #57336", line 126), a commit of Tau Ceti's main branch that is not the pinned one (line 106; the three declarations named there do exist at the pinned Tau Ceti, in `TauCeti/NumberTheory/ModularForms/QExpansion/Growth.lean` and `Laurent.lean`, with the hypotheses the paragraph gives), "已讀", "尚未取得", "has not been independently read here", "精確名稱0hits", and a page of a PDF file ("PDF17", line 468). A README states the targets, their inputs and their locators; the reading record belongs in the pull request's description. Citing the declarations by name and file alone, and each source by its own numbering, would do.

## N02 — New passages are in Chinese inside an English README, and some run words together

The paragraphs added to §§1.1, 1.2b, 1.2f and 2.1 are written in Chinese while the rest of the README is in English, and in the last paragraphs of "Logarithmic-bundle supplier and actual holomorphic clearing" (lines 558–568) the English words have lost their spaces ("actualretainedT gauge", "removedopen", "holomorphicidentity"). One language throughout, and the spaces restored, would let the same reader follow the whole section.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.1 principal part and the three library theorems named | constant 1 at λ=0 and λ=−1; the statements at the pin | `P_0(1)=1`, `P_{−1}(1)=0`; growth ⇒ `MeromorphicAt (cuspFunction h f) 0`; `HasSum` eventually; equality iff eventual equality | true; hypotheses as the README gives them |
| §1.2a inverse-frame adapter | `U'=BU`, `U^loop=U M⁻¹`, `Y=U⁻¹` | `Y'=−U⁻¹U'U⁻¹=−YB`; `Y^loop=(UM⁻¹)⁻¹=MY` | true; residues change sign |
| §1.2a source: one diagonalizable local monodromy suffices, any rank | `M₀³=I`, `M₁²=I` | minimal polynomial divides `X^m−1`, square-free over ℂ | true; Bolibrukh §1.1 says so, referring to its [9] |
| §1.2b local frame (Bolibrukh Props 2.2, 2.3) | `T_i=U_i u^{A_i}u^{E_i}`, `T=T_iC_i⁻¹`, A, E commuting | `T⁻¹=C_i u^{−A_i−E_i}U_i⁻¹`; Fuchsian iff `det U_i(a_i)≠0` | true; both propositions and proofs are in the source |
| §1.2b direct log-free argument | `g=exp(−λ Log u)f`, `δ*f=ξf`; `T=U u^L` | deck factor `ξ·exp(−2πiλ)=1`; modulus `r^{−Re λ}exp(Im λ·θ)`; `R U(0)=U(0)L`; equal `n_j+λ_j` forces equal λ, n | true; kernel of `U(0)` contradicts the adapted basis |
| §1.2c pullback; source corrections | `J(ξ₆)=0`, `J(i)=1728`; trivial ρ, k=0 | z=0 has order 3, z=1 order 2; Φ=I, η=0 | true; Gannon p. 10 has the orders reversed and writes `Ψ(J)`, `J−1` |
| §1.2e initial surjectivity from a weak frame | `C=q^{−m}B`, `h=B⁻¹q^m p`, `F=G a(J)` | `q^{−η}F=C a(J)=p−C(h−a(J))=p+O(q)` | true; `P_ηF=p` |
| §1.2f weak frame, finite apparent poles, clearing | `B(αx)=µ(α)B(x)`; `(1/z)(0):=0` times z | `B⁻¹` continues to `B⁻¹µ⁻¹`; pole set deck-invariant, discrete, no accumulation at punctures; product is 1 off 0 and 0 at 0; `det Θ=P(z)^d det F` | true as derived; provider missing (R01) |
| §2.1 index and c(ρ,k) | trivial k=0, k=2; η⁻⁴ multiplier k=0 | c=0; `1/6−1/2−2/3=−1`, index at λ=0 is 0−1; `−1/2−2/3=−7/6` | true; agrees with Gannon (25) and p. 11 |
| §2.1 coherent-bundle route | E with degrees ≥1; `E((N+1)∞)`; `Q_N` | sections of degrees ≥−N; `dim H⁰(Q_N)=d(N+1)=dim PP_N`; `ker δ=range P_λ` | true as derived; finiteness uncited (R01) |
| §2.1a injectivity bound | `B=max(0,(k+d−1)/12)`, `C>B`, span of dimension s≤d | order of `W^12` ≥ `12sC > s(k+s−1) = K/12`; for K<0, `12sC>0` | true; Δ shows equality cannot suffice |
| §2.1b one-entry sequence | scalar trivial k=0: `P_0`, `P_1` | `P_{λ+e_j}F=C_j(P_λF)+a(1)e_j`; `R_jC_j=id`; `P_1` misses the constant, old kernel 0 | exact at each term; index drops by one |
| §2.1d S-law cutoff | `τ=x+i/2`, `|x|≤1/2`; k<0; trivial k=0 | `|τ|²∈[1/4,1/2]`, `Im(−1/τ)≥1`, `|τ^{−k}|≤max(2^k,√2^k)`; σ=1, `log(1/(1−e^{−π}))/π≈0.014`, `L_S=2` | true; strict contraction gives M=0 |
| §2.4 finite matrix criterion | Λ=0 trivial rank two, ℓ=(1,−1); ℓ=0 | rows `0<m≤ℓ_i`, columns `0≤n<−ℓ_j`; one entry, equal to 0; empty matrix | true; matches Gannon Prop. 3.1 |
| §2.5 recurrence | `Ξ=q^ΛC`; n=1; `H=Λ=diag(0,2)` | `H_0=Λ`; `H_1=χ+[Λ,χ]` (`−2k+2k`); `f_1=−240−24+264=0`; `C=I+aq²E_{12}` solves for all a | true; `J_2007=J−744`, `Λ_2007=Λ+I` checked |
| §3.1 pairing and scalar weight two | `ω=E₄²E₆/Δ` | constant term of `(q^λp)^tY` is `Σ p(n)^t b(−n)`; ω has orders 1 at i, 2 at ρ; `Dj=−ω` | true |
| §3.2 duality | trivial rank two, λ=(1,−1) | kernel and cokernel of dimension 1; `c(ρ*,2−k)=−d−c(ρ,k)` | true; source says "pole" where the factor has a zero |
| §4.2 table, native scalar row | supplier's bound | `B=((k+12m)·index).toNat/12`, interval `−mL≤ℓ≤B−mL` | agrees with VectorValuedModularFunctions §§4.1–4.2 |
| §4.2a finite key | λ=0, N=0, trivial | `U_j=L_S−g_j−1`, count `max(0,L_S−g_j+N_j)`; key indices 0, 1 | true; constant detected |
| §4.4 congruence key and transport example | n=1, k=0, m=1, F=1; C=[[1,1],[0,1]], λ'=(−2,0), N=(0,1) | h=Δ, B=1, coefficient 1 at degree one; `L'=(1,−1)`; `(J²,0)`, `(J,0)` excluded, `(0,J)↦(J,J)` | true |
| Headlines in `Suggested.lean` (five) | d=1 trivial, k=0 and k=2 | `alphaOne`: 0, 1; `beta 2`: 0, 1; `ellipticIndexConstant`: 0, −1; pairing index m ↔ `q^{−m}` with `b(m)` | signatures agree with README §§2.1, 2.2, 3.2 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2f, logarithmic-bundle route | ComplexComparisonPartII §C5.6 | yes, on main | yes: `CanonicalLogExtension` for every finite-rank local system, monodromy `exp(−2πi Res)` | sign convention as the README says |
| §1.2f, logarithmic-bundle route | ComplexComparisonPartII §C1.9 | yes, on main | yes: `projectiveComplexGaga` (ii), coherent equivalence on a closed subscheme of projective space | not in the supplier contracts (C01) |
| §1.2f *Needs* | FuchsianOrbifolds (no section) | §§1.2, 3.4–3.5, 6.1–6.4 exist | yes | sections missing in the line (C02) |
| §2.1 coherent-bundle route | ComplexComparisonPartII §C5.6, §C1.9 | yes, on main | yes for extension and comparison; finiteness is §C1.6, not cited | R01 |
| §2.1 coherent-bundle route | FuchsianOrbifolds (no section) | as above | yes | C02 |
| §1.2c | FuchsianOrbifolds §§6.2–6.4, §§1.2, 6.1 | yes, on main | yes: descent of `j`, degree one, `jBiholomorph` with `ρ ↦ 0`, `i ↦ 1728`; cyclic disc chart `u ↦ uᵐ`; stabilizer orders 3 and 2 | — |
| §2.1 | ModularCovariantDifferentialEquations §§2.2, 3.1 | yes, on main | yes: derivative-stable value span of dimension s with independent coordinates; Wronskian not identically zero | — |
| §2.1a | ModularCovariantDifferentialEquations §§2.2, 3.1 | yes, on main | yes: W holomorphic, weight `s(k+s−1)`, character the determinant of ρ on U, finite principal parts, nonzero for independent coordinates | — |
| §2.1a | ModularFormsPartII §7.3 | yes, on main | yes: `IsVectorValuedForm` with `ρ(−I)=1` and semisimple `ρ(T)`, the narrower case the section says it is | — |
| §2.1a | VectorValuedModularFunctions §1.2 | yes, on main | yes: value span U is ρ-stable, `ρ(−I)` acts on U as `(−1)^k`, F need not span V | — |
| §2.1d | VectorValuedModularFunctions §§1.1, 2.1 | yes, on main | yes: holomorphic exponential-growth carrier; Laurent expansion in the periodic gauge for semisimple translation, `0 ≤ Re r_j < 1` | — |
| §4.6a | VectorValuedModularFunctions §§1.3, 3.1–3.2 | yes, on main | yes: invariant positive-definite form from finite image; bounded unitary weight-zero form is an invariant constant; polar part plus exponent zero decides equality | — |
| §4.6a, alternative route | FuchsianOrbifolds §§1.5, 3.5, 4.1–4.3, 5.4, 6.1 | yes, on main | yes: descent without freeness; bounded cusp extension; compact connected quotient with analytic atlas for a cofinite group; extension to the compactification; level-one group cofinite | — |
| §1.2e (unchanged, sampled) | ModularCovariantDifferentialEquations §3.6 | yes, on main | yes: weight-w weak frame, determinant not identically zero, semisimple unit-circle T | — |
| §2.1d (unchanged, sampled) | CertifiedFourierApproximation §1.1 | yes, on main | yes: coefficient bound on `[0,w]` | centred-period adapter is this roadmap's |

Downstream use: index theorem (Gannon Theorem 3.2), 5 clauses: actual carrier → §1.1 and `ExactWeakCarrier`; central compatibility → `CentralCompatible`; exponent → `Exponent`; finite kernel and cokernel → §§2.1a–2.1c with §1.2; constant c → `ellipticIndexConstant`. Stated as `principalPart_finite_index`.
Downstream use: cokernel duality (Gannon Theorem 3.5), 4 clauses: contragredient and exponent −λ → hypotheses `hcontra`, `hvalue`; dual space → `ExactHolomorphicCarrier`; pairing → `obstructionPairing`, §3.1; perfectness → §3.2. Stated as `principalPart_cokernel_duality`.
Downstream use: free `ℂ[J]` basis (Gannon Theorem 3.3(a)), 3 clauses: scalar J → `TauCeti.ModularForm.j`; generators and closure → §2.2; uniqueness → §2.2. Stated as `polynomial_fundamental_basis`.

- Previous review (of `abdd988`): no finding, no small correction, no format note; nothing to recheck.
- Source locators checked against the text: 19 (Gannon 13, Bantay–Gannon 1, Bolibrukh 4 in the Russian original, Knopp–Mason 1).
- Library declarations opened at the pins: 9 in Tau Ceti (`QExpansion/Growth.lean`, `QExpansion/Laurent.lean`, `SturmBound.lean`); 14 more located by name and file.
- Cross-roadmap citations resolved on main: 24 sections of 8 roadmaps; none missing.
- Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: eight `sorry` warnings, no error; the file is unchanged since the previous review, so the elaborated types were not compared again one by one. Padding decided by reading: none of the eight admitted theorems closes in one tactic.
- Automatic checks: one about wording set aside (below); a pull-request number in the README is N01. No file outside the folder changed.
- The pull request's text against this head: it says that only the README changed and describes the routes of §§1.2f and 2.1 as the head has them; nothing contradicted.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations and ModularRepresentationCertificates on main and the open CertifiedModularFunctionComputation; the invariant-constant theorem is owned by VectorValuedModularFunctions §§3.1–3.2 and cited; the compatible-weight weak frame by ModularCovariantDifferentialEquations §3.6 and cited; the S-law cutoff of §2.1d is owned here and cited by CertifiedModularFunctionComputation; nothing else shared.

Source independence: 10 passages compared with 4 sources (Gannon2013, BantayGannon2007, Bolibrukh 1990, Knopp–Mason 2009), none shared beyond formulae; largest share Gannon2013, 27 of 49 lines that name a source; contents compared with Gannon2013 §§3.1–3.5: independent (Layers 1–3 follow the order existence, index, basis, duality that the *Needs* lines force; §§1.2e, 1.2f, 2.1a–2.1d, 2.2a and Layer 4 have no counterpart there). Röhrl 1957 could not be read.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); §1.2e uses Knopp–Mason (2009), §2.2a Candelori–Franc (2015), §§1.2a–1.2b Bolibrukh (1990). Gannon p. 23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the sources as read.

## Not verifiable

- Röhrl 1957 (Theorem I, §§1–4) and its erratum on p. 472: both DOIs resolve to a paywalled publisher; the translation the README read was not fetched. The statements §1.2f attributes to them were not checked.
- Bolibrukh 1990, printed pages of the English translation (pp. 2, 3, 4–6, 8–13): only the Russian original was read (MathNet); the content at §§1.1, 2.1–2.2 agrees, the English page numbers were not checked.
- Arnol'd–Il'yashenko 1985, Levelt 1961, Coddington–Levinson, Kimura, and Gannon's [6] "in preparation": not read; the README says the same.
- The description's statement that the hosted build passed for this head: the linked run was not opened; the file was elaborated locally without error.

Automatic checks set aside as false positives: the wording scanner flagged "finite integer catalogue" in §§4.2a, 4.4 and 4.6 as process residue; there the phrase means a finite list of integer candidates, a mathematical object.

## Source issues

- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p. 10: the source says the monodromy at z=0 and z=1 has orders 2 and 3, attached to i and ξ₆; it should be orders 3 and 2, since `J(ξ₆)=0` and `J(i)=1728`; affects the proof.
- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p. 10: the source says the final matrix is built from `Ψ(J)` with factors `J^m (J−1)^n`; it should be `Ψ(J/1728)` with `(J/1728)^m (J/1728−1)^n`; affects the proof.
- **Misprint** in Gannon2013 at the proof of Proposition 3.4, p. 22: the source says the weight-two prefactor has a simple pole at i; it should be a simple zero, which cancels the pole of the inverse matrix; affects nothing.

## For the human reviewers

- Licence: §1.2f rests on an English translation of Röhrl 1957 by L. Meinke hosted at UCSB, marked subject to correction (README lines 466–467, 2119); its host and status were not classified, and the original is paywalled.
- Not tested: Röhrl 1957, Levelt, Arnol'd–Il'yashenko and Coddington–Levinson were not read by this review; the README lists the existence and local-form results resting on them as proof obligations.
- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so and plans the full proofs itself (§§2.1a–2.1c).
- Scope: Layer 4, §§1.2e, 1.2f, 2.1d, 4.2a and 4.6a state no source theorem; they are derived in the README from supplier sections, library declarations and linear algebra.
- Scope: the README is now partly in Chinese (the passages added to §§1.1, 1.2b, 1.2f, 2.1 and one reference entry), the rest in English.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
