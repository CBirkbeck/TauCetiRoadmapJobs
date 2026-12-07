# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4172 at 5efe96e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `f141f54`. Accepted, with no finding. The two edited lines of AL.2.2.1 point the single-place embedding `ι_v` to AdelicAlgebraicGroups §5.4, which is where this pull request moves it. That supplier is on `main` and earlier in the merge order, and the dependency check finds no cycle and no upward edge. The seeded theta-Mellin Check of AL.3.5.1 matches Cogdell's Columbia lectures and gives 60. There are two small corrections and no format notes, none blocking: AL.2.2.1 still credits the product level `U₁` to §1.5 instead of §§5.2 and 5.4, and (in untouched text) it proves again the compact openness that §5.2 already states. Nothing is left for a human to decide.

## C01 — AL.2.2.1 still sends the reader to AdelicAlgebraicGroups §1.5 for the product level `U₁`, but this pull request moved the product description of the level-one group to §5.4

The edit moved only the `ι_v` pointer. At this head, §1.5 of AdelicAlgebraicGroups keeps only the general statement that a compact open subgroup contains a product subgroup and lies in one (*Compact open subgroups and product levels*). The global `K₁(N)` over every number field, with its compactness and openness, is §5.2 *number-field-congruence-levels*. The identification of that group with the product of the local `K₁(P_v^{n_v})` is §5.4 *local-congruence-levels*, the item this pull request moves out of §1.5. Taking `N=∏_v P_v^{n_v}`, that product is exactly this section's `U₁`. Three passages are affected:

- The edited sentence "use AdelicAlgebraicGroups §1.5's product-level construction for `U₁=∏_v K₁(P_v^n_v)`" (line 1080) points to a section that no longer contains `U₁`.
- The clause "§5.2's modular-curve specialization is not a general-number-field level construction" reads as if §5.2 had only the case of `ℚ`.
- The source sentence (line 1086) still names "AA.1.5, AA.4.5 and AA.5.2", and the AdelicAlgebraicGroups contract (line 2431) names only §§0.1–0.4 and 2.2–2.3. AdelicAlgebraicGroups' consumer table, as this pull request writes it, records AL.2 as consuming §§0.1, 5.2 and 5.4.

The first sentence could read: "For a number field K and finitely supported depths `(n_v)`, `U₁=∏_v K₁(P_v^n_v)` is the last-row `K₁(N)` of AdelicAlgebraicGroups §5.2 for `N=∏_v P_v^{n_v}`, and §5.4 identifies it with this product under §1.2's restricted-product realization". The source sentence would then cite §§1.5, 4.5, 5.2 and 5.4, and the *Needs:* line would name §5.2 beside §5.4. The comparison over `ℚ` can stay as it is, as the special case of the `ℤ̂` levels.

## C02 — Untouched text: AL.2.2.1, line 1080: "Prove that this product is compact open" restates AdelicAlgebraicGroups §5.2

Section 5.2 proves that `K₁(N)` is compact and open for every nonzero ideal N of every number field, and §5.4 shows that it is the product `∏_v K₁(P_v^{n_v})`. Finitely supported depths give `N=∏_v P_v^{n_v}≠0`, so the subgroup is the same and the target asks an implementer for nothing new. A separate change could cite §5.2 for it instead. The sentence was already like this at the merge base, so this remark does not ask this pull request to change it.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| AL.2.2.1 (changed): `ι_v` of §5.4 sends `localK1(K_v,n_v)` into `U₁` | K=ℚ, v=3, n₃=2, other depths 0; k=[[1,0],[9,1]], k′=[[1,0],[3,1]] | ι₃(k): c=9∈9ℤ₃, identity elsewhere, so in `K₁(9)`; k′∉K₁(9ℤ₃) and ι₃(k′) has c=3∉9ℤ̂ | agrees with §5.4's comap description `c∈N𝒪_v, d−1∈N𝒪_v` |
| AL.2.2.1 (changed): `U₁` against §5.2's `K₁(N)`, N=∏P_v^{n_v} | K=ℚ(i), N=(1+i); all depths 0 | [[1,1],[0,1]] in both; [[1,0],[1,1]] in neither; diag(1,i): i−1=i(1+i), in both; depth 0: GL₂(Ô) on both sides | same subgroup → C01, C02 |
| AL.2.2.1 (changed): over ℚ, comparison with §5.2's `ℤ̂` level `K₁(N)` | N=9 | `c≡0, d≡1 mod 9` in ℤ̂ is the condition at 3 (9ℤ₃); at p≠3 vacuous, 9 a unit | holds |
| AL.2.2.1 *Needs:* (changed) | merge order: AdelicAlgebraicGroups line 56, this roadmap 102; both on main; §5.4 needs §1.2, §5.2, GlobalNumberFields layer 4 | AdelicAlgebraicGroups mentions this roadmap only in its consumer table | no cycle, no upward edge |
| AdelicAlgebraicGroups §1.5 at this head, cited for product levels | its five items after the move | product item: compact open U contains and lies in some ∏U_v; no `K₁` item, which is now §5.4 | → C01 |
| AL.2.2.1 coset Check (untouched; cites §4.5) | U=GL₂(O); U=K₀(P); q=2 | [U:U∩tUt⁻¹]: q+1 (lines of the residue plane), q (B/T); q=2 gives 3 | holds; matches §4.5's Check p+1 |
| Seeded: Check for the theta-Mellin formula (AL.3.5.1, untouched) | point mass, n=2, \|det g\|=3, θ₀=5, \|a\|=2, η=1, s=1 | 3¹·5·2^(2·1)=60; dropping n gives 3·5·2=30; CogdellColumbia lines 264–267: `\|a\|^(ns)`, Re(s)>1, η unitary | holds; locator §1.1.3, printed pp. 4–5, right |
| AL.3.5.1 central character (untouched) | z scalar | Θ′(a,zg)=Θ′(az,g); \|det zg\|^s=\|z\|^(ns)\|det g\|^s; a↦a/z gives \|z\|^(−ns)η(z)^(−1) | E(zg)=η(z)^(−1)E(g): holds |

