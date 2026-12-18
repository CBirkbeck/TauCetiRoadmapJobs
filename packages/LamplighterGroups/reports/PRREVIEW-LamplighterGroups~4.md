# Review of LamplighterGroups (pull request #6807 at abb7281)
**Verdict:** accepted

**Summary.** Accepted: the ten changed lines repair the one small correction and the one format note of the previous review, and introduce no new problem. The failure of finite presentability now carries its locator (baumslag61, Theorem 1, with the instance named), and the conventions say how the dot form of the text relates to the names as `Suggested.lean` declares them. There are no small corrections and no format notes. For a human: the book that carries most of the locators still could not be read legally.

## Previous findings

- C01 (previous) — repaired: "`¬ Group.IsFinitelyPresented Lamplighter` (baumslag61, Theorem 1, for the wreath product of `ZMod 2` by `ℤ`)"; the universal property keeps "clayMargalit17, §15.1" alone.
- N01 (previous) — repaired: "The dot form of this text (`P.deadEndDepth g`) is the intended one; `Suggested.lean` declares its names inside the roadmap namespace, where a name … is applied as a function (`Group.Generators.deadEndDepth P g`)."

The previous report had no finding (R).

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| §2.2 `¬ Group.IsFinitelyPresented Lamplighter` against baumslag61 Theorem 1 (`A ≀ B`, both finitely presented, is finitely presented iff `A = 1` or `B` finite) | `A = ZMod 2`, `B = ℤ`; controls `B = ZMod 2`; `A = 1` | `A ≠ 1`, `B` infinite: not finitely presented; `ZMod 2 ≀ ZMod 2` of order 8, finite; `1 ≀ ℤ = ℤ` | the cited theorem gives the statement; the instance named in the README is the right one |
| Names convention, `Group.Generators.deadEndDepth` | the declaration in the file; its uses in `lt_deadEndDepth` | declared inside `namespace TauCetiRoadmap.LamplighterGroups` with explicit `(P : Group.Generators G ι) (g : G)`; the file writes `Group.Generators.deadEndDepth P ⟨Finset.Icc (-(m : ℤ)) m, 0⟩` | the new sentence describes the file as it is |
| §3.2 text using `P.deadEndDepth g` | README definition against the Lean body | README: infimum of `P.wordLength h` over `h` with `P.wordLength g < P.wordLength (g * h)`, in `ℕ∞`; Lean: `⨅ h : {h // P.wordLength g < P.wordLength (g * h)}, (P.wordLength h.1 : ℕ∞)` | same object; only the notation differs, as the convention now says |

The rows of the previous reviews for the statements this change does not touch stand as in the previous review, of `64d44c9`.

- Source locators checked against the text: none reread this round; baumslag61 Theorem 1 (p. 23) was read on the GDZ scan in the previous review, and the instance `ZMod 2`, `ℤ` was computed against it above.
- Library declarations opened at the pin: none new; `Group.IsFinitelyPresented` is used by the file and elaborates.
- Cross-roadmap citations: the changed passages cite no other roadmap (§2.2 needs §2.1, Mathlib and Tau Ceti only), so there is no citation table this round.
- Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Elaboration: `Suggested.lean` (unchanged since `64d44c9`) elaborates; "declaration uses sorry" on the ten theorems is the only warning.
- The pull request's title and description agree with this head: the change adds no section, target, supplier or declaration, and no sentence of the description is contradicted.
- The change adds no section, no target and no source, so the scope check is not repeated.

Overlap check: read ThompsonGroupF, RightAngledArtinGroups, GrowthOfGroups, DehnFunctions, AsymptoticDimension, QuasiIsometries, EndsOfGroups, CoarseGeometryOfGroupsDictionary; nothing shared (as in the previous review; the change touches no owned object).

Source independence: changed passages only: 2 passages compared with 1 source (baumslag61), none shared; largest share clayMargalit17, 7 of 12 locators; its text and table of contents could not be read; no layer was added, removed or reordered.

Research link: §3.1 and §3.2 are Proposition 3.2 and Theorem 4.3 of Cleary–Taback (2005), which shows that dead-end depth is unbounded in the lamplighter groups; §2.2 is the case `ℤ/2 ≀ ℤ` of Baumslag (1961), Theorem 1. Both from the texts read. The README names Parry (1992) for the growth series.

Scope: mainstream mathematics — geometric group theory. Baumslag, Math. Z. 75 (1961), venue read on the GDZ scan; Cleary–Taback, read as arXiv math/0309344v1 (Q. J. Math. 56 (2005) as the README gives it); Clay–Margalit (eds.), Princeton University Press 2017, not read. No cited author matches the pull request's author.

## Not verifiable

- clayMargalit17 (Office Hour 15): no legal copy; its section, theorem and exercise numbers remain unchecked as locators, including "§15.1" for the universal property of §2.2.

Automatic checks set aside as false positives: two names in code font that the README cites as Mathlib declarations (the word length criterion and the solvability-by-extension lemma) were read as claims that this roadmap's Lean file declares them; both exist in the pinned Mathlib.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 carries 7 of the README's 12 source locators and could not be read legally; wording and arrangement were compared only with clearyTaback05 and baumslag61.
- The pull request is one of ten from the same book by the same author; it waits for three of them (GrowthOfGroups, HyperbolicGroups, AsymptoticDimension).
