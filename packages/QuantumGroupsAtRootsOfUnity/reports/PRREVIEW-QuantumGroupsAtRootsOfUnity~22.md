# Review of QuantumGroupsAtRootsOfUnity (pull request #6828 at 01045e2)
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `f617d64`. The one finding of the previous review is repaired: the ownership sentence on `O(SL_q(2))` no longer calls the algebra finite-dimensional and no longer gives NonsymmetricTannakaReconstruction §2.6 a comparison it does not state. The three small corrections and one of the two format notes are repaired as well, and the repairs introduce no new problem. No finding remains; one format note on untouched text is carried, not blocking. The venue note for the human reviewers stands.

## N01 — Untouched text: 0.3, the `B₂` Check (line 274), "with `ω₁` long" should read "with `α₁` long"

Carried from the earlier reviews; a fundamental weight is not long or short. For a separate pull request.

## Previous findings

- R01 — repaired: "the coordinate Hopf algebra `O(SL_q(2))` and its reconstruction from `Tilt_q(sl₂)`: NonsymmetricTannakaReconstruction §2.6, consuming §10.2. The equivalence of its finite-dimensional comodules with `Rep_q(SL₂)` is outside this roadmap and is stated by no roadmap".
- C01 — repaired: "This section states the rank-one equivalence; the corresponding equivalence for general root data is not a target of this roadmap."
- C02 — repaired: "At `q = 1` and `k = F̄_p`, compare through §1.8 with SheafTheoreticSmithTheory §3.5"; the supplier contracts gain a SheafTheoreticSmithTheory entry naming §§3.5 and 3.3.
- C03 — repaired (description): "The arbitrary-field equivalence of QuantumGroupsAtRootsOfUnity §10.8 is a target proved by the split highest-weight route; it is not attributed to the algebraically-closed-field theorem in the source."
- N01 — not repaired (untouched text): "with `ω₁` long"; N01 of this report.
- N02 — repaired: the Ostrik reference entry reads "§2.4, Proposition 2.7".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 10.8: comparison at `q = 1` restricted to `k = F̄_p` | `k = F̄_3`; `k = ℚ` | `F̄_3`: supplier §3.5 applies, `Δ(3)→T(3)→Δ(1)` dims 4, 6, 2 both sides; `ℚ`: supplier fixes `k = F̄_p`, no comparison claimed | true as restricted |
| 10.8: general root data not a target | sections of Layers 8 and 10 | no section states `Kᵇ(Tilt_q(G)) ≌ Dᵇ(Rep_q(G))`; sentence now says so | consistent |
| Scope bullet on `O(SL_q(2))` | `q = 1`; search of main and open heads | `O(SL₂)` infinite-dimensional, sentence no longer says otherwise; §2.6 states reconstruction from `Tilt_q(sl₂)`, every field, every `q ∈ kˣ`; §7.3 compares `B(E)` with `O(SL_q(2))`; no roadmap states comodules `≌ Rep_q(SL₂)` | true |
| Contract line for SheafTheoreticSmithTheory | §§3.3, 3.5 on main | §3.5: `K^b(Tilt_k(Ĥ)) → D^b(Rep_k(Ĥ))` an equivalence, `k = F̄_p` by its Conventions; §3.3: rational tilting category, cited at 8.2 (line 1114) | true |

The rows for untouched statements stand as in the previous review, of `f617d64`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.8 | BoundedTensorHomotopyCategories §0.1 | yes (this pull request) | yes | strict bounded carrier and functors |
| 10.8 | BoundedTensorHomotopyCategories §0.2 | yes | yes | shifts, cones, triangulated structure |
| 10.8 | BoundedTensorHomotopyCategories §1.1 | yes | yes | total tensor on `Kᵇ` |
| 10.8 | BoundedTensorHomotopyCategories §1.4 | yes | yes | biexact tensor descends along `Qh`, `Qh` strong monoidal |
| 10.8 | SheafTheoreticSmithTheory §3.5 | yes (main) | yes | for `k = F̄_p`, as 10.8 now says |

- Source locators: none added or changed in the layers; the Ostrik reference entry loses "§2.5", which no section cites. The seeded sample falls in no changed passage.
- Library declarations: none touched by the change; the names on the *Needs:* line of 10.8 stand as opened in the previous review.
- Cross-roadmap citations resolved: 5 (table), plus NonsymmetricTannakaReconstruction §§2.6 and 7.3 on main and SheafTheoreticSmithTheory §3.3 on main; SheafTheoreticSmithTheory does not cite this roadmap and stands before it in the merge order.
- Record: no layer or item of the README at the merge base is removed, renumbered or retitled; against main the folder adds 40 lines and changes 2.
- Elaboration: `Suggested.lean` is unchanged; it elaborates with 19 `sorry` warnings and nothing else; no `set_option`.
- Dependency check output: `depcheck: 53 roadmaps, 184 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- The title and description against the head: they name the head `01045e2`, §§10.8–10.9, the new supplier and the kept numbering; nothing contradicted. The other open pull request that changes this roadmap (a KacMoodyPartII Layer 7 refactor) merges cleanly with this head.

Overlap check: read TemperleyLieb (main), SpidersAndWebs (main), KacMoodyPartII (main), and by object SheafTheoreticSmithTheory and NonsymmetricTannakaReconstruction (main); `Kᵇ(Tilt) ≌ Dᵇ(Rep)` for the algebraic group over `F̄_p` is owned by SheafTheoreticSmithTheory §3.5 and cited by 10.8; `O(SL_q(2))` and its reconstruction by NonsymmetricTannakaReconstruction §2.6; the block quiver by 10.9 here; nothing else shared.

Source independence: changed passages only: 3 passages (the two changed sentences of 10.8, the ownership bullet) compared with 1 source (Ostrik §2.4, as read in the earlier reviews), no shared run of wording; largest share of the README's locators Sawin 2006, as in the earlier reviews; contents not compared again (no layer added, removed or reordered).

Research link: 10.8–10.9 are the facts about quantum `SL₂` at a root of unity that Comes–Ostrik (2014) use to build the abelian envelope of Deligne's `Rep(S_d)`, resting on Ostrik (2008) and Andersen–Polo–Wen (1991); the roadmap's headline targets are Andersen (1992), Andersen–Paradowski (1995) and Sawin (2006). Rests on the README's references and the two texts read.

Scope: mainstream mathematics — Andersen–Polo–Wen, Invent. Math. 104 (1991); Andersen, Comm. Math. Phys. 149 (1992); Sawin (2006); for the change, Ostrik and Comes–Ostrik, read on arXiv. Venues are as the README's reference list gives them; the journals of the two arXiv texts were not verified.

## Not verifiable

- Beilinson–Bezrukavnikov–Mirković 1.5: not opened; known only through Ostrik's citation. No remark depends on it.
- Ostrik and Comes–Ostrik were not opened again in this round: no locator in a layer changed.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the one file under `goals/fingerprint-changes/`; the repository's contribution guide requires that file whenever a revision changes what a section of a roadmap on main requires, and it records only Layer 10 gaining §§10.8–10.9.

## Source issues

- none

## For the human reviewers

- 10.8–10.9 cite Ostrik (arXiv:math/0509530) and Comes–Ostrik (arXiv:1304.3491v1) by arXiv id only (`TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`, lines 1629 and 1639, and the References); their published venues were not verified in this review.
