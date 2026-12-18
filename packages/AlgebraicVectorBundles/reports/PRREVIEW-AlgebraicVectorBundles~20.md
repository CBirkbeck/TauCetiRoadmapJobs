# Review of AlgebraicVectorBundles (pull request #6894 at fcb2591)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 148 changed lines since `65685a0`. The new Layer 5 (§§5.1, 5.2), its ownership bullet, its Tau Ceti contract paragraph, the EGNO reference and the two new declarations of `Suggested.lean` were read against the pinned Tau Ceti, the cited source and the description. Every mathematical sentence of the layer and every Check is true, but two things block: several targets are named without a statement an implementer could prove (R01), and four objects the layer asks for are already declared at the pin and are not cited (R02). There are four small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — §5.2 names two targets, "the tensor-exactness comparison" and "the inclusion and dual diagrams", without saying what is to be proved

An implementer cannot tell from the text which statement closes either target, and a reviewer cannot tell whether a proposed one is the intended one. In §5.2 (line 803) the text reads "Give the tensor-exactness comparison for these locally free objects on all module sheaves": no map is named, and "comparison" has no two sides. The pin has exactness of `E ⊗ −` only for free `E` (`Scheme.Modules.preservesFiniteLimits_tensorLeft_free`, `Modules/Tensor/Product.lean`), so presumably the target is: for `E` finite locally free on any scheme `X`, the functor `E ⊗ −` on `X.Modules` preserves finite limits and finite colimits. In the same section (line 815), "prove the inclusion and dual diagrams commute" names no diagram: there is no statement of which functors form the square, nor of the isomorphism up to which it commutes.

The smallest change is one sentence for each. For the first, the exactness statement above (or the one meant). For the second, for instance: the square formed by `finiteProjectiveEquiv A`, the inclusion of finite projective modules into `A`-modules, the inclusion of finite locally free sheaves into quasi-coherent sheaves and the inverse of `QuasicoherentSheaf.affineEquiv (Spec A)` commutes up to a monoidal natural isomorphism whose components are identities on underlying sheaves; and that isomorphism carries `Hom_A(P, A)~` to the sheaf dual of `P~` compatibly with evaluation. The same applies, less sharply, to "its unit/counit monoidality and the commuting inclusion/forgetful diagrams" of §5.1 (line 751).

## R02 (P2) — Four objects Layer 5 asks to give or construct are declared at the pinned Tau Ceti and are not cited

The layer is careful to say "reuse" of what the pin has, so a clause without that word reads as work to do; for these four it is not, and an implementer following the text builds second copies.

- "Over Noetherian `A`, coherent sheaves correspond to finitely generated modules" (§5.2, line 810): this is `TauCeti.AlgebraicGeometry.FinitelyPresentedSheaf.tildeEquiv : FGModuleCat R ≌ FinitelyPresentedSheaf (Spec R)` under `[IsNoetherianRing R]`, with its unit and counit formulas, in `FinitelyPresentedSheaf/Affine.lean`. That file is on neither the *Needs:* line nor the contract paragraph.
- "the scalar-extension comparison for pullback along `Spec B→Spec A`" (§5.1, line 761): `QuasicoherentSheaf.tildeEquivFunctorCompPullbackIso` in `Modules/Quasicoherent/Affine.lean` is that isomorphism, with its component formulas.
- "Construct the chosen strong symmetric monoidal inclusions into … quasi-coherent sheaves" (§5.2, line 797): the inclusion is `FiniteLocallyFreeSheaf.toQuasicoherent` in `VectorBundle/Quasicoherent.lean` (full, faithful, additive); only its monoidal structure is new.
- the dual half of "the inclusion and dual diagrams": `FiniteLocallyFreeSheaf.finiteProjectiveEquivDualIso` and its naturality, in `VectorBundle/Affine/Dual.lean`.

Name each declaration where the clause stands, add the three files to the *Needs:* lines and to the Layer 5 paragraph under "From Tau Ceti", and say for each what remains (the agreement of `tildeEquiv` with the restriction of the quasi-coherent equivalence; the monoidality of the scalar-extension isomorphism and of `toQuasicoherent`; the compatibility of the dual isomorphism with evaluation).

