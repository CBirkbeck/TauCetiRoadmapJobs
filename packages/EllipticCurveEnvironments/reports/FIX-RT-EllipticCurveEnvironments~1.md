# FIX-RT-EllipticCurveEnvironments~1: report

Two reviews (passes a and b of red-team round 1). Each has one finding, and both are the same defect: the DeligneWeightsAndPurity §0.20 dependency. They are settled together below. The small corrections and format notes come after them. Applied ones are listed briefly; disputed ones get their own sections.

## RT-EllipticCurveEnvironments~1a/F01, RT-EllipticCurveEnvironments~1b/F01 (P1) — applied

**The finding holds.** DeligneWeightsAndPurity on main ends Layer DWP.0 at §0.19 (content `TauCetiRoadmap/DeligneWeightsAndPurity/README.md`, heading `### 0.19.`; there is no `### 0.20.`). §0.20 exists only at the head of the open pull request that adds GlobalAndLocalRegisters. That roadmap is at line 624 of the merge order; this one is at line 93. The overlap report says the same ("only an open revision defines"). So the citation was an upward dependency, and neither check could see it.

The pinned libraries give everything this roadmap used from §0.20. I checked this by elaboration from the content checkout, in a scratch file with no errors:
- `le_antisymm (TauCeti.mk_le_continuum_of_secondCountableTopology ℂ_[p]) (continuum_le_cardinal_of_nontriviallyNormedField ℂ_[p]) : #ℂ_[p] = 𝔠`. Second countability is found by instance search, from `PadicComplex.separableSpace` and `UniformSpace.secondCountable_of_separable`.
- `TauCeti.IsAlgClosed.exists_ringEquiv_extend` with K = ℚ gives `Nonempty (ℂ ≃+* ℂ_[p])`.

**Changes (old → new):**
- **4.11(a) route.** "#ℂ_p = 𝔠 (DeligneWeightsAndPurity §0.20, clause (v))" → the derivation from the four pinned declarations above.
- **4.13(d) route.** The same citation → "as in the route of 4.11(a)", followed by the extension of embeddings (DeligneWeightsAndPurity §0.5(ii); `TauCeti.IsAlgClosed.exists_ringEquiv_extend`).
- **4.12(a) route.** "the case of a perfect base field of DeligneWeightsAndPurity §0.20, clause (vii)" → "ℚ being perfect".
- **Needs lines of 4.11 and 4.13, and the Layer 4 Dependencies.** "DeligneWeightsAndPurity Layer DWP.0 (its section on cardinalities …)" → the declarations themselves.
- **Scope and ownership.** The §0.20 clause is removed; the library list now names separability, second countability and the two cardinality bounds.
- **Supplier contracts.** The §0.20 entry is removed. The Mathlib and Tau Ceti entries for the declarations are added, and the §0.5 entry says it is used at E = ℂ and at E = ℂ_p.
- **Summary.** Now says that DeligneWeightsAndPurity supplies the extension of embeddings, which gives ℂ ≅ ℂ_p once the libraries give #ℂ_p = 𝔠.

**Where I chose one review's repair over the other.** Pass b suggested keeping "DeligneWeightsAndPurity §0.20, clause (v)" named in the routes. Main has no §0.20, so that name would point at a section a reader cannot find. I followed pass a and removed every mention. The filed citation, items (v)–(vii) added by GlobalAndLocalRegisters, is now carried as the citation of the pinned declarations that state those items (the `## Filed text` table below). DeligneWeightsAndPurity §0.5 is on main and stays on the Needs lines of 4.11 and 4.13: its clause (ii) is the extension the routes use.

**Same construction elsewhere.** I searched the README, `Suggested.lean`, the addition and `sources.toml` for "0.20", "DWP", "cardinalities" and "GlobalAndLocalRegisters". There are no other places.

## RT-EllipticCurveEnvironments~1a/C01, RT-EllipticCurveEnvironments~1b/N02 — disputed

Both notes ask for `EllipticFunctionsLiouvilleTheory §§2.1, 3.1, 4.3 and 4.5` on the `*Needs:*` line of 2.4 and in the Layer 2 Dependencies. Both make it conditional: "once the unit is in the supplier". In this package the unit lives in `additions/`, and the section check reads the supplier on main.

I tried it on a scratch copy of the README with exactly that `*Needs:*` line. The check then reports:

`UNRESOLVED: TauCetiRoadmap/EllipticCurveEnvironments/README.md:134: EllipticFunctionsLiouvilleTheory §4.5: not in the README`

