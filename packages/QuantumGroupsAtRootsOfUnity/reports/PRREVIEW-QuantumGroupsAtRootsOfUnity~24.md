# Review of QuantumGroupsAtRootsOfUnity (pull request #7295 at efc6ea0)
**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `2955fbd`, together with the pull request's title and description. Accepted, with no findings: the two *Needs:* lines that omitted a section now cite it (6.1: 5.5 and KacMoodyPartII §7.1; 6.2: KacMoodyPartII §7.2), both supplier sections state what is used, and the lists that summarise them agree. There are two small corrections and two format notes, none blocking: the description predates the two new citations, and the QuantumEnvelopingAlgebras lists outside Layer 6 keep their bare form. Nothing is left for a human to decide.

## C01 — The description lists the KacMoodyPartII sections cited and the new contract items without §§7.1 and 7.2

A reader of the description would not know that 6.1 and 6.2 now rest on the supplier's bases at `v = ∞`. Two sentences were written for an earlier head. The first says the handed-over statements are marked as owned by the supplier "with `*Needs:*` lines citing KacMoodyPartII §§7.3, 7.4, 7.5 and 7.8"; at this head the *Needs:* line of 6.1 (line 881) also cites §7.1 and that of 6.2 (line 901) also cites §7.2. The second says the supplier contract has "new items for 7.1, 7.3, 7.4, 7.5 and 7.8"; the contract at this head (line 1894) has an item for 7.2 as well. Text that would be right: "with `*Needs:*` lines citing KacMoodyPartII §§7.1–7.5 and 7.8" and "(new items for 7.1–7.5 and 7.8)".

## C02 — Untouched text: README, the QuantumEnvelopingAlgebras lists on the *Needs:* lines of 2.1, 5.1, 5.2 and 5.3 and in the Dependencies of Layers 2 and 5 keep the bare form

The change rewrote Layer 6's Dependencies to "QuantumEnvelopingAlgebras §§4.2, 5.3" (line 956), which is the form the citation reader keeps whole. The other lists the previous review named are as they were: "QuantumEnvelopingAlgebras 1.2, 1.4, 3.1, 5.3" (2.1, line 559, and Layer 2's Dependencies, line 596), "3.1, 4.1, 5.3" (5.1, line 774), "1.0, 1.3, 1.4" (5.2, line 793), "2.2, 3.2" (5.3, line 814) and the list in Layer 5's Dependencies (lines 847–848). This roadmap has sections 1.3, 1.4, 3.1, 3.2, 4.1 and 5.3 of its own, so an id after the first of each list can be read as this roadmap's. The roadmap-level edge survives in each case. The wording is main's, so this is for a separate change: "QuantumEnvelopingAlgebras §§1.2, 1.4, 3.1 and 5.3", and so on.

## N01 — The item of 2.1 on the `U`-linearity of `τ ∘ D ∘ Θ` (line 547) has a route but no locator

As in the previous review: either a locator for the braiding, or the words "derived from the previous item", would do.

## N02 — Scope and ownership names KacMoodyPartII §§7.3–7.5 and 7.7–7.8 as what 2.1, 5.1, 6.1 and 6.2 consume (line 1736), and the *Needs:* lines of 6.1 and 6.2 now also cite §§7.1 and 7.2

Adding "bases at `v = ∞` and their tensor products (§§7.1–7.2)" to that bullet would make it agree with the contract below it.

## Previous findings

The previous report, of `2955fbd`, had no findings (no R items). Its small corrections and format note:

