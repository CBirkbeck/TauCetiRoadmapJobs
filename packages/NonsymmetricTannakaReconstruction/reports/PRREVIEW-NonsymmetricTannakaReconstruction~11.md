# Review of NonsymmetricTannakaReconstruction (pull request #3786 at 3024bbf)

**Verdict:** needs changes

**Summary.** Needs changes. The four changed lines of `Suggested.lean` are correct: they keep every statement's meaning and the file elaborates at the new pins. But the Tau Ceti pin this head moves to now proves two things the roadmap still plans as its own: the surjectivity criterion of §6.1, which `Suggested.lean` restates with `sorry`, and the linear and monoidal-linear instances of §0.1. Both are findings; there is one small correction (the description) and three format notes, and nothing is left for a human to decide.

## R01 (P2) — The surjectivity criterion of §6.1 is a theorem of the pinned Tau Ceti, so `surjective_iff_forall_subquotient` restates a library result with `sorry`

An implementer who takes `Suggested.lean` as the acceptance test is asked to prove what the library already has, and the README presents as this roadmap's target (§6.1, lines 1055–1057) a statement that is not its work. The pin this head moves to (Tau Ceti `f98bd9c`; the head the previous review read pinned `2fd255d`, which lacked the file) has `CoalgHom.surjective_iff_forall_exists_mono_epi` in `TauCeti/Algebra/Coalgebra/Comodule/Finite/Corestrict/Surjective.lean`: for a coalgebra map `f : C →ₗc[k] D` over a field, `f` is surjective exactly when every finite `D`-comodule `M` admits a finite `C`-comodule `Y`, a finite `D`-comodule `Z`, a monomorphism `Z ⟶ corestrict f Y` and an epimorphism `Z ⟶ M`. That is the README's statement with the same notion of subquotient, in more general universes. On a copy of the file, `exact CoalgHom.surjective_iff_forall_exists_mono_epi f` closes `surjective_iff_forall_subquotient` as stated.

The smallest change: remove `surjective_iff_forall_subquotient` from `Suggested.lean`; in §6.1 state the criterion as taken from Tau Ceti, by that name and file, and list it under "From Tau Ceti" and in Scope and ownership; let the third Check of §6.1 (line 1079) and §§2.5 and 6.3 refer to the library theorem. The injectivity criterion, the Checks and the closed-subgroup theorem are not affected: nothing at the pin proves them.

## R02 (P2) — The instances §0.1 says it adds are instances of the pinned Tau Ceti

§0.1 (lines 219–232) says "This subsection adds: for every coalgebra `B` over `k` other than a commutative Hopf algebra, the instance `Linear k` on `FGComoduleCat k B`", then `k`-linearity of the forgetful functor, `MonoidalPreadditive` and `MonoidalLinear k` for every bialgebra, and that the forgetful functor reflects isomorphisms; the Tau Ceti contract (line 1381) calls `homModule` "the module structure on Hom spaces that §0.1 makes `k`-linear". At the pin of this head these exist for every coalgebra, respectively every bialgebra, over a commutative ring: `TauCeti.FGComoduleCat.instLinear` and the `Linear R` instance of `forget₂ _ (ModuleCat R)` in `Finite/Preadditive` (built on `homModule`, as §0.1 asks), and `TauCeti.FGComoduleCat.instMonoidalPreadditive`, `TauCeti.FGComoduleCat.instMonoidalLinear` in `Finite/FiberFunctor`. Instance search at the pin finds all four for an arbitrary coalgebra `B` and an arbitrary bialgebra `H` with `[Ring H]` over a field, and also finds `(forget₂ (FGComoduleCat k H) (ModuleCat k)).ReflectsIsomorphisms`. It does not find `Functor.Linear k (corestrict f)`: that item remains this roadmap's.

The smallest change: in §0.1 replace the "adds" list by a citation of these instances by name and file, keeping only `k`-linearity of `corestrict f` as added here; drop "other than a commutative Hopf algebra" (the library instances cover every case, which also settles the earlier note on that phrase); correct the contract line on `homModule`; and in Scope and ownership say that the linear structure is the library's.

