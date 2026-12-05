# Review of AdelicUnitaryGroupsAndAlgebraicModularForms (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 241 changed lines since `c5393aa`. Checked: the new proof routes of 1.1 (f), 3.3 (a)–(c), 4.3 (c), 4.4 (b) and 7.9; the identification of `mass(n)` with the mass of HermitianFormsAndLattices; the new remarks in 2.1, 2.3, 3.1, 4.2, 4.3, 5.1 and 5.4, each against the supplier section it cites on `main`; and the changed docstring of `Suggested.lean`. The derivations are correct and every new citation resolves, but there is one finding (P2): the changed docstring bullet still says that Landherr's theorem for framed spaces (3.3 (a)), a headline, cannot be stated at the pins, and in fact it can be stated there with one small structure on Mathlib's adele ring. There are four small corrections and one format note (in untouched text), none blocking, and nothing is left for a human to decide.

## R01 (P2) — The changed docstring bullet says Landherr's theorem for framed spaces (3.3 (a)) cannot be stated at the pins, but it can be stated with one structure on Mathlib's adele ring

Because of this, the acceptance test leaves out a headline that the overview names ("The third is Landherr's theorem for spaces with adelic frames (3.3 (a))"), and the docstring's stated reason for leaving it out is wrong. The bullet, which this change rewrites, gives the reason that the statement "needs the spaces with an adelic frame of given signs, with the infinite adeles read as copies of `ℂ` through a CM type". A space with an adelic frame is a structure on native carriers, which is exactly the kind of simple definition `Suggested.lean` may make. No CM type is needed. At an infinite place `w`, the frame condition `x*Jx = diag(s)` is a matrix identity over the completion `E_w`, with the conjugation that `complexConj` induces there. `Φ_w : E_w ≅ ℂ` commutes with conjugation and fixes the entries `±1` of `diag(s)`, so it carries this identity to the condition of 3.1. The change itself now writes `𝔸` as Mathlib's `NumberField.AdeleRing (𝓞 E) E` (2.1), and the docstring already names the other two ingredients.

I elaborated the following against the pins (line breaks aside) with `lake env lean`. The only output was the `sorry` warning. The second sentence of (a) also elaborates, with `g` ranging over the adelic matrices that preserve the sign form (3.2 (c)) and the conjugation identity stated for every `γ` with `γ*J′γ = J′`.

```lean
import Mathlib
import TauCeti.NumberTheory.NumberField.Global.Adeles.GaloisAction
open NumberField NumberField.IsCMField TauCeti.GlobalNumberFields
noncomputable def signForm (E : Type*) [Field E] [NumberField E] {n : ℕ} (s : Fin n → ℤˣ) :
    Matrix (Fin n) (Fin n) (AdeleRing (𝓞 E) E) := Matrix.diagonal fun i =>
  (((s i : ℤ) : InfiniteAdeleRing E), (1 : IsDedekindDomain.FiniteAdeleRing (𝓞 E) E))
structure FramedSpace (E : Type*) [Field E] [NumberField E] [IsCMField E] (n : ℕ) (s : Fin n → ℤˣ) where
  J : Matrix (Fin n) (Fin n) E
  x : GL (Fin n) (AdeleRing (𝓞 E) E)
  frame : ((x : Matrix (Fin n) (Fin n) _).map (adeleGaloisAction (maximalRealSubfield E) E (complexConj E))).transpose
    * J.map (algebraMap E (AdeleRing (𝓞 E) E)) * (x : Matrix (Fin n) (Fin n) _) = signForm E s
theorem landherr_framed {E : Type*} [Field E] [NumberField E] [IsCMField E] {n : ℕ} {s : Fin n → ℤˣ}
    (h5040 : ∃ ζ : E, IsPrimitiveRoot ζ 5040) (V V' : FramedSpace E n s) :
    ∃ a : GL (Fin n) E, ((a : Matrix (Fin n) (Fin n) E).map (complexConj E)).transpose * V.J * a = V'.J := by sorry
```

