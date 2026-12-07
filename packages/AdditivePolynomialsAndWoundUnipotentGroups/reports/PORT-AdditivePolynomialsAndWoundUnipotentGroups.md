# PORT-AdditivePolynomialsAndWoundUnipotentGroups

- Branch: `roadmap/additive-polynomials-and-wound-unipotent-groups`, from `main` at `88bb96e`.
- Head commit: `3a4d0c9bfaaaa0358c41a8b92126966198049139`
  (`AdditivePolynomialsAndWoundUnipotentGroups: roadmap (README, Suggested.lean, metadata)`).
- Folder: `TauCetiRoadmap/AdditivePolynomialsAndWoundUnipotentGroups/{README.md,Suggested.lean,metadata.toml}`;
  nothing outside it is touched.
- Build (`lake build TauCetiRoadmap.AdditivePolynomialsAndWoundUnipotentGroups.Suggested`):
  `Build completed successfully (18688 jobs).` with 9 warnings, all "declaration uses `sorry`"
  (lines 94, 121, 137, 197, 206, 217, 229, 248, 268); no error, no other warning.
- Gate: `gate AdditivePolynomialsAndWoundUnipotentGroups: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (`gate --depcheck … --movable`): `depcheck: 48 roadmaps, 211 edges, 0 problem(s)`.
  No UPWARD, CYCLE or `moved:` line. The roadmap stands at line 189 of the merge order, right after
  AnabelianGeometryAndNonabelianChabauty.

## Draft pull request body

Adds a roadmap for additive polynomials and wound unipotent groups in characteristic `p`. The
first half is algebra: additive polynomials over any ring with `p = 0`, the twisted polynomial
rings `R{F}`, `R{τ}` and Russell's `R[[F]]`, division with remainder in skew polynomial rings over
an arbitrary ring, modules over `k{F}`, and the correspondence between kernels and right divisors
in `L{τ}`; over a field these rings are the endomorphism rings of vector groups, and
`Hom(𝔾_aⁿ, 𝔾_aᵐ)` is the set of `m × n` matrices over `R{F}`. The second half is the
Rosenlicht–Tits–Oesterlé theory of unipotent groups over imperfect fields that this algebra makes
possible: elementary unipotent groups classified by `k{F}`-modules, split and wound groups,
Russell's forms of `𝔾_a` and their torsors, the cckp-kernel, Tits' split part (largest, normal,
with wound quotient, a direct factor as a scheme, compatible with every separable extension),
Tits' criteria for woundness, the triviality of torus actions on wound groups, Conrad's structure
theorem for smooth connected solvable groups over arbitrary fields, and Oesterlé's theorem that the
points of a smooth unipotent group over a local function field are compact exactly when the group
is wound. No roadmap plans this theory: ReductiveGroups and GroupSchemesOverABase stop at the
general unipotent and solvable theory, and HeightsRationalPointsAndObstructions and
DrinfeldModulesAndTModulesPartII use wound groups and `L{τ}` without building them.
`Suggested.lean` states the nine headline theorems against the pinned Mathlib and Tau Ceti.

AI assistance: Claude (Opus 5.5) performed the port, the mechanical checks and the adversarial
pass recorded in the port report.

## Roadmaps this one depends on that are still pull requests

None. Every supplier is on main: ReductiveGroups, ReductiveGroupsPartII, SchemeAndStackFoundations,
GroupSchemesOverABase, FiniteFlatGroupsAndIntegralPadicHodgeTheory, GlobalFields,
AnabelianGeometryAndNonabelianChabauty. The roadmaps named only in scope and consumers
(BordismFormalGroups, FunctionFieldArithmetic, DrinfeldModulesAndTModulesPartII,
HeightsRationalPointsAndObstructions) are on main too. The two open revisions of
SchemeAndStackFoundations keep every section this README cites (§§0.9, 0.11, 0.29, 1.15, 1.24, 2.6,
2.9, 2.10, 2.11, checked at both heads); `roadmaps overlaps` lists no open pull request that drops
an id this README cites.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already meets the acceptance-test form: `import Mathlib`
plus eleven `TauCeti.*` modules (all present at the pin), seven definitions with real bodies that
the headlines need (`IsAdditivePolynomial`, `IsPPolynomial`, `twistedEval`, `vectorGroupHom`,
`IsSplit`, `IsWound`, `IsSplitPart`), and nine `sorry` theorems, each a headline or one half of the
`Hom(𝔾_aⁿ, 𝔾_aᵐ)` headline. No API lemma, boundary case, Check mirror or example. It is committed
byte-identical to the package's file. The docstring's treatment of Russell's classification and
Conrad's solvable structure theorem as intermediate results, not headlines, is the accepted
review's decision and is kept.

**Mechanical signature check.** Since the only Lean command this job may run is the module build,
I appended `#check @name` for all 16 declarations of the file, and for the 98 Mathlib and Tau Ceti
declarations the README names, to a temporary copy of `Suggested.lean` (with the extra Tau Ceti
imports those names need), built it once, read the elaborated types, and restored the file. Every
library name elaborates at the pins. Each of the 16 elaborated types matches its README statement:
every theorem carries `[Fact p.Prime]`, its characteristic hypothesis (`(p : R) = 0`, `CharP R p`,
`CharP k p`, `CharP K p`), smoothness and unipotence through
`TauCeti.smoothUnipotentCommHopfAlgProperty`, geometric connectedness where the README has it
(6.5, 7.3), the torus hypothesis (7.3), separability of `h` (6.5) and of `K/k`
(`Algebra.IsTranscendentalSeparable`, `K : Type u` as the Conventions say, 6.4). The only section
variables are `{σ R} [CommRing R]` and `{k} [Field k]`, which every declaration's type mentions, so
no binder is lost. Nothing changed.

