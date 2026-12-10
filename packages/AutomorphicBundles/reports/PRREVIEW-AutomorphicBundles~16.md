# Review of AutomorphicBundles (pull request #5133 at 0bd3bce)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `9b1c071` (0 lines), so this round read the pull request's title and description against the head, and re-checked the one supplier section this roadmap cites that changed since (SchemeAndStackFoundations §2.23a). No finding. The title is accurate; the description is the text the previous review read and still carries its two inaccuracies (C01, C02). Three small corrections and one format note, none blocking; two points are left for the human reviewers.

## C01 — The description says no existing line is changed in its middle and lists one newly cited section; the head changes one line in its middle and cites three more sections for the first time

"No existing line is changed in its middle" is contradicted by the Dependencies line of Layer 12 (line 5636), which reads "AdelicAlgebraicGroups §§3.1, 3.4, 4.5" where `main` has "AdelicAlgebraicGroups §4.5". It is the only such line in the four READMEs: every other changed line of the pull request grows at its end. Under "A roadmap cited at a section it did not cite before" the description names only A6.39 → AlgebraicVectorBundles §3.2, but 12.25 cites AdelicAlgebraicGroups §3.1 and §3.4 (finiteness of the cusp set) and IntegralIwasawaTheory §9.3 (the comparison of constant-term modules, also named in the scope list); the README on `main` cites none of these sections, and names IntegralIwasawaTheory only as a consumer.

The text that would be right: "No existing line is changed in its middle except the Dependencies line of AutomorphicBundles Layer 12, which gains two section numbers", and one more note: "AutomorphicBundles 12.25 cites AdelicAlgebraicGroups §§3.1 and 3.4 and IntegralIwasawaTheory §9.3, sections it did not cite before; both roadmaps are on `main` and earlier in the merge order."

## C02 — The description says the new text sits "away from existing text", but this head conflicts with the open pull request #3027 in this README and no order is stated

A trial merge of this head with #3027 at `447e487` reports one content conflict, in `TauCetiRoadmap/AutomorphicBundles/README.md` and in no other file: this head appends a sentence to the last line of the AdelicAlgebraicGroups entry of the supplier contracts, and #3027 adds entries directly after that line. Both sides are kept unchanged in the resolution. One sentence saying which of the two is rebased on the other would settle it, for example: "This head and #3027 conflict in one hunk of the AutomorphicBundles supplier contracts (both add text after the AdelicAlgebraicGroups entry); whichever merges second is rebased and keeps both additions."

## C03 — Untouched text: the Downstream consumers paragraph names IntegralIwasawaTheory among the roadmaps that use Layers 11–12, but it uses none of them

IntegralIwasawaTheory on `main` does not mention AutomorphicBundles, and 12.25 says its §9.3 works on its own Hilbert cusp geometry. Taking it out of that list, or describing it there as a neighbour with its own Hilbert forms, would make the paragraph agree with 12.25. Carried from the previous review; it can go in a separate pull request.

## N01 — Untouched text: the PadicPeriodRings range at lines 2606 and 5926 is wider than PadicHodgeTheory §0.1 names

"§§1.1–1.9, 2.1–2.8, 3.1–3.3" could read "§§1.1–1.9, 2.1, 2.5, 2.8, 3.1–3.3". Either form is acceptable.

## Previous findings

The previous report (of `9b1c071`) had no finding (no R-numbered point). Its small corrections and format note at this head:

