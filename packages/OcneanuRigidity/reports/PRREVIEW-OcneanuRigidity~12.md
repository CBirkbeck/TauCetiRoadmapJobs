# Review of OcneanuRigidity (pull request #6785 at 3b600d7)

**Verdict:** accepted

**Summary.** An incremental re-review of the 107 lines changed since `909aba8`: accepted. Both earlier findings on §9.2 are repaired: the fermion statement now has hypotheses (a balanced structure, a transparent invertible object of twist `−1`), a proof route that was recomputed and holds, and negative-control Checks; the finiteness theorem is stated for a separable source over any algebraically closed field. There are three small corrections and one format note, none blocking, and one question for the author; nothing is left for a human to decide.

## C01 — The fermion paragraph of 9.2 does not say that `C` is fusion and separable, which its own steps use

The third paragraph of 9.2 (TauCetiRoadmap/OcneanuRigidity/README.md, line 1100) opens "For `C` braided over `k` of characteristic other than 2 with a balanced structure `θ`". Read on its own it fixes a new `C` with no finiteness, yet the route speaks of simple `X` with scalar `θ_X`, decomposes the cochain spaces by 0.2 (finite semisimple, split simples) and takes `H_DY²(id; X, Y) = 0` from 4.1, which is stated for `C` fusion and separable. Read as the `C` of the first paragraph everything holds, so nothing stated is false; an implementer writing the signature should not have to guess. Write "For `C` separable fusion and braided over `k` of characteristic other than 2 …"; the first claim (`f ⊗ X ≇ X`) needs only fusion, the cocycle vanishing needs separability (or characteristic zero, by 9.1).

## C02 — The supplier lists do not name what 9.2 newly consumes

9.2 is the first unit of this roadmap to use BraidedFusionAndModularData (§0.1, the transparent centre), the balanced structure recorded in PivotalSpherical Layer 10 (`TauCeti.BalancedCategory`, `TauCeti/CategoryTheory/Monoidal/Braided/Balanced/Basic.lean`) and `TauCeti.frobeniusPerronDim`, `TauCeti.one_le_frobeniusPerronDim` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`). "Exact supplier contracts" lists none of them: "From other roadmaps, as targets" (lines 1216–1227) has no BraidedFusionAndModularData entry and its PivotalSpherical entry stops at 11.2; "From Tau Ceti" has neither the Frobenius–Perron declarations nor `BalancedCategory`; "Not owned here" does not say that the transparent centre is BraidedFusionAndModularData's. A reader of the contracts therefore misses a supplier. Add one entry to each list.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.2 | BraidedFusionAndModularData §0.1 | yes, on main ("Centralizer structure") | yes | constructs the transparent centre `C'` and characterises it by transparent simple classes; centralising is "double braiding is the identity" (its Conventions), the property the route uses |
| 9.2 | PivotalSpherical Layer 10 | yes, on main ("balanced, ribbon and the centre") | yes | the layer's record holds `TauCeti.BalancedCategory`, whose axiom `twist_tensor` is the identity `θ_(X⊗Y) = (θ_X ⊗ θ_Y) ≫ β ≫ β` the route uses; 10.1 itself (spherical implies ribbon) is not used |

## C03 — The pull request's description does not say that OcneanuRigidity gains suppliers and loses an exclusion

The description's paragraph on this folder says only that §9.2 "states the finiteness of tensor functors and of `π₀ Aut_⊗(C)`, and the vanishing of the identity functor's central-coefficient 2-cocycles". At this head the change also makes BraidedFusionAndModularData §0.1 and PivotalSpherical Layer 10 suppliers of OcneanuRigidity (neither name occurs in the README on main) and removes "counting tensor functors between two fixed fusion categories" from the roadmap's exclusions. Add a sentence: "§9.2 needs BraidedFusionAndModularData §0.1 and PivotalSpherical Layer 10, new suppliers of OcneanuRigidity; the scope paragraph no longer excludes counting tensor functors and names 9.2 as their owner."

## N01 — One citation on the *Needs:* line of 9.2 has no section sign

Line 1133 writes `BraidedFusionAndModularData 0.1` where the layer's Dependencies paragraph (line 1143) writes `BraidedFusionAndModularData §0.1`; this roadmap has a section 0.1 of its own on the same line. Write the sign on the *Needs:* line too.

## Questions for the author

