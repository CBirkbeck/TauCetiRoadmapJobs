# Review of AnticyclotomicLocalUnits (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review of the 29 lines changed since `3c1951c`, together with the pull request's title and description read against this head. Accepted with no finding: §4.1 now gives the auxiliary-field statement in prose and names the pinned Tau Ceti theorem that proves it, `Suggested.lean` no longer restates it, and the description says so and counts the changed Lean files correctly. There are no small corrections and three format notes, none blocking. Nothing is left for a human to decide.

## N01 — README, throughout: locators into a text extraction

Forty-nine lines carry a locator of the form “BKO21 line 339” beside the theorem and printed-page locators (the source line of §4.1, line 536, is one); a reader holding the published article cannot resolve them. Untouched text; §4.6 has none.

## N02 — The id SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests

This pull request and #4856 each add a section under that id to the same supplier: the second to merge renumbers its addition and its citations. This folder cites neither.

## N03 — A docstring line of `Suggested.lean` begins with the word “theorem”

In the module docstring, line 12 reads “theorem of §4.1, for every odd prime, …”. A line-based reader of the file takes it for a declaration named `of` (the file declares nothing). Reflowing the sentence so that “theorem” does not open a line (“… field existence theorem / of §4.1 …”) avoids it.

## Previous findings

The previous review, of `3c1951c`, had no finding (R); its other remarks are accounted for here.

- C01 (the one statement of `Suggested.lean` is a pinned Tau Ceti theorem) — repaired: `Suggested.lean` declares nothing and its docstring says why; §4.1 keeps the statement in prose and ends “*In Tau Ceti:* `TauCeti.NumberField.exists_auxiliaryQuadraticField` (the existence of K, for every prime p≠2).”
- C02 (description counted eight changed Lean files, head had seven) — repaired: the description lists eight files, without ModpRepresentationsOfGL2OverLocalFields and with this folder's; the head changes exactly those eight against the merge base.
- N01 (extraction-line locators) — not repaired, untouched text; kept as N01.
- N02 (two adders of §SR.5.4) — still so at this head; kept as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.1 auxiliary field, prose statement against `TauCeti.NumberField.exists_auxiliaryQuadraticField` | p=3 with D=−7; p=7 with D=−15; p=5 with D=−15; p=2 | −7≡1 mod 8, (−7/3)=(2/3)=−1, h=1. −15≡1 mod 8, (−15/7)=(−1/7)=−1, h=2, 7∤2. 5 ramifies in ℚ(√−15). p=2: split and inert incompatible | true; clause by clause equal to the library statement (degree 2, totally complex, (2)=PQ with P≠Q prime, (p) prime, p∤h; `p ≠ 2`) | none |
| §4.1 route, class-number bound at the threshold | p=53, \|d\|<424 | √424·(2+log 424)/π = 20.591·8.050/3.1416 ≈ 52.76 < 53; the supplier's sharper (1+log) form gives ≈46.2 | route's h(d)<p holds from p=53; 3≤p≤47 by the listed discriminants | none |
| “*In Tau Ceti:*” line of §4.1 | scope of the parenthesis | library theorem has only the field existence; the CM character, period and auxiliary prime are not in it, and the line claims only “the existence of K” | accurate | none |

