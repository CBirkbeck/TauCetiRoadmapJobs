# FIX-RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~2

Repair of red-team round 2 (passes a and b, head b497874). Neither pass raised a finding (no P1 or
P2). Every small correction and the format note was checked against the pinned libraries, the
sources and the README's own definitions. All seven hold and are applied. None overlaps another, so
each has its own section.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~2a/C01 (small correction) — applied

Old: §1.1 attributed "orthogonal J is parallel ⇔ closed Kähler form and N_J = 0" to
`…Compatible.isKahler_iff_leviCivita_hom_eq_zero`, which is about the metric of a compatible pair.
New: §1.1 (statement, route, *Needs:*), "From Tau Ceti" and both Lean docstrings cite
`TauCeti.SmoothAlmostComplexStructure.hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero` (ambient
metric, torsion-free metric connection). The older name is kept, labelled as the version for the
pair's metric.

Evidence: `TauCeti/Geometry/Symplectic/Manifold/Kahler/Connection.lean` line 140 (the new
theorem) and line 193 (`isKahler_iff…`, which uses `letI` to put `hform.metric` in place);
Mathlib `isMetricCompatible_leviCivitaConnection` and `torsion_leviCivitaConnection_eq_zero`
(`CovariantDerivative/LeviCivita.lean` lines 383 and 396) supply its hypotheses.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~2a/C02 (small correction) — applied

Addition, last Check. Old: "the one-term metric |dx|²/(1 − |x|²)² … so the term
|⟨x, dx⟩|²/(1 − |x|²)² is needed". New: "the conformally flat metric … is no multiple of g_ℍ𝔹
and not Sp(m, 1)-invariant", plus the squared lengths g_ℍ𝔹 gives at x ≠ 0: |u|²/(1 − |x|²)² for
u = xλ and |u|²/(1 − |x|²) for u ⊥ xℍ.

Evidence: dropping the second term of g_ℍ𝔹 leaves |dx|²/(1 − |x|²), which is not the metric the
old Check tested.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~2a/N01 (format note) — applied

The docstring of `isHyperkahler_iff_isClosed_kahlerTwoForm` is rewrapped: "involutive and the
Nijenhuis tensor of `J₁` vanish" is now one line instead of breaking after "and the". No line of
`Suggested.lean` is longer than 100 characters.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~2b/C01 (small correction) — applied

`hℓ` is dropped from `gibbonsHawking_isClosed_iff`. `hθ` stays because it names the layer's
object. Old route: "θ does not vanish on ∂_φ" gives a coframe. New (§3.1, declaration docstring,
module docstring): the equivalence holds for any real 1-form, and the connection property is
what the metric uses.

Evidence: dω_a = π*α_a ∧ (π*∗dV − dη) for every 1-form η, and in dimension 4 three independent
covectors (dπ is onto) annihilate only the zero 2-form.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~2b/C02 (small correction) — applied

Last Check of §4.9. Old: "A model end of one type is asymptotic to no model end of another type".
New: "A complete Riemannian 4-manifold asymptotic to a model end of one type is asymptotic to no
model end of another type". The argument from volume growth and level-set topology is unchanged.

Evidence: the old wording is vacuous. Removing a compact set from a model end leaves its inner and
outer ends, while {r ≥ R} has one.

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~2b/C03 (small correction) — applied

Route of §6.2. Old: "a left-linear map composed with right multiplication by s". New: "left
multiplication by the matrix A − yc, which is right ℍ-linear and so commutes with every right
multiplication, composed with …".

Evidence: under the Conventions, ℍ^m is a right ℍ-module and "left ℍ-submodule" means invariance
under I, J, K. Witness: M = L_i gives M(1·j) = k = (M1)j, but M(j·1) = k ≠ −k = j(M1).

## RT-HyperkahlerAndQuaternionKahlerGeometryDictionary~2b/C04 (small correction) — applied

Scope sentence. Old: "The positivity k ≥ 0 for ALF ends and the non-existence of ALG₁ and of I_k
ends". New: "For non-flat instantons, the positivity …". Evidence: SZ24 restricts to non-flat
instantons before Definition 6.8 (SZ24 line 2013–2014). §4.4's A_(−1) = ℝ³ × S¹ and §4.9's ℂ × T²
(ALG₁) are flat. §4.4 "Sign of k" already says "non-flat".

## The same pattern elsewhere

- Citation of `isKahler_iff_leviCivita_hom_eq_zero` for the ambient metric: four places (README
  §1.1 statement and route, the docstrings of `IsHyperkahler` and
  `isHyperkahler_iff_isClosed_kahlerTwoForm`) and the "From Tau Ceti" entry. All are repaired.
  The *Needs:* line now lists both names.
- "Non-zero" multiple / coframe argument for Gibbons–Hawking: README §3.1 Closedness bullet, the
  docstring of `gibbonsHawking_isClosed_iff`, and module-docstring headline 3. All are repaired.
  Conventions "read in ℝ through a linear functional" already had no "non-zero".
- "Left-linear": §6.2 was the only occurrence. The addition's "right-linear in w" and
  "ℍ-linear maps" are correct for a right module.
- Unqualified non-existence claims: §4.6's "no instanton is asymptotic to the end before the
  quotient (type I_k)" also holds for flat instantons. A flat complete hyperkähler 4-manifold has
  flat level sets, never nilmanifolds of non-zero degree, so the sentence stays as it is.
