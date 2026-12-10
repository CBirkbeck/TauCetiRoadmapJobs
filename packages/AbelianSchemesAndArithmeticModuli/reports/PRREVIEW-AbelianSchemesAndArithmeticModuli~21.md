# Review of AbelianSchemesAndArithmeticModuli (pull request #5133 at d46e653)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 274 changed lines since `46f53a0`. It checked the two added sections, A1.9 (additive Hom groups, endomorphism rings, ring actions, kernels of ideals, and the actions on `ω_A` and `Lie(A/S)`) and A6.39 (integral powers of the Hodge line and their sections), with the lines added to the scope, the Layer A6 dependencies and the Tau Ceti supplier contracts, against the pinned Tau Ceti and Mathlib, AlgebraicVectorBundles §3.2 and the sections of this roadmap they cite. Every statement holds on the instances computed and every cited declaration and section exists and states what is used, so the folder is accepted; the head is the one the previous review read, which had no finding. There are four small corrections (two about untouched text) and two format notes, none blocking, and one point of provenance for a human.

## C01 — The needs lines of A1.3a and A4.7a do not list A1.9, which now supplies the ring and the actions they use

A1.9(4) ends "This is the ring and the module structure on points that A1.3a uses", and (6) fixes `η · a = ι(a)^*η` as "the convention of A4.7a". Before this change no section gave `End_S(A)` its ring structure over a base; now A1.9 does, but an implementer reading A1.3a's needs line (line 375, "A0.1, A1.1–A1.2; …") or A4.7a's (line 2043, "A1.3, A1.3a; …") is not told that either rests on it.

Adding the citation creates no cycle: A1.9 needs A0.1–A0.3, A1.1–A1.3 and A1.7, none of which needs A1.3a or A4.7a. The smallest change appends "A1.9 (1), (4)" to A1.3a's needs line and "A1.9 (6)" to A4.7a's.

## C02 — The additivity route in A1.9(6) uses the formula for `Ω¹` of a fibre product, which nothing it cites states

The route (line 684) gets `ω_{B ×_S B} = ω_B ⊕ ω_B` from "`Ω¹` of a fibre product is the sum of the two pulled-back `Ω¹`". A1.3 states the invariant-differential isomorphisms and their base change; SchemeAndStackFoundations §3.8 states `Ω¹_{G/S} ≅ f^*e^*Ω¹_{G/S}`; Mathlib's `KaehlerDifferential.tensorKaehlerEquiv` (in `Mathlib/RingTheory/Kaehler/TensorProduct.lean`) is base change, not the product formula. So the step has no provider among the needs.

The step is standard and no stated result depends on this route (additivity of `Lie` also follows from the points description of the tangent space at zero). Saying in (6) that the product formula is part of this target, as (6) already does for additivity and the field comparison, gives the route its provider.

## C03 — Untouched text: `Suggested.lean` declares its own `AbelianScheme` with exactly the fields of Tau Ceti's, so `AbelianScheme.isCommMonObj` there is not the instance A1.9 transfers along

`TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean` (Layer A0, line 70) declares a structure `AbelianScheme` with fields `toOver`, `grpObj`, `isProper`, `smooth`, `geometricallyConnected`; `TauCeti.AlgebraicGeometry.AbelianScheme` in `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean` has the same five. A1.9 makes Tau Ceti's category preadditive "with the commutativity instance of A1.2(2)" (line 607), but the theorem of that name in `Suggested.lean` (line 103) is about the roadmap's copy and gives nothing on Tau Ceti's type.

For a separate pull request: name the Tau Ceti carrier on an *In Tau Ceti:* line in A0.1 and state the Layer A1 and A3 headlines on it. A0.1 keeps its statement.

## C04 — Untouched text: A1.7 names `TauCeti.GroupScheme.isPullback_kernel_scheme`, which the pinned Tau Ceti does not have

