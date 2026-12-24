# Review of GeneralAlgebraicKTheoryPartII (pull request #4629 at ff00df2)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 133 lines changed since `70f8b4d`; 20 of them are this pull request's own (two `*In Tau Ceti:*` lines in §4.30b and the citations of EllipticCohomology rewritten to its new section ids), the rest arrive with the merge of `main`. The two new lines are correct at the pin and the rewritten citations name the right sections, but one of them, the *Needs* line of §4.31, is written so that the repository's section tool reads only one of its four EllipticCohomology sections: one finding (P2). There are three small corrections and two format notes, none blocking. The one point for the humans is that the source with the largest share of locators could not be read.

## R01 (P2) — The rewritten *Needs* line of §4.31 loses three of its four EllipticCohomology sections, and six more rewritten lists are in the form the tools drop

The schedule is built from the *Needs* lines, so §4.31 (the Hopkins–Mahowald Thom theorem) is now scheduled as needing only the units spectrum and the J-homomorphism, not the R-lines, the Thom R-modules or their multiplicative structure, which its statement is about. On `main` the same line cites all of Layer 5, so the loss is new with this change.

The line (README line 1065) reads "EllipticCohomology E5.4 (the units spectrum gl₁(R) and the stable J-homomorphism bo→bgl₁(S)), E5.1 (R-lines and BGL₁R), E5.2 (Thom R-modules) and E5.3 (multiplicative Thom R-modules)". I ran the repository's goal graph (`.github/scripts/gen_goals.py`, the closure the section check uses) on this head: the stated edges of §4.31 into EllipticCohomology are `{5.4}` only. In a scratch copy with the line written "EllipticCohomology §§E5.1 (R-lines and BGL₁R), E5.2 (Thom R-modules), E5.3 (multiplicative Thom R-modules) and E5.4 (the units spectrum gl₁(R) and the stable J-homomorphism bo→bgl₁(S))" the edges are `{5.1, 5.2, 5.3, 5.4}`.

The same rewrite left six further lists after a bare opener, with no sign: "EllipticCohomology E5.2 (Thom R-modules) and E5.3" (§4.32, line 1102), "EllipticCohomology E5.1 (R-lines and BGL₁R), E5.2 (Thom R-modules) and E5.3" (Layer 4 Dependencies, line 1362), and "EllipticCohomology E2.2–E2.3 and E2.6" (§6.3 line 1664, Layer 6 Dependencies line 1741, §8.5 line 2082, Layer 8 Dependencies line 2108). These are read today (§6.3 and §8.5 give `{2.2, 2.3, 2.6}`), but an id after the first carries no sign of its own and is dropped as soon as this roadmap has a section of that number. The smallest change is the sign `§§` after the roadmap's name in each of the seven places, with the §4.31 list in the order above; in the scratch copy that gives the edges listed and leaves no list of this pull request's in the bare form. The other bare lists on lines 1362 and 2108 are `main`'s text and need no change here.

## C01 — Untouched text: the README keeps 13 supplier gaps inherited from `main`

They stand in *Needs* lines (for example §6.3, §8.6 and §9.2) and under `## Exact supplier contracts` ("What SchemeKTheoryOperations must provide", "What EllipticCohomology must provide"). The merge base has the same 13 distinct `gap:` tokens and this pull request moves none. For a separate pull request the repair is the same for each: state it as a new section at the end of the named layer of its supplier (or in this roadmap, when the supplier cannot own it) and cite that section.

## C02 — Untouched text: `Suggested.lean` still states the universal property and the topological monoid on its own carrier, without saying how that carrier relates to Tau Ceti's

§4.30b now says that `TauCeti.JamesReducedProduct.lift`, `lift_unique` and `continuousMul` realise the two items on Tau Ceti's carrier (compactly generated refinement of the powers), and that the two carriers agree for Hausdorff CW complexes. `Suggested.lean` is unchanged: `existsUnique_lift` (line 126, for every pointed space) and `continuousMul` (line 147) are stated with `sorry` on the roadmap's Δ-generated carrier, and its module docstring does not mention the library's carrier. Off CW complexes the carriers differ (for a Cantor set the Δ-generated refinement is discrete and the compactly generated one is not), so `existsUnique_lift` is not literally the pinned statement, but an implementer still cannot tell on which carrier the three remaining statements are wanted. For a separate pull request: one sentence in the module docstring naming the intended carrier, or the three remaining statements restated on `TauCeti.JamesReducedProduct` and the two realised ones dropped.

