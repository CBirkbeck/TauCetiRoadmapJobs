# Review of GeometricSatakeAndFusionPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `b1afaa5`. The change turns two declared gaps into citations of GeometricSatakeAndFusion §0.41 (compatible Frobenius splitting of `SL_n` and `Sp_2n` Schubert models, used in §2.5) and §0.40 (connected fibres of the Iwahori-to-parahoric admissible projection, used in §7.5). Both supplier sections exist at this head and state what the two routes use, and the three locators (Görtz, Corollary 3.4.4 and Theorem 3.3; Gleason–Lourenço, Lemma 5.2) say what is claimed. No finding. Accepted with five small corrections (two about the change, three about untouched text) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Now that GS0 §0.40 supplies fibre connectedness, §7.5 still lists GS0 §0.38 although no step of its route uses it

An implementer of §7.5 is told to wait for a supplier section that no step of the route uses. The route (line 955) still reads "Demazure resolutions show fibres of the admissible projection connected, all containing the minimal coset representative". That is the proof of GL Lemma 5.2, which GS0 §0.40 now states as its result. GS0 §0.38 supplies the two-step relative-position incidence, its product projection and its fibre, with no connectedness clause, and §7.5 is the only place that cites it: the *Needs:* line (line 959), Layer 7's Dependencies (line 1003) and the sentence on §0.38 in the GeometricSatakeAndFusion contracts (line 1170).

The smallest repair would be to write the route step as "GS0 §0.40 gives connected nonempty fibres of the admissible projection; with the surjectivity above, apply the D11 tube-transfer criterion", and to drop §0.38 (and §0.29 from line 959, where it serves only that step). Alternatively, keep both and say that they are the route by which §0.40 is proved.

## C02 — The description gives no order against the seven open pull requests whose heads conflict with this README

The pull request rewrites the *Needs:* lines of §2.5 (line 375) and §7.5 (line 959). A trial merge of this head with each of #4186, #4189, #4349, #4355, #4396, #4628 and #4629 conflicts in this README: the first five at line 375 (they turn ModularCurves §0G into §0.7), and #4628 and #4629 at lines 375 and 959 (they also rewrite the DiamondsAndVStacksPartII D11 citation). The description names #4628 and #4629 only for AnticyclotomicLocalUnits and FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, and says of the rest that "the new units sit at the ends of layers, away from existing text", which holds for the supplier units and not for this consumer. One sentence would do: "In GeometricSatakeAndFusionPartII the *Needs:* lines of §§2.5 and 7.5 are also rewritten by #4186, #4189, #4349, #4355, #4396, #4628 and #4629; whichever merges later gets `main` merged in and keeps both token changes on each line."

## C03 — Untouched text: `Suggested.lean`, module docstring: "no loop group" is false at the pinned Tau Ceti

The docstring lists the carriers missing at the pins, and a reader who checks the list finds a loop group in the library. The pinned Tau Ceti declares `TauCeti.HopfAlgebra.loopGroup`, the functor `R ↦ G(R((t)))` for an affine group given by a Hopf algebra, with its positive loop group, in `TauCeti/Algebra/AlgebraicGroup/LoopGroup/Basic.lean`. Statability is unaffected: every headline still needs a parahoric group scheme, an affine flag quotient or a Witt or `B_dR` loop space. The smallest repair replaces "no loop group" with "only the equal-characteristic formal loop group `TauCeti.HopfAlgebra.loopGroup`, with no Witt-vector or twisted loop group and no quotient by the positive loop group".

## C04 — Untouched text: README, "From Mathlib" and "From Tau Ceti" (lines 1110 and 1114): the stated pins are not the manifest's

A reader who opens the cited declarations at the stated commits reads another library than the one the roadmap is checked against. The two paragraphs say "Use the pin 1b1ccf4…" and "Use the pin 2fd255d…"; the manifest pins Mathlib at 9a422c5 and Tau Ceti at f98bd9c. The declarations are still in the files named, but the line numbers attached to them drift with every commit. Dropping the commit hashes and the line numbers, and keeping each declaration's name and file, makes the paragraphs true at any pin.

## C05 — Untouched text: README, `## Exact supplier contracts`: 43 supplier gaps remain declared

After this change the README still carries 43 `gap:` tokens with their "must provide" contracts (45 at the merge base; the change closes two). They were on `main` before this pull request and it is not asked to close them. The repair for each, in a separate pull request, is the one applied here to the two it closes: state the statement in the supplier as a new section at the end of its layer and cite it, or state it in this roadmap when it is special to it.

## N01 — The two rewritten contract paragraphs (lines 1184 and 1186) keep line numbers of a text extraction ("GORGL line 643", "GORSP line 352", "GL line 430") that no reader can resolve. The result numbers and printed pages beside them already locate the statements, so the line numbers could go.

