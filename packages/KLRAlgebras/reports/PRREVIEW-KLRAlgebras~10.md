# Review of KLRAlgebras (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 51 lines changed since `279a23c` finds no finding. The change is a merge of main that brings only the generated `STATUS.md` and `PROGRESS.md`; `README.md` and `Suggested.lean` are identical to the head the previous review read, and the file still elaborates with `sorry` as its only warning. One format note is carried over (the *Needs:* line of §3.2 still omits §4.1); it does not block, and nothing is left for the human reviewers.

## N01 — The *Needs:* line of §3.2 omits §4.1, though the section identifies its shift with the twist defined there

The Mackey item still says its shift "equals the twist `q^(−(|x₂|, |x₁′|))` of §4.1" (line 517), while the *Needs:* paragraph under it (line 528) lists §3.1, Layer 2 and §§0.3, 1.1 only. Someone taking §3.2 alone meets a pointer into Layer 4 that the line does not announce. Would either append "§4.1 (the twist, for this comparison only)", which creates no cycle since §4.1 rests on Layer 2 alone, or drop the clause, the shift `−(μ, ν − λ + μ)` being stated explicitly anyway.

## Previous findings

The previous review (at `279a23c`) had no finding. Its one other remark:

- N01 — not repaired: "equals the twist `q^(−(|x₂|, |x₁′|))` of §4.1" with *Needs:* "§3.1; Layer 2 (the basis theorem); §§0.3, 1.1"; lines 517 and 528 unchanged; repeated above as N01, not blocking.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §6.2 shift of `Eᵢ^(m)` (line 892), which the regenerated status text cites for the graded `Eᵢ`, `Eᵢ^(m)` | `m = 2`, `a = ⟨hᵢ, Λ − β⟩` | `Σ_(t=0,1) dᵢ(1 − a + 2t) = 2dᵢ(1 − a) + 2dᵢ`; minus `dᵢm(m−1)/2 = dᵢ` gives `2dᵢ(1 − a) + dᵢ`; formula gives `dᵢ·2(1 − a) + dᵢ·2·1/2`, the same | holds; README line untouched | none |
| §0.3 graded rank of `NHₙ` (line 247), cited by the status text's matrix-algebra and `gdim L(n) = [n]!` entries | `n = 2` | `Σ_w q^(−2ℓ(w)) = 1 + q⁻²`; `q^(−1)[2]! = q⁻¹(q + q⁻¹) = 1 + q⁻²`; rank `(2!)² = 4` = rank of 2 × 2 matrices over `Sym₂` | holds; README line untouched | none |
| §3.2 shift against the §4.1 twist (N01) | `|x₂| = μ`, `|x₁′| = ν − λ + μ` | `q^(−(μ, ν−λ+μ))` on both sides; lines 517 and 528 unchanged | holds; §4.1 not in the *Needs:* line | N01 |

The rows of the previous review for untouched statements stand as in that review, of `279a23c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| none changed | — | — | — | the diff changes no section of the README; §5.1's citation of QuantumEnvelopingAlgebras §§1.0, 1.3a was resolved again on main (headings "1.0 The algebra f", "1.3a The Serre presentation theorem") |

- Changed lines read: all 51, in the generated `STATUS.md` (42) and `PROGRESS.md` (9); `README.md` and `Suggested.lean` have an empty diff against `279a23c`. Against the merge base the folder differs in `README.md` only (39 insertions, 17 deletions), as before.
- Generated blocks: the coverage block of `STATUS.md` keeps the ids Layer 0 to Layer 6, which are the seven layers of the README at this head; the two files are those of main at the merge.
- Library declarations opened at the pin: none new; the pins (`lake-manifest.json`, `lean-toolchain`) are unchanged since `279a23c`.
- Cross-roadmap citations resolved: QuantumEnvelopingAlgebras §§1.0, 1.3a on main; the suppliers' READMEs (QuantumEnvelopingAlgebras, KacMoody, KacMoodyPartII, GrothendieckEulerForms) did not change between the two heads.
- Dependency check: `depcheck: 38 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all pass for the folder. Elaboration of `Suggested.lean` at the pins: 17 `sorry` warnings and nothing else.
- Record: merge base against head, 7 layers with the same ids and titles, 0 headings removed, 4 added (§§3.1–3.4); no Lean declaration removed or added.
- Pull-request text: the entry "KLRAlgebras: 3 → 4. Two passages are also reworded without change of content …" agrees with the head (Layer 3 has four sections; §0.1 and the five Provenance names as described); the merge changes nothing it describes. Seeded sample: none of the sampled sections falls in the changed lines.

Overlap check: read KacMoodyPartII, QuantumEnvelopingAlgebras, KacMoody (main) and TensorProductAlgebrasAndKnotHomology, TwoKacMoodyAlgebras as in the previous review; induction, divided powers and the Serre decomposition are owned here; `f` and its Serre presentation are QuantumEnvelopingAlgebras', `f_A` and `V_A(λ)` KacMoodyPartII's, both cited here; nothing else shared, and the change moves no ownership. The overlap report lists no id of this roadmap dropped or added twice (the doubly added ids it lists belong to other folders of the pull request).

Source independence: changed passages only; the diff changes no passage of the README or the Lean file (0 passages to compare, the 51 changed lines being generated status text with no source locator). Largest share of the README's locators Kang–Kashiwara, not reopened; arrangement not compared (the diff adds, removes and reorders no layer).

Research link: Layers 2 and 5 are the basis and categorification theorems of Khovanov–Lauda (2009, 2011) and Rouquier (2008, 2012); §3.4 is Rouquier's categorical Serre relation (2-KM Lemma 3.13, Prop. 4.2), which Kang–Kashiwara (2012) use for Layer 6. Rests on the README's references and the three sources read.

## Not verifiable

- The locators of the sampled sections were not reopened: the README is untouched since `279a23c`.
- The links of the generated status and progress text into the library documentation were not followed; the text is generated and no statement of the roadmap rests on it.
- The other open pull request that changes this folder was not read (its head was not given); the overlap report says the two merge cleanly.

Automatic checks set aside as false positives: none of the worker's checks failed. A run of the checks by hand, without the list of the pull request's other folders, reports those folders as changes outside this one; they are the pull request's own and each has its review.

## Source issues

- none

## For the human reviewers

- none
