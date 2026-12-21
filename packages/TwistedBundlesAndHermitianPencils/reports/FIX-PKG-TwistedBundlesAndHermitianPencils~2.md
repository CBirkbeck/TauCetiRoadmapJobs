# FIX-PKG-TwistedBundlesAndHermitianPencils~2

Repair of the package review `REV-PKG-TwistedBundlesAndHermitianPencils` (two findings, F01 and
F02; no small corrections or format notes). Files changed: `packages/TwistedBundlesAndHermitianPencils/README.md`,
`Suggested.lean` (one docstring line), `additions.json`, and two new unit files under `additions/`
(`multiplication-by-n-surjective-on-connected-commutative-groups.md` and `.lean`). `metadata.toml`,
`sources.toml` and `design/plan.json` are unchanged (the plan's one `gaps` entry already names
GroupSchemesOverABase, Layer 4, §4.10).

## F01 (P2) — applied

Old: local §0.2 ("belongs with GroupSchemesOverABase Layer 4"), own-section record. New: unit
GroupSchemesOverABase §4.10 (`additions/<slug>.md`, Lean `surjective_zsmul_id`, `etale_zsmul_id`),
record with supplier GroupSchemesOverABase, Layer 4, id 4.10; §0.2 deleted; route, Dependencies,
Scope, contracts and Lean docstring of 0.1 cite §4.10; its Needs line cites the section by title.

## F02 (P2) — applied

Old: the ℙ¹, Z = {0, ∞} Check of §4.3 over any algebraically closed field. New: "m ≥ 1 invertible
in k", H² ≅ ℤ/m by EtaleCohomologyFoundations §0.9; added negative control: over 𝔽̄₂ with m = 2,
Artin–Schreier (SchemeAndStackFoundations §2.11) gives H²(X, Z; ℤ/2) = 0, H¹ still ℤ/2.

## Details of the F01 repair

- **The unit** is in the supplier's form for Layer 4 (a `###` heading, "prove `name`: …", an inline
  `*Needs:*` on its own 4.5 and 4.6 plus Tau Ceti and Mathlib names, a `**Checks.**` list), in that
  layer's generality: any field `k`, any commutative group scheme; surjectivity for `G` connected
  and locally of finite type, étaleness for `G` smooth, divisibility of `G(k)` for `k`
  algebraically closed. It keeps the route the review judged sound (reduce to `k̄`, pass to
  `(G_k̄)_red` by 4.5, étale `[n]` gives open image, Tau Ceti
  `TauCeti.GroupScheme.surjective_of_isOpen_range`, Nullstellensatz for points). It keeps every
  Check of the old §0.2, including the review's `μ_p` control (`[p + 1]` is the identity, `(μ_p)_red`
  trivial). It carries no source line, no record line and no gap.
- **One widening, checked:** étaleness is stated for every smooth commutative `G`, connected or
  not. The differential-and-translation argument never uses connectedness, and the constant group
  `ℤ/2` in characteristic `≠ 2` shows this: `[2]` maps each copy of `Spec k` isomorphically onto the
  unit component, so it is étale and not surjective. This is now a Check of the unit.
- **Lean.** Both theorems sit on Tau Ceti's preadditive `CommGrp (Over (Spec k))`
  (`CategoryTheory.CommGrp.instPreadditive`, module `TauCeti.CategoryTheory.Monoidal.Cartesian.CommGrp`).
  Multiplication by `n` is `n • 𝟙 G`, written as `Over.Hom.left (n • 𝟙 G).hom.hom.hom`, which is the
  idiom of Tau Ceti's Lang's-theorem files. The worker appends the declarations after the supplier
  file's last `end`, so they carry fully qualified names and no `open` or `variable`. The unit adds
  one header line, `public import TauCeti.CategoryTheory.Monoidal.Cartesian.CommGrp`.
- **This roadmap.**
  - The route of 0.1 now cites GroupSchemesOverABase §4.10, notes that `G⁰` is connected,
    commutative and of finite type, and defines `[m]`, which §0.2 used to define.
  - On the Needs line of 0.1, §0.2 is replaced by "GroupSchemesOverABase §4.6 and
    GroupSchemesOverABase Layer 4 (its section on multiplication by an invertible integer on a
    connected commutative group scheme)". The reason is below.
  - The Layer 0 Dependencies read "GroupSchemesOverABase §§4.6 and 4.10".
  - The 𝔾_m Example now names §4.10.
  - The Scope paragraph now says that GroupSchemesOverABase §4.10 states the result.
  - Contracts: the GroupSchemesOverABase block drops §4.5, which only the unit uses, and adds a
    §4.10 bullet. The Mathlib "conclusions of 0.2" clause and the Tau Ceti
    `surjective_of_isOpen_range` bullet are gone, since only the unit uses them.
  - The Suggested.lean docstring of `exists_pow_eq_pow_of_numericallyTrivial` reads
    "(GroupSchemesOverABase §4.10, …)" in place of "(README 0.2)".
