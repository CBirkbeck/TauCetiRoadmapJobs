# Review of CFSGBasicProperties (pull request #7216 at 032aee9)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 50 changed lines since `f50dae0`. All of them are in §5.1 of the README; I checked the new targets (S1)–(S3), the route, the new Check and the rewritten perfectness sentence against the pinned Tau Ceti, FiniteTwoTransitiveGroups §3.5 and the untouched Checks of §5.1. (S1)–(S3) and the new Check are correct: at `m = 1` the cell count gives `10073444472`. The new wording ("perfectness of `[H, H]`") makes the untouched `m = 0` Check false: there `[H, H] = L₂(8)` is perfect, and what fails is the bridge `H⁺ = [H, H]`. That is the one finding. There are three small corrections (one on untouched text) and three format notes (two on untouched text), and nothing is left for a human to decide.

## R01 (P2) — After the change, the `m = 0` Check of §5.1 says a step fails that does not fail

The changed paragraph now names the step to be proved as "perfectness of `[H, H]`, for `H` the fixed points". The untouched Check directly after the new one (README lines 819–821) still says: "²G₂(3) ≅ PΓL₂(8) has order 1512 and is not perfect: its derived subgroup L₂(8) has index 3, so the perfectness step fails there". At `m = 0` we have `[H, H] = L₂(8)`, which is simple and therefore perfect, so the perfectness of `[H, H]` holds and the Check's conclusion is now false. A reader looking for why the method stops at `m = 0` is sent to the wrong hypothesis. What does fail is the bridge of §3.1. `U_H` has order `27`, while a Sylow 3-subgroup of `L₂(8)` (order `504 = 2³·3²·7`) has order `9`. So `U_H` does not lie in `L₂(8)`. The normal subgroups of `PΓL₂(8)` are `1`, `L₂(8)` and the whole group, so the normal closure `H⁺` of `U_H` is all of `H` (order 1512), not `[H, H]` (order 504). Before the change "perfectness" was unqualified, and the Check read naturally as the perfectness of `H`.

Smallest repair: replace "so the perfectness step fails there" with, for example, "so the bridge `H⁺ = [H, H]` of §3.1 fails there: `U_H`, of order 27, does not lie in `L₂(8)`, so its normal closure is `H`, while `[H, H] = L₂(8)` is perfect".

## C01 — The torus half of (S2) is already proved at the pin, and the item does not say so

(S2), README line 788, asks to prove that `T_H` is the set of the points `(λ^θ, λ)` of the weight torus with `λ^q = λ`. Tau Ceti already proves this in the parametrization `(t, t^(3θ))`, `t = λ^θ`: `TauCeti.ReeG2LieIndex.weightTorus_mem_fixedSubgroup_steinberg_iff`, `TauCeti.ReeG2LieIndex.fixedTorus`, `TauCeti.ReeG2LieIndex.mem_range_fixedTorus_iff` and `TauCeti.ReeG2LieIndex.natCard_range_fixedTorus` (order `q − 1`), all in `CFSG/ReeG2/Torus.lean`. The two parametrizations give the same set, because `(λ^θ)^(3θ) = λ^q = λ`. Without this, an implementer would prove it again. The item's *In Tau Ceti:* line (line 810), which lists only the Suzuki groups, could name these declarations, with the parametrization in a clause. Only `B_H = U_H T_H` would then remain to prove.

## C02 — (S1) has neither a source nor a route for `|U_H| ≥ q³`, and the pointer to FiniteTwoTransitiveGroups §3.5 does not supply one

The route paragraph (lines 794–801) proves (S3). It then says that FiniteTwoTransitiveGroups §3.5 "writes these steps out". Step 1 of that roadmap's derivation, headed "(S1)", only bounds the fixed normal forms above by `q³`. Equality comes from that roadmap's own matrix group, through `D U D ≤ U_H`, and a supplier cannot use a consumer's construction. (S1)–(S3) carry no source locator, whereas the analogous §2.3 cites Steinberg's *Lectures*. Would you add a sentence on how the lower bound is reached on this carrier, or a locator for the order `q³` of the twisted root group of `²G₂(q)` in a source the References give?

## C03 — Untouched text: §4.2 names a declaration that does not exist at the pin

