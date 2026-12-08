# Review of IntegralRepresentationsOfGeneralLinearGroups (pull request #3533 at 73cfb5f)
Folder: `TauCetiRoadmap/ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `0773b4c`, with the pull request's title and description read against this head. The change adds the two anchor lines that the previous small correction asked for, so the links from ModularSchurWeyl on `main` to 1.1 and 1.2 resolve again; no statement changed. The part of the description that is quoted to this review agrees with the head in everything it says of this roadmap. Accepted with no finding and no small correction; five format notes are carried, none blocking. Left to the human reviewers: the decision on Weyl and dual Weyl modules was applied, and Green (1955) could not be read.

## N01 — The Conventions say that the derivation of 1.3 (g) cites "only earlier sections and other roadmaps", but it cites library declarations

Carried, unchanged (README, the *Labels* bullet, lines 85–89): 1.3 (g) is listed among the statements that are "a consequence of a theorem of another roadmap", with a route "citing only earlier sections and other roadmaps". Its *Needs:* line names 1.1, 1.2 and Tau Ceti declarations only. "other roadmaps and the library" in the bullet would agree with the route.

## N02 — Untouched text: in the standard-terms paragraph of 6.2, "the preimage of the upper triangular matrices" can be read as describing `I₁`

Carried, unchanged (README, 6.2, line 1635): the phrase belongs to the Iwahori subgroup, while `I₁` is the preimage of the upper unitriangular matrices (6.1 (a)). A parenthesis right after "Iwahori subgroup" would remove the ambiguity.

## N03 — Untouched text: the Origin of 7.4 gives Carter's identity without a proposition or page

Carried, unchanged (README, 7.4, line 2031): `R_T^G(θ)·St_G = ε_Gε_T·Ind_{T^F}^{G^F}θ` is attributed to "Carter (1985)" with no number.

## N04 — Untouched text: three sentences describe Tau Ceti's main branch beyond the pin

Carried, unchanged (README, lines 374, 714 and 1899, in 1.2, 2.3 and 6.8): "On Tau Ceti's main branch, later than the revision pinned here". Restate them as `*In Tau Ceti:*` lines once the pin has the declarations.

## N05 — The *Needs:* line of 5.3 omits 5.2, which the remark of 5.2 says the method of 5.3 uses

Carried, unchanged: the remark of 5.2 (line 1416) reads "the lift itself is used in 5.4 and in the method line of 5.3", and the *Needs:* line of 5.3 (line 1493) lists "4.2, 4.3, 4.4" and the FiniteReductiveGroups sections. The line is right as the needs of the *Proof route*; "5.2 (a) (method of the formal proof only)" would cover the method line too, if that is meant.

## Previous findings

The previous report (of `0773b4c`) had no finding; its small correction and format notes are accounted for here.

- C01 — repaired: `<a id="11-the-polynomial-model"></a>` stands before the heading of 1.1 (line 149) and `<a id="12-a-basis-of-products-of-minors-over-every-ring-and-its-character"></a>` before that of 1.2 (line 281), each followed by a blank line.
- N01 — not repaired: "citing only earlier sections and other roadmaps"; carried as N01.
- N02 — not repaired: "the preimage of the upper triangular matrices of `GL_N(𝓀)`"; untouched text, carried as N02.
- N03 — not repaired: "(Carter (1985);" with no proposition or page; untouched text, carried as N03.
- N04 — not repaired: "On Tau Ceti's main branch, later than the revision pinned here" at three places; untouched text, carried as N04.
- N05 — not repaired: "*Needs:* 4.2, 4.3, 4.4; FiniteReductiveGroups §5.2 …, §5.4 …, for (a), (b)."; carried as N05.

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result |
|---|---|---|---|
| 1.2 (d), (f) (the section the new anchor of 1.2 leads to; cited by ModularSchurWeyl and DivisibilityOfThetaDerivatives 3.4): the semistandard family is a basis over every ring | `N = 2`, `κ(1) = k`; `N = 3`, `λ = (2,1,0)` | rows of length `k` in `{0,1}`: `k + 1` / `dim Sym^k = k + 1`; semistandard fillings of `(2,1)` in `{0,1,2}`: `8` / Weyl's formula `2·2·4/2 = 8` | agrees |
| 1.1 (i) (the section the new anchor of 1.1 leads to; cited by NormsOfThetaLiftsAndExchangeIdentities 7.2): hook number | `(k)`; `(2,1)` | Fock norms `k!`; `2! + 1 = 3` / hook products `k!`; `3·1·1 = 3` | agrees |
| The two anchors against the links on `main` | `TauCetiRoadmap/ModularSchurWeyl/README.md` line 420 | fragments `#11-the-polynomial-model`, `#12-a-basis-of-products-of-minors-over-every-ring-and-its-character` / `id` attributes at lines 149, 281: identical strings | both resolve |

