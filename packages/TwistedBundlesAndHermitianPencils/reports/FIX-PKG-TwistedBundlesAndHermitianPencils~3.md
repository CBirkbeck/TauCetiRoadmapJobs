# FIX-PKG-TwistedBundlesAndHermitianPencils~3

This round repairs the package review `REV-PKG-TwistedBundlesAndHermitianPencils~2`. The review has
three findings (F01–F03), four small corrections (C01–C04) and two format notes (N01–N02).

Files changed, all under `packages/TwistedBundlesAndHermitianPencils/`:
- `README.md`
- `Suggested.lean`: docstring only; the theorem is unchanged.
- `sources.toml`: the OAI26lib locator.
- `additions.json`: a second record.
- `additions/multiplication-by-n-surjective-on-connected-commutative-groups.md`: its route.
- the new unit `additions/ell-adic-kummer-sequence-and-tate-module-of-brauer-group.md`.

`metadata.toml` and `design/plan.json` are unchanged. The worker's check does not require a plan gap for an addition record, and the plan's `gaps` list is not re-planned in a package.

## F01 (P2) — not actionable in this package: the filed §6 rests on RankGapsOnThickCrosses, which is neither on main, nor an open pull request, nor in the merge order, and the accepted design moved §6 to Part IV

Old: the Scope paragraph named cochain-gerbe classes and the pointed-gerbe comparison as outside the roadmap. New: the same paragraph now lists all of the omitted material in timeless wording: existence, uniqueness, products and pullbacks; the Kummer reading; triviality along Z; vanishing with a generic line; the pointed-gerbe comparison; and the H²(X, j_!j^*A) classification for AlgebraicModuliForArithmeticGeometry.

## F02 (P2) — applied

Old: §§1.2–1.3 were proved here, and the Scope said that this roadmap owns the ℓ-adic limit. New: the unit SchemeAndStackFoundations §2.26 states and proves 1.1(c), 1.2(a)–(c) and 1.3. Layer 1 now writes them out, cites them and proves only 1.1(b) and 1.2(d). The Summary, headline list, Scope, contracts and Dependencies follow. The Needs lines cite §2.26 by its title.

## F03 (P2) — applied

Old: five filed statements appeared only in wider form, and two definitions were narrower than filed. New: each wider section carries the filed form as an "In particular" sentence (2.2, 2.4, 3.1, 3.2, 5.1). "Strong at ℓ" is now defined for every prime ℓ, and curve-zero classes and the bound for every m ≥ 1 and every prime ℓ. ℓ ≠ p and "m invertible" stay on the clauses that need them, and the B = 1 Check is added.

## C01 (small) — disputed

The review asks that the Needs line of 0.1 cite "GroupSchemesOverABase §§4.6 and 4.10". I tried this on a scratch copy of the README, and the section gate rejects it:

```
UNRESOLVED: …README.md:177: GroupSchemesOverABase §4.10: not in the README
sections: 1 finding(s) against 8c9484b1fba1
```

The gate resolves Needs citations against main and does not apply the additions. A Needs line therefore has to cite a new supplier section by its title until the port. The id is already cited in the route, the Dependencies, the Scope and the contracts, which is what the additions check reads. The same holds for §2.26 (F02).

## Small corrections and format notes applied

- **C02.** In Conventions (v), the Check now reads μ_(ℓⁿ) ⊂ μ_(ℓⁿ⁺¹).
- **C03.** The Scope library paragraph now says "state and prove". I opened the library's Strong.lean as text: its StrongTate lemmas `zero`, `restrict`, `detect` and `of_injective` are proved there. The SurfaceTate files only "state" the bound and the exclusion interface. The paragraph adds: "The library is consulted as text here; it is not built against the pins."
- **C04.** The route of the GroupSchemesOverABase §4.10 unit now names its inputs and adds them to its Needs:
  - the Nullstellensatz step: `AlgebraicGeometry.LocallyOfFiniteType.jacobsonSpace`, `nonempty_inter_closedPoints` and `AlgebraicGeometry.pointOfClosedPoint`;
  - étaleness at the unit: Nakayama, then miracle flatness via `TauCeti.Algebra.flat_of_isCohenMacaulay` and `TauCeti.IsRegularLocalRing.isCohenMacaulay`, then `AlgebraicGeometry.Etale.iff_flat_and_formallyUnramified`, with "locally of finite presentation" named, since that lemma has it as a third conjunct;
  - étale descent along Spec k̄ → Spec k: Mathlib's `DescendsAlong` instance, used through `CategoryTheory.MorphismProperty.of_isPullback_of_descendsAlong`.
