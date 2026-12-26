# Review of KLRAlgebras (pull request #8023 at a5bf1cb)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review read and accepted (`a5bf1cb`), so this round read the pull request's title and description against the head. Every sentence they make about this folder holds: the overview's supplier sentence, the isomorphism item of §6.2 and the first paragraph of Scope and ownership are the three passages changed, none still says that KacMoodyPartII proves the freeness of `_𝒜f` and `V_𝒜(Λ)` only in finite type, and no statement, heading or Lean declaration changes. There is no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- none: the previous report (at `a5bf1cb`, accepted) had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | This roadmap | Supplier or source | Result |
| --- | --- | --- | --- | --- |
| §6.2, as the description reports it: `V_𝒜(Λ)` free over `𝒜` in every symmetrizable type, KacMoodyPartII §5.5 a second proof through the global basis | `A₁`, `Λ = nϖ`, `n = 0, 2`; `A₂`, `Λ = ϖ₁`, degree `α₁ + α₂` | `A₁`: basis `F^(m)v`, `m ≤ n`: ranks 1 and 3. `A₂`: `F₂v = 0`, `F₂F₁v ≠ 0`: rank 1 | KMII §5.5 Checks: `G_λ(θ^(m)) = f^(m)u_λ`, `m ≤ n` (1 and 3 elements); `κ(θ₁θ₂)u = 0`, `κ(θ₂θ₁)u ≠ 0` (1 element) | agrees |

The rows for the other statements stand as in the previous review, of `a5bf1cb`; no statement changed since.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.2 (isomorphism item) | KacMoodyPartII §5.5 | yes, "Properties of global bases" | yes: the item "integrality over `A`, for every symmetrizable datum" gives the `A`-bases of `f_A` and `V_A(λ)` | a parallel proof in a parenthesis; unchanged since `a5bf1cb` |
| Scope and ownership | KacMoodyPartII §§1.2, 5.2, 5.3, 5.5 | yes | yes | unchanged since `a5bf1cb` |

- The pull request's text against the head, sentence by sentence. Title (KacMoodyPartII §§5.5–5.6 for integrality in every type): §5.5 holds the integrality item for every symmetrizable datum and §5.6 Lusztig's characterization, at this head and on main; this folder cites §5.5. The KLRAlgebras bullet: the three passages named are exactly the three hunks of the folder's change (26 lines, 14 insertions, 12 deletions); the phrases "which this roadmap proves free", "§6.3 proves this in finite type" and "which KacMoodyPartII proves in finite type" are gone; §5.2 and §6.2 keep their categorification proofs; Scope reads "KacMoodyPartII §5.5 proves the same freeness through Kashiwara's global basis". "No mathematical statement changes": 0 headings and 0 Lean declarations removed, added or restated; 7 layers before and after. "Records all four roadmaps as editorial": the record classifies the 22 units of this folder as `editorial`, and the check reads them so; the text changes are the overview sentence, a parenthesis in §6.2 and the Scope paragraph, so `editorial` is right.
- The description's sentences on the other three folders, read where this roadmap relies on them: GeometricKLRAlgebras §3.3 cites KacMoodyPartII §5.6 and §3.6 cites §§5.5–5.6; QuantumGroupsAtRootsOfUnity lists (G1) at 5.6 and (W) at 5.6 and 6.4, and 7.1 needs KacMoodyPartII §§2.2, 3.2, 5.5, 6.4; the KacMoodyPartII change is `§` signs before QuantumEnvelopingAlgebras section numbers (word by word, every replaced token is a number gaining a sign, plus "its" before a layer). No sentence contradicts the head.
- Overlap check: read CyclotomicHeckeAlgebras, TwoKacMoodyAlgebras, GeometricKLRAlgebras, TensorProductAlgebrasAndKnotHomology; one shared object as in the previous review, the freeness of `_𝒜f` and `V_𝒜(Λ)` over `𝒜`, owned by KacMoodyPartII §5.5 through the global basis with a second proof here, as both Scope sections say. The two other open revisions of this folder merge cleanly with this head, and no cited id is dropped.
- Dependency check: `depcheck: 150 roadmaps, 785 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`. No supplier gap.
- Elaboration of `TauCetiRoadmap/KLRAlgebras/Suggested.lean`: exit 0, 17 warnings, all `declaration uses sorry`. `metadata.toml` has `core = true`.
- Changes outside the folder: only the three roadmap folders the pull request owns and its fingerprint record.
- Filed text: none found.

Source independence: changed passages only; no passage changed since `a5bf1cb`, so nothing new was compared (the previous review compared the 3 changed passages with Kang–Kashiwara, arXiv 1102.4677v4, and with KacMoodyPartII's text, none shared); arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 5–6 are the categorification theorems of Khovanov–Lauda (2009), Rouquier and Kang–Kashiwara (2012); Brundan–Kleshchev (2009) use the cyclotomic quotients for blocks of cyclotomic Hecke algebras and Webster (2017) for knot invariants. Rests on the README's overview and References.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are in Khovanov–Lauda, Represent. Theory 13 (2009) 309–347, and Kang–Kashiwara, Invent. Math. 190 (2012) 699–742. I verified both venues through Crossref (DOIs 10.1090/s1088-4165-09-00346-x and 10.1007/s00222-012-0388-1).

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for process words hit "TODO" in §0.1, where the sentence describes Mathlib's `CoxeterSystem` file and not this roadmap; the scan for names the README presents as its own declarations hit five names (`KLR.KLRAlgebra.center_eq`, `KLR.KLRAlgebra.projective_FE`, `KLR.KLRAlgebra.prop_2_12`, `KLR.KLRAlgebra.thm_3_17`, `KLR.KLRAlgebra.thm_3_17_G0`) that are declarations of the external formalization described under Provenance, not claims about `Suggested.lean`. Both passages are untouched by the pull request.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
