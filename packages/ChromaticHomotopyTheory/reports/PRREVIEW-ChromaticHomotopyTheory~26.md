# Review of ChromaticHomotopyTheory (pull request #5314 at c153c4a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 47 lines changed since `081d5ca`. In the README the change respells three *Needs:* lines (§4.2, §5.0, §5.1): EllipticCohomology is now cited by "Layer 1/2/3/6" and "Layer 2 item 6" where it was "E1/E2/E3/E6" and "E2.6"; each new spelling resolves to the same unit of EllipticCohomology at this head, and that unit states what is used. The rest is the generated progress and status files. No finding and no small correction; six format notes, four carried and two new, none blocking. One licence fact is left to the human reviewers, as before.

## N01 — Untouched text: source locators given as line numbers of a text extraction

For example "csy line 1597" in §4.2 and "mm line 1757, line 1764 and line 1801" in §5.1. A reader holding the arXiv or published text cannot resolve them; the theorem and page locators beside each already identify the passage.

## N02 — ModularCurves is cited under two labellings

§5.1's *Needs:* cites ModularCurves §4.3, §3.5 and §5.2, while the Layer 5 Dependencies, Scope and the supplier contract cite the same sections as §§3D, 4C, 5B and 7E–7F. Both resolve through ModularCurves' table of older labels; one spelling throughout would spare the reader the table.

## N03 — Two phrases of §5.0's proof route

"After inverting an integer that bounds the cohomological dimension of the stack": in Mathew–Meier (Lemma 4.15, p.29) the integer is a multiple of the orders of the stabilizers, and inverting it makes the cohomological dimension finite. "A height-n Morava E-theory E_n": n is any bound on the heights occurring, so n=2 for the elliptic stacks; saying so fixes the chart.

## N04 — Scope could say that GeneralAlgebraicKTheoryPartII still asks EllipticCohomology for the affineness statement

The Scope bullet on EllipticCohomology records this for the level-three Galois extension; the same holds for affineness, as the description says. One clause in Scope would say it in the roadmap.

## N05 — EllipticCohomology is now cited under two spellings

The three *Needs:* lines of §4.2, §5.0 and §5.1 say "Layer 2, including Layer 2 item 6", "Layer 1 … Layer 3" and "Layers 1, 3 and 6", while Conventions (line 29), the *Needs:* lines of §4.1 and §4.4 (lines 271 and 351), the Layer 5 Dependencies (line 424), Scope (line 436) and the supplier contract (line 514) keep "E2", "E2.6", "E1–E3" and "E1/E6". Both resolve, since EllipticCohomology's headings read "Layer 2: E2. …" and its own text says "E2.6"; one spelling throughout would be easier to follow.

## N06 — Untouched text: Weierstrass preparation is attributed to BordismFormalGroups Layer 5

§4.2's *Needs:* (line 299) reads "BordismFormalGroups Layers 1, 3 and 5 (p-series, regular residue cofibers and Weierstrass preparation)". Layer 5 there (invariant primes, Landweber exactness, Lubin–Tate deformations) does not state Weierstrass preparation, so a reader who looks for it there finds nothing. The theorem is Mathlib's (`Mathlib/RingTheory/PowerSeries/WeierstrassPreparation.lean`), and the rank form §4.2 uses is Tau Ceti's `PowerSeries.finrank_quotient_eq_toNat_order_map`; naming one of them in the parenthesis would fix the pointer.

## Previous findings