- **N02.** README 3.2 now cites KummerCohomology/Birational.lean (`br_birational`), and so do the References. The `sources.toml` locator drops SurfaceStrong.lean, the EffectivePlaces folder and FrobeniusGerm.lean, and gives the declarations cited from each file.
- **N01.** Nothing can be done in the package; see the maintainer notes.

## Checks run

All commands were run from the worker directory or the content directory. Paths are shown relative to them.

**Lean**, `lake env lean <Suggested.lean>` from the content directory:

```
…/Suggested.lean:62:8: warning: declaration uses `sorry`
```

That is the only message: one theorem with `sorry`, no `set_option`, no sorry'd data.

**Depcheck**, `tauceti-roadmap … gate --depcheck <README> --name TwistedBundlesAndHermitianPencils --order board/merge-order/ORDER.txt --movable --content content`:

```
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. WeilConjectures (ORDER line 149) and SchemeAndStackFoundations stand before this roadmap (line 306).

**Sections**, `tauceti-roadmap … gate --sections <README> --name TwistedBundlesAndHermitianPencils --content content`:

```
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Additions**, the worker's `additions.package_problems` on the package with its plan and `content/TauCetiRoadmap`:

```
[]
```

Both records apply. The §2.26 unit takes the next id at the end of SchemeAndStackFoundations Layer 2: the last unit on main is §2.25, followed by Examples, and no 2.26 is mentioned anywhere. No open pull request or board package adds one. The README cites both ids.

**Object file.** `lake build TauCeti.RingTheory.RegularLocalRing.MiracleFlatness` was run because its object file was missing, for the `#check` of `flat_of_isCohenMacaulay`. The build completed successfully.

## `#check` pass

For Suggested.lean, `#check @TauCetiRoadmap.TwistedBundlesAndHermitianPencils.exists_pow_eq_pow_of_numericallyTrivial` gives:

```
∀ (k : Type u_1) [Field k] [IsAlgClosed k] {X : Scheme} (x : X ⟶ Spec ↧k) [IsProper x],
  ∃ m, 0 < m ∧ ∀ (a : LineBundleClass X), NumericallyTrivial k x a →
    ∀ (n : ℕ), ↑n ≠ 0 → ∃ b, a ^ m = b ^ n
```

This is README 0.1 as written: k is algebraically closed, X is proper, m ≥ 1 depends on X only, and for every numerically trivial a and every n invertible in k, a^m is an n-th power. The theorem is unchanged, and it is the only backticked name of this roadmap's own that the README uses.

All library names added in this round resolve at the pins, each in a scratch file importing its module:

