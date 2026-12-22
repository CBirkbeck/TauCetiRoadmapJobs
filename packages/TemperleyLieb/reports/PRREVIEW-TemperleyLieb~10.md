# Review of TemperleyLieb (pull request #8021 at 5e41117)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 5 changed lines since `d6212b7`. I checked §8.3's new double-braiding formula and symmetry criterion by computation, the EGNO locators of the rewrapped paragraph against the cached text, §8.5 (which uses §8.3's `β^i`), the fingerprint record, and the automatic checks. One finding (P2): §8.5's "neither braiding is symmetric" is false over the zero ring, which §8.5 admits, and the corrected §8.3 now gives that result itself. One added clause fixes it. There is one format note and no small correction, and nothing is left for a human to decide.

## R01 (P2) — Over the zero ring both braidings of §8.5 are symmetric, so "neither braiding is symmetric" needs `R` nontrivial

§8.5 (line 1554) ends its braiding statement with "so `Γ⁺` is braided; neither braiding is symmetric", for every commutative ring `R` in which `2` is invertible and that contains `i` with `i² = −1`. The zero ring meets both conditions: `2 = 0` is a unit there, and `i = 0` works. An implementer asked to prove non-symmetry at that generality cannot. The corrected §8.3 now contradicts §8.5 for this ring: over `R = 0` every `p_X ⊗ p_Y` in `Rep(SL₂)^z` is `0`, so by the new sentence `β^i` is symmetric. The pull request's description says §8.5 needs no change because it "uses the braiding on `TL(R, δ)` with its nonzero odd part". That makes the same tacit assumption.

The computation: the Kauffman braiding of `TL(R, 2)` at `A = i` is `σ = i·1 − i·e` on `of 1 ⊗ of 1`, so `σ² = −(1 − e)² = −(1 − 2e + δe) = −1` at `δ = 2`. On `Rep(SL₂)^z`, `p_V = 1`, and §8.3's new formula gives the double braiding `1 − 2 = −1` on `V ⊗ V`. Both equal `1` exactly when `2 = 0`. Since `2` is invertible, that happens only for `R = 0`, where every hom-module is zero and both braidings are symmetric. Elsewhere the README states nontriviality wherever a claim needs it (§§3.7, 4.1, and §8.6's "for `R` nontrivial, not full").

The smallest change: "neither braiding is symmetric when `R` is nontrivial (each squares to `−1` on `of 1 ⊗ of 1`, respectively on `V ⊗ V`)". The only consumer, QuantumGroupsAtRootsOfUnity §10.6, works over a field, so it is unaffected. The last Check of §8.3 (line 1519, "with square `−1 ≠ 1`") assumes `V ⊗ V ≠ 0` without saying so, and could take the same clause.

## N01 — The pronoun "These" (line 1498) now follows the new sentence on the double braiding

Its antecedent, the twisted category and its two braidings, is now one sentence further back. "These constructions are the graded forms …" would restore it.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §8.3 (new): double braiding `β^i_(Y,X) ∘ β^i_(X,Y) = 1 − 2 • (p_X ⊗ p_Y)` | general `X, Y`; `X = Y = V` odd; `X` even, `Y` odd | naturality of `β` and `β² = 1` give `(1 + (i−1)P)² = 1 + (i² − 1)P = 1 − 2P`; `V` odd: `i²β² = −1 = 1 − 2`; `X` even: `1 = 1 − 0` | sound | none |
| §8.3 (new): symmetric exactly when every `p_X ⊗ p_Y = 0` | both directions; `z = 1`; `Rep(SL₂)` over nontrivial `R`; `R = 0` | `1 − 2P = 1` ⇒ `P = ½·(2P) = 0`; converse immediate; `z = 1`: `P = 0`, symmetric; `SL₂`: `P = 1` on `V ⊗ V`, not symmetric; `R = 0`: `P = 0`, symmetric | sound (claims no "iff `z = 1`") | none |
| §8.3: `((−1)^(abc), i^(ab))` is an abelian 3-cocycle of `ℤ/2` (same sentence) | EGNO (8.11) at `(g1, g2, g3) = (1,1,1), (1,1,0), (1,0,1)`, `g1 = 0` | first hexagon: `1 = i·(−1)·i`; `i = i`; `i = i`; `1 = 1`; second by symmetry; `c(h,g)c(g,h) = (−1)^(gh)` matches `1 − 2P` | sound | none |
| §8.3 last Check: `β^i` on `V ⊗ V` is `iβ`, square `−1 ≠ 1` | `V` odd with `V ⊗ V ≠ 0`; `V ⊗ V = 0` | `(iβ)² = −1 = 1 − 2·1`; on a zero object `−1 = 1` | true when `V ⊗ V ≠ 0` | noted in R01 |
| §8.5: `Γ⁺` sends the Kauffman braiding at `A = i` to `β^i` | `of 1 ⊗ of 1 ↦ V ⊗ V` | `Γ⁺(e) = η ∘ (−ω) = 1 − P` (`P` the flip, §8.4 Check); `σ = i − i e ↦ iP = β^i_(V,V)` | sound | none |
| §8.5: neither braiding is symmetric | `R` nontrivial; `R = 0` (`2` a unit, `i = 0`) | `σ² = −1`, `β^i` double braiding `−1`; `−1 ≠ 1` iff `R ≠ 0`; at `R = 0` all homs vanish, both symmetric | false at `R = 0` | R01 |
| EGNO Example 2.3.8, p. 28; Exercise 8.4.3, (8.11), p. 204; §8.27.5, p. 266 | cached EGNO, running heads | p. 28: ω-twisted associator of `Vec_G^ω`; p. 204: (8.11) pentagon and two hexagons; p. 266: twist of `Rep(G)` by `H³(Z(G)^∨)` | verified | none |
| Fingerprint kind of §8.3 | merge-base text against head | old "and is not symmetric" (false at `z = 1`); new: double-braiding formula and criterion, a different requirement, not a rewording | `strengthened` correct | none |

