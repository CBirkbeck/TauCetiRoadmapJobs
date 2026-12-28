# Answer to human review of MathematicalQuantumTheoryDictionary (pull request #8629, round head 506f2c7)

One review answered: igor-kortchemski, review-6527396807. Its points are numbered in the order they
appear:

- H01, H02: the Subfactors supplier section 2.7.
- H03: the zero Hilbert space.
- H04: the vacuum Check.
- H05, H06: smearing.
- H07–H10: scope, the Layer 4 headline and the paragraph after it.
- H11–H17: the "Other corrections".
- H18: the remarks on sources.

The closing paragraph "Checks and limits" reports what the reviewer checked and asks for nothing, so
it has no section.

This round commits `7f4d15a` on top of `506f2c7`. It changes:

- `TauCetiRoadmap/MathematicalQuantumTheoryDictionary/README.md` and `Suggested.lean`;
- inside the supplier additions this pull request makes, Subfactors §2.7
  (`TauCetiRoadmap/Subfactors/README.md`) and WienerChaosAndMalliavinCalculus §7.4
  (`TauCetiRoadmap/WienerChaosAndMalliavinCalculus/README.md`).

It also restores two old lines of WienerChaosAndMalliavinCalculus to their text on main (see "Build
and gate").

## H01 (igor-kortchemski) — applied

Subfactors §2.7, "Spatial derivatives" route (`TauCetiRoadmap/Subfactors/README.md` lines 525–534).
Old: the two closed forms "agree on the algebraic tensor product of the bounded vectors, which is a
form core of both". New: they agree on the algebraic tensor product of the bounded vectors **of finite
form value**. That set is shown to be a form core of both sides:

- **Agreement.** The two forms agree on the set by the finite-value tensor formula of
  VonNeumannAlgebras §11.2 and `R_(ξ₁⊗ξ₂) = R_(ξ₁) ⊗ R_(ξ₂)`.
- **Right side.** The set is a form core of `dφ₁/dψ₁′ ⊗ dφ₂/dψ₂′`, because each factor's set is a
  form core of `dφ_i/dψ_i′` by VonNeumannAlgebras §11.4.
- **Left side.** Since the left form is closed, it extends the right one, so the left side is the
  smaller operator in the form order. The same argument for the commutant weights uses
  `(M₁′ ⊗̄ M₂′)′ = M₁ ⊗̄ M₂` (§11.3) and the reciprocal identity `dψ′/dφ = (dφ/dψ′)⁻¹` of §11.4. It
  makes the inverse of the left side the smaller one. Inversion reverses the form order of
  nonsingular positive operators, so the two sides are equal. The set is then a form core of the left
  side as well.

The reviewer's instance is now a negative-control Check (line 562): `M₁ = B(ℓ²)`, the weight
`z1 ↦ z` on `M₁′ = ℂ1` and `φ₁ = Tr(h·)` with `h = diag(1, 2, 3, …)`. Every `ξ` is bounded, and
`ξ = (1/n)` gives `φ₁(R_ξR_ξ*) = Σ n·n⁻² = ∞`, so `ξ ⊗ 1` lies outside both form domains. The tensor
law itself, which 4.5 uses, is unchanged.

## H02 (igor-kortchemski) — applied

Subfactors §2.7, "Inverse weights" route (line 537). Old: "put `E = E₁ ⊗ E₂`, `φ = φ₁ ⊗ φ₂` …", where
the only `φ_i` introduced before are weights on `M_i`. New: "for faithful normal semifinite weights
`φ_i` on `N_i` and `ψ_i′` on `M_i′`, put …". So `φ ∘ E` is defined on `M₁ ⊗̄ M₂`, and `ψ′ ∘ T` on
`N₁′ ⊗̄ N₂′`, as the relation `d(ψ′ ∘ E⁻¹)/dφ = dψ′/d(φ ∘ E)` of Subfactors §2.5 requires (φ on `N`,
ψ′ on `M′`).

## H03 (igor-kortchemski) — applied

On `H_π = 0` the self-intertwiners are `B(0) = {0} = ℂ1`, so 4.4's old definition made the zero
representation irreducible.

- **4.4 (line 740).** It now reads "`π` is irreducible when `H_π ≠ 0` and its self-intertwiners are
  the scalars". The text names the zero representation as not irreducible.
- **4.4 Check (line 754).** It reads "`π` with `H_π ≠ 0` is irreducible exactly when …".
- **4.6, localisation (line 818).** Localisation up to equivalence is stated "for every
  representation on a nonzero Hilbert space". The zero representation is equivalent to none, since
  `H₀ ∋ Ω`.
- **4.6, zero object (line 837).** The zero object is kept separately: its own conjugate, with
  intrinsic dimension `0` (CategoricalOperatorAlgebras §CA2a). The statistical dimension (`≥ 1`) is
  defined for nonzero representations only.
- **4.6, recorded criterion (line 843).** It is stated for a nonzero `π`.
- **4.10, index formula.** It sums over irreducible classes, which now exclude `0`.

## H04 (igor-kortchemski) — applied

The 2.2 Check `⟨Ω, H(p)Ω⟩ = κ|p|²` now reads `q_p[Ω] = κ|p|²` (line 367). The limit form is named
`q_p` in the definition (line 338).

The Check adds the reviewer's witness, recomputed:

- The vector `f_R = v^R/‖v^R‖` is a one-phonon vector of bounded momentum support, so it lies in the
  form domain of `P_f² + N`.
- The kinetic and number terms pair the one-phonon sector with the vacuum sector and vanish.
- For every `Λ ≥ R`: `q_p(f_R, Ω) = −γ⟨f_R, v^Λ⟩ = −γ⟨v^R, v^Λ⟩/‖v^R‖ = −γ‖v^R‖ = −γ√(2R/π)`,
  with `‖v^Λ‖² = 2Λ/π` from the Conventions.

This value is unbounded in `R`, which `Ω ∈ D(H(p))` would forbid.

## H05 (igor-kortchemski) — applied

5.2 now assumes energy bounds before forming the series (line 1036): "For a homogeneous `a`
satisfying energy bounds …, let `Y₀(a, f)` be the operator with domain `V` …".

- **Convergence.** The series converges because
  `‖f̂_n a_n b‖ ≤ M(|n| + 1)^s|f̂_n|‖(L₀ + 1)^k b‖` and `f̂_n` decays faster than every power.
- **Closure.** `Y(a, f)` is the closure of `Y₀(a, f)` (Carpi–Kawahigashi–Longo–Weiner, §6,
  (105)–(108), read at CKLW18 lines 2044–2065).
- **Every `a ∈ V`.** For energy-bounded `V`, `Y₀(a, f)` is defined for every `a ∈ V` by linearity of
  the modes, and `Y(a, f)` is again its closure (line 1042). This is not a sum of closures.
- **The `f = 1` Check (line 1072).** It now separates the two operators: `Y₀(a, 1) = a₀` on `V`, and
  `Y(a, 1)` is its closure in `H`. For the vacuum of `L(1/2, 0)`, `V ≠ H`, so `Y₀(Ω, 1) = 1_V` and
  `Y(Ω, 1) = 1_H` have different domains.

## H06 (igor-kortchemski) — applied

"Unitary subalgebra" was used undefined in 5.2. It is now defined in the bullet that uses it (line
1052):

- a vertex subalgebra `W` compatible with the grading, `W = ⊕_n (W ∩ V_n)`;
- closed under adjoint modes, `(a_n)⁺b ∈ W` for homogeneous `a, b ∈ W` and `n ∈ ℤ`.

This follows Carpi–Kawahigashi–Longo–Weiner, Definition 5.22 (CKLW18 lines 1794–1800), with the
equivalent condition `θW ⊆ W`, `L₁W ⊆ W` of Proposition 5.23.

## H07 (igor-kortchemski) — applied

The two inputs are now targets proved here, so the headline is unconditional. The Summary (line 33)
says so instead of "rests on two results the roadmap records". The filed Check 2 of "Completely
rational conformal net" states the stability without condition, which is why this option is taken
rather than a conditional headline. The pull request description ("complete rationality of conformal
nets passes to tensor products with multiplicative μ-index") already matches.

- **4.3 (line 705).** "`A ⊗ B` is a Möbius covariant net, and a conformal net when `A` and `B` are"
  was recorded; it is now an API item with a route.
  - The axioms other than uniqueness of the vacuum hold factor by factor.
  - An invariant vector is a Hilbert–Schmidt `T : H̄_B → H_A` with `U_A(g)T = TŪ_B(g)`, by
    VonNeumannAlgebras Layer 4's identification of Hilbert–Schmidt operators with
    `K ⊗̄ conjugate(H)`.
  - `T*T` is compact and commutes with `Ū_B`. `Möb ≅ PSL(2, ℝ)` acts trivially on every
    finite-dimensional unitary representation, so `T` has rank at most one and
    `ξ ∈ ℂ(Ω_A ⊗ Ω_B)`.
  - Its Needs line adds §4.1 and VonNeumannAlgebras Layer 4, and so does the supplier contract (line
    1529).
- **4.9 (line 931).** Irreducibility is an API item (H08).
- **4.10 (line 973).** The Check now derives the stability from 4.3, 4.5, 4.7, 4.8 and 4.9. Its Needs
  line and the Dependencies paragraph add 4.5, which the Check uses (line 968). The sentence on what
  holds "without the two recorded results" is deleted.

## H08 (igor-kortchemski) — applied

The reviewer's route is taken, after checking. KLM state the same in §2: strong additivity gives
`n`-regularity for every `n`, so every `A(E) ⊂ Â(E)` is an irreducible inclusion of factors. This is
the paragraph after Proposition 1 (KLM01 lines 218–221), and it uses no split hypothesis.

4.9 now has the API item "For a strongly additive conformal net and every `E`, `A(E)′ ∩ A(E′)′ = ℂ1`,
so the inclusion is irreducible and `A(E)`, `A(E′)′` are factors" (line 931). Its route:

- cutting an arc `J` at the endpoints of `E` in it gives pieces, each inside one of the four arcs of
  `S¹` minus `∂E`, so `A(J) ⊆ A(E) ∨ A(E′)`;
- hence `A(E) ∨ A(E′) ⊇ ⋁_J A(J) = B(H₀)` (4.4, Checks), and `A(E)′ ∩ A(E′)′ = ℂ1`;
- by locality the centres lie in that relative commutant.

The recorded statement keeps only Proposition 5 (a), independence of `E`. 4.9's Needs line becomes
`§§4.2, 4.4, 4.5 and 4.8` (line 946), with no cycle (section check below).

## H09 (igor-kortchemski) — applied

4.5's API (line 787) now reads "If `N′ ∩ M = ℂ1` there is at most one normal conditional expectation
of `M` onto `N` (Kawahigashi, §2.4)". It adds that such an expectation is faithful: its support
projection is fixed by `Ad(u)` for the unitaries `u ∈ N`, so it lies in `N′ ∩ M = ℂ1`, and it is not
`0` because `E(1) = 1`.

Kawahigashi states uniqueness among normal faithful expectations, under his convention "conditional
expectation" = normal faithful (Kawahigashi15 lines 374–383). With faithfulness this gives uniqueness
among normal ones. 4.10's Check uses the same "at most one normal conditional expectation" (line 976).

## H10 (igor-kortchemski) — applied

The recorded split equivalence in 4.7 (line 872) is restricted to the §4.2 setting: "for a Möbius
covariant net (4.2), whose `A(I)` are factors by the recorded dichotomy of 4.2".

- **KLM's hypotheses.** The citation names KLM §2's standing hypotheses: irreducibility,
  `⋁A(I) = B(H)`, and Haag duality on `S¹` (KLM01 lines 176–192).
- **The 4.2 nets satisfy them.** Carpi–Kawahigashi–Longo–Weiner, §1, shows this (CKLW18 lines
  130–134: the Möbius axioms imply Haag duality, and uniqueness of the vacuum is equivalent to
  irreducibility).
- **Why Haag duality is needed.** Without it, the type I factor that the natural isomorphism produces
  lies between `A(I)` and `A(J′)′`, which can be larger than `A(J)`.

## H11 (igor-kortchemski) — applied

The strong-coupling form and its mass are now restricted to `α > 0`:

- in 2.1 (line 282);
- in the definition of `m_eff(α)` in 2.3 (line 384);
- in unit independence, "at every `α > 0`" (line 390).

The Checks and 3.4 follow:

- **First 2.3 Check (line 399).** It gives the zero-coupling masses for `H_0` and `H^F_0` only. It
  says that removing the interaction of `h_α` at a fixed `α > 0` gives `(1, α⁻², 0)`, a different
  operator.
- **Second 2.3 Check (line 404).** It is stated for the Feynman relation, where both forms are
  defined at `0`.
- **3.4 (line 580).** It compares at `α = 0` through the standard form `H_0`, the extension the
  reviewer allows, and writes `M_eff^F(α) = 2·m_eff(√2·α)` for `α > 0`.

## H12 (igor-kortchemski) — applied

The 1.2 scaling Check (line 235) now reads "for `α ≠ 1` the opposite dilation … is not
`α²𝒫_1(ψ₁)`" and gives the witness:

- Stationarity of `λ ↦ 𝒫_1((ψ₁)_λ) = λ²K − λD` at `λ = 1` gives `D = 2K`, with `K = ‖∇ψ₁‖²`.
- So the difference is `(α − α⁻¹)²K > 0`.
- At `α = 1` both dilations are the identity.

## H13 (igor-kortchemski) — applied

The 7.3 scaling Check (line 1352) keeps the Grassmann rule for every `λ ∈ K` and states the bosonic
rule `∫f(λx)dx = λ⁻¹∫f` for `λ > 0`. For real `λ ≠ 0` it gives the factor `|λ|⁻¹`. The reviewer's
instance is the witness: at `λ = −1` and `f` the indicator of `[−1, 1]`, `∫f(λx)dx = 2 = |λ|⁻¹∫f`,
while `λ⁻¹∫f = −2`.

## H14 (igor-kortchemski) — applied

WienerChaosAndMalliavinCalculus §7.4, a section this pull request adds, now states `T > 0` in both
negative controls (`TauCetiRoadmap/WienerChaosAndMalliavinCalculus/README.md` lines 732–735):

- the first Check's clause on adaptedness reads "for `T > 0`, without the conditional expectation the
  integrand `2B^j_T` would not be adapted";
- the adaptedness control reads "at `T > 0` (at `T = 0` every process is `0` in `H` and both second
  moments below vanish)".

At `T = 0`, `H = L²([0, 0]; ℝ^d) = 0`, `u = 0` is adapted, and `2T² = T² = 0`. The target statement,
which holds trivially at `T = 0`, is unchanged. This roadmap uses §7.4 at `T > 0` only (3.2).

## H15 (igor-kortchemski) — applied

The supplier contract for WienerChaosAndMalliavinCalculus §7.4 (line 1519) now keeps §7.4's
distinction. It reads "every square-integrable adapted `ℝ^d`-valued process `u` is in the domain of
the divergence and its Itô integral is a divergence of `u`, which is the only one, so that it is
`δ(u)`, when `B` generates the σ-algebra of the probability space up to null sets". This is §7.4's
first statement at this head. 3.2 uses the formula on Wiener space `W_T`, where the generation
hypothesis holds.

## H16 (igor-kortchemski) — applied

The `husimi` docstring (`Suggested.lean` line 140) now reads "`u_ρ(R) = Re⟨e_R, ρ e_R⟩` of an
operator `ρ` …; for a density operator the inner product is real and `u_ρ(R)` is `⟨e_R, ρ e_R⟩`".
This matches the body (`RCLike.re`) and README line 1190. For `ρ = i·1` the inner product is
`i‖e_R‖² = i`, and the definition returns `0`.

## H17 (igor-kortchemski) — applied

7.3 (line 1315) no longer cites Bauerschmidt–Crawford–Helmuth–Swan, (2.5), for the flat integral. It
cites Bauerschmidt–Crawford–Helmuth, §1.2, after (1.13), where the integral is the top-degree
coefficient (BCH24 lines 186–189), and Bauerschmidt–Brydges–Slade.

A new sentence distinguishes the hyperbolic fermionic integral of BCHS (2.5), which applies the
derivatives to `∏_x z_x⁻¹F` with `z_x = 1 − ξ_xη_x` (BCHS21 lines 285 and 294–309). At one site it
gives `∂_η∂_ξ(1 + ξη) = 1` on the constant `1`, where the flat integral gives `0`. The same miscitation
in the `berezin` docstring (`Suggested.lean` line 186) is repaired the same way.

## H18 (igor-kortchemski) — answered: question

**Kosaki.** The README takes Kosaki's index from Subfactors §2.5 and the agreement of the two indices
from Baillet–Denizeau–Havet. It cites no locator in Kosaki's text, so no statement here depends on
the Seoul National University copy.

**Bley–Thomas.** Appendix A.1, (A.7) states the Clark–Ocone formula for `d`-dimensional Brownian
motion on Wiener space, without proof and citing Nualart (BleyThomas17 lines 1475–1527). The README
already cites that appendix in 3.2 for the regularisation. It takes the formula from
WienerChaosAndMalliavinCalculus §7.4, which states and proves it.

**Other items.** The Oregon mirror, the older Nualart locators, the original articles of Ocone, Spohn
and Kosaki, and Hiai's EMS numbering are not locators of this README:

- Spohn 1987 is recorded as uncertified and cited by locator through Dybalski–Spohn and Sellke.
- Hiai is cited, here and in Subfactors §2.7, by the numbering of the arXiv version, arXiv:2004.02383.

## Build and gate

- **Build.** `lake build TauCetiRoadmap.MathematicalQuantumTheoryDictionary.Suggested`:
  `Build completed successfully (8180 jobs)`. The only warnings are the five
  `declaration uses 'sorry'`, at lines 88, 109, 155, 197 and 206.
- **Signatures.** Only two docstrings of `Suggested.lean` changed (`git diff 506f2c7 HEAD`), and no
  type or binder. The elaborated types in the job's signature list stand. No `#check` scratch
  elaboration was run, since no declaration's type changed.
- **Gate summary line.** `gate MathematicalQuantumTheoryDictionary: set_option=0 blob=0 latex=0 tex=0
  prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0
  statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0
  long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`. Its note: "section check:
  citations of roadmaps not on main read against the head of the open pull request that adds each:
  SegalBargmannSpaceAndCoherentStates (#3282 at 9e20527)".

**The earlier `outside-folder=2`.** The previous run of this round was refused for
`outside-folder=2`. The pull request had changed two old lines of WienerChaosAndMalliavinCalculus
that lie outside its own lists:

- the "Scope and ownership" sentence "This roadmap consumes §1.3, Layer 3 and §6.1, and only in
  Layer 7" (README line 770 at this head);
- the comment line `/-! ## Supplier names used in the README -/` of its `Suggested.lean`.

A supplier addition may not change either. This round restores both to their text on main, so that
folder's change is again a pure addition: §7.4 and lines in its own supplier list.

- **What the restored sentence omits.** It does not name StochasticCalculus §§5.4 and 6.4, which
  §7.4 uses. Those sections stay named in §7.4's Needs line and in the roadmap's own StochasticCalculus
  supplier list. The sentence is for a later revision of that roadmap.
- **The pull request description is stale.** It says the scope sentence and the comment line change;
  it needs that clause removed.

**Other checks.**

- **Dependency check:** `depcheck: 159 roadmaps, 1029 edges, 0 problem(s)`. There is no UPWARD or
  CYCLE line.
- **Section check:** `sections: citations of roadmaps not on main read against the head of the open
  pull request that adds each: SegalBargmannSpaceAndCoherentStates (#3282 at 9e20527)` and
  `sections: 0 finding(s) against 2c7145c1eba5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED
  (a roadmap new to main) block)`.
- **Fingerprint changes** (`.github/scripts/check_fingerprint_changes.py --base 2c7145c1e`, the merge
  base): "1 section of 1 roadmap change fingerprint …: 0 editorial, 1 strengthened, 0 unclassified;
  0 problems with the record files". That section is the Subfactors V11 contract, already recorded in
  `goals/fingerprint-changes/Subfactors-af818cc3.toml`. Subfactors §2.7 and WienerChaosAndMalliavinCalculus
  §7.4 are new sections and have no fingerprint on main.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | VonNeumannAlgebras Layer 2 | yes, on main | yes | the spatial tensor product `spatialTensor` |
| 4.3 | VonNeumannAlgebras Layer 4 | yes, on main | yes | "the unitary identification of Hilbert–Schmidt operators H→K with `K ⊗̄ conjugate(H)`" |
| 4.3 | VonNeumannAlgebras §11.3 | yes, on main | yes | the commutation theorem `(M ⊗̄ N)′ = M′ ⊗̄ N′` |
| 4.5 | Subfactors §2.5 | yes, on main | yes | the inverse operator-valued weight and the index of an expectation |
| 4.5 | Subfactors §2.7 | yes, at this head | yes | `(E₁ ⊗ E₂)⁻¹ = E₁⁻¹ ⊗ E₂⁻¹`, `Ind(E₁ ⊗ E₂) = Ind(E₁)Ind(E₂)` for factors; H01 and H02 change its routes, not its statements |
| 4.5 | VonNeumannAlgebras §§11.2 and 11.4 | yes, on main | yes | tensor products of weights; operator-valued weights and spatial derivatives |
| 4.6 | CategoricalOperatorAlgebras §CA1a | yes, on main | yes | C*-categories |
| 4.6 | CategoricalOperatorAlgebras §CA2a | yes, on main | yes | conjugates and dimensions, "the dimensions of nonzero objects are positive"; the zero object has dimension `0` |
| 4.10 | BraidedFusionAndModularData §1.2 | yes, on main | yes | unchanged citation: nondegenerate braiding |
| 2.3 | QuantumFoundations §8.6 | yes, at this head | yes | unchanged citation: the effective mass of a function near `0` |
| 3.2 (contract) | WienerChaosAndMalliavinCalculus §7.4 | yes, at this head | yes | first statement: `I(u)` is a divergence, the only one under the generation hypothesis; second: the `ℝ^d` Clark–Ocone formula |
| Subfactors 2.7 | VonNeumannAlgebras §11.2 | yes, on main | yes | "the finite-weight positive-simple-tensor formula" and the GNS tensor identification |
| Subfactors 2.7 | VonNeumannAlgebras §11.3 | yes, on main | yes | the commutation theorem, for `(M₁′ ⊗̄ M₂′)′ = M₁ ⊗̄ M₂` |
| Subfactors 2.7 | VonNeumannAlgebras §11.4 | yes, on main | yes | the form `φ(R_ξR_ξ*)` "on Ψ-bounded vectors with finite form value" and the reciprocal identity `dΨ/dφ = D^(−1)` for faithful φ |
| Subfactors 2.7 | Subfactors §2.5 | yes, on main | yes | `d(ψ′ ∘ E⁻¹)/dφ = dψ′/d(φ ∘ E)` for φ on `N`, ψ′ on `M′` |
| WienerChaosAndMalliavinCalculus 7.4 | StochasticCalculus §§3.2, 3.3, 5.4 and 6.4 | yes, on main | yes | unchanged Needs line; only two Checks changed |

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2, opposite dilation (H12) | `α = 1`; `α = 2`; minimiser with `D = 2K` | `α = 1`: both are `𝒫_1(ψ₁) = −K`. `α = 2`: `K/4 − 2K = −7K/4` vs `4·(−K) = −4K`, difference `9K/4 = (2 − ½)²K` | true for `α ≠ 1`, false at `α = 1` | `α ≠ 1`, witness |
| 2.1, strong-coupling form (H11) | `α = 0`; `α = 1` | `α = 0`: `α⁻²` undefined. `α = 1`: `(1, 1, 1)`, which is `H_1` | needs `α > 0` | stated |
| 2.2, vacuum Check (H04) | `γ = 0`; `γ = 1` with `R = π/2` and `R = 50π`, `Λ ≥ R` | `γ = 0`: `Ω ∈ D(H(p))` and `⟨Ω, H(p)Ω⟩ = κ|p|²`. `γ = 1`: `q_p(f_R, Ω) = −√(2R/π) = −1` and `−10` | form value always; operator value only at `γ = 0` | Check restated |
| 2.3, unit independence (H11) | `α = 0`; `α = 1` | `α = 0`: `h_0` undefined. `α = 1`: `E^std(p) = E_1(p)` | holds for `α > 0` | `α > 0` |
| 2.3, zero-coupling masses (H11) | `(1, 1, 0)`; `(1/2, 1, 0)`; `(1, α⁻², 0)` at `α = 2` | `min(|p|², 1)` gives `1/2`; `min(|p|²/2, 1)` gives `1`; `min(|p|², 1/4)` gives `1/2` | true; the last operator is not `h_2` | Check reworded |
| 2.3, Feynman relation at `0` | `H_0`, `H^F_0` | `1/2 = ½·1` | true | reworded |
| 3.4, comparison (H11) | `α = 0`; `α > 0` | `α = 0`: standard `1/2` vs path measure `1`. `α > 0`: `2m_eff(√2α) = 2·½M_eff^F(α) = M_eff^F(α)` | true | `α > 0` stated |
| 4.3, vacuum uniqueness of `A ⊗ B` (H07) | trivial `B`; `ξ = Ω_A ⊗ Ω_B + η_A ⊗ η_B` with `η` orthogonal to the vacua; the 2-dimensional representation of `SL(2, ℝ)` | trivial `B`: `T = |ξ⟩`, `ξ ∈ ℂΩ_A`. Second: `T` has rank `2`, and invariance would make `η_A ⊗ η_B` invariant, against uniqueness. `[[1, s], [0, 1]]` is not unitary for `s ≠ 0`, and `diag(e^(t/2), e^(−t/2))·[[1, s], [0, 1]]·diag(e^(−t/2), e^(t/2)) = [[1, e^t s], [0, 1]]` | route sound | recorded → API with route |
| 4.4, irreducible (H03) | `H_π = 0`; vacuum of the trivial net; `π ⊕ π` | `B(0) = {0} = ℂ1`, now excluded; `ℂ`, irreducible; `M₂(ℂ)`, reducible | definition excludes `0` | `H_π ≠ 0` |
| 4.5, normal uniqueness (H09) | `M ⊆ M`; `ℂ ⊂ M₂(ℂ)` | `M′ ∩ M = ℂ`: only `id`, index `1`. `ℂ′ ∩ M₂ = M₂ ≠ ℂ`: `Tr(h·)` for every density `h`, so uniqueness fails, consistently | true; `s(E)` is `Ad(u)`-invariant for `u ∈ N` and `s(E) ≠ 0` since `E(1) = 1` | "normal" added, faithfulness derived |
| 4.6, zero object (H03) | zero representation; trivial net with `H_π = ℂ²` | dimension `0`, own conjugate with `R = R̄ = 0`; dimension `2 = dim H_π` | consistent with §CA2a | sentences added |
| 4.7, split equivalence (H10) | trivial net | `F = ℂ = B(ℂ)`; `ℂ ∨ ℂ = ℂ ≅ ℂ ⊗ ℂ`, so both sides hold | true; Haag duality places `F` inside `A(J)` | restricted to 4.2 |
| 4.9, irreducibility (H08) | trivial net; `J` containing `0`, `1` or all `4` endpoints of `E` | trivial: `ℂ′ ∩ ℂ = ℂ` on `ℂ`. `J` with `0` cuts lies in one arc; with `4` cuts there are `5` pieces, each in one arc | true | API added |
| 4.10, headline Check (H07) | `B` trivial; `A = B` with `μ = 4` | `μ_(A⊗triv) = μ_A·1`; `μ_(A⊗A) = 16` | consistent with `μ = Σd²` (`1 + 1 + 2 = 4`, and `16` for the product) | rests on 4.3 and 4.9; Needs adds 4.5 |
| 5.2, smearing (H05) | `a = Ω` (`M = s = k = 1`); `a = ν`, `f ∈ C⁴`; `a = Ω + ν`, `f = 1` | `Y₀(Ω, f) = f̂₀1_V`, closure `f̂₀1_H`. `Σ_n (|n| + 1)^(3/2)|f̂_n| ≤ CΣ_n (|n| + 1)^(−5/2) < ∞`. `Y₀(Ω + ν, 1) = (1 + L₀)|_V`, whose closure is `1 + L₀` | converges under the bounds; closure of the linear extension | energy bounds first; linear extension worded |
| 5.2, `f = 1` Check (H05) | vacuum of `L(1/2, 0)`; trivial `V = ℂΩ` | `f̂_n = δ_(n,0)`. `L(1/2, 0)` has `V_n ≠ 0` for `n = 0, 2, 3, 4, …`, so `V ≠ H` and `1_V ≠ 1_H`. Trivial `V`: `V = H = ℂ`, and the two agree | domains differ when `dim V = ∞` | Check restated |
| 5.2, unitary subalgebra (H06) | `W = ℂΩ`; `L(c, 0) ⊂ V` | `(Ω_n)⁺ = δ_(n,0)1`, so `W` is unitary. `θν = ν` and `L₁ν = 0` | matches CKLW 5.22 and 5.23 | defined |
| 7.3, BCHS vs flat (H17) | one site, `F = 1` and `F = ξη` | flat: `0` and `1`; BCHS: `∂_η∂_ξ(1 + ξη) = 1` and `∂_η∂_ξ((1 + ξη)ξη) = 1` | different functionals | citation repaired |
| 7.3, scaling (H13) | `λ = −1`, `f = 1_[−1,1]`; Grassmann `F = ξη` at `λ = −1` and `λ = 0` | bosonic: `2`, `|λ|⁻¹·2 = 2`, `λ⁻¹·2 = −2`. Grassmann: `−1 = λ·1`, `0 = 0·1` | bosonic rule needs `λ > 0` (or `|λ|⁻¹`) | stated |
| contract, §7.4 divergence (H15) | Wiener space `W_T` | `B` generates; `I(u) = δ(u)` | as at the supplier's head | reworded |
| `husimi` docstring (H16) | `ρ = i·1`; `ρ = |e₁^⊗M⟩⟨e₁^⊗M|` | `⟨e_R, ie_R⟩ = i` with `Re = 0`; real `|⟨e_R, e₁^⊗M⟩|²` | docstring matches the body | `Re` added |
| Subfactors 2.7, spatial-derivative law (H01) | `M_i = M_(n_i)(ℂ)` on `ℂ^(n_i)`, `M_i′ = ℂ`, `φ_i = Tr(h_i·)`; the reviewer's `B(ℓ²)` instance | finite: `dφ_i/dψ_i′ = h_i` since `φ_i(|ξ⟩⟨ξ|) = ⟨ξ, h_iξ⟩`, the left side is `h₁ ⊗ h₂` = the right side, and the inverses `h₁⁻¹ ⊗ h₂⁻¹` agree. `B(ℓ²)`: `⟨ξ, hξ⟩ = Σ 1/n = ∞` for `ξ = (1/n)` | law true; old core claim false, new one proved | route and negative Check |
| Subfactors 2.7, inverse weights (H02) | `ℂ ⊂ M_n(ℂ)`, `E = Tr(h·)` | φ on `N = ℂ`: `φ ∘ E = Tr(h·)` on `M_n`. φ on `M_n`: `φ ∘ E` undefined, since `E` maps into `ℂ` | needs φ on `N` | weights placed |
| WienerChaos 7.4, negative controls (H14) | `T = 0`; `T = 1` | `T = 0`: `H = 0`, `u = 0` adapted, `2T² = T² = 0`. `T = 1`: `E[((B¹_1)² − 1)²] = 3 − 2 + 1 = 2` vs `E‖u‖² = 1` | controls separate only at `T > 0` | `T > 0` stated |

The README and the Lean agree. No backticked name of this roadmap's own was added or removed, and the
gate reports `readme-ids-missing=0`. The new API items of 4.3 and 4.9 are prose in a layer that the
module docstring names as not statable at the pins.

## Ownership

The two new API items (4.3 and 4.9) concern conformal nets, which this roadmap owns (Scope and
ownership). `roadmaps grep` over main and the open heads finds "completely rational", "μ-index" and
"tensor product net" only in this pull request. "Conformal net" or "two-interval inclusion" appears
outside it only once, as a passing mention in AffineLieAlgebraTensorCategories (README line 642, at
the head of its open pull request), which owns none of these objects. The changes to Subfactors §2.7 and WienerChaosAndMalliavinCalculus §7.4 are corrections inside
sections this pull request adds, and they add no statement.

## Beyond the filed text

- 2.2: the name `q_p` for the fibre form, and the witness that `Ω ∉ D(H(p))` for `γ > 0`.
- 4.3: the proof route that `A ⊗ B` is a conformal net (uniqueness of the tensor vacuum through
  Hilbert–Schmidt operators and the triviality of finite-dimensional unitary representations of
  `PSL(2, ℝ)`).
- 4.4 and 4.6: the zero representation, its exclusion from irreducibility and its dimension `0`.
- 4.5: faithfulness of the unique normal expectation of an irreducible inclusion.
- 4.9: irreducibility of the two-interval inclusions of a strongly additive conformal net, as a proved
  item.
- 5.2: the definition of a unitary subalgebra.
- 7.3: the sentence distinguishing the hyperbolic fermionic integral.
- Subfactors §2.7: the form-order route of the spatial-derivative law and its negative-control Check.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| L1 Pekar minimizer | 1.2 | same: filed Check 3 (scaling) unchanged; the negative control the README adds to it is now stated for `α ≠ 1` |
| L1 Fröhlich Hamiltonian | 2.1, 2.2 | reworded: `α > 0` made explicit for the strong-coupling form, and the limit form named `q_p`; filed Checks 1–4 unchanged |
| L1 Effective mass of the Fröhlich polaron | 3.4, with 2.3 | same: definition and Checks unchanged; only the comparison with the strong-coupling mass of 2.3 now says `α > 0` |
| L2 Representation of a conformal net | 4.4 | corrected: H03. Filed Check 3 "π is irreducible exactly when this algebra is ℂ1"; now "`π` with `H_π ≠ 0` is irreducible exactly when this algebra is `ℂ1`", irreducibility requiring `H_π ≠ 0` |
| L2 Representation category of a conformal net | 4.6 | corrected: H03. Filed "Rep^f(A) is its full subcategory of dualisable objects: the representations of finite statistical dimension"; the criterion is now stated for nonzero representations, and the zero object is kept separately, dualisable with intrinsic dimension `0`; filed Checks 1–3 unchanged |
| L2 Split property | 4.7 | corrected: H10. Filed "Equivalently, A(I) ∨ A(J′) is naturally isomorphic to … A(I) ⊗̄ A(J′)" for "a conformal net, or any net of von Neumann algebras with a vacuum"; the equivalence is now recorded for the Möbius covariant nets of 4.2, which satisfy KLM §2's irreducibility and Haag duality; filed Checks 1–3 unchanged |
| L2 μ-index of a conformal net | 4.9 | corrected: C03 (design round), carried as corrected: "defined at each `E` for which `A(E)` and `A(E′)` are factors"; independence of `E` still recorded, as filed; Checks 1–3 unchanged |
| L2 Completely rational conformal net | 4.10 | same: Check 2 as filed, now derived from the proved 4.3 and 4.9 instead of two recorded results |
| L2 Conformal net of a strongly local VOA | 5.2, 5.3 | reworded: the smeared operators of the filed definition are formed for vectors satisfying energy bounds, as the filed hypothesis "a unitary vertex operator algebra with energy bounds" requires; filed Checks unchanged |
| L3 Husimi function | 6.2 (`Suggested.lean` docstring) | same |
| L4 Berezin integral | 7.3 | same: filed Check 3's Grassmann rule unchanged; the bosonic comparison restricted to `λ > 0`; one citation changed |
