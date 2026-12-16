# Repair report: FIX-PKG-MotivicHomotopyAndCobordismDictionary~2

Review settled: `REV-PKG-MotivicHomotopyAndCobordismDictionary` (one finding F01, six small
corrections C01–C06, three format notes N01–N03). Its section "For the human reviewers" was read and
changed nothing.

Files changed: `packages/MotivicHomotopyAndCobordismDictionary/README.md`, `sources.toml`,
`additions.json`, `design/plan.json` (the `gaps` list only), `additions/generated-t-structure.md`,
`additions/big-DM-enhancement.md`, and a new unit
`additions/stable-triangulated-homotopy-category.md`. `Suggested.lean` and `metadata.toml` are
unchanged.

## F01 (P2) — applied differently

New supplier unit EnhancedDerivedSheaves §E0.9 (end of Layer E0): *stableHomotopyCategory_triangulated*
and *exactFunctor_triangulated*. The addition E5:presentability.8 now rests on §E0.9 instead of
§E0.6. README 6.4 (iv) and 12.1 (i), (iv) cite §E0.9, and so do their Needs, the Dependencies, Scope and
the contracts. A plan gap and an `additions.json` record were added. Evidence below.

## C01 (small correction) — not actionable in this package: the renumbering falls to whichever change reaches main second

Main's next free ids are `E5:presentability.7`–`.8` and now `E0.9`. The worker refuses others. PresentableNCategories
adds different units under all three ids.

## C02 (small correction) — applied

`[HA]` References entry: added "Proposition 1.3.5.21 (p. 129)", plus the locators §E0.9 cites
(Lemmas 1.1.2.9–1.1.2.10, Definition 1.1.2.11, Theorem 1.1.2.14, Remark 1.1.2.15, Proposition
1.1.4.1). The manifest matches.

## C03 (small correction) — applied

The 4.21 unit's source line now adds "which apply to Nisnevich sheaves with transfers by their §11.1,
p.304". "Assumed of §4.21" gains a CD19 §11.1 (p. 304) sentence. References and the manifest read
"§11.1 (from p. 304)".

## C04 (small correction) — applied

0.5 Check: "numerical triviality is §0.5's numerical equivalence" → a class is numerically trivial
exactly when its image in CH*(X)_F (char F = 0) is so for MotivesAndAlgebraicCycles §0.5, the pairing
landing in ℤ. Torsion classes are trivial here and zero there.

## C05 (small correction) — applied

0.1: "Vis19 Definition 2.1, p. 5" → "…, without its axiom (EXCI) of 0.4". 0.4 adds that Vishik's
oriented theories (Definition 2.1, pp. 5–6) include (EXCI), so results of Vis19 and Vis24 apply only to
theories with it.

## C06 (small correction) — applied

Conventions: "Layers 9–10 and 12.4" → "Layer 9, 10.2–10.3 and 12.4". Same pattern: "Layers 3–8 and 12"
→ "Layers 3–8, 10.1 and 12", so 10.1's base stays stated.

## N01 (format note) — applied

`[Vis19]` References and the manifest: "Definition 2.1, Remark 2.2 and §2.1 (p. 5)" → "Definition 2.1
and §2.1 (p. 5); (EXCI) and Remark 2.2 (p. 6)".

## N02 (format note) — applied

2.1: after `TauCeti.hazewinkelLift` added "stated for ring maps out of ℤ[t₁, t₂, …], which over such R
are the ring maps out of BP_*".

## N03 (format note) — applied

12.1 (iv): "(Hoy15 Lemma 2.2, pp. 4–5)" → "(Hoy15 Lemma 2.2, pp. 4–5, which allows essentially smooth
f)".

## Evidence for F01

- **The gap is real.** EnhancedDerivedSheaves §E0.6 states *dgNerve_shift_cone_comparison* only for
  dg nerves of complexes. §E5:abstract.4 presupposes the distinguished triangles. §E0.4 and
  GeneralizedCohomology §2.11 define stability but give no triangulated homotopy category.
  GeneralizedCohomology §2.4 has it only for the model homotopy category of spectra. Neither pin has a
  `Pretriangulated` instance on the homotopy category of a stable quasicategory (grep of Tau Ceti and
  Mathlib).
