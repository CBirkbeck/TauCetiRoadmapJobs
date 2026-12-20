# Review of FiniteGroupInvariants (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** An incremental re-review of the 106 lines changed since `abb8baf`. The pull request's own change to this folder is still one citation: the crosscut step in the route of 5.1 (P. Hall's vanishing theorem for `μ(H, G)`) now cites IncidenceAlgebrasAndBinomialPosets §3.2 in place of GradedPosetsAndGeometricLattices §5.2, in the *Needs:* line and in the supplier contracts; the cited section exists at this head, states the interval form that 5.1 uses, and the formula was recomputed on further subgroup lattices. Everything else in the diff is `main` merged into the branch (section 10.2a, the Tau Ceti names of the Gassmann results, `core = true`, the repaired instance of 3.7). The folder is accepted: no finding, no small correction, one format note on untouched text. One point of merge order is left for the human reviewers.

## N01 — Untouched text: `TauCetiRoadmap/FiniteGroupInvariants/README.md`, fourteen locators give line numbers of a text extraction

For example "desmit-perlis lines 29–32", "kubota lines 19–21" and "sutherland-18785, lines 128–194": a reader holding the paper cannot use them. The source's own theorem, section or printed page would serve, and where one already stands beside the line numbers the line numbers could go. The text is the one on `main`; for a separate pull request.

## Previous findings

The previous report had no finding (P1 or P2); its two lesser remarks are accounted for.

- C01 (`Quotient.inductionOn'` deprecated in the instance of 3.7) — repaired: lines 255 and 259 of `Suggested.lean` now read "induction C using Quotient.inductionOn with | h g => ?_"; the file is the one on `main` and elaborates with `sorry` warnings only.
- N01 (locators by extraction line numbers) — not repaired: fourteen remain, for example "Serre's Remark 2 (lines 131–133)" in 10.2. Untouched text; kept as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 5.1 route, now cited from IncidenceAlgebrasAndBinomialPosets §3.2: `μ(H, G) = ∑_k (−1)^k N_k` over sets of maximal subgroups containing `H` with intersection `H` | `(Z, D₄)`; `(1, D₄)`; `(1, S₃)` | `(Z, D₄)`: three maximal subgroups, `N₂ = 3`, `N₃ = 1`, sum `2`; recursion `−(1 − 3) = 2`. `(1, D₄)`: every `N_k = 0`; recursion `−(1 − 3 + 2 + 0) = 0`. `S₃`: `6 − 4 + 1 = 3`; recursion `3` | equal in each | none |
| 5.1 vanishing: `μ(H, G) = 0` when `H` is no intersection of maximal subgroups | noncentral `C₂ < D₄`; `H = G` | `C₂`: one maximal subgroup above it, `N₁ = 0` (its meet is `V₄ ≠ C₂`), recursion `−(1 − 1) = 0`. `H = G`: empty set, `N₀ = 1 = μ(G, G)` | true; `H = G` is the empty intersection | none |
| Contract entry: for `s ≤ t` in a locally finite lattice, `μ(s, t)` is the signed count of sets of coatoms of `[s, t]` whose meet with `t` is `s` | `s = t`; `s ⋖ t`; three-element chain; `M₃` | `s = t`: only `Y = ∅`, meet `t = s`, sum `1`. `s ⋖ t`: `Y = {s}`, sum `−1`. Chain: coatom `≠ s`, sum `0 = μ`. `M₃`: `3 − 1 = 2` | agrees with the supplier's §3.2, its Checks and its Lean statement of the interval form | none |
| Supplier §3.2, hypotheses of the crosscut theorem applied to `X` = coatoms of `[H, G]` | `⊤ ∉ X`; every `s ≠ ⊤` below an element of `X` | coatoms exclude `⊤`; in a finite interval every `K < G` above `H` lies in a maximal subgroup; supplier's negative control `X ∪ {⊤}` on `M₃` gives `0 ≠ 2` | hypotheses met for subgroup lattices of finite groups | none |
| 10.2a (text of `main`, in the diff by the merge): Check `M_ℚ(n, ℓ)` against the exponent of `ℓ` in `minkowskiBound n` | `ℓ = 3, n = 2`; `ℓ = 3, n = 6`; `ℓ = 5, n = 3` | `t = ℓ − 1`, `a = 1`. `(3, 2)`: `1 + 0 = 1`, and `v₃(24) = 1`. `(3, 6)`: `3 + 1 = 4`, Minkowski `⌊6/2⌋ + ⌊6/6⌋ = 4`. `(5, 3)`: `t = 4 > 3`, `0`; no element of order `5` in `GL₃(ℚ)` | equal | none |