A1.7 (line 495), which A1.9(5) relies on for `A[n]`, says this declaration identifies the fibre product of `[n]` with the zero section with Tau Ceti's kernel. At the pin, `TauCeti/AlgebraicGeometry/GroupScheme/Kernel.lean` declares `isPullback_kernel`, `isPullback_kernel_hom` and `isPullback_kernel_left` in that namespace, and no `isPullback_kernel_scheme`; the statement on underlying schemes is `isPullback_kernel_left`. For a separate pull request: write that name.

## N01 — Write A1.9's Tau Ceti names with their `TauCeti.AlgebraicGeometry.` prefix

A1.9 writes `AbelianScheme.baseChangeFunctor`, `AbelianScheme.endBaseChange`, `AbelianScheme.eq_of_baseChange_eq_on_connectedComponents`, `AbelianScheme.identityIsTerminal`, `AbelianScheme.prod`, `AbelianScheme.fieldEquivalence` and four more without the prefix. Read relative to the roadmap's namespace they fall in the `AbelianScheme` namespace of `Suggested.lean`, which declares none of them. The prose says "Tau Ceti's" and gives the namespace once; the full prefix, as written for `TauCeti.GroupScheme.torsion`, removes the ambiguity.

## N02 — "Its sections" at the opening of A6.39 points at the wrong sheaf

At line 3648, "Its sections form the `H⁰(S, O_S)`-module `H⁰(S, λ_H^{⊗k})`" follows a sentence about the dual, so "Its" reads as `λ_H^∨`. "The sections of `λ_H^{⊗k}` form …" says what is meant.

## Questions for the author

