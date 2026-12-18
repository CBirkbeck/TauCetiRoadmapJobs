# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #7222 at 032c14c)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 13 changed lines since `f50dae0`. Checked against Skinner–Wiles (1999) §§4.5–4.6 and ClassicalSerreModularity at this head, §5.3's new route is right: the proof of Theorem B takes its first extension from the step of the proof of Theorem A over a field that need not be abelian, which the cited part (a) states. One finding: the changed supplier contract gives the good-pair extension over every field abelian over ℚ, dropping Theorem A's hypothesis that the splitting field of the residual character be abelian over ℚ as well. Two small corrections (untouched sentences the change has made out of date), no format notes, and nothing left for a human to decide.

## R01 (P2) — The changed supplier contract grants the good-pair extension over every field abelian over ℚ, without Theorem A's hypothesis that the splitting field of χ is abelian over ℚ

The contract for ClassicalSerreModularity (line 970) now reads "…and, over a field abelian over `ℚ`, one forming a good pair". A reader therefore takes as supplied, for every abelian F and every totally odd p-distinguished χ, an extension L with `(L, 𝒟_L)` good. With the Main Theorem, that would remove one of Theorem A's hypotheses. Skinner–Wiles do not prove this.

**Why the source needs both fields abelian.**
- In the proof of Theorem A, (4.13) applies Washington's theorem both to the class groups of `E_n` and to the χ⁻¹-part of the class group of `E_n(χ)` (SW99 §4.6, p. 76, SW99 lines 2533–2540).
- The bound r from (4.13) enters (4.19)–(4.20).
- The remark after Theorem A (p. 75, SW99 lines 2482–2486) names both hypotheses that a Washington-type result for all totally real fields would remove: that F is abelian and that `F(χ₁/χ₂)` is abelian.
- Theorem A lists the second as its first bullet (p. 74).
- This README's own §5.9 says the instances used are for "`E_n` and `E_n(χ)` abelian over `ℚ`".

**A case the contract covers and the source excludes.** Take `F = ℚ(√5)` and let χ be the quadratic character of `F(√α)/F` with `α = −(4+√5)`.
- Both conjugates of α are negative (`4−√5 ≈ 1.76`), so χ is totally odd.
- χ is nontrivial on the decomposition groups above suitable odd p.
- F is abelian over ℚ, but `F(χ)` is not even Galois over ℚ: `α′/α = (4−√5)²/11`, and 11 is not a square in F.

The pull request's description states (b) with the right hypothesis ("when the splitting field of the residual character χ is abelian over ℚ"). The supplier's part (b) at this head, however, reads "If moreover `F` is abelian over `ℚ`", the same as this line.

**Repair.** Either of these would do:
- write "and, over a field abelian over `ℚ` for a character χ whose splitting field is abelian over `ℚ`, one forming a good pair"; or
- drop the clause, since §5.3 uses only part (a).

Part (b) of ClassicalSerreModularity in this pull request needs the same hypothesis.

## C01 — Two untouched sentences still say ClassicalSerreModularity proves Theorem A

The change narrows ClassicalSerreModularity's ownership to the theorem over ℚ and the abelian-tower construction, so Theorem A over a totally real abelian field is now stated in neither roadmap. Two untouched sentences still credit ClassicalSerreModularity with it:

- **"How to read the build" (line 21):** "The Skinner–Wiles route that consumes Layers 1–4 and proves Theorem A and SW01 Theorem 5.1 is ClassicalSerreModularity §I.1".
- **Last sentence of the first scope paragraph (line 931):** "Consequently this roadmap has no …, Theorem A, …" still derives the absence of a Theorem A target from that ownership.

**Repair.** Line 21 would read "proves the theorem over ℚ, with the abelian-tower construction of the proof of Theorem A, and SW01 Theorem 5.1". For line 931 there are two options:
- say that Theorem A over a totally real abelian field is not stated as a target (its content is part (b) of the construction with the Main Theorem); or
- state it here as the unconditional companion of §5.3.

## C02 — The build order still puts §5.1a before §5.3

Line 23 says "Build §5.1a before §5.3". After this change §5.3 no longer uses §5.1a: its route takes part (a) of ClassicalSerreModularity's construction, and its *Needs:* line drops §5.1a. The sentence would read "Build §3.38 before §§5.3 and 5.8."

<details><summary>What was checked</summary>

