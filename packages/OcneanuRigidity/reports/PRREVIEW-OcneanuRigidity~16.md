# Review of OcneanuRigidity (pull request #6785 at 8598f1d)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `48ba5df`: accepted, with no finding. The folder is unchanged, but the same pull request rewrote the consumer's §5.2, so one sentence of 9.2 and one sentence of the description now describe an earlier state of that section; these are two small corrections. The two format notes of the previous review are carried, so there are two small corrections and two format notes, none blocking; nothing is left for a human to decide.

## C01 — 9.2 describes a proof that the consumer's §5.2 no longer gives

The last paragraph of 9.2 (TauCetiRoadmap/OcneanuRigidity/README.md, lines 1125–1128) says that "AccessibleTensorTowersAndCompactReconstruction §5.2 uses the intrinsic Drinfeld-isomorphism proof of [EGNO] Proposition 9.15.4(i), p. 318, over ℂ instead of choosing a balanced twist". At this head that section no longer carries the argument: it takes "the free action of the transparent fermion f on simple classes from FusionArithmeticAndLifting §2.2", and its *Needs:* line names that section in place of PivotalSpherical §6.1. A reader who follows the pointer finds a citation where 9.2 promises a proof. No stated result changes: the consumer still does not use 9.2's chosen-twist variant, and its §5.3 still takes the vanishing from 3.1, 4.1 and 9.1.

The smallest change is to say what the consumer does now, for example: "The consumer AccessibleTensorTowersAndCompactReconstruction §5.2 takes the twist-free statement, [EGNO] Proposition 9.15.4(i), p. 318, from FusionArithmeticAndLifting §2.2 instead of choosing a balanced twist." The [EGNO] reference entry (line 1267, "consumed by AccessibleTensorTowersAndCompactReconstruction §5.2") would then read "through FusionArithmeticAndLifting §2.2".

## C02 — The description still says that the finite-core argument uses the Drinfeld-isomorphism proof

The description says "The balanced-object/finite-core argument uses the twist-free Drinfeld-isomorphism proof of EGNO Proposition 9.15.4(i), and the exact coefficient vanishing from OcneanuRigidity." Since the last commit the consumer's §5.2 cites FusionArithmeticAndLifting §2.2 for the free action of the fermion and gives no proof of its own. The text that would be right: "The balanced-object/finite-core argument takes the twist-free free action of the fermion (EGNO Proposition 9.15.4(i)) from FusionArithmeticAndLifting §2.2, and the exact coefficient vanishing from OcneanuRigidity §§3.1, 4.1 and 9.1." The paragraph on this folder (§9.2 added, BraidedFusionAndModularData §0.1 and PivotalSpherical Layer 10 as new suppliers, the exclusion removed from the scope, eighteen fingerprint transitions) agrees with the head. The description also leaves unstated that the last commit adds a declaration, `braiding_unitary`, to TauCetiRoadmap/CategoricalOperatorAlgebras/Suggested.lean, which until then declared nothing.

## N01 — [EGNO] calls the map of 9.2's last paragraph the Drinfeld morphism

The last paragraph of 9.2 (line 1127) speaks of the "Drinfeld-isomorphism proof" of [EGNO] Proposition 9.15.4(i). The source's name for `u_X : X → X**` is the Drinfeld morphism (Definition 8.9.4); it is an isomorphism in a braided fusion category, so nothing is false. The rewording of C01 removes the phrase.

## N02 — "not ungraded coefficient vector spaces" does not say what it excludes

In the third paragraph of 9.2 (line 1118), "The coefficients are the two objects of Z(id), not ungraded coefficient vector spaces" uses a term the roadmap defines nowhere. If the point is that the coefficients carry their half-braidings (the complex of 3.1 with coefficients, not the complex with trivial coefficients tensored with a vector space), say that.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.2 | BraidedFusionAndModularData §0.1 | yes, on main ("Centralizer structure") | yes | unchanged since the previous review; resolved again on main at `720ba63` |
| 9.2 | PivotalSpherical Layer 10 | yes, on main ("balanced, ribbon and the centre") | yes | unchanged; the layer's record holds `TauCeti.BalancedCategory` |

## Previous findings

The previous report had no finding (R); its other remarks, for the record:

- N01 — not repaired: "uses the intrinsic Drinfeld-isomorphism proof of [EGNO] Proposition 9.15.4(i), p. 318"; written again as N01.
- N02 — not repaired: "The coefficients are the two objects of Z(id), not ungraded coefficient vector spaces"; written again as N02.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other | Result / change |
| --- | --- | --- | --- | --- |
| 9.2, last paragraph: what the consumer's §5.2 uses for the free action | consumer §5.2 and its *Needs:* line at this head; EGNO line 16044–16052 | consumer: free action taken from FusionArithmeticAndLifting §2.2, no trace argument in the section | source: `χ⊗Y ≅ Y` gives trace `T = −T` with `T ≠ 0`; statement is twist-free | statement used is the same; the README's description of where the proof stands is out of date (C01) |
| 9.2: chosen-twist free action, against its Checks | sVec; Ising `ψ, σ`; `Rep(S₃)` sign character | sVec: `f⊗𝟙 = f ≇ 𝟙`, `f⊗f = 𝟙 ≇ f`; transparent `f`, `θ_f = −1`: `θ_(f⊗X) = −θ_X` | Ising: `θ_ψ = −1`, double braiding with `σ` is `−1`, so `θ_(ψ⊗σ) = θ_σ` and `ψ⊗σ ≅ σ` is allowed; `Rep(S₃)`: `θ = 1`, fixes the 2-dimensional simple | consistent; both hypotheses needed; no change |
| 9.2: consumer §5.3 takes the vanishing from 3.1, 4.1, 9.1 | consumer §5.3 at this head | consumer: "positive-degree cohomology vanishing from OcneanuRigidity §§3.1, 4.1 and 9.1"; `Nat(f⊗id, id) = 0` from its §5.2 | README: `ker δ² = im δ¹ = 0` once `H² = 0` and `C¹ = 0` | agrees; the consumer says it does not use the chosen-twist variant |

The rows of the previous reviews for untouched statements stand as in the previous review, of `48ba5df`.

- Folder diff since `48ba5df`: 0 lines; the files changed outside the folder (the consumer's README, CategoricalOperatorAlgebras, the fingerprint record) were read where they cite this roadmap: 3 citations of OcneanuRigidity in the consumer (§§3.1, 4.1, 9.1, 9.2), all resolving at this head.
- Source locators checked against the text: 1 ([EGNO] Proposition 9.15.4(i), EGNO line 16044, statement and proof); 0 wrong. The seeded sample lies in untouched text.
- Library declarations opened at the pin: 2 (`TauCeti.frobeniusPerronDim` in `TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`; `TauCeti.BalancedCategory` in `TauCeti/CategoryTheory/Monoidal/Braided/Balanced/Basic.lean`).
- Cross-roadmap citations resolved: 2 suppliers on main (table above); FusionArithmeticAndLifting §2.2 read at its open head for C01 (it states the free action of the central fermion on simple classes, source [EGNO] §9.15).
- Dependency check: `depcheck: 164 roadmaps, 885 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against a69dec289df2 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` at the pins gives 5 `sorry` warnings and nothing else; all automatic checks passed at this head. No change outside the pull request's own folders and record.
- Fingerprint record: Layer 9, 9.1 and the [EGNO] reference entry are recorded editorial and are, as in the previous review (9.1's statement untouched; 9.2 a new unit). No layer, heading or item lost against the merge base; `core = true` present.
- Filed text: none found.

Overlap check: read PresentationsOfMonoidalCategories, PivotalSpherical, BraidedFusionAndModularData; nothing shared: the transparent centre is BraidedFusionAndModularData §0.1's and is cited, the balanced structure is PivotalSpherical Layer 10's and is cited. Two other open pull requests of the same author change this roadmap and merge cleanly with this head.

Source independence: changed passages only; the folder has none, so no passage was compared anew; largest share GHS, as in the previous reviews; no layer added, removed or reordered.

Research link: 9.2 states the finiteness of tensor functors of Etingof–Nikshych–Ostrik (2005, Theorem 2.31) and uses the coefficient vanishing of Gainutdinov–Haferkamp–Schweigert (2023, Corollary 3.18); it is consumed by the compact reconstruction of Galindo–Rowell–Ruan (arXiv:2611.27972) as planned in AccessibleTensorTowersAndCompactReconstruction §5.3. Rests on the README's sources and that consumer's README.

Scope: mainstream mathematics — the changed target states Etingof–Nikshych–Ostrik, Ann. of Math. 162 (2005), Theorem 2.31, and uses Gainutdinov–Haferkamp–Schweigert, Adv. Math. 414 (2023), 108853 (venue from its DOI record); no cited author matches the pull request's author; the fermion statement is a repair the previous review asked for, derived in the text.

## Filed text

Filed text: none found.

## Not verifiable

- The chosen-twist free action of 9.2 has no source line of its own; it was checked by recomputing the derivation the text gives.
- BarrBeck §§1, 4: settled as uncertified, cited by locator only; untouched by this change.

## Source issues

- none

## For the human reviewers

- none
