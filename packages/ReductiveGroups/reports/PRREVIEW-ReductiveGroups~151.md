# Review of ReductiveGroups (pull request #4396 at ff1fe6b)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `e24b4c3`, so this round reads the pull request's title and description against this head and against the folder's change from `main`. No finding. There are five small corrections and one format note, none blocking: two are about the description's entry for this folder (it presents §§7.3–7.4 as new although `main` already has those headings, and it is silent on #4628 and #4629, which carry an earlier text of this folder), and three small corrections and the format note are carried from the previous review, in text this pull request did not write. Nothing is left for a human to decide.

## C01 — The description presents §§7.3–7.4 as sections this pull request creates; `main` already has them

The entry for this folder reads "Layers 3, 4, 6, 6A, 7 (after the existing §§7.1–7.2), 7a, 9D → §§3.1–3.5, 4.1–4.3, 6.1–6.3, 6A.1–6A.4, 7.3–7.4, 7a.1–7a.3, 9D.1–9D.9", and the opening paragraph counts "102 in all" over "eighteen layers" that "were single units … with no sections". At the merge base (`2c00ae5`) the README on `main` already has the four headings `### 7.1` to `### 7.4` of Layer 7, with the same titles as at this head. The change against `main` adds 27 headings in this folder (§§3.1–3.5, 4.1–4.3, 6.1–6.3, 6A.1–6A.4, 7a.1–7a.3, 9D.1–9D.9), none in Layer 7, and 100 over the five folders; the 102 counts §§7.3 and 7.4 as well. A reader who compares the entry with the diff looks for two new sections that are not there, and is not told what does change in Layer 7.

What this head does in Layer 7: the single list item under each of §7.3 and §7.4 becomes the section's prose with its *Needs:* paragraph at the margin, §7.3's *Needs:* gains Layer 3's quotient sheaves (the description's context paragraph says so), and the layer's opening and Dependencies name §§7.3–7.4 where they said "the parabolic and Bruhat items". The entry would be right as: "Layers 3, 4, 6, 6A, 7a, 9D → §§3.1–3.5, 4.1–4.3, 6.1–6.3, 6A.1–6A.4, 7a.1–7a.3, 9D.1–9D.9; in Layer 7, which main already divides into §§7.1–7.4, the items under §§7.3–7.4 become the sections' text", with the totals written as seventeen layers and 100 sections (or with a clause saying that the 102 include §§7.3–7.4, which main has).

## C02 — The entry for this folder does not say that #4628 and #4629 carry an earlier text of it

The entries for the other four folders each say how #4628 and #4629 differ from this head and which text the second to merge keeps; the entry for `ReductiveGroups` names #3027 only. The same situation holds here. Compared at their heads (`f5fdcf5` and `1a9bcd5`): #4628 makes no change of its own in this folder, and #4629 divides Layer 5 into §§5.1–5.3 and rewrites twelve citations of Layer 5 to those sections. Both have every section of this head under the same id, and both differ from this head in eight passages: the ModularCurves ids in §4.2 and §9D.8 (they have §0B and §0E), the closing sentence of §9D.2, and §§9D.4–9D.5, where they still state the centre of multiplicative type, the semisimple derived group and the simply connected and adjoint forms in §9D.4, ahead of the maximal tori of §9D.5 that the proofs use. Head against head each merges with this one without conflict in this folder; once this pull request is squashed onto `main`, a trial merge of either conflicts in this README.

A sentence in the form of the other entries would do: "#4628 and #4629 are built on an earlier state of this branch; #4628 makes no change of its own in this folder, and #4629 divides Layer 5 into §§5.1–5.3. Both have the same sections under every id and differ from this head in eight passages of §§4.2, 9D.2, 9D.4, 9D.5 and 9D.8; whichever of them and this pull request merges second keeps the ids and this head's text of those passages."

## C03 — Untouched text: §9D.5 calls the determinant of the Lie algebra of the universal Borel relatively ample, and it is its dual that is ample

§9D.5 (line 5684) says "the Borel scheme carries the relatively ample determinant line bundle of the Lie algebra of its universal Borel subgroup". The sentence stands word for word on `main`. Conrad, *Reductive Group Schemes*, Theorem 5.2.11 (3), p. 158, gives the ample bundle as the dual. For `SL₂` the Borel scheme is `ℙ¹`, the quotient of `sl₂ ⊗ O` by `Lie(B)` is the tangent bundle `O(2)`, so `det Lie(B) = O(−2)`, which is not ample, while its dual `O(2)` is. In a separate pull request, write "the dual of the determinant line bundle of the Lie algebra".

## C04 — Untouched text: three citations of ModularCurves still use ids its headings no longer carry

§4.2 and §9D.8 cite ModularCurves §0.2 and §0.5. The retired ids remain in the opening overview (§0E at line 106, §0B at line 120) and in Layer 0's *Base change and descent* (§0E at line 1358, whose own *Needs:* line says §0.5). A separate pull request can write §0.5 for §0E and §0.2 for §0B.

## C05 — Untouched text: Downstream consumers cites QuadraticFormsOverABase, which exists neither on main nor in an open pull request

The paragraph at line 6987 names "QuadraticFormsOverABase §§1.1–1.3, 2.1–2.2 and 3.1–3.3". No roadmap of that name is on `main` or in an open pull request. In a separate pull request the clause can be dropped.

## N01 — The simply connected central cover over a base has no locator in §9D.5

