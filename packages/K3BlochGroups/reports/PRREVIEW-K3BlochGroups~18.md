# Review of K3BlochGroups (pull request #7211 at 30b2650)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `f50dae0`. Accepted. The change moves §2.2's weight-two, degree-zero step onto the new KTheoryFiniteLocalFields §3.0b. That section exists at this head and states what §2.2 uses (`ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i` over every field in which m is invertible, an isomorphism in degrees p ≤ i), and every supplier citation on §2.2's *Needs:* line resolves. There are four small corrections and no format notes, and none of them blocks: two sentences say the comparison is proved in NormResidueIsomorphism §7.4, but §3.0b derives it from §7.3; two summary lists of §2.2's inputs leave out §3.0b; §2.2's *Needs:* line leaves out GeneralAlgebraicKTheory §13.8c; and the description does not mention the new dependency. Nothing is left for a human to decide.

## C01 — Two sentences say the comparison is proved in NormResidueIsomorphism §7.4, but §3.0b derives it from §7.3

A reader who follows these pointers to find where the comparison is proved for an imperfect field such as 𝔽₃(t) lands on the wrong section. In §2.2, item 1 (line 309), §3.0b is described as resting on NormResidueIsomorphism §7.4, "not just the diagonal norm-residue theorem". The KTheoryFiniteLocalFields contract (line 2354) says §3.0b supplies the comparison, "proved in NormResidueIsomorphism §7.4".

At this head, KTheoryFiniteLocalFields §3.0b (line 531) proves the comparison on Bloch's complexes over every field by GL01 Theorem 1.1, and names NormResidueIsomorphism §7.3, the diagonal theorem, as its only hypothesis. It brings in §7.4 only to identify the result over a perfect field, and says that over an imperfect field it does not pass through the transfer complexes (line 533). NormResidueIsomorphism §7.4 gives the quasi-isomorphism only for perfect k, on the complexes of sheaves with transfers (line 1088), and its own scope list (line 1215) and consumer note (line 1172) say the same.

The smallest repair: in line 309, write "which derives it from NormResidueIsomorphism §7.3"; in line 2354, write "derived there from NormResidueIsomorphism §7.3 and identified with its §7.4 over perfect fields".

## C02 — Layer 2's Dependencies paragraph and the ownership sentence still list §2.2's KTheoryFiniteLocalFields inputs without §3.0b

The *Needs:* line of §2.2 now cites KTheoryFiniteLocalFields §3.0b. Layer 2's Dependencies paragraph (line 423) still gives the layer's inputs from that roadmap as §§3.0, 3.0a and 6.10, adding only §§5.17 and 6.5a for the K₄ route. The ownership sentence (line 2288) calls the degree-three injectivity a consequence of §§3.0, 3.0a and 6.10, but in characteristic ≠ 2 it now passes through §3.0b. No supplier edge is lost, because KTheoryFiniteLocalFields is already a supplier. Add §3.0b to both lists.

## C03 — §2.2's *Needs:* line leaves out GeneralAlgebraicKTheory, which item 2 uses

Item 2 of §2.2 (line 310) uses GeneralAlgebraicKTheory §13.8c, for K₄(𝔽̄ₚ) = 0 and the finite-field Bockstein, and §§13.8a–c for the finite-field computation. The *Needs:* line (line 331) does not cite that roadmap. Layer 2's Dependencies paragraph does list §13.8c, and GeneralAlgebraicKTheory comes well before K3BlochGroups in the merge order, so no ordering is affected. Would "GeneralAlgebraicKTheory §§13.8a–13.8c" on the *Needs:* line suit?

## C04 — The description does not say that §2.2 now depends on KTheoryFiniteLocalFields §3.0b

For K3BlochGroups, the description says only that "ownership and contract sentences name `KTheoryFiniteLocalFields` and `NormResidueIsomorphism` as the owners of the comparison". The change also rewrites the route of the weight-two, degree-zero target in §2.2 and adds §3.0b to that section's *Needs:* line, which is a new dependency a reader should know about. Suggested wording: "`K3BlochGroups`: §2.2 takes the weight-two, degree-zero comparison from KTheoryFiniteLocalFields §3.0b, now on its *Needs:* line, and the KTheoryFiniteLocalFields contract names §3.0b as the owner of the comparison."

