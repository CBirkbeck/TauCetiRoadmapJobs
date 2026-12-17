# Review of PhiGammaModulesAndIwasawaCohomology (pull request #6704 at e6904e6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 269 changed lines since `2eed295`. The repairs made since the previous review were read in full: the new route of §6.4 (2) was checked step by step against Berger 2004 (Lemme I.3.2, Propositions II.3.1, III.1.2, III.2.1, III.2.2), the wider base of §§6.5–6.6 against Berger and Wach 1996, and the changed supplier contracts against the suppliers on `main`; every Check of §§6.4–6.6 was recomputed. No finding remains, and the earlier ownership finding is settled by the citations WachLatticesOverTheCyclotomicTower now carries at this head. Accepted; three small corrections and three format notes, none blocking, and one fact for the human reviewers.

## C01 — In the route of §6.4, `θ∘φ^{−s}` is called `F_s`-linear, but against the identification of the quotient with `F_s` by evaluation it is semilinear over `F`

The opening of §6.4 identifies `B_F^+/φ^{s−1}(q)` with `F_s` by evaluation at `ζ_{p^s} − 1`, which is `F`-linear. The route (line 2723) then says that `θ∘φ^{−s}` embeds `N(V)/φ^{s−1}(q)N(V)` "`F_s`-linearly". On a series `Σ a_nπ^n` with `a_n ∈ F`, `θ∘φ^{−s}` gives `Σ σ^{−s}(a_n)(ζ_{p^s} − 1)^n`, with `σ` the Witt Frobenius of `F`: the embedding is linear over the field `B_F^+/φ^{s−1}(q)` and `σ^{−s}`-semilinear over `F` for the evaluation structure. It is linear only when `k = 𝔽_p`. An implementer who writes the map as an `F_s`-linear one over a general `F` gets a statement that does not typecheck against the evaluation.

The count is not affected: a map semilinear for an automorphism of `F_s` that fixes `ζ_{p^s}` carries the `χ^{−b}`-eigenspace of `Γ_s` injectively into the `χ^{−b}`-eigenspace, and dimensions are preserved. Writing "linearly over `B_F^+/φ^{s−1}(q)` (so `σ^{−s}`-semilinearly over `F`)" would make the sentence exact.

## C02 — The heading of §6.0 changes its words and the old anchor is not kept

"6.0 Wach modules and filtered crystalline reduction" becomes "6.0 Wach modules" (line 2493). Nothing links to the old anchor on `main` or in the pull request's folders, so nothing breaks today. A line `<a id="60-wach-modules-and-filtered-crystalline-reduction"></a>` before the heading would keep it. Carried from the previous review.

## C03 — The description says this roadmap's text is that of #3027 and leaves out its changes outside Layer 6

The sentence "The text is carried unchanged from #3027, except in ten roadmaps" lists ten roadmaps without this one. At this head the README differs from the one at the head of #3027 in 58 lines: the route of §6.4 (2) that computes the exponents, with PadicPeriodRings §§1.1–1.9 on its Needs line; §§6.5–6.6 stated for `F = W(k)[1/p]` with `k` perfect; §6.4b with the identification of the rings; and the contracts for coherent sheaves.

The bullet for this roadmap also omits three changes against `main`:
- the Needs lines of §§1.1a and 7.7 now take coherent sheaves from AdicSpacesPartIII §§R3.2–R3.4;
- the contract "From analytic roadmaps" now takes proper GAGA from AdicSpacesPartIII §R3.7 instead of a RigidAnalyticGeometry §8.4 that `main` does not have;
- the Tau Ceti contract names `LinearMap.dualTransferEquiv`, `LinearMap.dualTransferEquiv_apply` and `Algebra.isPerfPair_mul_compr₂_trace` in place of `Module.Dual.traceCompEquiv`.

"Except in eleven roadmaps", with one sentence for this one naming these differences, would be right.

## N01 — The References entry for Berger-Wach-2004 does not list Lemme I.3.2 and Proposition III.1.2, which the new route of §6.4 cites

## N02 — The reference key Berger-Wach-2004 names Wach, although Berger wrote the paper alone

With the Wach-1996 entry beside it, a reader may take the 2004 paper for joint work. Carried from the previous review; a matter of taste.

## N03 — The Layer 6 bullet of the docstring of `Suggested.lean` names the existence, good-basis and Iwasawa-interface theorems but not the open-disc comparison and the crystallinity criterion

The overview now presents both as results of Layer 6. They need the same absent carriers (the Wach lattices and the étale module `D(T)` over `O_E⊗A_F`), so one added clause would say why they are not stated.

