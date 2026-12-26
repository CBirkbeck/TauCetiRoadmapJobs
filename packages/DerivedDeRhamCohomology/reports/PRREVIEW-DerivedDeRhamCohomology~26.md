# Review of DerivedDeRhamCohomology (pull request #9170 at 73c8dcc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 91 changed lines since `f4e66f8`. Accepted: the new §0.27 (the Jacobian criterion for finite p-bases with its chain rule, unique lifts along a p-basis into complete algebras, and p-bases as separating transcendence bases over a perfect field), its three Lean statements and the new consumer entry are true, agree with each other, are stated nowhere else at the pins or in another roadmap, and elaborate. Checked: each clause, route step and Check recomputed on `k(t)`, `k(s,t)` and the degenerate cases; the cited Mathlib and Tau Ceti declarations opened at the pins; one-tactic probes; a Lean probe of the consumer's power-series instance; the dependency and section checks. No finding; four small corrections (one about untouched text in §0.23), no format notes, nothing left for a human to decide. The previous review of this head had no finding to repair; its four small corrections stand unchanged, since the head is the same.

## C01 — In the Lean form of 0.27(b) the binder `[CharP B p]` follows from the `k`-algebra structure, yet the consumer's main use has to supply it by hand

ResolutionInPositiveCharacteristicPartIII §3.2 applies 0.27(b) to `B = K⟦T⟧`, `I = (T)`. Mathlib has the instance `IsAdicComplete (Ideal.span {X}) (PowerSeries R)` (`Mathlib/RingTheory/AdicCompletion/Completeness.lean`) but no `CharP (PowerSeries K) p` instance: applying `DerivedDeRham.existsUnique_lift_of_isPBasis` to `PowerSeries K` on a copy of the file fails with "failed to synthesize CharP K⟦X⟧ p", and elaborates once `charP_of_injective_algebraMap (algebraMap K (PowerSeries K)).injective p` is in scope.

The binder carries no information beyond `B ≠ 0`: `k` is a subfield of `K`, so it has characteristic `p`, and in a `k`-algebra `(n : B)` is `0` when `p ∣ n` and a unit otherwise. For `B = 0` the conclusion holds trivially (one map into the zero ring). The README's "a `k`-algebra of characteristic `p`" (line 419) may stay; in `Suggested.lean` (line 215) the binder could be dropped, which keeps the statement true and lets the shift `τ` apply directly, or the docstring could name the instance a caller supplies.

## C02 — The new downstream-consumers entry names only ResolutionInPositiveCharacteristicPartIII, though DefectOfValuedFields §8.5 in this pull request also rests on clause (c) of §0.27

At this head `TauCetiRoadmap/DefectOfValuedFields/README.md` §8.5 uses clause (c) three times in its route (lines 1582, 1587, 1597) to count the members of p-bases, and cites the section by its title on its *Needs:* line (lines 1602–1604); the consumer's own contract list says "Used in 2.4 ((a)), 3.2 ((b), (c)), 4.1 ((c)) and DefectOfValuedFields §8.5 ((c))". The entry at lines 5404–5406 of this README is true as far as it goes, but a reader of the consumers list does not learn of §8.5. A second sentence would do, for example: "DefectOfValuedFields §8.5 uses clause (c) of §0.27 to count the members of a p-basis of a function field and of its residue field."

## C03 — §0.27 of this roadmap is also added, with other content, by four other open pull requests; the second to merge renumbers its addition and its citations

