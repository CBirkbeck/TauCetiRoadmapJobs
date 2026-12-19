# Review of LocalFieldsRamificationPartII (pull request #1813 at 4936ba9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `50e96f1`. The change replaces the supplier gap for `cd_p(G_F) ≤ 1` in characteristic `p` by a citation of ProfiniteCohomology §11.9, which the same pull request adds; the five changed passages, the cited section, the route of §3.5 and the pinned declarations it names were checked, and no finding remains. Accepted; one small correction about untouched text and no format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, §2.1 and the SchemeAndStackFoundations contract, still leave two statements to be provided by a supplier

The Needs line of §2.1 (line 593) and the two contract lines under "From TauCetiRoadmap.SchemeAndStackFoundations" (lines 1833 and 1837) ask SchemeAndStackFoundations for descent of finite presentation and of étaleness from the source of a faithfully flat morphism (EGA IV, 17.7.5(iv) and 17.7.7). SchemeAndStackFoundations on main states neither: its README has no occurrence of either number, and no other roadmap, on main or open, states them. So §2.1 rests on two statements nobody owns, exactly as §3.5 did before this change.

This pull request did not write those lines and is not asked to change them. For a separate pull request, the repair is the one made here for §3.5: state the two results in SchemeAndStackFoundations as new sections at the end of its Layer 1, and cite them by their ids from §2.1 and the contract.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.5 route, bound `cd_p(G_κ) ≤ 1` now cited from ProfiniteCohomology §11.9 | `κ = 𝔽_p`; `κ` separably closed; `κ` imperfect; `p = 2`; residue characteristic 0 | `cd_p Ẑ = 1 ≤ 1`; `cd_p 1 = 0 ≤ 1`; `Gal(κᵃ/κ) = Gal(κˢ/κ)`, bound unchanged; Artin–Schreier needs no oddness; route not used (`p = 1` case stated apart) | holds | none |
| §3.5 route, `cd_p(G_K/W) = cd_p(G_κ)` | `K = ℚ_p`: `G_K/W` has kernel `I/W ≅ ∏_{ℓ≠p} ℤ_ℓ` onto `G_κ = Ẑ` | Sylow pro-`p` of `G_K/W` is `ℤ_p`, of `Ẑ` is `ℤ_p`; both `cd_p = 1` | holds | none |
| Contract line §11.9: `H²(G_F, ℤ/p) = 0` and `cd_p ≤ 1` | `F = 𝔽_p`; `F = 𝔽_p((t))` at `ℓ ≠ p` | `H²(Ẑ, ℤ/p) = 0`; long exact sequence: `H¹(Fˢ) = 0 → H²(ℤ/p) → H²(Fˢ) = 0`; `cd_ℓ = 2`, so the bound is only at `p`, as stated | holds | none |
| Summary sentence and scope bullet: the bound "is ProfiniteCohomology §11.9" | the section at this head | heading `### 11.9 Fields of characteristic p`, statement `TauCeti.cohomologicalDimensionAt p (Field.absoluteGaloisGroup K) ≤ 1` for every field of characteristic `p` | agrees | none |
| Layer 3 Dependencies: "ProfiniteCohomology Layer 11 (with §11.9 …)" | read as a supplier citation by the dependency and section checks | 173 edges, 0 problems; 0 section findings | resolves | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.5 (route and Needs) | ProfiniteCohomology §11.9 | yes, at this head (end of Layer 11, before its Examples) | yes: `cd_p G_K ≤ 1` for every field of characteristic `p`, on `Field.absoluteGaloisGroup` | main has no §11.9 yet; the section arrives with this pull request |
| Layer 3 Dependencies | ProfiniteCohomology Layer 11, §11.9 | yes | yes: `cd_p` and the bound | — |
| Scope and ownership (bullet on the bound) | ProfiniteCohomology §11.9 | yes | yes: route by Artin–Schreier and `Hⁱ(G_F, Fˢ) = 0`, steps 1–2 of §11.9 | — |
| Exact supplier contracts, From ProfiniteCohomology | ProfiniteCohomology §11.9 | yes | yes: `H²(G_F, ℤ/p) = 0` is step 2, the bound is the statement | — |

