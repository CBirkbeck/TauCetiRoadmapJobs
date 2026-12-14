# Review of AdicCoefficientsAndComparisons (pull request #4629 at 58e8cbd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `279a23c`, with the pull request's title and description read against this head. Accepted: no finding. The one small correction of the previous review is repaired: L2.11 now compares its extension with EtaleCohomologyFoundations §0.8 on every separated finite-type map of qcqs schemes, and its opening sentence claims only the left-completed unbounded and regular-adic extensions. One small correction (the description does not state this change to L2.11) and three format notes carried from the previous review remain, none blocking. Nothing is left for a human to decide.

## C01 — The description does not say that L2.11's comparison target was widened

The description's opening paragraph says "Text is moved, not rewritten, except the *Needs:* paragraphs", with the exceptions listed per roadmap, and the entry for this roadmap lists none for L2.11 beyond the move of `SchemeSupport.adic`. At this head two sentences of L2.11 are rewritten: the `SchemeSupport.restrictUnbounded` item (lines 1320–1321) now makes the identification with §0.8's unbounded operation on every "separated finite-type map of qcqs schemes" where it read "separated finitely presented qcqs map", which enlarges a target (the closed immersion `Spec(A/J) → Spec A` with `J` not finitely generated is now covered), and the opening sentence (lines 1282–1285) no longer lists bounded-below complexes among the extensions.

The entry would gain one sentence, for example: "L2.11's opening sentence names only the left-completed unbounded and regular-adic extensions, and `SchemeSupport.restrictUnbounded` compares with §0.8's unbounded operation on every separated finite-type map of qcqs schemes, not only the finitely presented ones, as the supplier contract already says."

## N01 — L3.5 (line 1505) still names only `L2/scheme-support-extension` as the home of `Rf_!` "for adic coefficients"

The adic `Rf_!` is `SchemeSupport.extendAdic` of L2.11, which the section's *Needs:* line cites. The sentence would read "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension` and, for unbounded and adic coefficients, its extension of `L2/coefficient-and-unbounded-extension`".

## N02 — L2.7's *Target names:* line (line 1161) still lists `cartierBoundary_strictRefinement`

`Suggested.lean` no longer declares it, so the name points at nothing; the line would keep `cartierBoundary_initial` alone, the *In Tau Ceti:* line above it naming the library's declaration.

## N03 — Untouched text: Layer L6's *Needs:* lines and one sentence of L2.11 keep the older citation forms

Layer L6 keeps slug and slash-list citations (`DiamondsAndVStacks:D6/etale-site-comparison`, `§§F.0.1/0.8/F.2.1/F.3`), and line 1317 keeps `§§E1.4/E3.2/E4`. Each names its section unambiguously; the form the other layers use would be easier to search.

## Previous findings

The previous review (of `279a23c`) had no finding. Its remarks, at this head:

- C01 (L2.11 against §0.8) — repaired: "on **every** separated finite-type map of qcqs schemes and coefficient domain where §0.8's conditional unbounded operation and this extension are both defined"; the opening sentence keeps only "left-completed unbounded complexes … and … regular adic coefficients". No new problem introduced.
- N01 — not repaired: line 1505, "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension`". Written again as N01.
- N02 — not repaired: line 1161 still lists `cartierBoundary_strictRefinement`. Written again as N02.
- N03 — not repaired (untouched text). Written again as N03.

## Verified sound

**Adversarial table.**

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| L2.11 `SchemeSupport.restrictUnbounded` (reworded) | `f : Spec(A/J) → Spec A`, `A = 𝔽_p[x₁,x₂,…]`, `J = (xᵢ)`, `𝔽_ℓ`; identity on a non-noetherian qcqs base; empty source | closed immersion: proper, `Rf_! = f_*` exact, amplitude 0, both unbounded functors defined and equal to `f_*`; not finitely presented, now covered. Identity: both the identity. Empty: both 0 | True; domain now equals the supplier contract row's "full overlapping domains" |
| L2.11 opening sentence (reworded) | restriction of `coefficientExtension` to `D⁺`; `Λ = ℤ/ℓⁿ`, `I = 0` | on `D⁺` torsion the functor is L2.10's (§0.8's), so no extension is claimed there; `I = 0`: one level, adic = finite-level | True; agrees with L2.10 and with the API paragraph |
| EtaleCohomologyFoundations §0.8/§F.5, the operation compared with | compactifiable `f`, torsion `Λ`; non-torsion `Λ` | §0.8: `D⁺` with torsion cohomology, any `Λ`, every compactifiable `f`; unbounded `D(X,Λ)` for torsion `Λ` (§F.2.4, §F.5); non-torsion unbounded: not defined, outside "both defined" | Supplier states what the item uses |
| L2.11 Check on the identity map (cites the changed item) | identity on non-noetherian qcqs `X` | finite type and separated, amplitude 0; both operations are the identity on unbounded complexes | Still true under the wider wording |