- A1.1 (line 301) asks that "the canonical product and pullback comparisons respect the group laws", and A1.9(3) makes `A_S ≅ A` and `(A_T)_{T′} ≅ A_{T′}` "part of this target". Are these the same comparisons? A1.1 does not say which pullback comparisons it covers, so I could not tell whether A1.9(3) should cite it instead.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A1.9(1): preadditive, zero object `S`, biproduct `A ×_S B` | `A = S`; `E × E` | `End_S(S) = {0}`, `0 = 1`; `i₁p₁ + i₂p₂ : (x, y) ↦ (x, 0) + (0, y) = (x, y)` | holds | none |
| A1.9(2): `[n]` is the image of `n` | `n = 0, 1, −1`; `[2]∘[3]`; `Spec K` | zero map, `id`, inversion; `[6]`; pin: `mulBy A n = End.toHom (n : End A)` | holds; agrees with Checks of A3.2 | none |
| A1.9(3): base change injective if `T` meets every component | `S = Spec k ⊔ Spec k`, `T` first copy, `f = (0, id)`; `y² = x³ − x`, `ℚ → ℚ(i)` | `f_T = 0`, `f ≠ 0` (hypothesis fails); `(iy)² = −y² = (−x)³ + x`, so the new automorphism exists; `ℤ → ℤ[i]` injective | holds; both Checks true | none |
| A1.9(3): reduced-base route through the pin | `t ∈ T` over `s`, `κ(s) → κ(t)` | residue-fibre criterion needs equality over `κ(s)`; field-point injectivity over `Spec κ(s)` gives it from `κ(t)` | route closes | none |
| A1.9(4): actions = natural module structures on points | `A = S`; `O = ℤ`; commutative `O` | `O → 0` unital since `0 = 1`; `ι(n) = [n]` forced; `a·u = ι_B(a)∘u = u∘ι_A(a)` is `O`-linear only for commutative `O` | holds | none |
| A1.9(5): `A[𝔞]` | `ℤ[i]` on `ℂ/ℤ[i]`, `𝔞 = (1+i), (2)`; `M₂(ℤ)`, `𝔞 = O e₁₁`; `𝔞 = 0, O`; two-sided `𝔞` | `(1+i)·(1+i)/2 = i ∈ ℤ[i]`, orders `2`, `4`; `(ax, cx) = 0` for all `a, c` iff `x = 0`, so `0 × E`, swap gives `E × 0`; `A`, zero section; `a(bx) = (ab)x`, `ab ∈ 𝔞` | holds | none |
| A1.9(6): `f ↦ f^*` contravariant, additive | `z ↦ iz`; `[p]` in char. `p`; `μ∘(id, 0) = id` | `dz ↦ i dz`; `[p]^* = p = 0` with `[p] ≠ 0`; `μ^*η = (η, η)` | holds; one route input without provider | C02 |
| A6.39: definition | `g = 0`; `k = 0`; `k = −1` | `λ_H = O_S`, algebra `H⁰(O_S)[t, t⁻¹]`; pin: `tensorZPow L (n : ℕ) = tensorPow L n`, `negSucc n ↦ tensorPow L.dual (n+1)` | holds | none |
| A6.39(1): associative, commutative, unital, no sign | local generator `e`; `k = 1, l = −1` | `e^k ⊗ e^l ↦ e^{k+l}` either order; `e ⊗ e^∨ ↦ 1`; pin states only `tensorZPowAddIso_zero_left` | holds; "only the left unit law" confirmed | none |
| A6.39(2): `(b∘c)^♯ = c^♯∘b^♯` | `b = id_S`; `T′ → T → S` | identity; both sides `H⁰(S) → H⁰(T′)`; pin has `mapTensorPowIso_id`, `_comp` for `ℕ` exponents only | holds; "natural exponents only" confirmed | none |
| A6.39(3): `[n]` acts by `n^{gk}` | `g = 1, n = −1, k` odd; `n = 0, k = 0`; swap on `E × E`; `[p]` in char. `p` | `−1`; `0⁰ = 1`; `(0,a)∧(b,0) = −(b,0)∧(0,a)`, so `−1`, `(−1)^k`; `p^g = 0` not a unit | holds; Checks true | none |
| A6.39(3): isogeny of invertible degree `N` | `[N]_A = h∘f` | `f^*∘h^* = (h∘f)^* = N` on `ω_A`, a unit, so `f^*` surjective between rank-`g` bundles, an isomorphism; Deligne at the pin needs finite, flat, finitely presented, constant rank | holds | none |
| A6.39(4): splitting and sign | `ℂ/ℤ[i]`, `ℤ[i] ⊗ ℂ ≅ ℂ × ℂ`; ranks `(1,1)`, `(2,1)` | ranks `(1, 0)`, conjugate action `(0, 1)`; signs `(−1)^1 = −1`, `(−1)^2 = +1`, as AlgebraicVectorBundles §3.2 | holds | none |
| A6.39(5): Siegel factor | `k = 1, 0, −1` | `det(CΩ + D)` (A6.38), `1`, `det(CΩ + D)^{−1}` | consistent | none |
| A1.3a, A4.7a against A1.9's conventions | `η·a = ι(a)^*η` | `(η·a)·b = ι(b)^*ι(a)^*η = ι(ab)^*η = η·(ab)`: a right action | consistent; needs lines lack A1.9 | C01 |
| `Suggested.lean` carrier (untouched) | the two field lists | both: `toOver, grpObj, isProper, smooth, geometricallyConnected` | duplicate carrier | C03 |
| A1.7's kernel square (untouched) | the name at the pin | `isPullback_kernel`, `_hom`, `_left` present; `_scheme` absent | name not at the pin | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A6.39(4) | AlgebraicVectorBundles §3.2 | yes, on main | yes: `det(E ⊞ F) ≅ det E ⊗ det F` for finite locally free `E, F` of locally constant rank, swap sign `(−1)^(rank E · rank F)` | `m` summands by iteration with §3.2's associativity |
| Layer A6 Dependencies (added line) | AlgebraicVectorBundles §3.2 | yes | yes | as above |

