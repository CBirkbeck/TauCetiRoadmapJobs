# Review of StringOrientation (pull request #4629 at ff00df2)
**Verdict:** accepted

**Summary.** An incremental re-review of the 67 lines changed since `84083f4`. In the README and `Suggested.lean` the change renames eight citations of EllipticCohomology's Layer 5 to the section ids that layer has at this head (E5.4 for MString, E5.5 for the orientation σ, E5.6 for `π₁₂(S⁹)≅π₃S`); each cited section states what is used, the repository's reader turns the two changed *Needs:* lines into the intended edges, `Suggested.lean` elaborates with only the `sorry` warning, and the dependency and section checks are clean. There is no finding, so the folder is accepted, with four small corrections (two on text of this pull request, two on untouched text) and one format note on untouched text, none blocking. Nothing is left for a human to decide.

## C01 — The *Needs:* line of S2.3 names GeneralizedCohomology "G2 item 5, G5.0, G5.6", and the repository's reader takes no edge to GeneralizedCohomology from it

A goal built from S2.3 therefore does not list Freudenthal's theorem among what it needs. I read the *Needs:* lines of this README with the repository's own reader (`gen_goals.Closure(...).stated_edges`): for S2.3 it records edges to EllipticCohomology E4.S and E5.6, IndexTheory Layer 7, SpinGeometry G4.1 and S1.4, S2.1, S2.2, and none to GeneralizedCohomology. The same holds for the README on `main`, so the renaming did not cause it; the words stand on the line this pull request rewrites (lines 510–511). G5.0 and G5.6 are still reached through S2.1 and S2.2; the edge lost outright is the one to the Freudenthal theorem, which GeneralizedCohomology states in its section 2.5 (G2.5). With "GeneralizedCohomology G2.5, G5.0, G5.6" on that line the reader records all three sections (I tried it on a scratch copy; "§§G2.5, G5.0 and G5.6" gives the same). The prose of S2.3 (line 465) could then say "G2.5's Freudenthal theorem" as well, as EllipticCohomology E5.6 does.

## C02 — The *Needs:* line of S5.5 still cites all of EllipticCohomology Layer 5, which now has six sections, while S5.5 uses one

S5.5 takes the orientation σ from E5.5, and its text says so since this change (line 1146). Its *Needs:* line (line 1161) reads "EllipticCohomology Layer 5", which the reader expands to E5.1–E5.6, so S5.5 waits on the surjectivity argument of E5.6 and on the R-line and Thom-module sections E5.1–E5.3, none of which it uses. Nothing is false, since a layer citation reaches every section. Writing "EllipticCohomology E5.5" there would state the need exactly, as the *Needs:* lines of S2.1 and S2.3 now do.

## C03 — Untouched text: README, S5.5, third Check (lines 1157–1159): "the kernel" is false if read as ker σ_*, the kernel the paragraph above it defines

The Check says that integrally "the kernel contains the generator of `Ω₃^String≅ℤ/24`". The paragraph just above defines `ker(σ_*:Ω_*^String→π_*tmf)`, and that kernel does not contain the generator: the composite `S→MString→tmf` is tmf's unit, so σ_* sends ν to the generator of `π₃tmf≅ℤ/24`, as S6.3 uses for the left-framed S³. The Check holds for the kernel of the ℤ[[q]]-valued Witten genus, which kills the torsion class ν; its own parenthesis ("zero genus in dimension 3") points that way. Writing "the kernel of the Witten genus" would settle it.

## C04 — Untouched text: README, References, line 1474: the Cheeger–Simons link points to a copy on a seminar's page

The link goes to a PDF in the notes archive of an MIT seminar (math.mit.edu, juvitop past seminars). That is a third party's copy of the Lecture Notes chapter, not a place the project reads sources from. Cite the work by its publication (Lecture Notes in Mathematics 1167, 1985, as the entry already says) without the link, or link the publisher's page.

## N01 — Untouched text: README, Layers 3 and 5 and the Conventions: 41 lines carry locators that are line numbers of a text extraction

Examples are "mctague-cayley-plane Theorem 1, line 58" (line 1145) and "mctague-tmf-quotient Theorem 1, line 124; Corollary 2, line 146" (lines 1150–1151). A reader holding the arXiv or published text cannot follow them. Where a theorem number is given the line number can simply go; elsewhere the printed page would replace it.

## Previous findings

- none: the previous report (of `84083f4`) had no finding. Its C01 (five citations of one section of EllipticCohomology Layer 5 written as layer citations) is repaired: all five now name E5.4 or E5.6, and the *Needs:* line of S2.1 names E5.4. Its C02, C03 and N01 concern untouched text and stand, as C03, C04 and N01 above.

## Verified sound

