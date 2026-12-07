# Review of CrystallineRepresentationsAndKisinModules (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `619b15a`, so this round read the pull request's title and description against the head. Every sentence of the description about this roadmap that can be tested on the files agrees with the head (the table of newly cited suppliers, the 29 statements of Layer 7, the 22 statements under new letters, the ten retitled headings, the Lean file changed in its docstring only). Accepted, with one small correction (the description does not name AInfCohomology, which the README cites for the first time) and one format note carried from the previous review, neither blocking; the questions left to the human reviewers stand as before.

## C01 — The description does not say that the README now cites AInfCohomology

For the other roadmaps of the family the description names each general roadmap that is cited for the first time, also where the citation creates no dependency ("which the roadmap did not cite before"). For this roadmap it speaks of "the Breuil–Kisin–Fargues reading of `M(L)`" among the paragraphs *In standard terms* and names no roadmap. At the head the README names AInfCohomology in three places (the overview, line 17; the paragraph *In standard terms* of 5.8, line 1956; "Not owned here", line 2543, with §AI.2.2), and the README at the merge base names it nowhere; it is the only roadmap the head cites that the merge base does not. No dependency line lists it. A clause would do: "…and the Breuil–Kisin–Fargues reading of `M(L)` (AInfCohomology §AI.2.2, which the roadmap did not cite before and on which no section rests)".

## N01 — The list "Results taken from other roadmaps" marks the uses in Layer 7 for two suppliers only

Unchanged since the previous review. The list says "(used in 7.1)" for PadicHodgeTheory §0.3 and "(used in 7.3)" for §R07.P7.2, while the entries for PadicPeriodRings §4.3 (7.1, 7.2), NoncommutativeAndEquivariantIwasawa §F.6 (7.4), SelmerIwasawaCohomology §4.9 and PadicHodgeRegulators §§1.1, 1.5 (7.5), FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1 (7.6) and ArithmeticGaloisRepresentations §1.5 (7.3) do not name the sections of Layer 7 whose dependency lines list them. Either add them or drop the two.

## Previous findings

- C01 (the description's table omitted section 2.1) — repaired: the row now reads "2.1, 3.4, 5.6, 5.8: FiniteFlatGroupsAndIntegralPadicHodgeTheory" and "(1.6, 3.1: further sections of it)" for PadicPeriodRings; both agree with the dependency lines at the head.
- N01 (uses in Layer 7 marked for two suppliers only) — not repaired: the folder is unchanged; written again above as N01.

The previous report had no finding (R).

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| Description, table row of newly cited roadmaps | dependency lines of all sections, merge base against head | head adds: PadicPeriodRings in 1.4, 1.5, 2.5, 3.5 (new sections in 1.6, 3.1); NoncommutativeAndEquivariantIwasawa 1.5, 3.5, 3.7; PadicHodgeTheory 3.4, 5.7; ArithmeticGaloisRepresentations 3.1, 3.4; FiniteFlatGroups… 2.1, 3.4, 5.6, 5.8; PadicHodgeRegulators 4.1, 4.2; SelmerIwasawaCohomology 4.1 | the row lists exactly these | agrees |
| Description, "29 lettered statements" and "22 under new letters" | letters per section at head and at merge base | Layer 7: 7, 7, 4, 5, 3, 3 = 29 at both; new at head: 1.4 (f), (g), 1.5 (e), 2.1 (a), (b), 3.1 (a), (b), 3.4 (g)–(j), 3.5 (c)–(h), 3.7 (g), (h), 4.1 (e), (f), 4.2 (d) = 22 | description: 29; 3 + 8 + 4 + 2 + 3 + 2 = 22 | agrees |
| Description, "No section of Layers 1–6 needs Layer 7" | every dependency line of 1.1–6.4 | no line names a section 7.x; the proof routes of 7.1–7.6 name 1.3, 1.4 (f), (g), 1.5 (e), 2.1, 3.1, 3.4, 3.5, 3.7, 4.1, 4.2 | Layer 7's opening says the same; 7.1 (b), (g), 7.4 (d), (e), 7.6 (c) proved there | agrees |
| 4.2 (c), as CongruencesOfTwistedThetaLifts 4.4 cites it | `a = 1`; `a = 0` with `s` in inertia; `a = 0` with `s` a Frobenius | `a ≥ 1`: jump `a > 0`, so `a'·c(g) = ρ(g)x − x`, `0` at `ρ(s) = 1`, `T` torsion-free; `a = 0`: rank `1 + n·0 = 1`, the unramified homomorphisms | at inertia `c(s) = 0`; at Frobenius `c(s) = x ≠ 0`, so the Weil-pair hypothesis is needed; the consumer states "if `e = 0`, lies in inertia" | true; citation agrees |
| 4.2 (a), named in the description as derived from the Bloch–Kato formula | `ℤ_p`, `ℤ_p(1)`, `n = [K : ℚ_p]` | `rk T + n·#{u < 0}`: `1`; `1 + n` (jump `−1`) | `rk T − h⁰ + h¹_f`: `1 − 1 + 1`; `1 − 0 + n` | agrees |

The rows of the previous review for the untouched statements stand as in that review, of `619b15a`.

- The folder at `803f4cc` is identical to the folder at `619b15a` (0 lines changed); the 16 files changed outside it since then are READMEs and one `Suggested.lean` of other roadmaps of the family, each with a review of its own.
- Description against the head, further sentences tested: ten headings retitled (the title, Layer 5, 1.4, 3.4, 3.5, 3.7, 4.1, 5.6, 5.8, 5.9) and none removed or renumbered; paragraphs *In standard terms* present in 1.5, 2.4 and 3.7; 5.7 (c), (d) derived from PadicHodgeTheory §3.3; `Suggested.lean` differs from `main` in its module docstring only and declares nothing.
- Cross-roadmap citations resolved: PadicPeriodRings on `main` cites "§§7.1(f), 7.2(a)" and "§7.2", all present at the head; the six roadmaps of the family that cite this one (122 citations with a section number) cite no section of Layer 7; CongruencesOfTwistedThetaLifts cites §4.2 (c), present; AInfCohomology §AI.2.2 exists on `main`; the family index describes the comparison layer as the head has it.
- Direction check: `depcheck: 51 roadmaps, 254 edges, 0 problem(s)`. The automatic checks all passed on this head. Outside the folder the pull request changes only roadmaps of the family and the family index.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message; one `import Mathlib`, no `set_option`, no declaration, so no signature comparison and no one-tactic probe apply.
- The seeded sample falls in no changed passage (there is none); it was not read again.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory (`main`) and BreuilKisinModules (open) as in the previous review, whose result stands since the folder is unchanged: the period rings and the crystalline predicate are owned by PadicPeriodRings, Kummer frames and Kisin's functor by FiniteFlatGroupsAndIntegralPadicHodgeTheory, both cited; `B_max`-admissibility, `Z_f(T)`, charts with `S_B` and the description of `N(L)` by forms are owned here; nothing owned twice. No open pull request drops an id this README cites, and this pull request drops no id that others cite. Nine other open pull requests change this README and conflict with this head; none states an order (not raised: the folder's text is not affected until one of them merges).

