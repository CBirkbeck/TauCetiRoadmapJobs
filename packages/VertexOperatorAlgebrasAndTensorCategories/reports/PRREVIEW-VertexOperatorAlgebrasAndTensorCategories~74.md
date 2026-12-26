# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6778 at 0c236c6)

**Verdict:** accepted

**Summary.** Accepted: the cycle between §1.6 and §1.6b is broken, and §4.0d and §7.3 now name their local providers. Two small corrections remain, neither blocking: the prerequisite lines of §1.6 and §1.6b omit sections their text uses, and the fingerprint record does not classify the pull request's changes against its base. There are no format notes and nothing is left for a human to decide.

## C01 — The prerequisite lines of §1.6 and §1.6b omit sections their own text uses

A scheduler reading only the `*Needs:*` lines may start §1.6 before the restricted duals and the ordinary intertwiner space exist. In `TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/README.md`, the revised paragraph of §1.6 (lines 784–786) says it reuses “1.3/1.3a–b restricted duals” and “1.6a for the ordinary coefficient specialization”, and the Ω_r coefficient formula is written “in the ordinary mode convention of 1.6a” (line 733); yet the `*Needs:*` line of §1.6 (line 791) says the prerequisites at the start of the layer suffice, and the layer's opening (lines 521–523) names only the formal vertex algebra and 0.1–0.2. Likewise the new sentence of §1.6b (line 827) proves that “the ordinary intertwiners of 1.6a embed”, while its `*Needs:*` line (line 835) lists §1.6 alone.

Write `*Needs:* §§1.3, 1.3a, 1.3b, 1.6a; the prerequisites at the start of this layer.` for §1.6 and add §1.6a to the line of §1.6b. Neither addition closes a cycle: §§1.3–1.3b and §1.6a do not mention §1.6 or §1.6b as an input, and §1.6a needs only §1.2.

## C02 — The fingerprint record does not classify the pull request's changes against its base

The completion recorded for the changed units cannot be carried or reopened while the record is unreadable. The pull request now has two record files, and the repository's fingerprint check, run on the merge of this head with `main`, reads kinds from neither: of 14 changed units it reports 12 unclassified and six entries that classify nothing. The second file, `goals/fingerprint-changes/VertexOperatorAlgebrasAndTensorCategories-52a46c2b.toml`, is written against the previous head, not the base: its entry for 7.3 starts at `a0c0f564dc5b`, whereas the base-to-head change is `2e3d60de947d → deee7fbdef6e`; its entries for 1.6, 1.6b and 4.0d name sections the base does not have as units, which need no entry; and the roadmap entry of the first file carries a digest computed before Layers 1, 4 and 7 changed again.

Replace the two files by one record of the base-to-head changes (`tauceti-roadmap fingerprints --pr 6778 --kinds FILE` writes it). The kinds themselves are right as chosen: 4.0a, 5.3a and 7.3 strengthened, the eleven layers editorial. The description's sentence “0 unclassified changes or record problems” holds only against the parent commit; say so, or restate it for the base once the record is rewritten.

## Previous findings

- R01 — repaired: §1.6 now constructs operators and transformations “directly”, its paragraph cites “1.6a for the ordinary coefficient specialization” and no longer 1.6b; the log-zero embedding is a target of §1.6b. Its prerequisite line is C01.
- C01 — repaired: §4.0d reads “*Needs:* §4.0c; JetSchemesAndArcSpaces §§0.2, 1.1–1.5, 2.4”, and §7.3 reads “*Needs:* §7.2; the prerequisites at the start of this layer.”
- C02 — repaired: the description now says “eleven editorial layer changes plus three strengthened interfaces (§§4.0a, 5.3a and 7.3)”; the state of the record itself is C02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.6/§1.6b order | follow every section named in both texts and their needs | 1.6 → {1.3, 1.3a, 1.3b, 1.6a}; 1.6a → 1.2; 1.6b → {1.6, 1.6a}; no edge returns to 1.6 or 1.6b; order 1.2, 1.3–1.3b, 1.6a, 1.6, 1.6b | acyclic | C01 lists the edges |
| §1.6 Ω_r coefficient in the 1.6a convention | expand exp(xL(−1))·Y(w₁,e^ζx)w₂ at x^(−m−1); commutative V, Y(a,x)b=ab | n=m+j, factor exp(−(m+j+1)ζ): equals the README formula; commutative case m=−1, j=0: ab on both sides | formula correct without 1.6b | none |
| §1.6 double skew | exponents ζ_r+ζ_s, s=−r−1 | (2r+1)πi+(2s+1)πi=2πi(r+s+1); s=−r−1 gives 0, so Ω_(−r−1)Ω_r=Id | agrees with the stated inverse | none |
| §1.6b log-zero embedding of 1.6a's operators | Y_n ↦ Y_(n,0)=Y_n, Y_(n,k)=0 for k≥1 | both sides use per-coset integer-translate truncation; image = operators with no log term; injective | matches HLZ II Remark 3.12; needs 1.6a, not conversely | C01 |
| §4.0d arc-to-Li map on §4.0c's gr_E(V) | ℂ[t] with T=d/dt; ℂ[t] with T=0; jet orders r, r+1 | T=d/dt: C₂=V, gr_E=0=R_V, map 0→0; T=0: gr_E=V in degree 0, t⁽ʳ⁾↦0 for r>0, surjective, not injective; ∂(∂ʳu/r!)=(r+1)∂ʳ⁺¹u/(r+1)! | target is 4.0c's object; normalisation matches supplier's Δ₁a⁽ʳ⁾=(r+1)a⁽ʳ⁺¹⁾ | none |
| §7.3 on §7.2's objects | trivial VOA ℂ, modules ℂ² and ℂ³ | tensor object of dimension 6, length 6, one weight coset, Jordan part 0; 7.2's own needs name no 7.3 | 7.3 → 7.2 acyclic | none |
| fingerprint kinds | 14 units changed against the base | intended: 3 strengthened, 11 editorial; read by the check: 12 unclassified, 6 entries classifying nothing | kinds right, record unreadable | C02 |

