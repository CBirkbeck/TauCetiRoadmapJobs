# Review of GaloisCharacterizationOfPadicallyClosedFields (pull request #7245 at 1b27fb0)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new problem. Section 2.5 now assumes `p` odd, which makes its Check and its last sentence true, and the generalised degree formula of 4.1 carries `(vK : pvK) = p`, under which it holds and still covers its one use in Step 3.3 of 6.2. This was an incremental re-review of the 53 lines changed since `bc39a71`. There are two small corrections and no format note, none blocking; nothing is left for a human to decide.

## C01 — The completion comparison of Layer 5 is still what PadicallyClosedFields Layer 7 uses in its route

Carried from the previous review, unchanged at this head. PadicallyClosedFields Layer 7 obtains `G_{K₀} ≅ G_F` as the decompletion of LocalFieldsRamificationPartII §4.1 for a henselian field of height one, which is the statement this roadmap owns in Layer 5 (`G_K ≅ G_K̂`, Gitin–Koenigsmann–Stock Prop. 2.34). So a route of the supplier rests on a statement of its consumer. The statement is correct and owned where it stands; it would sit better as a new unit at the end of LocalFieldsRamificationPartII Layer 4, cited from both roadmaps.

## C02 — The description's paragraph on PadicallyClosedFields leaves out two parts of that edit

The description says "The Downstream consumer entry and the Scope boundary line are corrected." At this head the edit also rewrites the sentence of the opening overview of PadicallyClosedFields that names this roadmap ("feeds GaloisCharacterizationOfPadicallyClosedFields, which proves the converse of Layer 7 for `ℚ_p` …"), and the pull request adds `goals/fingerprint-changes/PadicallyClosedFields-62bbefda.toml`, which classifies that edit as editorial. The sentence would read: "The overview sentence, the Downstream consumer entry and the Scope boundary line are corrected, and the change is classified as editorial in `goals/fingerprint-changes/`."

## Previous findings

