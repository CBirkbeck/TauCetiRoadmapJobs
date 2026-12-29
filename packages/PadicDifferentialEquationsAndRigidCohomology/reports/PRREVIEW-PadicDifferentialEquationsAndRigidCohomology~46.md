# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #9941 at e1bce95)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 41 changed lines since `c622521`. The change is one supplier addition, §RD.3.56 (a ring weakly complete over a subring at `p` is henselian along `pA`), placed at the end of Layer RD.3 with the next free id. Its statement, the identity of step 2, the degree bound of step 3 and both Checks were recomputed and hold, and its three supplier citations resolve and state what is used. No finding. There are three small corrections, none blocking: the supplier and consumer lists do not record the new section; a second open pull request also adds an AdicSpacesPartIV §F1.19, which §RD.3.56 cites; and the overview of Layer RD.3 is out of date in untouched text. Nothing is left for a human to decide.

## C01 — The supplier contracts and the downstream consumers do not record §RD.3.56

`## Exact supplier contracts` says that the targets using each item are listed after it (line 14393), but no entry names RD.3.56. AdicSpacesPartIV has no §F1.19 entry (lines 14621–14647). The three SchemeAndStackFoundations §0.14 entries (lines 14816–14818) list only RD.0.39, RD.3.38 and RD.3.39. `From Tau Ceti` has no entry for `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add`. `## Downstream consumers` (line 14077) does not name AbelianDualityAndLiftingPartII, which cites §RD.3.56 in its §3.5(d) and in its Dependencies. A reader who starts from these lists will not find the new edges.

Each repair is an added line or a sentence at the end of an old line, which the rule for supplier additions allows:
- under AdicSpacesPartIV, "- §F1.19 (*weak completeness relative to a subring*): used in RD.3.56.";
- at the end of the §0.14 entries on characterisations and on smooth lifting, "It is also used in RD.3.56.";
- an entry under `From Tau Ceti` for the root criterion;
- in the consumers, "- **AbelianDualityAndLiftingPartII** uses the henselian property of weakly complete rings §RD.3.56 in its §3.5(d)."

## C02 — Two open pull requests each add a section §F1.19 to AdicSpacesPartIV, and §RD.3.56 cites this one's

Pull request #9802 adds `### F1.19 algebraic and weakly complete Čech cochains on projective schemes over dagger-finite rings`. This pull request adds `### F1.19 weak completeness relative to a subring`. Whichever merges second renumbers its addition and its citations. If that is this pull request, the three citations of §F1.19 in §RD.3.56 must follow the new id: the Lemma (line 6629), step 1 (line 6640) and the *Needs:* line (line 6657).

## C03 — Untouched text: the overview of Layer RD.3 says the layer ends with §RD.3.53, but three sections follow it

The opening of Layer RD.3 (line 5120) says that the layer ends with Kummer isocrystals and the counterexample to full faithfulness without Frobenius (§§RD.3.51–RD.3.53). The layer now goes on with the dense-open convergence criterion (§RD.3.54), the Drinfeld–Kedlaya bound (§RD.3.55) and §RD.3.56, none of which the overview mentions. A supplier addition may not change an old line, so the repair belongs in a separate pull request. For example: "…, and ends with Kummer isocrystals, the counterexample to full faithfulness without Frobenius, a dense-open convergence criterion, the Drinfeld–Kedlaya bound on consecutive slopes and the henselian property of weakly complete rings."

## Previous findings

