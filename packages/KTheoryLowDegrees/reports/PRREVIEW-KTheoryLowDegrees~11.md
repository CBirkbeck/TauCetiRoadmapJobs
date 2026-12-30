# Review of KTheoryLowDegrees (pull request #10438 at a5ffb1b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `9f7510f`. The one changed line re-points the link that opens "Supplied algebraic constructions and categorical comparisons" from the anchor `#conventions-dependencies-and-ownership`, which no heading of AlgebraicKTheory carries, to `#conventions`, which is the anchor of its `## Conventions` heading on `main` and at both open heads that change that roadmap; the visible text, the table under it and every statement are unchanged. There is no finding: accepted, with one small correction on untouched text (an out-of-date sentence of the `Suggested.lean` docstring), not blocking, and nothing for a human to decide.

## C01 — Untouched text: the module docstring of `Suggested.lean` counts Mennicke symbols among the objects absent from the pins, and the pinned Tau Ceti has them

A reader who trusts the docstring will not look for the library's Mennicke-symbol API, and cannot tell why no Layer 10 statement is given. The docstring of `TauCetiRoadmap/KTheoryLowDegrees/Suggested.lean` (lines 25–28) lists "relative K₁ and Mennicke symbols (Layers 1, 7 and 9–10)" among the "objects absent from these pins". The pinned Tau Ceti has, in `TauCeti/RingTheory/MennickeSymbol/Basic.lean`, the admissible pairs `MennickePair`, the predicate `IsMennickeSymbol` and the universal group `MennickeGroup`.

This pull request did not write that sentence and is not asked to change it. A separate pull request would take Mennicke symbols out of the list and say what the Layer 10 headlines still lack at the pin, or state them.

## Previous findings

The previous AI review on file for this folder read another pull request (a correction of §10.2) and had no finding, so there is none to check for repair here. Its small correction on the docstring sentence still holds at this head and is C01 above; its format note (naming the Tau Ceti declarations in §10.2) concerns text this change does not touch and is not repeated.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| The changed link resolves | AlgebraicKTheory README on `main`, at the merge base, at this head | heading `## Conventions` (line 17) gives anchor `conventions`; no heading or `<a id>` gives `conventions-dependencies-and-ownership` (0 hits tree-wide after the change) | new link resolves, old one did not | none |
| The link survives the open revisions of AlgebraicKTheory | the two open pull requests that change that folder | both heads keep `## Conventions` (line 18) and Layers 0–6 titled (A0)–(A6) | stable | none |
| Link text "conventions and A0–A6" against the target | AlgebraicKTheory layer headings | Layers 0–6 carry (A0)…(A6); the table's seven rows cite A0, A1, A2, A3, A4, A5, A6 once each | text matches | none |
| Cited convention: scalar extension `P⊗ᵣS`, relation `pr⊗s=p⊗f(r)s` (AlgebraicKTheory Conventions, used by the paragraph after the table) | `f=id_R`; `R=S=𝔽₄` | `P⊗ᵣR≅P`; balanced `𝔽₄⊗_𝔽₄𝔽₄` has 4 elements, unbalanced `𝔽₄⊗_ℤ𝔽₄=𝔽₄⊗_𝔽₂𝔽₄` has 2⁴=16 | the cited section states the balanced form the roadmap uses | none |
| Cited convention: right modules as left `Rᵐᵒᵖ`-modules, table row A0 "left modules use the opposite ring" | commutative `R`; `R=M₂(k)` | commutative: `Rᵐᵒᵖ=R`, no change; `M₂(k)`: transpose is the isomorphism `R≅Rᵐᵒᵖ`, matching "row idempotents use transpose" | consistent with the target section | none |
| Cited convention: additive K₁ there, "multiplicative notation for its additive K₁" here (row A2) | `[uv]` | target: `[uv]=[u]+[v]` on `Additive (TauCeti.AlgebraicK1 R)`; here `[uv]=[u][v]` on `TauCeti.AlgebraicK1 R` | same group, transport stated | none |
| C01: docstring "Mennicke symbols absent" | pinned `TauCeti/RingTheory/MennickeSymbol/Basic.lean` | `MennickePair`, `IsMennickeSymbol`, `MennickeGroup` declared there | out of date | C01 |

The changed line stands in the supplier contracts, not on a `*Needs:*` line, and no changed section has a `*Needs:*` clause citing another roadmap, so there is no row for the citation table.

- Passages read: the changed line (README line 1852), the table under it and the paragraph on scalar extension after it; AlgebraicKTheory's `## Conventions` (three paragraphs) on `main`. README at `9f7510f` against the head: no layer, heading, item or Lean declaration removed, retitled or added; nothing outside the folder changes; `metadata.toml` has `core = true` (`math.KT`).
- Source locators: the change adds or alters none. The fifteen sampled targets lie outside the changed and affected text; the README flags no locator as unverified.
- Library declarations opened at the pinned Tau Ceti, 3 (for C01): `MennickePair`, `IsMennickeSymbol`, `MennickeGroup` in `TauCeti/RingTheory/MennickeSymbol/Basic.lean`.
- Cross-roadmap: the README has one relative link out of the folder, the changed one; it resolves on `main` and at the heads of the two open pull requests that change AlgebraicKTheory.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 165 roadmaps, 1148 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9f7510f0781b (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean`: exit 0, 13 warnings, all `sorry`. No fingerprint changes.
- Headline theorems and downstream use: the change touches no headline, no statement and no Lean declaration; `Suggested.lean` is unchanged.
- Pull request text: title and description agree with the head (the link now points at the Conventions heading; the table names A0 to A6). It revises a roadmap on main by one line and says so.
- Filed text: none found.

Overlap check: read SchemeKTheoryOperations, GeneralAlgebraicKTheory, AlgebraicKTheory (closest by vocabulary, on main and open); the change moves no ownership: AlgebraicKTheory owns A0–A6 and GeneralAlgebraicKTheory §§3.14, 4.16, 8.4, 8.12 as before; nothing shared. One other open pull request changes this folder; its head leaves this line as it is on main (the old anchor), and the two heads merge cleanly. No dropped id, no second copy.

Source independence: changed passages only; 1 passage (the changed link line) compared with 0 sources, since it cites none and is a link to another roadmap; nothing shared. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap builds classical K₀, K₁ and K₂ of rings and schemes with the congruence subgroup problem of Bass–Milnor–Serre (1967) and the determinant and localization theory of Weibel's K-book (2013); rests on the README's Summary and references.

Scope: mainstream mathematics — the change adds no section, target or source; it repairs a link. The roadmap's headline sources named in its references are Weibel, The K-book (AMS, 2013) and Bass–Milnor–Serre, Publ. Math. IHÉS 33 (1967); venues not re-verified in this round. No cited author matches the pull request's author.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