## C01 — No statement of Layer 5 carries a locator, and the one source added supports less than the layer states

EGNO, Example 2.3.13 (p. 29) says only that `QCoh(X)` is a monoidal category, that it is `A`-mod for affine `X`, and that coherent sheaves on a Noetherian scheme and vector bundles form monoidal categories; it has none of the comparisons of §§5.1–5.2. The statements have locators the README already uses: Stacks Project, Schemes, Lemma 26.7.2(1) (Tag 01I8) for `(M ⊗_A N)~ ≅ M~ ⊗ N~`, and Lemma 26.7.5 (Tag 01IB) for the equivalence of quasi-coherent sheaves on `Spec A` with `A`-modules. Put them at the claims in §5.1; the pinned files the layer reuses cite Hartshorne II, Propositions 5.2(b) and 5.4 for the vector-bundle and coherent cases.

## C02 — The tensorator §5.1 describes is that of the inverse functor of the equivalence it names

`QuasicoherentSheaf.affineEquiv X` has type `QuasicoherentSheaf X ≌ ModuleCat Γ(X, ⊤)`: its functor is global sections, whose tensor comparison goes `Γ(F) ⊗ Γ(G) → Γ(F ⊗ G)`. The map "from `M~⊗N~` to `(M⊗_A N)~`" (line 752) is the comparison of `tilde.functor`, the inverse direction. Likewise `finiteProjectiveEquiv` and `FinitelyPresentedSheaf.tildeEquiv` run from modules to sheaves, opposite to `affineEquiv`. Since the paragraph insists on directions, say "the tensorator of the inverse (associated-sheaf) functor goes from …", and in §5.2 that the restricted equivalences are compared with the inverse of `affineEquiv`.

## C03 — The two declarations added to `Suggested.lean` support no stated theorem, and the module docstring does not mention Layer 5

`TensorQCoh` and `TensorVectorBundles` (lines 224 and 227) rename `QuasicoherentSheaf X` and `FiniteLocallyFreeSheaf X`; no declaration uses them, the README does not name them, and the second has the same body as the file's own `FiniteLocallyFreeSheaf` (line 76). The file is for headline theorems and the definitions they need. Either drop the two aliases, or state something with them. The docstring's list of headlines not statable at the pins would then gain a line for Layer 5: its targets are monoidal structures and natural isomorphisms, which are data, so nothing of it is stated.

## C04 — The overview's guide to the layers stops at Layer 4

Lines 49–52 describe Layers 1–4 and say "Layers 2 and 3 build on Layer 1; Layer 4 is independent of the others". With this change the roadmap has a Layer 5 that needs §1.2; a reader of the overview does not learn that it exists. One sentence would do: what Layer 5 proves and that it builds on Layer 1.

## N01 — Layer 5 is written as instructions rather than statements

"Use", "Reuse", "Do not drop", "Preserve their direction rather than silently choosing" address an implementer; the other layers state what is defined and proved. "native", "actual" and "chosen" recur without adding content. The Checks labels are plain `Checks:` where the other layers write a bold label, and the second Check of §5.2 contains an instruction ("Prove the two categorical cancellation claims …") rather than a test.

## N02 — Untouched text: README line 62, "Its §1.3 gives the coordinates…", has an unclear antecedent

The nearest noun before "Its" is a Tau Ceti file, not the label L0A. This pull request did not write the line.

## N03 — Untouched text: the Mathlib and Tau Ceti supplier contracts do not list the library declarations §1.3 names

As in the previous review; for a separate pull request.

## Previous findings

The previous review (of another pull request, at `d2b4281`) had no finding. Its remarks at this head:

- C01 (§2.1 cited two scheme lemmas the pin lacks): repaired; the names `exact_map_pullback_of_flat` and `preservesKernel_pullback_of_flat` no longer occur in the README.
- N01 (antecedent of "Its §1.3", line 62): not repaired, in untouched text; restated as N02.
- N02 (contracts lack the §1.3 declarations): not repaired, in untouched text; restated as N03.

