# Review of ClassFieldTheory (pull request #1813 at ec5c0ab)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `ec5c0ab`; this round reads the pull request's title and description against the head. The folder is unchanged and stays accepted: §7.3 and its Lean statement agree with what the description says of them, the build and the dependency and section checks pass. There is one small correction (the description no longer says in which order this pull request and #6714 merge, and the two heads conflict in this README) and one format note carried from the previous review; neither blocks. Nothing is left for a human to decide beyond the final approval.

## C01 — The description does not say how this pull request and #6714 are ordered, although their heads conflict in this roadmap's README

#6714 (class field theory and function-field arithmetic: seven definition sections) also changes `TauCetiRoadmap/ClassFieldTheory/README.md`, and a trial merge of the two heads conflicts there in four places: twice in the text of §7.2 and once in its row of the supplier table, where #6714's branch has an older text of §7.2 than main, and at the insertion point of the new §7.3, which sits directly after the *Needs:* line of §7.2. This pull request merges into main cleanly; #6714 at its head does not. The description at this head mentions #6714 nowhere, so a maintainer who merges one cannot tell from it what happens to the other.

One sentence would do, for example: "#6714 also changes `ClassFieldTheory/README.md` (§§7.2 and 11.3 and five further sections); this pull request touches only the new §7.3, its two declarations in the supplier table and the downstream-consumers note, so whichever merges second is rebased, keeping §7.3 after §7.2."

## N01 — Two of the declarations named for §7.3 read as if they were in `TauCeti.ClassFieldTheory`, and one sits in a table row on another subject

Unchanged since the previous review. On the *Needs:* line of 7.3 the names after `TauCeti.ClassFieldTheory.artinMap` carry no namespace; `existsUnique_isUnramified_finrank_eq` is `TauCeti.existsUnique_isUnramified_finrank_eq`, the existence and uniqueness of the unramified extension of each degree, and in the supplier table it stands in the row "the absolute local Artin map". Its namespace, and a row of its own or the row on unramified extensions, would let a reader find it.

## Previous findings

- The previous report, of `ec5c0ab`, has no finding (no R item). Its format note N01 is not repaired (the folder did not change) and is written again above as N01.

## Verified sound

Scope: mainstream mathematics — §7.3 is the uniqueness clause of the local reciprocity law, stated in Milne, *Class Field Theory* v4.03, I Theorem 1.1 and Theorem 1.13 (author's notes, read), and in the roadmap's refereed sources (Neukirch, *Algebraic Number Theory*, Springer 1999; Serre, *Local Fields*, Springer 1979; venues from the manifest, texts not read). No source is the pull request author's.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| the description's sentence on §7.3 ("trivial on `L` only on `N_{L/K}Lˣ`") against §7.3 and `eq_artinMap_of_isArithFrobeniusLift_of_normGroup` | `r = artinMap K`; `L = K`; `L` unramified quadratic | README and Lean: `σ|L = 1 → x ∈ normGroup K L`. `L = K`: norm group `Kˣ`, both sides vacuous. Quadratic: `r(x)|L = Frob^{v(x)}`, trivial iff `v(x)` even; `N(Lˣ)` = elements of even valuation | description, README and Lean agree; the hypothesis holds for `artinMap` | none |
| the description's "holds in both characteristics" against the route of §7.3 | route read for the inputs it names | inputs: unramified extension of each degree, the norm condition at `π` for `M`, the pinned equivalence for `artinMap`; the existence theorem is not among them | agrees with the head | none |

The rows of the previous review for the statements of this folder stand as in the previous review, of `ec5c0ab`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 *Needs:* (unchanged) | §7.1 (own), Tau Ceti declarations | yes | yes, as in the previous review | no other roadmap cited |
| Downstream consumers (unchanged) | HigherLocalClassFieldTheoryFesenko §4.7, HigherLocalClassFieldTheoryKato §2.4 | yes: headings "4.7 Dimension one" and "2.4 Dimension one" at this head | yes; both cite ClassFieldTheory §7.3 | consumers, same pull request |

- Pull request text against the head: the folder's change is one heading added (§7.3), one Lean declaration added, none removed, no layer removed or retitled; the description says "one new section" of `ClassFieldTheory`, names the declaration and the downstream-consumers note, and lists `ClassFieldTheory §§5.1, 7.3` (Kato) and `§7.3` (Fesenko) as the consuming roadmaps cite them. The three higher roadmaps are absent from main, as "three new roadmaps" says. No sentence about this folder is contradicted; the one omission is C01.
- Trial merges: this head into main, clean; this head with the head of #6714, conflicts in `TauCetiRoadmap/ClassFieldTheory/README.md` only (four hunks, located as in C01); #6714's head into main conflicts in the same file on its own.
- Source locators checked against the text: 0 new (no changed passage); the Milne locators of 7.3 stand as checked before.
- Library declarations opened at the pin: 0 new; the four of the previous review stand.
- Overlap check: read FilteredLocalGaloisGroups, FunctionFieldArithmetic (main and #6714) as in the previous review; nothing shared. The conflict with #6714 has no stated order (C01).
- Automatic checks: every check of the worker passed at this head; run again: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`; `sections: 0 finding(s) against 76eb366d317c`. No unit of this folder changes fingerprint.
- Elaboration of `TauCetiRoadmap/ClassFieldTheory/Suggested.lean`: `sorry` warnings only (11).
- Filed text: none found.

Source independence: changed passages only: 0 passages compared (the folder did not change since `ec5c0ab`); arrangement not compared, no layer added, removed or reordered.

Research link: Layer 7's characterization of the local Artin map is what Fesenko's and Kato's higher local class field theories (Fesenko 2001; Kato 1979–1982, as the consuming roadmaps in this pull request cite them) reduce to in dimension one; rests on the README and on Milne CFT I §1.

## Filed text

Filed text: none found.

## Not verifiable

- Neukirch, Serre and Artin–Tate were not read (settled in the manifest as uncertified or waived); 7.3 does not cite them.

## Source issues

- none

## For the human reviewers

- none
