# Review of CrystallineCohomology (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `c50442c`. The change adds AdicSpacesPartIV §§F1.17–F1.18 to two *Needs:* lines of Layer CR.6; both sections exist at this head, state what the citation names and agree with Grosse-Klönne §1.1, so there is no finding. The folder is the one the previous review read, and its two small corrections and one format note still stand: the two units also use smooth and relatively flat weak formal schemes, their products and blow-ups, and log structures on them, which the cited sections do not define (a gap already on `main` that the change narrows); the new citations are missing from the layer's Dependencies and the supplier contract; and one note concerns untouched text. Nothing is left for a human to decide.

## C01 — F1.17–F1.18 supply weak formal schemes, closed immersions, dagger generic fibres and tubes, but the two units also use smooth and relatively flat weak formal schemes, their products and blow-ups, and log structures on them, which no cited section defines

The changed *Needs:* lines (lines 11434–11436 and 11505–11507) are where an implementer looks for the providers of the weak formal geometry, and they still leave part of it without one. *Rigid cohomology of smooth strata* takes "local closed embeddings in smooth weak formal A₀-schemes" (line 11400). *Log rigid Hyodo–Kato cohomology* takes "a weak formal S†-log scheme (Z, N_Z), smooth over A₀ and flat over S†" and the "weak formal blow-up of the weak formal product of the lifts", with their log de Rham complexes (lines 11455–11466). At this head AdicSpacesPartIV §F1.17 defines weak formal schemes, `𝔛_m`, the completion, flatness as absence of `π`-torsion, equidimensionality, étale morphisms (every `𝔛_m → 𝔜_m` étale) and closed immersions; §F1.18 defines the dagger generic fibre, `sp` and dagger tubes. Neither defines smooth morphisms, flatness over a weak formal base, fibre products, blow-ups or log structures. F1.17's "flat" is weaker than what CR.6.5 asks: `Spwf(A₀⟨t, x⟩†/(tx))` has no `π`-torsion, but `t·x = 0` with `x ≠ 0`, so it is not flat over `A₀⟨t⟩†`. Its "étale" cannot stand for "smooth": `Spwf(A₀⟨x⟩†)` is smooth over `A₀`, but its reduction `A¹_k → Spec k` is not étale. Layer CR.5:log-algebra puts log structures on schemes (CR.5:log-algebra.1) and on adic formal schemes (CR.5:log-algebra.5) only. Grosse-Klönne §§5.1–5.2, pp.26–27, the source of CR.6.5, uses all of these notions.

The gap predates the change: on `main` no section defined weak formal schemes at all. The smallest repair is one of two. Either AdicSpacesPartIV §F1.17, which this pull request adds, defines smooth morphisms the way it defines étale ones and flatness over a weak formal base, its Layer F1 states the fibre products and the blow-ups along closed weak formal subschemes these units form, and the two parentheticals name them. Or the two units state these notions themselves and say where log structures on weak formal schemes come from.

## C02 — The new supplier sections are not named in Layer CR.6's Dependencies or in the AdicSpacesPartIV supplier contract

A reader who checks what this roadmap takes from AdicSpacesPartIV finds "§§F1.5, F1.7, F1.11, Layer R4" in the Dependencies of Layer CR.6 (line 11584) and §§R4.1–R4.2, F1.5, F1.7 and F1.11 in the supplier contract (lines 583–586); neither names the §§F1.17–F1.18 the two units now need. Appending "§§F1.17–F1.18 (weak formal schemes, their dagger generic fibres and dagger tubes)" to both makes them agree with the *Needs:* lines, and makes the description's sentence "Dependencies, Scope sections and supplier contracts name the new sections" hold for this roadmap too. §§F1.8–F1.10, which *Rigid cohomology of smooth strata* already cited on `main`, are missing from both lists as well and could go in with the same edit.

## N01 — Untouched text: one *Needs:* line names a layer of SchemeAndStackFoundations where it could name the sections

