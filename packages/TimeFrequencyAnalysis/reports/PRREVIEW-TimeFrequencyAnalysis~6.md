# Review of TimeFrequencyAnalysis (pull request #10927 at cb36d27)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 859 changed lines since `17c6c1f`. The new Lean targets need changes because they omit weighted modulation-space recovery and restrict the Zak criteria to the line without testing the stated box and Gaussian conclusions. I checked the 18 new sections, the affected earlier statements, the 15 sampled targets, the suppliers and the elaborated signatures. There are two small corrections and two format notes, with two source hosts left for human review.

## R01 (P2) — The reconstruction test stops before the weighted result of §12.4

An implementation could pass `hasSum_distribution_gabor` in Suggested.lean, lines 463–469, without estimating a single sample in the mixed sequence norm. It tests Schwartz windows against a Schwartz function. The headline at README lines 47–48 and §12.4, lines 1325–1338, requires dual windows in `W_s`, two-sided coefficient bounds and reconstruction, including the infinite exponents. Even at order zero, the tent `g(t) = (1−|t|)₊` with steps `1, ½` has multiplier `2((1−t)²+t²)` on the unit cell. Both the tent and its dual `g/P` are compactly supported continuous piecewise smooth windows with Fourier decay of order two, hence in S₀ by the same decay for their Gaussian-windowed products. Neither is Schwartz.

Add the coefficient comparison for dual `W_s` windows and the corresponding reconstruction test. Keep the Schwartz result. The following comparison elaborated with `X,Y` full lattices in `E`, `prodAtoms X Y g (x,y) = shift (x,y) g` and `samples` given by `mixedENorm` with counting measures on the two subtypes. The diagonal case uses a single count on any full lattice. The module comment should identify any remaining conclusion that needs a bundled modulation space or its topology.

```lean
example {s : ℝ} {m : E × E → ℝ} (hm : Moderate s m)
    {p q : ℝ≥0∞} (hp : 1 ≤ p) (hq : 1 ≤ q)
    {g h : H} {B D : ℝ} (hg : HasBesselBound (prodAtoms X Y g) B)
    (hh : HasBesselBound (prodAtoms X Y h) D) (hd : Reconstructs (prodAtoms X Y g) (prodAtoms X Y h)) :
    let v := fun w : E × E ↦ (1 + ‖WithLp.toLp 2 w‖) ^ s
    MemModulation 1 1 v (Lp.toTemperedDistribution g) →
    MemModulation 1 1 v (Lp.toTemperedDistribution h) →
    ∃ C : ℝ≥0∞, 0 < C ∧ C < ∞ ∧ ∀ F : 𝓢'(E, ℂ), MemModulation p q m F →
      let N := mixedENorm p q m (stftDistribution (unitGaussian E) F)
      let R := samples X Y p q m (weightedStft g F)
      R ≤ C * N ∧ N ≤ C * R := sorry
```

## R02 (P2) — The Zak signatures miss the general frame criterion and the headline examples

In Suggested.lean, lines 473–501, `IsZak` and `frame_iff_zak` use ℝ and ℤ × ℤ. The zero theorem concerns an arbitrary continuous function. None tests the conclusions about the box and Gaussian at README lines 27–29. Sections 13.1–13.3 apply in every positive dimension. Only §13.4 restricts to the line. For instance in dimension two the unit square gives Zak modulus one, while pairing the first-coordinate Gaussian summands indexed by `k` and `1−k` gives zero at `x₁ = ω₁ = ½`.

Generalize the cell and frame tests to `EuclideanSpace ℝ (Fin d)` with `[NeZero d]` and include the box basis and S₀ obstruction. The latter covers the Gaussian by `FeichtingerAlgebra.unitGaussian` in Tau Ceti’s `Analysis/Fourier/STFT/Feichtinger.lean`, lines 264–268. These signatures elaborated with `E₀` that space, `H₀` its complex L², `I₀ = Fin d → ℤ`, and `atoms` the coordinatewise integer shifts.