The smallest repair: state 3.3 (a), both sentences, in `Suggested.lean` in this form, with the single extra import `TauCeti.NumberTheory.NumberField.Global.Adeles.GaloisAction`. The structure may also carry a field saying that `J` is hermitian, although the frame condition already implies it. Then drop the 3.3 (a) bullet from the docstring.

## C01 — The proof route of 1.1 (f) proves (f) only for Hausdorff `B`, and (f) does not assume it

The route opens with "`B` is taken Hausdorff, as AnalyticNumberTheoryPartII §5.3k requires" (line 159). Statement (f) assumes only a second countable locally compact abelian group, so a reader cannot tell whether Hausdorff is an extra hypothesis or a reduction. One could add "Hausdorff" to (f), as the paragraph headed *In standard terms* in 1.1 does for `G`. Alternatively, add the one-line reduction: Borel functions and Haar measure on `B` factor through `B/cl{0}`, where the image of `B₀` is still discrete and cocompact.

## C02 — In the paragraph of 4.3 headed *In standard terms*, the majorant `φ ≥ 1_Ω` needs `q` chosen with the finite part of `Ω` inside `q⁻¹M_{n×t}(Ô)`

The text says "times the indicator of `q⁻¹M_{n×t}(Ô)` for an integer `q ≥ 1`" (line 941). Take `Ω` with a point whose finite part is `p⁻¹·1_{n×t}`, and `q = 1`. Then `φ` vanishes at that point, so `φ ≥ 1_Ω` fails. The radius `ϱ` is tied to `Ω` in the same sentence. "For an integer `q ≥ 1` such that `q⁻¹M_{n×t}(Ô)` contains the finite projection of `Ω`" would tie `q` to `Ω` in the same way.

## C03 — The *Needs:* line of 4.4 omits HermitianFormsAndLattices, whose mass is now the definition of `mass(n)`

The mass paragraph of 4.4 now defines `mass(n)` as `mass(L)` of HermitianFormsAndLattices (Conventions, *Genus, class, mass*; §§5.1, 5.5). The *Needs:* line, "1.1, 1.4, 1.5, 3.1, 3.2, 4.2, 4.3; AdelicAlgebraicGroups §3.4", does not list it. Only the closing list of results taken from other roadmaps does. Adding "HermitianFormsAndLattices Conventions (mass), §5.1, §5.5 (for `mass(n)`)" would fix it. The supplier is already earlier in the merge order through 3.3 and 4.3.

## C04 — The description's table row for this roadmap omits two of the new citations

The row reads "1.1: AnalyticNumberTheoryPartII; 3.3, 7.9: HermitianFormsAndLattices; 4.3, 4.4: AdelicAlgebraicGroups". At this head, 4.3 also newly cites AnalyticNumberTheoryPartII §5.3k and HermitianFormsAndLattices §§0.1, 0.2 (its *Needs:* line). 4.4 also newly cites HermitianFormsAndLattices §§5.1, 5.5 for the mass. The following would be right: "1.1, 4.3: AnalyticNumberTheoryPartII; 3.3, 4.3, 4.4, 7.9: HermitianFormsAndLattices; 4.3, 4.4: AdelicAlgebraicGroups". Separately, the opening sentence names the head `67bfd4d`, which is not an ancestor of `8ccf5b3`.

## N01 — Untouched text: README 7.1 (line 1513), "forms of level `gKg⁻¹`"

`gKg⁻¹` need not lie in `K₀`, so it is not a level in the sense of 3.1 or of the table of terms. "Forms right invariant under `gKg⁻¹` (5.1)" would avoid the double use. The text is unchanged since the merge base. 8.5 (c) (line 2239) already points to 5.1.

## Previous findings

- The previous review, of this folder on `main`, had no finding and no small correction.
- N01 (format note, "level `gKg⁻¹`" in 7.1 and 8.5 (c)): not repaired. The text is untouched and is carried over above as N01, an untouched-text remark.

