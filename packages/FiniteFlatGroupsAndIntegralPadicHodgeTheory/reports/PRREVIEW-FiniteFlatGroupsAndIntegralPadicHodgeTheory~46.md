# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #6636 at 56bcacd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `b8ec3cd`. Both small corrections of the previous report are repaired: the supplier contract for RamificationOfCompleteDiscretelyValuedFields now lists §4a.2 and names §R07.4.3 as its consumer, and the description now says that retired citations are replaced by native declarations or by the roadmap that owns the required generality. Accepted; no finding, no small correction and no format note, and nothing is left for a human to decide.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts, RamificationOfCompleteDiscretelyValuedFields entry | RamificationOfCompleteDiscretelyValuedFields §4a.2 | yes, on main (README line 800); the folder is unchanged by this pull request | yes | `ψ_(L/K)` for finite separable `L/K` and `G_K^u ∩ G_L = G_L^(ψ_(L/K)(u))`, perfect residue field: the clause the entry adds |
| Supplier contracts, same entry | RamificationOfCompleteDiscretelyValuedFields §§3a.1, 3a.2, 4a.1, 4a.3 | yes (README lines 142, 287, 629, 906) | yes | clauses unchanged; only the consumer sentence was rewritten |
| §R07.4.3 (named by the new sentence) | RamificationOfCompleteDiscretelyValuedFields §§3a.2, 4a.1–4a.2 | yes | yes | the `*Needs:*` line of §R07.4.3 (line 5384) cites exactly these three, as the new sentence says |

## Previous findings

The previous report had no finding; its two small corrections:

- C01 (previous) — repaired: "the Herbrand function for a finite separable extension `L/K` and the open-subgroup identity `G_K^u ∩ G_L = G_L^(ψ_{L/K}(u))` (§4a.2)"; "§R07.4.3 consumes §§3a.2 and 4a.1–4a.2 for the Kummer tower."
- C02 (previous) — repaired: the description reads "replace retired citations with native declarations or with the roadmap that owns the required generality", with §R07.4.3 and RamificationOfCompleteDiscretelyValuedFields §§3a.2 and 4a.1–4a.2 as its example.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Open-subgroup identity `G_K^u ∩ G_L = G_L^(ψ_(L/K)(u))` as the contract now quotes it (§4a.2) | `L = K`; `u = 0`; `L/K` totally tamely ramified of degree `e`, `u > 0` | `ψ_(K/K) = id`: both sides `G_K^u`. `u = 0`: `I_K ∩ G_L = I_L = G_L^0`, `ψ(0) = 0`. Tame: `ψ(u) = eu`, both sides inside `P_K = P_L` | holds; contract wording matches the supplier's statement | none |
| "§§R07.6.2 and R07.6.5 consume §§3a.1–3a.2, 4a.1 and 4a.3" | the two `*Needs:*` lines | §R07.6.2 (line 8383): §§3a.1–3a.2. §R07.6.5 (line 8519): §§3a.1–3a.2, 4a.1, 4a.3. Union: the four sections named | true | none |
| "§R07.4.3 consumes §§3a.2 and 4a.1–4a.2 for the Kummer tower" | the `*Needs:*` line of §R07.4.3 | line 5384: §§3a.2 and 4a.1–4a.2, for the layers `K(π_n)/K` over a perfect residue field; non-Galois `K(p^{1/p})/ℚ_p` is covered by §4a.2 (finite separable) | true | none |

The rows for untouched statements stand as in the previous review, of `b8ec3cd`.

- Source locators checked against the text: 0 (the changed lines carry no source locator, and no target of the seeded sample lies in the changed entry of the supplier contracts).
- Library declarations opened at the pin: 0 (the changed lines name none).
- Cross-roadmap citations resolved: 5 (RamificationOfCompleteDiscretelyValuedFields §§3a.1, 3a.2, 4a.1, 4a.2, 4a.3, on main; this pull request does not change that folder); §4a.2 read in full at its statement.
- Record: the merge base and the head have the same 7 layers; no heading and no Lean declaration removed, added or restated; `Suggested.lean` is unchanged since `b8ec3cd`.
- Dependency check: `depcheck: 36 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 7 warnings, each `declaration uses sorry`; no error.
- Overlaps: two other open pull requests change this roadmap and each merges cleanly with this one; no cited id dropped, none defined only by an open revision.
- The pull request's text: "20 roadmaps" agrees with the 20 roadmap folders changed; no heading, layer or declaration of this folder is removed, as "adds no roadmap targets" says.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, LocalGaloisDeformationRings; nothing shared by the changed passage (`ψ_(L/K)` and the open-subgroup identity over a perfect residue field are owned by RamificationOfCompleteDiscretelyValuedFields §4a.2 and cited, not restated).

Source independence: changed passages only; 1 passage compared with 0 sources (it cites and paraphrases no source), none shared; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: the roadmap plans finite flat group schemes, Dieudonné, Fontaine–Laffaille and Breuil–Kisin theory (Kisin 2006, Crystalline representations and F-crystals; Breuil 1999; Wintenberger 1983; Serre 1972), the integral p-adic Hodge theory used in modularity lifting; from the README's statement of purpose and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the three files under `goals/` reported as changes outside the roadmap folders are lists and diagnostics generated from the READMEs, regenerated whenever a README changes (the description says so of the GRH and LMFDB lists); they are not hand edits of another folder.

## Source issues

- none

## For the human reviewers

- none
