# Review of DeligneWeightsAndPurityPartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `88b1f7a`. The change replaces two supplier gaps of §3.4 with citations of the new ClassicalAdicEtaleCohomology sections §5.12 (adapted plurinodal alterations) and §10.6 (relative duality over annuli). I read both against Ito's Theorem 3.3 and the proof of his Lemma 7.1. Each states what §3.4 uses, with hypotheses that cover the use, so there is no finding. Accepted, with three small corrections and three format notes, none blocking: the inherited compact-support gap, an adaptedness interface that §5.12 does not supply, and an unstated merge order with seven open pull requests that rewrite one of the changed lines. One fact about ITO20 is left for the human reviewers.

## C01 — The compact-support nearby-cycle comparison is still a declared gap of ClassicalAdicEtaleCohomology

This gap was already on `main`, and the change keeps it (§3.4, lines 565, 599 and 631; Layer 3 Dependencies, line 708; the contract at line 965). Until it is stated somewhere, the adapted-coefficient and uniform annular targets rest on a statement that no roadmap makes. The pull request's description explains why the drafted unit was withdrawn: completion along the special fibre goes wrong over a non-noetherian valuation ring. The repair is unchanged. Either state the comparison as a new section at the end of the relevant ClassicalAdicEtaleCohomology layer and cite it, or, if the microbial-valuation form is special to Ito's argument, state it in §3.4 as a target (HUB96 Theorem 5.7.8, as proved in ITO20 Theorem 5.3 and Proposition 5.5, pp. 27–30). This does not block.

## C02 — The "supplied adaptedness interface" is not in §5.12

Line 553 opens three bullets with "The supplied adaptedness interface includes the following facts": adaptedness survives shrinking S°, base change (when the opens stay dense) and isomorphism. After the change the supplier is ClassicalAdicEtaleCohomology §5.12, which states the definition and the alteration theorem but none of the three facts. A reader who looks for them there finds nothing. Each fact follows from the definition in a line (smoothness and the étale marking are stable under base change, and a flat f pulls dense opens back to dense opens), so nothing is blocked. Would "The definition of §5.12 gives at once the following facts" do?

## C03 — Seven open pull requests rewrite one of the changed lines, and no merge order is stated

#4186, #4189, #4349, #4355, #4396, #4628 and #4629 all make the same three edits to this README. They change "EtaleCohomologyFoundations §§F.2–F.4.6" to "§§F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6" in the *Needs* lines at 309 and 333. They also change "§§F.2, G.2" to "§§F.2.1–F.2.7, G.2" in the route of the coefficient-uniform alteration (line 575), which this pull request also rewrites. Their version of line 575 still reads "ClassicalAdicEtaleCohomology §5.4, gap:adapted-plurinodal-alteration". A conflict resolution that takes their side would bring the gap back. Say in the description which merges first, and have the second keep both edits on line 575: "ClassicalAdicEtaleCohomology §§5.4, 5.12" and "EtaleCohomologyFoundations §§F.2.1–F.2.7, G.2".

## N01 — "required by §10.6" (line 648) reads as a section of this roadmap; write "ClassicalAdicEtaleCohomology §10.6".

## N02 — "Lemmas 3.5–3.16" (line 575, and the ITO20 entry of the References, line 1004) runs over Definition 3.7, Remark 3.8, Claims 3.14–3.15 and Proposition 3.16 of ITO20; "Definition 3.4 to Proposition 3.16" would name them correctly.

