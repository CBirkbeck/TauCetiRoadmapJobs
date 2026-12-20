# FIX-RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~2

Repair of red-team round 2. Pass a had no finding, one small correction (C01) and two format notes (N01, N02). Pass b had one finding (F01, P2) and one format note (N01 = a/N02). F01 is applied: clauses (iv) and (v) and the five-term equivalence are now stated in `Suggested.lean`. The rest are applied too, a/N01 with another target section (evidence below).

## RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~2b/F01 (P2) — applied

Old: (iv) and (v) were "not statable", since the pin "lacks the Mumford map". New: `IsSymmetricPrincipal L` (ample, `[−1]`-symmetric class, `TauCeti.GroupScheme.mumfordPicardMap` injective on every T), `PrincipalPeriodBound`, `NoPersistentInfiniteSha`, and `shaFiniteness_tfae` on (i)–(v). README 2.1 now proves the injectivity criterion, with its route and four Checks. Also updated: the Conventions, the 2.2 Lean line, Dependencies, contracts and module docstring.

## RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~2a/C01 (small correction) — applied

Old: the Needs line of 3.3 was "SelmerIwasawaCohomology §2.12a; HeightsRationalPointsAndObstructions §1.0a", and Layer 3's Dependencies said the same. New: "SelmerIwasawaCohomology §2.12a." in both places. §2.12a itself states the point groups, integer multiplication and `AbelianVariety.torsion A n L` "with inclusion for `n | m`". Heights §1.0a's own Needs cites "SelmerIwasawaCohomology §2.12a for the number-field point, kernel and conjugation interfaces".

## RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~2a/N01 (format note) — applied differently

The note proposed "of AbelianSchemesAndArithmeticModuli §A0.2, as used in its §A2.3". But §A0.2 ("Field and elliptic boundaries") never mentions the self-duality. The name is defined in that roadmap's Conventions, in "The Mumford map" bullet. New text in the 2.4 Check: "the positive self-duality `a ↦ O((−a) − (0))`, which the Conventions of AbelianSchemesAndArithmeticModuli name and which is `φ_{O((0))}` (AbelianSchemesAndArithmeticModuli §A2.3)".

## RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~2a/N02, RT-TorsorPointsAndPairingIncrementsForTateShafarevichClasses~2b/N01 (format note) — applied

In the route of 1.2, old: "(AbelianSchemesAndArithmeticModuli §§A3.1, A3.3 and A3.4, the quasi-inverse used in its §§A6.4 and A6.41)". New: "(AbelianSchemesAndArithmeticModuli §§A3.1, A3.3 and A3.4); ψ is n times the quasi-inverse of φ in Hom⁰ that AbelianSchemesAndArithmeticModuli §A6.41 uses". §A6.4 is dropped and the Needs line is unchanged. No other "its §" citation remains in the README (`grep -a "its §"`: none).

## Evidence for F01

