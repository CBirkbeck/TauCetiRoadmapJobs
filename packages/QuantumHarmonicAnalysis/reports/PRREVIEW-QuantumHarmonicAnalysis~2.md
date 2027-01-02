# Review of QuantumHarmonicAnalysis (pull request #10928 at c988377)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 688 changed lines since `17c6c1f`. The right Haar normalization and the two affine traces check out, but the Lean acceptance test omits the converse correspondence, the mask estimate and the two-trace theorem for wavelet mixtures. These three statements elaborate at the pins, and two dependency lines need to identify their supplier unambiguously. There is one small correction and three format notes, with no separate decision for a human.

## R01 (P2) — The acceptance test covers only one direction of the correspondence in §9.2

A proof of every signature could still leave open whether each density operator gives a normal positive covariant map. In §9.2, README lines 964–967, “exactly” requires both directions. In `Suggested.lean`, lines 376–390, `exists_formQuantization` concludes the form identity, a norm bound and the value at one. The preadjoint, positivity and covariance are hypotheses of `unique_form_seed`. Starting with a positive trace-one parameter gives no way to invoke those hypotheses.

Keep the general existence theorem and include the missing conclusions for density operators. This type elaborates in `RightHaar`.

```lean
theorem density_quantization (hC : WindowData U ν C) (hi : InverseGraph C D₀)
    (R : S) (hp : R.toContinuousLinearMap.IsPositive) (ht : traceClassTraceCLM ℂ H R = 1) :
    ∃ Q : Lp ℂ ∞ ν.inv →L[ℂ] (B), FormQuantizes U ν D₀ R Q ∧
      (∃ L : S →L[ℂ] Lp ℂ 1 ν.inv, ∀ T f,
        (T.toContinuousLinearMap ∘L Q f).trace = ∫ x, f x * L T x ∂ν.inv) ∧
      (∀ f, (∀ᵐ x ∂ν.inv, f x ∈ Set.range (fun t : ℝ≥0 => (t : ℂ))) → (Q f).IsPositive) ∧
      (∀ f, (∀ᵐ x ∂ν.inv, f x = 1) → Q f = 1) ∧
      ∀ x (f g : Lp ℂ ∞ ν.inv), (∀ᵐ y ∂ν.inv, g y = f (y * x⁻¹)) →
        Q g = translate U x⁻¹ (Q f) := sorry
```

## R02 (P2) — The second Schatten estimate in §8.3 has no Lean statement

The two operator norms have different constants. For a one-point group of mass four with scalar seed 3 the weight is 12. At exponent one the correlation norm is 12 and the mask norm is 3. In `Suggested.lean`, lines 356–361, `overlap_memLp` tests only the first inequality of README lines 892–899. The average in `integrated_weight` requires two integrability hypotheses and returns a bounded operator with no Schatten estimate.

State the mask estimate as well, keeping the bounded endpoint on `B(H)`. The finite-exponent statement elaborates in `RightHaar` with the same parameters as the correlation estimate.

```lean
theorem mask_schatten_bound (hC : WindowData U ν C) {A R : S} (hR : HasWeight C A.toContinuousLinearMap R)
    (p : ℝ≥0∞) [Fact (1 ≤ p)] (hp : p ≠ ∞) (f : Lp ℂ p ν.inv) :
    ∃ M : SchattenClass ℂ p H H,
      (∀ u v : H, let a := fun x ↦ f x * inner ℂ v (translate U x⁻¹ A.toContinuousLinearMap u)
                  Integrable a ν.inv ∧ inner ℂ v (M.toContinuousLinearMap u) = ∫ x, a x ∂ν.inv) ∧
      ‖M‖ ≤ ‖f‖ * ‖A‖ ^ p.toReal⁻¹ * ‖R‖ ^ (1 - p.toReal⁻¹) := sorry
```

## R03 (P2) — The affine model stops before the two trace formulas promised in the Summary

For the single window `𝟙_[1,2]` with coefficient one, §10.3 on the rectangle of §10.4 gives ordinary trace `log 2` and weighted trace `(log 2)/2`. The seed has weighted trace `log 2`, so the normalization in `exists_localization` excludes even this example. The theorem `integrated_weight` takes a weight as input and concludes only the weighted trace formula. In `Suggested.lean`, lines 341–346, 393–400 and 410–415, neither theorem nor `exists_affine_model` states both formulas for the finite sums of README lines 1117–1123.

Add the general statement from §10.3. This type elaborates in `Affine` using the model of lines 410–415.

