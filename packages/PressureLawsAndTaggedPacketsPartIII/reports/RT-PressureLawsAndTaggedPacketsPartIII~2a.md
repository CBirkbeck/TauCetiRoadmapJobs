<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44011#issuecomment-8010568107 -->
Red team round 2 pass a (claude) of ef924c9

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Number theory; the published-mathematics test fails for one headline: layer structures at every prime (4.10(b)) are the roadmap's own extension, the development (github.com/openai/math, lean/OAI/NumberTheory/RankCircuits, W/Layers.lean read at commit 25d68c0) having the lemmas at every prime and the theorem at 2 only. The other headlines are carried by that unrefereed development and its preprint, in scope by the maintainers' decision 1; no refereed source found for any headline; no cited author matches the pull request's.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 13 passages compared with 2 sources, none shared; largest share OAI26lib, 153 of 181 locators; contents compared with OAI26lib (its folders Virtual, Spectrum, W, Place, Spindle, Sharp) and with 3.4.10–3.4.17 of OAI26RHE: independent, no layer matching one folder or one section, the order being forced by the needs of 1.3, 2.5, 3.8 and 4.9.

**Research link:** The sections restate the formal library behind 3.4.10–3.4.17 of the OpenAI manuscript on zeros of elliptic L-functions (2026, unrefereed), per the README's Summary; 2.11 ties its ghost ring to Fontaine's A_inf and Witt vectors of a tilt, for which OAI26RHE 3.4.14 refers to Fontaine and Bhatt–Morrow–Scholze.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The needs lines of 1.2 and 1.3 cite PressureLawsAndTaggedPacketsPartII by ids without a section sign, and the section check reads none of them, so the supplier edge to that roadmap is lost

   The merge order and the dependency label are built from the needs lines. As they stand (the needs line of 1.2, line 127: "PressureLawsAndTaggedPacketsPartII 1.1; PressureLawsAndTaggedPacketsPartII 1.2; PressureLawsAndTaggedPacketsPartII 1.3"; the needs line of 1.3, line 174: "… 1.4; … 1.5; … 1.13; … 3.11"; and the Dependencies paragraph of Layer 1, line 191), seven sections of a supplier are named and not one is checked, although 1.3(b) and 1.3(c) rest on its chip agreement and its §3.11(c). This roadmap has sections 1.1, 1.2 and 1.3 of its own, the case in which sign-less ids are dropped.

   How I know. The section check on the README as it is lists the roadmaps whose open heads it read: MetricUltraproductsOfNormedRings, PressureLawsAndTaggedPackets and ArithmeticTensorProductFormula; PressureLawsAndTaggedPacketsPartII is not among them. On a copy of the README in which only those citations are rewritten as below, the same check adds "PressureLawsAndTaggedPacketsPartII (… at fa88cf9)" to that list and reports no unresolved id among the seven. The earlier repair kept the sign-less form because that roadmap was then a design on the board only; it is now an open pull request that adds the folder, its head has `### 1.1`–`### 1.5`, `### 1.13` and `### 3.11` with the content used (table below), and it stands before this roadmap in the merge order.

   The smallest repair, tested on that copy: write "PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3" on the needs line of 1.2, "PressureLawsAndTaggedPacketsPartII §§1.4, 1.5, 1.13 and 3.11" on the needs line of 1.3, and the same two forms (with "§§1.13 and 3.11" for clause (c)) in the Dependencies paragraph of Layer 1. Leave the needs line of 2.11 as it is: on the same copy, "PerfectoidQuotients §0.8" there is reported as mentioned and never defined, because the unit this package adds is not in PerfectoidQuotients until the port.

**Summary.** Possibly out of scope: layer structures at every prime (4.10(b)) are the roadmap's own extension; the formal development assembles them at the prime 2 only. The finding of round 1 is repaired, and so are the small corrections that were applied; no repair introduced an error. One new finding (P2): the seven citations of PressureLawsAndTaggedPacketsPartII on the needs lines of 1.2 and 1.3 carry no section sign, and the section check drops every one of them, now that that roadmap is an open pull request whose head the check reads. One small correction and one format note, neither blocking. The mathematics of the README, of `Suggested.lean` and of the four supplier units was recomputed and holds.

## Round 1, finding by finding

