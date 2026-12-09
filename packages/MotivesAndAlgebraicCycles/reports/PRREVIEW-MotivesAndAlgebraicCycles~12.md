# Review of MotivesAndAlgebraicCycles (pull request #4615 at 64fcdc7)

**Verdict:** accepted

**Summary.** An incremental re-review of the 81 lines changed since `c0e58fc`. The previous report had no finding; its six small corrections and two format notes are all repaired at this head, and the repairs (the extension of `cl_B` to `X` of mixed dimension, the two new Checks of §2.6, the connectedness step of §7.1a, the Bloch–Ogus route for semi-purity) were recomputed and are sound. Accepted, with no finding; one small correction (to the description) and one format note, none blocking. Two things are left to the human reviewers: the Lean repository and the lecture notes named in the References, neither of which could be read here.

## C01 — The description does not say that the README no longer names LefschetzStructures

Since the last head the summary (line 13), Downstream consumers (line 1768), Scope and ownership (line 1789) and the opening of the supplier contracts (line 1802) were reworded so that the consumer is described ("Applications that equip a Weil theory with weak and hard Lefschetz data …") instead of named as "LefschetzStructures, Layer 2 (its §§2.1–2.4)". That is right, since no roadmap of that name is on `main`, in the merge order or among the open roadmap pull requests; but a reader of the description, which lists only §§0.5a, 2.6 and 7.1a and the new suppliers, does not learn that a named consumer left four passages. One sentence would do, for example: "The summary, Downstream consumers, Scope and the supplier contracts now describe the Lefschetz consumer without naming LefschetzStructures, which is not a roadmap; the References gain locators into Bloch–Ogus and Totaro's notes."

## N01 — The nested-support sequence (1.1.1) of Bloch–Ogus is on printed p.183 alone

§0.5a (line 147) gives "(1.1.1), pp.182–183"; p.182 holds the introduction and the category of pairs, and the axiom itself is printed on p.183.

## Questions for the author

- Eight other open pull requests that edit many roadmaps at once (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) are reported as conflicting with this one in `TauCetiRoadmap/MotivesAndAlgebraicCycles/README.md`. Their heads were not available here, so the conflicts were not reproduced. If they are real, is there an agreed order (which side rebases)? A line in the description would settle it.

## Previous findings

The previous report (of `c0e58fc`) had no finding R01, … ; its small corrections and format notes are accounted for here.

- C01 — repaired: §2.6 now reads "For a general smooth separated finite-type `X/ℂ`, apply this construction on the equidimensional open-and-closed piece containing `Z`, take `r` to be its codimension in that piece, and extend the class by zero".
- C02 — repaired: §7.1a, "By §0.5a's semi-purity `N^p`, and with it `Ñ^p`, vanishes … The Hodge-symmetry argument in the first paragraph gives the vanishing of `L^p` there."
- C03 — repaired: §7.1a, "Each piece is a nonempty Zariski-open subset of an irreducible complex component, hence its analytification is connected by ComplexComparisonPartII §C4.5"; §C4.5 is also in the supplier paragraph.
- C04 — repaired: §0.5a cites Bloch–Ogus, Definition (1.3), Lemma (1.4), Lemma (2.1.2), Example (2.3) and (1.1.1), each found at the printed page given (N01 for one page range).
- C05 — repaired: the description now says "Revise §§0.5a, 2.6 and 7.1a … Add supplier contracts for CharacteristicClasses §§C2.1, C2.4 and ComplexKahlerGeometry §§1.2, 6.4".
- C06 — repaired: no passage names LefschetzStructures; the consumer is described instead (C01 of this report asks the description to say so).
- N01 — repaired: the Dependencies paragraphs of Layers 0 and 2 name CharacteristicClasses, ComplexKahlerGeometry and ComplexComparisonPartII with their sections.
- N02 — repaired: §2.6 has the Check "For a point `P` in `ℙ¹`, `⟨cl_B(P), [ℙ¹(ℂ)]⟩ = +1` with the complex orientation."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §0.5a semi-purity by the Bloch–Ogus route: duality (1.3.5) plus the dimension bound of Lemma (2.1.2) | `T` of codimension ≥ `p` in a `d`-fold; point in `ℙ²`; `T=∅` | `H^j_T(M)≅H^BM_{2d-j}(T)`, zero when `2d-j>2(d-p)`, i.e. `j<2p`; point: `H_{4-j}(pt)=0` for `j<4`; 0 | True; the source's lemma is for the étale example, and the README says to rerun its induction on Example (2.3) |
| §0.5a restriction isomorphism from sequence (1.1.1) | `B⊆T`, codimension of `B` ≥ `p+1`; control `B=T` | `H^{2p}_B=H^{2p+1}_B=0` since `2p+1<2(p+1)`; so `H^{2p}_T→H^{2p}_{T∖B}(M∖B)` is bijective. Control: source `ℚ`, target 0 | True |
| §2.6 extension of `cl_B` to mixed dimension | `X=ℙ¹⊔ℙ²`, `Z` a point of `ℙ¹`; `Z` a point of `ℙ²` | `r=1`, class `(h,0)∈H²=ℚ⊕ℚ`; `r=2`, class in `H⁴(X)=0⊕ℚ`, the generator | Well defined: `Z` integral lies in one piece; degree depends on the piece, as stated |
| §2.6 Check, point of `ℙ¹` | Positive Thom class; conjugate orientation as wrong model | `⟨cl_B(P),[ℙ¹]⟩=+1`; `(2πi)cl_B(P)` pairs to `2πi`; the wrong orientation gives `-1` | True; separates the sign |
| §2.6 Check, `ℙ¹⊔ℙ²` | Betti numbers | `H²(ℙ¹)=ℚ`, `H²(ℙ²)=ℚ`, so `H²(X)=ℚ⊕ℚ`; class `(h,0)`, `∫_{ℙ¹}h=1` | True |
| §7.1a vanishing for `i<2p` | `N^p`, `Ñ^p`, `L^p` on `H¹` with `p=1` | `H¹_Y=0` for codimension ≥ 1; `Ñ¹⊆N¹`; types `(a,1-a)` with `1≤a≤0`: none | True, each with its own reason |
| §7.1a degree `2p`, connected pieces | Two lines in `ℙ²` with `p=1`; a nodal cubic | Pieces: two copies of `ℂ`, `H⁰=ℚ²`, two Thom classes; `ℂ^*`, `H⁰=ℚ`, one class | True; connectedness from ComplexComparisonPartII §C4.5 (scheme connected iff analytification connected) |
| Supplier paragraph and Dependencies of Layers 0, 2 | Section ids on `main` | CharacteristicClasses 2.1 (C2.1), 2.4 (C2.4); ComplexKahlerGeometry 1.2, 6.4; ComplexComparisonPartII C-1.1, C4.5, C6.0: present, with the content asked | Resolved |