| name | resolved signature (abridged) | use checked |
|---|---|---|
| `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` | `f : X ⟶ Y` smooth, `Y` locally noetherian with regular stalks ⊢ stalks of `X` regular | Y = Spec k (3.1) |
| `TauCeti.Algebra.flat_of_isCohenMacaulay` | `R` regular local, `S` CM noetherian local, local hom, dim S = dim R + dim S/m_R S ⊢ flat | dims 1 = 1 + 0 (unit 4.10) |
| `TauCeti.IsRegularLocalRing.isCohenMacaulay` | regular local ⊢ `Module.IsCohenMacaulay R R` | unit 4.10 |
| `AlgebraicGeometry.Etale.iff_flat_and_formallyUnramified` | `Etale f ↔ Flat f ∧ FormallyUnramified f ∧ LocallyOfFinitePresentation f` | third conjunct now named (unit 4.10) |
| `CategoryTheory.MorphismProperty.of_isPullback_of_descendsAlong` | `[P.DescendsAlong Q]`, pullback square, `Q f`, `P fst` ⊢ `P g` | unit 4.10 |
| `AlgebraicGeometry.LocallyOfFiniteType.jacobsonSpace` | lft over Jacobson ⊢ Jacobson | unit 4.10 |
| `nonempty_inter_closedPoints` | Jacobson, `Z` nonempty locally closed ⊢ meets closed points | unit 4.10 |
| `AlgebraicGeometry.pointOfClosedPoint` | lft over alg. closed `K`, closed `x` ⊢ `Spec K ⟶ X` | unit 4.10 |
| `CategoryTheory.CommGrp.instPreadditive` | Tau Ceti module `TauCeti.CategoryTheory.Monoidal.Cartesian.CommGrp` | unit 4.10 (unchanged) |
| `TauCeti.GroupScheme.surjective_of_isOpen_range` | open range onto connected lft group over alg. closed field ⊢ surjective | unit 4.10 (unchanged) |
| `TauCeti.TateModule`, `….instIsTorsionFreePadicInt`, `….map_injective_of_injective` | as stated | §2.26 unit, 1.3, 3.1 |
| `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing` | noetherian local `R`, finite `M`, `I ≠ ⊤` ⊢ `⨅ I^i • ⊤ = ⊥` | §2.26 unit, with R = ℤ_ℓ |
| `CategoryTheory.Sheaf.H`, `PadicInt`, `Padic` | as stated | §2.26 unit, Layer 1 |

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §2.22 | main, line 6227 | yes: `brauer_kummer_sequence`, 0 → Pic/n → H²(μ_n) → Br′[n] → 0 | clause (a) |
| 1.1 | SchemeAndStackFoundations §2.26 | addition unit | yes: *kummer_transition* with both morphisms and their effect on c₁, Pic/n and Br′ | clause (c); Needs cites it by title |
| 1.1 | SchemeAndStackFoundations §§2.1, 2.11 | main, lines 5389 ff. | yes: `pullback_δ`, `hilbert90` and the Kummer sequence | unchanged use |
| 1.2 | SchemeAndStackFoundations §2.26 | addition unit | yes: *ellAdic_kummer_sequence* and *ellAdic_tower_strict* (strictness, finiteness, finite generation) | (a)–(c) |
| 1.3 | SchemeAndStackFoundations §2.26 | addition unit | yes: *ellAdic_kummer_kernel* (ker κ = S, saturation, rational form, rank) | (a)–(d) |
| 2.2 | WeilConjectures §7.12 | main, line 1629 | yes: injectivity of Num ⊗ ℚ_ℓ → H²(ℚ_ℓ(1)) for surfaces over finite fields | comparison in the "In particular", not a prerequisite |
| 2.2 | SchemeAndStackFoundations §5.10 | main, line 9817 | yes: Num S free of finite rank | comparison |
| 3.1 | Tau Ceti `isRegularLocalRing_stalk_of_smooth` | pinned, `#check` | yes, with Y = Spec k | added to Needs and contracts |
| 3.2 | OAI26lib, Birational.lean, `br_birational` | sources cache, read as text | yes: Y smooth integral over alg. closed k, iso over nonempty open, ℓ invertible ⊢ injective on T_ℓ | N02 |
| 4.2 | §2.1(d) → SchemeAndStackFoundations §2.16 | main, line 5625 | yes: `curve_Gm_cohomology`, H²(C, 𝔾_m) = 0 | used for every ℓ, including ℓ = p |
| 4.3 | SchemeAndStackFoundations §2.26 | addition unit | yes: the strictness route, applied to j_!μ_(ℓⁿ) | |
| 4.4 | Conventions (iii) | here | yes: root data only for n invertible | ℓ = char k remark |
| unit §2.26 | SchemeAndStackFoundations §§2.11, 2.22 | main, lines 5389, 6227 | yes: Kummer sequence, `hilbert90`, `brauer_kummer_sequence` | supplier-local ids |
| unit §4.10 | GroupSchemesOverABase §§4.5, 4.6 | main | yes: `exists_reduced_subgroup`, identity component | unchanged |