- 9.2 takes the fermion condition as `θ_f = −id_f` for a chosen balanced structure. The conclusion `f ⊗ X ≇ X` does not depend on that choice while the hypothesis does: on super vector spaces the twist with `θ_f = +1` is also balanced (`θ_(f⊗f) = θ_𝟙 = 1 = θ_f²` with trivial double braiding), and then the hypothesis fails although the conclusion holds. Does the consumer (AccessibleTensorTowersAndCompactReconstruction §§5.2–5.3) always have a balanced structure with `θ_f = −1` at hand, or only the self-braiding `c_(f,f) = −1`? I did not find a two-line twist-free proof and opened no source for the intrinsic form, so this is a question, not a required change.

## Previous findings

- R01 — repaired: "For `C` braided over `k` of characteristic other than 2 with a balanced structure `θ`, and `f` an invertible object of the transparent centre of `C` with `θ_f = −id_f`, prove `f ⊗ X ≇ X` for every simple `X`" (C01 for the implicit fusion hypothesis).
- R02 — repaired: "For `C` separable fusion and `D` fusion over an algebraically closed `k`, prove that there are finitely many `k`-linear strong tensor functors `C ⥤ D` up to monoidal isomorphism".
- C01 — repaired: the exclusion clause is gone; "Target 9.2 owns the finiteness of tensor functors between two fixed fusion categories and of `π₀ Aut_⊗(C)`".
- C02 — repaired: 9.2 stands in Layer 9 after the Checks of 9.1; Dependencies: "§9.2 also uses Layers 0–3 and 7, PivotalSpherical Layer 10 and BraidedFusionAndModularData §0.1".
- C03 — repaired: "The coefficient complex, its tensor-constraint coboundary maps and the positive-degree vanishing are 3.1, 4.1 and 9.1 and are not restated here".
- C04 — repaired: "*Needs:* 0.1–0.4, 1.1, 3.1, 4.1, 4.2, 7.1–7.3, 9.1; BraidedFusionAndModularData 0.1; PivotalSpherical Layer 10; Tau Ceti `frobeniusPerronDim`"; the invariance of Frobenius–Perron dimensions is named as a step.
- N01 — repaired: pages given for both sources, "Frobenius–Perron dimensions" spelled out, formulas in code spans.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other | Result / change |
| --- | --- | --- | --- | --- |
| 9.2: `f ⊗ X ≇ X` for `f` transparent invertible, `θ_f = −id`, char ≠ 2 | general simple `X` with `θ_X = t`; sVec; Ising `ψ`; `Rep(S₃)` sign | balancing with trivial double braiding: `θ_(f⊗X) = −t`; an isomorphism forces `t = −t`, `2t = 0`, `t = 0` | twist invertible, `t ≠ 0`; Ising: `ψ⊗σ ≅ σ` (not transparent); `Rep(S₃)`: `sgn⊗E ≅ E` (`θ = 1`) | true; both hypotheses needed, as the Checks say |
| 9.2: `Nat(f ⊗ id, id) = 0` | sVec; Ising; `Rep(S₃)` | by 0.2 it is `⊕_X Hom(f⊗X, X)`; sVec: `Hom(f,𝟙) ⊕ Hom(𝟙,f) = 0` | Ising: `Hom(ψ⊗σ,σ)`, dimension 1; `Rep(S₃)`: `Hom(sgn⊗E,E)`, dimension 1 | true under the hypotheses; Checks agree |
| 9.2: cochains of `C_DY(id; (f,c_(f,−)), 𝟙)` in degrees 0, 1 | Conventions: `n`-cochains `X ⊗ Tₙ ⟶ Tₙ ⊗ Y` | degree 0: `Hom(f, 𝟙)`; `θ_𝟙 = id`, `θ_f = −id`, so `f ≇ 𝟙` and it is 0 | degree 1: `Nat(f ⊗ id, id ⊗ 𝟙) = 0` by the row above | true |
| 9.2: every 2-cocycle with these coefficients is zero | `H² = 0` (4.1, `C` separable) and `C¹ = 0` | a 2-cocycle is `δ` of a 1-cochain | the only 1-cochain is 0 | true for `C` separable fusion; hypothesis implicit (C01) |
| 9.2: finitely many tensor functors `C ⥤ D`, `C` separable | `Vec(C₂) ⥤ Vec` over ℂ; `F(Xᵢ) = ⊕ mᵢⱼ Yⱼ` | `H²(C₂, ℂˣ) = 0`: one fibre functor; `mᵢⱼ ≤ FPdim Xᵢ` since `FPdim Yⱼ ≥ 1` | [ENO] Theorem 2.31 (ENO2005 line 415): finite; §9.1 (line 1967): only the source nondegenerate | true; README and source at the same generality |
| 9.2: orbit theorem applies to tensor structures on a fixed image matrix | hypotheses of 7.3 | gauge group a product of `GL`s, coordinate ring a domain; lifts over small extensions governed by `H_DY²(F)` | 4.2: `H_DYⁿ(F) = 0` for `C` separable and every `k`-linear monoidal `F` | route's inputs are targets 4.2, 7.1–7.3 |
| Balanced axiom at the pin | `TauCeti.BalancedCategory.twist_tensor` | `θ_(X⊗Y) = (θ_X ⊗ θ_Y) ≫ β_(X,Y) ≫ β_(Y,X)` | the route's `θ_(f⊗X) = θ_f ⊗ θ_X` when the double braiding is the identity | agrees |
| Scope paragraph against 9.2 | "Owned here" and "Excluded" | 9.2 named as owner of the finiteness and the cocycle vanishing | exclusion of counting tensor functors removed | consistent |