## Verified sound

### Adversarial table

| Statement | Instance | One side (computed) | Other side (computed) | Result |
| --- | --- | --- | --- | --- |
| §5.1 localization formula `(m/s)⊗(n/t) ↦ (m⊗n)/(st)` | `A = ℤ`, `f = 2`, `M = N = ℤ`, `(1/2)⊗(3/4)` | `(1⊗3)/8`, i.e. `3/8` in `ℤ[1/2]` | product in `ℤ[1/2] ⊗ ℤ[1/2] = ℤ[1/2]`: `3/8` | agree; `(m⊗n)/s` would give `3/2` |
| same, zero ring | `A = ℤ/2`, `f = 0` | `M_f ⊗ N_f = 0` | `(M ⊗ N)_f = 0` | agree |
| §5.1 tensorator direction | `tildeMonoidal`, `μ` | `μ : M~ ⊗ N~ → (M ⊗ N)~` at the pin | README: from `M~⊗N~` to `(M⊗_A N)~` | agree for `tilde`; it is the inverse of `affineEquiv` (C02) |
| §5.1 Check, tensor not exact | `ℤ →(×2) ℤ` tensored with `ℤ/2` | `ℤ/2 →(×2) ℤ/2` is `0` | source `ℤ/2 ≠ 0`, so not injective | true |
| §5.1 Check, unit not simple | `(t) ⊂ k[t]` | `(t) ≠ 0`, `1 ∉ (t)` | quotient `k ≠ 0` | true |
| §5.1 Check, global sections | `𝒪(−1)` on `ℙ¹_k` | `Γ = 0` | stalks free of rank 1 | true: `Γ` not faithful |
| §5.2 dualizable ⇔ finite locally free | `ℤ/2` on `Spec ℤ`; `𝒪 ⊕ 𝒪` | `Hom(ℤ/2, ℤ) = 0`, no coevaluation; rank 2 has dual | not locally free; locally free | both directions agree with `nonempty_hasLeftDual_iff_isFiniteLocallyFree` |
| §5.2 coherent = finitely presented needs locally Noetherian | `A = k[x₁, x₂, …]`, `A/(x₁, x₂, …)` | finite type, not finitely presented | kernel `(x_i)` not finite | hypothesis kept in the text and in `isFinitePresentation_kernel` |
| §5.2 Check, `t : 𝒪 → 𝒪` on `Spec k[t]` | `g t = h t` with free target | `(g − h) t = 0 ⇒ g = h` (torsion-free): epi | injective: mono; `1 ∉ (t)`: not iso; cokernel `k` | true |
| §5.2 Check, varying rank | `Spec k ⨿ Spec k`, ranks 1 and 2 | modules `k × k²` over `k × k`, projective | rank function `(1, 2)`, not constant | true |
| §5.2 f.p. sheaves ↔ f.p. modules, no Noetherian hypothesis | `A` arbitrary | `isFinitePresentation_tilde`, `finitePresentation_moduleSpecΓ` at the pin | README statement | agree |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.1 | AlgebraicVectorBundles §1.2 (same roadmap) | yes | yes: strong monoidal pullback and its coherences | the changed sections cite no other roadmap |
| §5.2 | AlgebraicVectorBundles §5.1 (same roadmap) | yes | yes | — |

### Counts

