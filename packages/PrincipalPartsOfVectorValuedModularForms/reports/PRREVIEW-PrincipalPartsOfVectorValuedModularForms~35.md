# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 3bbff58)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review (the weak meromorphic frame of §1.2f is now a target of that section, and the coherent-bundle route of §2.1 cites ComplexComparisonPartII §C1.6 and §C1.9(ii)), and a full recomputation of the statements found nothing false. There are one small correction and one format note, neither blocking. The human reviewers are asked about the Röhrl translation, the unread sources and the preprint status of the main source.

## C01 — The description says only the README changes, while the pull request adds the whole roadmap folder

The description's sentence "Only README.md changes. Suggested.lean and metadata.toml are byte-identical" is true against the previous head only. Against the base, the pull request adds the roadmap: `README.md` (2256 lines), `Suggested.lean` (216 lines, 26 declarations) and `metadata.toml`, and the roadmap is not on main. A reader of the description alone cannot tell a new roadmap from a revision. Text that would be right: "This pull request adds the roadmap PrincipalPartsOfVectorValuedModularForms (README.md, Suggested.lean, metadata.toml). Since the previous head only README.md changed."

## N01 — A few sentences still read as a working record, and one heading count is out of date

"The UCSB translation by Luisa Meinke is marked subject to correction" (§1.2f, line 496) and "The available UCSB Röhrl text is a translation marked subject to correction" (References, line 2243) record which copy was read; the reference entry already gives the article and its erratum by DOI. The two paragraphs of the dependency section that begin "The optional §1.2e branch" and "The optional §1.2f branch" (lines 2045, 2052) would read better as "alternative", which is what §§1.2e–1.2f call themselves. The heading of §1.2 says "four explicit existence targets" and is followed by six subsections, 1.2a–1.2f.

## Verified sound

Previous review (of `3c6be32`), finding by finding:

- R01 (weak frame of §1.2f and coherent finiteness of §2.1 without a provider): repaired. §1.2f now opens "This section owns the weak-frame existence target" and its *Needs:* line reads "this section's weak-frame/common-log-gauge existence target"; the module table lists the construction among the targets of `Existence.lean`; the dependency edge reads "§1.2f owned weak meromorphic B/common certainty". §2.1 reads "ComplexComparisonPartII §C1.6's cartanSerreFiniteness supplies finite H⁰ and H¹" and cites §C1.9(ii) for the algebraic case; "待供應" is gone.
- C01 (contracts name §1.2a only): repaired; the paragraph "Logarithmic extension" now names §§1.2f and 2.1 with §C5.6, §C1.6 and §C1.9(ii).
- C02 (FuchsianOrbifolds without sections): repaired; both lines give §§1.2, 6.1, 3.4–3.5, 6.2–6.4.
- N01 (narration): repaired except for the two sentences of N01 above; no pull-request number, commit hash or reading log remains.
- N02 (Chinese passages, run-together words): repaired; no CJK character remains in the file.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.1 principal part; three library theorems | constant 1 at λ=0, λ=−1; declarations at the pin | `P_0(1)=1`, `P_{−1}(1)=0`; inputs: `0<h`, periodicity, eventual holomorphy, `=O[atImInfty] exp(C·im)` | true; hypotheses as the README gives |
| §1.2a special realization, inverse-frame adapter | `Y=U⁻¹`, `U'=BU`, `U^loop=UM⁻¹`; `M₀³=M₁²=I` | `Y'=−YB`, `Y^loop=MY`; `X^m−1` square-free; `A∞=−A₀−A₁` | true; Bolibrukh §1.1 gives the diagonalizable case |
| §1.2b direct log-free argument | `T=U u^L`, `B=R/u+B₀` | order-zero term: `U(0)L=RU(0)`; kernel of `U(0)` is L-stable; equal `n_j+λ_j` force equal ξ, λ, n | true; leading coefficients of one quotient step are independent |
| §1.2d normalization | `h=B⁻¹q^m p`, `F=Θa(J)` | `q^{−η}F=p−q^{−m}B(h−a(J))=p+O(q)` | true |
| §1.2f weak frame and clearing | `B(αx)=µ(α)B(x)`; `B_c=exp(L Log u)R`; `(1/u)(0):=0` | `B⁻¹↦B⁻¹µ⁻¹`; coordinate continuation `exp(+2πiL)`, horizontal `exp(−2πiL)`; product is 1 off 0, 0 at 0; `det Θ=P(z)^d det F` | true; `µ₁²=µ₀³=I` makes pullback single-valued |
| §2.1 index and c | trivial k=0, 2, 4, 6, 12; η⁻⁴ multiplier | c = 0, −1, 0, 0, 1 and index of `P_0` = 0, −1, 0, 0, 1; `−1/2−2/3=−7/6` | true; Gannon (24)–(25), p. 11 |
| §2.1 coherent-bundle route | E with degrees ≥1; `E((N+1)∞)`; `Q_N` | degrees ≥ −N, so `H⁰=W_N`; `dim H⁰(Q_N)=d(N+1)`; `ker δ=∪ range(P_λ on W_N)` | true; cokernel injects in `H¹(E)` |
| §2.1a injectivity bound | `B<C<min Re λ_j+1`, span of dimension s | order of `W^12 ≥ 12sC > s(k+s−1)=K/12`; K<0: `12sC>0` | true |
| §2.1c finite kernel, termination | b with `Re(λ_j+b_j)≥B` | kernel of the coefficient map is `ker P_{λ+b}=0`; `dim ker P_λ≤Σb_j`; `J^{m−1}H` has degree-one coefficient | true |
| §2.1d S-law cutoff | `τ=x+i/2`; trivial k=0 | `|τ|∈[1/2,1/√2]`, `Im(−1/τ)≥1`; σ=1, `log(1/(1−e^{−π}))/π≈0.014`, `L_S=2`; `b_j^S=max(0,L_S−g_j−1)` | true |
| §2.2 basis and free module; §2.2a | trivial k=0, Λ=0; v=2; λ=(1,−1) | Ξ=I; `4·2+6−12=2`, generator `E₄²E₆/Δ`; `Δ·Δ⁻¹e₁=e₁` | true; Gannon Thm 3.3(a) |
| §2.4 finite matrix criterion | Λ=0 trivial rank two, ℓ=(1,−1); ℓ=0 | one row (1,1), one column (2,0), entry 0; empty matrix; `Σmax(ℓ,0)=Σmax(−ℓ,0)` iff `Σℓ=0` | true; Gannon Prop. 3.1 |
| §2.5 recurrence | entry (i,j) of Gannon (36) | `(n+Λ_i−Λ_j)Ξ(n)_ij=Σ_{l<n}(Ξ(l)H_{n−l})_ij`; `f=1+0q`, `g=q`, `t=1−24q` | agrees with (32), (36) |
| §3.2–3.3 duality, cusp specialization | trivial rank two λ=(1,−1); scalar k=−10 | kernel 1, cokernel 1, `H=ℂ·(−DJ)e₁`; `FΔ=1+O(q)` of weight 2 is impossible | true; Gannon (50)–(51) |
| §4.1 bounded image and kernel | `0→K→W_N→R_N→0` | `dim W_N=dim K+dim R_N≤dim K+Σ(N_i+1)`; `J^m` unbounded poles | true |
| §4.2 table; §4.2a key | λ=0, N=0 trivial | `U_j=L_S−g_j−1`, count `max(0,L_S−g_j+N_j)`; indices 0, 1 | true |
| §4.3 provider table | each row against its section | Gannon §3.2, (23), Thm 3.2, §3.3, Def. 3.1 (40), Thm 3.5 at the pages given | locators correct |
| §4.4 key and transport example | n=1,k=0,m=1,F=1; C=[[1,1],[0,1]], λ'=(−2,0), N=(0,1) | B=1, `Δ` coefficient 1 at degree one; `L'=(1,−1)`; `a'_0(0)=0`, `a'_0(1)=a'_1(−1)` | true |
| §4.5 finite covariance | `f_a|γ=Σ(A_γ)_ba f_b`; λ=1 | `A_{γδ}=A_δA_γ`; `A_γD=Dρ(γ)^T`; `s=2>B=1` forces h=0 | true |
| §4.6 finite-index kernel | H=kerρ, width w | `wλ_i∈ℤ`; `B=floor(KI/12)`, no factor w | true; Sturm declarations exist at the pin |
| §4.6a strict polar comparison | invariant constant | empty strict polar part; kernel `V^ρ`; Whalen Def. 3 has a shadow term | true; Whalen Thm 1 gives an automorphic integral only |
| Five headlines in `Suggested.lean` | d=1 trivial, k=0, 2, 4, 6, 12 | `alphaOne`: 0,1,0,1,0; `beta 1`: 0,0,1,0,0; `beta 2`: 0,1,0,0,0; constant 0,−1,0,0,1 | signatures agree with §§2.1, 2.2, 3.2 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2c *Needs* | FuchsianOrbifolds §§6.2–6.4 | yes, on main | yes: descent of j with multiplicity one at the orbits of ρ and i, simple pole at the cusp, `X(1) ≃ P¹` with ρ ↦ 0, i ↦ 1728 | the `z = J/1728` rescaling is this section's |
| §1.2c *Needs* | FuchsianOrbifolds §§1.2, 6.1 | yes, on main | yes: cyclic disc chart `u ↦ uᵐ` with local multiplicity m; stabilizer orders 3 at ρ and 2 at i, giving the cubic and quadratic lifts | — |
| §1.2f owned target and *Needs* | ComplexComparisonPartII §C5.6 | yes, on main | yes: `CanonicalLogExtension` for a finite-rank local system, X smooth proper, D SNC, monodromy `exp(−2πi Res)` | — |
| §1.2f owned target and *Needs* | ComplexComparisonPartII §C1.9(ii) | yes, on main | yes: coherent equivalence and cohomology comparison on a closed subscheme of projective space | — |
| §1.2f *Needs* | FuchsianOrbifolds §§1.2, 6.1 | yes, on main | yes: cyclic disc chart `u ↦ uᵐ`; stabilizer orders 3 and 2 | — |
| §1.2f *Needs* | FuchsianOrbifolds §§3.4–3.5 | yes, on main | yes: q-coordinate; bounded and growth extension criteria | — |
| §1.2f *Needs* | FuchsianOrbifolds §§6.2–6.4 | yes, on main | yes: descent of j, multiplicity one, `X(1) ≃ P¹` | — |
| Logarithmic-bundle route | ComplexComparisonPartII §§C5.6, C1.9(ii) | yes | yes, as above | — |
| Logarithmic-bundle route | FuchsianOrbifolds §§1.2, 6.1, 3.4–3.5, 6.2–6.4 | yes | yes, as above | — |
| §2.1 coherent-bundle route | ComplexComparisonPartII §C1.6 | yes, on main | yes: `cartanSerreFiniteness`, every `H^q` finite on a compact Hausdorff second-countable space | — |
| §2.1 coherent-bundle route | ComplexComparisonPartII §§C5.6, C1.9(ii) | yes | yes | — |
| §2.1 coherent-bundle route | FuchsianOrbifolds §§1.2, 6.1, 3.4–3.5, 6.2–6.4 | yes | yes | — |
| §1.2e | ModularCovariantDifferentialEquations §3.6 | yes, on main | yes: full group, d>0, semisimple unit-circle T, `ρ(−I)=(−1)^w I`, weak frame | — |
| §2.1, §2.1a | ModularCovariantDifferentialEquations §§2.2, 3.1 | yes, on main | yes: actual value span; Wronskian and multiplier | — |
| §2.1a | ModularFormsPartII §7.3; VectorValuedModularFunctions §1.2 | yes, on main | yes | — |
| §2.1d | CertifiedFourierApproximation §1.1 | yes, on main | yes: bound on `[0,w]`; the centred-period adapter is this roadmap's | — |
| §2.1d | VectorValuedModularFunctions §§1.1, 2.1 | yes, on main | yes | — |
| §4.6a | VectorValuedModularFunctions §§1.3, 3.1–3.2 | yes, on main | yes: invariant form from finite image; bounded form is an invariant constant; polar part plus exponent zero | — |
| §4.6a alternative | FuchsianOrbifolds §§1.5, 3.5, 4.1–4.3, 5.4, 6.1 | yes, on main | yes | — |
| Conventions, §§1.1, 3.3 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, on main | yes | — |
| §3.1 | ModularForms §10B | yes, on main | yes: compact Riemann surface cohomology and residues | — |

