# Review of ReductiveGroups (pull request #6701 at 6e8ac8e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 596 changed lines since `2eed295`. All fourteen new sections (§7.5, 7C.6, §§7a.4–7a.6, 7b.1, 7c.1, Layers 7h and 7i, §9D.10) and the two new `Suggested.lean` theorems check out mathematically, and their Dudas–Michel and Steinberg locators are correct. The one finding is about ownership, not mathematics. Each of these sections restates a section that a roadmap on `main` still owns: FiniteReductiveGroups, OrbitMeasuresOnAdelicGroups or HermitianFormsAndLattices, all in the RiemannHypothesisForDirichletLFunctions family. The rewrite that hands those sections over to ReductiveGroups is still in #3027, so merging this part alone leaves two owners on `main`. There are also four small corrections and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — The fourteen new sections take over objects that three roadmaps on `main` still own, and nothing in this pull request retires their ownership

Once this merges on its own, `main` has two owners for each of these objects, with near-identical text and Checks and no citation either way. A reader cannot tell which roadmap to cite, and an implementer cannot tell which target is the one to prove. The description says this part "can merge before the rest of #3027", and the scope paragraph (line 45 onwards) claims the objects for ReductiveGroups without naming the other owners.

The duplicates, all on `main`:

| new section here | owned on `main` by |
|---|---|
| §7a.4 | FiniteReductiveGroups §0.1 (same statement and the same `GL₂` and `U₃` Checks) |
| §7a.5 | FiniteReductiveGroups §0.2 |
| §7a.6 | FiniteReductiveGroups §4.1 (a), the Lang torsor |
| 7C.6, with 7i.1 (a) | FiniteReductiveGroups §0.5 |
| 7b.1 with 7c.1 | FiniteReductiveGroups §1.0 |
| §§7h.1–7h.3 | FiniteReductiveGroups §§1.1–1.3 |
| §§7i.1–7i.3 | FiniteReductiveGroups §§2.1–2.3 and 2.6 (a), (b) |
| §7.5 and its two Lean theorems | OrbitMeasuresOnAdelicGroups §4.1, whose `Suggested.lean` declares `reductive_identityComponent_centralizer` and `geometricallyConnected_centralizer_of_simplyConnected` with identical statements |
| §9D.10 | HermitianFormsAndLattices §0.2 (same clauses, same `(3 + 4i)/5` Check) |

FiniteReductiveGroups' "Scope and ownership" on `main` claims rational Borel pairs, rational maximal tori, regular unipotent elements, transitivity, cuspidality, Harish-Chandra series, Gelfand–Graev theory and "the Lang map as a finite étale `G^F`-torsor" as its own. The same paragraph assigns centralisers of semisimple elements to OrbitMeasuresOnAdelicGroups §4.1. The README of ReductiveGroups at this head does not mention any of the three roadmaps. At #3027's head, all three roadmaps rewrite these sections as corollaries citing ReductiveGroups §§7a.4, 7a.5, 7.5, 7C.6, 7c.1, 7h.1–7h.3, 7i.1 and 9D.10.

Ownership belongs here: all three roadmaps already consume ReductiveGroups, so the move goes down the supply order. The smallest repair would be to carry #3027's revisions of FiniteReductiveGroups (the sections listed above and its ownership list), OrbitMeasuresOnAdelicGroups §4.1 (with its two `Suggested.lean` theorems removed) and HermitianFormsAndLattices §0.2 into this pull request. Alternatively, keep them in #3027 and state in the description that this part must merge together with that revision.

## C01 — The scope paragraph calls EndoscopicTransferAndUnitaryTraceComparison §1.3 "a consumer of §7.5", but on `main` that section states the three facts as its own targets

Line 53 says §1.3 "is a consumer of §7.5, not a second supplier". On `main`, §1.3 cites nothing from ReductiveGroups, and its paragraph beginning "The centralizer facts used here are also targets" sets reductivity, connectedness for a simply connected derived group and the torus criterion as its own targets in characteristic zero. One fix is to say that §1.3 keeps these as characteristic-zero targets which §7.5 contains. Another is to revise §1.3 to cite §7.5 (it is later in the merge order, so the citation would point the right way).

## C02 — §7a.6 cites Dudas–Michel Theorem 7.3 for the whole torsor statement, but that theorem is only the surjectivity of the Lang map

At line 3672, Dudas–Michel 2015, Theorem 7.3 (p. 24) states only that the Lang map of a connected affine group is surjective (dudas-michel line 1105). Being étale, finite and a `G^F`-torsor, and the quotient statement, rest on the route and on the unchecked Deligne–Lusztig §1†. Saying "Theorem 7.3, for the surjectivity" would fix it. The differential criterion the route uses is SGA 1, Exposé II, Corollaire 4.6 (sga1 line 1607), which is more precise than "Exposés I–II". The References list marks that locator † while §7a.6 does not.

