# Review of DerivedDeRhamCohomology (pull request #9170 at 73c8dcc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 91 changed lines since `f4e66f8`. Accepted: the new §0.27 (the Jacobian criterion with its chain rule, unique lifts along a finite p-basis into complete algebras, and p-bases as separating transcendence bases over a perfect field), its three Lean statements and the new consumer entry are true, agree with each other, are stated nowhere else at the pins or in another roadmap, and elaborate. Checked: every clause and Check computed on `k(t)` and `k(s,t)` and in the degenerate cases, one-tactic probes, a Lean probe of the consumer's Hasse–Schmidt instance, and the dependency and section checks. No finding; four small corrections (one about untouched text in §0.23), no format notes, nothing left for a human to decide.

## C01 — The binder `[CharP B p]` in the Lean form of 0.27(b) follows from the `k`-algebra structure, yet the consumer's main use must supply it by hand

ResolutionInPositiveCharacteristicPartIII §3.2 applies 0.27(b) to `B = K⟦T⟧`, `I = (T)`. Mathlib has the instance `IsAdicComplete (Ideal.span {X}) (PowerSeries R)` at the pin (`Mathlib/RingTheory/AdicCompletion/Completeness.lean`), but no `CharP (PowerSeries K) p` instance. Elaborated against this `Suggested.lean`, the application of `DerivedDeRham.existsUnique_lift_of_isPBasis` to `PowerSeries K` fails with "failed to synthesize CharP (PowerSeries K) p". It elaborates once `charP_of_injective_algebraMap (algebraMap K (PowerSeries K)).injective p` is supplied.

The binder adds nothing. `k` has characteristic `p`, being a subfield of `K`. So `(n : B)` is `0` when `p ∣ n` and a unit otherwise, which makes `CharP B p` equivalent to `B ≠ 0`. For `B = 0` the conclusion holds trivially. The README's "a `k`-algebra of characteristic `p`" (line 419) may stay. In the Lean (line 215), dropping `[CharP B p]` keeps the statement true and lets the τ special case apply directly. Alternatively, the docstring could name the instance a caller supplies.

## C02 — The new downstream-consumers entry names only ResolutionInPositiveCharacteristicPartIII, though DefectOfValuedFields §8.5 in this pull request also rests on clause (c) of §0.27

At this head, `TauCetiRoadmap/DefectOfValuedFields/README.md` §8.5 cites clause (c) three times in its route (lines 1582, 1587 and 1597) to count p-bases. It cites the section by its title on its *Needs:* line (lines 1602–1604). The entry at lines 5404–5406 of this README is true, but a reader of the consumers list will not see §8.5. The supplier-addition rule allows a second sentence for another consumer served by the same change, for example: "DefectOfValuedFields §8.5 uses clause (c) of §0.27 to count the members of a p-basis of a function field and of its residue field."

## C03 — DerivedDeRhamCohomology §0.27 is also added, with other content, by four other open pull requests; the second to merge renumbers its addition and its citations

The pull requests of ResolutionInPositiveCharacteristicPartV (#7897), PartVI (#9165), PartVII (#9143) and PartII (#9181) each add a different §0.27 to this README. The description already fixes the order: PartV first, then this pull request, whose section then takes the next free id. ResolutionInPositiveCharacteristicPartIII's citations of §0.27 must follow that id. DefectOfValuedFields §8.5 cites the section by its title and needs no change. PartII's §0.27 also cites this section by its title. None of the four adds a Lean declaration whose name clashes with the three added here.

## C04 — Untouched text: README §0.23 (lines 296–334) and `Suggested.lean` (lines 49–85): the pinned Tau Ceti now proves §0.23, so §0.23 should name the declarations and `Suggested.lean` should not restate them with `sorry`

This is for a separate pull request; this change does not touch §0.23. At the Tau Ceti pin:

- `TauCeti.IsPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`) is the p-basis of §0.23. `TauCeti.isPBasis_iff_fintype` makes `DerivedDeRham.IsPBasis` its finite-family unfolding; an `example` closing the equivalence by that one lemma elaborates.
- `TauCeti.IsPBasis.kaehlerBasis` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (`TauCeti/RingTheory/Kaehler/PBasis.lean`) prove `pBasis_kaehler_basis` and the differential characterisation.
- `TauCeti.finiteDimensional_kaehlerDifferential_iff` and `TauCeti.finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential` prove `kaehler_finiteDimensional_iff`. Each takes any base whose image lies in `k^p`, so `ZMod p` included.
- `TauCeti.exists_isPBasis` and `TauCeti.IsPBasis.finite_iff_finiteDimensional` prove the remaining sentences.
- The five Checks are the examples of `TauCeti/Examples/RingTheory/Kaehler/PBasis.lean`.