The rows of the previous review for untouched statements stand as in the previous review, of `c0e58fc`.

- Source locators checked against the text: 6, all in BlochOgus (Definition (1.3), p.184, line 136; Lemma (1.4), p.184, line 153, remarks to p.185; Lemma (2.1.2), p.186, line 227; Example (2.3), p.187, line 256; (1.1.1), p.183, line 100; Theorem 4.2, p.190, line 366). No target of the seeded sample lies in a changed passage; §§0.8 and 7.3 are only mentioned by changed bookkeeping sentences, which agree with them.
- Cross-roadmap citations resolved: 7 section ids on `main`; the name LefschetzStructures occurs on `main` only in this roadmap's own README, so dropping it breaks no citation.
- Library declarations opened: none; no Lean line changed. Elaboration of `TauCetiRoadmap/MotivesAndAlgebraicCycles/Suggested.lean`: four `sorry` warnings (lines 88, 102, 118, 141), nothing else.
- Dependency check: `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Record: no heading, layer or declaration removed or retitled against the merge base; no file changed outside the folder.
- Overlap check: read MotivicEtaleKTheory, SchemeKTheoryOperations, EtaleDualityAndPerverseSheaves; nothing shared (as in the previous review; the change adds no object).
- Source independence: changed passages only; 5 passages compared with 1 source (BlochOgus), none shared; Totaro's notes and the Lean file named in the References could not be read, so the §0.5a paragraphs were not compared with them; no layer added, removed or reordered, so contents were not compared.
- Research link: The Betti cycle class and coniveau filtration are the setting of the Hodge and generalized Hodge conjectures (Grothendieck 1969; Deligne, The Hodge conjecture) and of Arapura–Kang 2005 on functoriality of coniveau; the roadmap's headline results are Jannsen's semisimplicity theorem and Voevodsky's cancellation. Rests on the README and ArapuraKang §1.

## Not verifiable

- B. Totaro, *PCMI notes 1: Chow groups*, §6, pp.9–10 (new reference, cited "see also" in §0.5a): the copy linked is on a host the sources service places in no licence class, so it was not read; the section and pages are unchecked.
- The Formal Conjectures Authors, HodgeConjecture, `HodgeGuide/FundamentalClass.lean`, and the new sentence that the file credits those authors and is under the Apache 2.0 licence: the host is in no licence class, so neither the file nor its licence was read.
- Grothendieck1969, pp.299–303: settled as uncertified.

## Source issues

- none

## For the human reviewers

- Licence: README References names a public Lean repository, `Paul-Lez/HodgeConjecture`, file `HodgeGuide/FundamentalClass.lean`, as a source of the §0.5a construction, and now states that it is credited to The Formal Conjectures Authors under Apache 2.0; neither statement was read here.
- Licence: README References adds B. Totaro, *PCMI notes 1: Chow groups* (July 2024), linked on the Institute for Advanced Study's site, not an author's page or a known open repository; its status could not be classified.
- Not tested: the three paragraphs of §0.5a on the supported fundamental class were not compared for wording with that Lean file or with Totaro's notes.
