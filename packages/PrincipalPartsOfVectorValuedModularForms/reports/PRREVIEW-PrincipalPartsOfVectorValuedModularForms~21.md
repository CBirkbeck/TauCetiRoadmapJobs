# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 030f8b8)

**Verdict:** accepted

**Summary.** Accepted: no finding. The seven sections added since the last reviewed head (§§1.2e, 2.1b, 2.1c, 2.1d, 2.2a, 4.2a and the changed module table) were recomputed by hand and against their sources, and each statement holds as written; the unchanged sections and the Lean file stand. There are three small corrections (an unresolvable citation, two supplier pointers, one sentence missing from the description) and two format notes, none blocking. Two points are left for the human reviewers: the merge order relative to the open revision that defines the cited ModularCovariantDifferentialEquations §3.6, and an estimate that an open consumer roadmap also states.

## C01 — "Knopp–Mason2009 Theorem3.11" in §1.2e cannot be found from this README

§1.2e (line 285) names its high-weight existence input as "Knopp–Mason2009 Theorem3.11" and mentions "theorem3.13", but the References list no work by Knopp and Mason, so a reader cannot tell which of their papers is meant. The paper is Knopp and Mason, *Logarithmic vector-valued modular forms*, arXiv:0910.3976v1; there Theorem 3.11 (§3.4) gives, when `ρ(S²)=±I` and the eigenvalues of `ρ(T)` have absolute value one, a holomorphic form of large weight with linearly independent components, and Theorem 3.13 is the free-module theorem, as §1.2e says. Add that entry to the References, with those two hypotheses. Candelori–Franc is cited in full inside §2.2a; a References entry for it would complete the list.

## C02 — The supplier contracts do not list the two suppliers the new sections add, and one pointer names the wrong section

`## Exact supplier contracts` is where a reader looks for what each supplier is assumed to give, and it says nothing of CertifiedFourierApproximation §1.1 (consumed in the Needs of §2.1d, line 637) or of ModularCovariantDifferentialEquations §3.6 (consumed in §1.2e, line 314): only §§2.2, 3.1 and Layer 4 of the latter appear (lines 1586–1588). Add one sentence for each: the first supplies the bound of a Fourier coefficient on a period by a pointwise bound of the function; the second a weight-k frame with actual weakly holomorphic columns and determinant not identically zero, under semisimple unit-circle `ρ(T)` and `ρ(-I)=(-1)^k I`.

In the same Needs line, "CertifiedFourierApproximation §1.1's pointwise coefficient bound and exact period-origin/real-shift adapter" reads as if §1.1 held that adapter. It does not: §1.1 states the bound on `[0,w]` for an unshifted period integral, and the real shift `e(ατ/w)` is treated in its §1.3. Say that the adapter (period `[-1/2,1/2]`, gauge `exp(-2πi r_j x)`) is this section's own, or cite §1.3 for the shift.

## C03 — The description does not say that §2.1d adds CertifiedFourierApproximation as a supplier

The paragraph of the description on §2.1d lists what the section does not use but not the new supplier it does use. The description names every other supplier change (the frame of §1.2e from the open revision of ModularCovariantDifferentialEquations, the Candelori–Franc source of §2.2a). Add: "§2.1d consumes CertifiedFourierApproximation §1.1 (on main) for the coefficient bound."

## N01 — Several new sentences describe the state of the work rather than the mathematics

§1.2e, lines 282–283 ("an open supplier from the original MLDE roadmap, not an already proved Tau Ceti theorem"), §2.1b, lines 496–498 ("supplied by the existing native carrier workstream", "additional unproved targets"), §2.1c, line 549 ("the original IndexFormula DAG"), and the closing "remain unproved" sentences of §§2.1d, 2.2a and 4.2a will be out of date after the next merge. Saying what is consumed and from which section is enough; "MLDE" is also not expanded anywhere.

## N02 — Missing spaces make some locators and one sentence hard to read

"Theorem3.11", "theorem3.13", "Theorem5.5(i)", "Remark5.6", "Theorem3.7", "Section2.1a", "weight12"; and in §2.2a, lines 759–760, "the graded basis1 gives the weak generator1" reads as indexed names where "the graded basis {1} gives the weak generator 1" is meant.

## Questions for the author