## C01 — The description still says §0.1 extends the linear instances and lists the surjectivity criterion among the statements of `Suggested.lean`

The description's second paragraph says the linear instances on `FGComoduleCat` for commutative Hopf algebras are those "which §0.1 extends, over `k`, to the coalgebras and bialgebras that are not commutative Hopf algebras", and its third lists "the injectivity and surjectivity criteria" among the stated headlines. After R01 and R02 the first should say that the linear structure is Tau Ceti's (`Finite/Preadditive`, `Finite/FiberFunctor`) and §0.1 adds linearity of corestriction, and the second should list the injectivity criterion only, with the surjectivity criterion cited from Tau Ceti.

## N01 — Kassel, Majid, Klimyk–Schmüdgen, Bien–Borel and Ulbrich 1989 are still cited by the work alone, and §§5.2 and 6.2 still name no source.

## N02 — §7.1 builds on "the coend of §2.6", but its *Needs:* line still does not list §2.6.

## N03 — The README names the module `Finite/Corestrict` (lines 236 and 1380); at the pin it is `Finite/Corestrict/Basic`, as the file's import now says.

## Questions for the author

- §2.0 asks for `L` projective and faithfully flat over `B ⊗_k B` when `k` is perfect, `C` rigid with `End(𝟙) = k` and `B ≠ 0`, citing Bruguières 1994. Does Bruguières state this for a noncommutative `L` under exactly these hypotheses, and with which theorem number? The paper is behind the publisher's paywall and could not be read; the passage is unchanged.

## Previous findings

The previous review, of `48c8b79`, had no findings and no small corrections; its format notes are accounted for here.

- N01 — not repaired: "for every coalgebra `B` over `k` other than a commutative Hopf algebra, the instance `Linear k`"; now part of R02, since the pin has the instance for every coalgebra.
- N02 — not repaired: the five works carry no theorem or section number (N01 here).
- N03 — not repaired: the *Needs:* line of §7.1 lists §§2.3, 2.5, 4.2 and MotivesAndAlgebraicCycles, not §2.6 (N02 here).

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
| --- | --- | --- | --- |
| `exists_coalgEquiv_of_equivalence` (changed: `e.toCoalgHom`) | `B = B'`, `E` the identity, `α` the identity | `e = refl`; `refl.toCoalgHom = CoalgHom.id` (Mathlib `CoalgEquiv.refl_toCoalgHom`); corestriction along `id` has coaction `ρ` (`corestrict_obj_coact_id`), so `E.functor ≅ corestrict e` | true; meaning unchanged (elaborated type still `corestrict ↑e`) |
| `graded_bialgebra_reconstruction` (changed: `π.toCoalgHom`) | `Γ = 1`; `Γ = ℤ/2`, `C = FGComod k[Γ]`, `ω = id` | `Γ = 1`: `π = ε`, `corestrict ε` gives the trivial `k`-comodule on `ω X`, `f = α_X`. `Γ = ℤ/2`: `H = k[Γ]`, `π = id`, `f = id` | true in both |
| `exists_closed_subgroup_of_surjective` (changed: `π.toCoalgHom`) | `D = FGComod H`, `F = id`; `H = k[x, x⁻¹]`, `D = FGVect`, `F` forgetful | first: `H' = H`, `π = id`, `f = id`; second: `H' = k`, `π = ε` surjective, both sides the trivial comodule on the underlying space, `f = id` | true in both |
| `surjective_iff_forall_subquotient` (R01) | `exact CoalgHom.surjective_iff_forall_exists_mono_epi f` | closes with no error; library universes `{u, w, max u x}` specialise to `{u, u, u}` | proved at the pin |
| §0.1 instances (R02) | arbitrary coalgebra `B`; bialgebra `H` with `[Ring H]`, over a field | `Linear k`, linear `forget₂`, `MonoidalPreadditive`, `MonoidalLinear k`, `ReflectsIsomorphisms` found by `inferInstance`; `Functor.Linear k (corestrict f)` not found | four planned items exist at the pin; one does not |

