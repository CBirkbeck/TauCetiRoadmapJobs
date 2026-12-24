# Review of HabiroRings (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of 3 changed lines since `1fc077c`. The one line of the README that changed, the *Needs:* paragraph of §2.7, now also names EnhancedDerivedSheaves §E5:spectra-comparison.1 (`moduleSpectra_equiv_derived`), which repairs the small correction of the previous review; that section exists at this head and states the symmetric monoidal comparison §2.7 uses. The other changed line, `core = true` in `metadata.toml`, is `main`'s and is right for a number-theory roadmap. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous review had no finding. Its small correction C01 — repaired: §2.7's *Needs:* line now reads "EnhancedDerivedSheaves §E5:spectra-comparison.1 (`moduleSpectra_equiv_derived`); EnhancedDerivedSheaves §E5:spectra-comparison.2 (`symmetricSpectra_equiv_spectra`)". The repair introduces no new problem: both ids resolve and the section check reports no cycle.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Left / constructed value | Right / required value | Result / change |
|---|---|---|---|---|
| §2.7 "comparison with derived modules over an Eilenberg–Mac Lane ring is symmetric monoidal" (its *Needs:* changed) | R=ℤ, M=N=ℤ/p | `π_*(Hℤ/p ∧_{Hℤ} Hℤ/p)`: ℤ/p in degrees 0 and 1, 0 above | `Tor₀^ℤ=ℤ/p`, `Tor₁^ℤ=ker(p on ℤ/p)=ℤ/p`, higher Tor 0 | Pass; the Check of the cited §E5:spectra-comparison.1 gives the same value |
| cited EnhancedDerivedSheaves §E5:spectra-comparison.1 | which section states `Mod_{HR}(Sp) ≃ D(R)` symmetric monoidally | .1: every commutative R, HR to R[0], relative tensor to `⊗ᴸ_R`; HA 7.1.2.13, p.1212 | §2.7 cites HA 7.1.2.13, printed p.1212, for the same comparison | Pass: the citation now names the owner |
| §2.7 restriction along `ℛ→Hℤ[q^{±1}]` only lax monoidal | M=N=Hℤ[q^{±1}] | ℛ-relative tensor `(Hℤ∧Hℤ)[q^{±1}]`, π₂=𝔽₂[q^{±1}] | tensor over Hℤ[q^{±1}] is Hℤ[q^{±1}], π₂=0 | Pass: not strong monoidal, as stated |

The rows for untouched statements stand as in the previous review, of `1fc077c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.7 | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, at this head (README line 1931) | yes: symmetric monoidal `Mod_{HR}(Sp) ≃ D(R)` for every commutative R, relative tensor to derived tensor, mapping spectra to derived Hom | the added item; repairs the earlier C01 |
| §2.7 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes (line 1947) | yes: `DK(SpΣ,W_st) ≃ Sp` symmetric monoidal, concrete HR to `eilenbergMacLane R`, concrete HR-modules to `Mod_{HR}(Sp)` | unchanged since `1fc077c` |
| §2.7 | EnhancedDerivedSheaves §E5:abstract | yes (line 1437; .2 line 1457, .3 line 1495) | yes: algebras, modules, monoidal localization | untouched item |
| §2.7 | EnhancedDerivedSheaves Layer E3 | yes (line 1087) | yes: adjoints and coherent diagrams | untouched item |
| §2.7 | BordismFormalGroups §F6.5 | yes (line 3216) | yes: unit-adjoined monoidal localization, as §E5:spectra-comparison.2 uses it | untouched item; supplier text is main's |
| §2.7 | GeneralizedCohomology §§G2.1–G2.7 | yes (lines 421–796) | yes: symmetric spectra, stable model, concrete HR | untouched item; supplier text is main's |
| §2.7 | DerivedModuleAlgebra §§1.1–1.5 | yes (lines 1821–2116) | yes: tower limits, derived completion, quotient towers | untouched item; supplier text is main's |
| §2.7 | HabiroCohomologyFoundations §0.1 | yes (line 83) | yes: Habiro-complete modules and the completed tensor | untouched item; supplier text is main's |
| §2.7 | HabiroCyclotomicCompletions §1.4 | yes (line 497) | yes: factorial polynomials and the full completion | untouched item; supplier text is main's |

- Source locators checked against the text this round: 1, the locator the changed item rests on ([HA] Theorem 7.1.2.13, printed p.1212, as §2.7 and §E5:spectra-comparison.1 both give it; read at HA line 46530 in the previous review, the text unchanged). §2.7 is the only sampled target the change touches.
- Cross-roadmap citations resolved at this head: 9 (table above); the five suppliers other than EnhancedDerivedSheaves are not changed by this pull request.
- Automatic checks: all passed at this head.
- Dependency check: `depcheck: 118 roadmaps, 534 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` of `TauCetiRoadmap/HabiroRings/Suggested.lean` gives seven `sorry` warnings (lines 37, 51, 95, 106, 133, 144, 165) and nothing else; the file is `main`'s.
- Record: against the merge base the folder changes by this one line; no layer, heading or item removed, retitled or renumbered; no gap token or contract wording added.
- Pull request text: "Against `main` this pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" agrees with the diff (91, 15, one record file); "Citations elsewhere of a single section's title or object name that section" describes this folder's change.

Overlap check: read HabiroCohomologyFoundations, HabiroCohomologyFoundationsPartII, QWittVectors; nothing shared. The changed line cites EnhancedDerivedSheaves for a comparison that roadmap owns and restates none of it; no other open pull request changes this folder.

Source independence: changed passages only; 1 passage compared with 1 source (HA), none shared (the added text is a dependency clause naming a supplier section); largest share Q; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap builds Wagner's relative Habiro ring and its spectral completion ([Q], 2025, Appendix B) and compares it with the Habiro ring of a number field of Garoufalidis, Scholze, Wheeler and Zagier ([G], 2024). Rests on the README summary and on [Q].

Scope: mainstream mathematics — number theory; the change adds no section, target or source to a roadmap on `main`. The central completion is Habiro, Publ. RIMS Kyoto Univ. 40 (2004), 1127–1146 (venue read on the article's first page); [Q] and [G] are arXiv preprints building on it; no cited author matches the pull request's author.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's record file under `goals/fingerprint-changes/` were not checked.
- The sampled targets other than §2.7 lie in text the change does not touch or affect; this re-review did not verify them again.
- The description's tree-wide counts of sections and fingerprints concern the whole repository, not this folder; not checked.

## Source issues

- none

## For the human reviewers

- none
