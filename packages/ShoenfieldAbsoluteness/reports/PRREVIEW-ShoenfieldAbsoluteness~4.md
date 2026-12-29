# Review of ShoenfieldAbsoluteness (pull request #10161 at 47b5ba0)
**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and the 18 changed lines (the Mostowski reference, the Kanamori entry and its use in §2.4, one word in §3.1) repair its small correction and its second format note without touching a statement. There are one small correction (the description still names Mostowski 1955) and one format note, none blocking. One point is left for the human reviewers: no cited text could be read, so wording and arrangement were not compared with a source.

## C01 — The pull request's description still cites "Mostowski 1955"

The Layer 2 bullet of the description reads "Mostowski's absoluteness theorem (Jech Theorem 25.4; Mostowski 1955)", while §2.1 (line 376) and the reference list (line 739) now cite Mostowski's 1959 note, "A class of models for second order arithmetic", and the 1955 paper is no longer in the README. Write "Mostowski 1959" in the description.

## N01 — Form of `Suggested.lean` (carried)

The header still imports all of Mathlib and the `Suggested` modules of TransitiveModelsAndAbsoluteness and SecondOrderArithmetic; the file is meant to import only the Mathlib modules it needs and Tau Ceti modules.

## Previous findings

- C01 — repaired: "A. Kanamori, *The Higher Infinite*, 2nd ed., Springer (2009): §13, "`Π¹₁` Sets and `Σ¹₂` Sets" (in Chapter 3, "Forcing and Sets of Reals": Kleene trees and Shoenfield's absoluteness theorem …)".
- N01 — not repaired: the imports are unchanged (N01 above).
- N02 — repaired: "in particular, for every `p : P.Cond` when `o` is a greatest element of `P.Cond`".

The three questions of the previous review are answered by the change: §2.4 no longer cites Kanamori for Lévy's theorem ("Prove (Lévy 1965, Theorem 36; compare Kunen 1980, Chapter IV, §7; …"), §13 carries the other title, and §2.1 cites Mostowski 1959 in place of 1955.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.1 `mostowski_sigma11_absoluteness` (its source line changed) | `C = univ`; `φ = .exReal (.arith θ)`, `θ` true of some `x`; `a i ∉ C` | `C = univ`: `MemReal` always holds, both sides the same formula. Witness `x`: left needs `x ∈ C`, supplied by the Kleene-tree branch in `C`. `a i ∉ C` excluded by `ha` | true as stated; README bullet = Lean | none |
| 3.1 item 2, "in particular" | `o` greatest; two incomparable `o`, `p` | `o` greatest: every `p ≤ o`, so the clause is the instance of the `p ≤ o` statement; incomparable `p`: not covered by either clause, as the third Check requires | wording now exact | none |
| 2.4 `levy_sigma1_absoluteness` (its source line changed) | `κ = ℵ₁`; `κ = ℵ_ω` singular | statement unchanged; only Kanamori left the locator list; Lévy 1965, Theorem 36 still carries it | no statement changed | none |

The rows of the untouched statements stand as in the previous review, of `9b2c6b9`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | TransitiveModelsAndAbsoluteness §§0.2, 0.3–0.4, 1.1–1.2, 4.1–4.2 | yes | yes | headings 0.3, 0.4, 1.1, 1.2, 4.1, 4.2 on main; `hereditarilyLT`, `Σ_n`-elementary maps, collapse |
| 3.1 | Forcing §§4.5–4.7, 5.1–5.6 | yes | yes | headings 4.5–4.7 and 5.1–5.6 on main; definability, truth lemma, generic filters over a countable ground, ZFC in the extension |

§2.1, also changed, cites no other roadmap on its *Needs:* line.

- Source locators checked against the text: 0 (no cited text readable legally). Bibliographic entries checked: Mostowski 1959, title, journal, volume 7 and pages 401–404 against the Journal of Symbolic Logic's review record, and the introduction of `β`-models in 1959 against the public article on `β`-models; Kanamori's chapter 3, "Forcing and Sets of Reals", against the public article on the book.
- Library declarations opened at the pin: none new; the diff changes no Lean line. `ProjectiveFormula.RealizeC`, `RealizeV` and the two Mostowski statements read in `TauCetiRoadmap/ShoenfieldAbsoluteness/Suggested.lean`.
- Cross-roadmap citations resolved: 2 rows above, against the roadmaps on main.
- Elaboration: `Suggested.lean` elaborates with 17 `sorry` warnings and nothing else; the file is unchanged since `9b2c6b9`, so the one-tactic probe of the earlier reviews stands.
- Automatic checks: dependency check `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; section check `sections: 0 finding(s)`; no supplier gap; no fingerprint change; no change outside the folder; `metadata.toml` has `math.LO` and `core = true`. The one form check that failed (imports) is N01.
- Pull request text: one sentence out of date (C01); the rest agrees with the head.
- Overlap check: read TransitiveModelsAndAbsoluteness, Forcing, MeasurableCardinalsAndUltrapowers, ConstructibleUniverse, AdmissibleSets, FineStructureOfL (as in the previous review; the diff adds no object); nothing shared beyond what is cited.
- Filed text: none found.

Source independence: changed passages only; 0 passages compared with 0 sources (no cited text could be read; the changed passages are two bibliographic entries, two locator lists and one connective); largest share Jech 2003, 13 of 29 locators; contents not compared: the diff adds, removes and reorders no layer.

Research link: Mostowski (1959), Shoenfield (1961) and Lévy (1965) absoluteness are the standard tools by which `Σ¹₂` statements are shown invariant under forcing and between inner models, as presented in Jech 2003, Chapter 25 and Kanamori 2009; this rests on the README's reference list, not on a text read.

Scope: mainstream mathematics — Shoenfield, Mostowski and Lévy absoluteness: Jech, *Set Theory* (Springer, 2003); Kanamori, *The Higher Infinite* (Springer, 2009); Lévy, Mem. Amer. Math. Soc. 57 (1965); Mostowski, Bull. Acad. Polon. Sci. 7 (1959), verified on the Journal of Symbolic Logic's review record. Texts not read. No source is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- Mostowski 1959: the note's text was not found in a legal place; that it states the `Σ¹₁`/`Π¹₁` absoluteness theorem, as the reference entry's gloss says, was not checked.
- Kanamori 2009, §13: its title and contents; the publisher's page asked for a login.
- Jech 2003 (Theorem 25.4, Lemma 25.25), Kunen 1980 (Chapter IV, §7), Lévy 1965 (Theorem 36), named on the changed locator lines: paywalled or no legal copy found.

## Source issues

- none

## For the human reviewers

- Not tested: Jech 2003 carries the largest share of the locators (13 of 29) and neither its text nor its contents page could be read, so the wording and the arrangement of the README were not compared with any source.
