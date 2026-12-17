# Review of ReductiveGroups (pull request #6701 at 11b3c3e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 619 changed lines since `ecfde0d`. Accepted: no finding remains. The four remarks of the previous review that lay inside this folder are repaired (the EndoscopicTransferAndUnitaryTraceComparison §1.3 sentence, the §7a.6 locators, the two Tau Ceti contracts for §7.5's Lean statements, the commutative Lang-map theorems), and the unitary-group section is now §9D.11, so it no longer shares an id with the inner-twist section `main` has gained. I recomputed the adversarial instances for the fourteen new sections, reread the Steinberg 1965 and SGA 1 locators and opened every newly named Tau Ceti declaration at the pin. There are two small corrections and no format note, none blocking. One deferred finding stands (ownership still held by three roadmaps on `main`), which only a change outside this folder settles; nothing else is left for a human to decide.

Repair of the previous review's remarks:

- R01 — not repaired: deferred (D01)
- C01 — repaired: the scope paragraph (line 50) now reads "EndoscopicTransferAndUnitaryTraceComparison §1.3 sets three statements of §7.5 as targets of its own … they are the characteristic-zero case of §7.5 (a), (c) and (d)", which is what §1.3 on `main` says.
- C02 — repaired: §7a.6 now cites "Dudas–Michel 2015, Theorem 7.3, p. 24, for the surjectivity" and "SGA 1, Exposé II, Corollaire 4.6, p. 32, for the differential criterion"; the References entry matches and has lost its †.
- C03 — settled (D02): the section is §9D.11 at this head.
- C04 — not repaired: the description's ReductiveGroups bullet is unchanged (C01 below).
- N01 — repaired: the supplier contracts name `TauCeti.HopfIdeal.vanishingIdeal`, `TauCeti.HopfIdeal.le_vanishingIdeal_iff` and `TauCeti.HopfAlgebra.IsSemisimplePoint` with their files.
- N02 — repaired: §7a.6 and a new contract bullet name `TauCeti.GroupScheme.langMap`, `isPullback_langMap`, `etale_langMap` and `surjective_langMap`.

## C01 — The description's ReductiveGroups bullet leaves out changes a reader needs to know about

The bullet "**ReductiveGroups (14).** Centralizers of semisimple elements, regular unipotent elements, …" lists topics only. It does not say that two layers are new (7h and 7i), that `Suggested.lean` gains two theorems (§7.5 (a) and (c): `reductive_identityComponent_centralizer`, `geometricallyConnected_centralizer_of_simplyConnected`), or that the roadmap gains RepresentationTheory/InductionRestriction and RepresentationTheory/SemisimpleAlgebras as suppliers and cites SchemeAndStackFoundations §§1.1 and 1.15 for §7a.6.

A sentence such as "It adds Layers 7h and 7i and two `Suggested.lean` theorems for §7.5, and takes InductionRestriction and SemisimpleAlgebras as new suppliers" would cover it.

## C02 — §7a.6 is added to this README by #3027 as well

Both this pull request and #3027 add §7a.6 "The Lang map as a finite étale torsor", and the two texts now differ (this head has the repaired locators and the paragraph on the commutative case). The second of the two to merge renumbers its addition and its citations, or, as the description intends for #3027, drops its copy when `main` is merged there; DeligneLusztigTheory's citations of ReductiveGroups §7a.6 then stay valid.

## Deferred findings

- D01 — stands
- D02 — resolved: `main` now has §9D.10 "Inner twists over an arbitrary field"; this head numbers the unitary-group section §9D.11 and cites it so throughout.

## Verified sound

