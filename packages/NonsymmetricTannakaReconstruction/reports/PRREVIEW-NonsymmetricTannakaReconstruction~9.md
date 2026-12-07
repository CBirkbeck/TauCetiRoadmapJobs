# Review of NonsymmetricTannakaReconstruction (pull request #3786 at 48c8b79)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 26 lines changed since `1894c3d`, with the title and description read against this head. Both small corrections of the previous review are repaired: §0.1 now takes the linear instances of commutative Hopf algebras from TemperleyLieb §8.2 and adds only the remaining cases, and the description states Bichon's equivalence over any field and the new division of §0.1. There are no findings and no small corrections; three format notes remain, none blocking. One question on Bruguières's flatness statement stays open for the author, and nothing is left for a human to decide.

## N01 — "For every coalgebra other than a commutative Hopf algebra" is a division of ownership, not a hypothesis an instance can carry

In §0.1 (lines 222–229) the instances `Linear k`, `MonoidalPreadditive` and `MonoidalLinear k` are added "for every coalgebra `B` over `k` other than a commutative Hopf algebra". A class instance cannot assume a negation, so an implementer will declare them for every coalgebra and every bialgebra over `k`, and on a commutative Hopf algebra they must then coincide with those of TemperleyLieb §8.2. They do, since both use the Hom-module structure `TauCeti.FGComoduleCat.homModule`. A clause saying so ("stated for every coalgebra; on a commutative Hopf algebra it is the instance of TemperleyLieb §8.2") would spare the implementer the question.

## N02 — Kassel, Majid, Klimyk–Schmüdgen, Bien–Borel and Ulbrich 1989 are still cited by the work alone, and §§5.2 and 6.2 still name no source.

## N03 — §7.1 builds on "the coend of §2.6" for its generality without exactness, but its *Needs:* line (line 1205) still does not list §2.6.

## Questions for the author

- §2.0 asks for `L` projective and faithfully flat over `B ⊗_k B` when `k` is perfect, `C` rigid with `End(𝟙) = k` and `B ≠ 0`, citing Bruguières 1994. Does Bruguières state this for a noncommutative `L` as a `B ⊗_k B`-module under exactly these hypotheses, and with which theorem number? The paper is behind the publisher's paywall and could not be read; the passage is unchanged.

## Previous findings

The previous review, of `1894c3d`, had no findings; its small corrections and format notes are accounted for here.

- C01 — repaired: §0.1: "for those this roadmap uses its instances and the `k`-linearity of the forgetful functor at `R = k`"; adds the instances "for every coalgebra `B` over `k` other than a commutative Hopf algebra". Scope and the TemperleyLieb contract agree.
- C02 — repaired: the description's summary now ends "over any field under the matching trace condition", and its second paragraph says §0.1 extends the linear instances "to the coalgebras and bialgebras that are not commutative Hopf algebras".
- N01 — not repaired: the five works carry no theorem or section number (N02 here).
- N02 — not repaired: "*Needs:* §§2.3, 2.5, 4.2; MotivesAndAlgebraicCycles §§6.5, 6.6, 6.8." (N03 here).

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
| --- | --- | --- | --- |
| 0.1 cases left to this roadmap | `H = k[M]`, `M = {1, 0}` (commutative bialgebra, no antipode); `H = O(SL_q(2))`, `q ≠ 1`; `B = M_n(k)^*` | none is a commutative Hopf algebra, so each falls under "remaining cases"; `(a·f) ⊗ g = a·(f ⊗ g)` on underlying maps uses neither commutativity nor antipode | covered; true |
| 0.1 commutative Hopf case taken from TemperleyLieb §8.2 | `H = O(SL₂)` over `k`, `R = k` | §8.2 at its open head: `Linear R`, `MonoidalPreadditive`, `MonoidalLinear R` for a commutative Hopf algebra over a commutative ring; forgetful functor "`R`-linear for the instances above" | citation supports the sentence |
| 0.1 `corestrict f` is `k`-linear for every coalgebra map | `f : O(SL₂) → O(B)`, both commutative Hopf; `f` between matrix coalgebras | `corestrict f` is the identity on underlying linear maps, so `corestrict f (a·g) = a·corestrict f (g)` whichever roadmap supplies `Linear k` | true in all four source/target cases |
| 0.1 `forget₂` reflects isomorphisms, every bialgebra | comodule map `g` bijective on underlying spaces | `ρ g⁻¹ = (g⁻¹ ⊗ id)(g ⊗ id) ρ g⁻¹ = (g⁻¹ ⊗ id) ρ g g⁻¹ = (g⁻¹ ⊗ id) ρ`: inverse colinear | true |
| Scope entry and TemperleyLieb contract | union of the two owners over `k` | commutative Hopf (TemperleyLieb) ∪ not commutative Hopf (§0.1) = every coalgebra, resp. every bialgebra; intersection empty | one owner per case |

