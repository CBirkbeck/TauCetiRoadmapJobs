# Review of PadicLocalLanglandsForGL2Qp (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 41 changed lines since `e63e000`. Checked: the two new sections at the end of Layer 6 (§§6.12–6.13) against what their *Needs:* lines cite; §6.12 against Paškūnas 2016 and 2015 at every locator; §6.13's derivation step by step; all nine new Checks by computation; and the added consumer sentence against the two roadmaps it names. Accepted with no finding. §6.12's statements are what the cited propositions prove at `p = 3`, and §6.13's proof of finiteness from §§2.1–2.3, 5.1, 5.3 and 6.7 is complete. There are three small corrections, none blocking: the added sentence claims that ModpRepresentationsOfGL2OverLocalFields §1.4 uses §6.13, which it does not yet do; §6.12 credits §4.10 to Dospinescu; and, in untouched text, the previous review's note on "general p-adic field" in §0.2 is still open. No format note, and nothing is left for a human to decide.

## C01 — The added consumer sentence says that ModpRepresentationsOfGL2OverLocalFields §1.4 uses §6.13, but §1.4 cites no §6.13

A reader who follows the second added sentence in the downstream reuse contracts (README line 2344), "ModpRepresentationsOfGL2OverLocalFields §1.4 uses §6.13 for the finiteness of `Ext¹` with a fixed central character at every prime", finds no such use. On main (this pull request does not change that roadmap) and at the head of that roadmap's open revision, §1.4 still gets this finiteness from its own declared request to this roadmap and does not cite §6.13. The description's table says the same thing ("§6.13, token kept"). The first added sentence, about AutomorphicCongruences §§3.1, 3.5, 3.7 and 3.8, is accurate: each of those sections cites §6.12 at this head.

There are two ways to fix it. One is to drop the second sentence until §1.4 cites §6.13. The other is to state it as a fact about §6.13: "§6.13 states the finiteness of `Ext¹` with a fixed central character, at every prime, that ModpRepresentationsOfGL2OverLocalFields §1.4 relies on."

## C02 — §6.12 credits §4.10 to Dospinescu, but §4.10 is the Colmez–Dospinescu–Nizioł theorem and Dospinescu's theorem is §4.9

In the route of §6.12 (line 2258), "otherwise from Dospinescu's de Rham extension argument ([§4.10])" links to §4.10. That section's source is CDNKISIN §4.1, Theorem 4.1, which holds at every prime. Dospinescu's theorem is §4.9, which is stated for `p ≥ 5`. The clause that follows, "which needs only `det V̌(Π(κ(n))) = ψε` and `dim Ext¹ … = 3`", is what Paškūnas 2016 says about Dospinescu's argument (proof of Proposition 2.33, p. 22); it does not describe §4.10. The route itself is sound: at `p = 3` the bound comes from §4.10's one-dimensional space of de Rham self-extensions of fixed type, together with the density of `Π(κ(n))^alg`. Only the attribution misleads.

Suggested wording: "otherwise from Dospinescu's de Rham extension argument, which at every prime needs only `det V̌(Π(κ(n))) = ψε` and `dim Ext¹_{G,ψ}(Π(κ(n)), Π(κ(n))) = 3` (Corollaries 2.24 and 2.26); here its all-prime form is the de Rham self-extension bound of [§4.10]."

## C03 — Untouched text: README §0.2, lines 92 and 95, still uses "general p-adic field" without defining it

This is the previous review's small correction, and it has not been made: "potentially semistable periods over general p-adic fields" (line 92) and "Over a general p-adic field construct `D_dif^+(V)`…" (line 95). Many readers take "p-adic field" to mean a finite extension of `ℚ_p`, and under that reading the widening the paragraph intends is lost. The intended class is the one the first paragraph of §0.2 spells out: complete, discretely valued, characteristic zero, with perfect residue field of characteristic `p`. A separate pull request would either name the class at that first paragraph ("… (a p-adic field below)") or replace the two occurrences with "the field `K` of the first paragraph". This change does not touch §0.2.

## Previous findings

