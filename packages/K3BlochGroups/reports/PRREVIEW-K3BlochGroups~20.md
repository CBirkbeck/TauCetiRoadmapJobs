# Review of K3BlochGroups (pull request #7211 at ef89d56)
**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `1580e81`. Accepted. The previous review had no finding; its four small corrections are all repaired: §2.2 and the KTheoryFiniteLocalFields contract now say that §3.0b derives the comparison from NormResidueIsomorphism §7.3, the Layer 2 Dependencies and the ownership sentence list §3.0b, §2.2's *Needs:* line cites GeneralAlgebraicKTheory §13.8c, and the description states the new dependency. No repair introduced a problem. One format note, not blocking; nothing is left for a human to decide.

## N01 — Three passages cite Weibel by a line number of a text extraction

In §2.2 (item 2 and the paragraph on the positive-characteristic torsion comparison, lines 310 and 312) and once more at line 1936, a locator of the form "weibel line 28137" follows the printed one. A reader holding the K-book cannot resolve it; the theorem number and printed page already given beside each (Corollary VI.1.3.1, p.465; Theorem VI.1.6, p.467; Proposition VI.1.7.1, p.468) are correct and suffice, so the line references can simply go.

## Previous findings

The previous report, of `1580e81`, had no finding (R); its small corrections are accounted for here.

- C01 — repaired: §2.2 item 1 now reads "of KTheoryFiniteLocalFields §3.0b, not just the diagonal norm-residue theorem (NormResidueIsomorphism §7.3), from which that section derives it"; the contract reads "derived there from NormResidueIsomorphism §7.3 and identified over perfect fields with the comparison of NormResidueIsomorphism §7.4".
- C02 — repaired: the Layer 2 Dependencies paragraph and the ownership sentence both read "KTheoryFiniteLocalFields §§3.0, 3.0a, 3.0b and 6.10".
- C03 — repaired: §2.2's *Needs:* line ends "SchemeKTheoryOperations §3.6; GeneralAlgebraicKTheory §13.8c". §13.8c's own *Needs:* line carries §§13.8a–13.8b, so citing §13.8c alone covers the finite-field computation.
- C04 — repaired: the description's K3BlochGroups bullet now states that §2.2 takes the comparison from KTheoryFiniteLocalFields §3.0b, cited on its *Needs:* line, the Layer 2 Dependencies and the ownership list, and that the *Needs:* line also cites GeneralAlgebraicKTheory §13.8c.

## Verified sound

The diff since `1580e81` is five lines of `TauCetiRoadmap/K3BlochGroups/README.md` (309, 331, 423, 2288, 2354) and the line `core = true` in `metadata.toml`, which arrived with the merge of main and is correct for a `math.KT` roadmap in algebra. No statement, heading, layer or Lean declaration changes; against the merge base the folder differs in the same five README lines (6 layers at the merge base, the same 6 at the head).

| Statement | Instances tried | Computed left side | Computed right side | Result / change |
| --- | --- | --- | --- | --- |
| §2.2 item 1: char F ≠ 2 gives H⁰(F,ℤ(2))/2 ↪ H⁰_ét(F,μ₂^⊗2) ≅ ℤ/2, from §3.0b at i=2, m=2, p=0 | F=ℚ | 0→H⁰(ℤ(2))/2→H⁰(ℚ,ℤ/2(2))=ℤ/2→H¹(ℚ,ℤ(2))[2]→0 | H¹(ℚ,ℤ(2))[2]=(ℤ/24)[2]=ℤ/2, so H(ℚ)=0 | agrees with the claim H(F)=0 |
| Same, attribution now to §7.3 | F=𝔽₃(t), imperfect, m=2 | §3.0b: every field with m invertible, hypothesis is §7.3 in every weight | §7.4's complex-level statement: perfect fields only | the repaired sentence is the true one |
| Same, excluded case | F=𝔽₂(t), m=2 | 2 not invertible; §3.0b does not apply | characteristic-two branch uses §3.0 torsion-freeness | hypothesis char F ≠ 2 present and needed |
| Contract sentence: §3.0b supplies ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i | F=ℝ, m=2, i=1, p=3 | H³(ℝ,ℤ/2(1))=0 | H³_ét(ℝ,μ₂)=ℤ/2 | truncation needed; the contract carries it |
| §2.2 *Needs:* GeneralAlgebraicKTheory §13.8c (item 2) | k=𝔽̄₂, r=3 | K₄(k)=colim K₄(𝔽_{2^d})=0; K₃(𝔽₄)=ℤ/15 | K₄(k;ℤ/3)≅ℤ/3≅K₃(k)[3] by the Bockstein | §13.8c states K₂ᵢ(𝔽_q)=0, K₂ᵢ₋₁(𝔽_q)≅ℤ/(qⁱ−1): covers the use |
| §2.2 injectivity of K₃ᴹ(F)→K₃(F) (sampled target) | Weibel VI.4.3.2 against the route | source: kernel has exponent 2; char 2 by III.7.8; else H(k)=0 via algebraic closure | README: same two branches, with K₄ divisibility proved for all primes and both characteristics | supported; see Source issues |