## C03 — The description names the second adder of ReductiveGroups 3A.8 but not those of SchemeAndStackFoundations §§0.32–0.34

This pull request adds SchemeAndStackFoundations §0.32 (G-rings under strict henselization), §0.33 and §0.34. The open pull requests #7685 and #7710 add other sections under the same ids at their heads (#7685: §0.32 "Fibres, the projection formula, ranks and duality…", §0.33, §0.34; #7710: §0.32 "Monomial bases…", §0.33). The second to merge renumbers its addition and its citations. The description says this for ReductiveGroups 3A.8 and #2450 only; a sentence of the same kind for these three ids would complete it. This roadmap cites none of the three.

## N01 — Untouched text: EllipticCohomology's all-height realization is cited in two forms

The lines this pull request rewrote say "E2.6"; the *Needs* lines of §§4.26–4.28, 6.1a, 6.2 and 8.4 and the scope paragraph, which are `main`'s, say "Layer 2, with item 6" or "E2 item 6". Both resolve at this head, since E2.6 keeps its item number; one form throughout would help.

## N02 — Untouched text: locators carry line numbers of text extractions

136 lines have locators of the form "<source id> line N", for example in §4.31 "(thom line 400, §3, Definition 3.1, …)". These point into files a reader does not hold. Each also gives a theorem, section or page, so dropping "line N" loses nothing.

## Previous findings

The previous review (of `70f8b4d`) had no finding (no R item). Its other remarks at this head:

- C01 (inherited gaps) — partly repaired by the merge of `main`: 13 distinct `gap:` tokens remain where there were 21; written again as C01.
- C02 (§4.30b does not name the pinned declarations) — repaired: "*In Tau Ceti:* `TauCeti.JamesReducedProduct.lift` with `TauCeti.JamesReducedProduct.lift_unique`, on Tau Ceti's carrier…" and the line for `continuousMul`. What remains in `Suggested.lean` is C02 above.
- N01 (two citation forms) — partly repaired: the rewritten lines use E5.1–E5.4 and E2.6; the repair introduced R01. The remainder is N01 above.
- N02 (line locators) — not repaired; untouched text; written again as N02.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.30b universal property, new `*In Tau Ceti:*` line | W={w₀}; W={w₀,a} discrete; W a Cantor set | J trivial; J=ℕ discrete on both carriers, lift n↦mⁿ unique; Cantor: Δ-refinement discrete, k-refinement not | line true; its restriction "for a Hausdorff CW complex" is needed and present |
| "both refinements are the CW topology of the product" (hatcher Theorem A.6, p.524) | W=ℝ, k=2; general Hausdorff CW W | (ℝ×ℝ)_c=ℝ×ℝ; CW topology Δ-generated and finer than product ⇒ finer than Δ-refinement ⇒ finer than k-refinement = CW (A.6) | equal; locator and printed page agree (hatcher line 22693) |
| §4.30b cells item, new line for `continuousMul` | W=S⁰; W=[0,1] based at an interior point | J(S⁰)=ℕ discrete, mul continuous; pinned instance asks `T2Space`, `CWComplex univ`, countable cells, nothing of x₀ | "no hypothesis on the basepoint" true at the pin |
| §4.31 *Needs* → EllipticCohomology | graph at head; scratch copy with `§§` | head: edges {5.4}; stated: E5.4, E5.1, E5.2, E5.3; scratch: {5.1, 5.2, 5.3, 5.4} | three edges lost: R01 |
| §6.3, §8.5 *Needs* → E2.2–E2.3 and E2.6 | graph at head; h=1, n=3 | edges {2.2, 2.3, 2.6}; E2.2: π₀=W(𝔽_p)=ℤ_p at h=1; n=3 outside {1,2}, given by E2.6 (every finite height) | read today; bare form: R01 |
| §6.1a (sampled) "E(k) from EllipticCohomology E2.6" | n=1, k=𝔽_p, multiplicative group | E2.6 gives E(k,Γ₀) for perfect k, finite height, with marking; E=KU_p^∧, π₀=ℤ_p, no u_i | citation states what is used |
| §4.26 (sampled) *Needs* | changed line since `70f8b4d` | "EllipticCohomology Layer 2, with item 6": `main`'s text, read as Layer 2 (edges 2.1–2.8) | no change by this pull request |