Source independence: changed passages only: none (0 changed lines), so no passage was compared in this round; the previous review's comparison (838 changed lines against the 24 cited files of [ShortProof] and 3 passages against Caruso2019 §4.3, none shared; largest share [ShortProof], 46 pointer blocks) stands; the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: 5.6–5.8 identify the route's module with the Breuil–Kisin module of a crystalline lattice (Kisin 2006) and its Frobenius twist with the Breuil–Kisin–Fargues module (Bhatt–Morrow–Scholze 2018); Layers 3, 4 and 7 tie the rest to Fontaine's crystalline representations, his Weil–Deligne recipe and the Bloch–Kato condition (Bloch–Kato 1990; Caruso 2019). Rests on the README's Origin lines and References.

## Not verifiable

- The description's counts of umbrella items and roadmaps (3,008, 3,233, 3,022) and the list of roadmaps that enter the goal "from the Crystalline step": not reproducible from the files reviewed.
- The description's "67 places": the six citing roadmaps and the absence of citations of Layer 7 were confirmed, the count of rewritten places was not.
- The description after the point where its quotation is cut ("How it was checked" onward): not read.
- 1.3, "the kernel of `θ` on `B_cris⁺` is not `ξB_cris⁺`", and Kisin 2006 and 2008, Bhatt–Morrow–Scholze 2018, Bloch–Kato 1990, Colmez 1998 and Fontaine 1994 at their locators: as in the previous review, read only through the supplier sections cited.

## Source issues

- none

## For the human reviewers

- The description says "It stays a draft" and announces the same step for the comparison layers of the other roadmaps of the family "once the reviewers have looked at that model".
- 24 statements stand twice, in Layer 7 and in the section of Layers 1–6 that proves them (README, Layer 7, each *Proof route*); the record rule asks for this, the description's layering puts the proofs in the earlier sections.
- 5.6 (a), the route of 5.7 (a) and the first statement of 5.8 are not in the formal proof (README, 5.8, Method of the formal proof); they rest on the README's proof routes, recomputed in the previous review.
- Licence: [ShortProof] is a public repository whose host the sources service places in no licence class; it was read from the operator's local clone at the cited commit, whose `LICENSE` file is Apache 2.0.
- Nine other open pull requests change this README and conflict with this head; which merges first is not stated in any of them.