Downstream use: §8.5's braided `Γ⁺` at `A = i`, consumed by QuantumGroupsAtRootsOfUnity §10.6; 5 clauses. `R` with `2` invertible and `i` → §8.5's hypotheses. `Rep(SL₂)^z` → §8.3's twist of `TauCeti.FGComoduleCat`, with §8.2's `z` and linear instances. `β^i` a braiding → §8.3. `Γ⁺` braided → §8.5 through §§3.5 and 8.4. Non-symmetry → §8.3's double braiding plus `R` nontrivial, a hypothesis §8.5 does not state (R01).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.3 | TemperleyLiebOperatorAlgebras §2.1 (prose: the sign isomorphism) | yes, on main ("2.1 The sign isomorphism and positivity at negative loop parameters") | yes: `s(e_i) = −e_i` over every commutative ring | untouched sentence, not on the *Needs:* line |
| §8.5 | own §§3.1a, 3.5, 3.6, 8.3, 8.4, 8.6 only | — | — | no other roadmap on its *Needs:* line |

Overlap check: I read QuantumGroupsAtRootsOfUnity (on main and at its open heads), TemperleyLiebOperatorAlgebras, SpidersAndWebs, and ConcreteFusionCategories §2.1. This roadmap's §8.3 owns the twist `C^z` with `β^s` and `β^i`, and QuantumGroupsAtRootsOfUnity §§10.2 and 10.6 consume it. ConcreteFusionCategories §2.1 owns abelian cocycles on skeletal pointed categories, a different object. SpidersAndWebs twists pivotal structures, not associators. Nothing else is shared.

- Filed text: none found.
- Previous review (of another pull request on this folder, accepted at `5d86946`): it left no open finding and no untouched-text remark. Its §8.2 text is on `main`.
- Source locators checked against the text: 3 (EGNO Example 2.3.8, Exercise 8.4.3 with (8.11), §8.27.5). The seeded sample (§§0.1–7.5) does not fall in the changed passage (§8.3) or the affected one (§8.5).
- Library declarations opened at the pin: Mathlib `MonoidalLinear` (`CategoryTheory/Monoidal/Linear.lean:36`), `BraidedCategory` and `SymmetricCategory` (`CategoryTheory/Monoidal/Braided/Basic.lean:48, 363`).
- Cross-roadmap citations resolved: TemperleyLiebOperatorAlgebras §2.1 on `main`. QuantumGroupsAtRootsOfUnity §10.6 (on `main`) cites §§8.3 and 8.5 over a field.
- Automatic checks: all passed. Dependency check: `depcheck: 84 roadmaps, 328 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against d6212b789d01`.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else. No declaration changed, and there is no `set_option`.
- Fingerprint record: the content check against the merge base gives "0 editorial, 1 strengthened, 0 unclassified; 0 problems with the record files". No file outside the folder changes besides that record, and there are no hidden or bidirectional characters in the diff.

Source independence: changed passages only. 1 passage (§8.3's new sentence) compared with 1 source (egno-tensor-categories, Example 2.3.8, Lemma 8.4.2 and Exercise 8.4.3, §8.27.5); no wording shared. Largest share: chen-tl-categories, 9 of 33 source mentions carrying a locator. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 6–7 state Goodman–Wenzl's tensor-ideal theorem (Comm. Math. Phys., 2003). Layer 8 supplies the `n = 2` case of the `SL_n` spider comparison of Cautis–Kamnitzer–Morrison (2014) and the sign-twisted `Rep(SL₂)` of EGNO §8.27.5 (2015, after Kazhdan–Wenzl), which QuantumGroupsAtRootsOfUnity §10.6 uses. This rests on the README's references and EGNO p. 266 as read.

Scope: mainstream mathematics — Temperley–Lieb categories (quantum algebra). Headline sources: Goodman–Wenzl, Comm. Math. Phys. 234 (2003); Ridout–Saint-Aubin, Adv. Theor. Math. Phys. 18 (2014); Cautis–Kamnitzer–Morrison, Math. Ann. 360 (2014), all via Crossref; EGNO, AMS Math. Surveys Monogr. 205 (2015), from the publisher's notice in the copy. The change is a correction and adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