## C03 — §9D.10 is also the id that #6318 gives to a different section of this README

#6318 adds a §9D.10 "Inner twists over an arbitrary field" to ReductiveGroups. This pull request's §9D.10 (unitary groups) is cited by ReductiveGroupsPartII and GeometryOfNumbersAndQuadraticArithmetic in the same pull request. Whichever of the two pull requests merges second renumbers its addition and its citations.

## C04 — The description's ReductiveGroups bullet leaves out changes a reader needs to know about

The bullet lists the topics, but not that:
- two layers are new (7h and 7i);
- `Suggested.lean` gains two theorems (§7.5 (a) and (c));
- ReductiveGroups gains RepresentationTheory/InductionRestriction and RepresentationTheory/SemisimpleAlgebras as suppliers, and cites SchemeAndStackFoundations §§1.1 and 1.15 for §7a.6;
- the sections take over objects that FiniteReductiveGroups, OrbitMeasuresOnAdelicGroups and HermitianFormsAndLattices own on `main` (R01).

A sentence such as "adds Layers 7h and 7i, two `Suggested.lean` theorems for §7.5, and the InductionRestriction and SemisimpleAlgebras suppliers; these sections replace FiniteReductiveGroups §§0.1–2.6, 4.1 (a), OrbitMeasuresOnAdelicGroups §4.1 and HermitianFormsAndLattices §0.2 as owners" would cover it.

## N01 — The supplier contracts do not list two Tau Ceti declarations that the new Lean theorems use

These are `TauCeti.HopfIdeal.vanishingIdeal` (`HopfIdeal/Points/Vanishing.lean`) and `TauCeti.HopfAlgebra.IsSemisimplePoint` (`Representation/SemisimplePoint/Basic.lean`).

## N02 — §7a.6 could name Tau Ceti's commutative Lang-map theorems

The pin proves the commutative case of §7a.6's étale, surjectivity and pseudo-torsor clauses: `TauCeti.GroupScheme.etale_langMap`, `TauCeti.GroupScheme.surjective_langMap` and `TauCeti.GroupScheme.isPullback_langMap` (`AlgebraicGeometry/GroupScheme/Lang/`).

## Verified sound

