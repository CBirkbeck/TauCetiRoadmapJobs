# Review of Trusses (pull request #7636 at e9e7c3b)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. Normality in §3.1 and §3.2 now means that every labelled coarsening is an isomorphism, the order statement of §3.1 is made on isomorphism classes, and a new Check records the renamed singleton. There is one small correction (a missing word "labelled" in the gloss of normality) and no format note; nothing is left for a human to decide beyond the final approval.

## C01 — The gloss of normality in §3.1 says "its only coarsening" where only labelled coarsenings are meant.

In the normal-form item of §3.1 (`TauCetiRoadmap/Trusses/README.md`, lines 423–424) the sentence reads "every labelled coarsening of it is an isomorphism, so its only coarsening up to the unique isomorphism under its source is the identity". The section defines "coarsening" and "labelled coarsening" as two notions, and for the first the clause does not hold: `𝕋(3, 1)` over a point labelled `c → d ← c` by a non-identity `u` on both legs is normal (its retained set is all of `sing T`, one class of labelled coarsenings), yet it has two classes of coarsenings, since `∅` is closed and `q_∅` collapses it onto `𝕋(1, 1)`; only the labelling fails to descend. Writing "its only labelled coarsening up to the unique isomorphism under its source is the identity" makes the clause say what the first half of the sentence defines.

## Previous findings

- R01 — repaired: §3.1 now reads "every labelled coarsening of it is an isomorphism"; §3.2 "meaning every labelled coarsening of it is an isomorphism of labelled towers"; §2.3 "a labelled coarsening that is not an isomorphism". The repair's gloss needs one word (C01).

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 2.3 normality at one level (changed) | `𝕋(3,1)` labelled `c = c = c`; `c = c → d` with one non-identity leg; walking-isomorphism cospan | Non-isomorphism labelled coarsenings 1, 0, 0 (cardinalities 3→1 in the first); heights with both legs identities 1, 0, 0 | Agree in both directions | None |
| 3.1 order on isomorphism classes (changed) | `𝕋(5,1)` over a point; two renamed copies of `q_∅` | Four closed sets; `q_{s₀} ≤ q_∅` and `{s₀} ⊇ ∅`; `{s₀}`, `{s₁}` incomparable on both sides; the two copies are mutually `≤` and distinct | Anti-isomorphism holds on classes, not on the preorder | None |
| 3.1 normality (changed) | Regular singleton; identity-labelled `𝕋(3,1)` and its normal form `𝕋(1,1)` | Singleton: every coarsening target has one regular element, a bijection; `𝕋(3,1)`: `q_∅` is 3→1, not an isomorphism; `𝕋(1,1)`: `sing = ∅`, one class | Positive and negative example separate | None |
| 3.1 gloss "its only coarsening" (changed) | `𝕋(3,1)` labelled `c → d ← c`, non-identity legs | Labelled coarsening classes 1; coarsening classes 2 (`∅` and `{s}` both closed) | Holds for labelled coarsenings only | C01 |
| 3.1 Check *Renaming* (new) | `{0} → {1}`, label `c` | Surjective, order- and dimension-preserving, `L = q ⋙ L'` on the one object and its identity; codomain `{1} ≠ {0}`; `sing = ∅` so both retained sets are `∅` | True; it tells the new definition from the literal one | None |
| 3.2 normality of towers (changed) | 0-truss labelled `c`; 1-tower `𝕋(3,1)` with identity labels | Point: `q_0` is the identity, so every coarsening is one; 1-tower: top map 3→1 exists, not an isomorphism, as §3.1 over a point gives | Agrees with §3.1 at `n = 1` and the Check *Point* | None |
| `exists_terminal_labelledCoarsening` (cited by the changed text) | Singleton bundle, `N := {1}` and `N := {0}` | Both choices give exactly one `h : D →o N` for each `D`; the statement quantifies `N` existentially | Already allows isomorphic copies; consistent with the new wording | None |

The rows for the untouched statements stand as in the previous review, of `03955a3`.

- Sources: the diff changes no locator and adds no source; the four comparison locators standing in the changed sentences (Dorn–Douglas Definition 5.3 and Proposition 5.69, Heidemann–Reutter–Vicary Proposition 15, Dorn Theorem S.3.4.1) are untouched and stand as checked at `03955a3`.
- Cross-roadmap citations: the changed sections cite no other roadmap (`*Needs:*` of §§2.3, 3.1, 3.2 name own sections and Mathlib only), so no supplier-citation table is owed.
- Automatic checks: all of the worker's checks passed at this head, the targeted build and the supplier-gap check included; none set aside.
- Lean: `Suggested.lean` is unchanged since `03955a3`; elaborated again at this head, three `sorry` warnings and nothing else.
- Change: 22 lines, all in `README.md`; no section, target, source or layer added or removed; no file outside the folder; `metadata.toml` has `core = true`; no unit on the base changes fingerprint (the roadmap is new).
- Pull request's text: the description's sentence on normality ("every labelled coarsening is an isomorphism … allowing arbitrary isomorphic copies of total carriers") matches this head; title and summary of layers unchanged and correct.
- Filed text: none found.

Dependency-check and section-check output:
```text
depcheck: 154 roadmaps, 794 edges, 0 problem(s)
sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read FiniteStratifications, RegularCellComplexes, GeometricTopology; nothing shared (the change adds no object; ownership stands as in the previous review).

Source independence: changed passages only; 5 passages compared with 3 sources (DorDou21, HeiReuVic22, Dor18), none shared; largest share DorDou21, 34 of 41 locator groups as counted at `03955a3`; the diff adds, removes and reorders no layer, so the contents were not compared again: independent as found there.

Research link: the targets provide finite combinatorial diagrams and normal forms for associative higher categories, as described in Reutter–Vicary (2019), Definition 12, and Heidemann–Reutter–Vicary (2022), §§1–2 and Proposition 15. The README’s zigzag comparison and strict normalization distinguish their own variants from those sources.

Scope: in scope by a maintainers’ decision — the specific decision to admit this pull request covers its new comparison and strict-normalization variants. The field is order and category theory; the LICS 2019 and 2022 proceedings are verified through their conference listings. Dorn–Douglas is an AMS monograph according to Dorn’s author page; Dorn’s thesis and Wei’s repository are unrefereed. No cited author matches kim-em. The lowest rung uses Mathlib’s finite orders directly.

## Filed text

Filed text: none found.

## Not verifiable

- Wei26’s cached text is a repository landing page, not the Lean modules; module-level provenance and reuse were not verified. No target relies solely on a claimed theorem from that code.
- No cited source states the strict all-endpoint normalization variant or the truss–zigzag equivalence; the changed sentences cite the sources as comparisons only, and were checked by computation, not against a source.

## Source issues

- none

## For the human reviewers

- none
