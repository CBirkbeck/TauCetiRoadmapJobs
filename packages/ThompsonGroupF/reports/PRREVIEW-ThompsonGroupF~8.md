# Review of ThompsonGroupF (pull request #7280 at 4cd81a7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 227 changed lines since `7bd4391`. Both findings of the previous review are repaired: §§4.3 and 4.5 no longer cite a roadmap that is not on `main`, and `Suggested.lean` now states the relations, both presentations, the normal form, the wreath product, exponential growth and non-hyperbolicity. Every changed statement was recomputed, the new definitions were compared with Mathlib at the pin and with the two supplier roadmaps on `main`, and the file elaborates with `sorry` as its only warning. There are no findings, one small correction and no format notes. No source could be read legally, so the locators stay with the human reviewers, together with one question on the suppliers of AsymptoticDimension §4.3.

## C01 — §4.5 applies AsymptoticDimension §4.3 to the hyperbolic groups of CoarseGeometryOfGroupsDictionary §4.1 without saying that §4.3 is stated for the same notion

The last sentence of the proof sketch of §4.5 (lines 328–329) reads "If `F` were hyperbolic, AsymptoticDimension §4.3 would make its asymptotic dimension finite", and §4.5 defines "hyperbolic" from CoarseGeometryOfGroupsDictionary §4.1. AsymptoticDimension §4.3 does not cite that section: its *Needs:* line and its contract take the notion from HyperbolicGroups §4.1 (`Group.IsHyperbolic`), so an implementer has to find out whether the two notions agree before the step can be used.