Lines 613 and 639 name `TauCeti.CosetTable.index_eq_of_check`, which is declared nowhere in the pinned Tau Ceti. The declared result is `TauCeti.CosetTable.index_eq_iff_injective` (`GroupTheory/Coset/Table.lean`). Another open pull request on this roadmap makes this rename; it belongs in a separate pull request, not this one.

## N01 — Not all the Tau Ceti declarations that the new route uses are named

The route's "fixes `w₀`" rests on the braid relation `TauCeti.G2ShortRoot.PrimeField.rootSubgroupPoints_braid`. "Exchanges `n₀` and `n₁`" rests on `TauCeti.ReeG2LieIndex.steinberg_simpleRootSubgroup` and `TauCeti.ReeG2LieIndex.steinberg_negativeSimpleRootSubgroup`: the exponents are odd and there are no signs. "Preserves its upper unitriangular points" uses `TauCeti.G2ShortRoot.PrimeField.comap_upperUnitriangularGroup_eq_closure`. None of these is on the *Needs:* line. `n_i` is Tau Ceti's `TauCeti.G2ShortRoot.PrimeField.simpleWeylPoint`. The "From Tau Ceti" supplier contracts list no Ree `G₂` declaration.

## N02 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

## N03 — Untouched text: ChevalleyGroups is cited both as "Layers 2–5" (lines 418, 512, 807) and as "C2–C5" (lines 126, 1601, 1747)

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| (S1) `\|U_H\| = q³` | `m = 1` (`q = 27`); `m = 0` (excluded) | `3⁹ = 19683` = 3-part of `10073444472 = 2³·3⁹·7·13·19·37`; at `q = 3`: `27` = 3-part of `1512` | true; lower bound has no route | C02 |
| (S2) `B_H = U_H T_H`, `T_H = {(λ^θ, λ) : λ^q = λ}` | `m = 1`, `θ = 3`; wrong variant `(λ, λ^θ)` | Steinberg map: `(s₀,s₁) ↦ (s₁³, s₀⁹)`; fixed ⇔ `s₀ = s₁³`, `s₁²⁷ = s₁`: 26 points = Tau Ceti's `(t, t⁹)`; variant maps to `(λ⁹, λ⁹) ≠ (λ, λ³)` off `𝔽₃` | true; torus part at pin | C01 |
| (S3) two cells, disjoint, unique `u w₀ b` | `W(G₂)`, order 12; `m = 1` | words fixed by `s₀ ↔ s₁`: `1`, `w₀` (lengths 1–5 swapped in pairs); cells `511758` and `10072932714` | true | none |
| Route: Steinberg map exchanges `n₀`, `n₁`, fixes `w₀` | exponents `3^m·aᵢ`, `aᵢ ∈ {1,3}` | `(−1)^odd = −1`, `1^k = 1`; `(n₁n₀)³ = (n₀n₁)³` by `rootSubgroupPoints_braid` | true | N01 |
| Route: twelve double cosets | alternating words ≤ 5 factors, plus `w₀` | `1 + 2·5 + 1 = 12 = \|W(G₂)\|` | true | none |
| New Check `\|H\| = \|B_H\| + \|U_H\|·\|B_H\|` | `m = 1` | `19683·26·19684 = 10073444472 = 27³(27³+1)·26` | true | none |
| Perfectness of `[H, H]` (changed sentence) | `m ≥ 1`; against §§1.1, 3.1 | `H = ²G₂(q)` simple so `[H,H] = H`; §1.1 asks `[G,G]` perfect, §3.1 the same | true | none |
| `m = 0` Check (affected, lines 819–821) | `H = PΓL₂(8)` | `[H,H] = L₂(8)`, order 504, perfect; `\|U_H\| = 27 > 9`; `H⁺ = H`, order 1512 ≠ 504 | false under new wording | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.1 | ChevalleyGroups Layers 2–5 | yes, on main (Layers 2–5; Layer 5 has the exceptional isogenies on points) | yes, on the transport route | cited unchanged from the merge base |
| §5.1 | CFSGStatement §3.1 | yes, on main | yes: `e_d` for every valid index, root, torus and Steinberg compatibility | cited unchanged from the merge base |
| §5.1 (route prose) | FiniteTwoTransitiveGroups §3.5 | yes, on main, unchanged since `f50dae0` | not a supplier (a consumer); steps 5–8 write out (S3), step 1 bounds `\|U_H\|` above only | C02 |