- C01 (description: middle-of-line change, three newly cited sections) — not repaired: the description is unchanged; "No existing line is changed in its middle" still stands. Written again as C01.
- C02 (description: no order against #3027) — not repaired: the conflict was reproduced against `447e487`. Written again as C02.
- C03 (Downstream consumers names IntegralIwasawaTheory) — not repaired, untouched text: carried as C03.
- N01 (PadicPeriodRings range) — not repaired, untouched text: carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 12.24 eigen-submodule `κ_d(B)[ψ]` as a kernel, citing SchemeAndStackFoundations §2.23a (changed since `9b1c071`) | `Δ=C₂` swapping `R²`, `S={s}`; `ψ=sign`, `ψ=1`; `R=ℤ`, `𝔽₂` | kernel of `x↦sx−ψ(s)x`: `{(a,−a)}` for sign, `{(a,a)}` for 1; over `𝔽₂` both the diagonal, as `sign=1` | holds |
| 12.24's use of §2.23a at this head | left exactness; filtered colimits for finitely generated `Δ` | §2.23a still states both (limits preserved; `R(ψ)` finitely presented over `R[G]`); only the weight-space equality became "by definition" | holds |
| `Representation.charEigenspace` at the pin | definition read | `⨅ g, End.eigenspace (ρ g) (χ g)`, as 12.24 and the contracts table write it | agrees |

The rows for every other statement stand as in the previous review, of `9b1c071`: the folder has not changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.24 | SchemeAndStackFoundations §2.23a | yes (added by this pull request; its text changed since `9b1c071`) | yes: eigenparts as `⨅ g, eigenspace`, kernel over a generating set, left exactness, filtered colimits and flat base change for finitely generated `G` | the dropped name `charEigenspace_eq_weightSpace` is cited by no README |

- The description against the head: twelve new headings counted in the four READMEs (2, 4, 4, 2), each as the table names it; 11.22 and 12.24–12.26 stand last in Layers 11 and 12, before Examples; the folder's change is 442 insertions and 3 changed lines, no heading or Lean declaration removed; lines changed in the middle across the four READMEs: one (C01).
- Citations between the four roadmaps in added text: AutomorphicBundles → SchemeAndStackFoundations §2.23a is the only one into a new section; the cited roadmaps of this folder's new text (AdelicAlgebraicGroups, IntegralIwasawaTheory, SchemeAndStackFoundations, ShimuraCompactifications) are all on `main`.
- Changes outside the folder since `9b1c071`: three READMEs and one module docstring in the pull request's other three folders; of the sections this roadmap cites only §2.23a changed, re-read above.
- Library declarations opened at the pin: 1 (`Representation.charEigenspace`, `TauCeti/RepresentationTheory/LinearCharacter/Eigenspace.lean`).
- Source locators checked against a text: 0. The seeded sample falls in no changed passage; 12.24 cites no source.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 178 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at line 79.
- Trial merge with #3027 at `447e487`: one conflict, in this README only (C02). #4628 and #4629 are reported as merging cleanly and were not re-run.

Overlap check: read ShimuraCompactifications, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups; shared: Hilbert `q`-expansions and constant terms, owned by ShimuraCompactifications Layer 8 in the tame setting and by this roadmap (12.17–12.19, 12.25) at prime-to-`p` level with weights `(k, m)`, as the scope states; nothing else shared. IntegralIwasawaTheory §9.3 owns `C_{p,k}(ψ, B)`, cited by 12.25.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap builds automorphic vector bundles and integral classical forms on Shimura varieties (Milne90, LanPEL, Diamond21–22); the new constant-term and level-eigenpart sections are inputs for group-ring-valued Hilbert forms (Silliman 2020, as cited by SchemeAndStackFoundations §2.23b and IntegralIwasawaTheory §9.3). Rests on the README's summary and references and on those two sections.

## Not verifiable

- The fifteen seeded targets: none lies in a changed or affected passage; no source was fetched for untouched text.
- The description's tool counts (84 dependencies dropped for cycles, 29 components, 470 unresolved references): not reproduced.

## Source issues

- none

## For the human reviewers

- The description says the twelve sections were chosen by surveying an external Lean development on Hilbert modular forms (a public GitHub pull request). This folder adds README prose only and no Lean declaration, so nothing could be compared with it.
- IntegralIwasawaTheory (31st in the merge order) owns a Hilbert cusp geometry and constant-term lifting (§9.3) ahead of this roadmap (194th); the head keeps both modules and states their relation in 12.25. Whether one geometry should serve both is a question of ordering the two roadmaps.
