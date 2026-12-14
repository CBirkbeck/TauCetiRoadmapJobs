# Review of QuasilinearHyperbolicSystems (pull request #5906 at 4cbd4da)

**Verdict:** needs changes

**Summary.** Changes are needed. I recomputed every statement and Check and found no false theorem, but three points block: no result attributed to a source carries a theorem, section or page number and the README says the sources were not checked; the Euler equations at real order (§5.2) and continuous dependence (§3.3) are statable at the pins and absent from `Suggested.lean`; and three Checks assert identities that fail as written. There are three small corrections and one format note. None of the seventeen sources could be read legally, which is left to the human reviewers.

## R01 (P2) — No result attributed to a source has a theorem, section or page number, and the README says the sources were not checked, so the attributions are unsupported.

A reader cannot tell which clauses of a statement are the cited theorem and which are the roadmap's own, nor compare hypotheses. In §4.3, for instance, the three conclusions (`‖∇q^ε‖_{s−1} ≤ Cε`, `‖∇ρ^ε‖_{s−1} = O(ε²)`, the weak limit of `ε^{−2}∇p(ρ^ε)`) are all placed under "Klainerman and Majda 1981; Majda, Chapter 2"; §6.1 under Makino, Ukai and Kawashima; §7.3 under Hughes, Kato and Marsden; §1.2 under Kato 1975b, while §1.1 says its hypotheses "may be stronger than those of Kato (1975b)" and §4.4 that its statement "may be weaker than Ukai's".

The README has no theorem or page number for any of its seventeen references; the only locators are chapter numbers of seven books. It says so itself in the overview (lines 48–50: "the sources were not checked against this text, and no theorem or page numbers are given") and again under References (lines 1617–1618). I could not read any of the sources legally, so I cannot supply the locators.

The smallest change: at each "Prove (…)", after reading the source, give the number of the theorem (and its printed page) that supports the statement, and say where the hypotheses differ. Where the statement is the roadmap's own variant, say "own statement; compare <source>", as §6.2 and §6.3 already do. Then remove the two disclaimer sentences, which also describe the state of the work and not the mathematics.

## R02 (P2) — The Euler equations at real order (§5.2) and continuous dependence (§3.3) are statable at the pins and are not in `Suggested.lean`.

The overview names both among the results the roadmap is for, and CompressibleEulerEquations' Scope ("Fractional orders") hands real-order well-posedness to another roadmap, so §5.2 is the statement a consumer will look for. The module docstring does not call them not statable: it says "§3.1, §3.5 and Layers 4–5: not chosen as headlines; they can be stated in the form of `localWellPosedness`", and lists continuous dependence as README-only with no reason.

I wrote §5.2's barotropic existence and uniqueness against the file's own `HsBound` and the pinned `EquationOfState.IsSolution`; it elaborates with `sorry` as the only warning:

```lean
theorem euler_localWellPosedness {n : ℕ} (e : CompressibleEuler.BarotropicEquationOfState)
    {ρbar ρlo ρhi : ℝ} (hρ : Icc ρlo ρhi ⊆ e.domain) (hbar : ρbar ∈ Icc ρlo ρhi) {s : ℝ}
    (hs : (n : ℝ) / 2 + 1 < s) (M : ℝ) :
    ∃ T > 0, ∀ U₀ : EuclideanSpace ℝ (Fin n) → ℝ × EuclideanSpace ℝ (Fin n) × ℝ, Continuous U₀ →
      (∀ x, (U₀ x).1 ∈ Icc ρlo ρhi) → (∀ x, (U₀ x).2.2 = 0) →
      HsBound s (fun x ↦ EuclideanSpace.single (0 : Fin 1) ((U₀ x).1 - ρbar)) M →
      HsBound s (fun x ↦ (U₀ x).2.1) M →
      ∃ U : ℝ × EuclideanSpace ℝ (Fin n) → ℝ × EuclideanSpace ℝ (Fin n) × ℝ,
        e.toEquationOfState.IsSolution (Icc 0 T ×ˢ univ) U ∧ (∀ x, U (0, x) = U₀ x) ∧
        (∀ t ∈ Icc 0 T, ∀ x, ρlo / 2 ≤ (U (t, x)).1) ∧
        ∀ U', e.toEquationOfState.IsSolution (Icc 0 T ×ˢ univ) U' → (∀ x, U' (0, x) = U₀ x) →
          EqOn U' U (Icc 0 T ×ˢ univ) := by
  sorry
```

