# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 09cc951)

**Verdict:** accepted

**Summary.** Accepted: no finding. The new §§4.4–4.6 (the fixed-`m` discriminant clearing on a congruence or normal finite-index kernel, the Sturm key with bound `floor(K·I/12)` in the strict-width coordinate, the original-gauge convolution, the basis transport and its `J`/`J²` example, the finite `S`/`T` covariance tests and the column anti-action) were recomputed and hold; every library declaration they name exists at the pins with the bound and width the text states, and the cited sections of the two open suppliers say what is used. The four remarks of the previous review are repaired. Two small corrections and three format notes remain, none blocking; the sketch status of Gannon's Theorems 3.2 and 3.3 and the unread analytic existence sources are left to the human reviewers.

## C01 — The description says `Suggested.lean` and the metadata are unchanged, but this pull request adds them

The sentence "Suggested.lean and metadata are unchanged; the added local assembly has not been implemented" is true of the last few commits only. Against the base the pull request adds the whole folder: a README of 1242 lines, `Suggested.lean` with 26 declarations (eight of them theorems with omitted proofs) and `metadata.toml`; the roadmap is not on main. The description nowhere says that it adds a new roadmap, and the paragraphs on §§4.4–4.6 read as revisions of an existing one. Text that would be right: "This pull request adds the roadmap PrincipalPartsOfVectorValuedModularForms (README, `Suggested.lean` with the five headline theorems, metadata). Layer 4 has no Lean statements."

## C02 — The provider table and dependency paragraph of §4.3 still give §2.1 as the only source of the finite kernel

§4.1 (the sentence defining `K` and `R_N`) and the table of proposed modules allow three providers of the finite kernel: §2.1, the congruence specialization of §4.4, and the finite-index-kernel specialization of §4.6. The provider table of §4.3 has a single row for it, "Finite kernel for arbitrary λ; some chosen bijective Λ | … §2.1, Gannon Theorem 3.2(a),(b)", and its dependency paragraph ("finite kernel + finite Q_N → bounded parameterization") names no alternative. A reader of §4.3 concludes that the bounded parameterization always rests on the theorem whose source proof is a sketch, which §§4.4 and 4.6 were written to avoid. Add a row (or a clause in that row) for "specialized finite kernel: §4.4 when `Γ(n) ⊆ ker ρ`, §4.6 when a normal finite-index `H ≤ ker ρ` is given; native Sturm key", and the same alternative in the paragraph.

## N01 — The opening summary and the Lean docstring do not mention Layer 4

Layer 4 is now about a third of the README, and §§4.4 and 4.6 state theorems of their own (`dim W_N ≤ d(B+1)`, injectivity of the finite key). The summary lists only the results of Layers 1–3, so a reader cannot tell that Layer 4 exists or that its targets are auxiliary rather than headline. One sentence in the summary would do; if the bounded-dimension statement of §4.6 is meant as a headline, it is statable at the pins against `ModularForm.sturmCoeffsₗ`.

## N02 — Three undefined or unattributed names in §§4.4–4.5

"MLDE" (last line of §4.5) is defined nowhere; "IndexBasic" there and in §4.6 is the name of a proposed file, introduced only later in the module table; and `compare_via_scalar_sturm` in §4.4 is VectorValuedModularFunctions' declaration, called "the unproved … acceptance headline" without its owner in that sentence, in words that describe a state of the moment. Write "modular linear differential equation", "the general finite-kernel theorem of §2.1", and "VectorValuedModularFunctions' headline `compare_via_scalar_sturm` is not a supplier".

## N03 — Spacing and file references

"Section4.6" (description and Scope), "Layers1–3" (§4.6) and "§§1.1,4.1,4.5" lack spaces. In §4.4 three library files are named without their directory ("Discriminant.lean", "MulDiscriminant.lean", "WeakForm.lean") while the neighbouring ones carry the full path.

## Previous findings