- **Round 1, F01 of both passes (P2), the factor of `ev_(j,κ)` in the unit for RelativeFarguesFontaine §3.10: repaired.** The second bullet now reads "the factor of the prime `𝔭_κ` … and of the residue embedding `κ̄∘Frob^(−j)` … equivalently, of the `τ` with `θ_j∘τ=κ` on `W(k_𝔭)` … It is the factor of `κ̄` itself exactly when `f_𝔭` divides `j`". Recomputed: `ev_(j,κ)` passes to the quotient `x⊗a ↦ x·W(τ)(a)` exactly when `θ(φ_p^j W(τ)(a)) = κ(a)`, and `φ_p^j∘W(τ) = W(τ∘Frob^j)`, so `τ∘Frob^j = κ̄`. On the new Check (ℚ(i), p = 3, j = 1): `[η♭]³ = [−η♭] = −[η♭]`, so `ev_(1,κ)(X − [η♭]) = η − (−η) = 2η ≠ 0` and `ev_(1,κ)(X + [η♭]) = 0`; the map lives on the quotient by `(X + [η♭])`, the factor `X = −[η♭]`, as the Check says. The count ("for each `j`, `e_𝔭` of the maps κ belong to the factor `(𝔭,τ)`, those with `κ̄ = τ∘Frob^j`") and the route with `E^τ` (`θ_j(E^τ(c)) = κ(E(T)) = 0`, first digit `c_0^e`, `|κ(T)|^e = |p|`) agree with it. The clause "preceded by the isomorphism `φ_p^j⊗id` of that factor onto the factor of `κ̄`" is right: `φ_p⊗id` sends the ideal `(X + [η♭])` to `(X − [η♭])`. No new error.
- **Round 1a, C01 (the lift of universe in the route of 1.1): repaired.** The route now reads "The lift of universe is the construction of (a) and (b) for a one-point family whose algebra lies in the lowest universe". Opened in OAI26lib, Virtual/Profiles.lean: realize_filter takes functions realizable in any universe u with an index set in universe 1 and returns one realizable in max 1 u; realize_lift is realize_sup over a one-point type at u = 0. The sentence is true.
- **Round 1a, C02 ("preserve D-fixedness"): repaired.** 2.4(e) and the contract line for PressureLawsAndTaggedPackets §1.4 now say "D preserves the elements fixed by e^W_(F,U)", which is that section's bullet ("if `e^W_(F,U)x = x` then `e^W_(F,U)(Dx) = Dx`").
- **Round 1b, C01 (planned roadmaps spoken of as existing; Part VII as consumer): partly repaired, as the repair says.** "is to state the local worlds" and the removal of Part VII are in the text. The sentence "belong to PressureLawsAndTaggedPacketsPartIV …" was kept with a reason (an assignment of ownership in the section written for it, no section cited); the reason holds and the point is not raised again.
- **Round 1b, C02 (the unit for PerfectoidQuotients §0.8 named §0.2 without using it): repaired.** The needs line is now Mathlib only, with `WittVector.mk_fontaineTheta`; that declaration exists at the pin (Mathlib/RingTheory/Perfectoid/FontaineTheta.lean) and gives the one congruence the injectivity step uses.
- **Round 1a, C03 and N01; round 1a, N02 and round 1b, N01:** C03 asks nothing of this package. N01 (the unit's title) was not applied, for a reason that holds. N02 and b/N01 (signing the Part II ids and writing §0.8 on the needs line of 2.11) were not applied because "Part II is a board design only": that reason has lapsed for the Part II ids, and they are S01 below; for §0.8 it still holds (tested, S01).

## C01 — The Summary says that the headline on layer structures "at p = 2 … is the statement Local"; by 4.10 it implies Local and is stronger

In the fourth headline of the Summary (line 11) the statement at every prime is Local_p with π of norm p^(−1/e_p) and r = e_p. At p = 2 a layer structure "at p" has strictness for every m ≥ 2 and padding for every band with 2a_b ≤ b_b, where the structure of Local has m = 2 and 2a_b < b_b, and Local fixes neither the norm of π nor r = e_2; 4.10 itself says "At p = 2 it gives (a)". Write "at p = 2 this gives the statement Local".

## N01 — The Conventions' list of labels outside the family's numbering omits 1.3(a) and 1.3(c)

The filed §3 has one statement, which is 1.3(b) here; 1.3(a) and 1.3(c) are added clauses, like 3.6(d′), 3.6(e′) and 4.10(b), which the sentence after the numbering table (line 33) does list.

## Supplier citations of the needs lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1 and 1.3 | yes (open head) | yes | scenes, frames, cells; signal models over ℂ_p with the seven laws, each quantified over cells (M_F and ∅ are cells, a cut of a cell and its complementary cut are cells), symbols, words, the point model |
| 1.1 | MetricUltraproductsOfNormedRings §§1.2, 1.4, 1.5, 2.1, 2.2, 2.3, 2.5, 4.2 and 4.3 | yes (open head) | yes | norm formula along every filter, the improper one included; completeness when the factors are complete; induced maps computed coordinatewise; rings; algebras over a fixed ring of scalars; bounded maps with constants C_i; ‖1‖ ≤ 1, ultrametric, power-multiplicative, identities; profiles along a proper filter; the ultrafilter argument. That roadmap does not state compactness for signal models (its structures have operators that contract everywhere and unconditional identities) |
| 1.2 | §1.1 (own) | yes | yes | |
| 1.2 | PressureLawsAndTaggedPackets §§1.1, 1.2 and 1.3 | yes | yes | slabs, positive cells; mass(slab) = 1/a − 1/b, moment = log(b/a); words and cuts |
| 1.2 | PressureLawsAndTaggedPacketsPartII 1.1; 1.2; 1.3 | yes (open head) | yes | Step, core, shift, site_F; records, sensors with plus and minus, validity, holding, record, sensor, mask, pull, prod, shift, Mix, rangeLog; costs with C_fin((p, v)) and the pair law. Not read by the section check: S01 |
| 1.2 | ArithmeticTensorProductFormula §1.1 | yes (open head) | yes | w(S) = √(2π)·∫ max ⟨g, x⟩ dγ, w(∅) = 0 |
| 1.3 | §§1.1 and 1.2 (own) | yes | yes | |
| 1.3 | PressureLawsAndTaggedPacketsPartII 1.4; 1.5; 1.13; 3.11 | yes (open head) | yes | means; engines over a set of row names at v, tapes, chip agreement "for every infinite set R" with the index set in the next universe, the Check on the constant engines 0 and +∞; modular prices of a scene (1.13(e)); 3.11(c) for every scene with modular prices and every ring map v. Not read by the section check: S01 |
| 2.4 | PressureLawsAndTaggedPackets §§1.3 and 1.4 | yes | yes | W(A), ghost_j, D, Teichmüller lifts of p, ξ, Deep_k (bounds at the j with p^j h ≤ log p), lifted projections and their laws |
| 2.5 | §2.4 (own); PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes | yes | rules (i)–(ix) as quoted in the route and the two Checks |
| 2.11 | §2.4 (own); PressureLawsAndTaggedPackets §1.4 | yes | yes | W(A) by iterates of δ; head, the ideal of (c), the criterion of (d) |
| 2.11 | PerfectoidQuotients Layer 0 (the unit §0.8 this package adds) | the unit; 0.7 is the layer's last unit on main and 0.8 is free | yes | hypotheses (nonzero, p-torsion-free, p-adically complete) cover the unit ball of A ≠ 0 |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §§1.2 and 8.1 | yes (main, under ShortGRH) | yes | §1.2(e): the prime of an embedding into a p-adic normed field, with equivalent valuation; §8.1(c): infinitely many places of prime norm |
| 3.7 | §§2.4 and 3.6 (own); PressureLawsAndTaggedPackets §1.4 | yes | yes | A_inf, ghosts |
| 3.8 | §§2.4, 3.6 and 3.7 (own) | yes | yes | |
| 4.9 | §§2.4, 2.5, 3.7 and 3.8 (own); PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes | yes | branch(v, j), signal, Tag, Carries; the tag rule for Galois K; WAPI |
| 4.10 | §§2.4, 2.5 and 3.6 (own); PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes | yes | signal, worlds, forward, Quiet, Tag; rule (viii) |
| PerfectoidQuotients §0.8 (unit) | Mathlib only | yes (pin) | yes | `PreTilt`, `WittVector.frobeniusEquiv`, `WittVector.fontaineTheta` (for p not a unit and R p-adically complete), `WittVector.fontaineTheta_teichmuller`, `WittVector.mk_fontaineTheta`, `WittVector.isAdicCompleteIdealSpanP` (perfect rings of characteristic p) |
| PerfectoidSpaces §P1.34 (unit) | PerfectoidSpaces P1.16 | yes (main) | yes | *witt-vectors-of-perfect-plus-ring* (a), (b); P1.33 is the layer's last unit |
| PerfectoidSpaces §P1.35 (unit) | PerfectoidSpaces P1.8, P1.16, P1.17, P1.18 | yes (main) | yes | PreTilt; Frobenius of primitive elements; Mathlib's θ; the primitive kernel and *distinguished-element-criterion* |
| RelativeFarguesFontaine §3.10 (unit) | RelativeFarguesFontaine §3.1; VectorBundlesAndIsocrystals Layer 0, "Ramified coefficient rings and coefficient changes"; PerfectoidSpaces P1.18 and the added P1.35 | yes; 3.9 is the layer's last unit | yes | θ_E onto the untilt with principal regular kernel; the heading of Layer 0 exists under that title |

The comparison-only citations (no route uses them) were opened and exist under the cited ids on main: ArithmeticGaloisRepresentations §2.1; IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 (items 2, 3); AdelicAlgebraicGroups §4.1; IrreducibilityCriteriaAndPrimeDivisors §6.2; RamificationOfCompleteDiscretelyValuedFields §3a.1; PerfectoidSpaces §§P1.7 (its (e) is θ), P1.16, P1.18, P1.33; PerfectoidQuotients §0.2; PrismaticCohomology §0.65; AInfCohomology §§AI.0.1 (ker(θ∘φ^(−1))), AI.0.2; RelativeFarguesFontaine §3.1; PrismaticCohomologyPartIII §7.12.

## Declarations of `Suggested.lean`

No `variable` is in force; every binder is in the signature.

| declaration | README | context | compared |
| --- | --- | --- | --- |
| `IsFrobeniusAt`, `frobeniusAt` | Conventions | p prime, K a field (any universe), v : K → ℂ_p | condition `‖v(σx) − v(x)^p‖ < 1` for `‖v x‖ ≤ 1`; `Classical.epsilon`; as OAI26lib Place/Frobenius.lean |
| `Unram`, `diffLog` | Conventions | K a number field | `¬ (p : ℤ) ∣ discr K`; `(−log ‖disc‖)/finrank`: ℚ(i), p = 2 gives log 2 |
| `ghostD`, `IsAinf` | Conventions | sequences ℤ → ℂ_p | `(x_j − x_(j−1)^p)/p`; all iterates of norm ≤ 1: 0 and ϖ pass, the constant 1/p fails |
| `Shift`, `Node` | 3.7 | J ∈ ℤ; K : Type | `{j // j ≤ J}`; `Shift J × (K ≃ₐ[ℚ] K)` |
| `PrismData`, `.ζ`, `.eval`, `.U`, `.q` | 3.7 | K : Type a number field, v, J | R : Type a local domain; eval is `x ⊗ a ↦ ζ_j(x)·v(σa)` |
| `Prism` (30 conditions) | 3.7 | extends `PrismData` | each field against its clause and against the library's WPrism: same hypotheses, `e (max j j')`, `frobeniusAt p v ^ m * i.2` with product = composition |
| `PrismAPI`, `prismAPI` | 3.7, 3.8 | K : Type, Galois for *fine* only | both conjuncts as the README and as the library's class |

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, D, shifts, tents | 2 ∈ W(A) at p = 2, 3; ϖ; band (1, 2), centre 0, size 1, h = 0 | −1, −2; ghost_0(φ_1ϖ) = p^p; tent = min(r − 1, 2 − r): 0, 1/2, 0 at 1, 3/2, 2 and −1/2 at 1/2, 5/2; lo = 1, hi = 2 | agree | none |
| 1.1(a), (b) | improper filter; I empty with the filter {I}; principal; alternating point and zero models | the condition reads c ≥ 0, so n = 0; (b) vacuous; n = N_(i₀); limsup 1, liminf 0 | agree | none |
| 1.1 route, the laws in the reduced product | non-cells; products and tandem | every law of the supplier's §1.3 is quantified over cells, so e = 0 off cells breaks none; `[a]` fixed gives the representative `(e(a_i))_i`, fixed in each coordinate | holds | none |
| 1.1(c) | α empty; index set of the ultrafilter | functions on ∅ form the zero ring, so only the zero algebra and the set {0}; the realizable functions on words in the lowest universe lift to the universe of the index sets | holds | none |
| 1.2, 21 clauses | each against the library's structure (Spectrum/Arena.lean) | hypotheses and constants equal, clause by clause (move with both validities, copy with s nonempty and s ⊆ r, wall at shift_x(site_F z), copy_bit with e^(ε − d·a_i)); δ = 1/2: lo = 2/3, hi = 4, (1/2)log 6 = 0.895880; slab (1, 2): 1/2 and 0.693147 | agree | none |
| 1.3, N_P and (a)–(c) | zero family; suprema; one-point pool; constant engines | each of transport, wall, test, sensor is an upper bound preserved by suprema; restriction along shift and pull-back is again a family; cost_P = quote_E; +∞ not real; 0 against pair = log 2 at Step(core 0, core 1, 1) | agree with Part II §§1.3, 1.5 at its open head | none |
| 2.4(c) | h ≤ 0; h > log p; k = 0 | both sides hold; for y = t + pz with t the head, ‖p·ghost_j z‖ ≤ 1/p ≤ e^(−p^j h) at the j asked, and ‖ghost_j t‖ = ‖ghost_0 t‖^(p^j); unit ideal | iff holds | none |
| 2.4(d) | ξ at j = 0, 1; t = pξ; units 1 + ϖ, ϖ | ghost_0 ξ = 0 with head of norm 1/p; ghost_1 ξ = p − p^p ≠ 0; head(pξ) = 0; 1 and 1; 1/p and p^(−1/p) | agree | none |
| 2.11 | A = 0; Frobenius; D | both rings 0 and p a unit of R; for A ≠ 0, ‖1‖ = 1 and pa = 1 forces ‖a‖ = p; θ_j(φx) = θ_(j+1)(x); (θ_j x − θ_(j−1)(x)^p)/p = θ_j(φ^(−1)δx); R[1/p] = A | agree | none |
| §0.8 (unit) | R = ℤ_2, the sequence 1 then 3; Δ(pz) | 0, 1, −3, then 1/2 at j₀; z − p^(p−1)s(z)^p, so pV_m ⊆ V_(m+1) and z ∈ V_m ⇒ z ∈ V_(m+1) for m ≥ 1 | agree | none |
| §P1.34 (unit) and its declaration | x = p[t^(1/p)], a = t, k = 2; k = 0; a = 0 | coordinates (0, t), digits (0, t^(1/p)); from u_0 = 0, t^(1/p) ∈ tP fails; ⊤; (p^k); the Lean digits `Frob^(−n)(coeff n)` are those of Mathlib's Teichmüller series | agree | none |
| §P1.35 (unit) | ξ, pξ, [p♭]ξ; (i, j) = (1, 0); θ_i(ξ_j); 𝒪_C⟨T⟩ | \|θ[t_0]\| = \|p\|, 0, \|p\|²; ξ − ξ_1 = [p♭]^(1/p)(1 − [p♭]^(1−1/p)); \|p − p^(p^(i−j))\| = p^(−min(1, p^(i−j))); g^p ∈ (𝒪_C/p)[T^p] | agree | none |
| §3.10 (unit) | ℚ; ℚ(i) at 2, 3, 5; the products of kernels | one factor; (T − κ₁π)(T − κ₂π) = T² − 2T + 2; 2η and 0 at j = 1; two factors; Π(T − c_κ) ≡ E^τ(T) mod ξ_j and ξ_j in each of the pairwise non-containing principal primes | agree | none |
| 3.6 | ℚ(i) at 2 and 5; ℚ(√−3) at 3; x³ − x − 1 at 23 | both automorphisms Frobenius at 2; π = 1 + i, 2^(−1/2); π = 5; 0.549306; (x − 3)(x − 10)² ≡ x³ − x − 24, 1.045165 < 1.567747 | agree | none |
| 3.7 | K = ℚ; p = 3, e = 2, D = 4; `card_quotient`; lifting | Ξ_k ≡ u^(e_k)·unit mod Ξ_j for j < k, so c = e_max; 0.013563, 0.122068, 1.098612, 3.295837; 3^(−1/3) = 0.693361, 1/27; T/U is a product of n/e copies of 𝒪_(K_𝔭) and β(i) is a uniformizer in exactly one, so the quotient has p^f = q elements; the image of R contains W(𝔽_(p^f))[uniformizer] = 𝒪_(K_𝔭) | consistent, not vacuous | none |
| 3.8, steps 2–4 | norms | ρ_p^e = 1/p; \|ghost_(−D)(s)\| = e^(−μ); ζ_j(u^(p^(D−j))) = ghost_0(s); exp(−n·diffLog) = \|disc K\|_p | consistent | none |
| 4.9(a) | K = ℚ; products of powers | reduces to 2.4(d) with \|ζ_j(u)\|^(e_j) = 1/p; eval_k of the image of β(i) is a nonzero scalar, a unit of A, so it cancels | agree | none |
| 4.10 | ℚ and ℚ(i) at 2; 𝔽_2[ε]/(ε²); m ≥ 2; saturation | 2 = −i(1 + i)², not in L_3 since head(2y − 1) = 1; ε ∈ L_1, ε² ∈ L_3, ε ∉ L_2; π ∣ y^m ⇒ π ∣ y^(p^(fk)) ≡ φ_f^k(y); p^k W(A) ⊆ H_k gives ⋂ p^n Q = 0 | agree; the library's structure and Local read clause for clause (Sharp/Layers.lean), its lemmas at every prime and its theorem at 2 (W/Layers.lean) | C01 |

## Checks

Dependency check:

```
depcheck: 103 roadmaps, 456 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