That line blocks. The layer form stays on the Needs line and in the Dependencies. Everywhere else (the route, Status, Scope and ownership, the contracts) the README already cites §4.5. The signed form becomes possible after the worker applies the unit to the supplier.

## RT-EllipticCurveEnvironments~1a/N02 — disputed

The note suggests merging the unit's three Checks into the Layer 4 Checks block of EllipticFunctionsLiouvilleTheory. That block stands after §4.4, as old lines of the supplier. The addition rules do not allow it:
- An old line of the supplier stays unchanged.
- A sentence may be appended to an old line only inside the supplier's lists of suppliers, consumers, references or Dependencies. A Checks block is none of these.

The unit therefore keeps its own **Checks.** block. The layer still ends with a Checks block and then its Dependencies, which is the form the supplier's "How to read the build" describes. The three Checks are correct; both reviews recomputed them.

## RT-EllipticCurveEnvironments~1a/N03 — disputed

The note says SpecialFunctionsTheta §§1.1 and 4.1 are not used by the route of 2.4. Two points against removing them:
- §1.1 defines θ₁, and 2.4(a) uses θ₁ as an object: `normalizedTheta` is defined as a quotient of θ₁.
- The filed text of §4 cites exactly "SpecialFunctionsTheta §§1.1–1.3, 4.1–4.2" on its Needs line, and its own route goes through the series of §1.1 and the triple product of §4.1. Under "Citations as filed" these citations are carried.

The note itself calls it harmless; both sections exist on main. No change.

## Small corrections and notes applied

- **1a/C02.** The route of 2.4(c) now derives the simple poles of residue 1 of ζ_Λ from Tau Ceti `PeriodPair.hasSumLocallyUniformly_weierstrassZeta`, carried to every lattice point by `PeriodPair.weierstrassZeta_add_coe`. Changes:
  - EllipticFunctionsLiouvilleTheory §3.1 stays cited for ζ itself.
  - The Tau Ceti declaration is added to the Needs line of 2.4 and to the Tau Ceti contract.
  - The §3.1 contract no longer credits §3.1 with the poles.
  - Scope and ownership now names the principal part at 0.
