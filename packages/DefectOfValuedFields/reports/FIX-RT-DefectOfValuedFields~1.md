# FIX-RT-DefectOfValuedFields~1: repair of red-team round 1 (passes a and b)

Reviews settled: `RT-DefectOfValuedFields~1a` (no finding; C01, N01) and
`RT-DefectOfValuedFields~1b` (F01, F02; C01–C08; N01–N03). The two C01s are the same
correction and are applied once; `~1a/N01` is settled with `~1b/F01`. Files changed:
`packages/DefectOfValuedFields/README.md`, `packages/DefectOfValuedFields/Suggested.lean`,
`packages/DefectOfValuedFields/sources.toml`. `design/plan.json` is unchanged (no supplier gap
is needed).

## RT-DefectOfValuedFields~1b/F01, RT-DefectOfValuedFields~1a/N01 (P2) — applied

Old: the module docstring said every headline is stated, then that Ostrowski's formula is not.
New: `finrank_eq_finsum_relfinrank_henselization` (Layer 1): for finite `L ⊆ Kᵃ` and any choice
`U W` over each prolongation `W`, `[L : K] = Σᶠ_W [L·Kʰ : Kʰ]` with `Kʰ = henselization K (U W)`;
README §1.1 states it, §1.4 combines it with Ostrowski's lemma; the docstring names both.

Verified first: LocalFieldsRamificationPartII §1.4 on main states the algebra isomorphism
`L ⊗_K Kʰ ≅ ∏ L_wʰ` only, and README §1.1 already listed `[L : K] = Σᵢ [L_{Wᵢ}ʰ : Kʰ]` as this
roadmap's target, so the formula was statable here and absent. The term does not depend on the
choice of `U W` (two choices are conjugate over `L`, RigidAnalyticGeometry §8.2 step (iii), and
`henselization K (σU) = σ(henselization K U)`); the README says so. Nothing in the pinned
libraries proves it (no valuation-theoretic degree formula; `Ideal.sum_ramification_inertia_eq_finrank`
is the Dedekind/flat case).

## RT-DefectOfValuedFields~1b/F02 (P2) — applied

Old: §9.3 route went to arbitrary height "by descent to a subfield of finite transcendence degree
over the prime field". New: §6.4 gains the bullet **Fields of definition of finite height** (K16
Corollaries 3.8, 3.16, with route, *Needs:* LocalFieldsRamificationPartII §5.3, and a Check);
§9.3 descends to that `K₀` as K19 Proposition 5.7 does.

