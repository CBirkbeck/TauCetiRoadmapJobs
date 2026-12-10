# Review of CrystallineCohomology (pull request #4801 at 2c21dcb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 62 lines changed since `bd5c946`: accepted, with no finding, no small correction and no format note. The previous review had no finding; its three small corrections and four format notes are all repaired at this head, and each repair was checked against the pinned Tau Ceti (`f98bd9c`), PadicPeriodRings and SchemeAndStackFoundations on main, and Illusie's overview at §1.5. One question to the author on a locator in Kato's *Toric singularities* stands, and the same paper is left to the human reviewers because it could not be read.

## Questions for the author

- Which part of Kato, *Toric singularities*, (6.1) gives the vanishing of `Tor_i` for every `i ≥ 1` stated in CR.5:log-algebra.10? Nizioł (proof of Proposition 4.3) cites (6.1)(iii) and Illusie–Temkin (§3.4.5) cite (6.1)(ii), both for `Tor₁`. The statement is true for every i (previous review), so only the locator depends on the answer; Kato's paper is paywalled and the part number could not be checked. The passage is unchanged at this head.

## Previous findings

The previous review (of `bd5c946`) had no finding (no R-numbered point). Its other remarks:

- C01 (supplier contracts) — repaired: *From Tau Ceti* is pinned at `f98bd9c`, the repository's pin, and lists the nine declarations with their modules; the §0.12 entry reads "CR.5:log-algebra.8 (*Kato's structure theorem at a point*) and CR.5:log-algebra.9 use it".
- C02 (description, "used in .9") — repaired: the description reads "used in .8 and .9" and has a paragraph on the three places where existing text changes.
- C03 (PadicPeriodRings §2.1 → §1.1) — repaired: the five citations for `C_K` read §1.1; no citation of §2.1 for `C_K` remains.
- N01 — repaired: *Log étale cancellation* cites Illusie's overview, §1.5, p.274.
- N02 — repaired: the layer's opening paragraph names the subjects of the four sections.
- N03 — repaired: both Stacks citations name "Cohomology on Sites" once.
- N04 — repaired: the overview bullet reads "Layers 3 and 5–7".

The repairs introduced no new problem: the module names moved in the same commit (`TauCeti.RingTheory.Nilpotent.Exp.Basic`, `TauCeti.RingTheory.Henselian.Teichmuller.Basic`, `TauCeti.RingTheory.WittVector.Frobenius.Basic`) are the files that hold the cited declarations at the pin.

## Verified sound

| Statement | Instances tried | Left side (computed) | Right side (computed / source) | Result; change |
| --- | --- | --- | --- | --- |
| Log étale cancellation (.7) against its new locator | root covers over chart ℕ: h exponent 3, g exponent 2, 6 invertible | h∘g has exponent 6, log étale; g exponent 2, 2 invertible, log étale | Illusie §1.5 (printed p.274): an S-morphism between log étale S-log schemes is log étale | Source supports the statement; none |
| Contract: `MvPowerSeries.eval₂_surjective` | S=ℤ_p, I=(p), R=ℤ discrete, a=p; S=ℤ_(p) | Σ cₙpⁿ, cₙ∈ℤ: every p-adic integer (digit expansion); ℤ→𝔽_p onto | ℤ_(p) not complete: Σ p^(n!) has non-periodic digits, so no limit in S; hypothesis needed | Contract = signature (finite σ, `IsAdic I`, complete, T2, span = I, residue onto); none |
| Contract: `AddSubmonoid.FG.ringKrullDim_addMonoidAlgebra` | ⟨2,3⟩⊂ℤ; ℕ²⊂ℤ²; {0} | dim k[t²,t³]=1; dim k[x,y]=2; dim k=0 | rank of generated group: 1; 2; 0 | Agree; none |
| Contract: `ringKrullDim_eq_of_hasGoingDown_of_map_maximalIdeal_eq` | ℤ_(p)→ℤ_p; k→k[[t]] | dim 1 = 1, (p) generates; flat local, 𝔪·S=0≠(t) | dim 0 ≠ 1 without the maximal-ideal hypothesis | Contract states local rings, going down, noetherian target, 𝔪 generates; none |
| Contract: `StrictHenselization.quotientAlgEquiv` | R=ℤ_(p), I=(p), Ω=𝔽̄_p | R^sh/pR^sh = 𝔽̄_p | colimit for (𝔽_p, 𝔽̄_p) = 𝔽̄_p | Agree; signature has R local, Ω separable over residue field, `R ⧸ I`-algebra with scalar tower, as written |
| Contract: `isNoetherianRing`, `maximalIdeal_eq_map`, `isRegularLocalRing_iff` | k[x,y]_(x,y)/(xy) | not regular: dim 1, embedding dim 2 | strict henselization: dim 1 (𝔪 generates, flat), embedding dim 2, not regular | Agree; all three carry `IsLocalHom (algebraMap R Ω)`, Ω a field, as the lead sentence says |
| Contract: `StrictHenselization.indEtale` | signature | `[CommRing R] [CommRing Ω] [Algebra R Ω]` only | "for any commutative ring pointed in any commutative ring" | Agree; none |
| Contract: `exists_residueFieldSection` | signature | `[Field k] [IsLocalRing R] [Algebra k R] [IsAdicComplete 𝔪 R]` ⊢ ring section of residue | "a complete local ring containing a field has a coefficient field" | Agree; none |
| PadicPeriodRings §1.1 for `C_K` | main | §1.1 constructs `PadicFieldCompletion`; §2.1 uses it | five citations read §1.1 | Resolves; none |
| PadicPeriodRings "Layers 3 and 5–7" | main | Layer 3 de Rham period rings; 5 crystalline/semistable; 6 period functors; 7 fixed fields | overview bullet | Agree; none |
| SchemeAndStackFoundations §0.12 | main | *Scheme.isHenselization_strictLocalRing* is in §0.12 | on the *Needs:* lines of .8 (at a point) and .9 | Agree with the contract entry; none |

