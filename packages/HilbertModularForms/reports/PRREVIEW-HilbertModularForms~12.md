# Review of HilbertModularForms (pull request #5162 at 46dbfa0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `e0866ca`, and this round read the pull request's title and description against the head. The previous review had no finding, and none arises: the description's statements about this folder (the nine new sections, the one changed paragraph of §2.7, the division of labour with the three neighbouring roadmaps, the pins, the conflicting pull requests) agree with the head. There are two small corrections, one in the description's list of new citations and one carried over about untouched Layer 0 text, and no format note; one licence fact is left for the human reviewers.

## C01 — The description's list of new citations names GlobalNumberFields Layer 1 only, while §§2.8 and 6.5 also newly cite its Layer 7

A reader who takes the paragraph "New citations between roadmaps" as the list of what this change makes HilbertModularForms depend on misses one layer. The description says "2.8 and 6.5 cite GlobalNumberFields Layer 1 … HilbertModularForms cited none of these sections before". At this head §2.8 needs "GlobalNumberFields Layers 1, 2, 7 and 9" (README line 754) and §6.5 needs "GlobalNumberFields Layers 1 and 7" (line 1912). The README at the merge base cites that roadmap's Layers 2, 3A, 4, 9 and 10 and never Layer 7 (congruence subgroups and the ray-class dictionary), so Layer 7 is as new as Layer 1.

The sentence would read: "2.8 and 6.5 cite GlobalNumberFields Layers 1 and 7 (2.8 also Layers 2 and 9, which the README cited already)". No file needs a change.

## C02 — Untouched text: Layer 0 (§§0.1–0.3 of `TauCetiRoadmap/HilbertModularForms/README.md`) names none of the Tau Ceti declarations that now realise it

Carried over from the previous review, unchanged, and for a separate pull request: a reader of §§0.1–0.3 cannot tell that the domain, the group, holomorphy and the slash exist in the library (`TauCeti.HilbertModularForm.UpperHalfSpace`, `gl2Pos`, `IsHolomorphic`, `tracePairing`, `expTrace`, `Weight`, `slashFactor`, in `TauCeti/NumberTheory/ModularForms/Hilbert/`). Each section would gain an *In Tau Ceti:* line. This pull request did not write that text and is not asked to change it.

## Previous findings

- none: the previous report (of `e0866ca`) had no finding. Its one small correction, C01 on Layer 0, concerns untouched text and stands as C02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| AdelicAlgebraicGroups §1.6, compact open clause without `p_v(U) = U_v` (changed since `e0866ca`; behind §5.4, which §§6.5–6.6 cite) | `G = GL₁`, `F = ℚ`, `U = {u ∈ Ẑ^× : χ₄(u₂)χ₃(u₃) = 1}`, `v = 2` | `U_v = ι_v⁻¹(U) = 1 + 4ℤ₂`, compact open; `p_v(U) = ℤ₂^× ≠ U_v`; `U^{(v)} = {u₂ = 1, χ₃(u₃) = 1}`, compact open in `ker p_v` | holds without the hypothesis | none |
| The same clause, general | `ι_v` a closed embedding, `ker p_v` closed | `ι_v⁻¹(U)` open by continuity, compact as `U ∩ ι_v(G(F_v))` is closed in `U`; `U ∩ ker p_v` open and closed in `U` | holds | none |
| §6.7 item *The level `K₁(𝔫)`* against OrdinaryAutomorphicFormsAndModularityLifting §2.13 | text of §2.13 at this head against `e0866ca` | §2.13 has 0 changed lines; the changes in that README are the two layer guides, two Checks of §2.14 (`q` prime) and the pins sentence | citation unaffected | none |
| Description: "fourteen sections" | table of new sections | `2 + 9 + 3 = 14`; the nine HilbertModularForms headings equal the nine added `###` headings of the folder | holds | none |
| Description: §2.7 is the only changed existing text here | lines removed against the merge base | 1 removed line, the end of §2.7's needs paragraph; head reads "finite-level comparison; §§5.2, 6.1–6.2." | holds | none |
| Description: pins `9a422c5`, `f98bd9c` | `lake-manifest.json` | Mathlib `9a422c5b…`, Tau Ceti `f98bd9c3…` | holds | none |
| Description: "README files only (3); no Lean file changes" | diff against `main` | 3 files, all `README.md`; 1861 insertions, 10 deletions | holds | none |
| Description: new citations | *Needs* lines of §§2.8, 5.7, 6.5–6.7 against the merge base | AdelicAlgebraicGroups §§5.2, 5.4, 3.1, 3.6, the other roadmap's §2.13, IntegralIwasawaTheory §9.3, GlobalNumberFields Layer 1: none at the base; Layer 7 new and unnamed | incomplete | C01 |
| Description: §2.7 "using `η(𝔭)`"; §5.7 unramified only | README lines 643 and 1609 | §2.7: "using η(𝔭) at good primes"; §5.7 Hecke item: `ψ` a character of `NarrowClassGroup F` | holds | none |