It reports nothing, and that is the witness of S01: PressureLawsAndTaggedPacketsPartII is absent from its first line.

Headline theorems: compactness of realizable profiles (1.1); arenas from chip agreement (1.3); the world and tag rules with PrismAPI and WAPI (2.5, 3.8, 4.9); layer structures (4.10). Statable at the pins and stated: PrismAPI holds (`prismAPI`). The other four are named in the module docstring with the carriers they lack (scenes and cells, signal models, W(A) as a ring, worlds, configurations and costs); none is statable without a long encoding. No declaration is padding: every definition is used by `Prism` or `PrismAPI`.

## Questions for the author

- `IsFrobeniusAt`, `frobeniusAt` and `Node` take `[Field K]` alone and use `K ≃ₐ[ℚ] K`. The only instance of `Algebra ℚ K` I found at the pin, `DivisionRing.toRatAlgebra` (Mathlib/Algebra/Algebra/Rat.lean), asks `[CharZero K]`. The elaborated types show `Field K` alone, so some instance is found; I ran no Lean and could not see which. If it is fragile, `[CharZero K]` in the three signatures costs nothing: a field with a ring map to ℂ_p has characteristic 0.

## Verified sound

- Declarations read: 16 of `Suggested.lean` and 1 of the unit for PerfectoidSpaces §P1.34. Targets read: 11 sections with their lettered clauses, the 21 clauses of an arena, and 4 supplier units, every line.
- Locators verified: 15 printed locators of OAI26RHE, each on its printed page and each saying what the README says of it (Definition 3.12, p. 118; Definitions 3.64 and 3.65, p. 187; 3.4.10 to 3.4.13, pp. 188, 190, 191, 192, with "Outer limits", p. 192; 3.4.14, p. 194; Definition 3.76, p. 195; 3.4.15 to 3.4.17, pp. 196 to 198; Definition 3.108, p. 233; Definition 3.117, p. 246). Six library files opened at the commit: Spectrum/Arena.lean, Sharp/Layers.lean, W/Layers.lean, Prism.lean, Place/Frobenius.lean, Virtual/Profiles.lean.
- Library declarations at the pins: 17 Mathlib names and 1 Tau Ceti name found with the hypotheses the README gives them (`IsArithFrobAt.exists_of_isInvariant`, `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`, `IsDedekindDomain.exists_forall_sub_mem_ideal`, `NumberField.absNorm_differentIdeal`, `pow_sub_one_dvd_differentIdeal`, `WittVector.fontaineTheta`, `fontaineTheta_teichmuller`, `mk_fontaineTheta`, `isAdicCompleteIdealSpanP`, `frobeniusEquiv`, `dvd_sub_sum_teichmuller_iterateFrobeniusEquiv_coeff`, `isCompact_univ_pi`, `isCompact_iff_ultrafilter_le_nhds`, `IsPowMul`, `PreTilt`; `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`).
- Checks tested: 41 (the README's and the units'), every numerical one recomputed; none false, none vacuous.
- Sibling citations checked: 21 rows above and 15 comparison-only citations.
- Supplier units: the ids 0.8, P1.34, P1.35 and 3.10 are the next free ones in their layers on main, the units stand in the form of the layers' last units, carry no record line, no gap and no source outside the READMEs, and none of the four statements is stated on main, at an open head or in the pinned libraries. PerfectoidSpaces' Lean file states only some of its P1 sections, so P1.35 without a declaration follows its practice.
- Ownership: searched by object (PrismAPI, prisms with overlap numbers, arenas of costs, layer structures, two-sided ghost sequences, chip agreement) on main and at the open heads; no second owner. The open Parts XI and XII name this roadmap as the owner of WAPI and take it as a hypothesis.
- Policy: no pull-request number, no `lemma`, no `set_option`, no sorry'd data, no machine path; the pull request changes only the package's folder.
- Filed text: 10 sections compared (with the scope, the conventions and the five additions of §4, board issue 40895); departures: none