## Previous findings

- R01 — not repaired: deferred (D01); see Deferred findings below, where it is resolved.
- C01 (§§6.5–6.6 only for finite unramified `F`): repaired. Line 2689: "for `F=W(k)[1/p]` with `k` perfect as there".
- C02 (the route of §6.4 (2) omitted the eigenvalue computation and Sen theory): repaired. Lines 2718–2727 compute the exponents inside the route, and the Needs line adds "PadicPeriodRings §§1.1–1.9 (Tate–Sen)". C01 above is a slip in that new text.
- C03 (§6.4b true by definition): repaired. §6.4b now states the identification of `E⊗B_F^+` and `E⊗B_rig,F^+` with the rings of §6.2 "compatibly with `φ` and `Γ`", and the count of the weights.
- C04 (bare "§3.3", "§1.9" in §6.5): repaired. Both read "PadicPeriodRings §3.3", "PadicPeriodRings §1.9".
- C05 (coherent-sheaf contracts): repaired. Line 911 "AdicSpacesPartIII §§R3.2–R3.4 for §1.1a"; lines 3530–3531 "§§R3.2–R3.3 supply Kiehl's theorem, coherent sheaves with their affinoid equivalence".
- C06 (the §6.0 anchor): not repaired; it is C02 above.
- C07 (description omits changes): not repaired; it is C03 above.
- N01 (section numbers in the overview): repaired. "Layer 6 also compares Wach modules with `D_cris` over the open disc".
- N02 (reference key): not repaired; N02 above.
- N03 (§6.2 in parentheses of §6.4): repaired. Both parentheses moved to §6.4b.

## Deferred findings

