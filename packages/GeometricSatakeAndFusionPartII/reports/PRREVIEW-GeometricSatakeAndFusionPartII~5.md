# Review of GeometricSatakeAndFusionPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `b1afaa5`. The change closes two declared gaps by citing GeometricSatakeAndFusion §0.41 (compatible Frobenius splitting of `SL_n` and `Sp_2n` Schubert models) in §2.5 and §0.40 (connected fibres of the Iwahori-to-parahoric admissible projection) in §7.5. Both supplier sections, as they stand at this head, state what those routes use, and their locators (Görtz's Corollary 3.4.4 and Theorem 3.3, Gleason–Lourenço Lemma 5.2) say what is claimed. No finding. Accepted with four small corrections (two about the change, two about untouched text) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Now that GS0 §0.40 supplies fibre connectedness, §7.5 still lists GS0 §0.38 although no step of its route uses it

An implementer of §7.5 sees a supplier section it must wait for although nothing in the route uses it. The route (line 955) still proves fibre connectedness itself ("Demazure resolutions show fibres of the admissible projection connected, all containing the minimal coset representative"). That is the proof of GL Lemma 5.2, which GS0 §0.40 now states as its result. The convolution incidence that GS0 §0.38 supplies enters no step of §7.5, and §7.5 is the only section that cites §0.38: its *Needs:* line (line 959), Layer 7's Dependencies (line 1003) and the sentence on §0.38 in the GeometricSatakeAndFusion contracts (line 1170). The smallest repair would be to write the route step as "GS0 §0.40 gives connected nonempty fibres of the admissible projection; with the surjectivity above, apply the D11 tube-transfer criterion" and to drop §0.38, and §0.29 from line 959, where they serve only that step. Alternatively, keep them and say that they are the route by which §0.40 is proved.

## C02 — The description gives no order against the seven open pull requests that rewrite the same lines of this README

This README cannot merge cleanly in both directions. The pull request rewrites the *Needs:* lines of §2.5 (line 375) and §7.5 (line 959). Pull requests #4186, #4189, #4349, #4355 and #4396 also rewrite line 375 (ModularCurves §0G becomes §0.7), and #4628 and #4629 rewrite lines 375 and 959 (the latter also turns DiamondsAndVStacksPartII D11 into Layers D11a–D11c). The description says only that "the new units sit at the ends of layers, away from existing text". That holds for the supplier units but not for this consumer. The description would add one sentence naming which pull request merges first. The resolution is mechanical: keep both token changes on each line.

## C03 — Untouched text: `Suggested.lean`, module docstring: "no loop group" is false at the pinned Tau Ceti

The docstring lists the carriers missing at the pins, and a reader checking that list finds a loop group in the library. The pinned Tau Ceti declares `TauCeti.HopfAlgebra.loopGroup`, the formal loop group `R ↦ G(R((t)))` of an affine group over a commutative ring, and its positive loop group, in `TauCeti/Algebra/AlgebraicGroup/LoopGroup/Basic.lean`. Statability is unaffected, since every headline still needs a parahoric group scheme, an affine flag quotient or a Witt or `B_dR` loop space. The smallest repair is to replace "no loop group" with "only the equal-characteristic formal loop group `TauCeti.HopfAlgebra.loopGroup`, with no Witt-vector or twisted loop group and no quotient by the positive loop group".

## C04 — Untouched text: README, "From Mathlib" and "From Tau Ceti": the stated pins are no longer the manifest's

A reader who checks the cited declarations at the stated commits checks the wrong library. The paragraphs say "Use the pin 1b1ccf4…" and "Use the pin 2fd255d…", but the manifest now pins Mathlib at 9a422c5 and Tau Ceti at f98bd9c. Every cited declaration still exists in the file named, but the attached line numbers have drifted (for example `Submodule.span` is now at line 48 of `Mathlib/LinearAlgebra/Span/Defs.lean`, not 46). The fix is to drop the commit hashes and the line numbers, keeping each declaration's name and file.