The rows of the previous reports for untouched statements stand as in the previous review, of `3c1951c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | ImaginaryQuadraticClassNumber §1.3 | yes (“1.3 Primitive forms and ideal classes”) | yes: reduced primitive forms count ideal classes | on main; not changed by this pull request |
| §4.1 | ImaginaryQuadraticClassNumber §§2.1–2.3 | yes (quadratic character; analytic specialization; real-character estimates) | yes: §2.3 states h(D) ≤ √\|D\|(1+log\|D\|)/π for negative fundamental D≠−3,−4, which implies the route's bound | on main |
| §4.1 | NonordinaryCMSpecialValues §§0.4–0.6, 1.1, 2.4 (NCM.0) | yes; the former-numbering table maps NCM.0 to exactly these | yes: integral CM period, auxiliary split prime (p≥5 inert, l≥5 split, p∤(l−1)), auxiliary characters, root number | on main |
| §4.1 | NonordinaryCMSpecialValues §§3.1–3.6 (NCM.2) | yes; table maps NCM.2 to §§3.1–3.6 | yes: torsion towers, Frobenius −p, semilocal factors | on main |

- Folder against `3c1951c`: `README.md` 4 lines (one sentence of §4.1 reworded, one *In Tau Ceti:* line added), `Suggested.lean` 25 lines (the one theorem and its layer comment removed, docstring reworded). Against the merge base `72435ad`: one heading added (§4.6), no layer or item removed or retitled; §4.1 keeps its full statement. No `gap:` token or “must provide” contract.
- Source locators checked: 1 in the changed passage (BKO21 Lemma 3.1 with §3.0.1 and the standing p≥5; BKO21 lines 334–348): the lemma states 2 split, p inert, p∤h_K, and its proof is the route §4.1 gives. The other seeded targets fall in no changed passage.
- Library declarations opened: 1, `TauCeti.NumberField.exists_auxiliaryQuadraticField` in `TauCeti/NumberTheory/NumberField/Quadratic/AuxiliaryField.lean` at the pin `f98bd9c`, a public theorem with binders `(p : ℕ) (hp : p.Prime) (hp2 : p ≠ 2)`.
- README and Lean agree: the README has no backticked name of its own that `Suggested.lean` would have to declare; the only occurrence of the theorem's name is the library name on the *In Tau Ceti:* line. Line 1092 (“Section 4.1 owns the auxiliary field”) still holds.
- Pull request text against the head: the title's 45 agrees with the description; “README files (24) and eight Lean files” holds (24 READMEs and 8 `Suggested.lean` files differ from the merge base, the eight the description names); the sentence on `AnticyclotomicLocalUnits/Suggested.lean` (no longer states `exists_auxiliaryQuadraticField`; README §4.1 keeps the statement and names the theorem; the file states no headline, its docstring saying why) is what the head shows; §4.6 is in the table of new units. Nothing changes outside the 24 named folders. The quoted description is cut inside its last section; what follows the cut was not read.
- Dependency check, run as prescribed: `depcheck: 24 roadmaps, 112 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all of this folder's pass (a note on the bare `import Mathlib`, not a remark). `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, no warning (the file declares nothing, so there is no signature to compare and no one-tactic probe to run).
- Headlines: none is statable at the pins except the field existence, which the library proves and the docstring names; the thirteen others are listed in the docstring with the missing carriers, unchanged.

Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII (scopes as read in the earlier reviews; the changed passages move no ownership); the Lubin–Tate dual-exponential law for local units at an inert prime is owned here and consumed by InertAnticyclotomicCMMainConjecture §2.2; the neighbouring-lattice theorem is owned by LubinTateFormalModulesAndQuasiCanonicalLifts §7.6; nothing else shared. No cited id is dropped by an open pull request; #5417, the one other open pull request that changes this folder, merges cleanly with this one.

Source independence: changed passages only; 2 passages compared with 1 source (the reworded sentence of §4.1 and the docstring paragraph, against BKO21 Lemma 3.1), none shared beyond the list of the three conditions, which the mathematics forces; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); §4.6 is Wiles's explicit reciprocity law (1978) in Kato's form (1993), which they use for their (3.6). Rests on the README's Summary and BKO21 §3.0.2.

## Not verifiable

- Kato93, Chapter II, Theorem 2.1.7: settled as uncertified; untouched by this change.
- The part of the description after the cut of the quoted text: outside this check.

Automatic checks set aside as false positives: the reader of Lean declarations reports a declaration named `of` added to `Suggested.lean`; it is the docstring line that begins “theorem of §4.1” (N03), and the file declares nothing.

## Source issues

- none

## For the human reviewers

- none