Verified: K19 line 887–893 (Proposition 5.7) takes `K₀` from K16 Corollaries 3.8/3.16
(K16 lines 675–693, 816–828), whose `K₀` is the relative algebraic closure of
`K₁(y_j : j)` with lifts `y_j` of a residue transcendence basis. That field need not have finite
transcendence degree over the prime field, and §6.4's hypothesis "`κ_L/κ_K` algebraic" fails for
every subfield of finite transcendence degree when `κ_K` has infinite transcendence degree (the
Hahn field `k((x^ℚ))` of the new Check). The reviewer's placement in §6.4 is kept; the route
avoids §8.1 (a later layer) by using the Abhyankar inequality of LocalFieldsRamificationPartII
§5.3 for the torsion of `Γ_{K₀}/Γ_{K₁}`. The §9.3 route now spells out both cases of K19
Proposition 5.7 (immediate `F₀/K₀`: the finite-height case; otherwise `Γ_{F₀} = Γ_{K₀} ⊕ ℤv(x)`,
K19 Lemma 5.4, and the separably defectless `K₀(x)ʰ`, §§8.2, 2.2); its *Needs:* gains §2.2.
Pattern searched: the other reductions to "finite transcendence degree / finite rank" (§7.2, a
filtered-colimit argument for `H₁`; §3.4, K10a Proposition 6.4 on Hensel's lemma) need no
tameness of the subfield and are correct as written. Manifest: K16 locator gains Corollaries 3.8,
3.16; K19 gains Lemma 5.4 and Proposition 5.7.

## RT-DefectOfValuedFields~1b/C08 (small correction) — disputed

The correction asks to delete `IsDefectlessField.isAlgebraicallyMaximal` from `Suggested.lean`.
The deletion rule is for a statement that follows in one tactic from the pinned libraries; this
one does not. The proof needs that a henselian valuation subring has exactly one prolongation to a
finite extension (LocalFieldsRamificationPartII §2.5), which neither pinned library has: the only
pinned files mentioning both `HenselianLocalRing` and `ValuationSubring` are three elliptic-curve
files of Tau Ceti (`TauCeti/AlgebraicGeometry/EllipticCurve/...`), and a search of the pinned
Mathlib and Tau Ceti for a uniqueness of prolongations finds nothing; review `~1a` records the
same ("the pins have no statement that a henselian valuation ring has a unique prolongation").
The theorem is also a Summary headline ("a henselian defectless field is algebraically
maximal"), and as an acceptance test it checks that `IsDefectlessField` sums `e·f` over all
prolongations as valuation subrings. Kept unchanged.

## Small corrections and format notes applied

- `~1a/C01`, `~1b/C01`: §9.3 Check: "(K11 §7)" → "(K11 §5.2, after Theorem 5.10)" (K11 line
  1389); the K11 locator in `sources.toml` now reads "Section 5.2 after Theorem 5.10" in place of
  "Section 7".
- `~1b/C02`: scope, "Weak stability and Gruson's stability of the fraction field of a Tate
  algebra" → "Weak stability, of a field and of the Gauss fraction field of a Tate algebra:
  RigidAnalyticGeometry §0.2" (that README never names Gruson; §0.2 is weak stability).
- `~1b/C03`: §5.4: the example refutes the field-theoretic claim of the original proof, not the
  lemma (K19c lines 44–64, 129–133); reworded.
- `~1b/C04`: §10.1 "⇐" route now cites Endler72 Theorem 18.6 alone (CN §2 quotes the theorem
  without proof, CN lines 202–205); CN locator drops "Section 2".
- `~1b/C05`: §1.4 route: for a degree-`p` step `M/N` with `Kᵗ ⊆ N`, `e`, `f` are powers of `p`
  (`Γ_N` `p′`-divisible, `κ_N` separably closed, §1.3), so `e·f ∈ {1, p}` and `d ∈ {1, p}`. The
  same "`d·e·f = p`" step in §2.4 comes after Ostrowski's lemma (`d` already a power of `p`) and
  is correct.
- `~1b/C06`: §7.2 now treats the discrete height-one constituent in the classical setup `m = V`
  (GR03 6.1.15, GR03 line 7570–7575; PerfectoidSpaces §P0.1, `BasicSetup.classical`) with
  Mathlib `IsIntegralClosure.finite`; §P0.1 added to *Needs:*, Layer 7 dependencies, scope and
  the PerfectoidSpaces contract (whose §P0.3 requires a non-finitely-generated maximal ideal,
  PerfectoidSpaces README lines 405–409).
- `~1b/C07`: scope: "Krasner's lemma and continuity of roots in height one" → "Krasner's lemma in
  height one and continuity of roots".
- `~1b/N01`: BCK author order Blaszczok–Cubides Kovacsics–Kuhlmann (BCK line 8) in §0.3, the
  References and the manifest's `authors`; the key `BCK` is unchanged.
- `~1b/N02`: the CKR Theorem 1.3 sentence reworded ("over a deeply ramified field, a Galois defect
  extension of prime degree always has independent defect") in the Summary, §7.3, the module
  docstring and the docstring of `hasIndependentDefect_of_isDeeplyRamified`.
- `~1b/N03`: §2.3 gains the bullet **Finitely ramified fields** (Kbook Theorem 11.34, with route
  and the special case PadicallyClosedFields §0.3, Lem. 2.9 there); §9.1 now cites §2.3; §2.3
  *Needs:*, Layer 2 dependencies, scope and the PadicallyClosedFields contract updated; Kbook
  `cited_for` is now Layers 1, 2.

## Adversarial pass on new and changed statements

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| `finrank_eq_finsum_relfinrank_henselization` | trivial `V`; `ℚ(√2)` at `7`; `ℚ(∛2)` at `5`; `𝔽_p(t,s)/𝔽_p(t,sᵖ)` | trivial: one `W = L`, `U W = Kᵃ` (integral over `K ⊆ U`), `henselization K Kᵃ = K`, sum `[L : K]`; `3² ≡ 2 mod 7`: `√2 ∈ Kʰ` for each `U`, `1 + 1 = 2`; `3³ = 27 ≡ 2 mod 5`, `X³ − 2 ≡ (X − 3)(X² + 3X + 4)`, discriminant `9 − 16 ≡ 3` not a square mod 5: local degrees `1 + 2 = 3`; one `W`, `Kʰ/K` separable, `L` purely inseparable: `p = p` | true; finite `L` keeps every term `≤ [L : K]` and at most `[L : K]` prolongations, so neither junk `0` occurs |
| §1.4 with §1.1 (summed formula) | `ℚ(∛2)` at `5`; `𝔽_p(t,s)/𝔽_p(t,sᵖ)` | `1·1·1 + 1·1·2 = 3`; `p¹·1·1 = p` | agrees with the §1.4 Checks |
| §1.4 route, step `M/N`, `Kᵗ ⊆ N` | `K = 𝔽_p((t))`, `ϑᵖ − ϑ = t⁻¹` over `Kᵗ`; `N(t^{1/p})` | `Γ_{Kᵗ} = ℤ_(p)`, `v(ϑ) = −1/p ∉ ℤ_(p)`: `e = p`, `f = 1`, `d = 1`; `e = p`, `d = 1`; a prime `ℓ ≠ p` dividing `e` would give `ℓγ = ℓδ`, `δ ∈ Γ_N`, so `γ = δ` | `e·f ∈ {1, p}`, `d ∈ {1, p}` |
| §2.3 finitely ramified | `ℚ` at `p`; `ℚ_p((t))`, composite; `ℚ_p(√p)` | `V[1/p] = ℚ` trivial, induced `p`-adic, DVR: defectless; values in `(0, v(p)] = (0,(0,1)]` are only `(0,1)`, `V[1/p]` `t`-adic with residue field `ℚ_p`, induced DVR: defectless (consistent with §0.2: `e = 2`, `f = 1`, `[L:K] = 2` for `K(√t)`); one value `½` below `1`: discrete | true; characteristic-`p` fields are excluded by "mixed characteristic" |
| §6.4 fields of definition | trivial `V`; `ℂ_p`; `k((x^ℚ))`, `k` of infinite transcendence degree; `F = K(x)(√x)` | `K` algebraic over `K₁(y_j)`, so `K₀ = K`, height `0`; residue `𝔽̄_p` algebraic over `κ_{K₁}`, `J = ∅`, `K₀ = K₁ᵃ ∩ ℂ_p`, `Γ = ℚ`, height `1`; `K₀ ⊇ k`, `x^{1/n}`: `Γ_{K₀} = ℚ`, `κ_{K₀} = k`, height `1`; `[ℚ(p, x)(√x) : ℚ(p, x)] = 2 = [F : K(x)]` | true; without the `y_j` (finite transcendence degree) `κ_K/κ_{K₀}` is transcendental: the Check |
| §6.4, separable form, trivial valuation on a subfield | trivially valued `𝔽_p(t) ⊆ 𝔽_p(t)^{perf}((x^ℚ))` (Check above it) | relatively separable-algebraically closed but `κ` differ | the route puts a nonzero value into `K₁`, so `K₀` is nontrivially valued and KK09 Proposition 2.16's nontriviality holds |
| §9.3 route, non-immediate `F₀/K₀` | `Γ_{F₀} ⊆ Γ_F = Γ_K`; trdeg `1` | `Γ_{F₀}/Γ_{K₀} ↪ Γ_K/Γ_{K₀}` torsion-free, `κ_{K₀} ⊆ κ_{F₀} ⊆ κ_F = κ_K = κ_{K₀}`, `rr = 1`, finitely generated (§8.1): `≅ ℤ`; `Γ_{K₀(x)} = Γ_{F₀}`, so cofinality of `Γ_{K₀}` passes to `K₀(x)` | the separable stability theorem applies (§8.2); `F₀ʰ/K₀(x)ʰ` immediate with one prolongation and `e·f = 1`: degree `1` |
| §7.2 discrete constituent | `ℤ_p ⊆ ℤ_p[√p]` | `𝔪 = pℤ_p` principal, so §P0.3's setup is excluded; classical setup `(V, V)`; integral closure free of rank `2` | true |
| `IsDefectlessField.isAlgebraicallyMaximal` (kept) | henselian `V`, immediate `W` over finite `L` | one prolongation, `e·f = 1 = [L : K]` | true; needs the supplier's uniqueness (C08) |

Checks recomputed against the changed objects: §1.1 (`ℚ(√2)` at `7`: `Σ eᵢfᵢ = 2`, each term
`[L·Kʰ : Kʰ] = 1`), §1.4 (`[L·Kʰ : Kʰ] = 1 = 7⁰·1·1`; `p = 1·1·1·p`), §0.2 and §10.1
(`ℚ_p((t))`, `K(√t)`: `d = 1`, `ε = 1 < e = 2`, consistent with the new finitely-ramified bullet):
all hold.

## Checks run

- **Elaboration.** `lake env lean packages/DefectOfValuedFields/Suggested.lean` from the content
  checkout: 15 warnings "declaration uses `sorry`" (the 14 theorems and the new one), no error;
  the Tau Ceti module `TauCeti.Algebra.Order.Group.ConvexSubgroup` was already built.
- **`#check @name`.** A scratch copy of the file with `#check @` for all 36 declarations
  elaborated without error. The new signature is
  `∀ {K} [Field K] (V : ValuationSubring K) (L : IntermediateField K (AlgebraicClosure K)) [FiniteDimensional K ↥L] (U : {W // W.comap (algebraMap K ↥L) = V} → ValuationSubring (AlgebraicClosure K)), (∀ W, (U W).comap (algebraMap ↥L (AlgebraicClosure K)) = ↑W) → Module.finrank K ↥L = ∑ᶠ W, (henselization K (U W)).relfinrank (henselization K (U W) ⊔ L)`,
  as README §1.1 states it. The file has no `variable` block, so no binder can be lost; the other
  35 signatures are unchanged.
- **Dependency check:**

      depcheck: 50 roadmaps, 223 edges, 0 problem(s)

  No UPWARD or CYCLE line. The only new cross-roadmap section cited is PerfectoidSpaces §P0.1
  (on main); PadicallyClosedFields §0.3 and LocalFieldsRamificationPartII §5.3 were already
  suppliers.
- **Full gate on a scratch copy** (`gate <scratch>/gatewt DefectOfValuedFields`): every check `0`
  (latex, tex, readme-ids-missing, statement-hygiene, layer-ids, target-ids, depcheck, …) except
  `git=1`, which is the scratch copy not being a git repository.
- **Citations** (`roadmaps resolve` on the edited README): no cross-roadmap citation and no Lean
  name found nowhere.

## For the maintainer

- New Lean name: `TauCetiRoadmap.DefectOfValuedFields.finrank_eq_finsum_relfinrank_henselization`.
  No name, layer, section or heading id changed or disappeared; no other roadmap cites anything
  this round touches.
- New README targets: §2.3 "Finitely ramified fields" and §6.4 "Fields of definition of finite
  height". Ownership: `roadmaps grep` over main and the open roadmap heads finds no other owner
  of either. LocalFieldsRamificationPartII §6.3 ("Descent to finite height") is a different
  statement: it descends a finite extension of a `{p}`-closed field to a subfield of finite
  transcendence degree and does not give a tame subfield with the same residue field.
- No source was fetched: every locator added is in a text already in the manifest (K16, K19,
  K11, GR03, CN, BCK, K19c). No `needs-references.toml` was written.
- No passage in the reviews was treated as an instruction; none asked for anything outside this
  package.