## Verified sound

| Statement | Instances tried | Values computed (both sides) | Result | Change |
|---|---|---|---|---|
| Docstring bullet: 3.3 (a) not statable | probe: frame structure on `NumberField.AdeleRing`, conjugation `adeleGaloisAction … (complexConj E)` | both sentences of 3.3 (a) elaborate; output only `sorry` warnings, exit 0 | statable; bullet's reason false | R01 |
| 3.3 (a) route | `n = 1`, `E = ℚ(i)`, `J = 1`, `J′ = 2` | `a = 1+i`: `ā·1·a = 2`; `P_v*JP_v = (x′_v⁻¹)*D x′_v⁻¹ = J′`; `g*Dg = x′*(a*Ja)x′ = D` | holds | none |
| 3.3 (a), negative control | `E = ℚ(√−3)`, `J′ = 2` | `2⁻¹` no local norm at 2, 3: no frame exists; HFL §3.1 Check `⟨1,1⟩ ≇ ⟨1,2⟩` | hypothesis excludes it | none |
| 3.3 (b) route, degenerate `K` | `K = [[1,1],[1,1]]` over `ℚ(i)` | `R = ⟨(1,−1)⟩`, `w = e₁`, `K_W = 1`, `z₀ = e₁`, `z₀*Kz₀ = 1`; `Kv ⊥ R⊕W ⇒ v = 0`, so `K_W` invertible | holds | none |
| 3.3 (c) route | cyclic `E′/E`, degree `d`, `n = 1` | `(σ·)^d v = s·σ(s)⋯σ^{d−1}(s)·v = v`; `sσ(h) = h`; correction: `h*h = y*y`, `y = u⁻¹h ∈ GL_n(𝔸_{E,f})` | holds | none |
| 1.1 (f) route | `B = ℝ`, `B₀ = ℤ`, `F = 1_{[0,2)}` | `G ≡ 2`; `μ̄(B/B₀) = ∫1_{[0,1)} = 1`; mean `2 = 1⁻¹·2` | holds (Hausdorff) | none |
| 1.1 (f) route, non-Hausdorff | `B = ℝ × ℤ/2` (indiscrete factor), `B₀ = ℤ × 0` | `B₀` discrete, `B/B₀` compact; §5.3k needs Hausdorff; route silent on reduction | route covers less than (f) | C01 |
| 2.1 adele ring | Mathlib at pin | `AdeleRing := InfiniteAdeleRing K × FiniteAdeleRing R K` | agrees | none |
| 2.3 remark on (b) | integrable `F ≥ 0`, add `1` on `E ∖ T` | Fourier transform unchanged (null set), lsc at `T` kept; `∑_{t∈E} F(t) = ∞` | claim true | none |
| 3.1 *In standard terms* (measure) | `θ_V(K₀)` | `x_fK₀x_f⁻¹`, stabiliser of `x_fÔ^n`, volume 1; AAG §2.4 is Tamagawa; README names Tamagawa once | holds | none |
| 4.2 remark | 8.3 (c); 5.4 (a), (c); 7.3 (a), (b); DTLC §5.5 (a) | `ht_V ≥ c‖θ_V‖^a` on Siegel sets, `c, a` unnamed; threshold `(δ/(Mκ(N)²))^n`; `C′·ht_V^{4fn²}` everywhere; `M·C_cusp² ≤ β` | holds | none |
| 4.3 (c) route | `U(J)`, `n = 1` (`U(1)`) | HFL §0.2: Galois acts by `−1` on `X*`, so `X*_{E⁺} = 0`, `U(𝔸)^1 = U(𝔸)` (AAG §2.1); unimodular (AAG §1.5); finite volume (AAG §3.4) | holds | none |
| 4.3 *In standard terms*, Weil's criterion | `n = 3, t = 1`; `n = 2, t = 1` | `r ≤ 1`, `n − r ≥ 2 > 1`; `n = 2`: `n − r = 1 = t`, excluded by `2t < n` | holds | none |
| same, majorant | finite part `p⁻¹·1_{n×t}`, `q = 1` | `1_{M(Ô)} = 0` there: `φ = 0 < 1_Ω = 1` | needs `q` tied to `Ω` | C02 |
| 4.4 (b) route (headline) | `diag(1,1)`, `diag(1,−1)` over `ℚ(i)` | `h(t^a v, t^b w) = t^{a+b}h(v,w)`; definite: `V_a = 0` for `a ≠ 0`; indefinite: `λ(t) = (t, t⁻¹)` noncentral | holds | none |
| 4.4 `mass(n)` | `E = ℚ(√−15)`, `ℚ(√−23)`, `n = 1` | class sums `1/2` (one class, `{±1}`), `3/2` (three classes); HFL §5.5 Checks `1/2`, `3/2` | agrees | C03 |
| 5.1 remark | definite `n = 1`, `F` with `K_∞`-types `k ∈ 4ℤ`, `α̂(k) = 2^{−|k|}` | `R(α)F = Σ α̂(k)F_k` keeps every type: not `K_∞`-finite; WRB §6.4 (b): continuous, invariant, moderate | holds | none |
| 5.4 *In standard terms* (headline) | ALS.F.6 (iii); DTLC §5.5 (a) | (iii) "rapidly decreasing", no constants; `M·C_cusp² ≤ β`, `C_cusp = 8fn·rd + 48n⁶f²N + 1 = κ(N)` | holds | none |
| 7.9 route | `L = ℚ(√2, i)`, signs `(−,−)`; `(+,−)` | `a = −1`: `(−1,−1)_{ℚ₂(√2)} = (−1, N(−1))_{ℚ₂} = 1`; product `+1`; `(+,−)`: product `−1`, excluded | holds | none |
| 7.9 route, idele `z` | split `v`, `z_v = (a⁻¹, 1)` | `z_v z̄_v = (a⁻¹, a⁻¹) = a⁻¹`; inert unramified: norm onto units (Tau Ceti, depth 0) | holds | none |
| Headlines 7.13, 6.4 (a) | diff | statements and docstring bullets unchanged (0 lines) | unchanged | none |
| Seeded 2.2, 2.4, 3.4, 3.8, 4.1, 7.1, 7.5, 7.6, 7.12, 8.6, 8.7 | diff | 0 changed lines; outside the reviewed change | not re-reviewed | none |

