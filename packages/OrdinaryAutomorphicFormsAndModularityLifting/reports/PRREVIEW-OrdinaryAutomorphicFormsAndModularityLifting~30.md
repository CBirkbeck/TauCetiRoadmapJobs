# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #7280 at e36dd50)
**Verdict:** accepted

**Summary.** An incremental re-review of the one sentence changed since `70d7067`, together with the pull request's title and description. The last sentence of Layer 2's Dependencies now lists for §2.16 exactly what its *Needs:* line lists, which repairs the previous C01; all of its citations resolve and state what is used. The title and description agree with this folder's change. Accepted, with one small correction and one format note carried over from the previous review, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README §3.38(i) and the second paragraph of Scope and ownership: Waldschmidt's bound `δ_F ≤ (d+1)/2` is also stated by ClassicalSerreModularity

The bound for a totally real field of degree d has two owners on `main`. §3.38(i) states it here, and the second scope paragraph (line 949) lists Layer 3's Waldschmidt bound among what "no earlier roadmap states". ClassicalSerreModularity, earlier in the merge order, says inside `I.1/residually-reducible-ordinary-lifting` that Waldschmidt's bound is part of that target and states `δ_L ≤ (d_L + 1)/2`. For d = 3 and d = 4 both give δ ≤ 2.

ClassicalSerreModularity cannot cite this later roadmap, so a separate pull request would have §3.38 cite that target for consequence (i), keep Theorem 1.1 itself and consequence (ii) here, and name only those two in the scope sentence.

## N01 — §2.16's *Needs:* line writes two supplier citations outside the house form

On line 437, "GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11" has no section sign and "AutomorphicGaloisRepresentations:§§3.11–3.14" uses the colon form of the generated lists. The Dependencies sentence changed at this head already writes both in the house form (`GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11`, `AutomorphicGaloisRepresentations §§3.11–3.14`); the *Needs:* line would read the same. The section tools resolve both as written today.

## Previous findings

- C01 — repaired: line 445 ends "§2.16 uses §2.13, PadicFamilies §§0.18 and 5.15, GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11 and AutomorphicGaloisRepresentations §§3.11–3.14."
- C02 — not repaired: §3.38(i) and the scope paragraph (line 949) are unchanged; raised again as C01 above, a small correction on untouched text.
- N01 — partly repaired: the Dependencies sentence now uses the house form; the *Needs:* line of §2.16 (line 437) still reads "GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11; AutomorphicGaloisRepresentations:§§3.11–3.14". Raised again as N01.

<details><summary>What was checked</summary>

**Automatic checks.** All passed at this head; their one note, a bare `import Mathlib`, is no remark. The supplier-order check reports no upward supplier and no cycle, the section check no cycle, unresolved or held need, and `Suggested.lean` (untouched) elaborates with four `declaration uses sorry` warnings and nothing else.

**The change.** One sentence, the last of Layer 2's Dependencies. It adds no section, target, source or supplier: §2.13 is this roadmap's own, and AutomorphicGaloisRepresentations §§3.11–3.14 was already on §2.16's *Needs:* line and in the same paragraph's opening list.

**Seeded sample.** No sampled target lies in the changed sentence; §§2.14 and 2.15 are named in the same paragraph by sentences the change leaves as they were.

**The pull request's text.** Read against this folder's change from the merge base (12 lines of the README, no heading and no Lean declaration added or removed). The description's sentence on this folder ("the contract 'From ClassicalSerreModularity' granted more than its supplier states") names the one blocking correction; its table row (1 blocking, 5 small) and the totals (19 and 83) add up; "in 21 files" is the count of roadmap files changed, the record file apart. No supplier is added or dropped for this folder, no section renumbered, no declaration removed, and the description says so ("No section id and no *Needs:* id is renumbered"). The title's "fifteen" is completed by the paragraph on the sixteenth folder.

**Fingerprints.** Every unit of this folder is recorded as editorial and read so by the check. For §2.16 and Layer 2 the text gains a need on this roadmap's own §2.13 and repeats it in the layer's Dependencies; hypotheses and conclusions are unchanged, so editorial is right. The five problems the check reports with the record concern entries of other folders.

**Other changes.** Nothing changes outside the sixteen folders the pull request names and its fingerprint record.

