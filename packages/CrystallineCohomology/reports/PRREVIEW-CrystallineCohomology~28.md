# Review of CrystallineCohomology (pull request #6292 at 00ef3d5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `c5d46a6`. The change adds AdicSpacesPartIV §§F1.17–F1.18 to two *Needs:* lines of Layer CR.6; both sections exist at this head, state what the citation names and agree with Grosse-Klönne §1.1, so there is no finding. Of the two small corrections, one notes that the units also use smooth and relatively flat weak formal schemes, their products and blow-ups, and log structures on them, which the new sections do not define (a gap already on `main` that the change narrows), and the other that the new citations are missing from the layer's Dependencies and the supplier contract. One format note concerns untouched text; nothing is left for a human to decide.

## C01 — F1.17–F1.18 supply weak formal schemes, closed immersions, dagger generic fibres and tubes, but the two sections also use smooth and relatively flat weak formal schemes, their products and blow-ups, and log structures on them, which no cited section defines

The changed *Needs:* lines (lines 11434–11436 and 11505–11507) are where an implementer looks for the providers of the weak formal geometry. Even so, the frames of *Rigid cohomology of smooth strata* ("local closed embeddings in smooth weak formal A₀-schemes", line 11400, and the "product frames" of its API) and the admissible lifts of *Log rigid Hyodo–Kato cohomology* still use undefined notions. Those lifts are "a weak formal S†-log scheme (Z, N_Z), smooth over A₀ and flat over S†", with the "weak formal blow-up of the weak formal product of the lifts" and their log de Rham complexes, lines 11455–11466. AdicSpacesPartIV §F1.17 defines only these: weak formal schemes, `𝔛_m`, the completion, flatness as absence of `π`-torsion, equidimensionality, étale morphisms (through every `𝔛_m`) and closed immersions. §F1.18 defines the dagger generic fibre, `sp` and dagger tubes. Neither defines smooth morphisms, flatness over a weak formal base, fibre products, blow-ups or log structures. F1.17's "flat" is weaker than what CR.6.5 needs: `Spwf(A₀⟨t, x⟩†/(tx))` over `S†` has no `π`-torsion, but `t·x = 0` with `x ≠ 0`, so it is not flat over `A₀⟨t⟩†`. Its "étale" cannot stand in for "smooth" either: `Spwf(A₀⟨x⟩†)` is smooth over `A₀` but its reduction `A¹_k → Spec k` is not étale. Layer CR.5:log-algebra puts log structures on schemes (CR.5:log-algebra.1) and on adic formal schemes (CR.5:log-algebra.5) only. Grosse-Klönne §5.1, p.26, the source of CR.6.5, uses all of these notions.

This gap predates the change: on `main` no section defined weak formal schemes at all. The smallest repair would be one of two. Either F1.17, which this pull request adds, defines smooth morphisms the way it defines étale ones (every `𝔛_m → 𝔜_m` smooth) and flatness over a weak formal base, AdicSpacesPartIV Layer F1 states the fibre products and the blow-ups along closed weak formal subschemes that these units form, and the two parentheticals name them. Or the two units state these notions themselves, and say where log structures on weak formal schemes come from.

## C02 — The new supplier sections are not named in Layer CR.6's Dependencies or in the AdicSpacesPartIV supplier contract

A reader who checks what this roadmap takes from AdicSpacesPartIV finds §§F1.5, F1.7 and F1.11 and Layer R4 in the Dependencies of Layer CR.6 (line 11584). The supplier contract (lines 583–586) gives §§R4.1–R4.2, F1.5, F1.7 and F1.11, but neither list has the §§F1.17–F1.18 the two units now need. Appending "§§F1.17–F1.18 (weak formal schemes, their dagger generic fibres and dagger tubes)" to both would make them agree with the *Needs:* lines. The pull request's bookkeeping sentence ("Dependencies … and supplier contracts name the new sections") would then hold for this roadmap too. §§F1.8–F1.10, which *Rigid cohomology of smooth strata* already cited on `main`, are missing from both lists as well and could be added in the same edit.

## N01 — Untouched text: one *Needs:* line names a layer of SchemeAndStackFoundations where it could name the sections

