# Review of NonsymmetricTannakaReconstruction (pull request #3786 at 90b3692)

**Verdict:** accepted

**Summary.** Accepted. Both findings of the previous review are repaired: the surjectivity criterion of §6.1 is now cited from Tau Ceti and no longer restated with `sorry`, and §0.1 cites the library's linear and monoidal-linear instances and keeps only the `k`-linearity of corestriction, which the pin does lack. The repairs introduce no new problem. There is one small correction (the description still calls TemperleyLieb an open pull request) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — The description calls TemperleyLieb an open pull request, but the roadmap is on main

The description's second paragraph says "the TemperleyLieb roadmap §8.2 (open PR 3796)". TemperleyLieb is on main (its §8.2, "Comodule categories as `R`-linear monoidal targets; the central involution", is in `TauCetiRoadmap/TemperleyLieb/README.md` there), and the description's own dependency list ticks it. A reader would take the citation for a dependency still to merge. The text that would be right: "the TemperleyLieb roadmap §8.2 (on main)". The rest of the description agrees with this head: it says the linear structure is Tau Ceti's and that the surjectivity criterion is cited, not restated.

## N01 — Kassel, Majid, Klimyk–Schmüdgen, Bien–Borel and Ulbrich 1989 are still cited by the work alone, and §§5.2 and 6.2 still name no source.

## Questions for the author

- §2.0 asks for `L` projective and faithfully flat over `B ⊗_k B` when `k` is perfect, `C` rigid with `End(𝟙) = k` and `B ≠ 0`, citing Bruguières 1994. Does Bruguières state this for a noncommutative `L` under exactly these hypotheses, and with which theorem number? The paper is behind the publisher's paywall and could not be read; the passage is unchanged.

## Previous findings

- R01 — repaired: "The surjectivity criterion is Tau Ceti's `CoalgHom.surjective_iff_forall_exists_mono_epi` (`Finite/Corestrict/Surjective`) … this roadmap uses it and does not reprove it"; the theorem is gone from `Suggested.lean`, whose docstring says so.
- R02 — repaired: "The `k`-linear structure is Tau Ceti's, for every coalgebra, respectively bialgebra, over a commutative ring … This subsection adds only the `k`-linearity of `TauCeti.FGComoduleCat.corestrict f`".
- C01 — repaired: the description now says the linear structure is Tau Ceti's and lists the injectivity criterion only, the surjectivity criterion "cited from Tau Ceti, not restated".
- N01 — not repaired: the five works carry no theorem or section number (N01 here).
- N02 — repaired: "*Needs:* §§2.3, 2.5, 2.6, 4.2; MotivesAndAlgebraicCycles §§6.5, 6.6, 6.8."
- N03 — repaired: both places now read `Finite/Corestrict/Basic`.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
| --- | --- | --- | --- |
| §6.1 surjectivity criterion, as cited from `CoalgHom.surjective_iff_forall_exists_mono_epi` | `f : 0 → D`, `D ≠ 0`; `D = 0`; the Check's `f : k → B`, `B = ⟨g, x⟩` | `0 → D`: not surjective, and a nonzero finite `D`-comodule is no subquotient of `0`. `D = 0`: surjective, only the zero comodule. Check: `x ∉ f(k)`, the 2-dimensional comodule has coefficient `x`, not a subquotient | both sides agree in all three; library statement over a field, universes `{u, w, max u x}` cover the README's |
| §2.5, corestriction along `H → H_ab` surjective (changed: now by the library criterion) | `H = k[S₃]` (noncommutative); `H` commutative | `H_ab = k[ℤ/2]`, quotient map surjective, every `ℤ/2`-graded space is the image of an `S₃`-graded one; commutative: `H_ab = H`, identity | true; the criterion applies since the quotient map is a surjective coalgebra map |
| §0.1, instances cited from Tau Ceti | arbitrary coalgebra `B`, bialgebra `H` with `[Ring H]`, over a field `k`, universes `{u, u, u}` | `Linear k`, linear `forget₂` to `ModuleCat k`, `MonoidalPreadditive`, `MonoidalLinear k`, `ReflectsIsomorphisms` of `forget₂` all found by `inferInstance` | the citations are right; names and files as the README gives them |
| §0.1, `k`-linearity of `corestrict f` (the one item kept) | `inferInstance` for `Functor.Linear k (corestrict f)`; the map on morphisms | not found at the pin; corestriction is the identity on underlying linear maps, so `c • g ↦ c • g` | true and not in the library: correctly kept as this roadmap's |
| `injective_iff_full_and_subobject_closed` (cited beside the changed text; statement untouched) | `kg ⊕ kh → k` | not injective; `Hom(g, h) = 0` but both go to the trivial comodule, so not full | both sides false, consistent |