- **Pattern search.** The README has no other "belongs with" section and no other own-section
  record, and no other citation of 0.2 is left (grep for `0.2`).

Why the Needs line of 0.1 uses the title form: the worker's section check
(`sections.check_overlay`) writes only this README into a clone of content main and applies no
supplier additions. A probe on a scratch copy whose Needs line read "GroupSchemesOverABase §§4.6
and 4.10" gave:

    UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md:175: GroupSchemesOverABase §4.10: not in the README
    sections: 1 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

With the title form the check gives 0 findings. The edge still points at the right layer of the
right supplier, and every other place cites the id §4.10. The worker's `additions.package_problems`
requires such an id citation, and the port rewrites it if main moves the id.

## Details of the F02 repair

Pattern search over the README for other mod-m values on ℙ¹ or ℙ² without invertibility:

- §1.1's Check H²(ℙ¹, μ_n) ≅ ℤ/n is under §1.1's standing "n invertible on X".
- §4.4's Check H²(ℙ², ℤ/ℓᵗ) is under ℓ ≠ char k.
- 4.1's claim that Φ_X is the identity on Hⁱ(X, ℤ/m) holds for every m.
- The second §4.3 Check (H¹(ℙ¹, {0}; ℤ/m) = 0, the zero map ℤ/m → 0) holds for every m, because
  H¹(ℙ¹, ℤ/m) = 0 also in characteristic dividing m (Artin–Schreier again).

Nothing else changed.

## Checks run

- **Elaboration of `Suggested.lean`**: `lake env lean packages/TwistedBundlesAndHermitianPencils/Suggested.lean`
  from the content checkout: exit 0, one warning, `Suggested.lean:64:8: warning: declaration uses
  'sorry'` (the one theorem). No `TauCeti.*` import needed a build.
- **Signatures** (`#check @exists_pow_eq_pow_of_numericallyTrivial` in a scratch copy): `∀ (k : Type u_1)
  [Field k] [IsAlgClosed k] {X : Scheme} (x : X ⟶ Spec ↧k) [IsProper x], ∃ m, 0 < m ∧ ∀ a,
  NumericallyTrivial k x a → ∀ (n : ℕ), ↑n ≠ 0 → ∃ b, a ^ m = b ^ n`. Every binder is kept and the
  type is unchanged; it matches 0.1. Only its docstring changed.
- **The supplier addition, Lean**: the worker's `_with_declarations` was applied to
  `TauCetiRoadmap/GroupSchemesOverABase/Suggested.lean` on main in scratch.
  - `lean_addition_problems` `[]` and `lean_gate_problems` `[]`.
  - `lake env lean` on the result: exit 0, 27 `sorry` warnings (the 25 existing and the 2 new),
    nothing else.
  - `#check @TauCetiRoadmap.GroupSchemesOverABase.surjective_zsmul_id`: `∀ (k : Type u_1) [Field k]
    (G : CommGrp (Over (Spec ↧k))) [LocallyOfFiniteType G.X.hom] [ConnectedSpace ↥G.X.left] (n : ℤ),
    ↑n ≠ 0 → Surjective (Over.Hom.left (n • 𝟙 G).hom.hom.hom)`.
  - `#check @…etale_zsmul_id`: `∀ (k : Type u_1) [Field k] (G : CommGrp (Over (Spec ↧k)))
    [Smooth G.X.hom] (n : ℤ), ↑n ≠ 0 → Etale (Over.Hom.left (n • 𝟙 G).hom.hom.hom)`.
  - Both match the unit's statements. No other roadmap's Suggested.lean imports the supplier's.
- **The supplier addition, README** (worker python):
  - `additions.package_problems` `[]`, `apply_package` `[]` (unit applied as 4.10, no renumbering)
    and `supplier_addition` ok with `[]`.
  - `next_ids` for the end of Layer 4 on main gives `['4.10']`, and `readme_gaps` `[]`.
  - `gate --sections` on the supplier README with the unit applied (name GroupSchemesOverABase):
    `sections: 0 finding(s) against 8c9484b1fba1`.