- **Placement.** The review proposed a first statement inside `E5:presentability.8`. The statement
  holds for every stable quasicategory, presentable or not, and rests only on §E0.4 (stability, Σ ⊣ Ω,
  exactness). So its layer is E0, the layer of stability.
- **Id.** §E0.8 is the last unit of Layer E0 on main, and the supplier README never mentions `E0.9`.
  The unit takes the form of §E0.8: a `###` heading, bold-labelled statements with italic proposed
  names, "Provide" lines, Checks, a proof route and *Needs*.
- **Exact-functor clause.** Added for 12.1 (iv). Mathlib's t-exactness (`Functor.LeftTExact`,
  `Functor.RightTExact`, `Functor.TExact` in `Mathlib/CategoryTheory/Triangulated/TStructure/TExact.lean`)
  requires `[F.CommShift ℤ] [F.IsTriangulated]`, and f* is exact because it is a left adjoint.
- **Sources.** HA Lemma 1.1.2.9 (p. 24, HA line 889), Lemma 1.1.2.10 (p. 25, line 910), Definition
  1.1.2.11 (p. 26, line 955), Theorem 1.1.2.14 and Remark 1.1.2.15 (p. 27, lines 1008–1013; the proof
  ends on p. 30), Proposition 1.1.4.1 (p. 33, line 1309). In this cached version printed pages equal
  file pages. HA states no theorem that exact functors are triangulated, so that clause is derived in
  the statement from *stable_exact_iff* (F preserves zero objects and pushout squares).
- **Rest of the pattern.** 7.1 (ii) (long exact sequences of cofibre sequences) reaches the structure
  through 6.4 and needs no edit. 8.1 uses only the monoidal structure. The plan's new gap carries
  `neededBy` 6.4 and 12.1.

## Evidence for the corrections

- **C01.** The worker's id rule is the next free id on main, and `package_problems` refuses another.
  PresentableNCategories (open pull request and board package) adds "Compact objects and the complete
  Segal presentation of Cat∞" as `E0.9`, "The internal Hom of PrL" as `E5:presentability.7` and
  "Spectra as an idempotent algebra of PrL" as `E5:presentability.8`. The subjects differ.
- **C02.** HA Proposition 1.3.5.21 is on p. 129, as the reviewer confirmed. The other HA locators are
  listed under F01.
- **C03.** CD19 line 13369 (file page 344, printed 304): Shtr(−, Λ) is compatible with the Nisnevich
  topology by Proposition 10.3.17 and Corollary 10.3.15.
- **C04.** MotivesAndAlgebraicCycles' Conventions (line 23) read "Coefficients `CH_F` mean tensoring
  the integral Chow group with a characteristic-zero field `F`". ℤ → F is injective, which gives both
  directions.
- **C05.** Vis19 lines 179–181 say the only difference from Levine–Morel is the localization axiom.
  (EXCI) is on p. 6, line 212. Vis24 lines 153–154 say the same about Definition 2.1.
- **C06.** Layer 10's opening restricts only 10.2–10.3. Its Examples give MGL over any Noetherian base
  of finite Krull dimension.
- **N01.** Vis19 line 221 is Remark 2.2, under `=== page 6 ===`, printed 6.
- **N02.** `hazewinkelLift : {F // ∃ _ : F.IsComm, F.IsPTypical p} ≃ (MvPolynomial ℕ+ ℤ →+* R)`
  (`TauCeti/RingTheory/FormalGroup/Typical/Universal.lean`, line 199). When every prime q ≠ p is a
  unit, ring maps out of ℤ[t] extend uniquely to ℤ_(p)[t].
- **N03.** Hoy15 line 200 states Lemma 2.2 for an essentially smooth f.

## Questions for the author

