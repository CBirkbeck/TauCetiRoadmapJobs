# Review of FiniteGroupInvariants (pull request #6060 at abb8baf)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `d091f12`. The change gives the crosscut step in the route of 5.1 (P. Hall's vanishing theorem for `μ(H, G)`) an owner: a *Needs:* citation of GradedPosetsAndGeometricLattices §5.2 and a matching entry in the supplier contracts; the cited section exists at this head, states the interval form that 5.1 uses, and the formula was recomputed on six subgroup lattices. The folder is accepted: no finding, one small correction and one format note, both about text the pull request does not touch and neither blocking. One point of merge order is left for the human reviewers.

## C01 — Untouched text: `TauCetiRoadmap/FiniteGroupInvariants/Suggested.lean`, the instance of 3.7 (lines 255 and 259) uses a deprecated name

The file elaborates, but not with `sorry` as its only warning: `Quotient.inductionOn'` is deprecated at the Mathlib pin (`Use Quotient.inductionOn instead`), twice, in the action of `(ZMod (Monoid.exponent G))ˣ` on `ConjClasses G`. The file is the one on `main` and the pull request does not change it, so this is for a separate pull request: replacing the name by `Quotient.inductionOn` on both lines is enough (a copy with that replacement elaborated with the `sorry` warnings only when it was last tried, the two `change` lines unchanged).

## N01 — Untouched text: `TauCetiRoadmap/FiniteGroupInvariants/README.md`, fourteen locators give line numbers of a text extraction

For example "desmit-perlis lines 29–32", "kubota lines 19–21" and "sutherland-18785, lines 128–194": a reader holding the paper cannot use them. The source's own theorem, section or printed page would serve, and where one already stands beside the line numbers the line numbers could go. For a separate pull request.

## Previous findings

The previous review read this folder in another pull request, which adds a section 10.2a; this head does not contain that section, so its note on the *Needs:* line of 10.2a has no object here.

- C01 (`Quotient.inductionOn'` deprecated in the instance of 3.7) — not repaired: lines 255 and 259 still read "induction C using Quotient.inductionOn' with | h g => ?_". Untouched text; kept as C01 above.
- N02 (locators by extraction line numbers) — not repaired; untouched text; kept as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 5.1 route, now cited: `μ(H, G) = ∑_k (−1)^k N_k` over sets of maximal subgroups containing `H` with intersection `H` | `(1, A₄)`; `(1, S₃)`; `(1, C₂ × C₂)`; `(1, C₆)` | `A₄`: `N₂..N₅ = 10, 10, 5, 1`, sum `4`; recursion `4`. `S₃`: `6 − 4 + 1 = 3`; recursion `3`. `V₄`: `3 − 1 = 2`. `C₆`: `N₂ = 1`, `μ(6) = 1` | equal in each | none |
| 5.1 vanishing: `μ(H, G) = 0` when `H` is no intersection of maximal subgroups | `(C₂, A₄)`; `(1, Q₈)`; `(1, C₄)`; `H = G` | `C₂ < A₄`: only `V₄` above, every `N_k = 0`, recursion `−(1 − 1) = 0`. `Q₈`: three `C₄` meet in `Z ≠ 1`, `0`. `C₄`: `μ(4) = 0`. `H = G`: empty set, `N₀ = 1`, `μ = 1` | true; `H = G` is the empty intersection | none |
| Contract entry: for `s ≤ t`, `μ(s, t)` is the signed count of sets of coatoms of `[s, t]` whose meet with `t` is `s` | `s = t`; two-element chain; three-element chain; `M₃` | `s = t`: no coatoms, empty set has meet `t = s`, sum `1 = μ(s, s)`. Two-chain: `N₁ = 1`, `−1`. Three-chain: coatom `≠ ⊥`, `0`. `M₃`: `3 − 1 = 2` | agrees with the supplier's §5.2 and its Checks | none |
| GradedPosetsAndGeometricLattices §5.2 against its source (Stanley, EC1, Cor. 3.9.4) | hypotheses (a) `⊤ ∉ X`, (b) every `s ≠ ⊤` below some element of `X` | source: `μ(0̂, 1̂) = ∑ (−1)^k N_k`, `N_k` the `k`-subsets of `X` with meet `0̂`; `X` = coatoms satisfies (a), (b) | supplier states the same; sign `(−1)^k` agrees with 5.1 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | GradedPosetsAndGeometricLattices §5.2 | yes, at this head (its README, section "5.2 The crosscut theorem") | yes: the bullet on intervals gives `μ(s, t)` for `s ≤ t` in a locally finite lattice by sets of coatoms of `[s, t]`, and names P. Hall's vanishing theorem as its use; `Subgroup G` of a finite group is a finite lattice | a roadmap this pull request adds; not on `main` |

