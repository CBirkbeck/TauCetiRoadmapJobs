# Review of QuantumGroupsAtRootsOfUnity (pull request #10235 at 325f35b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `86d392c`. I checked the corrected coset decomposition in §1.7, the two new supplier citations in §§1.4 and 2.1 (and in the Dependencies of Layers 1 and 2 and in Milestone A), the untouched sections that cite 1.7, the fingerprint record and the description. Accepted: the direct-sum statement is correct, and the product statement it replaces is false whenever `X/ℤΦ` is infinite. Both cited sections exist on main and state what is used. There is one small correction (a Scope sentence that the new citation of QuantumEnvelopingAlgebras 6.1 now contradicts), no format notes, and nothing for a human to decide.

## C01 — The Scope paragraph still lists only 5.1, 5.3 and 7.1 as the parts of QuantumEnvelopingAlgebras Layers 5–7 that this roadmap uses, and the new citations of 6.1 contradict it

This change adds QuantumEnvelopingAlgebras 6.1 to the *Needs:* line of §1.4 (line 395), to the Dependencies of Layer 1 (line 702) and to Milestone A (line 99). But the Scope and ownership bullet on the quantum group (lines 2073–2074) still says that of QuantumEnvelopingAlgebras Layers 5–7 "only 5.1, 5.3 and the weight laws of 7.1 are consumed". A reader who plans from the Scope section would leave out a section that Layer 1 now depends on. Its claim that quantum Frobenius, the Steinberg theorem and contraction are not used remains true, because §1.4 uses only the simple heads `L_ζ(λ)` of that section. A fix would be to change the list to "only 5.1, 5.3, the simple heads `L_ζ(λ)` of 6.1 (for the comparison in 1.4) and the weight laws of 7.1 are consumed".

## Previous findings

The previous review raised no finding. It had one small correction:

- C01 (untouched text: §§1.4 and 2.1 omit supplier sections from their *Needs:* lines). Repaired. §1.4's line now reads "*Needs:* 1.3; QuantumEnvelopingAlgebras 6.1; …" (line 395), and §2.1's line reads "QuantumEnvelopingAlgebras §§1.2, 1.4, 2.2, 3.1, 5.3" (line 725). The same two sections were added to the Dependencies of Layers 1 and 2 (lines 702 and 762), and 6.1 was added to Milestone A (line 99).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.7: `Rep_q(G)` is the direct sum of the `Rep_q(G)_c` | `GL₂`; torus `X = ℤ`; `SL₂`; `PGL₂` | `X/ℤΦ`: `ℤ` by `(a,b) ↦ a+b`; `ℤ`; `ℤ/2`; `0`. The product object `(D^⊗d)_(d∈ℤ)` for `GL₂` has infinite length, so no finite-dimensional module gives it | direct sum true; product false exactly when `X/ℤΦ` is infinite | none |
| 1.7: `Hom`, `Ext` vanish across summands | `GL₂`, `M = Δ(ε₁)` (coset 1), `N = k` (coset 0) | An extension `E` has weights in two cosets, and the `Eᵢ^(n)1_λ`, `Fᵢ^(n)1_λ` preserve cosets, so `E = E_0 ⊕ E_1` splits; `Ext¹ = 0` | holds | none |
| 1.7: `Rep_q(G')_X` is a direct sum of coset summands | `PGL₂ → SL₂`, `α ↦ 2ω`; `GL₂ ⊂ ℤω ⊕ ℤζ` | `ι(X) = 2ℤω`, one coset of `ℤα'`; `X(GL₂) = {n ≡ c mod 2}`, a union of cosets (`ι(ℤΦ) = ℤΦ'`) | holds; agrees with the Checks at lines 522–530 | none |
| 1.7: reduction to `G_sc`, statement per coset summand | `GL₂`: `Δ(ε₁)` is `Δ(ω)` in degree 1, `D` the unit in degree 2 | `Rep_q(G̃)` = finitely supported `X̄`-graded objects: this is the direct sum, not the product | consistent with the new first bullet | none |
| 1.4: `L(λ)` is QuantumEnvelopingAlgebras 6.1's `L_ζ(λ)` | `SL₂`, `ℓ = 3`, `λ = 3ω` (that section's Check) | `Δ(3)` has dimension 4 and weights `±3, ±1`. Its head `L(3) = Fr^*L(1)` has dimension 2 on both sides | agrees | none |
| 2.1: integrality through the root vectors of QuantumEnvelopingAlgebras §2.2 | `SL₂`; `A₂` with word `121` | `c₁ = q − q⁻¹` agrees with the normalisation `Θ_(αᵢ) = (qᵢ − qᵢ⁻¹)Fᵢ ⊗ Eᵢ`. `β = α₁, α₁+α₂, α₂`. `E_β^(n) ∈ U_A` because §3.1 makes `U_A` stable under every `Tᵢ` | holds; §3.1 is already cited | none |
| C01: Scope list of QuantumEnvelopingAlgebras Layers 5–7 | the sections cited in the Needs lines | The Scope sentence lists 5.1, 5.3 and 7.1; the Needs and Dependencies lines cite 5.1, 5.3, 6.1 and 7.1 | the Scope sentence omits 6.1 | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | QuantumEnvelopingAlgebras 6.1 | yes | yes | `L_ζ(λ)` is the unique simple quotient of `Δ_ζ(λ) = R ⊗ V_A(λ)`; 1.4's `L(λ)`, the image of `Δ(λ) → ∇(λ)`, is the simple head of `Δ(λ) = k ⊗_A V_A(λ)` |
| 1.7 | QuantumEnvelopingAlgebras §0.1 | yes | yes | last API bullet: maps `X' → X`, `Y → Y'` respecting roots, coroots, pairing are maps of data; 1.7 states its own hypotheses on `ι` |
| 1.7 | QuantumEnvelopingAlgebras §5.3 | yes | yes | presentation of `R U̇_A` for every `A`-algebra `R`: generators from `R U^±` (no `X`), relations in `αᵢ` and `[⟨λ,hᵢ⟩+a+b choose t]ᵢ` only |
| 2.1 | QuantumEnvelopingAlgebras §2.2 | yes | yes | `E_β`, `F_β` via `Tᵢ` along a reduced word of `w₀`, with divided powers in `v_β`, each positive root once |
| 2.1 | KacMoodyPartII §0.1 | yes | yes | constructs Lusztig's `ψ` over `ℚ(v)` (`Eᵢ, Fᵢ` fixed, `K_y ↦ K_(−y)`, `v ↦ v⁻¹`, Conventions) as a ring involution |
| 2.1 | KacMoodyPartII §7.5 | yes | yes | unique `Θ^L` with `Θ₀ = 1⊗1`, `Δ(u)Θ^L = Θ^LΔ̄(u)`, `Θ^L(ψ⊗ψ)(Θ^L) = 1`, any symmetrizable datum; so `Θ = (Θ^L)⁻¹` has `ΘΔ = Δ̄Θ` |
| Layer 1 Dependencies | QuantumEnvelopingAlgebras 6.1 | yes | yes | as for 1.4 |
| Layer 2 Dependencies | QuantumEnvelopingAlgebras §2.2 | yes | yes | as for 2.1 |
| Milestone A | QuantumEnvelopingAlgebras 6.1 | yes | yes | as for 1.4; the root vectors of §2.2 were already covered by "Layers 0–4" |

