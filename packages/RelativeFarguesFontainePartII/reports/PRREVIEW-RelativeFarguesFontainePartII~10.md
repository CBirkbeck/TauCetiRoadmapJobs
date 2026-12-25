# Review of RelativeFarguesFontainePartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of 23 changed lines since `279a23c`. The change closes three of the six "must provide" paragraphs of the supplier contracts: the closed infimal-convolution law of §0.4 and the finite étale torsor of a free finite-group quotient of §10.3 are now cited from the pinned Tau Ceti, and the pro-final crystalline thickening is said to be §1.13's own statement. Each cited declaration was opened at the pin and states what the README says of it, with hypotheses that cover the use; §1.13 does make the statement, as its source does. Accepted, with no small correction and two format notes, neither blocking; the three remaining contracts are deferred (D01), and nothing is left for a human to decide.

## N01 — The two new paragraphs of the Tau Ceti contract give line numbers of library files after the declarations' names

In "From Tau Ceti" (lines 2224 and 2226), "(lines 59 and 112)", "(line 62)", "(line 148)", "(line 169)", "(lines 444 and 563)" and "(lines 93, 101, 108)" are correct at the pin and will be wrong after the next commit to those files. The declaration's name and its file identify it; the line numbers could go.

## N02 — Untouched text: "Their specializations" has no clear antecedent in Scope and ownership (line 2198)

"Their specializations supply integral period geometry and Berkovich arithmetic." follows the sentence on §8.4 and the rings B_I, which is not what it is about. It would read correctly placed directly after "…and the analytic-field differential criterion to §11.2 here." For a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- The previous review (at `279a23c`) had no findings (no R-numbered remark). Its C01 (six contract paragraphs) is repaired for three: the paragraphs for CrystallineCohomology, OptimalTransport and SchemeAndStackFoundations are gone and replaced by a citation of §1.13 and of the Tau Ceti contract; the other three are D01. Its N01 concerns untouched text and is carried as N02.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §0.4, L(P star Q)=L(P)+L(Q), against `TauCeti.infLegendre_infConv` | P=Newt(π−[a]), v_F(a)=2; Q=Newt([b]π), v_F(b)=0 | (P star Q)(x)=P(x−1); transform min(2,r)+r; L(P)+L(Q)=min(2,r)+r; at r=1 both 2, at r=3 both 5 | equal | none |
| same, r<0 | same P, Q | L(P)(r)=L(Q)(r)=−∞, sum −∞; P star Q decreasing and finite somewhere, transform −∞ | equal | none |
| same, the proviso "neither identically +∞" | P≡+∞, Q(x)=−x, r=0 | P star Q≡+∞, transform +∞; L(P)(0)+L(Q)(0)=+∞+(−∞)=−∞ in EReal | fails without the proviso, as the README states it | none |
| §0.4 sign convention against `TauCeti.infLegendre` | library body | `⨅ x, P x + r*x`; README: inf_x(P(x)+rx) | same object | none |
| §0.4 closure, against `TauCeti.isGreatest_of_infLegendre_eq_add` | hypotheses read | R convex epigraph, lower semicontinuous, never −∞, transform L(P)+L(Q) ⇒ greatest such S ≤ P star Q | as the README says | none |
| §10.3, freeness condition of the Tau Ceti contract, both directions | A=F×F, g the swap; A=ℤ[i], g conjugation | swap: g·(1,0)−(1,0)=(−1,1), a unit, so unit ideal; no geometric point fixed. ℤ[i]: g·(x+yi)−(x+yi)=−2yi, ideal (2)≠(1); the point at (1+i) is fixed | condition ⇔ no fixed geometric point, as stated | none |
| §10.3, the stated equivalence, proof read | prime p ⊇ {g·a−a} | then g·p=p and g is trivial on A/p, so A→κ(p)^alg is fixed; conversely x∘g=x gives x(g·a−a)=0 | both directions hold | none |
| §10.3 use of the contract | Gal(L/F) on X_(L,E) | closed point: stabilizer faithful on residue field, so no g≠1 fixes a geometric point; generic point: g≠1 moves some function | hypothesis of `…_of_free` met on invariant affine charts | none |
| §1.13 "own statement" | README §1.13 against FF17 §1.10.3 | README: pro-final p-adic PD thickening computing degree-zero crystalline sections; source: final pro-object of Cris(O_F/a_ρ over ℤ_p), equal to H⁰ | stated, with E=ℚ_p and ρ∈|F×| as in the source | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 | TauCetiRoadmap.OptimalTransport Layer 5(1)–(2) | yes, Layer 5, §5.1 "Convex duality on dual pairs" | yes: proper EReal convex functions, conjugates, Fenchel–Moreau | citation unchanged; the convolution law no longer asked of it |
| §0.4 | TauCetiRoadmap.NewtonPolygons §§0.1–0.6 | yes | yes | citation unchanged |
| §10.3 | TauCetiRoadmap.SchemeAndStackFoundations §1.23 | yes, "1.23 Moduli functors, fine and coarse moduli spaces, Keel–Mori, tame stacks" | yes: the coarse quotient of a finite group acting on an affine scheme by the invariants | the torsor statement now comes from Tau Ceti |
| §1.13 | TauCetiRoadmap.CrystallineCohomology §CR.1.1 | yes, "CR.1.1 PD schemes and crystalline sites" | yes | citation unchanged |
| §1.13 | TauCetiRoadmap.DerivedDeRhamCohomology §§PD.1–PD.2 and PD.4–PD.7 | yes, six headings | yes | citation unchanged |