In *Proper smooth crystalline Gysin maps* (Layer CR.3:duality, lines 7544–7546), "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*, …; *Tor-independent base change for quasi-coherent complexes*)" uses two italic titles that are not headings of that roadmap. The statements are in its §2.18 (Tor-independent base change) and §2.19 (the upper shriek functor and duality), and citing §§2.18–2.19 would let a reader find them. This is carried over from the previous review of this folder, made for another pull request.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIV §F1.17 | yes, `### F1.17 weak formal schemes` (added by this pull request) | yes for weak formal `A₀`-schemes and closed immersions; no smoothness | C01 |
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIV §F1.18 | yes, `### F1.18 dagger generic fibres of weak formal schemes` | yes: `𝔛_K`, `sp`, dagger tube `]Z[^†` for locally closed `Z` | covers the frame tubes |
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIV §F1.5, §F1.7, §§F1.8–F1.10 | yes (*The Monsky–Washnitzer weak completion* unit; *dagger-space*; comparison, de Rham, supports) | yes | unchanged items |
| CR.6.4, *Rigid cohomology of smooth strata* | AdicSpacesPartIII Layer R2 (tubes) | yes, on `main`: R2.4 *tube* | yes for tubes in completions; the dagger tubes of the frames are F1.18's | unchanged item |
| CR.6.4, *Rigid cohomology of smooth strata* | SchemeAndStackFoundations Layer 4 (alterations) | yes, on `main`: §4.16 alterations, §4.19 de Jong over a field, §4.20 semistable alterations | yes | unchanged item |
| CR.6.4, *Rigid cohomology of smooth strata* | EnhancedDerivedSheaves Layer E2 (descent) | yes, on `main`: E2.6 hypercovers and descent | yes | unchanged item |
| CR.6.4, *Convergent logarithmic embedding complexes* | AdicSpacesPartIII Layer R2 (*Generic fibres*; *Specialisation, tubes and rig-points*) | yes, on `main`: R2.3, R2.4 | yes: R2.4 *tube* gives `]Z[ = interior(λ⁻¹(Z))` for closed `Z`, as the unit's `T^⋆` | untouched unit |
| CR.6.4, *Convergent logarithmic embedding complexes* | AdicSpacesPartIV Layer R4 (*The étale site on the analytic carriers*) | yes, `### R4.1 the étale site on the analytic carriers` | yes | untouched unit |
| CR.6.4, *Proper support on open analytic tubes* | AdicSpacesPartIV Layer R4 (*The étale site on the analytic carriers*) | yes, R4.1 | yes | untouched unit |
| CR.6.4, *Semistable logarithmic Witt models* | DerivedDeRhamCohomology §PD.6 (*Universal base-compatible divided power envelope*) | yes, on `main`: that unit of PD.6 | yes: envelope relative to `(A,I,γ)`; the same section's *Localization of divided power envelopes* glues it over `Y_l^⋆` | untouched unit |
| CR.6.4, *Witt comparison maps with proper support* | EnhancedDerivedSheaves Layer E1 (*The enhanced derived category*) | yes, on `main`: E1.3 | yes: `D∞(O)` on a small ringed site, with homotopy category `D(O)` | untouched unit |
| CR.6.4, *Witt comparison maps with proper support* | EnhancedDerivedSheaves Layer E1 (*Derived sheaf tensor*) | yes, on `main`: E1.4 | yes: tensor on an arbitrary small ringed site | untouched unit |
| CR.6.4, *Witt comparison maps with proper support* | SchemeAndStackFoundations Layer 2 | yes, on `main`: §2.1, §2.5 | partly: small étale site and `F^*`; §2.5 leaves étale extension by zero downstream; `F_!` is EtaleCohomologyFoundations §0.7 (supplier contract) | untouched unit, not affected by the change |
| CR.6.5, *Log rigid Hyodo–Kato cohomology* | AdicSpacesPartIV §§F1.17–F1.18 | yes | yes for `Spwf(A₀[t]†)`, completions, dagger generic fibres `Y_{G,ℚ}` and tubes; no log structures, products, blow-ups, relative flatness | C01 |
| CR.6.5, *Log rigid Hyodo–Kato cohomology* | AdicSpacesPartIV §F1.7, §F1.5 | yes | yes | unchanged items |
| CR.6.5, *Log rigid Hyodo–Kato cohomology* | AdicSpacesPartIII Layer R2 (*Specialisation, tubes and rig-points*) | yes, on `main`: R2.4 | yes | unchanged item |

