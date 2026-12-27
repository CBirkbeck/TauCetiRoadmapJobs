# Review of SaturationAndQuantifierElimination (pull request #9181 at 2a39658)
**Verdict:** accepted

**Summary.** An incremental re-review of the 31 lines changed since `776b120`, together with the pull request's title and description. The change names ResolutionInPositiveCharacteristicPartII among the downstream consumers, writes two Tau Ceti declarations of the 1.3 Check under their full names, and replaces four names of the Mathlib series in 2.2 and its supplier contract by descriptions; no statement changes, and each changed sentence was checked against the pinned Tau Ceti, the consumer's README and the rest of this README. No finding: accepted, with one small correction (on text this pull request does not own) and one format note, neither blocking. The description agrees with the head. Nothing new is left for a human beyond the carried-over notes.

## C01 — Untouched text: README §0.1 does not name the Tau Ceti declarations that now realise its definition

A reader of 0.1 and of the Tau Ceti supplier contract would take saturation to be unbuilt. At the pin, `TauCeti/ModelTheory/Saturation/Basic.lean` declares `FirstOrder.Language.IsSaturated`, with `IsSaturated.mono`, `IsSaturated.of_equiv` and `IsSaturated.realize_set`, the last being 0.1's form over a set `A` with `#A < κ`. A separate pull request would add an `*In Tau Ceti:*` line with those names after 0.1's statement. This pull request need not touch it.

## N01 — Layer 3's Dependencies and the Mathlib contract do not name what 3.5 newly uses

The Dependencies paragraph of Layer 3 (lines 414–418) and the Mathlib supplier list (line 534) mention neither 0.1, 0.4 nor `Hyperreal`. A sentence at the end of each, such as "3.5 needs 0.1, 0.4 and 3.1, and Mathlib `Hyperreal`", would keep them complete; 3.5's own *Needs:* line already says it.

## Previous findings

- The previous review (at `776b120`) had no findings (no R-numbered point).
- C01 of that review — repaired: "**ResolutionInPositiveCharacteristicPartII.** Its §1.2 takes 0.4 and 3.1 for the `ℵ₁`-saturation of the additive group of `Hyperreal`, and clauses (i) and (iii) of 3.5 …" (lines 483–485), which is what that roadmap's §1.2 route uses.
- C02 of that review — not repaired: untouched text of `main`; written again as C01 above, for a separate pull request.
- N01 of that review — not repaired: Layer 3's Dependencies and the Mathlib list are as before; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.3 Check, `ℤ` and `ℤ ⊕ₗ ℤ` (names changed, claim not) | the two orders; elements `inl 0 < inr 0` | both discrete without endpoints, so elementarily equivalent; infinitely many points between `inl 0` and `inr 0`, none such in `ℤ`, so not isomorphic; countable, so not potentially isomorphic | true; a back-and-forth family would give one by 1.3 |
| 2.2 embedding test (now in prose) | linear orders, `φ(x) = ∃y, x < y`; `A = {0}`, `M = {0,1}`, `N = {0}` | `M ⊨ φ(0)`, `N ⊭ φ(0)`; quantifier-free formulas in one variable are constant on linear orders, `φ` is not | both sides false: agrees |
| 2.2 one-quantifier criterion (name kept) | README bullet against `Suggested.lean` line 151 | same name, same statement, declared | agree |
| Downstream consumer line | ResolutionInPositiveCharacteristicPartII §1.2 route and *Needs:* | (a) from §0.4 and §3.1; (b), (c) are clauses (i), (iii) of §3.5; *Needs:* §§0.4, 3.1, 3.5 | true |
| Supplier contract, "the first four criteria of 2.2 above" | the five bullets of 2.2 | bullets 1–4 are the four criteria formerly named; the second is the name quoted; bullet 5 is the extension pairs, listed after | consistent |

