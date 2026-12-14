# Review of ArithmeticGaloisRepresentations (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 359 changed lines since `c50442c`. I checked the six new sections (1.18, 1.19, 2.8, 2.9, 2.10, 5.13a), the comparison added to §7.4, the pointer sentences, and the scope, Dependencies and supplier-contract additions; every new statement and Check was recomputed and holds, every supplier citation resolves to a section that states what is used, and the dependency check and the elaboration are clean. The previous review's one finding is repaired: §§2.10 and 5.13a no longer take anything from PadicHodgeTheory, which is now named only as the downstream owner of the stability statements (its new §3.8). Accepted; four small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## C01 — The six new sections cite no source for their definitions

Not repaired from the previous review. A reader cannot check that, for instance, §5.13a's "geometric" is the literature's notion. Three locators I read would serve, all in works the README already lists: Khare–Wintenberger 2009 (I), §5.1, for §5.13a (it defines geometric as unramified outside a finite set and potentially semistable above `ℓ`, the equivalent form §5.13a proves last); Deligne 1973, §1.1, p. 507, for §1.19's ring of virtual classes; Deligne 1973, 2.3, p. 523, for §2.8's predicates on the Weil group. Alternatively a section could say that it derives its statements from the sections it cites.

## C02 — The description does not say that this roadmap gains two supplier roadmaps

Not repaired from the previous review. On `main` the README names NoncommutativeAndEquivariantIwasawa nowhere and PadicPeriodRings only in a scope table; the head cites both in the *Needs:* lines of §§2.10 and 5.13a and adds the contract subsection "From `PadicPeriodRings` and `NoncommutativeAndEquivariantIwasawa`". The description's bullet on this roadmap says only that "two Checks of 5.13a now rest on PadicPeriodRings §§7.2–7.3". This would be accurate: "§§2.10 and 5.13a add PadicPeriodRings §§7.2–7.3 and NoncommutativeAndEquivariantIwasawa §F.6.3 as suppliers, with a new supplier-contract subsection; §2.9 adds ReductiveGroupsPartII RG2.5.2 to the sections used."

## C03 — The description says §2.10 leaves finite restriction to PadicHodgeTheory §3.8, but §2.10 proves it

The description reads: "2.10 and 5.13a leave the stability of their conditions under tensor operations and finite restriction to the new 3.8 of the later PadicHodgeTheory". At the head §2.10 itself proves that semistability is preserved by restriction to `G_{F'}` (line 2314, through the injectivity of PadicPeriodRings §7.2's comparison maps), and PadicHodgeTheory §3.8 cites §2.10 for exactly that; only §5.13a leaves restriction to §3.8. Right text: "2.10 leaves stability under tensor operations, and 5.13a stability under tensor operations and finite restriction, to the new 3.8 …".

## C04 — For `k = ℂ` and `Γ = G_F`, §1.19's `R_k(Γ)` is ArtinRepresentations §1.6's `VirtualArtinRep F`

Not repaired from the previous review. A continuous finite-dimensional complex representation of the profinite `G_F` has finite image, so §1.19's free abelian group on irreducible classes with `[V][W] = [V ⊗ W]` is in that case the Grothendieck ring ArtinRepresentations §1.6 defines on `main`; without a word saying so the two may be built as separate carriers. ArtinRepresentations is downstream of this roadmap, so one pointer sentence in §1.19 (the case `k = ℂ`, `Γ = G_F` is ArtinRepresentations §1.6's `VirtualArtinRep F`) is enough.

## N01 — `deRham_iff_potentiallySemistable` is set in code font in §5.13a, in Layer 5's Dependencies and in the supplier contracts, but is declared nowhere

NoncommutativeAndEquivariantIwasawa §F.6.3 writes it in plain text as a proposed name; "the de Rham ⇔ potentially semistable theorem of §F.6.3" would not suggest a declaration.

