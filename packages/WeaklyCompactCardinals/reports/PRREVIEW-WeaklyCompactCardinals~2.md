# Review of WeaklyCompactCardinals (pull request #8423 at a1753c3)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the three changed passages (Fodor's lemma restricted to uncountable regular `κ`, the reindexing in the route of §2.2, the coding of several second-order variables in §3.1) were recomputed and are correct. One small correction is carried over and does not block: the headline results still have no locator into a refereed text that was read. Monk's notes, which carry nearly every locator, could again not be opened, so those locators and the comparison of wording stay with the human reviewers.

## C01 — Twelve of the thirteen sections still rest on unrefereed lecture notes alone, and the two refereed references for the headlines are cited unread

The References still mark Erdős–Tarski 1961 and Hanf–Scott 1961 as "cited second-hand … not read" (README lines 596–600), and every locator of §§0.1, 1.1–1.6, 2.1–2.3 and 3.1–3.2 is into Monk's notes on the author's page. A reader who wants to check the Erdős–Tarski equivalence, reflection or the indescribability implication against refereed text has no locator to open. Adding, beside Monk's, a locator from a refereed textbook read at that place would settle it.

## Previous findings

- R01 — repaired: "When `κ` is regular and uncountable, Fodor's lemma (`exists_isStationary_preimage_singleton`) applies to it. At `κ = ℵ₀` it fails: the stationary subsets of `ω` are the cofinite ones".
- C01 — repaired: "put `g(λ_η) = F(η)` and `g(x) = 0` for `x ∉ S`. Then `g` is injective on `S` … and regressive on `S`, since `g(λ_η) = F(η) < λ_η`."
- C02 — not repaired: "the equivalence of §1.6; cited second-hand from Monk, not read" and "indescribability; cited second-hand, not read"; no refereed locator was added. Written again as C01 above.
- N01 — repaired: "code `X₀, …, X_{n−1}` as one `X` of Kuratowski pairs `⟨i, x⟩` … and add the conjunct "something exists, and every set is a member of some set"."
- N02 — repaired: "`Suggested.lean` restates that definition so that §2.3 can be stated"; the module docstring and the docstring of `IsMahlo` say the same.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| Conventions, Fodor's lemma | `κ = ℵ₀` (order `ℕ`); `κ` regular uncountable | `ℕ`: clubs = unbounded sets (`DirSupClosed` asks nonempty `d`), stationary = cofinite; `n ↦ n − 1`: fibre of `0` is `{0,1}`, others one point; `typeLT = κ.ord ≤ (cof).ord` | true as restricted; negative control correct |
| 2.2 route, reindexing | `g(λ_η) = F(η)`, `g = 0` off `S`; `S` inside uncountable cardinals | `g x < x` on `S` as Mathlib's `hf : ∀ x ∈ s, f x < x` asks; stationary fibre in uncountable regular `κ` is unbounded, ≥ 2 points; `g` injective on `S` | true; contradiction valid |
| 3.1 coding remark | `α = 0`, `α = β + 1`, `α` limit; `n = 1`; describability and indescribability each | `V_0` empty; in `V_{β+1}` a set of rank `β` is in no member; limit: `rank ⟨i,x⟩ = max(i, rank x) + 2 < α`; non-limit `α < κ` falsifies conjunct, so describing sentence still fails there | true for infinite `κ` in both directions |
| Conventions, Mahlo; `IsMahlo` | body against supplier's | README sentence and Lean body equal MeasurableCardinalsAndUltrapowers `IsMahlo` (inaccessible ∧ stationary regulars), token for token | agrees |

