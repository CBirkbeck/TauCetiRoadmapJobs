# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `6efc72c`. It checks the replacement of the declared gap on the auxiliary character `ϖ` by citations of EndoscopicTransferAndUnitaryTraceComparison §6.30, which this pull request adds, and the sentence that moves part (a) of the gap on the unitary torus to §6.30(a). Both are supported: in Case 2, §6.30(c) gives `Ram_ℚ(ϖ)` equal to the primes ramified in `𝒦`, which lie in `Spl_{F/F⁺} ∩ S`. Under §11.9's definition of `Σ⁺_bad`, §6.30(a) for `F/F⁺` gives a character unramified outside `Σ⁺`. The diff, the README record against the merge base, the source locators in the changed sections, the dependency check, the automatic checks and the elaboration of `Suggested.lean` were also checked. There is no finding, and the previous review left nothing open. There are two small corrections and one format note, none blocking. The first correction is a sentence in Scope and ownership, and the *Needs:* line of §11.9, that do not yet reflect that §6.30 supplies part (a). The second is an unstated merge order with eight open pull requests that rewrite the same lines. Nothing is left for a human to decide beyond the final approval.

## C01 — Scope and ownership still counts part (a), the Hecke character of `F`, as missing from the suppliers, and §11.9 does not cite §6.30

A reader of the scope paragraph is told that part (a) of the third gap is still missing. The contract it summarises now says §6.30 supplies it. An implementer of §11.9 finds no section that supplies the `ϖ` its transfers are normalised by.

The contract for gap:unitary-torus-igusa-trace (Exact supplier contracts, line 719) now ends: "§6.30 (a), applied to the CM extension F/F⁺, states (a); this contract is for the rest: (b) and (c)". That is correct. With `K = F`, §6.30(a) gives `ϖ` unramified outside the places above the places of `F⁺` ramified in `F`. Each such place lies above a rational prime ramified in `F`, so it lies in `Σ⁺_bad ⊂ Σ⁺` as §11.9 defines them. But the paragraph of Scope and ownership that this pull request rewrites (line 665) still says: "Three supplier statements are needed beyond what the suppliers state … It has three parts: a Hecke character `ϖ` of `F` … (part (a), the form of EndoscopicTransferAndUnitaryTraceComparison §6.3 for `F/F⁺`)". The *Needs:* line of §11.9 (line 604) cites "EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.25, 8.21 (gap:unitary-torus-igusa-trace)" and not §6.30.

A repair would replace "It has three parts: a Hecke character `ϖ` of `F` restricting to the quadratic character of `F/F⁺` (part (a), the form of EndoscopicTransferAndUnitaryTraceComparison §6.3 for `F/F⁺`), Shin's stable Igusa trace identity …" with "Its part (a), a Hecke character `ϖ` of `F` restricting to the quadratic character of `F/F⁺`, is EndoscopicTransferAndUnitaryTraceComparison §6.30(a) for `F/F⁺`; the gap asks for Shin's stable Igusa trace identity …". It would also add §6.30 to the *Needs:* line of §11.9.

## C02 — Eight open pull requests rewrite lines of this README that this pull request also changes, and no merge order is stated

The description says: "This touches roadmaps that broad open pull requests also edit. The new units sit at the ends of layers or groups, away from existing text." That holds for the supplier units. In this README, though, the change rewrites existing lines.

#4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each change lines 534, 538 and 665. On those lines they renumber AutomorphicGaloisRepresentationsPartII AG2.2 «The Caraiani–Scholze discrete normalization» to AG2.3. #4628 and #4629 also change line 524, the *Needs:* line of §11.4, where #4628 writes "AlgebraicModularFormsAndSerreWeights Layer 5" for "R15.5". Merged in either order, these heads conflict on those lines.

A sentence in the description would settle it, for example: "In IgusaVarietiesAndTorsionConcentrationPartII the change rewrites lines in §§11.4–11.5 and in Scope and ownership that #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 also edit; whichever merges second gets `main` merged in and keeps both changes on those lines."

## N01 — Untouched text: README, throughout: locators give line numbers of a text extraction