The rows for statements this change does not touch stand as in the previous review, of `1894c3d`.

- Source locators checked against the text this round: 0; the change cites no source, and the seeded sample does not fall in the changed passage (§0.1 linear instances, Scope, the TemperleyLieb contract).
- Library declarations opened at the pin: `TauCeti.FGComoduleCat.homModule` (`Algebra/Coalgebra/Comodule/Finite/Basic`); no `Linear`, `MonoidalPreadditive` or `MonoidalLinear` instance on `FGComoduleCat` exists under `Comodule/Finite` at the pin.
- Cross-roadmap citations resolved: TemperleyLieb §8.2 at its open head (three linear instances for a commutative Hopf algebra over a commutative ring, `R`-linear faithful monoidal forgetful functor, monoidal corestriction for every bialgebra). The description names that revision and QuantumGroupsAtRootsOfUnity as suppliers that merge first.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`. The automatic checks all passed. Nothing is changed outside the roadmap folder.
- Elaboration: `Suggested.lean` (unchanged by this change) elaborates with `sorry` as the only warning, 13 theorems and one structure.
- Title and description against the head: the pull request adds the roadmap (it is not on main); the suppliers named (MotivesAndAlgebraicCycles §§5.2, 6.1–6.3, 6.5, 6.6, 6.8; TemperleyLieb §§2.6, 3.1a, 8.2; QuantumGroupsAtRootsOfUnity §10.2; ReductiveGroups; QuantumGroups; HopfologicalAlgebra §7.3; PivotalSpherical §8.1; PresentationsOfMonoidalCategories §3.4) are those of the supplier contracts; the statements listed for `Suggested.lean` and the four headlines listed as not statable are those of the file and its docstring. No sentence contradicts the head.

Overlap check: read TannakianCategories, TemperleyLieb, QuantumGroupsAtRootsOfUnity, HopfologicalAlgebra. Linear structure of comodule categories: TemperleyLieb §8.2 for commutative Hopf algebras over a commutative ring, this roadmap §0.1 over a field for the coalgebras and bialgebras that are not commutative Hopf algebras; no case has two owners. Monoidal forgetful functor and corestriction: TemperleyLieb §8.2; `Tilt_q(sl₂)`: QuantumGroupsAtRootsOfUnity §10.2; the diagonal Yetter–Drinfeld ambient: HopfologicalAlgebra §7.3; reconstruction over a base: this roadmap, consumed by TannakianCategories.

Source independence: changed passages only; 3 passages compared with 0 sources (the change cites none; they were set beside TemperleyLieb §8.2, another roadmap, and share no sentence with it); largest share EGNO, 65 of about 139 source mentions; the change adds, removes or reorders no layer, so the contents comparison with EGNO stands: independent. Bruguières 1994 and Deligne 1990 could not be read.

Research link: Layers 1–2 are the reconstruction theorems of Etingof–Gelaki–Nikshych–Ostrik 2015 (§§1.10, 5.4) and, over a base, of Phùng Hồ Hải 2008 after Deligne 1990 and Bruguières 1994; Layer 7 is Ulbrich 1989 and Schauenburg 1996, with Bichon 2003 as its example. Rests on the README and on EGNO, Hai and Bichon, read.

## Not verifiable

- Radford 1985, Theorem 3 (§5.4): the paper is cited by locator only; the theorem number could not be confirmed against a text.
- Bruguières 1994 (§§1.0, 2.0): the publisher's page refuses access; the flatness statement is unconfirmed (see the question).
- Deligne 1990; Ulbrich 1989; Schauenburg 1996 (read only as restated in Bichon 2003, §3, which the README says).

## Source issues

- none

## For the human reviewers

- none
