# Review of AbelianSchemesAndArithmeticModuli (pull request #5133 at d46e653)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 274 changed lines since `46f53a0`. It checked the two added sections, A1.9 (additive Hom groups, endomorphism rings, ring actions, ideal kernels and the induced actions on `ω_A` and `Lie(A/S)`) and A6.39 (integral powers of the Hodge line and their sections), and the lines added to the scope, the Layer A6 dependencies and the Tau Ceti supplier contracts, against the pinned Tau Ceti and Mathlib, AlgebraicVectorBundles §3.2 and the parts of A1.3a and A4.7a that the change cites. Every statement holds on the instances computed, every cited declaration and section exists and states what is used, and nothing is removed, so the verdict is accepted. There are three small corrections (one about untouched text) and two format notes, none blocking; the one point for a human is the provenance of the section list, noted at the end.

## C01 — The needs lines of A1.3a and A4.7a do not list A1.9, which now supplies the ring and the actions they use

A1.9(4) ends "This is the ring and the module structure on points that A1.3a uses", and (6) fixes the right action on `ω_A` as "the convention of A4.7a". A1.3a's statement takes a unital ring homomorphism `R → End_S(A)` and the induced left action on points. A4.7a differentiates that action to `Lie(A/S)` and pulls it back on de Rham cohomology. Before this change, no section gave `End_S(A)` a ring structure over a base; now A1.9 (1), (4) and (6) do. An implementer reading A1.3a's needs line (line 375: "A0.1, A1.1–A1.2; …") or A4.7a's (line 2044: "A1.3, A1.3a; …") is not told that either section waits on A1.9.

Adding the citation creates no cycle. A1.9 needs A0.1–A0.3, A1.1–A1.3 and A1.7, and none of these needs A1.3a or A4.7a. The smallest change appends "A1.9 (1), (4)" to A1.3a's needs line and "A1.9 (6)" to A4.7a's.

## C02 — The additivity route in A1.9(6) uses the formula for Ω¹ of a fibre product, which nothing it cites states

The route at line 684 obtains `ω_{B ×_S B} = ω_B ⊕ ω_B` from the identity `Ω¹_{X ×_S Y/S} ≅ pr₁^*Ω¹_{X/S} ⊕ pr₂^*Ω¹_{Y/S}`. None of the sources the section relies on states this identity:

- A1.3 states the invariant-differential isomorphisms and their base change.
- SchemeAndStackFoundations §3.8 states `Ω¹_{G/S} ≅ f^*e^*Ω¹_{G/S}` for a group scheme.
- Mathlib's `KaehlerDifferential.tensorKaehlerEquiv` gives base change of Kähler differentials, not the product formula.
- The pinned Tau Ceti has relative differentials only over `Spec R`, as the module docstring of `Suggested.lean` itself records.

The step is standard and no stated result depends on it. Saying in (6) that the product formula for relative differentials is part of this target, or citing a section that states it, would give the route a provider.

## C03 — Untouched text: `Suggested.lean` declares its own `AbelianScheme` with exactly the fields of Tau Ceti's, so A1.2(2)'s commutativity concerns a different type from the category A1.9 makes preadditive

`Suggested.lean` (Layer A0, line 70) declares a structure `AbelianScheme` with the fields `toOver`, `grpObj`, `isProper`, `smooth` and `geometricallyConnected`. The pinned `TauCeti.AlgebraicGeometry.AbelianScheme` (in `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`) has the same five fields. A1.9 transfers the additive structure to Tau Ceti's category "with the commutativity instance of A1.2(2)" (line 607), and A1.2 says that instance is meant for the Tau Ceti base-change declarations. However, `AbelianScheme.isCommMonObj` in `Suggested.lean` is a theorem about the roadmap's own copy and gives no instance on Tau Ceti's type.

For a separate pull request: name the Tau Ceti carrier on an *In Tau Ceti:* line in A0.1, and state the Layer A1 and A3 headlines of `Suggested.lean` on that carrier instead of the local structure. The README keeps A0.1's statement.

## N01 — Write A1.9's Tau Ceti names with their `TauCeti.AlgebraicGeometry.` prefix

