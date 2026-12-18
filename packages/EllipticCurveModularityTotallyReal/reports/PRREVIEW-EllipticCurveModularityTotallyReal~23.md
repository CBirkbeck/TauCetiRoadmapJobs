# Review of EllipticCurveModularityTotallyReal (pull request #7226 at 001a9d7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 32 changed lines since `f50dae0`. Every published case the new **Sources** paragraph names was checked at its locator and against its journal: BCDT01 Theorem A, FLHS15 Theorem 1, DNS20 Theorem 4, Box22 Theorem 1.1 and IIY22 Theorem 1.2. LeHung26 Theorem 1.1 does assume OpenAI26's geometric inputs, and HilbertModularForms §11.3 does take the real quadratic case from FLHS15 Theorem 1. The change is accepted with no finding and three small corrections, none blocking: the sentence on CM curves cites no published source, the BCDT01 entry names no journal, and the sentence on OpenAI26's inputs has two wrong pointers. Nothing is left for a human to decide.

## C01 — The sentence placing CM curves outside the preprints gives no source, and §4.3, which it describes, cites only the two preprints

A reader who wants to check the claim that CM curves do not depend on the preprints finds no published reference. The **Sources** paragraph says CM curves "need only classical complex multiplication and automorphic induction" (line 1401) and gives no locator. The only source line of §4.3 (line 1170) is LeHung26 §5 and OpenAI26 §9.4, both marked unrefereed by this change. OpenAI26 §9.4 (pp.27–28) only sketches the classical argument, and for the main theorem of complex multiplication it cites Shimura–Taniyama (1961). The mathematics is right.

The smallest repair is a published locator after that sentence, or in §4.3's source line. Any one of these would do: the Shimura–Taniyama theorem that OpenAI26 §9.4 rests on, or the Deuring and Silverman (1994, Chapter II, §10) references that the open revision #7218 of this roadmap adds to §4.3.

## C02 — The References entry for BCDT01 names no journal, though the new paragraph cites it as a published proof

The entry (lines 1697–1699) reads "author version … A Check of the endpoint over ℚ". So the reader of the **Sources** paragraph, which counts BCDT01 Theorem A among the published proofs of §4.4, cannot see where it was published. The three entries this change adds all name their journal. Crossref gives J. Amer. Math. Soc. 14 (2001), no. 4, 843–939 (DOI 10.1090/S0894-0347-01-00370-8). Would add "(J. Amer. Math. Soc. 14 (2001), 843–939)" after the title, and "and named in Scope as a published case of §4.4" after "A Check of the endpoint over ℚ".

## C03 — The sentence on OpenAI26's geometric inputs points to a numbering OpenAI26 does not have, and leaves out one imported section that follows it

"That theorem assumes the geometric inputs of OpenAI26 (its Inputs 2.1 and 2.2)" (line 1397) reads most naturally with OpenAI26 as the antecedent of "its". OpenAI26 has no numbered inputs. "Geometric input 2.1" and "Geometric input 2.2" are LeHung26's labels (§2, p.4), for OpenAI26 Lemma 3.1, Propositions 3.3 and 4.2 and Remark 4.3, and for OpenAI26 Theorem 4.5. The same sentence says these inputs "enter here as EllipticCurveModularityImaginaryQuadratic Layers 1–4 and §7.4". But §3.1 (line 952) also imports that roadmap's §7.1 `character_geometric_irreducibility`. That section cites OpenAI Lemma 8.1, and that roadmap's own Sources paragraph counts its Layer 7 as following the preprint. A reader tracing which imported sections rest on OpenAI26 would therefore miss §7.1.

Would read: "(Geometric inputs 2.1 and 2.2 of LeHung26, which are OpenAI26 Lemma 3.1, Propositions 3.3 and 4.2, Remark 4.3 and Theorem 4.5), which enter here as EllipticCurveModularityImaginaryQuadratic Layers 1–4 and §§7.1 and 7.4".

## Previous findings