## N02 — §1.18 ("the Lean carries `ψ` with the hypothesis …") and §2.8 ("the Lean reads them as …") describe Lean forms that `Suggested.lean` does not contain

"A formal statement would carry …" says what is meant.

## N03 — Untouched text: the References entry for Neukirch (`README.md`, line 6503) lists only Ch. VII, §§7–8

§2.1 cites Neukirch Ch. I §9 and Ch. II §§3, 6, 8, 9. Carried over; for a separate pull request.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| §1.18 canonical square root | `ℓ = 3`, prime above 7: `4² = 16 ≡ 7 mod 9`, other root `≡ 5 ≡ 2 mod 3 ∉ 1+3ℤ_3`; `ℓ = 2`: `|x−1| ≤ 2⁻³ < |2|² = 2⁻²`, squares of `1+4ℤ_2` are `1+8ℤ_2` | Holds |
| §1.18 Check 1 (real place) | `ψ(c)² = ψ(1) = 1`, `χ_ℓ(c) = −1`; equal iff `2 = 0` in `A` | Holds |
| §1.18 Check 3 (`F = 𝔽_q`) | roots `Frob ↦ ±α`, ratio `η(Frob) = −1`; `ψ² = χ_ℓ` gives `E(2/2) = E(1)` for both | Holds |
| §1.19 `P_x ≡ 1 ⇒ x = 0` | `g = 1`: `(1−X)^{dim V − dim W} = 1` forces equal dimensions; then equal characteristic polynomials and §1.8 | Holds |
| §1.19 Checks | `ζ_ℓ ≡ 1`: `d[χ] = [1]`; models `ℤ_ℓ²`, `ℤ_ℓe₁⊕ℓℤ_ℓe₂` both class `2[1]`; over `F_3` traces `0 = 0`, `(1+X)³ ≠ (1−X)³` | Holds |
| §2.8 Checks | `ℚ₂(√2)`: totally ramified of degree `2 = p`, wild; `Φ ↦ ℓ ∉ ℤ_ℓ^×`, so no continuous character of compact `G_K`; `Ẑ/ℤ` divisible torsion-free | Holds |
| §2.9 parameters trivial on inertia | `φ̂(σw) = σ̄(φ̂(w))`, `φ̂(wσ') = φ̂(w)`, so values in `Ĝ(R)^{I_K}`; norm-one torus: `2·σ̄(2)⁻¹ = 4`; `Ĝ(ℚ)^{I_K} = {±1}`, two classes | Holds |
| §2.10 restriction at `v | ℓ` | `L'_0 ⊗ D_st,L(V) ⊂ B_st ⊗_{L_0} D_st,L(V) → B_st ⊗ V` injective; so `dim D_st,L' ≥ dim V`, and `≤ dim V` by the bound | Holds |
| §2.10 local-at-`ℓ` route | eigenvalue multiset stable under `α ↦ α^q`, so roots of unity; `v_ℓ(α−1) ≥ 2` against `v_ℓ(ζ−1) ≤ 1` (max at `ℓ = 2`, `ζ = −1`); kernel field `F_0` Galois | Holds |
| §2.10 Checks | `ℚ(i)`, odd `ℓ`: `−1` not unipotent; 11a1 split multiplicative at 11; `ℓ = 2`, `ℚ(√−3)`: `−1 ∈ 1+2ℤ_2`, `−1 ∉ 1+4ℤ_2` | Holds |
| §5.13a geometric ⇔ finitely ramified and potentially semistable | de Rham ⇒ locally potentially semistable (§F.6.3) ⇒ globally (§2.10); converse by restriction and §F.6.3 | Holds |
| §5.13a Check 2 (`⟨χ_ℓ⟩^s`) | period `a·t^i`: `ψχ^i` finite on inertia; `(ℓ−1)`-st power `⟨χ⟩^{(ℓ−1)(s+i)}`, exponent `≠ 0` in `ℤ_ℓ`, image in torsion-free `1+ℓℤ_ℓ` infinite | Holds |
| §5.13a function fields, detection by restriction | `I_{x'} = I_x` where `K'/K_C` is unramified, all but finitely many `x`; faithful `r`: `r(ρ(I_x)) = 1 ⇔ ρ(I_x) = 1` | Holds |
| §7.4 trace form against balance | `n` even: non-balanced `a−b = ±(ℓ−1)` needs `ℓ ≤ n+1`; `n` odd: `a−b = ±ℓ` needs `ℓ ≤ n`; `ℓ = n+1`: only `±n ≡ ∓1` | Holds |
| §7.4 comparison with GlobalGaloisDeformationsPartII §0.2 | `a²+b²−1 = n(n−1)/2 ⇔ (a−b)² = 2−n`: `n=1` always, `n=2` iff `a=b`, `n≥3` never; complex: `n²+n−2 = 0`, `n = 1` | Holds |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | EtaleCohomologyFoundations §F.4.0 | yes | yes: `TauCeti.ContinuousRep.baseChange` along a continuous coefficient map, built on `Representation.baseChange` | untouched citation; the pinned Tau Ceti has the declaration |
| §1.18 (Check) | DeligneWeightsAndPurity §0.15 | yes | yes: half twist depending on the choice of `q^{1/2}` | a consumer; comparison only |
| §2.8 | ClassFieldTheory Layer 9 | yes | yes: open inertia embedding into `W_K`, `weilDegree` with kernel inertia | — |
| §2.8 | LocalFieldsRamification | yes (completed) | yes: unramified extensions, Frobenius | — |
| §2.9 | ReductiveGroupsPartII RG2.5.2 | yes | yes: three forms, multiplication law `(g,γ)(g',γ') = (g μ̂(γ)g', γγ')`, projection, section | — |
| §2.10 | PadicPeriodRings §7.2 | yes | yes: comparison maps injective for every linear action; dimension bounds for finite-dimensional continuous `V` | — |
| §2.10, §5.13a | PadicPeriodRings §7.3 | yes | yes: semistable and de Rham predicates on any `ℚ_p`-space with linear action, scalar-extension theorem, implications | — |
| §5.13a (Check) | PadicPeriodRings §7.2 | yes | yes: stable lines of `B_dR` are `a·t^i`, `a` algebraic over the completed maximal unramified constants | — |
| §5.13a | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes | yes: de Rham ⇔ potentially semistable for every finite-dimensional continuous representation over every `p`-adic field, `p = 2` included | N01 |
| §2.10 (prose) | NoncommutativeAndEquivariantIwasawa §F.6.4 | yes | yes: `D_pst` under a finite Galois semistabilizing extension | pointer only |
| §5.13a | ReductiveGroups Layer 1 | yes | yes: representations as comodules, faithful representations as closed immersions | — |
| §§2.10, 5.13a (prose) | PadicHodgeTheory §3.8 | yes, at this head | yes: stability under sums, tensor products, duals, subquotients; restriction and detection for geometric; one faithful `r` suffices | named as downstream, not a need |
| §7.4 | IntegralHeckeAndGaloisDeterminants Layer 1 (§§1.2, 1.3, 1.7) | yes | yes: §1.2 semisimple realization of a determinant over algebraically closed `k`, unique up to conjugacy; §1.3 `R ≅ M_d(A)` over henselian local `A` for `D̄` split absolutely irreducible, unique up to conjugation; §1.7 `GL` reconstruction | untouched citation |
| §7.4 | GlobalGaloisDeformationsPartII §0.2 | yes | yes: fixed part of `Lie(G^der)` has dimension `dim Flag` at every infinite place, `p` odd | a consumer; comparison only |

