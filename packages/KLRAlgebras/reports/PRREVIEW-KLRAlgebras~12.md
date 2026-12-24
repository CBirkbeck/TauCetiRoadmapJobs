# Review of KLRAlgebras (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 97 lines changed since `70f8b4d` finds no finding. The change is a merge of main that brings the generated `STATUS.md` and `PROGRESS.md` and the line `core = true` of `metadata.toml`; `README.md` and `Suggested.lean` are identical to the head the previous review read, and the file still elaborates with `sorry` as its only warning. There are two small corrections (one on text the pull request did not write, which the merge of main put out of date; one on the description) and one format note carried over, none blocking; nothing is left for the human reviewers.

## C01 — Untouched text: `README.md` §6.2 (line 947) and Scope and ownership (line 1085) say KacMoodyPartII proves the freeness of `_𝒜f` and `V_𝒜(Λ)` in finite type, and KacMoodyPartII §5.5 now proves it for every symmetrizable datum

The freeness item of §6.2 ends "for every symmetrizable datum (KacMoodyPartII §6.3 proves this in finite type)", and the scope paragraph says this roadmap owns that freeness "for every symmetrizable datum (§5.2, §6.2), which KacMoodyPartII proves in finite type". Since the merge of main, KacMoodyPartII §5.5 carries the item "integrality over `A`, for every symmetrizable datum", which concludes that `{G(b)}` is an `A`-basis of `f_A` and the nonzero `G_λ(b)` an `A`-basis of `V_A(λ)` (Kashiwara 1991, Theorem 7). A reader of the two sentences is told the supplier stops at finite type, and the scope paragraph claims as this roadmap's own a statement the supplier now makes for finite `I`.

Neither sentence is false (§6.3 does give the finite-type proof), no stated result changes, and the pull request did not write either line, so this is for a separate pull request; #8023, which changes this roadmap and merges cleanly with this one, is titled as citing KacMoodyPartII §§5.5–5.6 for exactly this. The smallest change: "(KacMoodyPartII §5.5 proves this for finite `I`)" in §6.2, and in the scope paragraph say that this roadmap owns the passage to arbitrary `I` and the proof through `K₀`, the freeness for finite `I` being KacMoodyPartII §5.5.

## C02 — The description says text is "moved, not rewritten, except the *Needs:* paragraphs and what the entries below name", and the entry "KLRAlgebras: 3 → 4." names no rewording, though the head rewords two passages

Against the merge base, §0.1 changes "Mathlib's `CoxeterSystem` lists Matsumoto only as a TODO" to "lacks Matsumoto's theorem" (line 198), and the Provenance section rewrites five declaration names of the outside formalization from one code span to a name with its namespace in words (for example `center_eq` in `KLR.KLRAlgebra`, lines of the rows for 2, 4.2, 4.3 and 6.2). Both are changes of wording only. The entry would be right as: "KLRAlgebras: 3 → 4. Two passages are also reworded without change of content: the remark on Matsumoto's theorem in §0.1, and five declaration names in Provenance."

## N01 — The *Needs:* line of §3.2 omits §4.1, though the section identifies its shift with the twist defined there

The Mackey item says its shift "equals the twist `q^(−(|x₂|, |x₁′|))` of §4.1" (line 517), while the *Needs:* paragraph under it (line 528) lists §3.1, Layer 2 and §§0.3, 1.1 only. Would either append "§4.1 (the twist, for this comparison only)", which creates no cycle since §4.1 rests on Layer 2 alone, or drop the clause, the shift `−(μ, ν − λ + μ)` being stated explicitly anyway.

## Previous findings

The previous review (at `70f8b4d`) had no finding. Its one other remark:

- N01 — not repaired: "equals the twist `q^(−(|x₂|, |x₁′|))` of §4.1" with *Needs:* "§3.1; Layer 2 (the basis theorem); §§0.3, 1.1"; lines 517 and 528 unchanged; repeated above as N01, not blocking.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §6.2 adjunction formula `⟨Fᵢx, y⟩ = qᵢ^(n−1)⟨x, Eᵢy⟩`, `n = ⟨hᵢ, Λ − β⟩` (line 879), which the new status and progress text cite | `A₁`, `Λ = 2ϖ`, `β = 0`, `x = [R^Λ(0)]`, `y = Fᵢx` | right: `q^(2−1)·[2] = q(q + q⁻¹) = 1 + q²`; left: `gdim End(k[y]/(y²)) = 1 + q²` | holds; README line untouched | none |
| §6.2 freeness of `V_𝒜(Λ)` against KacMoodyPartII §5.5 (C01) | `A₁`, `Λ = ϖ` | `K₀(R^Λ(0)) ⊕ K₀(R^Λ(α))`, `R^Λ(α) = k`: rank `1 + 1 = 2`; `{G_λ(b)} = {v, Fv}`: rank `2` | both give rank 2; the supplier now covers every datum with finite `I` | C01 |
| §3.2 shift against the §4.1 twist (N01) | `|x₂| = μ`, `|x₁′| = ν − λ + μ` | `q^(−(μ, ν−λ+μ))` on both sides; `A₁`, all weights `αᵢ`: `−(αᵢ, αᵢ) = −2dᵢ`, the shift of the Check | holds; §4.1 not in the *Needs:* line | N01 |