## Adversarial pass on the changed statements

| statement | test | computed value | verdict |
|---|---|---|---|
| §2.26 *kummer_transition*, down the tower | ℙ¹ over ℂ, m = 2, n = 3; H²(ℙ¹, μ_6) ≅ ℤ/6 by the trace; ω^a ↦ ω^(2a) = (ω²)^a | c₁ = 1 ∈ ℤ/6 ↦ 1 ∈ ℤ/3 | holds |
| §2.26 *kummer_transition*, inclusion | the same, μ_3 ⊂ μ_6, (ω²)^a ↦ ω^(2a) | 1 ∈ ℤ/3 ↦ 2 = m·c₁ ∈ ℤ/6 | holds |
| §2.26 *kummer_transition*, squares | quotient term: u^n ∘ u^m = u^(mn); inclusion morphism: u^m ∘ u^n = u^(mn) ∘ id | both commute | holds |
| §2.26 *ellAdic_kummer_sequence* | Spec ℝ, ℓ = 2: H²(μ_(2ⁿ)) = Br(ℝ)[2ⁿ] = ℤ/2; transitions ×2 | limit 0 = T_2 Br(ℝ) | holds |
| §2.26 *ellAdic_tower_strict*, finiteness needed | Spec ℂ(t), i = 1: ℂ(t)^×/ℓⁿ = ⊕_a ℤ/ℓⁿ, ℂ^× being divisible | the limit contains ⊕_a ℤ_ℓ, of infinite rank | Check correct |
| §2.26 *ellAdic_kummer_kernel*, finite generation needed | ⊔_ℕ ℙ¹_ℂ: H² = ∏ ℤ_ℓ = ker κ; S has coordinates in finitely generated subgroups | S ≠ ker κ | Check correct |
| 2.2 In particular | ℙ¹ × ℙ¹ over 𝔽̄_p | Num ⊗ ℚ_ℓ = ℚ_ℓ² → H² = ℚ_ℓ², injective, image N | holds |
| 2.4 In particular | ℙ², f = id, q = 1 | V_ℓ = 0, so x = 0 and y = 0 | holds |
| 3.1 In particular, irreducibility needed | X = A ⊔ A, A a complex abelian surface with ρ = 3; η′ to the generic point of the first copy | T_ℓ Br(A) has rank 6 − 3 = 3 on the second copy and is killed | the hypothesis is necessary |
| 3.1 In particular, n invertible | 𝔸¹ over 𝔽̄_p, n = 2 ≠ p | H²(𝔸¹, μ_2) = 0 ⇒ Br[2] = 0 | holds |
| 3.2 In particular, nonempty V needed | X = ∅, V = ∅, Y = A as above | T_ℓ g^* : ℤ_ℓ³ → 0 is not injective | the hypothesis is necessary |
| 4.2 at ℓ = p | Spec k and a curve C | T_p Br(k) = 0; H²(C, 𝔾_m) = 0 | strong at p, as stated |
| 4.2, F_n-form at ℓ = p | ν_n^*F_n^* = pⁿ and T_p is torsion-free | the equivalence also holds at ℓ = p | ℓ ≠ p kept as in 4.1's statement (conservative) |
| 4.4, curve-zero for every m | m = p in characteristic p | a subgroup, stable under f^* (the argument does not use m) | holds |
| 4.4, bound at ℓ = char k | root data of order ℓᵗ only for t = 0; H²(X, Z; ℤ/1) = 0 | v = 0, b = 1, B = 1 | new Check correct |
| 5.1 In particular | Z = i(D), D a smooth integral curve, closed immersion | Z is smooth of dimension one | a special case |
| unit §4.10, miracle flatness | O = O_(H,e) of dimension d; φ(m)O = m | d = d + 0 | hypothesis met |