- Source locators: the change adds none; the 15 seeded-sample targets lie in untouched text the change neither alters nor depends on, so none was re-read.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 30 names of A1.9, A6.39 and the added contract lines, in `CategoryTheory/Monoidal/Cartesian/CommGrp.lean`, `CategoryTheory/Monoidal/TensorPow/MonoidalFunctor.lean`, `AbelianScheme/{Basic,Product,AbelianVariety,BaseChange,Rigidity,InfinitesimalRigidity}.lean`, `GroupScheme/{Kernel,KilledByRank,Torsion/Basic}.lean`, `AbelianVariety/{TangentSpace,End/Basic}.lean`, `LineBundle/{Power,Dual}.lean`, `VectorBundle/Determinant/Basic.lean`; all present with the stated hypotheses. No `Preadditive` instance on Tau Ceti's `AbelianScheme S` exists at the pin.
- Internal citations resolved: A0.1, A0.2, A0.3(1), A1.1, A1.2(2)–(3), A1.3, A1.3a, A1.7, A3.1, A3.2 (Checks), A3.3, A3.4, A4.7a, A5.8, A6.38; one cross-roadmap citation (AlgebraicVectorBundles §3.2).
- The README as a record: 7 layers at the merge base, all kept; 274 insertions, 0 deletions; A1.9 and A6.39 are new ids that no other roadmap uses for this roadmap.
- Dependency check: `depcheck: 34 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the diff) gives 21 warnings, all `declaration uses sorry`, no error, no `set_option`. The one binder flagged as dropped is not used by its definition's body.
- Pull request text: title and description agree with the head for this folder (two sections at the ends of their layers, insertions only, README only, one new citation of AlgebraicVectorBundles §3.2); the diff outside the four folders the pull request names is empty.
- Downstream use: weight-`k` sections for an abelian scheme with a ring action (the purpose the description names), 5 clauses: abelian scheme over `S` → A0.1; `O`-action → A1.9(4); `λ_H^{⊗k}` → A6.38 with `InvertibleSheaf.tensorZPow` (A6.39); base change of sections → A6.39(2); splitting by idempotents → A6.39(4) with AlgebraicVectorBundles §3.2.

Overlap check: read PELModuli, FaltingsFinitenessAndIsogenyTheorems, FiniteFlatGroupsAndIntegralPadicHodgeTheory, NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII (and ShimuraCompactifications, PELModuliPartII, ArakelovGeometryAndAbelianHeights for the objects); two objects are shared, both owned here: ring maps `O → End_S(A)` (A1.9), consumed by PELModuli's `PELTriple`, and the Hodge line and its powers (A6.38–A6.39), consumed by FaltingsFinitenessAndIsogenyTheorems R28.1.1, ArakelovGeometryAndAbelianHeights and, on their own moduli, ShimuraCompactifications; no roadmap on main defines a kernel `A[𝔞]` of an ideal. The eight open pull requests that also change this folder merge cleanly with this one.

Source independence: changed passages only; the added sections and list lines cite no source, so there was no source text to compare; 6 added passages describing Tau Ceti declarations were read beside those declarations' docstrings (the project's own library) and share only formulas and names. No layer is added, removed or reordered, so the arrangement was not compared. Largest share of the README's locators: Milne, *Abelian varieties*, none of them added.

Research link: A6.38–A6.39 give the Hodge line and its powers, the bundles whose sections on PEL and Hilbert moduli are modular forms (A6.38, Faltings–Chai I.6); A1.9's ring actions are the `O`-structures of PEL data (PELModuli, citing Lan). Rests on the README's summary and A6.38's locator.

## Not verifiable

- none (the change adds no source locator).

Automatic checks set aside as false positives: the check that every backticked name the README presents as the roadmap's own is declared in `Suggested.lean` flagged six names, five in A1.9 and `isCommMonObj_baseChange` in A1.2; all six are Tau Ceti declarations present at the pin and the text says so. The ambiguity that misleads the check is N01.

## Source issues

- none

## For the human reviewers

- The description says the list of sections came from a survey of a public Lean development (github.com/liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull 12) and that nothing is ported. This folder's change adds no Lean; its prose was not compared with that repository.
