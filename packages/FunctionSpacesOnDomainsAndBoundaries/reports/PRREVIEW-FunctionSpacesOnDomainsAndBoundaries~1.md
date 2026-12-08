# Review of FunctionSpacesOnDomainsAndBoundaries (pull request #4808 at 2e01f2c)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: four items restate or rebuild what SobolevPolynomialApproximation, a roadmap on main that this README never names, already states (the compact embedding `W^{k+1,p}(Ω) → W^{k,p}(Ω)` word for word, and in part the composition with diffeomorphisms, the density of smooth functions and the polynomial Poincaré inequality on cubes). No stated theorem, Check or Lean statement was found false: every Check was recomputed, `Suggested.lean` elaborates with `sorry` as its only warning, and no supplier is upward. There are five small corrections (two lemma numbers off by one, citations without theorem numbers, four library names that exist neither at the pin nor in the cited roadmaps, a supplier contract narrower than its use, the carrier of the restriction spaces) and one format note. The books cited most could not be read, which is left to the human reviewers.

## R01 (P2) — Four items restate or rebuild statements of SobolevPolynomialApproximation, which is on main and is not cited

An implementer of §6.4 would prove again a theorem that already has an owner, and a reader cannot tell which of the two roadmaps a later one should cite. SobolevPolynomialApproximation on main states:

- §4.3: on a bounded Lipschitz domain and for `1 ≤ p < ∞`, `W^{k+1,p}(Ω) → W^{k,p}(Ω)` is compact, from the first-order Rellich theorem applied to the components. This is the "Compactness" deduction of §6.4 (line 865), by the same route.
- §2.1: `u ↦ u ∘ Φ` is bounded `W^{k,p}(Ω) → W^{k,p}(Ω′)` for a `C^k` diffeomorphism with bounded derivatives, `1 ≤ p ≤ ∞`. The integer-order statement of §5.3 (line 709) is this with `C^{m−1,1}` in place of `C^m`.
- §5.2: restrictions of `C_c^∞` are dense in `W^{k,p}(Ω)` for `p < ∞`, on domains star-shaped with respect to a ball. The "Density" deduction of §6.4 (line 864) is the same statement on bounded Lipschitz domains.
- §4.1 (Bramble–Hilbert): `|u − Q^m u|_{j,p} ≤ C (diam Ω)^{m+1−j} |u|_{m+1,p}` on domains star-shaped with respect to a ball, for `1 ≤ p ≤ ∞`. Step 2 of the route of §10.2 (line 1378) derives this inequality on cubes by induction from the first-order one.

The smallest change: replace the compactness item of §6.4 by a citation of SobolevPolynomialApproximation §4.3; in §5.3 and in the density item of §6.4 cite its §2.1 and §5.2 and say in one clause what is added here (Lipschitz `(m−1)`-th derivative and the fractional orders; Lipschitz domains that are not star-shaped); in §10.2 take the polynomial inequality on a cube from its §4.1 (the `L²` projection `π_S` fixes polynomials and is bounded on `L^p(S)`, so `u − π_S u = (1 − π_S)(u − Q u)`), with the entry on the `*Needs:*` line; and add the roadmap to the scope section and to the supplier contracts.

## C01 — In §1.2 the two lemma numbers of Di Nezza–Palatucci–Valdinoci are each one too high

A reader who opens "their Lemma 5.2" for the zero extension of a function supported in a compact subset finds the reflection lemma, and at "their Lemma 5.3" for the reflection finds the lemma on multiplication by a Lipschitz cutoff. In the arXiv text (1104.4345v3, §5) the extension by zero is Lemma 5.1, the even reflection is Lemma 5.2, and Lemma 5.3 is the cutoff multiplication that §1.1's localization uses; Theorem 5.4 is as cited. The route (lines 190 and 192) and the reference list (line 1707) would read "Lemma 5.1" and "Lemma 5.2", and §1.1 could cite Lemma 5.3. I read the arXiv version, not the journal's; the other eleven locators into this paper (Propositions 2.1 and 2.2, Theorems 2.4, 5.4, 6.5, 6.7, 6.10, 7.1 and 8.2, Corollary 7.2) agree with it. Theorem 6.5 is stated there for compactly supported measurable functions and Theorem 2.4 is given without proof (it refers to Adams), which the README's wording does not contradict.

