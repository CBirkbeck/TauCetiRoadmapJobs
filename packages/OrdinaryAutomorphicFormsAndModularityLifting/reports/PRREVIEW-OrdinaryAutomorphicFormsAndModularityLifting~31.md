# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #7280 at e177323)
**Verdict:** accepted

**Summary.** An incremental re-review of the README sentences changed since `e36dd50`: §3.38 now cites consequence (i), `δ_F ≤ (d + 1)/2`, from ClassicalSerreModularity `I.1/residually-reducible-ordinary-lifting` and drops its own derivation, and Scope and ownership names only Theorem 1.1 and consequence (ii) as owned here. That repairs the previous small correction; the cited target states the bound, on `main` and at this head, with the same hypotheses. Accepted, with no finding, no small correction and one format note carried over, not blocking. Nothing is left for a human to decide.

## N01 — §2.16's *Needs:* line writes two supplier citations outside the house form

On line 437, "GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11" has no section sign and "AutomorphicGaloisRepresentations:§§3.11–3.14" uses the colon form of the generated lists. Layer 2's Dependencies paragraph already writes both in the house form (`GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11`, `AutomorphicGaloisRepresentations §§3.11–3.14`); the *Needs:* line would read the same. The section tools resolve both as written today.

## Previous findings

- C01 — repaired: §3.38 (line 494) reads "(i) is cited from ClassicalSerreModularity `I.1/residually-reducible-ordinary-lifting`, which derives it from Theorem 1.1, and (ii) is proved here"; the scope paragraph (line 947) lists Theorem 1.1 and `δ⁻_{F′} ≤ d/2` only.
- N01 — not repaired: line 437 still reads "GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11; AutomorphicGaloisRepresentations:§§3.11–3.14". Raised again as N01.

<details><summary>What was checked</summary>

**Automatic checks.** All passed at this head; their one note, a bare `import Mathlib`, is no remark. The supplier-order check reports no upward supplier and no cycle, the section check no cycle, unresolved or held need, and `Suggested.lean` (untouched) elaborates with four `declaration uses sorry` warnings and nothing else.

**The change.** In the README, three edits: the sentence of §3.38 that introduces the two consequences, the removal of the paragraph deriving (i), and the Layer 3 clause of the second scope paragraph. They add no section, target, source or supplier: ClassicalSerreModularity §I.1 was a supplier already, and §5.3, which uses (i), lists both that target and §3.38 on its *Needs:* line. `PROGRESS.md` and `STATUS.md` changed through the merge of `main` (generated reports), not through the pull request.

**The repair against the supplier.** ClassicalSerreModularity `I.1/residually-reducible-ordinary-lifting` says that Waldschmidt's bound is part of the target and states, for a totally real `L` of degree `d_L` and odd `p`, `δ_L ≤ (d_L + 1)/2`, with `δ_L ≤ d_L/2` for even degree, derived from Theorem 1.1 in the Galois closure. The text is the same on `main` and at this head. §3.38(i) keeps its statement for the reader, with the same invariant and hypotheses; its Checks on (i) (d = 2, 3, 4) remain true. The other sentences on Waldschmidt's bound (the fourth scope paragraph, the DiophantineApproximationAndTranscendence contract, §5.3 and §5.8) agree with the new ownership.

**Record.** No layer, section or heading is removed or retitled against the merge base. §3.38 keeps its id, Theorem 1.1, both consequences as statements, its Checks and its locators; only the derivation of (i), now the supplier's, leaves.

**Seeded sample.** §3.38 lies in the change: Theorem 1.1 was read at p. 1620 of Waldschmidt's paper (author's scan), its proof at p. 1637, the introduction at p. 1618. The other sampled targets lie outside the change.

**The pull request's text.** The paragraph on this folder says that (i) is cited from ClassicalSerreModularity, that the deriving paragraph is dropped, that Theorem 1.1 and the quadratic consequence stay, that the scope names only these two, and that the *Needs:* line of §3.38 is unchanged: each holds at this head. "In 22 files" equals the number of roadmap files the pull request changes, the record file apart. No heading and no Lean declaration of this folder is added or removed.