| statement | instances tried | value on the README side | value on the other side | result | change |
|---|---|---|---|---|---|
| §7.5 (a), (b) roots and generation | `GL₃`, `s = diag(a,a,b)`, `a ≠ b` | roots with `α(s)=1`: `±(e₁−e₂)`; dim `3+2 = 5` | `C = GL₂×GL₁`, dim `4+1 = 5` | holds | none |
| §7.5 (c), (d) | `PGL₂`, char ≠ 2, `s = [diag(1,−1)]` | `α(s) = −1`: regular, `C° = T` | `wsw⁻¹ = −s ≡ s`: two components; derived group not simply connected; Steinberg 2.10 gives the same example | holds | none |
| §7.5 (d) commutative ⇒ torus | `SL₂`: `diag(t,t⁻¹)`, `t² ≠ 1`; `s = −1` | `C = T`; `C = SL₂` | first commutative, a torus; second not commutative | holds | none |
| Lean §7.5 theorems | `GL₂`, `s = diag(1,2)` | vanishing ideal of the centraliser of `s` in `G(k)` | ideal `(b, c)`: diagonal torus; `le_vanishingIdeal_iff` makes it the closure | holds; binders explicit | none |
| 7C.6 | `GL₂`, `u = [[1,a],[0,1]]`; `GL₃` with `u₂₃ = 0` | `a ≠ 0`: `dim C = 2` = rank | `rank(u−1) = 1` in `GL₃`: two Jordan blocks, not regular | holds | none |
| §7a.4 cells | `GL₂(F_q)` | `q(q−1)² + q²(q−1)² = q(q−1)(q²−1)` | `(q²−1)(q²−q)`; `q = 2`: 6 | holds | none |
| §7a.5 types | `GL₂`, `w = s` | fixed points `diag(a, a^q)` | order `q²−1` | holds | none |
| §7a.6 torsor | `𝔾_a`, `𝔾_m` | `x^q − x`, differential `−1`; `t^{q−1}` | kernels `F_q`, `μ_{q−1}`; SGA 1 II 4.6: iso on differentials ⇔ étale | holds | none |
| §7a.6 commutative case (new sentence) | `𝔾_m`; a non-abelian `G` | `g⁻¹F(g) = t^{q−1}` | library `F(g)g⁻¹ = u^{q−1}` (`Gm.pointsMulEquiv_comp_langMap`); the two differ for non-abelian `G`, sentence restricted to commutative `G₀` | holds | none |
| 7b.1 / 7c.1 transitivity | `GL₃`, `q = 2`, `M = GL₂×GL₁` | `(q²+q+1)(q+1) = 21` | `[GL₂:B₂]·[GL₃:Q] = 3·7 = 21` | holds | none |
| §7h.1 | `GL₂(F₂) ≅ S₃` | sign has no `U^F`-fixed vector: cuspidal | sign⊗sign trivial, not cuspidal | holds | none |
| §7h.2 partition | `GL₂(F_q)` | `2(q−1)+½(q−1)(q−2)+½q(q−1)` | `(q−1)(q+1) = q²−1` classes | holds | none |
| §7h.3 | `GL₃`, `T`, `1`, `q = 2` | multiplicities `1, 2, 1` | `1 + 2·6 + 8 = 21` flags; `1+4+1 = 6 = ⎮S₃⎮` | holds | none |
| §7i.2 multiplicity one | `SL₂(F₃)`; `GL₂(F₂)` | `dim Γ = ⎮G^F⎮/⎮U^F⎮` | `24/3 = 8`; `6/2 = 3` | holds | none |
| §7i.3 | `GL₂`; `SU₃`, `J = ∅` | `(q−1)(q−2)+(q−1)`; `q²−1` | `(q−1)² = ⎮T^F⎮`; `⎮T^F⎮ = q²−1` | holds | none |
| §9D.11 | `ℚ(i)`, `n = 1` | `⎮(3+4i)/5⎮² = (9+16)/25 = 1` | a point of `U(1)(ℚ)` | holds | none |
| 9E value of `q` | `²B₂`, `q² = 2` | `q⁴(q²−1)(1+q⁴) = 4·1·5` | `⎮Sz(2)⎮ = 20` | holds | none |
| Scope sentence on Endoscopic §1.3 | §1.3 on `main` | "sets three statements of §7.5 as targets of its own", characteristic zero | §1.3: reductivity over `F̄`, connectedness for simply connected `G_der`, torus criterion, as its targets | holds | none |
| Seeded sample | 7.5 (the only sampled target in changed text) | Steinberg 1965, 2.7 (a), 2.8, 2.11, pp. 53–54, semisimple `G` | steinberg-1965 lines 198–234: same statements on printed pp. 53–54 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7a.6 | SchemeAndStackFoundations §1.1 | yes | yes | descent of quasi-coherent modules |
| §7a.6 | SchemeAndStackFoundations §1.15 | yes | yes | torsors under flat finitely presented groups |
| §7c.1 | InductionRestriction Layer 0 | yes | yes | induction in stages |
| §7h.3 | SemisimpleAlgebras Layers 1–2 | yes | yes | Schur, isotypic components, Artin–Wedderburn |
| §7i.1 | InductionRestriction Layer 2 | yes | yes | induced representations |
| §7i.2 | InductionRestriction Layers 2–4 | yes | yes | Frobenius reciprocity, Mackey, intertwining numbers |
| §7i.3 | InductionRestriction Layers 0 and 3 | yes | yes | stages, Mackey |
| Layer 9D (contract) | EtaleCohomologyFoundations F.0.1–F.0.2 | yes | yes | records a use already on `main` |
| Scope paragraph | FourierDeligneTransform §2.1 | yes | yes | commutative Lang torsor |
| Scope paragraph | EndoscopicTransferAndUnitaryTraceComparison §1.3 | yes | yes | its own characteristic-zero targets, as the sentence now says |

