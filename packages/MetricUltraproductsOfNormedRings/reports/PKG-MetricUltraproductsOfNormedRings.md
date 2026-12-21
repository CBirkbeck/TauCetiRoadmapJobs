# Package report: PKG-MetricUltraproductsOfNormedRings

## What this run did

This run expands the accepted design into the package. The design was accepted by REV-DESIGN~2 with 0 findings, no small corrections and no format notes. The plan was not changed: 6 layers and 33 targets, no gaps, no supplier additions.

Pins and content:

- content main 8c9484b;
- Mathlib 9a422c5;
- Tau Ceti f98bd9c.

**Files.**

- **Written.**
  - `packages/MetricUltraproductsOfNormedRings/README.md`: the design README in package form. Every target, Check and worked example of the design is kept.
  - `packages/MetricUltraproductsOfNormedRings/Suggested.lean`: 11 headline theorems and 2 definitions with their closedness instances.
  - `packages/MetricUltraproductsOfNormedRings/metadata.toml`: `topic = "math.FA"` and `core = true`, as for BanachSpaceTheory on main. Functional analysis is analysis, a core area.
  - `packages/MetricUltraproductsOfNormedRings/additions.json`: `{"additions": []}`, since the plan declares no supplier statement.
- **Unchanged.**
  - `packages/MetricUltraproductsOfNormedRings/sources.toml`: no new source is cited. The Lean docstrings cite HEI80, HL22, FHS10 and GLG22 only for sections already in their `cited_for` lists.
  - `design/plan.json`, `design/README.md`, `design/review.json`.
- **Not written.** No `needs-references.toml`: every cited source is in the manifest and certified.

## Headline theorems

Ten headlines were listed before the Lean file was written. The adversarial pass then showed that the p-basis transfer is statable at the pins (below), which makes eleven. All of them are stated.

| headline (README section) | Lean | status |
| --- | --- | --- |
| The norm formula: the quotient norm of the class of a bounded family is limsup along F of its norms (1.2) | `norm_mk_nullAddSubgroup` | stated |
| Completeness when F-most factors are complete (1.4) | `completeSpace_of_eventually_completeSpace` | stated |
| Units of a reduced product of complete normed rings: F-most units with inverses of bounded norm (2.6(a) and (b)) | `isUnit_mk_nullIdeal_iff` | stated |
| Ultraproducts of normed division rings are normed division rings (3.4) | `nontrivial_normMulClass_isUnit_ultraproduct` | stated: nontrivial, multiplicative norm, nonzero elements are units |
| Countable saturation for norm conditions along countably incomplete filters (5.3) | `exists_forall_limsup_le_zero` | stated |
| Centre-nested completeness along countably incomplete filters (5.5(a)) | `exists_forall_dist_le_of_dist_le` | stated |
| Spherical completeness along countably incomplete filters (5.5(a)) | `sphericallyCompleteSpace_of_countablyIncomplete` | stated, with Tau Ceti's `TauCeti.SphericallyCompleteSpace` |
| Ultraproducts of algebraically closed normed fields are algebraically closed (6.1) | `exists_isRoot_ultraproduct` | stated in root form, as `IsAlgClosed.exists_root` reads |
| Spherically complete algebraically closed ultraproducts with value group the positive reals (6.3(a)) | `ultraproduct_isField_sphericallyComplete` | stated |
| Every valued field embeds isometrically in such a field (6.3(b)) | `exists_isometry_sphericallyComplete_isAlgClosed` | stated, for every valued field (see the corrections) |
| Transfer of finite p-bases of bounded distortion to ultraproducts (6.5(c)) | `exists_isPBasis_ultraproduct` | stated |

**Definitions.** These are the only definitions, each with a real body:

- `nullAddSubgroup E F`: the families of Mathlib's `lp E ∞` whose norms tend to 0 along F, as an `AddSubgroup`.
- `nullIdeal B F`: the same families as a Tau Ceti `TwoSidedIdeal` of `lp B ∞` for normed rings.
- Their `IsClosed` instances, both from Tau Ceti's `lp.isClosed_setOf_tendsto_norm`. These are what make the Mathlib quotient norm and Tau Ceti's `TwoSidedIdeal.Quotient.normedRing` apply.

The subgroup is named `nullAddSubgroup`, following Mathlib's names for additive subgroups (Mathlib's own `nullAddSubgroup`, the elements of norm 0, is the additive form of `nullSubgroup`). A first draft called it `nullSubgroup`, and the README and the file were changed together.

