# Review of BridgelandStability (pull request #3351 at 27fa8ec)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. §1.2 asserts that each `P(φ)` of a bare slicing is abelian, which is false without a central charge (a counterexample on the `A₂` quiver is below); the restatement of Bayer's Lemma 2.9 in §4.2 has a hypothesis that fails at `x = 0`, so it is never satisfied; `Suggested.lean` has two definitions whose body is `sorry`, with three theorems stated about them; and no Lean statement carries the `[IsTriangulated C]` hypothesis that Convention 1 imposes. There are two small corrections and two format notes, none blocking. For the human reviewers: the relation of `Suggested.lean` to the author's public formalisation was not compared.

## R01 (P1) — The last bullet of §1.2 claims that every `P(φ)` of a slicing is abelian, which is false without a central charge

§1.2 is stated "for a slicing `s`", and its fourth bullet (lines 265–268) says the heart `s.interval (Set.Ioc a (a + 1))` contains every `P(φ)` "as an abelian full subcategory closed under extensions, kernels and cokernels", citing Bridgeland's Lemma 5.2. That lemma is about a stability condition `(Z, P)`, and its proof uses `Z` to place the kernel (Bridgeland 2007, arXiv:math/0212237v3, its text lines 572–583). An implementer of §1.2 as written is asked to prove a false statement.

Counterexample: let `A` be the representations of the quiver `1 → 2` of the Checks of §2.1, with `0 → S₂ → P₁ → S₁ → 0`, and `C = D^b(A)`. Fix `0 < ψ < φ ≤ 1` and put `P(φ + n) = add(P₁[n], S₁[n])`, `P(ψ + n) = add(S₂[n])`, and zero elsewhere. `Hom(P₁, S₂) = Hom(S₁, S₂) = 0` and negative Ext groups vanish, so there are no maps from higher to lower phase; every object of `C` is a direct sum of shifts of `S₁`, `S₂`, `P₁`, so it has an HN filtration. This is a slicing with heart `P((0, 1]) = A`. The map `P₁ → S₁` between objects of `P(φ)` has kernel `S₂ ∈ P(ψ)` in the heart, so `P(φ)` is not closed under kernels; and inside `add(P₁, S₁)` that map is both a monomorphism and an epimorphism (`Hom(S₁, P₁) = 0`, `End = k`) and not an isomorphism, so `P(φ)` is not abelian at all. No central charge is compatible: `Z(P₁) = Z(S₁) + Z(S₂)` cannot hold with phases `φ, φ, ψ`.

Smallest change: move the bullet to §2.2 and state it for a pre-stability condition `σ` (each `σ.slicing.P φ` is closed under kernels and cokernels in the heart `P((φ − 1, φ])`, hence abelian), with *Needs:* §§0.3, 1.2 and the ray condition. The example above would serve as a negative-control Check in §1.2. §3.3, §3.4 and Convention 3 already use the statement only for (pre-)stability conditions, so nothing downstream changes.

## R02 (P1) — `Slicing.tStructure` and `complexAddAction` are definitions whose body is `sorry`, and three theorems are stated about them

`Suggested.lean` line 112 (`noncomputable def tStructure … := sorry`) and line 213 (`noncomputable instance complexAddAction … := sorry`) admit data. `heart_tStructure`, `complexAddAction_Z` and `complexAddAction_slicing` then speak about an unspecified term: nothing in the file ties `tStructure` to `le 0 = P((a, ∞))`, so `heart_tStructure` does not say what the README's §1.2 says, and the acceptance test cannot be met by any particular construction.

Smallest change: state existence with the characterising properties, which pins each object uniquely. Both forms below elaborate at the pins (checked on a copy, `sorry` the only warning):

```lean
theorem exists_tStructure [IsTriangulated C] (s : Slicing C) (a : ℝ) :
    ∃ t : TStructure C, t.le 0 = s.interval (Set.Ioi a) ∧
      t.ge 0 = s.interval (Set.Iic (a + 1)) ∧ t.heart = s.interval (Set.Ioc a (a + 1))

theorem exists_complexAddAction [IsTriangulated C] :
    ∃ _ : AddAction ℂ (StabilityCondition v), ∀ (l : ℂ) (σ : StabilityCondition v),
      (l +ᵥ σ).Z = Complex.exp (-(Real.pi : ℂ) * l * Complex.I) • σ.Z ∧
      ∀ φ : ℝ, (l +ᵥ σ).slicing.P φ = σ.slicing.P (φ + l.re)
```

