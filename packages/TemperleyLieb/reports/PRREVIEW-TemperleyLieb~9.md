# Review of TemperleyLieb (pull request #3796 at 5d86946)

**Verdict:** accepted

**Summary.** An incremental re-review of the 27 lines changed since `fcc9b2a`. The previous finding is repaired: §8.2 now proves `Linear R` on the comodule category of every coalgebra and the two monoidal instances for every bialgebra, which is the generality its second paragraph and the pinned Tau Ceti carriers already have. The two small corrections and three format notes of the previous review are repaired as well, and the repairs introduce no new problem; there is no finding, no small correction and no format note. One fact about sequencing with NonsymmetricTannakaReconstruction and one about the most-cited source are left for the human reviewers.

## Previous findings

- R01 — repaired: "For every coalgebra `C` over a commutative ring `R`, prove the instance `Linear R` on `TauCeti.FGComoduleCat R C` … for every bialgebra `H` over `R`, commutative or not, prove the instances `MonoidalPreadditive` and `MonoidalLinear R`"; Scope says the same.
- C01 — repaired: "an additive (in particular an `R`-linear) monoidal functor `F` between such categories with `F(z_X) = z_(F X)` … (additivity gives `F(p_X) = p_(F X)`)".
- C02 — repaired: the description's last paragraph now lists the citation changes in §§1.2, 5.2, 5.3, 6.1, 6.2, 6.4, the References, `StarModule`, and "no declaration and no import changes", which holds against `main`.
- N01 — repaired: the import of `TauCeti.Algebra.TemperleyLieb.MarkovTrace` is gone; the file elaborates without it.
- N02 — repaired: the heading reads "8.2 Comodule categories as `R`-linear monoidal targets; the central involution".
- N03 — repaired: §8.5's line reads "*Needs:* §§3.1a, 3.5, 3.6, 8.3, 8.4, 8.6"; §8.6 needs §§3.1, 3.1a, 8.2, 8.3, 8.4, so no cycle.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §8.2 `Linear R` for every coalgebra | `C = R`; `C = R[S₃]` (noncommutative bialgebra) | `coact ∘ (r f) = r (f ⊗ 1) ∘ coact = ((r f) ⊗ 1) ∘ coact`; `(r f) ∘ g = r (f ∘ g) = f ∘ (r g)`; `C = R` gives modules | sound; no antipode or commutativity used | none |
| §8.2 `MonoidalPreadditive`, `MonoidalLinear R` for every bialgebra | `R[S₃]`: graded modules | `(r f) ⊗ g = r (f ⊗ g) = f ⊗ (r g)`; `(f + f') ⊗ g = f ⊗ g + f' ⊗ g` on underlying maps | sound; pin's monoidal structure needs only `[Bialgebra R C]` | none |
| §8.2 forgetful functor "`R`-linear for the instances above" | every bialgebra | instances now exist at that generality; `forget₂` is the identity on maps, so `r f ↦ r f` | well-formed | none |
| §8.3 transport of the twist | `F` additive, `2` invertible in source and target | `2 · F(p_X) = F(1 − z_X) = 1 − z_(F X) = 2 · p_(F X)`, so `F(p_X) = p_(F X)`; sign `1 − 2 p ⊗ p ⊗ p` preserved | sound | none |
| §8.5 *Needs:* | §8.6's own line | §8.5 uses the even parts of §8.6; §8.6 lists §§3.1, 3.1a, 8.2, 8.3, 8.4 | no cycle | none |

The rows for the untouched statements stand as in the previous review, of `fcc9b2a`.

- Library declarations opened at the pin: Tau Ceti `Algebra/Coalgebra/Comodule/Finite/Preadditive.lean` (`HasForget₂` and `Additive` under `[CommRing R] [Coalgebra R C]`); no `Linear`, `MonoidalPreadditive` or `MonoidalLinear` instance on `FGComoduleCat` exists under `Algebra/Coalgebra`, so §8.2's instances are not duplicates.
- Cross-roadmap citations resolved: NonsymmetricTannakaReconstruction §0.1 and its Scope at its open head (it cites §8.2); the Downstream consumers bullet here agrees with it on the forgetful functor and corestriction.
- Seeded sample: none of the sampled sections is in a changed passage; no source locator was added or changed.
- Record: no layer added, removed or retitled since `fcc9b2a`; against `main` all 8 layers keep their ids and Layer 8 is new. No file outside the folder changes.
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else after the import was removed; no declaration changed; no `set_option`.
- Title and description read against the head: §8.2's generality ("the `Linear R` instance for every coalgebra, `MonoidalPreadditive` and `MonoidalLinear R` for every bialgebra") and the statement on imports agree with it.

Overlap check: read QuantumGroupsAtRootsOfUnity, SpidersAndWebs, NonsymmetricTannakaReconstruction (open), TemperleyLiebOperatorAlgebras, PivotalSpherical, QuantumGroups (main). Shared: the `R`-linear and monoidally linear instances on `FGComoduleCat`; owner this roadmap's §8.2, now at full generality. NonsymmetricTannakaReconstruction §0.1 at its open head still claims the cases "other than a commutative Hopf algebra" over a field, written against the earlier §8.2; that roadmap is the later one and already cites §8.2, so the narrowing is its to make (see the human reviewers' section). The other shared objects are owned as in the previous review.

Source independence: changed passages only: 3 passages compared with 1 source (§8.2's first paragraph, §8.3's transport sentence and the Scope sentence, against egno-tensor-categories Example 2.3.8 and Exercise 8.4.3), none shared; largest share chen-tl-categories, 12 of 24 theorem-style locators; no layer added, removed or reordered, so the arrangement was not compared again (previous result: independent).

Research link: Layers 6–7 state Goodman–Wenzl's tensor-ideal theorem (2002). Layer 8 supplies the `n = 2` case of the `SL_n` spider comparison of Cautis–Kamnitzer–Morrison (2014, §1.1, Theorem 3.3.1) and the sign-twisted `Rep(SL₂)` of Etingof–Gelaki–Nikshych–Ostrik (2015, §8.27.5, after Kazhdan–Wenzl). Rests on the README's references and those sources as read.

## Not verifiable

- Graham–Lehrer, Westbury, Wenzl: no legal copy in the cache; their statements are located in Ridout–Saint-Aubin and Morrison, which the previous review read. Nothing in the changed passages depends on them.

## Source issues

- none

## For the human reviewers

- NonsymmetricTannakaReconstruction §0.1 (open, README lines 218–231 and its Scope) still says §8.2 proves the linear instances "only for commutative Hopf algebras" and claims the remaining cases; with this head §8.2 owns all of them, so that text needs narrowing there.
- chen-tl-categories, the source with the largest share of locators (12 of 24), is a 2014 Australian National University honours thesis posted on arXiv (arXiv:1502.06845), as the References say; the tensor-ideal headline is located in Goodman–Wenzl, Comm. Math. Phys.
