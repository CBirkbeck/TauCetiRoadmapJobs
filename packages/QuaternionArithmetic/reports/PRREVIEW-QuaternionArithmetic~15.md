# Review of QuaternionArithmetic (pull request #5144 at 4f8d072)

**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `15d8cfd`, together with the pull request's title and description read against this head. The two small corrections of the previous review are repaired and the repairs are correct: 3.4 now lists §0.8 in its needs line, and the unit-group comparison of §0.8 is identified, truthfully, as the `GL_1(B)` case of AdelicAlgebraicGroups AA.1.2 for the integral model given by `O`. The title and description agree with the head for this folder. No finding and no small correction; one format note on untouched text is carried over. Nothing new is left for a human beyond the standing note on Voight's share of the locators.

## N01 — Untouched text: the supplier contracts give library line numbers that have drifted

Carried from the previous review, unchanged. In *Exact supplier contracts*, line 239 places `map_star_of_algEquiv`, `reducedTrace_eq_of_algEquiv` and `normForm_eq_of_algEquiv` at "lines 106, 93, 114" of `Algebra/Quaternion/AlgEquiv.lean`; at the pin they stand at 111, 98 and 120. Line 286 places `invMap_brauerGroupEquivBr_quaternionClass_eq_half_iff` at "line 79"; it is at 100. The name and file suffice (for a separate pull request).

## Previous findings

The previous review, of `15d8cfd`, had no finding (R). Its other remarks:

- C01 — repaired: 3.4's needs line now ends "0.8 for `B̂^×` as a restricted product and `Ô^× = ∏_v O_v^×` in it"; Layer 3's Dependencies and the build-order item for Layer 3 each gain a sentence naming §0.8. Layer 0 precedes Layer 3; no cycle.
- C02 — repaired: §0.8 (line 914), the ownership item (line 48) and the AdelicAlgebraicGroups entry of the supplier contracts (line 361) say the comparison is the case `GL_1(B)` of AA.1.2, derived here and not consumed.
- N01 — not repaired: written again above as N01.

## Verified sound

| Statement (README line) | Instances tried | Values computed (both sides) | Result |
| --- | --- | --- | --- |
| §0.8: `B̂^× ≃ Πʳ(B_v^×, O_v^×)` is AA.1.2 at `G = GL_1(B)`, model `C ↦ (O ⊗_R C)^×` (914–919) | `C = F`, `C = R_v`; `S` = archimedean places | generic fibre `(O ⊗_R F ⊗_F C)^× = (B ⊗_F C)^×`, AA.5.3's `GL_1`; `𝓗(R_v) = (O ⊗_R R_v)^× = O_v^×`; `O` finitely generated projective, so the model (`xy = yx = 1` in two copies of `O`) is finitely presented, as AA.1.1's `IntegralModel` asks; `𝒪_{F,S} = 𝓞 F` | holds |
| same: "point topology read as the unit-group topology as in AA.5.3" (917–918) | AA.5.3 *quaternion-class-sets* on main | AA.5.3 identifies the point topology at `𝔸_{F,f}` with the units topology of `D ⊗[F] 𝔸_{F,f}`, no division or definiteness hypothesis; here `D ⊗ 𝔸_{F,f} = ℍ[𝔸_{F,f},a,b]` by base change | holds |
| same: "the ring isomorphism for `B̂`, which AA.1.2 does not state" (918–919) | AA §1.2 on main, all items | items: `S`-adeles as a directed union, bijection on `S`-adelic points, topology, *restricted-product-comparison*, independence of the model; all group statements for `G` | holds |
| Supplier contracts: AA.1.2 "for an integral model `𝓗` over the ring of integers", not consumed (361–364) | AA.1.2 on main | AA states it for a model away from any finite `S`; the quoted form is its case of minimal `S`, the one §0.8 instantiates | holds (a case, stated as such) |
| 3.4 needs line: "0.8 for `B̂^×` as a restricted product and `Ô^× = ∏_v O_v^×` in it" (1635–1637) | §0.8 lines 905–928 | §0.8 states both: the unit-group bullet and the closing paragraph (`O ⊗_ℤ ℤ̂ = O ⊗_R ∏ R_v = ∏ O_v`, units coordinatewise); §0.8 needs §0.1 and suppliers only | holds |
| `TauCeti.QuaternionAlgebra.toSubmodule_standardOrder` (453, 876) | pinned `NumberTheory/Quaternion/Order/Basic.lean` | declared as `theorem toSubmodule_standardOrder` inside `namespace TauCeti.QuaternionAlgebra` (a `section StandardOrder`, no further namespace) | name exact |