The rows of the previous review for untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.26 | StableHomotopyKTheoryPartII §§4.4–4.5 | yes, "4.4 Degree-zero power operation", "4.5 The transfer ideal for a prime power operation" | yes | P_p on R⁰(X) for an E∞-ring R and the transfer ideal; `main`'s line |
| §4.26 | EllipticCohomology Layer 2, with item 6 | yes, Layer 2 and "2.6 Morava E-theories at every finite height (E2.6)" | yes | read as Layer 2 (edges 2.1–2.8); `main`'s line |
| §4.26 | BordismFormalGroups Layers 1–3 | yes, Layers 1 (formal-group algebra), 2 (complex orientations), 3 (p-typical and BP) | yes | whole layers; `main`'s line |
| §4.26 | EnhancedDerivedSheaves E0.4, E5:abstract.1–4, E5:presentability.1–3 | yes, eight headings under those ids | yes | limits and stability; algebras and modules; compact generation; `main`'s line |
| §4.27 | EllipticCohomology Layer 2, with item 6 | yes | yes | Morava E at every finite height is E2.6; `main`'s line |
| §4.27 | BordismFormalGroups F6.2–F6.3 | yes, "6.2 Nilpotence and its proof constructions (F6.2)", "6.3 Finite height, periodicity and telescopes (F6.3)" | yes | `main`'s line |
| §4.29 | EllipticCohomology Layer 2, with item 6 | yes | yes | `main`'s line |
| §4.30b | AlgebraicTopology Stage 2, Stage 4, Stage 5 item 1, Stage 8 items 1, 3–5, 9, 11a | yes, Layers 2, 4, 5, 8; its "How to read the build" maps Stage items to §§ | yes | singular homology, CW pairs, Künneth, Hurewicz and Whitehead; `main`'s line |
| §4.30b | DGFloer Layer 1 item 2, Layer 2 items 1–2 | yes, "1.2 Weak equivalences, CW approximation, …", "2.1 Moore paths and loops", "2.2 Hurewicz fibrations, … Moore-path replacement" | yes | `main`'s line |
| §4.31 | StableHomotopyKTheory Layers 3–7 | yes, Layers 3–7 (plus construction through coefficients and completion) | yes | whole layers; `main`'s line |
| §4.31 | BordismFormalGroups F6.1 | yes, "6.1 Spectral Bousfield localization (F6.1)" | yes | `main`'s line |
| §4.31 | EllipticCohomology E5.4 | yes, "5.4 MString, units and the J-homomorphism (E5.4)" | yes | gl₁(R), bgl₁, J: bo→bgl₁(S) |
| §4.31 | EllipticCohomology E5.1, E5.2, E5.3 | yes, "5.1 R-lines and their classifying space", "5.2 Thom R-modules", "5.3 Multiplicative Thom R-modules" | yes | not read by the section tool: R01 |
| §4.32 | EllipticCohomology Layer 5, with the stable J-homomorphism | yes, Layer 5; J in "5.4 MString, units and the J-homomorphism (E5.4)" | yes | `main`'s clause |
| §4.32 | EllipticCohomology E5.2, E5.3 | yes | yes | bare list: R01 |
| §4.32 | BordismFormalGroups F6.3 | yes, "6.3 Finite height, periodicity and telescopes (F6.3)" | yes | `main`'s clause |
| §4.35 | KTheoryLowDegrees §§1.1–1.3 and 13.1 | yes, "1.1 Finite projective presentations", "1.2 Ring K₀ and stable equality", "1.3 Change of ring and Morita normalization", "13.1 Absolute degree-zero and degree-one comparisons" | yes | projective K₀ and its change of ring; arrives with `main` |
| §4.35 | NoncommutativeAndEquivariantIwasawa §2.1 | yes, "2.1 K₀ is insensitive to complete ideals" | yes | I two-sided, R I-adically complete and separated, I⊆Jac(R); a nilpotent ideal satisfies all three; arrives with `main` |
| §4.35 | GeneralAlgebraicKTheory §§3.12–3.14, 6.9, 6.19, 7.1–7.7, 9.8–9.17, 10.1–10.13, 11.15–11.16 | yes, all 37 headings | yes | arrives with `main` |
| Layer 4 Dependencies | EllipticCohomology E5.1–E5.3 | yes | yes | bare list: R01 |
| §6.1a | EllipticCohomology Layer 2, with item 6 (and E2.6 in the statement) | yes, "2.6 Morava E-theories at every finite height (E2.6)" | yes | E(k,Γ₀) for perfect k and finite height, with marking |
| §6.1a | RefinedTraceMethods §6.1 | yes, "6.1 Spherical bases and compatible global lifts"; its unit "Spherical lifts of perfect δ-rings" | yes | S_B flat over S_p^∧ with S_B⊗Hℤ_p≃B; lifts of ring maps, fully faithful; `main`'s line |
| §6.1a | PrismaticCohomology §0.65 | yes, "§0.65 Perfect δ-rings and Witt vectors of perfect rings" | yes | equivalence with perfect 𝔽_p-algebras by W; `main`'s line |
| §6.1a | BordismFormalGroups Layers 1–3 and §F6.2 | yes | yes | `main`'s line |
| §6.1a | EnhancedDerivedSheaves E5:abstract.1–4, E5:presentability.1–3 | yes | yes | `main`'s line |
| §6.2 | EllipticCohomology Layer 2, with item 6 | yes | yes | `main`'s line |
| §6.3 | RefinedTraceMethods §§2.3 and 2.9 | yes, "2.3 Postnikov bounds and the Tate fixpoint lemma", "2.9 TC, its fiber formula and arithmetic completion" | yes | `main`'s clauses |
| §6.3 | EllipticCohomology E2.2–E2.3 and E2.6 | yes, "2.2 Morava E realizations at heights one and two", "2.3 Adams condition and Goerss–Hopkins obstruction theory", "2.6 …" | yes | marking and mapping-space statement are in E2.6; bare list: R01 |
| §6.3 | BordismFormalGroups F1.5, F2.1, F6.4 | yes, "1.5 Height and Lazard's classification (F1.5)", "2.1 Complex orientations and their formal laws (F2.1)", "6.4 Johnson–Wilson classes, smashing and fracture (F6.4)" | yes | arrives with `main` |
| §6.3 | KTheoryFiniteLocalFields §§1.6 and 6.5a | yes, "1.6 Coefficients, algebraic closure and derived completion", "6.5a Periodic étale K-theory and field descent" | partly | the spectral étale descent and strictly henselian detection are the two inherited gaps named on the line: C01 |
| §6.3 | AInfCohomology §AI.7.2 | yes, "AI.7.2 Relative cyclotomic traces" | yes | circle actions, fixed points and Tate constructions; `main`'s clause |
| Layer 6 Dependencies | EllipticCohomology E2.2–E2.3 and E2.6 | yes | yes | bare list: R01 |
| §8.4 | EllipticCohomology Layer 2, with item 6 | yes | yes | E2.6 states the coherent semilinear action of 𝔾(k,Γ₀); `main`'s line |
| §8.4 | GeneralizedCohomology Layer 2 and §G5.1 | yes, Layer 2 and "5.1 Finite spectra and Spanier–Whitehead duality (G5.1)" | yes | `main`'s line |
| §8.5 | RefinedTraceMethods §4.10 | yes, "4.10 K-theory as tensor unit and the Dennis trace" | yes | `main`'s clause |
| §8.5 | GeneralAlgebraicKTheory §§7.1–7.7 | yes | yes | `main`'s clause |
| §8.5 | EllipticCohomology E2.2–E2.3 and E2.6 | yes | yes | bare list: R01 |
| §8.6 | EllipticCohomology Layers 1–4 and 6; Layer 6 item 1; Layer 3 item 1 | yes; Layer 6 item 1 is the K(2)-local level-three comparison at p=2, Layer 3 item 1 gives L_K(2)TMF≃E₂^hG₂₄ at p=3 | partly | the GL₂(𝔽₃)-Galois extension TMF[1/3]→TMF(3) is the inherited gap named on the line: C01 |
| Layer 8 Dependencies | EllipticCohomology E2.2–E2.3 and E2.6 | yes | yes | bare list: R01 |
| §9.2 | SchemeKTheoryOperations §§1.1–2.7, 3.1–3.5, 4.1–4.3, 4.12 and 5.2–5.9 | yes, all headings ("4.12 Distinguished squares and Čech descent", "5.7 Regular blowups and derived exceptional maps", …) | partly | Nisnevich descent of localizing invariants, derived blowup squares and blowup domination are the three inherited gaps named on the line: C01 |
| §9.2 | SchemeAndStackFoundations §0.9 | yes, "0.9 Limits of schemes, Noetherian approximation and spreading out" | yes | arrives with `main` |