```lean
example (g : TauCeti.TimeFrequencyAnalysis.FeichtingerAlgebra E₀) (A B : ℝ) :
    ¬ HasFrameBounds (atoms g.toL2) A B := sorry
example (g : H₀) (hg : ∀ᵐ x ∂(volume : Measure E₀),
    g x = if ∀ i, x i ∈ Set.Ioc (0 : ℝ) 1 then 1 else 0) :
    ∃ b : HilbertBasis (I₀ × I₀) ℂ H₀, ∀ n, b n = atoms g n := sorry
```

## C01 — The pin already proves several retained acceptance tests

In Suggested.lean, line 74, `exact TauCeti.TimeFrequencyAnalysis.inner_wignerL2 k h f g` closes the goal directly (Tau Ceti, `Analysis/Fourier/STFT/Wigner.lean`, line 180). The two parts at line 68 are `ambiguity_eq_stft` and `wigner_eq_stft` (same directory, `Ambiguity.lean` line 83 and `Wigner.lean` line 50). The closed range at line 143 is `FeichtingerAlgebra.isClosed_range_toL1` after `range_toL1` (`Feichtinger.lean`, lines 223–231). Keep the statements in §§2.1–2.3 and 5.1, name their implementations there, and retire these redundant admissions.

## C02 — The description omits two new suppliers and the extent of the Lean replacement

“The earlier prototypes now use the pinned STFT and Feichtinger APIs” leaves the removals implicit. Add that the revision replaces 19 local declarations with library APIs, including the Moyal, symplectic duality and Weyl existence results, and that §10.6 uses NoncommutativeIntegration §§2.2–2.3 and OperatorsOnBochnerSpaces §3.2 (README line 1151). The description already names HeisenbergImprimitivity.

## N01 — Several new declarations lack docstrings

In Suggested.lean, for example lines 325, 347, 397, 401, 476 and 491, add a short mathematical docstring to each undocumented declaration.

## N02 — The new Lean names are hard to find from the README

Add the corresponding identifiers at the statements in Layers 10–13, for example `memModulation_iff` in §10.3 and `gabor_duality` in §12.3. In §3.3 line 286 identify `inverseFourierSnd` as the local alias of `Lp.partialFourierInvSnd`.

## Verified sound