The rows of the previous review, of `e0866ca`, stand for every statement of the folder: no line of it changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.5, §6.6 | AdelicAlgebraicGroups §5.4 | yes, at this head | yes | §5.4 unchanged since `e0866ca`; only §1.6 and one contracts row changed |
| §6.7 | OrdinaryAutomorphicFormsAndModularityLifting §2.13 | yes, at this head | yes | §2.13 unchanged since `e0866ca` |
| §2.8, §6.5 | GlobalNumberFields Layers 1, 2, 7, 9 | yes (Completed, on main) | yes | Layer 7 unnamed in the description (C01) |

- Source locators checked against the text: 0 new; no passage of the folder changed, so the seeded sample falls in no changed text and the checks of `e0866ca` stand.
- Library declarations opened at the pin: 0 new; the pins of `lake-manifest.json` were read against the description.
- Cross-roadmap citations resolved: 3 rows above; every roadmap the folder cites is on main (GlobalNumberFields under `Completed/`).
- Elaboration: `lake env lean` on `TauCetiRoadmap/HilbertModularForms/Suggested.lean` gives eleven `declaration uses sorry` warnings and nothing else.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 164 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file changes outside the three roadmap folders.
- Record: no layer or item of the README at the merge base is removed or retitled (12 layers at the base, all kept).
- Overlap check: read BianchiModularForms, SiegelModularForms, LFunctions (main), HilbertModularSurfaces, ModularForms (open); shared: the `Γ₁(𝔫)`-level cusps and normalised constants, owner OrdinaryAutomorphicFormsAndModularityLifting §2.13, cited by §6.7; integral lattices, owners NoncommutativeAndEquivariantIwasawa §F.5 and IntegralIwasawaTheory §9.3, with §7.9's lattice distinguished in §5.7. Eight open tree-wide pull requests add a different §6.5 here; the description names them and says this one is rebased, and the second to merge renumbers its addition and its citations.
- Source independence: changed passages only: 0 passages changed in the folder, so none compared; as in the review of `e0866ca`, 7 passages compared with 3 sources, none shared beyond formulas; largest share dembele-voight; arrangement not compared, no layer added, removed or reordered.
- Research link: the new sections give the nebentypus signs, normalised expansions, level-raising and Hecke constant terms, cusps and integral Hecke duality that Dasgupta–Kakde (2020), *On the Brumer–Stark Conjecture*, §7.2, use for group-ring-valued Hilbert modular forms; rests on the README and that source.

## Not verifiable

- The description's statements about the outputs of `gen_umbrella.py`, `check_roadmap_topics.py` and `check_roadmap_areas.py`, and about numerical tests of the formula of §2.14(d): runs of tools outside the head.
- Whether #3027 still edits AdelicAlgebraicGroups: its head was not among the files read; the eight conflicting pull requests the description names are confirmed.
- Agreement of the numbering of arXiv:2010.00657v3 with the published version: only the arXiv text was read, and the README cites that version.

## Source issues

- none

## For the human reviewers

- **Licence.** The description says the list of sections came from a survey of an external Lean repository (liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12); this pull request adds no Lean, and the README names only Mathlib and Tau Ceti declarations.
