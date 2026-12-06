# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3533 at a182f34)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 338 changed lines since `c5393aa`. Checked: the repair of each remark of the previous review; the new `Suggested.lean` statement of Landherr's theorem for spaces with adelic frames (3.3 (a)) with its two definitions, against 3.1, 3.2 (c), 3.3 and the pinned libraries, by elaboration and by one-tactic probes; the new reduction to the Hausdorff case in 1.1 (f) and the majorant of 4.3; and, again, the derivations of 3.3, 4.3 (c), 4.4 (b), 7.9 and the mass of 4.4 against the supplier sections they cite. The previous finding is repaired and no finding remains: accepted, with one small correction and two format notes (one in untouched text), none blocking, and nothing left for a human to decide.

## C01 — `FramedSpace.landherr` assumes the 5040 condition, which the README's own derivation of 3.3 (a) says it does not use

The acceptance test would then be met by a theorem for the fields `E ⊇ ℚ(ζ_5040)` only, while the route the README asks to be formalised proves it for every CM field. The proof route of 3.3 ends its derivations of (a) and (b) with "These two derivations do not use the 5040 condition" (line 627), and it is right: two framed spaces of the same signs are isometric at every place of `E⁺` (`P_v = x_vx′_v⁻¹`), HermitianFormsAndLattices §3.1 holds for every quadratic extension of number fields, and `g = x⁻¹ax′` then preserves the sign form by a matrix identity. The Lean statement nevertheless carries `(h5040 : ∃ ζ : E, IsPrimitiveRoot ζ 5040)`, taken from the section's standing sentence "Let `E` be a CM field with the 5040 condition" (line 633), which (c) and the method of the formal proof need.

The smallest change: drop `h5040` from `FramedSpace.landherr` and from the first sentence of its docstring, and add to the sentence of line 637 that the declaration is stated for every CM field. Statement (a) of the README can stay as it is on `main`; the condition matters only for the existence of framed spaces (3.2 (d)).

## N01 — The last conjunct of `FramedSpace.landherr` follows from the third for every `γ ∈ GL_n(E)`

With `x′ = a⁻¹xg`, the identity `x⁻¹(aγa⁻¹)x = g(x′⁻¹γx′)g⁻¹` is group algebra (a probe `example` with that hypothesis closes by `subst h; simp [mul_assoc]`), so the hypothesis `γ*J′γ = J′` is not used and the clause adds no obligation. It is the README's sentence, so it may stay; a word in the docstring that it is the consequence of the third clause would say so.

## N02 — Untouched text: README 7.1 (line 1524), "forms of level `gKg⁻¹`"

`gKg⁻¹` need not lie in `K₀`, so it is not a level in the sense of 3.1. "Forms right invariant under `gKg⁻¹` (5.1)" would avoid the double use; 8.5 (c) (line 2250) already points to 5.1. The text is unchanged since the merge base.

## Previous findings