The rows for the untouched statements stand as in the previous review, of `3c8c8fb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (Mahlo), 2.3 | MeasurableCardinalsAndUltrapowers §1.3 | yes, on main | yes | §1.3 defines `Cardinal.IsMahlo` as inaccessible with a stationary set of regular cardinals; the restated body is identical |

- Source locators checked against the text: 0 in this round (the changed passages add no locator; Monk's notes unreachable again).
- Library declarations opened at the pin: `exists_isStationary_preimage_singleton`, `IsClub`, `IsStationary` (`Mathlib/SetTheory/Cardinal/Cofinality/Club.lean`), `DirSupClosed` (`Mathlib/Order/DirSupClosed.lean`), `IsRegularCardinalOrder` (`Mathlib/SetTheory/Cardinal/Cofinality/Enum.lean`), `ZFSet.vonNeumann`, `ZFSet.mem_vonNeumann` (`Mathlib/SetTheory/ZFC/VonNeumann.lean`), Tau Ceti `FirstOrder.Language.set.pairFormula`, `ZFSet.IsTransitive.realize_pairFormula` (`TauCeti/ModelTheory/SetTheory/Pair.lean`).
- Cross-roadmap citations resolved: 1 (above), on main.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 951 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: 14 `sorry` warnings, nothing else. No Lean statement changed (docstrings only), so the signatures and the one-tactic probe stand as before.
- No change outside the folder against the base; no fingerprint change; `metadata.toml` has `topic = "math.LO"` and `core = true`.
- Pull request text: read against this head; no sentence is contradicted (five Mathlib imports and one Tau Ceti import, 14 theorems, `IsMahlo` verbatim all hold).
- Overlap check: read MeasurableCardinalsAndUltrapowers, TransitiveModelsAndAbsoluteness, HanfNumbers; nothing shared (Mahlo cardinals are owned by MeasurableCardinalsAndUltrapowers §1.3 and cited); no open pull request changes this roadmap or drops an id it cites.
- Filed text: none found.

Source independence: changed passages only: 3 passages (Conventions on Fodor's lemma, the route of §2.2, the coding remark of §3.1) are the roadmap's own arguments with no source locator, and could not be put beside Monk, whose text could not be read; largest share Monk, 18 of 19 locators; contents not compared with Monk (no layer added, removed or reordered).

Research link: The headline targets are the Erdős–Tarski characterisation of weakly compact cardinals (1961) and the Hanf–Scott indescribability hierarchy (1961), and they connect to measurable and Ramsey cardinals through MeasurableCardinalsAndUltrapowers §§1.2–1.4. Rests on the README's references and scope section.

Scope: mainstream mathematics — Sierpiński, Ann. Scuola Norm. Sup. Pisa (2) 2 (1933), read on Numdam; weakly compact cardinals are textbook large-cardinal theory (Jech, Set Theory, Springer Monographs in Mathematics, 2003: venue seen on the publisher's listing, sections not opened); Erdős–Tarski 1961 and Hanf–Scott 1961 venues as the README gives them. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Monk's *Notes on Set Theory*: the author's host timed out again and no other legal copy is known, so the Monk locators (Theorems 21.5, 22.1–22.3, 24.5, 26.7, 26.11, 26.14, 26.15, Corollary 24.6, Lemmas 26.6, 26.9, 26.10, and the remarks around Theorems 26.14–26.15) remain unchecked against the text.
- The README's two statements about gaps in Monk's proofs (§2.3 and §3.2), for the same reason.
- The prior-formalization paragraph (atlas-lean and PaperLib declaration names and files): not opened in this round.
- Erdős–Tarski 1961 and Hanf–Scott 1961: not read; the README says the same.

## Source issues

- none

## For the human reviewers

- Not tested: Monk's notes carry 18 of the 19 locators in the layers and could not be read; wording, arrangement and every Monk locator are unchecked.
- Licence: the README names facebookresearch/atlas-lean (Apache 2.0 with a notice against training use) with same-named `IsWeaklyCompact`, `HasTreeProperty`, `IsMahlo`; its files could not be opened to compare statements.
- Licence: Monk's notes are unpublished lecture notes on the author's page, with no stated licence seen.
