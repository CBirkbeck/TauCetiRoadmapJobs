# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #7280 at 70d7067)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `7bd4391`. This folder's text is the same as at the head the previous review read, so its three repaired remarks stay repaired; the contract with ClassicalSerreModularity, the two corrected ownership sentences, the build-order sentence and the new need of §2.16 on §2.13 were checked again against Skinner–Wiles' Theorem A, against ClassicalSerreModularity on `main` and at this head, and against the two pull requests on ClassicalSerreModularity and PadicFamilies opened since. Accepted, with two small corrections and one format note carried over from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — The Layer 2 Dependencies sentence for §2.16 does not list the §2.13 need that this change adds

A reader who schedules from the layer's Dependencies sees §2.16 resting only on PadicFamilies and GL2AutomorphicRepresentationsAndTransfer, while its *Needs:* line (line 437) now opens with §2.13: weight-one Hilbert forms, their nebentypus and `T_𝔮`, and the level-raising operator and `U_𝔮` behind the 2-stabilization, are all stated there (NoncommutativeAndEquivariantIwasawa §F.5 treats only `k ≥ 2`).

The last sentence of Layer 2's Dependencies (line 445) still reads "§2.16 uses PadicFamilies §§0.18 and 5.15 and GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11." It would read "§2.16 uses §2.13, PadicFamilies §§0.18 and 5.15, GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11 and AutomorphicGaloisRepresentations §§3.11–3.14", which is what the *Needs:* line lists.

## C02 — Untouched text: README §3.38(i) and the second paragraph of Scope and ownership: Waldschmidt's bound `δ_F ≤ (d+1)/2` is also stated by ClassicalSerreModularity

The bound for a totally real field of degree d has two owners on `main`. §3.38(i) states it here, and the second scope paragraph (line 949) lists Layer 3's Waldschmidt bound among what "no earlier roadmap states". ClassicalSerreModularity, earlier in the merge order, says inside `I.1/residually-reducible-ordinary-lifting` that "Waldschmidt's bound is part of this target" and states `δ_L ≤ (d_L + 1)/2`. For d = 3 and d = 4 both give δ ≤ 2.

ClassicalSerreModularity cannot cite this later roadmap, so a separate pull request would have §3.38 cite that target for consequence (i), keep Theorem 1.1 itself and consequence (ii) here, and name only those two in the scope sentence.

## N01 — §2.16's *Needs:* line writes two supplier citations outside the house form

On line 437, "GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11" has no section sign and "AutomorphicGaloisRepresentations:§§3.11–3.14" uses the colon form of the generated lists. `GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11` and `AutomorphicGaloisRepresentations §§3.11–3.14` would match the house form; the section tools resolve both as written today.

<details><summary>What was checked</summary>

**Automatic checks.** All passed at this head; their one note, a bare `import Mathlib`, is no remark. The supplier-order check reports no upward supplier and no cycle, the section check no cycle, unresolved or held need, and `Suggested.lean` (untouched by the change) elaborates with four `declaration uses sorry` warnings and nothing else.

**Earlier findings.** The folder's text is unchanged since the head the previous review read (the head moved in LocallyNilpotentDerivationsAndExponentialMaps and QuasiregularMaps only).
- R01 of the review before it: repaired. The contract reads "and, when the splitting field of `χ` is abelian over `ℚ`, one forming a good pair" (line 986), the first hypothesis of SW99 Theorem A (p. 74) and of ClassicalSerreModularity's part (b).
- Its C01 and C02: repaired (lines 21, 23 and 947).
- C01, C02 and N01 of the previous review: not taken up; raised again above, none blocking.

**Seeded sample.** Of the sampled targets only §2.16 lies in the change, and only by its *Needs:* line; that line's six citations were resolved again. Its statement is untouched, and its source (BCGP25, proof of Lemma 8.3.1) was not re-opened this round. The other sampled targets are untouched and unaffected.

**The pull request's text.** The description's sentence on this folder ("the contract 'From ClassicalSerreModularity' granted more than its supplier states") matches the change; the new need is on this roadmap's own §2.13, so no supplier is added or dropped.

**Other changes.** The pull request changes nothing outside its fifteen named folders and `DistinctDistances`, which its description names. Since the merge base `main` has changed only generated progress files of the roadmaps this folder cites.