The rows for statements this change does not touch stand as in the previous review, of `48c8b79`.

- Source locators checked against the text this round: 0; the change is four lines of Lean and cites no source, and no target of the seeded sample falls in it.
- Library declarations opened at the pin: `CoalgEquiv.toCoalgHom`, `CoalgEquiv.refl_toCoalgHom` (Mathlib `RingTheory/Coalgebra/Equiv`), `BialgHom.toCoalgHom` (Mathlib `RingTheory/Bialgebra/Hom`), `TauCeti.FGComoduleCat.corestrict`, `corestrict_obj_coact_id` (`Finite/Corestrict/Basic`), `CoalgHom.surjective_iff_forall_exists_mono_epi` (`Finite/Corestrict/Surjective`), `TauCeti.FGComoduleCat.instLinear` (`Finite/Preadditive`), `instMonoidalPreadditive`, `instMonoidalLinear` (`Finite/FiberFunctor`), `TauCeti.Tannaka.fgPointTensorIsoHom`, `fgPointTensorIsoHom_injective` (`Tannaka/Monoidal`; no bijectivity statement for a noncommutative Hopf algebra). None of the three Tau Ceti files of R01 and R02 contributes these declarations at the previous pin `2fd255d`.
- The coercion `(e : B →ₗc[k] B')` no longer elaborates at the new Mathlib pin (type mismatch), and neither does `(π : H →ₗc[k] H')` for a bialgebra map; the change to `.toCoalgHom` is the repair, and both are the former coercions.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning, 13 theorems and one structure; the import `Finite.Corestrict.Basic` exists at the pin (the old `Finite/Corestrict.lean` is now a directory).
- Dependency check: `depcheck: 33 roadmaps, 155 edges, 0 problem(s)`. The automatic checks all passed. Nothing is changed outside the roadmap folder against main.
- Other sorried statements against the new pin: no injectivity criterion, antipode criterion, coalgebra-uniqueness or ind-completion statement was found under `TauCeti/Algebra/Coalgebra` or `Tannaka`.

Overlap check: read TemperleyLieb (§8.2, on main) this round; the scopes of TannakianCategories, HopfologicalAlgebra and QuantumGroupsAtRootsOfUnity stand as read in the previous review, the change touching nothing they share. Linear structure of finite comodule categories: the pinned Tau Ceti now has it for every coalgebra and bialgebra over a commutative ring (R02), so §0.1 cites the library for it; surjectivity criterion for coalgebra maps: the pinned Tau Ceti (R01); reconstruction over a base: this roadmap, consumed by TannakianCategories.

Source independence: changed passages only; 4 changed lines of Lean compared with 0 sources (the change adds no prose and cites none); largest share EGNO, 65 of about 139 source mentions; the change adds, removes or reorders no layer, so the contents comparison with EGNO stands: independent. Bruguières 1994 and Deligne 1990 could not be read.

Research link: Layers 1–2 are the reconstruction theorems of Etingof–Gelaki–Nikshych–Ostrik 2015 (§§1.10, 5.4) and, over a base, of Phùng Hồ Hải 2008 after Deligne 1990 and Bruguières 1994; Layer 7 is Ulbrich 1989 and Schauenburg 1996, with Bichon 2003 as its example. Rests on the README and on EGNO, Hai and Bichon, read.

## Not verifiable

- Radford 1985, Theorem 3 (§5.4): cited by locator only; the theorem number could not be confirmed against a text.
- Bruguières 1994 (§§1.0, 2.0): the publisher's page refuses access; the flatness statement is unconfirmed (see the question).
- Deligne 1990; Ulbrich 1989; Schauenburg 1996 (read only as restated in Bichon 2003, §3, which the README says).

## Source issues

- none

## For the human reviewers

- none