Continuous dependence needs only `HsBound` of a difference at each time, which `not_uniformContinuous` already uses. The smallest change: state §5.2 and the continuous dependence of §3.3, and for each remaining headline of Layers 4–5 either state it or name in the docstring the carrier it lacks (for §4.3, whether the pinned library has the incompressible Euler solutions it needs).

## R03 (P2) — Three Checks assert identities that fail as written.

Each Check's conclusion stands, but the displayed claim is false, and a Check is meant to be recomputed.

- §4.3, second Check (line 665): "`∂ₜv(0) = −ε^{−1}c̄∇φ`". From §4.2's momentum equation with `v₀ = 0`, `∂ₜv(0) = −ε^{−1}c(g^{−1}(εφ))∇φ`, which equals the displayed value only when `c` is constant; the difference is `O(1)`. Write `c(g^{−1}(εφ))`, or `−ε^{−1}c̄∇φ + O(1)`.
- §4.2, second Check (line 633): "`Cʲ` has eigenvalues `±c̄` and `0`". For `n = 1`, which Layer 4 allows until §4.3 assumes `n ≥ 2`, `C¹ = c̄[[0, 1], [1, 0]]` has eigenvalues `±c̄` only. Add "(`0` with multiplicity `n − 1`)".
- §2.1, first Check (lines 296–297): the bound `‖Ã‖_2‖∂ⱼw‖_∞ + 2‖∇A‖_∞‖w‖_2`. With the Conventions' norm (`∂ⱼ` has symbol `2πiξⱼ`, weight `(1 + |ξ|²)^{s/2}`), `‖ΔÃ‖₀ ≤ 4π²‖Ã‖_2` and `‖∂ₖ∂ⱼw‖₀ ≤ 4π²‖w‖_2`, with near equality at high frequency, so the bound holds with the factor `4π²` and not without it. Insert the factor or say "up to the constant `4π²`".

## C01 — The time `T′` of §1.2 depends on the centre `y₀`, not only on `r − ‖u₀ − y₀‖_Y` and the named constants.

§1.2 (line 184) says "`T′` depends only on `r − ‖u₀ − y₀‖_Y` and the constants of §1.1". Take `X = L²(ℝ)`, `Y = H¹(ℝ)`, `Q = Λ`, `A(t, y) = −∂ₓ`, `B = 0`, `f = 0` and `u₀ = y₀`: then `M = 1`, `ω = 0`, every `λ` and `μ` is `0` and `r − ‖u₀ − y₀‖_Y = r`, whatever `y₀` is. The solution is `y₀(· − t)`, and for `y₀ = (a/N)χ(x)sin(2πNx)` with `a` large it leaves `W̄` before `t = 1/(2N)`, since `y₀(· − 1/(2N)) ≈ −y₀`. So `T′ → 0` as `N → ∞` with all the listed quantities fixed. For a fixed `y₀` the sentence is right. Say "and on `y₀`" (through the modulus of continuity of `t ↦ U_v(t, 0)y₀` in `Y`), or add a hypothesis that bounds it.

This matters in §7.3, which takes its time "depending only on `‖(u₀, u₁)‖_{H^{s+1}×Hˢ}` and `K`" from §1.2: the route should say which centre `y₀` it uses and why the time is uniform over data of bounded norm.

## C02 — The uniqueness class of §1.2 is read two ways, and the Lean statement takes the narrower one.

§1.2 states uniqueness in `C([0, T′]; W̄) ∩ C¹([0, T′]; X)` and then "Moreover `u ∈ C([0, T′]; Y)`", so the competitor is not assumed continuous into `Y`; the route (a solution lies in some `E_L`) supports that. `kato_quasilinear` assumes `ContinuousOn u' (Icc 0 T')` in `Y` for the competitor. Both are true; the README should say which topology `C([0, T′]; W̄)` carries, and the Lean statement would match the wider reading by dropping that hypothesis (the derivative hypothesis already gives continuity of `ι ∘ u'`).

## C03 — The description names a Check the README does not have and omits a supplier section.

"the determinant `b²(b²c_s^{−2} − |ζ_⊥|²)` of the relativistic symbol in §10.4": §10.4 has no determinant Check (its two Checks are `c_s = 1` and `c_s > 1`), and the README writes `a`, not `b`. Remove the clause or add the Check. The supplier line for CompressibleEulerEquations lists "§§1.2–1.3, §§2.1–2.2, §5.1, §6.2 and §§7.1–7.2"; the README also consumes its §3.2 (in §8.4).

## N01 — Three "Partial forms" bullets of the module docstring end in a list with no verb.