Rows for untouched statements stand as in the previous review, of `f2b3b7c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.0d | JetSchemesAndArcSpaces §0.2 | yes, on main | yes | Hasse–Schmidt derivations |
| 4.0d | JetSchemesAndArcSpaces §§1.1–1.5 | yes, on main | yes | jet algebra, presentations, grading, `arcAlgebra` and its universal property |
| 4.0d | JetSchemesAndArcSpaces §2.4 | yes, on main | yes | Δⱼ(a⁽ᵏ⁾)=C(k+j,j)a⁽ᵏ⁺ʲ⁾; differential generation over ℚ-algebras |

- Incremental scope: 24 changed lines in four sections (1.6, 1.6b, 4.0d, 7.3); no section, target, source or Lean declaration added. No target of the seeded sample falls in the changed passages.
- Source locators checked against the text: 6, all in HLZ II (arXiv 1012.4196v2): equations (3.76) and (3.88), Propositions 3.44 and 3.46, Remarks 3.45 and 3.47, and Remark 3.12 for the log-zero comparison (`HLZ2` lines 587–599, 1446, 1462, 1637, 1687–1698, 2029).
- Cross-roadmap citations resolved: 3 rows, JetSchemesAndArcSpaces on main. Library declarations opened: 0 (no changed passage names one).
- Base comparison: 11 layers at the merge base, all kept with their ids and titles; 0 headings removed.
- Automatic checks at this head all passed, including the targeted build and the supplier-gap check. Dependency check: `depcheck: 157 roadmaps, 811 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against eb98a10cfc45 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/Suggested.lean` exited 0 with no warning; the file has zero declarations, so there is no signature to compare and no one-tactic probe.
- Outside the folder: only the pull request's own FiniteTypeAVOARealization folder and its two fingerprint record files. `metadata.toml` keeps `topic = "math.QA"` and `core = true`.
- Filed text: none found.

Overlap check: read TensorGroupActionsAndEquivariantization, CertifiedModularFunctionComputation, PrincipalPartsOfVectorValuedModularForms; nothing shared. The diff changes no ownership; the two other open revisions of this folder merge cleanly with this head and drop no cited id.

Source independence: changed passages only; 3 passages compared with 1 source (HLZ II), none shared; no layer added, removed or reordered, so the arrangement was not compared again and the largest share was not recounted.

Research link: the endpoints are Huang's modular tensor category theorem for strongly rational VOAs and the Huang–Lepowsky–Zhang logarithmic tensor theory; 10.4 is the class of VOAs in which Creutzig–Gannon–Yang (2026 preprint) realise modular fusion categories of sl_N type. Rests on the README's summary and the paper read.

Scope: mainstream mathematics — the change adds one predicate, a conjunction of the standard notions simple, self-contragredient, rational, C₂-cofinite, which the README's refereed sources (Huang, J. Pure Appl. Algebra 100 (1995), J. Algebra 182 (1996), as its References give them) use; its name is from the arXiv preprint 2611.41450v2, read there, unpublished; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- none within the incremental scope; source statements outside the changed passages were not certified again.

## Source issues

- none

## For the human reviewers

- none
