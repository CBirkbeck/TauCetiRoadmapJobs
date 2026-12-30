# Review of KLRAlgebras (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** Accepted: no finding. Since `5ec944d` the folder changed only through a merge of `main`, which brought in the corrected description of KacMoodyPartII's freeness result (the previous small correction, now repaired and verified against KacMoodyPartII §5.5) and regenerated progress and status files; the pull request's own change to the folder is as before. One format note remains, not blocking; nothing is left for a human to decide.

## N01 — The comparison with §4.1 is absent from §3.2's Needs paragraph

In `TauCetiRoadmap/KLRAlgebras/README.md`, the Mackey item of §3.2 (line 517) identifies its shift with the twist of §4.1, while the section's *Needs:* paragraph (line 528) lists only §3.1, Layer 2 and §§0.3, 1.1. Would append “§4.1 (the twist, for this comparison only)”; the shift formula itself stands explicitly, so nothing stated depends on it.

## Previous findings

The review at `5ec944d` had no P1 or P2 finding. Its remarks:

- C01 — repaired: §6.2 now reads “KacMoodyPartII §5.5 proves this through the global basis”, and Scope and ownership says this roadmap owns “the categorification proofs”; the text came from `main`, and agrees with KacMoodyPartII §5.5.
- N01 — not repaired: §3.2 still compares its shift with §4.1 without naming it in its Needs paragraph; carried above as a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §6.2, `V_𝒜(Λ) ≅ K₀(R^Λ)` free over `𝒜`, with the new citation of KacMoodyPartII §5.5 | `A₁`, `Λ = nϖ`; `n = 0, 1, 2` | global basis `f^(m)u`, `0 ≤ m ≤ n`: rank `n+1` = 1, 2, 3; `K₀(R^Λ(mα))` rank 1 for `m ≤ n`, 0 beyond: total 1, 2, 3 | agree | none |
| Same, order-of-words convention against the supplier's Check | `A₂`, `Λ = ϖ₁`, degree `α₁+α₂` | KacMoodyPartII §5.5 Check: `f₂f₁u ≠ 0`, `f₁f₂u = 0`; here `[R^Λe(12)] = F₂F₁[R^Λ(0)] ≠ 0`, `e(21) = 0` since `⟨h₂, ϖ₁⟩ = 0`; rank 1 each side | agree | none |
| §3.2 shift and §4.1 twist (N01) | `B₂`, `d = (1,2)`, `μ = α₁`, `α₂` | Mackey shift `−(μ, ν−λ+μ)`: `−2`, `−4`; twist exponent `−(αᵢ, αᵢ)`: `−2`, `−4` | agree | N01 concerns the pointer only |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.2 | KacMoodyPartII §5.5 | yes, on main | yes: for every symmetrizable datum the nonzero `G_λ(b)` are an `A`-basis of `V_A(λ)`, `{G(b)}` of `f_A` | prose citation, not on a Needs line |
| Scope and ownership | KacMoodyPartII §§5.3, 5.5 | yes, on main | yes: §5.3 existence of global bases, §5.5 integrality over `A` | ownership statement |
| Scope and ownership | KacMoodyPartII §§1.2, 5.2 | yes, on main | yes, as in the previous review | unchanged lines of the changed paragraph |

- Change verified: 106 folder lines since `5ec944d`, all from the merge of `main` (three README passages on KacMoodyPartII's freeness result, a generated status file, appended progress reports); against the merge base the pull request's own change is still 39 additions and 17 deletions in the README, no layer, section id, target, source, supplier or Lean declaration added or removed since the previous review.
- Title and description read against the head: “KLRAlgebras: 3 → 4” with the two rewordings still describes the folder's whole change; nothing left unstated.
- Supplier text opened: KacMoodyPartII §5.3 and §5.5 on main (identical in this pull request's tree); 3 citations resolved. No source locator changed; none reopened.
- Automatic checks at this head all passed, including the targeted build and the supplier-gap check. Rerun here: `depcheck: 161 roadmaps, 1122 edges, 0 problem(s)`; `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Direct elaboration of `TauCetiRoadmap/KLRAlgebras/Suggested.lean` at the head's pins: 17 warnings, all for `sorry`, no error. The file is unchanged since `5ec944d`; signature and padding checks stand.
- Changes outside the folder: only the other roadmap folders named as this pull request's own and its fingerprint record. `metadata.toml` keeps `core = true` (algebra).
- Filed text: none found.

Overlap check: the scope comparison of KacMoodyPartII, QuantumEnvelopingAlgebras, CyclotomicHeckeAlgebras, TwoKacMoodyAlgebras, GeometricKLRAlgebras and TensorProductAlgebrasAndKnotHomology stands; reread KacMoodyPartII §§5.3, 5.5 for the changed boundary: the global basis and its integrality belong to KacMoodyPartII, the arbitrary-index passage and the categorification proofs of freeness here, one owner each. No cited id is dropped by an open pull request and none is defined only by an open revision; the other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 3 changed passages (Summary, §6.2, Scope and ownership), each a statement about a supplier roadmap, compared with 0 sources since none cites a source; largest locator share remains Kang–Kashiwara as recorded previously; arrangement not compared again (no layer added, removed or reordered).

Research link: Layers 2 and 5 are the basis and categorification theorems of Khovanov–Lauda (2009, 2011) and Rouquier (2008, 2012); §3.4 is Rouquier's categorical Serre relation (2-KM Lemma 3.13, Prop. 4.2), which Kang–Kashiwara (2012) use for Layer 6. Rests on the README's references and the three sources read.

Scope: mainstream mathematics — Khovanov–Lauda, Represent. Theory 13 (2009) 309–347 and Trans. Amer. Math. Soc. 363 (2011) 2685–2700; Kang–Kashiwara, Invent. Math. 190 (2012) 699–742: journal references read on the arXiv records. Rouquier's two papers show none there (README: Algebra Colloq. 19, 2012, not verified). No cited author or repository owner is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: no fingerprint report could be made for this head, so the kinds the pull request's record gives were not assessed.
- Unchanged source locators and the source arrangement were not reopened in this incremental re-review; the Rouquier journal attribution remains unverified.

## Source issues

- none

## For the human reviewers

- none
