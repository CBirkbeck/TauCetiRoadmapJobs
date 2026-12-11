# Review of RefinedTraceMethods (pull request #5304 at 2c3a763)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `88b1f7a`. Accepted with no finding. The one changed sentence, in the SolidAnalyticRings contract, cites EnhancedDerivedSheaves §E5:presentability.6, which this pull request adds and which, at this head, still states the interchange of κ-filtered colimits with κ-small limits for spaces and spectra; that covers the ω₁, countable case SolidAnalyticRings §4.1 takes for the arbitrary-coproduct passage of its §6.4. The previous review had no finding to repair. There are two small corrections (one about the changed sentence, one about untouched text), no format note, and one point of scope and licence for the human reviewers.

## C01 — The changed sentence drops the only condition the bullet recorded, while SolidAnalyticRings §6.4 still rests on a statement its supplier does not yet have

In the SolidAnalyticRings entry of the supplier contracts (README line 4148), the sentence used to end "and is consumed with that condition"; it now names only the interchange of EnhancedDerivedSheaves §E5:presentability.6. The sentence is true. But a reader of this bullet now takes §6.4 as resting on nothing open, and SolidAnalyticRings at this head says otherwise: the *Needs* line of its §6.4 (line 603) lists "§4.2 (independent bounds)", whose own *Needs* (line 409) still carries the declaration against VStackSheavesAndLisseCategories for the independent-union law of countable products, and its sentence on this roadmap (line 781) says of §6.4 that "its integer null-family step rests on the independent-bounds law used in §4.2, the one named gap of §§1–6". That dependence was there on `main` too; the old wording simply did not name it.

The bullet would agree with its supplier if the sentence went on, for example, "…E5:presentability.6, and its integer null-family step on the independent-bounds law of SolidAnalyticRings §4.2". HabiroCohomologyFoundationsPartII, which cites the same §6.4, could take the same clause.

## C02 — Untouched text: README, citations of AInfCohomology §AI.7.2 (lines 539 to 4146): four Lean names are attributed to AInfCohomology, which declares none of them

`AInf.Trace.tate`, `AInf.Trace.tateFinite`, `AInf.Trace.tateOrbit` and `AInf.Trace.completedTateComparison` appear at README lines 539, 821, 825, 1193, 1197, 1258, 1380, 1418, 2102, 2331 and in the AInfCohomology contract at 4146. A reader who searches for them to find the supplier's statement finds nothing: AInfCohomology's README and `Suggested.lean` at this head contain no `AInf.Trace` name, and neither do the pinned Tau Ceti and Mathlib. §AI.7.2 does state the objects, in its unit titled *Circle actions, homotopy fixed points and Tate constructions* (AInfCohomology README line 3513).

Line 4146 already cites that unit by title. A separate pull request could cite the unit by its title at the other lines, or write the names in prose as proposed names. The change under review does not touch these lines.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result/change |
|---|---|---|---|
| EnhancedDerivedSheaves §E5:presentability.6, spaces (cited by changed line 4148) | κ=ω, J=ℕ, K two points; K=∅; control K=ℕ discrete | `F(n,−)={0..n}`: ℕ×ℕ on both sides. K=∅: colim of ∗ over ℕ is ∗, and ∗. Control `F(n,k)=∗ (k<n), ∅`: ∅ versus ∗. | Pass; "fewer than κ simplices" is needed. |
| §E5:presentability.6, spectra | κ=ω₁, J=ω₁, K=ℕ discrete; control κ=ω, J=ℕ | `F(α,k)=𝕊 (k<α), 0`: for α≥ω both sides have π₀=∏_ℕℤ. Control: left π₀=⊕ℤ, right ∏ℤ. | Pass; covers §4.1's countable K at ω₁. |
| The dependency the changed sentence states | SolidAnalyticRings §6.4 *Needs* (603), §4.1 (389–393), contract (833) | §6.4 needs "§4.1 (the arbitrary-coproduct passage)"; §4.1 has J ω₁-filtered, K countable, and needs E5:presentability.6. | Pass; sentence accurate. §6.4 also needs §4.2: C01. |
| SolidAnalyticRings §6.4 as the bullet records it | p=2, X=Y=𝕊^∧_2; X=Hℚ (not p-complete) | Both sides `e_2(𝕊^∧_2)`, π₀(∗)=ℤ₂; unit ℤ→ℤ₂ injective, not onto: lax, not strong. `lim_r δ(Hℚ/p^r)=0`, so e_p is not faithful off p-complete X. | Pass; p-completeness and "lax" are needed. |
| Wagner 2.11(d) comparison in §6.2 (affected passage importing §6.4) | P=R=δ𝕊; control M=P=∏_ℕδ𝕊 | P=R: M→M identity. Control: π₀ is `⊕_m∏_nℤ` versus `∏_n⊕_mℤ`; the identity of P lies only in the second. | Pass; nuclearity of M is needed. |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, SolidAnalyticRings bullet (line 4148) | SolidAnalyticRings §§1.1–1.5, 2.1–2.4, 6.4 | yes (§6.4 at README 589, *Needs* 603) | yes | §6.4 states e_p, the tensor equivalence, the completed unit and the lax inclusion as the bullet records them. |
| same | SolidAnalyticRings §4.1, the interchange it takes | yes (389, *Needs* 393, contract 833) | yes | No declaration remains on §4.1 at this head; it cites E5:presentability.6. |
| same | EnhancedDerivedSheaves §E5:presentability.6 | yes, added by this pull request as the last unit of Layer E5:presentability (README 1826; consumer entry 3032); absent on main | yes | Every infinite regular κ, small κ-filtered J, K with fewer than κ nondegenerate simplices; spaces (HTT 5.3.3.3) and spectra. |