- Previous review's findings: R01 (two-way supply with PadicHodgeTheory) repaired; the *Needs:* lines of §§2.10 and 5.13a now cite only PadicPeriodRings §§7.2–7.3, NoncommutativeAndEquivariantIwasawa §F.6.3, ReductiveGroups Layer 1 and own sections, and the stability clauses moved to PadicHodgeTheory §3.8. Its C01, C02, C03 and N01–N03 are not repaired (C01, C02, C04, N01–N03 here).
- Seeded sample: §2.10 falls in the changed text (no source locator; statements and Checks computed above); §§1.9 and 2.2 gain a pointer sentence each, and their locators Deligne–Serre 6.12 (`deligne-serre-1974` line 601) and Deligne 1973 2.3, p. 523 (`deligne-1973-constantes` line 629) were read. The other sampled sections are untouched and unaffected.
- Source locators checked against the text: 4 (the two above; Khare–Wintenberger 2009 (I) §5.1, `khare-wintenberger-2009-i` line 256; Calegari–Geraghty 2018 §8.4, pp. 80–81 of arXiv:1207.4224v2, lines 3672–3677 of its extraction).
- Cross-roadmap citations resolved: 14, as in the table; PadicPeriodRings and NoncommutativeAndEquivariantIwasawa are on `main`, earlier in the merge order (24 and 32 against 63), and neither takes a need from this roadmap. No gap token and no "must provide" in the folder; no file changed outside the pull request's own folders.
- Dependency check: `depcheck: 26 roadmaps, 122 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 20 `declaration uses sorry` warnings and nothing else. No declaration added or restated, so no `#check` comparison or one-tactic probe was needed; the downstream-use check is for full reviews.
- Record: no layer or item removed, renumbered or retitled; seven headings added.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties. Shared: virtual classes over `ℂ` (ArtinRepresentations §1.6 `VirtualArtinRep F` = §1.19's `R_ℂ(G_F)`; the general notion is this roadmap's, ArtinRepresentations being downstream; C04). Nothing else shared: PotentialAutomorphyInfrastructurePartII uses local de Rham and semistable conditions only, and NeronModelsAndSemistableAbelianVarieties owns semistability of abelian varieties. Global semistable and geometric predicates have one owner (here) and their stability one owner (PadicHodgeTheory §3.8). Open pull request #5417 changes this folder and merges cleanly; the description's shared-folder list names it.