- Source locators checked against the text: 1 added (EGNO, Example 2.3.13, printed p. 29; EGNO line 1841) and 2 read for C01 (Stacks Schemes Lemmas 26.7.2 and 26.7.5; stacks-01I8 lines 502 and 614). The seeded sample outside Layer 5 lies in untouched text and was not re-read.
- Library declarations opened at the pin (`f98bd9c`), all under `TauCeti/AlgebraicGeometry/`: `Scheme.Modules.isMonoidal_isQuasicoherent`, `instSymmetricCategory` (Modules/Tensor/Product.lean); the monoidal and symmetric instances on `QuasicoherentSheaf X` (Modules/Quasicoherent/Basic.lean); `QuasicoherentSheaf.affineEquiv`, `tildeEquivFunctorCompPullbackIso` (Modules/Quasicoherent/Affine.lean); `tildeMonoidal`, `tilde_ε`, `tilde_η`, `tilde_μ_app_top_toOpen` (Modules/Tilde/Monoidal.lean); `bijective_μ_sectionsFunctor`, `isLocalizedModule_tensorObj_map_basicOpen` (Modules/Tensor/AffineSections.lean); `isFinitePresentation_kernel` (Modules/FinitePresentation/Abelian.lean); `FinitelyPresentedSheaf`, `FinitelyPresentedSheaf.tildeEquiv`; `isMonoidal_isFiniteLocallyFree`, `FiniteLocallyFreeSheaf.toFinitelyPresented`, `toQuasicoherent`, `finiteProjectiveEquiv`, `finiteProjectiveEquiv_isMonoidal`, `finiteProjectiveEquivDualIso`; `nonempty_hasLeftDual_iff_isFiniteLocallyFree` and its right-dual twin. Every name the change cites exists and says what the text says of it. No monoidal structure on `affineEquiv`, on Mathlib's `tildeEquiv` or on finite presentation as an object property was found at the pin: those targets are new.
- Record: the README at the merge base has Layers 1–4 with ten numbered sections; the head keeps all of them unchanged (148 insertions, no deletion) and adds Layer 5.
- Cross-roadmap citations in the changed text: none.
- Automatic checks: all pass. Dependency check, verbatim: `depcheck: 43 roadmaps, 147 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. No file changes outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicVectorBundles/Suggested.lean` gives seven `declaration uses sorry` warnings (lines 105, 124, 138, 156, 174, 212, 219) and nothing else; the two new abbreviations elaborate. No one-tactic probe applies: the change adds no theorem.
- Pull request text against the head: "preserving all ten old numbered statements" holds (1.1–1.3, 2.1, 2.2, 3.1–3.3, 4.1, 4.2); "two aliases … plus imports" holds; the pin `f98bd9c` is the manifest's; "Example 2.3.13 … printed p.29" holds; no sentence is contradicted.
- The downstream-use check belongs to a full review and was not made.

Overlap check: read SchemeAndStackFoundations (`main` and its open heads), FunctorOfPoints (`main`), AdicSpacesPartIII (`main`); nothing shared. QuasicoherentSheavesOnPrestacks states `QCoh(Spec A) ≃ Mod_A` for its ∞-categorical `QCoh`, a different object. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 6 passages (§5.1's three paragraphs, §5.2's dualizability and affine-restriction paragraphs, the contract paragraph) compared with 3 sources (EGNO Example 2.3.13, Stacks Schemes §26.7, the docstrings of the pinned files named), none shared; largest share Stacks, 22 tags against 1 EGNO and 1 Hartshorne locator; contents compared for the added layer with EGNO §2.3 and Stacks Schemes §26.7: independent.

Research link: Layer 5 puts the examples `QCoh(X)`, `Coh(X)`, `VB(X)` of Etingof–Gelaki–Nikshych–Ostrik (2015), Example 2.3.13, on the library's carriers; Layer 3's determinant of an extension (Stacks Tags 0FJB–0FJE) feeds SchemeAndStackFoundations and KTheoryLowDegrees. Rests on the README's references and consumers section and on EGNO p. 29.

Scope: mainstream mathematics — the added layer states textbook facts: Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015, Example 2.3.13 (read, p. 29); Stacks Project, Schemes, Lemmas 26.7.2 and 26.7.5 (read); Hartshorne, Algebraic Geometry, Springer 1977, II §5 (not read). No source is the pull request author's.

## Not verifiable

- Hartshorne, *Algebraic Geometry*, II, Propositions 5.2(b) and 5.4: recorded as uncertified; named in C01 only as what the pinned files cite.
- The description's finite control "`ℤ/6[1/2]≅𝔽₃` checks 324 fraction pairings …": nothing in the head records it.

## Source issues

- none

## For the human reviewers

- none