In *Proper smooth crystalline Gysin maps* (Layer CR.3:duality, lines 7544–7546), "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*, …; *Tor-independent base change for quasi-coherent complexes*)" uses two italic titles that are not headings of that roadmap. The statements are in its §2.18 (derived categories of quasi-coherent complexes, with the base change) and §2.19 (the upper shriek functor); citing §§2.18–2.19 would let a reader find them.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIV §F1.17 | yes, `### F1.17 weak formal schemes` (added by this pull request; absent on `main`) | yes for weak formal `A₀`-schemes and closed immersions; no smoothness | C01 |
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIV §F1.18 | yes, `### F1.18 dagger generic fibres of weak formal schemes` | yes: `𝔛_K`, `sp`, dagger tube `]Z[^†` for locally closed `Z` | covers the frame tubes |
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIV §F1.5, §F1.7, §§F1.8–F1.10 | yes: the Monsky–Washnitzer weak completion unit of F1.5; *dagger-space* in F1.7; F1.8 comparison, F1.9 de Rham complex, F1.10 supports | yes | unchanged items |
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIII Layer R2 (tubes) | yes: R2.4 *tube* | yes for tubes in completions; the dagger tubes are F1.18's, built on it | unchanged item |
| CR.6.4, *Rigid cohomology of smooth strata* | SchemeAndStackFoundations Layer 4 (alterations) | yes: §4.16, §4.19, §4.20 | yes | unchanged item |
| CR.6.4, *Rigid cohomology of smooth strata* | EnhancedDerivedSheaves Layer E2 (descent) | yes: E2.6 hypercovers and descent | yes | unchanged item |
| CR.6.4, *Semistable logarithmic Witt models* | DerivedDeRhamCohomology §PD.6 (*Universal base-compatible divided power envelope*) | yes, on `main`: the unit of that title under `### PD.6 Divided power envelopes` | yes: the envelope `D_(B,γ)(J)` of any ideal `J` of an `A`-algebra `B` over a divided power ring `(A,I,γ)`, with its universal property; covers the envelopes `D_l` of the embedding systems | untouched unit of the changed section; unchanged item |
| CR.6.5, *Log rigid Hyodo–Kato cohomology* | AdicSpacesPartIV §§F1.17–F1.18 | yes | yes for `Spwf(A₀[t]†)`, completions, dagger generic fibres `Y_{G,ℚ}` and tubes; no log structures, products, blow-ups, relative flatness | C01 |
| CR.6.5, *Log rigid Hyodo–Kato cohomology* | AdicSpacesPartIV §F1.7, §F1.5 | yes | yes | unchanged items |
| CR.6.5, *Log rigid Hyodo–Kato cohomology* | AdicSpacesPartIII Layer R2 (*Specialisation, tubes and rig-points*) | yes: `### R2.4 specialisation, tubes and rig-points` | yes | unchanged item |

| target | instances tried | values computed (one side / other side) | result |
|---|---|---|---|
| F1.17 weakly complete localisation (cited by the changed lines) | `A = O_K⟨X⟩†`, `f = X` | `X − π = X(1 − πT)`, `(1 − πT)⁻¹ = Σ πⁿTⁿ` overconvergent: a unit of `A_X^†` / `A[1/X] → K`, `X ↦ π` sends `X − π ↦ 0`: not a unit | holds |
| F1.17 closed immersion Check | `A = O_K`, `I = (π)` | one-point spaces, homeomorphism / ring map `O_K → k` not injective | holds |
| F1.18 dagger annulus | `A = O_K⟨X,Y⟩†/(XY − π)` | `A/π = k[X,Y]/(XY)`: two axes; `\|Y\| = \|π\|/\|X\| ≤ 1` gives `\|π\| ≤ \|X\| ≤ 1` / README: same | holds; agrees with CR.6.5's `xy = t` model |
| F1.18 `π`-torsion invisible | `Spwf(k)` | `k ⊗_{O_K} K = 0` (π kills `k` and is inverted) / empty generic fibre | holds |
| CR.6.4 frame for `A¹_k` through F1.18 | frame `Spwf(O_K⟨X⟩†)` | tube `Sp(K⟨X⟩†)`; `\|1/(n+1)\|_p ≤ n+1` keeps overconvergence: `H¹ = 0` / rigid disc: `Σ pⁿX^(pⁿ−1)` has primitive `Σ X^(pⁿ)` ∉ `K⟨X⟩` | holds |
| CR.6.5 base `Spwf(A₀[t]†)` against F1.17 | `A₀ = ℤ_p`, `Σ p^⌊√n⌋ tⁿ` | `v(aₙ) = ⌊√n⌋ → ∞`: in `ℤ_p⟨t⟩` / `⌊√n⌋ ≥ cn − d` fails for every `c > 0`: not in `ℤ_p[t]†` | weak and adic bases differ, as the unit says |
| CR.6.5 "flat over S†" against F1.17 "flat" (C01) | `Spwf(A₀⟨t,x⟩†/(tx))` | no `π`-torsion: flat in F1.17's sense / `t·x = 0`, `x ≠ 0`: not flat over `A₀⟨t⟩†` | readings differ; C01 |
| CR.6.4 "smooth" against F1.17 "étale" (C01) | `Spwf(A₀⟨x⟩†) → Spwf(A₀)` | smooth of relative dimension 1 / `𝔛₁ = A¹_k → Spec k` not étale | no provider; C01 |
| Layer CR.6 Dependencies and contract (C02) | lines 11584, 583–586 | §§F1.5, F1.7, F1.11, R4 / *Needs:* lines cite F1.5, F1.7, F1.8–F1.10, F1.17–F1.18 | F1.17–F1.18 absent; C02 |

