# Review of ArithmeticLocallySymmetricSpaces (pull request #7144 at 7d53af8)
**Verdict:** accepted

**Summary.** An incremental re-review of the 62 lines changed since `397e5be`. The three corrections of the previous review that the author took up are repaired: ALS.4.14 is now proved by the derivation of ALS.4.5 applied to `H`, the Dependencies of Layer ALS.4 list what ALS.4.5 uses now, and the description matches the head. No finding; two small corrections (both on text the change leaves as it was) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — Seven *Needs:* and Dependencies lines outside the change list a second supplier section with no sign of its own

The change writes `§§` in the Dependencies of Layer ALS.4 ("SmoothRepresentationsOfLocalGroups §§SR.2.2 and SR.4.1; ReductiveGroupsPartII §§RG2.3.3, RG2.4.2 and RG2.4.4"), but seven lines of the same form elsewhere keep the bare opener: "SmoothRepresentationsOfLocalGroups SR.0 (smooth representations) and SR.0d.2" (lines 569 and 2838), "SR.0 and SR.0d.2" (line 796), "ReductiveGroupsPartII RG2.3.3 (parahoric and Iwahori subgroups), RG2.3.5" (line 1250), "RG2.3.3, RG2.3.5" (line 1401), "SR.1.1 (…) and SR.1.2" (line 2401) and "SR.0, SR.0d.2, SR.1.1 and SR.1.2" (line 3094). The tools that build the merge order from these lines are not sure the ids after the first belong to the supplier, and drop them if this roadmap ever has a section of that number, so a supplier edge can be lost silently. These lines are as on `main`; write `§§` before each list (for example "SmoothRepresentationsOfLocalGroups §§SR.0 and SR.0d.2"), here or in a separate change.

## C02 — Untouched text: the *Needs:* line of ALS.F.5 (line 621) omits what the invariant-forms comparison uses

Carried from the previous review. The line cites RepresentationTheory/LieGroups Layer 2 and DifferentialGeometry Layers 0 and 6; the comparison of `H`-invariant `W`-valued forms on `H/K` with `C^•(𝔥, K; W)` also needs the smooth quotient `H/K` (LieGroups §6.2) and the exterior derivative of forms with values in a fixed `W` (DifferentialGeometry 1.1 and 1.3). For a separate change.

## N01 — The Dependencies of Layer ALS.4 cite "KacMoody Layers 0–3" where ALS.4.5's own *Needs:* line names KacMoody §§0.2–0.3, 1.1, 2.1–2.2 and 3.1; naming those sections would keep the layer from waiting on the rest of the four layers.

## Previous findings

- C01 — repaired: ALS.4.14 (line 3726) "The proof is the derivation of ALS.4.5 with `H` in place of `𝐆_E`, which uses only the split group"; its *Needs:* reads "ALS.4.5; ALS.F.5 (absolute cochains); ALS.F.7 (algebraic weights)".
- C02 — repaired: the Dependencies of Layer ALS.4 (lines 3801–3806) no longer name LieHighestWeight or the three Tau Ceti declarations and list "Tau Ceti (`TauCeti.serreLiftEquiv`) (ALS.4.5)"; no section of the layer cites the dropped items.
- C03 — repaired: the description writes §7.6 throughout, "after §7.5 (centralizers of semisimple elements)", and no longer has the paragraph on two open pull requests.
- C04 — not repaired: line 621 still reads "RepresentationTheory/LieGroups, Layer 2; DifferentialGeometry, Layers 0 and 6"; untouched text (C02 of this report).
- N01 — not repaired: "KacMoody Layers 0–3" stands in the Dependencies (N01 of this report).

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| ALS.4.14, new route (derivation of ALS.4.5 on `H`) | `H = SL₂`, `P = B`, `λ = 0`; `H = GL₂`, `λ = (k,0)`; `P = H` | `SL₂`: `H⁰ = E` wt 0, `H¹ = 𝔫^*` wt `−α = s(0+ρ) − ρ`; `GL₂`: `s·λ = (−½, k+½) − (½, −½) = (−1, k+1)`; `P = H`: `ᴶW = {1}`, `H⁰ = V_λ` | agrees with both sides |
| ALS.4.14 covered by ALS.4.5's inputs | steps 1–4 of ALS.4.5 with `H` | every input (ReductiveGroups §§6.2, 7.2, 7.3, 7.6, 10B; KacMoody; §4.4) is stated for a split connected reductive group over a char-0 field; `H = (H₀)_E` with `H₀` split over `ℚ`, so ALS.F.7(i) applies with `F = ℚ` | route sound; reachable through ALS.4.5 on the *Needs:* line |
| ALS.4.14 without the base-change clause | `E = ℚ(t_i)`, `|I| > 2^ℵ₀` | no embedding `E ↪ ℂ` exists; the new route never uses one (§4.4 is over every char-0 field), the old descent did | parenthetical "(absolute cochains)" correct |
| Layer ALS.4 Dependencies against the layer's *Needs:* lines | lines 3100–3800 searched for the dropped and added items | LieHighestWeight, Casimir, highest-weight uniqueness, complete reducibility: 0 citations in the layer; `TauCeti.serreLiftEquiv`: ALS.4.5 step 1 and its *Needs:* | paragraph true |

