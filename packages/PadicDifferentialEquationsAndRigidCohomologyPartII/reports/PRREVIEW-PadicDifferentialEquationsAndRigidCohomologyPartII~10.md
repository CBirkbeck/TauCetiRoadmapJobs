# Review of PadicDifferentialEquationsAndRigidCohomologyPartII (pull request #5289 at b9c2d6d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `770c4ff` (0 lines), so this round read the pull request's title and description against this head. The description now states the Frobenius hypothesis of §RD.5.119 in its bullet on the docile contract and accounts for all eight contracts this roadmap keeps, each with a reason that the two READMEs bear out. There is no finding. One small correction and one format note remain, neither blocking, and two points are left for the human reviewers.

## C01 — Two contracts inherited from `main` are special to this roadmap and can be stated here

Already on `main`, not blocking. `gap:legendre-kummer-extension` (used in MS.2.8, line 1105) and `gap:coefficient-linear-weil-ii` (used in MS.6.10, line 2359) are declared against PadicDifferentialEquationsAndRigidCohomology, yet the description's own table says the first is "one computation on objects only the consumer defines; it belongs in its §MS.2.8" and the second "needs the consumer's own §MS.6.5 and belongs in its Layer MS.6". A reader of the contracts (Exact supplier contracts, lines 2844 and 2852) is told to wait for a supplier section that, by this account, will not be written there.

The repair is to state each here: the Legendre–Kummer computation as a target of Layer MS.2 beside MS.2.8, the coefficient-linear form of rigid Weil II as a target of Layer MS.6 after MS.6.5, each with its source locator (Tsuzuki §3.9, pp. 21–22; §RD.6.85(a) with §RD.6.57), and to cite those in place of the two tokens.

## N01 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by this pull request, by #3027 and by #4856

The second to merge renumbers its addition and its citations. This folder does not cite that section.

## Deferred findings

- D01 — stands

## Previous findings

The review of `770c4ff` had no finding (no R-numbered point). Its small corrections and its format note, for the record:

- C01 — repaired: the description now reads "§RD.5.119 assumes that every constituent of the isocrystal admits a Frobenius structure for some power of Frobenius, and that every partial intersection is smooth …", and says that MS.5.8 does not use §RD.5.119.
- C02 — repaired: the table of declarations that are not closed now has a row for `extended-log-robba-growth` and one for `unit-root-correspondence-perfect-base`, each with its reason; with the kept docile contract that makes eight.
- C03 — not repaired: deferred (D01) for the six contracts that belong in the supplier; the two that are special to this roadmap are C01 above.
- N01 — stands; N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Description: title, "Close 52 declared supplier gaps" | sum of its bullets | 35 citations + 2 + 4 + 6 + 4 + 1 stated or settled in consumers = 52 | agrees | none |
| Description: "These 19 stay declared" | rows of its table | 2+1+1+1+1+1+1+1+1+1+2+1+1+1+1+1+1 = 19 | agrees | none |
| Description against this folder: eight kept contracts | README lines 2840–2854 against the table and the kept-contract section | README: 8 contracts, "The eight further statements"; description: 7 rows + docile = 8; one closed (`dejong-disc-robba-submodules` → §RD.5.118) | agrees | none |
| Description: "the supplier defines no log-growth filtration" | supplier README at this head, searched for log-growth and logarithmic growth | 0 occurrences | true | none |
| Description: "Both rest on the companions theorem for curves, a separately declared gap" | Abe–Esnault introduction and §4; declared contracts at this head | AE lines 26, 564–582 use the curve case; `curve-crystalline-companions` declared by PotentialAutomorphyDworkMotivesPartII (line 1721) | true | none |
| Description: unit-root row, what the supplier has | §§RD.3.48, RD.6.61, RD.2.25 at this head | RD.3.48: perfect `k`, `ℚ_q`-coefficients; RD.6.61: `𝔽_q`, `K`-coefficients, (b) finite local monodromy; RD.2.25: over `k((t))` | as described | none |
| MS.1.5 *Needs:* §RD.5.118 (the citation the description reports) | rank one; `M = K[[t]]₀ ⊗ V` | rank one: `R^bd` a field, `P ∈ {0, R^bd ⊗ M}`, `N = M ∩ P ∈ {0, M}`; constant: `ker d/dt = K`, `P = R^bd ⊗ W`, `N = K[[t]]₀ ⊗ W` | README statement equals the supplier's | none |
| Docile sentence, "`1 ≤ j < d − 1` (there are none when `d = 2`)" | `d = 2`, `d = 3` | `d = 2`: empty index set, `Y_1 = C̄`; `d = 3`: `j = 1` only | correct | none |
| Sample "PBQ": MS.1.5 | TSU Theorem 3.23(1) | TSU line 923, under the marker of page 17, quoting Chiarellotto–Tsuzuki Theorem 5.6 over `K[[x]]₀` | locator correct | none |
| Sample "Lefschetz condition": MS.6.1 | TSU §6.3 (LC) | TSU lines 1456–1463, page 28: smooth curve, morphism, `k_α`-rational point over `α`, irreducible pullback | locator correct | none |

