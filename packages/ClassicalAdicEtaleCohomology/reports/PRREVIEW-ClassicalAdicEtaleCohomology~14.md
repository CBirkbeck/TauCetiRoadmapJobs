# Review of ClassicalAdicEtaleCohomology (pull request #6292 at 559db08)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `711d69a`, together with the pull request's title and description as they now stand. The previous review had no finding; its two small corrections are both repaired: the two lines of Section 4.5a and of the scope table now describe LefschetzPencilsAndVanishingCycles §§0.8a and 2.8 as those sections read, and the description no longer gives a count of References entries. There is no finding and no small correction; three format notes on untouched text are carried, none blocking. Nothing needs a human decision.

## N01 — Untouched text: "constant tower" carries two meanings in Section 1.11

In the definition (line 704), "for `i = 0` it is the constant tower `ℤ/ℓᵐ` with the quotient maps" means the tower of constant sheaves; in the supporting statements "read as a constant tower" means `(G, G, …)` with identity maps. "The tower of constant sheaves `ℤ/ℓᵐ`" in the first place would remove the clash.

## N02 — Untouched text: `## Exact supplier contracts` does not list four library inputs of Sections 1.10 and 10.6

`CategoryTheory.Sheaf.H.equiv₀_pullback_sheafPullback`, `CategoryTheory.Functor.sheafPullbackConstantSheafIso`, `Module.Baer.zmod_self` and `Abelian.Ext.mapExactFunctor_comp` are named in the layers (lines 683, 685, 5675, 5677) and nowhere under the contracts heading.

## N03 — Untouched text: the References entry for Ito's paper (line 6006) names no arXiv version

The page locator of 5.12 follows one version of arXiv:2008.07794, and the versions paginate differently; the entry would say which.

## Previous findings

The review of `711d69a` had no finding (no R01). Its other remarks:

- C01 — repaired: the description now reads "contracts are added for suppliers the new text uses, and References entries for sources it cites", with no count.
- C02 — repaired: lines 2520 and 5920 now read "§0.8a (its target *Nearby-cycle and inertia comparison*)" and give §2.8 as "the Picard–Lefschetz formula for a proper family"; both agree with the cited README.
- N01, N02, N03 — not repaired (untouched text): N01, N02, N03 above.

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| Line 2520, "§0.8a (its target *Nearby-cycle and inertia comparison*)" | LefschetzPencilsAndVanishingCycles README on `main`, lines 490, 504 | heading: "0.8a Nearby-cycle and Betti comparison"; bold target inside it: "Nearby-cycle and inertia comparison." README: the target of §0.8a, by that label | right |
| Line 2520, "§2.8 (the Picard–Lefschetz formula for a proper family)" | same README, line 2206 | heading: "2.8 The Picard–Lefschetz formula for a proper family". README: same words | right |
| Line 5920, §0.8a's target "supplies the complex Milnor-fibre adapter on its algebraic degeneration domain" | §0.8a target, lines 504–511 | supplier: algebraic complex one-parameter degeneration, stalk of `RΨ` against the analytic Milnor fibre, "the nearby-cycle adapter". README: same domain and object | right; the Milnor fibre is in §0.8a, not in §2.8's heading |
| Line 5920, "§2.8 the Picard–Lefschetz formula for a proper family"; 4.5a text "§2.8's ordinary-quadratic calculation" | §2.8, lines 2206–2300; `n = 0, 1, 2, 3` | §2.8: one ordinary quadratic point; signs `−, −, +, +`, `(δ, δ) = 2, 0, −2, 0`; its complex-sign comparison needs 0.8a. 4.5a Check (node, matching twists): `n = 1`, transvection, `δ² = 0` | consistent |
| Line 2520, §0.7 "(coefficient change)" and §6.2 "(trait perversity and nearby/vanishing exactness)" | same README, lines 422, 446, 3399, 3424, 3443 | §0.7 has the theorem on coefficient change and change of trait; §6.2 the glued trait perversity (`Λ_X[d+1]` perverse), t-exactness of `RΨ`, Gabber for `RΦ[−1]`. 4.5a: `Λ_X[d + 1]`, `ψ[−1]`, `φ[−1]` | agree |

