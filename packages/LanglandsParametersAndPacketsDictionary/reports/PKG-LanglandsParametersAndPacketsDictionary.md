# PKG-LanglandsParametersAndPacketsDictionary

Package of the accepted design (`design/README.md`, `design/plan.json`, accepted by
`REV-DESIGN-LanglandsParametersAndPacketsDictionary~2` with small corrections C01–C08 and N01). The
plan is unchanged: 8 layers, 30 targets, 76 tests, 2 supplier gaps.

Files written, all under `packages/LanglandsParametersAndPacketsDictionary/`: `README.md` (the
design README with the corrections below), `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`),
`sources.toml` (locators and `cited_for` updated), `additions.json`,
`additions/inner-twists-over-any-field.md`, `additions/conjugate-self-dual-cuspidal-sign.md` and this
report. `design/plan.json` is untouched. Neither supplier's `Suggested.lean` carries signatures for
the layers the additions extend, so there is no `additions/<slug>.lean`.

## Headline theorems

| headline | README | status | what it lacks at the pins |
| --- | --- | --- | --- |
| Weil–Deligne form: `φ ↦ (ρ, N)`, `ρ(w) = φ(w, d(w))`, `N = dφ(e)`, is a bijection from `Ĝ(ℂ)`-classes of L-parameters of `W_F × SL₂(ℂ)` onto classes of Frobenius-semisimple Weil–Deligne parameters with `Ad(ρ(w)) N = ‖w‖ N` | §3.2 | not statable | the L-group `ᴸG = Ĝ ⋊ W_F`: the dual group over `ℂ` with its pinned Galois action, `Lie Ĝ`, algebraic homomorphisms `SL₂ → Ĝ` (ReductiveGroupsPartII §§RG2.5.1–RG2.5.2, README-only). The `GLₙ` case alone (Tau Ceti `TauCeti.WeilDeligneParameter` against representations of `W_F × SL₂(ℂ)`) would be a stand-in for the general statement |
| Cohomology of Kaletha's u: `H¹(Γ, u) = 0`; `H²(Γ, u) = ℤ̂`, `ℤ/2`, `0` for F nonarchimedean, `ℝ`, `ℂ` | §1.6 | not statable | u itself: the system `u_{E/F,n} = Res_{E/F} μ_n / μ_n` with Kaletha's norm-and-power transitions, its Γ-action on `F^sep`-points and its limit as a topological Γ-module. The pins have Mathlib's `continuousCohomology`, Tau Ceti's `TauCeti.zHat`, and one level's points `μ_n(E ⊗ R)/μ_n(R)` as an abstract group (`TauCeti.NormTorus.diagonalRootsOfUnity`) with the norm down to R only; the relative norms `E' ⊗ R → E ⊗ R`, the Galois action and the limit are the construction of §1.6 itself |
| Essential temperedness: relatively compact image in `Ĝ_ad(ℂ)` ⇔ some twist by a continuous central cocycle is tempered | §4.2 | not statable | as for §3.2: `ᴸG`, `Z(Ĝ)`, `Ĝ_ad` (ReductiveGroupsPartII §RG2.5.2). Tau Ceti's `TauCeti.ClassFieldTheory.IsBoundedParameter` covers boundedness in `GLₙ(ℂ)` only |

`Suggested.lean` therefore declares nothing, as in other packages whose headlines all need missing
carriers: `module`, three imports (`Mathlib.RepresentationTheory.Homological.ContCohomology.Basic`,
`TauCeti.NumberTheory.ClassFieldTheory.WeilGroup.Basic`,
`TauCeti.Topology.Algebra.Group.Profinite.ZHat.Basic`), the docstring
"Langlands parameters and packets, a dictionary: target signatures" naming the three headlines and
what each lacks, and the empty namespace `TauCetiRoadmap.LanglandsParametersAndPacketsDictionary`.
The README says the same at the end of "How to read the build".

## Corrections from the review

- **C01: applied.** The needs line of the ReductiveGroups addition
  (`additions/inner-twists-over-any-field.md`) cites ReductiveGroups §§9D.3–9D.5 and 9D.8, Layer 7,
  SchemeAndStackFoundations §§1.13–1.16 and ModularCurves §0.5. It does not cite
  EndoscopicTransferAndUnitaryTraceComparison, which consumes ReductiveGroups. `design/plan.json`
  keeps the gap entry as accepted.
- **C02: recorded.** Open PR #3027 also adds a ReductiveGroups §9D.10, "Unitary groups of Hermitian
  spaces". It was checked with `roadmaps grep '^### 9D\.(9|1[0-9]) '`: #3027 is the only head with a
  §9D.10. Whichever of the two merges second renumbers its addition and the citations of it. In this
  README those are §§1.1, 1.2, 1.8 (Needs), the Layer 1 Dependencies, Scope and the ReductiveGroups
  contract.
- **C03: applied.** The §2.3 route now descends the standard parabolic of a Galois-stable type from
  `F^sep`, along a finite Galois extension (ModularCurves §0.5). Alternatively it takes `P_J` as
  `P_{G'}(λ)` for a Galois-fixed cocharacter (ReductiveGroups §7.3). Either way the route no longer
  stops at the perfect closure in characteristic p.
- **C04: applied.** The AL contract and the addition's needs both cite §AL.3.6.3 beside §AL.3.6.1
  for the simple pole of the partial `L^S(s, μ × μ^∨)` at `s = 1`.
- **C05: applied.** §7.2 defines the sign `κ ∈ {±1}` and the L-embedding
  `ᴸU_{E/F}(N) → ᴸ(Res_{E/F} GL_N)` attached to a unitary Hecke character `χ_κ` with
  `χ_κ|_{𝔸_Fˣ} = ω_{E/F}^{(1−κ)/2}` (Mok, (2.1.6), p. 8, and (2.1.9), p. 9).
- **C06: applied.** A new §7.3 bullet treats the unitary case:
  - `ψ_v` is a parameter of `GL_N` over `E ⊗_F F_v`;
  - at a non-split place it is one conjugate self-dual element of `Ψ⁺(GL_N)` over `E_w`;
  - at a split place `v = ww̄` it is a pair with `ψ_w̄ ≅ ψ_w^∨` (Mok, §2.3, pp. 18–19);
  - the factorization bullet routes the unitary case through the L-embedding of §7.2.
- **C07: applied.** §6.2 now reads: for a quasi-split symplectic or special orthogonal group, the
  standard embedding is `ᴸG → GL_N(ℂ)`. It factors through Ĝ when G is split and lands in
  `O_{2n}(ℂ)` for quasi-split `SO_{2n}`. The citation is now Arthur, outline §4, pp. 10–12, which
  covers `s_ψ` (p. 12).
- **C08: applied.** The first Check of §5.2 now has content. For the `SL₂` Klein-four parameter, a
  type (d) assignment that is bijective there has 4 members on `SL₂(F)` and 1 on `SL₁(D)`. A
  definition requiring `LL(t, ·)` to be injective would therefore admit no such assignment.
- **N01: applied.** The References add J. Lust, S. Stevens (Proc. London Math. Soc. 121 (2020); arXiv
  1611.08421v1) and D. Jiang, L. Zhang (Ann. of Math. 191 (2020); arXiv 1508.03205v4). Both were
  already keyed in `sources.toml`.

## Corrections from this package's own pass

- **Summary.** The overview was rewritten:
  - it states the three headline statements;
  - it names the nearest neighbours and what each provides;
  - it gives a layer guide.
- **§0.1.** A new Check gives the archimedean dictionary. At the real place `‖·‖` corresponds to
  `|·|_ℝ` through `N : W_ℝ → ℝˣ`; at a nonarchimedean place it corresponds to `|·|_F⁻¹`. A uniform
  rule `‖w‖ = |x|_F⁻¹` would give `‖2‖ = 1/4` on `W_ℂ ⊂ W_ℝ` instead of 4.
- **§1.1.** The unitary-group Check now holds for every `n ≥ 1`. For `n = 1` it uses the norm-one
  torus, where Galois acts by −1 on the characters.
- **§1.2.** A new bullet ties `H¹(F, H) = H¹(Γ, H(F^sep))` (EndoscopicTransferAndUnitaryTraceComparison
  §1.1) to the torsor classification of ReductiveGroups §9D.10.
- **§4.1.** A new bullet says that `S♮_φ` is Kaletha's `S_φ/(S_φ ∩ Ĝ_der)°`, and that it equals
  `S_φ` when `S_φ/Z(Ĝ)^Γ` is finite. The proof is in the adversarial table.
- **§5.3.**
  - "(b)" is reworded.
  - The bijectivity bullet now says that enhancements are bijective over nonarchimedean F and
    injective, but not necessarily surjective, over `ℝ`.
  - The non-example said type (a) fails because "its characters are trivial on the image of
    `Z(Ĝ)^Γ`". That reason is vacuous for `SL₂`, where `Z(Ĝ)^Γ = Z(PGL₂(ℂ)) = 1`. It now gives the
    real reason. The four characters of `S̄_φ = (ℤ/2)²` are used up on `SL₂(F)`, and the `SL₁(D)`
    member receives the 2-dimensional representation of `Q₈`, on whose centre `π₀(Z(Ĝ̄)⁺) = μ₂` it
    acts by −1.
- **§7.1.**
  - A new bullet says that a formal parameter is determined by its Satake family. Strong
    multiplicity one for isobaric sums gives the multiset of twists `μ_i|det|^{(b_i−1)/2−j}`, and the
    segments are recovered greedily from the largest exponent.
  - The Needs line, the Layer 7 Dependencies and the AL contract replace "Layer AL.3" by
    §AL.R.4 (isobaric sums) and §AL.3.7.2 (strong multiplicity one for isobaric sums).
- **§7.3.** The second Check said "since the Ramanujan conjecture is open". It now says that
  localizations are taken in `Ψ⁺`, which needs no Ramanujan bound (timeless).
- **Contracts.** ReductiveGroups §9D.8 is dropped from this roadmap's contract: no section of the
  README uses it, and only the §9D.10 addition does.
- **Downstream consumers and Scope.** "on main", "precede this one" and "not rewired" are reworded
  timelessly.
- **ReductiveGroups addition, uniqueness route.** A missing step is added. A quasi-split group with
  an F-pinning is the twist of `G₀` by the pinned splitting of its Out-class, so two quasi-split inner
  forms are F-isomorphic. Only then does the trivial-kernel argument apply.

## Supplier additions

| slug | supplier | unit | content |
| --- | --- | --- | --- |
| `inner-twists-over-any-field` | ReductiveGroups | `### 9D.10 Inner twists over an arbitrary field` (Layer 9D; last unit on main is 9D.9) | inner twists via `F^sep`, inner meaning conjugation by `G_ad(F^sep)`; continuity of `c_ψ`; bijection with `H¹(F, G_ad)` (torsors, SchemeAndStackFoundations §§1.15–1.16); composition `c_{η∘ψ}(σ) = ψ⁻¹(c_η(σ)) c_ψ(σ)`; existence and uniqueness of the quasi-split inner form; tests `GL₂`, a torus, the unitary group, `SL_p` over separably closed imperfect F |
| `conjugate-self-dual-cuspidal-sign` | AutomorphicLFunctionsAndLocalFactors | `#### AL.4.1.3 Signs of conjugate self-dual cuspidal representations` (group AL.4.1; last unit on main is AL.4.1.2) | Asai factors `L(s, t_v, As^±)` in the sense of AL.4.1.1, split and inert formulas; (i) `L^S(μ × μ^c) = L^S(As⁺) L^S(As⁻)`; (ii) continuation and nonvanishing at 1 (Shahidi, through Mok §2.5); (iii) for `μ^c ≅ μ^∨` exactly one factor has a (simple) pole at 1, independent of S; names conjugate orthogonal and conjugate symplectic |

`additions.json` records both. `tauceti_roadmap_worker.additions.package_problems` was run on the
package with `design/plan.json` against the content checkout's `TauCetiRoadmap`, and it returns 0
problems.

## What the README could not support

- **Borel's §10 (§4.2).** It is cited by locator alone, because the work is waived.
- **Arthur's monograph §1.4 (§§7.1–7.2).** It is cited by locator alone. The text read is the
  author's outline, as `sources.toml` records.
- **Shahidi's continuation and nonvanishing of the Asai L-functions at `s = 1` (§AL.4.1.3).** These
  are taken from Mok §2.5, pp. 35–36, who takes them from Shahidi; Shahidi was not read. The
  factorization and the dichotomy are derived in the addition from these results and from
  AL.3.6.1/AL.3.6.3.
- **None of the three headlines is stated in Lean** (see above).
- **Rigid inner twists in positive characteristic** (Dillery) are outside the roadmap, as Scope
  says.

## Notions moved down from later roadmaps

None. Every supplier is on main except the two additions above, which go to suppliers that are on
main.

## Duplication and ownership

- **Inner twists.** EndoscopicTransferAndUnitaryTraceComparison §1.6 states inner twists in
  characteristic 0, a special case. The general statement over any field goes to ReductiveGroups
  §9D.10, which ReductiveGroups did not have. The README cites §9D.10 and does not redefine inner
  twists.
- **The signed Asai dichotomy.** No roadmap on main or at an open head owns it.
  GanGrossPrasadUnitaryGroups says AutomorphicLFunctionsAndLocalFactors supplies Asai L-functions,
  and HodgeClassesForJacquetLanglands uses `As⁺` locally. The sign therefore goes to AL, next to the
  Euler factors of AL.4.1.1–AL.4.1.2. The existing ET §11.0e "prescribed sign" is the sign that
  §AL.4.1.3 defines.
- **Vocabulary.** The closest roadmaps in vocabulary (`roadmaps overlaps`) are:
  - LocalLanglandsCorrespondenceForG2 (main, #4856, #5417);
  - ExcursionOperatorsAndSpectralActionPartII (main, #4629, #4856);
  - GanGrossPrasadUnitaryGroups (#4856).

  A grep of their READMEs for definitions of L-parameters, packets, Whittaker data, enhancements,
  inner twists or component groups finds only uses of specific instances, so they are not second
  owners.
- **Duplication removals.** None were needed. The narrower forms on main are compared in Checks
  (Scope lists them), and the README restates none of them.

### Overlap with open pull requests

`scratch/overlaps.md` lists ReductiveGroups §9D.10, cited five times in the design README, as an id
that only #3027 defines at its head, "that pull request must merge first". This is a false positive. The §9D.10 cited here is this package's own addition, "Inner twists over an
arbitrary field". #3027's §9D.10 is "Unitary groups of Hermitian spaces", which this roadmap does not
use. No dependency on #3027 exists: whichever merges second renumbers its unit and the citations of
it (C02). No other open pull request changes this roadmap or drops an id it cites.
`roadmaps resolve` checks AutomorphicLFunctionsAndLocalFactors at main, #2772, #3027, #4856 and
#5417, and none of them has an AL.4.1.3, so the AL addition has no rival.

## Adversarial pass

One row per statement: the 30 sections, then the two additions. Rows marked "(review)" re-check the
review's instance and agree with it.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 Weil datum, norm | arithmetic and geometric Frobenius over `ℚ₂`; `W_ℝ` at `2`, `j`, `j·2`; uniform `|·|_F⁻¹` rule | `‖Fr‖ = q = 2`, `‖Fr⁻¹‖ = 1/2`; `‖2‖ = |N(2)|_ℝ = 4`, `‖j‖ = |−1| = 1`, `‖j·2‖ = 4`; `|Art⁻¹(Fr)|_F = q⁻¹`; uniform rule gives `‖2‖ = |2|_ℂ⁻¹ = 1/4 ≠ 4` | holds; archimedean dictionary was unstated | new Check |
| 0.2 `ι_F`, `d` | `q = 3`, arithmetic Fr | `d(Fr) = diag(√3, 1/√3)`, `Ad(d(Fr)) e = (√3)² e = 3e`; opposite order gives `e/3`; `d` trivial on inertia since `‖·‖ = 1` there | holds | none |
| 0.3 `ᴸG`, finite forms (review) | `GLₙ`; `U(1)` of `ℂ/ℝ` | direct product; `(1, j)(z, 1)(1, j)⁻¹ = (z⁻¹, 1)`; kernel `Gal(K'/K)` finite | holds | none |
| 0.4 semisimple elements (review) | `([[1,1],[0,1]], Fr)`, `(1, w)`, `logNormUnipotent` | unipotent part ≠ 1; `(1, w)` of finite order in `ᴸG_K`; finite-order unipotent over `ℂ` is 1 | holds | none |
| 1.1 identification of L-groups | `GL₂`, `D^×`; `U(1)` vs `GL₁` | Galois acts trivially on `Ψ₀(GL₂)` for both, `ᴸ = GL₂(ℂ) × W_F`; norm-one torus: `σ` acts on `X^*(T) = ℤ` by −1, `ᴸU(1) = ℂˣ ⋊ W_ℝ` with `j` acting by `z ↦ z⁻¹`, not a direct product | holds for all `n ≥ 1` | Check extended to `n ≥ 1` |
| 1.2 pure inner twists | `GL₂`, `SL₂`, `PGL₂` p-adic; `U(1)/ℝ` | `H¹(F, GL₂) = 1` (Hilbert 90), `H¹(F, SL₂) = 1`, `H¹(F, PGL₂) = Br(F)[2] = ℤ/2`; `U(1)(ℂ) = ℂˣ` with `σ(z) = z̄⁻¹`: `Z¹ = ℝˣ`, `B¹ = {|b|²} = ℝ_{>0}`, `H¹ = ℤ/2` | holds | bullet tying `H¹` to §9D.10 |
| 1.3 extended pure, nonarchimedean (review) | `G_m/ℚ₃`, `b = 1, 4`; `GL₂/ℚ_p` unipotent b | `g/σ(g) = 4` solvable over `O_F̆ˣ`, not over `F^nr` levels (`4ⁿ ≠ 1`); `σ(ψ₂ Ad(g) ψ₁⁻¹) = ψ₂ Ad(g) ψ₁⁻¹` | holds | none |
| 1.4 archimedean `B(F, G)` (review) | `G_m/ℝ`, `U(1)`, `GL₂/ℝ`, `ℂ` | `x(j)σ(x(j)) = |x(j)|² = (−1)^m` forces m even; `X_*(T)_Γ = ℤ/2`; `J² = −I` | holds | none |
| 1.5 archimedean extended pure (review) | `ℍˣ`; Newton point 0 | stabilizer `J_b(F)`; ν trivial ⇒ factors through Γ | holds | none |
| 1.6 `H^i(Γ, u)` (review) | level `(E, n)`; `ℝ`; `ℂ` | `H² (Γ, u_{E/F,n})` of order `(n, [E:F])`, limit `ℤ̂`; `ℝ`: `(n, 2) = 2` for n even; `ℂ`: 0; p-adic `Hom(u, μ₂)^Γ = ℤ/2` | holds | none |
| 1.7 rigid inner twists | `SL₂` p-adic and real, `Z = μ₂`; `Z = 1` | p-adic: 2 classes onto `H¹(F, PGL₂) = ℤ/2`, `SL₁(D)` rigid, neither pure (`H¹(F, SL₂) = 1`) nor extended pure (`B(SL₂)_basic = π₁(SL₂)_Γ = 0`); `ℝ`: 3 classes, fibre over `SU(2)` of size 2; `Z = 1`: `u → 1`, cocycles factor through Γ | holds | none |
| 1.8 duality (review) | `SU(2)/ℝ`; `SL₂/ℝ`, `Z = μ₂`; tori | 2 classes paired trivially; `Z(Ĝ̄)⁺ = μ₂`, 3 classes onto 2 characters; tori: `π₀(Ŝ^Γ)^D = H¹(ℝ, S)` | holds | none |
| 1.9 characters of the dual centre (review) | `GL₂` slope ½; `PGL₂` | κ = sum of slopes = 1, identity character of `ℂˣ`; `Z(Ĝ)^Γ = μ₂` | holds | none |
| 2.1 parabolics of `ᴸG` (review) | `P̂_J ⋊ W_F` | `(g, w)` normalizes `P̂_J` iff `g ∈ P̂_J` | holds | none |
| 2.2 standard representatives (review) | `GL₂`; `U(3)` | `μ̂(w)J = J`; stable subsets `∅`, `{α₁, α₂}` | holds | none |
| 2.3 relevant parabolics | `U(3)`; `D^×`; `G` over `𝔽_q((t))` | `t(σQ) = μ(σ)t(Q)`; `D^×` has no proper F-parabolic; `Aut(F̄/F)` fixes only the perfect closure, so the route descends from `F^sep` | statement holds; route repaired | C03 |
| 2.4 relevant homomorphisms (review) | `D^×` torus-valued and irreducible φ | `T̂ × W_F` a Levi of `B̂ × W_F`: not relevant; irreducible φ: no proper Levi | holds | none |
| 3.1 L-parameters | `GL₁`; unramified `GL₂` with `φ(Fr) = [[1,1],[0,1]]`; `logNormUnipotent` | `Φ(GL₁) = Hom_cont(W_F^ab, ℂˣ) = Hom_cont(Fˣ, ℂˣ)`; `[[1,1],[0,1]]` not semisimple; `[[1, log|N w|],[0,1]]` not semisimple for `|N w| ≠ 1` | holds | none |
| 3.2 Weil–Deligne form (headline) (review) | `q = 3`, `n = 2`; principal `GLₙ` | `Ad(diag(√3, 1/√3)) E₁₂ = 3E₁₂`; `ρ = ⊕ ‖·‖^{(n−1)/2−j}`, the twist of `special n` by `‖·‖^{−(n−1)/2}` | holds | none |
| 3.3 general coefficients | `Λ = ℂ`; `Λ = ℚ_ℓ` tame unipotent | continuous image of profinite inertia in `GLₙ(ℂ)` finite (no small subgroups); `t ↦ [[1, t_ℓ(t)],[0,1]]` takes infinitely many values | holds | none |
| 4.1 centralizers, `S♮_φ` | general; `SL₂` Klein four; `GL₂`, `Z = μ₂` | preimage P of `S_φ ∩ Ĝ_der` in `Ĝ_sc` maps continuously to cocycles in the finite kernel, so `P° ⊂` fixed points: Kaletha's group is `S_φ/(S_φ ∩ Ĝ_der)°`; centralizer of V in `SO₃` is V, preimage `Q₈`; `S⁺_φ = μ₂ × ℂˣ` | holds | §4.1 bullet |
| 4.2 essentially tempered (headline) (review) | `GL₁`; `GL₂`, `χ‖·‖^{±s}` | `Ĝ_ad = 1`; ratio `‖·‖^{2s}` unbounded in `PGL₂`, unchanged by central twists | holds | none |
| 5.1 Whittaker data | `SL₂` over p-adic (p odd), `ℝ`, `ℂ`; `GLₙ` | `diag(t, t⁻¹)` scales by `t²`: `|Fˣ/Fˣ²| = 4, 2, 1`; `GLₙ` torus scales the `n−1` simple coordinates independently: one orbit | holds | none |
| 5.2 assignments and packets | `SL₂` Klein-four φ, type (d) | `|Π_φ(SL₂)| = 4`, `|Π_φ(SL₁(D))| = 1`; injectivity of `LL(t, ·)` would fail | holds; old first Check vacuous | C08 |
| 5.3 enhancements | `Q₈` labels; `GLₙ`; type (a) on `SL₂` | `Q₈/{±1} = V`: 4 characters, 2-dimensional rep with centre −1, `4·1 + 2² = 8 = |Q₈|`; `GL₂` irreducible: `S♮_φ = ℂˣ`, `π₀(S⁺_φ) = μ₂`; `Z(Ĝ)^Γ = Z(PGL₂(ℂ)) = 1`, so the old non-example's reason was vacuous | statement holds; non-example reason wrong | non-example rewritten |
| 6.1 Arthur parameters (review) | `GLₙ`, `ψ = ν_n` on second `SL₂` | `φ_ψ = ⊕ ‖·‖^{(n−1)/2−j}` | holds | none |
| 6.2 component groups, standard embedding | split `SO₂`, `χ² ≠ 1`; `O_{2n+1}`; quasi-split non-split `SO_{2n}` | χ, `χ⁻¹` distinct `Ĝ`-classes, one `O₂`-class; `O_{2n+1} = SO_{2n+1} × {±1}`; non-split: `W_F` acts through an element of `O_{2n} ∖ SO_{2n}`, so the embedding is from `ᴸG` | holds | C07 |
| 7.1 formal global parameters | `N = 1`; `μ ⊞ μ^∨ ⊞ 1`; `μ ⊠ ν₃ ⊞ μ ⊠ ν₁` | `(χ^c)^∨ = χ ⇔ χχ^c = 1`; exponents of `μ⊠ν₃ ⊞ μ⊠ν₁` are `{1, 0, 0, −1}`: remove string of length `2·1+1 = 3`, leaving `{0}` = `ν₁`; `μ⊠ν₂ ⊞ μ⊠ν₂` gives `{½, ½, −½, −½}`, distinct | holds | SMO bullet, AL.R.4/AL.3.7.2 |
| 7.2 global Arthur parameters | `SO_{2n+1}`, `Sp_{2n}`, `SO₃`; unitary parity; `χ_κ` | `1 ⊠ ν_{2n}` symplectic; `2(χ ⊠ ν₁)` in, `χ ⊞ χ'` out; `η_i(−1)^{b_i−1} = κ(−1)^{N−1}`; `χ_κ|_{𝔸_Fˣ} = 1` for κ = 1 and `ω_{E/F}` for κ = −1, matching Mok (2.1.6) | holds | C05 |
| 7.3 localization | Hecke character; complementary series; split unitary place | uniformizer ↦ arithmetic Frobenius; `‖·‖^β ⊕ ‖·‖^{−β}` unbounded; at `v = ww̄`, `μ^c_w ≅ μ_w̄` and `μ^c ≅ μ^∨` give `μ_w̄ ≅ μ_w^∨`, so `ψ_w̄ ≅ ψ_w^∨` | holds | C06 |
| §9D.10 inner twists (addition) | composition; `GL₂` p-adic; `SL_p` over separably closed imperfect F | `(η∘ψ)⁻¹σ(η∘ψ) = ψ⁻¹ Ad(c_η(σ)) ψ · ψ⁻¹σ(ψ) = Ad(ψ⁻¹(c_η(σ)) c_ψ(σ))`; `H¹(F, PGL₂) = ℤ/2`; `det diag(t, 1, …, 1) = t ∉ F^{×p}`, so its class in `PGL_p(F) = GL_p(F)/Fˣ` meets no element of determinant 1 | holds; uniqueness route needed a step | route step added |
| §AL.4.1.3 Asai signs (addition) | inert `m = 1`, `α = 1`; inert `m = 2`, `α = (2, 3)`; split; bound | `(1 − X)⁻¹`, `(1 + X)⁻¹`; `(1−2X)(1−3X)(1−6X²)(1+2X)(1+3X)(1−6X²) = (1−4X²)(1−6X²)²(1−9X²)`; split: both signs `det(1 − A_w⊗A_w̄ X)⁻¹`, two places give the square; `|α_i| < q_v`, `|α_iα_j| < q_v²`, `|a_ib_j| < q_v` | holds | C04 |

## Citation table

Sections changed in this package, and every citation of the additions.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.1, Layer 7, contracts | AutomorphicLFunctionsAndLocalFactors §AL.R.4 | yes | yes | "construct the isobaric Langlands sum … Identify its unramified Satake polynomial with the product of the constituent polynomials" |
| 7.1, Layer 7, contracts | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | equality of unramified components almost everywhere determines the multiset of cuspidal constituents, "including multiplicities and norm twists" |
| contracts, §AL.4.1.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | partial `L^S(s, π₁ × π₂)` has only simple poles on `Re s ≥ 1`, at `1 + it` with `π₂ ≅ π₁^∨ ⊗ |det|^{−it}` |
| contracts, §AL.4.1.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.3.8, AL.4.1.1, AL.4.1.2 | yes | yes | headings read: pole criterion; Jacquet–Shalika bound; L-group Euler factor; partial products |
| 7.2, Layer 7, Scope, contracts | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | planned | — | this package's addition; `roadmaps resolve` lists it as found nowhere, as expected |
| 1.1, 1.2, 1.8, Layer 1, Scope, contracts | ReductiveGroups §9D.10 | planned | — | this package's addition (C02 on #3027) |
| §9D.10 addition | ReductiveGroups §§9D.3, 9D.4, 9D.5, 9D.8 | yes | yes | isomorphism/existence; centre and adjoint group; étale-local splitting; §9D.8 "inner/outer and pinned-automorphism interfaces" and the H¹ classification of forms |
| §9D.10 addition | ReductiveGroups Layer 7 (§7.1) | yes | yes | Borel subgroups and maximal tori over a field |
| §9D.10 addition | SchemeAndStackFoundations §§1.13–1.16 | yes | yes | group spaces; groupoids; torsors and torsor classes; contracted products and twisting |
| 2.3, §9D.10 addition | ModularCurves §0.5 | yes | yes | effective descent along affine flat morphisms |
| 2.3 | ReductiveGroups §7.3 | yes | yes | parabolics as `P_G(λ)` |
| 1.2 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | yes | yes | nonabelian `H¹` of a profinite group with twisting |
| 6.2 | Arthur, outline §4, pp. 10–12 | yes | yes | p. 10 "natural embedding of ᴸG into GL(N, ℂ)"; `s_ψ` p. 12 (printed page = page marker) |
| 7.2 | Mok (2.1.6) p. 8, (2.1.9) p. 9 | yes | yes | `Z_E^±` by restriction to `𝔸_Fˣ`; `ξ_{χ_κ}` |
| 7.1 | Mok §2.3, (2.3.6), p. 18 | yes | yes | Jacquet–Shalika injection of `A(N)` into Satake families |
| 7.3 | Mok §2.3, pp. 18–19 | yes | yes | non-split and split localization, `ψ_w̄ = ψ_w^∨` (p. 19) |
| §AL.4.1.3 | Mok §2.5, (2.5.9) and Theorem 2.5.4(a), pp. 35–36 | yes | yes | factorization, Shahidi's nonvanishing, `η = (−1)^{N−1}κ` |

## Elaboration

`lake env lean packages/LanglandsParametersAndPacketsDictionary/Suggested.lean` was run from the
content checkout. It exits with status 0 and empty output: 0 `sorry` warnings and no other message.
All three imported modules were already built, so no `lake build` was run.

## `#check` comparison

There are no declarations. As a check, a scratch file with the same imports was elaborated, and its
`#check @…` output for the names the docstring cites is:

- `continuousCohomology : … → ℕ → TopRep k G → TopModuleCat k`;
- `TauCeti.zHat : ProfiniteGrp`;
- `TauCeti.ClassFieldTheory.WeilGroup : (K : Type) → [Field K] → [ValuativeRel K] → [TopologicalSpace K] → [IsNonarchimedeanLocalField K] → Type`;
- `TauCeti.ClassFieldTheory.weilDegree : … → WeilGroup K →* Multiplicative ℤ`;
- `TopologicalAbelianization`.

`TauCeti.NormTorus.diagonalRootsOfUnity` and `TauCeti.ClassFieldTheory.IsBoundedParameter` live in
modules that are not built and that `Suggested.lean` does not import. Their definitions were read in
the pinned source instead:
- `noncomputable def diagonalRootsOfUnity (n : ℕ) : Subgroup (rootsOfUnity n (k' ⊗[k] R))`;
- `def IsBoundedParameter … (r : G →* GL (Fin n) ℂ) : Prop`.

`roadmaps resolve` does not check names outside TauCetiRoadmap. Every Tau Ceti and Mathlib name in
the README's contracts was checked by hand against the pinned sources.

## Checks run

Depcheck (the brief's command):

```
depcheck: 24 roadmaps, 108 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

The full gate was run on a scratch copy of `README.md`, `Suggested.lean` and `metadata.toml`:

```
gate LanglandsParametersAndPacketsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

The `git` failure is an artefact of the scratch copy, which is not a repository; every content check
is 0.

`roadmaps resolve` on the README lists one citation found nowhere, `AutomorphicLFunctionsAndLocalFactors
§AL.4.1.3`, which is this package's addition. It lists no Lean name found nowhere.

## `sources.toml`

- **`mok-unitary`.**
  - The locator adds §2.1 (2.1.6) p. 8 and (2.1.9) p. 9.
  - §2.3 now reads pp. 15–19 (it ends on p. 19 before §2.4), with (2.3.6) p. 18 and localization
    pp. 18–19.
  - `cited_for` adds 7.1 Satake families, 7.2 κ/`χ_κ`/L-embedding, 7.3 split and non-split
    localization, and the AL.4.1.3 addition.
  - Pages were read from the running heads; for this file the printed page equals the page marker.
- **`arthur-endoscopic-classification`.** The locator for §4 is now pp. 10–12, and `cited_for` 6.2
  adds `s_ψ` and the standard embedding of the L-group.

No new work was fetched. Suspicious passages in fetched text: none found.
