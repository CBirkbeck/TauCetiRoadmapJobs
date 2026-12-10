# Review of CrystallineCohomology (pull request #4801 at 567071b)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 36 lines changed since `bd5c946`, all in the supplier contracts, and of the pull request's title and description. The repair of the earlier remark on the contracts is correct in its pin, module names and nine declaration names, but the new sentence on the strict henselization states four library results for "a local ring pointed in a field" without the hypothesis the declarations carry, and two of them are false at that generality (one finding, P2). The title and description agree with the head. One small correction and four format notes, all in untouched text and carried from the earlier review, do not block; one fact is left to the human reviewers.

## R01 (P2) — The new contract sentence on étale neighbourhoods drops the hypothesis that the point is a local homomorphism, and two of its claims are false without it

In *From Tau Ceti*, the entry "Local rings for log regularity" (lines 431–438) reads: "For the colimit of the étale neighbourhoods of a local ring pointed in a field (the strict henselization when the field is a separable closure of the residue field)", and then attributes to it that "the base's maximal ideal generates its maximal ideal" and that "it is regular exactly when the base is". A reader who takes the contract as the statement of what the library provides gets two false statements, since a point of a local ring in a field need not lie over the closed point.

Take `R = ℤ_(p)` pointed in `Ω = ℚ` by the inclusion. `ℚ = R[1/p]` is itself an étale neighbourhood, and every neighbourhood `B → ℚ` is refined by the factor `ℚ` of `B[1/p]`, so the colimit is `ℚ`: its maximal ideal is `0`, while `pℚ = ℚ`. For the second claim take `R = k[x,y]_(x,y)/(xy)` pointed in `k(y)`, the residue field of the prime `(x)`: the colimit is the henselization of the field `R_(x) = k(y)`, which is regular, and R is not. At the pin the declarations exclude both: `TauCeti.StrictHenselization.maximalIdeal_eq_map` (`TauCeti/RingTheory/StrictHenselization/MaximalIdeal.lean`), `isNoetherianRing` and `isRegularLocalRing_iff` assume `[IsLocalHom (algebraMap R Ω)]`, and their docstrings say "pointed in a field through a local map". `TauCeti.StrictHenselization.quotientAlgEquiv` (`.../StrictHenselization/Quotient.lean`) assumes more: Ω is an algebra over the residue field of R with `[Algebra.IsSeparable (ResidueField R) Ω]`, and over `R ⧸ I` compatibly. Only `indEtale` holds as generally as written (it needs neither a local ring nor a field).

The uses in CR.5:log-algebra.8 and .9 are of the strict henselization, where every hypothesis holds, so no target changes. The smallest repair is in the sentence: "pointed in a field through a local homomorphism", and for `quotientAlgEquiv` "when the field is a separable algebraic extension of the residue field".

## C01 — Untouched text: the citations of PadicPeriodRings §2.1 for `C_K` (lines 9556 and 9594, and the other places that cite §2.1 for the completed algebraic closure) should cite §1.1

On main, PadicPeriodRings §1.1 constructs `PadicFieldCompletion`; §2.1 uses it. A reader who follows the citation for the construction lands one layer late. No statement becomes false. Carried from the earlier review.

## N01 — *Log étale cancellation* (CR.5:log-algebra.7) is the only target of the layer without a source locator; its proof sketch is complete, and a locator for the statement would match the other targets.

## N02 — The opening paragraph of Layer CR.5:log-algebra (line 7630) lists the layer's contents and stops at semistable formal charts; naming the subjects of sections .7–.10 would keep it a guide to the layer.

## N03 — Untouched text: in the citation of *Crystalline cup products* (line 3088) the chapter name "Cohomology on Sites" is written twice.

## N04 — Untouched text: the overview bullet at line 119 says PadicPeriodRings owns its period carriers in "Layers 5–7"; on main its de Rham period rings are Layer 3, so "Layers 3 and 5–7" would be complete.

## Previous findings

The previous review (of `bd5c946`) had no finding. Its remarks:

- C01 (supplier contracts) — repaired: the heading names `f98bd9c`, the nine declarations are listed with their modules, and the §0.12 entry reads "CR.5:log-algebra.8 (*Kato's structure theorem at a point*) and CR.5:log-algebra.9 use it". The repair introduced R01.
- C02 (description, "used in .9") — repaired: the description reads "used in .8 and .9", and states the pin move and the three module names.
- C03 (PadicPeriodRings §2.1 → §1.1), untouched text — not repaired; restated as C01.
- N01, N02, N03, N04 — not repaired; restated under the same numbers.
- The question on the part of Kato (6.1) behind `Tor_i` for every i stands as asked; nothing depends on it but the locator.

## Verified sound