- Library declarations opened at the pin: 9. `TauCeti.infConv` and `TauCeti.fenchelConjugate_infConv` (`TauCeti/Analysis/Convex/InfimalConvolution.lean`, lines 59, 112); `TauCeti.infLegendre`, `TauCeti.infLegendre_infConv`, `TauCeti.isGreatest_of_infLegendre_eq_add` (`TauCeti/Analysis/Convex/InfLegendre.lean`, lines 62, 148, 169); `TauCeti.InvariantQuotient.quotient`, `.projection` (`…/Glued/Basic.lean`, lines 444, 563; integral, surjective and `existsUnique_projection_comp_eq` also read); `.etale_projection_of_free`, `.isFinite_projection_of_free`, `.isPullback_projection_of_free` (`…/Glued/Fppf.lean`, lines 93, 101, 108). Every sentence of the two new contract paragraphs agrees with them; no invertible-order hypothesis occurs.
- Source locators checked against the text: 3 (FF17 §1.5.1, FF17 lines 2748–2774; §1.10.3, lines 3924–3940, printed pp. 93–94; Proposition 7.6.1, line 10896). No seeded-sample target lies in a passage changed since `279a23c`.
- Cross-roadmap citations resolved: 5 rows above. "Below" in §10.3 and "above" in the OptimalTransport and SchemeAndStackFoundations paragraphs point the right way.
- `metadata.toml`: `core = true` after `topic = "math.NT"`; correct for a number-theory roadmap, and it is `main`'s line (the pull request does not change the file against its merge base).
- The description's entry ("RelativeFarguesFontainePartII: three of six. The pro-final crystalline thickening is §1.13's own statement; infimal convolution and the finite étale torsor of a free finite-group quotient are cited from the pinned Tau Ceti") is true at this head; the citations of VectorBundlesAndIsocrystals §§3.2 and 4.2 in §§6.1 and 10.6 fall under its paragraph on citations.
- Dependency check: `depcheck: 125 roadmaps, 573 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed; the bare `import Mathlib` note raises no remark. Elaboration of `Suggested.lean`: four `sorry` warnings (lines 66, 74, 96, 111), nothing else; the file is unchanged.
- Change against `main`: 28 lines of the README, no heading, layer or declaration removed. One other open pull request changes this folder and merges cleanly; no cited id is dropped, and this folder cites none of the ids two pull requests add.
- Filed text: none found.

Overlap check: read RelativeFarguesFontaine, VectorBundlesAndIsocrystals, PadicHodgeTheory; nothing shared by the changed passages. The infimal convolution and the free finite-group quotient are the pinned Tau Ceti's and are cited, not restated.

Source independence: changed passages only; 3 passages compared (the two new Tau Ceti paragraphs and the sentence on §1.13) with 1 source (FF17 §§1.5.1, 1.10.3, 7.6), none shared; largest share FF17; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 0–10 are the function theory of the curve of Fargues–Fontaine (2017), on which the classification of vector bundles and p-adic Hodge theory on the curve rest; Layer 11 states results of Kedlaya–Temkin (2016), Berger (2008) and Poonen (1993). Rests on the README's References.

Scope: mainstream mathematics — p-adic Hodge theory. Fargues–Fontaine, Astérisque 406 (SMF, 2018), as the README and the pinned library's reference give it (text read: the authors' 2017 copy); Berger, Algebra & Number Theory 2 (2008), and Poonen, L'Enseignement Math. 39 (1993), read from the texts; Kedlaya–Temkin read as arXiv 1506.00742v6. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record for this folder: the worker's fingerprint report could not be made at this head, so they were not checked.
- FF17's published numbering (Astérisque 406): the README cites the authors' copy of 16 April 2017 and says so; only that copy was read.

## Source issues

- **Misprint** in FF17 at §1.5.1, printed p. 66: the source says the two functions of the convolution take values in ℝ∪{−∞}; it should be ℝ∪{+∞}, as for the Legendre transform just before; affects nothing.

## For the human reviewers

- none
