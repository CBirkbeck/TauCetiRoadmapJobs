# Review of DerivedDeRhamCohomology (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 71 changed lines since `ffd6ddd`. Every changed line is a citation of PadicPeriodRings, renumbered to that roadmap's new eight layers; each was resolved against the PadicPeriodRings README at this head, with the statements it imports recomputed. One finding: eleven citations in the changed and adjacent passages still carry the old numbering and now point at sections on a different subject (R01). Two small corrections and one format note do not block; nothing is left for a human to decide.

## R01 (P2) — Eleven citations of PadicPeriodRings keep the old numbering and now name sections on another subject

An implementer who follows a `*Needs:*` line of §PD.7, §5.11, §5.12 or §5.15 is sent to the wrong mathematics: at this head PadicPeriodRings §1.4 is "Trace ideals and Sen tower estimates over local fields", §1.5 "Algebraic descent and exact trace preimages", Layer 3 "De Rham period rings", §4.1 "The principal algebraic divided-power envelope". The renumbering in this pull request replaced some occurrences on a line and left others on the same or the next line. In `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`:

- `*Needs:*` of §PD.7 (lines 2877–2878): "§4.1 `generalBasePeriodRings` for the actions". That item, with the `G_K` action on the crystalline carriers, is PadicPeriodRings §5.1.
- §5.11, prose (line 4556): "§4.1 `generalBasePeriodRings`" should be §§3.1–3.3 and 5.1.
- `*Needs:*` of §5.11 (lines 4566–4569): "§1.5 *The de Rham period rings*" should be §§3.1–3.3; "§3 `periodPDEnvelope`" should be §§4.1–4.3; "§4.1 `generalBasePeriodRings`" should be §5.1 (the prose of the same section, line 4554, already says §§3.1–3.3).
- `*Needs:*` of §5.12 (line 4623): "§4.1's Frobenius and actions" should be §5.1.
- §5.14 (line 4696): "from §3's completed envelope" should be §4.3.
- §5.15, prose (line 4723): the finite-`K` case of `tateSen_H0` "proved in its §1.4" is proved in §1.9; the `*Needs:*` line of the same section (line 4733) already says §§1.7–1.9.
- §5.15 (line 4727): "§4.1's equivariant period map" should be §5.1.
- The PadicPeriodRings bullet of the scope section (lines 5352, 5355, 5357): "§4.1 `generalBasePeriodRings`" should be §§3.1–3.3 and 5.1; "Its §3 `periodPDEnvelope`" should be §§4.1–4.3; "its §4.1 de Rham period carrier" should be §§3.1–3.3.

The smallest change is to replace each of these eleven section numbers as given; no sentence around them needs to move.

## C01 — Several new citations name a whole range where one section holds the object

The renumbering replaced the old "§4.1" by "§§3.1–3.3, 5.1–5.6" and the old "§2" by "§§2.1–2.8" throughout, so a reader cannot tell which section supplies the object, and the dependency is wider than the mathematics. The Witt Frobenius (line 4598), the map `j_ord` (line 4648) and the injective map `A_cris → B_dR⁺` (line 4696) are all in PadicPeriodRings §5.1; §§3.1–3.3 contain no Frobenius, and §§5.2–5.6 are the maximal and semistable rings and the topologies, which these passages do not use. `PadicFieldCompletion` (lines 4556, 4567, 5351) is constructed in §2.1, which says it does not assume the Tate–Sen calculation of §§2.2–2.8; `tateSen_H0` (lines 4724, 4733) is §2.8. The supplier table already says "the supplied PadicPeriodRings §5.1 map" (line 5476). Would cite §5.1, §2.1 and §2.8 in these places.

## C02 — The description says the consumer citations all resolve, and names the conflicting pull requests without an order

The description's sentence "Checked parsed consumer citations to PadicPeriodRings across the roadmap tree: all resolve to the new sections or layers" does not hold for this folder: the eleven citations of R01 resolve to existing section numbers with a different subject. After the repair the sentence is true; until then it would read "except the unparsed prose and `*Needs:*` citations in DerivedDeRhamCohomology".

The description says of the pull requests "Cite sections by ids that resolve", "Divide the goals' large layers into sections" and their two tree-wide successors that "their changes are not included here"; all four conflict with this head in `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`. It does not say which is rebased on which; one sentence stating the order would settle it.

## N01 — Three ranges carry a single section sign

Lines 4556 ("§2.1–2.8"), 4643 ("§4.1–4.3") and 4694 ("§3.1–3.3, 5.1–5.6") use `§` where the other ranges of the same passages use `§§`.

## Verified sound

