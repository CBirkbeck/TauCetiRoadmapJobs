# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #4656 at 30a5c54)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `a7a9df2`: the Layer 5 introduction now imports the crystalline predicate from PadicPeriodRings §7.3 alone, which is the section that defines it at this head, and the description now names the other open revision of the ShortGRH READMEs. The previous review had no findings; both of its small corrections are repaired and nothing new was introduced, so the folder is accepted. One format note on untouched text is carried, not blocking, and one point of scope is left for the human reviewers.

## N01 — Untouched text: `## Results taken from other roadmaps` lists neither PadicPeriodRings nor CrystallineRepresentationsAndKisinModules

The Layer 5 introduction imports the crystalline predicate from PadicPeriodRings §7.3 and the `B_max` criterion and `MaxAdmissibleAlong` from CrystallineRepresentationsAndKisinModules §§3.1, 7.2 (g), but the closing list of results taken from other roadmaps has no entry for either. For a separate pull request: one bullet there for each, with the sections and "Used in 5.1, 5.2".

## Previous findings

- The previous review, of `a7a9df2`, had no finding (no R01); its other remarks are accounted for here.
- C01 (previous) — repaired: "with the crystalline predicate imported from PadicPeriodRings §7.3 and the auxiliary `B_max` criterion proved equivalent by CrystallineRepresentationsAndKisinModules §7.2(g)" (Layer 5 introduction, line 971).
- C02 (previous) — repaired: the description now says "#3533 changes the ShortGRH consumers" in its sentence on overlapping pull requests, with the same landing order.
- N01 (previous) — not repaired: untouched text; written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 5 intro: the crystalline predicate is that of PadicPeriodRings §7.3 (changed line) | Location of the definition at this head | `IsCrystalline V` defined in §7.3 only (`α_cris,V` an isomorphism); §7.1 fixed fields, §7.2 regularity, §7.4 fundamental sequence do not define it. | True, exact | none |
| Cited predicate: `α_cris,V : B_cris⊗_{K₀}D_cris(V) → B_cris⊗V` is an isomorphism | `V = 0`; `V = ℚ_p`; `V = ℚ_p(1)`; `V = ℚ_p(η)`, η ramified of finite order, `K = ℚ_p` | `0→0` iso. `D = K₀`, α identity. `D = K₀·t⁻¹⊗e`, α iso (`t` a unit). `D = 0`, α: `0 → B_cris` not onto. | Separates crystalline from non-crystalline | none |
| Layer 5 intro: predicate "needs neither finite `ℚ_p`-dimension nor a chosen coefficient field" (depends on the cited section) | §7.3 text at head; `V = ℚ̄_p` trivial | §7.3 states no finite-dimension, coefficient-field or continuity hypothesis; `D_cris = K₀⊗ℚ̄_p`, α is tensor associativity, an isomorphism. | True at head | none |
| Layer 5 intro: `B_max` criterion equivalent by CrystallineRepresentationsAndKisinModules §7.2(g) (sibling changed since `a7a9df2`) | Item (g) at head | (g): comparison map of PadicPeriodRings §7.3 is an isomorphism iff `MaxAdmissible`, for any rational representation of `(Γ,j)`; both roadmaps now cite §7.3. | Resolves, consistent | none |
| Record of the roadmap on `main` | README at merge base against head | 11 layers at both; 0 headings removed, added or retitled; 1 line changed. | Record kept | none |

The rows of the previous review for untouched statements stand as in that review, of `a7a9df2`.

- Source locators checked against the text: 0. The changed line is a cross-roadmap citation with no source locator; none of the fifteen sampled targets (1.1, 2.3, 4.3, 4.4, 6.2, 7.2, 7.6, 8.2, 8.4, 8.5, 9.1, 10.1, 11.1, 11.2, 11.3) lies in the changed passage, and 11.2 depends on it only through Layer 5's imported predicate, checked above; the README flags no locator as unverified.
- Library declarations opened at the pin: 0 needed; `Suggested.lean` declares nothing and is unchanged.
- Cross-roadmap citations resolved at this head: 4. PadicPeriodRings §7.3 (and that it is the only occurrence of that roadmap in the README); CrystallineRepresentationsAndKisinModules §3.1 (`MaxAdmissibleAlong`, and its own import of PadicPeriodRings §7.3), §7.2 (g).
- Dependency check: `depcheck: 45 roadmaps, 196 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Elaboration of `Suggested.lean` with `lake env lean`: no error and no warning (the file states no declaration; its docstring names the headlines as not statable, unchanged from `main`). The `#check @name` comparison and the one-tactic probe have no target: 0 declarations.
- The pull request's text against this head: PadicPeriodRings has 8 layers and 42 numbered sections as the description says; the description states that consumer citations are updated and names the overlapping revisions, including the one that changes this README. No sentence contradicted for this folder.
- Changes outside the folder: all lie in the roadmap folders the pull request lists as its own; nothing outside `TauCetiRoadmap/`, and the family index files of `TauCetiRoadmap/ShortGRH/` are unchanged against `main`.
- Overlap facts: no id this README cites is dropped by an open pull request or defined only by an open revision; this pull request drops no id of this roadmap; #3533 changes the same README and is now named in the description with the landing order.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts, SelmerBoundsForAnticyclotomicTwists; nothing shared by the changed passage (the crystalline predicate is owned by PadicPeriodRings §7.3 and imported here and in CrystallineRepresentationsAndKisinModules; this roadmap states no predicate of its own).

Source independence: changed passages only: 1 passage compared with 0 sources (the changed line is a cross-roadmap citation with no source locator) and with its supplier's text at PadicPeriodRings §7.3, no wording shared beyond the section number; the arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: The README states the arithmetic used by a formalised route to the Riemann hypothesis for Dirichlet `L`-functions (`[ShortProof]`), and relates its cocycle counts to the Greenberg–Wiles formula, Grunwald–Wang (Wang 2014), Stickelberger-type annihilation (Coates–Sinnott 1974) and Rubin 1991; rests on the README's summary and references.

## Not verifiable

- Nothing in the changed or affected passages needed a text that could not be read.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's principal source, `[ShortProof]`, is a public Lean repository (folder `grh` of lsernau/grh-lean at a fixed commit), not a refereed publication; the README's References section names it first. The roadmap is already on `main`; this change does not alter that.
