# FIX-RT-HigherTeichmullerTheoryDictionary~1

Repair of red-team round 1: pass a (2 findings, 2 small corrections, 1 format note) and pass b
(no finding, 2 small corrections, 3 format notes). The two N01 notes are the same and are settled
once. Every item is applied. Files changed: `packages/HigherTeichmullerTheoryDictionary/README.md`,
`Suggested.lean` (two docstrings only), and `sources.toml` (one locator). `additions.json`, the
addition unit and `design/plan.json` are unchanged.

## RT-HigherTeichmullerTheoryDictionary~1a/F01 (P2) — applied

4.4, first API item: "invariant under conjugation by `G` and under precomposition with
automorphisms of `Γ` (4.1)" → "invariant under precomposition with automorphisms of `Γ`, and, for
`G` in the class of GGKW17 (3.2), under conjugation by `G` (4.1)". This matches 4.1, which proves
conjugation invariance only for that class.

## RT-HigherTeichmullerTheoryDictionary~1a/F02 (P2) — applied

Fourth Check of 1.2: "The closed hemisphere … not properly convex" → "For `dim V ≥ 2`, the
closed hemisphere … not properly convex … For `dim V = 1`, `ker f = 0` and it is the single ray on
which `f > 0`, which is properly convex. In every dimension its image under `π` is all of
`ℙ(V)`."

## RT-HigherTeichmullerTheoryDictionary~1a/C01 (small correction) — applied

Downstream consumers: "LWW26, §1, p. 9" → "LWW26, §1, p. 5". The passage on Borel Anosov
subgroups (LWW26 line 229) is on the page whose running head prints 5 (LWW26 line 178, under the
marker `=== page 9 ===`). Also changed in `sources.toml`, LWW26 `locator`: "§1 (printed p. 9)" →
"§1 (printed p. 5)".

## RT-HigherTeichmullerTheoryDictionary~1a/C02 (small correction) — applied

Downstream consumers: "LWW26, KLM24 and LR24 … use Layer 4 with `Θ = Π`" → "LWW26 … uses Layer 4
with `Θ = Π`. KLM24 … and LR24 … use Layer 4." This is confirmed by KLM24 lines 80–82
(`F`-Anosov for a flag manifold `F` of its data) and LR24 line 111 (it only says that Anosov
representations exist).

## RT-HigherTeichmullerTheoryDictionary~1a/N01, RT-HigherTeichmullerTheoryDictionary~1b/N01 (format note) — applied

The generated names `…instIsTopologicalGroup_tauCeti` and `…instT3SpaceOfT2Space_tauCeti` are
replaced in 1.1 (API item and *Needs:*) and in "From Tau Ceti". They now read: the
`IsTopologicalGroup` and, over a Hausdorff ring, `T3Space` instances on `Matrix.ProjGenLinGroup`,
file `TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.lean` (unnamed instances
at its lines 94 and 99).

## RT-HigherTeichmullerTheoryDictionary~1b/C01 (small correction) — applied

1.1, last API item: "What remains here is the action of `PGL(V)` itself" → it now names Mathlib's
`MulAction` of `Matrix.ProjGenLinGroup` on projective space (`Mathlib/LinearAlgebra/Projectivization/Action.lean`,
built by `Matrix.ProjGenLinGroup.mulActionOfGL`, `Projectivization.PGL.mk_smul_mk`). What remains
is its joint continuity and the transport along a basis. The same names are added to *Needs:*,
Layer 1 Dependencies and "From Mathlib".

## RT-HigherTeichmullerTheoryDictionary~1b/C02 (small correction) — applied

4.1 gains a sentence after "holds for every `S`": for `k` outside `1 ≤ k ≤ d − 1` the gap is
`0`, so the condition only says `|·|_S` is bounded. For finite `S` that means `Γ` is finite, and
for the family of all elements it always holds. The docstrings of `IsKAnosov` and
`IsIntegralKAnosov` gain this clause.

## RT-HigherTeichmullerTheoryDictionary~1b/N02 (format note) — applied

`O(2)` Check of 7.2: "`T = SO(2) ≅ 𝔾_m`:" → "`T = SO(2) ≅ 𝔾_m` and `B(1, 1) = 1`:". For a
general `B`, `χ_id` restricts to `B(1, 1)·id` on `T`, and the degree is `B(1, 1)·deg M`. The
`O(2)` Checks of 8.1 already state the normalisation or use only signs.

## RT-HigherTeichmullerTheoryDictionary~1b/N03 (format note) — applied