| Statement | Instances tried | Left side (computed) | Right side (computed / pin) | Result; change |
| --- | --- | --- | --- | --- |
| Contract: maximal ideal of the colimit is generated by the base's | `ℤ_(p)→ℚ` (not local); `ℤ_(p)→𝔽̄_p` | colimit ℚ, max ideal 0; `ℤ_(p)^sh`, max ideal `(p)` | `pℚ = ℚ ≠ 0`; `p·ℤ_(p)^sh` | False without local map; R01 |
| Contract: regular exactly when the base is | `k[x,y]_(x,y)/(xy)` pointed in `k(y)`; in `k^sep` | colimit `k(y)` regular; node's strict henselization, emb. dim 2, dim 1 | R not regular in both | False without local map; R01 |
| Contract: commutes with quotients | declaration's binders | needs Ω separable algebraic over residue field, tower over `R ⧸ I` | README: "pointed in a field" | Hypothesis unstated; R01 |
| Contract: `MvPowerSeries.eval₂_surjective` | `S = ℤ_p`, `I=(p)`, `R=ℤ` discrete, `a₁=p` | `ℤ[[T]] → ℤ_p`, `T↦p`: onto (p-adic digits) | binders: `Finite σ`, φ continuous, `IsAdic I`, span = I, onto mod I | Agree with README sentence |
| Contract: `AddSubmonoid.FG.ringKrullDim_addMonoidAlgebra` | `S=ℕ⊂ℤ`; `S=⟨2,3⟩⊂ℤ`; `S=0` | `dim k[t]=1`; `dim k[t²,t³]=1`; `dim k=0` | rank of closure: 1; 1; 0 | Agree |
| Contract: `ringKrullDim_eq_of_hasGoingDown_of_map_maximalIdeal_eq` | `ℤ_(p)→ℤ_p`; `k→k[[t]]` (𝔪 not generated) | 1 = 1; hypothesis fails, 0 ≠ 1 | binders: both local, S noetherian, going down, `𝔪_R S = 𝔪_S` | Agree; hypothesis needed and stated |
| Contract: `TauCeti.exists_residueFieldSection` | `𝔽_p(s)[[t]]`; `ℤ_p` | sections exist (not unique); no field inside | binders: field k, `Algebra k R`, 𝔪-adically complete local | Agree |
| Pin and module names | `lake-manifest.json`; Tau Ceti checkout | `f98bd9c`; `Nilpotent/Exp/Basic.lean`, `Henselian/Teichmuller/Basic.lean`, `WittVector/Frobenius/Basic.lean` hold the named declarations | README line 400, 406, 414 | Agree; no `Exp.lean`, `Teichmuller.lean`, `Frobenius.lean` at the pin |
| §0.12 entry (line 602) against *Kato's structure theorem at a point* (.8) and .9 | `A=ℤ_(p)`, `P=ℕ`, `1↦p` | `A/I=𝔽_p` regular, `1 = 0+1`; `A^sh/pA^sh = 𝔽̄_p`, same count | §0.12 on the *Needs:* lines at 8637 and 8719 and in the layer's Dependencies | Agree |

The rows for the untouched statements stand as in the previous review, of `bd5c946`.

- Library declarations opened at the pin (`f98bd9c`): 19, namely the nine new ones and the ten earlier entries of *From Tau Ceti* whose module names changed or stayed, each in the module the README names.
- Source locators: the diff adds none. Of the seeded sample only *Kato's structure theorem at a point* is named by a changed passage; its locators were read in the previous round (Abramovich–Temkin Lemma 2.3.9, Illusie VI §1.6) and its text is unchanged.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §0.12 on main (*Scheme.isHenselization_strictLocalRing* present); ToroidalEmbeddings 4.4, 5.3, 9.1, 9.2 at this head cite .7, .10, .8–.9, .8 as the description says.
- Pull request text against the head: four sections added, pin moved, three module names moved, supplier §0.12 "used in .8 and .9", Tau Ceti declarations listed, consumer and four references added, nothing renumbered: all as the head shows (350 insertions, 3 deletions against the merge base; no layer removed or retitled; no Lean declaration changed).
- Automatic checks: all passed on this head. Dependency check: `depcheck: 30 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. No path changed outside the pull request's two roadmap folders.
- Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: two warnings, both `declaration uses sorry` (lines 49 and 82); file unchanged.
- Overlaps: eight other open pull requests change this roadmap, each merging cleanly with this head; no cited id dropped, none defined only by an open revision, no second copy.

Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared (the change adds no object; ownership as in the previous review).

Source independence: changed passages only; 2 passages (the new Tau Ceti entry and the §0.12 entry) compared with 0 sources, since they carry no source locator, and with the docstrings of the nine pinned declarations: own wording; largest share and contents as in the previous review (no layer added, removed or reordered).

Research link: CR.5:log-algebra.8–10 are Kato's toric singularities (Kato 1994), used by Nizioł's log blow-ups (2006), Illusie–Temkin's proof of Gabber's modification theorem (2014) and Abramovich–Temkin's torification (2017); the roadmap's purpose is Hyodo–Kato theory. Rests on the README and on Abramovich–Temkin and the Gabber volume as read.

## Not verifiable

- Kato, *Toric singularities* (Amer. J. Math. 116, 1994): paywalled, cited by locator alone; not touched by this change.
- Whether the quotient isomorphism holds without the separability hypothesis of the pinned declaration was not decided; R01 asks only that the hypothesis be stated.

Automatic checks set aside as false positives: a run of the checks without naming the pull request's second folder reports the three files of ToroidalEmbeddings as changes outside the folder; they are the pull request's own.

## Source issues

- **Gap** in Kato 1994 at Proposition (7.1): the source's argument that log regularity passes to generizations is reported insufficient by Abramovich–Temkin §2.3.10, after Gabber (Kato's text not read); it should be completed as in Gabber–Ramero Theorem 9.5.47 or Ogus Theorem IV.3.6.2; affects the proof; corrected in print at Abramovich–Temkin, Theorem 2.3.11.

## For the human reviewers

- Kato, *Toric singularities* (1994), carries 4 of the 12 locators of sections CR.5:log-algebra.7–10 and could not be read legally; wording and locators there were checked only through Abramovich–Temkin, Illusie, Nizioł and Illusie–Temkin.