**The p-basis headline.** A first draft listed §6.5(c) as not statable. Tau Ceti's `TauCeti.IsPBasis` takes a `Field` instance, and the pins put none on the quotient ring. The adversarial pass found the draft's reason wrong:

- Mathlib's `IsField.toField` builds a field structure from `IsField`, extending the given ring structure.
- So the theorem can conclude `∃ hQ : IsField Q`, together with `ExpChar Q p` and the p-basis property for `hQ.toField`, with no hypothesis that restates §3.4.
- The scratch check `hQ.toField.toMul = inferInstance := rfl` confirms that the multiplication is the quotient ring's.
- The statement elaborates under the defaults, and `#check @` shows the intended type.

It is now stated. The module docstring and the README Conventions bullet "Formal statements" say how the field structure is obtained.

## What the README could not support, and corrections

**What the Lean file could not support as written.** The README states the theorems for seminormed factors and for hypotheses at F-most indices.

- Mathlib's `lp` needs normed factors.
- Its unital ring structure needs `‖1‖ = 1` (`NormOneClass`) at every index.

So the Lean statements are for normed factors at every index. The README supplies the two reductions as statements:

- §1.6, new bullet "Separation quotients": the reduced product of seminormed groups is isometrically isomorphic to that of their metric quotients. For seminormed rings this is a ring isomorphism.
- §1.3, new bullet "Restriction to a member": for S in F, the reduced product along F is isometrically isomorphic to the one along the trace filter on S. The trace preserves ultrafilters and countable incompleteness.

The Conventions bullet "Formal statements" says this. Nothing in the README is unsupported.

**Corrections from the adversarial pass:**

- **6.3(b), a needless hypothesis.** The design stated (b) for nontrivially valued fields only. A trivially valued field L embeds isometrically in the rational function field L(t) with the t-adic norm 2^(−ord_t f). That norm is trivial on L and has norm(t) = 1/2. So (b) holds for every valued field.
  - The README now states (b) for every valued field, with that first step in the route.
  - The Summary's last headline says "every valued field, trivially valued or not".
  - The Check "Nontriviality is needed" is now "Nontriviality is needed in (a)", with the embedding of the trivially valued algebraic closure of 𝔽_p as in (b).
  - The Lean theorem has no nontriviality hypothesis.
- **5.4, a redundant clause.** The centre-nested condition d(c_n, c_m) ≤ r_n for n ≤ m forces r_n ≥ 0 (take n = m). The README says so instead of assuming it, and `exists_forall_dist_le_of_dist_le` has no hypothesis on the radii.
- **6.5(c), a lower bound.** The README's bound C^(−1) ≤ norm(x_(i,j)) ≤ C forces C > 0 when r ≥ 1. The Lean form keeps only the lower bound, since the upper bound holds for members of `lp K ∞`. A literal `C⁻¹ ≤ ‖x j i‖` would be vacuous for C ≤ 0 in Lean, because `(0 : ℝ)⁻¹ = 0` and the inverse of a negative C is negative. So the lower bound is written `∃ c > 0, ∀ i j, c ≤ ‖x j i‖`.
- **5.3, the bound C.** The README assumes C ≥ 0. The Lean statement omits it: for d ≥ 1 the hypothesis forces 0 ≤ C + ε for every ε > 0, and for d = 0 both sides quantify over no coordinate.
- **1.2, the improper filter.** The norm formula holds along the improper filter as well, where both sides are 0. Mathlib's `limsup` along ⊥ in ℝ is the infimum of all of ℝ, which is 0 by convention, and the quotient is trivial. The README notes this and the Lean statement has no properness hypothesis.

**Text added for the package:**

- §1.1: the carrier `nullAddSubgroup E F` and its closedness through Tau Ceti.
- §1.2, §1.4, §2.6, §3.4, §5.3, §5.5, §6.1, §6.3, §6.5: one paragraph each naming the Lean theorem and how its form relates to the README statement.
- §1.6: the "Separation quotients" bullet, and the general cofinite bullet citing Tau Ceti's `lp.c0Ideal` and `lp.norm_mk_c0Ideal`. Two new Checks:
  - "Agreement with the library's `c₀`": along the top filter the null ideal is {0}, while (1/(n+1)) lies in `c₀`;
  - "Seminormed factors": ℝ² with seminorm abs(a).
