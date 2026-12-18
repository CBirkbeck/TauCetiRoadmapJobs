# Review of EllipticCurveModularityTotallyReal (pull request #7226 at 001a9d7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 32 changed lines since `f50dae0`. The new **Sources** paragraph of Scope and ownership and the changed References entries were read against the texts at their locators: LeHung26 Theorem 1.1 and its two geometric inputs, BCDT01 Theorem A, FLHS15 Theorems 1 and 3, Corollary 5.1 and Lemma 6.1, DNS20 Theorem 4, Box22 Theorem 1.1 and IIY22 Theorem 1.2, and the cited sections of EllipticCurveModularityImaginaryQuadratic and HilbertModularForms were opened. Every sentence of the paragraph is supported, so the change is accepted with no finding; there are three small corrections, none blocking, and nothing is left for a human to decide.

## C01 — The sentence that puts CM curves outside the preprints gives no published source, and §4.3 itself cites only the two preprints

A reader who wants to confirm that CM curves do not depend on the preprints has nothing published to open. The paragraph says CM curves "need only classical complex multiplication and automorphic induction" (line 1401–1402) with no locator, and the source line of §4.3 (lines 1170–1171) is LeHung26 §5 and OpenAI26 §9.4, both of which this change marks "Unrefereed." The mathematics is right: OpenAI26 §9.4 (pp.27–28) and LeHung26 §5 (p.9) only recall the classical argument, the Hecke character over `KT` and its induction.

The smallest repair is one published locator for the Hecke character of a CM elliptic curve, after that sentence or in the source line of §4.3 (the theorem of Deuring, in whichever published account the author prefers).

## C02 — The References entry for BCDT01 names no journal, while the new paragraph counts it among the published proofs

The paragraph says the statement of §4.4 "is also published … for `K = ℚ` ([BCDT01], Theorem A)", but the entry (lines 1697–1699) reads "author version. Theorem A, p.1. A Check of the endpoint over ℚ", so the reader cannot see where it was published; the three entries this change adds each give their journal. The reference list of Box22 gives it as J. Amer. Math. Soc. 14 (2001), no. 4, 843–939. Would add that after "author version", and "named in Scope as a published case of §4.4" beside "A Check of the endpoint over ℚ".

## C03 — The sentence on the geometric inputs leaves their numbering ambiguous and omits one imported section that follows OpenAI26

In "that theorem assumes the geometric inputs of [OpenAI26] (its Inputs 2.1 and 2.2)" (lines 1396–1397), "its" reads as OpenAI26's, and OpenAI26 has no numbered inputs: "Geometric input 2.1" and "Geometric input 2.2" are labels of LeHung26 §2 (p.4), standing for OpenAI26 Lemma 3.1, Propositions 3.3 and 4.2 and Remark 4.3, and for OpenAI26 Theorem 4.5. The sentence then says the inputs "enter here as EllipticCurveModularityImaginaryQuadratic Layers 1–4 and §7.4", but §3.1 (line 952) also imports that roadmap's §7.1, which rests on OpenAI26 Lemma 8.1 and which that roadmap's own **Sources** paragraph counts, with all of its Layer 7, as following the preprint. A reader listing the imported sections that rest on OpenAI26 would miss §7.1. No stated result changes: the paragraph's claim that the non-CM endpoint rests on both preprints stands.

Would read: "(Geometric inputs 2.1 and 2.2 of LeHung26, §2, which are OpenAI26 Lemma 3.1, Propositions 3.3 and 4.2, Remark 4.3 and Theorem 4.5), which enter here as EllipticCurveModularityImaginaryQuadratic Layers 1–4 and §§7.1 and 7.4".

## Previous findings