**Fingerprints.** Every unit of this folder is recorded as editorial and read so by the check, which reports no problem with the record. For §3.38 the text now requires less (the derivation of (i) is the supplier's); Theorem 1.1 and (ii) keep their hypotheses and conclusions, so editorial is right. The scope paragraph is no tracked unit of its own.

**Other changes.** Nothing changes outside the sixteen folders the pull request names and its fingerprint record.

</details>

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.38(i) against ClassicalSerreModularity `I.1/residually-reducible-ordinary-lifting` | d = 1, 2, 3, 4 | here `⌊(d+1)/2⌋` = 1, 1, 2, 2; supplier `δ ≤ (d+1)/2`, integer: 1, 1, 2, 2; supplier's `δ_ℚ = 1` agrees at d = 1 | same statement, same hypotheses (totally real, p odd) | none |
| §3.38(i), inner step `r_p ≥ (d−1)/2 ⇒ δ_F = 1 + (d−1−r_p)` | d = 3, 4 | `r_p ≥ 1, 2`; `δ ≤ 1 + 1 = 2`, `1 + 1 = 2` | agrees with the stated bound and the Checks | none |
| §3.38(ii), kept as proved here | relative minus units of totally real `F′/F`, d = 1, 2 | ℤ-rank `(2d−1) − (d−1)` = 1, 2; `r_p⁻ ≥ ⌈d/2⌉` = 1, 1; `δ⁻ = d − r_p⁻ ≤` 0, 1 `≤ d/2` | holds | none |
| Scope clause for Layer 3 (line 947) against §3.38 | items listed as owned | Theorem 1.1 and `δ⁻_{F′} ≤ d/2`: 2 items; (i) named as the supplier's: 1 item; §3.38 says the same split | agree | none |

The rows for untouched statements stand as in the previous review, of `e36dd50`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.38 | ClassicalSerreModularity `I.1/residually-reducible-ordinary-lifting` | yes, `main` and this head, README line 334 | yes: `δ_L ≤ (d_L + 1)/2` for totally real `L`, from Theorem 1.1 | cited in the statement; the *Needs:* line is unchanged, (i) not being proved here |
| 3.38 | DirichletPadicLFunctions §0.6 | yes, on `main`, heading "0.6 The Iwasawa logarithm" | yes: the branch with `log_p(p) = 0`, additive on nonzero products, on ℂ_p and finite extensions of ℚ_p; the `log_p` of the matrix `M_p` | *Needs:* line, unchanged since `e36dd50` |
| 3.38 | TauCetiRoadmap.ClassFieldTheory Layer 11 | yes, on `main`, heading "Layer 11: the global class formation and global Artin reciprocity" | yes: the global Artin map of a number field, used for the class-field description of `Γ_Σ` in (ii) | *Needs:* line, unchanged since `e36dd50` |
| 3.38 | DiophantineApproximationAndTranscendence Layer 3 | yes, on `main`, heading "Layer 3: transcendence and logarithmic forms" (§§3.4–3.5) | yes: the complex several-variable calculus and the Schneider–Lang criterion; the p-adic form is this target's own, as the line says | *Needs:* line, unchanged since `e36dd50` |

- Source locators checked this round: 3 (Waldschmidt Theorem 1.1 at p. 1620, proof at p. 1637, §1 at p. 1618; Waldschmidt lines 91–107, 628–650, 55).
- Cross-roadmap citations resolved: 4 (1 target of ClassicalSerreModularity, on `main` and at this head; DirichletPadicLFunctions §0.6, ClassFieldTheory Layer 11 and DiophantineApproximationAndTranscendence Layer 3, on `main`).
- Library declarations opened: none; no declaration of `Suggested.lean` changed, and the elaborated signatures show no lost binder.
- Automatic checks: "depcheck: 143 roadmaps, 727 edges, 0 problem(s)"; "sections: 0 finding(s) against a13636c29e86"; elaboration: four `sorry` warnings only. `metadata.toml` has `core = true` (math.NT).
- Record: no layer, item or heading removed or retitled against the merge base (0 headings, 0 declarations changed).
- Filed text: none found.

Overlap check: read ClassicalSerreModularity (main and this head), PadicFamilies and GL2ModularityLifting (main); the abelian-tower construction and Waldschmidt's bound (i) are owned by ClassicalSerreModularity §I.1 and cited here; Theorem 1.1 in its general form and consequence (ii) are stated here only; dyadic Hida families are PadicFamilies §§0.18 and 5.15, cited by §2.16; GL2ModularityLifting only consumes this roadmap; the one other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only. 2 passages (the sentence of §3.38 on the two consequences, the Layer 3 scope clause) compared with 1 source (Waldschmidt, §1): none shared; both are statements of ownership in the roadmap's words. No layer was added, removed or reordered, so the arrangement was not compared.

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