- D01 — resolved: WachLatticesOverTheCyclotomicTower at this head cites §6.4 in 6.4 (6) and §6.6 in the route of 6.4 (8), lists both on its Needs line, and owns only the labelled criterion.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.4 opening: `t = π∏_{s≥1}φ^{s−1}(q)/p` | `p = 2`; general `s` | `φ^{s−1}(q)` vanishes simply at primitive `ζ_{p^s}−1`, value `p` at `π=0`; `p=2`: `q = π+2`, zero `−2 = ζ_2−1` | holds (Exemple I.3.3) | none |
| §6.4 route: form of a `Γ_F`-stable divisor | Lemme I.3.2, Prop. II.3.1 | generator `π^{j_0}∏(φ^{n−1}(q)/p)^{j_n}`; inclusion of modules gives `j_n ≥ 0` | matches source | none |
| §6.4 route: eigenvalue at `ζ_{p^s}−1` with unknown exponents | `u=(1+π)^{p^s}−1`, `v=(1+π)^{p^{s−1}}−1`, `γ∈Γ_s` | `γ(u)=(1+u)^χ−1≈χu`, so `u/γ(u)→χ^{−1}`; `v→ζ_p−1`, `γ(v)→ζ_p^χ−1=ζ_p−1`; ratio `χ^{−β}` | holds (Prop. III.2.2, p. 18) | none |
| §6.4 route: the count | `⊕_j F̂_∞(−r_j)`, character `χ^{−b}` | `F̂_∞(b−r_j)^{Γ_s}` is `F_s` if `r_j=b`, `0` otherwise (Tate); injection gives `#{β=b} ≤ #{r=b}`; both sum to `m`; equality | holds; differs from Berger's maximal-subspace argument (III.1.2) and is sound | none |
| §6.4 route: linearity of `θ∘φ^{−s}` | `Σa_nπ^n`, `a_n∈F`, `k≠𝔽_p` | evaluation: `Σa_n(ζ−1)^n`; `θ∘φ^{−s}`: `Σσ^{−s}(a_n)(ζ−1)^n` | semilinear over `F`; count unaffected | C01 |
| §6.4 (1) | `V=ℚ_p(−1)`, `d=te_{−1}` | `γ(t)=χt`, `γ(e_{−1})=χ^{−1}e_{−1}`: `d` invariant; `φ(d)=p·d`; `d=(t/π)·πe_{−1}` | holds (Prop. II.2.1) | none |
| §6.4 (2) | `V=E`; `ℚ_p(−1)` | divisors `1`; `t/π` with exponent `1` = weight `1` | holds (Prop. III.2.1) | none |
| §6.4b | `F=ℚ_p`, `E`-basis `ε_i` | `Σ(Σ_i a_{n,i}ε_i)π^n` converges on the disc iff each `Σa_{n,i}π^n` does; each `E`-weight `s_i` counted `[E:ℚ_p]` times over `ℚ_p` | holds | none |
| §6.5, general `F` | `V=E`; `ℚ_p(−1)`, `s=1`, `p=2` | trivial action; `γ(π)/π` at `ζ_p−1` is `1`; `p=2`: `((−1)^χ−1)/(−2)=1`; eigenvalue `χ^{−1}`, wrong sign gives `χ` | holds; Berger assumes `k` perfect | none |
| §6.6, general `F` | Wach p. 380, Remarque a) p. 381 | standing hypothesis: residue field perfect, `K ⊂ K_{0,∞}`; `F=K_0` qualifies | holds | none |
| §6.6 Check, `Γ` condition | `N=πO_E[[π]]`, `χ(γ)=1+p` | `φ^*N=qN`, `h=1`; `(γ−1)π=(1+π)((1+π)^p−1)=pπ+⋯`, coefficient of `π` is `p≠0`, not in `π²O_E[[π]]` | true, discriminating | none |
| §6.6 Check `ℤ_p(−1)` | `N=πe_{−1}ℤ_p[[π]]` | `φ(n)=qn`; `(γ(π)/π)χ^{−1}≡1` mod `π`; weight `1∈[0,1]` | holds | none |
| Contract: proper GAGA | RigidAnalyticGeometry, AdicSpacesPartIII on `main` | RigidAnalyticGeometry has §§8.1–8.3 only and maps "§8.4 Proper GAGA" to AdicSpacesPartIII R3.7; R3.7 is "proper GAGA" | as stated | C03 (description) |
| Contract: coherent sheaves | AdicSpacesPartIII §§R3.2–R3.4 | R3.2 Kiehl's theorem; R3.3 operations, coherent ideals, finite algebras; R3.4 quasi-Stein spaces | as stated | none |
| Tau Ceti contract | pinned Tau Ceti | `dualTransferEquiv : (M →ₗ[A] A) ≃ₗ[R] (M →ₗ[R] R)`, apply `t (f m)` by `rfl`; `isPerfPair_mul_compr₂_trace` for fields | as stated | C03 (description) |
| Layer 6 order from Needs lines | 6.0–6.6 | 6.4→6.0, 1.2; 6.4a→6.0, 6.4; 6.1, 6.2→6.4a; 6.4b→6.2, 6.4, 6.0; 6.5→6.4, 6.0; 6.6→6.0, 6.4a, 1.0; §6.4 uses §6.5's computation as a route step only | acyclic | none |
| Ownership vs WachLatticesOverTheCyclotomicTower | its 6.4 (6), (8), Needs, scope at this head | (6) cites §6.4; (8) deduced from §6.6 by a twist; scope: "heights labelled by the embeddings" | one owner | D01 resolved |
| Headline `wittProjective_of_flat_phi` (unchanged) | elaboration | binders as in §0.4; only warning `declaration uses sorry` | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1a | RigidAnalyticGeometry §§1.1–1.4, 6.1–6.3 | yes, on `main` | yes: affinoid products; G-sites and sheaves, classical presentation, properness | gloss changed |
| §1.1a | AdicSpacesPartIII §§R3.2–R3.4 | yes, on `main` | yes: Kiehl's theorem, coherent operations, quasi-Stein spaces | widened from §R3.4 |
| §1.1a | PadicFunctionalAnalysis §§1.3–1.4; DerivedModuleAlgebra §1.1 | yes, on `main` | yes | clauses unchanged |
| §6.0 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, on `main` | yes: `B_dR`, `B_cris`, `D_cris`, crystalline predicate | clause unchanged |
| §6.4 | PadicPeriodRings §§1.1–1.9 | yes, on `main` | yes: §1.9 gives `H⁰(G_K, C_K(i))` for the general base of its Conventions; §1.2 Ax–Sen–Tate | added by the repair |
| §6.4 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, on `main` | yes: `D_cris`, crystalline, periods | none |
| §6.4a | PadicPeriodRings, same sections | yes, on `main` | yes: `Fil` on `B_dR`, `D_cris` | none |
| §6.5 | PadicPeriodRings §§1.1–1.9, 3.3, 7.3 | yes, on `main` | yes: Tate's `H⁰`, associated graded of `B_dR`, crystalline implies de Rham | now named in the route |
| §6.6 | PadicPeriodRings, same sections | yes, on `main` | yes: crystalline predicate (7.3) | none |
| §7.7 (two Needs lines) | RigidAnalyticGeometry §§6.1–6.3; AdicSpacesPartIII §§R3.2–R3.4 | yes, on `main` | yes, as for §1.1a | changed |