- §2.1, §2.2, §2.5: routes through Tau Ceti's normed quotient rings, algebras and C*-algebras. §2.5 adds the C*-identity computation for the quotient.
- The Overview, rewritten to the brief's shape:
  - four headline bullets with their hypotheses;
  - neighbours;
  - a layer guide;
  - 495 words, with no Lean names or locators.
- Scope and the supplier contracts: the Tau Ceti items above, BanachSpaceTheory §1.3 and MotivesAndAlgebraicCyclesPartII §0.4 (see the duplication sweep).
- Wrapped code spans fixed in §§5.1 and 6.5.

## Review notes applied (REV-DESIGN)

REV-DESIGN~2 has no findings, small corrections or format notes. It records four source issues in GLG22:

- two misprints, §2.1 and the proof of Fact 2.1(a);
- two errors, the proofs of Fact 2.1(b) and (c).

The README does not rely on any of them:

- §1.3 uses bounded families;
- §5.5 derives completeness and spherical completeness from §§5.3–5.4, not from the GLG22 proof;
- GLG22 is cited for the statements only, in their own setting.

No text change was needed for them.

## Notions moved down from later roadmaps

None.

## Duplication sweep and ownership

Nothing was deleted: no target of the design has another owner. The library items found are cited and built on, not restated.

**Tau Ceti at the pin:**

- `lp.c0Ideal`, `lp.isClosed_c0Ideal` and `lp.norm_mk_c0Ideal`: the cofinite filter, normed rings, and the limsup formula.
  - The README keeps §1.2 because it is the formula along every filter and for seminormed groups.
  - The Lean carrier agrees with Tau Ceti's: a scratch proof gives `nullIdeal B cofinite = lp.c0Ideal B`.
  - The §1.6 bullet cites these names.
- `lp.isClosed_setOf_tendsto_norm`: closedness along any filter. It proves both `IsClosed` instances.
- `TwoSidedIdeal.Quotient.nonUnitalNormedRing`, `normedRing`, `normedCommRing`, `normedAlgebra` and `nonUnitalCStarAlgebra`: the normed quotient structures. §§2.1, 2.2 and 2.5 route through them and do not restate them.
- `TauCeti.SphericallyCompleteSpace` and `TauCeti.IsPBasis`: cited as the carriers of §5.4/§5.5 and §6.5.

**Mathlib at the pin:**

- `Filter.Germ` and `Filter.Product` give no normed structure.
- `FirstOrder.Language.Ultraproduct` is first-order only.
- Neither is a duplicate; both are in the contracts as before.

**Roadmaps on main.** The README now cites two boundary sections:

- BanachSpaceTheory §1.3: Banach limits and the quotient norm of 1 in ℓ∞/c₀, a case of §1.2.
- MotivesAndAlgebraicCyclesPartII §0.4: bounded products of algebraically closed Banach fields. Their residue fields at non-principal ultrafilter points are ultraproducts, to which §6.1 applies.

Neither states a target of this roadmap.

The closest roadmaps on main by vocabulary state none of this roadmap's targets:

- MeasurableCardinalsAndUltrapowers: set-theoretic ultrapowers;
- PadicFunctionalAnalysis: spherically complete base fields, no ultraproducts;
- SaturationAndQuantifierElimination: first-order saturation.

**Open pull requests.** Ownership was checked against the open roadmap pull requests through `roadmaps grep` over main and the open heads, and through `scratch/overlaps.md`:

- **"metric ultraproduct", "ultraproduct of normed", p-bases with ultraproducts:** no match anywhere.
- **"reduced product":** other senses only:
  - James reduced products (DGFloerPartII on main);
  - reduced crossed and free products of C*-algebras (#6798);
  - reduced paths and words (#2221 and others).
- **"countably incomplete":** only LengthSpacesAndPointedLimitsDictionary (#6314), which is cited, and ContinuousRankLatticesAndFiltrationsPartII (#7002). The latter's rescaled ultralimits of Hadamard spaces are other objects, named in Scope without a Needs line or contract row.
- **The Lean names:** `roadmaps grep --lean-only` for `nullAddSubgroup`, `nullIdeal` and this roadmap's name finds no match. Mathlib's `nullAddSubgroup` (in `Mathlib/Analysis/Normed/Group/NullSubmodule.lean`) is a different object, the elements of norm 0, in the root namespace. This file's declarations are in `TauCetiRoadmap.MetricUltraproductsOfNormedRings`.
- **`overlaps.md`:**
  - no open pull request changes this roadmap;
  - no open pull request drops an id this README cites;
  - no cited id is defined only by an open revision;
  - the results-and-headings list is empty.
- **The closest open roadmaps by vocabulary:** ContinuousRankLatticesAndFiltrationsPartII, LengthSpacesAndPointedLimitsDictionary, MeasurableCardinalsAndUltrapowers (#7280), ContinuousRankLatticesAndFiltrations and RealisationOfMatrixRankFunctionals. Their scopes were read; each owns its own objects, and the README's Scope names the boundaries.

## Supplier citations

Every cited section exists at the copy named:

- DerivedDeRhamCohomology and PadicDifferentialEquationsAndRigidCohomology on main;
- LengthSpacesAndPointedLimitsDictionary at the head 53b7c0e of its open pull request #6314.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.7 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes | ultralimits of pointed pseudometric spaces; the metric ultraproduct is the case (E_i, 0) |
| 5.5 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes | completeness of ultralimits along countably incomplete ultrafilters, compared through §3.7 |
| 6.5 | DerivedDeRhamCohomology §0.23 | yes | yes | p-bases of a field of characteristic p |
| 6.5 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes | yes | valuation p-bases |

Boundary mentions in Scope and ownership (no Needs line, no contract row) were checked at their copies:

- SaturationAndQuantifierElimination §0.4, MeasurableCardinalsAndUltrapowers §1.1, CStarAlgebras §5.4, CStarClassification §5.1, VonNeumannAlgebras §13.2 and Layer 12, SchattenClassesAndSchurMultipliers §6.4, ArcTopologyAndDescent §3.6, BanachSpaceTheory §1.3 and MotivesAndAlgebraicCyclesPartII §0.4: on main.
- ContinuousRankLatticesAndFiltrations §§11.4–11.5: at #6941.
- ContinuousRankLatticesAndFiltrationsPartII §6.2: at #7002.

**Merge order.** LengthSpacesAndPointedLimitsDictionary is an open pull request (#6314) at merge order 506, right before this roadmap (507). It must merge first, and the pull request that carries this package depends on it.

## Adversarial pass

Every statement written or changed in this run was tested. The values are computed by hand, or in Lean where marked "(Lean)"; the Lean checks were run in a scratch copy, not in the package.

| statement | instances tried | computed values | result | change |
| --- | --- | --- | --- | --- |
| `nullAddSubgroup`, `nullIdeal` (1.1, 2.1) | cofinite, ⊥ and ⊤ on ℕ | (Lean) `nullIdeal B cofinite = lp.c0Ideal B`; (Lean) every a lies in `nullIdeal B ⊥`; along ⊤ on a nonempty index set a family is null iff it is 0, so (1/(n+1)) is null along cofinite but not along ⊤ | right carrier | none |
| `norm_mk_nullAddSubgroup` (1.2) | ℝ along cofinite: 1/(n+1), (−1)^n, 1 + 1/(n+1); pure i₀; ⊤; ⊥ | 0 and 0; 1 and 1 (every null y has sup abs(x − y) ≥ 1, y = 0 gives 1); sup norm 2 but quotient norm 1 = limsup; norm of x i₀ on both sides; null subgroup {0}, both sides the sup norm; (Lean) `limsup (fun _ ↦ 5) ⊥ = 0`, and the quotient is trivial | true along every filter | README notes the case ⊥ |
| `completeSpace_of_eventually_completeSpace` (1.4) | pure i₀ with E i₀ = ℚ; pure i₀ with E i₀ = ℝ and ℚ elsewhere; ⊥ | quotient ≅ ℚ, not complete, hypothesis false; quotient ≅ ℝ, complete, hypothesis true at F-most but not every index; trivial quotient, hypothesis vacuous | "F-most" is the right hypothesis | none |
| §1.3 restriction (new bullet) | cofinite on ℕ, S the even numbers | limsup along F of the norms equals limsup along the trace on S, since S ∈ F; the trace is the cofinite filter of S; n restricted to S still tends to infinity | true | new |
| §1.6 separation quotients (new bullet and Check) | ℝ² with seminorm abs(a) | metric quotient ℝ by (a, b) ↦ a; [(a_i, b_i)] ↦ [a_i] has norm limsup abs(a_i) on both sides; the lift of a bounded (a_i) is (a_i, 0) | true | new |
| `isUnit_mk_nullIdeal_iff` (2.6) | ℝ along cofinite: 1/(n+1), 1 + 1/(n+1), the indicator of the even numbers; ⊥; ℝ[t] with sup norm on [0, 1], x = 1 − t/2 | class 0 and inverses n + 1 unbounded: false and false; inverses (n+1)/(n+2) ≤ 1: true and true; an idempotent other than 0 and 1, units only at odd n: false and false; zero ring: true and true; b_n = Σ_(k<n) (t/2)^k has norm < 2 and ‖x b_n − 1‖ = 2^(−n), so the class is a unit while no x_n is | true; completeness is needed for ⇒ | none |
| `nontrivial_normMulClass_isUnit_ultraproduct` (3.4) | principal ultrafilter; cofinite (not an ultrafilter); [x] with lim norm a > 0 | ≅ K i₀; along cofinite the indicator e of the even numbers has e(1 − e) = 0 with e and 1 − e nonzero; inverse class bounded by 2/a on a member of U | ultrafilter needed and sufficient | none |
| `exists_forall_limsup_le_zero` (5.3) | principal ultrafilter at 0 with E_0 = ℓ²; cofinite with E_i = ℓ²; ⊥; d = 0 | Φ_m(y) = abs(‖y‖ − 1) + abs⟨y, e_m⟩, C = 1: e_(k+1) solves the first k + 1, no unit vector solves all, and no n : ι → ℕ tends to infinity along a principal ultrafilter; along cofinite x_i = e_(i+1) gives Φ_m(x_i) = 0 for i ≥ m and class norm 1; along ⊥ every limsup is 0 and hfin forces C ≥ 0 when d ≥ 1; d = 0 is the real-number statement | true; countable incompleteness needed | `0 ≤ C` omitted (implied) |
| `exists_forall_dist_le_of_dist_le` (5.4, 5.5) | ℚ at a principal ultrafilter; ℚ along cofinite; ⊥ | q_n the binary truncations of √2, r_n = 2^(−n): abs(q_n − q_m) ≤ 2^(−n), common point would be √2; along cofinite y = [(q_i)_i] has dist(y, [q_n]) = limsup abs(q_i − q_n) ≤ 2^(−n); along ⊥ dist = 0 ≤ r_n by hc n n | true; hypothesis on F needed | `0 ≤ r n` dropped (from n = m) |
| `sphericallyCompleteSpace_of_countablyIncomplete` (5.5) | ℚ at a principal ultrafilter; ⊥ | ℚ is not complete, so not spherically complete (`TauCeti.SphericallyCompleteSpace.completeSpace`); a one-point space is | true; hypothesis needed | none |
| `exists_isRoot_ultraproduct` (6.1) | ℝ; ℂ with the usual norm; p = 1; p = 0 | X² + 1 over an ultrapower of ℝ: abs(x_i² + 1) ≥ 1, no root, and hK fails; ℂ: archimedean factors allowed; degree 0, no root, excluded by hp; degree ⊥ ≠ 0 and every z is a root | true; hp needed | none |
| `ultraproduct_isField_sphericallyComplete` (6.3(a)) | ℂ_p at a principal ultrafilter; along the hyperfilter; trivially valued algebraic closure of 𝔽_p; ℂ | value group p^ℚ, so 2 is no norm for p odd, and hU fails; r = lim_U p^(q_i) with q_i → −log_p r; norms only 0 and 1, and the nontriviality hypothesis fails; norm(1 + 1) = 2 > 1, and the ultrametric hypothesis fails | every hypothesis needed | none |
| `exists_isometry_sphericallyComplete_isAlgClosed` (6.3(b)) | ℚ_p; 𝔽_p with the trivial norm | ℚ_p ⊂ ℂ_p ⊂ the ultrapower of ℂ_p along the hyperfilter; 𝔽_p ⊂ 𝔽_p(t) with norm(t) = 1/2 and norm(c) = 1 for constants c ≠ 0, then the nontrivial case | true without nontriviality | hypothesis dropped; README (b) generalised |
| `exists_isPBasis_ultraproduct` (6.5(c)) | 𝔽_p((t)), x_i = t^(1+ip); r = 0; a < 1; C ≤ 0 in the README's form | p-bases of distortion 1 with norms 2^(−(1+ip)) → 0, so [x] = 0 and no p-basis, while hlow fails; r = 0: the ultraproduct of perfect fields is perfect ([y] = [z]^p with norm(z_i) = norm(y_i)^(1/p)), and ha at y = 1 forces a ≥ 1; a < 1 contradicts ha at y = x^e; C ≤ 0 makes C⁻¹ ≤ norm vacuous in Lean, hence `∃ c > 0` | true; lower bound needed | new theorem |
| Summary headlines | the four bullets against §§1.2, 1.4, 2.6, 3.4, 5.3, 5.5, 6.1, 6.3 | each states the hypotheses of its section: F-most completeness, norm of 1 at most 1, countable incompleteness, nontrivially valued algebraically closed factors | consistent | 6.3(b) wording |

**Context.** Each elaborated type carries what its statement needs (see the `#check @` pass):

- `[∀ i, NormOneClass (B i)]` and `hB` in 2.6;
- the ultrafilter in 3.4, 6.1 and 6.3;
- `hF` or `hU`, the countable incompleteness, in 5.3, 5.5 and 6.3(a);
- `[Fact p.Prime]`, `[∀ i, ExpChar (K i) p]` and `hlow` in 6.5(c).

## Elaboration

`lake env lean` on `packages/MetricUltraproductsOfNormedRings/Suggested.lean`, run from the content checkout at the pins, exits 0. It prints exactly 11 warnings, each "declaration uses `sorry`", and no other message:

```
Suggested.lean:72:8: warning: declaration uses `sorry`
Suggested.lean:79:8: warning: declaration uses `sorry`
Suggested.lean:123:8: warning: declaration uses `sorry`
Suggested.lean:136:8: warning: declaration uses `sorry`
Suggested.lean:151:8: warning: declaration uses `sorry`
Suggested.lean:168:8: warning: declaration uses `sorry`
Suggested.lean:178:8: warning: declaration uses `sorry`
Suggested.lean:189:8: warning: declaration uses `sorry`
Suggested.lean:200:8: warning: declaration uses `sorry`
Suggested.lean:216:8: warning: declaration uses `sorry`
Suggested.lean:228:8: warning: declaration uses `sorry`
```

**Imports.**

- Mathlib: `Analysis.Normed.Lp.lpSpace` and `FieldTheory.IsAlgClosed.Basic`.
- Tau Ceti: `Analysis.Normed.Lp.VanishingAtInfinity`, `Analysis.Normed.Ring.TwoSidedIdeal`, `FieldTheory.Frobenius.PBasis` and `Topology.MetricSpace.SphericallyComplete`.
- Building them: the Tau Ceti object files of `VanishingAtInfinity` and `SphericallyComplete`, and of `C0Ideal` for a scratch test, were missing and were built with `lake build <module>` from the content checkout. No other build command was run.
- Form: the file has no `set_option`, no `lemma`, no sorry'd data, no `letI` and no import of another roadmap.

**`#check @` pass.** A scratch copy with `#check @` for all 15 declarations elaborates with the same 11 sorry warnings and no error. It also checks the library names the README adds: `IsField.toField`, `TauCeti.pMonomial`, `TauCeti.IsPBasis.finite_iff_finiteDimensional`, `CharP`, `IsAlgClosed.exists_root`, `Filter.comap` and the Tau Ceti quotient instances.

Each elaborated type was compared with its README statement:

- Every theorem takes its binders in its own signature. The only section variable is `ι`, which every statement mentions, so no hypothesis is lost.
- The index type and the factors live in separate universes.
- In 6.3(b) the field `M` lives in the universe of `L`.
- The pass itself changed nothing. Three later changes were re-checked here:
  - the hypothesis dropped in 6.3(b);
  - the form of the lower bound in 6.5(c);
  - the rename to `nullAddSubgroup`, which inside this namespace resolves to the file's own declaration.

**Padding probe.** In a scratch copy, each `sorry` was replaced by `first | rfl | infer_instance | (simp; done) | sorry`. All 11 theorems still report `sorry`, so no theorem closes by one tactic.

## Checks

**Dependency check**, as given in the brief:

```
depcheck: 64 roadmaps, 230 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Section check**, as given in the brief:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Full gate.** It was run on a scratch shared clone of content main 8c9484b, carrying README.md, Suggested.lean and metadata.toml in one local commit, with `--base` that commit's parent:

```
gate MetricUltraproductsOfNormedRings: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e)
```

**Worker submission checks, run locally:**

- `depgraph.sign_problems`: `[]`.
- `board.file_problems` on the package files: `[]` each.
- `additions.package_problems` against the accepted plan: `[]`.
- `gates.manifest_text_problems`: `[]`.
- Targets read from the README: 33.
