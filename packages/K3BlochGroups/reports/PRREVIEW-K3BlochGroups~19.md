# Review of K3BlochGroups (pull request #7211 at 1580e81)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `f50dae0`. Accepted. The three changed lines move §2.2's weight-two, degree-zero step onto the new KTheoryFiniteLocalFields §3.0b; that section exists at this head, states the comparison `ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i` over every field in which m is invertible, and every supplier citation on §2.2's *Needs:* line resolves and states what is used. The folder is unchanged since the previous review, which had no finding; its four small corrections still apply and none blocks: two sentences attribute the proof of the comparison to NormResidueIsomorphism §7.4 where §3.0b derives it from §7.3, two summary lists of §2.2's inputs omit §3.0b, §2.2's *Needs:* line omits GeneralAlgebraicKTheory §13.8c, and the description does not mention the new dependency. No format notes; nothing is left for a human to decide.

## C01 — Two sentences say the comparison is proved in NormResidueIsomorphism §7.4, but §3.0b derives it from §7.3

A reader who follows these pointers to see where the comparison is proved over an imperfect field such as 𝔽₃(t) lands on a section that does not cover that field. In §2.2, item 1 (line 309), §3.0b is said to rest "on NormResidueIsomorphism §7.4, not just the diagonal norm-residue theorem"; the KTheoryFiniteLocalFields contract (line 2354) says the comparison is "proved in NormResidueIsomorphism §7.4".

At this head KTheoryFiniteLocalFields §3.0b (line 531) proves the comparison on Bloch's complexes over an arbitrary field by Geisser–Levine's Theorem 1.1, whose hypothesis in every weight it names as NormResidueIsomorphism §7.3, "with no perfectness hypothesis"; §7.4 enters only in the next paragraph (line 533), to identify the result over a perfect field, and that paragraph says that over an imperfect field the statement does not pass through the transfer complexes. NormResidueIsomorphism §7.4 (line 1088) gives the quasi-isomorphism of complexes only for perfect k.

The smallest repair: in line 309, "which derives it from NormResidueIsomorphism §7.3"; in line 2354, "derived there from NormResidueIsomorphism §7.3 and identified with its §7.4 over perfect fields".

## C02 — Layer 2's Dependencies paragraph and the ownership sentence list §2.2's KTheoryFiniteLocalFields inputs without §3.0b

The *Needs:* line of §2.2 now cites KTheoryFiniteLocalFields §3.0b, but two untouched sentences that summarise the same inputs were not brought along. Layer 2's Dependencies paragraph (line 423) gives "KTheoryFiniteLocalFields §§3.0, 3.0a and 6.10", adding §§5.17 and 6.5a for the K₄ route; the ownership sentence (line 2288) calls the degree-three injectivity a consequence of "KTheoryFiniteLocalFields §§3.0, 3.0a and 6.10", although in characteristic ≠ 2 its route now passes through §3.0b. No supplier edge is lost, since KTheoryFiniteLocalFields is a supplier already. Add §3.0b to both lists.

## C03 — §2.2's *Needs:* line leaves out GeneralAlgebraicKTheory, which item 2 uses

Item 2 of §2.2 (line 310) uses GeneralAlgebraicKTheory §13.8c for K₄(𝔽̄ₚ) = 0 and the finite-field Bockstein, and §§13.8a–c for the finite-field computation; the *Needs:* line (line 331), which this change edits, cites no section of that roadmap. Layer 2's Dependencies paragraph does list §13.8c and GeneralAlgebraicKTheory is earlier in the merge order, so no ordering is affected. Would "GeneralAlgebraicKTheory §§13.8a–13.8c" on the *Needs:* line suit?

## C04 — The description does not say that §2.2 now depends on KTheoryFiniteLocalFields §3.0b