The README keeps `s.tStructure a` and the action as construction targets; only the Lean file changes (and the README's backticked `heart_tStructure`, `complexAddAction` follow the new names).

## R03 (P2) — The hypothesis of Bayer's Lemma 2.9 as restated in §4.2 fails at `x = 0`, so the statement is vacuous

§4.2 (lines 446–449) asks for `|W(x) − Z(x)| < sin(πε) |Z(x)|` "for all `x ∈ Λ` with `Q(x) ≥ 0`". At `x = 0` we have `Q(0) = 0 ≥ 0` and the inequality reads `0 < 0`. No pair `(σ, τ)` satisfies the hypothesis, so the lemma as written proves nothing and cannot be used in §5.1 or §8.2. Bayer writes the condition as a bound on the quotient `|W(v) − Z(v)| / |Z(v)|`, which only makes sense for `Z(v) ≠ 0` (Bayer 2019, arXiv:1606.02169v3, its text lines 177–181); the product form lost that.

Smallest change: "for all nonzero `x ∈ Λ` with `Q(x) ≥ 0`". (For such `x`, `Z(x) ≠ 0` by negative definiteness on the kernel, so nothing else is needed.)

## R04 (P2) — No statement of `Suggested.lean` assumes `[IsTriangulated C]`, although Convention 1 imposes it on every statement from §0.3 on

Convention 1 (lines 69–71) says that from §0.3 on every statement assumes `[IsTriangulated C]`, because hearts and interval subcategories use the octahedral axiom. The Lean file's only `variable` line for `C` stops at `[Pretriangulated C]`, and the elaborated types of `heart_tStructure`, `isLocalHomeomorph_Z`, `isCoveringMap_Z_restrict` and the two action theorems (read with `#check @name`) contain no `IsTriangulated` instance. The four headline theorems are therefore stated for every pretriangulated category, a generality neither the README nor any cited source claims; the t-structure of a slicing in particular needs the octahedral axiom for its truncation triangles.

Smallest change: add `[IsTriangulated C]` to the signature of each theorem (it cannot go on the shared `variable` line alone for `tStructure`-style definitions, whose types do not mention it; the theorem forms of R02 carry it explicitly). The `Module.Free` and `Module.Finite` binders are present in the elaborated types of the Layer 5 theorems; that matters, since for `Λ` of infinite rank with the pointwise topology the local-homeomorphism statement fails (on finitely supported graded vector spaces with `Λ = K₀`, an open set of charges contains points flipping the sign of infinitely many `Z(eₙ)`, which moves phases by 1).

## C01 — "At the pinned Tau Ceti … the suppliers in 'Exact supplier contracts' are" implemented is not true of the heart declarations

Line 702–703 says the suppliers are implemented at the pinned Tau Ceti. At the pin of this repository (`2fd255d`), `CategoryTheory.Triangulated.TStructure.heartAbelian`, `instAbelianHeartFullSubcategory` and `shortExact_iff_exists_distTriang` do not exist (there is no `TauCeti/CategoryTheory/Triangulated/TStructure/` directory), nor do `TauCeti.RankDegree` and `Order/HarderNarasimhan/`. The three heart declarations are in `TauCeti/CategoryTheory/Triangulated/TStructure/Heart.lean` on Tau Ceti's main branch, which I read; `RankDegree` I did not find. The "From Tau Ceti" preamble already says the paths are those of main and notes the difference for triangulated `K₀`; say the same for the heart file, and reword line 702 to "on Tau Ceti's main branch", so a reader checking at the pin is not sent looking for declarations that are not there.

## C02 — The division-ring statement of §3.4 does not need `C` to be `k`-linear

§3.4 says a stable object has `End(E)` a division ring "when `C` is `k`-linear". Mathlib's instance `DivisionRing (End X)` for a simple object needs only a preadditive category with kernels (`Mathlib/CategoryTheory/Preadditive/Schur.lean`, line 67), which `P(φ)` is once it is abelian. Drop the linearity clause, or keep it only for the sentence that `End(E)` is then a division algebra over `k`.

## N01 — Proposed names in code font are not declared

`Slicing.ext`, `s.phiPlus`, `s.phiMinus`, `s.hnFactor`, `TStructure.IsBounded`, `StabilityFunction`, `σ.mass`, `Slicing.IsLocallyFinite`, `σ.IsStable`, `GL2PlusCover` and `TorsionTheory.HasTorsionSequences` appear in backticks but are declared nowhere, so a reader cannot tell a proposal from a declaration of `Suggested.lean`. Write them in prose ("a predicate we call …") or declare them.

## N02 — "onto the open ray" in the Summary

Line 8–9: the central charge sends a nonzero semistable object of phase `φ` to a point of the open ray through `exp(iπφ)`, not "onto" it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2 uniqueness, extreme phases, triangle inequality | triangle `A → E → B`, top factor `A₁ → E` | composite to `B` nonzero ⇒ `φ⁺E ≤ φ⁺B`; else factors through `A` ⇒ `φ⁺E ≤ φ⁺A` | holds for nonzero vertices | none |
| §0.2 Checks | `P = 0`; shift by `c`, `c = 1` | nonzero object has no filtration; `φ⁺` drops by `c`, `P(φ+1) = P(φ)[1] ≠ P(φ)` | true | none |
| §0.3 interval subcategories | `I = ∅`, `I = {φ}`, `I = [t, t+1]` | `P(∅)` = zero objects (n = 0); `P({φ}) = P(φ)` (n ≤ 1); Lemma 3.4: `φ⁺A > φ⁺E ≥ t ≥ φ⁺B − 1` contradiction | true; "nonempty" needed for extension closure | none |
| §0.4 `edist` | `s = t`; shift by `c`; no admissible `ε` | 0; `|c|`; `⊤` (empty infimum) | symmetric form equals Bridgeland's sup; zero distance ⇒ equal | none |
| §1.1 slicing of a heart | `P(n) = A[n − 1]` | `P((0,1]) = P(1) = A` | consistent with §2.3 | none |
| §1.2 t-structure of a slicing | `le n`, `ge n` at `a`, `a + 1` | `le n = P(> a − n)`; `(a+1).le n = P(> a+1−n) = a.le (n−1)`; `ge` likewise | index shift correct | none |
| §1.2 `P(φ)` abelian | `A₂` quiver slicing, `P(φ) = add(P₁, S₁)`, `P(ψ) = add(S₂)` | `ker(P₁ → S₁) = S₂ ∉ P(φ)`; mono + epi, not iso | **false** | R01 |
| §2.1 stability functions, Checks | `i·dim`, `−dim`, `dim`; quiver `Z(S₁) = −1+i`, `Z(S₂) = 1+i` | phases 1/2; 1; excluded; `1/4 < 1/2 < 3/4`, exchanged: HN `0 ⊂ S₂ ⊂ P₁` | true | none |
| §2.2 / §2.3 pre-stability, Prop. 5.3 | `−dim` vs `i·dim` on `D^b(Vect)` | `k ∈ P(1)` vs `k ∈ P(1/2)`, same heart | true | none |
| §3.1 support property, Checks | `v = 0`; `Λ = ℤ`, `Z(1) = i`; `Λ = ℤ²`, `Z = i(a + b√2)` | no σ; `Q = |Z_ℝ|²` works; kernel line, `Q = 0` there fails | true | none |
| §3.1 norm form, finiteness | `Q = K²|Z_ℝ|² − ‖·‖²` | negative on kernel, `≥ 0` on semistables; lattice points in ball of radius `Km` finite | true | none |
| §3.2 local finiteness | Bridgeland Def. 5.7 | `η > 0` there, `η ∈ (0, 1/2)` here | compatible | none |
| §3.4 stable objects | Mathlib Schur instance | needs kernels only | linearity unused | C02 |
| §4.2 Lemma 2.9 | `x = 0` | `Q(0) = 0 ≥ 0`, `0 < sin(πε)·0` false | hypothesis unsatisfiable | R03 |
| §4.2 topology (Lean instance) | balls around arbitrary `s` | `induced Z ⊓ generateFrom balls` = coarsest with both maps continuous | agrees with README | none |
| §4.3 metric, Check | `Λ = ℤ²`, image `ℤ × 0`, charges differing at `(0,1)` | same slicing, same masses ⇒ `d = 0`, distinct points | true | none |
| §5.1 deformation, Lean | `Λ = 0`, `C = 0`; infinite-rank `Λ`; `hσ` vs `negDefKernelCharges` | one point → one point; fails without `Module.Finite` (binder present); `σ.Z ∈` set by `hσ.1` | statement matches BMS A.5 | R04 (IsTriangulated) |
| §5.2 manifold | charts `e ∘ Z` | transition maps identity restrictions | fine | none |
| §6.1 cover, Check | `(1, φ+1)`, `(−1, φ+1)`, `λ = −1` | `−e^{iπφ}` not positive multiple; is; `exp(iπ) = −1`, `f = φ + 1` | true | none |
| §6.2 `ℂ`-action, Convention 11 | ray check; `λ = 1`, `λ = 2`; `([1], −1)` | `exp(−iπλ)·m e^{iπ(φ+Re λ)} = m′e^{iπφ}`; `(−Z, P(φ+1))` both; `2·σ ≠ σ` | signs consistent in README and Lean | R02 (sorry'd instance) |
| §7.1 tilt, Checks | `F = 0`, `T = 0` | `A♯ = A`; `A♯ = A[1]` | true | none |
| §7.2 tilting stability conditions | `b ∈ (0,1)` | tilt `= P((b, b+1])` = heart of `b·σ` | true | none |
| §7.3 walls | primitive `v(E)`, JH factor `A` with `v(A) ∥ v(E)` | `v(A) = n·v(E)`, `|Z(A)| < |Z(E)|` impossible | primitive ⇒ stable off walls | none |
| §8.1 vector spaces | `λ·σ₀` | `Z = e^{π Im λ} e^{iπ(1/2 − Re λ)}`; phase of `k` is `1/2 − Re λ`; `λ` unique | true; `v` type-checks against pinned `boundedDerivedK0Equiv`, `finrankEquiv` | none |
| §8.2 finite-length hearts, Check | quiver, `S = {P₁}` | `P₁` semistable iff `φ(S₂) ≤ φ(S₁)`; sign change crosses wall | true | none |

- Source locators checked against the text: 34 (Bridgeland 2007: 17; Bayer 2019: 7; Bayer–Macrì–Stellari App. A: 4 items A.2–A.5; Bridgeland K3: 3; Huybrechts: 3), all found as cited except the attribution in R01.
- Library declarations opened at the pin: 14 (Mathlib `TStructure` Basic.lean l.54, `heart` Heart.lean l.44, `bounded` l.262, `TorsionTheory` Basic.lean l.66, Schur.lean l.67; Tau Ceti `TriangulatedK0` Triangulated.lean l.152, `of_shift_one` l.206, `map` l.340, `mapEquiv` l.381, `boundedDerivedK0Equiv` Derived/Basic.lean l.320, `finrankEquiv`, others by grep).
- Cross-roadmap citations resolved: ZigzagPreprojective §8.2 (on main, "Spherical twists and transfer"), ScatteringDiagrams, CountingBundlesAndHallAlgebrasOfCurves (on main).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (7 warnings, two of them on definitions: R02). `#check @name` types compared with the README: `IsTriangulated` absent everywhere (R04); `Module.Free`, `Module.Finite`, `EssentiallySmall` present where needed.
- One-tactic probe: no stated theorem closes by `simp`, `rfl` or one lemma; nothing is padding.

Overlap check: read StableInfinityCategories, PrestableInfinityCategories, GrothendieckEulerForms, StablePeriodicCurved (and TiltingTheory); nothing shared (their t-structures are on stable ∞-categories; GrothendieckEulerForms owns the `K₀` groups this roadmap cites through Tau Ceti; no roadmap states slicings, the Happel–Reiten–Smalø tilt or a `JordanHolderLattice` on subobjects).

Source independence: 11 passages compared with 5 sources, none shared; largest share Bridgeland 2007, about 18 of 29 locators in the layers; contents compared with Bridgeland 2007 (§§2–9): independent (Layers 0–1 precede stability functions, Layers 3, 7, 8 come from other sources; the order is forced by the *Needs:* lines).

Research link: The headline is the deformation theorem of Bridgeland (2007, Theorem 1.2) in the effective form of Bayer–Macrì–Stellari (2016, Proposition A.5) and Bayer (2019); Layer 7 is the wall-and-chamber input of Bridgeland's K3 paper (2008, §9). Rests on the README's references and the texts read.

## Not verifiable

- Happel–Reiten–Smalø, Chapter I, Proposition 2.1 (AMS Memoir): no legal copy; the tilt statement was checked against Huybrechts, Proposition 1.17 and the sentence after it.
- Kontsevich–Soibelman, §§1.2 and 2.1: not opened; the support property was checked in Bayer–Macrì–Stellari, Definitions A.2–A.3 and Lemma A.4, which attribute it there.
- `TauCeti.RankDegree` and `Order/HarderNarasimhan/` on Tau Ceti's main branch: not read (absent at the pin).
- Ownership against open pull requests was checked through the roadmap search tools at their indexed heads only.

Automatic checks set aside as false positives: the TeX-syntax scanner flagged `sup_{E ≠ 0}` at line 460, which is inside a code span that runs over a line break.

## Source issues

- **Misprint** in Bayer 2019 (arXiv:1606.02169v3) at §2, p. 4, the display before Definition 2.4: the source says the slicing of a heart `A` is `S(φ) = A[φ]` for integer `φ`; it should be `A[φ − 1]` for the heart `P(0, 1]` of Proposition 2.6 to be `A`; affects nothing.

## For the human reviewers

- **Licence.** The README's Provenance section names the author's public repository derived-alg-geo-lean (MIT/Apache-2.0) as formalising Layers 0–5; `Suggested.lean` was not compared with it for adapted declarations.
- **Not tested.** Happel–Reiten–Smalø (AMS Memoir 575) could not be read; one locator (§7.1) rests on Huybrechts' notes instead.