The rows for untouched statements stand as in the previous review, of `397e5be`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer ALS.4 Dependencies | SmoothRepresentationsOfLocalGroups §§SR.2.2 and SR.4.1 | yes (main, headings `### SR.2.2`, `### SR.4.1`) | yes | Jacquet functors and induction; Satake transform (ALS.4.2) |
| Layer ALS.4 Dependencies | ReductiveGroupsPartII §§RG2.3.3, RG2.4.2 and RG2.4.4 | yes (main, headings of those ids) | yes | parahorics; Iwahori–Bruhat; Cartan and Iwasawa decompositions |
| Layer ALS.4 Dependencies | CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 | yes, at this head | yes | as in the previous review; for ALS.4.5 |
| Layer ALS.4 Dependencies | KacMoody Layers 0–3 | yes (main) | yes | sections used are §§0.2–0.3, 1.1, 2.1–2.2, 3.1 (N01) |
| Layer ALS.4 Dependencies | ReductiveGroups §§6.2, 7.2, 7.3, 7.6 and 10B | yes (§7.6 at this head, the rest on main) | yes | as in the previous review |
| ALS.4.14 | (no other roadmap; ALS.4.5, ALS.F.5, ALS.F.7 of this roadmap) | yes | yes | suppliers reached through ALS.4.5 |

- Source locators checked against the text: 1 (HR15 §4.2.3, HR15 lines 1117–1132, for ALS.4.5 which the changed route of ALS.4.14 cites); the change adds none.
- Library declarations opened at the pin: none new; `TauCeti.serreLiftEquiv` stands as opened in the previous review.
- Cross-roadmap citations resolved: 5 lists (table above), 11 section headings opened.
- Record check: no layer, section or item removed, renumbered or retitled against the merge base; ALS.4.14 keeps its id and statement, only its route sentence and a parenthesis of its *Needs:* line change. Fingerprint record: all 24 units of this folder recorded editorial and read so; ALS.4.5 and ALS.4.14 keep hypotheses and conclusions, so the kind is right. `metadata.toml` has `core = true` (number theory: core).
- Automatic checks: all passed. Dependency check: `depcheck: 55 roadmaps, 194 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`. The check of citation signs reports the seven lines of C01. No file outside the pull request's three folders and its record file changes against `main`.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 49 and 56), nothing else; the file is unchanged since `397e5be`, so no binder comparison or one-tactic probe was due.
- Seeded sample: the seven targets lie in untouched text that the change does not affect; not re-verified. The README flags no locator as unverified.
- Pull request text: title and description read against this head; every sentence about this folder holds (ALS.4.14's route, the Dependencies, §7.6, the consumed sections).
- Overlap check: read PotentialAutomorphyInfrastructure, AutomorphicFormsOnReductiveGroups and AdelicAlgebraicGroups (main), as in the previous review; nothing shared beyond what it recorded (Kostant's theorem: CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 owns the Lie-algebra form, ALS.4.5 and ALS.4.14 the group forms). No open pull request changes this roadmap.

Source independence: changed passages only: 2 passages compared with 1 source, none shared (the route sentence of ALS.4.14 and the Dependencies paragraph of Layer ALS.4, against HR15 §4.2.3, HR15 lines 1117–1132). The change adds no locator. Arrangement not compared: no layer is added, removed or reordered.

Research link: ALS.4.5 is Kostant's computation (Kostant 1961), which Harder–Raghuram use for the boundary cohomology of `GL_N` (HR15 §4.2.3, (4.5)). Through ALS.4.6 it enters the boundary analysis behind Newton–Thorne's (NT16) and Allen et al.'s (ACC+23) results. This rests on the README overview and HR15 §4.2.3.

Scope: mainstream mathematics — the change adds no section, target or source. The headlines are Newton–Thorne's (Forum Math. Sigma 4, 2016) and Allen et al.'s (Ann. of Math. 197, 2023); ALS.4.5 is Kostant's theorem (Ann. of Math. 74, 1961). Venues from the README's references and the published records; not re-fetched.

## Not verifiable

- Kostant 1961 and Kac's *Infinite-dimensional Lie algebras* are not in the sources cache. Not needed: the change adds no locator into them.

## Source issues

- none

## For the human reviewers

- none