- §2.2a fixes an arbitrary exponent λ, including integer shifts that differ between coordinates (for trivial rank two, λ=(1,−1)). Candelori–Franc's Remark 5.6 says the free-module theorem holds for every bundle `V_{0,L}(ρ)`, "not just" the standard choice, while their Definition 3.8 takes the eigenvalues of L in one half-open interval of length one. Their proof (splitting on P(4,6)) appears to apply to any logarithm L for which the extension is built, as in their Theorem 3.4 with arbitrary t; is that the reading intended, and should §2.2a say that the remark is used beyond Definition 3.8? What stopped me: the remark does not state its range of L. On λ=(1,−1), trivial rank two, the conclusion holds (the module is `Δ·M ⊕ Δ⁻¹·M`).

## Previous findings

- none: the previous report, of `8e694e0`, had no finding, no small correction and no format note. Its accepted statements were read again at this head; the Lean file is byte-identical to the one it read.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.1 principal-part map, kernel `M^(λ+I)` | scalar 1, k=0, λ=0 and λ=−1 | λ=0: `P(1)=1`. λ=−1: gauge index of the constant is 1, so `P(1)=0`, 1 ∈ kernel | holds; Checks true |
| §1.2 existence of `Φ=q^η A(q)` (Gannon Thm 3.1, p. 9) | trivial ρ, k=0 | Φ=I, η=0, A(0)=I | holds; source read at p. 9–10 |
| §1.2a three-puncture system, eq. (21) | source p. 9–10 | (21) has extra apparent-pole term B; source drops it for finite-order monodromy; residue at ∞ `−A₀−A₁` | README states the special case only; matches |
| §1.2d normalization `P_ηF=p` | identity recomputed | `q^(-η)Θa(J)=q^(-m)B a = p − q^(-m)B(h−a)`, last term `O(q)` | holds |
| §1.2e frame alternative | supplier §3.6 at its open head; K–M Thm 3.11 | supplier gives weight-w columns, det ≢ 0, unit-circle semisimple T; identity `C a(J)=p−C(h−a)` | holds; cites what is stated |
| §2.1 index `−Trλ+c` (Gannon Thm 3.2, (24)–(25), p. 11) | trivial k=0, λ=0,1; trivial k=2, λ=0 | k=0: c=0, indices 0, −1 (ker 0, coker 0 resp. 1). k=2: c=1/6−1/2−2/3=−1; image misses constants | agrees both sides |
| §2.1a injectivity for `min Re λ ≥ max(0,(k+d−1)/12)` | d=1, k=12, λ=1 and λ=0 | B=1; λ=1: kernel = weight-12 cusp forms of order ≥2 = 0; λ=0: kernel ∋ Δ | holds; bound sharp here |
| §2.1b six-term sequence | exactness at ℂ and at both cokernels; trivial k=0, λ=0→1 | `R_jC_j=id`; index drops by 1; old kernel 0, so P₁ misses the constant | holds; Check true |
| §2.1c finite kernel, terminating shifts | reindexing | key kernel = `ker P_(λ+b)`=0 so `dim ker ≤ Σb_j`; `J^(m−1)H` has leading gauge degree 1 | holds; matches Gannon p. 12 bound |
| §2.1d cutoff `L_S` | k=0 trivial; k=12 trivial; τ=x+i/2 | `|τ|∈[1/2,1/√2]`, `Im(−1/τ)∈[1,2]`; k=0: σ=1, L_S=2; k=12: σ=4096, L_S=4, b=3, Δ seen at n=1 | contraction strict; holds |
| §2.2 free `ℂ[J]` basis (Gannon Thm 3.3(a), pp. 13–14) | trivial k=0, Λ=0 | Ξ=I, `M!=ℂ[J]` | holds |
| §2.2a graded freeness and scalar normal form | v even, v=2; C–F Thm 5.5(i), Rem 5.6 | `2a+3b mod 6` takes each residue once; v=2: (a,b,c)=(2,1,−1), `E₄²E₆/Δ`; parity `k_i≡k` | holds; source read pp. 14–15 |
| §2.4 matrix criterion (Gannon Prop 3.1, p. 13) | Λ=0, trivial rank 2, ℓ=(1,−1); ℓ=0 | one row (1;m=1), one column (2;n=0), entry 0: singular; ℓ=0: empty, bijective | matches source ranges `0<m≤ℓ_i`, `0≤n<−ℓ_j` |
| §2.5 recurrence (Gannon (32), (36)) | n=0, n=1; control H=Λ=diag(0,2) | `H₀=Λ`; `H₁=−2k+χ+2k+[Λ,χ]`; n=1 gives `C₁=χ`; (2+0−2)a=0 | consistent |
| §3.1 pairing (Gannon proof of Thm 3.5, p. 22) | rank-two λ=(1,−1), p=(1,0) | dual form `−DJ` in first slot, gauge-0 coefficient ≠0, pairing ≠0 | holds; bilinear, n=0 included |
| §3.2 duality and (51) | trivial rank 2, λ=(1,−1) | ker and coker both dimension 1; `c(ρ*,2−k)=−d−c` | agrees with source (50)–(51) |
| §3.3 cusp specialization | trivial k=−10 | obstruction space = weight-12 cusp forms ∋ Δ; `q⁻¹` pairs with coefficient 1 | holds |
| §4.2 table and §4.2a key | trivial k=0, λ=0, N=0 and N=1 | L_S=2, U=1, key indices 0..1 (count 2 = `R_N^S`); N=1 adds n=−1, separates J from 1 | holds |
| §4.4 Sturm key and transport example | n=1, k=0, m=1; C=[[1,1],[0,1]], λ'=(−2,0) | K=12, B=1, h=Δ; derived bounds (1,−1); `a'_0(0)=0`, `a'_0(1)=a'_1(−1)` exclude (J²,0), (J,0) | holds |
| §4.5 covariance tests | anti-action; n=1, λ=1 | `A_(γδ)=A_δA_γ`; `A_γD=Dρ(γ)^T`; s=2>B=1 forces h=0 | holds |
| §4.6 finite-index kernel | as in the previous round (Γ(2), θ₂⁴) | B=floor(2·6/12)=1; order-1 form needs endpoint B | stands |
| Lean headlines 1–5 | trivial d=1, k=0 and k=2 in the Lean definitions | `alphaOne`: ker(2·id)=0 resp. ker(0)=1; `beta 2`=0 resp. 1; constant 0 resp. −1 | equals README c |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2e, module table | ModularCovariantDifferentialEquations §3.6 | only at the head of its open revision (named in the description) | yes | weight-w columns, det ≢ 0, semisimple unit-circle T, `ρ(-I)=(-1)^w I` |
| §2.1a, §2.1, module table | ModularCovariantDifferentialEquations §§2.2, 3.1 | main | yes | value span; Wronskian and multiplier |
| §2.1a | VectorValuedModularFunctions §1.2; ModularFormsPartII §7.3 | main | yes | central compatibility on the value span |
| §2.1d | VectorValuedModularFunctions §§1.1, 2.1 | main | yes | holomorphic specialization; fixed cusp expansion in the periodic gauge |
| §2.1d | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | main | yes | carrier and expansion |
| §2.1d | CertifiedFourierApproximation §1.1 | main | yes for the bound | the shift adapter is not in §1.1 (C02) |
| §4.2, §4.3 | VectorValuedModularFunctions §§2.2, 3.2, 4.1–4.2; ModularCovariantDifferentialEquations Layer 4 | main | yes | unchanged |
| §1.2c–§1.2d, §3.1 | FuchsianOrbifolds §§1.2, 6.1–6.4; ModularForms §10B; ComplexComparisonPartII §C5.6 | main | yes | unchanged; C5.6 convention `exp(−2πi a)` confirmed |

- Source locators checked against the text: 15 in Gannon (Lemma 3.1 pp. 8–9; Thm 3.1, (21), (22) pp. 9–10; (23), Thm 3.2, sketch pp. 10–12; Prop 3.1 p. 13; Thm 3.3, (32) pp. 13–14; (36) and criterion p. 15; Prop 3.4, Thm 3.5, (50)–(51) pp. 21–23), 3 in Candelori–Franc (Thm 3.7 p. 9, Thm 5.5(i) p. 14, Rem 5.6 p. 15), 2 in Knopp–Mason (Thms 3.11, 3.13).
- Library declarations opened at the pins: 36 names of §§1.2d, 2.1a, 4.4–4.6 and the supplier contracts, all present in the files named (`SpecialLinearGroup.SL2Z_generators` is in `Mathlib/LinearAlgebra/Matrix/FixedDetMatrices.lean`); `sturm_bound_finiteIndex_SL2Z` has the hypothesis `((k*Γ.index).toNat/12) < order` as §2.1a quotes.
- Cross-roadmap citations resolved: 9 roadmaps, all sections found (table above).
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: eight `sorry` warnings, no error, no `set_option`. One-tactic probe on a copy (`rfl`, `simp`, `infer_instance`, `trivial`, an anonymous-constructor `exact`): none of the eight closes. Elaborated signatures compared with the README: no binder lost, nothing changed.
- Downstream use: index theorem, 6 clauses: representation and central sign → Conventions, `CentralCompatible`; diagonal T and exponent → `Exponent`; weak-form space → QSeries §§8.1, 8.4a, `NativeWeak`; principal-part map → §1.1, `principalPart`; finiteness → §§2.1a–2.1c; constant c → Conventions, `ellipticIndexConstant`.
- Downstream use: cokernel duality, 5 clauses: contragredient and dual exponent → §3.1; dual space `M^(-λ)_(2−k)(ρ*)` → `HolomorphicWeak`; pairing → §3.1, `obstructionPairing`; vanishing on the image → §3.1 with ModularForms §10B; perfectness → §3.2 with §§2.1–2.2.
- Downstream use: free `ℂ[J]` basis, 3 clauses: scalar J → `TauCeti.ModularForm.j`; chosen bijective exponent → §§2.1b–2.1c; generators and uniqueness → §2.2 (alternative provider §2.2a).
- Automatic checks: one about wording flagged (set aside below); a bare `import Mathlib` noted, not raised.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations (main and its open revision), ModularRepresentationCertificates, CertifiedFourierApproximation (main) and CertifiedModularFunctionComputation (open); one object shared: the estimate "S-law at height 1/2 plus a geometric Fourier tail bounds the horocycle supremum", which the open CertifiedModularFunctionComputation §§1.1–1.3 states for k≥0 with retained coefficients and §2.1d states with none retained and every integer k. Owner: this roadmap, which the other consumes (it cites §2.5 here); the citation is owed by the consumer, nothing changes here. The vector-valued free-module theorem of §§2.2–2.2a is stated in no other roadmap.

Source independence: 11 passages compared with 3 sources (Gannon2013, Candelori–Franc, Knopp–Mason), none shared; largest share Gannon2013, 27 of 31 locators; contents compared with Gannon2013 §§3.1–3.5: independent (Layer 1 joins its §3.1 with the map of §3.2, Layer 2 joins §§3.2–3.3, §3.4 is not used, Layer 4 and §§2.1a–2.1d, 4.2a are the roadmap's own; the order 1 → 2 → 3 is forced by the Needs lines of §§2.1 and 3.2).

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); §2.2a uses the free-module theorem of Candelori–Franc (2015), §1.2e the existence theorem of Knopp–Mason (2009). Gannon p. 23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the sources as read.

## Not verifiable

- Röhrl, Bolibruch, Kimura, Levelt (Gannon's [30], [7, 8], [16], [20]): not read; §§1.2a–1.2b were checked against Gannon's proof of Theorem 3.1 only.
- Bantay–Gannon, in preparation (Gannon's [6]): unpublished; the complete proofs of Theorems 3.2 and 3.3 could not be read.
- Candelori–Franc, the proof of Theorem 5.5 (their Theorem 4.7 and the GAGA input): the statement and Remark 5.6 were read, the proof was not checked.
- The description's statement that the hosted build passed for this head: the linked run was not opened; the file was elaborated locally at this head instead, without error.

Automatic checks set aside as false positives: the wording scanner flagged "finite integer catalogue" in §§4.2a, 4.4 and 4.6 as process residue; there the phrase means a finite list of integer candidates, a mathematical object.

## Source issues

- **Error** in Gannon2013 at the proof of Theorem 3.1, p. 10: the source says the monodromy at z=0 and z=1 has order 2 and 3; it should be order 3 at z=0 and 2 at z=1 for z=J/1728; affects the proof.
- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p. 10: the source defines the final matrix with the unnormalised J and the factor J−1; it should use J/1728 and J/1728−1 (or J−1728); affects the proof.
- **Misprint** in Gannon2013 at the proof of Proposition 3.4, p. 22: the source says the derivative of J has a simple pole at i; it should be a simple zero, as the displayed formula shows; affects nothing.
- **Error** in Candelori–Franc (arXiv:1506.09192v2) at Theorem 3.7, p. 9: the source gives the logarithm of a Jordan block with m-th superdiagonal entry (−1)^(m+1) λ^(−m); it should be (−1)^(m+1) λ^(−m)/m; affects nothing.

## For the human reviewers

- Merge order: §1.2e cites ModularCovariantDifferentialEquations §3.6, which main lacks; only that roadmap's open revision by the same author defines it (README lines 280, 314, 1497, 1524). The description names the revision as merging first.
- Scope: the open CertifiedModularFunctionComputation §§1.1–1.3 states the horocycle estimate that §2.1d here states in its no-retained-coefficient case; that roadmap consumes this one, so the citation would be added there.
- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so and plans the full proofs itself (§§2.1a–2.1c).
- Scope: Layer 4 and §§2.1d, 4.2a state no source theorem; they are derived in the README from the S-law, the native Sturm bound and linear algebra.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none read by this review; the README lists them as external proof obligations.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