```lean
theorem affine_localization_traces (U : Lift TauCeti.AxB H₊)
    (hU : ∀ g f, ∀ᵐ ξ ∂ρ, U.U g f ξ = (Real.sqrt g.a : ℂ) *
      (Real.fourierChar (-g.b * ξ) : ℂ) * f (g.a * ξ))
    (C : H₊ →ₗ.[ℂ] H₊) (hC : WindowData U volume C)
    (n : ℕ) (g : Fin n → C.domain) (t : Fin n → ℝ) (ht : ∀ i, 0 ≤ t i)
    (Ω : Set TauCeti.AxB) (ho : MeasurableSet Ω) (hl : volume Ω ≠ ∞) (hr : volume.inv Ω ≠ ∞) :
    let A := ∑ i, (t i : ℂ) • rankOne ℂ (g i : H₊) (g i : H₊)
    ∃ E W : OperatorGauge.Carrier (operatorGauge (traceClass ℂ) H₊ H₊),
      HasWeight C E.toContinuousLinearMap W ∧
      (∀ u, E.toContinuousLinearMap u = ∫ x in Ω, translate U x⁻¹ A u ∂volume.inv) ∧
      (traceClassTraceCLM ℂ H₊ E).re = (volume.inv Ω).toReal * ∑ i, t i * ‖(g i : H₊)‖ ^ 2 ∧
      (traceClassTraceCLM ℂ H₊ W).re = (volume Ω).toReal * ∑ i, t i * ‖C (g i)‖ ^ 2 := sorry
```

## R04 (P2) — Two DufloMoore citations leave the section numbers open to a local reading

The dependency reader can lose the unbounded operator and covariance prerequisites. In the Needs lines of §§6.3 and 10.2, README lines 749 and 1108, the supplier name qualifies Layer 1 and is omitted before the following section numbers. Local §§2.1–2.2 concern correlations and bounded endpoints. The operator and covariance are in DufloMoore §§2.1–2.2.

Write `RepresentationTheory/DufloMoore Layer 1 and RepresentationTheory/DufloMoore §§2.1–2.2` in §6.3 and `RepresentationTheory/DufloMoore Layer 1 and RepresentationTheory/DufloMoore §2.1` in §10.2.

## C01 — The description omits the new supplier for the affine representation

The description names DufloMoore but leaves out the dependency added in §10.1, README line 1085, and the supplier contract at line 1281. Add “This revision of the roadmap on main uses SpecialFunctionsGroupModels §§0.2 and 2.4 for the affine Haar conventions and the irreducible half-line representation.”

## N01 — The wavelet comparison links to a pull request

In §10.1, README line 1080, refer to ContinuousWaveletAndWeinsteinTransforms by name for the full-line comparison.

## N02 — Four new Lean declarations lack individual docstrings

In `Suggested.lean`, lines 278, 300, 303 and 376, give `overlap`, `inverseGraph_iff`, `hasWeight_iff_graph` and `exists_formQuantization` their mathematical descriptions. The module introduction still calls the targets “sample interfaces”.

## N03 — Untouched text: README.md lines 1219–1220 link to two Mathlib pull requests

In a separate revision, use stable references to the Schatten and trace designs when available.

## Verified sound

