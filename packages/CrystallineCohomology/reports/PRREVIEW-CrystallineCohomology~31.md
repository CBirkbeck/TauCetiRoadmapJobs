# Review of CrystallineCohomology (pull request #6292 at 711d69a)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 61 lines changed since `17bb72a`, with the pull request's title and description read against this head. The repair states in §§CR.6.4–CR.6.5 the weak formal notions the two units use beyond AdicSpacesPartIV §§F1.17–F1.18 (smooth and flat morphisms, fibre products, differentials, blow-ups, Zariski log structures) and brings the layer's Dependencies and the supplier contract in line; each new claim was recomputed and holds, and the two new Checks are true and separate what they say they separate. There is one small correction (the description carries the bullet on this roadmap twice) and one format note carried from the previous review, neither blocking. Nothing is left for a human to decide.

## C01 — The description states the bullet on CrystallineCohomology §§CR.6.4–CR.6.5 twice

Under "Citations in other roadmaps", the sub-bullet beginning "CrystallineCohomology §§CR.6.4–CR.6.5 also state what their frames and admissible lifts use beyond F1.17–F1.18" appears two times in a row, word for word, so a reader looks for a second change that is not there. Its content agrees with the head (levelwise smoothness and flatness, fibre products, differentials, blow-ups, Zariski log structures, the two new Checks of §CR.6.5, §§F1.8–F1.10 in the Dependencies and the contract). Delete one copy.

## N01 — Untouched text: one *Needs:* line names a layer of SchemeAndStackFoundations where it could name the sections

In *Proper smooth crystalline Gysin maps* (Layer CR.3:duality, lines 7548–7550), "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*, …)" uses italic titles that are not headings of that roadmap; the statements are in its §§2.18–2.19, and citing those would let a reader find them. Carried from the previous review.

## Previous findings

- none: the review of `17bb72a` had no finding (R01, …). Its C01 is repaired (lines 11405–11417 and 11477–11492 now define the notions), its C02 is repaired (line 11625 and lines 583–590 name §§F1.8–F1.10 and F1.17–F1.18), its N01 is not repaired and is repeated above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIV §F1.17 | yes, `### F1.17 weak formal schemes` | yes: `𝔛_m`, étale as levelwise étale, flat as no `π`-torsion, `Spwf` anti-equivalence (b), closed immersions | the new smooth/flat definition is modelled on its étale one |
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIV §F1.5 (*weak-completion-universal-property*) | yes, the unit of that label under `### F1.5` | yes: (a) unique extension `O_K⟨Y⟩† → S†`, (b) `Hom(S†, B) = Hom(S, B)`; with *weak-completion-presentation* (c), (d) for reductions and the Jacobson radical | gives the pushout property and the reductions |
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIV §F1.9 (*dagger-differentials*) | yes, the first unit of `### F1.9` | yes: `Ω¹ = ⊕ A dX_i/(dI)` for `W_n/I`, and `Ω¹_{S†/O_K}` with `⊗ K` the dagger one; stated there for `S†`, `S` finitely generated | CR.6.4 writes the formula for `A₀⟨Y⟩†/J` itself |
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIV §F1.7, §§F1.8–F1.10, §F1.18; AdicSpacesPartIII Layer R2; SchemeAndStackFoundations Layer 4; EnhancedDerivedSheaves Layer E2 | yes, as in the review of `17bb72a` | yes | items unchanged |
| CR.6.5, *Log rigid Hyodo–Kato cohomology* | AdicSpacesPartIV §F1.5 with its universal property, §F1.7, §§F1.17–F1.18 | yes | yes: universal property for `R†`; `A_f^†` and `π` in the Jacobson radical for the unit `1 − πyT`; étale maps to `Spwf(A₀⟨x⟩†)` for coordinates | — |
| CR.6.5, *Log rigid Hyodo–Kato cohomology* | AdicSpacesPartIII Layer R2 | yes: `### R2.4` | yes | item unchanged |
| Supplier contract and Layer CR.6 Dependencies | AdicSpacesPartIV §§F1.5, F1.7–F1.11, F1.17–F1.18, R4.1–R4.2 | yes: headings F1.5, F1.7, F1.8 (dagger–rigid comparison), F1.9 (differentials, de Rham complex), F1.10 (supports), F1.11, F1.17, F1.18 | yes: each description matches its heading | — |