The previous review read this same head and had no finding. Its three small corrections (the CM sentence without a published locator, the BCDT01 entry without its journal, the pointer to the geometric inputs) are not repaired, since the head has not changed; they are C01–C03 above, re-verified.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.4 published for `K = ℚ` (BCDT01, Theorem A) | d = 1 | BCDT01 line 15: every E/ℚ modular. Box22 line 1739: J. Amer. Math. Soc. 14(4), 843–939, 2001. README entry: "author version" | holds; venue missing | C02 |
| real quadratic fields (FLHS15, Theorem 1) | d = 2, `ℚ(√5)` included | FLHS15 line 87: every E over every real quadratic K, no exclusion. Box22 line 1775: Invent. Math. 201(1), 159–206 | holds | none |
| totally real cubic fields (DNS20, Theorem 4) | d = 3; `ℚ(ζ₇)⁺` | DNS20 line 69, page 2: all totally real cubic K; `ℚ(ζ₇)⁺` handled by its Lemma 3.1 (line 118). Box22 line 1767: ANT 14(7), 1791–1800 | holds | none |
| quartic fields not containing `√5` (Box22, Theorem 1.1) | `ℚ(ζ₁₅)⁺`: degree φ(15)/2 = 4, contains `ℚ(ζ₅)⁺ = ℚ(√5)` | Box22 line 43, p.1: excludes exactly fields with a square root of 5, so `ℚ(ζ₁₅)⁺` is a remaining field. IIY22 line 1030: Trans. AMS 375 (2022), 3129–3172 | holds | none |
| quintic fields away from finitely many pairs, hence all but finitely many fields (IIY22, Theorem 1.2) | r pairs `(F_i, α_i)`; `j(E) ≠ α_i` and `= α_i` | IIY22 lines 40–45, p.1: modular unless `(F, j(E))` is a listed pair; at most r fields excluded | holds | none |
| preprints needed only for non-CM curves over the remaining fields | non-CM over `ℚ(ζ₁₅)⁺`; CM `y² = x³ − x` over `ℚ(√2)` | first: degree 4 with `√5`, in no published case. Second: `KT = ℚ(√2, i)`, route §4.3, no cover | holds | none |
| LeHung26 Theorem 1.1 assumes OpenAI26's inputs | totally real against CM | LeHung26 lines 86–88: Inputs 2.1, 2.2 for totally real K; Input 4.1 added only for CM K. Labels at lines 164, 170 (p.4) | holds; pointer ambiguous | C03 |
| inputs enter as EMIQ Layers 1–4 and §7.4 | *Needs:* of §3.1 (line 952) and the supplier contract | Layers 1–4 and bold label 7.4 exist at this head; §7.1 (OpenAI Lemma 8.1) also imported, not listed; §5.1 and §0.2 are published | true, incomplete | C03 |
| lifting theorems, 3–5 switch and seeds published (§§2.3–2.5 from FLHS15) | p = 3, 5 | FLHS15 Thm 3 (line 127: p = 3 or 5, totally real), Cor 5.1 (line 411), Lemma 6.1 (line 421, any number field) | holds | none |
| CM curves need only classical CM and induction | `y² = x³ − x` over `ℚ(√2)` | OpenAI26 §9.4 (line 1192 on) and LeHung26 §5 (line 364): Hecke characters over KT, induction; §4.3 source line names only these two | holds; no published locator | C01 |
| HilbertModularForms §11.3 needs only the real quadratic case | §11.3 on main | its text: existence input "for every real quadratic F", source Freitas–Le Hung–Siksek Theorem 1 | holds | none |
| "Unrefereed." on LeHung26, OpenAI26 | the two texts | LeHung26 line 7: "Discussion draft"; OpenAI26 is a repository manuscript at a pinned revision | holds | none |
| `three_five_switch` (unchanged) | elaboration | one `declaration uses sorry` warning at line 66, nothing else | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, **Sources** | EllipticCurveModularityImaginaryQuadratic Layers 1–4 | yes, at this head (a folder of this pull request) | yes: covers, degenerations, integral monodromy basis, character systems and congruences | its own Sources paragraph says they follow OpenAI |
| Scope, **Sources** | EllipticCurveModularityImaginaryQuadratic §7.4 | yes, bold label 7.4 in Layer 7 | yes: Weil restriction and simultaneous specialization | §7.1 also imported (C03) |
| Scope, **Sources** | HilbertModularForms §11.3 | yes, on main | yes: the real quadratic existence input with FLHS15 Theorem 1 | |

- Source locators checked against the text: 12 (LeHung26 Theorem 1.1, Geometric inputs 2.1 and 2.2, §5; OpenAI26 §9.4; FLHS15 Theorems 1 and 3, Corollary 5.1, Lemma 6.1; BCDT01 Theorem A; DNS20 Theorem 4; Box22 Theorem 1.1; IIY22 Theorem 1.2). Four venues read from the reference lists of Box22 and IIY22.
- Library declarations opened: none; no changed passage names one and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: the three rows above, with EllipticCurveModularityImaginaryQuadratic §7.1 and its Sources paragraph.
- Record against main: 4 layers, none removed, retitled or added; no heading and no Lean declaration changed (31 lines added, one line extended by "Unrefereed."). The only files changed outside the folder are the READMEs of the two other folders the pull request owns.
- Dependency check: `depcheck: 42 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: the `sorry` warning only.
- Pull request text: title and the description's entry for this folder agree with the head (the paragraph, the five published cases, three added references, HilbertModularForms §11.3 unchanged).
- Other open pull requests on this folder: the three listed merge cleanly with this one within the folder; none drops an id cited here.

Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared. The change adds no object.

Source independence: changed passages only. 7 passages (the source-citing sentences of the **Sources** paragraph and the new References annotations) compared with 7 sources (LeHung26, OpenAI26, FLHS15, BCDT01, DNS20, Box22, IIY22), none shared beyond the title phrase "all but finitely many" (4 words); largest share LeHung26; contents not compared, since no layer was added, removed or reordered.

Research link: §4.4 is modularity of elliptic curves over totally real fields, proved for real quadratic (Freitas–Le Hung–Siksek 2015), cubic (Derickx–Najman–Siksek 2020), √5-free quartic (Box 2022) and almost all quintic fields (Ishitsuka–Ito–Yoshikawa 2022), and in general by Le Hung's 2026 draft on OpenAI's 2026 geometric inputs; rests on the README's Scope and the sources read.

Scope: mainstream mathematics — §4.4 is published for ℚ, real quadratic, cubic, √5-free quartic and most quintic fields: BCDT01 (J. Amer. Math. Soc. 2001), FLHS15 (Invent. Math. 2015), DNS20 (Algebra Number Theory 2020), Box22 (Trans. AMS 2022), IIY22 (Res. Number Theory 2022), venues via Crossref; the general case adds unrefereed LeHung26, OpenAI26.

## Not verifiable

- The venue of IIY22 (Res. Number Theory 8 (2022), Paper No. 82): not read in this round from the publisher or from a text that cites it; the arXiv version read (v6, October 2022) carries no journal reference.
- Whether the published versions of DNS20, Box22 and IIY22 keep the theorem numbers of the arXiv versions: the README cites the arXiv versions, and the locators were checked against those.
- A published locator for the CM case (C01): no text of Deuring or Silverman was opened, so none is proposed by number.

## Source issues

- none

## For the human reviewers

- none