- Source locators checked against the text this round: 9. Berger-Wach-2004 Remarque I.3.1 (line 308), Lemme I.3.2 (line 317), Propositions II.3.1 (line 528), III.1.2 (line 573), III.2.1 (line 608), III.2.2 (line 628) with their proofs on pp. 17–19; Wach-1996 standing hypotheses (line 41), Théorème, p. 380 (line 229), Remarque a), p. 381 (line 246).
- Library declarations opened at the pins: `LinearMap.dualTransferEquiv` and `LinearMap.dualTransferEquiv_apply` (`TauCeti/LinearAlgebra/Dual/Transfer.lean`), `Algebra.isPerfPair_mul_compr₂_trace` (`TauCeti/RingTheory/Trace/Dual.lean`). No Wach-module or `(φ,Γ)`-module carrier exists in Tau Ceti or Mathlib at the pins, so §§6.4–6.6 are not statable.
- Cross-roadmap citations resolved: the 10 rows above on `main`; the citers of §§6.4, 6.4a, 6.4b, 6.5, 6.6 in WachLatticesOverTheCyclotomicTower, PadicHodgeTheory and AutomorphicGaloisRepresentations at this head.
- Record: 8 layers at the merge base and at the head; none removed, retitled or renumbered. §6.0 keeps its id; its filtered comparison stands in §6.4a.
- Automatic checks: all passed. Dependency check output: `depcheck: 40 roadmaps, 156 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/Suggested.lean` gives `declaration uses sorry` (line 65) as its only warning. The file is unchanged against `main`, so the one-tactic probe and the `#check` comparison were not repeated.
- Other open changes to this roadmap: #3027 conflicts with this head in this README, and adds §§6.4, 6.4b and 6.5 under the same ids; the description states that #3027 drops these files once this part merges and `main` is merged there. The marking of the core roadmaps merges cleanly. The pull request's branch has moved past this head; the later commits do not change this folder.
- Downstream use: not repeated (a review of the change).

Overlap check: read PadicHodgeTheory, SelmerIwasawaCohomology, AInfCohomology, WachLatticesOverTheCyclotomicTower. Berger's comparison after inverting `t` and the crystallinity criterion with one height bound are owned here (§§6.4, 6.6) and cited by WachLatticesOverTheCyclotomicTower 6.4 (6) and (8), which keeps the labelled criterion. PadicHodgeTheory consumes §§6.0–6.1 and 6.4a and owns none of these objects. SelmerIwasawaCohomology and AInfCohomology share nothing.

Source independence: changed passages only. 6 passages compared with 2 sources (Berger-Wach-2004, Wach-1996), none shared: the sources are in French, and the count in the route of §6.4 is argued differently from Berger's proof of Proposition III.2.1. Largest share: KPX, 90 mentions of the key in the README. Contents not compared, because the change adds sections inside Layer 6 and adds, removes or reorders no layer.

Research link: Layers 3–7 are the finiteness, duality and triangulation theorems of Kedlaya–Pottharst–Xiao. Layer 6's Wach modules (Wach 1996, Berger 2004) and their comparison with `D_cris` underlie the Iwasawa theory of modular forms of Lei–Loeffler–Zerbes (2010, 2011). This rests on the README's References and on Berger's and Wach's texts as read.

## Not verifiable

- Berger-diffeq (Theorem 3.6, Propositions 3.7 and 4.12 (5)) was not re-read this round: the sentences citing it are unchanged since the previous review, which read the arXiv v3 text and did not compare the published numbering.
- The seeded sample outside the change (1.2, 2.1, 3.2, 3.3, 3.5, 3.6, 3.9, 4.4, 5.1, 6.3, 7.1, 7.2, 7.6) was not re-read: that text is untouched and the change does not affect it. In 6.2 and 7.7 only the changed citations were checked.

## Source issues

- **Gap** in Berger-Wach-2004 at Remarque I.3.1 and Proposition III.2.2, pp. 9 and 18–19: the source treats `θ∘φ^{−n}` on `N(V)/φ^{n−1}(q)N(V)` as compatible with the identification of `B_F^+/φ^{n−1}(q)` with `F_n` by evaluation; it should say that the two differ by `σ^{−n}` on `F`; affects nothing.

## For the human reviewers

- §6.4, §6.4b and §6.5 are also added under the same ids by #3027, whose README for this roadmap now differs from this head in 58 lines. Whichever merges second must take this head's text for these sections.