## Verified sound

The previous review of this folder, made at the head of another pull request, raised no finding, so nothing is carried over. In this pull request the folder's diff against the merge base is 3 lines of `TauCetiRoadmap/K3BlochGroups/README.md` (lines 309, 331 and 2354). No heading, layer, item or Lean declaration is removed or renumbered: the 6 layers at the merge base are the 6 at the head.

| Statement | Instances tried | Computed left side | Computed right side | Result / change |
| --- | --- | --- | --- | --- |
| §2.2 item 1: char F ≠ 2 gives H⁰(F,ℤ(2))/2 ↪ H⁰_ét(F,μ₂^⊗2) ≅ ℤ/2, by §3.0b at p=0, i=2, m=2 | F=ℚ | Coefficient sequence 0→H⁰(ℤ(2))/2→H⁰(ℤ/2(2))→H¹(ℤ(2))[2]→0; middle group ℤ/2 | H¹(ℚ,ℤ(2))[2]=K₃^ind(ℚ)[2]=(ℤ/24)[2]=ℤ/2, so H⁰(ℚ,ℤ(2))/2=0 | Agrees with H(F)=0 |
| Same, algebraically closed | Ω=ℂ | H⁰(ℂ,ℤ/2(2))=μ₂^⊗2=ℤ/2 | K₃^ind(ℂ)_tors=ℚ/ℤ, [2]-part ℤ/2, so H(Ω)=0 | Agrees |
| Same, imperfect field | F=𝔽₃(t), m=2 | §3.0b covers every field with m invertible; no perfectness needed (KTFLF line 531) | NRI §7.4 gives the quasi-isomorphism only for perfect k (line 1088) | Statement holds; attribution is C01 |
| Same, excluded case | F=𝔽₂(t), m=2 | m not invertible; μ₂ not étale | §3.0b's own Check puts m=p outside | Hypothesis char F ≠ 2 needed and present |
| Contract (line 2354): §3.0b supplies ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i | ℝ, m=2, i=1, p=3 | H³(ℝ,ℤ/2(1))=0 (no cohomology above weight) | H³_ét(ℝ,μ₂)=ℤ/2 | Truncation needed; statement carries it |
| Same | F separably closed, i=2 | H^p(F,ℤ/m(2)) = μ_m^⊗2 at p=0, 0 for 0<p≤2 | étale side the same | Agrees |
| §2.2 item 2 (C03): K₄(Ω) divisible | Ω=𝔽̄₂, r=3 | K₄(𝔽̄₂)=colim K₄(𝔽_{2^d})=0 (GAKT §13.8c) | K₄(Ω;ℤ/3)≅μ₃^⊗2=ℤ/3 ≅ K₃(Ω)[3] by Bockstein | Agrees |
| Layer 2 Dependencies (C02) | Inputs listed against §2.2's *Needs:* line | Line 423: KTFLF §§3.0, 3.0a, 5.17, 6.5a, 6.10 | Line 331: adds §3.0b | §3.0b missing |
| Description (C04) | K3BlochGroups bullet | "ownership and contract sentences" | Head: §2.2 route and *Needs:* line also changed | Omission |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.2 | KTheoryFiniteLocalFields §3.0b | yes (heading line 527) | yes: cl is a quasi-isomorphism ℤ/m(i)≃τ≤i Rε_*μ_m^⊗i for every field with m invertible; field-extension compatibility carried over from §3.0a | new citation |
| §2.2 | KTheoryFiniteLocalFields §3.0a | yes (488) | yes: Milnor diagonal for every field, motivic-to-K tower with edge, cl construction | |
| §2.2 | KTheoryFiniteLocalFields §3.0 | yes (462) | yes: `milnor_no_p_torsion` (README 478; Suggested.lean) | |
| §2.2 | KTheoryFiniteLocalFields §5.17 | yes (1201) | yes: Geisser–Levine Kₙᴹ(F)/p^ν ≅ Kₙ(F;ℤ/p^ν) in characteristic p | |
| §2.2 | KTheoryFiniteLocalFields §6.5a | yes (1369) | yes: separably closed π₂ᵢ=ℤ/ℓ^ν(i), with restriction, coefficient, Bott and product compatibility | |
| §2.2 | KTheoryFiniteLocalFields §6.10 | yes (1493) | yes: diagonal Chern composite; Checks give 1, −1, 2 in degrees 1, 2, 3 | |
| §2.2 | K2SymbolsBrauer §§5.13–5.14 | yes (663, 676) | yes: Kₙᴹ of an algebraically closed field uniquely divisible for n≥2 | |
| §2.2 | K2SymbolsBrauer §9.11 | yes (1553) | yes: residues, used by a Check | |
| §2.2 | ArithmeticKTheory §5.2 | yes (1445) | yes: suslinTorsionComparison in characteristic 0, Bockstein-normalised | |
| §2.2 | SchemeKTheoryOperations §3.6 | yes (957) | yes: Kₙ(k)→Kₙ(A) injective for algebraically closed k (Weibel V.6.7.4) | |
| §2.2 (prose) | NormResidueIsomorphism §7.4 | yes, new in this pull request (1080) | it states BL on the transfer complexes; §3.0b rests on §7.3 | C01 |
| §2.2 (body) | GeneralAlgebraicKTheory §13.8c | yes (2995) | yes: K₂ᵢ(𝔽_q)=0, K₃(𝔽_q)=ℤ/(q²−1) | not on the *Needs:* line, C03 |

