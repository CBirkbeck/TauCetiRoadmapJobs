# Review of DeligneWeightsAndPurityPartII (pull request #5304 at 82c775f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `88b1f7a`. The folder is the same text the previous review accepted; the commits since then touch other folders, and of the suppliers cited here only AdicSpacesPartIII, in sections this roadmap does not cite. I read the two new supplier sections again, ClassicalAdicEtaleCohomology §5.12 (adapted plurinodal alterations) and §10.6 (relative duality over annuli), against Ito's Theorem 3.3 and the proof of his Lemma 7.1: each states what §3.4 uses, with hypotheses that cover the use, so there is no finding. Accepted, with three small corrections and three format notes, none blocking and all carried over because the text is unchanged; one fact about ITO20 is left for the human reviewers.

## C01 — The compact-support nearby-cycle comparison is still a declared gap of ClassicalAdicEtaleCohomology

The gap was on `main` and the change keeps it (§3.4, lines 565 and 599; Layer 3 Dependencies, line 708; the contract at line 965). Until some roadmap states it, the adapted-coefficient and uniform annular targets rest on a statement nobody makes. The description gives the reason the drafted unit was withdrawn (its completion along the special fibre is not right over a non-noetherian valuation ring). The repair is the same as before: state the comparison as a new section at the end of the relevant ClassicalAdicEtaleCohomology layer and cite it, or, if the microbial-valuation form is special to Ito's argument, state it in §3.4 as a target (HUB96 Theorem 5.7.8, as proved in ITO20 Theorem 5.3 and Proposition 5.5, pp. 27–30).

## C02 — The "supplied adaptedness interface" is not in §5.12

Line 553 introduces three bullets with "The supplied adaptedness interface includes the following facts" (adaptedness survives shrinking S°, base change with dense opens, and isomorphism). The supplier is now ClassicalAdicEtaleCohomology §5.12, which states the definition and the alteration theorem and none of the three facts, so a reader who looks for them there finds nothing. Each follows from the definition in a line (smoothness and the étale marking are stable under base change; a flat map pulls dense opens back to dense opens). Would "The definition of §5.12 gives at once the following facts" do?

## C03 — Seven open pull requests rewrite one of the changed lines, and the description states no order

#4186, #4189, #4349, #4355, #4396, #4628 and #4629 carry one and the same version of this README at their heads. Against `main` it changes three lines: "EtaleCohomologyFoundations §§F.2–F.4.6" becomes "§§F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6" in the *Needs* lines at 309 and 333, and "§§F.2, G.2" becomes "§§F.2.1–F.2.7, G.2" in the route of the coefficient-uniform alteration (line 575), which this pull request also rewrites. Their line 575 still reads "ClassicalAdicEtaleCohomology §5.4, gap:adapted-plurinodal-alteration", so a conflict resolution that takes their side brings the gap back. Say in the description which merges first, and have the second keep both edits on line 575: "ClassicalAdicEtaleCohomology §§5.4, 5.12" and "EtaleCohomologyFoundations §§F.2.1–F.2.7, G.2".

## N01 — "required by §10.6" (line 648) reads as a section of this roadmap; write "ClassicalAdicEtaleCohomology §10.6".

## N02 — "Lemmas 3.5–3.16" (line 575, and the ITO20 entry of the References, line 1004) runs over Definition 3.7, Remark 3.8, Claims 3.14–3.15 and Proposition 3.16 of ITO20; "Definition 3.4 to Proposition 3.16" names them correctly.