The scalar tests use the identity action on ℂ. M₁ and M₄ denote the one-point group of mass one and four respectively. Unless specified, M₄ has C = 2, D = 1/2, A = 3, R = 12, T = 2 and f = 2. The Pauli tests use shifts X and modulations Z on two points with phase-space atom mass 1/2. L = log 2 and Ω = [0,1] × [1,2].

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 lift and action | Z₂ generator represented by i | U² = −1 = m(g,g)U₁, conjugation squared = identity | phase cancels | — |
| 1.2 ideal action and correlation | M₁, u=1, v=i, A=1 | tr((1⊗i)A) = −i = ⟪i,1⟫, trace norm 1 | linear slot correct | — |
| 1.3 integrated translate | M₁, f=2, T=3 | trace 6 = 2·3, norm 6 ≤ 6 | agrees | — |
| 1.4 one coefficient, compact degree | S₃ standard plane, unit reflection axis | mean square (2+4/4)/6 = 1/2 = 1/d, d = dim = 2 | nonabelian | — |
| 1.4 degree scaling and Moyal | same, Haar multiplied by 4 or 2 | integral 2 = 1/(2/4), normalized integral 1 = 2/2 | regularity inferred | — |
| 1.4 polarization and criterion | M₁, v=i, other entries 1. Trivial action on ℝ | −i = −i/1. On ℝ integral ∞ exceeds every 1/d | excludes infinite mass | — |
| 1.5 duality and parity | Pauli X,Z | χ(X,Z)=−1=χ(Z,X), four characters, P²=I, −x=x | nondegenerate | — |
| 1.6 shift existence | zero-dimensional E | volume 1, shift and parity I, dual singleton, squared coefficient 1 = 1·1 | simultaneous model | — |
| 1.6 phase | translation 1, frequency 1/4 | m=−i=χ, reverse multiplier 1, centering factor e(−1/8) | conjugation matters | — |
| 2.1 trace integral | Pauli P₀,P₀ | sum (1+1+0+0)/2=1=tr(P₀)² | agrees | — |
| 2.2 bounded endpoints | M₁, f=i, S=2, T=3 | tr(3·2i)=6i=∫i·6, norm 2=1·2 | bilinear | — |
| 2.3 Young, both products | M₁, p=q=3/2, r=3, f=2, A=3, B=4 | reciprocal sum 4/3=1+1/3, output norms 6=2·3 and 12=3·4 | sharp | — |
| 2.3 joint proof | a=b=c=3/2, normalized scalar triple | weights (1/3,1/3,1/3), each exponent (3/2)(2/3)=1, K=1 | total 1=1 | — |
| 2.3 infinite endpoints | M₁, (1,∞,∞), (2,2,∞) | reciprocal sums 1=1, norms 6≤6 and 12≤12 | finite rank compact | — |
| 3.1 twisted transform | Pauli A=ZX at ξ=(1,1) | A²=−I, W=2, transformed square −4=−1·2² | d essential | — |
| 3.2 both Plancherels | Pauli P₀ and its transform (1,1,0,0) | HS norm² 1, W norm² 2/2=1, scalar transform same vector with norm² 1 | correct scale | — |
| 3.3 inversion and twist | Pauli P₀, then unit point mass at ξ=(1,1) | (I+Z)/2=P₀, integrated square (ZX)²=−I=I(−δ₀) | agrees | — |
| 3.4 algebra and transpose | M₁, (1,2),(3,4),(5,6) | product (11,10), norm 21=3·7, transpose 55+60=3·17+4·16=115 | agrees | — |
| 3.5 Weyl symbols | centered Gaussian projector at (1,0) | overlap exp(−π/2) equals transformed Wigner Gaussian exp(−π/2) | phase 1 | — |
| 4.1–4.2 quantization and Berezin | M₁, density 1, mask 2, observable i | Q(2)=2, B(i)=i, pairing 2i=2i | agrees | — |
| 4.3 normal maps | M₁, scalar multiplier c | Q(1)=c=B(1), unital iff c=1, seed trace 1 fixes c=1 | both directions | — |
| 4.4 mixed window | zero-dimensional E, h=i, g=u=1 | Q(1)=i=B(1), coefficient product 1·conj(−i)=i | slots agree | — |
| 5.1 scalar Wiener | Z₂, counting measure, δ₀ then constant 1 | transforms (1,1),(2,0), span dimensions 2,1 versus ambient 2 | both cases | — |
| 5.2 trace Wiener | Pauli, empty family then four matrix units | spans 0,4. Common zero sets sizes 4,0 since each Uξ has nonzero entry | both cases | — |
| 5.3 p-regularity and range | Pauli P₀ | span and range dimensions 2<4, zero set size 2, mass 1, interior size 2 | all three fail | — |
| 5.3 injectivity | Pauli P₀ on (1,±1)/√2 | densities both constant 1/2, probabilities each 1/4, difference trace 0 | indistinguishable | — |
| 5.3 positive case | centered unit Gaussian | W(0)=1, W(z)>0, zero-set mass 0 and interior empty | all three hold | — |
| 5.4 compactness | Gaussian seed on ℝ², A=I then Gaussian projection | B(I)=1 at infinity, essential norm 1. Projector gives exp(−π‖z‖²)→0 and essential norm 0 | both directions | — |
| 6.1 Haar conventions | affine scale 4 | right pushforward of left Haar 4=δ, left pushforward of right Haar 1/4=δ⁻¹ | agrees | — |
| 6.1 opposite action | affine x=(1,2), y=(2,4) | UᵧUₓ implements βₓβᵧ by inverse conjugation, yx=(6,8), xy=(5,8) | order matters | — |
| 6.1 rightCoeff and inversion | Z₂, U_g=i, signals and windows 1 | b=i=(−1)(−i), product i·(−i)=1=(−i)i | phase cancels | — |
| 6.1 WindowData | M₁, w=i, v=u=t=1 | product integral −i = 1·⟪i,1⟫, absolute integral 1 | Check holds | — |
| 6.1 maximal domain | affine w=𝟙_(0,1], signal unit then zero | integral ∞=∫₀¹dξ/ξ, zero signal gives 0 despite w outside domain | nonzero needed | — |
| 6.2 inverseGraph_iff | M₄, C=2 | graph (3,6) reverses to (6,3), D=1/2, wrong D=2 gives 12 | unique positive root | — |
| 6.2 covariance | affine dilation 4 | CU=2UC, DU=UD/2, UDU*=2D versus reciprocal D/2 | README correct | — |
| 6.2 rephasing and rescaling | M₁, Haar factor 4 | squared coefficient 4=2², C=2, D=1/2, phase i times its conjugate 1 | agrees | — |
| 6.3 exists_windowData | central z=i, unit coefficient, normalized circle | left coefficient −i, modulus² 1, central integral 1, modular factor 1·δ=δ | descent | R04 |
| 6.4 windowData_scalar | S₃ standard plane, probability then mass 2 | C²=1/2=1/d, D=√2. After rescaling C=D=1 | degree recovered | — |
| 7.1 HasWeight and graph | M₄, u=i, v=1 | form −12i=⟪i,12⟫, graph (6,12), inverse form −3i=⟪i,3⟫ | unique R | — |
| 7.1 linearity and adjoint | M₄, A=i,3,0 | W(3+i)=12+4i, W(−i)=−4i=conj(4i), W(0)=0 | agrees | — |
| 7.1 order, norm and scalar case | M₄, ±3, Aₙ=3+1/n | weights ±12=±3/d, norm 15, distance 5/n→0 | positivity reflected | — |
| 7.2 rankOne_hasWeight_iff | M₄, u=i,v=1 | W=4i=(2i)⊗2, τ=4i=⟪2,2i⟫ | agrees | — |
| 7.2 rank-one necessity | affine h=𝟙_(0,1], g=𝟙_[1,2] | C norms² ∞,L. Neither h⊗g nor g⊗h admissible, 0⊗h weight 0 | exclusions needed | — |
| 7.2 spectrum and kernel | affine 3g⊗g, h orthogonal | sum 3L=tr(3Cg⊗Cg), kernel h contributes 0 terms | kernel unrestricted | — |
| 7.3 positive_hasWeight_iff | M₄, u=2 | ∫12=48=4·12, √A e=√3, ‖C√3‖²=12 | finite | — |
| 7.3 extended sum | affine A=I, unit signal, basis containing h | ∫1=∞, term ‖Ch‖²=∞ | both infinite | — |
| 7.3 overlap and monotonicity | M₄, T=2, B=1 | ∫6=24=2·12, τ(B)=4≤12. T=0 gives 0 even for affine I | nonzero needed | — |
| 8.1 overlap_integral | M₄, T=i, A=3 | integral 12i=i·12, absolute integral 12=1·12, inverse density 12/4=3 | sharp | — |
| 8.1 left and right | affine A=g⊗g, T=v⊗v, v=𝟙_[2,4]/√2 | right L=1·L, left L/2=1·L/2, inverted left L | distinguishes slots | — |
| 8.2 translate | affine scale 4, A=g⊗g | C applied to U* g scales norm by 1/2, τ(βA)=L/4=δ⁻¹L | agrees | — |
| 8.2 integrated_weight | M₄ | Q=4·2·3=24, W=96=4·2·12, τ=96≤8·12 | sharp | — |
| 8.2 average_hasWeight_iff | affine seed of 10.4, rectangle then mask m | right masses L,1 and left masses 1/2,∞ give weighted masses 1/2,∞ | both directions | — |
| 8.3 overlap_memLp | M₄, p=1,2,∞ | norms 24,12,6 equal 2 times 12,√36,3 | sharp | — |
| 8.3 mask bound | M₄, p=1,2,∞ | Q norm 24 = 8·3 = 4·√36 = 2·12 | reversed powers | R02 |
| 8.3 pairing and truncation | M₄, f=2 or A=0 | tr(TQ)=48=4·2·6. Threshold 1 gives error 0. Zero seed gives 0 on both sides | compatible | — |
| 8.3 singular tests | M₄, one singular value 2 | k=3=a, ∫k=12=b, ∫(2k)²=144=4ab | Hölder sharp | — |
| 8.4 star_comp_hasWeight_iff | M₄, S=1,T=i | K values 2,2i, product 4i=W(i), norm² 4=τ(1) | agrees | — |
| 8.4 diagonal necessity | affine S=I,T=g⊗g | mixed τ=L, first squared transform integral ∞=μᵣ(G), second L | diagonal needed | — |
| 8.4 two polarized identities | M₄, S=1,T=i, u=1,v=i, F=2,J=i | vector −4=i·4i, operator −8=2i·4i | agrees | — |
| 8.4 reconstruction | M₄, S=1/2 | K=1, adjoint composition 4·(1/2)²=1 for vectors and operators | isometric | — |
| 9.1 FormQuantizes | M₄, R=12 | left density 12/4=3, Q(2)=24=Γ₁₂(2), norm 12=‖R‖₁ | agrees | — |
| 9.1 adjoints and predual | M₄, R=i,T=2 | Γᵢ(2)=2i, Γ₋ᵢ(2)=−2i, predual i/2 gives ∫2·i/2=4i=tr(TQ) | bilinear | — |
| 9.1 unbounded sandwich | affine h=𝟙_[1,∞)/ξ, R=h⊗h | ‖h‖²=1, ‖Dh‖²=∞, Γ_R(1)=I=tr(R)I | form required | — |
| 9.1 covariance | affine x=(1,2), y=(2,4) | yx⁻¹=(0,2), x⁻¹y=(1/2,2), first times x equals y | right action | — |
| 9.2 unique_form_seed | M₄, Q identity | Γ_R(1)=R=1, preadjoint T/4 has integral T, Γ₀(1)=0 | unique | — |
| 9.2 density to map | M₄, R=1, f=2 | Q(2)=2≥0, Q(1)=1, ∫2·T/4=2T, translate 2=2 | converse statable | R01 |
| 9.2 positive integral and extraction | M₄, h=2, eₙ=1/4 | τ(Q(h))=8=∫h, W(Q(eₙ))=1, diagonal sum 1≤1 | no mass loss | — |
| 9.2 convolution and uniqueness | M₄, f=2 | hₙ=4·2/4=2, uniform error 0, D range ℂ, form at 1 fixes R/4=1/4 | agrees | — |
| 9.3 Cohen covariance and order | M₄, A=1/4, v=i,u=1 | q=−i/4, simultaneous phase i leaves −i/4. Negative seed gives diagonal −1/4 | sesquilinear | — |
| 9.3 energy and spectral tails | M₄, A=1/4 then 1/2 | diagonal integrals 1,2 equal τ values. First seed tails 1/4→0 uniformly and 1→0 in L¹ | unit iff normalized | — |
| 9.3 exists_localization | M₄, A=1/4, full then empty set | E=1,0, traces 4/4=1 and 0/4=0, compression by 1/2 gives 1,0 | contraction | — |
| 9.3 variational eigenvalues | Pauli A=P₀, three points giving P₀,P₀,P₁ | E=diag(1,1/2), maxima 1 then 1/2, trace 3/2=μᵣ·1 | decreasing | — |
| 9.4 linear Check | M₄, Φ(t)=t | 24=(12/3)·6 and 24=(3/12)·4·24 | both sharp | — |
| 9.4 quadratic | M₄, Φ(t)=t² | 144=4·36 and 576=(1/4)·4·576 | both sharp | — |
| 9.4 strict Jensen | Pauli A=I,T=P₀,f=𝟙_{0}, Φ(t)=t² | a=b=2, integral 2≤4, Q=I/2, squared trace sum 1/2≤2 | strict both ways | — |
| 10.1 group and Haar | x=(1,2), y=(2,4) | xy=(5,8), x⁻¹=(−1/2,1/2), xx⁻¹=(0,1), density ratio (1/2)/(1/4)=2 | agrees | — |
| 10.1 positive frequencies | inverse transform of 𝟙_[1,2] | negative mass 0, full and restricted norms 1. Negative interval alone gives 1 versus 0 | subspace needed | — |
| 10.1 affine model and intertwiner | x=1,a=4, ξ=1/4, g continuous at 1 with g(1)=1 | U value −2i, √ξ·(−2i)=−i=e(−1/4)√1 | λ=−2π | — |
| 10.1 shift and scaling | g=𝟙_[1,2], a=4 | output norm² 4·(1/4)=1=∫ξ·g²dξ/ξ, opposite phase gives +2i at quarter cycle | signs agree | — |
| 10.2 wavelet integral | u=g=𝟙_[1,2] | ∫₁²dξ∫𝟙_[1,2](aξ)da/a=L=‖Cg‖² | admissible | R04 |
| 10.2 maximal domains | g=𝟙_(0,1] | C norm² ∞, D norm² 1/2, CDg=g, DCg undefined | domains differ | — |
| 10.2 polarized covariance | unit u, windows u and iu, dilation 4 | Wᵤ·conj(Wᵢᵤ) integrates to iL=⟪Cu,C(iu)⟫, C scaling √4=2 | agrees | R04 |
| 10.3 inverse coefficient and compression | x=1,a=1,g=f=𝟙_[1,5/4] | coefficient (1−i)/(2π)=W(−1,1), squared modulus 1/(2π²) equals projector form | inversion matters | — |
| 10.3 scalogram integral | Mapped Ω under inversion, a from 1 to 2 | inverted left volume ∫₁²da/a=L=right volume, empty sum gives zero integrals | agrees | — |
| 10.3 trace pair | one window 𝟙_[1,2], Ω | tr=L·1=L, τ=(1/2)L, empty mixture gives 0 and 0 | both statable | R03 |
| 10.4 mixed normalization | u,v of §10.4 | norms² 1,1, inner product 0, weights L,L/2. τ=(L+2L/2)/(2L)=1 | normalized | — |
| 10.4 rectangle | Ω, mixed seed | volumes L,1/2, traces L·3/(2L)=3/2 and (1/2)·1=1/2 | agrees | — |
| 10.4 truncation and order | n=1,2,∞ as limit | right 0,1/2,1. Left 0,L,∞ equals overlap masses. Increments positive, limiting trace 3/(2L) | inadmissible | — |
| 10.4 last Check | window 𝟙_(0,1] | trace ∫₀¹1=1, weight integral ∫₀¹dξ/ξ=∞ | separates traces | — |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | OperatorAlgebraDynamics D1.BorelPrefix | yes | yes | central probability and circle extension |
| 1.4 | DufloMoore Layer 1 | yes | yes | one coefficient |
| 2.3 | SchattenClassesAndSchurMultipliers §1.1 | yes | yes | Schatten scale |
| 2.3 | SchattenClassesAndSchurMultipliers §1.2 | yes | yes | finite-rank tests |
| 2.3 | NoncommutativeIntegration §1.4 | yes | yes | Hölder |
| 2.3 | NoncommutativeIntegration §1.5 | yes | yes | Schatten identification |
| 2.3 | NoncommutativeIntegration §2.1 | yes | yes | conjugate duality |
| 2.3 | BanachSpaceTheory §5.6 | yes | yes | scalar Lᵖ duality |
| 5.3 | NoncommutativeIntegration §1.5 | yes | yes | Schatten identification |
| 5.3 | NoncommutativeIntegration §2.1 | yes | yes | conjugate duality |
| 5.3 | VonNeumannAlgebras V4.Core | yes | yes | trace predual of B(H) |
| 5.3 | TimeFrequencyAnalysis §5.1 | yes | yes | Gaussian coefficient modulus |
| 6.2 | VonNeumannAlgebras V10.ClosedOperators | yes | yes | spectral multipliers and square root |
| 6.3 | OperatorAlgebraDynamics D1.BorelPrefix | yes | yes | continuous cocycle and normalized center |
| 6.3 | RepresentationTheory/DufloMoore Layer 1 | yes | yes | admissible windows for ordinary action |
| 6.3 | RepresentationTheory/DufloMoore §2.1 | yes | yes | positive operator and maximal domain, R04 |
| 6.3 | RepresentationTheory/DufloMoore §2.2 | yes | yes | covariance, R04 |
| 6.4 | RepresentationTheory/DufloMoore §2.3 | yes | yes | unimodular scalar |
| 8.3 | SchattenClassesAndSchurMultipliers §1.1 | yes | yes | finite exponents |
| 8.3 | SchattenClassesAndSchurMultipliers §1.2 | yes | yes | finite-rank tests |
| 8.3 | NoncommutativeIntegration §1.4 | yes | yes | Hölder |
| 8.3 | NoncommutativeIntegration §1.5 | yes | yes | Schatten identification |
| 8.3 | NoncommutativeIntegration §2.1 | yes | yes | conjugate duality |
| 8.3 | BanachSpaceTheory §5.6 | yes | yes | σ-finite Haar |
| 8.4 | SchattenClassesAndSchurMultipliers §1.1 | yes | yes | Hilbert–Schmidt class |
| 8.4 | SchattenClassesAndSchurMultipliers §1.2 | yes | yes | finite-rank trace tests |
| 9.1 | VonNeumannAlgebras V4.Core | yes | yes | trace against bounded operators |
| 9.2 | BanachAlgebras §7.2 | yes | yes | group convolution and approximate units |
| 9.2 | VonNeumannAlgebras V4.Core | yes | yes | weak-star pairing |
| 10.1 | SpecialFunctionsGroupModels §0.2 | yes | yes | affine conventions |
| 10.1 | SpecialFunctionsGroupModels §2.4 | yes | yes | irreducible model at −2π |
| 10.2 | RepresentationTheory/DufloMoore Layer 1 | yes | yes | nonzero integrable pair |
| 10.2 | RepresentationTheory/DufloMoore §2.1 | yes | yes | domain and closed form, R04 |