The source paragraph that closes §9D.5 cites Theorems 3.3.4, 5.3.1, 3.2.6, 5.2.11 and 6.1.16–6.1.17; the simply connected central cover of a semisimple group over a base is Conrad's Exercise 6.5.2, p. 235. Adding that locator would be welcome.

## Previous findings

- The previous review, of `e24b4c3`, had no finding (no R item). Its small corrections C01–C03 and its format note N01 concern text this pull request did not write; the folder is unchanged, so they stand and are written again as C03–C05 and N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.3 parabolic ⇔ `G/P` complete (the section C01 concerns) | `SL₂` with `P = B`, `P = T`, `P = G` | `G/B = ℙ¹`, complete, `B ⊇ B`; `G/T` affine of dimension 2, not complete, `T` contains no Borel; `G/G` a point | holds in both directions; text identical to the merge base's item apart from its list indentation | none in the README; C01 for the description |
| §7.3 Levi complement, headline form | `B = T ⋉ U` in `GL₂`; `P = G` | `O(B)^U = k[a^{±1}, d^{±1}]`, `J = (b)` cuts out `T`, composite bijective; `P = G`: `U = 1`, `J = 0` | holds | none |
| §9D.4 against §9D.5 at this head and at #4628, #4629 (C02) | `SL₂/ℤ`; `GL₂` | centre `μ₂ = ker(t ↦ t²)`, found by passing to a split maximal torus; `D(GL₂) = SL₂` via the open cell `U⁻ × T × U⁺`: both need §9D.5's tori | this head places them after the tori; the two other heads keep them in §9D.4 | C02 |

The rows for the statements of the folder stand as in the previous review, of `e24b4c3`: the folder has not changed since.

- The change since `e24b4c3`: 0 lines in this folder (`git diff e24b4c3 ff1fe6b` touches only the READMEs of EllipticCurves, QuadraticFormInvariants and ZerosOfLFunctions). No section of this folder changed, so there is no new supplier citation to tabulate; the table of the previous review stands.
- The description against the head, for this folder: the note on former numbering maps the bullets of Layers 3, 4, 6, 6A, 7, 7a and 9D to the sections (lines 1318–1328); §9D.4 and §9D.5 are divided as the entry says and §9D.5's *Needs:* names §9D.3; §4.2 and §9D.8 cite ModularCurves §0.2 and §0.5; the five needs the context paragraph lists are in the text (§3.1 on Layer 0, §3.3 on §3.1, §6A.4 on Layers 0–2, §7.3 on Layer 3, §9D.3 on Layer 6). No layer, heading or Lean declaration is removed; the base's 25 layers stand.
- Heading counts of the change against `2c00ae5`: ReductiveGroups 27 added, EllipticCurves 21, QuadraticFormInvariants 28 (5 of them the retitled 9A–9E), VonNeumannAlgebras 20, ZerosOfLFunctions 4; 100 in all. `git show 2c00ae5:TauCetiRoadmap/ReductiveGroups/README.md` has `### 7.1`–`### 7.4`.
- Trial merges at the live heads: #3027 (`2799ec7`) conflicts with this head in one hunk of this README, Layer 7a's Dependencies, as the description says; #2450 (`b991858`) in two hunks (§7.3 and Layer 7's Dependencies), with no shared id, under the merge-order block's rule for the second to merge; #4628 and #4629 merge cleanly head against head in this folder and conflict in it after a simulated squash of this pull request onto `main`; #4186 and #5417 merge cleanly in this folder.
- Overlap check: read GroupSchemesOverABase, ChevalleyGroups and RootSystems (main); the open lists name only GroupSchemesOverABase at stacked heads. Shared object: groups of multiplicative type over a base, here in §§9D.1–9D.2 and in GroupSchemesOverABase's opening layers, a boundary that predates this change; the relative reductive theory is owned here. Ids added twice: #3027 (§§7a.1–7a.3, §9D.1, other subjects, stated in the description); #4628 and #4629 (the same sections in an earlier text, C02).
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the five roadmap folders the pull request names as its own, the diff against `main` is empty.
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/ReductiveGroups/Suggested.lean` gives 13 `sorry` warnings and nothing else; the file is unchanged since `2c00ae5`, and the elaborated signatures show no lost binder.
- Downstream use: not run, since this is an incremental re-review.

Source independence: changed passages only; the folder has no changed passage in this round, so 0 passages compared; as in the previous review, largest share milne, with more than 110 citations of the form "Milne, …". Contents not compared, since the change adds, removes or reorders no layer.

Research link: Layer 9D is the relative theory of reductive group schemes of Conrad's *Reductive Group Schemes* (after SGA 3), which GroupSchemesOverABase builds on; Layers 7a–7f carry Lang's theorem and the Harish-Chandra functors of Dudas–Michel's lectures. This rests on the README's references and GroupSchemesOverABase's text.

## Not verifiable

- The description's counts across roadmaps ("`ReductiveGroups` Layer 7 is needed by 337 sections of other roadmaps", "70 to 337 per layer") and the goal totals with #4355 (3,595 and 1,080 items): the graph of stated needs over all roadmaps and the goal lists were not recomputed in this review.
- Kohls's proof of Nagata's theorem, cited by §6.3, is settled as uncertified and was not read.

## Source issues

- **Error** in milne at Remark 12.56, p. 249: the source says that in characteristic `p` a group is linearly reductive iff its identity component is a torus and `p` does not divide the index; it should be "of multiplicative type", since the connected `μ_p` is linearly reductive and not a torus; affects nothing.

## For the human reviewers

- none