</details>

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Dependencies sentence for §2.16 (line 445) against its *Needs:* line (line 437) | the item lists on each side | both: §2.13; PadicFamilies §§0.18, 5.15; GL2AutomorphicRepresentationsAndTransfer R17.4.5, R17.4.11; AutomorphicGaloisRepresentations §§3.11–3.14: 4 suppliers, 9 ids each | agree | repairs previous C01 |
| §2.16 needs §2.13 (cited by the changed sentence) | `N𝔮 = 2`, weights k = 1 and k = 2 | constant term of the Hecke polynomial `ψ(𝔮)·N𝔮^(k−1)`: `ψ(𝔮)` at k = 1, `2ψ(𝔮)` at k = 2; weight one is §2.13's, §F.5 has `k ≥ 2` | holds | none |
| §3.38(i) against ClassicalSerreModularity's Waldschmidt bound | d = 3, 4 | `⌊(d+1)/2⌋` = 2, 2 on both sides | same statement | C01 |

The rows for untouched statements stand as in the previous review, of `70d7067`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 Dependencies (§2.16) | this roadmap §2.13 | yes (line 314) | yes: cusps of `Γ₁(𝔫)`-level, weight-one forms and their operators | none |
| Layer 2 Dependencies (§2.16) | PadicFamilies §0.18 | yes, `main` line 945 | yes: dyadic ordinary control | none |
| Layer 2 Dependencies (§2.16) | PadicFamilies §5.15 | yes, `main` line 2934 | yes: Hida families at `p = 2` | none |
| Layer 2 Dependencies (§2.16) | GL2AutomorphicRepresentationsAndTransfer §R17.4.5 | yes, `main` line 2261 | yes: cuspidality criterion at rank two | none |
| Layer 2 Dependencies (§2.16) | GL2AutomorphicRepresentationsAndTransfer §R17.4.11 | yes, `main` line 2315 | yes: base change with prescribed local splitting | none |
| Layer 2 Dependencies (§2.16) | AutomorphicGaloisRepresentations §§3.11–3.14 | yes, `main` lines 1816, 1845, 1853, 1911 | yes: dictionary, Hodge–Tate, characters, determinant | none |

- Source locators checked this round: none; the changed sentence cites no source.
- Cross-roadmap citations resolved: 8 ids in 3 roadmaps on `main` (table above), and §2.13 here.
- Library declarations opened: none; no declaration of `Suggested.lean` changed, and the elaborated signatures show no lost binder.
- Automatic checks: "depcheck: 69 roadmaps, 268 edges, 0 problem(s)"; "sections: 0 finding(s) against 7bd439154ab7"; elaboration: four `sorry` warnings only. `metadata.toml` has `core = true` (math.NT).
- Record: no layer, item or heading removed or retitled against the merge base (0 headings, 0 declarations changed).
- Filed text: none found.

Overlap check: read ClassicalSerreModularity (main and this head), PadicFamilies and GL2ModularityLifting (main); the abelian-tower construction is owned by ClassicalSerreModularity §I.1 and cited here; dyadic Hida families by PadicFamilies §§0.18 and 5.15, cited by §2.16; Waldschmidt's bound (i) is stated by both ClassicalSerreModularity and §3.38, ClassicalSerreModularity the earlier owner (C01, untouched text); GL2ModularityLifting only consumes this roadmap; no open pull request changes this folder.

Source independence: changed passages only. One passage (the §2.16 sentence of Layer 2's Dependencies) compared with 0 sources: it is a list of section ids and holds no source's wording. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 4–5 hold the commutative-algebra and arithmetic inputs of Skinner–Wiles' residually reducible modularity theorems and their Theorem B (Skinner–Wiles 1999). §2.16 is the dyadic Hida-family step in the proof of Lemma 8.3.1 of Boxer–Calegari–Gee–Pilloni (2025) on abelian surfaces. This rests on the README and SW99.

Scope: mainstream mathematics — the change corrects locators and ownership and adds no section, target or source. Its statements are Skinner–Wiles, Publ. Math. IHÉS 89 (1999), Theorems A and B and their proofs (title page read on Numdam). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- None for the changed text.

## Source issues

- none

## For the human reviewers

- none