## N03 — The 34 lines carrying "ITO20 line N" locators, among them the rewritten lines 551, 575, 648, 658, 967, 969 and 1010, point into a text extraction no reader holds; each already has its theorem and printed page, so the line numbers could be dropped.

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| ClassicalAdicEtaleCohomology §5.12 as used in the adapted opens and the coefficient-uniform route (l. 551, 575, 967) | Hypotheses vs ITO20 Thm 3.3 (l. 412–422): proper surjective, Noetherian excellent integral, irreducible geometric generic fibre, dense X°: identical; conclusion top open ⊆ preimage of X°: identical | covers the use |
| Adapted nodal curve, definition (l. 967 vs §5.12 vs ITO20 l. 381–385) | Nodal cubic over k: not smooth, adapted to no pair; ℙ¹ with D = 2 points: f⁻¹(S)∖D = X° ✓. D empty, f smooth: X° = f⁻¹(S°) | three texts agree |
| §5.12, d = 0 | Generic fibre finite: S′ = X′ = X, no step (ITO20 l. 423–425); §5.12 Check 1 same | consistent |
| Propagation statement in the changed route (l. 575), S° normal | ℙ¹ over k[[s]], D = {0,∞}, L = ℤ/n: R⁰ = 0, R¹ = ℤ/n, R² = ℤ/n(−1), constant. Normality not in §5.12; shrink X₀° to regular locus, smooth over normal is normal | closes with the restriction bullet (l. 555) |
| ClassicalAdicEtaleCohomology §10.6 as used in the smooth principal duality (l. 648, 658, 969) | K algebraically closed, a < b ≤ 1 (ITO20 ε′ < ε ≤ 1); g a component over B(ε′,ε): smooth, pure dimension N, Rⁱg_! lcc (ITO20 l. 2006–2010) | covers the use; N01 |
| §10.6, twist side | ℙ¹ × B(a,b), N = 1: j = 0: Λ(1) vs Hom(Λ(−1),Λ) = Λ(1); j = 2: Λ vs Hom(Λ,Λ) = Λ; j = 1: 0 vs 0. N = 0, g = id: Λ vs Λ. n = 1: 0 vs 0 | twist on ordinary side, as ITO20 l. 2010 |
| §10.6, pseudo-adic clause | ITO20 l. 2031–2040: g′ over D(ε) ∩ B(ε′,ε), D(ε) = {|T| < ε} closed; lcc of Rʲg′_! by base change. §10.6: D(b) = {|T| < b}, same locus | covers the use |
| Adaptedness interface bullets (l. 555–557) | Shrink S°′ ⊆ S°: smooth over S°′, f⁻¹(S°′)∖D dense (f flat); base change: étale, smooth locus stable, density assumed. §5.12 states none | true by definition; C02 |
| Layer 3 Dependencies (l. 708) and scope sentence (l. 909) | List §§5.12, 10.6 and one remaining contract; l. 965 still holds exactly one "must provide" paragraph | true at head; C01 |
| Inherited gap, compact-support stalk comparison (l. 965) | f = id, F = ℤ/3: stalk ℤ/3 vs H⁰_c(special fibre) = ℤ/3; affine line: H²_c = ℤ/n(−1) on both sides | gap remains; C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4 adapted opens (l. 551) | ClassicalAdicEtaleCohomology §5.4 | yes | yes: plurinodal alteration theorem and presentations | unchanged |
| §3.4 adapted opens (l. 551) | ClassicalAdicEtaleCohomology §5.12 | yes, added by this pull request | yes: definition and the Theorem 3.3 form | interface bullets not in it (C02) |
| §3.4 coefficient-uniform route (l. 575) | ClassicalAdicEtaleCohomology §§5.4, 5.12 | yes | yes | normality arranged by shrinking |
| §3.4 coefficient-uniform route (l. 575) | EtaleCohomologyFoundations §§F.2, G.2 | yes (F.2.1–F.2.7; G.2 Nagata compactification) | yes | C03 |
| §3.4 coefficient-uniform route (l. 575) | SchemeAndStackFoundations §§0.9, 4.16 | yes | yes: Noetherian approximation, alterations | unchanged |
| §3.4 smooth principal duality (l. 648) | ClassicalAdicEtaleCohomology §10.6 | yes, added by this pull request | yes, for g and g′ | N01 |
| §3.4 smooth principal comparison (l. 658) | ClassicalAdicEtaleCohomology §§9.6–9.7, 10.6 | yes | yes | |
| §3.4 smooth principal comparison (l. 658) | SchemeAndStackFoundations §§0.9, 0.23a, 4.11, 4.13, 4.16, 4.19 | yes | yes | unchanged |
| Layer 3 Dependencies (l. 708) | ClassicalAdicEtaleCohomology §§3.2, 4.5, 5.4, 5.12, 8.3–8.5, 9.6–9.7, 10.5, 10.6 | yes, every heading present | yes | one contract left (C01) |
| §3.4, through the Layer 3 Dependencies line (l. 708) | AdicSpacesPartII §§R0.19, R1.3–R1.6 | yes: headings R0.19 (R0.19.1–R0.19.12), R1.3, R1.4, R1.5, R1.6 at this head | yes: spectral and constructible topology, analytification, its compatibilities, properness | unchanged citation; this pull request does not alter these sections |
| §3.4, through the Layer 3 Dependencies line (l. 708) | AdicSpacesPartIII §§R2.3–R2.4, R2.8, R2.10 | yes: headings R2.3, R2.4, R2.8, R2.10 at this head | yes: generic fibres, tubes, formal completion and proper-model comparison, section domains | unchanged citation; the commits since the previous review change AdicSpacesPartIII only outside these sections (R2.14, names, a locator, a reference) |