- none: the previous report, of `26d34e1`, had no finding (R). Its other remarks at this head:
- C01 (previous) — repaired: §4.3 now reads "under the proposed principal-parts location", and the module table has rows for `BoundedPrincipalParts.lean` and `AugmentedCoordinates.lean` with their predecessors.
- C02 (previous) — repaired: §4.1 now reads "After a change of gauge, a positive lower cutoff also imposes the corresponding finitely many zero conditions at nonnegative indices."
- N01 (previous) — repaired: the third column of the §4.3 table is headed "Qualification" and no row reads "OPEN".
- N02 (previous) — repaired: `## Exact supplier contracts` opens with the paragraph "Qualified finite comparisons", naming VectorValuedModularFunctions §2.1 and §§4.1–4.2 and ModularCovariantDifferentialEquations §§2.2, 3.1 and Layer 4.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.1 kernel `ker P_λ = M^(λ+I)`; Checks | trivial ρ, k=0, F=1, λ=0, −1 | λ=0: a(0)=1, `P_0(1)=1`. λ=−1: only coefficient is a(1), `P_(−1)(1)=0` | holds; Gannon p. 11 agrees |
| §1.2 existence target | trivial ρ, k=0 | Φ=I, η=0, m=n=0 | holds |
| §1.2d normalization `P_η(Θa(J))=p` | general identity recomputed | `q^(−η)F = q^(−m)B·a = p − q^(−m)B(h−a(J))`, second term `O(q)` | holds |
| §2.1 index `−Trλ+c(ρ,k)` | trivial d=1: (k,λ)=(0,0), (0,1), (0,−1), (2,0); η⁻⁴ multiplier | (0,0): 0−0=0, c=0. (0,1): 0−1=−1. (0,−1): 1−0=1. (2,0): kernel 0, cokernel 1, c=1/6−1/2−2/3=−1. η⁻⁴: −7/6 | holds; Lean `alphaOne`, `beta` give the same α₁, β₂ |
| §2.1a injectivity for `min Re λ ≥ max(0,(k+d−1)/12)` | trivial d=1: k=0, λ=0; k=12, λ=1 and λ=0; k=2, λ=1 | k=0: kernel `M^1_0=0`. k=12, λ=1: `M^2_12=0`; λ=0<B=1: kernel ∋ Δ. Order of `W^12` ≥ 12sC > s(k+s−1) | holds; bound not claimed sharp |
| §2.2 free `ℂ[J]` basis, Lean `polynomial_fundamental_basis` | trivial ρ, k=0, Λ=0, d=2 | Ξ=I, `M!=ℂ[J]²`, unique `p` | holds |
| §2.3 actual columns plus trace | trivial d=2: λ=(0,0); λ=(1,−1) | (0,0): Ψ=I satisfies it. (1,−1): first column would have first component `O(q)` in `ℂ[J]`, hence 0 ≠ `q(1+…)` | holds |
| §2.4 matrix `C_ℓ` | Λ=0, d=2, ℓ=(1,−1); ℓ=0; Σℓ≠0 | row (1,1), column (2,0), entry `[a_(X(2;0))(1)]_1=0`: kernel and cokernel of dimension 1. ℓ=0: empty, bijective. Row count − column count = Σℓ | holds; agrees with Examples |
| §2.5 recurrence | `f`, `g`, `H_0`, `H_1`; n=1; control `H=Λ=diag(0,2)` | `g=q+240q²`, `f=1+0q`; `H_0=Λ_k+k/12=Λ`; `H_1=−2k+χ+2k+[Λ,χ]`; n=1: `(1+λ_i−λ_j)χ_ij` both sides; control: `DC+ΛC=Λ+2aq²E_12=CΛ` | holds; 984−744=240 matches Bantay–Gannon (2.15) |
| §3.1 pairing vanishes on the image | trivial d=2, λ=(1,−1), p=(1,0), `Y=(−DJ,0)` | `−DJ=q⁻¹−196884q−…`, b(0)=1, pairing 1 ≠ 0; p not realizable | holds; Lean `obstructionPairing` pairs p(m) with b(+m) |
| §3.2 duality and (51) | trivial d=1: k=0, η=1; `c(ρ*,2−k)` | `dim M^1_0 − dim M^0_2 = 0−0 = 0+1−1`. `c(1,2)=−1=−1−c(1,0)` | holds |
| §3.3 cusp specialization | trivial k=−10, polar part `q⁻¹` | `M!_(−10)=(E₁₄/Δ²)ℂ[J]`, leading order ≤ −2; pairing with Δ is 1 | not realizable, as stated |
| §4.1 exact sequence, `dim Q_N` | as in the previous review | (−1,1): 3=1+2; (1,0): `W_N=0` | holds |
| §4.4 clearing and key `J_N` | trivial, n=1, k=0, λ=0, N=0, m=1; λ=1 | `h=Δ=q−24q²`, K=12, I=1, B=1: coefficient 0 is 0, coefficient 1 is 1. λ=1: s=2>B, `W_N=0` | holds; degree 0 alone misses F=1 |
| §4.4 Sturm bound `floor(K·I/12)` in `q_w`, strict width | valence formula with −I∉H (irregular cusp, w=2h, μ=I/2) and −I∈H | order in `q_h` ≤ Kμ/12; in `q_w`: 2·K(I/2)/12=KI/12; with −I∈H: KI/12 | valid in both cases; equals the native theorem |
| §4.4 original-gauge convolution | exponent bookkeeping | `q_n` exponent `mn+L_i+nt=j`, so `t=(j−mn−L_i)/n`; `u≤t≤U_i`; `U_i<−N_i` iff `s_i>B`, then `h_i=0` | holds, empty interval included |
| §4.4 transport `a'_j(ℓ)=Σ C_ji a_i(ℓ−b_ji)` and example | d=2 trivial, λ=(0,0), N=(0,1), C=[[1,1],[0,1]], λ'=(−2,0) | b=(2,2;·,0); L'=(min(2,1),−1)=(1,−1). (J²,0): a'_0(0)=1. (J,0): a'_0(1)=1≠a'_1(−1)=0. (J,J): 0 and 1=1. m=1: ΔJ holomorphic, ΔJ² has a pole | holds; the two conditions cut out the exact image |
| §4.5 covariance from S, T; anti-action | products and inverses; matrices | `(h|γ)|δ=ρ(γ)ρ(δ)h`; `h|γ⁻¹=ρ(γ)⁻¹h`; `A_(γδ)=A_δA_γ`; `(h|γ)_i=Σ_b(A_γD)_bi f_b`, `(ρh)_i=Σ_b(Dρ^T)_bi f_b` | holds |
| §4.5 low-zero test and examples | n=1, trivial, k=0, m=1: λ=0 with h=Δ, ΔJ; λ=1 | s=1, B=1: Δ passes, F=1; `ΔJ=E₄³` has c(0)=1, fails. λ=1: s=2, tests 0,1 force h=0 | holds |
| §4.6 finite-index kernel | H=ker ρ of finite image; ρ(T) of finite order | I=|im ρ|; `wλ_i∈ℤ` from `T^w∈H`; `s_i=w(m+λ_i−N_i)` | holds |
| Lean headlines 1–5 | trivial d=1, k=0, e=0; d=2, e=(1,−1) with `eD=−e` | index 0=−0+0; bijective e=0; X=1; p=(1,0) fails the pairing with `(−DJ,0)`; cokernel and `H` both of dimension 1 | consistent with README |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, §2.1a | VectorValuedModularFunctions §§1.1–1.2 | yes, open head | yes | §1.2: value span ρ-stable, `ρ(−I)=(−1)^k` on it, zero form allowed |
| Conventions, §4.1 | VectorValuedModularFunctions §§2.2/3.2 | yes, open head | yes | §2.2: `c_i=0` or −1, `λ_i=r_i+c_i`, `b_i(m)=a_i(m+c_i)`; §3.2 exponent-zero vector |
| §4.2, §4.3, §4.4 | VectorValuedModularFunctions §§4.1–4.2 | yes, open head | yes | `B=(K·I).toNat/12`, strict width N, interval `−m·w∞≤ℓ≤B−m·w∞` |
| §4.3, contracts | VectorValuedModularFunctions §2.1 | yes, open head | yes | the Laurent sum determines the function |
| §2.1, §2.1a, §4.2 | ModularCovariantDifferentialEquations §§2.2, 3.1 | yes, open head | yes | rank s of the value span; W of weight `s(k+s−1)`, character `det(ρ|U)`, nonzero |
| §4.2, §4.3 | ModularCovariantDifferentialEquations Layer 4 | yes, open head | yes | equal initial jets of two exact solutions on a regular domain |
| Conventions, §1.1, §3.3 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a (and §8.6 in Scope) | yes, main | yes | carrier and Fourier expansion with parabolic monodromy |
| §2.1a, contracts, Scope | ModularFormsPartII §7.3, §§7.7–7.8 | yes, main | yes | §7.3 has `ρ(−I)=1`, semisimple `ρ(T)`, the strip bound for all `a<b`, `C>0` |
| §1.2c, §1.2d, §3.1, contracts | FuchsianOrbifolds §§1.1–1.5, 3.3–3.5, 4.1–4.3, 6.1–6.4 | yes, main | yes | charts, q-coordinate, compact quotient, level-one descent of j |
| §3.1, contracts | ModularForms §10B | yes, main | yes | compact-Riemann-surface cohomology and residues |
| §1.2, contracts | ComplexComparisonPartII §C5.6 | yes, main | yes | `CanonicalLogExtension`, monodromy `exp(−2πi Res)` |
| Scope | ComplexKahlerGeometry K2, K5b.1 | yes, main | yes | Dolbeault calculus; compact Hodge theory and Serre duality |