The rows of the previous review for untouched statements stand as in the previous review, of `abb8baf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | IncidenceAlgebrasAndBinomialPosets §3.2 | yes, at this head (its README, section "3.2 The crosscut theorem") | yes: the bullet on intervals gives `μ(s, t)` for `s ≤ t` in a locally finite lattice by sets of coatoms of `[s, t]` and names P. Hall's vanishing theorem as its use; `Subgroup G` of a finite group is a finite lattice | a roadmap this pull request adds; not on `main` |

- Source locators checked against the text: none new; the changed passage cites no source (the supplier's locator, Stanley, EC1, Cor. 3.9.4, was read for the previous review and the supplier's statement has the same hypotheses).
- Library declarations opened at the pin: `TauCeti.almostConjugate_iff_nonempty_equiv_ofMulAction` (`TauCeti/GroupTheory/AlmostConjugate.lean`) and `TauCeti.exists_S16_gassmann_pair` (`TauCeti/GroupTheory/AlmostConjugate/GassmannPair.lean`), the two names the merged text of `main` now gives; both exist.
- Cross-roadmap citations resolved: 1 (above). The supplier lists this roadmap under its downstream consumers ("FiniteGroupInvariants §5.1 uses the interval form of the crosscut theorem of §3.2") and none of its own suppliers names a section of this roadmap as a need; GradedPosetsAndGeometricLattices is no longer cited anywhere in this folder. No cycle.
- Dependency check output: `depcheck: 52 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check output: `sections: 0 finding(s) against 04537b094da9 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteGroupInvariants/Suggested.lean` exits 0 with 53 `sorry` warnings and no other message. Against `main` the pull request changes neither this file nor `metadata.toml` (which has `core = true`); no signature was compared again.
- Record: 11 layers at the merge base and at this head, none removed, retitled or renumbered; one contracts subheading added (`From IncidenceAlgebrasAndBinomialPosets`); no Lean declaration added or removed. The change of 5.1 is classified `editorial` in `goals/fingerprint-changes/EnumerativeCombinatorics.toml` ("the crosscut theorem used in the route is cited"), which is what it is: what 5.1 asks to be proved is unchanged.
- Seeded sample: none of the fifteen sampled sections (0.5, 0.9, 3.1, 3.3, 3.4, 3.7, 6.5, 6.6, 7.1, 7.4, 7.6, 9.1, 9.3, 10.1, 10.4) lies in a changed or affected passage. The README flags no locator as unverified.
- Pull request text: the description's clause "**FiniteGroupInvariants** §5.1 … citations of the new roadmaps" agrees with the change; the title and the rest describe other folders. The other open pull request that changes this file (the one that moves published theory to the general roadmaps) differs from `main` only in 10.2a, the consumers paragraph and the names of the Gassmann results, passages this pull request does not change against `main`; the two changes to this folder are disjoint.

Overlap check: read OddOrderTheorem, InductionRestriction, PolynomialGaloisGroupsPartIII (the list by results and headings is empty), and the scope paragraphs of IncidenceAlgebrasAndBinomialPosets and MobiusFunctionsOfLattices; the crosscut theorem is owned by IncidenceAlgebrasAndBinomialPosets §3.2 and cited here; MobiusFunctionsOfLattices 5.1 owns the dual vanishing statement and does not restate Hall's theorem; `mobiusSub` and Hall's vanishing theorem stay with this roadmap.

Source independence: changed passages only; 2 passages (the *Needs:* line and the contract entry) compared with 1 source (Stanley, EC1, Cor. 3.9.4), nothing shared beyond the formula `∑ (−1)^k N_k`; largest share isaacs, 6 of 58 parenthesised locators; contents not compared, as the change adds, removes and reorders no layer.

Research link: The roadmap states the classical invariants a database of finite groups records and their arithmetic uses: P. Hall's Eulerian functions and Möbius function of the subgroup lattice (1936), Perlis's arithmetically equivalent fields (1977), and the Minkowski and Schur bounds as in Serre's lectures (2010). Rests on the README's summary and its references.

Scope: mainstream mathematics — finite group theory; Serre (EPFL Press 2007) and de Smit–Perlis (Bull. AMS 31, 1994), venues read from the texts; Hall (Quart. J. Math. 7, 1936), Perlis (J. Number Theory 9, 1977), Isaacs (Academic Press 1976) as the README gives them; no cited author is the pull request's author.

## Not verifiable

- The venues of hall-1936, perlis-1977 and isaacs were not read from the texts (settled as cited by locator alone); the `Scope:` line gives them as the README does.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders lists `goals/fingerprint-changes/EnumerativeCombinatorics.toml`; that file is the classification of changed sections which the repository's own rules require in the same pull request, it holds this roadmap's entry for 5.1, and it is no change to another roadmap.

## Source issues

- none

## For the human reviewers

- **Merge order.** 5.1 and the contracts cite IncidenceAlgebrasAndBinomialPosets §3.2, a roadmap this pull request adds and `main` lacks. The description offers to split the pull request by directory: this folder's change must then merge with or after that folder.