Downstream use: index theorem (Gannon Theorem 3.2), 5 clauses: actual carrier → §1.1, `ExactWeakCarrier`; central compatibility → `CentralCompatible`; exponent → `Exponent`; finite kernel and cokernel → §§2.1a–2.1c with §1.2; constant → `ellipticIndexConstant`. Stated as `principalPart_finite_index` and `exists_bijective_exponent`.
Downstream use: cokernel duality (Gannon Theorem 3.5), 4 clauses: contragredient and exponent −λ → `hcontra`, `hvalue`; dual space → `ExactHolomorphicCarrier`; pairing → `obstructionPairing`, §3.1; perfectness → §3.2. Stated as `principalPart_cokernel_duality` and `principalPart_image_iff_dual_obstruction`.
Downstream use: free `ℂ[J]` basis (Gannon Theorem 3.3(a)), 3 clauses: scalar J → `TauCeti.ModularForm.j`; generators and closure → §2.2; uniqueness → §2.2. Stated as `polynomial_fundamental_basis`.

- Source locators checked against the text: 21 (Gannon2013 15, Bolibrukh 1990 in the Russian original 4, Whalen 2); the Bantay–Gannon equations were not reopened, §2.5 being unchanged.
- Library declarations opened at the pins: 3 with their hypotheses (`QExpansion/Growth.lean`, `QExpansion/Laurent.lean`); 9 more located by name and file (`SturmBound.lean`, `WeakForm.lean`); the citation resolver reports no library name missing.
- Cross-roadmap citations resolved on main: 30 sections of 8 roadmaps; none missing.
- Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder changes.
- Elaboration of `Suggested.lean` at the pins: eight `sorry` warnings, no error. The 26 elaborated types were compared with the README statements; none lost a binder.
- Padding probe: each of the eight admitted theorems tried with `simp`, `rfl` and `infer_instance` on a copy of the file; none closes.
- Automatic checks: one wording hit set aside (below); `import Mathlib` is a note about form.
- Roadmaps on main that mention this one (ModularCovariantDifferentialEquations, VectorValuedModularFunctions, FiniteLinearConstraintCertificates) do so as boundaries; §§1.2a and 2.5, which they name, are present.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations and ModularRepresentationCertificates on main; the invariant-constant theorem is owned by VectorValuedModularFunctions §§3.1–3.2 and cited; the compatible-weight weak frame by ModularCovariantDifferentialEquations §3.6 and cited; nothing else shared.

