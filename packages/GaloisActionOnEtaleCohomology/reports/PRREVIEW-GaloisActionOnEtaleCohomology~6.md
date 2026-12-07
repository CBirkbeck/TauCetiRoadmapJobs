# Review of GaloisActionOnEtaleCohomology (pull request #4656 at 4fb8d69)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `a7a9df2`: five README sentences that repoint the PadicPeriodRings citation to §2.1, say which PadicPeriodRings case is a Check, and cite the AInfCohomology item by its title. Each was read against the supplier at this head and is true; the previous review's two small corrections and its format note are repaired, and no repair introduced a problem. Accepted, with no findings; no small corrections and one format note, not blocking, and nothing left for a human to decide.

## N01 — Source and library locators carry line numbers that a reader cannot resolve

About forty citations in the README give a line number after the locator, among them the one in the changed bullet §4.4 (b), "scholze2013, Theorem 5.1, page 28, line 1279", and library citations such as "`Mathlib/FieldTheory/AbsoluteGaloisGroup.lean`, line 42". The source line numbers refer to a text extraction that readers do not have, and the library ones drift with the next commit. The theorem number and printed page (or the declaration's name and file) already locate each item; the line numbers could be dropped when the README is next revised. This predates the change.

## Previous findings

- The previous review (of `a7a9df2`) had no findings; nothing to carry.
- Its C01 — repaired: "PadicPeriodRings §2.1 is the complete discretely valued mixed-characteristic case with perfect residue field" (scope bullet) and "§2.1 (*PadicFieldCompletion*)" (supplier contract).
- Its C02 — repaired: "The finite PadicPeriodRings case appears as a Check"; "the finite case is used as a Check; the general-base case records the comparison of scope".
- Its N01 — repaired: "AInfCohomology §AI.3.1 (*Primitive mod-p comparison and finiteness*)" in §4.4 (b), the import list and the supplier contract; the undeclared code-font name is gone.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Scope bullet (changed): PadicPeriodRings §2.1 is the discretely valued mixed-characteristic perfect-residue case, narrower than §0.2 | `K = W(𝔽̄_p)[1/p]`; `K = 𝔽_p((t))`; `K = ℂ_p` | §2.1 (supplier README, "The general completed field and Ax–Sen–Tate"): char 0, discrete valuation, perfect residue field: first only. §0.2: all three | narrower, as claimed | none |
| Scope bullet (changed): "The finite PadicPeriodRings case appears as a Check" | grep of this README for both names | `completedGaloisAction`: third Check of §0.2 and the contract; *PadicFieldCompletion*: the contract only | true | none |
| Supplier contract (changed): §1.1 (`completedGaloisAction`), §2.1 (*PadicFieldCompletion*) | supplier README and `Suggested.lean` at this head | §1.1 defines the extension by `UniformSpace.Completion.map σ`, names `completedGaloisAction`, `completedGaloisAction_continuous` (both declared); §2.1 constructs PadicFieldCompletion with its continuous `G_K`-action | resolves | none |
| §4.4 (b) (changed): AInfCohomology §AI.3.1, *Primitive mod-p comparison and finiteness*, gives finiteness and vanishing above `2d` for `ℓ = p` | `X` proper smooth over `C ⊇ ℚ_p`, `L = 𝔽_p`; `d = 0` (a point) | Item of that title stands in §AI.3.1 on main and at this head: `H^i_ét(X, L)` finite-dimensional, zero for `i > 2 dim X`; point: `H⁰ = 𝔽_p`, `H^i = 0` for `i > 0`, consistent | supports (b) | none |
| §4.4 (b) source locator: scholze2013, Theorem 5.1, page 28 | read at scholze2013 line 1279 | Theorem 5.1 on printed page 28: `K` algebraically closed complete over `ℚ_p`, `X` proper smooth, `𝔽_p`-local system; finite-dimensional, zero above `2 dim X` | matches | N01 (line number) |
| `exists_galois_continuousAut_equiv` (headline, cited by the changed scope bullet; unchanged) | elaborated signature | binders `NontriviallyNormedField`, `CompleteSpace`, `IsUltrametricDist` present; conclusion: extension, `e (σ * τ) = e σ ∘ e τ`, bijective, jointly continuous | equals §0.2 end theorem | none |

The rows for untouched statements stand as in the previous review, of `a7a9df2`.

- Source locators checked against the text: 1 (scholze2013 Theorem 5.1, the only locator in a changed passage); no target of the seeded sample (0.1–4.1) lies in changed or affected text.
- Library and supplier declarations opened: `completedGaloisAction`, `completedGaloisAction_continuous` in `TauCetiRoadmap/PadicPeriodRings/Suggested.lean` at this head.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §1.1 and §2.1; AInfCohomology §AI.3.1 (same item on main and at this head). The pull request's changes to PadicPeriodRings since `a7a9df2` touch neither §1.1 nor §2.1.
- Automatic checks: all passed; none set aside. `lake env lean` on `Suggested.lean`: one `sorry` warning (line 120), nothing else; 3 signatures unchanged, no section binder lost.
- Dependency check: `depcheck: 51 roadmaps, 233 edges, 0 problem(s)`; no UPWARD or CYCLE line. AInfCohomology and PadicPeriodRings are both on main and earlier in the merge order.
- Record: 5 layers at the merge base, 5 at the head; 0 headings and 0 Lean declarations removed, added or restated. No change outside `TauCetiRoadmap/`; the other changed folders are the pull request's own.
- Pull request text: the description's paragraph "Further review correction (4fb8d69)" states exactly this folder's change (the §2.1 citation, the finite-base Check against the general-base scope comparison, the AInfCohomology item title). No sentence contradicted by the head.
- Downstream use: not rerun (incremental re-review; no statement altered).

Overlap check: read ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, DiamondEtaleCohomology (main; the closest open ones are revisions of ClassicalAdicEtaleCohomology) and PadicPeriodRings at this head; nothing shared. The completed field for a general complete non-archimedean `K` is owned here (Layer 0); PadicPeriodRings §§1.1, 2.1 own the narrower `p`-adic cases, and each README says so.

Source independence: changed passages only; 3 passages compared with 1 source (scholze2013 Theorem 5.1) and with PadicPeriodRings §§1.1, 2.1 and AInfCohomology §AI.3.1, none shared; largest share stacks03N1, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap constructs the Galois action on étale cohomology of geometric fibres of schemes and rigid spaces, with Hochschild–Serre and ℓ-adic continuity, as in Huber 1996, de Jong–van der Put 1996, Scholze 2013 and Hansen–Zavyalov 2023; rests on the README's summary and sources.

## Not verifiable

- huber1996, huber1994, sga4half, serreGC1997: settled as uncertified; the change adds no locator into them.

## Source issues

- none

## For the human reviewers

- none