By the rules for a roadmap on main, §0.23 keeps its statement and gains an *In Tau Ceti:* line naming these declarations, and the two restated theorems leave `Suggested.lean`. If `DerivedDeRham.IsPBasis` is then replaced by `TauCeti.IsPBasis`, the three statements of §0.27 would carry over unchanged in content.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.27(a) criterion | `K = k(t)`, `x = (t)`, `∂ = d/dt`; `y = (t+t^p)`, `(t^p)` | `det = 1 + p·t^(p−1) = 1 ≠ 0`, and `t+t^p` generates over `K^p`; `det = 0`, `t^p ∈ K^p` | holds in both directions | none |
| 0.27(a) degenerate | `N = 0`, `K` perfect; `K = k(s,t)`, `x = (s,t)`, `y = (t,t)` | empty `det = 1`, empty family a p-basis of perfect `K`; `det[[0,1],[0,1]] = 0`, repeated member not p-independent | holds | none |
| 0.27(a) chain rule | `K = k(s,t)`: `x = (s,t)`, `y = (s+t,t)`, `z = (s+t, st)` | `J_x(y) = 1`, `J_y(z) = det[[1,0],[t, s−t]] = s−t`, `J_x(z) = det[[1,1],[t,s]] = s−t` | `s−t = 1·(s−t)` | none |
| 0.27(b) square-zero step | `B = K[ε]/ε²`, `I = (ε)`, `φ = id`, `b = (t+ε)` on `k(t)` | `ψ(f) = f + f′(t)ε`; `ψ(t^p) = t^p = (t+ε)^p`; `ψ` is `k`-linear since `f′ = 0` on `k` | unique lift, as the route says | none |
| 0.27(b) degenerate ideals | `I = 0`; `I = ⊤` | `I = 0`: `ψ = φ` forced, `b_i = φ(x_i)`; `I = ⊤`: Hausdorff forces `B = 0`, excluded by `CharP B p` | holds / vacuous | none |
| 0.27(b) τ and its Check | `B = K⟦T⟧`, `I = (T)`, `x = (t)` | τ is the Taylor shift; `τ(t^p) = (t+T)^p = t^p + T^p = τ(t)^p` | holds; Lean instance needs `CharP K⟦T⟧` by hand | C01 |
| Lean binder `[CharP B p]` | `B` a `k`-algebra, `char k = p` | `(n:B) = algebraMap(n:k)`: `0` if `p ∣ n`, a unit otherwise; so `CharP B p ⟺ B ≠ 0`; `B = 0` trivial | redundant binder | C01 |
| 0.27(c) equivalence | `k` perfect, `K = k(t)`: `x = (t)`, `(t^p)`; `K = k`, empty `x` | `(t)`: both sides true; `(t^p)`: not a p-basis, `k(t)/k(t^p)` inseparable; empty: both true | holds in both directions | none |
| 0.27(c) count | `K = k(s,t)`, `x = (s+t, t)` | `J = det[[1,1],[0,1]] = 1`, a p-basis by (a); `N = 2 = trdeg` | agrees with (a) | none |
| Check on (c), perfectness | `k = F_p(s)`, `K = F_p(s^(1/p))` | `{s^(1/p)}` a p-basis of `K ≅ F_p(u)`; `trdeg(K/k) = 0 ≠ 1` | true; refutes (c) without perfectness | none |
| Route (c), converse | least-degree relation `P(x) = 0` | `Σ ∂_iP(x)·dx_i = 0` gives `∂_iP(x) = 0`, so `∂_iP = 0`, `P = Q^p`, `Q(x) = 0`, `deg Q < deg P` | sound over perfect `k` | none |
| Opening sentence, derivations | `K = k(t)`, `D = f·d/dt` | `D = D(t)·∂_1` with `∂_1 = d/dt` | holds | none |
| consumer entry | PartIII *Needs:* lines of §§2.1, 2.4, 3.2, 4.1 | §0.23 at its line 348; §0.27 at lines 451, 540, 738; clauses (a), (b), (c) used as stated | true; DefectOfValuedFields §8.5 unnamed | C02 |
| §0.23 (untouched) | Tau Ceti at the pin | `IsPBasis.kaehlerBasis`, `finiteDimensional_kaehlerDifferential_iff`, `finrank_…_eq_pow_finrank_kaehlerDifferential`; bridge by `isPBasis_iff_fintype` elaborates | realised in Tau Ceti | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.27 | §0.23 (this roadmap) | yes | yes: finite p-bases and their differential characterisation | own section, not a supplier |
| consumer entry | ResolutionInPositiveCharacteristicPartIII §2.1 | yes, at this head | its *Needs:* cites §0.23 | consumer citation |
| consumer entry | ResolutionInPositiveCharacteristicPartIII §§2.4, 3.2, 4.1 | yes, at this head | each *Needs:* cites §0.27; clauses (a), (b)+(c), (c) | consumer citation |