The rows of the previous reviews for untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| none changed | — | — | — | the diff changes no section of the README; the cited KacMoodyPartII §§0.1, 1.2, 5.2, 6.3, 6.4, whose README the merge changed, were resolved again at this head: all five headings exist, with the content cited (C01 for what §5.5 adds) |

- Changed lines read: all 97, in the generated `PROGRESS.md` (54 added), `STATUS.md` (21 replaced) and `metadata.toml` (1 added); `README.md` and `Suggested.lean` have an empty diff against `70f8b4d`. Against the merge base the folder differs in `README.md` only (39 insertions, 17 deletions), as before.
- `metadata.toml`: `topic = "math.RT"`, `core = true`; the roadmap is algebra, so the key is right.
- Generated blocks: the coverage block of `STATUS.md` keeps the ids Layer 0 to Layer 6, the seven layers of the README at this head.
- Library at the pin: `lake-manifest.json` and `lean-toolchain` unchanged since `70f8b4d`; Mathlib `Mathlib/GroupTheory/Coxeter/Basic.lean` still lists Matsumoto's theorem as not done, as line 198 says.
- Cross-roadmap citations resolved at this head: KacMoodyPartII §§0.1, 1.2, 5.2, 6.3, 6.4; QuantumEnvelopingAlgebras §§0.1, 1.0, 1.3a, 4.1; GrothendieckEulerForms §§4.1, 6.1 (headings present; of these READMEs only KacMoodyPartII's changed since `70f8b4d`). The citation report lists no cross-roadmap citation found nowhere.
- Dependency check: `depcheck: 115 roadmaps, 518 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)` (no CYCLE, UNRESOLVED or HELD line).
- Automatic checks at this head: all pass. Elaboration of `Suggested.lean` at the pins: 17 `sorry` warnings and nothing else.
- Record: merge base against head, 7 layers with the same ids and titles, 0 headings removed, 4 added (§§3.1–3.4); no Lean declaration removed or added. Changes outside the folder: only the pull request's other roadmap folders and its fingerprint-change record. Seeded sample: none of the sampled sections falls in the changed lines.
- Filed text: none found.

Overlap check: read KacMoodyPartII, QuantumEnvelopingAlgebras, CyclotomicHeckeAlgebras, TwoKacMoodyAlgebras, GeometricKLRAlgebras (main) and TensorProductAlgebrasAndKnotHomology (open); `f` and its Serre presentation are QuantumEnvelopingAlgebras', `f_A`, `V_A(λ)` and now their freeness for finite `I` KacMoodyPartII's (C01), induction, divided powers and the Serre decomposition this roadmap's; the change moves no ownership in this folder. The overlap report lists no id of this roadmap dropped, and the doubly added ids it lists belong to other folders of the pull request. #8023 also changes this roadmap; the two merge cleanly.

Source independence: changed passages only; the diff changes no passage of the README or the Lean file (0 passages to compare, the 97 changed lines being generated status text and one metadata key, with no source locator). Largest share of the README's locators Kang–Kashiwara, not reopened; arrangement not compared (the diff adds, removes and reorders no layer).

Research link: Layers 2 and 5 are the basis and categorification theorems of Khovanov–Lauda (2009, 2011) and Rouquier (2008, 2012); §3.4 is Rouquier's categorical Serre relation (2-KM Lemma 3.13, Prop. 4.2), which Kang–Kashiwara (2012) use for Layer 6. Rests on the README's references and the three sources read.

Scope: mainstream mathematics — Khovanov–Lauda, Represent. Theory 13 (2009) 309–347 and Trans. Amer. Math. Soc. 363 (2011) 2685–2700; Kang–Kashiwara, Invent. Math. 190 (2012) 699–742: journal references read on the arXiv records. Rouquier's two papers show none there (README: Algebra Colloq. 19, 2012, not verified). No cited author or repository owner is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record file gives for this folder's units were not checked.
- The journal of Rouquier's *Quiver Hecke algebras and 2-Lie algebras* (Algebra Colloq. 19, 2012, as the README gives it): its arXiv record shows no journal reference and the publisher's page was not opened.
- The locators of the sampled sections were not reopened: the README is untouched since `70f8b4d`.
- The links of the generated status and progress text into the library documentation were not followed; no statement of the roadmap rests on them.
- The head of #8023 was not read (not given); its title and the clean merge are from the overlap report.

Automatic checks set aside as false positives: none; no check failed at this head.

## Source issues

- none

## For the human reviewers

- none