For this roadmap the description says only that "ownership and contract sentences name `KTheoryFiniteLocalFields` and `NormResidueIsomorphism` as the owners of the comparison". The change also rewrites the route of the weight-two, degree-zero target in §2.2 and adds §3.0b to that section's *Needs:* line, a new section dependency a reader should know of. Text that would be right: "`K3BlochGroups`: §2.2 takes the weight-two, degree-zero comparison from `KTheoryFiniteLocalFields` §3.0b, now on its *Needs:* line, and the `KTheoryFiniteLocalFields` contract names §3.0b as the owner of the comparison."

## Verified sound

The previous review of this folder read head 30b2650 and raised no finding, so no finding is carried over; the folder has not changed between that head and this one, and neither have KTheoryFiniteLocalFields or NormResidueIsomorphism (the commits since touch EllipticKTheory, K2SymbolsBrauerPartII and MotivicEtaleKTheory only). Its four small corrections are unrepaired and are written again above. The folder's diff against the merge base is three lines of `TauCetiRoadmap/K3BlochGroups/README.md` (309, 331, 2354); no heading, layer, item or Lean declaration is removed or renumbered (6 layers at the merge base, the same 6 at the head).

| Statement | Instances tried | Computed left side | Computed right side | Result / change |
| --- | --- | --- | --- | --- |
| §2.2 item 1: char F ≠ 2 gives H⁰(F,ℤ(2))/2 ↪ H⁰_ét(F,μ₂^⊗2) ≅ ℤ/2, by §3.0b at p=0, i=2, m=2 | F=ℚ | 0→H⁰(ℤ(2))/2→H⁰(ℤ/2(2))=ℤ/2→H¹(ℤ(2))[2]→0 | H¹(ℚ,ℤ(2))[2]=K₃^ind(ℚ)[2]=(ℤ/24)[2]=ℤ/2, so H⁰(ℚ,ℤ(2))/2=0 | agrees with H(F)=0 |
| Same, algebraically closed | Ω=ℂ | H⁰(ℂ,ℤ/2(2))=μ₂^⊗2=ℤ/2 | K₃^ind(ℂ)_tors=ℚ/ℤ, 2-torsion ℤ/2, so H(Ω)=0 | agrees |
| Same, imperfect field | F=𝔽₃(t), m=2 | §3.0b: every field with m invertible, no perfectness | NormResidueIsomorphism §7.4 complex-level statement: perfect k only | statement holds; attribution is C01 |
| Same, excluded case | F=𝔽₂(t), m=2 | 2 not invertible, μ₂ not étale | §3.0b requires m invertible | hypothesis char F ≠ 2 present and needed |
| Contract: §3.0b supplies ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i | F=ℝ, m=2, i=1, p=3 | H³(ℝ,ℤ/2(1))=0 | H³_ét(ℝ,μ₂)=ℤ/2 | truncation needed; the contract carries it |
| Same | F separably closed, i=2 | H^p(F,ℤ/m(2)): μ_m^⊗2 at p=0, 0 for 0<p≤2 | étale side: the same | agrees |
| §2.2 item 2 (C03): K₄(Ω) divisible | Ω=𝔽̄₂, r=3 | K₄(𝔽̄₂)=colim K₄(𝔽_{2^d})=0 | K₄(Ω;ℤ/3)≅μ₃^⊗2=ℤ/3≅K₃(Ω)[3] by the Bockstein | agrees |
| Layer 2 Dependencies and ownership sentence (C02) | lists against §2.2's *Needs:* line | lines 423, 2288: §§3.0, 3.0a, 6.10 (+5.17, 6.5a) | line 331: also §3.0b | §3.0b missing |
| Description (C04) | its K3BlochGroups bullet | "ownership and contract sentences" | head: §2.2 route and *Needs:* line changed too | omission |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.2 | KTheoryFiniteLocalFields §3.0b | yes | yes: cl is a quasi-isomorphism ℤ/m(i)≃τ≤i Rε_*μ_m^⊗i over every field with m invertible, with §3.0a's compatibilities | new citation |
| §2.2 | KTheoryFiniteLocalFields §3.0a | yes | yes: shared complexes, Milnor diagonal, motivic-to-K tower | |
| §2.2 | KTheoryFiniteLocalFields §3.0 | yes | yes: `milnor_no_p_torsion`, dlog isomorphism in characteristic p | |
| §2.2 | KTheoryFiniteLocalFields §5.17 | yes | yes: Kₙᴹ(F)/p^ν→Kₙ(F;ℤ/p^ν) an isomorphism, no p-torsion | |
| §2.2 | KTheoryFiniteLocalFields §6.5a | yes | yes: separably closed Bott comparison with field and coefficient maps | |
| §2.2 | KTheoryFiniteLocalFields §6.10 | yes | yes: diagonal Milnor-valued Chern map c_(n,n) | |
| §2.2 | K2SymbolsBrauer §§5.13–5.14 | yes | yes: divisibility of Milnor K-groups of algebraically closed fields | |
| §2.2 | K2SymbolsBrauer §9.11 | yes | yes: higher tame symbols | |
| §2.2 | ArithmeticKTheory §5.2 | yes | yes: characteristic-zero torsion comparison | |
| §2.2 | SchemeKTheoryOperations §3.6 | yes | yes: injectivity from an algebraically closed subfield | |
| §2.2 (prose) | NormResidueIsomorphism §7.4 | yes | perfect-field complex statement; §3.0b rests on §7.3 | C01 |
| §2.2 (body) | GeneralAlgebraicKTheory §13.8c | yes | yes: finite-field groups and K₄ vanishing | absent from the *Needs:* line, C03 |