- Placing 2.1 (i) in BordismFormalGroups: this is a question, not a finding, so nothing changed. The
  statement is the form Vis24 §3.2 uses for I(m) and the only statable headline. Moving it would
  leave `Suggested.lean` empty and turn a stated headline into a citation of a planned addition.
- StableInfinityCategories (open, not in the merge order) states generated t-structures, and in its
  §1.7 the triangulated homotopy category, on its own carriers. The additions go to EnhancedDerivedSheaves,
  which is on main and comes first. This note is for whoever reconciles the two.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicVectorBundles §4.2 | yes | yes | unchanged needs; only the source parenthesis changed |
| 0.5 (Check) | MotivesAndAlgebraicCycles §0.5 | yes | yes | `NumTrivial` on `CH^j(X)_F`, F of characteristic 0 (its Conventions) |
| 2.1 | BordismFormalGroups §1.5 | yes | yes | p-typical laws |
| 2.1 | BordismFormalGroups §5.1 | yes | yes | invariant prime ideals |
| 6.4 | EnhancedDerivedSheaves §E0.9 | in the addition | yes | *stableHomotopyCategory_triangulated* |
| 6.4 | EnhancedDerivedSheaves §E3.3 | yes | yes | *exact_preservesColimits_iff_coproducts* |
| 6.4 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | monoidal structure only; the triangles now come from §E0.9 |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | compact generation |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *tensorInversion*, *presentable_limit_right*, *spectra* |
| 12.1 | EnhancedDerivedSheaves §E0.9 | in the addition | yes | *exactFunctor_triangulated* for (iv); the structure through 6.4 (iv) |
| 12.1 | EnhancedDerivedSheaves §E5:presentability.8 | in the addition | yes | *generatedTStructure*, now on §E0.9's structure |
| addition E0.9 | EnhancedDerivedSheaves §E0.2 | yes | yes | the supplied mapping spaces |
| addition E0.9 | EnhancedDerivedSheaves §E0.4 | yes | yes | stability, *stable_fibre_cofibre*, *stable_suspension_loop*, *stable_exact_iff* |
| addition E0.9 | EnhancedDerivedSheaves §E0.6 | yes | yes | Checks only: the comparison for dg nerves of complexes |
| addition E5:presentability.8 | EnhancedDerivedSheaves §E0.9 | in the addition | yes | replaces §E0.6 |
| addition E5:presentability.8 | EnhancedDerivedSheaves §§E0.4, E3.2, E5:presentability.2 | yes | yes | unchanged |
| addition 4.21 | MotivesAndAlgebraicCycles §§4.2, 4.3, 4.6, 4.9, 4.12 | yes | yes | unchanged; source line gains CD19 §11.1 |
| addition 4.21 | EnhancedDerivedSheaves §§E1.3, E3.2, E5:abstract.3, E5:presentability.1 | yes | yes | unchanged |

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| E0.9: hC additive, `Hom(X, Y) ≅ π₂ Map(Ω²X, Y)`, biproduct = cofib(0: ΩX → Y) | X = 0; Y = 0 | X = 0: π₂ of a contractible space = 0 = Hom(0, Y). Y = 0: cofib(ΩX → 0) = ΣΩX ≃ X = X ⊕ 0 | holds | none |
| E0.9: triangulated structure needs stability | C = N(Mod_ℤ) (pointed, has pushouts) | Σ = pushout of 0 ← A → 0 = 0. In Ab, `2: ℤ → ℤ` is mono, not split; in a pretriangulated category a mono f has −h[−1] with f∘(−h[−1]) = 0, so h = 0 and f splits | holds; recorded as a Check | none |
| E0.9: rotation sign | HA TR2 (HA line 777) vs Mathlib `Triangle.rotate` (Rotate.lean line 52) | both give `(g, h, −f[1])` | agree | none |
| E0.9: the outer-rectangle reading is not interchangeable with the transposed one | dg nerve of Ch(Ab), f = 3: ℤ → ℤ, cone C(3) | `Hom_K(C(3), ℤ[1])`: chain maps m ∈ ℤ in degree −1, homotopic to zero when m ∈ 3ℤ, so ℤ/3 with δ ↦ ±1. Isomorphisms (a, b, c): first square a = b = ε ∈ {±1}; `End_K(C(3)) = ℤ/3`, so c ∈ {±1} and `c∘ι = ι∘ε` gives c = ε; the third square needs `(−δ)ε = εδ`, i.e. 2δ = 0, false in ℤ/3 | `(3, ι, −δ)` not distinguished; Check holds | Check added |
| E0.9: contractible triangle | any X | top row X →id X → 0, bottom 0′ → Z → W: Z = pushout(0′ ← X → X) = 0′, W = pushout(0 ← X → 0′) = ΣX; h = 0 | Mathlib's `contractible_distinguished` | Check added |
| E0.9: degenerate C | C = Δ[0] (stable by §E0.4) | hC is one zero object, every triangle 0 → 0 → 0 → 0 is distinguished, and the axioms hold trivially | holds | none |
| E0.9: exact functors are triangulated | F = id; F the zero functor C → Δ[0]; F = f*: SH(S) → SH(S′) | id: commutation is the identity. Zero functor: preserves finite colimits, induced functor 0, triangulated. f*: left adjoint (6.3 (iii)), so preserves finite colimits, so exact by *stable_exact_iff* | holds | none |
| 6.4 (iv) | S = ∅ | SH(∅) = 0: one zero object, so triangulated trivially | holds | none |
| 12.1 (i) indexing (unchanged, recomputed on the new structure) | 𝟙, Σ^(±1,0)𝟙 | `le_shift` with a = 1: 𝟙 ∈ le 0 gives Σ𝟙 ∈ le (−1); a = −1: Σ⁻¹𝟙 ∈ le 1 | holds | none |
| 12.1 (iv) | f = id; f: ∅ → S; f smooth | id: identity functor, t-exact. ∅: target 0. Smooth: f_♯Σ^(p,q)Σ^∞Y₊ = Σ^(p,q)Σ^∞Y₊ (Hoy15 line 211), so f* preserves `ge` by adjunction and `le` by colimits | holds | none |
| E5:presentability.8 on §E0.9 | G = {S} in Sp | `le 0` = connective spectra; Σ⁻¹S ∈ le 1, not le 0, since π₋₁(Σ⁻¹S) = ℤ | holds | none |
| 0.5 Check (C04) | X = Spec k; elliptic curve E with n-torsion point p, origin o; non-torsion q | Spec k: ⟨a, b⟩ = ab ∈ ℤ, so only 0 is trivial on both sides. [p] − [o]: degree 0, n-torsion, so numerically trivial here and zero in CH¹(E)_ℚ. [q] − [o]: degree 0, nonzero in CH_ℚ, trivial on both sides | holds | Check restated |
| 0.1/0.4 (C05) | zero theory; CH*; completed MGL^(∗,∗′) | zero theory: (EXCI) holds, 0 → 0 → 0 → 0. CH*: holds (Tau Ceti `exact_pushforward_restrict`). MGL^(∗,∗′): fails (Vis19 line 181), so it is a theory of 0.1 to which Vis19 results do not apply | holds | clause added |
| Conventions (C06) | 10.1 over Spec k[x]/(x²) (not regular); 10.2 over a regular base | MGL needs only Thom spaces of γ_n^∨ on Gr(n, ∞) (4.3), so no regularity. KGL needs A¹-invariance of K, which holds on regular schemes (SchemeKTheoryOperations §5.2) | holds | Conventions corrected |
| 2.1 (N02) | p = 3, R = 𝔽₃, R = ℚ, R = ℤ | 𝔽₃ and ℚ: every q ≠ 3 is a unit, so ring maps ℤ[t] → R extend uniquely to ℤ_(3)[t]. ℤ: 2 is not a unit, so the hypothesis excludes it | holds | clause added |
| 4.21 source line (C03) | Shtr(−, Λ) | CD19 p. 304 (line 13369): compatible with the Nisnevich topology by Proposition 10.3.17 and Corollary 10.3.15, so §5's definitions apply | holds | citation added |