- C01 of the previous review (§0.2, "general p-adic field"): not made. It lies in untouched text that this change does not affect, so it appears above as C03. The previous review had no finding and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §6.12 hypothesis: one exclusion at `p = 3` covers both orientations of §5.8 | `(ε *;0 1)⊗χ`, `(1 *;0 ε)⊗χ` at `p = 3` | `(ε *;0 1)⊗ω` reduces to `(ω² *;0 ω) = (1 *;0 ω)` since `ω² = 1` | Both shapes excluded; ratio set `{1, ω}` matches Paškūnas 2016 §2.3's `{1, ω^{±1}}` | none |
| §6.12: `End ρ̄ = k` leaves only the absolutely irreducible case or a nonsplit extension of distinct characters | Nonsplit `(χ *;0 χ)`; `χ₁⊕χ₂`; irreducible but not absolutely irreducible | Dimensions of `End`: 2 (`(a b;0 a)`); 2 or 4; `[𝔽_{q²}:k] = 2` | All fail `End = k`, so Check 2 is true and the dichotomy holds | none |
| §6.12: `P̃` from §5.8(ii) with residual parameter `ρ̄⊗ω⁻¹` | Residual and determinant bookkeeping | `(ρ̄⊗ω⁻¹)(ε) ≡ ρ̄`; determinant `ψε`; central character of `π̄` is `det(ρ̄)ω⁻¹ ≡ ψ` | Consistent with `ψε` lifting `det ρ̄`, so `End(P̃) ≅ R^ψ_ρ̄` | none |
| §6.12(i) against Paškūnas 2016 Prop. 2.28 | `M(Θ) = 0`; `M(Θ) ≠ 0` | Proof on p. 20: `ϖ, x` is a regular sequence, dimension 2; unframed type-ring dimension 2 in §5.10 | Finitely generated, Cohen–Macaulay of dimension 2, `ϖ` regular | none |
| §6.12(ii) against Prop. 2.30 and Paškūnas 2015 Prop. 2.22 | Point `n` in or outside the support | Fibre `dim κ(n)⊗M(Θ) = dim Hom_K(V, Π(κ(n)))`; equals 1 in the support, 0 outside | Support criterion and fibre dimension 1 as stated | none |
| §6.12(iii) against Cor. 2.31, Prop. 2.33 and §5.11's criterion | `d = dim M(Θ)` | §5.11 asks for `Hom_K(V, Π(R_n/n²)) ≤ d`; Prop. 2.33 proves `≤ 2`, with `d = 2` | Reduced and `O`-torsion-free; equals the type ring | none |
| §6.12(iv): local freeness from fibre dimension 1 and faithfulness | `A = k[[x]]`: `M = A`, `A/(x)`, `A⊕A` | Fibre dimensions 1, 1, 2; faithful: yes, no, yes | Only `A` satisfies both, and the annihilator localizes because `M` is finitely generated | none |
| §6.12(iv): freeness at generic points | `R_V` `O`-flat | `ϖ` lies in no associated prime, so the minimal primes lie in `Spec R_V[1/p]` and `M_q = (M_n)_q` is free of rank 1 | Holds as stated | none |
| §6.12(iv): cycle identities against Cor. 2.32 and (27) | `m_σ` taken as multiplicities in `Θ⊗k` | `z₂(R/a) = z₂(M)`; `z₁(R/(a,ϖ)) = z₁(M/ϖ) = Σ m_σ z₁(M(σ))` | Matches the source | none |
| §6.12 Check 3: `μ` the unramified quadratic character over `𝔽₃` | Local Euler characteristic | `h⁰(μ) = 0`, `h²(μ) = h⁰(μω) = 0` (`μω` ramified), `h⁰ − h¹ + h² = −1`, so `h¹ = 1` | A nonsplit `(μ *;0 1)` exists, with ratio `μ ∉ {1, ω}` | none |
| §6.12 Check 4: `w = (0,1)`, `τ = 1`, `V = σ^cr` | `ψ|_I = ε⁰·1`; `σ^cr = 1⊗Sym⁰⊗det⁰` | `m^cr` is 1 at the trivial weight and 0 elsewhere; `z₁ = z₁(M(1))`, nonzero iff `π^K ≠ 0` | True | none |
| §6.12 Check 6: empty type | No point in the support | `M[1/p] = 0`, and `ϖ` is `M`-regular, so `M = 0`, `a = R` and `R_V = 0` | True; the zero ring is reduced | none |
| §6.13(i) | Compact open `H` | `dim E^H ≤ dim π^H + dim π′^H < ∞`; length 2 | Admissible, hence in `Mod^{l.fin}`, which is closed under extensions | none |
| §6.13(ii) and its Check 2 | `O/p²` with trivial action, `p` odd | `Ext_O(1,1) ∋ [O/p²] ≠ 0`, while `Ext_k(1,1) = 0`; a split `O`-extension splits `k`-linearly | Injective and not surjective, as stated | none |
| §6.13(iii) and its Check 1: `π = π′ = 1`, `ζ = 1` | `p` odd; `p = 2` | `Hom((ℤ/2)², k) = 0`; `Hom((ℤ/2)³, k) = k³`, since `ℚ₂^×/(ℚ₂^×)²` has order 8 | Finite at both; Check 1 true | none |
| §6.13(iii): the bound by `n` | `Hom(P_B, π^∨)` | Equals `Hom(P_π, π^∨) = End(π^∨) = k`; the other summands give 0 (§5.3 Check) | `dim Ext¹ ≤ dim Hom(N, π^∨) ≤ n` | none |
| §6.13(iv) | `p = 2`, `k = 𝔽₂`, `k′ = 𝔽₄`, `π = π′ = 1` | The `k`-dimension of `Ext_{k′}` is `2·3 = 6`, so its `k′`-dimension is 3, which is `dim_k` | True | none |
| §6.13 Check 3 | `g = p·I₂`, `p` odd | `v(det g) = v(p²) = 2 ≠ 0` in `k`; the matrix `(1 2;0 1)` is not scalar | No central character; consistent with Check 1 | none |
| Added consumer sentence (C01) | The two named consumers at this head | AutomorphicCongruences §§3.1, 3.5, 3.7, 3.8 cite §6.12; ModpRepresentationsOfGL2OverLocalFields §1.4 cites a request, not §6.13 | Second clause untrue | C01 |
| §6.12 route on the supercuspidal bound (C02) | Sources of §4.9 and §4.10 | §4.9: DOSPINESCU15, `p ≥ 5`; §4.10: CDNKISIN Thm 4.1, every prime | Bound supplied by §4.10; attribution wrong | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.12 | PadicLocalLanglandsForGL2Qp §5.8 | yes | yes | (ii) at `p ≥ 3`, including `p = 3` through Paškūnas 2016 §2.2 |
| §6.12 | PadicLocalLanglandsForGL2Qp §5.11 | yes | yes | Criterion (Thm 2.42) and prescribed-central-character projectivity |
| §6.12 | PadicLocalLanglandsForGL2Qp §5.10 | yes | yes | Normalization `det = ψε` and unframed type quotients |
| §6.12 | PadicLocalLanglandsForGL2Qp §4.2 | yes | yes | (v), with the supercuspidal comparison input as stated |
| §6.12 | PadicLocalLanglandsForGL2Qp §4.3 | yes | yes | Universal unitary completions at every prime |
| §6.12 | PadicLocalLanglandsForGL2Qp §4.4 | yes | yes | Types are unique for `p > 2` |
| §6.12 | PadicLocalLanglandsForGL2Qp §4.10 | yes | yes | All-prime de Rham self-extension bound (see C02) |
| §6.12 | PadicLocalLanglandsForGL2Qp §3.2 | yes | yes | `V̌` on `C_{G,ζ}(O)` |
| §6.12 | PadicLocalLanglandsForGL2Qp §0.4 | yes | yes | Unframed and fixed-determinant rings under `End ρ̄ = k` |
| §6.12 | PadicLocalLanglandsForGL2Qp §0.5 | yes | yes | Module cycles `z_d` |
| §6.13 | PadicLocalLanglandsForGL2Qp §2.1 | yes | yes | Closure under extensions |
| §6.13 | PadicLocalLanglandsForGL2Qp §2.2 | yes | yes | Locally admissible equals locally finite |
| §6.13 | PadicLocalLanglandsForGL2Qp §2.3 | yes | yes | Anti-equivalence with `C_{G,ζ}(O)` |
| §6.13 | PadicLocalLanglandsForGL2Qp §2.7 | yes | yes | Irreducibles are admissible |
| §6.13 | PadicLocalLanglandsForGL2Qp §5.1 | yes | yes | Blocks under `Ext¹` linkage, split after a finite extension of `k` |
| §6.13 | PadicLocalLanglandsForGL2Qp §5.3 | yes | yes | `P_B = ⊕ P_π`; `Hom(P_π, S′) = 0` for `S′ ≇ S` |
| §6.13 | PadicLocalLanglandsForGL2Qp §6.7 | yes | yes | `Z_B` is noetherian, `E_B` is finite over it, and the equivalence that gives `P_B^{⊕n} ↠ N` |