- Source locators: the changed passages carry no published locator (only roadmap and library citations). The seeded targets 2.3, 3.1, 4.4 and 7.9 were checked in their changed passages, against the supplier sections they cite.
- Cross-roadmap citations resolved on `main` (25): AnalyticNumberTheoryPartII §§5.3h, 5.3k; HermitianFormsAndLattices Conventions (Sesquilinearity; Genus, class, mass), §§0.1, 0.2, 3.1, 3.2, 3.5 (a), 5.1, 5.5; AdelicAlgebraicGroups §§1.1, 1.4, 1.5 (adelic unimodularity), 2.1 (norm-one subgroup), 2.4, 3.4 (finite volume; anisotropic compactness), 3.5; ThetaKernelsForUnitaryDualPairs §5.7a; ArithmeticLocallySymmetricSpaces ALS.F.6 (iii); siblings HolomorphicDiscreteSeriesOfUnitaryGroups §1.1 (c), RemainingAndMainTermsOfSecondMoments §6.3, DeterminantsOfThetaLiftChains §5.5 (a), WeilRepresentationsOnBanachSpacesOfData §6.4 (b). The HermitianFormsAndLattices, AdelicAlgebraicGroups and ThetaKernelsForUnitaryDualPairs sections also exist at the heads of the open revisions #3027 and #3391.
- Library declarations opened at the pins: `NumberField.AdeleRing` (`NumberTheory/NumberField/AdeleRing.lean:56`), `NumberField.InfiniteAdeleRing` (`InfiniteAdeleRing.lean:54`), `IsDedekindDomain.FiniteAdeleRing` (`RingTheory/DedekindDomain/FiniteAdeleRing.lean:95`), `NumberField.IsCMField.complexConj` (`CMField.lean:142`); Tau Ceti `TauCeti.MulSemiringAction.baseChangeInvariantsEquiv` (`RingTheory/Invariant/ModuleDescent.lean:138`; semilinear action, free action hypothesis), `TauCeti.map_normUnits_unitFiltration` (`NumberTheory/LocalField/Norm/Unramified/Basic.lean:126`), `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective` (`Topology/Algebra/PointTopology/Functoriality.lean:110`, T1 target), `TauCeti.GlobalNumberFields.adeleGaloisAction` (`NumberTheory/NumberField/Global/Adeles/GaloisAction.lean:309`), `TauCeti.ClassFieldTheory.cyclicHasseNorm`.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output (no declaration, so no `#check` comparison and no one-tactic probe); the R01 probe exits 0 with two `sorry` warnings.
- Record: the README at the merge base has 8 layers, and this head keeps all of them with their ids and titles; no heading is removed and no Lean declaration changes. 3.3 keeps (a)–(c) and 7.9 keeps its statement. The removed remarks of 3.3 and 7.9 are replaced by the proof routes.
- Files changed outside the folder: only sibling folders of the family and the family index `TauCetiRoadmap/ShortGRH/README.md`, all the pull request's own. Nothing outside `TauCetiRoadmap/ShortGRH/` changes against `main`.
- Overlap check: read HermitianFormsAndLattices (main and #3027), ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, AdelicAlgebraicGroups (main, #3027, #3391), SiegelWeilAndRallisFormulasOnUnitaryGroups and WeilRepresentationsOnBanachSpacesOfData. Shared objects and their owners: the mass, HermitianFormsAndLattices §5.5, which this roadmap now cites instead of defining a second one (SiegelWeilAndRallisFormulasOnUnitaryGroups cites 4.4 for its value, which is unchanged); `U(J)`, HermitianFormsAndLattices §0.1; Landherr's theorem, HermitianFormsAndLattices §3.1; finite volume and anisotropic compactness, AdelicAlgebraicGroups §3.4; quotient measures, AnalyticNumberTheoryPartII §5.3k; `θ_V` and the comparisons of Layer 8, this roadmap. Nothing has two owners.

Source independence: changed passages only. 12 passages were compared: the routes of 1.1 (f), 3.3 (a)–(c), 4.3 (c), 4.4 (b) and 7.9, the mass paragraph of 4.4, and the remarks of 2.3, 4.2, 5.1 and 5.4. They cite no published source, so they were compared with 0 published sources, and instead with the supplier sections they derive from (HermitianFormsAndLattices §§0.2, 3.1, 3.2, 3.5, 5.5; AdelicAlgebraicGroups §3.4; AnalyticNumberTheoryPartII §5.3k). No wording is shared beyond formulas and standard names. The largest share of locators is `[ShortProof]`, as before. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: the routes now derive 3.3, 4.3 (c), 4.4 (b) and 7.9 from Landherr's theorem (Landherr 1936; Kneser 1969) and from finite volume and anisotropic compactness of adelic quotients (Borel 1963). The headlines feed the trace comparison for unitary inner forms (Labesse 2011; Harris–Labesse 2004; Arthur–Clozel 1989) and algebraic modular forms (Gross 1999). This rests on the README's Origin lines and references.

## Not verifiable

- The published locators in the untouched sections of the seeded sample (2.2, 2.4, 3.4, 3.8, 4.1, 7.1, 7.5, 7.6, 7.12, 8.6, 8.7) are outside the change and were not re-read. The manifest records no source text.
- The `[ShortProof]` declarations (`New.…`) are not in the pinned libraries and were not opened.

## Source issues

- none

## For the human reviewers

- none