- Source locators checked against the text this round: Steinberg 1965, 2.7 (a), 2.8, 2.10, 2.11 (printed pp. 53–54); SGA 1, Exposé II, Corollaire 4.6 (printed p. 32, sga1 line 1607). The Dudas–Michel locators are unchanged since the previous review, which read them.
- Library declarations opened at the pin: `TauCeti.HopfIdeal.vanishingIdeal`, `le_vanishingIdeal_iff` (`HopfIdeal/Points/Vanishing.lean`); `TauCeti.HopfAlgebra.IsSemisimplePoint` (`Representation/SemisimplePoint/Basic.lean`); `TauCeti.GroupScheme.langMap`, `isPullback_langMap` (`Lang/Basic.lean`), `etale_langMap` (`Lang/Etale.lean`, needs locally of finite presentation), `surjective_langMap` (`Lang/Surjective.lean`, needs also geometrically connected). Each matches the README's description.
- Cross-roadmap citations resolved on `main`: 10 (table above). No other folder of the pull request cites §9D.10 or §9D.11; LanglandsParametersAndPacketsDictionary cites §9D.10 for inner twists, which is `main`'s section.
- Comparison with the merge base: no layer or item removed; Layer 9E keeps its id and subject with a longer title; `main`'s §9D.10 is intact and §9D.11 follows it.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 135 edges, 0 problem(s)`. No change outside the pull request's own folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `sorry` warnings (15). `Suggested.lean` is unchanged since the previous review, whose check of the elaborated types of the two new theorems stands.
- Downstream use: §7.5 (a) in Lean, 4 clauses: reductive `G` → `reductiveCommHopfAlgProperty`; semisimple `s` → `IsSemisimplePoint`; `C_G(s)` → `vanishingIdeal (centralizer {s})`; identity component → `FiniteTypeCommHopfAlgCat.identityComponent`.
- Downstream use: §7.5 (c) in Lean, 5 clauses: as above, plus derived group → `derivedDefiningIdeal` with `semisimple_derived`; simply connected → `simplyConnectedSemisimpleCommHopfAlgProperty`; connected → `geometricallyConnectedCommHopfAlgProperty`.

Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems, FlagVarieties, ReductiveGroupsPartIII and FiniteReductiveGroups; the first five share nothing with the change; FiniteReductiveGroups (with OrbitMeasuresOnAdelicGroups §4.1 and HermitianFormsAndLattices §0.2) shares the new sections, owner unsettled on `main` (D01, deferred).

Source independence: changed passages only; the 23 lines changed since the previous review compared with 2 sources (Steinberg 1965, SGA 1) and the pinned docstrings, none shared; largest share of the new locators Dudas–Michel 2015, about 15 of 30; no layer added, removed or reordered since the previous comparison of contents (independent).

Research link: Layers 7a–7i are the finite-group inputs of Harish-Chandra theory (Howlett–Lehrer 1994; Dudas–Michel 2015, §§10–11) and of Deligne–Lusztig 1976, which DeligneLusztigTheory consumes; §7.5 and 7C.6 are Steinberg's 1965 theorems on regular elements. Rests on the README's references and the Steinberg and Dudas–Michel texts read.

Scope: mainstream mathematics — the added sections state theorems of Steinberg (Publ. Math. IHÉS 25, 1965, read on Numdam), Deligne–Lusztig (Ann. of Math. 103, 1976), Howlett–Lehrer (J. Algebra 165, 1994) and Digne–Michel (Cambridge University Press, 1991), the last three as the References give them; Dudas–Michel 2015 is lecture notes used for locators. No source is the author's own.

## Not verifiable

- Platonov–Rapinchuk–Rapinchuk 2023, §2.3.3 and Prop. 2.35 (3) (§9D.11): Cambridge University Press, no open copy.
- Steinberg 1968, Thm 8.1†; Humphreys 1995, §§2.2†, 2.11†; Borel, §9.1†; Deligne–Lusztig 1976, §1†; Digne–Michel 1991, Ch. 14†, and 2020†; Digne–Lehrer–Michel 1992, §2† and Thm 2.9†: paywalled or no legal copy found; the README marks them unchecked.

## Source issues

- none

## For the human reviewers

- none