A1.9 writes Tau Ceti's declarations as `AbelianScheme.baseChangeFunctor`, `AbelianScheme.toOverHom_baseChangeFunctor_map`, `AbelianScheme.endBaseChange`, `AbelianScheme.endBaseChange_apply_asHom_hom_hom_hom`, `AbelianScheme.eq_of_baseChange_eq_on_connectedComponents`, `AbelianScheme.injective_baseChange_map_of_field`, `AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app`, `AbelianScheme.identityIsTerminal`, `AbelianScheme.prod` and `AbelianScheme.fieldEquivalence`. The Conventions read backticked names as relative to the roadmap's namespace, and there these names fall inside the roadmap's own `AbelianScheme` namespace in `Suggested.lean`, where none of them exists. The prose says "Tau Ceti's" and gives the namespace once, so a careful reader can resolve them. Writing the full prefix, as the supplier contracts do for `TauCeti.GroupScheme.torsion`, would remove the ambiguity.

## N02 — "Its sections" at the opening of A6.39 points at the wrong sheaf

At line 3648, "Its sections form the `H⁰(S, O_S)`-module `H⁰(S, λ_H^{⊗k})`" follows a sentence about the dual, so "Its" reads as `λ_H^∨`. "The sections of `λ_H^{⊗k}` form …" says what is meant.

## Questions for the author