Rows for the untouched statements stand as in the previous review, of `711d69a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5a, Coefficients and comparisons (line 2520) | Section 4.5a, *Comparison with nearby cycles of the adic generic fibre* | this README, the first unit of 4.5a | yes | internal |
| 4.5a (line 2520) | LefschetzPencilsAndVanishingCycles §0.7 | `main`, line 422 | yes: coefficient change and change of trait for `RΨ`, `RΦ` | |
| 4.5a (line 2520) | LefschetzPencilsAndVanishingCycles §6.2 | `main`, line 3399 | yes: glued perverse structure over a trait, exactness of nearby and vanishing cycles | |
| 4.5a (line 2520) | LefschetzPencilsAndVanishingCycles §0.8a, target *Nearby-cycle and inertia comparison* | `main`, line 504 under the heading on line 490 | yes: complex Milnor-fibre comparison with inertia, specialization and Tate orientation | the changed entry |
| 4.5a (line 2520) | LefschetzPencilsAndVanishingCycles §2.8 | `main`, line 2206 | yes: the ordinary-quadratic calculation the text uses | the changed entry |
| 4.5a (line 2520) | EtaleCohomologyFoundations §§F.4 and F.8 | `main`, F.4.0–F.4.5 from line 1296, F.8 at line 2048 | yes: normalized systems and realization; perverse t-structures over a field | unchanged entry |

- Source locators checked against the text: none; the change adds or alters no source locator.
- Library declarations opened at the pin: none; the change names no declaration.
- Cross-roadmap citations resolved: 5 (table above), all on `main`; this pull request does not change LefschetzPencilsAndVanishingCycles or EtaleCohomologyFoundations, and both are earlier in the merge order.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 36 roadmaps, 145 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 78, 96, 114, 125) and nothing else; the file is unchanged since `711d69a` and against the base.
- Record: against the README at the merge base no layer, section or item is removed or retitled; one heading (1.11) is added. No file outside `TauCetiRoadmap/` is changed.
- Pull-request text: the title's 62 sections in seventeen roadmaps recomputed from the description's table (14+1+5+6+2+1+4+5+5+3+3+3+2+3+3+1+1 = 62, 17 rows; 38 in twelve and 24 in eight); the row for this roadmap (1.11), the bullet on §§1.1, 1.2, 1.3 and 4.5 and its new sentences on §4.5a and the Scope table agree with the head; no heading or declaration is removed and no supplier added or dropped in this folder.
- Seeded sample (1.10, 2.3, 2.6, 3.2, 3.7, 4.2, 5.1, 8.4, 8.5, 9.3, 9.4, 9.7, 10.1, 11.1, 11.2): none falls in a changed passage; not rechecked.

Overlap check: read AdicEtaleGeometry, EtaleCohomologyFoundations and GaloisActionOnEtaleCohomology, as in the previous review; the change rewords two descriptions of a supplier's sections and moves no ownership. AdicEtaleGeometry A1.9 owns the site `X_ét^Y`; this roadmap's 1.11 owns continuous ℓ-adic cohomology on it; EtaleCohomologyFoundations §F.4.2 owns the scheme analogue. Nothing else shared. The one other open pull request changing this folder (a metadata change) merges cleanly with this one.

Source independence: changed passages only. Two reworded parentheses compared with 0 sources: they describe sections of another roadmap by its own heading and target label and cite no source. Largest share of the README's locators: Huber (1996), unreadable (uncertified); the change cites none of it. Contents not compared: no layer added, removed or reordered.

Research link: Section 1.11 transposes Jannsen's (1988) continuous étale cohomology to Kedlaya–Liu's (2015) étale site of preadic spaces. ProetaleCohomologyOfPAdicCurvesAndTowers §1.1 compares it with pro-étale cohomology, and GaloisActionOnEtaleCohomology §3.1 uses it for Galois representations. Rests on the READMEs and on Jannsen's and Kedlaya–Liu's texts.

## Not verifiable

- Huber (1996), the work with the most locators in the README: paywalled, recorded as uncertified. The change cites none of its locators.

## Source issues

- none

## For the human reviewers

- none