Previous review of #10555 at `78c908a` had no blocking findings. Its C01 concerned that description alone. C02 is resolved by “The first index is the window” and the linked `HilbertBasis.lean` at `16d6343`, lines 75–101. C03 is resolved by “including the `SegalBargmann` and `Schroedinger` modules” and the present Fock pin. C04 is resolved by “concentration g ho (b i) = (r i : ℂ) • b i” at line 266. Its scope question concerned unchanged §9.5.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 shift, cocycle | T₁M¼ vs M¼T₁ | first phase e(−¼)=−i, reverse 1, both preserve norm 1 | agrees | — |
| 1.2 STFT, Fourier slice | indicators [0,1], [−1,0] at (1,¼) | integral of e(−t/4) = 2(1−i)/π = coefficient | agrees | — |
| 1.2 covariance | a=1, b=0, ω=¼ | change of variable gives −i times untranslated coefficient, e(−¼)=−i | agrees | — |
| 1.3 integrability, Moyal | unit f=k=g, h=ig | squared norm 1, mixed integral i = 1·i | agrees | — |
| 1.4 adjoint, reconstruction | unit g, h=ig or h perpendicular to g | A_h* A_g f = i·f or 0, pairings i or 0 | agrees | — |
| 2.1 centered shift and ambiguity | (1,¼), same indicators | shift phase e(−⅛), coefficient e(⅛)·2(1−i)/π = 2√2/π | agrees | C01 |
| 2.2 parity and midpoint | unit even and odd g on line | P gives ±g, W(0,0)=2⟨Pg,g⟩=±2 | agrees | C01 |
| 2.2–2.3 L² classes | d=1, unit inputs | dilation contributes ¼ to squared norm, prefactor 4 yields 1 = ambiguity norm squared | agrees | — |
| 2.3 symplectic transform | u=(1,0), z=(0,¼) | σ(z,u)=¼, negative character −i = ordinary translation multiplier at Jz | agrees | — |
| 2.3 duality | unit Gaussian at zero | ∫W = ∫2 exp(−2πr²) = 1 = A(0) | agrees | — |
| 2.3 Wigner pairing | f=k=g unit, h=ig | first Wigner factor −iW, pairing i = 1·i | agrees | C01 |
| 3.1–3.2 weak Weyl uniqueness | u unit, v=iu | symbol −iW(u,u), image of u is −iu = ⟨iu,u⟩u | agrees | — |
| 3.3 inverse second transform | a=2 exp(−2π(q²+p²)) | inverse gives √2 exp(−2πq²−πy²/2), midpoint yields γ(s)γ(t), both norms 1 | agrees | N02 |
| 4.1 bounded mask | mask 1, unit g, h=ig | compression iI, weak form i⟨k,f⟩, norm 1 | agrees | — |
| 4.2 mixed Weyl symbol | h=ig | synthesis factor i = W(ig,g)/W(g,g) at nonzero values | agrees | — |
| 4.3 trace | mask i on unit square, h=ig unit | trace i·i=−1, integrated rank-one trace −1 | agrees | — |
| 4.4 Berezin | mask 1, h=ig, u=g unit | i⟨u,u⟩=i=∫i times reflected spectrogram | agrees | — |
| 4.5–4.6 concentration | empty Ω, unit g | T=0, trace=0, leakage=0, transition count 0 | agrees | — |
| 5.1 Gaussian, closed range | d=1, f=γ and zero | Gaussian coefficient L¹ norm 2, zero 0, matching S₀ norms | agrees | C01 |
| 5.2 window comparison | g=2γ, f=γ on line | 4≤4·2, 4·2≤4·4, zero window gives 0 for any f | agrees | — |
| 5.6 trace on symbols | W(γ,γ) | trace of rank-one projection 1 = integral 1, coefficient norm ≥1 | agrees | — |
| 6.1 projection | g=2γ, zero | diagonal 4/4=1, zero kernel 0/0=0 excluded | agrees | — |
| 6.2 mixed spectrogram | z=0, f=h=g unit, k=ig | integral i, ambiguity product 1·conj(−i)=i | agrees | — |
| 6.3 phase recovery | h=if, zero window vs Gaussian | self-ambiguities equal, Gaussian zero set empty, zero window loses all signals including 0 versus γ | agrees | — |
| 7.1–7.2 Fock normalization | γ, first Hermite | weighted representatives 1, ζ with squared norms 1,1 | agrees | — |
| 7.3 Toeplitz | mask i, k=f=γ | compressed pairing i = i∫exp(−r²)/π | agrees | — |
| 7.4 STFT basis | (n,m)=(0,1),(1,0) | first gives ζ, swapped gives −conj ζ | agrees | — |
| 8.1 radial blocks | a=1 and exp(−t), d=2,n=1 | moments 2!/2!=1 and 2!/(8·2!)=⅛ | agrees | — |
| 8.2 disk and 8.4 converse | πR²=1, n=0 | eigenvalue 1−exp(−1) = gamma CDF, disk radius recovered 1/√π | agrees | — |
| 9.1 strict and inclusive counts | Gaussian disk πR²=1, t=1−exp(−1) | counts 0 and 1, errors 1 and 0, D≥1−t by Σλ=1 and λ≤t | agrees | — |
| 9.2–9.3 dilation and perimeter | empty set | leakage ratio 0 for R>0, perimeter bound 0 | agrees | — |
| 9.4 maximal selection | same disk, J={0} | error 2−2(1−exp(−1))=2/e, upper bound 2D≥2/e | agrees | — |
| 9.5 moment | line Gaussian | ∫r exp(−πr²) dz=½, perimeter estimate gives D≤πR/2 | agrees | — |
| 10.1 Schwartz action | z=(1,¼), t=1 | e(⅛)e(⅛)g(0)=ig(0)=π(z)g(1), translation gives polynomial seminorm growth | agrees | — |
| 10.1 distribution STFT | δ₀, g replaced by ig | evaluation −i conj g(−x), L² test pairing also scales by −i | agrees | N01 |
| 10.1 covariance and growth | δ₁=T₁δ₀ | e(−ω)conj g(1−x) both ways, bounded but no frequency decay for g(0)≠0 | agrees | — |
| 10.1 synthesis and transpose | F=δ₀, h=iγ, u=g=γ | integral iγ(0)=i·2^(¼), pairing i·γ(0), g=0 gives 0 | agrees | — |
| 10.1 rapid decay | F=γ vs δ₀ | Gaussian modulus exp(−πr²/2) vanishes rapidly, δ₀ gives constant 2^(¼) along x=0 | agrees | — |
| 10.2 weights | s=1, z=1,w=−1 | v(0)=1≤4, reciprocal 1≤2/2, m(0)=0 violates positivity | agrees | — |
| 10.2 mixed norm and endpoints | 2×3 rectangle, m=2 | p=1,q=∞ gives 4, reversed 6, p=q=2 gives 2√6 = product norm | agrees | — |
| 10.2 completion, truncation | disjoint unit cells with values 2⁻ʲ, j≥1 | L¹ tail after N equals 2⁻ᴺ = geometric remainder, L∞ constant truncation error 1 | agrees | — |
| 10.2 scalar vs Bochner | a(x,ω)=1 for 0<x<ω<1 | for 0<ω<1 inner supremum 1, distinct slices distance 1, no essentially separable range | agrees | — |
| 10.2 Hölder, translation | unit box and reciprocal weighted test | pairing 1=2·½, shifting unit atom from 0 to 1 doubles v₁ cost | agrees | — |
| 10.2 Young | unit-square indicators, both inputs (2,2) | tent product supremum 1=1·1, integral 1=1·1 for (1,1) | agrees | — |
| 10.2 discrete convolution | sequence (1,1) convolved with itself | (1,2,1), supremum 2=√2·√2, sum 4=2·2 | agrees | — |
| 10.3 kernel and projection | g=γ,h=iγ,z=w | kernel i, modulus 1, Gaussian projection fixes Vγγ since ∫exp(−πr²)=1 | agrees | — |
| 10.3 window comparison | g=2γ and g=0 | at N=1, norms 2 and 0, reverse tests 1≤2·2 and 1≤2·0 respectively | agrees | N02 |
| 10.3 identifications | γ and δ₀ in dimension one | γ norms 2 and 1 in M¹ and M², δ₀ outer norm infinite exactly for finite q | agrees | — |
| 10.3 embedding and density | γ, m=1 | norms 2,1,1 at exponents 1,2,∞, tail L² error exp(−πR²/2) | agrees | — |
| 10.3 shift and Fourier | π(1,2)γ | Fourier peak (2,−1) evaluates rotated weight at (1,2), unit weight norms both 1 in L² | agrees | — |
| 10.4 pairing and separation | F=γ,G=iγ | integral −i = ⟨iγ,γ⟩, G=γ gives 1 | agrees | — |
| 10.4 finite-grid dual | p=1,q=2, rows (1,2),(3,0) | dual norm √(2²+3²)=√13, test maxima weighted (2,3)/√13 yield √13 | agrees | — |
| 10.5 weighted windows | s=0,g=γ,F=δ₀ | pairing gives γ(−x), finite inner supremum 2^(¼), outer L¹ infinite | agrees | — |
| 10.5 shift continuity and samples | h=g=γ, D=[0,1]² | local supremum integral (1+√2)², integer samples sum (Σ exp(−πk²/2))² finite, zero shift difference 0 | agrees | — |
| 10.5 weighted reconstruction | g=2γ, F=γ | synthesis 4γ = ‖2γ‖²γ, mixed coefficient norm twice Gaussian value | agrees | — |
| 10.6 interpolation | (1,2) to (2,1), θ=⅓ | reciprocals 5/6,2/3, reversed outer strip gives ⅓+⅔·½=2/3 | agrees | — |
| 11.1 Bessel, analysis and adjoint | u=(1,i), f=1 | C=(1,−i), D(a,b)=a+ib, DC=2, norms √2 | agrees | N01 |
| 11.1 summability and lower bounds | constant infinite family 1, empty family | divergent squared sum despite Lean tsum 0, empty synthesis 0, frame lower bound fails at f=1 | agrees | — |
| 11.1 Riesz and biorthogonal dual | u=2e₁ in ℂ² | synthesis norm squared 4 times coefficient square, dual e₁/2 bound ¼ yields 4, e₂ missed | agrees | — |
| 11.1 canonical dual and Parseval | u=(1,1) | S=2, dual (½,½) bound ½, normalized pair bound 1, either dual product 1 | agrees | — |
| 11.1 projection, minimum norm | same pair, f=1 | (1,0) projects to (½,½), squared norm ½≤1, difference orthogonal | agrees | — |
| 11.2 commutation | (1,0),(0,¼) | pulled-back cocycle e(−¼)=−i, reverse 1, commutator −i | agrees | — |
| 11.2 adjoint and volume | a=2,b=⅓ | c=⅔, adjoint steps 3,½ give 3/2, double steps 2,⅓ | agrees | — |
| 11.3 mixed operator | box g, h=ig on integers | S=iI, adjoint −iI=S_g,h, conjugating by shifts preserves iI | agrees | — |
| 11.3 canonical windows | g twice unit box | S=4I, dual half-box amplitude, normalized amplitude 1, both reconstructions I | agrees | — |
| 11.3 Gram estimate | a=(1,i), translates 0,1 | absolute correlations 2,1≤2, zero window yields 0=0 | agrees | — |
| 11.4 painless multiplier | a=1,b=½, unit box | P=2, dual amplitude ½, tight amplitude 1/√2, half-width box leaves gaps with P=0 | agrees | — |
| 11.4 bump and critical box | normalized bump, a=½,b=2 at criticality | sum after normalization P/P=1, critical amplitude √2 gives norm² 2·½=1 | agrees | R02 |
| 12.1 reindexing | μ=(1,¼) | adjoint phase −i, opposite coefficient phase i, product 1 | agrees | — |
| 12.1 Janssen, scalar test | dimension zero g=1,h=i,f=u=1 | c=1, left i, operator sum i, absolute sum 1 and scalar i | agrees | — |
| 12.2 periodization | integer box g=h=f=u | periodization 1 by Parseval, coefficient 1 at zero and 0 elsewhere | agrees | — |
| 12.2 character sign | Λ generated by μ=(1,¼) and (0,1), f=π(−μ)u, h=π(μ)g, unit inputs | A(f,u)(−μ) times conjugate A(g,h)(−μ)=i, direct V_g h(μ)⟨u,π(μ)f⟩=i | agrees | — |
| 12.2 Wexler–Raz | steps 1,½, unit box with half-amplitude dual | mixed product I, adjoint samples ½δ, rescaled pairing 1, h=0 fails both | agrees | — |
| 12.3 Bessel transfer | same unit box both windows | primal bound 2, adjoint orthonormal sequence bound 1=c·2 | agrees | — |
| 12.3 trace limit | integer lattice, g unit box, f=γ | G_g=I, diagonal of G_f=1, trace/#J=1, difference sum and adjoint energy 1, overlap at shift one (N−1)/N→1 | agrees | — |
| 12.3 duality, density | steps 1,½ and reverse adjoint | frame bounds 2,2 give Riesz 1,1, c=½≤1, adjoint c=2≥1 | agrees | N02 |
| 12.3 critical basis | integer box and zero | critical Parseval norm²=1 yields ONB, zero fails both positive lower bounds | agrees | — |
| 12.4 Schwartz testing | δ₀, dual Schwartz pair, u=γ | transposed value γ(0)=2^(¼), rapid test decay sums against bounded samples | agrees | — |
| 12.4 weighted coefficient bounds | tent, steps 1,½, m=1,p=q=2 | P ranges from 1 to 2, coefficient norm between signal norm and √2 times it | missing in Lean | R01 |
| 12.4 projection and synthesis | dimension zero, g=2,h=½,F=i | coefficient 2i, synthesis i, range projection 1, scalar and norm errors 0 | agrees | R01 |
| 12.4 endpoints | δ₀ and g(0)≠0, integer frequencies | zero-position samples constant conj g(0), sup tail stays positive, rapidly decreasing tests give scalar tail →0 | agrees | R01 |
| 13.1 cell measure, coefficients | f=1_D and T₁f | cell volume 1, transforms 1 and e(−ω), k=−1 coefficient of second 1 | agrees | N01 |
| 13.1 unitary and inverse | two adjacent translated unit boxes | two nonzero slices of coefficients 1,1, integrated square 2=signal norm² | agrees | R02 |
| 13.1 shifts, Fourier law | m=n=1, x=½,ω=¼ | seam i, shift i, Fourier factor e(⅛), zeroth demodulated coefficient f̂(¼)=2(1−i)/π for box | agrees | — |
| 13.2 Bessel and exact bounds | g=2i times box | squared modulus 4, frame and Riesz bounds 4, dual i/2, product 1 | agrees | R02 |
| 13.2 lower-bound failure | g=box plus its unit translate | squared modulus 2+2cos(2πω) ranges 0–4, Bessel bound 4, no positive lower bound | agrees | R02 |
| 13.2 basis and discontinuity | unit box, frequency ½ | cell transform 1, adjacent value −1, Fourier basis norm 1 | agrees | R02 |
| 13.3 seam obstruction | one unit square | phase mixed increments 1 and 0, incompatible for a nonvanishing lift | agrees | R02 |
| 13.3 continuous windows | Gaussian, d=2 | first coordinate at (½,½) gives opposite equal summands, essential infimum 0, no frame | agrees | R02 |
| 13.4 domains and shifts | γ, m=1,n=2 | conjugated X=X+1, P=P+2, Gaussian derivatives −2πiPγ and 2πiXγ | agrees | — |
| 13.4 weak commutator | unit Gaussian | Pγ=iXγ, ‖Xγ‖²=1/(4π), difference i/(2π), group quotient limit −2πi | agrees | — |
| 13.4 Balian–Low | unit box | time moment squared ⅓, frequency integral ∫sin²(πξ)/π²=∞, ONB cancellation would give 0≠i/(2π) | agrees | — |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.6 | NoncommutativeIntegration §2.2 | yes | yes | Line 391, common Hausdorff space and compatible pairs of injections |
| 10.6 | NoncommutativeIntegration §2.3 | yes | yes | Line 417, strip symmetry and operator interpolation |
| 10.6 | OperatorsOnBochnerSpaces §3.2 | yes | yes | Line 133, ordered exponents with lower endpoint finite, reverse each pair separately |
| 11.2 | HilbertModules/HeisenbergImprimitivity §1.1 | yes | yes | Line 114, pullback of ψ(m) gives e(−x·η) |
| 11.2 | HilbertModules/HeisenbergImprimitivity §1.2 | yes | yes | Line 148, double annihilator for closed subgroups |
| 11.2 | HilbertModules/HeisenbergImprimitivity §1.3 | yes | yes | Line 169, product of covolumes 1 for counting measures |
| 12.1 | HilbertModules/HeisenbergImprimitivity §2.3 | yes | yes | Line 256, Poisson with inverse covolume and Schwartz inputs |
| 12.1 | HilbertModules/HeisenbergImprimitivity §2.4 | yes | yes | Line 330, adjoint on ξ, pointwise absolutely summable Euclidean identity |
| 12.2 | HilbertModules/HeisenbergImprimitivity §1.2 | yes | yes | Line 148, apply quotient identification to L=Λ° to get the characters of Z/Λ |
| 10.2 | BochnerSpaces §4.1 | yes | yes | Contract only, line 441, finite mixed Minkowski |
| 10.2 | BochnerSpaces §4.2 | yes | yes | Contract only, line 464, equal finite exponents and σ-finite measures |
| 7.1 | SpecialFunctionsAffineHeisenbergGroups §3.4 | yes | yes | Line 700, one-variable Fock basis and isometry |
| 7.2 | SpecialFunctionsAffineHeisenbergGroups §3.1 | yes | yes | Line 594, Hermite matrix elements |