Previous findings: the previous review of this folder was an acceptance with no findings, so there was nothing to check for repair.

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| §5.11 logarithm `log[ε] = Σ (−1)^(n−1)(n−1)! γ_n([ε]−1)`, cited to PadicPeriodRings §§4.1–4.3 | n = 1, 2, 3; ε = 1; p = 2 | Coefficient of xⁿ: (n−1)!/n! = 1, 1/2, 1/3 with signs +,−,+, equal to log(1+x). ε = 1: sum 0. §4.3 states the same series, with p = 2. | Holds; citation right | None |
| §PD.7 specialization: first quotient by `J₀` is `O_C`, quotient by `J = J₀ + pD` is `O_C/p` | D/J₀, D/(J₀+pD) | Here: O_C and O_C/p. PadicPeriodRings §4.2: "quotient by J is O_C/p; by J₀ is O_C". | Agree | None |
| §PD.7(c) presentation `x^[n] ↦ ξⁿ/n!`, cited to §§4.1–4.3 | n = 2, p = 2; A = ℤ₂[X], n = 3 | ξ² = 2γ₂(ξ), so ξ²/2 ∈ D, ∉ A. 6γ₃(X) = X³. §4.1 generates D by ξⁿ/n!, n ≥ 1. | Agree | None |
| §5.15 `tateSen_H0` used on `Fil² B_dR⁺(−1)` | i = 0, i = −1, graded pieces of Fil²(−1) | H⁰(C(i)) = K at i = 0, 0 otherwise (§1.9, §2.8). Graded pieces C(j−1), j ≥ 2: twists ≥ 1, all 0. | Holds; finite-K section is §1.9, not §1.4 | R01 |
| §5.13 `periodMapComparison`: both maps send γ_n(ξ) to ξⁿ/n! | n = 1, 2 | n = 1: ξ ↦ ξ (A-linear). n = 2: 2·image = ξ², image ξ²/2 in the p-torsion-free B_dR⁺. §5.1 builds A_cris → B_dR⁺ by these expansions. | Holds; map is §5.1 | C01 |
| §5.12 Frobenius transport "with semilinearity over W" | φ(t), source section | §5.1: φ(t) = pt, σ-semilinear on K₀. §§3.1–3.3: no Frobenius. Old §4.1 at head: PD envelope, no Frobenius. | Holds; locator wide or stale | R01, C01 |
| Citations "§§4.1–4.3 `periodPDEnvelope`" (19 places) | presentation, p-torsion-freeness, universal property, completion, θ_cris, logarithm | §4.1: presentation, no p-torsion, D/J₀. §4.2: universal property. §4.3: completion, θ_cris, log[ε]. | All resolve | None |
| Citations "§§3.1–3.3 de Rham period rings" | DVR, residue, action, graded twist | §3.1: complete DVR, residue C_K, action. §3.3: t uniformizer, grⁱ ≃ C_K(i). | Resolve | None |

- Cross-roadmap citations resolved: all 39 lines of the README that name PadicPeriodRings, and the continuation lines of their sentences, against its README at this head (its 54 headings read; §§1.1, 1.2, 1.9, 2.1, 2.8, 3.1–3.3, 4.1–4.3, 5.1, 5.6 read in full). 11 section numbers stale (R01), 8 places over-wide (C01: lines 4556, 4567, 4598, 4648, 4696, 4724, 4733, 5351), the rest right.
- Source locators checked against the text: 0; the change alters no source locator, and no target of the seeded sample lies in a changed or affected passage (the changed line 5225 is in §6.21, not §6.20).
- Library declarations opened: none; no Lean statement and no library name changed.
- Record: 0 headings removed or added, 8 layers kept with their titles; `Suggested.lean` unchanged (0 declarations removed, added or restated).
- Elaboration of `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean`: eight `sorry` warnings (lines 63, 73, 85, 96, 111, 139, 166, 181), nothing else. Automatic checks: all passed.
- Dependency output: `depcheck: 51 roadmaps, 229 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. PadicPeriodRings is on main and earlier in the merge order.
- Files outside the folder: all in the pull request's other roadmap folders, each with its own review.
- Pull request text: 3 sentences read against this folder (citations resolve; no Lean declaration changes; overlapping pull requests not included): the first contradicted (C02), the second holds, the third lacks an order (C02).

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology, and PadicPeriodRings' scope section; the `O_C` principal envelope and its completion: PadicPeriodRings Layer 4; the envelope for general rings and the identification at `O_C`: DerivedDeRhamCohomology §PD.7 (CrystallineCohomology cites both, owns neither); nothing else shared.

Source independence: changed passages only; 35 changed lines compared with 0 sources, since each changes only a section number of another roadmap and adds no prose taken from a source; none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–5 are the derived de Rham theory of Illusie and of Bhatt (2012), whose identification of `A_cris` with p-completed derived de Rham cohomology of `O_C` (§5.12) recovers Fontaine's period rings (Fontaine 1994) used in the crystalline comparison theorems; from the README's summary and its citations of [Bhatt12] and [Fon94].

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