The rows of the previous review for the statements of the folder, none of which changed, stand as in the review of `770c4ff`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| MS.1.5; Layer MS.1 Dependencies; Exact supplier contracts | PadicDifferentialEquationsAndRigidCohomology §RD.5.118 | yes, in Layer RD.5 at this head | yes: every `F`- and `D`-stable subspace of `R^bd ⊗ M` is `R^bd ⊗ N`, `N = M ∩ P`, `M/N` finite free; `k` perfect | unchanged since `770c4ff` |
| Exact supplier contracts, docile contract | PadicDifferentialEquationsAndRigidCohomology §RD.5.119 | yes, last unit of Layer RD.5 | yes: described, and declared not used by MS.5.8 | unchanged since `770c4ff` |

- Source locators read against the text: 3 (TSU Theorem 3.23 and §6.3; AE introduction and §4 for the use of companions on curves).
- Library declarations: none opened; the folder names none new and `Suggested.lean` declares nothing.
- Cross-roadmap citations resolved: 2 rows (§§RD.5.118, RD.5.119), and §§RD.3.48, RD.6.61, RD.2.25, RD.6.85, RD.3.55 confirmed present under the titles the description gives them.
- Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed; a run of my own reported zero for every check of this folder and listed only the other roadmap folders of this pull request, which are its own.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file has no declaration, `sorry` or `set_option`, so the `#check` comparison and the one-tactic probe have no instance. Its module docstring names every headline as not statable.
- Record: against the README at the merge base no heading, layer or item is removed or retitled (17 changed lines, all citations and contracts); the pull request changes 24 roadmap folders and nothing else.
- Description against the head, for this folder: it states the citation of §RD.5.118, the unit §RD.5.119 with the contract kept and the sentence appended to it, and a reason for each of the seven other contracts; no sentence is contradicted by the head. The description was read in full, as it stands on the pull request.
- The other open pull request that changes this folder (#5417) merges cleanly with this head; no id this README cites is dropped by an open pull request. The two source issues of the review of `770c4ff` (DAD Theorem 4.4.2, AE Corollary 2.4) are on record there and are not listed again.

Overlap check: read PadicDifferentialEquationsAndRigidCohomology (this head), KloostermanSheavesAndBesselIsocrystals and CrystallineCohomologyPartII; nothing shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share TSU, about 114 of 166 author-and-locator mentions, as in the review of `770c4ff`. No layer is added, removed or reordered, so the contents were not compared again.

Research link: the roadmap proves Tsuzuki's minimal slope theorem for curves (Tsuzuki 2019) with Ohkubo's log-growth comparison (Ohkubo 2018) and D'Addezio's dagger hulls and Lefschetz reduction (D'Addezio 2020), towards Kedlaya's minimal slope conjecture and the parabolicity theorem; this rests on the README's Summary and on TSU §6 and DAD §4.4.

## Not verifiable

- DEJONG98 Proposition 6.4, on which §RD.5.118 rests: recorded as uncertified and cited by locator only.
- Whether the restriction isomorphism holds for a docile isocrystal with a constituent admitting no Frobenius structure: Abe–Esnault work in the category with that condition (§1.1), and D'Addezio's Theorem 4.4.2 states the result without it; no text read settles it.
- The description's counts for the other roadmap folders (13 consumers, 26 + 9 citations, 35 units in 12 suppliers) were checked for arithmetic only, not folder by folder.

## Source issues

- none

## For the human reviewers

- **Not tested.** MS.1.5 rests on §RD.5.118, taken from de Jong 1998, Proposition 6.4, alone; that source is uncertified (paywalled) and no review has read it. CT11 (proof of Lemma 5.7) and OHK (Theorem 12.7) cite it for the same statement.
- **Scope.** MS.5.8 is stated for every docile isocrystal; for one with a constituent admitting no Frobenius structure its only support is the kept contract (README line 2850) and D'Addezio's Theorem 4.4.2, whose cited proof (Abe–Esnault) assumes the Frobenius condition.