- Source locators checked against the text: 0. The changed lines cite no source, no locator is flagged unverified, and none of the 15 sampled targets (§§1.1, 1.3, 3.3, 3.5, 3.8, 3.9, 3.13, 4.7, 4.13, 4.22, 5.2, 5.4, 5.6, 5.8, 6.3) lies in, cites or depends on a changed passage.
- Cross-roadmap citations resolved at this head: 12, in the table above; the passages of KTheoryFiniteLocalFields §3.0b and NormResidueIsomorphism §7.4 were read in full.
- Elaboration of `TauCetiRoadmap/K3BlochGroups/Suggested.lean` (untouched by the change): nine `sorry` warnings, nothing else. The automatic checks all passed.
- Dependency check: `depcheck: 50 roadmaps, 184 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`.
- Outside the folder: nothing beyond the pull request's own 14 other roadmap folders.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped, none is defined only by an open revision, none is added twice.
- Downstream-use check and one-tactic probe: not repeated, this being a review of a change that touches no statement and no Lean declaration.

Overlap check: read Polylogarithms, K2SymbolsBrauer, KTheoryFiniteLocalFields; the one shared object, the comparison ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i, is owned by KTheoryFiniteLocalFields §3.0b and cited here, K3BlochGroups owning only its weight-two, degree-zero consequence (§2.2).

Source independence: changed passages only: 3 passages compared; they cite roadmaps and no source, and share nothing with a source beyond the formula; largest share weibel (as in the previous review, 137 of about 370 mentions); contents not compared, no layer being added, removed or reordered.

Research link: The headline targets are Suslin's comparison of indecomposable K₃ with the Bloch group (Suslin 1991; Levine 1989) and the Bloch–Wigner sequences over rings (Mirzaii 2011; Hutchinson 2013); the changed step uses the Beilinson–Lichtenbaum comparison (Geisser–Levine 2001). Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets: Suslin, Proc. Steklov Inst. Math. 183 (1991); Levine, Ann. Sci. ÉNS (4) 22 (1989), 255–344, verified on its Numdam title page; Mirzaii, Math. Z. 268 (2011); and Weibel's K-book (AMS, 2013).

## Not verifiable

- suslin-1984, suslin-1991 and bloch are waived and mirzaii-erratum is uncertified; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