| statement | instances tried | value on the README side | value on the other side | result | change |
|---|---|---|---|---|---|
| §7.5 (a), (b) roots and generation | `GL₃`, `s = diag(a,a,b)`, `a ≠ b` | roots with `α(s)=1`: `±(e₁−e₂)`; dim `3+2 = 5` | `C = GL₂×GL₁`, dim `4+1 = 5` | holds | none |
| §7.5 (c), (d) | `PGL₂`, char ≠ 2, `s = [diag(1,−1)]` | `α(s) = −1`: regular, `C° = T` | `wsw⁻¹ = −s ≡ s`: `C/C°` has order 2; derived group not s.c.; Steinberg 2.10 same | holds | none |
| §7.5 (d) commutative ⇒ torus | `SL₂`: `s = diag(t,t⁻¹)` with `t² ≠ 1`, and `s = −1` | `C = T` (torus); `C = SL₂` | first commutative and a torus; second not commutative | holds | none |
| Lean §7.5 theorems | `GL₂`, `s = diag(1,2)` over `k̄` | vanishing ideal of points commuting with `s` | ideal `(b, c)`: diagonal torus, reductive; equals `C_G(s)` since smooth | holds; binders all explicit | none |
| 7C.6 (a), (b) | `GL₂`, `u = [[1,a],[0,1]]`; `GL₃`, `u₂₃ = 0` | `a ≠ 0`: dim `C = 2` = rank; `GL₃`: component along `α₂` trivial | one Borel (`⟨e₁⟩`); `rank(u−1) = 1`: two Jordan blocks, irregular | holds | none |
| §7a.4 cells, Sylow | `GL₂(F_q)`; `U₃(q)`; `q = 2` | `q(q−1)² + q²(q−1)² = q(q−1)(q²−1)`; `q³(q²−1)(q+1)(1+q³)` | `card_GL_field`: `(q²−1)(q²−q)`; `q = 2`: 6; `ℓ` read in `W^F` gives `1+q` (wrong) | holds | none |
| §7a.5 types | `GL₂`, `w = s` | `ṡF(t)ṡ⁻¹ = diag(b^q, a^q)`; fixed points `diag(a, a^q)` | order `q²−1`; `{v : v⁻¹sF(v) = s} = W`, order 2 | holds | none |
| §7a.6 torsor | `𝔾_a`, `𝔾_m`, absolute Frobenius | `x^q − x`, differential `−1`; `t^{q−1}` | kernels `F_q` (`q` points), `μ_{q−1}`; Frobenius bijective on points, differential 0 | holds; DM 7.3 is surjectivity only (C02) | C02 |
| 9E nilpotent differential | `σ(x,y) = (y², x)` on `𝔾_m²`, char 2 | `σ² = (x², y²)` | `dσ = [[0,0],[1,0]] ≠ 0`; `det(dσ − 1) = 1` | holds | none |
| 7b.1 | `GL₃`, `Q ⊃ B₃`, `M = GL₂×GL₁` | `P_M V = B₃` | `B₃ ∩ M = B₂ × GL₁`; DM Prop 8.10 and its proof | holds | none |
| 7c.1 transitivity | `GL₃`, `Λ = ℂ`, `q = 2` | `(q²+q+1)(q+1)` = 21 | `[GL₂:B₂]·[GL₃:Q] = 3·7 = 21` flags | holds | none |
| §7h.1 twisting condition | `GL₂(F₂) ≅ S₃` | sign: no `U^F`-fixed vector, so cuspidal | sign ⊗ sign = trivial, not cuspidal; order 2 = `p` | holds | none |
| §7h.2 partition | `GL₂(F_q)` | `(q−1)+(q−1)+½(q−1)(q−2)+½q(q−1)` | `q²−1` = number of classes | holds | none |
| §7h.3 dimension | `GL₂, T, 1`; `GL₃, T, 1`, `q = 2` | `dim End = 2`; multiplicities `1, 2, 1` | `Σd² = 6 = ⎮S₃⎮`; `1 + 12 + 8 = 21` flags | holds | none |
| §7i.1 regular characters | `SU₃(q)`; `GL_n` | `q²−1` characters; `q³−q` regular unipotents | `⎮U^F⎮ = q³`, `⎮U*^F⎮ = q`; `t_i/t_{i+1}` onto `(F_q^×)^{n−1}` | holds | none |
| §7i.2 multiplicity one | `SL₂(F_q)`, `q = 3`; `GL₂`, `q = 2`; `D₈` | `3+0+2+2+1 = 8`; `2+0+1 = 3` | `⎮G^F⎮_{p′}`: 8, 3; `D₈`: `Ind ψ = 2ρ₂`, `End = M₂(ℂ)` | holds; negative control valid | none |
| §7i.3 (b), centre | `SU₃`, `J = ∅`; `GL₂`; `SL₂` | `q²−1`; `(q−1)(q−2)+(q−1)`; `q−1` | `⎮T^F⎮`: `q²−1`, `(q−1)²`, `q−1`; `w = 1` killed by `ψ` | holds | none |
| §9D.10 | `ℚ(i)`, `n = 1`; `n = 0`; char 2 | `⎮(3+4i)/5⎮² = 1`; `det ≡ 1` | `U(1)` points; not onto (control); trace-zero `δ` lies in `kˣ` | holds; duplicates HermitianFormsAndLattices §0.2 (R01) | R01 |
| 9E value of `q` | Suzuki `²B₂`, `q² = 2` | `q⁴(q²−1)(1+q⁴) = 4·1·5` | `⎮Sz(2)⎮ = 20` | holds | none |
| Ownership (R01) | §7a.4 vs FiniteReductiveGroups §0.1 on `main` | head lines 45–53 claim ownership | `main` FiniteReductiveGroups "Scope and ownership" claims the same | two owners | R01 |
| Seeded sample | 7.5 only; 1.1, 3.1, 3.3, 3.4, 4.2, 4.3, 6.1–6.3, 7.1–7.3, 8.1, 8.2 untouched and unaffected | 7.5: Steinberg 1965 2.7 (a), 2.8, 2.11, pp. 53–54 | text matches, stated for semisimple `G` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7a.6 | SchemeAndStackFoundations §1.1 | yes | yes | fpqc descent of quasi-coherent modules |
| §7a.6 | SchemeAndStackFoundations §1.15 | yes | yes | fppf torsors under flat finitely presented `G`; a finite constant group qualifies |
| §7c.1 | InductionRestriction Layer 0 | yes | yes | §0.1 induction in stages (RepresentationTheory family) |
| §7h.3 | SemisimpleAlgebras Layers 1–2 | yes | yes | §1.1 Schur, §1.2 isotypic, Layer 2 Artin–Wedderburn (RepresentationTheory family) |
| §7i.1 | InductionRestriction Layer 2 | yes | yes | induced representations |
| §7i.2 | InductionRestriction Layers 2–4 | yes | yes | Frobenius reciprocity, Mackey, intertwining numbers |
| §7i.3 | InductionRestriction Layers 0 and 3 | yes | yes | stages, Mackey |
| Layer 9D (new contract) | EtaleCohomologyFoundations F.0.1–F.0.2 | yes | yes | records a use already in §9D on `main` |
| Scope paragraph | FourierDeligneTransform §2.1 | yes | yes | commutative Lang torsor; the sentence is accurate |
| Scope paragraph | EndoscopicTransferAndUnitaryTraceComparison §1.3 | yes | yes, but as its own targets | C01 |