For §1.2, §3.2 and §3.3 the bullet ends "…; the dependence of the time on the data, the Lipschitz dependence in `X` and continuation." Say that these are stated in the README only.

## Questions for the author

- As far as I recall, Kato's abstract theorem also assumes `X` reflexive and a bound on `‖A(t, y)y₀‖_Y`, which would settle C01. Were the hypotheses of §1.1 compared with it? I could not read Kato 1975b (paywalled).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 existence and uniqueness | `X=Y=ℝ`, `f=y²`, `u₀=1`; transport `A=−∂ₓ` on `L²`, `H¹` | exit time `1 − 1/r`; exit before `1/(2N)` with all constants fixed | statement true for fixed `y₀`; time clause imprecise | C01, C02 |
| 2.1 products and commutators | `s=2`, `Λ²→−Δ`; `n=1`, `σ=1`, `Λ→∂` | `[−Δ,A]g = −(ΔA)g − 2∇A·∇g`; `‖ΔÃ‖₀ ≤ 4π²‖Ã‖₂`; `[Λ,a]` principal symbol `−iξₖ/(2π⟨ξ⟩)` | bullets true; Check off by `4π²` | R03 |
| 2.2 composition | `Φ=log`, `K=[1/2,2]`; `Φ` linear; segment leaving `K` | cutoff `Ψ` smooth with `Ψ(0)=0`; `C=|DΦ|`; difference bound via `Ψ`, no convexity needed | true | none |
| 2.3 Bona–Smith bounds | `û` in `|ξ|≤R`; `û` near `|ξ|=c/ε₀` | `J_εu=u` for `ε≤1/R`; `|1−θ(εξ)|⟨ξ⟩^{−j} ≤ (1+‖θ‖_∞)(ε/c)^j`; no uniformity on balls | true | none |
| 3.3 continuation | Burgers with `χ=cos φ`; `∂ₜu=u²`, `G=(−1,1)` | `−u₀′ ≤ a` by Cauchy–Schwarz; `∫₀^{1/a} a/(1−ta) = ∞`; `|∂ₓu| ≤ 2‖χ′‖_∞`, `u→1∉G` | true; both clauses needed | none |
| 3.4 non-uniform continuity | `λ→∞`; phase identity; Mathlib normalisation | `cos(λx−1)−cos(λx+1)=2 sin λx sin 1`; `c_s=(2π)^{−s}/√2`; remainder `O(δ/λ)` | true | none |
| 5.2 Euler at real order | `p=κρ^γ`; `s=n=3` | `c²/ρ²=κγρ^{γ−3}`; `2k=6>n+2=5`; scratch statement elaborates | true; absent from Lean | R02 |
| 6.1 sound-speed symmetrization | `γ=3`, `n=1`; `γ=2`; `w₀=(1−x²)₊^m` | `ρ^{−1}∇p=((γ−1)/2)w∇w`; `r=v±w` solve Burgers; `ρ=w²/(8κ)`; `Hˢ` iff `s<m+1/2` | true | none |
| 6.3 Sideris | `n=3`, `m₀=0`; `σ>0` at the pin | `I_R=3/(16πρ̄σR⁴)`; `F′≥F²/w(t)`; `soundSpeed_pos` gives integrable weight | true | none |
| 7.1 regularly hyperbolic | isotropic tensor, `λ_L=−3/2`, `μ=1`, `n=3` | `aξξηη=μ|ξ|²|η|²+(λ+μ)(ξ·η)²`; `λ+2μ=1/2`; `a(I,I)=−15/2` | true | none |
| 7.2 Gårding on `ℝⁿ` | lattice `(r/√n)ℤⁿ`; `N=1` | covering radius `r/2`; cross terms vanish since `Σχₖ∇χₖ=0`; constant `7λ/8 ≥ λ/2` | true | none |
| 8.3 metrics in `(u,∂u)` | threshold against §7.3 | `s−1>n/2+1` iff `s>n/2+2`; needs `∂²u∈L^∞` | true | none |
| 9.3 elastodynamics | Saint Venant–Kirchhoff; `F=0` | `D²W(I)(H,H)=λ(tr H)²+2μ|sym H|²`; `D²W(0)(H,H)=−(3λ/2+μ)|H|²` | true | none |
| 10.1 perfect fluid | contraction with `u_β` and `Π`; dust | `u_β∇_αT^{αβ}=−(u·∂ϱ+(ϱ+p)∇·u)`; `∂p=(ϱ+p)∂ψ` | true | none |
| 10.3 relativistic well-posedness | `p=ϱ`, `p=ϱ/3`; `ζ=dt` | definite iff `|ζ_⊥|<|a|/c_s`; timelike gives `|ζ_⊥|<|a|`; `B_{dt}` positive | true | none |
| 4.2 Mach-number form | polytropic; `n=1` | `g=2(c−c̄)/(γ−1)`; `C¹` eigenvalues `±c̄` only at `n=1` | true; Check slip | R03 |
| 4.3 incompressible limit | `q₀=φ`, `v₀=0` | `∂ₜv(0)=−ε^{−1}c(g^{−1}(εφ))∇φ`; `ε^{−2}∇p=−ρ(∂ₜv+v·∇v)` | true; Check slip | R03 |
| 6.2 virial blow-up | `n=3`, `γ=5/3` and `3` | `H″=4E+(2n−4/(γ−1))∫p`; coefficients `0` and `4`; `2Et² ≤ mV²t²` | true | none |
| `kato_quasilinear` | order of `List.ofFn` product; `k=0` | antitone `t` puts latest time leftmost, as LinearHyperbolicCauchyProblems §12.1; `M L ≥ 1` | matches §1.2 up to C02 | C02 |
| `localWellPosedness` | `M<0`; `K∌Ū` | hypothesis empty; `K∪{Ū}` compact; type matches §3.2 | sound | none |
| `exists_extension_of_integral_lt_top` | `T<0` in `HsPath` | `Icc 0 T` empty, vacuous; type matches §3.3 | sound | none |
| `not_uniformContinuous` | domain `univ`; `¬HsBound` | coefficients need not vanish; difference at `t=1` is in `Hˢ` (transport by Lipschitz flow) | sound | none |
| `sideris_not_exists_global` | non-integrable weight | weight decays like `t^{−2−n}`, `σ>0`, `ρ̄>0` from the structure | sound | none |