- C01 (6.1's *Needs:* omits 5.5 and §7.1) — repaired: "*Needs:* 5.5; KacMoodyPartII §§7.1, 7.4, 7.8." (line 881); §7.1 is also in the paragraph after the milestones (line 116) and in Layer 6's Dependencies (line 955).
- C02 (6.2 cites nothing for condition (d)) — repaired: "*Needs:* 6.1, 5.1, 2.1; KacMoodyPartII §§7.2, 7.5, 7.8." (line 901); §7.2 added to Layer 6's Dependencies and to the supplier contract (line 1894).
- C03 (the description's premise that KacMoodyPartII cites nothing here) — repaired: the description now reads "No *Needs:* line or supplier contract of KacMoodyPartII cites QuantumGroupsAtRootsOfUnity (it names this roadmap as a consumer, …)".
- C04 (bare QuantumEnvelopingAlgebras lists) — partly repaired: Layer 6's Dependencies reads "QuantumEnvelopingAlgebras §§4.2, 5.3"; the other six lists are unchanged. Written again as C02.
- N01 (2.1, no locator for the `U`-linearity item) — not repaired: line 547 is unchanged. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 6.1 item (now needs 5.5 and KacMoodyPartII §7.1): `𝐁(λ)v_λ = {G⁻_λ(b)}` | `sl₂`, `V(2ω)` | `c(α) + ⟨2ω, κα⟩ = 0 + 2`; `G⁻_λ(f̃u₀) = v⁻²·v²Fu₀ = Fu₀`; `𝐁(2ω)v = {v, Fv, F^(2)v}`, three nonzero `G(b')⁻v` | true |
| 6.2 item 3 (now needs §7.2): condition (d) for `B ◇ B'` | `V(ω) ⊗ V(ω)`, weight 0 | `Ψ(η⊗Fη) = η⊗Fη − (v − v⁻¹)Fη⊗η`; `c̄ − (v − v⁻¹) = c` gives `c = v⁻¹`; `Ψ(Fη⊗η) = Fη⊗η` since `F·Fη = 0`; classes mod `v⁻¹` are `B ⊗ B'` | true |
| Contract item 7.2 against the supplier | `V(ω) ⊗ V(ω)` | `Δ(F) = F⊗K⁻¹ + 1⊗F`: `F(η⊗η) = η⊗Fη + v⁻¹Fη⊗η`, so `F̃(η⊗η) ≡ η⊗Fη`, in `B ⊗ B'`; the supplier's Check gives the same | true |
| Paragraph after the milestones: Layers 5–6 need KacMoodyPartII §§0.1, 1.3, 5.2, 5.4, 6.3–6.4, 7.1–7.5, 7.8 | union of the *Needs:* lines of 5.1–5.5 and 6.1–6.4 | 5.x: 0.1, 5.2, 5.4, 6.3, 6.4, 7.3, 7.4, 7.5, 7.8; 6.x: 1.3, 7.1, 7.2, 7.4, 7.5, 7.8; union equals the list | true |
| Layer 6 Dependencies | union of the *Needs:* lines of 6.1–6.4 | KacMoodyPartII 1.3, 7.1, 7.2, 7.4, 7.5, 7.8; QuantumEnvelopingAlgebras 5.3 (6.3), 4.2 (6.4); equals the line | true |

The rows for the untouched statements stand as in the previous review, of `2955fbd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 | KacMoodyPartII §7.1 | yes (main) | yes | third item: the `G⁻_λ(b)` are the nonzero `G(b')⁻u_λ`; bases at `∞`, every symmetrizable datum |
| 6.1 | KacMoodyPartII §7.4 | yes | yes | definition and morphisms; unchanged since the previous review |
| 6.1 | KacMoodyPartII §7.8 | yes | yes | `V(λ)` based over `ℤ`; unchanged |
| 6.2 | KacMoodyPartII §7.2 | yes (main) | yes | `(L ⊗ L', B ⊗ B')` is a basis at `∞`, for integrable modules, which covers finite-dimensional type-1 modules |
| 6.2 | KacMoodyPartII §7.5 | yes | yes | `Ψ`; unchanged |
| 6.2 | KacMoodyPartII §7.8 | yes | yes | `T^λ`; unchanged |
| Layer 6 Dependencies | QuantumEnvelopingAlgebras §§4.2, 5.3 | yes (main) | yes | form only changed; used by 6.4 and 6.3 |

- Source locators: none in the changed passages (two *Needs:* lines, two dependency lists, one contract item). The seeded sample's "6.1 Based modules" falls in a changed section; its Bao–Wang 2016 locator was read in the previous review and its text is unchanged.
- Cross-roadmap citations resolved: 7 (table), against KacMoodyPartII and QuantumEnvelopingAlgebras on main (`a47988c`). 5.5 defines `𝐁(λ)` (line 835) and needs 5.4, KacMoodyPartII §§6.3, 6.4 and QuantumEnvelopingAlgebras 4.1 only: no cycle through 6.1.
- Elaboration: `Suggested.lean` is unchanged by the pull request; it elaborates with 19 `sorry` warnings and no other message, and has no `set_option`.
- Dependency check: `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 1710116a25b0 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed; nothing outside the folder is changed apart from the pull request's own fingerprint-change record; `metadata.toml` has `core = true`.
- Fingerprint changes: 69 units, all recorded and read as editorial. 51 have no change in their own text (they change through the Conventions, where one pointer to KacMoodyPartII §7.5 is added, or through a layer's introduction or Dependencies). Of the 18 whose own text changes, 2.1, 5.1, 6.1 and 6.2 were read at the merge base and at this head: each keeps its own targets (the `U`-linearity and integrality in 2.1, `ψ` on `U_A` and `U_A^±` in 5.1, the two-factor based tensor product in 6.2) or hands a statement to KacMoodyPartII Layer 7 with its statement kept; none gains a hypothesis or a conclusion of its own. The rest change citation form or dependency lists only. Only Layer 0 has recorded work, and its own text is unchanged.
- Record: no layer, section or item of the README at the merge base is removed, renumbered or retitled (0 headings removed, 0 added).
- Title and description read against the head: the title holds; C01 is the only sentence the head makes inexact; "69 changed sections" agrees with the record; `Suggested.lean` is unchanged, as stated.

Overlap check: read KacMoodyPartII (main), TemperleyLieb and SpidersAndWebs (main) as in the previous review; the change adds no object. Bases at `v = ∞` and their tensor products: owner KacMoodyPartII §§7.1–7.2, cited here. The other open pull request that changes this README is reported to merge cleanly with this head; its head was not at hand to confirm.

Source independence: changed passages only. 1 passage of prose (the contract item for 7.2) compared with KacMoodyPartII §7.2, which it summarises in its own words; no source text is involved in the 11 changed lines. Contents not compared, as no layer is added, removed or reordered.

Research link: Layers 5–6 are Lusztig's based-module route (Lusztig 1993, Chapter 27; extended by Bao–Wang 2016) to the Weyl filtrations of tensor products of Paradowski (1994) and Kaneda (1998), which feed the tilting theory behind the headline targets of Andersen (1992) and Sawin (2006). Rests on the README's Layer 5 introduction and 6.4, and on Bao–Wang 2016 as read.

Scope: mainstream mathematics — the change adds no target or source; it cites KacMoodyPartII Layer 7 for statements already in 2.1, 5.1, 6.1 and 6.2, which rest on Lusztig, Introduction to Quantum Groups (Birkhäuser, 1993) and Bao–Wang, Amer. J. Math. 138 (2016), read on arXiv; venues as the README's references give them.

## Not verifiable

- Lusztig 1993 (a Birkhäuser book with no open copy): 27.1.2 and 27.3.2, cited in 6.1 and 6.2, were checked in the previous review only through Bao–Wang 2016's citations of them. No remark depends on them.
- The seeded sample items in text the change neither touches nor affects (1.4, 1.8, 3.3, 4.2, 4.3, 5.2, 5.3, 7.2, 8.2, 9.4, 9.5, 10.2, 10.3, 10.6) were not checked against their sources in this incremental re-review.

## Source issues

- none

## For the human reviewers

- none