The automatic checks all passed at this head. Their one note, a bare `import Mathlib`, is no remark.

The check of the supplier order, which confirms that every roadmap this one cites comes earlier in the merge order and that no two roadmaps cite each other, read 44 roadmaps and 168 supplier edges and found no upward supplier and no cycle. Elaborating `Suggested.lean` gave four `declaration uses sorry` warnings (lines 40, 51, 76, 106) and nothing else.

The previous review read another pull request that changes this folder. It raised no finding that applies to this text: its deferred point concerns a §2.16 that only that pull request adds, and this head does not contain it.

Of the seeded sample, §5.3 falls in the change and was checked against SW99 pp. 74–79. The other sampled targets are untouched by this change.

</details>

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Overview: ClassicalSerreModularity plans the theorem over ℚ with the abelian-tower construction, and the irreducible theorem | ClassicalSerreModularity §I.1 at this head | three targets: residually reducible over ℚ with construction (a)/(b), residually irreducible over ℚ, plus SW01 Thm 5.1 over totally real fields | agrees | none |
| §5.3 route: part (a) applied over `F⁺`, not necessarily abelian | F the cubic field of `x³−4x+1`; χ quadratic, totally odd, p-distinguished | disc `256−27=229`, a prime and not a square: S₃ field with three real roots. §5.1a needs F abelian: fails; (a) needs only F totally real: applies | holds | none |
| §5.3 route against SW99 (4.21), p. 78 | the two bullets of (4.21) | (a)(iv) `L_p ∈ 𝒪∖𝒪^×` = first bullet; (a)(v) `w∤p`, `χ\|I_w≠1` or `χ\|D_w=1` = second; (i)–(iii) = soluble, even over ℚ, permissible | agrees | none |
| §5.3 statement (seeded sample) against Theorem B, p. 75 | the four bullets and the field hypotheses | ratio −1 on every complex conjugation; even order on `D_v`; `ψ₂^{(v)}` through a pro-p extension, finite order on `I_v`; `det = ψε^{k−1}`, k ≥ 2 | agrees | none |
| §5.3 base change: even order of `χ\|D_v` ⇒ `χ\|D_w ≠ 1` over `F⁺` | `Gal(F(χ)/F)` cyclic, χ faithful | unique involution = image of complex conjugation; an even-order `D_v` image contains it, so w ∣ p of `F⁺` is inert in `F(χ)` | holds | none |
| §5.3 *Needs:* without §5.1a | statement, route, Check of §5.3 | no remaining use of §5.1a; §5.1a is still consumed by GL2ModularityLifting §10.8 (main) | holds | C02 for line 23 |
| Scope sentence: `I.1/residually-reducible-ordinary-lifting` owns the ℚ theorem and the construction | ClassicalSerreModularity at this head | statement over `G_ℚ` only; construction (a)/(b) over totally real F; no statement of Theorem A for abelian F | agrees; Theorem A unowned | C01 |
| Contract clause (b) | `F=ℚ(√5)`, `α=−(4+√5)` | `4−√5≈1.76>0`: totally odd; `α′/α=(4−√5)²/11`; `u²=11` has no solution in F, so `F(χ)` is not Galois over ℚ | fails SW99's hypothesis | R01 |
| Contract clause (a) | SW99 p. 78 | same five conditions as (4.21) | agrees | none |
| §4.3 headline (`Suggested.lean`, unchanged) | `A=k[[x,y,z]]`, `I=(xy)`; `A=k[[x,y,z,w]]`, `I=(xz−yw)` | components `V(x)`, `V(y)` meet in `V(x,y)` of dimension 1 = `d−r−1 = 3−1−1`; `A/(xz−yw)` a domain, so the punctured spectrum is connected | holds | none |
| §4.20 headline (unchanged) | `C=R=T=ℤ_p` | augmentation ideal 0; congruence ideal C; lengths 0 ≥ 0 with equality, R→T an isomorphism | holds | none |
| §5.9 headline (unchanged) | `K=ℚ`, `ℓ=3`, n = 1 | layer `ℚ(ζ₉)⁺`, class number 1: p-parts trivial | holds | none |
| Description: intro Theorem p. 6; Theorem A p. 74; proof pp. 75–78 | SW99 printed pages (PDF page + 3) | intro Theorem on PDF p. 3; Theorem A on PDF p. 71; proof from PDF p. 72 to PDF p. 75 | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.3 | ClassicalSerreModularity `I.1/residually-reducible-ordinary-lifting` (construction (a)) | yes, this head (added in this pull request) | yes: F totally real, χ totally odd with `χ\|D_v≠1`, `𝒟=(𝒪,Σ,c,∅)`; gives (i)–(v) = SW99 (4.21) | Its construction sketch repeats SW99's inert-prime example, which Wang's counterexample rules out (Source issues). The stated result is unaffected. |
| §5.3 | ClassicalSerreModularity `I.1/pseudo-deformation-rings-and-pro-modularity` (Main Theorem) | yes, `main` and this head | yes: F of any degree; soluble, even, permissible, good L ⇒ Hilbert newform over F | unchanged |
| §5.3 | GL2AutomorphicRepresentationsAndTransfer §§R17.4.8–R17.4.11 | yes, `main` (four headings) | as in earlier reviews | unchanged |
| contract, line 970 | ClassicalSerreModularity construction (b) | yes, this head | states it with the same missing hypothesis | R01 |

