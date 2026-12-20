# Review of CrystallineRepresentationsAndKisinModules (pull request #7290 at adf6ae5)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 187 changed lines since `ead5979`. Every changed passage of the README was read against the supplier sections it now cites (PadicPeriodRings §§7.2–7.3 and SelmerIwasawaCohomology §4.9 as this pull request extends them, PadicHodgeTheory §§3.1–3.3 and 5.3, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.2), and the rank and count formulas of 4.2 (a) were recomputed on `ℤ_p`, `ℤ_p(p − 1)` and `ℤ_2(1)`; no statement is removed or altered, and no finding remains. Accepted; four small corrections, none blocking, all about commentary that the shortened proof routes left out of date. Nothing is left for a human to decide beyond the final approval.

## C01 — The conventions still say that every section carries a "Method of the formal proof" and that sections with a standard reading carry "In standard terms", which the change makes untrue for 1.6, 3.4–3.7 and 4.2

A reader who follows the Conventions looks for those paragraphs and cannot tell which paragraph now describes the formal proof. The paragraph **Origin and method** (line 144) says "Every section that states something carries `*Origin:*` … and `*Method of the formal proof:*`", and the overview (line 42) says that sections with a reading on the standard objects "carry a paragraph **In standard terms**". At this head the method paragraph of 4.2 is deleted, that of 1.6 is cut to an unlabelled paragraph on (b) (line 459), those of 3.6 and 3.7 are relabelled `*Proof route for …:*` (lines 1172 and 1208), and the "In standard terms" paragraphs of 3.4, 3.5, 3.6 and 3.7 are relabelled as proof routes, although the Conventions reserve `*Proof route:*` for a route through the general roadmaps that the formal proof does not contain. In 4.2 the `[ShortProof]` line still names `New.Period.crysCocycles.finrank_eq`, a rank of cocycles, and the sentence that related it to the rank of classes (larger by `rk T − rk T^Γ`) went with the method.

The smallest repair is one of two: keep the label `*Method of the formal proof:*` on the paragraphs of 1.6 (b), 3.6 and 3.7 that still describe the formal proof and give 4.2 one sentence of method (the formal proof computes the rank of the cocycle module `Z_f(T)` of 4.1 (f)); or amend the two sentences of the Conventions to say that a section whose statement is now a supplier's carries a proof route only. The description would also say that the method paragraphs of 1.6 and 4.2 are shortened or removed; it lists the reuse but not this.

## C02 — "Results taken from other roadmaps" does not list the supplier sections the change starts to use