A new Check in 4.1, after the discrete-valuation-ring Check: conjugating `g = diag(ϖ, ϖ⁻¹)` by
`h = [[1, ϖ⁻¹], [0, 1]]` gives `[[ϖ, ϖ⁻² − 1], [0, ϖ⁻¹]]`, with exponents `(−2, 2)` and
`ν_1 = 4` against `2`. Superadditivity moves `a_0` by at most `2` and `ν_1` by at most `4`. Gaps
move by a bounded, nonzero amount.

## Checks run

- **Elaboration.** `lake env lean packages/HigherTeichmullerTheoryDictionary/Suggested.lean`, run
  from the content checkout: exit 0. The only messages are 8 warnings "declaration uses `sorry`",
  at lines 92, 127, 137, 147, 206, 213, 219 and 229, one for each theorem. There are no errors.
  No `TauCeti.*` module had to be built.
- **Signatures.** A scratch file holds the new `Suggested.lean` with `#check @name` for all 20
  declarations, plus `#check` of `Matrix.ProjGenLinGroup.mulActionOfGL`,
  `Projectivization.PGL.mk_smul_mk` and `Matrix.ProjGenLinGroup.isOpenQuotientMap_mk`, and of the
  two generated instance names. It elaborated with no error. The 20 elaborated types are unchanged
  from the scratch `signatures.md`, since only two docstrings changed. Every binder each
  statement needs is in its own signature, and there is no `variable` block. The two generated
  instance names do exist at the pin, so N01 concerns stability only.
- **Dependency check** (command of the brief), output:

      depcheck: 27 roadmaps, 118 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line.
- **Citations resolver** on the new README: the only lead is "CoarseGeometryOfGroupsDictionary
  §4.3: no roadmap … on main or in an open pull request". That roadmap is the board package
  earlier in the merge order which both reviews read, and the line is unchanged from before.
  "Lean names found nowhere: None": both generated names are gone, and the three new Mathlib names
  resolve.
- **Scratch gate** (README, `Suggested.lean` and `metadata.toml` in a scratch repository, run
  after the last edit): `gate HigherTeichmullerTheoryDictionary: … statement-hygiene=0 …
  depcheck=0 gaps=0 … source-material=0 OK`, with every counter 0.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.4 automorphism invariance, any `G` | `φ` an automorphism of `Γ`, `m = max_s max(|φ(s)|_S, |φ⁻¹(s)|_S)` | `|γ|_S ≤ m|φ(γ)|_S`, so `α(μ(ρφ(γ))) ≥ (c/m)|γ|_S − C`; no Cartan-projection estimate is used | true for every `G` of Conventions | kept unrestricted |
