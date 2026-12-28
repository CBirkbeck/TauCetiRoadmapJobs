# Review of QuantumEnvelopingAlgebras (pull request #9797 at 1ca695b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 172 changed lines since `ce70b86`. All 44 distinct new theorem, section and page locators match the sources at their printed numbers. This includes Lentner's printed pages from §6 on, which run one behind the PDF's page count, and the README follows the printed numbers correctly. The new §5.3 Check is true: the substituted generators satisfy every listed relation except the left `F`-module relation, which fails on `1_λF₁F₂`. The clause making `1_λ` common to both generator families is already forced by the `a = b = 0` case of the commutation relations, so recording every changed unit as editorial is correct. No findings, small corrections or format notes, and nothing is left for a human to decide.

## Previous findings

The previous review had no P1 or P2 findings. Its two remarks:

- C01 (Untouched text: §5.3 cited extraction lines for McGerty's Lemma 2.2 and Theorem 2.6): repaired. Line 963 now reads “McGerty2006 Lemma 2.2 (p. 4, after Lusztig1993 §31.1.3)” and line 985 “McGerty2006 Theorem 2.6, p. 5”. Both are correct in arXiv v4.
- N01 (the rank-two counterexample would make a useful §5.3 Check): repaired. The Check at lines 1052–1057 states it, and it is verified below.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.3 new Check, failing relation | `A₁ × A₁`, `R = ℚ(v)`, `i = 1`, `n = 1`, `u = F₂` | left side `1_λT(F₁F₂) = 0` (degree `−(α₁+α₂)`); right side `(1_λF₁)(1_(λ+α₁)F₂) = F₁F₂1_(λ+α₁+α₂) ≠ 0` | relation fails, as claimed | none |
| 5.3 new Check, kept relations | same datum: `i ≠ j` relation, `a = b = 1`; `i = j` relation; `(E₁1_λ)(1_λu′)` with `u′ = F₁F₂` | `E₁1_λT(F₂) = E₁1_λF₂`; `E₁1_λT(F₁) = E₁1_λF₁`; `E₁1_λ·1_λT(F₁F₂) = 0 = E₁1_λT(F₁F₂)`; second family and `(uEᵢ^(n))1_λ` untouched | every other listed relation holds | none |
| 5.3 Check in `A₂`; role of `R ≠ 0` | `A₂` over `ℚ(v)`; the zero ring | degree `−(α₁+α₂)` of `U_A^-` is free on `F₁F₂`, `F₂F₁`; `1_λF₁F₂ ≠ 0` against `0`. Over the zero ring both sides are `0` | holds; hypothesis `R ≠ 0` needed | none |
| 5.3 `1_λ` common to both families | rank one; `A₂` with `a = b = 0` | `E^(0)1_λF^(0)` (first family) `= Σ_(t=0)^0 [⟨λ,h⟩ choose 0] F^(0)1_λE^(0)` = `1_λ` of the second family | already implied, so the clause is editorial | none |
| Conventions: `ℓᵢ` against Lentner's `𝓁ᵢ` (Definition 2.3, p. 6) | `ord ζ = 8, dᵢ = 2`; `ord ζ = 9, dᵢ = 3`; `ord ζ = 6, dᵢ = 1` | Lentner `8/gcd(8,4) = 2`, `9/gcd(9,6) = 3`, `6/gcd(6,2) = 3`; README `4/gcd(4,2) = 2`, `9/gcd(9,3) = 3`, `3/gcd(3,1) = 3` | agree | none |
| 5.4 Lentner2014 Theorem 6.1 and §6, p. 25; end of proof, p. 26 | printed page numbers of v4 | the page holding §6 and the Theorem 6.1 table prints “25”; the proof's closing remark on `ord(q²) > d_α` prints “26” | correct (printed page = PDF page − 1 from §6) | none |
| 5.4 Lentner2014 Theorem 5.4, p. 19 | statement against the old pointer | old pointer was the introduction (p. 3); the statement opens on printed p. 19 | correct and more precise | none |
| 5.4 Checks, table rows | `G₂`, `𝓁 = 9`; `B₂`, `𝓁 = 4` and `𝓁 = 8` | rows: `3 ∣ 𝓁 ≠ 3, 6` gives `G₂`/`G₂`; `B_n`, `𝓁 = 4` gives `A₁^×n`/`C_n`; `4 ∣ 𝓁 ≠ 4` gives `B_n`/`C_n` | match the Checks | none |
| LusztigJAMS1990 locators (1.2, 2.1, 2.2, 3.2, 3.3, 4.2) | journal pagination 257–296 | §1.3 (braid isomorphisms `Tᵢ`) on 261; Proposition 4.1 on 284; Theorem 4.5 and Proposition 4.8 on 287; §6.7 on 294–295 | correct | none |
| McGerty2006 v4 locators (Conventions, 0.3, 1.4, 5.1, 5.3) | printed running heads | Lemma 2.2, Definition 2.4 p. 4; Theorem 2.6, Lemma 2.7 p. 5; Theorem 2.9, Remark 2.10, Lemma 2.11 p. 6; conditions (1)–(2) p. 7 | correct | none |
| HeckenbergerDoubles2010 v2 locators (1.4, 1.5) | printed running heads | §4.1 p. 18; Proposition 4.3 (`η(Eᵢ,Fⱼ) = −δᵢⱼ`) p. 21; Remark 4.4 (`aᵢδᵢⱼ`) p. 22; Definition 4.5, Proposition 4.6 (`EᵢFⱼ − FⱼEᵢ = δᵢⱼ(Kᵢ − Lᵢ)`) p. 23; Proposition 4.14 p. 27 | correct | none |
| GrosKaneda2013 v2 locators (5.2, 7.1, 7.2) | printed running heads | §1.1 (`l` prime to the Cartan entries) p. 1; §§1.2–1.4 p. 2; §6.1 p. 22; (6.4.4) and Lemma 6.8 p. 23 | correct | none |
| Lentner2014 locators in Layers 1–3 | printed page numbers | Theorem 3.3, coproduct of Definition 3.2 p. 11 (definition opens p. 10); Definition 3.4 p. 12; Theorem 3.5, Definition 3.6 p. 13; Theorem 3.8 p. 14 | correct | none |
| AndersenPoloWen1991, AndersenWen1992 locators (4.1, 4.2, 8.2, 3.3) | scan headers `Invent. math. 104, 1–59`; `J. reine angew. Math. 427, 35–50` | §1.20 p. 10, Proposition 1.22 p. 11; AndersenWen1992 §1.2 p. 37 | correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | HopfologicalAlgebra Layer 7 §7.3 | yes, main | yes: bicharacter-braided graded ambient, Nichols algebras, bosonization | *Needs:* line unchanged |
| 1.5 | KacMoody Layer 0 | yes, main | yes: symmetrizable Cartan data and realizations | unchanged |
| 2.1 | KacMoody Layer 2 §2.1 | yes, main | yes: simple reflections, Weyl group as a Coxeter group | unchanged |
| 2.2 | RootSystems Layers 1, 3 and 4 | yes, by RootSystems' table of its former numbering | yes: `TauCeti.inversions`, `TauCeti.matsumoto`, `TauCeti.longestElement` | unchanged |
| 3.3 | ReductiveGroups Layer 9 §9A | yes, main | yes: full-`Y` Kostant form, items 1–5 | unchanged |
| 4.1 | LieHighestWeight Layers 3–6 | yes; former Layer 4 is in its “former layer numbering” table | yes: classification via Tau Ceti, characters in Layer 6 | unchanged |
| 4.2 | ReductiveGroups Layer 9 §9A item 5 and Layer 10 §10B | yes, main | yes: highest-generated lattice; Weyl modules and simple heads | unchanged |
| 4.2 | LieHighestWeight Layers 3–6 | yes, as for 4.1 | yes: the former Layer 5 (complete reducibility) is mapped to `TauCeti.exists_isCompl_of_isKilling` | unchanged |
| 5.1 | KacMoody §0.1 | yes, main | yes: generalized Cartan matrices and symmetrizers | unchanged |
| 5.4 | KacMoody §0.1; HopfologicalAlgebra Layer 7 §7.3 | yes, main | yes: symmetrizers; Yetter–Drinfeld modules and Nichols algebras | unchanged |

- Sources: 76 extraction-line locators removed; the 44 distinct replacements were each checked against the text and its printed page in 7 sources. Lentner's v4 has an unnumbered page-fragment after printed p. 19, so printed numbers run one behind the PDF from there on; the README uses the printed numbers throughout.
- Library: no Lean change. `CartanDatum.braidLength` (a lead of the citation tool) is declared in Suggested.lean. Direct elaboration gives exactly 16 `sorry` warnings and no other diagnostics; earlier signature checks stand.
- Automatic checks: all passed at this head, including the targeted build and the dependency, section and supplier-gap checks. Independent runs give `depcheck: 157 roadmaps, 1026 edges, 0 problem(s)` and `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: 54 units, one roadmap-wide entry, recorded and read as editorial (the Conventions changed, so every fingerprint moved). Units other than 5.3 change locators only. 5.3's shared-`1_λ` clause is already implied, and its Check adds no required statement. Editorial is right.
- Pull request text: title and description match the head. No “line N” remains in the README or the Lean file. The 5.3 Check in the description matches the README. `core = true` is present. Nothing outside the folder changed except the fingerprint record.
- Downstream use: presentation of `R dot U` (5.3), 4 clauses. Generators → 5.3 over `R U^±` of 3.1–3.2. Idempotents → 5.3, shared by both families. Gaussian coefficients → 0.3. Two-sided module relations → 5.3, whose necessity the new Check witnesses. QuantumGroupsAtRootsOfUnity's citations of 5.3 still read correctly.
- Filed text: none found.

Overlap check: read KacMoodyPartII, QuantumGroupsAtRootsOfUnity and GenericQuantumGroupTensorCategories (main and open heads). The change adds no object and drops no id; the modified algebra stays owned by 5.3. The other open pull request changing this folder (#6810) merges cleanly with this one.

Source independence: changed passages only: 2 passages compared (the 5.3 generator clause and the new 5.3 Check) with 1 source, McGerty2006 Lemma 2.2, p. 4; none shared. The Check's witness is the roadmap's own, and the other changed passages are locator numbers. Largest share McGerty2006, 22 of 104 source-key mentions. Arrangement not compared, since no layer was added, removed or reordered.

Research link: 5.3 is Lusztig's quantum Frobenius for the modified form (Lusztig 1993, Chapter 35), rebuilt in the nondivisible case by McGerty (2010) and extended on the halves to all roots of unity by Lentner (2014, Theorem 6.1); QuantumGroupsAtRootsOfUnity uses 5.3's sign comparison. Rests on the README's statement of purpose and on McGerty2006 §2 and Lentner2014 §6.

Scope: mainstream mathematics — the change replaces locators and adds one Check; no target or source added. Headline sources: McGerty, Duke Math. J. 154 (2010), per the earlier Project Euclid check; Lusztig, J. Amer. Math. Soc. 3 (1990), and Andersen–Polo–Wen, Invent. Math. 104 (1991), re-read on the scans' headers; Lusztig, Birkhäuser 1993.

## Filed text

Filed text: none found.

## Not verifiable

- Lusztig1993 and Lusztig1990 are settled as uncertified; no changed locator points into them.
- Page numbers are those of the arXiv versions the References name (McGerty v4, Lentner v4, Gros–Kaneda v2, Heckenberger v2); their numbering was not compared with the journal versions.

## Source issues

- none

## For the human reviewers

- none