- Pin, `TauCeti/AlgebraicGeometry/PicardFunctor/Mumford.lean`: `mumfordPicardMap L : uliftYoneda.obj G ⟶ rigidifiedPicardFunctor G.hom η[G].left _ ⋙ forget CommGrpCat`. By `toLineBundleClass_mumfordPicardMap_app`, its class at `a` is `((fst ≫ a) * snd)^*L / ((fst ≫ a)^*L · snd^*L) · (toUnit ≫ η)^*L`. That is the rigidified class `t_a^*L_T ⊗ L_T⁻¹ ⊗ π_T^*(a^*L)⁻¹ ⊗ π_T^*(e^*L)` that AbelianSchemesAndArithmeticModuli §A2.3 uses to define φ_L.
- `rigidifiedPicardFunctor` (`PicardFunctor/Rigidified.lean`) is the functor of isomorphism classes of line bundles on `X_T` rigidified along the section. AbelianSchemesAndArithmeticModuli §A2.2 says that a point of `A^∨` over T is such a class. So the family is φ_L followed by an injection.
- Criterion, as stated in 2.1. Let L be ample. Then φ_L is a homomorphism (§A2.3) and an isogeny (§A2.5, `Polarization.ofAmple` and `Polarization.isogeny`). The family is injective on every T exactly when `K(L)(T) = 0` for every T, that is, when the kernel scheme is trivial. An isogeny has the rank of its kernel (§A3.1), so it is an isomorphism exactly when that kernel is trivial.
- `LineBundleClass.IsAmple` (`LineBundle/Ample.lean`) means: X is quasi-compact, and every point lies in an affine non-vanishing locus of a section of a positive power. That is EGA ampleness, which on a scheme proper over K is ampleness over K.
- The quantifier must run over every T. Take E supersingular in characteristic 2 and `L = O(2·(0))`. Then `K(L) = E[2]` has no nonzero point over any field. The two E[2]-points, the inclusion and zero, have the same image under the family.
- r2a's "Questions for the author" (a statement of principality that avoids the dual) is answered by this repair.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsSymmetricPrincipal`, E with `O((0))` | elliptic E over K | degree 1 > 0, ample; `[−1]^{-1}(0) = 0`, so symmetric; `φ(a) = O((−a) − (0))`, kernel 0 (§A2.2 Check, §A2.4 Check "degree one") | passes | Check added |
| same, `O(2·(0))` | E ordinary; E supersingular in char 2 | `φ = [2]` under the self-duality (§A2.3), kernel E[2] of rank 4 (§A2.5 Check, m = 2); in char 2 supersingular `E[2](L) = 0` for every field L, but `i ≠ 0 : E[2] → E` with `φ∘i = [2]∘i = 0` | fails (correct); separates "all T" from "field points" | Check added |
| same, `O((P))`, 2P ≠ 0 | E | `φ_{O((P))} = φ_{O((0))}` (translate, §A2.3), injective; `[−1]^*O((P)) = O((−P))`, `(−P) − (P)` principal iff 2P = 0 | fails symmetry (correct) | Check added |
| same, `O(−(0))` | E | `[−1]^*` fixes it; `φ = −φ_{O((0))}` = [−1] ∘ self-duality, an isomorphism; degree −1, not ample (§A2.5 Check) | fails only by ampleness | Check added (negative control) |
| same, trivial bundle | A = Spec K; A of dimension g > 0 | Spec K: affine, so `O` is ample; the point functor is a singleton, so injective; passes. g > 0: `φ_O = 0` sends all of `A(T)` to 1, not injective; not ample | as expected; zero A is not geometrically simple, so (iv) and (v) are vacuous on it | none |
| criterion of 2.1 (both directions) | φ_L iso; φ_L with kernel μ₂ or α₂ | iso gives the composite of an iso and an injection: injective. Kernel H ≠ 0: `H ⊂ A` and `0` are distinct H-points with the same image | true | new statement |
| `PrincipalPeriodBound` vs README (iv) | ∀ L form against ∃ L form | `∀ L, P L → Q` ⇔ `(∃ L, P L) → Q` | equal | new def |
| `NoPersistentInfiniteSha` vs README (v) | F′ = F with `Algebra.id`; F′ ⊋ F | `¬∃(F,X,L) ∀F′ ¬Finite` ⇔ `∀(F,X,L) ∃F′ Finite` (classically); a number field that is an F-algebra is finite over F, since F → F′ is ℚ-linear and `[F′:ℚ] < ∞` | equal | new def |
| `shaFiniteness_tfae`, 5 terms | (i)⇒(v) at F′ = F; (v)⇒(i) via 1.1 over each F′ ⊇ K; (iv)⇒(iii) via 2.4 and the criterion | the bounds `[F′:F]·n·e` and `[K:k]·n·lcm(e_j)` are unchanged; every F′ can be taken inside `AlgebraicClosure`, in universe u | strongly connected | statement extended |
| 2.4 Check, self-duality citation | `a ↦ O((−a) − (0))` against `φ_{O(0)}` | supplier Conventions: "this sends a to O([−a] − [0]) … (positive self-duality)"; §A2.3 Check: same formula | true | reworded |
| 1.2 route, quasi-inverse | ψ ∘ φ = [n] | ψ' ∈ Hom⁰ with ψ'φ = 1 gives ψ = nψ', which is integral because [n] factors through φ (§§A3.3–A3.4) | true | reworded |
| 3.3 Needs without Heights §1.0a | the uses in the route | `mhQ = P`, multiplication by h on `A[mh]`, `A[m] ⊂ A[mh]`: all in §2.12a (points, integer multiplication, torsion with inclusion for n ∣ m) | covered | citation dropped |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.2 | yes, main | yes | points of `A^∨` = rigidified classes, a subsheaf of the rigidified Picard sheaf |
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.3 | yes, main | yes | φ_L by the same normalised rigidified class; a homomorphism by the cube theorem |
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.5 | yes, main | yes | `Polarization.ofAmple`, `Polarization.isogeny`; Check: `O(−0)` is not a polarisation |
| 2.1 | AbelianSchemesAndArithmeticModuli §A3.1 | yes, main | yes | rank of an isogeny = rank of its kernel |
| 2.1 | AbelianSchemesAndArithmeticModuli §A6.4 | yes, main | yes | unchanged |
| 3.3 | SelmerIwasawaCohomology §2.12a | yes, main | yes | points, [n], torsion inclusions for n ∣ m, descent sequences |