- none — the previous report (at `081d5ca`) raised no finding (no R01) and no small correction.
- Its N01–N04 — not repaired (the README's only changes are the three *Needs:* lines); carried above under the same numbers.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.2 *Needs:* "EllipticCohomology Layer 2, including Layer 2 item 6 (Morava E-theories at every finite height)" | heights n=1, 2, 3 | Layer 2 item 2 realizes Lubin–Tate theories for h∈{1,2} only; item 6 "extend the realization of item 2 to every finite height"; n=3 is covered by item 6 alone | the citation names the unit §4.2 uses for general n; same unit as the former "E2.6" | none |
| §5.0 *Needs:* "Layer 1 … Layer 2 … Layer 3 … E4.A" | each id against EllipticCohomology's headings at this head | "Layer 1: E1. Algebraic moduli…", "Layer 2: E2. Elliptic theories…" (Landweber condition for flat Spec R→M̄_ell), "Layer 3: E3. The elliptic sheaf and global spectra", "E4.A. Algebraic and synthetic descent" | four ids, four headings; subjects as the parentheses say | none |
| §5.1 *Needs:* "Layers 1, 3 and 6 (… Γ(N) sheaves, sections and deck-group descent for all N≥1)" | N=1, N=3 | Layer 6 opening: Γ(N), Γ₁(N), Γ₀(N) problems with the level inverted, descent under deck groups; its GL₂(𝔽₃) case is N=3; N=1 is the trivial cover | resolves; same units as the former "E1/E3/E6" | none |

The rows for the untouched statements (§§3.1, 4.1–4.4, 5.0, 5.1 and the docstring of `Suggested.lean`) stand as in the previous review, of `081d5ca`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2 | EllipticCohomology Layer 2 | yes, "Layer 2: E2. Elliptic theories and local spectral realization" | yes | formerly "E2" |
| §4.2 | EllipticCohomology Layer 2 item 6 | yes, numbered item 6 of Layer 2 | yes: realization at every finite height | formerly "E2.6" |
| §5.0 | EllipticCohomology Layer 1 | yes, "Layer 1: E1. Algebraic moduli and its formal neighbourhoods" | yes | formerly "E1" |
| §5.0 | EllipticCohomology Layer 2 | yes | yes: Landweber exactness for flat charts | formerly "E2" |
| §5.0 | EllipticCohomology Layer 3 | yes, "Layer 3: E3. The elliptic sheaf and global spectra" | yes | formerly "E3" |
| §5.1 | EllipticCohomology Layers 1, 3 and 6 | yes; Layer 6 is "E6. Levels, boundary maps and reusable applications" | yes: level problems with the level inverted, deck-group descent | formerly "E1/E3/E6" |
| §4.2 | GeneralAlgebraicKTheoryPartII §4.4 | yes, "4.4 Ring-spectrum acyclicity comparison" | yes | unchanged wording |
| §4.2 | GeneralAlgebraicKTheoryPartII §4.14 | yes, "4.14 Fiberwise homology comparison" | yes: pointwise left Kan extension of a local system, composed along Y→* | unchanged wording |
| §4.2 | GeneralAlgebraicKTheoryPartII §4.22 | yes, "4.22 Localized norms and Tate spectra" | yes: the norm L_E(X_hG)→X^hG in Sp_E and its cofiber | unchanged wording |
| §4.2 | GeneralAlgebraicKTheoryPartII §4.24 | yes, "4.24 Kuhn's telescopic Tate vanishing" | yes: every finite G, every T(n)-local X, n≥1 | unchanged wording |
| §4.2 | BordismFormalGroups Layers 1, 3 and 5 | yes: "Layer 1: F1. Formal-group algebra…", "Layer 3: F3. p-typical and Brown–Peterson theories", "Layer 5: F5. Exact functors, deformations and elliptic inputs" | p-series (F1) and the p, v_i cofibres building K(n) (F3.3): yes; Weierstrass preparation: not stated in Layer 5 | see N06; the theorem is Mathlib's, so nothing is unowned |
| §4.2 | BordismFormalGroups §F6.2–F6.3 | yes, "6.2 Nilpotence and its proof constructions (F6.2)", "6.3 Finite height, periodicity and telescopes (F6.3)" | yes: MU-smash nilpotence; type as least nonzero height; L_n^f away from finite type-(n+1) spectra | unchanged wording |
| §4.2 | BordismFormalGroups §F6.5 | yes, "6.5 Local group actions and completion comparisons (F6.5)" | yes: norm and Tate cofiber for finite groups, Fun(BG,Sp∞), Cat∞ colimits and Kan extensions | F6.5 says "coherent actions/diagrams" where §4.2 says "local systems" |
| §4.2 | EnhancedDerivedSheaves E3 | yes, "Layer E3: Coherent diagrams, Kan extensions and adjoints" | yes: E3.4 "Coherent mates and Beck–Chevalley transformations" | unchanged wording |
| §4.2 | StableHomotopyKTheory §3.18 | yes, "3.18 The Postnikov tower converges" | yes | unchanged wording |
| §5.0 | EllipticCohomology E4.A | yes, "E4.A. Algebraic and synthetic descent" | yes: constructs the fpqc moduli stack M_FG | unchanged wording |
| §5.0 | BordismFormalGroups F6.4 | yes, "6.4 Johnson–Wilson classes, smashing and fracture (F6.4)" | yes: E-nilpotent spectra and the Hopkins–Ravenel smashing theorem | unchanged wording |
| §5.0 | GeneralAlgebraicKTheoryPartII §1.3 | yes, "1.3 Additive and stable Schwede–Shipley comparison" | yes | unchanged wording |
| §5.0 | EnhancedDerivedSheaves E5:abstract.2 | yes, "E5:abstract.2 Algebras, modules and the monoidal envelope" | yes: its unit "Modules and extension of scalars" | unchanged wording |
| §5.0 | EnhancedDerivedSheaves E5:presentability.1–2 | yes, "E5:presentability.1 Compact generation and Ind-completion", "E5:presentability.2 Presentable categories, their limits and spectra" | yes | unchanged wording |
| §5.0 | GeneralizedCohomology Layer 2 | yes, "Layer 2: A concrete spectral model and represented theories" | yes: G2.2 and G2.4 give spectral rings and their module categories | unchanged wording |
| §5.0 | GeneralizedCohomology §G3.9 | yes, "3.9 Integral localization and derived prime completion (G3.9)" | yes: S⁻¹ of the sphere for a multiplicative set S⊂ℤ | unchanged wording |
| §5.1 | ModularCurves §4.3 | yes, "4.3 Comparison with naive level structures" | yes | see N02 for the second labelling |
| §5.1 | ModularCurves §3.5 | yes, "3.5 Rigidifiers and KM 4.7.0" | yes: naive full level three over ℤ[1/3] with its GL₂(𝔽₃)-action | see N02 |
| §5.1 | ModularCurves §5.2 | yes, "5.2 Full ordered bases and fixed pairing" | yes: the adjugate right GL₂(ℤ/Nℤ)-action | see N02 |

The rows marked "unchanged wording" were opened again at this head: GeneralAlgebraicKTheoryPartII, GeneralizedCohomology and EllipticCohomology in this pull request's folders, BordismFormalGroups, EnhancedDerivedSheaves, StableHomotopyKTheory and ModularCurves as on main.

- Source locators checked against the text: none this round; the diff touches no source locator, and the seeded sample (§§3.1, 4.1–4.4, 5.0, 5.1) is touched only in the three *Needs:* lines.
- Library declarations opened: none; the change names none.
- Cross-roadmap citations resolved: 25 (table above), each against the cited roadmap's README at this head; the resolver reports no name or citation found nowhere.
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `TauCetiRoadmap/ChromaticHomotopyTheory/Suggested.lean` gives no output, exit 0 (the file declares nothing, so no one-tactic probe applies).
- Record of the roadmap: against the merge base no heading removed, one added (§5.0), 6 layers before and after. `PROGRESS.md` and `STATUS.md` changed as generated files.
- Changes outside the pull request's ten roadmap folders, against main: none.
- The pull request's text: the title and the sentences about this folder (two declarations replaced by §5.0, what §5.0 consumes, the docstring item, "E2 item 6" in the table of new units) agree with the head; the respelt citations change nothing they describe.

Overlap check: read GeneralAlgebraicKTheoryPartII (this head), BordismFormalGroups and RefinedTraceMethods as in the previous review; the change adds no object. Owners unchanged: quasicoherent spectral modules and elliptic 0-affineness, this roadmap's §5.0; stable Schwede–Shipley, GeneralAlgebraicKTheoryPartII §1.3. One other open pull request changes this roadmap and merges cleanly with this one; no id cited here is dropped by an open pull request and none is defined only by an open revision.

Source independence: changed passages only; 3 passages (the three *Needs:* lines) compared with 0 sources, since they cite only another roadmap's sections; largest share csy, 25 of 79 keyed locators; arrangement not compared again, since the diff adds no layer.

Research link: Layer 4 states the Carmeli–Schlank–Yanovski theorems on higher semiadditivity (csy 2018, Theorems 5.3.1, 5.3.5, 5.4.4) and the sharp bound of Land–Mathew–Meier–Tamme (lmmt 2020, Remark 2.12); Layer 5 the Mathew–Meier affineness and Galois theorems (mm 2013, Theorems 7.2, 7.6); Part II targets Burklund–Hahn–Levy–Schlank (bhls 2023). Rests on the README's summary and those sources as read.

## Not verifiable

- The description is longer than the text given to this review: what follows its note on EllipticCohomology E2 item 6 and Goerss Theorem 3.6 was not read.
- The description's statements about the nine other folders are left to those folders' reviews.
- hs, greenlees-sadofsky, hesselholt-ku: settled as uncertified, no text to read; no changed line cites them.

## Source issues

- none

## For the human reviewers

- Licence: the References link hs, greenlees-sadofsky and hesselholt-ku to copies in the "otherpapers" folder of Douglas Ravenel's university page; Ravenel is not an author of these, and the manifest records all three as uncertified. Untouched by this change.