The rows of the previous review for untouched statements stand as in the previous review, of `1580e81`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.2 | KTheoryFiniteLocalFields §3.0b | yes | yes: cl is a quasi-isomorphism ℤ/m(i)≃τ≤i Rε_*μ_m^⊗i over every field with m invertible, derived from NormResidueIsomorphism §7.3 | |
| §2.2 | KTheoryFiniteLocalFields §§3.0, 3.0a, 5.17, 6.5a, 6.10 | yes | yes, as in the previous review; unchanged since | |
| §2.2 | K2SymbolsBrauer §§5.13–5.14 and §9.11 | yes | yes, as in the previous review | |
| §2.2 | ArithmeticKTheory §5.2 | yes | yes, as in the previous review | |
| §2.2 | SchemeKTheoryOperations §3.6 | yes | yes, as in the previous review | |
| §2.2 | GeneralAlgebraicKTheory §13.8c | yes, on main | yes: K₂ᵢ(𝔽_q)=0 and K₂ᵢ₋₁(𝔽_q)≅ℤ/(qⁱ−1), finite-field K₄ vanishing | new on the *Needs:* line |
| §2.2 (prose) | NormResidueIsomorphism §7.3 | yes | yes: bijectivity of the Galois symbol for every field, m invertible, n≥0 | |
| Layer 2 Dependencies | KTheoryFiniteLocalFields §3.0b | yes | yes, as above | |

- Source locators checked against the text: 5, all in the sampled §2.2, the one sampled target the change touches (weibel VI.1.3.1 printed p.465, weibel line 28137; VI.1.6 p.467, weibel line 28266; VI.1.7.1 p.468, weibel line 28322; VI.4.3.1 and VI.4.3.2, weibel lines 29189 and 29203). All state what the README takes from them. The other 14 sampled targets lie outside the changed passages.
- Cross-roadmap citations resolved at this head or on main: 8 rows above; KTheoryFiniteLocalFields §3.0b, NormResidueIsomorphism §7.3 and GeneralAlgebraicKTheory §13.8c were read in full.
- Elaboration of `TauCetiRoadmap/K3BlochGroups/Suggested.lean` (untouched): nine `sorry` warnings, nothing else. Every automatic check passed.
- Dependency check: `depcheck: 55 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Outside the folder: nothing beyond the pull request's own 14 other roadmap folders and its fingerprint record.
- Fingerprint changes: 8 units of Layer 2 (the layer, §§2.1–2.5 and items 2.2.1, 2.2.2), all recorded editorial and read so. Read at the base and at the head: the only text that changes is the citation of the comparison's supplier section and the *Needs:* and Dependencies lists; no hypothesis or conclusion changes, so editorial is right.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped, defined only by an open revision, or added twice. Downstream-use check and one-tactic probe not repeated: no statement or declaration changed.

Overlap check: read Polylogarithms, K2SymbolsBrauer, KTheoryFiniteLocalFields; the one shared object, the comparison ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i, is owned by KTheoryFiniteLocalFields §3.0b and cited here, K3BlochGroups owning only its weight-two, degree-zero consequence (§2.2).

Source independence: changed passages only: 5 passages compared; they cite roadmaps and no source, and share nothing with a source beyond the formula; largest share weibel (as in the previous review, 137 of about 370 mentions); contents not compared, no layer being added, removed or reordered.

Research link: The headline targets are Suslin's comparison of indecomposable K₃ with the Bloch group (Suslin 1991; Levine 1989) and the Bloch–Wigner sequences over rings (Mirzaii 2011; Hutchinson 2013); the changed step uses the Beilinson–Lichtenbaum comparison (Geisser–Levine 2001). Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets: Suslin, Proc. Steklov Inst. Math. 183 (1991); Levine, Ann. Sci. ÉNS (4) 22 (1989), 255–344, verified on its Numdam title page; Mirzaii, Math. Z. 268 (2011); and Weibel's K-book (AMS, 2013).

## Not verifiable

- suslin-1984, suslin-1991 and bloch are waived and mirzaii-erratum is uncertified; no changed passage cites them.

## Source issues

- **Gap** in weibel at Proposition VI.4.3.2 (proof), printed p.481: the source says K₄ of an algebraically closed field of characteristic ≠ 2 is divisible by Theorem VI.1.6, which is stated in characteristic 0 only; it should be Theorem VI.1.6 in characteristic 0 and Corollary VI.1.3.1(i) in positive characteristic; affects the proof.

## For the human reviewers

- none