- 30 of 34 new numbered source locators read. Faulhuber v1, 8.8, 8.10, 8.15–17, 6.10, 6.13–14, 6.16, 9.1–2, 9.4–10, 9.15. Cordero–Nicola v1, 2.4–7 (unweighted). Jakobsen–Lemvig v1, 5.1, 5.6–7, 6.1–2, 6.4–5, with Remark 1, p. 6.
- 25 earlier comparisons across seven texts. Faulhuber 3.2, 3.5–6, 7.11–12, (8.4), 8.19–20. AGR17 (2.1)–(2.4), next display, (2.14)–(2.15), (2.18). LS17 §§2.6.2, 2.7, Cor. 6.4.1. Jak16 4.5, 4.10. Bar22 2.2.3. DO21 2.12, 2.15. AGR14 3.3 (compact, strict). §7.3 follows by conjugation.
- 13 section citations above. All 47 earlier layer and section headings retained, all 48 transitions editorial, including the supplier paragraph parsed as 3.45. Both counts were already required in §9.1. No outside change beyond the record. Core flag present.
- 10 pin witnesses in Tau Ceti’s `Analysis/Fourier/STFT` include `Basic.lean` 69, 164, 198, `Moyal.lean` 193, 204, `Duality.lean` 69, `Weyl/Basic.lean` 79, `Localization/Basic.lean` 43, `SchroedingerSchwartz.lean` 66 and `Schwartz.lean` 73.
- 9 further pin witnesses include Tau Ceti `MeasureTheory/Function/Lp/Iterated.lean` 137, 211, `Analysis/InnerProductSpace/Frame/Bounded.lean` 34 (finite), `Analysis/Fourier/Torus/UnitCube.lean` 77, `Analysis/Fourier/LpSpace/Modulation.lean` 197 and Mathlib `Analysis/Distribution/TemperedDistribution.lean` 161, `Analysis/Fourier/AddCircleMulti.lean` 268, 288, `Topology/Homotopy/Lifting.lean` 506.
- All automatic checks passed, including the targeted build and supplier-gap check. Reruns gave `depcheck: 160 roadmaps, 1123 edges, 0 problem(s)` and `sections: 0 finding(s) against 17c6c1f0dce6 (CYCLE, UNRESOLVED and HELD block)`.
- Direct elaboration gave only 50 `sorry` warnings. All 71 `#check @name` types compared. No required binder vanished from the four flagged definitions. The lattice theorems retain both instances. The one-tactic probe closed one of 50 goals directly. Higher-dimensional Zak existence, frame equivalence and both downstream probes elaborated.
- Filed text: none found.

