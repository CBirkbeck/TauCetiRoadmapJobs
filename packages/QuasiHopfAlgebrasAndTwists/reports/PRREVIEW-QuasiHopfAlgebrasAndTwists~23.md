# Review of QuasiHopfAlgebrasAndTwists (pull request #5469 at 6c4a992)
**Verdict:** accepted

**Summary.** An incremental re-review of 7 changed lines since `d99c949`, all in one sentence of §4.4. The change applies the previous report's one small correction: at α=1 the sentence now says that the bound of §4.4 bounds the groups of the ordinary double and implies the bound `R^(2^(R−1))` of HopfBraidingAndDoubles §3.7, which was read at this head and states that bound; the implication was recomputed. Accepted with no finding, no small correction and no format note; two questions are left to the human reviewers.

## Previous findings

- C01 — repaired: "At α=1 this bounds the groups of the ordinary double D(kG) of HopfBraidingAndDoubles §§3.1–3.2 and implies the bound `R^(2^(R−1))` of HopfBraidingAndDoubles §3.7." (`README.md` lines 548–550). The previous report had no finding.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.4, changed sentence: at α=1, `Q^(2^(Q−1))` implies `R^(2^(R−1))`, `Q=⌊(R+1)/2⌋` | R=1,2,3,8 | Q=1,1,2,4; bounds 1≤1, 1≤4, 4≤81, 4^8=65536≤8^128. 1≤Q≤R and `x^(2^(x−1))` increasing for x≥1 | holds |
| 4.4: at α=1, r_α is the r(G) of HopfBraidingAndDoubles §3.7 | trivial group; ℤ/2; S₃ | b_a=1 for all a, so r_1=Σ_[a]k(C_G(a)): 1; 4; 3+3+2=8. §3.7 defines r(G)=Σ_[a]\|Irr C_G(a)\|: same values | same rank, same family |
| 4.4: `r_α≤R ⇒ k(G)≤Q ⇒ \|G\|≤Q^(2^(Q−1))` (cited by the changed sentence) | R=2; R=8 with S₃ | R=2: Q=1, only the trivial group, and ℤ/2 has r=4>2. S₃: r=8, Q=4, 6≤65536 | holds, unchanged |

The rows of the previous review for untouched statements stand as in the previous review, of `d99c949`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | FiniteGroupConjugacyAndCentralizers §0.1 | at this head, "0.1 The class-number order bound and finiteness" | yes: `k(G)≤K ⇒ \|G\|≤K^(2^(K−1))` for every K≥1 | still names §4.4 as a section that applies it |
| 4.4 | CohomologyOfGroups §6.1 | on main | yes: normalized cochains | unchanged since the previous review |
| 4.4 (prose) | HopfBraidingAndDoubles §3.7 | at this head, "3.7 Rank bound, finiteness and isomorphism transport" | yes: `r(G)≤R ⇒ \|G\|≤R^(2^(R−1))` | comparison only, not a need |
| 4.4 (prose) | HopfBraidingAndDoubles §§3.1–3.2 | at this head, Layer 3 "the finite Drinfeld double", 3.1 and 3.2 | yes: the ordinary double | comparison only |

- Source locators checked against the text: 0 due; the changed sentence cites no source, and the sampled section 4.4's locator ([CGR] Theorem 4) is untouched and was checked in the previous review.
- Sibling sections read at this head: 3 (HopfBraidingAndDoubles §3.7 and Layer 3 headings; FiniteGroupConjugacyAndCentralizers §0.1). The tool lists no citation or Lean name found nowhere.
- Record: against the merge base, 0 headings removed, 1 added (the supplier subsection); 0 layers removed or retitled; 0 Lean declarations changed. Outside the folder the pull request changes only its own two other roadmap folders and its fingerprint record.
- Dependency check: `depcheck: 169 roadmaps, 1167 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against db419a78e7ac (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (lines 77 and 86). No Lean change, so no padding probe and no signature comparison were due.
- Fingerprints: unit 4.4 recorded `editorial` with the new fingerprint, and read so by the check. Against the merge base the hypotheses, the bound `Q^(2^(Q−1))`, the finite family and the coverage statement are the same; the added clause is a consequence of the bound and asks for nothing more. The kind stands.
- Pull request text: the paragraph "Shared order bound" ("it now cites §0.1, and its statements are unchanged") and the fingerprint paragraph agree with this head; `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read HopfBraidingAndDoubles (this head), FiniteGroupConjugacyAndCentralizers (this head), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; the class-number order bound is owned by FiniteGroupConjugacyAndCentralizers §0.1 and applied by §4.4 here and by HopfBraidingAndDoubles §3.7; the twisted family stays here. Another open pull request touches this roadmap and merges cleanly with this one.

Source independence: changed passages only; 1 changed passage (the α=1 sentence of 4.4) compared with 1 source ([CGR] §5.3), none shared; largest share [EGNO], 19 of 66 citations; arrangement not compared (no layer added, removed or reordered). [Kassel] could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik (2015) and Kassel (1995); the twisted double of Dijkgraaf–Pasquier–Roche (1990), its modular data in Coste–Gannon–Ruelle (2000), the congruence property of Dong–Lin–Ng (2015). Rests on the README's sources and the texts read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Etingof–Gelaki–Nikshych–Ostrik, AMS Mathematical Surveys and Monographs 205 (2015), read from its title pages; Kassel, Springer (1995), and Dong–Lin–Ng, Algebra & Number Theory 9 (2015), venues as the README gives them; Coste–Gannon–Ruelle and Majid read as arXiv texts.

## Filed text

Filed text: none found.

## Not verifiable

- [Kassel] Chapter XV locators (untouched text): the book is behind the publisher's paywall; no legal copy found.
- [DLN] printed pp. 2124 and 2128 (untouched text): only the arXiv version was read, whose pages are numbered from 1.

## Source issues

- none

## For the human reviewers

- Not tested: [Kassel] Chapter XV (15 of 66 citations, all in untouched text) could not be read; its numbers, pages and wording were not compared.
- Scope: the roadmap's generated `STATUS.md` (lines 17, 30 and 35) and `PROGRESS.md` (line 12) still describe the class-equation bound as §4.4's own remaining work, with library pieces credited to it; after this change that bound belongs to FiniteGroupConjugacyAndCentralizers §0.1. Whether the record of those pieces moves with it is yours to decide.