- Checked the 15 sampled sections and 20 grouped locators in the additions, including H §§2.3.1, 2.3.3–4, Propositions 3.5, 4.7–8, 4.10–11, 4.13–14, 5.4–5, 5.7, 5.21, 5.24, 5.26, Theorems 4.1–2, 5.6, 5.22, 5.27 and K Lemma 4 proof, Theorems 1–2 and p. 12.
- At Mathlib 3b556f81, 8 relevant declarations in `Mathlib/LinearAlgebra/LinearPMap.lean` lines 1089, 1096, 1116, 1124, `Mathlib/Analysis/InnerProductSpace/LinearPMap.lean` lines 189, 211, 260 and `Mathlib/MeasureTheory/Measure/Regular.lean` line 1186. Regularity inferred without the removed instance binder.
- At Tau Ceti cfcbe3fb, 8 Haar and multiplier declarations in `TauCeti/MeasureTheory/Group/ModularCharacter.lean` lines 473, 557, 739, `TauCeti/MeasureTheory/Group/AxB.lean` lines 193, 231, 242 and `TauCeti/MeasureTheory/Function/Lp/MaximalMultiplication/Basic.lean` lines 738, 831. Trace and ideal tests include `TauCeti/Analysis/OperatorIdeal/Family/TraceClass/Trace.lean` lines 135, 188, 208, 230, 418 and `Positive.lean` lines 147, 187, 228.
- Resolved 33 supplier entries above on main. All 37 earlier fingerprints are editorial, with the added prerequisites of §§2.3 and 5.3 already reachable through §§2.2 and 3.5. No lost items, changed subjects, conflicting open edits or unrelated files. Analysis has `core = true`.
- Targeted build and supplier-gap check passed. `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)` and `sections: 0 finding(s) against 17c6c1f0dce6 (CYCLE, UNRESOLVED and HELD block)`.
- Direct Lean elaboration gave 42 sorry warnings only. Compared all 64 `#check @` types, including 16 possible binder omissions. No necessary hypothesis lost. Zero of 42 proofs closed in the one-tactic trials. All three additional statement types above elaborated.
- Headlines checked against the Summary include formal degree, Young estimates, both covariant classifications, Plancherel and inversion, Wiener density, state separation, compactness and the affine traces. R01–R03 concern the extension.
- Filed text: none found.