The previous report reviewed this folder in another pull request (#4629 at 77fcae4). It had no finding, and its three non-blocking remarks stand as follows at this head:

- C01 (supplier gaps inherited from main): repaired on main. No `gap:` token and no "must provide" contract remain.
- C02 (the description of #4629): about another pull request's text, so it does not apply here.
- N01 (locators into line-numbered extractions): repaired on main. No such locator remains.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Sources: §4.4 published for `K = ℚ` (BCDT01, Theorem A) | K = ℚ, d = 1 | BCDT01 line 15: every E/ℚ is modular. Crossref: J. Amer. Math. Soc. 14 (2001), 843–939. README entry: no venue | holds; venue missing from References | C02 |
| real quadratic (FLHS15, Theorem 1) | K = ℚ(√5), d = 2 | FLHS15 line 87, printed p.2: every E over a real quadratic K. Crossref: Invent. Math. 201, 159–206 | holds | none |
| totally real cubic (DNS20, Theorem 4) | K = ℚ(ζ₇)⁺, d = 3 | DNS20 line 69, printed p.2; its §3 treats ℚ(ζ₇)⁺ (line 117). DOI → msp.org: Algebra Number Theory 14 (2020), no. 7, 1791–1800 | holds | none |
| quartic not containing √5 (Box22, Theorem 1.1) | ℚ(ζ₁₅)⁺: degree φ(15)/2 = 4, contains ℚ(ζ₅)⁺ = ℚ(√5) | Box22 line 43, p.1, excludes it, so it stays among the remaining fields. Crossref: Trans. AMS, 2022 | holds | none |
| quintic away from a finite list (IIY22, Theorem 1.2) | pairs (F_i, α_i), i ≤ r; E/F_i with j ≠ α_i, and with j = α_i | IIY22 lines 40–45, p.1: j ≠ α_i modular, j = α_i uncovered; r pairs exclude ≤ r fields. Res. Number Theory 8, Article 82 | holds | none |
| depends on the preprints only for non-CM curves over the remaining fields | non-CM over ℚ(ζ₁₅)⁺; CM `y² = x³ − x` over ℚ(√2) | first: no published case, so it rests on LeHung26. Second: KT = ℚ(ζ₈), classical induction (§4.3) | holds | none |
| LeHung26 Theorem 1.1 assumes OpenAI26's inputs | totally real against CM base | LeHung26 line 86: Inputs 2.1–2.2 for totally real K; Input 4.1 only for CM K. Labels at LeHung26 lines 164 and 170, p.4; none in OpenAI26 | holds; pointer unclear | C03 |
| inputs enter as EMIQ Layers 1–4 and §7.4 | §3.1 *Needs:* (line 952) | EMIQ Layers 1–4 (its lines 756–1337) and §7.4 (line 1904) exist. §7.1 (OpenAI Lemma 8.1) is also used and not listed | incomplete | C03 |
| lifting theorems and seeds published (§§2.3–2.5 from FLHS15) | ℓ = 3, 5 and p > 100 | FLHS15 Thm 3 (p = 3, 5, totally real, line 127), Cor 5.1 (line 411), Lemma 6.1 (number field, line 421); BD14's p = 5 hypothesis removed in FLHS15 §2 | holds | none |
| CM curves need only classical CM and automorphic induction | `y² = x³ − x` over ℚ(√2) | OpenAI26 §9.4, lines 1200–1215: CM (Shimura–Taniyama 1961) plus quadratic induction. README §4.3 locators: LeHung26, OpenAI26 only | mathematics holds; no published locator | C01 |
| HilbertModularForms §11.3 needs only the real quadratic case | §11.3 on main | its text names the real-quadratic existence input, with FLHS15 Theorem 1 as source | holds | none |
| References "Unrefereed." | LeHung26, OpenAI26 | LeHung26 p.1: "Discussion draft"; LeHung26's reference list calls OpenAI26 a manuscript (line 446) | holds | none |
| `three_five_switch` (unchanged) | elaboration | one `sorry` warning, no other message | as in earlier reviews | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, **Sources** | EllipticCurveModularityImaginaryQuadratic Layers 1–4 | yes, at this head (a folder of this pull request) | yes: covers, degenerations, integral marking, the two monodromies in one basis, character systems, lattices | its own Sources paragraph says these follow OpenAI |
| Scope, **Sources** | EllipticCurveModularityImaginaryQuadratic §7.4 | yes, bold label inside §7.3 | yes: `simultaneous_specialization` over an arbitrary number field | §7.1 also used by §3.1 (C03) |
| Scope, **Sources** | HilbertModularForms §11.3 | yes, on main | yes: the real quadratic existence input from FLHS15 Theorem 1 | |

- Source locators checked against the text: 14. These are LeHung26 Theorem 1.1 and Inputs 2.1–2.2; OpenAI26 §9.4 and the five results behind the inputs; FLHS15 Theorems 1–3, Corollary 5.1, Lemma 6.1 and §2; BD14 Théorème 3.2.2; BCDT01 Theorem A; DNS20 Theorem 4; Box22 Theorem 1.1; IIY22 Theorem 1.2. Seven venues were checked through Crossref or a DOI redirect.
- Library declarations opened: none. No changed passage names one, and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: the three rows above, plus EllipticCurveModularityImaginaryQuadratic §7.1 and its Sources paragraph. Three supplier names in the contracts (`GaloisRep.IsOdd`, `GaloisRep.iso_of_frobenius_charpoly_eq`, `TateModule.residualRep`), absent from the pinned libraries, are declared or defined in ArithmeticGaloisRepresentations' README and `Suggested.lean`.
- Record against main: 4 layers, none removed, retitled or added. No heading and no Lean declaration changed: 31 lines added and one line extended by "Unrefereed.". Every changed file lies in one of the three folders the pull request owns.
- Dependency check: `depcheck: 42 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: one `declaration uses sorry` warning (line 66), nothing else.
- Pull request text: the description's entry for this folder agrees with the head. The opening sentence and the title describe the change.
- Other open pull requests on this folder: #7218 (same author: §4.3 locators, a §4.4 Check, consumers, "Outside this roadmap") merges cleanly with this one and does not contradict the new paragraph. #4629 conflicts with it only in other folders, and #5417 merges cleanly.

Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared. The change adds no object, and what this roadmap takes from EllipticCurveModularityImaginaryQuadratic, which owns it, is cited, not restated.

Source independence: changed passages only. 7 passages (the six source-citing sentences of the **Sources** paragraph and the new References annotations) were compared with 7 sources (LeHung26, OpenAI26, FLHS15, BCDT01, DNS20, Box22, IIY22). The longest shared run is a title phrase, "all but finitely many", of 4 words. The largest share is LeHung26, as in earlier reviews. Contents were not compared, since no layer was added, removed or reordered.

Research link: §4.4 is the modularity of elliptic curves over totally real fields. It was proved for real quadratic (Freitas–Le Hung–Siksek 2015), cubic (Derickx–Najman–Siksek 2020), √5-free quartic (Box 2022) and almost all quintic fields (Ishitsuka–Ito–Yoshikawa 2022), and in general by Le Hung's 2026 prime switch on OpenAI's 2026 geometric inputs. Rests on the README's Scope and the sources read.

Scope: mainstream mathematics — §4.4 is published for ℚ, real quadratic, cubic, √5-free quartic and most quintic fields: BCDT01 (J. Amer. Math. Soc. 2001), FLHS15 (Invent. Math. 2015), DNS20 (Algebra Number Theory 2020), Box22 (Trans. AMS 2022), IIY22 (Res. Number Theory 2022), venues via Crossref; the general case adds unrefereed LeHung26, OpenAI26.

## Not verifiable

- Box22's volume 375 and pages 3129–3172: Crossref records the journal and year (Trans. Amer. Math. Soc., DOI 10.1090/tran/8557, 2022) without volume or pages, and the AMS pages refuse automated access.
- Whether the published versions of DNS20, Box22 and IIY22 keep the theorem numbers of the arXiv versions: the README cites the arXiv versions read, and the locators were checked against those.

## Source issues

- none

## For the human reviewers

- none
