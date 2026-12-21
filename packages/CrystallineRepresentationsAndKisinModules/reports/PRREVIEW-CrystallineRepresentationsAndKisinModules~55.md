# Review of CrystallineRepresentationsAndKisinModules (pull request #7290 at 56452b5)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 87 lines changed since `adf6ae5`. The four small corrections of the previous review are all repaired, and the new citations of 3.1 and 4.2 (the rational Bloch–Kato condition and its dimension formula, now taken from NoncommutativeAndEquivariantIwasawa §F.6, with propagation from SelmerIwasawaCohomology §4.9) were read against those sections at this head and state what is used; no statement of the roadmap changes and no finding remains. Accepted; one small correction, not blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The opening overview still names SelmerIwasawaCohomology and PadicHodgeRegulators as the reference for the Bloch–Kato condition, while 3.1 now takes it from NoncommutativeAndEquivariantIwasawa §F.6

A reader who goes from the overview to find where `H¹_f(K, V)` is defined is sent to two roadmaps, neither of which defines it for this text any more. The second paragraph of the overview (line 15) reads "the Bloch–Kato condition `H¹_f` (SelmerIwasawaCohomology, PadicHodgeRegulators)"; at this head the definition in 3.1 (line 783) and the entry of "Results taken from other roadmaps" (line 2633) give the rational condition to NoncommutativeAndEquivariantIwasawa §F.6, with SelmerIwasawaCohomology §4.9 for its propagation to `T` and `V/T`, and PadicHodgeRegulators §1.1 only for the comparison in 4.1 and 7.5. Adding NoncommutativeAndEquivariantIwasawa to the parenthesis is enough.

## Previous findings

- C01 — repaired: the labels `*Method of the formal proof:*` (1.6, 3.6, 3.7) and `**In standard terms.**` (3.4, 3.5, 3.6, 3.7) stand again; 4.2 has "[ShortProof] computes the rank of the cocycle module `Z_f(T)` of 4.1 (f)".
- C02 — repaired: the supplier list names PadicPeriodRings §§7.2, 7.3, PadicHodgeTheory §§3.1, 3.2, 5.3, §R07.P7.2 "(used in 3.4, 7.3)" and the lattice rank and count of SelmerIwasawaCohomology §4.9.
- C03 — repaired: "In (a), the crystalline criterion is PadicPeriodRings §7.3's maximal-period criterion read on `MaxAdmissible`. The uniform finite-extension criterion for potential crystallinity and the auxiliary filter formulation in (b) belong to this roadmap."
- C04 — repaired: "*Needs:* 3.1, 3.4, 3.5, 4.1; NoncommutativeAndEquivariantIwasawa §F.6 (rational dimension); SelmerIwasawaCohomology §4.9 …; ArithmeticGaloisDuality §R02.1.3".

## Verified sound

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | NoncommutativeAndEquivariantIwasawa §F.6 | yes, at this head | yes | `blochKatoF K V = ker(H¹(K,V) → H¹(K,B_cris⊗V))` in continuous cohomology, every continuous finite-dimensional `V`, general `K`; the object 3.1 defined before |
| 3.1 | SelmerIwasawaCohomology §4.9 | yes, at this head | yes | condition on `T` by inverse image, on `W = V/T` by image, for the general `K` of §F.6 |
| 3.1 | PadicPeriodRings §§5.1–5.2, 6.1, 7.2–7.3 | yes | yes | unchanged since the previous review; §7.3 criterion and scalar extension as the new Origin says |
| 3.1 | ArithmeticGaloisRepresentations §1.5 | yes | yes | unchanged |
| 4.2 (b) | NoncommutativeAndEquivariantIwasawa §F.6 | yes, at this head | yes | "Rational dimension over a finite base": `dim H¹_f = dim t_V + dim H⁰`, finite `K/ℚ_p`, de Rham `V`, `p = 2` included |
| 4.2 (a), (c), (d) | SelmerIwasawaCohomology §4.9 | yes, at this head | yes | rank `d + h`, order `p^(md)·#H⁰`; Check `H¹_f(ℚ_p) = H¹_ur` for (c) |
| 4.2 (b) | ArithmeticGaloisDuality §R02.1.3 | yes | yes | kernel of `H¹(T) → H¹(V)` is the torsion; unchanged |
| 7.5 | SelmerIwasawaCohomology §4.9 | yes, at this head | yes | the condition on `T` and `W` and its rank, as 4.2 |
| 7.5 | PadicHodgeRegulators §1.1 | yes | yes | `H¹_e`, `H¹_f`, `H¹_g` for the comparison; §1.5 dropped from the Needs, and the text of 7.5 no longer uses it (the rank formula goes through 4.2) |
| 1.6 | PadicPeriodRings §§1.2, 1.6, 1.9 | yes | yes | `C_K^H = closure(K̄^H)` for closed `H`; normalized traces `R_n`; `H⁰(G_K, C_K(i)) = 0` for `i ≠ 0`, every `K` of the Conventions; Needs line unchanged |
| 3.4 | PadicPeriodRings §1.2 | yes | yes | `C_K^{G_L} = L` for finite `L`, the case `H = G_L` of the closed-subgroup statement |
| 3.4 | PadicHodgeTheory §§0.1, 3.2–3.3 | yes | yes | Tate–Sen descent; §3.2 sign dictionary (twists add, duals negate, `HT(χ_p) = +1`); §3.3 Hodge–Tate fixed spaces and finite-extension invariance |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.2 | yes | yes | label `τ = ι⁻¹|_K` and the `τ`-factor of the Sen operator, as `γ⁻¹|_K` here |
| 3.4 | ArithmeticGaloisRepresentations §1.5 | yes | yes | model `V_E` over a finite `E` for a compact group, independent up to enlargement; used at `ℓ = p` |
| 3.5 | NoncommutativeAndEquivariantIwasawa §F.6.4 | yes, at this head | yes | `D_pst(V)` with `φ`, `N` and the discrete `G_K`-action, for potentially semistable `V`, every p-adic `K`, `p = 2` included |
| 3.5 | PadicPeriodRings §§1.1, 5.1–5.3, 5.5, 6.1–6.2, 7.1–7.3 | yes, at this head | yes | `B_cris`, `B_max`, injective Frobenius, `B_st` with `ker N = B_cris`; fixed fields `K₀`; §7.2 regularity and dimension bound, §7.3 predicates for finite-dimensional continuous `V` |
| 3.6 | PadicHodgeTheory §3.1 | yes | yes | subobjects, quotients, tensors and duals of `B`-admissible objects for a regular period ring; the new "In standard terms" sentence says this |
| 3.7 | PadicHodgeTheory §5.3 | yes | yes | `r_D(w) = w̄∘φ^(−α(w))` with `α` the arithmetic Frobenius exponent; finite residue field, as 3.7 assumes |
| 3.7 | NoncommutativeAndEquivariantIwasawa §F.6.4 | yes, at this head | yes | Weil realization for finite residue field; Check on `ℚ_p(r)`: `φ = p^(−r)`, Weil Frobenius `p^r` |

