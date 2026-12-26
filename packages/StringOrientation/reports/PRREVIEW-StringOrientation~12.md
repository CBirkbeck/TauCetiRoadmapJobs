# Review of StringOrientation (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `ff00df2`. The change answers the two small corrections of the previous review that concerned this pull request's own text: the *Needs:* line and the prose of S2.3 now cite GeneralizedCohomology G2.5 for Freudenthal's theorem, and the *Needs:* line of S5.5 cites EllipticCohomology E5.5 in place of the whole of Layer 5. Both cited sections state what is used, the repository's reader now records the intended edges, `Suggested.lean` elaborates with only the `sorry` warning, and the dependency and section checks are clean. There is no finding, so the folder is accepted, with two small corrections on untouched text and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README, S5.5, third Check (lines 1157–1159): "the kernel" is false if read as ker σ_*, the kernel the paragraph above it defines

The Check says that integrally "the kernel contains the generator of `Ω₃^String≅ℤ/24`". The paragraph just above defines `ker(σ_*:Ω_*^String→π_*tmf)`, and that kernel does not contain the generator: the composite `S→MString→tmf` is tmf's unit, so σ_* sends ν to the generator of `π₃tmf≅ℤ/24`, as S6.3 uses for the left-framed S³. The Check holds for the kernel of the ℤ[[q]]-valued Witten genus, which kills the torsion class ν; its own parenthesis ("zero genus in dimension 3") points that way. Writing "the kernel of the Witten genus" would settle it.

## C02 — Untouched text: README, References, line 1474: the Cheeger–Simons link points to a copy on a seminar's page

The link goes to a PDF in the notes archive of an MIT seminar (math.mit.edu, juvitop past seminars). That is a third party's copy of the Lecture Notes chapter, not a place the project reads sources from. Cite the work by its publication (Lecture Notes in Mathematics 1167, 1985, as the entry already says) without the link, or link the publisher's page.

## N01 — Untouched text: README, Layers 3 and 5 and the Conventions: 41 lines carry locators that are line numbers of a text extraction

Examples are "mctague-cayley-plane Theorem 1, line 58" (line 1145) and "mctague-tmf-quotient Theorem 1, line 124; Corollary 2, line 146" (lines 1150–1151). A reader holding the arXiv or published text cannot follow them. Where a theorem number is given the line number can simply go; elsewhere the printed page would replace it.

## N02 — Untouched text: README, Layer 2 Dependencies (lines 520–522) and the supplier contracts (line 1389) still write "G2 item 5" and "E5"

S2.3 now cites the Freudenthal theorem as GeneralizedCohomology G2.5, the id its heading carries; the layer's Dependencies paragraph and the contract entry keep the older "G2 item 5", so one section is named in two ways. Writing G2.5 there too (and E5.4, E5.6 for "E5" in the Dependencies) would make them agree.

## N03 — The *Needs:* line of S5.5 writes "S5.2–S5.4", and the repository's reader records S5.2 and S5.4 only

Read with the repository's reader, S5.5 has edges to S4.2, S5.2, S5.4 and EllipticCohomology E5.5, and none to S5.3. Nothing is lost in the order of work, since S5.4 itself needs S5.1–S5.3; "S5.2, S5.3, S5.4" would state the three needs directly. The range was written so on `main`.

## Previous findings

- none: the previous report (of `ff00df2`) had no finding. Its C01 is repaired: line 510–511 reads "GeneralizedCohomology G2.5, G5.0, G5.6", line 465 "G2.5's Freudenthal theorem", and the reader records all three edges. Its C02 is repaired: line 1161 reads "EllipticCohomology E5.5". Its C03, C04 and N01 concern untouched text and stand, as C01, C02 and N01 above.

## Verified sound

