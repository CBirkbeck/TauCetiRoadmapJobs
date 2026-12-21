# Review of K3BlochGroups (pull request #7211 at 9b45194)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `ef89d56`, made to read the pull request's title and description against this head. Accepted: the folder is unchanged, the previous review had no finding, and the title and the description's K3BlochGroups paragraph state the folder's change exactly (five README lines of Layer 2, the ownership list and the KTheoryFiniteLocalFields contract; no heading, layer or Lean declaration changes). No small correction; one format note carried from the previous review, not blocking. Nothing is left for a human to decide.

## N01 — Three passages cite Weibel by a line number of a text extraction

In §2.2 (item 2 and the paragraph on the positive-characteristic torsion comparison, lines 310 and 312) and once more at line 1936, a locator of the form "weibel line 28137" follows the printed one. A reader holding the K-book cannot resolve it; the theorem number and printed page beside each (Corollary VI.1.3.1, p.465; Theorem VI.1.6, p.467; Proposition VI.1.7.1, p.468) suffice, so the line references can go.

## Previous findings

The previous report, of `ef89d56`, had no finding (R) and no small correction. Its format note N01 stands unchanged and is written again above.

## Verified sound

The folder at `9b45194` is byte-identical to the folder at `ef89d56`. Against the merge base it differs in five lines of `TauCetiRoadmap/K3BlochGroups/README.md` (309, 331, 423, 2288, 2354): 6 layers at the merge base, the same 6 at the head; no heading or Lean declaration removed, added or restated.

The pull request's text against this head:

- Title, "add the norm residue isomorphism roadmaps and cite them from their consumers": this folder is one of the consumers; its change is the citation. True.
- The description lists K3BlochGroups under "The existing roadmaps change as follows", so a reader knows it revises a roadmap on main. Its paragraph makes four claims, each read at the head: §2.2 takes the weight-two, degree-zero comparison from KTheoryFiniteLocalFields §3.0b (line 309); the *Needs:* line, the Layer 2 Dependencies and the ownership list cite §3.0b (lines 331, 423, 2288); the *Needs:* line also cites GeneralAlgebraicKTheory §13.8c (line 331; the route's use is at line 310); the contract names §3.0b as the source, derived from NormResidueIsomorphism §7.3 and identified over perfect fields with §7.4 (line 2354). All four hold, and the five changed lines are all accounted for. No section is removed or renumbered, no declaration removed, and no supplier dropped, so nothing is left unstated.
- The description's closing paragraph says the record's K3BlochGroups entries are editorial (it lists K3BlochGroups among neither the strengthened entries nor those needing new digests); the fingerprint check reads all 8 Layer 2 units of this folder as editorial, as recorded.

| Statement | Instances tried | Computed left side | Computed right side | Result / change |
| --- | --- | --- | --- | --- |
| §2.2 item 1 (cited by the description): char F ≠ 2 gives H⁰(F,ℤ(2))/2 ↪ H⁰_ét(F,μ₂^⊗2) ≅ ℤ/2 via §3.0b at i=2, m=2 | F=𝔽₃ | H⁰(𝔽₃,ℤ(2)) is a quotient of K₄(𝔽₃)=0, so H(F)=0; H⁰(𝔽₃,ℤ/2(2))=ℤ/2 | H¹(𝔽₃,ℤ(2))[2]=K₃(𝔽₃)[2]=(ℤ/8)[2]=ℤ/2; sequence 0→0→ℤ/2→ℤ/2→0 exact | agrees; no change |
| Same, excluded case | F=𝔽₂(t), m=2 | 2 not invertible: §3.0b does not apply | characteristic-two branch uses §3.0 torsion-freeness | hypothesis char F ≠ 2 present and needed |
| Description: "identified over perfect fields with §7.4" | F=𝔽₃(t), imperfect | §3.0b: every field with m invertible, from §7.3 | §7.4's complex-level statement: perfect fields only | the description's scoping is the true one |

The rows of the previous reviews for untouched statements stand as in the previous review, of `ef89d56`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.2 | KTheoryFiniteLocalFields §3.0b | yes, at this head | yes: cl is a quasi-isomorphism onto τ≤i Rε_*μ_m^⊗i over every field with m invertible | the supplier's README changed since `ef89d56` only in an unrelated paragraph on the tame coordinate |
| §2.2 (prose) | NormResidueIsomorphism §§7.3, 7.4 | yes, headings at this head | yes, as in the previous review | |
| §2.2 | GeneralAlgebraicKTheory §13.8c | yes, on main | yes: finite-field groups and degree-four vanishing | |

- Source locators checked against the text: 0 new; no passage changed, and the sampled targets were verified by the earlier reviews.
- Cross-roadmap citations resolved again at this head: 3 (the rows above).
- Elaboration of `TauCetiRoadmap/K3BlochGroups/Suggested.lean` (untouched): nine `sorry` warnings, nothing else. Every automatic check passed.
- Dependency check: `depcheck: 67 roadmaps, 252 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Outside the folder: only the pull request's own 16 other roadmap folders and its fingerprint record.
- Fingerprint changes: 8 units of Layer 2 (the layer, §§2.1–2.5, items 2.2.1 and 2.2.2), recorded editorial and read so; the text changes only the supplier section cited and the *Needs:* and Dependencies lists, so editorial is right.
- Overlaps: no other open pull request changes this roadmap; no cited id dropped, defined only by an open revision, or added twice. `metadata.toml` has `core = true`, right for a `math.KT` roadmap in algebra.

Overlap check: read Polylogarithms, K2SymbolsBrauer, KTheoryFiniteLocalFields; the one shared object, the comparison ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i, is owned by KTheoryFiniteLocalFields §3.0b and cited here, K3BlochGroups owning only its weight-two, degree-zero consequence (§2.2).

Filed text: none found.

Source independence: changed passages only: 0 passages compared, the folder being unchanged; largest share weibel (as in the earlier reviews, 137 of about 370 mentions); contents not compared, no layer being added, removed or reordered.

Research link: The headline targets are Suslin's comparison of indecomposable K₃ with the Bloch group (Suslin 1991; Levine 1989) and the Bloch–Wigner sequences over rings (Mirzaii 2011; Hutchinson 2013); the changed step uses the Beilinson–Lichtenbaum comparison (Geisser–Levine 2001). Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets: Suslin, Proc. Steklov Inst. Math. 183 (1991); Levine, Ann. Sci. ÉNS (4) 22 (1989), 255–344, verified on its Numdam title page; Mirzaii, Math. Z. 268 (2011); and Weibel's K-book (AMS, 2013).

## Filed text

Filed text: none found.

## Not verifiable

- suslin-1984, suslin-1991 and bloch are waived and mirzaii-erratum is uncertified; no changed passage cites them.

## Source issues

- **Gap** in weibel at Proposition VI.4.3.2 (proof), printed p.481: the source says K₄ of an algebraically closed field of characteristic ≠ 2 is divisible by Theorem VI.1.6, which is stated in characteristic 0 only; it should be Theorem VI.1.6 in characteristic 0 and Corollary VI.1.3.1(i) in positive characteristic; affects the proof.

## For the human reviewers

- none