- Source locators checked against the text: the 13 locators of §6.12's source line (PASKUNAS16 Thm 2.22, p. 15; Cors 2.24 and 2.26, p. 18; §2.3 and Prop. 2.27, p. 19; Prop. 2.28, p. 20; Prop. 2.30, p. 21; Cors 2.31–2.32 and Prop. 2.33, p. 22; PASKUNAS15 §2.1, Prop. 2.22, p. 10; Thm 5.2 and Cor. 5.3, pp. 29–30), all at the printed page. Also read: PASKUNAS15 §5's prime-free standing hypothesis (p. 28) and the proof of Thm 4.19 (p. 26), the Steinberg case that the route mentions. Of these, PASKUNAS16 §2.3, Props 2.27, 2.28 and 2.30, Cors 2.31–2.32, and PASKUNAS15 Prop. 2.22 and Thm 5.2 are new to both READMEs. Each source is already in the reference list, and each locator supports the clause it is cited for.
- Cross-roadmap citations resolved: AutomorphicCongruences at this head (§§3.1, 3.5, 3.7, 3.8, the scope table and the supplier subsection all cite §6.12); ModpRepresentationsOfGL2OverLocalFields §1.4 on main and at its open revision (no §6.13). §§6.12–6.13 cite no other roadmap, so no supplier edge is new.
- Record: no heading, layer, item or Lean declaration was removed or retitled; 7 layers at the merge base and at the head. The two new headings sit after §6.10 at the end of Layer 6. The id 6.11 is skipped because it occurs as a token in "Corollaries 6.10–6.11" (line 2125).
- Duplication: on main and in the open heads, no other statement exists of fixed-central-character `Ext¹` finiteness for `GL₂(ℚ_p)` or of the `p = 3` type-module freeness (searched for `M(Θ)`, Proposition 2.33 and finite `Ext¹`). The pinned Tau Ceti has no smooth mod `p` `Ext¹` for `GL₂(ℚ_p)`.
- Seeded sample: only "6.13" lies in changed text, and it is checked above. §§0.4, 3.2 and 4.3 were read as cited inputs of §6.12 and state what it uses. The other sampled targets lie in untouched text that the change does not affect. Downstream use: not rerun (review of a change; no headline statement and no `Suggested.lean` declaration changed).
- Automatic checks: the worker's all passed. Dependency check: `depcheck: 30 roadmaps, 145 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Merge order: this roadmap is at 35, ModpRepresentationsOfGL2OverLocalFields at 287 and AutomorphicCongruences at 408.
- Elaboration of `Suggested.lean` (unchanged by this change): two `sorry` warnings (lines 108 and 147) and nothing else. Its signatures and the one-tactic probe stand as in the previous review.
- Changes outside the folder: none beyond the 18 roadmap folders that the brief names as this pull request's own.
- Pull request's text: the title, the row of the new-units table for this roadmap, the identifier note and the source note for §6.12 were checked against the head; none is contradicted. Nothing is removed or renumbered, and no supplier is added or dropped.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2QpPartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory; nothing shared. The "type modules" of CompletedCohomologyAndLocalGlobalCompatibility are global quaternionic ones. ModpRepresentationsOfGL2OverLocalFields asks this roadmap for the `Ext¹` finiteness and owns none of it, and AutomorphicCongruences asks it for the `p = 3` freeness. No open pull request changes this folder.