The list is where a reader checks what the roadmap assumes of each supplier, and it now disagrees with the `*Needs:*` lines. PadicHodgeTheory §3.1 (closure of admissible representations, new in the Needs of 3.6), §3.2 (twists and duals of weights, new in 3.4) and §5.3 (Fontaine's recipe, new in 3.7) are absent: the entry at lines 2605–2609 names only §§0.1, 3.3 and 0.3. FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.2 is listed as "used in 7.3" only (line 2611), and 3.4 now needs it. The PadicPeriodRings entry (lines 2597–2601) names regularity and the crystalline predicate but not the two statements this pull request adds there and cites in 1.4, 3.1, 3.5 and 7.2: the comparison `D_cris(V) ≃ D_max(V)` with the injectivity of the maximal comparison map (§7.2) and the maximal-period criterion (§7.3). The SelmerIwasawaCohomology entry (line 2613) names the dimension but not the lattice rank and the count on `T/p^mT` of §4.9 that 4.1 (f) and 4.2 (a) now rest on. Adding these to the existing entries, with the sections that use them, is enough.

## C03 — The Origin of 3.1 still calls the comparison criterion (a) "this roadmap's own formulation"

Line 732 reads "(a) and (b): this roadmap's own formulation: the auxiliary criterion compared with the imported crystalline predicate", and the text of 3.1 (line 760) says that "(a) proves its equivalence with `MaxAdmissible`". After the change the first assertion of (a) is the maximal-period criterion of PadicPeriodRings §7.3, read on `B_max ⊗ T` (line 817), and only the equivalence of potential crystallinity with `PotentiallyMaxAdmissible` is proved here. The Origin would say so: "(a): the maximal-period criterion of PadicPeriodRings §7.3 read on `MaxAdmissible`; the criterion for potential crystallinity is this roadmap's own formulation".

## C04 — The Needs line of 4.2 keeps sections that only the removed method used

The line (1550) lists 1.2, 1.5, 1.6, 2.5 and ArithmeticGaloisDuality §R02.1.2. They entered through the removed method paragraph (the fundamental exact sequence 1.5 (c), the invariants 1.6 (c), ratios of periods 2.5 (a), the Weil-pair action 1.2 (f)) and the removed long exact sequence in the route of (a). The statements and routes that remain use 3.1, 3.4, 3.5, 4.1, PadicHodgeRegulators §1.5, SelmerIwasawaCohomology §4.9 and ArithmeticGaloisDuality §R02.1.3 only, so the line now holds 4.2 behind Layers 1 and 2 for no stated reason. Drop the five entries, or keep them together with a sentence of method as in C01.

## Verified sound

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 (g) | PadicPeriodRings §7.2 | yes, at this head | yes | "For the trivial line this gives `B_max^{G_K}=K₀`"; proved there without this roadmap |
| 3.1 (a) | PadicPeriodRings §7.3 | yes, at this head | yes | criterion for every `ℚ_p`-space `V`, and for `Γ` surjecting onto `G_K`; `j(Γ) = G_{K_Γ}` here |
| 3.1 (b) | PadicPeriodRings §7.3 | yes | yes | scalar extension `D_cris(V⊗_E E′)=D_cris(V)⊗_E E′` and the predicate, no finiteness of `E` |
| 3.4 | PadicHodgeTheory §§0.1, 3.2–3.3 | yes | yes | §3.2: twists add, duals negate, `HT(χ_p)=+1` |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.2 | yes | yes | label `τ = ι⁻¹|_K`, as `γ^{−1}|_K` here |
| 3.5 (c), (d) | PadicPeriodRings §§7.2–7.3 | yes, at this head | yes | finite-dimensional continuous `V`, which is the Conventions' "continuous representation" |
| 3.6 | PadicHodgeTheory §3.1 | yes | yes | subobjects, quotients, tensors, duals of admissible objects for a regular ring |
| 3.7 | PadicHodgeTheory §5.3 | yes | yes | `r_D(w)=w̄∘φ^{−α(w)}`; crystalline iff inertia trivial and `N=0` |
| 4.1 (f) | SelmerIwasawaCohomology §§2.6, 4.9 | yes, §4.9 at this head | yes | `H¹(K,T)` finitely generated, `H¹_f(K,T)[1/p] ≅ H¹_f(K,V)`, saturation |
| 4.2 (a), (d) | SelmerIwasawaCohomology §4.9 | yes, at this head | yes | rank `d + h`, order `p^(md)·#H⁰(K,T/p^mT)`, `V` de Rham |
| 4.2 (b) | PadicHodgeRegulators §1.5 | yes | yes | `dim H¹_f = dim D_dR/Fil⁰ + dim H⁰`, `K/ℚ_p` finite, `V` de Rham |
| 7.2 | PadicPeriodRings §§7.2–7.3 | yes | yes | as 3.1 and 3.5 |
| 7.5 (c) | SelmerIwasawaCohomology §4.9 | yes | yes | as 4.2 |
| 1.4 | PadicPeriodRings §§3.1–3.2, 4.3, 5.1–5.3, 7.1 | yes | yes | `B_dR^+` and its topology, `A_cris` and `log[ε]`, `A_max`, `B_max`, injective `φ`, `B_cris^{G_K}=K₀` |
| 1.6 | PadicPeriodRings §§1.2, 1.6, 1.9 | yes | yes | `C_K^H = closure(K̄^H)`; uniformly bounded traces `R_n`; `H⁰(G_K, C_K(i)) = 0` for `i ≠ 0`, every `K` of the Conventions |
| 3.1 | PadicPeriodRings §§5.1–5.2, 6.1 | yes | yes | carriers `BCris`, `BMax`; `D_cris(V)` and `α_{B,V}` for any `ℚ_p`-linear `V`, also for `Γ` surjecting onto `G_K` |
| 3.1 | ArithmeticGaloisRepresentations §1.5 | yes | yes | continuous `ρ` of a compact group into `GL_n(ℚ̄_ℓ)` has entries in a finite `E`; used at `ℓ = p` |
| 3.4 | PadicPeriodRings §1.2 | yes | yes | `C_K^{G_L} = L` for finite `L`, the case `H = G_L` of the closed-subgroup statement |
| 3.4 | ArithmeticGaloisRepresentations §1.5 | yes | yes | model `V_E` over a finite `E` and its independence up to enlargement, as (i) uses |
| 3.5 | NoncommutativeAndEquivariantIwasawa §F.6.4 | yes | yes | `D_pst(V) = colim_E D_st,E(V)` with its `N`, for potentially semistable `V`, `p = 2` included |
| 3.5 | PadicPeriodRings §§1.1, 5.1–5.3, 5.5, 6.1–6.2, 7.1 | yes | yes | joint continuity of `G_K` on `C_K`; `B_st`, `ker N_p = B_cris`; `D_cris = D_st^{N=0}`; fixed fields `K₀` |
| 3.7 | NoncommutativeAndEquivariantIwasawa §F.6.4 | yes | yes | Weil realization `periodWeilDeligne` for finite residue field; Check on `ℚ_p(r)`: `φ = p^{−r}`, Weil Frobenius `p^r` |
| 4.1 | PadicPeriodRings §§3.2, 5.1–5.3, 6.1, 6.3 | yes | yes | §6.3: jointly continuous action on `B ⊗ V` for finite-dimensional continuous `V`, as the cocycle description uses |
| 4.1 | ProfiniteCohomology §§2.1, 6.2, 6.3 | yes | yes | `B¹`, `H⁰ = M^G`; `cor¹` by a transversal; naturality of `cor` in coefficient maps |
| 4.1 | ArithmeticGaloisDuality §§R02.1.2, R02.1.3, R02.2.3 | yes | yes | long exact sequences of continuous cochains; `H¹(T)⊗ℚ_p = H¹(V)`, `p^nH¹(T) = ker` of reduction; `cor`, `res` for lattices and `V` |
| 4.1 | SelmerIwasawaCohomology §2.5 | yes | yes | forward propagation of a local condition along `T → T/p^mT`, any linear map |
| 4.1 | PadicHodgeRegulators §1.1 | yes | yes | `H¹_f(K,T)` as preimage, functoriality, restriction and corestriction for finite `L/K` |
| 4.1 | ClassFieldTheory §5.1 | yes | yes | finiteness of the cohomology of a finite module; after the change the text of 4.1 reaches it only through SelmerIwasawaCohomology §4.9 (as C04 for 4.2) |
| 4.2 | ArithmeticGaloisDuality §§R02.1.2, R02.1.3 | yes | yes | §R02.1.3: kernel of `H¹(T) → H¹(V)` is the torsion; §R02.1.2 is no longer used by the text (C04) |
| 7.5 | PadicHodgeRegulators §§1.1, 1.5 | yes | yes | as 4.1 and 4.2 (b) |

Adversarial table:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2 (a), order on `T/pT` | `K=ℚ_p`, `T=ℤ_p` and `ℤ_p(p−1)`, `m=1` | no negative jump: `p^0·#𝔽_p = p`; one negative jump `−(p−1)`: `p·p = p²` | agrees with the orders `p`, `p²` stated in 3.1 | none |
| 4.2 (a) at `p=2` | `K=ℚ_2`, `T=ℤ_2(1)`, `m ≥ 1` | `d=1`, `#H⁰(μ_{2^m}) = 2`: order `2^(m+1)`; completed units `ℤ_2 × μ_2` mod `2^m`: `2^m·2` | agrees with the Check of the supplier | none |
| 4.2 (a), rank | `ℤ_p(1)` over `K`; `ℤ_p` | `n·1 + 0 = [K:ℚ_p]`; `0 + 1 = 1 = rk Hom_ur` | agrees (quadratic unramified `K`: 2) | none |
| count behind 4.2 (a) (supplier §4.9) | `M=H¹_f(K,T)`, rank `d+h`, `T=0` | `#M/p^m = p^(m(d+h))·#H¹[p^m]`, `#H¹[p^m] = #H⁰/p^(mh)`: `p^(md)·#H⁰`; `T=0`: `1=1` | sound | none |
| 4.1 (f) | lattice in continuous `V` | image of `M` mod `p^m` is `M/(M ∩ p^m H¹) = M/p^m M` by saturation | route covers the statement | none |
| 3.1 (a) | `V=0`; `T` killed by `p^k`; `ℚ_p(1)` | both sides hold on `0`; `B_max⊗T=0` and rational representation `0`; `t^{−1}⊗e` fixed and spans | criterion consistent with the remark on torsion modules | none |
| 3.1 (a), converse step | `1⊗v = Σ b_i x_i`, `x_i` fixed | `φ⊗1`: `1⊗v = Σ φ(b_i)(φ⊗1)x_i`, `φ(b_i) ∈ B_cris`, `(φ⊗1)x_i ∈ D_cris(V)` | surjectivity of the crystalline map; no surjectivity of `φ` used | none |
| 1.4 (g) | trivial `V=ℚ_p` | `D_cris = K_0`, `φ=σ` bijective, `D_max = B_max^{G_K}`, so `= K_0` | supplier route does not use 1.4 | none |
| 3.5 (c), (d) | `ℚ_p(1)`; a non-crystalline extension of `ℚ_p` by `ℚ_p(1)` | `D_cris = D_max = K_0 t^{−1}`, dim `1 = dim V`; dim `1 < 2`, no spanning | both directions agree | none |
| 3.6 (c), continuous route | `R` finite over `ℤ_p`, `A=R[1/p]` | `Hom_A(V,A) ⊂ V^∨⊗A`, a subobject of a sum of copies of `V^∨`; action `ρ^∨⊗χ^c` | crystalline by closure; route holds | none |
| 3.7 Needs (PadicHodgeTheory §5.3) | Weil pair `(s,m)`; `m=0` | `α(s) = −m`, `r_D(s) = s̄∘φ^{m}`; inertia: `r_D(s)=s̄` | sign agrees with `β_{s,m}` | none |
| 3.4 Needs (labelled weights) | `ℚ_p(1)` | weight `+1`, jump `−1`; dual jump `+1` | agrees with (h) and supplier Check | none |
| 1.6 (a) | `u = v` | every `x ∈ K` fixed by `G_K` is a solution | hypothesis `u ≠ v` needed and present; statement unchanged | none |
| 3.5 Origin (Caruso Theorem 4.3.6) | `μ = 1` | crystalline iff `B_μ`-admissible; `D_μ(V)` of dimension `dim V` in the next paragraph | locator supports the sentence | none |

- Source locators checked against the text: 1 (Caruso2019 line 2663, Theorem 4.3.6, and line 2679, the paragraph after it).
- Supplier sections opened: 30 citations of 10 roadmaps (table above), PadicPeriodRings and SelmerIwasawaCohomology at this head, the others on main.
- Seeded sample: 1.4, 3.7 and 4.2 fall in the change and are covered above; the twelve other sampled sections are untouched and unaffected.
- README at the merge base against the head: 7 layers and every section id kept; no statement, Check or example removed; only origins, method paragraphs, proof routes and Needs lines change.
- Dependency check: `depcheck: 52 roadmaps, 183 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, the targeted build included; `Suggested.lean` is unchanged and declares nothing (its docstring names each headline as not statable), so no one-tactic probe applies.
- Citing roadmaps: SelmerBoundsForAnticyclotomicTwists cites §§1.3, 3.1, 3.7, 4.1 (e) of this roadmap; all ids kept.
- Pull request text: each of the five bullets of the description matches the head; the omission is in C01.

Overlap check: read PadicPeriodRings, SelmerIwasawaCohomology (both changed by this pull request), SelmerBoundsForAnticyclotomicTwists and BreuilKisinModules; the maximal-period criterion and `D_cris ≃ D_max` are owned by PadicPeriodRings §§7.2–7.3, the lattice rank and count by SelmerIwasawaCohomology §4.9, and this roadmap cites both; nothing else shared.

Source independence: changed passages only; 6 changed passages compared with 1 source (Caruso2019), none shared; arrangement not compared, the diff adding, removing or reordering no layer.

Research link: the roadmap states the p-adic Hodge theory used by the formal proof it calls [ShortProof], against Fontaine (1994), Bloch–Kato (1990), Colmez (1998) and Kisin (2006); the change moves its standard comparisons to the general roadmaps. Rests on the README's opening and References.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's References give them: Fontaine, Astérisque 223 (1994); Bloch–Kato, Grothendieck Festschrift I (1990); Colmez, Ann. of Math. 148 (1998); Kisin, Progr. Math. 253 (2006). Venues not re-verified in this review of the change.

## Not verifiable

- Bloch–Kato, Corollary 3.8.4: not in the sources cache; the rank formula was checked through PadicHodgeRegulators §1.5 and on examples only.
- ArithmeticGaloisDuality §R02.1.3, the description of the torsion of `H¹(K,T)` as the image of `H⁰(K,V/T)`: the citation is unchanged from main and was not reopened beyond its first statement.
- Elaboration was not rerun here: the Lean file is unchanged since the merge base and the worker's targeted build passed.

## Source issues

- none

## For the human reviewers

- none