## N02 — Untouched text: README throughout: the same `<source id> line N` form stands on more than a hundred lines (for example "KPZ line 440" in Conventions and "GL line 78" in §7.5). For a separate pull request.

## Verified sound

The previous AI review of this head left no finding; its small corrections and format notes are raised again above where they still hold at this head (all do, since the head is unchanged).

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| GS0 §0.41 contract (line 1184) against the §2.5 route | `SL₂`, bound `w=s₀s₁s₀`, `u=s₀s₁`, `v=s₁s₀` | elements below both: 1, s₀, s₁; `X_u∩X_v` = `X_{s₀}∪X_{s₁}`, two P¹ meeting once; §2.5: `x₁=0`, `y₀=0` in P¹×P¹ meet in 1 point | reduced on both sides; supports the route | none |
| Same, degenerate | `SL₁`; §2.5 with d=0 | §0.41: one Schubert model, `Spec k`; §2.5 Check: model `Spec O_F`, special fibre `Spec k` | consistent | none |
| Same, p=2, rank 2 | `Sp₂=SL₂`, p=2 | §0.41 has no restriction on p>0; §2.5 Check `x₁y₀=π_F x₀y₁` at p=2, chart `xy=π_F`, fibre `xy=0` reduced | consistent | none |
| Same, "taken before perfection" | a perfect scheme | perfect ⇒ reduced, so a splitting after perfection says nothing; §0.29 builds finite-dimensional schemes first, §0.41 uses those | contract matches §0.41 | none |
| Locators of line 1184 | GORGL Cor 3.4.4 (GORGL line 643, printed p. 19); GORSP Thm 3.3 (GORSP line 352, printed p. 9) | GORGL: `X_w` normal ⇒ split, all Schubert subvarieties compatibly; GORSP: all normal and compatibly split for `Sp_2r`, argument valid for `SL_n` (GORSP line 218) | jointly support the unconditional claim | none |
| GS0 §0.40 contract (line 1186) against §7.5 | μ=0 | `A_I`, `A_𝒢` both a point; 1 fibre, a point | connected | none |
| Same | split GL₂, μ=(1,0), hyperspecial; README's `(F₀,F₁)↦F₀` | `A_I`: 2 lines, 1 common point; fibre over `[1:0]` = P¹ (contains the common point), over `[0:1]` 1 point | connected; agrees with the §2.5 Check | none |
| Same, wrong model | disjoint union of the two lines | fibre over `[1:0]`: P¹ plus a separate point, 2 components | excluded by §0.40 | none |
| Same, surjectivity | §0.40 vs §7.5 | §0.40 asserts connectedness of nonempty fibres only; §7.5 proves surjectivity (proper, image contains dense generic fibre) | contract's "combines it with the surjectivity proved there" true | none |
| Locator of line 1186 | GL Lemma 5.2 (GL line 430, printed p. 10) | geometric fibres of `A_{I,μ}→A_{G,μ}` connected for an Iwahori dilation; proof by Demazure resolutions and a minimal coset representative | matches | none |
| §0.38 sentence (line 1170) and §7.5 route | GS0 §0.38 API at this head | incidence `(x,z,y)`, projection, fibre; 0 connectedness clauses; 0 steps of §7.5 use it | true, but §0.38 idle | C01 |
| §7.5 statement (affected) | μ=0; GL₂ smooth line model; GL₂ Iwahori node | tube: point (1 component); open disc (1); annulus over `xy=π` (1) | connected | none |
| `Suggested.lean` docstring | Tau Ceti at f98bd9c | `TauCeti.HopfAlgebra.loopGroup` in `LoopGroup/Basic.lean`: points over `LaurentSeries R` | "no loop group" false; statability unaffected | C03 |
| README pins | `lake-manifest.json` | Mathlib 9a422c5 vs stated 1b1ccf4; Tau Ceti f98bd9c vs stated 2fd255d | stale | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | GeometricSatakeAndFusion GS0 §0.41 | yes, at this head (added by this pull request) | yes: compatible splitting of unperfected Iwahori Schubert models, reduced intersections of finite unions | title agrees |
| §2.5 | GeometricSatakeAndFusion GS0 §0.29 | yes | yes: finite-dimensional equal-characteristic Schubert models, Bruhat closure relations | unchanged citation |
| §2.5 | ReductiveGroupsPartII RG2.3 | yes (layer) | yes: parahoric group schemes | unchanged citation |
| §2.5 | ModularCurves §0G | yes: `main` maps Layer 0G to Layer 0.7 in its numbering table | yes | unchanged citation |
| §2.5 | SchemeAndStackFoundations §§0.8, 1.1 | yes | yes: flatness over Dedekind bases; descent | unchanged citation |
| §7.5 | GeometricSatakeAndFusion GS0 §0.40 | yes, at this head (added by this pull request) | yes: connected nonempty geometric fibres of `A_{𝓘,μ}→A_{𝓚,μ}`, `E/ℚ_p` finite, any connected reductive group | title agrees |
| §7.5 | GeometricSatakeAndFusion GS0 §0.38 | yes | states incidence only; no step of §7.5 uses it | C01 |
| §7.5 | GeometricSatakeAndFusion GS0 §0.29 | yes | yes: reduced-word Demazure resolutions | serves only the step §0.40 replaces (C01) |
| §7.5 | GeometricSatakeAndFusion GS4 §4.17 | yes | yes: v-closure model, reduced special fibre `A_{𝓚,μ}`, no tame or minuscule hypothesis | unchanged citation |
| §7.5 | DiamondsAndVStacksPartII D11 | yes (Layers D11a–D11c) | yes: kimberlites, tubes | unchanged citation |