## N01 — The two rewritten GeometricSatakeAndFusion contract paragraphs (lines 1184 and 1186) keep extraction line numbers ("GORGL line 643", "GORSP line 352", "GL line 430") that no reader can resolve. The theorem numbers and printed pages beside them already locate the results, so the line numbers could be dropped.

## N02 — Untouched text: README throughout: the same `<source id> line N` form recurs in about 220 places (for example "KPZ line 440" in Conventions and "GL line 78" in §7.5). That is for a separate pull request.

## Verified sound

The previous AI review of this folder (of the pull request that added it) left no open finding.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| GS0 §0.41 contract (line 1184) against the §2.5 route | `SL₂` affine flag; the two lattice conditions of the GL₂ Iwahori chain as `X_{s₀s₁}`, `X_{s₁s₀}` in the bound `s₀s₁s₀` | elements below both: 1, s₀, s₁; `I_{s₀s₁}+I_{s₁s₀}` cuts `X_{s₀}∪X_{s₁}`, two P¹ meeting once, reduced; matches §2.5's `x₁y₀=0` | supports the route | none |
| Same, degenerate | `SL₁`; §2.5 with d=0 | §0.41: only Schubert model `Spec k`; §2.5 Check: model `Spec O_F`, special fibre `Spec k` | consistent | none |
| Same, p=2 and GSp₂ | `Sp₂=SL₂` at p=2 | §0.41 holds for every p>0, n≥1; §2.5 GSp Check `x₁y₀=π_Fx₀y₁` at p=2, special fibre `xy=0` reduced | consistent | none |
| Same, "taken before perfection" | a perfect scheme | every perfect scheme is reduced, so a splitting after perfection gives §2.5 nothing; contract and §0.41 both specify the unperfected models | correct | none |
| §0.41 locators | GORGL Cor 3.4.4 (GORGL line 643, printed p. 19); GORSP Thm 3.3 (GORSP line 352, p. 9) | GORGL: compatible splitting for normal `X_w` only; GORSP: all Schubert varieties normal and compatibly split, stated for `Sp_{2r}`, "works for SL_n" (GORSP line 218) | unconditional claim supported jointly | none |
| GS0 §0.40 contract (line 1186) against §7.5 | μ=0 | `A_I=A_𝒢` a point; one fibre, a point; surjective | connected | none |
| Same | split GL₂, μ=(1,0), hyperspecial | `A_I`: two P¹ meeting once; `A_𝒢=P¹`; fibre over x₀ is the contracted P¹ containing the meeting point, others points | connected; surjective | none |
| Same, "F/ℚ_p finite" | G=D^×, D quaternion division | no Iwahori O_F-model; Iwahori over O_{F₂}, F₂ unramified quadratic, finite over ℚ_p; geometric fibres unchanged | §0.40 applies after finite unramified base change | none |
| §0.40 locator | GL Lemma 5.2 (GL line 430, printed p. 10) | geometric fibres of `A_{I,μ}→A_{G,μ}` connected for an Iwahori dilation; no surjectivity claimed | matches; "nonempty" harmless | none |
| §0.38 sentence (line 1170) | §0.38 API at this head | two-step incidence, product projection, fibre: no connectedness clause; no §7.5 step uses convolution incidence | true; §0.38 now idle | C01 |
| §7.5 headline (affected) | μ=0; GL₂ hyperspecial; GL₂ Iwahori node | tube a point (1 component); open disc (1); annulus over `xy=π` (1) | connected | none |
| §2.5 sample locators | GORGL Thm 4.5.1, 4.5.3, Cor 4.5.4; KP §2.3.4, (2.3.9); SW Defs 21.6.1, 21.6.8; GORSP §2, Thm 2.1 | printed pp. 35, 37, 37; 157, 158; 199, 200; 3, 4 (GORGL lines 1325, 1406, 1414; KP 1523, 1543; SW 7622, 7685; GORSP 92, 149) | all at stated places | none |
| `Suggested.lean` docstring, carriers | Tau Ceti pin f98bd9c | `TauCeti.HopfAlgebra.loopGroup` (`LoopGroup/Basic.lean:90`): `G(R((t)))` | "no loop group" false; statability unaffected | C03 |
| README pins | manifest | Mathlib 9a422c5 vs 1b1ccf4; Tau Ceti f98bd9c vs 2fd255d; `Submodule.span` at 48, not 46 | stale | C04 |