## C02 — Several theorems are cited by an author, a year or a chapter only

The principal results of §3.1 and §3.2 (Gagliardo 1957; "Nečas, Chapter 2"; "Leoni, Chapter 18"), §8.4 ("Lions–Magenes I, Chapter 2"), §9.2 (Rychkov 1999), §9.4 ("McLean, Chapter 3"), §9.5 (Jonsson–Wallin 1984; Jerison–Kenig 1995), §10.1 and §10.2 (Jones 1981) and §10.3 (Maz'ya–Poborchi, no place at all) cannot be found in their sources without reading a chapter or a whole book, and the description of the pull request says that the numbers which are given were not checked against the sources. For Gagliardo's paper the numbers are Teorema 1.I (the characterization for `p > 1`, pp. 289–290) and Teorema 1.II (`p = 1`, p. 290), which I read; both are stated there for domains whose boundary is locally a Lipschitz graph, as §3.1 and §3.2 state them. The others need the theorem or section number from the text.

## C03 — Four library names in code font exist neither at the pinned Tau Ceti nor in the roadmaps they are attributed to

`TauCeti.slobodeckijEnergy` and `TauCeti.FractionalSobolev` (Conventions line 95, §1.1 line 146, the OperatorsOnBochnerSpaces contract), `W1p.frontierTraceTop` (the PDE contract, line 1624) and `TemperedDistribution.MemBesov` (line 1634) are not declared at the pin `2fd255d`, and the README and `Suggested.lean` of OperatorsOnBochnerSpaces and of PDE on main do not contain them, so a reader cannot open any of them, and the claim that `slobodeckijEnergy` in `Suggested.lean` is a "verbatim copy" cannot be checked. The progress notes of those two roadmaps link `TauCeti.FractionalSobolev`, `TauCeti.W1p.frontierTraceTopOfIsLipschitzDomain` and declarations under `TauCeti.BesovSpace`, which suggests that two of the four names are not the library's. The README already does the right thing for the interpolation declarations (line 1656, "from revision `f98bd9c3c20` on"): say the same for these, with the names as the library has them, or describe the objects in prose.

## C04 — The contract with PseudodifferentialOperators §5.3 states the complex identity for one `p`, and §9.3 uses it for two

The supplier contract (line 1664) lists `[H^{s₀,p}, H^{s₁,p}]_θ = H^{s_θ,p}`, while the first identity of §9.3 is `[H^{s₀,p₀}(Ω), H^{s₁,p₁}(Ω)]_θ = H^{s_θ,p_θ}(Ω)` and names that section as its source on `ℝ^d`. The supplier does state the mixed form (`[H^(s₀,p₀),H^(s₁,p₁)]_θ=H^(s_θ,p_θ)`, `1 < p₀, p₁ < ∞`), so nothing is missing; the contract line would say so. The same section states the real identity for `1 ≤ p ≤ ∞`, which also covers the endpoint case of §7.2 for which the README goes to ClassicalApproximationSpaces CA-D06.

## C05 — The restriction spaces of negative order have no stated carrier

The Conventions (line 115) define `X(Ω)` as "the space of restrictions `U|_Ω`", which for `s ≤ 0` needs distributions on `Ω`, an object the README does not name; §9.4 then uses `H^s(Ω)` as the quotient `H^s(ℝ^d)/H^s_{ℝ^d∖Ω}`. The two descriptions agree, since the kernel of restriction is the subspace of elements that vanish against `C_c^∞(Ω)`, but the statements of Layer 9 can only be written against one of them. The Conventions would define `X(Ω)` as that quotient, with the restriction map into Mathlib's distributions on `Ω` as a remark.

## N01 — The last section comment of `Suggested.lean` has no declaration under it

`/-! ## Supplier contracts -/` (line 630) is followed only by `#check` lines; a plain comment would do.

## Questions for the author

- §5.3 cites Adams–Fournier, Theorem 3.41, for diffeomorphisms of class `C^{m−1,1}`. As far as I remember that theorem assumes an `m`-smooth map, that is of class `C^m` up to the boundary; does it cover a Lipschitz `(m−1)`-th derivative, or is the extension the README's own (then say so, as the route already proves it)? I could not read the book.
- §6.4 cites "Stein, Chapter VI, §3.3, Theorem 5". Is Theorem 5 not stated in §3.1 and proved in §3.3? I could not read the book.
- §10.2 allows a disconnected `Ω` whose components have diameter at least `r`. Is that Jones' own hypothesis (his radius of `Ω`), or an extension of his theorem for connected domains? The article's page was not readable from here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 energy, scaling and jump Checks | `u(λx)` on `ℝ^d`; indicator of `(0,1/2)` in `(0,1)`; diagonal in `ℝ≥0∞` | factor `λ^{τp−d}`; wrong exponent gives `λ^{(d+τ)p−2d}`, equal iff `p=1`; inner integral `((1/2−x)^{−sp}−(1−x)^{−sp})/(sp)`; `0/0 = 0` | true | none |
| 1.2 extension, order `0<s<1` | zero extension of `1` on `(0,1)`; source at Theorem 5.4 | energy finite iff `sp<1`; source: `C^{0,1}`, bounded boundary, `p ∈ [1,∞)` | true | C01 |
| 1.3 embeddings, slit disk | `p*_s` scaling; slit integral; `d=1` | `λ^{(d−sp)/p−d/q}` bounded iff `q=p*_s`; `∫∫(a+b)^{−1−sp} ≈ ∫r^{−sp}dr = ∞` iff `sp ≥ 1`; `p=1` excluded by `s<1≤sp` | true | none |
| 2.1–2.3 boundary spaces | `d=1` (two points, counting measure); `log log` trace on the circle | energy finite for all `g`; Dirichlet integral `≤ π·[1/log(e/r)]_0^1 = π`; arc angle `2arccos(r/2) ≤ π` | true | none |
| 3.1 Gagliardo, `1<p<∞` | half-plane `p=2`; `d=1`; Gagliardo Teorema 1.I | `∫_0^∞ 2⟨ξ⟩²e^{−2y⟨ξ⟩}dy = ⟨ξ⟩`; range is all of `ℝ²` in `d=1`, equal to the energy set | true | C02 |
| 3.2 `p=1` | Gagliardo Teorema 1.II; cutoffs `(1−y/t_k)_+` | `∫|χ_k′| = 1`, so `‖∂_y u‖_1 ≤ Σ‖g_k−g_{k−1}‖_1 ≤ 2‖g‖_1` | true | C02 |
| 3.3 `p=∞` | `|x−x₀|^{1/2}` on the square; empty `Ω`; norm bound | degree `p/2−1−sp+2 > 0` iff `s<1/2+1/p`; `1−1/p<1/2+1/p` iff `p<4`; `|f| ≤ M+K·diam`, `|∇f| ≤ K` | true | none |
| 3.4 trace Sobolev | `d=3,p=2`; `p=1`; scaling | `p^♯=4`; `p^♯=1`; `(d−1)/p^♯ = d/p−1` iff `p^♯=(d−1)p/(d−p)` | true | none |
| 4.1 multiplicative and `ε` forms | Young; `(1−nx)_+`; chart family `u_n`; scaling | exponents `η^{−1/(p−1)}` and `η`; `1 ≤ ε + C/(2n)` fails; `‖∇u_n‖_1 → ∫χ dσ = ‖Tu_n‖_1`; both sides `λ^{1−d}` | true | none |
| 4.2 compactness | `d=1`; `r^k cos kθ` on the disk | finite rank in `d=1`; `π`, `kπ`, `π/(2k+2)` | true | none |
| 4.3 boundary-term norm | `β=0`; disconnected `Ω`; `β=−b`, `u=1` | right side `0` for constants; `a_β(1,1)=−2πb`, forces `C ≥ 2b+1/2` | true | none |
| 5.1 `C^{k,1}` domains | `k=0`; `y>|x|^{3/2}`; Lean definition | `iteratedFDeriv 0` Lipschitz iff `φ` Lipschitz; derivative `(3/2)sign(x)|x|^{1/2}` not Lipschitz; proof of the Check elaborates | true | none |
| 5.2 higher traces | `x²−y²` on the disk; first moment; corner of the square | `γ_0=cos2θ`, `γ_1=2cos2θ`; `∂_y(ρ_y*g)|_0 = −(∫zρ)·∇g`; `∇u=(0,−1)` and `(−1,0)` on adjacent sides | true | none |
| 5.3 change of variables | `x+x²/4` on `(−1,0)∪(0,1)`; translation of one component; slope `2` | image `(−3/4,0)∪(0,5/4)`, inverse `2√(1+y)−2`, `(u∘Φ)″=(1/2)1_{(0,1)}`; cross energy finite at distance `2` | true | R01, question |
| 6.2 Stein's `ψ` | moments `k ≥ 0` of `Im e^{−ω x^{1/4}}`; zeroth moment by residue; compact support | `4Γ(4k+4)ω^{−4k−4}` real since `ω⁴=−1`; `2i·Im A = 2πi·e^{−1}`, so `(e/π)(π/e)=1`; `Re ω z^{1/4} ≥ |z|^{1/4}/√2` | true | none |
| 6.3–6.4 Stein's operator | `δ* ≥ 2(φ−y)`; `u=1`, `u=y`; slit disk | `y+λδ* ≥ 2φ−y > φ`; `𝔈1=∫ψ=1`, `𝔈y=y+δ*∫λψ=y`; jump `−2πχ e₂` on the slit | true | R01 |
| 7.1–7.3 interpolation | half-indicator; integer `s`; `p=1` | `‖Δ_h u‖_p ≈ |h|^{1/p}`: in `B^{1/2}_{p,∞}` iff `p ≤ 2`, in `H^{1/2,p}` iff `p<2`; supplier has both methods and retracts | true | none |
| 8.1–8.2 Hardy, density, `H^{1/2}_{00}` | `u=1` on `(0,1)`; `(1−nx)_+`; `(log(e/x))^{−1/2}` | `∫min(x,1−x)^{−sp} < ∞` iff `sp<1`; `[v_n]^p = n^{sp−1}[v]^p`; `∫(log)^{−3}dr/r < ∞`, `∫dx/(x log(e/x)) = ∞` | true | none |
| 8.3 traces vanishing on `Γ` | square, `Γ` one side; PDE §1.8 | PDE §1.8 has the characterization for admissible `Γ`, finite `p`; jump datum outside `H^{1/2}` | true | none |
| 8.4 very weak solutions | sign of Green's formula; disk; Poisson kernel | `∫u(−Δφ)=∫fφ−∫g∂_νφ`; `2πΣ|a_k|²/(2|k|+2)`; `2πΣ|k||a_k|²`; `∫ρ^{−2}ρ dρ = ∞` | true | none |
| 9.1–9.2 local means, Rychkov | `g=3u²−2u³`; `Σ_{j≤J}a_j`; ranges of `s`; `f=1` | `g(1)=1`, `g′(1)=0`, `h(1,1)=0`, `∫b_0=1`; telescopes to `2^{Jd}a_0(2^J·)`; weights `2^{(j−k)(s−κ−1)}` and `2^{−(j−k)(s+κ+1)}` | true | none |
| 9.3 full-scale interpolation | `δ_0`; supplier at mixed `p` | `δ_0 ∈ B^{−d/2}_{2,∞}`, `∫(1+|ξ|²)^{−d/2}=∞`; supplier states `p₀ ≠ p₁` | true | C04 |
| 9.4 duality | `(0,1)`, `w=(d log(e/d))^{−1}` | `∫_0^{1/2}dx/(x log²(e/x)) = 1/log(2e)`; `∫w = ∞` | true | C05 |
| 9.5 boundary Besov, trace | dyadic sum at `q=p`; scaling; `d=1` | `Σ_{2^{−ν}>r}2^{ν(d−1+αp)} ≈ r^{−(d−1+αp)}`; `s−d/p = α−(d−1)/p` iff `α=s−1/p`; finite sums in `d=1` | true | C02 |
| 10.1 `(ε,δ)` domains | half-space `ε=2/9`; slit disk; cusp; boundary measure | length `2r`, `ε·(9/4)r ≤ r/2`; path length `≥ 1 > 2t/ε`; `εt/4 ≤ ((1+1/ε)t)^β` fails; ball radius `ε²ρ/8` in `B(x,5ρ/8)` | true | C02 |
| 10.2 Jones | `d=1`; `ε>1`; empty `Ω` | intervals of length `≥ r` at distance `≥ δ`; `ε>1` leaves only `∅`; statement trivial there | true | R01, question |
| 10.3 outward cusp | `d=2,β=2,p=2`, `γ=1/4`; `β=1` | `D_β=3`; `∫|∇u|²=1/4`; `∫|u|^q=∞` iff `q ≥ 12`; `D_β/p−D_β/p* = D_β/d > 1` | true | none |

- Source locators checked against the text: 13 in Di Nezza–Palatucci–Valdinoci (arXiv v3), of which 2 wrong (C01), and Gagliardo's Teorema 1.I and 1.II.
- Library declarations opened at the pin: `Wkp.iteratedGradient` and `Wkp.value` (`TauCeti/Analysis/Sobolev/Wkp/Basic.lean`), `W1p.frontierTrace` and its kernel theorem (`TauCeti/Analysis/Sobolev/LipschitzDomain/Trace/Frontier.lean`), `LipschitzOnWith.extend_real` (`Mathlib/Topology/MetricSpace/Lipschitz.lean`); the 55 `#check` lines of the file all resolve. No declaration for Whitney cubes, a regularized distance, `(ε, δ)` domains, a compact trace or a fractional space on a domain exists in the pinned Tau Ceti.
- Cross-roadmap citations resolved: 29 sections or targets in 10 roadmaps on main and one open roadmap (EllipticSystemsAndElasticity §7.1); all exist with the cited content.
- Dependency check: `depcheck: 51 roadmaps, 207 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration: `Suggested.lean` elaborates with 34 `sorry` warnings and nothing else. `#check @name` types compared with the README for all 48 declarations: every section hypothesis is present (the hypotheses of Layer 8 are kept by `include`); nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 34 theorems closes.
- Downstream use: Gagliardo's trace theorem, 6 clauses: bounded Lipschitz `Ω` → Tau Ceti `Set.IsLipschitzDomainWith` with `Bornology.IsBounded`; trace → `W1p.frontierTrace`; `σ` → `boundaryMeasure`; `W^{1−1/p,p}(∂Ω)` → §2.1 `boundarySobolevSet`; right inverse → `exists_traceLifting`; `1<p<∞` → hypotheses. Stated in Lean.
- Downstream use: Stein's universal extension, 4 clauses: `W^{k,p}(Ω)` → Tau Ceti `Wkp`; the family in `k`, `p` → `IsUniversalExtension`; extension property and agreement → its two conjuncts; bounded Lipschitz → as above. Stated in Lean. `(L^p(Ω), W^{k,p}(Ω))_{θ,q} = B^{θk}_{p,q}(Ω)`, 4 clauses: real method → NoncommutativeIntegration §2.4; couple → `Wkp.valueL` into `L^p`; `B^s_{p,q}(ℝ^d)` → PDE §7.2; restriction space → Conventions (C05). Not statable at the pin, as the module docstring says.

Overlap check: read PDE, ClassicalApproximationSpaces, BoundaryIntegralEquationsAndBoundaryElements (and SobolevPolynomialApproximation, OperatorsOnBochnerSpaces, PseudodifferentialOperators); the compact embedding `W^{k+1,p}(Ω) → W^{k,p}(Ω)`, composition with `C^k` diffeomorphisms, density of smooth functions and the polynomial Poincaré inequality are owned by SobolevPolynomialApproximation (R01); the trace onto `H^{1/2}(∂Ω)` at `p = 2` is owned by BoundaryIntegralEquationsAndBoundaryElements §1.3 and §3.1 says how it differs; nothing else shared. Ownership against the open pull requests was checked by search over their heads: no other roadmap states Whitney cubes, Stein's, Rychkov's or Jones' operators, Gagliardo's theorem or the spaces of Lions and Magenes.

Source independence: 15 passages compared with 2 sources (Di Nezza–Palatucci–Valdinoci, Gagliardo), none shared; largest share Di Nezza–Palatucci–Valdinoci, 12 of about 40 numbered locators; contents compared with it: independent (its sections 2 and 5 to 8 feed §1.2 and §1.3 only, merged, with the order forced by §1.3's use of the extension of §1.2). The books of Grisvard and Stein, next in share, could not be read: wording and arrangement were not compared with them.

Research link: Layers 9 and 10 state the extension theorems of Jones (1981) and Rychkov (1999) and the Besov trace theorem used by Jerison–Kenig (1995) for the inhomogeneous Dirichlet problem on Lipschitz domains; GalerkinMethodsAndLagrangeFiniteElements lists fractional spaces on domains as what its estimates lack. Rests on the README's references and scope section.

## Not verifiable

- Grisvard (§1.3.3, §1.4.4, Theorems 1.4.2.4, 1.5.1.2, 1.5.1.3 and 1.5.1.10, Lemma 1.5.1.9, Corollary 1.5.1.6), cited in the sampled §4.1: a book with no legal copy found.
- Stein, Chapter VI (§1 Theorem 1, §2.1 Theorem 2, §3.2 Lemma 1 and Theorem 5′, §3.3 Theorem 5), cited in the sampled §6.2 and §6.4: a book with no legal copy found.
- Triebel 1978, §1.2.4, cited in the sampled §7.1: a book with no legal copy found.
- McShane 1934 (sampled §3.3) and Jones 1981 (sampled §10.1): the publisher's page refused the request and the open archive returned an error page instead of the article.
- Jonsson–Wallin 1984 and Jerison–Kenig 1995 (sampled §9.5), Rychkov 1999, Adams–Fournier, Leoni, Nečas, McLean, Lions–Magenes, Maz'ya–Poborchi, Peetre, Sauter–Schwab: paywalled or books; not read.
- Whether `slobodeckijEnergy` in `Suggested.lean` is a verbatim copy of a Tau Ceti declaration: the declaration is not at the pin.

## Source issues

- none

## For the human reviewers

- **Not tested.** Grisvard's and Stein's books, second and third in share of the locators, and every other book cited, could not be read; wording and arrangement were compared only with Di Nezza–Palatucci–Valdinoci and Gagliardo. Layer 6 treats Whitney cubes, the regularized distance, the function `ψ`, special and then general domains, the order of Stein's Chapter VI, §1 to §3.
- **Licence.** The description of the pull request says that the theorem, section and page numbers cited from books and papers were not checked against the sources by the author.
- **Scope.** The supplier EllipticSystemsAndElasticity §7.1 is still an open pull request; the description names it as a dependency.