- Downstream use: connected tubes at parahoric level from Iwahori level (§7.5), 4 clauses: surjectivity of `A_(I,μ)→A_(𝒢,μ)` → §7.5's properness step; connected nonempty fibres → GeometricSatakeAndFusion GS0 §0.40; reduction equal to the admissible locus → GS4 §4.17; tube transfer → gap:connected-fibre-tube-transfer (inherited, C05).
- Downstream use: reducedness of `X_I` (§2.5), 3 clauses: lattice conditions as Schubert unions in a common bound → GS0 §0.29; compatible splitting and reduced intersections → GS0 §0.41; descent along `X_I→M_(I,k)` → SchemeAndStackFoundations §§0.8, 1.1.
- Source locators checked against the text: 3 (GORGL Corollary 3.4.4; GORSP Theorem 3.3 with the opening of its §3.1; GL Lemma 5.2), each with its printed page. No target of the seeded sample falls in a changed or affected passage, and the README flags no locator as unverified.
- Library declarations opened at the pins: `TauCeti.HopfAlgebra.loopGroup` (`TauCeti/Algebra/AlgebraicGroup/LoopGroup/Basic.lean`); `Submodule.span` (`Mathlib/LinearAlgebra/Span/Defs.lean`).
- Cross-roadmap citations resolved: 10 (table above). GS0 §§0.40 and 0.41 are defined only by this pull request, which merges them with their citations. The supplier's list of consumers names §7.5 of this roadmap; this README cites nothing that cites it back.
- Dependency check: `depcheck: 34 roadmaps, 163 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Changes outside the folder: none beyond the 22 folders that are this pull request's own.
- Elaboration of `Suggested.lean`: exit 0, no output. The file declares nothing, so there is no headline to probe and no `#check` comparison; the change adds or removes no declaration and no layer or item (0 headings removed, 9 layers kept).
- Record against the merge base: no layer, item or heading removed or retitled; the 7 changed lines are two *Needs:* lines, two Dependencies lines and three contract paragraphs.
- Overlap check: read ShimuraVarietiesPartII, DiamondsAndVStacksPartII and FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (scope and ownership), and SchubertGeometry §5.2 for the splitting calculus; compatible splitting of affine Schubert models is owned by GeometricSatakeAndFusion §0.41 (resting on SchubertGeometry §5.2) and connected fibres of the admissible projection by GeometricSatakeAndFusion §0.40; nothing else shared.
- Source independence: changed passages only: 7 passages (3 contract paragraphs, 4 *Needs:*/Dependencies lines) compared with 3 sources (GORGL, GORSP, GL), none shared beyond standard terms; largest share KPZ, 42 of 186 locators; contents not compared (no layer added, removed or reordered).
- Research link: Layer 7 is the unibranchness theorem of Gleason–Lourenço 2024 (GL Theorem 1.3), and §2.5 the lattice-chain flatness of Görtz 2001 and 2003; both feed the integral Shimura models of Kisin–Pappas 2018 and Kisin–Pappas–Zhou. Rests on the README's summary and the three sources read.
- The pull request's branch has moved past the head reviewed here; the later commit changes two lines of GeometricSatakeAndFusion §§0.40 and 0.41 (equal characteristic named in §0.40; the normality input for `SL_n` cited in §0.41) and nothing in this folder.

## Not verifiable

- none

Automatic checks set aside as false positives: the check for files changed outside the folder, run by hand without the list of the pull request's own folders, flagged ten of the other roadmap folders this pull request changes (consumer roadmaps whose gap tokens become citations inside existing lines); each is the pull request's own and has a review of its own.

## Source issues

- none

## For the human reviewers

- none