- Previous review (of `bcc3230`): accepted, no finding, so nothing to check for repair. The folder is unchanged since; EnhancedDerivedSheaves and SolidAnalyticRings changed (15 and 2 lines), and both were read again at this head.
- Source locators checked against the text, 3: Wagner Paragraph 2.2 (w lines 452–462: fully faithful p-complete embedding, p-completeness of the bounded-below solid tensor, symmetric monoidal on bounded-below objects), Definition 2.10 and Theorem 2.11(a)–(d), printed p. 16 (w lines 662–687).
- Cross-roadmap citations resolved, 6: EnhancedDerivedSheaves §E5:presentability.6 (1826, 3032); SolidAnalyticRings §4.1 (389–393), §4.2 (403–409), §6.4 (589–603), its sentence on this roadmap (781) and its contract (833); AInfCohomology §AI.7.2 (3513). HabiroCohomologyFoundationsPartII 467 and 531 cite §6.4 and E5:presentability.6 the same way.
- Library: the four `AInf.Trace.*` names searched in the Tau Ceti and Mathlib pins, no declaration. `Prismatic.Trace.rationalBeilinson` belongs to the `Prismatic.Trace` API of PrismaticCohomologyPartIII (README 737 on main), as cited.
- Automatic checks: the worker's run on this head passed (one note on the bare `import Mathlib`, never a finding). Dependency check output: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The diff outside the 37 folders the pull request names as its own is empty. No `gap:` token or "must provide" in this README.
- Elaboration: `lake env lean` on `TauCetiRoadmap/RefinedTraceMethods/Suggested.lean` exits 0 with no output. The file is unchanged, declares nothing (its docstring names each headline as not statable and the missing carriers), has no `sorry` and no `set_option`; so no binder comparison and no one-tactic probe apply.
- Pull request text against the head: the description counts "two further roadmaps in which a mention of a closed declaration is repaired", which is what this folder's change is, and its table gives §E5:presentability.6 to SolidAnalyticRings. No heading, layer, headline or declaration is removed (9 layers at the merge base, 9 here); no supplier is added or dropped. Seven other open pull requests conflict with this one in other folders only, none in this folder.
- Seeded sample: none of the 15 targets lies in the changed line or in a passage it affects. §6.2 was read as the passage that imports §6.4; the other uses of §6.4 (lines 2792, 2863, 3376, 4111) state no condition the change contradicts.

Overlap check: read RefinedTraceMethodsPartII, HabiroCohomologyFoundationsPartII and HabiroCohomologyFoundations (main and this head); nothing shared. The change adds no object: the interchange is owned by EnhancedDerivedSheaves §E5:presentability.6 and the p-complete comparison by SolidAnalyticRings §6.4.

Source independence: changed passages only. 1 changed passage (no source locator; its one technical phrase is the theorem's standard name) and 2 affected passages (the §6.4 record of the bullet, §6.2) compared with 1 source (w, 2.2 and 2.10–2.11): no run shared beyond two- or three-word terms the mathematics forces. Largest share w, 66 of 318 locators (the earlier count; the change adds no locator). Contents not compared again: the diff adds, removes or reorders no layer.

Research link: the layers state the trace theorems of Dundas–Goodwillie–McCarthy (1997) and Clausen–Mathew–Morrow (2018), the Cartier description of Antieau–Nikolaus (2018), Wagner's q-Hodge comparison over ku (2025) and the Beilinson square of Antieau–Mathew–Morrow–Nikolaus (2020). The line rests on the README's overview and the sources cmm, an, ammn and w.

## Not verifiable

- HTT Proposition 5.3.3.3 (printed p. 394), which EnhancedDerivedSheaves §E5:presentability.6 cites for the statement the changed line relies on, is not among this roadmap's cached sources and this README does not cite it. The statement was checked by computation instead (first two rows of the table).

## Source issues

- none

## For the human reviewers

- **Scope/Licence.** The source with the largest share of locators, `w` (66 of 318), is an arXiv preprint of 2025 (Wagner), and the framed comparison of §6.10 rests on it; `d-thesis` is a 2025 Ph.D. thesis.