</details>

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Contract clause (b), line 986: excluded case | `F=ℚ(√5)`, χ of `F(√α)/F`, `α=−(4+√5)` | both conjugates negative (`4−√5≈1.76`): totally odd. `α′/α=11/α²`; 11 not a square in F, so `F(χ)/ℚ` not Galois: excluded | holds | none |
| Contract clause (b): admitted case | `F=ℚ(√5)`, χ of `F(i)/F` | `F(χ)=ℚ(√5,i)`, group `(ℤ/2)²`, abelian; −1 negative at both real places: admitted | holds | none |
| Contract (b) against SW99 Theorem A and ClassicalSerreModularity (b) | SW99 line 2472 (p. 74); CSM README line 334 at this head, on `main`, and at the newly opened revision | all require `F(χ₁/χ₂)` abelian over ℚ; F abelian follows since `F ⊆ F(χ)` | agrees | none |
| Line 21: ClassicalSerreModularity §I.1 proves the ℚ theorem, the construction and SW01 Thm 5.1 | CSM lines 333–334 at this head | reducible theorem over ℚ; abelian-tower construction (a)/(b) "as a result in its own right" | agrees | none |
| Line 23 build order | headings and *Needs:* of §§5.3, 5.8 | §5.3 lists §3.38 and no §5.1a; §5.8 lists §3.38 | holds | none |
| Scope "Consequently" sentence (line 947) | the list of targets after the change | "Theorem A" no longer in the list; six I.1 target names all exist in CSM | holds | none |
| §2.16 needs §2.13 | weight `k=1`, `𝔮 ∤ 𝔫` | `N𝔮^(k−1)=1`, so Hecke polynomial `X²−cX+ψ(𝔮)`: weight-one `T_𝔮` is §2.13's, not §F.5's (`k≥2`) | holds | C01 |
| §2.16 Check 3 (cited by the changed line) | eigenvalues 1, ζ₃ | `(X−1)(X−ζ₃)=X²−(1+ζ₃)X+ζ₃=X²+ζ₃²X+ζ₃`, as `1+ζ₃=−ζ₃²` | holds | none |
| §3.38(i) against CSM's Waldschmidt bound | d = 3, 4 | `⌊(d+1)/2⌋` = 2, 2 on both sides | same statement | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.16 | this roadmap §2.13 | yes (line 314) | yes: weight-one forms, `T_𝔮`, `U_𝔮`, level raising | new need |
| §2.16 | PadicFamilies §0.18 | yes, `main` line 945; kept by the open revision | yes: dyadic ordinary control | unchanged |
| §2.16 | PadicFamilies §5.15 | yes, `main` line 2934; kept by the open revision | yes: Hida families at `p = 2` | unchanged |
| §2.16 | GL2AutomorphicRepresentationsAndTransfer §R17.4.5 | yes, `main` line 2261 | yes: cuspidality criterion at rank two | N01 (form) |
| §2.16 | GL2AutomorphicRepresentationsAndTransfer §R17.4.11 | yes, `main` line 2315 | yes: base change with prescribed local splitting | N01 (form) |
| §2.16 | AutomorphicGaloisRepresentations §§3.11–3.14 | yes, `main` (four headings) | yes: dictionary, Hodge–Tate, characters, determinant | unchanged |
| How to read the build (line 21) | ClassicalSerreModularity §I.1 | yes, `main` and this head | yes | none |
| Scope (line 947) | ClassicalSerreModularity's six I.1 targets | yes, all six, also at the newly opened revision | yes | only "Theorem A" removed |
| Contract (line 986) | ClassicalSerreModularity `I.1/residually-reducible-ordinary-lifting` (b) | yes, `main`, this head, newly opened revision | yes: needs `F(χ)` abelian over ℚ | none |

- Source locators checked this round: 2, both in SW99 (Theorem A, p. 74, SW99 lines 2468–2479; the cyclic field E′ in its proof, p. 76, SW99 line 2528). BCGP25 and Waldschmidt were not re-opened.
- Cross-roadmap citations resolved: 15 (ClassicalSerreModularity §I.1 and six targets; PadicFamilies §§0.18, 5.15; GL2AutomorphicRepresentationsAndTransfer §§R17.4.5, R17.4.11; AutomorphicGaloisRepresentations §§3.11–3.14).
- Library declarations opened: none; no declaration of `Suggested.lean` changed, and the elaborated signatures show no lost binder.
- Automatic checks: "depcheck: 52 roadmaps, 193 edges, 0 problem(s)"; "sections: 0 finding(s) against 7bd439154ab7"; elaboration: four `sorry` warnings only. `metadata.toml` has `core = true` (math.NT).
- Record: no layer, item or heading removed or retitled against the merge base (0 headings, 0 declarations changed).

Overlap check: read ClassicalSerreModularity (main, this head, and its open revisions), PadicFamilies (main and its open revisions), GL2ModularityLifting and IntegralIwasawaTheoryPartII (main); the abelian-tower construction is owned by ClassicalSerreModularity §I.1 and cited here (the newest open revision keeps part (b) and all six I.1 target names); dyadic Hida families by PadicFamilies §§0.18 and 5.15, cited by §2.16 (kept at the newest open revision, with §§5.2–5.3); Waldschmidt's bound (i) is stated by both ClassicalSerreModularity and §3.38, ClassicalSerreModularity the earlier owner (C02, untouched text); GL2ModularityLifting and IntegralIwasawaTheoryPartII only consume this roadmap; no open pull request changes this folder.

Source independence: changed passages only. Five passages (the line-21 sentence, the line-23 sentence, §2.16's *Needs:* line, the "Consequently" sentence, the contract clause) compared with 1 source, SW99 pp. 74–76; nothing shared beyond theorem labels and hypotheses the mathematics forces. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 4–5 hold the commutative-algebra and arithmetic inputs of Skinner–Wiles' residually reducible modularity theorems and their Theorem B (Skinner–Wiles 1999). §2.16 is the dyadic Hida-family step in the proof of Lemma 8.3.1 of Boxer–Calegari–Gee–Pilloni (2025) on abelian surfaces. This rests on the README and SW99.

Scope: mainstream mathematics — the change corrects locators and ownership and adds no section, target or source. Its statements are Skinner–Wiles, Publ. Math. IHÉS 89 (1999), Theorems A and B and their proofs (title page read on Numdam). No cited author is the pull request's author.

## Not verifiable

- None for the changed text.

## Source issues

- **Gap** in SW99 at §4.6, proof of Theorem A, p. 76: the source says E′ may be real cyclic over ℚ of sufficiently divisible degree with every prime q ≠ p below Σ inert; it should be unramified there with residue degrees divisible enough, since no cyclic field of degree divisible by 8 has 2 inert (Wang); affects the proof.

## For the human reviewers

- none