Downstream use: index theorem (§2.1, `principalPart_finite_index`), 6 clauses: representation and central sign → `Rep`, `CentralCompatible`; diagonal T and exponent → `Exponent`; actual weak forms → `NativeWeak`, `ExactWeakCarrier` (dictionary of ModularFormsPartII §7.3, carrier of QSeries §§8.1, 8.4a); principal-part map → `principalPart`, `ExactPrincipalMap` on Tau Ceti `laurentQExpansion`; finite kernel and cokernel → Mathlib `FiniteDimensional`, quotient; constant c → `alphaOne`, `beta`, `ellipticIndexConstant`.
Downstream use: obstruction duality (§3.2, `principalPart_image_iff_dual_obstruction`, `principalPart_cokernel_duality`), 5 clauses: contragredient → hypothesis `hcontra`; dual exponent −λ → `hvalue`; `M^(−λ)_(2−k)(ρ*)` → `HolomorphicWeak`, `ExactHolomorphicCarrier`; pairing → `obstructionPairing`; algebraic dual → Mathlib `Module.Dual`.
Downstream use: free `ℂ[J]` basis (§2.2, `polynomial_fundamental_basis`), 3 clauses: scalar J → `TauCeti.ModularForm.j`; polynomial closure → Mathlib `Polynomial.eval`; uniqueness → `∃!`. The elaboration of the file at the pins is the probe; no hidden instance or hypothesis appeared.