Source independence: changed passages only; 4 passages compared with 3 sources (§1.19 with Deligne 1973 §1.1; §2.8 with Deligne 1973 2.3; §5.13a with Khare–Wintenberger 2009 (I) §5.1; the §7.4 addition with Calegari–Geraghty 2018 §8.4), none shared beyond forced terms; largest share among changed passages Calegari–Geraghty 2018, 1 of 1 locators; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language of Serre's modularity conjecture (Serre 1987; Khare–Wintenberger 2009) and of automorphy lifting (Clozel–Harris–Taylor 2008; Calegari–Geraghty 2018); §5.13a is the "geometric" hypothesis of Khare–Wintenberger 2009 (I) §5.1 and §7.4's oddness that of Calegari–Geraghty §8.4. Rests on the README's summary and those two texts.

## Not verifiable

- Khare–Wintenberger 2009 (II): settled as uncertified; not needed by the changed text.
- Calegari–Geraghty 2018 was read in its arXiv version 2; that its section and page numbers agree with the Inventiones edition was not checked.

## Source issues

- **Error** in Calegari–Geraghty 2018 (arXiv:1207.4224v2) at §8.4, pp. 80–81: the source says that over any field of characteristic not 2, complex conjugations of trace in {−1, 0, 1} give the stated dimension of invariants of the trace-zero adjoint; it should be that the two eigenspaces have dimensions differing by at most one, which the trace condition implies only in characteristic 0 or above n + 1 (n = 2 in characteristic 3: the identity has trace −1 and invariants of dimension 3, not 1); affects a stated result.

## For the human reviewers

- none