- R01 — repaired: 2.5 opens "As in 2.3–2.4, `p` is odd (Koenigsmann 1995 Setting)", which covers the Check on `ℚ_q(ζ_p)` and the sentence that combines 2.5 with 2.4.
- R02 — repaired: 4.1 now reads "least positive value `1`, `(vK : pvK) = p`, `v(p) = e(p − 1)` and residue field `𝔽_{p^f}`", with the counterexample `ℚ_p(ζ_p)((t))` and the use in Step 3.3 named.
- C01 — repaired: `metadata.toml` has `core = true` after the topic.
- C02 — repaired: the description's supplier row reads "§1.3, §2.2, §3.3, §4.1, §5.1" and the ownership list has the comparison `G_K ≅ G_K̂`.
- C03 — repaired: the References have Koenigsmann 2003 (pp. 107–132, as the source's bibliography gives it), marked not consulted, and the entry for Koenigsmann 1995 lists Examples 1–3.
- C04 — not repaired: Layer 5 and PadicallyClosedFields Layer 7 are as before; written again as C01 above.
- N01 — repaired: 0.2 says "built here, under a proposed name such as isCyclic_charP_tfae", in prose.
- N02 — repaired: "PadicallyClosedFields §§1.1 and 3.3 and PadicallyClosedFields Layer 7".
- N03 — repaired: the Conventions define `(K^× : K^{×p})` as the index and say Koenigsmann writes `[K : K^p]`; 2.3 and 2.5 use the index throughout.
- Question on 1.1 — answered in the text: `v|F'` "extends uniquely to `F̃' ∩ F(p)`", with `Ω`-henselian explained. The question on the page range of Koenigsmann 1995b is dropped: I could not see the journal page, and nothing rests on the last page number.

## Verified sound

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 6 Dependencies | PadicallyClosedFields §1.1 | yes | yes | "1.1 Characterization", on main and at this head |
| Layer 6 Dependencies | PadicallyClosedFields §3.3 | yes | yes | "3.3 Elementary equivalence and completions" |
| Layer 6 Dependencies | PadicallyClosedFields Layer 7 | yes | yes | "Layer 7: absolute Galois groups" |
| Layer 6 Dependencies | AxKochenErshov §6.1 | yes | yes | "6.1 The theory of `ℚ_p`"; line otherwise unchanged |
| Layer 6 Dependencies | SaturationAndQuantifierElimination §3.3 | yes | yes | "3.3 `ℤ`-groups"; line otherwise unchanged |

Adversarial table (GKS = arXiv:2602.08095v2):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 2.5 pairs and Check, `p` odd | `p = 2`, `K = ℚ_3`, `a = 3`; `p = 3`, `K = ℚ_7` | `N(√3) = −3 ∉ K² ∪ 3K²`, now excluded by "`p` odd"; `−1 = (−1)³`, index `9`, all classes rigid | sound | none |
| 4.1 formula after Rem. 3.16 with `(vK : pvK) = p` | `ℚ_p(ζ_p)((t))`; `ℚ_p(ζ_p)`; value group `ℚ × ℤ` lexicographic over a core field of degree `n` | excluded, index `p²`, actual `p + 2` against `p + 1`; `(p − 1) + 2` both sides; `Γ/Δ` `p`-divisible, `K^×/K^{×p} ≅ (Kw)^×/(Kw)^{×p}`, `n + 2 = e(p − 1)f + 2` | sound; GKS lines 1642–1650 list no index hypothesis | none |
| 4.1 as used in Step 3.3 of 6.2 | `L` finite over `K` with `v_KK` a `ℤ`-group | value group of `L` again a `ℤ`-group, index `p`; `e = (p − 1)·v_K(p)`, `f = 1` gives `(p − 1)²·v_K(p) + 2` as 6.2 states | sound | none |
| 1.1 relative algebraic closures | `F' = F`; `F = ℚ_p`, `F' = ℚ_p ∩ ℚᵃˡᵍ` | `F̃' ∩ F(p) = F(p)`, the definition; `F̃' ∩ F(p)` is Galois over `F'` with group that of its compositum with `F`, extensions of `v|F'` are restrictions of the unique one | sound (Koenigsmann 1995b unread) | none |
| Conventions, `(K^× : K^{×p})` | `𝔽_q` with `p ∣ q − 1`; `ℚ_q(ζ_p)` | `p`; `p²`, as 2.3 and 2.5 use them | consistent in 2.3, 2.5 | none |

The rows for the untouched statements stand as in the previous review, of `bc39a71`.

- Source locators checked against the text: 2 in GKS (Rem. 3.16 at lines 1642–1650; the bibliography entry [Koe03] at lines 3274–3275, and Thm. 2.54 citing its Prop. 3.1 at line 1044).
- Cross-roadmap citations resolved: 5 rows above.
- Automatic checks at this head: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`; `sections: 0 finding(s)`; `Suggested.lean` (unchanged since `bc39a71`) elaborates with 15 `sorry` warnings and nothing else.
- Files outside the folder: `TauCetiRoadmap/PadicallyClosedFields/README.md` (the pull request's own, reviewed apart) and `goals/fingerprint-changes/PadicallyClosedFields-62bbefda.toml`. The latter is the classification file that `goals/fingerprint-changes/README.md` on main asks of every pull request that changes an existing roadmap's sections; its entry (`editorial`, "no statement changes") agrees with the diff of PadicallyClosedFields, which changes the overview, the consumer entry and a boundary line only.
- The pull request's title and description were read against this head: the supplier table and the read / not read lists agree with the README; one omission, C02.

Overlap check: read PadicallyClosedFields (main and this head), AxKochenErshov, DefectOfValuedFields; no layer added, removed or reordered since `bc39a71`, and the owners stand as in the previous review: Neukirch's theorem, DecompositionGroupsOfNumberFields §3.4 (a Check here); the comparison `G_K ≅ G_K̂`, this roadmap (C01); F. K. Schmidt's theorem, this roadmap. Nothing else shared.

Source independence: changed passages only; 4 passages compared with 1 source (GKS: Rem. 3.16, Thm. 2.54, the bibliography entry, Def. 2.36), none shared; largest share GKS, about 96 of 127 locators; the arrangement was not compared again, since no layer was added, removed or reordered.

Research link: The Main Theorem is Efrat 1995 and Koenigsmann 1995 (Pop's conjecture, 1988); the route is Gitin–Koenigsmann–Stock 2026, which connects it to Jahnke–Kartas on perfectoid fields. Rests on GKS §1 and the README.

Scope: mainstream mathematics — Koenigsmann, J. reine angew. Math. 465 (1995), DOI resolves at the publisher; Koenigsmann, manuscripta math. 87 (1995), DOI record; Efrat, Israel J. Math. 91 (1995), from the GKS bibliography; GKS is an arXiv preprint restating these. No cited manuscript is the pull request author's.

## Not verifiable

- Koenigsmann 1995 (Crelle 465): not open; that its Setting assumes `p` odd for Prop. 3.1, that Example 3 is the example 2.5 cites, and that it writes `[K : K^p]` for the index rest on the README.
- Koenigsmann 1995b (manuscripta math. 87): paywalled; the wording of Obs. 1.1 ("`Ω`-henselian") was not read. The statement as now written was checked by the argument in the table.
- Koenigsmann 2003: not read; the README marks it as not consulted.

Automatic checks set aside as false positives: the report of TeX-only syntax at eight places in 6.2, all inside inline code spans that wrap across a line break and render as code; and the report of a file changed outside the roadmap's folders, which is the classification file the repository's own rule requires for the edit to PadicallyClosedFields.

## Source issues

- **Gap** in GKS at Remark 3.16, p. 42: the source says the dimension of `K^×/K^{×p}` is `e(p−1)f + 2` given `ζ_p`, a least positive value and finite residue field; it should also assume `(vK : pvK) = p` (fails for `ℚ_p(ζ_p)((t))`); affects nothing.

## For the human reviewers

- none