They do. HyperbolicGroups §4.1, read at the head of its open pull request, defines `Group.IsHyperbolic G` by a family `P : Group.Generators G (Fin n)` and a `δ` with the four-point inequality for the distances `P.wordLength (g⁻¹ * h)`, which is the condition of the Dictionary's §§3.1 and 4.1 and of `IsHyperbolicGroup` here. A clause in the sketch would settle it, for example: "(§4.3 is stated for the same four-point condition on a word metric)".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `thompsonSeq` (new; Conventions, §1.2) | `n = 0, 1, 2, 3` | `a`, `a⁻¹⁰ b a⁰ = b` (closed by `simp`), `a⁻¹ b a`, `a⁻² b a²` | equals first formula of §1.2 | none |
| `exists_inv_mul_mul_eq` (§1.2, sample) | `k=0`; `k=n=1`; `x₀⁻¹x₁x₀` on `[0,½]`, `[½,¾]` | `k=0`: `a⁻¹(a⁻⁽ⁿ⁻¹⁾ b aⁿ⁻¹)a = a⁻ⁿ b aⁿ`, holds in any group; `k=n=1` gives `x₁ ≠ x₂`; `t/2 → t`, `t−¼ → t` | true; `k < n` needed; `k ≥ 1` uses `F` | none |
| `infiniteRelators`, infinite presentation (§3.1, sample) | abelianization of the presented group | relators give `yₙ = yₙ₊₁` for `n ≥ 1`, `y₀` free: `ℤ²`, as §4.1 | consistent | none |
| `exists_normalForm_unique` (§3.1, sample) | `g = x₀`, `x₁`, `x₀x₁x₀⁻¹`, `x₀x₂x₀⁻¹`, `1` | `(n;b;a)`: `(0;1;0)`, `(1;(0,1);(0,0))`, `(1;(1,1);(1,0))` normal; `(2;(1,0,1);(1,0,0))` violates at `i=0`; `1`: no `n` with exactly one of `aₙ,bₙ ≠ 0` | Lean order `x₀^b₀⋯xₙ^bₙ·xₙ⁻ᵃⁿ⋯x₀⁻ᵃ⁰` (`i.rev`) matches README; `g ≠ 1` needed | none |
| `twoRelators`, two-relator presentation (§3.2, sample) | relators in `F` | `x₁⁻¹x₂x₁ = x₃`, `x₀x₃x₀⁻¹ = x₂`, so `x₀x₁⁻¹` commutes with `x₂`; same with `x₃, x₄` | true; relators as in README | none |
| `restrictedWreathIntInt` (§4.3, sample) | Mathlib product `a*b = ⟨a.left * (x ↦ b.left (a.right⁻¹ x)), a.right*b.right⟩`; `t δ t⁻¹` | lamp moves from `ofAdd 0` to `ofAdd 1`; conjugates give every finitely supported `left` | closure = finite-support elements; `δ ↦ b`, `t ↦ x₀` well defined | none |
| wreath embedding injective (§4.3) | `x₀ⁿ b x₀⁻ⁿ`, `n = 0, 1, −1, −2`; `x₀ᵐ` against the base | supports in `[¼,½]`, `[⅛,¼]`, `[½,¾]`, `[¾,⅞]`; base elements have slope `1` at `0`, `x₀ᵐ` has `2⁻ᵐ` | injective | none |
| Check: unrestricted product does not embed (§4.3, new) | cardinalities | `ℤ^ℤ` uncountable; `F` countable (finitely many dyadic breakpoints) | true | none |
| `exists_one_lt_pow_le_ncard` (§4.5, sample) | `n = 0`, `1 ≤ n < 2L`, `n ≥ 2L` with `L = 1 + ℓ`, `c = 2^(1/(2L))` | `S⁰ = {1}`: `1 ≤ 1`; `cⁿ < 2 ≤ |S¹|`; `|Sⁿ| ≥ 2^⌊n/L⌋ ≥ 2^(n/(2L))` | true for all `n`; Lean (`n` factors incl. `1`) = README (at most `n` factors) | none |
| sketch of growth (§4.5, new) | `m = 2` | `x₀ b^ε₁ x₀ b^ε₂ = (x₀bx₀⁻¹)^ε₁ (x₀²bx₀⁻²)^ε₂ x₀²` | `2ᵐ` distinct products of length `≤ m(1+ℓ)` | none |
| `IsHyperbolicGroup`, `not_isHyperbolicGroup` (§4.5, sample) | trivial group; `ℤ²` square of side `n`; relabelling against Dictionary §3.1 | trivial group: holds with `Fin 0`, `δ = 0` (elaborated); `ℤ²`: `4n ≤ 2n + 2δ` fails; `y ↔ z` gives the Dictionary's four-point form, same `2δ` | definition is the Dictionary's; statement non-vacuous | C01 |
| `Group.asdim ThompsonF = ⊤` (§4.5) | AsymptoticDimension §4.2 hypothesis | injective `Multiplicative (Fin n → ℤ) →* F` for every `n` is `exists_injective_hom_pi_int`; `Group.FG` from §2.3 | supplied | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | AsymptoticDimension §4.1 | on `main` | yes: `Group.asdim G : ℕ∞` for a group with `Group.FG G` | |
| 4.5 | AsymptoticDimension §4.2 | on `main` | yes: injective `Multiplicative (Fin n → ℤ) →* G` for every `n` gives `Group.asdim G = ⊤` | |
| 4.5 | AsymptoticDimension §4.3 | on `main` | yes: a hyperbolic group has finite asymptotic dimension; its notion is `Group.IsHyperbolic` of HyperbolicGroups §4.1, the same four-point condition | C01 |
| 4.5 | CoarseGeometryOfGroupsDictionary §4.1 | on `main` | yes: hyperbolic when the word metric of some finite generating set is Gromov hyperbolic (§3.1, four-point form with `2δ`) | |