The rows for statements this change does not touch stand as in the previous review, of `3024bbf`.

- Source locators checked against the text this round: 3, in the changed passage of §6.1 (EGNO, Exercise 1.9.6, EGNO line 1115: a coalgebra map is surjective iff the pushforward is; Definition 1.8.18, EGNO line 1060: the image of an exact functor; Definition 1.8.3, EGNO line 941). Deligne–Milne, Proposition 2.21 is an unchanged citation and was not re-read.
- Seeded sample: of its targets only §0.1 and §6.1 fall in the changed passages; both are covered above.
- Library declarations opened at the pin: `TauCeti.FGComoduleCat.instLinear` and the `Linear R` instance of `forget₂` (`Finite/Preadditive`), `TauCeti.FGComoduleCat.instMonoidalPreadditive`, `TauCeti.FGComoduleCat.instMonoidalLinear` (`Finite/FiberFunctor`), `TauCeti.FGComoduleCat.homModule` (`Finite/Basic`), `CoalgHom.surjective_iff_forall_exists_mono_epi` (`Finite/Corestrict/Surjective`), Mathlib `CategoryTheory.reflectsIsomorphisms_forget₂` (`CategoryTheory/ConcreteCategory/ReflectsIso`).
- Cross-roadmap citations resolved: TemperleyLieb §8.2 on main (the contract no longer attributes the linear instances to it; nothing else about it changed).
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; 12 theorems and one structure, no `set_option`. No name `surjective_iff_forall_subquotient` remains in the README or the Lean file.
- Dependency check: `depcheck: 33 roadmaps, 155 edges, 0 problem(s)`. The automatic checks all passed. Nothing is changed outside the roadmap folder against main.

Overlap check: read TemperleyLieb (§8.2, on main) this round; the scopes of TannakianCategories, HopfologicalAlgebra and QuantumGroupsAtRootsOfUnity stand as read in the previous reviews, the change touching nothing they share. Linear structure of finite comodule categories and the surjectivity criterion: the pinned Tau Ceti, cited by this roadmap; `k`-linearity of corestriction, the injectivity criterion and the image factorization: this roadmap; reconstruction over a base: this roadmap, consumed by TannakianCategories.

Source independence: changed passages only; 4 changed prose passages (§0.1, §2.5, §6.1, the scope bullet) compared with 1 source (EGNO at Exercise 1.9.6 and Definition 1.8.18), none shared; largest share EGNO, 65 of about 139 source mentions; the change adds, removes or reorders no layer, so the contents comparison with EGNO stands: independent. Bruguières 1994 and Deligne 1990 could not be read.

Research link: Layers 1–2 are the reconstruction theorems of Etingof–Gelaki–Nikshych–Ostrik 2015 (§§1.10, 5.4) and, over a base, of Phùng Hồ Hải 2008 after Deligne 1990 and Bruguières 1994; Layer 7 is Ulbrich 1989 and Schauenburg 1996, with Bichon 2003 as its example. Rests on the README and on EGNO, Hai and Bichon, read.

## Not verifiable

- Radford 1985, Theorem 3 (§5.4): cited by locator only; the theorem number could not be confirmed against a text.
- Bruguières 1994 (§§1.0, 2.0): the publisher's page refuses access; the flatness statement is unconfirmed (see the question).
- Deligne 1990; Ulbrich 1989; Schauenburg 1996 (read only as restated in Bichon 2003, §3, which the README says).

## Source issues

- none

## For the human reviewers

- none