The rows for the untouched statements stand as in the previous review, of `776b120`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | Tau Ceti `TauCeti.elementarilyEquivalent_int_sumLex_int`, `TauCeti.not_potentialIso_int_sumLex_int` | yes, `TauCeti/ModelTheory/BackAndForth/DiscreteOrder.lean`, in `namespace TauCeti` | yes: `ℤ ≅[Language.order] (ℤ ⊕ₗ ℤ)` and `¬ PotentialIso ℤ (ℤ ⊕ₗ ℤ)` | no changed section cites another roadmap on a *Needs:* line |

- Source locators checked against the text: 0. The changed passages keep two Tent–Ziegler locators (Lem. 3.2.4, Thm. 3.2.5) unchanged; the seeded sample falls in them only at 2.2, whose locators could not be read (below).
- Library declarations opened at the pin: the two of `DiscreteOrder.lean` above; `FirstOrder.Language.IsSaturated` (`TauCeti/ModelTheory/Saturation/Basic.lean`).
- Cross-roadmap citations resolved: ResolutionInPositiveCharacteristicPartII §1.2 (statement, *Needs:*, route, Layer 1 Dependencies, scope, supplier contract) against §§0.4, 3.1, 3.5 here; PadicallyClosedFields' citation of §2.2 still resolves, the id and subject of 2.2 being unchanged.
- Dependency check: `depcheck: 158 roadmaps, 914 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives 23 `sorry` warnings and nothing else; the file is unchanged since `776b120`.
- Fingerprints: units 1.3 and 2.2 change and are recorded `editorial`; read at the base and at the head, 1.3 changes two names to their full forms and 2.2 replaces four names by descriptions of the same criteria, with no hypothesis or conclusion changed: the kind is right.
- Pull request text: title and description read against the head. The description states the new §3.5, the three appended theorems, the consumer entry, the full names in the 1.3 Check and the descriptions in 2.2 and the supplier contract; nothing else in the folder changes (100 insertions, 16 deletions, one heading added, none removed). No sentence contradicts the head.
- Filed text: none found.

Overlap check: read AxKochenErshov, PadicallyClosedFields, SequentCalculusAndCutElimination; nothing shared. The other open pull request that carries this folder merges cleanly with this one.

Source independence: changed passages only: 5 passages compared (the 1.3 Check, the 2.2 list, the consumer entry, two supplier-contract lines) with 1 source cited in them, Tent–Ziegler, whose text could not be read; the reworded bullets are a dozen words each and restate what the previous text said. Largest share Tent–Ziegler, 11 of 25 locators. No layer added, removed or reordered: arrangement not compared.

Research link: Layers 0–3 are the toolkit of the Ax–Kochen–Ershov principle and Macintyre's p-adic elimination (README summary); Layer 3 states Robinson–Zakon 1960, and 0.4 is Keisler 1964. The new 3.5 supplies the hyperreal-valued valuations of ResolutionInPositiveCharacteristicPartII §1.2. Rests on the README and that consumer's README.

Scope: mainstream mathematics — Robinson–Zakon, Trans. Amer. Math. Soc. 96 (1960), and Marker, GTM 217, Springer 2002 (venues verified on the AMS journal page and Springer's listing); Keisler, Indag. Math. 26 (1964), and Tent–Ziegler, Cambridge 2012, not verified; the new 3.5 is the countable case of 0.2's universality for 3.2's theory.

## Not verifiable

- The Tent–Ziegler locators of 2.2 (Lem. 3.2.4, Thm. 3.2.5) and the rest of the seeded sample (Tent–Ziegler, Marker, Chang–Keisler): earlier reviews found no legal copy, the change alters no locator, and none was looked for again.
- The external Lean development that ResolutionInPositiveCharacteristicPartII §1.2 names for the statements of 3.5: not opened.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- 3.5 has no source line; its statement is derived in its route from 0.1. ResolutionInPositiveCharacteristicPartII §1.2 attributes the same three statements to an external Lean development that I did not open; the Lean names in this folder are its own.
- Not tested: Tent–Ziegler has the largest share of the locators (11 of 25) and could not be read, nor could Marker. The change alters no locator of either.
- Licence: `IsQFEquivalent`, `HasQuantifierElimination` and the 2.2 criterion in `Suggested.lean` take names and statements from an open Mathlib pull-request series, not in the pinned Mathlib. Carried over from earlier reviews.