## Checks

- **Elaboration.** `lake env lean packages/MotivicHomotopyAndCobordismDictionary/Suggested.lean`
  from the content checkout gives one message: `Suggested.lean:57:8: warning: declaration uses
  sorry`. The file is unchanged.
- **Signatures.** The elaborated type of `heightIdeal_eq_span_arakiCoeff` (binders `R`, `[CommRing R]`,
  `p`, `hp`, `hunit`, `F`, `[F.IsComm]`, `hF`, `n`) is unchanged and matches README 2.1 (i). Nothing
  changed in the Lean file.
- **New library names.** A scratch file with `#check @…` elaborated each new library name
  at the pins: Tau Ceti `SSet.IsStable`, Mathlib `SSet.HomotopyCategory`, `CategoryTheory.HasShift`,
  `CategoryTheory.Pretriangulated` (instance arguments `HasZeroObject`, `HasShift C ℤ`, `Preadditive`,
  additive shifts), `CategoryTheory.IsTriangulated`, `CategoryTheory.Functor.CommShift`,
  `CategoryTheory.Functor.IsTriangulated` and `CategoryTheory.Triangulated.TStructure`.
  `TauCeti.hazewinkelLift` was read in its source file (its module was not imported there).
- **Dependency check.** `gate --depcheck … --movable` gives `depcheck: 36 roadmaps, 141 edges, 0
  problem(s)`, with no UPWARD, CYCLE or moved line. The unedited README gives the same line. The review's
  "35 roadmaps, 136 edges" came from an older content checkout.