- Source locators checked against the text: 2 (Stanley, EC1 2nd ed., Cor. 3.9.4 and Cor. 3.9.5, printed pp. 315–316, cached author's version lines 15089–15130; dallavolta-lucchini-2021 lines 143–150 for the vanishing theorem restated).
- Library declarations opened at the pin: `IncidenceAlgebra.mu` (`Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`), `frattini` (`Mathlib/GroupTheory/Frattini.lean`). Neither pinned library states the crosscut theorem for lattices (the only hits for the word are crosscuts of plane domains in Tau Ceti), so the citation duplicates nothing.
- Cross-roadmap citations resolved: 1 (above). The supplier lists this roadmap under its downstream consumers ("FiniteGroupInvariants §5.1 uses the crosscut theorem of §5.2") and names none of its sections as a need; of the supplier's own suppliers only MobiusFunctionsOfLattices mentions this roadmap, as a boundary remark and not as a need. No cycle.
- Dependency check output: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteGroupInvariants/Suggested.lean` exits 0 with 53 `sorry` warnings and the two deprecation warnings of C01. The pull request does not change the file; no signature was compared again.
- Record: 11 layers at the merge base and at this head, none removed, retitled or renumbered; one contracts subheading added; no Lean declaration added or removed. Every path the pull request changes lies under `TauCetiRoadmap/`, in the folders it owns.
- Seeded sample: none of the fifteen sampled sections (0.1, 0.4, 0.7, 1.4, 1.5, 1.7, 3.1, 3.6, 4.1, 5.3, 6.5, 6.6, 6.8, 7.6, 8.1) lies in a changed or affected passage (the statement of 5.1 is unchanged; only its *Needs:* line is). The README flags no locator as unverified.
- Pull request text: the description's clause "**FiniteGroupInvariants** §5.1: citations of the new sections" agrees with the change; the title and the rest describe other folders. Another open pull request that revises this roadmap conflicts with this one only in `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/README.md`, not in this folder; the one that marks the core roadmaps merges cleanly.

Overlap check: read OddOrderTheorem, PolynomialGaloisGroupsPartIII, InductionRestriction, ModularCharactersAndBlocksPartII, ArtinRepresentations (the list by results and headings is empty), searched every roadmap for the crosscut theorem; none of the five states a Möbius function. The crosscut theorem is owned by GradedPosetsAndGeometricLattices §5.2 and cited here; MobiusFunctionsOfLattices 5.1 owns the dual vanishing statement and does not restate Hall's theorem; `mobiusSub` and Hall's vanishing theorem stay with this roadmap.

Source independence: changed passages only; 2 passages (the contract entry and the route sentence it supports) compared with 1 source (Stanley, EC1, Cor. 3.9.4), nothing shared beyond the formula `∑ (−1)^k N_k`; largest share isaacs, 6 of 58 parenthesised locators; contents not compared, as the change adds, removes and reorders no layer.

Research link: The roadmap states the classical invariants a database of finite groups records and their arithmetic uses: P. Hall's Eulerian functions and Möbius function of the subgroup lattice (1936), Perlis's arithmetically equivalent fields (1977), and the Minkowski and Schur bounds as in Serre's lectures (2010). Rests on the README's summary and its references.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that the roadmap's Lean files build with `sorry` as the only warning lists two deprecation warnings for `Quotient.inductionOn'`; the build succeeds (exit 0, no error), the file is byte for byte the one on `main`, and the change does not touch it. It is not a build failure; it is kept as the small correction C01 on untouched text.

## Source issues

- none

## For the human reviewers

- **Merge order.** 5.1 and the contracts now cite GradedPosetsAndGeometricLattices §5.2, a roadmap this pull request adds and `main` lacks. The description offers to split the pull request by directory: this folder's change must then merge with or after that folder.