- Change since `70f8b4d`: `README.md` (+53 −36), `PROGRESS.md` (+7), `STATUS.md`, `metadata.toml` (`core = true`, from `main`); `Suggested.lean` unchanged. Against the merge base `b25317f` the folder differs in 20 lines of `README.md`, all read.
- Library declarations opened at the pin: 3 (`TauCeti.JamesReducedProduct.lift` and `lift_unique` in `TauCeti/AlgebraicTopology/JamesReducedProduct/Basic.lean`; the instance `continuousMul` in `TopologicalMonoid.lean`), and the carrier's topology instance (coinduced from the compactly generated powers).
- Source locators read: 1 (hatcher Theorem A.6, printed p.524). The seeded targets §4.26 and §6.1a fall in the change only by citation clauses; no locator of the fifteen changed.
- Cross-roadmap citations resolved: 41 rows over the fourteen sections and four Dependencies paragraphs the change since `70f8b4d` touches, each against the cited roadmap at this head; 7 distinct ids (EllipticCohomology E2.2, E2.3, E2.6, E5.1–E5.4) are this pull request's own rewriting, the rest arrive with the merge of `main`.
- Dependency check, my run: `depcheck: 108 roadmaps, 503 edges, 0 problem(s)`. Section check, my run: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GeneralAlgebraicKTheoryPartII/Suggested.lean` gives five `sorry` warnings (lines 126, 137, 147, 157, 175) and nothing else. The file is unchanged, so the `#check` comparison and the one-tactic probe were not repeated.
- Fingerprint record, my run of `.github/scripts/check_fingerprint_changes.py` against the merge base: 2468 sections of 86 roadmaps, 2420 editorial, 48 strengthened, 0 unclassified, 0 problems; this roadmap's entry is 68 sections, editorial, which fits a change of citations and two record lines.
- The pull request's text: "91 READMEs and 15 `Suggested.lean` files" and "2468 sections in 86 roadmaps … 2420 editorial and 48 strengthened" agree with this head; the entry "GeneralAlgebraicKTheoryPartII §4.30b … name what the pin has" and the EllipticCohomology entry (E2.6, E5.1–E5.6) describe this folder's change. One omission: C03.

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods, BordismFormalGroups; nothing shared. The change adds no object. No open pull request changes this folder, and none drops an id this README cites.