- Change since `f50dae0`: README §5.1 only (42 added, 8 removed); 13 layers, none removed or retitled; no heading or Lean declaration changed; nothing outside the folder changed; `main` has not changed this folder or FiniteTwoTransitiveGroups since the merge base; hidden-character scan of the added lines clean.
- Earlier report (of another pull request on this roadmap): no findings, no corrections; its two format notes are not repaired and are carried as N02 and N03 (untouched text).
- Tau Ceti opened at the pin: `CFSG/ReeG2/Carrier.lean` (`AmbientGroup`, `simpleRootSubgroup`, `negativeSimpleRootSubgroup`, `weightTorus`), `ReeG2/Basic.lean` (`steinberg`, `FixedPoints`, Steinberg action on root subgroups), `ReeG2/Torus.lean`, `ReeG2/Index.lean` (validity forces `m ≥ 1`), `G2/ShortRoot/PrimeField/` `Braid.lean`, `Weyl.lean`, `DiagonalFactor.lean`, `UpperTriangular.lean`, `SpecialIsogeny.lean`; every name the change cites exists.
- Seeded sample: §5.1 checked; it carries no source locator. The other fourteen sampled sections lie in untouched text that the change does not affect.
- Elaboration of `Suggested.lean` (unchanged): ten `sorry` warnings, nothing else. Automatic checks: all passed; the bare `import Mathlib` note raises nothing.
- Dependency check: `depcheck: 43 roadmaps, 146 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlaps: the two other open pull requests on this roadmap leave §5.1 as at the merge base and merge cleanly; one of them carries FiniteTwoTransitiveGroups unchanged; no dropped or doubly-added id.
- Downstream use: FiniteTwoTransitiveGroups §3.5's three statements, 6 clauses: `H` → `TauCeti.ReeG2LieIndex.FixedPoints`; `U_H`, `B_H` → upper (uni)triangular points of the carrier; `T_H` → `TauCeti.ReeG2LieIndex.weightTorus`; `w₀` → `simpleRootSubgroup`, `negativeSimpleRootSubgroup`; `q`, `θ` → the index; (S1)–(S3) → §5.1 (S1)–(S3), stated at least as strongly.

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups. One object is shared: the Borel subgroup, torus and Bruhat cells of the `²G₂` fixed points. Its owner is CFSGBasicProperties §5.1, and FiniteTwoTransitiveGroups §3.5 on main says so and owns no statement about `H`. A search for Ree-group text in the other roadmaps (DeligneLusztigTheory, FiniteReductiveGroups) finds only passing mentions.

Source independence: changed passages only: 4 passages (the (S1)–(S3) statements, the route, the new Check, the perfectness sentence) compared with 0 sources, since none cites a source locator; their wording follows FiniteTwoTransitiveGroups §3.5, a roadmap of this repository; contents not compared, since no layer is added, removed or reordered.

Research link: §5.1 now states the split BN-pair (Borel subgroup, torus, two Bruhat cells) of the Ree groups `²G₂(q)` (Ree 1961; Steinberg 1968), which FiniteTwoTransitiveGroups §3.5 uses for their 2-transitive action on `q³ + 1` points; the roadmap is the concrete half of CFSG. Rests on the README's overview and References.

Scope: mainstream mathematics — the change states the Borel subgroup, torus and Bruhat cells of `²G₂(q)` (finite group theory), standard since Ree, Amer. J. Math. 83 (1961), and Steinberg, Memoirs AMS 80 (1968), in the References (venues verified through Crossref); authors are not the pull request's author; it repairs §5.1 to state what FiniteTwoTransitiveGroups §3.5 consumes.

## Not verifiable

- The other fourteen sections of the seeded sample (§§2.5, 4.2, 4.4, 5.3, 6.4, 7.3, 7.8, 8.2, 9.1, 9.3, 11.1–11.4) lie in untouched text that the change does not affect, and were not reread against their sources this round.

## Source issues

- none

## For the human reviewers

- none