- Downstream use: §7.5 at parahoric level from Iwahori level, 4 clauses: surjectivity of `A_(I,μ)→A_(𝒢,μ)` → §7.5's own properness step; connected nonempty fibres → GeometricSatakeAndFusion GS0 §0.40; reduction equals admissible locus → GS4 §4.17; tube transfer → gap:connected-fibre-tube-transfer (DiamondsAndVStacksPartII D11).
- Downstream use: reducedness of `X_I` in §2.5, 3 clauses: lattice conditions as Schubert varieties in a common bound → GS0 §0.29; compatible splitting → GS0 §0.41; descent along the smooth surjection `X_I→M_(I,k)` → SchemeAndStackFoundations §§0.8, 1.1.
- Source locators checked against the text: 13 (GORGL 4, GORSP 3, GL 2, KP 2, SW 2).
- Library declarations opened at the pins: 9 (`Submodule.span`, `Algebra.trace`, `Module.Grassmannian`, `Algebra.traceForm_nondegenerate`; `ZariskiTangentSpace`, `Module.Grassmannian.scheme`, `schemeHomEquiv`, `isProper_toSpec`, `TauCeti.HopfAlgebra.loopGroup`).
- Cross-roadmap citations resolved: GS0 §§0.29, 0.38, 0.40, 0.41 at this head (headings agree with the quoted titles; §0.40 and §0.41 are defined only by this pull request, which merges them together); SchubertGeometry §5.2 on main. FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII now cites §§0.5, 1.3, 2.4, 3.1, 3.3, 4.10 and 4.11 of this roadmap; this README cites nothing of it, so there is no cycle.
- Dependency check: `depcheck: 34 roadmaps, 163 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The other changes are confined to the 22 folders the brief names as this pull request's own.
- Elaboration of `Suggested.lean`: exit 0, no output (unchanged; no named declaration, so no `#check` file). Gate re-run: every check passed except the one that flags files changed outside the folder (set aside below).
- Overlap check: read ShimuraVarietiesPartII, DiamondsAndVStacksPartII and FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (scope and ownership), and SchubertGeometry and KacMoody for the two cited objects. Compatible splitting of affine Schubert models is owned by GeometricSatakeAndFusion §0.41 and connected fibres of the Iwahori-to-parahoric projection by §0.40; nothing else is shared.
- Source independence: changed passages only. 7 passages (2 contract paragraphs, the §0.38 sentence, 4 *Needs:*/Dependencies lines) were compared with 3 sources (GORGL, GORSP, GL); no run beyond standard terms is shared. Largest share is KPZ, 35 of 147 theorem-level locators. The arrangement was not compared (no layer was added, removed or reordered).
- Research link: Layer 7 is Gleason–Lourenço 2024 (GL Theorem 1.3) on unibranch local models, and Layer 2's lattice-chain flatness is Görtz 2001/2003 (GORGL Theorem 4.5.3, GORSP Theorem 2.1). Both feed Kisin–Pappas 2018 and Kisin–Pappas–Zhou integral models of Shimura varieties. Rests on the README's summary and the sources read.
- Board note: the plan for this roadmap still declares the two closed gap slugs (gap:algebraic-compatible-schubert-splitting, gap:algebraic-demazure-fibres), which the README no longer declares.

## Not verifiable

- none

Automatic checks set aside as false positives: the check for files changed outside the folder, run by hand without the pull request's own folder list, listed the 22 other roadmap folders this pull request changes; each is the pull request's own and has its own review.

## Source issues

- none

## For the human reviewers

- none