- **Supplier additions.** `tauceti_roadmap_worker.additions.package_problems` on the package
  against main gives `0 problems`: four records, each unit applies at the end of its layer under the id
  it carries, every plan gap has a record, and the README cites each id.
- **Scratch gate** (README, Suggested.lean and metadata.toml in a scratch repository) gives `OK` with
  every counter 0, before and after the repair.
- **Citation resolver.** One lead: `MotivesAndAlgebraicCycles §4.21`, this package's own addition, as
  in the review. `EnhancedDerivedSheaves §E0.9` is not flagged because open PresentableNCategories
  has a different `E0.9` (see C01).

## Ownership against open work

Searched by object (HA Theorem 1.1.2.14, "triangulated", `Pretriangulated`) on main and at all open
heads:

- On main, EnhancedDerivedSheaves §§E0.6 and E5:abstract.4 use the structure without stating it in
  general.
- GeometryOfNumbersAndQuadraticArithmetic §6.1a cites the theorem for complex models.
- GeneralizedCohomology §2.4 has it only for the model homotopy category of spectra.
- StableInfinityCategories §1.7 (open, not in the merge order, outside the 38 pull requests of this
  job) states it on its own carriers.

So EnhancedDerivedSheaves, already on main and the owner of stable quasicategories through §E0.4, is
the owner, and the statement goes there as §E0.9. No `Suggested.lean` declaration takes a name from
another roadmap.

## For the maintainer

- **Four supplier additions.** EnhancedDerivedSheaves §E0.9 is new in this round, alongside
  §§E5:presentability.7–.8 and MotivesAndAlgebraicCycles §4.21.
- **Id clashes.** PresentableNCategories adds different units under `E0.9`, `E5:presentability.7`
  and `E5:presentability.8` of EnhancedDerivedSheaves. Whichever change reaches main second renumbers
  its additions and its citations. Here that means the README (6.4, 12.1, the Layer 6 and 12
  Dependencies, Scope, the supplier contracts), `additions.json`, the plan's `gaps`, and the
  `generated-t-structure` unit's *Needs*.
- **Related EnhancedDerivedSheaves sections.** §E5:abstract.4 (*stableMonoidal_homotopyCategory*,
  *exactMonoidalFunctor_triangle*) and §E0.6 use the structure §E0.9 now states. Their *Needs* lines
  could cite §E0.9 when that roadmap is next revised. This package cannot change them, since
  additions touch no old line.
- **No names changed** that other roadmaps cite.