Downstream use: density from the Summary and §12.3, 5 clauses: full lattice → §11.2, counting covolume → HeisenbergImprimitivity §1.3, frame → §11.1, Parseval generator → §11.3, squared norm c and c≤1 → §§12.2–12.3 and `covolume_le_one_of_frame`.

Downstream use: weighted recovery from the layer guide and §12.4, 6 clauses: distribution → §10.1, moderate weight and exponents → §10.2, norm → §10.3, dual test windows → §§10.4–10.5, dual window expansion → §§11.1–11.3, mixed coefficients and endpoint topology → §12.4 (R01).

Downstream use: critical sampling from the Summary, 5 clauses: positive dimension and cell → §13.1, box → §11.4, frame iff essential bounds → §13.2, continuous Zak zero → §13.3, Gaussian inclusion → §§5.1, 5.5 (R02).

Overlap check: read QuantumHarmonicAnalysis (main and #10928, mixed states), FractionalFourierTransform (#3283, rotations), SegalBargmannSpaceAndCoherentStates (#3282, coherent states), HilbertTransformAndLittlewoodPaleyTheory and TypeCotype (#6810, UMD and random sums), QuantumHarmonicOscillator (dynamics), HeisenbergImprimitivity (lattices and Schwartz identity) and ExponentialRieszBasesAndKadec (#3378, complete exponential bases). TimeFrequencyAnalysis owns scalar Gabor systems, incomplete Riesz estimates and weighted coefficients. No conflicting target or dropped citation in #6810.

Source independence: 35 passages compared with three texts (changed passages only), including five further comparisons of the opening, §§10.4, 11.3, 12.3 and the Zak docstring. No shared expression or reused table found. Largest share Faulhuber, 19 of 34 added locators. Contents independent, §§10–13 use material from Chapters 8, 6 and 9, with adjoint duality before Zak by the separate §§12.1–12.3 route. Gröchenig’s weights and Lemvig–Nielsen unavailable.

Research link: The README’s lattice recovery question leads to density and Wexler–Raz duality in Jakobsen–Lemvig (2016), §§5–6. Cordero–Nicola (2019), §2 and the kernel theorem argument, use Gabor discretization to study operators on modulation spaces.

Scope: mainstream mathematics — harmonic analysis, [Jakobsen–Lemvig](https://www.sciencedirect.com/science/article/pii/S0022123615004152), JFA 270 (2016), [Cordero–Nicola](https://link.springer.com/article/10.1007/s00041-017-9573-3), JFAA 25 (2019), and [Gröchenig](https://link.springer.com/book/10.1007/978-1-4612-0003-1), Birkhäuser (2001), verified on publisher pages. No author or repository owner matches SimonHalvdansson. Lattice reconstruction builds directly on pinned STFT and Fourier series.

## Not verifiable

- Gröchenig, *Weight functions*, Lemma 5.1 and Theorems 5.2, 6.11. The sources service could not classify the Fields Institute host.
- Lemvig–Nielsen §1.1. The sources service could not classify the DTU Orbit host.
- Gröchenig, *Foundations*, Theorem 3.2.1. The publisher preview did not expose the chapter text. The Moyal comparison uses AGR17 and the pinned theorem.

## Source issues

- **Misprint** in AGR17 v3 at the integral following (2.14), p. 17: the source says the input signal lies in L² of phase space; it should lie in L² of position space; affects nothing.
- **Error** in Fau22 v1 at Proposition 8.15(b), p. 111: the source says inversion divides by the pairing of arbitrary Schwartz windows; it should require nonzero pairing, since orthogonal windows give zero composition; affects nothing.
- **Error** in Fau22 v1 at Lemma 8.19, p. 114: the source says integrable cross-coefficients force both inputs into S₀; it should require both inputs nonzero, since the zero window hides any signal; affects nothing.
- **Gap** in Fau22 v1 at Theorem 9.6, p. 122: the source says the product of two L² Zak transforms has an L² expansion; it should first restrict to bounded transformed tests or assume a Bessel window; affects nothing.

## For the human reviewers

- The cited Fields Institute PDF at README line 1637 and DTU Orbit PDF at line 1243 could not be classified by the sources service. Can their hosting and access status be confirmed?