The rows of the previous review for untouched statements stand as in that review, of `909aba8`.

- Source locators checked against the text: 4 ([ENO] Theorem 2.31, printed p. 9, ENO2005 line 415; [ENO] §9.1, p. 43, line 1967; [GHS] Definition 3.3, p. 14; [GHS] Corollary 3.18, p. 25, GHS line 1026); 0 wrong. The seeded sample lies in untouched text; none of its targets is in a changed passage.
- Library declarations opened at the pin: `TauCeti.frobeniusPerronDim`, `TauCeti.one_le_frobeniusPerronDim` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`), `TauCeti.BalancedCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Balanced/Basic.lean`).
- Cross-roadmap citations resolved: 2 in the changed unit (table under C02), both on main; the consumer's citations of §9.2 read (AccessibleTensorTowersAndCompactReconstruction §§5.2, 5.3).
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. BraidedFusionAndModularData and PivotalSpherical do not cite OcneanuRigidity on any *Needs:* line, and BraidedFusionAndModularData §0.1 needs no roadmap.
- Section check: `sections: 0 finding(s) against a69dec289df2 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` at the pins gives 5 `sorry` warnings and nothing else; the file is unchanged against the base, so signatures and the one-tactic probe stand as on main.
- Record: against the merge base the README loses no layer, heading or item; one heading added (9.2, inside Layer 9); `metadata.toml` carries `core = true`, right for a roadmap on fusion categories.
- Pull request text: the sentences on this folder agree with the head (the fingerprint paragraph, the fermion hypotheses); two changes are left unstated (C03).

Overlap check: read PresentationsOfMonoidalCategories, PivotalSpherical, BraidedFusionAndModularData; nothing shared: the transparent centre is BraidedFusionAndModularData §0.1's and is cited, the balanced structure is PivotalSpherical Layer 10's and is cited, and no roadmap on main or open plans finiteness of tensor functors or the free action of a transparent fermion. No other open pull request changes this roadmap.

Source independence: changed passages only; 5 passages of 9.2 compared with 2 sources ([ENO] Theorem 2.31, the paragraph after Remark 2.33 and §9.1; [GHS] Definition 3.3 and Corollary 3.18), none shared beyond standard terms of at most 3 words; largest share GHS, as in the previous review; no layer added, removed or reordered, so the contents comparison stands as on main.

Research link: 9.2 states the finiteness of tensor functors of Etingof–Nikshych–Ostrik (2005, Theorem 2.31) and uses the coefficient vanishing of Gainutdinov–Haferkamp–Schweigert (2023, Corollary 3.18); it is consumed by the compact reconstruction of Galindo–Rowell–Ruan (arXiv:2611.27972) as planned in AccessibleTensorTowersAndCompactReconstruction §5.3. Rests on the README's sources and that consumer's README.

Scope: mainstream mathematics — the changed target states Etingof–Nikshych–Ostrik, Ann. of Math. 162 (2005), Theorem 2.31, and uses Gainutdinov–Haferkamp–Schweigert, Adv. Math. 414 (2023), 108853 (venue from its DOI record); no cited author matches the pull request's author; the fermion statement is a repair the previous review asked for, derived in the text.

## Not verifiable

- The free action of a transparent fermion (9.2, third paragraph) has no source line; it was checked by recomputing the derivation the text gives, not against a locator.
- BarrBeck §§1, 4: settled as uncertified, cited by locator only; untouched by this change.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the fingerprint-change record under `goals/fingerprint-changes/`, which the repository's own rule requires of a pull request that edits existing sections; its entry for this roadmap (Layer 9 and 9.1, editorial) describes the change correctly.

## Source issues

- none

## For the human reviewers

- none