- **Dependency check** (the brief's command), on the final README:

      depcheck: 65 roadmaps, 236 edges, 0 problem(s)

  An earlier run in this round gave 64 roadmaps and 233 edges, the review's counts. The unedited
  README, run at the same time as the final one, also gives 65/236. So the totals moved with the
  shared board state, not with this edit. There is no UPWARD, CYCLE or moved line.

- **Section check** (the brief's command):

      sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Scratch full gate** (README, Suggested.lean and metadata.toml in a scratch git repo): every
  counter 0 and `OK` (set_option, latex, tex, residue, imports, statement-hygiene, readme-ids-missing,
  layer-ids, target-ids, gaps, metadata and the rest). Its section check was skipped there, which
  is expected, and the brief's command above covers it.
- **`roadmaps resolve`**: one lead, "GroupSchemesOverABase §4.10: GroupSchemesOverABase has no 4.10
  (checked main)". This is the section the package's addition creates, so it is not a broken
  citation.

## Supplier citations in the changed text

All citations below were checked on main at `8c9484b1fba1`. The last two rows are the citations of
the new unit itself, to its supplier's own sections.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | `### 0.1` (line 35) | yes | degrees, finite pullback; unchanged |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.4 | `### 0.4` (line 92) | yes | numerical triviality, Pic^τ; unchanged |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | `### 1.1` (line 186) | yes | Num; unchanged |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | `### 2.1` (line 389) | yes | Picard scheme of a proper scheme; unchanged |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.4 | `### 2.4` (line 442) | yes | Pic_(X/k)(k) = Pic(X) for k algebraically closed; unchanged |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | `### 2.5` (line 455) | yes | Pic^τ open, closed, finite type; unchanged |
| 0.1 | GroupSchemesOverABase §4.6 | `### 4.6` (line 709) | yes | G⁰ open, connected, quasi-compact (so of finite type) |
| 0.1 | GroupSchemesOverABase Layer 4 (§4.10, the addition) | added by `additions/<slug>.md` at the end of Layer 4; applies as 4.10 | yes | n-divisibility of G⁰(k) for G⁰ connected commutative of finite type over algebraically closed k, n invertible |
| 0.1 | SchemeAndStackFoundations §2.11 | `### 2.11` (line 5389) | yes | Hilbert 90, Kummer; unchanged |
| 0.1 | EtaleCohomologyFoundations §0.9 | `### 0.9` (line 1832) | yes | Kummer Chern class; unchanged |
| 4.3 (Check) | EtaleCohomologyFoundations §0.9 | `### 0.9` (line 1832) | yes | projective bundle formula with n invertible: one Λ(−i) summand in degree 2i for ℙᵐ over a separably closed field |
| 4.3 (Check) | SchemeAndStackFoundations §2.11 | `### 2.11` (line 5389) | yes | `artinSchreier_sequence`: 0 → ℤ/p → 𝔾_a → 𝔾_a → 0 in characteristic p |
| GroupSchemesOverABase 4.10 (addition) | GroupSchemesOverABase §4.5 | `### 4.5` (line 633) | yes | `exists_reduced_subgroup`: over a perfect field, G_red a smooth closed subgroup with the same space, G locally of finite type |
| GroupSchemesOverABase 4.10 (addition) | GroupSchemesOverABase §4.6 | `### 4.6` (line 709) | yes | connected ⇒ G = G⁰, quasi-compact, geometrically irreducible; formation commutes with field extension |

The new unit also uses these library declarations, all at the pins:

- Tau Ceti `TauCeti.GroupScheme.surjective_of_isOpen_range`
  (`TauCeti/AlgebraicGeometry/GroupScheme/Surjective/AlgClosed.lean`): a homomorphism of group
  schemes locally of finite type over an algebraically closed field, with open image and connected
  target, is surjective.
- Tau Ceti `CategoryTheory.CommGrp.instPreadditive`
  (`TauCeti/CategoryTheory/Monoidal/Cartesian/CommGrp.lean`).
- Mathlib `CommGrp`, `Surjective`, `Etale`, `Smooth`, `LocallyOfFiniteType`.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.10 surjectivity (`surjective_zsmul_id`) | 𝔾_a char 0, n = 2; 𝔾_a char p, n = p; μ_p/𝔽_p, n = p + 1; n = −1; n = 0; trivial group | x ↦ 2x bijective; (p : k) = 0 so excluded ([p] = 0 would miss 1); t^(p+1) = t·t^p = t, identity; inversion bijective; (0 : k) = 0 excluded; id | holds on every admitted instance; the excluded ones fail as the hypotheses predict | none |
| 4.10 connectedness | constant ℤ/2, char ≠ 2, n = 2 | image {0}, misses 1 | needed for surjectivity | Check sharpened |
| 4.10 étaleness (`etale_zsmul_id`) | 𝔾_m char p, n invertible vs n = p; constant ℤ/2, n = 2; constant ℤ_k char 0, n = 2 | d(tⁿ) = n tⁿ⁻¹ ≠ 0 vs p·t^(p−1) = 0; each copy of Spec k ↦ unit component isomorphically (étale); each point ↦ a point isomorphically (étale, not surjective) | holds without connectedness; needs n invertible | connectedness dropped from the étale statement, Check added |
| 4.10 points | 𝔾_m over ℂ and over ℝ, n = 2; E(ℂ) | every z ∈ ℂ^× has a square root; −1 ∉ (ℝ^×)², ℝ^×/(ℝ^×)² of order 2; E(ℂ) ≅ (ℝ/ℤ)² divisible | algebraic closure needed | none |
| 4.10 Lean binders | `#check` of both theorems | k, `Field k`, G, `LocallyOfFiniteType`, `ConnectedSpace` (resp. `Smooth`), n, `(n : k) ≠ 0` all present | agrees with the README | none |
| 0.1 route via §4.10 | Enriques surface char ≠ 2; elliptic curve over ℂ | Pic^τ ≅ ℤ/2, G⁰ = 0, m = 2; G⁰ = E, E(ℂ) n-divisible, m = 1 | hypotheses of §4.10 met by G⁰ (connected, commutative, finite type); values unchanged | none |
| 4.3 Check, m invertible | ℙ¹ over 𝔽̄₂, Z = {0, ∞}, m = 3; m = 1 | H⁰ = 0, H¹ = coker(ℤ/3 → (ℤ/3)²) = ℤ/3, H²(X, Z) ≅ H²(ℙ¹, ℤ/3) ≅ ℤ/3 (H¹(Z) = H²(Z) = 0); with m = 1 everything is 0 = ℤ/1 | true | hypothesis added |
| 4.3 Check, negative control | ℙ¹ over 𝔽̄₂, m = 2 | x² − x = a solvable in 𝔽̄₂, so H¹(ℙ¹, ℤ/2) = 0; H¹(O) = H²(O) = 0 give H²(ℙ¹, ℤ/2) = 0; relative: H⁰ = 0, H¹ = ℤ/2, H² = 0 (one element, not two) | the old Check was false here | added as a Check |
| 4.3 second Check, every m | ℙ¹, Z = {0}, m = 2 in char 2 | H⁰(ℙ¹) → H⁰({0}) bijective, H¹(ℙ¹, ℤ/2) = 0, so H¹(ℙ¹, {0}; ℤ/2) = 0 | holds without invertibility | none |

## Ownership

- **Owner of the result.** GroupSchemesOverABase is on main, active (not completed) and earlier
  than this roadmap.
  - Its Layer 4 (groups over a field) ends with §4.9, and nothing in it states surjectivity or
    divisibility of `[n]`.
  - `roadmaps overlaps GroupSchemesOverABase` lists no open pull request that changes it.
  - `roadmaps grep --readme-only '^### 4\.10 '` finds no §4.10 of GroupSchemesOverABase at any open
    head.
  - No other board package records an addition to GroupSchemesOverABase.
- **Search by object.** I searched for multiplication by an invertible integer, surjective or
  divisible, on main, at the open heads and in the board packages. Only special cases turned up:
  elliptic curves, and the relative Picard group of a curve in AnabelianGeometryAndNonabelianChabauty.
- **Pinned Tau Ceti** has related results but not this one:
  - the open-image criterion `surjective_of_isOpen_range` and `surjective_of_universallyOpen`;
  - Lang's theorem for `F ≫ ψ − 𝟙` (`TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.lean`);
  - torsion subgroup schemes `G[n]`;
  - the elliptic-curve case `WeierstrassCurve.Affine.zsmul_surjective`.

  None of these states surjectivity or étaleness of `n • 𝟙 G` on a connected commutative group
  scheme over a field.
- **Mathlib** at the pin has no such statement.
- **Open pull requests.** Ownership against them was checked with `roadmaps grep` and
  `roadmaps overlaps` over all open heads (406 indexed).

## For the maintainer

- **At the port**, the worker inserts the unit as GroupSchemesOverABase §4.10 (id accepted on
  main) and appends both theorems, with the import line
  `public import TauCeti.CategoryTheory.Monoidal.Cartesian.CommGrp`, to that roadmap's
  `Suggested.lean`.
  - The new names are `TauCetiRoadmap.GroupSchemesOverABase.surjective_zsmul_id` and
    `TauCetiRoadmap.GroupSchemesOverABase.etale_zsmul_id`.
  - The supplier's module docstring keeps its list of headline theorems: an addition may not
    change old lines, so 4.10 is not listed there.
- **The Needs line of 0.1** cites "GroupSchemesOverABase Layer 4 (its section on multiplication by
  an invertible integer …)" only because the package-lane section check reads no additions. Once
  §4.10 is on main it can read "GroupSchemesOverABase §§4.6 and 4.10".
- **Lines the package cannot add.** A package addition carries only the unit, so the supplier's
  list lines are left out. At the port, add a sentence to GroupSchemesOverABase Layer 4's
  Dependencies ("4.10 uses 4.5 and 4.6") and an entry in its Downstream consumers naming
  TwistedBundlesAndHermitianPencils §0.1.
- **The deleted §0.2** was never on main, and this roadmap is new, so no other roadmap cites it.
  No name another roadmap cites changed.
