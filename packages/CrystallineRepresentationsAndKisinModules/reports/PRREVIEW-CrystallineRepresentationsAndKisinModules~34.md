# Review of CrystallineRepresentationsAndKisinModules (pull request #4172 at 1218a13)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `f141f54`. The change moves the dependency line of 3.1 below the sentence saying that the equivalence with the auxiliary criterion is a theorem of §7.2. Before the move, that sentence sat inside the *Needs:* paragraph and read as a need of 3.1 on §7.2, while §7.2 needs 3.1. I checked that no definition of 3.1 uses Layer 7, that the cycle is gone and that no new one appears, that the cited sections resolve, and that the file elaborates. Accepted, with two small corrections and one format note, none blocking: one correction and the format note concern untouched text, and the other correction asks the description to state its order against the family revision #3533, which rewrites the same paragraph. Nothing new is left for a human to decide.

## C01 — Untouched text: 3.7 (f) and 6.2 (a), (c) conclude "crystalline" in the imported sense, but their dependency lines do not list the step that gets there

3.1 fixes the reading (line 603): "On rational representations of `(Γ,j)`, unqualified crystalline means the imported comparison-map predicate". The sentence this pull request moves out of the dependency paragraph says that the equivalence of §7.2 is no prerequisite of Layers 3–6.

Three conclusions in those layers still say "crystalline":
- the converse of 3.7 (f): "then `T` is crystalline" (lines 908–909);
- 6.2 (a): "so is `Δ` acting on `T`" (line 1510);
- 6.2 (c): "Then `R∘w` is crystalline" (line 1520).

The methods for these conclusions only produce spanning by `B_max`-invariants, that is, `MaxAdmissible`:
- 3.7 "turns periods fixed near `1` into periods fixed by all of `Γ`" (line 885);
- for 6.2 (a), the only one of its needs that gives this step is 3.6 (a), which closes admissibility, not the comparison-map predicate, under subobjects of finite sums;
- 6.2 (c) ends with spanning over `A_max` (line 1503).

Getting from `MaxAdmissible` to the comparison-map predicate is the converse of 7.2 (g), the `φ ⊗ 1` argument at line 1788. Neither dependency line lists §7.2 or PadicPeriodRings §4.3: 3.7 has "1.2, 2.5, 3.2, 3.5, 3.6" and 6.2 has "2.4, 3.4, 3.6, 6.1". The rest of the text reads these conclusions as the auxiliary predicate. The "In standard terms" paragraph of 6.2 translates them through 7.2 (b), and the docstring of `Suggested.lean` says 6.2 (c) needs the auxiliary predicates of §3.1. 3.2, by contrast, proves its statements about the imported predicate directly and lists PadicPeriodRings §4.3.

The smallest repair keeps the moved sentence true: write `MaxAdmissible` in these three conclusions, as 3.1 itself asks for statements on general modules. The alternative is to add 7.2 to the two dependency lines and narrow the moved sentence. That creates no cycle: the needs of §7.2 close up on 1.1–1.6, 2.1–2.5, 3.1, 3.2, 3.3, 3.5 and 7.1, which contain neither 3.7 nor 6.2.

## C02 — The description states no order against #3533, whose head rewrites the paragraph this pull request edits

Both pull requests change this README, and their heads conflict there. At the head of #3533, section 3.1 is rewritten:
- its dependency line reads "1.3, 1.5; PadicPeriodRings §4.1, §4.2, §4.3; ArithmeticGaloisRepresentations §1.5";
- the sentence about §7.2 that this change separates from that line is gone;
- the "In standard terms" paragraph above it cites 3.5 (f), (g) instead of 7.2 (d), (e).

So the three lines changed here do not apply to that text. The description gives such an order only for QuadraticFormInvariants ("is also revised by #1411 … whichever merges second re-applies the other's change"). One sentence would settle it here, for example: "CrystallineRepresentationsAndKisinModules is also revised by #3533, which rewrites §3.1 without the sentence on §7.2; if #3533 merges first, this pull request drops its change to that README."

## N01 — Untouched text: "Results taken from other roadmaps" omits 3.1 and 3.2 as users of PadicPeriodRings §§4.2–4.3

The entry "PadicPeriodRings §§3, 4.1–4.3 (used in 7.1, 7.2, 7.4)" leaves out two sections whose dependency lines also cite that supplier: 3.1, the line this pull request moves (§§4.2–4.3), and 3.2 (§4.3). Add "3.1, 3.2" to the parenthesis.

## Previous findings