- One-term metric: README §6.2's m = 1 Check uses |dx|²/(1 − |x|²)² correctly, as equal to g_ℍ𝔹
  when m = 1. No other occurrence.

## Adversarial pass (changed statements)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §1.1 parallel ⇔ closed and N = 0 (ambient metric) | flat ℍ, I = L_i; f·g_Euclid, f = 4/(1 + \|x\|²)², I = L_i | flat: ∇I = 0; dω_I = 0, N_I = 0. conformal: d(fω_I) = df ∧ ω_I ≠ 0, so not closed, and ∇I ≠ 0 | both sides agree in each case | citation replaced |
| §3.1 closedness, any 1-form η | η = 0, V constant; η = 0, V = x₁; η = ℓθ₀, V = 1/(2\|x\|); F = −∗dV; η = π*α₀; ℓ = 0; B = ∅ | 0 = 0 true/true; dω₀ = π*(dx₀₁₂) ≠ 0 against 0 = π*(dx₂ ∧ dx₃), false/false; true/true; dω_a = 2π*α_a ∧ π*∗dV ≠ 0, false/false; closed iff dV = 0 on both sides; dV = 0 on both sides; vacuous on both sides | equivalence holds without hθ, hℓ | hℓ dropped; text |
| coframe lemma, dimension 4 | β = a₀ ∧ t; β = a₀ ∧ a₁ | a₁ ∧ β = a₁ ∧ a₀ ∧ t ≠ 0; a₂ ∧ β ≠ 0 | every non-zero β is detected | none |
| §4.9 last Check | flat ℝ⁴ (ALE, exponent 4) against ALF (exponent 3); ℂ × T² (ALG₁) against ALG*; a model end as X | 4 ≠ 3; π₁ of level set ℤ³ against a Heisenberg lattice; two ends against one | new wording is not vacuous and true | reworded |
| §6.2 route | D = R_s ∘ M, M = A − yc; m = 1, M = L_i, q = j | D R_q D⁻¹ w = M(M⁻¹ws⁻¹q)s = w s⁻¹qs; M(uq) = (Mu)q holds, M(qu) = q(Mu) fails (k against −k) | right ℍ-linear, not left | reworded |
| scope, non-flat | A_(−1); ℂ × T² | k = −1 occurs (flat); ALG₁ occurs (flat) | qualifier needed | added |
| addition, last Check | \|x\| = ½, u = xλ and u ⊥ xℍ; m = 1 | 1/(1 − ¼)² = 16/9 against 1/(1 − ¼) = 4/3; for m = 1 no u ≠ 0 is orthogonal to xℍ | not conformal for m ≥ 2; agrees with the first Check for m = 1 | reworded |

## Signatures

I put `#check @name` for all eight declarations in one scratch copy of `Suggested.lean` and
elaborated it once. Each elaborated type matches its README statement. The only change is that
`gibbonsHawking_isClosed_iff` no longer takes `hℓ : ℓ ≠ 0`. Its other binders (orientation `o`,
closed orthonormal `α` with `hvol`, the principal `Circle`-bundle instances, `hθ`, `ℓ`, `V`) are
unchanged, and none of the eight declarations lost a section binder.

## Checks

- Elaboration of `Suggested.lean` (`lake env lean`, from the content checkout): exit 0. The only
  output is four `declaration uses 'sorry'` warnings (lines 123, 140, 168 and 241: the three
  theorems of Layer 1 and Layer 3, and the ADHM freeness theorem).
- Dependency check (the brief's command): `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`. No
  UPWARD or CYCLE line.
- Package gate run in a scratch repository: every counter is 0, `OK`.
- The worker's supplier-addition check (`additions.package_problems`) on the edited unit: 0 problems.
- Ownership: no new object, supplier or citation was introduced. The new library name was checked
  at the pin (above).

## Citations of other roadmaps in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | ComplexKahlerGeometry §1.3, §6.1 | yes, main | yes | unchanged citation |
| §1.1 | RiemannianGeometry §1.1, R4 item 7 | yes, main | yes | unchanged citation |
| §3.1 | SmoothBundlesConnections B3.1, B4.1, B6.2, B6.3, B6.5 | yes, main | yes | unchanged citation |
| §3.1 | DifferentialGeometry 12.3 | yes, main (bold label) | yes | unchanged citation |
| §6.2 | RealSemisimpleLieGroups §5.6 | yes, main | yes | unchanged citation |
| §6.2 | RealSemisimpleLieGroups §5.8 | this package's addition | yes | Layer 5 on main ends at §5.7; 5.8 free |
| §6.2 | RiemannianGeometry R4 item 7 | yes, main | yes | unchanged citation |
| addition §5.8 | RealSemisimpleLieGroups §0.4, §5.2, §5.3, §5.7 | yes, main | yes | unchanged needs line |
| addition §5.8 | LieGroups Layer 9 | yes, main (RepresentationTheory) | yes | unchanged needs line |

## For the maintainer

- `gibbonsHawking_isClosed_iff` lost the hypothesis `hℓ`. No other roadmap cites it, and no name
  that other roadmaps cite was changed.
- The supplier addition RealSemisimpleLieGroups §5.8 changes in one Check bullet only. Its id,
  placement and needs line are unchanged.
- The sources needed no new fetch, and nothing is requested in `needs-references.toml`.