Supplier citations of the sections (all are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LinearHyperbolicCauchyProblems §12.1 | yes | yes | stable families, bounded perturbation `(M, ω+MK)` |
| 1.1, 1.2 | LinearHyperbolicCauchyProblems §12.2 | yes | yes | existence, invariance, mild solutions; §1.1 extends two of them |
| 1.1, 1.2 | LinearHyperbolicCauchyProblems §12.3 | yes | yes | Duhamel and uniqueness |
| 2.1 | IncompressibleFluids §3.3 | yes | yes | tame product, Kato–Ponce, embeddings; no dimension restriction |
| 2.1 | PDE §§7.1–7.3 | yes | yes | Bernstein, Besov embeddings, paraproducts on Hölder–Zygmund spaces |
| 2.1, 2.2, 8.2 | DispersiveHarmonicAnalysis §1.2 | yes | yes | Littlewood–Paley characterization |
| 2.2 | GeometricWaveEquations §3.4 | yes | yes | composition bullet, `σ ≥ 0`, and differences for `σ > d/2` |
| 3.1 | CompressibleEulerEquations §5.1 | yes | yes | energy identity, `Λ = 0` |
| 3.2 | LinearHyperbolicCauchyProblems §6.4 | yes | yes | `C_b^∞` coefficients; smooth data give smooth solutions |
| 3.2, 6.3, 8.4, 10.4 | CompressibleEulerEquations §6.2 | yes | yes | slab uniqueness and domain-of-dependence form |
| 3.2, 5.2 | CompressibleEulerEquations §7.1, §7.2 | yes | yes | integer-order theory; its Scope leaves real orders out |
| 3.2, 3.5, 7.3 | IncompressibleFluids §3.3 | yes | yes | embeddings into `C_b`, `C¹_b` |
| 3.5, 5.1 | HyperbolicSystemsOfConservationLaws §1.1, §1.2, §1.4 | yes, at its open head | yes | new roadmap, named in the description |
| 4.2, 6.1, 6.3 | CompressibleEulerEquations §1.2, §1.3 | yes | yes | classical solutions |
| 4.3, 4.4 | IncompressibleFluids §1.2, §3.4, §6.3 | yes | yes | Leray projection on `L²`, Aubin–Lions, Euler in `Hˢ`, `d ≥ 2` |
| 4.4 | PDE §2.3, §8.3 | yes | yes | Mihlin gives Riesz transforms on `L⁴`; pair `(4,4)`, `s = 1/2`, `d = 3` |
| 5.2, 5.3, 6.3 | CompressibleEulerEquations §2.2 | yes | yes | symmetrisers, `v` block `ρI`, acoustical cone map |
| 7.1, 9.1 | EllipticSystemsAndElasticity §1.1, Conventions | yes | yes | isotropic tensor: `μ > 0`, `λ + 2μ > 0` |
| 7.2 | EllipticSystemsAndElasticity §1.3 | yes | yes | constant coefficients on every open set |
| 7.3 | LinearHyperbolicCauchyProblems §12.1 | yes | yes | time-dependent norms |
| 8.2 | PDE §1.4, §§7.1–7.2 | yes | yes | `p < n` embedding; other cases by the section's own route |
| 8.4 | CompressibleEulerEquations §3.2 | yes | yes | limit curves |

- Downstream use: real-order well-posedness of quasilinear symmetric hyperbolic systems (from CompressibleEulerEquations' Scope and the Conventions), 7 clauses: system → Tau Ceti `QuasilinearSystem`; background → Conventions; `Hˢ` norm of a real field → `HsBound`; classical solution → `IsClassicalSolution`; continuity in time → `HsPath`; uniqueness → CompressibleEulerEquations §6.2; continuous dependence → §3.3, README only (R02).
- Downstream use: the Euler equations at real order (§5.2), 5 clauses: equation of state → Tau Ceti; solution → `EquationOfState.IsSolution`; `Hˢ` data → `HsBound`; symmetriser → CompressibleEulerEquations §2.2; existence and uniqueness → §§3.2–3.3; Lean form absent (R02).
- Downstream use: the Hughes–Kato–Marsden theorem (§7.3; Downstream consumers), 5 clauses: regular hyperbolicity → §7.1 and EllipticSystemsAndElasticity §1.1; spaces → Conventions; generation → §§7.1–7.2; existence → §1.2; uniform time → §1.2, see C01; not statable, the docstring names the missing second-order systems.
- Source locators checked against the text: 0 of 17 sources readable.
- Library declarations opened at the pin: 9 (`QuasilinearSystem`, `IsClassicalSolution`, `BarotropicEquationOfState`, `EquationOfState`, `soundSpeed`, `toEquationOfState`, `IsSolution`, the Kato–Ponce estimate, the compact-embedding operator); the six contract theorems exist under the stated files.
- Cross-roadmap citations resolved: 32 distinct sections in 9 roadmaps (SemilinearWaveEquations §2.4 and §6.3 for comparison), all found; HyperbolicSystemsOfConservationLaws at its open head.
- Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: the worker's build passed; a one-tactic probe (`rfl`, `simp`, `infer_instance`) closed none of the five theorems; the elaborated types were compared with the README statements and none lost a binder.
- Overlap check: read CompressibleEulerEquations, CompressibleEulerEquationsPartII, LinearHyperbolicCauchyProblems, HyperbolicSystemsOfConservationLaws, SemilinearWaveEquations, IncompressibleFluids; nothing shared (CompressibleEulerEquations keeps integer orders and leaves real orders out; Part II leaves the relativistic Euler equations out).
- Source independence: 0 passages compared with 0 sources (none readable); largest share Majda 1984, 11 of 59 citations; contents not compared with Majda 1984, whose text and table of contents could not be read.
- Research link: Layers 1, 3 and 7 are the local theory of Kato (1975) and Hughes, Kato and Marsden (1977); Layer 4 is Klainerman and Majda (1981); Layer 6 is Sideris (1985). The README names the Cauchy problem of general relativity and shock formation as consumers. Rests on the README.

## Not verifiable

- Kato 1975a, Kato 1975b, Hughes–Kato–Marsden 1977, Sideris 1985, Makino–Ukai–Kawashima 1986: Springer, paywalled; two author-page addresses for Hughes–Kato–Marsden returned "not found".
- Sideris 1985 and Ukai 1986 at Project Euclid: no readable text returned.
- Klainerman–Majda 1981, Kato–Ponce 1988 (Wiley) and Bona–Smith 1975 (Royal Society): paywalled.
- Majda, Pazy, Benzoni-Gavage–Serre, Hörmander, Sogge, Taylor, Anile: books with no legal copy; Marsden–Hughes: the repository copy is served from a host the sources service does not classify.

## Source issues

- none

## For the human reviewers

- Not tested: Majda 1984 has the largest share of the citations (11 of 59) and could not be read; neither the wording nor the arrangement was compared with any of the seventeen sources.
- Scope: the description says the text "has not been checked against the sources" and that several routes follow no cited source (§1.1, §2.1, §2.2, §4.4, §5.3, §§6.2–6.3, §§7.1–7.2, §8.2, §9.1, §10.2); the README repeats the first at lines 48–50.