Earlier review: no blocking findings. C01 resolved at the new pin (`mem_squareIntegrableVectors_of_memLp`, line 77). C02 repaired by “Sanity check on a genuine lift” at line 101. C03 repaired by “The second-countability assumption applies also to §5.1” at line 1172. N01 partly addressed (“sample interfaces” remains), N02 unchanged (“Related Mathlib designs”), N03 repaired (“§§1.3, 2.1–2.2” and “§§2.3, 3.1–3.2” at lines 333 and 648), N04 partly addressed by “The uncentered Euclidean model” at line 151.

Downstream use: Summary and §9.2 correspondence, 5 clauses: group and right Haar → §6.1, inverse → §6.2, form and preadjoint → §9.1 and VonNeumannAlgebras V4.Core, density to normal positive unital covariant map → §§9.1–9.2 and R01, unique inverse → §9.2 and `unique_form_seed`.

Downstream use: §8.3 two bounds, 5 clauses: admissible trace-class seed → §7.1, integrable endpoints → §§1.3 and 8.1, conjugate norms → SchattenClassesAndSchurMultipliers §§1.1–1.2, correlation → `overlap_memLp`, mask integral and bound → §8.3 and R02.

Downstream use: Summary and §10.3 affine traces, 5 clauses: group and positive frequencies → §10.1 and SpecialFunctionsGroupModels §2.4, domain → §10.2, finite positive sums → §§7.1–7.2, two finite volumes → §10.1, both traces of the same localization → §§8.2 and 10.3 and R03.