- Change: two *Needs:* lines (6 insertions, 4 deletions); no statement, heading, Check, locator or Lean declaration changed. The folder is identical to the one the previous review read, and `main`'s copy equals the merge base's. No layer id is removed or retitled; no id of this roadmap is dropped.
- Previous review: no finding. Its C01, C02 and N01 are not repaired (the folder is unchanged) and are repeated above. AdicSpacesPartIV §§F1.17–F1.18 changed since then only by a longer sheaf-property route, source locators and one more *Needs:* item; their definitions are the same.
- Sources: Grosse-Klönne, arXiv:1408.3346v1, read at §1.1, p.7 (GK line 251: weak formal `A₀`-schemes locally `Spwf(B)`, dagger generic fibre, `sp`, tubes) and §§5.1–5.2, pp.26–27 (GK lines 1015–1038: admissible lifts smooth over `W`, flat over `S`; blow-up of the product). F1.17–F1.18 match §1.1. No seeded sample target falls in the changed or affected text, so none was opened.
- Cross-roadmap citations resolved: 13 items in the 9 rows above, at this head; AdicSpacesPartIII *raynaud-generic-fibre*, *specialisation-map* and *tube* (R2.3–R2.4) confirmed for F1.18.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. Weak formal schemes have one owner, AdicSpacesPartIV §F1.17. Trial merges of this head with the two other open revisions that touch this folder (at `05a3627` and `0cf3975`) leave this folder's README without conflict; the one conflict of the first lies in `TauCetiRoadmap/PadicHodgeTheory/README.md`, which that folder's review covers.
- Supplier order: `depcheck: 27 roadmaps, 117 edges, 0 problem(s)`. AdicSpacesPartIV and AdicSpacesPartIII are on `main`, and AdicSpacesPartIV names this roadmap only as a consumer.
- Automatic checks: all passed (the bare `import Mathlib` is a note only). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only. The file is unchanged; its three elaborated signatures keep every binder, and the one-tactic probe was not repeated.
- Pull request text: the bullet "CrystallineCohomology §§CR.6.4–CR.6.5 … used weak formal schemes and dagger generic fibres undefined; they now cite AdicSpacesPartIV F1.17–F1.18" matches the head; the bookkeeping sentence does not yet hold for this folder (C02).

Source independence: 2 passages compared with 1 source (changed passages only: two *Needs:* clauses, section numbers and titles, against Grosse-Klönne §1.1), none shared; largest share Bhatt–Lurie–Mathew, about 75 of 390 linked citations (count of the previous review, folder unchanged); no layer added, removed or reordered, so the contents were not compared again.

Research link: the Hyodo–Kato comparison (Hyodo–Kato 1994) and log rigid Hyodo–Kato cohomology with its weight and monodromy formalism (Grosse-Klönne, arXiv:1408.3346, §§1, 3.11, 5) underlie semistable p-adic Hodge theory; the de Rham–Witt comparison follows Bhatt–Lurie–Mathew (arXiv:1805.05501). Rests on the README summary and references and on Grosse-Klönne §§1.1, 5.1.

## Not verifiable

- Meredith, *Weak formal schemes*, Nagoya Math. J. 45 (1972): not opened; F1.17's definition was compared with Grosse-Klönne §1.1 only.

## Source issues

- none

## For the human reviewers

- none