- Source locators checked: 0. The changed lines cite no source, no locator is marked unverified, and none of the 15 sampled targets (§§1.2, 3.1, 3.3, 3.6, 3.9, 3.10, 4.2, 4.3, 4.4, 4.12, 4.14, 4.16, 5.2, 5.8, 6.2) lies in or depends on a changed passage.
- Cross-roadmap citations resolved at this head: 12, listed above. NormResidueIsomorphism appears only in prose, as the supplier's own supplier, and is not on a *Needs:* line.
- Elaboration of `TauCetiRoadmap/K3BlochGroups/Suggested.lean`, which this change does not touch: nine `sorry` warnings and nothing else. All automatic checks passed; the one note is about the bare `import Mathlib`.
- Dependency check: `depcheck: 43 roadmaps, 157 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Outside the folder: no changes beyond the pull request's own 14 roadmap folders.
- Overlaps: #5417 changes this roadmap and merges cleanly with this one. No cited id is dropped, none is defined only by an open revision, and no id is added twice.
- Downstream-use check: not repeated, since this is a review of the change.

Overlap check: read Polylogarithms, K2SymbolsBrauer, KTheoryFiniteLocalFields. The shared object is the comparison ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i, owned by KTheoryFiniteLocalFields §3.0b and cited here; K3BlochGroups owns only its weight-two, degree-zero consequence (§2.2). The Bloch groups are owned here and cited by Polylogarithms.

Source independence: changed passages only. 3 passages compared; they cite roadmaps, not sources, and share no wording with any source (their only common text is the formula). By a count of source names in the README, weibel has the largest share (137 of about 370 mentions). Contents were not compared, because no layer is added, removed or reordered.

Research link: The headline targets are Suslin's comparison of indecomposable K₃ with the Bloch group (Suslin 1991; Levine 1989) and the Bloch–Wigner sequences over rings (Mirzaii 2011; Hutchinson 2013). The changed step uses the Beilinson–Lichtenbaum comparison (Geisser–Levine 2001). This rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets: Suslin, Proc. Steklov Inst. Math. 183 (1991); Levine, Ann. Sci. ÉNS (4) 22 (1989), 255–344, verified on its Numdam title page; Mirzaii, Math. Z. 268 (2011); and Weibel's K-book (AMS, 2013).

## Not verifiable

- suslin-1984, suslin-1991 and bloch are waived, and mirzaii-erratum is uncertified. No changed passage cites them.

## Source issues

- none

## For the human reviewers

- none
