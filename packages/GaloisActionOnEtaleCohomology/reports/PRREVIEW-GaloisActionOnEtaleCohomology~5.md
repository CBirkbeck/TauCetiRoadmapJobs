# Review of GaloisActionOnEtaleCohomology (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `ffd6ddd`. The change repoints two citations of PadicPeriodRings from the former `§2` to `§§2.1–2.8` of the reorganised supplier (in the scope paragraph on Layer 0 and in the supplier contract); both were read against PadicPeriodRings at this head, together with the untouched Check of §0.2 that cites its §1.1, and nothing they say is false. Accepted, with no findings; two small corrections and one format note, none blocking, and nothing left for a human to decide.

## Previous findings

- The previous review had no findings; nothing to carry.

## C01 — The general completed field and its Galois action are §2.1 of PadicPeriodRings, not §§2.1–2.8

The two changed sentences ("PadicPeriodRings §§2.1–2.8 is the complete discretely valued mixed-characteristic case with perfect residue field", in the first bullet of *Scope and ownership*, line 494; "§§2.1–2.8 (*PadicFieldCompletion*)", in the supplier contract, line 580) point a reader at the whole of the supplier's Layer 2. At this head *PadicFieldCompletion*, its continuous `G_K`-action and the unique isometric extension are all in PadicPeriodRings §2.1 ("The general completed field and Ax–Sen–Tate", README line 260); §§2.2–2.8 are trace ideals, tower estimates, unramified descent and Tate–Sen cohomology, none of which is an extension of Galois automorphisms to `C` and none of which this roadmap compares itself with. The range is not wrong (it contains §2.1), but it records a dependency on seven sections the roadmap does not use, which is the coupling the reorganisation of the supplier was made to remove. Writing `§2.1` in both places would be exact.

## C02 — Untouched text: no Check uses the general-base case of PadicPeriodRings (README, *Scope and ownership* line 494 and supplier contract line 580)

The scope bullet ends "The PadicPeriodRings cases appear as Checks", and the contract says §1.1 and the general-base section are "used only in Checks". Only the finite case does: the third Check of §0.2 (line 65) identifies `σ̂` with `completedGaloisAction` of PadicPeriodRings §1.1. *PadicFieldCompletion* and the discretely valued case with arbitrary perfect residue field occur in no Check of Layer 0 (the name occurs only on line 580). Either add the one-line Check (for `K` complete discretely valued of mixed characteristic with perfect residue field, `C` and `σ̂` are the completed field and action of PadicPeriodRings §2.1), or say "the finite case appears as a Check". These clauses predate this pull request.

## N01 — Untouched text: `AInf.primitive_mod_p_comparison` is declared nowhere (README lines 443 and 579)

The statement cited (finiteness and vanishing above `2 dim X` of `𝔽_p`-cohomology for proper smooth `X` over `C`) is in AInfCohomology §AI.3.1 at this head, as the item "Primitive mod-p comparison and finiteness", so the section citation resolves; the code-font name is in neither AInfCohomology's README nor its `Suggested.lean`. Cite the item by its title, as is done for *PadicFieldCompletion*.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Scope bullet (changed): PadicPeriodRings §1.1 and §§2.1–2.8 are narrower forms of §0.2 | `K = ℚ_p(√p)`; `K = W(𝔽̄_p)[1/p]`; `K = 𝔽_p((t))`; `K = ℂ_p` | §1.1: finite over `ℚ_p` only (first). §2.1: char 0, discrete valuation, perfect residue field (first two). §0.2: all four (char `p`; value group `p^ℚ`) | narrower, as claimed | C01 (range) |
| Scope bullet (changed line): "None of them identifies `G_K` with all continuous `K`-automorphisms of `C`" | PadicPeriodRings §1.1, §2.1 at this head | §1.1 proves unique continuous extension, composition, joint continuity; §2.1 the same API plus fixed points; neither states surjectivity onto `Aut_cont(C/K)` | true | none |
| §0.2 Check (untouched, cites the reworked §1.1): `σ̂` is `completedGaloisAction` for finite `K/ℚ_p` | `K = ℚ_p`; `σ = 1`; `σ(√3) = −√3` over `ℚ_3` | Both sides `UniformSpace.Completion.map σ` on `PadicAlgCl p` with the spectral norm; identity ↦ identity; non-identity on `√3`; §1.1 still states `completedGaloisAction_continuous` | agrees | none |
| Supplier contract (changed): §1.1 (`completedGaloisAction`), §§2.1–2.8 (*PadicFieldCompletion*), "used only in Checks" | grep of this README for each name | `completedGaloisAction`: line 65 (a Check) and the contract; *PadicFieldCompletion*: the contract only | §1.1 as stated; general case in no Check | C02 |
| `exists_galois_continuousAut_equiv` (headline; unchanged) | elaborated signature | binders `NontriviallyNormedField`, `CompleteSpace`, `IsUltrametricDist` present; conclusion: extension, `e (σ * τ) = e σ ∘ e τ`, bijective, jointly continuous | equals §0.2 end theorem | none |

- Source locators checked against the text: 0; the changed passages carry none, and no target of the seeded sample (0.1–4.2) lies in changed or affected text.
- Library declarations: `completedGaloisAction`, `completedGaloisAction_continuous` are in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean` at this head (unchanged declarations); not in the pinned Tau Ceti, as the README implies by citing the roadmap.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §1.1 (line 118), §2.1–§2.8 (lines 260–333); AInfCohomology §AI.3.1; ArithmeticGaloisRepresentations §§1.1, 1.2; PadicDifferentialEquationsAndRigidCohomology §RD.0.33; DiamondsAndVStacks §D6.7 on main. The pull request's edits to those three other folders touch none of the cited items.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: one `sorry` warning (line 120), nothing else; 3 signatures unchanged, no section binder lost.
- Dependency check: `depcheck: 48 roadmaps, 214 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: 5 layers at the merge base, 5 at the head; 0 headings and 0 Lean declarations removed, added or restated. Changes outside `TauCetiRoadmap/`: none; the other changed folders are the pull request's own.
- Pull request text: the title names PadicPeriodRings only; the description's "updates the affected citations across the roadmaps" covers this folder's change. No sentence contradicted by the head.
- Downstream use: not rerun (review of a change; no statement altered).

Overlap check: read ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, DiamondEtaleCohomology (main; the open list is ClassicalAdicEtaleCohomology revisions) and PadicPeriodRings at this head; nothing shared. The completed field for a general complete non-archimedean `K` is owned here (Layer 0); PadicPeriodRings §§1.1, 2.1 own the narrower `p`-adic cases, and each README says so.

Source independence: changed passages only; 2 passages compared with PadicPeriodRings §§1.1, 2.1 (no source locator in them), none shared; largest share stacks03N1, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap constructs the Galois action on étale cohomology of geometric fibres of schemes and rigid spaces, with Hochschild–Serre and ℓ-adic continuity, as in Huber 1996, de Jong–van der Put 1996, Scholze 2013 and Hansen–Zavyalov 2023; rests on the README's summary and sources.

## Not verifiable

- huber1996, huber1994, sga4half, serreGC1997: settled as uncertified; the change adds no locator into them.

## Source issues

- none

## For the human reviewers

- none
