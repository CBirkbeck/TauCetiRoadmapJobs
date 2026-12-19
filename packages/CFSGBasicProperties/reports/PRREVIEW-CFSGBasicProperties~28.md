# Review of CFSGBasicProperties (pull request #7216 at 5801023)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 104 changed lines since `f50dae0`. All of them are in the README: §5.1 and one new bullet of the Tau Ceti supplier contracts. I checked that the earlier finding and corrections are repaired, recomputed the new route of (S1) from the product formula of the normal forms at the Tau Ceti pin, recomputed the rewritten `m = 0` Check, and opened every Tau Ceti declaration the change names. No finding remains: the folder is ready for a human's final approval. There are two format notes, both on untouched text, and nothing is left for a human to decide.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites (README lines 325 and 341)

For a separate pull request; this one need not touch it.

## N02 — Untouched text: ChevalleyGroups is cited both as "Layers 2–5" (README lines 418, 512, 827) and as "C2–C5" (lines 126, 409, 1624, 1791)

For a separate pull request; one form throughout would let a reader match the two.

## Verified sound

Earlier findings, at this head:

- R01 (the `m = 0` Check named a step that does not fail): repaired. The Check now reads "What fails there is the bridge of §3.1 … `U_H`, of order `3³ = 27`, does not lie in `L₂(8)`, so `H⁺` is the whole group and not `[H, H] = L₂(8)`". Recomputed below.
- C01 (torus half of (S2) proved at the pin): repaired. The *In Tau Ceti:* line names the four declarations of `CFSG/ReeG2/Torus.lean` with the parametrization `(t, t^(3θ))`, `t = λ^θ`.
- C02 (no route for `|U_H| ≥ q³`): repaired. The route of (S1) now gives equality by lifting through the central series; recomputed below.
- C03 (untouched: `TauCeti.CosetTable.index_eq_of_check` in §4.2): `main` has since renamed it to `TauCeti.CosetTable.index_eq_iff_injective`; this head merges with `main` without conflict and the merge carries the rename. Not raised again.
- N01 (declarations of the route not named): repaired. The *Needs:* line and a new supplier-contract bullet name them; each exists at the pin.
- N02, N03 (untouched text): not repaired, carried as N01 and N02 above.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Route of (S1): `U ⊇ U′ ⊇ U″ ⊇ 1` central in characteristic 3 | product formula of `crossUnipotentMatrix` at the pin; `x·u` against `u·x`, `u = (0,0,0,d′,0,f′)` | `e`-entry `e − a d′` against `e + 2 a d′`; `f`-entry `f − c d′` against `f + 2 c d′`: equal iff `3 = 0`. `U′`: `f + f′ − c d′ + 2 d c′`, symmetric iff `3 = 0` | true in characteristic 3 only, as stated | none |
| Route of (S1): `[U, U′] ⊆ U″` | `x = (a,b,c,d,e,f)`, `y = (0,0,c′,d′,e′,f′)` | `xy`: `d`-entry `−a c′`, `e`-entry `−a d′`; `yx`: `+a c′`, `a² c′ + 2 a d′`; `yx = xy·u`, `u ∈ U″` with `δ = −a c′` (char 3) | true | none |
| Route of (S1): `q` fixed points on each quotient | `F(y,z) = (ε z^θ, ε y^(3θ))`, `ε = ±1`, `θ` odd | fixed ⇔ `y = ε z^θ`, `z = ε·ε^(3θ) z^(3θ²) = z^q`: `q` pairs. `F² = (y^q, z^q)` for both signs, the `q`-Frobenius | true | none |
| Route of (S1): lifting | Lang map on a quotient, `(y,z) − F(y,z) = (c₁,c₂)` | `y = c₁ + ε z^θ`, then `z^q − z = −(c₂ + ε c₁^(3θ))`: separable, `q` roots in `F̄` | true; `\|U_H\| = q·q·q` | none |
| (S1) `\|U_H\| = q³` | `m = 1`; `m = 0` | `3⁹ = 19683` = 3-part of `10073444472 = 2³·3⁹·7·13·19·37`; `27` = 3-part of `1512` | true | none |
| (S2) `T_H = {(λ^θ, λ) : λ^q = λ}` | `m = 1`, `θ = 3`; pin statement `s₀^q = s₀ ∧ s₁ = s₀^(3^(m+1))` | `t = λ^θ`: `t^(3θ) = λ^(3θ²) = λ^q = λ`; 26 points at `q = 27` | true; agrees with the pin | none |
| (S3) two cells | `W(G₂)`, order 12 | words: `1 + 2·5 + 1 = 12`; fixed by `n₀ ↔ n₁`: `1`, `w₀`; cells `19683·26 = 511758` and `19683·511758 = 10072932714` | true | none |
| Check `\|H\| = q³(q − 1)(q³ + 1)` | `m = 1` | `511758 + 10072932714 = 10073444472 = 19683·26·19684` | true | none |
| `m = 0` Check (rewritten) | `H = PΓL₂(8)` | `1512 = 2³·3³·7`; `\|L₂(8)\| = 504 = 2³·3²·7`, index 3; `27 ∤ 504` so `U_H ⊄ L₂(8)`; `\|B_H\| = 27·2 = 54 < 504` so `Z_H = 1`; quotient order `1512 ≠ 504` | true | none |
| Supplier-contract bullet: Steinberg map on simple root subgroups | pin: exponent `3^m · aᵢ`, `aᵢ ∈ {3, 1}`, index permuted by `lengthPerm` | `3θ` from the short root, `θ` from the long one, no sign; agrees with `ε = 1` on the top quotient | true | none |
| Supplier-contract bullet: generation hypotheses | pin: `IsUnit (l ^ 3 - l)`; `IsRegular 2` for the normal form | in `F̄ ⊇ 𝔽₉`: `l ∈ 𝔽₉ ∖ 𝔽₃` gives `l³ − l ≠ 0`; `2 = −1` a unit | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.1 | ChevalleyGroups Layers 2–5 | yes, on main | yes, on the transport route | unchanged from the merge base |
| §5.1 | CFSGStatement §3.1 | yes, on main | yes: the comparison for every valid index | unchanged from the merge base |
| §5.1 (route prose, not a need) | FiniteTwoTransitiveGroups §3.5 | yes, on main | a consumer, not a supplier; its step 8 writes out (S3), and its signs `(c, e) ↦ (−e^θ, −c^(3θ))` agree with `ε` here | none |