The rows for the untouched statements stand as in the previous review, of `15d8cfd`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.8 | AdelicAlgebraicGroups AA.1.2 *restricted-product-comparison* | yes, on main (§1.2, item "Adelic points as a restricted product") | yes: `G(𝔸_{F,f}) ≃ₜ* Πʳ v, [G(F_v), B_v]` for an integral model away from `S` | identified, not consumed |
| §0.8 | AdelicAlgebraicGroups AA.5.3 | yes, on main (§5.3, *quaternion-class-sets*) | yes: `GL_1(D)` with points `(D ⊗ A)^×`; point topology = units topology at `𝔸_{F,f}` | already a supplier |
| 3.4 | GlobalNumberFields Layers 4, 6 | yes, on main (completed; "Layer 4: finite adeles", "Layer 6: additive strong approximation and ideles") | yes | unchanged citation |
| 3.4 | ClassicalArithmeticCompletion 7.72, 7.78 | yes, on main ("7.72 Ideles and lattice gluing for an arithmetic order", "7.78 Rank-one lattices and idele double cosets") | yes | unchanged citation |
| 3.4 | AdelicAlgebraicGroups AA.5.3 | yes, on main | yes: `Cl(U)` for compact open `U` | unchanged citation |
| 3.4 | HilbertModularVarietiesAndShimuraCurves §R18.5.16a | yes, on main and at this head ("R18.5.16a Eichler orders and right ideal classes", item 6 *Ideal classes*) | yes | unchanged citation |
| Layer 3 Dependencies, build order, ownership, supplier contracts | the same sections | as above | as above | — |

- **Library declarations opened at the pin:** 5 (the renamed `toSubmodule_standardOrder`; the four of N01, with their lines).
- **Source locators:** the diff adds none; no target of the seeded sample lies in a changed or affected passage. `[V, 27.6.8]` of the affected 3.4 reread (voight line 19702, printed p. 457): exact.
- **Cross-roadmap citations resolved:** 6 distinct sections, all on main.
- **Dependency check:** `depcheck: 34 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- **Automatic checks:** all passed at this head. **Elaboration:** `Suggested.lean` exits 0 with 30 `declaration uses sorry` warnings and nothing else; the diff touches no Lean file.
- **Record:** 11 layers at the merge base and at the head; one heading added (`0.8`, last unit of Layer 0, before its Examples); the one line removed against main is 3.4's needs line, which returns with the clause on 0.8 appended.
- **Pull-request text against this head, for this folder:** twelve sections in six READMEs (1 + 3 + 2 + 3 + 2 + 1), README files only, 0.8 at the end of Layer 0 under an unused id, the lists that gain entries (ownership, Layer 0 and Layer 3 Dependencies, supplier contracts, build order), the needs line of 3.4 gaining 0.8, the `GL_1(B)` case of AA.1.2 "derived … and not consumed", the seven pull requests conflicting in this README with the stated order, and "Every cited roadmap is on `main`": each agrees with the head and with the overlap data. No change of the folder is left unstated.
- **Outside the folder:** the change touches only the five other READMEs the pull request owns.

Overlap check: read ArithmeticFuchsianGroups, AbelianVarietiesOverFiniteFields, HilbertModularForms, and also AdelicAlgebraicGroups. The first three share no object with the changed passages. AdelicAlgebraicGroups owns the general restricted-product comparison AA.1.2; §0.8 now names its unit-group statement as the `GL_1(B)` instance of it and owns only the ring-level statement for `B̂` and the derivation. No board package was listed; ownership against the heads of the conflicting open pull requests was not checked beyond the overlap data.

Source independence: 2 passages compared (changed passages only) with 1 source, none shared: the added sentence of §0.8 and 3.4's added needs clause against voight 27.6.1–27.6.8 (lines 19654–19710), which names neither an integral model nor a point topology; largest share voight, 186 of 188 bracketed locators; contents not compared, as the diff adds, removes or reorders no layer.

Research link: Layers 5–7 give the Eichler mass and class number formulas and Brandt matrices used by Dembélé and Voight (2013) to compute Hilbert modular forms; Layers 8–9 the Shimura curves `X_0(D;N)` and Rotger's (2004) polarized orders behind the LMFDB pages; §0.8 supplies the `B̂^×` of the dictionary 3.4. Rests on the README summary and References.

## Not verifiable

- The description's account of where each of the seven conflicting pull requests touches this README (the needs line of 3.4 and the build-order item on Layers 4 and 5): their heads were not among the checkouts available; that the seven conflict in this file is confirmed by the overlap data.
- The third-party Lean development the description names as the origin of the list of sections: not part of this folder and not opened.
- The sources other than Voight are cited by no changed or affected passage and were not reopened.

## Source issues

- none

## For the human reviewers

- Voight's book carries 186 of the 188 bracketed locators. The arrangement was compared with its contents in earlier rounds; this change adds no layer, so it was not compared again.