The previous review read the head of #3533, another pull request, not this one.
- C01 there (#3533's description omitted 2.1 from a table): concerns that pull request's text; not applicable here.
- N01 there (the list "Results taken from other roadmaps" named the uses in Layer 7 for two suppliers only): at this head every entry names its sections of use, for example "(used in 7.5)" and "(used in 7.6)". The remaining gap for 3.1 and 3.2 is N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 3.1 dependency line, moved | edges read at `f141f54` and at the head | base: the paragraph names §7.2, so it reads as an edge 3.1 → 7.2; 7.2 lists 3.1: a 2-cycle | head: 3.1 needs {1.5} and PadicPeriodRings §§4.2–4.3; closure of 3.1 is {1.1–1.5}: no cycle | repaired |
| 3.1 uses nothing of Layer 7 | each of the 9 notions of 3.1 (predicate, `Fix_F`, `MaxAdmissibleAlong`, `D_pcris`, `Z_f`, `HT_γ`/jump, Weil pairs, `β_{s,m}`, "kills") | no input from Layer 7 in any of the 9 | the mentions of §7.2 (lines 604, 615, 635, 642–649) are forward pointers and translations | true |
| Moved sentence: §7.2 no prerequisite of Layers 3–6 | 25 dependency lines of Layers 3–6; every citation of 7.x there | 0 lines list a 7.x of this roadmap ("§§6.2, 7.2" at line 983 is ProfiniteCohomology) | 33 lines in "In standard terms" paragraphs, 3 in 3.1's convention paragraphs | true for the stated needs; see C01 |
| 7.2 (b), (g), cited by the changed text | `ℚ_p(1)`; ramified quadratic `η` of `G_{ℚ_p}`, `p` odd | `ℚ_p(1)`: `D_cris = ℚ_p·t^{−1}⊗e`, comparison iso; `η`: invariants in `L_0 = ℚ_p`, killed by `η(g) = −1`: `0` | `B_max`: `t^{−1}⊗e` spans; `η`: `0`, but `1⊗e` fixed by `G_{ℚ_p(√p)}` | (b), (c), (g) agree |
| 3.7 (f), converse (C01) | unramified `η`; ramified quadratic `η` | unramified: `β_{s,0} = 1` on inertia, crystalline; ramified: `β_{s,0}(1⊗e) = −1⊗e` | route yields `Γ`-fixed spanning (`MaxAdmissible`); needs {1.2, 2.5, 3.2, 3.5, 3.6}, no 7.2 | true; step to imported predicate unlisted |
| 6.2 (a), (c) (C01) | closure of 7.2's needs | 6.2 needs {2.4, 3.4, 3.6, 6.1}; method ends at spanning over `A_max` | closure(7.2) = {1.1–1.6, 2.1–2.5, 3.1, 3.2, 3.3, 3.5, 7.1} ∌ 6.2, 3.7 | adding 7.2 makes no cycle |
| 3.1 at #3533's head (C02) | §3.1 at both heads | this head: needs "1.5; PadicPeriodRings §§4.2–4.3" below the §7.2 sentence | #3533: "1.3, 1.5; PadicPeriodRings §4.1, §4.2, §4.3; ArithmeticGaloisRepresentations §1.5", sentence absent | conflicting texts |

- Change: 3 lines of `README.md` (§3.1); `Suggested.lean` unchanged. Elaboration with `lake env lean` at the pins: exit 0, no message. The file has no declaration, so there is no `#check` comparison and no one-tactic probe. Its list of headlines that are not statable is unchanged and still agrees with the README.
- Dependency check: `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`. A closure computed over the 42 internal dependency lines finds no cycle.
- Citations resolved: PadicPeriodRings §4.2 ("The general-base invariant functors") and §4.3 ("Fixed fields, regularity and the fundamental period identity"), on `main` and at this head. This pull request's change to PadicPeriodRings moves one sentence out of the dependency paragraph of its §1.3 and keeps every id. 1.5 is at the head. 28 citations of §3.1 in 5 family roadmaps on `main` are unaffected, because the content of 3.1 is unchanged.
- Seeded sample: none of the 15 targets lies in the changed passage. 3.2, 3.7 and 6.2 were read as context for C01.
- Automatic checks: all passed in the worker's run. My rerun differed only as noted below.
- Outside the folder, the pull request changes only the 41 files of the roadmap folders the brief names as its own. The ShortGRH family index is unchanged.
- Downstream use: the incremental rule applies, and the change alters no statement. §3.1 as GaloisRepresentationsOfUnitaryEigenforms cites it (the predicate "imported through" §3.1, with "its equivalence with the auxiliary `B_max`" criterion), 3 clauses: imported predicate → PadicPeriodRings §4.3 via 3.1; auxiliary predicate → 3.1; equivalence → 7.2 (g).

Overlap check: read BreuilKisinModules (open), SelmerBoundsForAnticyclotomicTwists (`main`, and this README at #3533), PadicPeriodRings and PadicHodgeTheory (`main`). Owners:
- the crystalline predicate: PadicPeriodRings §4.3;
- `D_pst` and Fontaine's recipe: PadicHodgeTheory §5.3;
- Breuil–Kisin modules of semistable lattices: BreuilKisinModules, whose consumer note leaves the identification of `M(L)`, `N(L)` with them to this roadmap;
- the localised value-field module `𝒩(L)`: SelmerBoundsForAnticyclotomicTwists §3.3a, a variant that cites §5.6 here.
The change adds no object; nothing is owned twice.

Source independence: changed passages only. The 3 changed lines (a dependency line of section citations, and one sentence of the roadmap's own about its order) were compared with Caruso2019 §4.3, the source of 7.2, which the sentence names: 1 passage, 1 source, nothing shared. The largest share is [ShortProof], 37 pointer blocks against at most 10 citations of any other source. The diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Layers 5–6 put Kummer charts and frames in place of Kisin's Breuil–Kisin modules of crystalline lattices (Kisin 2006). 6.2 adapts the limit theorems of Berger (2004) and Liu (2007). Layer 7 ties the rest to Fontaine's crystalline representations, the Weil–Deligne recipe (Fontaine 1994) and the Bloch–Kato condition (Bloch–Kato 1990). Rests on the README's Origin lines and References.

## Not verifiable

- The textual merge of #3533 with this head was not attempted. The conflict is read from §3.1 at both heads.

Automatic checks set aside as false positives: the check that a pull request edits nothing outside its roadmap folder, rerun without the list of this pull request's other roadmap folders, flagged the 41 files in those folders. They belong to roadmaps that this pull request adds or revises, each with its own review, so they are not edits outside a roadmap, and the original run of the check passed.

## Source issues

- none

## For the human reviewers

- none
