# Repair report: FIX-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~2

Files changed: `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`, `design/plan.json` and
`sources.toml`. At the design stage there is no `Suggested.lean`, so there was nothing to elaborate and no
`#check` comparison to run.

## F01 (P2) — applied differently

Every named input now has an owner on a *Needs:* line: supplier sections (lcm theorem, crystalline weak
Lefschetz, alterations, purity, weights, Lang), new §2.4 (flat and crystalline statements at `p`) and new
§3.5 (Morrow's lifting criterion). §2.1 (b) now covers every dimension in both directions. Parts (iii) and
(v) differ from the review: see Evidence.

## F02 (P2) — applied

§§7.1, 7.2, 8.1, 8.2 and 8.3 are rewritten in the roadmap's own form, and so are the routes of §2.1 (b)
and §5.1 (a) and the addition to JacobianChallenge. The Checks now use their own instances: `κ^16` and
`5/32` (§7.1), `n = 27` with `H_t = 9ℤ/27ℤ` (§7.2), and the transition `1 + x·E₂₁ + xy·E₁₂` (§8.2).

## F03 (P2) — applied

The Scope paragraph now goes arrow by arrow: §2.2 (every dimension, all of `H²(Y, 𝔾_m)`), §5.1 (b) (the
isomorphism, with a section), §5.3 (every abelian variety, Layer 4 objects). The converse arrows and the
equivalence stay with MotivesAndAlgebraicCycles §7.2. "Cannot hold them" now covers only the pole order and
the Artin–Tate formula.

## C01 (small correction) — applied

The Check of §1.4 now reads: a curve with no rational point but with closed points of degrees `2` and `3`
has a divisor of degree `3 − 2 = 1`. The second sentence, on curves with only even degrees, is kept. The
plan test was updated to match.

## C02 (small correction) — applied differently

§6.1 now says that its spectral points are those of SpectralPointsOfPlacedTensors' Conventions and that
`w_xy` is the wire `E_xy(2)` evaluated by ArithmeticTensorPrices §9.2 (b). §6.2 now has the step
`w_xy = E_xy(2)`. SpectralPointsOfPlacedTensors is named in prose only, not as `§1.2` on a *Needs:* line:
see Evidence.

## C03 (small correction) — applied

The parenthesis in §6.1 now reads "`a` is the scale `δ(S) = H(Δ_S(2))` of `H = a·log₂ F`". §6.1 also
defines `Δ_S(2)` and notes that `F(Δ_S(2)) = 2`. The locator now cites Definition 2.18 (p. 15), the
place OAI26TCD calls `δ(S)` the scale.

## C04 (small correction) — applied

§4.5 now defines `Lie 𝒜` as the `O_B`-dual of `ω_𝒜 = e^*Ω¹_(𝒜/B)` (NeronModelsAndSemistableAbelianVarieties
§1.11), and `χ(B, Lie 𝒜) = dim H⁰ − dim H¹` over `𝔽_q` (SchemeAndStackFoundations §2.6). Both sections were
added to the Needs line, the Dependencies and the plan.

## C05 (small correction) — applied

§10.4 now defines the setup conditions at a place, with their three clauses, and proves that every place
satisfies them. §10.5 adds the clause "every place satisfies the setup conditions", between completions
and degrees and the quantifier over `A`, as in `Comparator.birch_swinnerton_dyer`.

## C06 (small correction) — applied

§§3.2 and 3.4 now carry hard Lefschetz from `K̄` to `K^s`. The map `X_K̄ → X_(K^s)` is a universal
homeomorphism with the same étale cohomology (EtaleCohomologyFoundations §F.0.4), and
`Gal(K^s/K) = Aut(K̄/K)`. §F.0.4 was added to both Needs lines and to the plan.

## C07 (small correction) — applied

§10.2 (a) now says that any two Kummer packages agree on `c₁`, because `c₁` is fixed by the extension
classes. The "universal sign" clause moved to (b), where the package's `c₁` is compared with the Kummer
class of EtaleCohomologyFoundations §0.9.

## N01 (format note) — applied

The OAI26CC entry under References now says that the three names lie in the namespace
`OAI.ArithmeticGeometry.FunctionField`, which this README omits. The manifest's `version_note` says the same.

## N02 (format note) — applied

§10.2 gains a non-example Check. Zero transition maps give `HZ_P = 0`, and the Kummer transition relation
excludes them on `ℙ¹_k̄` for `n + 1 ≥ 2`. The plan test was added.

## N03 (format note) — applied differently

The Needs lines of §§5.2 and 10.2 now cite the existing sections by id (JacobianChallenge §E.3,
SchemeAndStackFoundations §2.1). The planned units are named by title: "the section this roadmap adds at
the end of … Layer E / Layer 2". Their computed ids, §E.8 and §2.26, are not written: see Evidence.

## Evidence for F01

- **(i), §3.1.** These inputs are now cited:
  - Deligne's least common multiple theorem: LefschetzPencilsAndVanishingCycles §5.11, which states Weil II 4.5.1
    for `H^n` of the fibres when `dim X = n + 1`. Its hypothesis is DeligneWeightsAndPurity §9.12.
  - Crystalline weak Lefschetz: CrystallineCohomology §CR.3.5, which needs a member of `|L^n|` with `n ≥ n₀`.
    The route therefore takes the pencil in a high multiple of an ample class.
  - ℓ-adic weak Lefschetz: EtaleCohomologyFoundations §F.7.
  - Morrow's lifting criterion and variational theorem: new §3.5 (MOR19, Theorem 1.4 and Corollary 1.5). No
    roadmap, on main or open, mentions it (`roadmaps grep 'variational (Tate|crystalline)|MOR19'`: no match).
  - The blow-up step: SchemeAndStackFoundations §5.7, `chow_blowup_formula`.
- **(i), §2.1 (b).** The new route works in every dimension. It pairs divisor classes with one-cycle classes,
  using MotivesAndAlgebraicCycles §§2.2 and 2.7. Numerically trivial line bundles over a finite field have
  finite order (AlgebraicModuliForArithmeticGeometryPartII §2.12 (b)), so the span `C` of divisor classes is
  `Num(Y) ⊗ ℚ_ℓ`. Then `⟨(F−1)u, c′⟩ = 0` for every one-cycle class `c′` kills Jordan blocks at `1`. The old
  route cited SchemeAndStackFoundations §5.10 for "numerical equals homological up to torsion", which that
  section does not state; that citation is gone.
- **(ii), §2.2.** The flat and logarithmic de Rham–Witt inputs are new §2.4 (a)–(c): MIL86, Corollary 1.12,
  Theorem 1.14 (a) and Proposition 1.15. The pages were rendered; Proposition 1.15 is
  `0 → H^i(X, ℚ_p(r)) → H^i_crys ⊗ ℚ_p --F−p^r--> H^i_crys ⊗ ℚ_p → 0`, MIL86 line 421.
  §2.4 builds on CrystallineCohomology §CR.4.8, the logarithmic Hodge–Witt sheaves and the exact sequences of
  Illusie and Shiho, and on SchemeAndStackFoundations §2.11, the fppf Kummer sequence for every `n`. The
  vanishing for almost all `ℓ` uses Gabber's theorem through MIL86, Proposition 6.3. It is now stated as a
  clause of §2.2, since no roadmap on main states it (grep).
- **(iii), §2.3.** The route needs none of the reviewer's `P_1`, `P_3` bookkeeping. MIL88, Proposition 6.4
  (MIL86, Theorem 0.2 corrected) is already the `P_2` form. It has `[H³(X, Ẑ(1))_tors]` above and
  `[H²(X̄, Ẑ(1))^Γ_tors]²` below; both pages were rendered (MIL86 p. 299; MIL88 p. 94, line 930).
  MIL88, Remark 6.7 (c), says that for a surface this is TAT66's Conjecture (C). The route identifies each
  term (`Br`, `N_tors`, and `det(D_i·D_j)` through MIL86, Proposition 9.2) and cites its owner.
  MIL86, Theorem 0.4 (b), is no longer cited.
- **(iv), §3.2.** Alterations are cited to SchemeAndStackFoundations §4.19 (de Jong). Semi-purity is cited to
  EtaleCohomologyFoundations §F.6, applied on a smooth stratification. The weights of `H¹` are
  DeligneWeightsAndPurity §7.12 (ii), the Weil II 3.3.5 form, used at closed points through §8.3.
- **(v), §5.3.** KT03 is paywalled and settled as uncertified, so its proof cannot be listed. §5.3 now
  states (a), KT03 in the normalization of GS20, Conjecture 2.2. It adds (b), the bridge to BSD(A): GS20,
  Propositions 3.2 and 4.1–4.4. Their inputs are now on the Needs line: Riemann–Roch for `Lie 𝒜`, Lang's
  theorem, the Chevalley decomposition and Haar measures. This also answers the review's second question.
  The new Check gives `vol = q` for a constant curve.

## Evidence for C02 and N03

- **C02.** SpectralPointsOfPlacedTensors is an open pull request. A probe README that cited
  `SpectralPointsOfPlacedTensors §1.2` on the *Needs:* line of §6.2 got this from the sections check:
  `UNRESOLVED: …README.md:708: SpectralPointsOfPlacedTensors §1.2: no roadmap has that name`. The check
  clones only main, so the citation would block the design. ArithmeticTensorPrices §9.2 (b), on main, already
  evaluates `E_ab(q)` (its Needs cite SpectralPointsOfPlacedTensors 1.2). Its §1.2, read at #6836, defines
  `E_ab(q) = Δ_{a,b}(q)`, and the identification needs nothing more.
- **N03.** At the design stage the sections check reports a planned supplier id as UNRESOLVED ("not in the
  README"), because the package's units are not yet written. The next free ids are JacobianChallenge §E.8 and
  SchemeAndStackFoundations §2.26, from `additions.next_ids` on main. No open head holds either id
  (`roadmaps grep '### E.8'` found only OperatorTheory). The package will write the units, and the citations
  will take these ids.

## Checks run

Dependency check (after the last edit):

    candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 55 roadmaps, 205 edges, 0 problem(s)

The unedited README gives 54 roadmaps and 197 edges. The new edges come from the added suppliers:
CrystallineCohomology, AlgebraicModuliForArithmeticGeometryPartII, LefschetzPencilsAndVanishingCycles
§§3.5 and 5.11, DeligneWeightsAndPurity §§7.12, 8.3 and 9.12, and EtaleCohomologyFoundations §§F.0.4, F.6
and F.7. ReductiveGroupsPartII and SchemeAndStackFoundations are on main but not in ORDER.txt. There is no
UPWARD and no CYCLE line.

Section needs:

    sections: 0 finding(s) against ff0b6189a0e4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks:
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. It did not check
  Lean names outside TauCetiRoadmap. `MeasureTheory.Measure.addHaarMeasure` was checked by hand at the pin: it
  is the `to_additive` form of `haarMeasure`, `Mathlib/MeasureTheory/Measure/Haar/Basic.lean:522`.
- `design.validate_plan`: `[]`. The design summary reads "10 layers, 38 targets, 54 tests, 2 gaps (2 for
  suppliers)".
- A scratch script compared each section's own *Needs:* ids with the plan's `target:` prerequisites. There
  are no mismatches, and a depth-first search over the prerequisites finds no cycle; §3.1 → §3.5 is a forward
  edge, not a cycle.
- `gates.manifest_text_problems` on `sources.toml`: `[]`.

## Adversarial pass (changed statements)

| statement | instances | values | result | change |
|---|---|---|---|---|
| 2.1 (b), every dimension | `ℙ²` over `𝔽_(q²)` viewed over `𝔽_q` | `P_2(Y/𝔽_q,T) = 1 − q²T² = (1 − qT)(1 + qT)`, multiplicity `1`; `ρ = 1`; reduction `P_2(Y/k′, T^f)` with `f = 2`, `q^f = q²` | holds | reduction to geometrically connected written out |
| 2.1 (b), Jordan block | `F` with `(F−1)²u = 0` | `⟨(F−1)u, c′⟩ = ⟨Fu,Fc′⟩ − ⟨u,c′⟩ = 0` | `(F−1)u ∈ C ∩ C′^⊥ = 0` | route |
| 2.1 Checks | `E × E` ordinary | `q` with multiplicity `1 + 1 + 2 = 4 = 2 + rank End` | holds | none |
| 2.2 at `p` | rank count | `rank H²(Y,ℤ_p(1)) = rank Pic Y = ρ` ⇒ `T_p H²(Y,𝔾_m) = 0` | holds | route |
| 2.3 route | `E × E′`, `a ≠ b` | `Br` term `(a−b)²`, `N_tors = 1`, `det = −1`, `α = 1`; left side `(a−b)²/q` | agrees with Check | none |
| 2.3 torsion term | `N` vs `Pic(Y)_tors` | `Pic(Y)_tors ⊇ Pic⁰(k) ≠ 0` for `E × E′`; MIL88 6.4 uses `H²(Y_k̄)^Γ_tors = (NS(Y_k̄)_tors)^Γ = N_tors` | correct only with `k̄` | stated with `Y_k̄` |
| 2.4 (b) | `Spec 𝔽_q` | `k^×/(k^×)^(pⁿ) = 1`; `H⁰(W_nΩ¹_log) = 0` | holds | Check |
| 2.4 (c), (d) | `ℙ¹` | `F h = p h`; multiplicity `1 = ρ`; `H²(ℙ¹_k̄, ℤ_p(1)) = ℤ_p` | holds | Check, with the untwisted `F = 1` as non-example |
| 2.4 (d) descent | `ψ = p⁻¹F` on `{F^m = q}` | `ψ^m = q⁻¹F^m = 1`, `σ` of order `m` on `K₀` | Hilbert 90 gives a `ℚ_p`-form | route |
| 3.1 lcm step | `r₀` = multiplicity on `X` | if every member had `> r₀`, `(1 − QT)^(r₀+1)` would divide `P_2(X)` | contradiction | route |
| 3.1, `d ≥ 4` | §CR.3.5 range | `j = 2 < d − 1` for `d ≥ 4`: isomorphism | holds | high multiple required |
| 3.5 (b) Check | `ℙ²`, line | `H²_crys(Y)` one-dimensional, `c₁(O(1))|_Y` spans it | holds | Check |
| 4.5 `χ` | constant `E₀` | `Lie 𝒜 = O_(ℙ¹)`, `χ = 1 − 0 = 1` | holds | none |
| 5.3 (b) | constant `E₀`, `U = B` | `vol = 1/q^(−1) = q`; right side `1·q·1` | holds | Check |
| 5.3 (b) nonvanishing | `P_v(q_v^(−1))` | roots of absolute value `1` or `q_v^(1/2)` | nonzero | stated |
| 6.1 scale | `δ(S)` | `a·log₂ F(Δ_S(2)) = a·log₂ 2 = a` | holds | C03 |
| 7.1 Check | `κ^32` | `rk diag(π₅−π₈, π₆−π₈) = 3 + 2`; `5/32` | holds | new Check |
| 7.1 errors | rank of `v ↦ (R_jv)` | equals `codim ⋂ ker R_j` | same condition | reworded |
| 7.2 Check | `n = 27`, `H = {0, 9, 18}` | `ξ = 9` in `H∖{0}`; `27 − 3 = 24` charged values | holds | new Check |
| 8.2 Check | `1 + xE₂₁ + xyE₁₂` | `u₀₀ = I`, `u₁₀ = E₂₁`, `u₁₁ = E₁₂`, `u₀₁ = 0`; `xy ≡ 0` mod `x` and mod `y` | holds | new Check |
| 10.2 Check | zero transitions | `lim` along `0` maps `= 0`; `ℓ·incl_(n+1) ≠ 0` since `μ_(ℓ^(n+1)) ⊄ μ_ℓ` for `n + 1 ≥ 2` | excluded | N02 |
| 1.4 Check | degrees `2`, `3` | `3 − 2 = 1` | holds | C01 |

## Notes for the maintainer

- **Planned supplier ids.** The ids are JacobianChallenge §E.8 and SchemeAndStackFoundations §2.26, computed on main
  (ff0b618). The Needs lines name the units by title until the package writes them.
- **Universe addition.** The review asked about the hypothesis of the universe addition. The addition now
  assumes a dense subsite that is essentially `u`-small, as `Scheme.AffineEtale` is for the small étale
  site. Every cover is refined from that subsite, which the route uses. The plan's `gaps` detail matches.
- **New suppliers.** CrystallineCohomology (§§CR.3.3–CR.3.5, CR.4.7, CR.4.8),
  AlgebraicModuliForArithmeticGeometryPartII (§§1.2, 2.12) and ReductiveGroupsPartII (§RG2.3.7) are new, and
  so are further sections of existing suppliers. All are on main and earlier than the placement.
- **Ownership against open work.** Morrow's theorem, MIL86's flat statements and Gabber's theorem have no
  owner on main or in the open heads (`roadmaps grep` for the objects). This roadmap now owns them in
  §§2.4, 3.5 and 2.2. The 56 open pull requests listed for this job were searched through `roadmaps grep`;
  the only shared objects are the wires and spectral points (C02).
- **Sources.** FunctionFieldBSD.lean (OAI26CC) was read at commit 25d68c0 from its github.com page to
  confirm the structure `Setup` (C05). MIL86 pp. 299, 301 and 310 and MIL88 pp. 94–95 were rendered from
  the cached scans; the renders were deleted. No new source was needed, and `needs-references.toml` was not
  written.
- **Names other roadmaps cite.** No roadmap cites this design. Sections 2.4 and 3.5 are new; the ids of the
  old sections and their subjects are unchanged.