The previous review read another pull request that revises this folder (#4629, at `5ec944d`). It had no finding. Its C01 (the contract line for EtaleCohomologyFoundations §G.2) and its N01 (step 1 of §RD.7.11) concern text that pull request writes. This head carries main's text in both places: it has no citation of EtaleCohomologyFoundations §G.2 or of EllipticCurves §3.3. So neither applies here, and neither is raised again.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §RD.3.56: `(A, pA)` henselian, degenerate `p` | `p = 0`; `p = 1`; `A = ℤ_p × 𝔽_p[[t]]` at `p` | `p = 0`: every `A` qualifies, `(A, 0)` henselian; `p = 1`: only `A = 0`; product: `pA = pℤ_p × 0`, product of henselian pairs | holds; none |
| §RD.3.56 against the choice of subring | `C = A`; `C` the image of `ℤ` | `C = A`: every sequence has linear growth (`s = {1}`), so `A` is `p`-adically complete, henselian by Mathlib `IsAdicComplete.henselianRing` | consistent; none |
| Step 2, `f(1 + pU) = p(c + (1 + pd)U + p g(U))` | `n = 1, 2, 3`, expanded by machine | `c = Σ bᵢ`, `d = Σ i·bᵢ`; `g` has `U`-degree `n + 1`, lowest `U`-degree 2, `b`-degree 0 (`n = 1`), 1 (`n = 2, 3`) | as stated; none |
| Step 3, `deg_b u_m ≤ (n + 1)m + 1` | `n = 2`, `m = 0..3`; `n = 3`, `m = 0..2` | `n = 2`: degrees 1, 2, 3, 4 against bounds 1, 4, 7, 10; equation residual zero below `P⁴` | bound holds (degree is `m + 1`); none |
| Step 4, linear growth with `s` = products of ≤ `n + 1` of the `bᵢ`, and 1 | a monomial of degree `≤ (n + 1)m + 1` | needs `⌈((n + 1)m + 1)/(n + 1)⌉ = m + 1` factors from `s`, the linear-growth allowance | holds; none |
| Check: `n = 1` | `f = T(T − 1) + p b₀ + p b₁ T` | expansion `p[(b₀ + b₁) + (1 + p b₁)U + pU²]`; computed `u₁ = −b₀² − b₀b₁ = dc − c²` with `c = b₀ + b₁`, `d = b₁` | true; none |
| Check: `ℤ_(5)` is not henselian along 5 | `T² + 1` | `2² + 1 = 5 ≡ 0`, derivative `4 ≢ 0 (mod 5)`; `T² = −1` has no rational root; Jacobson radical `5ℤ_(5)` | true; none |
| *Hypotheses*: case `A = S†`, uniformiser `p` | `S` finitely generated over `O` | a linear-growth sum `Σ pⁿP_n(s)`, `deg P_n ≤ n + 1`, is a Monsky–Washnitzer sum, so `S†` is weakly complete over `O` at `p` | matches §RD.3.38(1); none |
| Lemma's consequence: smooth sections lift | `(A, pA)` henselian, `A → B` smooth | SchemeAndStackFoundations §0.14 *henselian_smooth_lifting* gives an `A`-algebra lift of `B → A/pA` | holds; none |
| Step 1, root criterion as cited | the Tau Ceti declaration at the pin | asks `I ≤ Ring.jacobson R` and, for `n ≥ 1` and `natDegree q ≤ n` with coefficients in `I`, a root of `Xⁿ(X − 1) + q` in `1 + I` | matches step 1; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.3.56 (Lemma, step 1, *Needs:*) | AdicSpacesPartIV §F1.19 *weak completeness relative to a subring* | yes, at this head (this pull request adds it) | yes: linear growth, sums, `⋂ pⁿA = 0`; (a) `1 − pa` a unit, so `p` is in the Jacobson radical | #9802 adds another §F1.19 (C02) |
| §RD.3.56 (Lemma, *Needs:*) | SchemeAndStackFoundations §0.14 | yes, on `main` | yes: the root characterisation (Stacks 09XI) and *henselian_smooth_lifting* | none |
| §RD.3.56 (step 1, *Needs:*) | Tau Ceti `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add` | yes, `TauCeti/RingTheory/Henselian/RootCriterion.lean` at the pin | yes, with the hypotheses of step 1 | none |

- Change since `c622521`: 41 inserted README lines, one section, §RD.3.56, after §RD.3.55 and before `### Examples` of Layer RD.3. The README at the merge base mentions no `3.56`. No old line is changed, `Suggested.lean` and `metadata.toml` are unchanged, and all 8 layers are kept with their titles. The change adds no line to the lists.
- Source locators checked: 0 (the added section cites no source; its derivation is in its proof sketch).
- Library declarations opened at the pins: the Tau Ceti root criterion (above), and Mathlib `IsAdicComplete.henselianRing` (`Mathlib/RingTheory/Henselian.lean`). Nothing under `TauCeti/RingTheory/Dagger/` states a henselian property.
- Duplication: a search of every roadmap on `main` and at the open heads for the henselian property of weakly complete rings finds only §RD.3.38, §RD.3.56 and the consumer's citations of them.
- Cross-roadmap citations resolved: 3 rows (table). `metadata.toml` has `core = true`.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error. Dependency check: `depcheck: 170 roadmaps, 1191 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`.
- Title and description against the head: the description's statement that this folder takes new sections at the end of a layer and that nothing else in it changes matches the diff. No sentence about this folder is contradicted.
- Filed text: none found.

Downstream use: AbelianDualityAndLiftingPartII §3.5(d), a reduction at `p` of a ring weakly complete at `p` is a henselian surjection, 4 clauses: `R` weakly complete at `p` → AdicSpacesPartIV §F1.19 with `C` the image of `ℤ`; `p` in the Jacobson radical → §F1.19(a); `(R, pR)` henselian → §RD.3.56; sections of smooth algebras lift → SchemeAndStackFoundations §0.14.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, PadicHodgeTheory and CrystallineCohomology (on `main`). The object the change adds, the henselian property of weakly complete rings, is stated by none of them, and §RD.3.38 here already owns its Monsky–Washnitzer case; nothing shared. #9939 also changes this folder, adding §RD.6.100 in another layer; it merges cleanly with this head.

Source independence: changed passages only; §RD.3.56 cites no source text. Its statement, proof sketch and Checks (3 passages) were compared with 1 source, Arabia §3.2 on the Monsky–Washnitzer weak completion; none is shared. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap develops p-adic differential equations and rigid cohomology around Kedlaya's local monodromy, slope filtration and finiteness theorems (2001–2005). §RD.3.56 extends the henselian property of Monsky–Washnitzer algebras (Monsky–Washnitzer 1968; Étesse 2002), the input to Elkik lifting over weak completions. Rests on the README and its sources.

Scope: mainstream mathematics — number theory; headline targets in Kedlaya, Ann. of Math. 160 (2004) and Compositio Math. 142 (2006), journal pages read earlier; added §RD.3.56 is unsourced, derived, generalising §RD.3.38(1) on Monsky–Washnitzer weak completions (Arabia, Comment. Math. Helv. 76 (2001) §3.2, read); no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Stacks Project, Lemma 15.11.6 (09XI), the criterion behind the Tau Ceti declaration: not opened. The declaration and its statement at the pin were read instead.
- The venues of Kedlaya's papers: taken from the previous round's check of the journals' pages, not opened again.
- A refereed statement of §RD.3.56 in its full generality (any ring weakly complete over a subring, any `p ∈ ℕ`): none found among the texts held. Arabia §3.2 recounts weak completion but not the henselian property.

## Source issues

- none

## For the human reviewers

- none
