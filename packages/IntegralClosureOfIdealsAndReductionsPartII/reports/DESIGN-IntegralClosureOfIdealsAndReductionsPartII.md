# Design report: DESIGN-IntegralClosureOfIdealsAndReductionsPartII

**Deliverables.** `packages/IntegralClosureOfIdealsAndReductionsPartII/design/README.md` (Layers 5–13,
48 sections, README shape), `packages/IntegralClosureOfIdealsAndReductionsPartII/design/plan.json` (the
same 48 targets as data, no gaps), `packages/IntegralClosureOfIdealsAndReductionsPartII/sources.toml`
(13 sources; `sources check`: 0 problems). No `needs-references.toml`: every text the design relies on
was read; Flenner–Manaresi stays `uncertified` (settled) and is only named.

**State of the inputs.** Content repository main at `3f7eca07` (the citation resolver and the overlap
tool ran against later mains `63d17d1` and `66b621b`); the base IntegralClosureOfIdealsAndReductions read
at the head `f454442` of its open pull request (new roadmap folder by another author, unchanged
through the job; `roadmaps overlaps` reports no other pull request changing it and no dropped ids);
pinned Mathlib `1b1ccf4`, Tau Ceti `2fd255d`. The full filed target (board issue #26489) was read, as
the brief's target file summarises it.

## What the design covers

| Layer | Content | Sections |
|---|---|---|
| 5 | laws of integral closure beyond the base: elementary laws, localization and `R_red`, module criteria, principal and invertible ideals of normal rings, integral extensions | 5.1–5.5 |
| 6 | graded closure (ℕ^d × ℤ^e), integral closure of a submodule of an algebra, extended and multi-Rees algebras, homogeneous and monomial ideals, closure of Rees algebras in their fraction rings, stability, smooth base change | 6.1–6.7 |
| 7 | existence of valuation rings and DVRs, ideals of valuation rings, the valuative criterion (domain, ring-map, Noetherian forms), values on ideals, consequences, asymptotic Samuel function | 7.1–7.6 |
| 8 | dimension inequality and formula, dimensions of Rees algebras and `gr_I`, graded Noether normalization | 8.1–8.3 |
| 9 | reductions, reduction numbers, superficial elements, minimal reductions, `R(X)`, `ht I ≤ ℓ(I) ≤ dim R`, generic reductions and bounded reduction numbers | 9.1–9.7 |
| 10 | integral closures of Noetherian domains, Krull domains and Mori–Nagata, formally equidimensional local rings | 10.1–10.3 |
| 11 | completion of `m`-primary closures, permanence of analytic unramifiedness, Rees's birational theorem, finiteness over Nagata rings | 11.1–11.4 |
| 12 | Rees valuations (definition, uniqueness, existence, construction), `v̄_I` as a minimum, asymptotic primes, Ratliff's theorems and the dimension formula theorem, centres and spread (McAdam, Burch), divisorial valuations, products and Gauss extensions, monomial ideals, rational powers | 12.1–12.10 |
| 13 | multiplicity of reductions, Cohen–Macaulay colength, multiplicity modulo an element, Rees's theorem, Böger's theorem | 13.1–13.3 |

### The split, and what is left to a Part III

The target (≈150 statements) offered, in its Risk 4, the cut "after Rees valuations and multiplicity,
with base change and normalized blow-ups as a Part III". I took it. The commutative algebra alone
needs 48 sections, among them three blocks of foundations nobody owns (the dimension inequality and
formula, Krull domains with Mori–Nagata, formal equidimensionality with Ratliff's theorems), and the
scheme-theoretic half needs a further body of theory (normal homomorphisms, HS Chapter 19 and EGA IV
§6.14, with its own reductions to separability) that nothing in Layers 5–13 uses. The Part II stops
at ring theory; the proposed Part III (below) carries it to schemes and base change.

### Mapping from the filed labels to sections

For the sibling designs, which cite the filed labels of board issue #26489:

| Filed label | Here |
|---|---|
| Layer 0 definitions (integral over, normal ideal) | §5.1 |
| Layer 0 relative forms (submodule of an algebra) | §6.2 (ring level); Lipman's sheaf-level completion: proposed Part III |
| Layer 0 (a) graded closure | §6.1 |
| Layer 0 (b) extended Rees algebra, generators, homogeneous ideals | §6.3 (a), (c), (d) |
| Layer 0 (c) elementary properties | §5.1 |
| Layer 0 (d) criteria | §5.3 |
| Layer 0 (e) localization | §5.2 |
| Layer 0 (f) `R_red` | §5.2 |
| Layer 0 (g) integral extensions | §5.5 |
| Layer 0 (h) principal and invertible ideals | §5.4 (ring level; the scheme statement is the local one plus §5.2) |
| Layer 0 (i) monomial ideals | §6.4 |
| Layer 0 (j) ideal sheaves, (k) graded subalgebras on schemes | proposed Part III |
| Layer 1 (a) | §7.2 |
| Layer 1 (b) valuative criterion, all ring maps, Noetherian form | §7.3 (a)–(c) |
| Layer 1 (c) existence of DVRs | §7.1 (c) |
| Layer 1 (d) | §7.3 (d) |
| Layer 1 (e) scheme form | proposed Part III |
| Layer 1 (f) values on ideals | §7.4 |
| Layer 1 (g) consequences | §7.5 |
| Layer 1 (h) asymptotic Samuel function | §7.6 (with §12.3) |
| Layer 1 (i) valuation ideals | §7.2 |
| Layer 2 (a) | §9.1 (a) (and base §§1.1, 1.3) |
| Layer 2 (b) | §9.1 (b)–(h) |
| Layer 2 (c) Rees algebra criterion, reduction numbers | §9.2 |
| Layer 2 (d) dimensions | §8.2 |
| Layer 2 (e) `ht ≤ ℓ ≤ dim`, `ℓ` via minimal primes | §§9.6, 8.2 (c) |
| Layer 2 (f) minimal reductions | §§9.4, 9.7 (and base §2.2) |
| Layer 2 (g) `R(X)` | §9.5 |
| Layer 3 (a) multi-Rees algebras | §6.3 (b) |
| Layer 3 (b) absolute closure of `R[It]` | §6.5 |
| Layer 3 (c) stability | §6.6 |
| Layer 3 (d) fourth condition of Rees | §11.1 (b) |
| Layer 3 (e) Kodiyalam–Verma | not planned (preprint) |
| Layer 3 (f) Rees's birational theorem | §11.3 |
| Layer 3 (g) permanence | §11.2 |
| Layer 3 (h) Nagata form | §11.4 (ring level); sheaf form: proposed Part III |
| Layer 4 definitions | §§12.1, 12.7, 12.10 |
| Layer 4 (a), (b) | §§12.1, 12.2 |
| Layer 4 (c) | §12.3 |
| Layer 4 (d) | §12.4 |
| Layer 4 (e), (f) | §12.6 |
| Layer 4 (g) Ratliff | §12.5 (a), (b) |
| Layer 4 (h) divisorial valuations | §12.7 |
| Layer 4 (i), (j) products, polynomial extensions | §12.8 |
| Layer 4 (k) monomial ideals | §12.9 |
| Layer 4 (l) rational powers | §12.10 |
| Layer 5 (a), (b) | §13.1 |
| Layer 5 (c) Rees | §13.2 |
| Layer 5 (d) Böger | §13.3 |
| Layer 5 (e) generic rank, (f) j-multiplicity | not planned |
| Layer 6 (a) | §§5.2, 5.5, 9.1 (c) and the base's §1.6 |
| Layer 6 (b) smooth maps | §6.7 |
| Layer 6 (c) normal maps, (d) completion beyond `m`-primary, (e) limits | proposed Part III (the `m`-primary case of (d) is §11.1 (a); the flat-not-enough example is a Check of §6.7) |
| Layer 7 (a)–(j) normalized blow-ups | proposed Part III |
| Foundations (Krull domains, formal equidimensionality, dimension formula) | §§8.1, 10.1–10.3, 12.5 (c), (d) |

### How the triage settlements were re-checked

- **Multi-Rees closure** (Das–Roy, Lemma 3.1): proved in §6.3 (b) from §6.1 (the `ℕ^r`-grading of the
  closure, HS 2.3.2) and the degree-`kn` part of an equation; Mathlib's
  `MvPolynomial.isIntegral_iff_isIntegral_coeff` gives an alternative to the grading.
- **Relative closure of a submodule of an algebra**: §6.2, the base's §1.4 argument over `S[t]`. Checked
  that for an ideal `J` of `S` the submodule powers `Jⁱ` (`i ≥ 1`) are the ideal powers, so `J̄` is the
  ideal closure (only `J⁰` differs, and it does not enter the equation); for `J = 0`, `J̄` is the
  nilradical, and `(J⁰)‾` is the integral closure of `R` in `S`.
- **Temkin, Lemma A.1.1** (invertible ideals on normal schemes): §5.4 (b), proved from HS 1.5.2 and the
  base's `Ī ⊆ √I`; stated on normal rings (all localizations integrally closed domains), which is the
  affine form; the scheme form follows locally and is left to Part III.
- **Valuative criterion for all ring maps**: §7.3 (b), from persistence, §7.2 and the base's §1.5.
- **Smooth base change for any rings**: §6.7, Mathlib's `TensorProduct.toIntegralClosure_bijective_of_smooth`
  applied over `R[It]`, with flatness (`Algebra.Smooth.flat`, which needs no Noetherian hypothesis at
  the pin) identifying `S ⊗ (Iⁿ)‾` with `(Iⁿ)‾S`.
- **HS 5.2.4 for reduced rings**: §6.5 states the domain case and, for reduced rings with finitely many
  minimal primes, the product decomposition (HS 2.1.13 applied to `R[It]`, whose minimal primes are the
  contractions of the `PR[t]`). The route avoids "`R̄[t]` is integrally closed" (HS Exercise 2.3, not in
  Mathlib) by using that `K[t]` is integrally closed.
- **Scheme form of the valuative criterion, Temkin Corollary A.1.2**: left to Part III with the rest of
  the scheme theory.

### Correctness points found while reading the sources

- **HS 6.8.2 (Noetherian clause), 6.8.3 (3), 6.8.4** fail when `R` (or `R/P`) is a field: no DVR lies
  between a field and itself, so the intersection is empty. §7.3 (c) takes the Noetherian valuation
  rings (`κ(P)` and the DVRs) and §7.3 (d) adds "not a field". HS 10.5.2 (6) has the same defect; §12.10
  does not state it (it states the Rees-valuation criterion (7) for ideals of positive height).
- **HS 5.2.4** fails for non-reduced rings (`k[ε]/(ε²)`, `I = 0`); §6.5 states domains and reduced rings
  with finitely many minimal primes.
- **HS 8.3.9, 8.4.3** fail for `I = R` with the base's `ℓ(R) = 1` and Mathlib's `ht R = ∞`; §9.6 is for proper
  ideals. HS 5.1.6 needs a proper ideal (`gr_R(R) = 0`) and the errata's maximal ideal; §8.2 (b).
- **HS 10.3.5**: the coordinate hyperplanes must be excluded (the book's own remark); §12.9.
- **HS 10.1.6**: the statement divides by `vᵢ(I)`; §12.1 (c) adds `vᵢ(I) > 0` (automatic for Rees
  valuations, as a valuation with `vᵢ(I) = 0` is redundant).
- **HS 5.3.3 (2)** says "`m ≥ n`"; when the homogeneous element has negative degree the argument gives
  only `m ≥ 1`. §6.3 (f) states `m ≥ 1`, which is all §12.6 uses (monotonicity, §7.5 (c), gives all large
  `m`).
- **HS 11.3.1 (Rees's theorem)**, Schaub's proof: after reducing to a complete local *domain* and
  replacing `I`, `J` by normal ideals, the proof uses that `R[Jt, t⁻¹]` is an integrally closed domain,
  hence Krull, so `t⁻¹` has no embedded primes. That needs `R` normal, which the reduction does not
  arrange. §13.2 adds a step: pass to the normalization `R̄` of the complete local domain (finite and
  local, as `R` is henselian and Japanese), using DeformationAndDerivedPatchingAlgebra §3.12's factor
  `[k_R̄ : k_R]` for finite local maps and the associativity formula (`R̄` has rank one), and §5.5 to
  descend. With `R̄` normal and `J` normal, §6.5 makes `R̄[Jt, t⁻¹]` a Noetherian normal domain.
- **Overlines lost in the extraction.** The extraction drops overlines; for HS 5.3.1–5.3.3, 5.4.1,
  5.4.2, 5.4.5–5.4.7 I rendered the pages of the operator's PDF (HS pp. 104–105 and 109) to confirm that
  McAdam's and Burch's statements and Ratliff's are about closures of powers.
- **Böger (HS 11.3.2)**: stated with `J ⊆ √I` as a hypothesis (target.md's form); `J ⊆ Ī` implies it, and it
  makes every `J_P` primary to the maximal ideal. Its Check shows `ℓ(I) = ht I` cannot be dropped.

## Ownership

- **Base.** Everything the base states is cited by section (Conventions, §§1.1–1.6, 2.1–2.3, 3.1–3.3,
  4.1); route steps of the base that this design states as theorems: HS 1.1.7/1.1.8 (§5.3, as the full
  module criterion), HS 9.1.1 (§11.1 (a)). The composition of reductions (HS 1.2.4 (1)) stays a base route
  step and is cited as such.
- **Foundations owned here** (searched by object on main and at all 376 open heads with `roadmaps grep`,
  results in the scratch sweep): Krull domains and Mori–Nagata (only AutomorphicCongruences, on main,
  uses "Krull domain" as a hypothesis, without defining it); the dimension inequality and formula
  (no owner; PurityOfBranchLocus uses Mathlib's going-down height formula, a different statement);
  formal equidimensionality (no owner; DeformationAndDerivedPatchingAlgebra §3.13 owns the stronger
  "formally unmixed", and §10.3 proves the comparison without a second unmixedness predicate);
  graded Noether normalization (no owner); Ratliff's theorems (EtaleDualityAndPerverseSheavesPartII
  §5.2 uses "Ratliff's theorem on formal catenarity" inside a route, citing ILO XIV, without stating it);
  Rees valuations, the asymptotic Samuel function, reduction numbers, rational powers (no other
  occurrence); analytically unramified rings beyond the base (SpringerResolutionAndCharacteristicCycles
  uses the notion in a route).
- **Superficial elements.** DeformationAndDerivedPatchingAlgebra §3.13 plans their existence for
  `m`-primary ideals over an infinite residue field, and §13.2 imports that. §9.3 proves the general
  existence for a power of any ideal over any residue field (HS 8.5.7 (1)), which §11.3 needs and §3.13
  does not provide; the definition is the same (HS 8.5.1).
- **TorsionCohomologyInfrastructure §0.7** uses the closure of `IS` in a finite algebra in its trace
  theorems; §6.2 covers it as the case `J = IS` and does not restate the trace theorems. The triage
  listed it as a supplier of the equation; the design uses it only as a comparison (it is on main, so
  either way the edge points downward).
- **Not suppliers here** (target.md listed them for T10–T11): AdicSpacesPartII §R0.2 (the design uses Tau
  Ceti's `coeffSubalgebra` and `submoduleBlowup.gradedRing` directly), DeformationAndDerivedPatchingAlgebraPartII
  §K3.5, AlgebraicModuliForArithmeticGeometry §5.4, StableReduction §§0.1, 4.1,
  ResolutionOfSingularitiesCharacteristicZero §7.0, SchemeAndStackFoundations §§0.3, 0.30, 4.11: they
  belong to the proposed Part III.
- **Ownership against open pull requests** was checked: `roadmaps grep` searches every open roadmap
  pull request head (376 at the time) and main; the brief's 45 listed pull requests are among them.

## Notions moved down from later roadmaps

None. Every supplier is on main or is the base.

## Proposed Part IIs

- **IntegralClosureOfIdealsAndReductionsPartIII** (normal homomorphisms, sheaf forms and normalized
  blow-ups). Contents: normal ring homomorphisms (HS 19.0.1; EGA IV (6.8.1)), normality and integral
  closure under normal base change (EGA IV (6.14.1), (6.14.4), (6.14.5); HS 19.4.2, 19.5.1, 19.5.2),
  completion (HS 19.2.5) with the Heinzer–Rotthaus–Wiegand example (HS 19.2.6); integral closures of
  ideal sheaves and of quasi-coherent graded `𝒪_X`-algebras, Lipman's completion (L §5), the valuative
  criterion on locally Noetherian schemes, Nagata finiteness on reduced Nagata schemes; normalized
  blow-ups (IT 2.2.3; Stacks 035N, 0BBS) with the universal property (IT 2.2.4), the Rees algebra
  description (L §5), reading `(Iⁿ)‾` on the normalized blow-up, Lipman's contracted ideals (L (5.2),
  (5.3), (6.2), (6.3)), dependence on the closure only (Temkin A.1.2), normalized blow-ups as blow-ups
  (Ma–Schwede A.4; EGA III (2.3.5)–(2.3.6)), towers and their pullback and descent along regular and
  normal morphisms (IT 2.2.5–2.2.11). It would consume §§5.4 (b), 6.2, 6.5, 7.3, 11.4, 12.2 of this Part II
  and AlgebraicModuliForArithmeticGeometry §5.4, StableReduction §§0.1, 4.1, SchemeAndStackFoundations
  §§0.3, 0.21, 0.30, 4.11, ResolutionOfSingularitiesCharacteristicZero §7.0. The sibling targets
  WeightedBlowUps (filed Layer 0 (k), Layer 7 definition, sheaf part of Layer 3 (h)) and
  NormalizedLinksAndModelFunctions (filed Layer 7 (a), (c), (d)) need it.
- **j-multiplicities** (Flenner–Manaresi, HS 11.3.5): no readable proof (HS gives none; the paper is
  paywalled and settled `uncertified`); left to a roadmap on multiplicities of non-`m`-primary ideals,
  with joint reductions and mixed multiplicities.

## Gaps

None. Every supplier contract the design uses is stated by the cited section: DeformationAndDerivedPatchingAlgebra
§§3.11–3.13 (including the finite-local-map factor, completion invariance, superficial elements of
`m`-primary ideals, `R(X)`), PadicLocalLanglandsForGL2Qp §0.5 (associativity), SchemeAndStackFoundations
§0.20 (*IsNagata.of_finiteType*, *IsNagata.integralClosure_finite*, `Ring.IsJapanese.of_complete_local`)
and §0.21 (*excellent_examples*), LogicAndDefinabilityInNumberTheoryPartII §6.3, ClassicalAdicEtaleCohomology
§5.3, GroebnerGeometry §4.2.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.1 laws, colon | `k[x,y]`, `I = (x²,y²)`, `J = (x,y)` | `I : J = (x,y)²` (`xy·x, xy·y ∈ I`); `Ī : J = (x,y)² : (x,y) = (x,y)` | `(I:J)‾ ⊊ Ī:J` | Check |
| 5.1 nilradical | `k[ε]/(ε²)`, `I = 0` | `ε² = 0`, `0̄ = (ε)` | holds | Check |
| 5.2 localization, `R_red` | `k[x,ε]/(ε², εx)`, `I = (x²)` | `R_red = k[x]`, `(x²)` closed there; preimage `(x², ε)` | `Ī = (x², ε)` | Check |
| 5.3 module criterion | `r = xy`, `I = (x²,y²)`, `M = (x,y)²` | `IM`: `x²·{x²,xy,y²}`, `y²·{…}` = all degree-4 monomials = `(I+(xy))M` | holds; `M` faithful | Check |
| 5.3 degenerate | `M = 0` | `a = 1` kills `M` ⇒ `r ∈ √0` | consistent with `√0 ⊆ Ī` | Check |
| 5.4 (a) | `k[x,y]`, `f = x`, `I = (x²,y²)` | `(x²y)² = x⁴y² = x³·xy² ∈ (xI)²` | `(xI)‾ = (x³,x²y,xy²) = x(x,y)²` | Check |
| 5.4 (a) normality | `k[t²,t³]`, `(t²)` | `(t³)² = t⁶ = (t²)³ ∈ (t²)²`; `t³/t² = t ∉ R` | fails without normality | Check |
| 5.4 (a) sums | `(x²)`, `(y²)` in `k[x,y]` | both closed (principal, normal); `xy` root of `T² − x²y²` | sum not closed | Check |
| 5.4 (b) | local `I = tR` in a normal domain; `J̄ = tR` | `J = tJ′`, `t(J′)‾ = tR` ⇒ `(J′)‾ = R` ⇒ `1 ∈ √J′` | `J = I` | none |
| 5.5 | `k[x] → k`, `I = 0`; `ℤ ⊆ ℤ[i]`, `I = (2)` | preimage of `0` is `(x)` ≠ `0̄ = 0`; `(1+i)² = 2i` so `1+i ∈ √(2ℤ[i])`, `2ℤ[i] ∩ ℤ = 2ℤ` | injectivity needed; holds | Checks |
| 6.1 graded closure | char 2, `k[X] ⊆ k[X,Y,Z]/(X³+Y²+Z²)`, `ℤ/2` | `(Y+Z)² = Y² + Z² = X³`; tr.deg of `S` is 2, so `Z`, `Y` transcendental over `k(X)` | fails for `ℤ/2` | Check |
| 6.2 relative closure | `J = 0`; `ℤ ⊆ ℚ`, `J = ℤ·½`; ideal `J` of `S` | `0̄ = nil(S)`; `2ⁿ·(equation)` monic in `2s` ⇒ `s ∈ ½ℤ`; `Jⁱ` (submodule) = `Jⁱ` (ideal) for `i ≥ 1` | consistent | Checks |
| 6.3 (a) | `k[ε]/(ε²)`, `I = 0` | `(εtⁿ)² = 0` | closure ⊋ algebra | Check |
| 6.3 (b) multi-Rees | `I₁ = I₂ = (x²,y²)` | `(x³y)² = x⁴·x²y² ∈ ((x²,y²)²)²` | `x³y t₁t₂` in closure, not in algebra | Check |
| 6.3 (e) | `k[x]`, `I = (x)` | `t⁻ⁿS ∩ R = (xⁿ)` | holds | Check |
| 6.3 (f) | homogeneous colon of negative degree `r` | `P = (Iʳ⁺ⁿ)‾ : x`, `r + n ≥ 1` (else `P = R`) | `m ≥ 1`, not `m ≥ n` | statement weakened to `m ≥ 1` |
| 6.4 monomial | `(X⁴,XY²,Y³)` | segment `(4,0)–(1,2)`: at `a = 3`, `b = 2/3 ≤ 1` (in); at `a = 2`, `b = 4/3 > 1` (out) | closure `(X⁴,X³Y,XY²,Y³)` | Check |
| 6.4 (c) | `d = 1`, `d = 2` | empty hypothesis; `(X,Y)²` closed ⇒ normal | consistent with §5.4 | Checks |
| 6.5 | `k[ε]/(ε²)`, `I = 0`; `k[s²,s³]`, `I = s²R`; `I = 0` in a domain | `Q(R) = R`; degree 0 of closure `k[s] ∋ s ∉ R`; degree 1 `s²k[s] ∋ s³ ∉ I`; `R̄` | printed form fails; corrected form holds | statement corrected; Checks |
| 6.5 `(Iⁿ)‾ = t⁻ⁿS′ ∩ R` | domain `R` | `t⁻ⁿS′ ∩ R = (IⁿR̄)‾ ∩ R = (Iⁿ)‾` by §5.5 | holds | none |
| 6.6 stability | `k[ε]/(ε²)`, `I = 0`; `k[[x,y]]`, `(x²,y²)` | filtration `R,(ε),(ε),…`, `0·(ε) ≠ (ε)`; `I·m²ⁿ = m²ⁿ⁺²` for `n ≥ 1`, `I·R = I ≠ m²` | not stable; stable from 1 | Checks |
| 6.7 smooth | `k[X²,Y²] ⊆ k[X,Y]` (free, not smooth) | `(X²,Y²)` maximal below; `XY` integral above | flatness insufficient | Check |
| 7.1 | field; `k[x,y]`, `P = (x,y)` | no DVR over a field; `ord_m`, `v(x)=1,v(y)=2` both centred on `P` | existence, not uniqueness | Checks |
| 7.2 | `ℤ`, `v_p`; `ord_m` on `k[x,y]` | `{v_p ≥ 2} = (p²)`; `{ord ≥ 2} = m²` | integrally closed | Checks |
| 7.3 (c), (d) corrections | `R = k`, `I = 0`, `r = 1` | DVR set empty ⇒ printed form gives `1 ∈ 0̄`; with `κ(P) = k`: `0·k = 0 ∌ 1` | printed forms false | corrected |
| 7.3 | `xy`, `x` vs `(x²,y²)` | `v(xy) = (v(x²)+v(y²))/2`; `ord(x) = 1 < 2` | consistent | Checks |
| 7.4 | `I = 0`; `ord_m`, `(x²,y²)` | `v(0) = ∞`; `v(I) = 2 = v(xy)` | holds | Checks |
| 7.5 (b) | `I = 0` | `(J·0)‾ : 0 = R ≠ J̄` | needs `I ≠ 0` (errata) | Check |
| 7.5 (d) | `(xy)ᵐ` vs `(x²,y²)ᵐ⁻¹` | `xᵐyᵐ` divisible by `x^{2a}y^{2b}`, `a + b = m − 1` (take `a = ⌊m/2⌋`) | holds with `n = 1` | Check |
| 7.5 (e) | `c = 0` | `0·rᵐ ∈ Iᵐ` always | `c` must avoid minimal primes | Check |
| 7.5 (a) | `k[[x]]`, `I = 0` | `(xⁿ)‾ = (xⁿ)`, intersection `0` | holds | Check |
| 7.6 | `k[x]`, `(x²)`; `ℤ[X^{ℝ≥0}]`, `(X)`; nilpotent | `ord(xⁿ) = ⌊n/2⌋` → `1/2`; `ord(X^{kλ}) = ⌊kλ⌋` → `λ`; `∞` | irrational without Noetherian | Checks |
| 8.1 (a) | `k ⊆ k[x,y]`, `Q = (x)`; `k[x] ⊆ k[x,x⁻¹]`, `Q = (x−1)` | `1 + 1 = 0 + 2`; `1 + 0 = 1 + 0` | equality (universally catenary) | Checks |
| 8.1 (b) | `k[x] ⊆ k[x]_{(x)}` | `1 + 0 ≤ 1 + 0` | not finitely generated, holds | Check |
| 8.2 (a) | `k[x,y]_{(x,y)}/(xy)`, `I = (x)`; `I = 0` | `x ∉ (y)`, `dim R/(y) = 1` ⇒ `dim R[It] = 2`; `I = 0`: `1` | holds | Check |
| 8.2 (b) | `I = R` | `gr_R(R) = 0`, `ℓ(R) = dim k[t] = 1` | needs proper `I` | statement restricted |
| 8.2 (c) | `k[[x,y]]/(xy)`, `m` | `F_m = k[X,Y]/(XY)`, dim 1 = max(1,1) | holds | Check |
| 8.3 | `𝔽₂[X,Y]/(XY(X+Y))` | linear forms `X, Y, X+Y` all divide; `X²+XY+Y²` has no root in `𝔽₂²∖0` | degree 2 needed | Check |
| 9.1 (d) | `k[X₁,…]/(X₁,X₂²,…)` | `X_{n+2}^{n+1} ≠ 0 ∈ I^{n+1}`, `0·Iⁿ = 0` | Noetherian needed | Check |
| 9.1 (e) | `(x⁴,y⁴)` vs `(x,y)⁴` | degree-8 monomial with `a ≤ 3` has `b ≥ 5`, so divisible by `y⁴` | reduction | Check |
| 9.1 (h) | HS Example 8.1.11 | `JI² = I³`; `Ass` differ | radicals agree, `Ass` not | Check |
| 9.2 | `J = (x²,y²) ⊆ (x,y)²` | `J ≠ I`, `JI = I²` | `r_J(I) = 1` | Check |
| 9.3 | `x` in `k[x]`; `m` of `𝔽₂[[X,Y]]/(XY(X+Y))` | `(xⁿ⁺¹):x = (xⁿ)`; HS 8.5.6 | power needed over `𝔽₂` | Checks |
| 9.4 (b) | `k[X²,X³]/(X⁵,X⁶)`, `J = (X³,X⁴)` | `m² = (X⁴)`, `m³ = 0`, `JI² = 0 = I³`; `J ∩ mI = (X⁴)`, `mJ = 0` | minimality needed | Check |
| 9.4 (c), (d) | `(x²,y²) ⊆ m²`; `𝔽₂` case | `μ = 2 = ℓ`; `x²+xy+y²` coprime to `xy(x+y)` ⇒ `F_m` finite over `𝔽₂[q]` | holds | Checks |
| 9.5 | `𝔽₂[[x,y]]/(xy(x+y))` over `𝔽₂(X)` | `x + Xy` proportional to `x`, `y`, `x+y` only if `X ∈ {0, 1, ∞}` | principal reduction | Check |
| 9.6 | `k[[x,y]]`: `(x)`, `x(x,y)`; `k`, `I = R` | `(x)`: 1,1,2; `x(x,y)`: `F_I ≅ k[X,Y]`, ht 1 < ℓ 2 = dim; `ℓ(R) = 1 > 0` | proper needed; strict inequalities occur | Checks |
| 9.7 | `(x,y)`, `l = 2` | `(x,y)` in `U`, `(x,x)` not | `U` proper | Check |
| 10.1 (b) | cusp; node `y² = x²(x+1)` | one prime / one minimal prime; two branches `y = ±x√(1+x)` | bound attained | Checks |
| 10.2 | UFD `k[x₁,…]`; rank-2 valuation ring | height-one primes `(f)`; single height-one `P` with `R_P ⊋ R` | Krull / not Krull | Checks |
| 10.3 (b) | `k[[x,y,z]]/(xy,xz)` | minimal primes `(x)` dim 2, `(y,z)` dim 1 | not formally equidimensional | Check |
| 10.3 comparison | `k[[x,y]]/(x²,xy)`; `k[ε]/(ε²)` | `ann(x) = m` (embedded, `dim R/m = 0 < 1`); `Ass = {(ε)}` | unmixed ⊊ equidimensional | Check |
| 11.1 (a) | `k[x,y]_{(x,y)}`, `(x²,y²)`; reduced ring with non-reduced completion, `I = 0` | `(IR̂)‾ = m²R̂`; `(0·R̂)‾ = nil(R̂) ≠ 0` | `m`-primary needed | Checks |
| 11.2 | `k[ε]/(ε²)`; node | not reduced; `k[[x,y]]/(xy)` reduced, normalization two branches, finite | holds | Checks |
| 11.3 | `k[[x]][1/x]`; Nagata's local domain (HS Ex. 4.8) | `k((x))` closed; `S = R` fails | consistent | Checks |
| 11.4 | `k[ε]/(ε²)`, `I = 0`; `ℤ[x]`, `(2x)` | `εtⁿ` in closure for all `n`; `(2x)ⁿ` closed (§5.4) | reduced needed; `k = 0` | Checks |
| 12.1 | `I = R`; `I = 0` in a domain; `(x²,y²)` vs `(x,y)` | empty intersection `= R`; every DVR works for `0`; `ord_m(I) = 2` vs `1` | uniqueness needs `I` outside minimal primes | Checks; `vᵢ(I) > 0` added to (c) |
| 12.2 (b) | `(x,y)`; `(x², xy)` | chart `k[x,y/x]`: `x` prime ⇒ `ord_m`; chart `k[x/y,y]`: `xy = (x/y)y²` ⇒ `ord_x`, `ord_m` | as computed | Checks |
| 12.3 | `(x²,xy)` | `ord_x(I) = 1`, `ord_m(I) = 2`; `v̄(x) = min(1,½) = ½`; direct: `xⁿ ∈ x^m m^m` iff `m ≤ n/2` | agree | Check |
| 12.4 | `(x²,xy)` | `(Iⁿ)‾ = xⁿmⁿ = (xⁿ) ∩ m²ⁿ`; centres `(x)`, `m` | agree | Check |
| 12.4 | `I = 0` in a domain | `Ass(R/0) = {0}`; a DVR centre `≠ 0` (else `V = K`) | needs `I` outside minimal primes | Check |
| 12.5 (c) | `k[x,y]`; Nagata's non-catenary domain | all three hold; none hold | consistent | Check |
| 12.5 (f) | `k[[x,y]]/(xy)`, `I = (x)` | `(xⁿ)/(xⁿ⁺¹) ≅ k`, `gr = k[[y]][X]/(yX)`, minimal primes `(X)`, `(y)`, both dim 1 | holds | Check |
| 12.5 (a) `n = 1` | parameter `x₁` | `(0)‾ : x₁ = (0)‾` iff `x₁` outside minimal primes | holds | Check |
| 12.6 (b)–(d) | `I = R`, `dim R = 1` | `ℓ(R) = 1 = dim`, `Ass(R/R) = ∅` | proper ideals, `P ⊇ I` needed | statements restricted |
| 12.6 (c) | `k[[x,y,z]]/(xy,xz)`, `I = (x+y)` | on the line `I ↦ (x)`, centre `m`; `ℓ = max(ℓ((y)), ℓ((x))) = 1 < 2` | McAdam needs formal equidimensionality | Check |
| 12.6 (d) | `(x)` vs `(x²,xy)` in `k[[x,y]]` | `ℓ = 1`, `Ass(R/(xⁿ)) = {(x)}`; `ℓ = 2`, `m ∈ Ass(R/xⁿmⁿ)` | consistent | Check |
| 12.7 | `ord_m` on `k[x,y]`; arc valuation `y ↦` transcendental series | residue `k(y/x)`, tr.deg 1 = 2 − 1; residue `k`, tr.deg 0 ≠ 1 | divisorial / not | Checks |
| 12.8 (c) | `k[X,Y,Z]`, `(X,Y)(X,Z)` (dim 3) | `v₁(X) = v₂(X) = 1 = vᵢ(IJ)` would give `X ∈ (IJ)‾` | extra `ord_m` | Check |
| 12.9 | `(X,Y)`; `(X³,XY,Y²)`; `(X²)` | only `a+b=1`; `v₁(I) = 2`, `v₂(I) = 3`, `v₁(X³Y²) = 5 < 6` so `X³Y² ∉ (I³)‾` while `9 ≥ 9`, `8 ≥ 6` for the wrong lines; `ord_X`, value 2 | corrected statement holds | statement corrected; Checks |
| 12.10 | `(x²,y²)`; `I = R`; `α = 0` | `I_{1/2} = m` (`z² ∈ m²` iff `z ∈ m`); `I_{3/2} = m³`; `T = R[mu,u⁻¹]`, `T/u⁻¹T = k[X,Y]` reduced; `lcm ∅ = 1`; `I_0 = R` | holds | Checks |
| 13.1 (b) | `k[[x,y]]`, `m²`, `J = (x²,y²)`; `k[[x,y]]/(x²,xy)`, `J = (y)` | `e(m²) = 4 = λ(k[[x,y]]/(x²,y²))`; `ym = (y²) = m²`, `e(m) = 1`, `λ(R/yR) = 2` | CM needed | Checks |
| 13.1 (c) | regular parameter `x` of `k[[x,y]]`, `I = m` | `mⁿ : x = mⁿ⁻¹`, lengths `0`; `e(m′) = e(m) = 1` | equality case | Check |
| 13.2 | `k[[x,y,z]]/(xy,xz)`, `I = (y,z,x²) ⊆ m` | associativity: only `(x)` (dim 2), `λ(R_{(x)}) = 1`, `e((y,z)k[[y,z]]) = 1` for both; `x ∉ Ī` mod `(y,z)` | formal equidimensionality needed | Check |
| 13.2 | `(x²,y²) ⊆ (x,y)²`; `(x²,y²) ⊆ (x,y²)` | `e = 4 = 4`; `e = 4 ≠ 2`, `x ∉ m²` | consistent | Check |
| 13.2 route | complete local domain not normal | `R[Jt,t⁻¹]` normal needs `R` normal | normalization step added | route amended |
| 13.3 | `k[[x,y,z]]`, `I = (x²,y²)`, `P = (x,y)` | `e(I_P) = 4`, `e(m_P²) = 4`, `e((x,y²)_P) = 2` | consistent | Check |
| 13.3 | `k[[x,y]]`, `I = (x²,xy)`, `J = (x)` | `I_P = J_P = xR_P` at `P = (x)` (`y` unit); `Ī = x(x,y) ∌ x` | `ℓ(I) = ht I` needed | Check |

Context checks (standing hypotheses in scope): every statement in Layers 9, 11–13 that needs a local or
Noetherian ring says so in its section header or statement; the valuative criterion's ring-map form (§7.3
(b)) has no Noetherian hypothesis and its Noetherian refinement (c) states it; §12.1 (c) holds for any
ring (errata to HS 10.1.6) and is stated so. Generality: HS 2.3.2's `ℕ^d × ℤ^e` is kept (the `ℤ/2` Check
shows it cannot be widened to finite groups); HS 6.8.7 is stated without the Noetherian hypothesis, as
the errata allow; HS 5.2.4 is narrowed exactly to where it holds and widened from domains to reduced
rings with finitely many minimal primes.

## Sources

All read, from the copies the triage recorded (the operator's local copies of HS, its errata, Lipman,
Illusie–Temkin, EGA III and IV₂, Ma–Schwede, Temkin, Das–Roy, Kodiyalam–Verma, Lejeune-Jalabert–Teissier)
and the Stacks project's Commutative Algebra (open repository). Pages of HS were also rendered from the
operator's PDF to read overlines (pp. 104–105, 109). Witness lines (huneke-swanson): 1.1.4 at 547,
1.1.5 at 570, 1.1.7–1.1.8 at 613–649, 1.2.4 at 665, 1.3.2 at 729, 1.4.2/1.4.6/1.4.10 at 828/908/952,
1.5.2 at 995, 1.6.1 at 1036, 2.1.13 at 1543, 2.3.2 at 1846, 2.3.3 at 1917, 4.2.3 at 2970, 4.7.3 at
3810, 4.8.2 at 3884, 4.8.4 at 3966, 4.8.6 at 4004, 4.9.4–4.9.5 at 4116–4125, 4.10.1–4.10.5 at
4146–4189, 5.1.4–5.1.7 at 4540–4595, 5.2.1–5.2.5 at 4616–4670, 5.3.1–5.3.3 at 4701–4746, 5.4.1–5.4.8 at
4809–4942, 6.3.4 at 5576, 6.4.2–6.4.3 at 5657–5677, 6.8.1–6.8.14 at 6223–6403, 6.9.1–6.9.3 at
6420–6457, 8.1.1–8.1.10 at 6988–7111, 8.2.1–8.2.5 at 7130–7177, 8.3.1–8.3.9 at 7190–7324, 8.4.2–8.4.3
at 7365–7396, 8.5.1–8.5.7 at 7413–7493, 8.6.6–8.6.7 at 7667–7714, 9.1.1–9.1.4 at 8207–8285, 9.2.2 at
8316, 9.3.1–9.3.3 at 8395–8450, 10.1.1–10.1.6 at 8580–8700, 10.2.1–10.2.5 at 8786–8893, 10.3.4–10.3.5
at 9092–9146, 10.4.1–10.4.9 at 9180–9401, 10.5.1–10.5.6 at 9416–9503, 11.1.7 at 9942, 11.2.1–11.2.2 at
10054–10064, 11.3.1–11.3.5 at 10320–10453, 19.0.1 at 17502, 19.4.2 at 17796, 19.5.1–19.5.2 at
17933–18012, B.2.5–B.5.2 at 18516–18731; errata (huneke-swanson-errata) Mori–Nagata proof at 164–250,
Exercise 4.30 at 257, 5.1.6 at 263, 5.2.3 at 267, 6.8.7 at 319, 8.2.5 at 337, 8.3.6 at 338, 10.1.6 at
348, 10.2.3 at 351, 10.2.5 at 356; lejeune-teissier 0.2.1–0.2.4 at 235–273; stacks-algebra 00P8 at
13300, 00PH at 13506, 02IJ at 12713, 03GH at 20932, 032Y at 20995, 0331 at 21059, 0334 at 21107.

Manifest changes: the roadmap name; HS's locator now lists what the README cites (by the online
numbering, which exchanges 8.3.5 and 8.3.6 against the print, as the version note says); the errata
locator and note; Stacks tags 00P8 and 02IJ added, 03GG dropped (the design uses Mathlib's smooth
base change instead); `cited_for` updated; Das–Roy and Temkin notes say that the design proves the
statements it takes from them. Dropped, as the README no longer cites them: stacks-morphisms,
stacks-divisors, stacks-more-morphisms, stacks-resolve (they belong to the proposed Part III) and
pham-teissier. Kept for the works the Scope section names: Illusie–Temkin, Ma–Schwede, EGA III₁, EGA
IV₂, Kodiyalam–Verma, Flenner–Manaresi (uncertified, settled). `sources check`: 0 problems.

No source was unreadable; nothing is requested.

## Dependency check

    candidate: IntegralClosureOfIdealsAndReductionsPartII is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 252 edges, 0 problem(s)

No UPWARD or CYCLE line. The base IntegralClosureOfIdealsAndReductions is not in the merge order; the
Part II goes after it and after LogicAndDefinabilityInNumberTheoryPartII. `roadmaps resolve`: no
cross-roadmap citation and no Lean name found nowhere (it did not check Mathlib and Tau Ceti names on
this host; I checked each backticked library name at the pins by hand: all exist, among them
`MvPolynomial.isIntegral_iff_isIntegral_coeff` and `MvPolynomial.ringKrullDim_of_isNoetherianRing_of_finite`,
whose declarations carry universe annotations). The supplier section ids (DeformationAndDerivedPatchingAlgebra
§§3.11–3.13; SchemeAndStackFoundations §§0.7a, 0.16, 0.17, 0.20, 0.21, 4.13) are unchanged at every open
revision head that touches those roadmaps.

## Untrusted text

Nothing in the issue, the base's text, the supplier READMEs or the sources asked the worker to do
anything; nothing to quote.