- Downstream use: Theorem B (§5.3), 9 clauses. Totally real F → given. Hypothesis H → §5.1. ρ and its residual characters → AutomorphicGaloisRepresentations Layer 3 and ArithmeticGaloisRepresentations Layer 5. Local nearly ordinary shape → spelled out in §5.3. First extension E → ClassicalSerreModularity construction (a). Hypothesis-H tower → §5.1. Good pair, (P1) and the Main Theorem → ClassicalSerreModularity `I.1/pseudo-deformation-rings-and-pro-modularity`. Descent → §4.6a with GL2AutomorphicRepresentationsAndTransfer §§R17.4.8–R17.4.11. Hilbert newform → AutomorphicGaloisRepresentations §§3.11–3.14.
- Source locators checked: 7. These are SW99 Theorem A (p. 74), the remark and Hypothesis H (p. 75), Theorem B (p. 75), the proof of Theorem A with (4.13) (p. 76), the proof of Theorem B with (4.21) (p. 78), its end (p. 79) and the introduction Theorem (p. 6). The pages with Theorems A and B were read from the rendered page images.
- Cross-roadmap citations resolved: 6. These are the four rows above, GL2ModularityLifting §10.8 (main, which cites §§5.1a and 5.9) and GlobalGaloisDeformationsPartII §8.7 (which cites §5.3, whose statement is unchanged).
- Library declarations: none opened. No declaration of `Suggested.lean` changed, and the elaborated signatures show no lost binder.
- The head merges with `main` without conflict. Against the merge base, no heading or layer was removed, retitled or added.
- Overlap check: read ClassicalSerreModularity (main and this head), GL2ModularityLifting (main), PadicFamilies (main) and IntegralIwasawaTheoryPartII (main). Two objects are shared:
  - The abelian-tower construction is owned by ClassicalSerreModularity and cited by §5.3.
  - The abelian preparation is stated here in §5.1a (for abelian F) and is consumed by GL2ModularityLifting. ClassicalSerreModularity's construction uses the same first step only inside its route, not as a stated result.
  - The other open pull requests that change this folder merge cleanly with it.

Source independence: changed passages only. Five passages (the overview sentence, §5.3's route sentence and *Needs:* line, the scope sentence and the contract sentence) were compared with SW99 pp. 74–79. Nothing is shared beyond formula labels and hypothesis lists that the mathematics forces. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: §5.3 is Skinner–Wiles' Theorem B (Skinner–Wiles 1999), the conditional totally real extension of their residually reducible modularity theorem. Its first step is the construction from their proof of Theorem A, reused in the proof of Theorem B (SW99 §4.6, p. 78). This rests on the README and SW99.

Scope: mainstream mathematics — the change corrects locators and ownership and adds no section, target or source. Its statements are Skinner–Wiles, Publ. Math. IHÉS 89 (1999), Theorems A and B and their proofs (title page read on Numdam). No cited author is the pull request's author.

## Not verifiable

- None for the changed text.

## Source issues

- **Gap** in SW99 at §4.6, proof of Theorem A, p. 76: the source says E may be `F·E′` with `E′` real cyclic over ℚ of sufficiently divisible degree and every prime below Σ other than p inert; it should be residue degrees at those primes divisible by the needed orders, since no cyclic field over ℚ of degree divisible by 8 has 2 inert (Wang); affects the proof.

## For the human reviewers

- none