Adversarial table:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2, method sentence (rank of `Z_f(T)`) | `K=ℚ_p`: `T=ℤ_p`; `T=ℤ_p(1)` | `B¹ ≅ T/T^Γ`: `ℤ_p`: `1 + (1−1) = 1` (unramified homomorphisms); `ℤ_p(1)`: `1 + (1−0) = 2` | `rk Z_f = rk H¹_f + rk T − rk T^Γ` holds | none |
| 4.2 (b) through §F.6 | all jumps positive; `ℚ_p(−1)` over `ℚ_p`; `ℚ_p` (jump 0, excluded) | `t_V = 0`, `H⁰ = 0`: `dim H¹_f = 0 + 0`; trivial: `0 + 1 = 1 ≠ 0` | vanishing follows; hypothesis needed and present | none |
| 3.1, imported `H¹_f(K,V)` | `V = 0`; `ℚ_p`, `ℚ_p(1)` over `ℚ_p` | `0`; dims `1` and `1` by the Checks of §F.6, as 4.2 (a) gives (`0+1`, `1+0`) | same object as the kernel 3.1 wrote before | none |
| 1.6, new "In standard terms" on (c) | `S = 0`, `j(Γ) = G_K` | fixed `x` has `x − a = 0`, `a ∈ K`: `B_dR^{G_K} = K` | sentence true | none |
| 3.6, new "In standard terms" | (a) injective family, (b) surjection from a tensor, (c) twisted dual | subobject, quotient of tensor, dual twisted by `χ^c` (crystalline line) | matches the closure of PadicHodgeTheory §3.1 | none |

The rows for untouched statements stand as in the previous review, of `adf6ae5`.

- Supplier sections opened: 19 citations of 8 roadmaps (table above), one row for each roadmap cited on the Needs line of each changed section (1.6, 3.1, 3.4–3.7, 4.2, 7.5), NoncommutativeAndEquivariantIwasawa §F.6 and SelmerIwasawaCohomology §4.9 at this head.
- Source locators: none in the changed passages; no sampled section (1.3, 1.4, 2.2–2.4, 3.2, 4.1, 4.3, 4.5, 5.6, 6.1, 6.2, 7.1, 7.3, 7.6) falls in this change.
- Layers and ids: no heading added or removed; the changes are labels, origins, one definition replaced by its import, Needs lines and the supplier list.
- Fingerprint record: the 11 units of this folder are recorded editorial and read so; 3.1 and 4.2 compared with the base, statements unchanged (3.1 imports the same kernel it defined).
- Dependency check: `depcheck: 55 roadmaps, 194 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, the targeted build included; `Suggested.lean` is unchanged and declares nothing, so no one-tactic probe applies.
- Pull request text: title and the five bullets of the description match the head, including the sentence on the cocycle rank in §4.2; no change outside the pull request's own folders.

Overlap check: read PadicPeriodRings, SelmerIwasawaCohomology, NoncommutativeAndEquivariantIwasawa (all changed by this pull request), SelmerBoundsForAnticyclotomicTwists and BreuilKisinModules; the rational `H¹_f(K,V)` and its dimension are owned by NoncommutativeAndEquivariantIwasawa §F.6, the lattice rank and count by SelmerIwasawaCohomology §4.9, and this roadmap cites both; nothing else shared.

Source independence: changed passages only; 5 changed passages compared with the cached sources (Caruso2019), none shared, the change citing no source; arrangement not compared, the diff adding, removing or reordering no layer.

Research link: the roadmap states the p-adic Hodge theory used by the formal proof it calls [ShortProof], against Fontaine (1994), Bloch–Kato (1990), Colmez (1998) and Kisin (2006); the change moves its standard comparisons to the general roadmaps. Rests on the README's opening and References.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's References give them: Fontaine, Astérisque 223 (1994); Bloch–Kato, Grothendieck Festschrift I (1990); Colmez, Ann. of Math. 148 (1998); Kisin, Progr. Math. 253 (2006). Venues not re-verified in this review of the change.

## Not verifiable

- Bloch–Kato, Corollary 3.8.4 and equation (3.8.5): not in the sources cache; the dimension formula was checked through NoncommutativeAndEquivariantIwasawa §F.6 and on examples only.
- Elaboration was not rerun here: the Lean file is unchanged since the merge base and the worker's targeted build passed.

## Source issues

- none

## For the human reviewers

- none