The rows of the previous review for the untouched statements (CR.5:log-algebra.7–10 and the two `Suggested.lean` theorems) stand as in the previous review, of `bd5c946`.

- Source locators checked against the text: 1 (Illusie 2002 §1.5, printed p.274, Illusie2002 lines 162–173). None of the 15 seeded targets lies in a changed passage; no README locator is flagged as unverified.
- Library declarations opened at the pin `f98bd9c`: 9 new contract entries (in `RingTheory/LocalRing/CoefficientField.lean`, `RingTheory/MvPowerSeries/Evaluation/Basic.lean`, `Algebra/MonoidAlgebra/KrullDimension.lean`, `RingTheory/KrullDimension/Fiber.lean`, `RingTheory/StrictHenselization/{IndEtale,Noetherian,MaximalIdeal,Quotient}.lean`, `RingTheory/RegularLocalRing/StrictHenselization.lean`) and the 8 declarations behind the three moved module names; all present under the cited names and modules.
- Cross-roadmap citations resolved: PadicPeriodRings §1.1, §2.1, Layers 3 and 5–7 on main; SchemeAndStackFoundations §0.12 on main.
- Record: against the merge base `8767275`, no layer, section or Lean declaration removed or renumbered; the only heading that changes is *From Tau Ceti* (its pin).
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line. No path changed outside the two roadmap folders of the pull request.
- Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: two warnings, both `declaration uses sorry` (lines 49 and 82). The file is unchanged; signatures show no lost binder.
- Pull request text: title and description read against this head; the description states the four added sections, the supplier, the contract entries, the pin and module-name moves, the §1.1 citations, "Layers 3 and 5–7", the two Stacks citations and that nothing is renumbered. Nothing contradicted.
- Overlaps: eight other open pull requests change this roadmap, each merging cleanly with this head; the description's shared-folder paragraph gives the order. No cited id dropped, no second copy.

Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. Owner of log étale cancellation, Kato's structure theorem, generization and Tor-independence: CrystallineCohomology (as in the previous review; the change adds no object).

Source independence: changed passages only; 2 passages compared with 1 source (the statement and proof sketch of *Log étale cancellation* with Illusie 2002 §1.5), none shared; the new contract prose was compared with the docstrings of the nine Tau Ceti declarations and restates their signatures in its own words; largest share in the changed passages Illusie 2002, 1 of 1 locator; contents not compared, since no layer is added, removed or reordered.

Research link: CR.5:log-algebra.8–10 are Kato's toric singularities (Kato 1994), used by Nizioł's log blow-ups (2006), Illusie–Temkin's proof of Gabber's modification theorem (2014) and Abramovich–Temkin's torification (2017); the roadmap's purpose is Hyodo–Kato theory. Rests on the README and on Abramovich–Temkin and the Gabber volume as read.

## Not verifiable

- Kato, *Toric singularities* (Amer. J. Math. 116, 1994), (3.2), (6.1), (7.1): paywalled, no legal copy; corroborated through Abramovich–Temkin, Illusie, Nizioł and Illusie–Temkin in the previous review. Unchanged passages.
- The printed page ranges of Exposés VI and VIII in Astérisque 363–364: only arXiv:1207.3648v1 was read. Unchanged passages.

## Source issues

- **Gap** in Kato 1994 at Proposition (7.1): the source's argument that log regularity passes to generizations is reported insufficient by Abramovich–Temkin §2.3.10, after Gabber (Kato's text not read); it should be completed as in Gabber–Ramero Theorem 9.5.47 or Ogus Theorem IV.3.6.2; affects the proof; corrected in print at Abramovich–Temkin, Theorem 2.3.11.

## For the human reviewers

- Kato, *Toric singularities* (1994), carries 4 of the 12 locators of sections CR.5:log-algebra.7–10 and could not be read legally; wording and locators there were checked only through Abramovich–Temkin, Illusie, Nizioł and Illusie–Temkin.
