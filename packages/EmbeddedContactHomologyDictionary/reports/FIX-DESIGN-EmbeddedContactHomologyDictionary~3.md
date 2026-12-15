# FIX-DESIGN-EmbeddedContactHomologyDictionary~3

The review raised one finding (F01, P2) and four small corrections (C01–C04). All hold, and all are applied.
This is a design: there is no `Suggested.lean`, so no Lean file was elaborated and no `#check` scratch was run.
The files changed are `packages/EmbeddedContactHomologyDictionary/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied

In 5.3, twisted PFC now uses a reference cycle `ρ` as in 3.3: a positively transverse weighted link of class `Γ`, carrying `τ₀`. The cite is HS06, Definition 11.8 with (107). CGHS's `d·γ₀` is the case `Γ = d[γ₀]`, which always holds on `S²`. A new bullet proves that reference cycles exist. The `T²`-shear counterexample is a new Check.

Evidence:
- The finding is right. Generators need `Z ∈ H₂(Y_φ, α, d·γ₀)`. By 1.4 this set is nonempty iff `[α] = d[γ₀]`.
- CGHS assumes `S = S²` throughout §3.3 (CGHS line 1162–1175), where `H₁(Y_φ) = ℤ`.
- HS06 asks only `[ρ] = Γ` (HS06 line 3348–3353).
- I recomputed the instance. With `φ(x, y) = (x + f(y), y)`, `φ(c) − c` lifts with displacement `(1, 0)`. `φ ≃ id` gives `H₁(T²) ↪ H₁(Y_φ)` (Wang). So `Γ = 2[γ₀] ± (1, 0)` would need `2v = ±(1, 0)`, which is impossible.

Pattern sweep:
- The plan statement of 5.3 is updated, with a new api `exists_referenceCycle`, a new test `not_section_multiple`, and 1.4 and AlgebraicTopology §5.2 added to the *Needs* line.
- 3.3, 4.2, 5.1 and 8.2 already use a general `ρ`.
- In 1.4, "`d·γ₀` is positively transverse" is true and is kept.
- In 8.2, the `S²` Checks are unaffected.
- The non-monotone bullet now completes the general twisted complex.

Notation: the monotonicity factor was also called `ρ`, so 5.3 would have used `ρ` for two objects. The factor is renamed `ν` in the Conventions, 5.3 and the plan, with no other change.

## C01 (small correction) — applied

1.5 now defines admissibility on the ends as `s`-invariant and pointwise `Module.Dual.IsCylindricalComplexStructure`, and cites `…symplectizationForm_apply_eq` and `…compatible` for the identity. The converse stays a target. 4.1 cites `…apply_apply_snd_eq`, `…apply_apply_snd_nonneg` and `omegaEnergyDensity_nonneg`; the equality case stays a target.

Also, the trivial-cylinder Check now rests on `TauCeti.SmoothForm.omegaEnergy_trivialCylinder`, which goes on the *Needs* line because a Check names no Lean declaration. All of these were checked at the pin. `Module.Dual.IsContact` (a nonzero covector, nondegenerate on its kernel) holds at every point of a stable Hamiltonian structure, and 1.5 says so. The Tau Ceti contract, the Scope and the Summary are updated, and so are the plan's prerequisites and api for 1.5 and 4.1.

## C02 (small correction) — applied

1.4: "(Hut09 §3.3 treats such transversal links in the contact case)" → "(Hut09 §3.3 treats such transversal links, for a stable Hamiltonian structure)". The ground is that Hut09 §3.2 fixes a stable Hamiltonian structure for the whole of §3 (Hut09 line 561–562), and §3.3 takes links transverse to `ξ` (line 579–583).

## C03 (small correction) — applied

6.2's bullet "`D² = 0`" is replaced by a comparison target:
- regrade by `F_k = ECC_{k+1}` and `G_k = ECC_{k−1}`, with shape `ComplexShape.down` on `ℤ/d(Γ)`;
- then `ECĈ` is `HomologicalComplex.homotopyCofiber` of `U_z`, whose differential is `(−∂a, U_z a + ∂b) = D` over `𝔽₂`;
- so `D² = 0`.

The Conventions (Mapping cones), the Mathlib contract and the plan api are updated, and the api is renamed `hatComplex_eq_homotopyCofiber`. The degrees were checked against `homotopyCofiber.X`/`d` at the pin.

## C04 (small correction) — applied

6.2: "(CGH3, proof of Lemma 6.3.2)" → "(CGH3, Lemma 6.1.6)". The plan locator for 6.2 and the CGH3 manifest locator are updated. Lemma 6.1.6 is the statement used: for a surjective `U`, the map `ker U → C(U)` is a quasi-isomorphism (CGH3 line 1179–1186). Lemma 6.3.2 only applies it (line 1252).

## Questions for the author

- *The reading of `c_k`.* HutLN §1.5 takes `η ∈ ECH^L(Y, λ, 0)` with `U^k η = [∅]` (HutLN line 533–536). The proof of Lemma 1.14 applies `Φ^L` on `ECH^L` to (1.23)–(1.24) (line 615–626). So the equation holds in `ECH^L` with the filtered `U`, and 8.1 now says so in one sentence, citing Lemma 1.14. On the ellipsoid the two readings agree: `c_k = A(ζ_k)`.
- *LT12 numbering.* This was already settled in the previous round. The README cites arXiv v3, Corollary 1.3, and notes that CGHS cites it as Corollary 1.1. No published copy was read.

## Adversarial pass (new or changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.3 twisted PFC, `ρ` with `[ρ] = Γ` | `S²` rotation, `d = 1`, `ρ = S¹ × {q}`; `T²` shear, `ρ = γ₀ + γ₁` | `[ρ] = 1 = [γ₊]`, so `H₂` is a `ℤ[S²]`-torsor; `[ρ] = Γ`, so `H₂` is an `H₂(T³) = ℤ³`-torsor | generators over every `α` of class `Γ` | F01 |
| 5.3 `d·γ₀` reference | `S²`; `T²` shear, `d = 2` | `[d·γ₀] = d = Γ`; `2([γ₀] + v) = 2[γ₀] ± (1, 0)` would need `2v = ±(1, 0)` in `ℤ²` | ok on `S²`, empty on the shear | now presented as a special case |
| 5.3 existence of reference cycles | `d = 1`; `d = 3` on `S²`; genus 2, `φ = id`, `Γ = [S¹×pt] + v` | one loop; `S¹ × {q₁, q₂, q₃}`; the path `x` changed by a loop of class `v`; `dt(γ̇) = 1 > 0` | true | new bullet |
| 5.3 Check, shear perturbation | `dφ = [[1, f′],[0, 1]]`, `dψ = [[1, 0],[∓εg″, 1]]` | `tr = 2 ∓ εf′g″`, `det = 1`; `g″` has opposite signs at max and min, so one point is in `(−2, 2)` (elliptic) and one is above `2` (positive hyperbolic) | elliptic generator `e₀e₁` of class `Γ` | new Check |
| Monotonicity `ν` | `S²`; `T²`, `Γ = d[S¹×pt]`; genus 2, `d = 1` | `ν = A/(2+2d)`; `ν = A/(2d)`, with `c(Γ)` and `[ω_φ]` both `0` on `S¹ × c`; `0·ν = A` impossible | unchanged values | letter only |
| 1.5 cylindrical `J` | `J₀`, `−J₀` on `(ℝ², dx∧dy)`; HS05-type `Je₁ = e₂ + εR` | `ω(e₁, J₀e₁) = 1`, `−1`; `λ(J e₁) = ε ≠ 0`, so the `ker a` condition fails | `−J₀` fails `pos`; the HS05 example is not cylindrical | C01 |
| 1.5 converse | `w ∈ ξ`, `J ξ = ξ` | `(ds∧λ)(w, Jw) = ds(w)λ(Jw) − ds(Jw)λ(w) = 0`, so the value is `ω(w, Jw)` | tame ⇒ positive on `ξ` | C01 |
| 1.5 rank two | `J² = −1` on `ℝ²` | eigenvalues `±i`, `det J = 1`, `ω(Ju, Jv) = det J · ω(u, v)` | the invariance field is redundant | wording |
| 4.1 positivity | `v = a∂_s + bR + w` | `ω(bR + w, aR + Jw) = ω(w, Jw)`, since `R ∈ ker ω`; `= 0` iff `w = 0` | library gives `≥ 0`; equality case is the target | C01 |
| 6.2 comparison with `homotopyCofiber` | degree `n`; shape `down` on `ℤ`, `ℤ/2` | `X_n = F_{n−1} ⊞ G_n = ECC_n ⊕ ECC_{n−1}`; `d(a, b) = (−∂a, U_z a + ∂b) ∈ ECC_{n−1} ⊕ ECC_{n−2}`; `φ.f j : ECC_{j+1} → ECC_{j−1}` | equals `D` over `𝔽₂` | C03 |
| 6.2 Lemma 6.1.6 | ellipsoid model, `U` surjective | `ker U = 𝔽₂ζ₀`; cone homology `𝔽₂(ζ₀, 0)` | agrees with the model Check | C04 |
| 8.1 reading in `ECH^L` | ellipsoid, `∂ = 0`; `c_k ≤ c_{k+1}` | `U^k ζ_k = ζ₀` in `ECH^L` for `L > A(ζ_k)`; `η′ = Uη ∈ ECH^L` | both readings give `c_k = A(ζ_k)`; monotonicity uses the filtered `U` | clarifying sentence |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | AlgebraicTopology §5.2 | yes, "Wang sequence" | yes | long exact sequence of a mapping torus, `id − φ_*`; its map to `H₀(Σ) = ℤ` is read as the degree |
| 5.3 | MorseNovikov §1.1 | yes | yes | unchanged |
| 1.5 | HeegaardFloer §4.1, ContactGeometry §4.1 | yes | yes | unchanged |
| 4.1 | HeegaardFloer §§4.6b, 4.6e | yes | yes, the local notions | unchanged |

## Checks run

- Dependency check, after the last edit:
  ```
  candidate: EmbeddedContactHomologyDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
  depcheck: 29 roadmaps, 118 edges, 0 problem(s)
  ```
  There is no UPWARD and no CYCLE line.
- `roadmaps resolve`: no citation and no Lean name is found nowhere. Names outside TauCetiRoadmap are not checked by the tool on this host. I opened every new Tau Ceti and Mathlib name at the pin:
  - `Module.Dual.IsCylindricalComplexStructure`, `.symplectizationForm_apply_eq`, `.compatible`, `.apply_apply_snd_eq` and `.apply_apply_snd_nonneg` are in `Symplectization/Cylindrical.lean`.
  - `Module.Dual.IsContact` is in `LinearAlgebra/BilinearForm/Contact.lean`.
  - `TauCeti.SmoothForm.omegaEnergyDensity_nonneg` and `TauCeti.SmoothForm.omegaEnergy_trivialCylinder` are in `Symplectization/Energy.lean`.
  - `HomologicalComplex.homotopyCofiber` and `ComplexShape.down` are in Mathlib's `Algebra/Homology`; `down` is generated by `to_dual` from `up'`.
- `plan.json`:
  - `validate_plan` returns `[]` and the file keeps its `indent=1` format.
  - It has 8 layers, 23 targets and 77 tests: test `not_section_multiple` and api `exists_referenceCycle` are new.
- `sources check sources.toml`: 0 problem(s). No source was fetched; every locator was read in the cached extractions.

## For the maintainer

- No gate failures were listed, and no supplier additions or gaps were made.
- Ownership:
  - Reference cycles of twisted PFH belong to this roadmap.
  - The cylindrical complex structures and energy positivity are Tau Ceti's and are now cited, not planned.
  - The cone is Mathlib's.
  - Ownership against open pull requests was checked with `roadmaps resolve` and `grep` only.
- No name that another roadmap cites changed. The plan's proposed api name `hatComplex_d_sq` became `hatComplex_eq_homotopyCofiber`.