- A1.1 (line 301) asks that "the canonical product and pullback comparisons respect the group laws", and A1.9(3) (line 637) makes the isomorphisms `A_S ≅ A` and `(A_T)_{T′} ≅ A_{T′}` "part of this target". Are these the same comparisons? If they are, A1.9(3) could cite A1.1 for them. I could not tell from A1.1 which comparisons "pullback comparisons" covers.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A1.9(1): preadditive category, zero object `S`, biproduct `A ×_S B` | dimension-zero `S`; `E × E` | `End_S(S) = {0}`, so `0 = 1`; `i₁p₁ + i₂p₂` sends `(x, y)` to `(x, 0) + (0, y) = (x, y)` | holds | none |
| A1.9(2): `[n]` is the image of `n` | `n = 0, 1, −1`; `[2] ∘ [3]`; over `Spec K` | `[0] = 0`, `[1] = id`, `[−1] = ι`; `[6]`; Tau Ceti `mulBy A n = End.toHom (n : End A)` | holds; agrees with the Checks of A3.2 | none |
| A1.9(3): base change injective when the image of `T` meets every component | `S = Spec k ⊔ Spec k`, `T` the first copy, `f = (0, id)`; `y² = x³ − x`, `ℚ → ℚ(i)` | `f_T = 0` while `f ≠ 0` (hypothesis fails); `ℤ → ℤ[i]` injective; `(x, y) ↦ (−x, iy)` not in the image | holds; both Checks correct | none |
| A1.9(4): actions are compatible module structures on points | `A = S`; `O = ℤ`; commutative `O` | the unique map `O → 0`; `ι(n) = [n]` forced; `a·u = ι_B(a)∘u = u∘ι_A(a)` | holds | none |
| A1.9(5): `A[𝔞]` | `ℤ[i]` on `ℂ/ℤ[i]` with `𝔞 = (1+i), (2)`; `M₂(ℤ)` with `𝔞 = O e₁₁`; `𝔞 = 0, O` | orders `2` (`{0, (1+i)/2}`) and `4`; `A[𝔞] = 0 × E`, the swap gives `E × 0`; `A` and the zero section | holds; a left ideal gives a non-stable kernel, as claimed | none |
| A1.9(6): `f ↦ f^*` is contravariant and additive | `z ↦ iz` on `ℂ/ℤ[i]`; `[p]` in characteristic `p`; `μ∘(id, 0) = id` | `dz ↦ i dz`; `[p]^* = 0` on `ω_A` although `[p] ≠ 0`; `μ^*η = (η, η)` | holds; one route input unowned | C02 |
| A6.39: the definition at `k = 0`, `k < 0`, `g = 0` | `g = 0`; `k = 0`; `k = −1` | `λ_H = O_S` and the algebra is `H⁰(O_S)[t, t⁻¹]`; `tensorZPow_zero` is the unit; `k = −1` gives `tensorPow L.dual 1` | holds | none |
| A6.39(1): associative, commutative and unital, with no sign | local generator `e`; `k = 1`, `l = −1` | `e^k ⊗ e^l ↦ e^{k+l}`, and the swap gives `e^{l+k}` (sign `+1`); `e ⊗ e^∨ ↦ 1` in either order | holds; only the left unit law exists at the pin (confirmed) | none |
| A6.39(2): `(b∘c)^♯ = c^♯ ∘ b^♯` | `b = id_S`; `T′ → T → S` | the identity; both sides map `H⁰(S)` to `H⁰(T′)` | directions agree | none |
| A6.39(3): `[n]` acts by `n^{gk}` | `g = 1`, `n = −1`, `k` odd; `n = 0`, `k = 0`; the swap on `E × E`; `[p]` in characteristic `p` | `−1`; `0⁰ = 1`, the identity on `O_S`; determinant `−1`, hence `(−1)^k`; `p^g = 0`, not invertible | holds; Checks correct | none |
| A6.39(3): the isogeny route | `deg f = N` invertible on `S` | `ker f` is finite, flat, finitely presented of constant rank `N` in a commutative `A`, so killed by `N`; `f^*h^* = N` makes `f^*` surjective, hence an isomorphism (rank `g`) | holds | none |
| A6.39(4): splitting and its sign | `ℂ/ℤ[i]` with `ℤ[i] ⊗ ℂ ≅ ℂ × ℂ`; ranks `(1, 1)` and `(2, 1)` | ranks `(1, 0)`, and `(0, 1)` for the conjugate action; signs `−1` and `+1`, as in the Checks of AlgebraicVectorBundles §3.2 | holds | none |
| A6.39(5): Siegel factor | `k = 1, 0, −1` | `det(CΩ + D)` (A6.38), `1`, `det(CΩ + D)^{−1}` | consistent | none |
| A1.3a/A4.7a: the action conventions A1.9 cites | `η·a = ι(a)^*η` | `(η·a)·b = ι(b)^*ι(a)^*η = ι(ab)^*η = η·(ab)`; agrees with A4.7a's `x·r = r^*x` | consistent; needs lines lack A1.9 | C01 |
| `Suggested.lean` carrier | the two field lists | roadmap: `toOver, grpObj, isProper, smooth, geometricallyConnected`; Tau Ceti `Basic.lean`: the same five | duplicate carrier | C03 |
| A1.9's Tau Ceti names | `AbelianScheme.endBaseChange` read relative to the roadmap namespace | absent in `Suggested.lean`; present as `TauCeti.AlgebraicGeometry.AbelianScheme.endBaseChange` in `BaseChange.lean` | exists under the Tau Ceti prefix | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A6.39(4) | AlgebraicVectorBundles §3.2 | yes, on main (Layer 3) | yes: `det(E ⊞ F) ≅ det E ⊗ det F` for finite locally free `E, F` on any scheme, with swap sign `(−1)^(rank E · rank F)` | `m` summands follow by iteration and §3.2's associativity |
| Layer A6 Dependencies (added line) | AlgebraicVectorBundles §3.2 | yes | yes | as above |