The diff changes no statement; the rows of the previous review, of `0773b4c`, stand for every untouched statement.

- Changed passages: 2 anchor lines and 2 blank lines in the README; `Suggested.lean` unchanged since `0773b4c`. No other fragment link into this README exists on `main` or at an open head (searched for the old anchors of 1.1, 1.2, 1.3 and 2.1: only the two of ModularSchurWeyl).
- The pull request's text, the quoted part: the table row for this roadmap (2.4: CompactGroups; 4.4, 5.3: FiniteReductiveGroups; 4.4: ReductiveGroups) agrees with the *Needs:* lines at the head against those of the merge base `c5393aa`; "Weyl and dual Weyl modules … identified where they are introduced" agrees with 1.1, 1.2 (g), 2.1 (f); DivisibilityOfThetaDerivatives cites §1.2 (d), (f) (its line 1739–1740) and 1.2 (d) is stated "for every `R`"; NormsOfThetaLiftsAndExchangeIdentities 7.2 cites §1.1 (i), §2.2 (b) (its line 1788), which are the hook number and its bound; DeterminantsOfThetaLiftChains names §2.4, §§3.1, 3.4; "the 25 roadmaps of the family" is this folder and the 24 others the change touches.
- Cross-roadmap citations resolved: 3 (the sibling citations above, at this head) and the link of ModularSchurWeyl on `main` (at `77d86a9`).
- Seeded sample: only 1.2 lies next to a changed line, and its statements and locators are unchanged (its sources were not readable, as before); the other targets are in untouched text and stand as reviewed.
- Record against the merge base: 7 layers, none removed, retitled or added; four sections retitled under their numbers, the two linked ones now with their old anchors.
- Dependency check re-run: `depcheck: 47 roadmaps, 203 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file changed outside the family's folders; the family index changed by 4 lines since `0773b4c`, none about this roadmap.
- Automatic checks: all passed in the worker's run. Elaboration of `Suggested.lean`: exit 0, no output; the file has the single import `Mathlib` and declares nothing, so the `#check` comparison and the one-tactic probe have no object.
- Overlap facts: no id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none that another roadmap cites; the open pull requests that conflict with this one do so in sibling folders.

Overlap check: read IntegralWeylModulesOfGeneralLinearGroups (main), FiniteReductiveGroups (main), GaloisRepresentationsOfUnitaryEigenforms (this pull request); owners of shared objects, all cited and unchanged by this change: the dual Weyl and Weyl lattices of one `GL_N` over integral domains, IntegralWeylModulesOfGeneralLinearGroups Conventions, §§0.1, 3.1; induced and Weyl modules over a field, ReductiveGroups §10B; Green's cuspidal characters and the characteristic map, FiniteReductiveGroups §§5.2, 5.4; Harish-Chandra induction, ReductiveGroups Layer 7c.

Source independence: changed passages only. The 4 changed lines are two HTML anchors and two blank lines: 0 passages of prose to compare, with 0 sources; nothing shared. Largest share: Green (1955), 7 dated citations, not readable. The change adds, removes or reorders no layer, so the arrangement was not compared.
Research link: Layers 1–3 are the Weyl and dual Weyl modules of `GL_N` with their contravariant form (De Concini–Eisenbud–Procesi 1980; Akin–Buchsbaum–Weyman 1982; Jantzen 2003); Layers 4–7 tie to Green (1955), Shintani (1976), Casselman (1980) and Tadić (1986); it feeds the ShortGRH family's algebraic modular forms and Galois representations. Rests on the README's Summary and sources list.

## Not verifiable

- The pull request's description beyond the part quoted to this review (it is cut in the section on SecondMomentsOfPoincareSeries): the sections that follow, among them the one on the six further changes of the reviewers' list, which the quoted part points to for Weyl and dual Weyl modules, were not read against this head.
- De Concini, Eisenbud and Procesi (1980), Akin, Buchsbaum and Weyman (1982), Jantzen (2003) (Origins of 1.1 and 1.2, next to the changed lines): no legal open copy in the worker's sources; untouched by this change.
- Green (1955), Trans. AMS 80 (Origins of 4.4, 5.3 and 7.3) and Carter (1985) (7.4): no legal open copy; untouched by this change.

## Source issues

- none

## For the human reviewers

- Decision applied (the reviewers' list, second part): Weyl and dual Weyl modules are identified in 1.1, 1.2 (g) and 2.1 (f); the explicit model, bases and matrices stay as results; the former formulation is not restored.
- 7.1 (a)–(d) and 7.9 (a), (b) keep their letters and now name the statements of Layers 1–3 that carry their content (README, Layer 7); 7.9 concerns branching, which the decision does not name word for word.
- Not tested: Green (1955), the literature source cited most (7 dated citations, Origins of 4.4, 5.3 and 7.3), could not be read; wording and arrangement were not compared with it.