- Source locators checked against the text: 1 (`kpr86` Theorems 2.1–2.2 and Proposition 2.4, `kpr86` lines 154–211: the group form (ii) and `G/G_u ≅ G_κ`, `[G_u : G_r]` prime to `p`, as the changed route uses them). None of the 15 seeded sample targets lies in a changed or affected passage; the README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.IsProPSylow.map_of_surjective` (`Topology/Algebra/Group/Profinite/Sylow/Functoriality.lean`), `TauCeti.exists_isProPSylow` (`…/Sylow/Existence.lean`), `TauCeti.IsProPSylow.cohomologicalDimensionAt_eq` (`…/Sylow/CohomologicalDimension.lean`), `TauCeti.cohomologicalDimensionAt` (`…/ContCohomology/CohomologicalDimension/Basic.lean`), `TauCeti.additiveHilbert90` (`FieldTheory/GaloisCohomology/AdditiveHilbert90.lean`), `TauCeti.IsProP.cohomologicalDimensionAt_le_iff_subsingleton_cohomFp` (`…/ProP/CohomologicalDimension.lean`). The pin has no bound `cd_p ≤ 1` for the full absolute Galois group in characteristic `p` (`FieldTheory/Galois/AbsoluteGaloisGroup/CohomologicalDimension.lean` compares extensions only), so §11.9 duplicates nothing there.
- Cross-roadmap citations resolved: 4, all to ProfiniteCohomology §11.9 at this head. Citations of this roadmap's §3.5 by DefectOfValuedFields (two places) are unaffected: the statement of §3.5 is unchanged.
- Record: 0 headings removed or added, 7 layers kept, 0 Lean declarations changed.
- Dependency check: `depcheck: 50 roadmaps, 173 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 50e96f19c6b8`.
- Elaboration of `TauCetiRoadmap/LocalFieldsRamificationPartII/Suggested.lean` (unchanged by the pull request): `sorry` the only warning. The worker's automatic checks all passed.
- Pull request text: the two sentences about this roadmap ("it resolves `gap:char-p-galois-h2-vanishing` …, which now cites it"; "the marker and its supplier contract now cite §11.9") agree with the head; no `gap:char-p-galois-h2-vanishing` remains in the folder.
- No file outside the six folders of the pull request is changed.

Overlap check: read DefectOfValuedFields, RamificationOfCompleteDiscretelyValuedFields, AdicCoefficientsAndComparisonsPartII; nothing shared (none states a cohomological-dimension bound). LocalAnabelianGeometryPartII on main states `cd_p Γ_K(p) ≤ 1` for the maximal pro-`p` quotient, a different group; the bound for `G_F` has the single owner ProfiniteCohomology §11.9.

Source independence: changed passages only; 5 passages compared with 1 source read (`kpr86`) and with ProfiniteCohomology §11.9, none shared; the arrangement was not compared, the change adding, removing and reordering no layer; `serre-cg` could not be read (below).

Research link: the roadmap proves the splitting `Kᵗ ⊗_K E ≅ Kᵃ` of Kuhlmann, Pank and Roquette (1986) and the tame-field theory Temkin (2017) uses for desingularization by `p`-alterations; DefectOfValuedFields uses §3.5 for its purely wild complements. Rests on the README's summary and on `kpr86` §2, `temkin17` p. 97.

Scope: mainstream mathematics — the change adds no section, target or source and passes without more; headline sources verified from their first pages: Kuhlmann–Pank–Roquette, Manuscripta Mathematica 55 (1986); Temkin, Annals of Mathematics 186 (2017), 97–126.

## Not verifiable

- Serre, *Galois Cohomology*, II §2.2, Proposition 3 and Corollary 1 (`serre-cg`): recorded as uncertified, no text to read. The locator is unchanged from main; the statement was checked as mathematics instead (the table above).

## Source issues

- none

## For the human reviewers

- none