- **Source locators:** the change adds none. The 15 seeded-sample targets lie wholly in untouched text that the change neither alters nor depends on, so their locators were not re-read. The statements of A1.3a and A4.7a were read against A1.9's two references to them.
- **Library declarations opened at the pins** (Tau Ceti `f98bd9c`): 14 Tau Ceti files (`CategoryTheory/Monoidal/Cartesian/CommGrp.lean`; `AbelianScheme/Basic`, `Product`, `AbelianVariety`, `BaseChange`, `Rigidity`, `InfinitesimalRigidity`; `GroupScheme/Torsion/Basic`, `GroupScheme/KilledByRank`; `AbelianVariety/TangentSpace`, `AbelianVariety/End/Basic`; `LineBundle/Power`, `LineBundle/Dual`, `VectorBundle/Determinant/Basic`) and Mathlib's `yonedaGrpFullyFaithful` and `(Over.pullback f).Braided`; confirmed absent at the pin: an additive structure on Tau Ceti's `AbelianScheme`, its identity and composition base-change isomorphisms, ideal kernels, and integer-exponent laws for `tensorZPowAddIso` or `pullbackTensorZPowIso` beyond those named.
- **Internal citations resolved:** A0.1, A0.2, A0.3(1), A1.1, A1.2(2)–(3), A1.3, A1.3a, A1.7, A3.1, the Checks of A3.2, A3.3, A3.4, A4.7a, A5.8 and A6.38. Each states what A1.9 or A6.39 attributes to it.
- **The README as a record:** at the merge base the README has 7 layers and the head keeps all of them. No heading or line is removed (0 deletions), and the new ids A1.9 and A6.39 appear neither in the README at the merge base nor in any roadmap that cites this one.
- **Dependency check:** `depcheck: 34 roadmaps, 160 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- **Elaboration:** `lake env lean` on `Suggested.lean`, which the diff leaves unchanged, exits 0 with 21 warnings, every one `declaration uses sorry`, and no errors. Among the elaborated signatures, the one binder flagged as dropped (`[StarModule ℝ E]` on `IsRosatiPositive`) is not used by that definition's body.
- **Pull request text:** the title and description agree with the head for this folder (two sections at the ends of their layers, insertions only, one new citation of AlgebraicVectorBundles §3.2). No file outside the four folders the pull request names is changed.
- **Downstream use:** weight-`k` sections for an abelian scheme with a ring action (the purpose the description names), 5 clauses: abelian scheme over `S` → A0.1, Tau Ceti `AbelianScheme`; `O`-action → A1.9(4); `λ_H^{⊗k}` → A6.38 with `InvertibleSheaf.tensorZPow` (A6.39); base change of sections → A6.39(2); splitting by idempotents → A6.39(4) with AlgebraicVectorBundles §3.2.

Overlap check: read PELModuli, FaltingsFinitenessAndIsogenyTheorems, FiniteFlatGroupsAndIntegralPadicHodgeTheory, NeronModelsAndSemistableAbelianVarieties and JacobianChallengePartII (also HilbertModularVarietiesAndShimuraCurves, ArakelovGeometryAndAbelianHeights and AbelianSchemesAndArithmeticModuliPartII); two objects are shared, both owned here: the Hodge line of an abelian scheme (A6.38–A6.39), consumed by PELModuli M6.9, FaltingsFinitenessAndIsogenyTheorems R28.1.1 and JacobianChallengePartII 6.3, and ring maps `O → End_S(A)` (A1.9), consumed by PELModuli's `PELTriple` (M1) and HilbertModularVarietiesAndShimuraCurves; nothing else is shared, and no open pull request adds an ideal kernel `A[𝔞]` or the ids A1.9 and A6.39.

Source independence: changed passages only. The added sections and list lines cite no source, so no passage had a source text to compare with. The 6 added passages describing Tau Ceti declarations were read beside those declarations' docstrings (the project's own library); they share only formulas and declaration names. No layer is added, removed or reordered, so the arrangement was not compared. The source with the largest share of the README's locators is Milne, with about 41 mentions, none of them added.

Research link: A6.38–A6.39 build the Hodge line and its integral powers, the line bundles that descend to PEL and Hilbert moduli and carry modular forms (A6.38, Faltings–Chai I.6). A1.9's ring actions are the `O`-structures of PEL data (PELModuli M1, citing Lan, Definition 1.3.3.1). This rests on the README's summary and on A6.38's locator.

## Not verifiable

- none (the change adds no source locator).

Automatic checks set aside as false positives: the check that the roadmap's own backticked names are declared in `Suggested.lean` flagged six names, five in A1.9 and `isCommMonObj_baseChange` in A1.2. All six are Tau Ceti declarations that exist at the pin, and the text names them as Tau Ceti's; the ambiguity they share with the roadmap's namespace is N01.

## Source issues

- none

## For the human reviewers

- The description says the list of sections came from a survey of a public Lean development (github.com/liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull 12) and that nothing is ported. This folder's change adds no Lean, and I did not compare its prose with that repository.