- Previous findings. R01, repaired: the *Needs:* lines now read "§§1.2, 4.2; Mathlib `IsMulTorsionFree`, `RegularWreathProduct`, `Subgroup.closure`" and "§§2.3, 4.3; AsymptoticDimension §§4.1–4.3; CoarseGeometryOfGroupsDictionary §4.1; Mathlib …"; LamplighterGroups, GrowthOfGroups and HyperbolicGroups occur nowhere in the folder. R02, repaired: the four presentation statements are in `Suggested.lean`, and the docstring's "not stated" list names a missing carrier for each entry.
- Source locators checked against the text: 0 (see Not verifiable). The change adds no locator. All twelve sampled sections have a row or lie in untouched text (§§1.1, 2.1, 2.2, 2.3, 4.1, 4.2, 4.4), which the change affects only through `exists_closure_eq_top`, unchanged.
- Library declarations opened at the pin: `Group.Generators` (`Mathlib/GroupTheory/Generators.lean`), `Group.Generators.wordLength`, `wordLength_inv` (`Mathlib/Geometry/Group/WordMetric.lean`), `RegularWreathProduct`, its `Mul` instance and `inl` (`Mathlib/GroupTheory/RegularWreathProduct.lean`), `Mathlib/Algebra/Order/Group/End.lean`; no asymptotic dimension, hyperbolic-group predicate or growth notion in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 4 of 4 on `main`; HyperbolicGroups §4.1 read at its open head for C01.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration: 15 `sorry` warnings and nothing else; no `set_option`, no sorried data. The elaborated types of the 12 new declarations were compared with the README; the file has no section variables.
- One-tactic probe on all 15 sorried theorems (`rfl`, `simp`, `infer_instance`, `trivial`, `aesop`): none closes.
- Record: no layer, section or item of the README at the merge base is removed or renumbered; no change outside the pull request's own folders; `metadata.toml` keeps `core = true`. The description's account of this folder (seven statements, five definitions, the new supplier) agrees with the head.
- Downstream use: "`F` is presented by `x₀`, `x₁` and two relators", 4 clauses: `F` → §1.1 `ThompsonF`; `x₀`, `x₁` → `x0Fun`, `x1Fun`; the relators → `twoRelators`, Mathlib `PresentedGroup`; the isomorphism → `exists_presentedGroup_twoRelators_mulEquiv`.

Overlap check: read LamplighterGroups, RightAngledArtinGroups, DehnFunctions, GrowthOfGroups, HyperbolicGroups, EndsOfGroups, AsymptoticDimension, CoarseGeometryOfGroupsDictionary. Restricted wreath products in general stay with LamplighterGroups and growth with GrowthOfGroups (open); this roadmap states only the instance `ℤ ≀ ℤ` and a counting statement for `F`. Hyperbolic groups are owned by CoarseGeometryOfGroupsDictionary §4.1, whose definition §4.5 restates and cites. Nothing is owned twice.

Source independence: changed passages only. 8 changed passages (wreath item, growth item and sketch, hyperbolicity item, naming sentences, scope and contract lines, module docstring, new docstrings) compared with 0 sources: none of the 3 could be read. The passages are definitions on Mathlib carriers and a counting argument written for this text. Largest share: clayMargalit17, 12 of 22 locators. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Thompson's group `F` is the standard test case for the amenability of finitely presented groups without free subgroups of rank two (README, Downstream consumers). Its presentations, normal form and simple commutator subgroup are those of Cannon, Floyd and Parry (1996), and its lack of free subgroups is due to Brin and Squier (1985), as the README cites them.

Scope: mainstream mathematics — geometric group theory; the change adds no section, target or source. Headlines: Cannon–Floyd–Parry, Enseign. Math. 42 (1996) (journal archive's record reached, text behind a login); Brin–Squier, Invent. Math. 79 (1985); Clay–Margalit (eds.), Princeton University Press (2017), as cited.

## Not verifiable

- clayMargalit17, every locator: no legal copy of the book was found.
- cannonFloydParry96, every locator, among them Theorem 3.4 in the new docstring of the two-relator presentation: the journal archive's copy of volume 42 (1996) requires a login, and no other legal copy was found.
- brinSquier85, Theorem 3.1: the publisher's copy is paywalled.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 carries 12 of 22 locators and could not be read, so neither the wording nor the arrangement was compared with it. No locator of cannonFloydParry96 or brinSquier85 was checked.
- §4.5 now rests on AsymptoticDimension §§4.1–4.3, on `main`. Those sections in turn need QuasiIsometries, EndsOfGroups and HyperbolicGroups (`TauCetiRoadmap/AsymptoticDimension/README.md`, lines 349 and 359), none of which is on `main`.