Pinned Tau Ceti names newly cited were checked with `#check` at the pin: `TauCeti.GroupScheme.mumfordPicardMap`, `TauCeti.GroupScheme.mumfordPicardMap_app_tensorProduct`, `TauCeti.GroupScheme.mumfordPicardMap_app_baseChange`, `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`, `TauCeti.AlgebraicGeometry.LineBundleClass.pullback`, `TauCeti.AlgebraicGeometry.LineBundleClass.mk`, `TauCeti.AlgebraicGeometry.InvertibleSheaf`, `TauCeti.AlgebraicGeometry.AbelianVariety.mulBy` and `TauCeti.AlgebraicGeometry.AbelianVariety.Hom.toSchemeHom`. All exist with the types described.

## Checks

- `lake env lean packages/…/Suggested.lean` gives `declaration uses 'sorry'` warnings only, at lines 161, 233, 243 and 288 (the four theorems), and no error. The new import `TauCeti.AlgebraicGeometry.PicardFunctor.Mumford` had no object file. It was built first with `lake build TauCeti.AlgebraicGeometry.PicardFunctor.Mumford` (success, 6300 jobs). The other new imports, `TauCeti.AlgebraicGeometry.LineBundle.Ample` and `TauCeti.AlgebraicGeometry.AbelianVariety.End.Basic`, were already built.
- `#check @name` was run for all 21 declarations in one scratch copy, and each type was compared with the README.
  - `IsSymmetricPrincipal : {K} [Field K] {A : AbelianVariety K} → InvertibleSheaf A.toScheme → Prop`.
  - `PrincipalPeriodBound`, `NoPersistentInfiniteSha : Prop`.
  - `shaFiniteness_tfae : [ShaFiniteness, ShaExponentBound, PeriodBound, PrincipalPeriodBound, NoPersistentInfiniteSha].TFAE`.
  - `#print` with `pp.explicit` shows that the existential binders of `NoPersistentInfiniteSha` (`Field F'`, `NumberField F'`, `Algebra F F'`) are the instances used by `X.baseChange F'` and `sha`.
  - Nothing else changed. No declaration lost a binder.
- Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Full gate on a scratch copy: `set_option=0 … imports=0 statement-hygiene=0 … readme-ids-missing=0 … depcheck=0 gaps=0 … OK`. Its section check was skipped there, so the brief's command above is the authoritative one.
- Worker functions, run locally:
  - `depgraph.sign_problems` on the changed lines: [].
  - `additions.package_problems`: [].
  - `board.file_problems`: [] for README.md, Suggested.lean, metadata.toml, sources.toml and additions.json.
- `roadmaps resolve`: no unresolved cross-roadmap citation or Lean name. It did not check library names on this host, so they were checked with `#check` above.
- No gate failures were listed in the brief.

## Ownership

`roadmaps grep mumfordPicardMap` finds no match on main or in any open roadmap pull request. A search for a "principal iff trivial kernel" statement found none either. The criterion of 2.1 ties the pinned Mumford family to the supplier's φ_L, which is what this roadmap's Lean form needs. It uses only §§A2.2, A2.3, A2.5 and A3.1, which are on main.

## For the maintainer

- The Lean names `IsSymmetricPrincipal`, `PrincipalPeriodBound` and `NoPersistentInfiniteSha` are new. `shaFiniteness_tfae` now lists five propositions, and its indices 1–3 are unchanged. No other roadmap cites these names.
- `Suggested.lean` now imports `TauCeti.AlgebraicGeometry.PicardFunctor.Mumford`. Its object file was not built in this checkout before this round.