The pull requests of ResolutionInPositiveCharacteristicPartV (#7897), PartVII (#9143), PartVI (#9165) and PartII (#9181) each add a different §0.27 to this README. The description already fixes the order (PartV first, then this pull request, whose section then takes the next free id), and ResolutionInPositiveCharacteristicPartIII's citations of §0.27 follow that id; DefectOfValuedFields §8.5 cites the section by its title and needs no change. PartV's §0.27 (p-bases of rings, formal smoothness, regularity) uses the same square-zero formula in its route for (a) and the direction "separating transcendence basis ⇒ p-basis" inside its route for (c), but states neither the unique lift into a complete algebra nor the equivalence of (c) as a target, so nothing here is stated twice.

## C04 — Untouched text: README §0.23 (lines 296–334) and `Suggested.lean` (lines 49–85): the pinned Tau Ceti now proves §0.23, which should name the declarations instead of restating them with `sorry`

For a separate pull request; this change leaves §0.23 alone. At the Tau Ceti pin, `TauCeti.IsPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`) is the p-basis of §0.23, with `TauCeti.isPBasis_iff_fintype` giving the finite-family form that `DerivedDeRham.IsPBasis` writes out; `TauCeti.IsPBasis.kaehlerBasis` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (`TauCeti/RingTheory/Kaehler/PBasis.lean`) are `pBasis_kaehler_basis` and the differential characterisation; `TauCeti.finiteDimensional_kaehlerDifferential_iff` and `TauCeti.finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential` are `kaehler_finiteDimensional_iff`; `TauCeti.exists_isPBasis` and `TauCeti.IsPBasis.finite_iff_finiteDimensional` are the remaining sentences. By the rules for a roadmap on main, §0.23 keeps its statement and gains an *In Tau Ceti:* line naming these, and the two restated theorems leave `Suggested.lean`. The new §0.27 already cites two of these declarations, so it would read the same afterwards.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.27(a) criterion | `K = k(t)`, `x = (t)`, `∂ = d/dt`; `y = (t+t^p)`, `(t^p)` | `det = 1 + p·t^(p−1) = 1`, and `t = y − t^p ∈ K^p(y)`; `det = 0`, `t^p ∈ K^p` | iff holds both ways | none |
| 0.27(a) degenerate | `N = 0` (forces `K` perfect); `K = k(s,t)`, `y = (t,t)` | empty `det = 1 ≠ 0`, empty family a p-basis; `det[[0,1],[0,1]] = 0`, repeated member not p-independent | holds | none |
| 0.27(a) chain rule | `k(s,t)`: `x = (s,t)`, `y = (s+t,t)`, `z = (s+t, st)` | `J_x(y) = 1`; `J_y(z) = det[[1,0],[t,s−t]] = s−t`; `J_x(z) = det[[1,1],[t,s]] = s−t` | `s−t = 1·(s−t)` | none |
| 0.27(a) Lean, `hD` | index convention `D j (x i) = δ_ij`, matrix `(D j (y i))_ij` | rows `y_i`, columns `∂_j`: README's `det(∂_j y_i)`; `Derivation ℤ K K` is every derivation | README = Lean | none |
| 0.27(b) square-zero step | `B = K[ε]/ε²`, `φ = id`, `b = (t+ε)` on `k(t)` | `(a+ε)^p = a^p`; `ψ(f) = f + f′ε`; `ψ(t^p) = t^p = (t+ε)^p`; `k`-linear as `k = k^p` | unique lift, as the route says | none |
| 0.27(b) induction | `B/I^(m+1) → B/I^m` | kernel `I^m/I^(m+1)` has square zero for `m ≥ 1` (`2m ≥ m+1`); limit exists and is unique by completeness and separatedness | sound | none |
| 0.27(b) degenerate ideals | `I = 0`; `I = ⊤` | `I = 0`: `ψ = φ`, `b_i = φ(x_i)` forced; `I = ⊤`: Hausdorff gives `B = 0`, excluded by `CharP B p` | holds / vacuous | none |
| 0.27(b) `τ` and its Check | `B = K⟦T⟧`, `I = (T)`, `x = (t)` | Taylor shift; `τ(t^p) = (t+T)^p = t^p + T^p` | holds; Lean use needs `CharP K⟦T⟧` by hand | C01 |
| Lean binder `[CharP B p]` | `B` a `k`-algebra, `char k = p` | `(n:B)` is `0` if `p ∣ n`, else a unit: `CharP B p ⟺ B ≠ 0`; probe fails without the instance, passes with it | redundant binder | C01 |
| 0.27(c) equivalence | `k` perfect, `K = k(t)`: `(t)`, `(t^p)`; `K = k`, empty family | `(t)`: both sides true; `(t^p)`: not a p-basis, `k(t)/k(t^p)` purely inseparable; empty: both true | iff holds both ways | none |
| 0.27(c) count | `K = k(s,t)`, `x = (s+t,t)` | `J = det[[1,1],[0,1]] = 1`, p-basis by (a); `N = 2 = trdeg` | agrees with (a) | none |
| Route (c), converse | least-degree relation `P(x) = 0` | `Σ ∂_iP(x)·dx_i = 0`, so `∂_iP(x) = 0`, `∂_iP = 0`, `P = Q^p`, `Q(x) = 0`, `deg Q < deg P` | sound over perfect `k` | none |
| Check, perfectness in (c) | `k = F_p(s)`, `K = F_p(u)`, `u^p = s` | `{u}` a p-basis (1 member); `trdeg(K/k) = 0` | true; (c) fails without perfectness | none |
| consumer entry (lines 5404–5406) | PartIII §§2.1, 2.4, 3.2, 4.1 | §2.1 *Needs:* cites §0.23; §§2.4, 3.2, 4.1 *Needs:* cite §0.27, using (a), (b)+(c), (c) | true; a second consumer unnamed | C02 |
| §0.23 (untouched) | Tau Ceti at the pin | `IsPBasis.kaehlerBasis`, `finiteDimensional_kaehlerDifferential_iff`, `finrank_…_eq_pow_finrank_kaehlerDifferential`, `exists_isPBasis` present | realised in Tau Ceti | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.27 | §0.23 (this roadmap) | yes | yes: finite p-bases and their characterisation by differentials | own section; no other roadmap cited |
| consumer entry | ResolutionInPositiveCharacteristicPartIII §2.1 | yes, at this head | its *Needs:* cites §0.23 | consumer citation |
| consumer entry | ResolutionInPositiveCharacteristicPartIII §§2.4, 3.2, 4.1 | yes, at this head | each *Needs:* cites §0.27; clauses (a), (b) and (c), (c) | consumer citation |