## Not verifiable

- No Lean was run. The elaborated signatures were read, not rebuilt, and the declaration of the unit for PerfectoidSpaces §P1.34 was read against the end of that roadmap's Lean file (it ends at the root after its last `end`), not elaborated.
- The proofs behind the T2 routes (1.3(a), 2.4(a)–(d), 2.5, 3.8, 4.9(a)–(c), 4.10): the statements of the library's declarations were compared, not their proofs. Library files not opened this round: the Virtual files other than Profiles, WBase, WAction, the W files other than Layers, the Place files other than Frobenius, the Spindle files, Over/Embeddings.

## Source issues

- none

Source independence: 13 passages compared with 2 sources, none shared; largest share OAI26lib, 153 of 181 locators; contents compared with OAI26lib (its folders Virtual, Spectrum, W, Place, Spindle, Sharp) and with 3.4.10–3.4.17 of OAI26RHE: independent, no layer matching one folder or one section, the order being forced by the needs of 1.3, 2.5, 3.8 and 4.9.

Research link: The sections restate the formal library behind 3.4.10–3.4.17 of the OpenAI manuscript on zeros of elliptic L-functions (2026, unrefereed), per the README's Summary; 2.11 ties its ghost ring to Fontaine's A_inf and Witt vectors of a tilt, for which OAI26RHE 3.4.14 refers to Fontaine and Bhatt–Morrow–Scholze.