## Beyond the filed text

- **The unit SchemeAndStackFoundations §2.26** carries the filed addition. Its *kummer_transition* states both directions: the inclusion direction is filed only inside the old 1.1(c). Its finiteness clause holds for every degree i. It has four Checks (Spec ℝ; inclusion against transition; Spec ℂ(t); ⊔ ℙ¹_ℂ). It has no `.lean` file: the pins have no power maps between `muEtale` sheaves and no Hilbert 90 on the small étale site, the same reason §2.22's sheaf-level statements are README-only.
- **The unit §4.10.** Its route now names the C04 inputs and the finite-presentation step.
- **3.1** cites the Tau Ceti regularity lemma for the smooth case.
- **4.4** adds the remark that the bound is informative only for ℓ ≠ char k.

## Doubts about the filed text

- In the filed §4(b) the F_n-form equivalence carries no ℓ ≠ p. Torsion-freeness alone gives it at ℓ = p as well. The README keeps ℓ ≠ p there, as 4.1 states it, and the review asked for that.
- The review lists R02 (which roadmap owns the ℓ-adic limit) for the human reviewers. This round follows the filed placement in SchemeAndStackFoundations. If the maintainers prefer this roadmap as owner, the change can be reverted by dropping the record and restoring §§1.2–1.3's routes.

## For the maintainer

- **Port lines (N01) for GroupSchemesOverABase:** "4.10 uses 4.5 and 4.6" in the Layer 4 Dependencies, and a Downstream entry for TwistedBundlesAndHermitianPencils §0.1.
- **Port lines for SchemeAndStackFoundations:** "2.26 uses 2.11 and 2.22" in the Layer 2 Dependencies, and a Downstream entry for TwistedBundlesAndHermitianPencils Layer 1 and §4.3.
- **After the port**, the Needs lines of 0.1, 1.1, 1.2 and 1.3 can cite GroupSchemesOverABase §4.10 and SchemeAndStackFoundations §2.26 by id (C01).
- **F01** stays open for the people who own the filing. Either RankGapsOnThickCrosses is ordered before this roadmap and §6 becomes Layer 6 (ids 6.1–6.4 are free), or the move to Part IV is recorded.
- **No existing cited name changed.** The Krull intersection name moved from 1.3's Needs and the Mathlib contracts into the §2.26 unit.
- **Overview:** 512 words (510 before).

## Filed text

| filed section | status |
|---|---|
| §1(a) (finite-level Kummer sequence) | cited: SchemeAndStackFoundations §2.22 (1.1(a)) |
| §1(b)–(c) and the Needs addition (ℓ-adic limit, strictness, finite generation, span and saturation) | moved: SchemeAndStackFoundations §2.26, written out in 1.1(c), 1.2(a)–(c), 1.3 (corrected: F02) |
| §2(b) (surface over an algebraic closure of a finite field) | corrected: F03 (2.2, "In particular", citing WeilConjectures §7.12 and SchemeAndStackFoundations §5.10) |
| §2(d) (q ∈ ℕ, integral surface) | corrected: F03 (2.4, "In particular") |
| §3(a) (smooth irreducible X, flat monomorphism, n ≠ 0 in k) | corrected: F03 (3.1, "In particular") |
| §3(b) (birational injectivity on T_ℓ) | corrected: F03 (3.2, "In particular"), cited: OAI26lib Birational.lean |
| §4(b) ("strong at ℓ" for every prime ℓ) | corrected: F03 (4.2) |
| §4(d) (curve-zero for every m ≥ 1, bound for every prime ℓ) | corrected: F03 (4.4, with the B = 1 Check) |
| §5(a) (pair (X, i(D))) | corrected: F03 (5.1, "In particular") |
| §6(a)–(d), the bridge and the addition to AlgebraicModuliForArithmeticGeometry | NOT CARRIED: absent from the accepted design; listed in Scope (F01) |