- **1b/C01.** The addition's `*Needs:*` line gains "for the alternative route Tau Ceti `PeriodPair.weierstrassSigma_two_mul`, `PeriodPair.logDeriv_weierstrassSigma`", in the form §4.3 of the supplier uses. Both exist at the pin (`#check`, below).
- **1b/C02.** The route of 2.4(d) now uses Tau Ceti `PeriodPair.exists_lattice_eq_smul_periodPair` (Λ = cΛ_τ with c ∈ ℂˣ, τ ∈ ℍ) instead of the basis argument. Mathlib's g₂ and g₃ are sums over `L.lattice` only (Mathlib `PeriodPair.G`, `g₂`, `g₃`), so s = c works. The declaration is added to the Needs line of 2.4, the Tau Ceti contract and the Scope list. The second route through ModularForms §10D is unchanged.
- **1b/C03.** The Conventions witness for flipped primes now says "for y² = x³ + 1 and ρ = −1".
- **1a/N01, 1b/N01.** The docstring of `latticeMultiplier` in `Suggested.lean` now says "2.5" instead of "1.2".
- **Questions for the author (pass a)** asked about comparing χ_n with Tau Ceti's algebraic Weil pairing. This is a question, not a finding, and no change was made. Such a statement would be a new comparison: theta data fitting a curve, through the isomorphism of 3.10(a). 1.3(d) is the comparison with the analytic pairing for every τ, which the pins lack. Adding it would widen the scope this round may touch.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.11(a), #ℂ_p = 𝔠 | every prime p (the `Fact p.Prime` binder); control: ℚ with the p-adic norm | Lean term `le_antisymm (mk_le_continuum_of_secondCountableTopology ℂ_[p]) (continuum_le_cardinal_of_nontriviallyNormedField ℂ_[p])` elaborates at the pins; ℚ is nontrivially normed but not complete, and #ℚ = ℵ₀ < 𝔠 | holds; the lower bound needs completeness, which ℂ_p has | route rewritten |
| 4.11(a), ℂ ≅ ℂ_p | K = ℚ, f, g the casts; control: E = ℚ̄ (countable) | `exists_ringEquiv_extend` with hE: ℵ₀ < #ℂ = 𝔠 and #ℂ = #ℂ_p elaborates to `Nonempty (ℂ ≃+* ℂ_[p])`; for ℚ̄, ℵ₀ < #ℚ̄ fails and ℚ̄ ≇ ℂ | holds | none beyond the route |
| 4.13(d), extending e : K → ℂ_p | K = ℚ(i), p = 5, e(i) a square root of −1 in ℚ₅ (5 ≡ 1 mod 4) | K countable and e, ι injective, so `exists_ringEquiv_extend` gives σ : ℂ ≅ ℂ₅ with σ(i) = e(i) | holds | route rewritten |
| 4.12(a), fixed field ℚ | x = 3/2; x = i; x = √2 | 3/2 is fixed by every automorphism; conjugation moves i; an automorphism extending √2 ↦ −√2 exists, so √2 is not fixed. `mem_range_algebraMap_iff_fixed` needs a perfect base, and ℚ (characteristic 0) is perfect | holds | route reworded |
| 2.4(c), poles of ζ_Λ | l = 0 term; l ≠ 0 at z = 0 | the l = 0 term of the Tau Ceti sum is 1/(z − 0) + 1/0 + z/0² = 1/z; at z = 0 the term of l ≠ 0 is −1/l + 1/l + 0 = 0, analytic for abs(z) < min abs(l); at l₀ ∈ Λ, ζ(z + l₀) = ζ(z) + η(l₀) gives the principal part 1/(z − l₀) | residue 1 exactly on Λ | route reworded |
| 2.4(d), new first route | (p, q) = (0, −4), i.e. (a, b) = (0, 1); control (p, q) = (3, 1) | p³ − 27q² = −432 ≠ 0; Λ = cΛ_τ gives g₂(cΛ_τ) = g₂(Λ) = 0 (g₂ = 60·Σ_(l∈Λ∖0) l⁻⁴ reads the lattice only), so τ lies in the SL₂(ℤ)-orbit of ρ; for (3, 1), 27 − 27 = 0 and `exists_g₂_g₃_eq` does not apply | holds | route rewritten |
| Conventions, flipped primes | y² = x³ + 1 and y² = x³ + 2 at p = 7, ρ = −1 | y² = x³ + 1: tr(7) = −4, θ₇ = arccos(−2/√7) ≈ 2.4279, 2√7·cos(θ₇ + π) = 4; y² = x³ − 1 mod 7 has (1, 0), (2, 0), (4, 0) and ∞, so trace 8 − 4 = 4. y² = x³ + 2 mod 7 has 8 affine points, trace −1, so 2√7·cos(θ₇ + π) = 1 | the witness depends on the curve, so naming it is needed | curve named |
| Addition §4.5, alternative route | z = w = 0.13 + 0.21i at τ = 0.3 + 1.1i; 2z ∈ Λ | the log-derivative of σ(2z) = −℘′(z)σ(z)⁴ gives 2ζ(2z) = ℘″(z)/℘′(z) + 4ζ(z); m = −6.022971 + 10.496729i = ℘″/℘′ (the value both reviews computed); at 2z ∈ Λ, ℘′(z) = 0 and the route is not used, as z + w ∉ Λ excludes it | holds | Needs line completed |

## Checks run

**Elaboration.** `lake env lean packages/EllipticCurveEnvironments/Suggested.lean`, run from the content checkout, gives 7 warnings `declaration uses 'sorry'` (lines 102, 212, 224, 259, 266, 290, 389) and no other message.

**Signatures.** A scratch copy of `Suggested.lean` with `#check @name` for its 37 `theorem`/`def`/`structure`/`abbrev` declarations elaborated with no error. The 38th declaration is the inductive `ComplexPlace`, which this round did not touch. Only a docstring changed, so every elaborated type is the one in the worker's `signatures.md`, and none has lost a binder.

**New names.** A separate `#check @` file resolves all eight new names at the pins:
- `PadicComplex.separableSpace`
- `TauCeti.mk_le_continuum_of_secondCountableTopology`
- `UniformSpace.secondCountable_of_separable`
- `continuum_le_cardinal_of_nontriviallyNormedField`
- `PeriodPair.hasSumLocallyUniformly_weierstrassZeta`
- `PeriodPair.exists_lattice_eq_smul_periodPair`
- `PeriodPair.weierstrassSigma_two_mul`
- `PeriodPair.logDeriv_weierstrassSigma`

**Dependency check:**