The README cites sources 52 times by line numbers of a text extraction that a reader of the published papers cannot resolve. Examples are "CS17 line 3987" in the Conventions and "Shin11 line 3470" in the contract bullet for §6.30. Each of these already has its theorem and printed page beside it, so the line numbers could simply be dropped. A separate pull request would suit this.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Conventions (line 37) and Layer 9 opening (line 282): in Case 2 a `ϖ` ramified only in `Spl_{F/F⁺}` exists by §6.30 | `𝒦 = ℚ(i)`, `F⁺ = ℚ(√7)`; `𝒦 = ℚ(i)`, `F⁺ = ℚ(√5)` | `−7 ≡ 1 mod 8`, so `ℚ₂(√7) = ℚ₂(i)`, `2 ∈ Spl`, `Ram = {2}`. Not Case 2 (7 inert: `−1` nonsquare mod 7). `ℚ(√5)`: no `ϖ` | Citation supports claim: Case 2 gives `S₀ ⊂ Spl ∩ S`, the hypothesis of §6.30(c) |
| §8.1 Check (line 81), now citing §6.30 | `F⁺ = ℚ(√5)`, `𝒦 = ℚ(i)` | 2 inert in `F⁺`; `ℚ₂(√5)` unramified, so `F⁺_v(i)` ramified: `2 ∉ Spl`. `ω_2(−1) = −1`: `2 ∈ Ram(ϖ)` always | Check true; same example as §6.30's second Check |
| §11.5 step 5 and its last sentence: `ϖ` unramified above `q` | `q ∉ S ∪ {ℓ}`, `D = {q}` | §6.30(c): `Ram_ℚ(ϖ) = S₀ ⊂ S`, so `Ram ∩ {q} = ∅` for every such `q` with one `ϖ`; `S′ = S ∪ {p, ∞}` | true; `Ram(ϖ)` adds no bad prime |
| Contract bullet §6.30 (line 717): `Ram ⊂ Spl`, `Ram ∩ D = ∅` for every finite `D` disjoint from `S` | `D = ∅`; `D = {q}`; `𝒦 = ℚ(√−7)`, `F⁺ = ℚ(√2)` | `Ram ⊂ S`: both `D` give ∅. Third: `ℚ₇(√2) = ℚ₇`, `√−7` ramified, `7 ∉ Spl`: not Case 2 | true; one `ϖ` serves every `D`, stronger than the gap's "for every D a choice" |
| Contract for unitary-torus-igusa-trace (line 719): §6.30(a) for `F/F⁺` states (a) | `F = ℚ(ζ_8)`, `F⁺ = ℚ(√2)`; `F = ℚ(√−(2+√2))`, no imaginary quadratic subfield | `R = {(√2)} = Σ⁺_bad`. In general `e(w|p) = e(w|v)e(v|p) ≥ 2`, so `R ⊂ Σ⁺_bad ⊂ Σ⁺`. §6.30 covers any CM `K/K⁺` | true; same as LTXZZ's `ϖ` (lines 10602–10604) |
| Overview (lines 13, 15) and Scope (line 665): three gaps, their ordinals | gap slugs in the contracts | 3 slugs: division-algebra (1st), unitary-discrete-local-comparison (2nd; its second statement is for §11.9), unitary-torus (3rd) | counts agree; Scope's part (a) disagrees with line 719 (C01) |
| §11.6 (line 544): Layer 9 "uses §6.30" | Layer 9 opening, §9.1 *Needs:* | both now cite §§6.3, 6.30 | consistent |
| Headline theorems (§8.8(a), (b); `Suggested.lean` lines 89, 104) | file at merge base and head | 0 diff lines; elaborates with two `sorry` warnings | unchanged; probes of earlier reviews stand |