Filed text: none found.

Source independence: changed passages only; 2 passages compared with 1 source (hatcher at Theorem A.6), none shared; largest share lmmt, about 92 of 197 locators, not readable (settled as uncertified); arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the headline targets are published results: the purity theorem and Theorem A of Land–Mathew–Meier–Tamme (2024), redshift for Lubin–Tate theories by Yuan (2024) and Burklund–Schlank–Yuan (2022), and the descent and vanishing theorems of Clausen–Mathew–Naumann–Noel (2020, 2024). Rests on the README overview and on yuan and cmnn20 as read in an earlier review.

Scope: mainstream mathematics — purity: Land–Mathew–Meier–Tamme, J. Amer. Math. Soc. 2024 (DOI 10.1090/jams/1043); descent: Clausen–Mathew–Naumann–Noel, J. Eur. Math. Soc. 22 (2020); redshift: Yuan, J. Eur. Math. Soc. 28. Venues verified in Crossref metadata. Algebraic K-theory; no source is the pull request author's.

## Not verifiable

- lmmt, the source with the largest share of the README's locators, is cited by locator only (settled as uncertified).
- The worker's own fingerprint report could not be made; the figures above are from my run of the repository's check, and the kinds of the other 85 roadmaps were not read.
- The seeded targets outside the changed passages were not reread.
- The venue of cmnn24 and of bsy was not looked up (the metadata service refused further requests); neither carries a headline alone.

## Source issues

- none

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators (about 92 of 197) and is cited by locator only (settled as uncertified), so wording and arrangement could not be compared with it.