## N03 — The "ITO20 line N" locators, including those in the rewritten lines 551, 575, 648, 658, 967, 969 and 1010, point into a text extraction that no reader has; every one already has its theorem and printed page, so they could be dropped.

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| ClassicalAdicEtaleCohomology §10.6 as used in "Duality in the smooth principal case" (l. 648) | Hypotheses: K algebraically closed (uniform annular statement, l. 631 ✓); radii a<b≤1 (ITO20: ε′<ε≤ε₀≤1 ✓); g a component of the preimage of an annulus in quasi-compact d(X̂): separated, qc ✓ | covers the use; N01 |
| §10.6 formula, twist side | ℙ¹×B(a,b), N=1: j=0: Λ(1) vs Hom(Λ(−1),Λ)=Λ(1); j=2: Λ vs Hom(Λ,Λ)=Λ; j=1: 0 vs 0. N=0, g=id: Λ vs Λ. n=1: 0 vs 0 | agrees; twist on ordinary side as ITO20 l. 2010 |
| §10.6 pseudo-adic clause | ITO20 (3): g′ over D(ε)∩B(ε′,ε), lcc by base change (l. 2036–2040); §10.6 gives g′ over D(b)∩B(a,b) from lcc of Rⁱg_! | covers the use |
| ClassicalAdicEtaleCohomology §5.12 as used in the coefficient-uniform alteration (l. 551, 575) | Hypotheses vs ITO20 Thm 3.3 (l. 412–422): proper surjective, Noetherian excellent integral, geometric generic fibre irreducible, X° dense: identical; conclusion X_d° ⊆ preimage of X°: identical | covers the use |
| §5.12, degenerate case d=0 | Generic fibre finite: S′=X′=X, f′=id (ITO20 l. 423–425; §5.12 Check 1) | consistent |
| Propagation statement (ITO20 Prop. 3.1) in the changed route, S° normal | ℙ¹ over k[[s]], D={0,∞}, L=ℤ/n: R⁰=0, R¹=ℤ/n, R²=ℤ/n(−1), all constant. Normality of X_{i−1}°: not in §5.12 or Thm 3.3; shrink X₀° to its regular locus (open dense, excellent), then smooth over normal ⇒ normal | route closes with the restriction bullet; no remark |
| Adaptedness interface bullets (l. 555–557) | Restriction S°′⊆S°: smooth over S°′, X°∩f⁻¹(S°′) dense (f flat); base change: étale/smooth locus stable, density assumed; read §5.12 text: none of the three stated | true by definition; C02 |
| Scope sentence (l. 909, changed) | "§5.12 … §10.6 … the last with the precise extension specified in the supplier contract below": contract l. 965 still specifies it | true at head |
| Inherited gap, compact-support stalk comparison | README Check: f=id, F=ℤ/3: stalk ℤ/3 = H⁰_c(special fibre, ℤ/3); affine line: H²_c=ℤ/n(−1) both sides | gap remains; C01 |
| Layer 3 Dependencies (l. 708, changed) | Lists §§5.12, 10.6 and one remaining gap; depcheck 0 problems | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4 adapted opens (l. 551) | ClassicalAdicEtaleCohomology §5.4 | yes | yes: plurinodal alteration theorem | unchanged |
| §3.4 adapted opens (l. 551) | ClassicalAdicEtaleCohomology §5.12 | yes, added here | yes: definition and ITO20 Thm 3.3 form | interface bullets not in it (C02) |
| §3.4 coefficient-uniform route (l. 575) | ClassicalAdicEtaleCohomology §5.4 | yes | yes | unchanged |
| §3.4 coefficient-uniform route (l. 575) | ClassicalAdicEtaleCohomology §5.12 | yes, added here | yes | normality arranged by shrinking |
| §3.4 coefficient-uniform route (l. 575) | EtaleCohomologyFoundations §§F.2, G.2 | yes (F.2.1–F.2.7; G.2 `nagataCompactification`) | yes | C03 |
| §3.4 coefficient-uniform route (l. 575) | SchemeAndStackFoundations §§0.9, 4.16 | yes | yes | unchanged |
| §3.4 smooth principal duality (l. 648) | ClassicalAdicEtaleCohomology §10.6 | yes, added here | yes, for g and g′ | N01 |
| §3.4 smooth principal comparison (l. 658) | ClassicalAdicEtaleCohomology §§9.6–9.7, 10.6 | yes | yes | |
| §3.4 smooth principal comparison (l. 658) | ClassicalAdicEtaleCohomology §§1.1–1.5, 8.3–8.5, 10.1–10.4 | yes | as before | unchanged |
| §3.4 smooth principal comparison (l. 658) | SchemeAndStackFoundations §§0.9, 0.23a, 4.11, 4.13, 4.16, 4.19 | yes (`alteration_theorem`, `regularLocus_eq_smoothLocus` present) | yes | unchanged |
| §3.4 smooth principal comparison (l. 658) | EtaleCohomologyFoundations §G.2 | yes | yes | unchanged |
| §3.4 adapted constant coefficients (l. 599) | AdicSpacesPartIII §R2.8 | yes (main and this head; the pull request only inserts lines there) | yes: φ : d(Ẑ) → Z ×_Y d(Ŷ) is an isomorphism for π separated and universally specializing, so for π proper | unchanged |
| §3.4 annular covers, algebraic form (l. 621) | AdicSpacesPartII §§R0.19, R1.3–R1.6 | yes (main and this head; insertions only) | yes: R0.19.1 constructible topology profinite; R1.3 analytification functor; R1.6(ii) proper f gives proper f^ad, so the finite φ analytifies to a proper map | unchanged |