| # | Statement | Instances | Values computed on each side | Result |
|---|---|---|---|---|
| 1 | S2.1 (changed): transport E5.4's MString along `BString≃Ω^∞τ_(≥8)ko` | π₄, π₈–π₁₁ | `τ_(≥8)ko`: 0, ℤ, ℤ/2, ℤ/2, 0; BO⟨8⟩: 0, ℤ, π₈O=ℤ/2, ℤ/2, 0; Spin model `τ_(≥4)ko` has π₄=ℤ | Pass |
| 2 | E5.4 at this head states what S2.1 uses | E5.4 read at this head | E∞ Thom spectrum of `bstring→bo→bgl₁S`; comparison with G5.3's `BO⟨8⟩(n)→BO(n)` diagram; E∞ `MString→MSpin`: all three present; E5.1–E5.3 are R-lines and Thom modules | Pass |
| 3 | S2.3 (changed): E5.6's `π₁₂(S⁹)≅π₃S` | n=9; n=4, 5 | 12≤2·9−2=16, stable; E5.6 states `π₁₂S⁹≅π₃S≅ℤ/24` by G2.5 and E4.S; π₈S⁵=ℤ/24, π₇S⁴=ℤ⊕ℤ/12 | Pass |
| 4 | S5.5 (changed): E5.5's σ; `ker σ_*=I_OP` in degree 3 | ν∈Ω₃^String≅ℤ/24 | E5.5 constructs E∞ `σ:MString→tmf`; σ_*(ν) generates π₃tmf≅ℤ/24, kernel 0; I_OP lives in degrees ≥16, so 0 | Pass, both 0 |
| 5 | E5.5 genus normalisation, which S5.5's σ carries | x⁴/4! coefficient at q=0 | log of `x/(e^(x/2)−e^(−x/2))`: −B₄/4=1/120=2G₄(0); the unreciprocated series gives −1/120 | Pass |
| 6 | Headline in `Suggested.lean` (docstring changed) | n=4, 5, 6 | n+3≤2n−2 ⟺ n≥5; π₈S⁵=π₉S⁶=ℤ/24; n=4 excluded; elaborated type `∀ n, 5 ≤ n → Nonempty (π_(n+3)(sphere) ≃* Multiplicative (ZMod 24))`, unchanged | Pass |
| 7 | S2.3 *Needs:* line as the reader takes it (C01) | as written; with "G2.5, G5.0, G5.6" | as written: 0 GeneralizedCohomology edges, E4.S and E5.6 present; rewritten: G2.5, G5.0, G5.6 all recorded | C01 |
| 8 | S2.1 *Needs:* line as the reader takes it | head; README of the merge base | head: E5.4, G3.8, G5.0, G5.3, S1.2, S1.4; base: the same with all six sections of Layer 5 | Pass |

The rows for untouched statements stand as in the previous review, of `84083f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | EllipticCohomology E5.4 | yes, at this head | yes: MString, its G5.3 comparison, the E∞ map to MSpin | this pull request creates the section id |
| 2.1 | GeneralizedCohomology G3.8 | yes, on main | yes: connective covers | |
| 2.1 | GeneralizedCohomology G5.0 | yes | yes: stable Spin classifier, block sum, unit | |
| 2.1 | GeneralizedCohomology G5.3 | yes | yes: Thom spectra from diagrams | |
| 2.3 | EllipticCohomology E4.S | yes | yes: the stem-3 computation and ν | |
| 2.3 | EllipticCohomology E5.6 | yes, at this head | yes: `π₁₂S⁹≅π₃S≅ℤ/24` | |
| 2.3 | GeneralizedCohomology G2 item 5 | yes, as section 2.5 (G2.5) | yes: Freudenthal for (k−1)-connected CW spaces | the reader takes no edge (C01) |
| 2.3 | GeneralizedCohomology G5.0, G5.6 | yes | yes: the quaternionic generator; rational spectral Hurewicz | the reader takes no edge (C01) |
| 2.3 | IndexTheory I7 | yes (Layer 7) | yes: spin applications | unchanged since the previous review |
| 2.3 | SpinGeometry G4.1 | yes | yes: frame adapters | unchanged since the previous review |
| 5.5 | EllipticCohomology E5.5 (in text) | yes, at this head | yes: the E∞ orientation σ and its genus | |
| 5.5 | EllipticCohomology Layer 5 (*Needs:*) | yes | yes (contains E5.5) | C02 |

- Scope of the change: it adds no section, no target and no source. The record: the head has the layers and items of the README at the merge base; none is removed or retitled. The one removed sentence (Scope and ownership) named a roadmap this one does not consume and stated no result of this roadmap.
- Cross-roadmap citations resolved: 12 (table above); EllipticCohomology 5.4, 5.5 and 5.6 read in full at this head; GeneralizedCohomology, IndexTheory and SpinGeometry are as on main.
- Source locators: the changed passages carry none; the sampled S2.1 has no locator to check. The pull request's description of this folder ("a sentence of Scope and ownership that only named a roadmap not used is removed; citations follow EllipticCohomology's new ids, also in `Suggested.lean`") agrees with the head.
- Automatic checks: all passed at this head. My runs: the dependency check prints `depcheck: 113 roadmaps, 508 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line; the section check prints `sections: 0 finding(s)` against the merge base.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 52. No `set_option`, no sorry'd data, no definition.
- `metadata.toml` has `core = true` (algebraic topology), which came in with a merge of main; `PROGRESS.md` and `STATUS.md` changed through the same merges and are generated.
- Filed text: none found.

Overlap check: read TangentialBordism, Orbifolds, EllipticCohomology; EllipticCohomology owns MString, σ and the third stable stem, cited here; this roadmap owns S1.5, S2.2 and S2.3, which TangentialBordism consumes; Orbifolds owns the manifold diffeology consumed in S3.5; nothing else shared.

Source independence: changed passages only; the 8 changed lines are section ids and hold no wording to compare with a source, 0 shared. Largest share mctague-cayley-plane, 12 of about 85 source mentions, as in the previous review. The arrangement was not compared, since no layer is added, removed or reordered.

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