## Supplier replacements and duplication removals

None needed; nothing was deleted, so "Scope and ownership" gains no new deferral.

- **Library.** Every Tau Ceti declaration the README names exists at the pin (checked by `#check`).
  The pinned Tau Ceti has no predicate for additive or p-polynomials, no division in skew
  polynomial rings, no identification of `Hom(G, 𝔾_a)` with primitive elements, and nothing on
  split or wound groups (searched for `IsPrimitiveElem`, `wound`, `pPolynomial`,
  `additivePolynomial`, `IsSplit`). Its `AddSubgroup.additivePolynomial`
  (`TauCeti/Algebra/Polynomial/AdditivePolynomial.lean`) is the polynomial `∏_(v ∈ V)(x − v)`,
  already cited in 2.3 as an input, not a duplicate of a target. Mathlib's `SkewPolynomial` has no
  division; `Bialgebra.IsPrimitiveElem` is the predicate only. The Loogle leads in
  `library-matches.md` were all empty except two `SkewPolynomial.φ` lemmas, which are API of the
  carrier, not the target.
- **Roadmaps on main and open pull requests, by object.** Wound groups appear only in the remark of
  HeightsRationalPointsAndObstructions §3.3b (a consumer). Skew polynomial rings appear in
  ClusterAlgebras, QDifferenceIsomonodromy and PhiGammaModulesAndIwasawaCohomology without a
  division theorem; PadicDifferentialEquationsAndRigidCohomology RD.1.2 owns the derivation-type
  ring `F{T}`, a different object. No roadmap owns forms of `𝔾_a`, the cckp-kernel, the split
  part, properties (S′)/(W′), anisotropic tori over an arbitrary field, or Oesterlé's criterion.
  AdelicAlgebraicGroups cites Oesterlé for Tamagawa measures over number fields; the function-field
  Tamagawa theory stays in this README's list of what lies outside it.
- **Ownership against open work.** Of the open pull requests whose heads this job could read,
  CohomologyOfGroupSchemesAndCurrentAlgebras states `H¹(G, k)` = primitive elements of `O(G)` for
  trivial coefficients, with Checks on `α_p` and `𝔾_a`; this roadmap's 1.4 is the different
  statement `Hom(Spec H, 𝔾_a)` = primitive elements, with its `R{F}`-module structure and base
  change, and neither plans the other's. JetSchemesAndArcSpaces uses vector groups as kernels of
  jet projections and owns nothing here. This roadmap is the owner of its objects because none of
  the roadmaps on main or open plans them. No declaration of `Suggested.lean` shares a fully
  qualified name with a declaration of another roadmap.

## Review remarks applied and other fixes an upstream reviewer would flag