- Source locators checked against the text: 19 in Gannon2013 (Definition 2.1 p. 5; Lemma 3.1 pp. 8–9; Theorem 3.1, (20), (21) p. 9; (22) and the pullback p. 10; (23); Theorem 3.2(a),(b), (24)–(25), the η⁻⁴ example and the correction p. 11; sketch p. 12; Proposition 3.1 p. 13; Theorem 3.3(a) pp. 13–14; (32) p. 14; (36) and the criterion p. 15; Definition 3.1/(40) p. 17; Proposition 3.4 pp. 21–22; Theorem 3.5, (50)–(51), proof pp. 22–23), 1 in BantayGannon2007 ((2.14)–(2.16)); all agree.
- Library declarations opened at the pins: 34. Tau Ceti `SturmBound.lean` (`sturm_bound_finiteIndex_SL2Z` with `(k*Γ.index).toNat/12` and `strictWidthInfty`, `sturmCoeffsₗ`, `sturmCoeffsₗ_injective`, `finiteDimensional_modularForm_finiteIndex`), `WeakForm.lean` (`exists_modularForm_coe_eq_iff`, `IsWeakForm.slash_of_normal`, `isWeakForm_discriminant_zpow`), `MulDiscriminant.lean`, `QExpansion/Laurent.lean`, `CongruenceSubgroups/Basic.lean`, `LevelOne/JInputs.lean`, `Fuchsian/LevelOne/Sphere.lean` and `ModularInvariant.lean`; Mathlib `Cusps.lean`, `Discriminant.lean`, `Derivative.lean`, `CongruenceSubgroups.lean`, `FixedDetMatrices.lean`, `SlashActions.lean`, `Dimension/Free.lean`. All exist as cited.
- Cross-roadmap citations resolved: 12 groups (table above), 2 at open heads, 10 on main.
- Dependency check: `depcheck: 30 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Elaboration of `Suggested.lean`: eight `sorry` warnings, no error; no `set_option`, no admitted data. The file is unchanged since the head the previous review read.
- Padding probe: each of the eight admitted theorems tried with `simp`, `rfl`, `infer_instance`, `trivial`: none closes. Signatures compared with the README: every theorem carries its binders explicitly; none lost.
- The pull request's text against the head: title, nine paragraphs and the depends-on block read; one sentence raised (C01); the build check of the pull request at this head shows a pass, as the description says.
- Automatic checks: one about wording flagged (set aside below); a bare `import Mathlib` noted, not raised.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, ModularRepresentationCertificates, CertifiedModularFunctionComputation (open), ModularFormsPartII and NoncongruenceModularForms (main); nothing shared. VectorValuedModularFunctions §§4.1–4.2 owns the two-function congruence comparison and is cited for it; the linear key on `W_N`, its dimension bound, the covariance tests and the finite-index-kernel variant are stated only here. No other open pull request changes this folder.

Source independence: 9 passages compared with 2 sources (the routes of §§2.1, 2.2, 2.3, 2.4, 3.1 and 3.2, the pullback of §1.2c and the kernel paragraph of §4.1 against Gannon2013 pp. 10–15 and 22–23; the conversion sentence of §2.5 against BantayGannon2007 (2.14)–(2.16)), none shared beyond formulas; largest share Gannon2013, 26 of 27 locators; contents compared with Gannon2013 §§3.1–3.5: Layer 2 merges §§3.2–3.3, §3.4 has no counterpart, Layer 4 corresponds to no section, and the order existence → index → basis → duality is forced by the Needs lines of §§2.1, 2.2 and 3.2: independent.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); Gannon p. 23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the source as read and on the README's references.

## Not verifiable

- Röhrl, Bolibruch, Kimura, Levelt (Gannon's [30], [7, 8], [16], [20]): not read; §§1.2a–1.2b were checked against Gannon's proof of Theorem 3.1 only.
- Bantay–Gannon, in preparation (Gannon's [6]): unpublished; the complete proofs of Theorems 3.2 and 3.3 could not be read.
- "independently reviewed" and "matched on current TauCeti main" in the description: the reviews they name were not opened; the declarations were checked at the pin instead.

Automatic checks set aside as false positives: the wording scanner flagged "finite integer catalogue" in §§4.4 and 4.6 as process residue; there the word means a finite list of integer candidates, a mathematical object, not the project's target catalogue.

## Source issues

- **Error** in Gannon2013 at the proof of Theorem 3.1, p. 10: the source says the monodromy at z=0 and z=1 has order 2 and 3; it should be order 3 at z=0 and 2 at z=1 for z=J/1728; affects the proof.
- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p. 10: the source defines the final matrix with the unnormalised J and the factor J−1; it should use J/1728 and J/1728−1 (or J−1728); affects the proof.
- **Misprint** in Gannon2013 at the proof of Proposition 3.4, p. 22: the source says the derivative of J has a simple pole at i; it should be a simple zero, as the displayed formula shows; affects nothing.

## For the human reviewers

- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so in its References and plans the full proofs itself.
- Scope: Layer 4 (§§4.1–4.6, about a third of the README) states no source theorem; its targets are derived in the README from the native Sturm bound and linear algebra, with Gannon cited for inputs only.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none of which was read by this review; the README lists them as external proof obligations.
- Merge order: the README consumes two roadmaps that are still open pull requests, VectorValuedModularFunctions and ModularCovariantDifferentialEquations; the description's depends-on block lists both.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