- The previous review was of the pull request that added this roadmap, at b73d2bf. It left no finding, small correction or format note open, so nothing needed re-checking. The README at the merge base equals the README on `main` (a0d9a08). The head keeps its 4 layers and every heading, and only replaces text inside 17 lines. `Suggested.lean` is unchanged.
- Supplier sections opened at this head: EndoscopicTransferAndUnitaryTraceComparison §6.30 (new, 199 lines added to that README, 0 removed), §6.3 and §1.8. Of this roadmap: §8.1 (Case 2: primes ramified in `F` lie in `Spl_{F/F⁺}`, and `F` is unramified outside `S`) and §11.9 (`Σ⁺_bad`). The slug auxiliary-character-finite-avoidance occurs nowhere in the tree at this head. The package's design plan still lists it, and the generated STATUS.md still counts four gaps; both are bookkeeping outside the pull request.
- Source locators checked against the text (10): CS17 Theorem 6.3.1(1)–(2), p. 757 (CS17 lines 4384–4416); Lemma 6.2.2, p. 756 (4339); Corollary 6.1.4, p. 753 (4244); §5.1 conditions and footnote 27, p. 730 (3258–3293); Theorem 5.5.7, p. 747 (3978–3990); Theorem 1.1, p. 651 (89). Also Shin11 Lemma 7.1, p. 1722 (Shin11 lines 3470–3474); Shin09 Definition 5.2 (Shin09 lines 570–575); LTXZZ proof of Proposition D.1.3, pp. 366–367 (LTXZZ lines 10598–10680). All agree.
- Seeded sample: §§11.4 and 11.6 contain changed lines, and their locators are among those above. The other 13 targets lie in text whose statements the change does not alter. Layers 9–10 change only in where `ϖ` comes from (rows 1 and 3).
- Dependency check: `depcheck: 48 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line. EndoscopicTransferAndUnitaryTraceComparison is on `main` and precedes this roadmap in the merge order, and §6.30 arrives in the same pull request.
- Automatic checks: all passed in the worker's run at this head. Run by hand, the only flags were changes outside the folder: the 36 other roadmap folders this pull request revises. The outside-folder diff beyond the pull request's own folders is empty, and 37 READMEs change, as the description says.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with two `sorry` warnings (lines 89 and 104) and nothing else. The 4 elaborated types match the README, and no section binder was lost.
- Ownership: the minimally ramified extension of a CM quadratic character is owned by EndoscopicTransferAndUnitaryTraceComparison §6.30. BaseChangeAndGaloisRepresentationsForUnitaryGroups 6.3a (part of RiemannHypothesisForDirichletLFunctions, on `main`) states splitting characters with prescribed infinity type that avoid given split places. It does not confine ramification to the ramified places, so it does not supply §6.30(c). Ownership between the two is a question for the supplier's review.

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII. The `ϖ` of Case 2 and of §11.9(a) is owned by EndoscopicTransferAndUnitaryTraceComparison §§6.3 and 6.30. The other shared objects keep the owners recorded in the previous reviews (cohomological genericity: the parent's §7.2; local strong genericity: AG2.7). No open pull request drops an id this README cites. Eight open pull requests conflict textually with this one (C02).

Source independence: changed passages only; 7 passages compared with 4 sources (CS17, Shin11, LTXZZ, Shin09). The longest shared run is 6 words ("unramified outside the places above S ∪ {ℓ}", §11.5 against CS17 Theorem 6.3.1(1)), which the statement forces; nothing else is shared beyond notation. The largest share of locators is CS17's, as in the earlier reviews. No layer is added, removed or reordered, so the contents were not compared again (previous result: independent).

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties. §11.9 is Proposition D.1.3 of Liu–Tian–Xiao–Zhang–Zhu 2022, their genericity input for the Beilinson–Bloch–Kato results. This rests on the README's references and on CS17 and LTXZZ as read.

## Not verifiable

- The claim in the proof of [Shin-BCU] Proposition 1.4, which part (c) of gap:unitary-torus-igusa-trace cites through LTXZZ: not opened. Part (c) is unchanged.
- The description's counts across the whole pull request (54 gaps, 55 units, 26 consumers) concern other folders and were not checked here, apart from the 37 READMEs.

Automatic checks set aside as false positives: the check for changes outside the roadmap folder, run by hand, lists the 36 other roadmap folders this pull request revises, each of which the pull request owns.

## Source issues

- **Misprint** in CS17 at Theorem 5.5.7, p. 747: the statement applies base change away from `p` to the `S`-unramified Igusa class; it should be base change away from `S`, as the proof uses; affects nothing.

## For the human reviewers

- none