- Change since `f50dae0`: README only (91 added, 13 removed), in §5.1 and the "From Tau Ceti" contracts; 13 layers, none removed or retitled; no heading or Lean declaration changed; nothing outside the folder; hidden-character and HTML-comment scan of the added lines clean.
- Tau Ceti declarations opened at the pin: 19, in `CFSG/ReeG2/Carrier.lean`, `CFSG/ReeG2/Basic.lean`, `CFSG/ReeG2/Torus.lean`, `Algebra/Lie/G2/ShortRoot/CrossProduct/Unitriangular.lean` and `Algebra/Lie/G2/ShortRoot/PrimeField/` `Weyl.lean`, `Braid.lean`, `UpperTriangular.lean`, `DiagonalFactor.lean`, `PreservesTensors.lean`; every name the change cites exists under the namespace given.
- Source locators: the changed passages cite none; the routes derive (S1) and (S3) from pinned declarations and the roadmap's own sections.
- Cross-roadmap citations resolved: 3 (table above). `main` changed FiniteTwoTransitiveGroups since the merge base only in `metadata.toml`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): ten `sorry` warnings, nothing else. Automatic checks: all passed.
- Dependency check: `depcheck: 50 roadmaps, 173 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s)`.
- The pull request's title and description read against the head: every sentence holds (routes for (S1) and (S3), the *In Tau Ceti:* names, the new contracts bullet, the `m = 0` Check).
- `main` has added §8.5, a reference and `core = true` to this folder since the merge base; the head merges with it without conflict. No other open pull request changes this roadmap.
- Downstream use: FiniteTwoTransitiveGroups §3.5's three statements, 6 clauses: `H` → `TauCeti.ReeG2LieIndex.FixedPoints`; `U_H`, `B_H` → upper (uni)triangular points of the carrier; `T_H` → `TauCeti.ReeG2LieIndex.weightTorus`; `w₀` → `TauCeti.G2ShortRoot.PrimeField.simpleWeylPoint`; `q`, `θ` → the index; (S1)–(S3) → §5.1 (S1)–(S3), stated at least as strongly (disjointness and uniqueness added).

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups. One object is shared: the Borel subgroup, torus and Bruhat cells of the `²G₂` fixed points. Its owner is CFSGBasicProperties §5.1; FiniteTwoTransitiveGroups §3.5 on main says so and owns no statement about `H`.

Source independence: changed passages only: 5 passages (the (S1)–(S3) statements, the route of (S1), the route of (S3), the rewritten `m = 0` Check, the new contracts bullet) compared with 0 sources, since none cites a source locator; the route of (S1) shares its series `U′`, `U″` with FiniteTwoTransitiveGroups §3.5, a roadmap of this repository, and is worded differently; contents not compared, since no layer is added, removed or reordered.

Research link: §5.1 states the split BN-pair (Borel subgroup, torus, two Bruhat cells) of the Ree groups `²G₂(q)` (Ree 1961; Steinberg 1968), which FiniteTwoTransitiveGroups §3.5 uses for their 2-transitive action on `q³ + 1` points; the roadmap is the concrete half of CFSG. Rests on the README's overview and References.

Scope: mainstream mathematics — the change states the Borel subgroup, torus and Bruhat cells of `²G₂(q)` (finite group theory), standard since Ree, Amer. J. Math. 83 (1961), and Steinberg, Memoirs AMS 80 (1968), in the References (venues verified through Crossref); authors are not the pull request's author; it repairs §5.1 to state what FiniteTwoTransitiveGroups §3.5 consumes.

## Not verifiable

- The fifteen sections of the seeded sample (§§2.2, 2.6, 4.4, 5.2, 5.3, 6.2, 7.1, 7.2, 7.3, 7.9, 7.11, 9.2, 9.3, 10.1, 10.5) lie in untouched text that the change does not affect, and were not reread against their sources this round.
- That the Steinberg map acts on the two lower quotients of the series by exactly `(y, z) ↦ (ε z^θ, ε y^(3θ))` is not a declaration at the pin; I checked it only for consistency (its square is the `q`-Frobenius for either sign, and the count `q` holds for either sign) and against FiniteTwoTransitiveGroups §3.5.

## Source issues

- none

## For the human reviewers

- none