Overlap check: read TimeFrequencyAnalysis (main, #6810, #10927, Euclidean shifts and single-pair localization), OperatorAlgebraDynamics (main, #6810, circle extension), DufloMoore (main, ordinary window operator), ContinuousWaveletAndWeinsteinTransforms (#6136, full-line transform and balanced positive scales), TypeCotype (#6810, finite matrix estimates). QuantumHarmonicAnalysis owns projective descent, weighted operator averages and positive-frequency mixed localization. No duplicate declaration in the library, board or open heads. The two matching names in Mathlib denote function translation and subgroup commutators (`Mathlib/Algebra/Group/Translate.lean` line 39 and `Mathlib/GroupTheory/Commutator/Basic.lean` line 451).

Source independence: changed passages only, 25 passages compared against 2 sources, no shared expression or reused material. H has 22 of 60 grouped locators overall and 18 of 20 added. Its section headings show independent organization. H §§4.1–4.3 split across Layers 6–8, with §8.4 using H §5.4 before §9.2 uses H §5.3. The affine computations depend on both.

Research link: Halvdansson (2022 preprint, H §§4–5) uses admissibility for convolution estimates and operator wavelets. Kiukas (2006, K Theorems 1–2 and p. 12) characterizes covariant observables on nonunimodular groups. The README links these through the inverse-domain form in §§9.1–9.2.

Scope: mainstream mathematics — Werner, J. Math. Phys. 25 (1984); Luef–Skrettingland, J. Math. Pures Appl. 118 (2018); Kiukas–Lahti–Schultz–Werner, J. Math. Phys. 53 (2012); Halvdansson, J. Funct. Anal. (2023, the pull request's author); venues verified from Crossref and arXiv records.

## Filed text

Filed text: none found.

## Not verifiable

- W, Lemma 3.1 and Propositions 3.2, 3.3 and 3.5, pp. 1405–1407. The publisher at DOI 10.1063/1.526310 returned HTTP 403. No accessible text was available through the sources service.
- RV, journal p. 269. The accessible arXiv:2003.08347v3 has §2.2 and equation (2.3) on pp. 5–6. The journal pagination remains unconfirmed.

Automatic checks set aside as false positives: Both names flagged as missing local declarations are pinned suppliers in the namespace `ContRepresentation.IsTopologicallyIrreducible`. See `exists_hasFormalDegree` in `TauCeti/RepresentationTheory/Continuous/Unitary/SquareIntegrable.lean` line 501 and `mem_squareIntegrableVectors_of_memLp` in `TauCeti/RepresentationTheory/Continuous/Unitary/AdmissibleWindows.lean` line 77.

## Source issues

- **Error** in H at Theorem 4.1, equation (3), p. 13: the source says conjugating D multiplies it by √Δ(x); it should be 1/√Δ(x) under §2.3.1, giving 2 at affine dilation 4; affects nothing.
- **Gap** in H at Theorem 4.2, Step 2, p. 14: the source says uniform convergence permits applying D to the individual singular vectors; it should be justified on domain tests by moving D to the testing vectors before expanding; affects the proof.
- **Gap** in H at Proposition 4.7, p. 16: the source says the pairing can be rewritten using D⁻¹φ before proving domain membership; it should be bounded first and the adjoint domain criterion applied; affects the proof.
- **Gap** in H at Proposition 4.8, p. 16: the source says orthogonality evaluates every spectral term before establishing admissibility of the eigenvectors; it should be preceded by finiteness of each positive-weight integral and the one-coefficient criterion; affects the proof.
- **Misprint** in H at Corollary 4.9, p. 17: the source says both operators are trace class in the proof; it should be enough that the second is positive compact, using Tonelli on its spectral sum; affects nothing.
- **Misprint** in H at Proposition 4.10, equation (9), p. 18: the source says the mask contributes its right Haar integral; it should be the left Haar integral as in (8); affects nothing.
- **Error** in H at Proposition 4.14, p. 20: the source says the adjoint at p = ∞ is defined on the conjugate exponent space as the full dual; it should be restricted to normal functionals there; affects nothing.
- **Error** in H at Proposition 5.5, p. 22: the source says complex bilinearity suffices for the operator representation; it should be sesquilinearity in the inner product convention used; affects nothing.
- **Misprint** in H at Proposition 5.7, p. 23: the source says successive maxima list eigenvalues in nondecreasing order; it should be nonincreasing order; affects nothing.
- **Gap** in H at Proposition 5.21, proof on p. 30: the source says Theorem 4.2 applies to an arbitrary trace-class parameter; it should be a form calculation on domain vectors since DTD can be unbounded; affects the proof.
- **Error** in H at Propositions 5.24 and 5.26, pp. 31–32: the source says mixed admissibility suffices for the two L² inner products; it should be admissibility of both diagonal products, since the identity paired with an admissible projection fails on the affine group; affects nothing.
- **Error** in H at the remark preceding §5.4.2, p. 32: the source says admissibility of a sum forces membership for every constituent window; it should be membership for the summed windows, since opposite inadmissible terms can cancel; affects nothing.
- **Error** in H at Theorem 5.27, p. 33: the source says the first inequality allows any admissible trace-class seed; it should be a nonzero positive seed for the Jensen weights, since even trace zero is possible otherwise; affects nothing.
- **Misprint** in FG at Examples 2.3 and 2.9, pp. 6 and 9: the source says the shift multiplier evaluates the second character on the first position; it should be the conjugate value for translation by subtraction; affects nothing.
- **Misprint** in FG at Theorem 4.8, equation (12), p. 20: the source says the input norm for f ⋆ B uses A; it should be the norm of B; affects nothing.
- **Misprint** in LS at Example 6.1, p. 18: the source says the centered Gaussian projector transform carries an extra phase; it should be the real Gaussian exp(−π‖z‖²/2) by Lemma 6.1; affects nothing.

## For the human reviewers

- none