1. **Review C01 (3.3, perfect fields).** The route listed three kinds of cyclic modules and missed
   `k{F}/k{F}hFʳ` with `r ≥ 1`, `h(0) ≠ 0`, `deg h ≥ 1`. The route now explains why
   `k{F}/k{F}g = P(ker g)` (exactness of the anti-equivalence and right division by `g`), writes
   every nonzero `g` as `h·Fʳ`, and treats the fourth case by the splitting
   `ker(h·Fʳ) ≅ α_(pʳ) × ker h` over a perfect field (reduced subgroup as étale complement of the
   identity component). *Needs:* gains 1.5, 2.1 and GroupSchemesOverABase §§4.5–4.6 (already in the
   layer's Dependencies). A Check now computes `ker(F² − F) = α_p × ℤ/p` over `𝔽_p`.
2. **Review N01 (3.2).** Dropped "Lemma 1.9 and its proof" from the locator; 3.4 and 4.1 cite it
   where it is used.
3. **1.4, Check `P(μ_p) = 0`.** The Check claimed `P(μ_p) = 0` but justified it only by showing
   that `t − 1` is not primitive, which does not prove the claim. Rewritten: in the group-like basis
   `1, t, …, t^(p−1)`, primitivity of `Σ cᵢtⁱ` reads `Σ cᵢ tⁱ ⊗ tⁱ = Σ cᵢ(tⁱ ⊗ 1 + 1 ⊗ tⁱ)`, which
   forces `cᵢ = 0` for `i ≥ 1` and `c_0 = 2c_0`.
4. **Overview.** It named seven neighbours; the brief asks for two to five. FiniteFlatGroups… (the
   Verschiebung) and ReductiveGroupsPartII (the point topology) now appear only in the supplier
   contracts, and the consumer DrinfeldModulesAndTModulesPartII (from the package's "Downstream
   consumers") is named instead. No claim added. The overview is about 520 words for a nine-layer
   roadmap.
5. **Review N02** (`design/plan.json` lists `gap:radicals-separable` as a prerequisite of 8.4) is
   about the board package's plan, which is not ported; left as is.

The README was already in the target order (overview, Conventions, Layers 1–9 each ending with
Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts,
References), so no section moved. `metadata.toml` (`topic = "math.AG"`) matches the folders on
main (ReductiveGroups and GroupSchemesOverABase use the same topic).

## Adversarial mathematics pass

Values are computed by hand; "Lean" marks a statement of `Suggested.lean`.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: product is composition, `F·a = aᵖF` | `𝔽_4`, `a = ω`, `x = 1` | `F·ω` acts as `x ↦ (ωx)² = ω²x²`; opposite reading `ωx²`; at `x = 1`: `ω²` vs `ω` | pinned | none |
| Conventions: `(f·g)^* = g^* ∘ f^*` | `f = F`, `g = a` | `t ↦ tᵖ ↦ (at)ᵖ = aᵖtᵖ`, the Hopf map of `aᵖF = F·a` | true | none |
| Conventions: `P(G)` a left module by post-composition | `G = 𝔾_a`, `χ = at` | `F·χ = aᵖtᵖ = ev(F·a)`; `(F·a)·h = aᵖhᵖ = F·(a·h)` | true | none |
| Conventions: matrices on columns | `(x, y) ↦ (x + yᵖ, y)` | row 1 is `(1, F)`; transpose gives `(x, y + xᵖ)` | true | none |
| Conventions: right division witness | `k = 𝔽_p(t)`, `tF` by `F + t` | `t(F + t) − t² = tF`, `deg r = 0 < 1` | true | none |
| Conventions: (W) for non-unipotent and non-smooth groups | `𝔾_m`, `α_p`, `μ_p` over `k[x]` | `k[x]^× = k^×`; `fᵖ = 0 ⇒ f = 0`; `fᵖ = 1 ⇒ (f − 1)ᵖ = 0 ⇒ f = 1` | all have (W) | none |
| Lean `IsAdditivePolynomial`, `IsPPolynomial`, 1.1 iff | constant `c`; `σ = ∅`; `x₁x₂`; `x²` over `ℤ/4`; `εx³` over `𝔽_2[ε]`; `xᵐ`, `m = pᵉm′`; zero ring | `c = 2c ⇒ c = 0`, and `0 ≠ single i (pᵉ)`; both sides `f = 0`; cross term `x₁y₂` coefficient `1`; `2xy`, `2 ≠ 0`; `ε(x²y + xy²)`; `binom(m, pᵉ) ≡ m′`, a unit mod `p`; both sides true | holds | none |
| 1.1, `xⁿ` additive forces `n = ℓᵉ`, `ℓ = 0` | `ℤ/6`; `n = 4` over `ℤ/4` | gcd of `binom(6, i)` is `1`; gcd of `4, 6, 4` is `2 ≠ 0` in `ℤ/4` | holds | none |
| 1.2, `𝔽_q`-linear polynomials and centralizer | `q = 4`, `x²`, `c = ω`; `f = aFⁱ` | `(ωx)² = ω²x² ≠ ωx²`; `f·c − c·f = a(c^(pⁱ) − c)Fⁱ`, zero for a generator iff `r ∣ i` | holds | none |
| Lean `vectorGroupHom_bijective` | `m = 0`; `n = 0`; zero ring | one map out of `R` and one `0 × n` matrix; only the counit and one `m × 0` matrix; `CharP 0 p` impossible for prime `p` | holds | none |
| Lean `vectorGroupHom_mul` | `A = [F]`, `B = [a]` | `A·B = [aᵖF]`; `y ↦ zᵖ ↦ (ax)ᵖ = aᵖxᵖ`; other order `axᵖ` is `[aF]` | holds; order fixed by `hF` | none |
| 1.4, `P(H)` | `k[t]`; `k[x]/(xᵖ)`; `k[x]/(xᵖ − x)`; `k[t]/(tᵖ − 1)` | `ev(k{F})`; `kx`, `Fx = 0`; `kx`, `Fx = x`; `Σcᵢtⁱ ⊗ tⁱ = Σcᵢ(tⁱ ⊗ 1 + 1 ⊗ tⁱ)` gives `cᵢ = 0` | claim true, old justification incomplete | Check rewritten |
| 1.5 | `F`; `F − 1`; `(1 + εF)(1 − εF)` over `𝔽_p[ε]` | degree `p`, kernel `α_p`, derivative `0`; kernel `ℤ/p`, derivative `−1`; `1 − ε^(p+1)F² = 1` | true | none |
| 1.6 | `(1 − F)ΣFⁱ` over `𝔽_p`; `aFⁿ·b` | `= 1`; `= a·b^(pⁿ)·Fⁿ ∈ R{F}Fⁿ` | true | none |
| 2.1 | left division of `tF` by `F + t`; division by a unit `u` | needs `cᵖ = t`, no `c ∈ k`; `(Σ fᵢσⁱ(u)⁻¹Xⁱ)·u = Σ fᵢXⁱ` | true | none |
| 2.2 | `k{F}F ∩ k{F}(F − 1)` over `𝔽_p`; `F`, `F + t` | `F² − F`; difference `t`, a unit | true | none |
| 2.3 | `V = 0`; `V = 𝔽_q`; `V = 𝔽_p u`, `uᵖ − u = t`; `f = 1 + ω²τ` over `𝔽_4`, `q = 2`; `f = 1 + t⁻¹τ` | `x`; `x − x^q`; `x − u^(1−p)xᵖ`, `u^(p−1) = 1 + t/u ∉ L`; roots of `x + ω²x²` are `0, ω`, `ev(f·τ) = x² + ω²x⁴ = (x + ωx²)²` with roots `0, ω²`; `x^q = cu` impossible in `𝔽_q(u)` | Checks true | none |
| 3.1 | `α(x, y) = (x + yᵖ, y)` | `α(a·α⁻¹(x, y)) = (ax − (a − aᵖ)yᵖ, ay)` | true | none |
| 3.2 | `xᵖ − x`; `xᵖ`; `xᵖ − tyᵖ`; `x² + x`, `p` odd | `ℤ/p`; `α_p`; partials `0`, reduced; `{0, −1}`, `−2 ∉ {0, −1}` | true | locator (N01) |
| 3.3, perfect fields | `g = F² − F` over `𝔽_p`; general `g = hFʳ` | `(xᵖ − x)ᵖ = x^(p²) − xᵖ`; component of `0` is `𝔽_p[x]/(xᵖ)`; `c^(p²) − cᵖ = 0` for `c ∈ 𝔽_p`; so `α_p × ℤ/p` | statement true, route incomplete | route completed, Check added (C01) |
| 3.3 Checks | `U(k{F})`, `U(k{F}/k{F}F)`, `U(k{F}/k{F}(F − 1))`; Rosenlicht | `k[t]`; `k[t]/(tᵖ)`; `k[t]/(tᵖ − t)`; `F·y = yᵖ = x − axᵖ = (1 − aF)·x` | true | none |
| 3.4, extensions of `𝔾_a` by `𝔾_a` | `Σ_(0<m<p) C_N(mx, x)`, `N = pᵉ`; coboundary `δh` | `(1/p)xᴺ Σ[(m+1)ᴺ − mᴺ − 1] = (p^(N−1) − 1)xᴺ`; `Σ δh(mx, x) = h(px) − p·h(x) = 0` | true | none |
| 3.4, extensions of `α_p` | cocycle of degree `d ∈ [p+1, 2p−2]` mod `(xᵖ, x′ᵖ)` | coefficient of `xⁱx′x″^(d−i−1)` is `(d − i)bᵢ − (i+1)b_(i+1)`; at `i = p − 1`, `(d − p + 1)b_(p−1) = 0` with `d − p + 1 ∈ [2, p−1]` | true | none |
| 3.4 Checks (`W_2`) | `p·(x, 0)`; preimage of `α_p` | `(0, xᵖ)`; coefficient of `x·x′^(p−1)` in `C_p` is `binom(p, 1)/p = 1` | true | none |
| 3.5 | `ℤ/p`; `y = 0` in `𝔾_a²` | `xᵖ − x` reducible, disconnected; `y` separable | true | none |
| 3.6, Tits' lemma | `n = 1`; `f = yᵖ − x + axᵖ`, `h = (x, y + xᵖ)`; `p = 2` | all three say `f = 0`; principal part `yᵖ + x^(p²)`, at `(1, −1)`: `−1 + 1 = 0` (`p` odd), `1 + 1 = 0` (`p = 2`); `yᵖ + axᵖ` at `(1, −a^(1/p))` is `0` | true | none |
| 4.1–4.4 | `𝔾_m`; `α_p`; Rosenlicht over `k(a^(1/p))`; its twist; `W_2` | not unipotent; not smooth; `(y + a^(1/p)x)ᵖ = yᵖ + axᵖ = x`; `(y + ax)ᵖ = yᵖ + aᵖxᵖ = x`; split, `p·(x, 0) ≠ 0` | true | none |
| 5.1 | conic, `p = 2`; Oesterlé's two groups; projection `y` of Rosenlicht | `x − ax² = (t² − 2a)/(t² − a)² = t²/(t² − a)²`; a zero of `(xᵖ + tyᵖ)ᵖ + tzᵖ` forces `t ∈ kᵖ` or `z = 0`, then `x = y = 0`; kernel `{x − axᵖ = 0}`, derivative `1` | true | none |
| 5.2 | perfect `k`, two variables; `x` alone | `(x₁, 1)` with `x₁^(p^(m₁)) = −c₂/c₁`; zero set `{0}` | true | none |
| 5.5, isomorphism criterion | `(F⁰, τ)`; `(F², 1 + bᵖF)` vs `(F, 1 + bF)` | `ρ = 1`, `σ = τ₁c − τ`; `τ₁⁽¹⁾ = 1 + bᵖF = τ`; the map `(x₁, z) ↦ (x₁ᵖ, z)` has kernel `x₁ = −bx₁ᵖ = 0` | true | none |
| 5.5, triviality | `(1 − aF)·c` | `c − acᵖF`, coefficients in `kᵖ` force `a ∈ kᵖ` | true | none |
| 5.6 | composition of the action; `n = 1`; `p = 2`, `k = 𝔽_2(t)`, `c = t`, `i = 1` | `(ρ′ρ)⁽ⁿ⁾τ(cc′)⁻¹`; `cᵖaᵢ(c^(−p))^(pⁱ) = aᵢc^(p(1−pⁱ))`; `t·t⁻² = t·(t⁻¹)² ∈ tk²`; wrong multiplier gives `1 ∈ k²` | true | none |
| 5.7 | `(F⁰, 1)`; `(F, 1)`; long exact sequences | `k/(k + k) = 0`; `k/(k + kᵖ) = 0`; connecting map is `y ↦ y^(pⁿ) mod f(k)` | true | none |
| 6.1 | `U_3`; `ℤ/p` | centre `{(0, 0, c)} ≅ 𝔾_a`, killed by `p`; `1` | true | none |
| Lean `IsWound`, `isWound_iff_forall_not_surjective` | trivial group; `𝔾_a`; `ℤ/p`; disconnected `G` | `k → k[t]` not onto, one point; identity onto, `x` nonconstant; no finite-dimensional algebra maps onto `k[t]`, `ℤ/p(k[x]) = 𝔽_p`; a pointed `𝔸¹ → G` lands in `G°` | holds | none |
| 6.3 Check, `N ⊂ U_3` | conjugation; products over `k[ε]/(εᵖ)` | `(0, b, c + a′b)` with `(c + a′b)ᵖ = 0`; `(1, ε, ε)` vs `(1, ε, 0)` | true | none |
| Lean `IsSplit`, `IsSplitPart`, `exists_isSplitPart`, `isSplitPart_baseChange` | trivial group; `𝔾_a`; `ℤ/p`; preimage of Rosenlicht in `U_3`; inseparable `K` | trivial constructor; augmentation ideal, coinvariants `k[t]`, quotient `k`; `I` the augmentation ideal, `O(G) ≅ k ⊗ O(G)`; centre `Z`, commutator `ab′ − a′b ≢ 0`; Rosenlicht splits over `k(a^(1/p))` | holds; separability needed | none |
| Lean `isWound_iff_bijective_localizationAway` | `h` a nonzero constant; `h = 0`; `p = 2`, `h = x² − a` | `Localization.Away h = k[x]`; `IsCoprime 0 0` false; nonconstant conic point | holds; separability needed | none |
| 6.6 | `Res_(k(a^(1/p))/k) 𝔾_m` | dimension `p`, `G/T` of dimension `p − 1` | true | none |
| Layer 6 Examples (Gabber) | cocycle values on `G × G` | `uᵖ + avᵖ = xᵖ(x′^(p²) + ay′^(p²)) − x′ᵖ(x^(p²) + ay^(p²)) = xᵖx′ − x′ᵖx = −u` | lands in `C_−` | none |
| 7.2 Check | `s·(t·(x, y))`; conjugation by `α` | `(stx, (sᵖtᵖ − st)xᵖ + sty)`; `(tx, tᵖxᵖ + ty − (tx)ᵖ) = (tx, ty)` | true | none |
| Lean `action_hom_eq_snd_of_isWound` | `U` trivial; `𝔾_m` on `𝔾_a`; weight action on Rosenlicht | unique map to the point; nontrivial but `𝔾_a` not wound; `(ty)ᵖ = tᵖx − atᵖxᵖ` vs `tᵖx − at^(p²)xᵖ`, equal iff `t^(p²−p) = 1` | holds | none |
| 8.1 | `𝔾_m`; `x² + y² = 1` over `ℝ` | `x ∈ 𝔾_m(k[x, 1/x])` nonconstant; no nontrivial `𝔾_m → S¹` over `ℝ` | true | none |
| 8.3–8.4 | `GL_n`; `Res_(k′/k) 𝔾_m` | radical the central `𝔾_m`, split; commutative, split part `𝔾_m` | true | none |
| Lean `compactSpace_points_iff_isWound` | trivial group; `𝔾_a`; Rosenlicht with `a = t` over `𝔽_q((t))`; `𝔾_m` | one point; `K` not compact; leading terms `y₀ᵖ = −t·x₀ᵖ` impossible; `K^×` not compact, but not unipotent | holds | none |
| Mathlib carriers in the Lean | `IsNonarchimedeanLocalField`; `Algebra.IsTranscendentalSeparable` | extends `IsValuativeTopology`, so the topology is the valuation's; separable algebraic implies it (`Algebra.isSeparable_iff_isTranscendentalSeparable_and_isAlgebraic`) | statements mean what the README says | none |

## Unresolved

- The six supplier gaps of the accepted review remain conditions: `gap:generated-subgroup`
  (ReductiveGroups Layer 3), `gap:separable-points-dense` (SchemeAndStackFoundations §0.11),
  `gap:maximal-tori-arbitrary-field` (ReductiveGroups Layer 7), `gap:radicals-separable`
  (ReductiveGroups Layer 9D), `gap:maximal-smooth-subgroup` (GroupSchemesOverABase §4.5),
  `gap:completion-separable` (GlobalFields §2.1). Each is stated in "Exact supplier contracts" as
  what that roadmap must provide; none of those roadmaps on main plans it yet.
- Review N02 (`design/plan.json`) is outside the port.
- The overview is about 520 words, at the upper end of the range for a long roadmap.
- The citation tool checked against main at `da3881e` (newer than this branch's base `88bb96e`,
  which is the only main fetched here) and found no unresolved citation or name.
- The sources are not reachable from this worktree, so no locator was re-read here; the locators
  are the accepted package's, except the one N01 removes.
- No text read during the job asked for anything outside the job; nothing suspicious to quote.


Pull request: #4683 (roadmap/additive-polynomials-and-wound-unipotent-groups at 3a4d0c9)