Scope: POSSIBLY OUT OF SCOPE — number theory; the published-mathematics test fails for one headline: layer structures at every prime (4.10(b)) are the roadmap's own extension, the development (github.com/openai/math, lean/OAI/NumberTheory/RankCircuits, W/Layers.lean read at commit 25d68c0) having the lemmas at every prime and the theorem at 2 only. The other headlines are carried by that unrefereed development and its preprint, in scope by the maintainers' decision 1; no refereed source found for any headline; no cited author matches the pull request's.

## For the human reviewers

- Scope: 4.10(b) (Local_p for every prime, strictness for every m ≥ 2) is written here from the library's lemmas; the library's theorem is at p = 2 (W/Layers.lean, encoderLocal). Decision 1 covers what the development carries.
- Licence: `PrismData`, `Prism` and `PrismAPI` of `Suggested.lean` follow PrismRaw, WPrism and PrismAPI of openai/math, lean/OAI/NumberTheory/RankCircuits/Prism.lean field for field, many field names kept (Apache-2.0 per the manifest).
- Licence: both sources are an unpublished machine-written preprint and its repository; the manifest classes them as the authors' own pages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ef924c94c39a7b0a30114727c34e1d00a7fd04a0", "job": "RT-PressureLawsAndTaggedPacketsPartIII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