```
depcheck: 154 roadmaps, 797 edges, 0 problem(s)
```

**Section check:**

```
sections: 0 finding(s) against ac46dbe778c1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Further checks:**
- `roadmaps resolve`: the only lead is EllipticFunctionsLiouvilleTheory §4.5, the unit this package adds.
- Gate scans: `readme_identifiers_missing`, `scan_process_residue` and `scan_private_paths` each return [].
- `additions.package_problems`: [].

**Supplier citations of the changed sections:**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.11 | DeligneWeightsAndPurity §0.5 | yes, main | yes, clause (ii) | used at E = ℂ_p with #ℂ_p = 𝔠 from the pins |
| 4.13 | DeligneWeightsAndPurity §0.5 | yes, main | yes, clause (ii) | used at E = ℂ and E = ℂ_p |
| 2.4 | EllipticFunctionsLiouvilleTheory §§2.1, 3.1 and 4.3 | yes, main | yes; the poles of ζ now cited to Tau Ceti | |
| 2.4 | EllipticFunctionsLiouvilleTheory Layer 4 (its section on the chord law with ζ-slope) | the unit this package adds as §4.5 | yes | |

## For the maintainer

- The README no longer depends on the open pull request that adds GlobalAndLocalRegisters. That pull request no longer needs to merge first, so the merge-order paragraph should not name it.
- No Lean name changed. No id this roadmap defines changed.
- The other parts of the family, and the consumers that cite 4.11 or 4.13, cite those sections, not §0.20. Nothing changes for them.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Owned elsewhere ("DeligneWeightsAndPurity §0.5 with the items (v)–(vii) added in GlobalAndLocalRegisters Part I §1") | Scope and ownership; Exact supplier contracts | corrected: RT-EllipticCurveEnvironments~1a/F01, ~1b/F01. Was: DeligneWeightsAndPurity §0.5 with items (v)–(vii) of GlobalAndLocalRegisters. Now: DeligneWeightsAndPurity §0.5, with (v) #ℂ_p = 𝔠 cited to `PadicComplex.separableSpace`, `UniformSpace.secondCountable_of_separable`, `TauCeti.mk_le_continuum_of_secondCountableTopology` and `continuum_le_cardinal_of_nontriviallyNormedField`, (vi) to `TauCeti.IsAlgClosed.exists_ringEquiv_extend` and (vii) to `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`. Those items arrive only with a roadmap later in the merge order. |
| §4 | 2.4 | reworded (routes of (c) and (d) only; statements unchanged). (c) keeps the filed EllipticFunctionsLiouvilleTheory §3.1 and adds the Tau Ceti declaration for the poles. (d) keeps the filed route through ModularForms §10D as its second route. |
| §11 | 4.11 | corrected: RT-EllipticCurveEnvironments~1a/F01, ~1b/F01. The filed "(DeligneWeightsAndPurity §0.5, items (v)–(vi) of GlobalAndLocalRegisters Part I §1)" for the existence of ℂ ≅ ℂ_p is now DeligneWeightsAndPurity §0.5 with the pinned declarations above. The statement is unchanged. |
| §12 | 4.12 | corrected: RT-EllipticCurveEnvironments~1a/F01, ~1b/F01. The filed "item (vii) of GlobalAndLocalRegisters Part I §1" is now Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, ℚ being perfect. The statement is unchanged. |
| §13 | 4.13 | corrected: RT-EllipticCurveEnvironments~1a/F01, ~1b/F01. The filed "items (v)–(vii) of GlobalAndLocalRegisters Part I §1" for extensions and fixed fields is now the pinned declarations above, with DeligneWeightsAndPurity §0.5. The statement is unchanged. |

## Beyond the filed text

- The citations of the pinned declarations that give #ℂ_p = 𝔠: Tau Ceti `PadicComplex.separableSpace` and `TauCeti.mk_le_continuum_of_secondCountableTopology`; Mathlib `UniformSpace.secondCountable_of_separable` and `continuum_le_cardinal_of_nontriviallyNormedField`.
- Tau Ceti `PeriodPair.hasSumLocallyUniformly_weierstrassZeta` (2.4(c)) and `PeriodPair.exists_lattice_eq_smul_periodPair` (2.4(d)).
- The supplier addition's alternative-route inputs: Tau Ceti `PeriodPair.weierstrassSigma_two_mul` and `PeriodPair.logDeriv_weierstrassSigma`.
- The curve named in the Conventions witness for flipped primes.