- Previous review (accepted, no finding): nothing to repair. Its one format note, on the `Suggested.lean` docstring's account of Mathlib's `Perfectoid.Tilt`, is in untouched text and stands.
- Source locators read against the text: ITO20 §3.1, Prop. 3.1, Thm 3.3 (pp. 8–9), Thm 2.7, Def. 2.5 (pp. 7–8), Def. 3.4 to Prop. 3.16 (pp. 9–17), Lemmas 7.5–7.7 (pp. 41–44), Lemma 7.1 and its proof (pp. 39, 44–46): 9, all at the printed pages given. None of the 15 seeded targets (§§0.2–4.4) falls in the changed or affected passages.
- Library declarations opened at the pin: Tau Ceti `Module.Baer.zmod_self` (`TauCeti/Algebra/Module/ZMod/Injective.lean`), cited by the new §10.6.
- Cross-roadmap citations resolved: 13 rows above, at this head; ClassicalAdicEtaleCohomology §9.6 states curve duality only, so §10.6 duplicates nothing there.
- Dependency check: `depcheck: 30 roadmaps, 151 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all pass. Notes: one inherited gap (C01). Elaboration of `Suggested.lean` exits 0 with no output; the file is unchanged and declares nothing, so the `#check` comparison and the one-tactic probe have empty inventories.
- Record: no layer, heading or Lean declaration removed, retitled or added; the folder's other files are unchanged.
- Description read against this head: its rows for this roadmap (§§5.12, 10.6 closing two gaps; the compact-support gap kept, with its reason) are accurate; it states no order with the seven conflicting pull requests (C03).

Overlap check: read ClassicalAdicEtaleCohomology (main and this head), AnalyticToricGeometryPartII and EtaleDualityAndPerverseSheavesPartII (main), and, by object, CrystallineCohomologyPartII and SchemeAndStackFoundations §4.18. The adapted plurinodal alteration and relative duality over annuli are owned by ClassicalAdicEtaleCohomology §§5.12, 10.6 and cited here. Other roadmaps use only the plain plurinodal alteration of §5.4. Nothing else is shared.

Source independence: changed passages only; 5 passages compared with 1 source (ITO20 lines 378–425 and 2002–2041), longest shared run 4 words ("is smooth over S°"); largest share ITO20, 98 of 187 source-key mentions, the same at the merge base; the diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: The end theorem is Scholze's weight–monodromy theorem for set-theoretic complete intersections in toric varieties (Scholze, 2012), proved by tilting to Deligne's equal-characteristic theorem (Deligne, 1980). The changed Layer 3 is Ito's uniform neighbourhood theorem (Ito, 2020), written for a mod-ℓ analogue of Scholze's argument. This rests on the README summary and ITO20 Remark 1.3.

## Not verifiable

- HUB96 Corollary 7.5.5, the source of §10.6: settled as uncertified, not reopened; read as used in ITO20, proof of Lemma 7.1, pp. 45–46.
- The description's reason for withdrawing the compact-support unit: that unit is not in this head, so it could not be read.

## Source issues

- none

## For the human reviewers

- ITO20, the source with the largest share of locators (98 of 187 key mentions) and the only source of the changed passages, is cited as arXiv:2008.07794v1 in the References of `TauCetiRoadmap/DeligneWeightsAndPurityPartII/README.md` (line 1004), with no journal reference.