The rows for the statements the diff does not touch stand as in the previous review, of `279a23c`.

Citations of other roadmaps in the changed section (L2.11), resolved at this head:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| L2.11 | EtaleCohomologyFoundations §§0.8, F.4.2–F.4.3 | yes | yes | §0.8: `properSupports` for every compactifiable map; headings F.4.2, F.4.3 present |
| L2.11 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | headings present; F.2.4 states base change on unbounded `D` for torsion `Λ` |
| L2.11 | EnhancedDerivedSheaves §§E1.3–E1.4, E3.2 | yes | yes | headings present at this head |
| L2.11 | EnhancedDerivedSheaves §E2.3 | yes | yes | Postnikov completion and left completeness |
| L2.11 | EnhancedDerivedSheaves §E4.5 (`coefficientSystemReconstruction`) | yes | yes | heading E4.5 present; unchanged since `279a23c` |
| L2.11 | EnhancedDerivedSheaves §§E4.2, E4.5 (`regularIdeal_quotients`, `perfectCoefficientChange`) | yes | yes | `regularIdeal_quotients` in E4.2 |
| L2.11 | SchemeAndStackFoundations §2.17 | yes | yes | heading present |
| L2.11 | SchemeAndStackFoundations §§0.4, 0.23–0.23a | yes | yes | headings present |

- The diff since `279a23c`: 10 lines, both in L2.11 of the README; `Suggested.lean` unchanged. No layer added, removed or reordered.
- Files changed outside the folder since `279a23c`: all inside other roadmap folders of this pull request (each has its own review). Of those this roadmap cites, only EnhancedDerivedSheaves changed (one *Needs:* line of its Layer E5 and a docstring); the sections cited here keep their headings and content.
- Source locators: the changed passages add none; the seeded sample (§§2.1–2.9) lies in untouched text.
- Library declarations opened at the pin: `TauCeti.Compactification.exists_strict_cartierBoundary` (`TauCeti/AlgebraicGeometry/Compactification/CartierBoundary.lean`), the name the description gives; pins of the manifest are Mathlib `9a422c5`, Tau Ceti `f98bd9c`, as §3 says.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisons/Suggested.lean` gives two `declaration uses sorry` warnings (lines 51 and 76) and nothing else.
- Automatic checks: the worker's run at this head passed every check (one note on the bare `import Mathlib`, not a remark). Dependency check: `depcheck: 26 roadmaps, 114 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The description against the head: the entry for this roadmap (section counts 6, 5, 11, 5, 2, 3; the move to L2.11; L3.5 and L4.2 needing §L2.11; the pins; L2.10 citing §§0.8, F.2.1, F.2.4, F.2.7; the *In Tau Ceti:* lines; the dropped Lean theorem) agrees with the head; the one omission is C01. The title describes the division into sections. Changes outside `TauCetiRoadmap/`: none.

Downstream use: not run (incremental re-review; no headline statement changed).

Overlap check: read EtaleCohomologyFoundations, DiamondSixOperations and ClassicalAdicEtaleCohomology (as in the previous review; §0.8, §F.2.4 and §F.5 of the first read again). Shared object: `Rf_!` for separated finite-type maps of qcqs schemes; owner EtaleCohomologyFoundations §0.8, which L2.10 cites; L2.11 owns the left-completed and regular-adic extensions and now compares on the full overlap. The open pull request #5417 also changes this folder and merges cleanly with this head.

Source independence: changed passages only; 2 passages compared (L2.11's opening sentence and its `SchemeSupport.restrictUnbounded` item) with 1 source ([ECD] proof of Proposition 27.4), none shared: both describe a supplier roadmap's domain. Largest share [ECD], 42 of 81 bracketed locators, as counted before. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers L0–L4 and L6 plan Scholze's adic coefficients and his comparison of schemes with v-sheaves (Scholze 2017, [ECD] §§26–27, Propositions 27.1–27.7); L2's compactification refinements are those the README attributes to Zavyalov (2025) and Boxer–Pilloni (2026). Rests on the README's summary and references and on [ECD] read at §27.

## Not verifiable

- Page numbers of [ECD]: the README cites arXiv v4; the text read in the earlier rounds is v3. Not checked again; no changed passage cites a page.
- The description's figures from `check_sections.py --all`: the script is not in the repository at this head.
- The end of the description, cut in the copy read (within the entry for VectorBundlesAndIsocrystals), was not read.

## Source issues

- none

## For the human reviewers

- none