| # | Statement | Instances | Values computed on each side | Result |
|---|---|---|---|---|
| 1 | S2.3 (changed): Freudenthal via G2.5 gives `π_(n+3)(Sⁿ)≅π_(n+4)(S^(n+1))` for n≥5 | n=4, 5, 9 | G2.5: iso for i≤2k−2 on (k−1)-connected X; k=n, i=n+3: n=5 gives 8≤8, n=9 gives 12≤16, n=4 gives 7≤6 false; π₇S⁴=ℤ⊕ℤ/12 | Pass |
| 2 | G2.5 states what S2.3 uses | section 2.5 of GeneralizedCohomology read | "general Freudenthal for (k−1)-connected pointed CW spaces, k≥1" stands inside 2.5 (G2.5); its Check on S² : iso at i=2, onto only at i=3 | Pass |
| 3 | S2.3 *Needs:* line as the reader takes it | this head; `ff00df2` | head: G2.5, G5.0, G5.6, E4.S, E5.6, IndexTheory 7.1–7.6, SpinGeometry 4.1, S1.4, S2.1, S2.2; before: no GeneralizedCohomology edge | Pass, repaired |
| 4 | S5.5 (changed): needs E5.5's σ only | E5.5 read at this head | E5.5 constructs the E∞ map `σ:MString→tmf` and its characteristic sequence; reader: E5.5, S4.2, S5.2, S5.4 (before: E5.1–E5.6) | Pass, repaired; N03 |
| 5 | S5.5: `ker σ_*` against I_OP in degree 3 (C01) | ν∈Ω₃^String≅ℤ/24 | σ_*(ν) generates π₃tmf≅ℤ/24, so ker σ_* is 0 there; the ℤ[[q]]-valued genus of ν is 0; I_OP is 0 below degree 16 | C01 |
| 6 | Headline of `Suggested.lean` (cited by the changed S2.3) | n=4, 5, 6 | n+3≤2n−2 ⟺ n≥5; elaborated type `∀ n, 5 ≤ n → Nonempty (π_(n+3)(sphere) ≃* Multiplicative (ZMod 24))`, unchanged | Pass |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | GeneralizedCohomology G2.5 | yes, on main (heading "2.5 Sphere/space comparisons (G2.5)") | yes: Freudenthal for (k−1)-connected CW spaces | changed in this round |
| 2.3 | GeneralizedCohomology G5.0, G5.6 | yes | yes: the quaternionic generator; rational spectral Hurewicz | edge now recorded |
| 2.3 | EllipticCohomology E4.S | yes | yes: the stem-3 computation and ν | |
| 2.3 | EllipticCohomology E5.6 | yes, at this head | yes: `π₁₂S⁹≅π₃S≅ℤ/24` | |
| 2.3 | IndexTheory I7 | yes (Layer 7) | yes: spin applications | unchanged |
| 2.3 | SpinGeometry G4.1 | yes | yes: frame adapters | unchanged |
| 5.5 | EllipticCohomology E5.5 | yes, at this head | yes: the E∞ orientation σ and its genus | changed in this round |

- Scope of the change: it adds no section, no target and no source; three citations are renamed. No layer or item of the README at the merge base is removed or retitled (0 headings removed, 0 added).
- Cross-roadmap citations resolved: 7 rows above; GeneralizedCohomology section 2.5 and EllipticCohomology section 5.5 read at this head; this pull request does not change GeneralizedCohomology, IndexTheory or SpinGeometry.
- Source locators: the changed lines carry none; of the seeded sample only S2.3 and S5.5 fall in the change, and their locators are untouched (N01).
- The pull request's text: its entry for this folder ("a sentence of Scope and ownership that only named a roadmap not used is removed; citations follow EllipticCohomology's new ids, also in `Suggested.lean`") agrees with the head; the one renamed citation of GeneralizedCohomology changes nothing it states.
- Automatic checks: all passed at this head. My runs: the dependency check prints `depcheck: 152 roadmaps, 788 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line; the section check prints `sections: 0 finding(s)` against the merge base.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 52. No `set_option`, no sorry'd data, no definition. The file did not change in this round.
- Filed text: none found.

Overlap check: read TangentialBordism, Orbifolds, EllipticCohomology; EllipticCohomology owns MString, σ and the third stable stem, cited here; this roadmap owns S1.5, S2.2 and S2.3, which TangentialBordism consumes; Orbifolds owns the manifold diffeology consumed in S3.5; nothing else shared.

Source independence: changed passages only; the 6 changed lines are section ids and hold no wording to compare with a source, 0 shared. Largest share mctague-cayley-plane, 12 of about 85 source mentions, as in the previous review. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 5 states McTague's theorem (McTague, *The Cayley plane and String bordism*, 2014) that connected Cayley-plane bundles generate the kernel of the Witten genus away from 6, over the Ando–Hopkins–Rezk orientation that EllipticCohomology owns; S5.5 cites McTague's result that tmf is not a ring-spectrum quotient of MString. Rests on the README's S5.5 and both texts read.

Scope: mainstream mathematics — algebraic topology and differential geometry; headlines in McTague (Geom. Topol. 18, 2014), Waldorf (Trans. AMS 365, 2013), Stolz (Math. Ann. 304, 1996), Zagier (Springer LNM 1326, 1988). Zagier's venue read from its text, Stolz's from the reference list; the two journals recalled, not reopened. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record under `goals/fingerprint-changes/` gives for this folder were not checked.
- The texts behind the untouched locators (Milnor–Stasheff, Stong, Lee, Toda, Borel–Hirzebruch, Stolz) were not reopened: the change does not reach them.
- The journal venues of McTague's and Waldorf's papers were not reopened at the publishers.

## Source issues

- none

## For the human reviewers

- none