- Previous review (accepted, no finding): nothing to repair. Its three small corrections and three format notes are not applied (the folder's text is unchanged) and are repeated above.
- Source locators read against the text: ITO20 Definition 2.5 and Theorem 2.7 (pp. 7–8), §3.1 with Proposition 3.1 and Theorem 3.3 (pp. 8–9), the numbering of Definition 3.4 to Proposition 3.16, and the proof of Lemma 7.1 (pp. 45–46; ITO20 lines 2002–2041): 7, all as cited. None of the 15 seeded targets (in §§0.1–4.7) lies in a changed or affected passage: the change alters citations in §3.4 and no statement.
- Library declarations opened at the pin: Tau Ceti `Module.Baer.zmod_self` (`TauCeti/Algebra/Module/ZMod/Injective.lean`), which §10.6 cites.
- Cross-roadmap citations resolved at this head: 10 rows above; every cited heading exists.
- Dependency check: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all pass; one supplier gap inherited from `main` (C01). `Suggested.lean` elaborates with exit 0 and no output; it is unchanged and declares nothing, so the `#check` comparison and the one-tactic probe have nothing to run on.
- Record: no layer, heading or Lean declaration removed, retitled or added; only `README.md` changes in the folder.
- Description read against this head: its rows for this roadmap (§§5.12 and 10.6 closing two gaps; the compact-support gap kept, with its reason) are accurate; it states no order with the seven conflicting pull requests (C03). The seven READMEs were read at their live heads and are identical to one another.

Overlap check: read ClassicalAdicEtaleCohomology (main and this head), AnalyticToricGeometryPartII and EtaleDualityAndPerverseSheavesPartII (main); the adapted plurinodal alteration and relative duality over annuli are owned by ClassicalAdicEtaleCohomology §§5.12 and 10.6 and cited here; nothing else shared.

Source independence: changed passages only; 5 passages compared with 1 source (ITO20 lines 378–425 and 2002–2041), longest shared run 4 words; largest share ITO20, 98 of 187 source-key mentions, the same at the merge base; the diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: The end theorem is Scholze's weight–monodromy theorem for set-theoretic complete intersections in toric varieties (Scholze, 2012), proved by tilting to Deligne's equal-characteristic theorem (Deligne, 1980); the changed Layer 3 is Ito's uniform neighbourhood theorem (Ito, 2020). Rests on the README summary and ITO20 §1.

## Not verifiable

- HUB96 Corollary 7.5.5, the source of §10.6: paywalled and settled as cited by locator; read only as used in ITO20, proof of Lemma 7.1, pp. 45–46.
- The description's reason for withdrawing the compact-support unit: that unit is not in this head, so it could not be read.

## Source issues

- none

## For the human reviewers

- ITO20, the source with the largest share of locators (98 of 187 key mentions) and the only source of the changed passages, is cited as arXiv:2008.07794v1 in the References of `TauCetiRoadmap/DeligneWeightsAndPurityPartII/README.md` (line 1004), with no journal reference.
