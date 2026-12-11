# Review of EllipticCurveModularityPartII (pull request #5277 at 069e2a6)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `7dd32de`, and of the pull request's title and description against this head. The one changed sentence, in §6.0e, now puts the class at `m = 1` and the canonical zeta map in the same cohomology group by naming the twist by one, as KatoEulerSystems §5.3 and this README's own contract do. The mutual supplier citation with KatoEulerSystems is settled at this head: KatoEulerSystems no longer lists this roadmap among its suppliers. The title and description agree with the head. One small correction (an inherited supplier gap in untouched text) and one format note, neither blocking; nothing for the human reviewers.

## C01 — Untouched text: the contract at line 1140 of the README still declares `gap:mixed-modular-jacobians` on ModularCurvesPartII, used by §§6.0c and 6.4

Inherited from `main` and not touched by this change; it does not block. The repair, for a separate change: state the Jacobians over ℚ of the mixed Borel and Cartan-normalizer curves, with their pull-push `T_n` for n prime to p, as a new section at the end of ModularCurvesPartII Layer 13, whose §§13.1–13.3 already give the Jacobians and Hecke maps, and cite it in place of the token.

## N01 — Part (1) of Kato's Theorem 12.5 is on p. 221 alone

Lines 661 and 1070 cite "Theorem 12.5(1), pp. 221–222". Part (1) ends on p. 221 (Kato2004 lines 4052–4071, running head 221 at line 4038); "p. 221" would match KatoEulerSystems §§5.1 and 5.3.

## Deferred findings

- D01 — resolved: at this head KatoEulerSystems has no supplier contract with this roadmap and names §6.0e under its downstream consumers; the dependency check reports 0 problems.

## Previous findings

The previous report had no finding of its own; its remarks:

- R01 (carried from the review before it) — repaired: this was D01, resolved as above; KatoEulerSystems' supplier contracts run from Mathlib to HeightsRationalPointsAndObstructions with no subsection for this roadmap.
- C01 — repaired: "the specialization at n=0 of the twist by one of the canonical zeta map at γ" (line 661).
- C02 — not repaired: untouched text; C01 above.
- N01 — not repaired: "Theorem 12.5(1), pp. 221–222" at lines 661 and 1070; N01 above.

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §6.0e, class at `m = 1` against the canonical zeta map (line 661, changed) | k = 2, r = 1, n = 0 | README: class in `H¹(ℚ,W_f(1))`. KatoEulerSystems §5.1: `z^Ka` into `H¹_Iw(V_E(f))`; §5.3 twists by k−r = 1 first, then specializes: `H¹(ℚ,V(1))` | groups now agree |
| The same sentence against the contract (line 1070) | k = 2, r = 1, χ = 1 | contract: "After the twist by one, specialization at ℚ"; power of 2πi: k−r−1 = 0; sign (−1)⁰χ(−1) = +; value `L_({p})(f,1)γ⁺` on both | match |
| Total twist convention (KatoEulerSystems Conventions) | weight 2, r = 1; weight 4, r = 1 | 2 − r + (k−2) = 1; 3 | "twist by one" is the weight-two value |

The rows for the untouched statements stand as in the previous review, of `7dd32de`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.0e, line 661 | KatoEulerSystems §2.0 | yes | yes: pushforward and newform projection of the labelled classes | |
| §6.0e, line 661 | KatoEulerSystems §5.1 | yes | yes: generator values are the labelled newform classes at conductors `p^n`, factors divided out | |
| §6.0e, line 661 | KatoEulerSystems §5.3 at n = 0, r = 1, χ = 1 | yes | yes: twist by k−r, then specialization, localization, dual exponential; plus period `L_({p})(f*,1)γ⁺` | |

- Sources: no locator changed; no seeded target lies in the changed sentence. Kato Theorem 12.5(1) stands as read before (N01).
- Cross-roadmap citations resolved at this head: 3 sections of KatoEulerSystems (§§2.0, 5.1, 5.3), each opened; KatoEulerSystems' five mentions of this roadmap read (§7.9 twice, downstream consumers, Scope twice), none a supplier citation.
- Dependency check: `depcheck: 28 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the note on a bare `import Mathlib` is form only; the one inherited gap is C01.
- Elaboration of `Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else; the file did not change since `7dd32de`.
- Outside the folder: only the pull request's own 18 other roadmap folders (22 files in all: 19 READMEs and 3 Lean files).
- Title and description against the head: 24 units in 11 suppliers (table rows sum to 24); 21 closures = 16 + 2 + 1 + 2; 14 rows of declarations kept; 19 READMEs and three Lean files; the two closures of this roadmap, the one docstring sentence in its `Suggested.lean` (the only change there), the supplier added (KatoEulerSystems §§2.0, 4.1, 5.1, 5.3), KatoEulerSystems listing this roadmap as a consumer, and the order against the two other open pull requests that change this README all agree with the head. No sentence contradicted; no change of this folder left unstated (no section, layer or declaration removed or renumbered; one contract heading renamed to name both suppliers).

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity (the third list is empty), and for the changed sentence KatoEulerSystems; the canonical zeta map and its interpolation: owner KatoEulerSystems §§5.1, 5.3, cited here; rank zero of `A_f(ℚ)`: owner this roadmap §6.0e, to which KatoEulerSystems defers; nothing else shared. The two other open pull requests that change this README conflict textually; the description fixes the order (this one first).

Source independence: changed passages only, 1 passage (line 661) compared with 1 source (Kato2004), none shared; largest share Kato2004, about 20 of some 85 locators by a pattern count; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2(2)), used in Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek effective bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- None in the changed passage; Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