- Source locators checked against the text: Dudas–Michel Thm 7.3, Cor 7.8 (i), the paragraph after Ex. 7.9, Props 7.10, 7.12 (i)–(iv) with the proof of (iii), 8.10, 9.5, Def 10.2, Lemma 10.3, Props 10.6, 10.8, Thm 10.11, (11.7), Lemma 11.8 (all at the stated pages); Steinberg 1965 2.7 (a), 2.8, 2.11, 3.1, 3.2, 3.3, 4.1, 4.3, 4.5, 4.6, 4.7 d) (pp. 53–60, correct); SGA 1 II 4.6.
- Library declarations opened at the pin: `reductiveCommHopfAlgProperty` (`Reductive/Basic.lean`), `HopfIdeal.vanishingIdeal`, `IsSemisimplePoint`, `simplyConnectedSemisimpleCommHopfAlgProperty`, `derivedDefiningIdeal`, `semisimple_derived`, `geometricallyConnectedCommHopfAlgProperty`, `BialgHom.smoothCommHopfAlgProperty_quotient_centralizerHopfIdeal`, `GroupScheme.etale_langMap`, `surjective_langMap`, Mathlib `Matrix.card_GL_field`.
- Cross-roadmap citations resolved: 10 (table above); duplicates read on `main` and at #3027's head: FiniteReductiveGroups, OrbitMeasuresOnAdelicGroups, HermitianFormsAndLattices.
- Comparison with the merge base: no layer or item removed; Layer 9E keeps its id and subject; renamed headings have no inbound links.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 149 edges, 0 problem(s)`.
- Elaboration: `lake env lean Suggested.lean` gives only `sorry` warnings (15); the elaborated types of the two new theorems keep every binder.
- Downstream use: §7.5 (a) in Lean, 4 clauses: reductive `G` → `reductiveCommHopfAlgProperty`; semisimple `s` → `IsSemisimplePoint`; `C_G(s)` → `vanishingIdeal (centralizer {s})`; identity component → `FiniteTypeCommHopfAlgCat.identityComponent`.
- Downstream use: §7.5 (c) in Lean, 5 clauses: as above plus derived group → `derivedDefiningIdeal` with `semisimple_derived`; simply connected → `simplyConnectedSemisimpleCommHopfAlgProperty`; connected → `geometricallyConnectedCommHopfAlgProperty`.

Overlap check: read GroupSchemesOverABase, ChevalleyGroups, FlagVarieties, RootSystems, FiniteReductiveGroups (main) and ReductiveGroupsPartIII (#4856). GroupSchemesOverABase's universal centraliser of regular elements and ChevalleyGroups' Bruhat cells are distinct objects owned there. FiniteReductiveGroups shares every new finite-group section, owner unsettled (R01). OrbitMeasuresOnAdelicGroups (§7.5) and HermitianFormsAndLattices (§9D.10) were found by object search, also R01.

Source independence: changed passages only; 580 added lines compared with 3 sources (Dudas–Michel 2015, Steinberg 1965, SGA 1) by 8-word runs, with only stock phrases shared, and 19 locator passages compared by hand; largest share of the new locators is Dudas–Michel 2015 (about 15 of 30); contents compared with Dudas–Michel: Layer 7h follows its §§10.2–10.3 only in the order forced by 7c–7e, and Layer 7i has no counterpart there: independent.

Research link: Layers 7a–7i are the finite-group inputs of Harish-Chandra theory (Howlett–Lehrer 1994; Dudas–Michel 2015, §§10–11) and of Deligne–Lusztig 1976, which DeligneLusztigTheory consumes; §7.5 and 7C.6 are Steinberg's 1965 theorems on regular elements. This rests on the README's scope and references and on the Dudas–Michel and Steinberg texts read.

## Not verifiable

- Platonov–Rapinchuk–Rapinchuk 2023, §2.3.3 and Prop. 2.35 (3) (§9D.10): Cambridge University Press, no open copy; the locator is not marked †.
- Steinberg 1968, Thm 8.1†; Humphreys 1995, §§2.2†, 2.11†; Borel, §9.1† (settled uncertified); Deligne–Lusztig 1976, §1†; Digne–Michel 1991, Ch. 14†, and 2020†: paywalled, and the README marks them unchecked.
- Digne–Lehrer–Michel 1992, §2† and Thm 2.9†: the sources service found no legal copy.

## Source issues

- none

## For the human reviewers

- none