| target | instances tried | values computed (one side / other side) | result |
|---|---|---|---|
| F1.18 Check: dagger annulus (cited by the changed lines) | `A = O_K⟨X,Y⟩†/(XY−π)` | `A/π = k[X,Y]/(XY)`, the two axes; `\|Y\| = \|π\|/\|X\| ≤ 1` gives `\|π\| ≤ \|X\| ≤ 1` / README: same | holds; agrees with CR.6.5's `xy = t` Check, `H¹ = K₀·dlog x` |
| F1.17 Check: weakly complete localisation | `A = O_K⟨X⟩†`, `f = X` | `X(1−πT) = X−π`, and `(1−πT)⁻¹ = ΣπⁿTⁿ` is overconvergent: a unit / in `A[1/X] → K`, `X ↦ π` sends `X−π ↦ 0`: not a unit | holds |
| F1.18 Check: π-torsion invisible | `Spwf(k)` | `k ⊗_{O_K} K = 0`, since `π` kills `k` and is inverted / empty generic fibre | holds |
| CR.6.4 Check on `A¹_k` through F1.18(c) | frame `Spwf(O_K⟨X⟩†)`, `p` any | tube `Sp(K⟨X⟩†)`; `\|1/(n+1)\|_p ≤ n+1` keeps overconvergence: `H¹ = 0` / rigid: `Σpⁿ X^(pⁿ−1)` has primitive `Σ X^(pⁿ)` ∉ `K⟨X⟩` | holds |
| CR.6.4 Check on `G_m` through F1.17–F1.18 | `A_t^† = O_K⟨t,T⟩†/(tT−1)` | Laurent domain `{\|t\| ≥ 1}` of the disc, so `\|t\| = 1`; `H¹ = K·dt/t`; `t ↦ t^p` gives `dlog(t^p) = p·dlog t` / README: same | holds |
| CR.6.5 Check: `Σ p^⌊√n⌋ tⁿ` | `A₀ = ℤ_p` | `v(aₙ) = ⌊√n⌋ → ∞`: in `ℤ_p⟨t⟩` / `⌊√n⌋ ≥ cn − d` fails for every `c > 0`: not in `ℤ_p[t]†` | holds |
| CR.6.5 "flat over S†" against F1.17 "flat" (C01) | `Z = Spwf(A₀⟨t,x⟩†/(tx))` | no `π`-torsion: flat in F1.17's sense / `t·x = 0`, `x ≠ 0`: not flat over `A₀⟨t⟩†` | readings differ; C01 |
| CR.6.4 "smooth" against F1.17 "étale" (C01) | `Spwf(A₀⟨x⟩†) → Spwf(A₀)` | smooth of relative dimension 1 / `𝔛₁ = A¹_k → Spec k` not étale | no provider; C01 |
| Layer CR.6 Dependencies and contracts (C02) | lines 11584, 583–586 | §§F1.5, F1.7, F1.11, R4 (and R4.1–R4.2) / *Needs:* lines cite F1.5, F1.7, F1.8–F1.10, F1.17–F1.18 | F1.17–F1.18 absent; C02 |

- Change: two *Needs:* lines (6 insertions, 4 deletions); no statement, heading, Check, locator or Lean declaration changed. Main's folder (`c50442c`) equals the merge base's. All 7 layer ids are kept and none is retitled. No id of this roadmap is dropped.
- Previous review (of another pull request's head): no finding and no small correction; its one format note still holds in untouched text and is N01.
- Sources: Grosse-Klönne, arXiv:1408.3346v1, opened at §1.1, p.7 (weak formal `A₀`-schemes locally `Spwf(B)`, dagger generic fibre, `sp`, tubes) and §5.1, p.26 (admissible weak formal lifts). F1.17–F1.18 match §1.1. None of the seeded sample targets falls in the changed or affected text, so none was opened.
- Cross-roadmap citations resolved: 20 (table above), on this head: 13 of the two changed units and 7 of the other units under `### CR.6.4`; AdicSpacesPartIII *raynaud-generic-fibre*, *specialisation-map* and *tube* (R2.3–R2.4) confirmed for F1.18.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. Weak formal schemes have one owner, AdicSpacesPartIV §F1.17 (on `main`, this pull request's addition). ProetaleCohomologyOfPAdicCurvesAndTowers §5.1 and PadicDifferentialEquationsAndRigidCohomology use them and own nothing of them. A trial merge of this head with the branch of the other revision that adds §CR.7.4 (at `db9178d`) merges this folder's README without conflict.
- Supplier order: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`. AdicSpacesPartIV and AdicSpacesPartIII are on `main`, and AdicSpacesPartIV cites nothing of this roadmap.
- Automatic checks: all passed (the bare `import Mathlib` is a note only). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only. The file is unchanged, so its three elaborated signatures stand as recorded and the one-tactic probe was not repeated.
- Pull request text: the bullet "CrystallineCohomology §§CR.6.4–CR.6.5 … used weak formal schemes and dagger generic fibres undefined; they now cite AdicSpacesPartIV F1.17–F1.18" matches the head; both units lie under `### CR.6.4` and `### CR.6.5`. The description states that it revises roadmaps on `main`.

Source independence: 2 passages compared with 1 source (changed passages only: two *Needs:* clauses, section numbers and titles only, against Grosse-Klönne §1.1), none shared; largest share Bhatt–Lurie–Mathew, about 75 of 390 linked citations; no layer added, removed or reordered, so the contents were not compared again.

Research link: the Hyodo–Kato comparison (Hyodo–Kato 1994) and log rigid Hyodo–Kato cohomology with its weight–monodromy formalism (Grosse-Klönne, arXiv:1408.3346, §§1, 3.11, 5) underlie semistable p-adic Hodge theory; the de Rham–Witt comparison follows Bhatt–Lurie–Mathew (arXiv:1805.05501). Rests on the README summary and references and on Grosse-Klönne §§1.1, 5.1.

## Not verifiable

- Meredith, *Weak formal schemes*, Nagoya Math. J. 45 (1972): not opened; F1.17's definition was compared with Grosse-Klönne §1.1 only (the AdicSpacesPartIV review covers it).

## Source issues

- none

## For the human reviewers

- none