- R01 (P2, the docstring said 3.3 (a) cannot be stated at the pins): repaired. `Suggested.lean` now declares `signForm`, `FramedSpace` and `FramedSpace.landherr`, with both sentences of (a), and the docstring says "one headline theorem, Landherr's theorem for spaces with adelic frames (3.3 (a)), with the two definitions its statement needs"; 3.1 and 3.3 (a) name the declarations.
- C01 (Hausdorff in the route of 1.1 (f)): repaired. The route now reduces to `B/N`, `N` the closure of `0`: "`B₀`, being discrete, meets `N` only in `0` and maps isomorphically onto a discrete cocompact subgroup of `B/N`".
- C02 (majorant of 4.3): repaired. "for an integer `q ≥ 1` such that `q⁻¹M_{n×t}(Ô)` contains the finite projection of `Ω`", with the reason such a `q` exists.
- C03 (*Needs:* of 4.4): repaired. The line now ends "HermitianFormsAndLattices §5.1, §5.5 and its Conventions (*Genus, class, mass*), for `mass(n)`".
- C04 (the description's table row): repaired. The row reads "1.1, 4.3: AnalyticNumberTheoryPartII; 3.3, 4.3, 4.4, 7.9: HermitianFormsAndLattices; 4.3, 4.4: AdelicAlgebraicGroups", the description no longer names a head, and a paragraph states that this roadmap now has a Lean statement.
- N01 ("level `gKg⁻¹`" in 7.1): not repaired; untouched text, carried over as N02.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| `signForm` against 3.1 | entry `i`, infinite and finite component | `(s_i, 1)`: `diag(s)` at every infinite place, `1_n` at finite places; README: same `s` at every infinite place | agrees | none |
| `FramedSpace.frame` against 3.1 | infinite `w`; split finite pair `w, w̄` | action at `w` is the continuous extension of conjugation (`w∘c = w`), so `Φ_w`-conjugate is complex conjugation; finite part swaps `w, w̄` as in 3.2 (b) | same condition, no CM type | none |
| `FramedSpace.hermitian` | frame gives `J = (x⁻¹)*Dx⁻¹` in `M_n(𝔸)`, `D* = D` | `J* = J` over `𝔸`, hence over `E` (diagonal embedding injective) | implied, harmless (3.1 says hermitian) | none |
| `FramedSpace.landherr`, consistency | `x′ = a⁻¹xg`, `a*Ja = J′`, `g*Dg = D` | `x′*J′x′ = g*x*(a⁻¹)*(a*Ja)a⁻¹xg = g*Dg = D` | conjuncts compatible | none |
| `FramedSpace.landherr`, `g ∈ G(s)` | `g*Dg = D` at infinite and finite part | `g_w*diag(s)g_w = diag(s)`; `g_f*g_f = 1`: the definition of `G_∞(s) × G_f` (3.1), 3.2 (c) | agrees | none |
| same, `n = 0`, `n = 1` | `n = 0`; `E = ℚ(i)`, `J = 1`, `J′ = 2` | empty matrices, all conjuncts trivial; `a = 1 + i`: `ā·1·a = 2` | holds | none |
| same, 5040 hypothesis | route of 3.3 (a) | isometric at all places, HermitianFormsAndLattices §3.1 for any quadratic `E/F`; `g = x⁻¹ax′` | hypothesis unused | C01 |
| same, last conjunct | probe `example`, hypothesis `x′ = a⁻¹xg` only | closes by `subst h; simp [mul_assoc]`, any `γ` | follows from third conjunct | N01 |
| same, padding probe | `simp`, `rfl`, `infer_instance`, `exact ⟨1, 1, …⟩`, `aesop` | all fail (remaining goal `V.J = V'.J`, or timeout) | not padding | none |
| 1.1 (f) reduction | `B = ℝ × ℤ/2` (second factor indiscrete), `B₀ = ℤ × 0`, `F = 1_{[0,2)×ℤ/2}` | `N = 0 × ℤ/2`, `B₀ ∩ N = 0`, `B/N = ℝ`; Borel `F` constant on `N`-cosets; `G ≡ 2`, `vol = 1`, `∫F = 2` on both | holds | none |
| 4.3 majorant | finite part `p⁻¹·1_{n×t}` | `q = 1`: indicator `0`; `q = p`: `1`; compact finite projection covered by one `q⁻¹M(Ô)` (directed union) | `φ ≥ 1_Ω` now holds | none |
| 3.3 (b) route | `K = diag(1, 0)` | `R = ⟨e₂⟩`, `w = e₁`, `K_W = 1`; `K_Wu = 0 ⇒ Kwu = 0 ⇒ wu ∈ R ∩ W = 0` | holds | none |
| 4.3 (c) route | `n = 1`, `U(1)` | Galois acts by `−1` on characters: none over `E⁺`, so `U(𝔸)^1 = U(𝔸)` | holds | none |
| 4.4 (b) route | weights `a, b` of a cocharacter | `h(λ(t)v, λ(t)w) = t^{a+b}h(v, w)`: `V_a` isotropic for `a ≠ 0`; definite gives `V_a = 0` | holds | none |
| 4.4 `mass(n)` | `E = ℚ(i)`, `n = 1` | one class, `U = μ₄`: class sum `1/4`; sum of `1/#U(M)` over the genus `1/4` | agrees | none |
| 7.9 route | split `v`, `z_v = (a⁻¹, 1)`; `L = ℚ(i)`, sign `−` | `z_vz̄_v = (a⁻¹, a⁻¹)`; one negative sign: product `−1`, excluded by the hypothesis | holds | none |

- Downstream use: 3.3 (a), 5 clauses: CM field → Mathlib `NumberField.IsCMField`; adeles → `NumberField.AdeleRing`; conjugation on adeles → `TauCeti.GlobalNumberFields.adeleGaloisAction` with `NumberField.IsCMField.complexConj`; framed space and sign form → `FramedSpace`, `signForm` (3.1); `g ∈ G(s)` → preservation of the sign form (3.2 (c)).
- Source locators: the changed passages carry no published locator (only roadmap and library citations). Of the seeded sample, 1.1, 2.3, 3.1, 3.2 and 4.3 fall in changed or affected text and were checked there against the supplier sections; 3.7, 3.9, 5.2, 6.4, 6.5, 7.6, 7.10, 7.11, 7.13 and 8.4 have no changed line.
- Library declarations opened at the pins (7): `TauCeti.GlobalNumberFields.adeleGaloisAction`, `adeleEquiv`, `infiniteAdeleEquiv`, `infiniteAdeleEquiv_apply`, `finiteAdeleEquiv` (`TauCeti/NumberTheory/NumberField/Global/Adeles/GaloisAction.lean`, real bodies, no `sorry`); `NumberField.IsCMField.complexConj`, `NumberField.IsCMField.infinitePlace_complexConj` (`Mathlib/NumberTheory/NumberField/CMField.lean`). No Landherr statement for adelic frames is in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations resolved on `main` this round: HermitianFormsAndLattices §§0.1, 0.2, 3.1 (Gram-matrix form, conjugate-linear in the first variable, every quadratic extension), 3.2, 3.5, 5.1, 5.5; the remaining citations of the change were resolved by the previous review and their text is unchanged. No cross-roadmap citation of the README is unresolved.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `declaration uses sorry` (line 92). `#check @signForm`, `@FramedSpace`, `@FramedSpace.landherr` on a copy of the file: each elaborated type carries `[Field E] [NumberField E]` (and `[IsCMField E]`, `h5040` where written); no binder is lost. Imports: `Mathlib` and one Tau Ceti module that exists at the pin; no `set_option`, no sorried data.
- Record: the README keeps the 8 layers of the merge base with their ids and titles; no heading is removed; 3.3 keeps (a)–(c). The four added Lean declarations are new (one of them, reported as `on`, is the word after "structure" in the module docstring and is no declaration).
- Files changed outside the folder: none outside `TauCetiRoadmap/ShortGRH/`.
- Overlap check: read HermitianFormsAndLattices, SiegelWeilAndRallisFormulasOnUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData. Landherr's theorem for Gram matrices: HermitianFormsAndLattices §3.1 (`hermitian_congr_iff_forall_place`), which 3.3 (a) cites and derives from; spaces with adelic frames, `G(s)` and 3.3 (a): this roadmap (the other two cite its §§2.1, 3.1, 4.4); the mass: HermitianFormsAndLattices §5.5. Nothing has two owners; no other `Suggested.lean` declares `FramedSpace` or uses `adeleGaloisAction`.

Source independence: changed passages only. 8 passages compared (the reduction of 1.1 (f), the `FramedSpace` sentences of 3.1 and 3.3 (a), the majorant of 4.3, the module docstring and the three declaration docstrings) with 0 published sources, since they cite none, and with HermitianFormsAndLattices §3.1 and AnalyticNumberTheoryPartII §5.3k: nothing shared beyond formulas and standard names. Largest share of locators: `[ShortProof]`, as before. Arrangement not compared: no layer is added, removed or reordered.

Research link: 3.3 (a), now stated in Lean, is the case of Landherr's Hasse principle for hermitian forms (Landherr 1936; Kneser 1969) for locally standard spaces over CM fields; 4.3 and 4.4 rest on the reduction theory of adele groups (Borel 1963) and Weil's convergence criterion (Weil 1965). Rests on the README's Origin lines.

## Not verifiable

- The published locators of the seeded sample (Bourbaki, Borel 1963, Weil 1965 and the others in the Origin lines) stand in untouched text and no source text is recorded for this roadmap; they were not read.
- The `[ShortProof]` declarations (`New.…`) are not in the pinned libraries and were not opened.

## Source issues

- none

## For the human reviewers

- none