- Supplier citations: 5 citations of 2 sections, resolved on main `085f7d1` (QuantumEnvelopingAlgebras README, §§2.2 and 6.1). QuantumEnvelopingAlgebras §6.1 needs that roadmap's Layers 4–5 and 0.3. Layer 1 already needs all of them: 4.1 in 1.3, 4.2 in 1.8, and Layer 5 through §7.1 in 1.1. So the new edge adds only §6.1 itself to Layer 1's suppliers. The table also has rows for the unchanged citations of the changed sections 1.7 and 2.1 (QuantumEnvelopingAlgebras §§0.1 and 5.3; KacMoodyPartII §§0.1 and 7.5), resolved on the same main.
- Seeded sample: 1.7 and 2.1 lie in changed text. 7.3 and 10.7 cite 1.7, but they use it only for simple factors (7.3, through 9.5) or for a single coset (10.7, `SL₂ → PGL₂`), so they are unaffected. The other eleven sampled targets lie in untouched, unaffected text and were not re-read. The change adds or alters no source locator.
- Automatic checks: all passed at this head and none was set aside. Dependency check rerun: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 86d392c87988 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` is unchanged since the merge base and exits 0 with 19 warnings, all `declaration uses sorry`. No declaration changed, so the signature and one-tactic probes were not repeated.
- Fingerprints: all 80 transitions are recorded as editorial, and the check reads each as the record does. Five units have their own text changed: Layer 1, 1.4, 1.7, Layer 2 and 2.1. The rest change only through Milestone A. Layer 1, 1.4, Layer 2 and 2.1 changed only their *Needs:* or Dependencies lines. In 1.7 the new conclusion follows from the old one, and the old one is false for `GL₂`, so no completion can carry over to an unproved statement. Editorial is right for all of them.
- Pull-request text: each sentence of the description was checked against the diff. "factor" becomes "summand" three times: once inside the rewritten bullet and in the two later phrases the description names. No section, heading or Lean declaration is removed, and no supplier roadmap is added. `core = true` is present.
- Overlaps: #6828 conflicts with main itself in this README. Its hunks (new 10.8–10.9, the Layer 10 Dependencies, the scope and the supplier contracts) touch none of this change's lines, so the order it needs is the same whether or not this change merges. #6810 merges cleanly. No cited id is dropped.
- Filed text: none found.

Downstream use: the reduction of statements about `Rep_q(G)` to `G_sc` (1.7, used by 4.1, 7.1, 9.3, 9.5, 10.3), 3 clauses: decomposition of every module into finitely many coset components → 1.7, first bullet; identification of blocks along `ι` → 1.7, second bullet, with QuantumEnvelopingAlgebras §§0.1 and 5.3; `G̃ = G_sc` times a torus with finitely supported graded objects → 1.7, fourth bullet.

Overlap check: read the scopes of TemperleyLieb, SpidersAndWebs, KacMoodyPartII and QuantumEnvelopingAlgebras, and searched the roadmaps on main and the open heads for the coset decomposition of `Rep_q(G)`. Only this roadmap states it. The two newly cited objects, root vectors and `L_ζ(λ)`, are owned by QuantumEnvelopingAlgebras §§2.2 and 6.1, and this roadmap cites them. Nothing is shared.

Source independence: changed passages only. Five passages compared (the three edited bullets of 1.7 and the two edited *Needs:* lines) against their cited supplier sections. They cite no external source, and I found no copied wording or reused material. No layer is added, removed or reordered, so the arrangement comparison of earlier reviews stands.

Research link: Layers 8–9 are the tilting-module construction of fusion categories of Andersen 1992 and Andersen–Paradowski 1995, with Sawin 2006's bound. Layer 7 is Andersen 2003's strong linkage principle. This rests on the README's Summary and References.

Scope: mainstream mathematics — headline targets stated in Andersen, Comm. Math. Phys. 149 (1992); Sawin, J. Knot Theory Ramifications 15 (2006); Andersen, J. Algebra 260 (2003), these three venues verified by Crossref DOI records; also Andersen–Paradowski, Comm. Math. Phys. 169 (1995) and Lusztig, Birkhäuser 1993. The change adds no target.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