- Source locators: §0.27 cites no source. Its route derives each clause from §0.23 and named library declarations. I opened Stacks Lemma 15.48.2 (Tag 07P2), which gives the differential characterisation that (a) and (c) rest on. Seeded sample: none of the 15 sampled targets lies in the changed or affected text.
- Library declarations opened at the pins:
  - Mathlib: `Algebra.FormallyEtale.iff_isSeparable` (`Mathlib/RingTheory/Etale/Field.lean`, needs `EssFiniteType`); `exists_isTranscendenceBasis_and_isSeparable_of_perfectField` (`Mathlib/FieldTheory/SeparablyGenerated.lean`, same hypotheses as the Lean (c)); the power-series adic-completeness instance.
  - Tau Ceti: `TauCeti.IsPBasis`, `isPBasis_iff_fintype`, `IsPBasis.derivationEquiv`, `isPBasis_iff_linearIndependent_and_span_D`, `IsPBasis.coordDerivation`.
  - Neither library states (a), (b) or (c). Tau Ceti's function-field differential results are a transcendence-degree-one special case only.
- Cross-roadmap: the consumer entry was resolved against ResolutionInPositiveCharacteristicPartIII at this head, and DefectOfValuedFields §8.5 was read. The §0.27 of PartV, PartVI, PartVII and PartII was read at their heads. PartV's (a) proves formal smoothness of rings with a p-basis by the same square-zero lift, without the uniqueness or the complete target of (b). PartII's (b) and (d) generalise (a) and (b) to rings and cite this section. Neither restates (c) for fields.
- Automatic checks: all passed at this head. My dependency check printed "depcheck: 153 roadmaps, 800 edges, 0 problem(s)"; my section check printed "sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD block)". My rerun of the full gate passed every check, except that it counted ResolutionInPositiveCharacteristicPartIII's three files as outside the folder; that folder is the pull request's own roadmap.
- Elaboration: `lake env lean` of `Suggested.lean` gives `sorry` warnings only (11 declarations). `#check @` of the three new declarations matches README 0.27(a)–(c) clause by clause, and no binder is dropped.
- One-tactic probes (`simp`, `rfl`, `infer_instance`, `exact fun _ => by simp`) close none of the three new theorems.
- Fingerprints: no existing unit of this folder changes; the change only appends.
- Filed text: none found.

Downstream use: PartIII §3.2 step 1 (the shift τ), 6 clauses: `k` perfect → `PerfectField k`; `char K = p` → `CharP K p`; finite p-basis → `DerivedDeRham.IsPBasis`; `K⟦T⟧` complete for `(T)` → Mathlib instance; `char K⟦T⟧ = p` → `charP_of_injective_algebraMap`, by hand (C01); unique lift → 0.27(b). The application elaborates against this `Suggested.lean`.

Downstream use: PartIII §2.4 (Jacobian and the cocycle (o)), 4 clauses: dual derivations → Tau Ceti `TauCeti.IsPBasis.coordDerivation`; `J_x(y) ≠ 0` for p-bases → 0.27(a) Lean; chain rule → 0.27(a), README only; `Matrix.det` → Mathlib.

Downstream use: DefectOfValuedFields §8.5 and PartIII §§3.2(iii), 4.1 (count, transcendence basis), 4 clauses: `k` perfect → `PerfectField k`; `K/k` finitely generated → `Algebra.EssFiniteType k K`; p-basis ⟺ separating transcendence basis → 0.27(c) Lean; `N = trdeg` → 0.27(c) Lean, second conjunct.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra and PrismaticCohomology on main, and searched the open heads that change them. None states Jacobians, lifts along p-bases or the transcendence-basis comparison, so nothing is shared. The other DerivedDeRhamCohomology §0.27 additions are owned by this roadmap as well (C03).

Source independence: changed passages only. I compared §0.27's statement, route and Checks, the three docstrings and the consumer entry with Stacks Lemma 15.48.2 (Tag 07P2), the one opened text on their subject: no shared wording. The section cites no source and none of the cached sources (Roby, Bhatt12, Avr77) treats p-bases. The README's largest share of locators is Bhatt12 (56 bracketed citations). Arrangement not compared: no layer is added, removed or reordered.

Research link: §0.27 extends the p-basis theory of §0.23 (Matsumura §26; Stacks Tag 07P2). Layer 0 uses that theory for F-finiteness (§0.24, after [DM] and [CMM]). The roadmap's headline targets are the derived de Rham comparisons and the `A_cris` description of Bhatt 2012 (README Summary and [Bhatt12]). This rests on the README.

Scope: mainstream mathematics — §0.27 states textbook p-basis theory of fields in characteristic p, from Matsumura, Commutative Ring Theory, Cambridge University Press, 2nd ed. 1989, §26 (cited in §0.23, not opened), and Stacks Project Lemma 15.48.2, Tag 07P2 (opened). No cited work is by the pull request's author.

## Not verifiable

- Matsumura, *Commutative Ring Theory*, §26 (cited in §0.23; the standard text for §0.27's results): no legal copy; §0.27 cites no source, so no stated result depends on it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