| statement | instances tried | values computed (one side / other side) | result |
|---|---|---|---|
| CR.6.4: levelwise flat over `Spwf(A₀)` = no `π`-torsion | `B` weakly complete f.g.; `πb = 0`, `b = πⁿc`, `c ∉ πB` | in `B/π^(n+2)`: `π^(n+1)c = 0`, flatness gives `Ann(π^(n+1)) = πB`, so `c ∈ πB`: contradiction / torsion-free over a DVR is flat, reductions flat | holds (uses `π`-adic separatedness, F1.5) |
| CR.6.4: smooth, against F1.17's étale | `Spwf(A₀⟨x⟩†) → Spwf(A₀)` | reductions `A¹_{A₀/π^m}` smooth of relative dimension 1 / not étale | smooth and not étale, as intended |
| CR.6.4: `(B ⊗_C B′)† = A₀⟨Y,Y′⟩†/(J, J′, b − b′)` is the pushout | maps to weakly complete `D`; `m ≥ 1`; `C = A₀`, `B = A₀⟨x⟩†`, `B′ = A₀⟨y⟩†` | `Hom(A₀⟨Y,Y′⟩†, D) = D^(n+n′)`; kills `J, J′` iff factors through `B, B′`; kills `b − b′` iff agree on `C` / reduction `(A₀/π^m)[Y,Y′]/(J,J′,b−b′) = B_m ⊗_{C_m} B′_m`; example gives `A₀⟨x,y⟩†` | holds |
| CR.6.4: `Ω¹_(B/A₀) = ⊕ B dY_i/(dJ)`, `⊗ ℚ` the dagger differentials | `B = A₀⟨x,y⟩†/(xy − π)` | `(B dx ⊕ B dy)/(x dy + y dx)` / F1.9 presentation for `W_2/(xy − π)`: same after `⊗ K₀` | holds |
| CR.6.5: `R† = A₀⟨Y,T⟩†/𝔞̃` universal, reductions those of `R` | map `R → D`; `m ≥ 1` | `A₀⟨Y⟩†[T] → D` extends uniquely to `A₀⟨Y,T⟩†` (determined by images of `Y, T`) / `A₀⟨Y,T⟩†/π^m = (A₀⟨Y⟩†/π^m)[T]`, so `R†/π^m = R/π^m` | holds |
| CR.6.5 Check: no `π`-torsion but not flat over `S†` | `A₀⟨t,x⟩†/(tx)` | `π` a nonzerodivisor modulo `(tx)` / reduction `k[t,x]/(tx)` over `k[t]`: `t·x = 0`, `x ≠ 0` | holds; separates the two notions |
| CR.6.5 Check: `N_Z ≠ O_Z ∩ j_*O^×` | `A₀⟨x,y⟩†`, `t = xy`, section `x − π` | on `D(x̄ȳ)`: `x(1 − πyT) = x − πxyT = x − π`, `x` and `1 − πyT` units / at the origin: in `(π,x,y)`, image `−π ≠ 0` in `A₀` modulo `(x,y)` | holds: invertible off `V(t)`, not unit·monomial |
| CR.6.5: normal crossings chart `ℕ^r → O_Z` | `r = 0`; `r = 2` on `A₀⟨x,y⟩†` | `r = 0`: `t` a unit, trivial log structure / `r = 2`: sections unit·`x^a y^b`, matching GK §5.1's divisor `V(t)` | holds |

Rows for the untouched statements stand as in the previous review, of `17bb72a`.

- Change: README only (51 insertions, 10 deletions): the supplier contract bullet, two paragraphs and two *Needs:* lines in CR.6.4–CR.6.5, two Checks, the Dependencies line. No heading, layer, locator or Lean declaration changed; no id dropped.
- Sources: Grosse-Klönne, arXiv:1408.3346v1, §§5.1–5.2, pp.26–27 (GK lines 1015–1038: lifts smooth over `W`, flat over `S`, log structure of the normal crossings divisor `V(t)`, blow-up of the product, flat components) read against the new definitions; they are compatible. No seeded sample target falls in the changed text.
- Cross-roadmap citations resolved: 7 rows above, at this head; README units *Étale log structures*, *Associated log structures* (CR.5:log-algebra.1), *Divisorial log structures* (CR.5:log-algebra.4) and *Log de Rham complexes* (Layer CR.5) exist under those titles.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. Weak formal schemes stay owned by AdicSpacesPartIV §F1.17; the notions CR.6.4–CR.6.5 now state are not stated by any other roadmap searched. No id cited is dropped by an open pull request.
- Supplier order: `depcheck: 33 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head (the bare `import Mathlib` is a note only). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; the file is unchanged.
- Pull request text: title and description read in full at the live head. The sentences on this roadmap (the F1.17–F1.18 citation bullet and the bullet on what CR.6.4–CR.6.5 now state) agree with the head; the second is duplicated (C01). The folder gains no section, so the title's count does not concern it.

Source independence: 3 passages compared with 1 source (changed passages only: the two new paragraphs and the two Checks, against Grosse-Klönne §§1.1, 5.1–5.2), none shared; largest share Bhatt–Lurie–Mathew, about 75 of 390 linked citations (count of an earlier review, locators unchanged); no layer added, removed or reordered, so the contents were not compared again.

Research link: the Hyodo–Kato comparison (Hyodo–Kato 1994) and log rigid Hyodo–Kato cohomology with its weight and monodromy formalism (Grosse-Klönne, arXiv:1408.3346, §§1, 3.11, 5) underlie semistable p-adic Hodge theory; the de Rham–Witt comparison follows Bhatt–Lurie–Mathew (arXiv:1805.05501). Rests on the README summary and references and on Grosse-Klönne §§1.1, 5.1.

## Not verifiable

- Meredith, *Weak formal schemes*, Nagoya Math. J. 45 (1972): not opened; the new definitions of smooth and flat morphisms, fibre products and blow-ups were checked by computation and against Grosse-Klönne's use of them, not against a source that defines them.

## Source issues

- none

## For the human reviewers

- none