Source independence: changed passages only; 9 passages compared with 2 sources (PASKUNAS16 Props 2.27, 2.28, 2.30, 2.33, Cors 2.31–2.32; PASKUNAS15 Prop. 2.22 and the proof of Thm 4.19). None is shared beyond runs that the mathematics forces, of at most 10 words (the support criterion of Prop. 2.30). The largest share is COLMEZ10, with 32 of 141 reference links. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: §6.12 states at `p = 3` the type-module and type-ring results by which Paškūnas (2015, 2016) proves the Breuil–Mézard conjecture for generic `ρ̄`. These feed modularity lifting and Nakamura's zeta morphism (through AutomorphicCongruences). The roadmap builds Colmez's p-adic local Langlands for `GL₂(ℚ_p)` (Colmez 2010). This rests on the README's summary, §§6.1–6.4 and PASKUNAS16 §2.3.

## Not verifiable

- none

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap's folder (so that a review sees every change it approves), run on this folder alone, reports the README changes of sixteen other roadmap folders as changes outside it, although each of those folders belongs to this pull request and is reviewed on its own. The search for backticked Lean names that are declared nowhere reports the name at README line 545, although `Suggested.lean` declares it in the namespace `SmoothTorsion`.

## Source issues

- **Misprint** in PASKUNAS16 at §2.3, definition of a p-adic Hodge type, printed p. 21: the source says a specialization of type `(w, τ, ψ)` has determinant `ψ`; it should be `ψε`, since `R^ψ` fixes determinant `ψε` and `ψ|_I = ε^{a+b−1} det τ`; affects nothing.

## For the human reviewers

- none