Source independence: 9 passages compared with 3 sources (Gannon2013, Bolibrukh 1990, Whalen), none shared beyond formulae; largest share Gannon2013, 27 of 48 lines that name a source; contents compared with Gannon2013 §§3.1–3.5: independent (existence, index, basis, duality is the order the *Needs* lines force; §§1.2e, 1.2f, 2.1a–2.1d, 2.2a and Layer 4 have no counterpart there). Röhrl 1957 could not be read.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); §1.2e uses Knopp–Mason (2009), §2.2a Candelori–Franc (2015), §§1.2a–1.2b Bolibrukh (1990), §4.6a Whalen (2014). Gannon p. 23 compares the duality with Borcherds's obstruction theorem. Rests on the sources as read.

## Not verifiable

- Röhrl 1957 (Theorem I, §§1–4) and its erratum on p. 472, including the line numbers §1.2f gives for it: both DOIs resolve to a paywalled publisher; not read.
- Bolibrukh 1990, printed pages of the English translation (pp. 2, 3, 4–6, 8–13): only the Russian original was read; the content of §§1.1, 2.1–2.2, Theorem 2 and Propositions 2.2–2.3 agrees, the English page numbers were not checked.
- Arnol'd–Il'yashenko 1985, Levelt 1961, Coddington–Levinson, Kimura and Gannon's [6] "in preparation": not read; the README lists them as proof obligations.
- Knopp–Mason, Candelori–Franc and Bantay–Gannon were not reopened in this round; the passages citing them are unchanged since they were last checked.
- The description's statement that the hosted build passed for this head: the linked run was not opened; the file elaborates locally without error.

Automatic checks set aside as false positives: the wording scanner flagged "finite integer catalogue" in §§4.2a, 4.4 and 4.6 as process residue; there the phrase means a finite list of integer candidates, a mathematical object.

## Source issues

- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p. 10: the source says the monodromy at z=0 and z=1 has orders 2 and 3, attached to i and ξ₆; it should be orders 3 and 2, since `J(ξ₆)=0` and `J(i)=1728`; affects the proof.
- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p. 10: the source says the final matrix is built from `Ψ(J)` with factors `J^m (J−1)^n`; it should be `Ψ(J/1728)` with `(J/1728)^m (J/1728−1)^n`; affects the proof.
- **Misprint** in Gannon2013 at the proof of Proposition 3.4, p. 22: the source says the weight-two prefactor has a simple pole at i; it should be a simple zero, which cancels the pole of the inverse matrix; affects nothing.

## For the human reviewers

- Licence: §1.2f's source route rests on an English translation of Röhrl 1957 by L. Meinke hosted at UCSB, marked subject to correction (README lines 496, 2243); its host and status were not classified, and the original is paywalled.
- Not tested: Röhrl 1957, Levelt, Arnol'd–Il'yashenko and Coddington–Levinson were not read by this review; the README lists the existence and local-form results resting on them as proof obligations.
- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so and plans the full proofs itself (§§2.1a–2.1c).
- Scope: Layer 4 and §§1.2e, 1.2f, 2.1d, 4.2a, 4.6a state no source theorem; they are derived in the README from supplier sections, library declarations and linear algebra.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