- Previous review: no finding to check; its four small corrections (C01–C04 there) are unrepaired at this unchanged head and are restated above after fresh verification.
- Source locators: §0.27 cites no source; each clause is derived in its route from §0.23 and named declarations, and the derivation was checked step by step (rows above). Seeded sample: none of the fifteen sampled targets lies in changed or affected text.
- Library declarations opened at the pins: Mathlib `Algebra.FormallyEtale.iff_isSeparable` (`Mathlib/RingTheory/Etale/Field.lean`, under `EssFiniteType`), `exists_isTranscendenceBasis_and_isSeparable_of_perfectField` (`Mathlib/FieldTheory/SeparablyGenerated.lean`, `PerfectField` and `EssFiniteType`, the hypotheses of Lean (c)), the power-series completeness instance; Tau Ceti `TauCeti.IsPBasis`, `isPBasis_iff_fintype`, `IsPBasis.derivationEquiv`, `isPBasis_iff_linearIndependent_and_span_D`, `IsPBasis.coordDerivation`. Neither library states (a), (b) or (c): Mathlib has no p-basis, and the four Tau Ceti files on `IsPBasis` have no determinant, lift or transcendence-basis statement.
- Cross-roadmap: the consumer entry resolved against ResolutionInPositiveCharacteristicPartIII and DefectOfValuedFields at this head; the §0.27 of ResolutionInPositiveCharacteristicPartV read at its head (C03).
- Automatic checks: all passed at this head. My runs: "depcheck: 164 roadmaps, 885 edges, 0 problem(s)" and "sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD block)". No change outside the four roadmap folders of the pull request.
- Elaboration: `lake env lean` of `Suggested.lean` gives eleven `sorry` warnings and nothing else. `#check @` of the three new declarations matches README 0.27(a)–(c) clause by clause; no binder is lost (they use no section variable). The chain rule of (a) and the `τ` special case of (b) are README-only, as corollaries.
- One-tactic probes (`simp [IsPBasis]`, `rfl`, `aesop`) close none of the three new theorems.
- Placement and record: §0.27 is the last unit of Layer 0, before its Examples; no existing line or id changes; no layer removed or retitled; no fingerprint of an existing unit changes; the declarations stand after the namespace's end under full names, with no new command.
- Filed text: none found.

Downstream use: PartIII §3.2 step 1 (the shift `τ`), 6 clauses: `k` perfect → `PerfectField k`; `char K = p` → `CharP K p`; finite p-basis → `DerivedDeRham.IsPBasis`; `K⟦T⟧` complete for `(T)` → Mathlib instance; `char K⟦T⟧ = p` → `charP_of_injective_algebraMap`, by hand (C01); unique lift → 0.27(b). The application elaborates on a copy of the file.

Downstream use: PartIII §2.4 (`J_x(y) ≠ 0`), 4 clauses: dual derivations → Tau Ceti `TauCeti.IsPBasis.coordDerivation`; non-vanishing for a p-basis `y` → 0.27(a) Lean; chain rule → 0.27(a), README; determinant → Mathlib `Matrix.det`.

Downstream use: DefectOfValuedFields §8.5 and PartIII §§3.2(iii), 4.1 (count and transcendence basis), 4 clauses: `k` perfect → `PerfectField k`; `K/k` finitely generated → `Algebra.EssFiniteType k K`; p-basis ⟺ separating transcendence basis → 0.27(c) Lean, first conjunct; `N = trdeg` → second conjunct.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra and PrismaticCohomology (searched on main and at the open heads for p-bases with Jacobians or separating transcendence bases); nothing shared. The other open additions of a §0.27 are to this same roadmap, which owns them all (C03).

Source independence: changed passages only; 6 passages (the statement, the route, the Checks, three docstrings) compared with 1 source, the Stacks Project lemma on p-bases and differentials that §0.23 cites (Tag 07P2), none shared; §0.27 cites no source and none of the cached texts treats p-bases; largest share of the README's locators Bhatt12; contents not compared, since no layer is added, removed or reordered.

Research link: §0.27 extends the p-basis theory of §0.23 (Matsumura, Commutative Ring Theory, §26; Stacks Tag 07P2), which Layer 0 uses for F-finiteness; the roadmap's headline targets are the derived de Rham comparisons and the description of `A_cris` of Bhatt, 2012. Rests on the README's Summary and sources.

Scope: mainstream mathematics — §0.27 states textbook p-basis theory of fields of characteristic p: Matsumura, Commutative Ring Theory, Cambridge University Press, 2nd ed. 1989, §26 (cited in §0.23; not opened), and Stacks Project Tag 07P2 (opened). No cited work is by the pull request's author; a maintainer has decided the pull request is in scope.

## Not verifiable

- Matsumura, *Commutative Ring Theory*, §26 (cited in §0.23, the textbook home of §0.27's results): no legal copy found; §0.27 cites no source and its derivation was checked directly, so no stated result depends on it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