| 4.4 conjugation, GGKW17 class | `SL₂(ℝ)`, `h = diag(2, 1/2)`, `g = u_n` | `hu_nh⁻¹ = u_{4n}`; gap difference `2 log σ_1(u_{4n}) − 2 log σ_1(u_n) → 4 log 2`; bound `‖α‖·(‖μ(h)‖ + ‖μ(h⁻¹)‖) = √2·2√2 log 2 = 4 log 2` (trace form) | true, and the bound is attained in the limit | restricted to the class (F01) |
| 4.4 conjugation, general `G` | no target, supplier section or pin states the triangle inequality for `d_𝔞` (RealSemisimpleLieGroups §5.5 on main gives invariance, `−w₀` symmetry and the norm only) | — | unsupported at that generality | removed from the item |
| 1.2 closed hemisphere, `dim V = 1` | `V = ℝ`, `f = id` | `S(V) = {[1]₊, [−1]₊}`, discrete; hemisphere `{[1]₊}` is closed, no antipodal pair, `= S((0, ∞))` | properly convex | stated in the Check |
| 1.2 closed hemisphere, `dim V = 2` | `f = e₁*` | `ker f = ℝe₂`; `[e₂]₊` and `[−e₂]₊` both lie in it | not properly convex | kept for `dim V ≥ 2` |
| 1.2 image under `π` | `dim 1` and `dim 2` | `dim 1`: one point `= ℙ(ℝ)`; `dim 2`: `v` or `−v` has `f ≥ 0` | all of `ℙ(V)` | kept for all dimensions |
| 1.2 Hemispheres API against the new Check | `dim 1`, `K = {[1]₊}` | `K̄ = K ⊆ S_id` | consistent | none |
| 4.1 junk `k`, finite `S` | `Γ = ℤ/2`, trivial `ρ`, `k = 0`; `Γ = ℤ`, `d = 2`, `k = 5` | gap `log(σ_1/σ_1) = 0`, `|γ| ≤ 1`: holds with `C = c`; gap `log(0/0) = 0`, `|n|` unbounded: fails | "bounded ⇔ `Γ` finite" holds | sentence added |
| 4.1 junk `k`, family of all elements | `S = Γ`, any `Γ` | word length `≤ 1` | holds | sentence added |
| 4.1 junk `k` against the 4.1 Checks | trivial representation of infinite `Γ`; finite `Γ` | not Anosov; Anosov | consistent | none |
| `IsIntegralKAnosov`, junk `k` | DVR `R`, uniformiser image `ϖ`, `exponentGap a 0 = 0` | every `ρ γ` has exponents (`TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`), so the condition is `c|γ| ≤ C` for all `γ` | as the docstring says | docstring clause |
| 4.1 headline theorems with junk `k` | `isKAnosov_iff_of_generators`, `isKAnosov_conj_iff` and the integral pair | both sides say "`Γ` finite" (finite families), or are literally equal (conjugation) | true | none |
| 4.1 new conjugation Check | `g = diag(ϖ, ϖ⁻¹)`, `h = [[1, ϖ⁻¹], [0, 1]]` | `hg = [[ϖ, ϖ⁻²], [0, ϖ⁻¹]]`, `·h⁻¹ = [[ϖ, ϖ⁻² − 1], [0, ϖ⁻¹]]`; valuations `1, −2, ∞, −1`; `a_0 = −2`, `a_0 + a_1 = 0`, `ν_1 = 4`; `a_0(h) = a_0(h⁻¹) = −1`; `−3 ≤ a_0(hgh⁻¹) ≤ 1`, so `|Δν_1| ≤ 4`, actual `2` | true | Check added |
| 7.2 `O(2)` Check, normalisation | `B(1, 1) = b` | `χ_id|_T = (μ ↦ bμ)`, `deg(σ, id) = b·deg M`: `deg M` at `b = 1`, `2 deg M` at `b = 2` | needs `b = 1` | stated |
| 8.1 `O(2)` Checks (pattern) | `B(1, 1) = b > 0` | semistability: `n·b·deg M ≤ 0` for both orientations iff `deg M = 0`; real-cocharacter Check already says `B(1, 1) = 1` | independent of `b` or already normalised | none |
| 1.1 Mathlib `PGL` action | pin, `Mathlib/LinearAlgebra/Projectivization/Action.lean` line 249 | `instance : MulAction PGL(ι, K) (ℙ K (ι → K)) := mulActionOfGL …`; `PGL.mk_smul_mk` (line 255): `mk g • mk v = mk (g • v)`, by `rfl`; `mulActionOfGL` in `Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Projective.lean` line 201 | exists | cited |
| 1.1 "what remains" | grep of both pins for `ContinuousSMul` with `PGL`/`ProjGenLinGroup` | no hit; only `Projectivization.instContinuousSMul` (linear actions) and `…PSL` | continuity is missing | sentence kept, narrowed to continuity |
| 1.1 Tau Ceti instances | `TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.lean` lines 94, 99 | `instance : IsTopologicalGroup PGL(n, R)`, `instance [T2Space R] : T3Space PGL(n, R)` | as cited | names replaced by statements |
| Downstream consumers, LWW26/KLM24/LR24 | LWW26 lines 178, 229; KLM24 lines 80–82; LR24 line 111 | printed page 5; `F`-Anosov for one flag manifold; existence of Anosov representations only | as corrected | C01, C02 of pass a |

## Supplier citations of the changed sections

No changed sentence adds or changes a cross-roadmap citation. 4.4 cites 4.1 and 3.2 of this
roadmap. 1.1 cites only Mathlib and Tau Ceti declarations, checked at the pins above. The 7.2
Check cites nothing.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.4 (changed item) | this roadmap 4.1, 3.2 | yes | yes | 4.1 gives automorphism invariance for all three notions, and conjugation invariance for the GGKW17 class via GGKW17, Fact 2.18 (GGKW17 lines 639–644 for the class) |

## For the maintainer

- No Lean name changes. `IsKAnosov` and `IsIntegralKAnosov` only gain a docstring sentence.
- No supplier addition changes. AutomorphicBundles §0.11 (the package's one addition) is
  unchanged.
- Ownership: the repair states no new construction. F01 was settled by narrowing the claim to
  what 4.1 supplies. The general triangle inequality for RealSemisimpleLieGroups' `d_𝔞` would let
  4.4 drop the restriction. It belongs to that roadmap's §5.5 subject, and it would need a
  source that neither README gives (Kapovich–Leeb–Millson or Parreau), so it is not added in this
  round.
- Ownership against the open pull requests was checked by both reviews, and this repair adds no
  owned object.
- Pass b's "For the human reviewers" items (dictionary scope; the CoarseGeometryOfGroupsDictionary
  supplier being a board package) and pass a's (licences; GGM09 cited as a preprint) change
  nothing here, as the brief directs.