- Source locators checked against the text: 1 (CogdellColumbia §1.1.3, printed pp. 4–5, lines 251–290: the Mellin transform of the theta series, then the section `F` and its sum over `P′(k)\GLₙ(k)`).
- Cross-roadmap citations resolved at this head: 7 (AdelicAlgebraicGroups Layers 0–1, §§1.2, 1.5, 4.5, 5.2, 5.4; GL2AutomorphicRepresentationsAndTransfer R16.1 for the ownership of the local levels).
- Record: the merge-base README has 6 layers; none removed or retitled; 0 headings removed or added; no statement removed. `Suggested.lean` is unchanged by the pull request.
- Dependency check: `depcheck: 51 roadmaps, 260 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else.
- Automatic checks: all passed. No file changed outside the folders the pull request owns.
- Open revisions of this README: "Cite sections by ids that resolve" and "Divide the goals' large layers into sections" carry this change unchanged and merge cleanly with it. The first one rewrites the remaining `AA.x.y` ids of AL.2.2.1 as `§x.y`, but its source sentence still omits §5.4, so C01 still applies there.
- The pull request's text against this head: no sentence about this folder is contradicted. The edit falls under "Eighteen other READMEs: a citation follows the material it uses to its new number"; no supplier is added or dropped.

Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII. Two objects the change touches are shared. The local `K₀/K₁` levels are owned by AL.2.2, and GL2AutomorphicRepresentationsAndTransfer R16.1 cites them. The adelic `K₁(N)` and its product formula are owned by AdelicAlgebraicGroups §§5.2 and 5.4; AL.2.2.1 restates their compact openness (C02). AutomorphicSpectralTheory and Part II share nothing with the change.

Source independence: changed passages only. 3 changed passages compared (the two edited sentences of AL.2.2.1 and its *Needs:* line); they cite only roadmaps and no source wording. The sampled AL.3.5.1 was compared with Cogdell's Columbia lectures §1.1.3 (1 source): nothing is shared beyond the formula the mathematics forces. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: AL.2.2, where the change lies, is Casselman's GL₂ newvector theory (Casselman 1973). The roadmap's headline targets are the Godement–Jacquet and Rankin–Selberg theories and the GLₙ converse theorems as presented in Cogdell's lectures (2004, 2006), with Lafforgue (2002) for function fields. This rests on the README's summary and references.

## Not verifiable

- none: the one sampled locator was read; the changed lines cite only roadmaps.

Automatic checks set aside as false positives: the comparison of elaborated signatures, which looks for a statement of `Suggested.lean` that has silently lost a section hypothesis about the objects it uses (a `sorry`'d statement keeps only the section variables its type mentions, so a needed hypothesis can drop out unnoticed), flagged the two Bessel theorems of Layer AL.0. Neither has lost it: the hypothesis on the Bessel integral is brought in by `include` and is the first premise of both elaborated types. It is unnamed there, which is why the comparison missed it. Every other automatic check passed.

## Source issues

- none

## For the human reviewers

- none
