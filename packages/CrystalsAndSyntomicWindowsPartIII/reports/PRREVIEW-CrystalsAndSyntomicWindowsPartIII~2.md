# Review of CrystalsAndSyntomicWindowsPartIII (pull request #9802 at bf267df)
**Verdict:** needs changes

**Summary.** Changes are needed, for one finding, and it is in the section this pull request adds to AdicSpacesPartIV: the route of §F1.19 gets the noetherianity of `B†` at a composite `p` from a faithful flatness that, with the tools the route names, presupposes that noetherianity, so the comparison (and through it weak universality 1.1 and 1.5) is unsupported for composite `p`; one sentence repairs it. The roadmap's own statements, its Lean file (tiny points 2.2(c), the weak logarithm 4.4(f)) and the sampled locators were recomputed and stand. The head is the one the previous review read, so its two small corrections still apply; there are two small corrections and three format notes, and nothing is left for the human reviewers to decide.

## R01 (P2) — In AdicSpacesPartIV §F1.19 the noetherianity of `B†` at a composite `p` rests on a faithful flatness that the named tools give only for a noetherian `B†`

Clauses (i) and (iii) are stated for every natural number `p`, and 1.1(c) uses them so. For `p` not prime the route says (TauCetiRoadmap/AdicSpacesPartIV/README.md, line 6505): "for the other values of `p` the same holds with noetherianity of `B†` obtained from the faithful flatness of the `p`-adic completion of `B` over it". The only derivation of that faithful flatness in the route is twenty lines lower: the completion is flat (Mathlib `AdicCompletion.flat_of_isNoetherian`) and then faithfully flat (Tau Ceti `AdicCompletion.faithfullyFlat_of_le_jacobson`). The first needs the ring it is applied to noetherian; the second takes flatness of the completion as an instance argument (`[Module.Flat S (AdicCompletion J S)]`), and Tau Ceti's own `TauCeti.Dagger.weakCompletion.faithfullyFlat_piAdicCompletion` assumes `[IsNoetherianRing (weakCompletion π S)]`. So for `p = 6`, say, noetherianity of `B†` is derived from itself. Everything after it in the route (`B† = A† ⊗_A B` for a surjection, closed ideals, flatness of `A → A†`, the resolution by negative twists) uses that noetherianity. The formal library breaks the circle by another argument, proving flatness of the completion over `B†` directly as a union of subrings of finite type over complete noetherian rings (OAI26lib, WeakCompletion/Noetherian.lean: stage, DaggerRing.noetherian, where the file's header describes it). The section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds to the same layer states noetherianity for `p` prime only, so nothing cited supplies the composite case.

The smallest change is one sentence in place of the quoted one. Either reduce to primes: for `p = q^k` the dagger rings at `p` and at `q` are the same subring of the same completion (group the terms of `Σ qᵐ y_m` in blocks of `k`; conversely pad with zeros), and for `p = ab` with `a`, `b` coprime `A†` at `p` is the product of `A†` at `a` and at `b` (with integers `ε_n ≡ 1` mod `aⁿ`, `≡ 0` mod `bⁿ` and partial sums `U_n`, `V_n`, the elements `ε_n U_n + (1 − ε_n) V_n` are the partial sums of a sequence of linear growth, integer coefficients being unrestricted); `p = 0` gives `B† = B` and `p = 1` the zero ring. Or say in a sentence how the library gets the flatness without noetherianity, and that this step is the library's.

## C01 — The id F1.19 is given to two different new sections of AdicSpacesPartIV Layer F1

On main Layer F1 ends at F1.18. This pull request adds the Čech comparison as F1.19; the AbelianDualityAndLiftingPartII package on the board gives the same id to its section on weak completeness relative to a subring (the board's latest review of that package records its citations of that section as AdicSpacesPartIV §F1.19), and it is earlier in the merge order. The second to merge renumbers its addition and its citations; here those are the heading in AdicSpacesPartIV and the mentions of §F1.19 in 1.1(c), the *Needs:* of 1.1, the Layer 1 Dependencies, the Scope and ownership, the contracts and the References. This README cites the other section by its title, so nothing else changes.

## C02 — The description says that every roadmap it names other than those on main is a consumer; four are suppliers that are not on main

The description reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The *Needs:* lines of every section cite AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartII (1.1, lines 312–321; 2.2, lines 560–564; 4.4, lines 836–843). None is on main: the first is now an open pull request, the other three are packages on the board; and the Conventions and the *Needs:* of 1.1, 1.5, 3.3, 4.4 and 4.7 rest on the section AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1. Text that would be right: "Roadmaps on main are cited by name. The README also rests on four roadmaps earlier in the merge order that are not on main (AbelianDualityAndLifting, AbelianDualityAndLiftingPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII) and on the section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1; this pull request merges after them. The other roadmaps it names are consumers."

## N01 — Supplier sections on the *Needs:* lines carry no section sign

`AbelianDualityAndLifting 1.1`, `CrystalsAndSyntomicWindows 2.3` and the like would be `AbelianDualityAndLifting §1.1` in the house style. Every id has its roadmap's name directly before it, there is no list after one name, and the section check reports nothing, although this roadmap has sections 1.1 and 2.2 of its own.

## N02 — A citation "for the name only" stands on the *Needs:* line of 2.2

`ReductiveGroupsPartII §RG2.0.3 (the name *congruence subgroup* in (c), for the name only)` is no prerequisite, and a *Needs:* line is read as prerequisites only. The sentence of 2.2(c) that gives the name already carries the citation.

## N03 — AdicSpacesPartIV's Downstream consumers does not name the user of F1.19

Would add one line there saying that CrystalsAndSyntomicWindowsPartIII uses §F1.19 in 1.1(c).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 weak universality | library class; p = 0; rank 0 | `WeakUniversality.universal`: DagFinite p K, U : A.UVE, WTest p R, s ⊢ IsUniversal (WTest p) s; p = 0: every ring a test ring; A = Spec K: only cocycle 0 | matches source; Checks true | none |
| 1.1(a) every probe Taylor-good | probe axioms | smooth composite; zero section lifts gives retraction; P_k connected, smooth, rational point ⇒ B ⊗ k domain | true for every probe | none |
| 1.5 every base | where `hK` enters | `Probe.universal` passes `hK` only to `h1_descend`; `split` takes hR and H1Surj; `split_unique` takes hR only | route claim supported | none |
| 1.5 Checks | 𝔽_p(t); ℤ_p[[t]]; ℚ | f.g. field is finite; 𝔽_p[[t]] uncountable vs countable; p unit in ℤ_p[[t]][1/p]; under ℚ: ⋂pⁿR = R = 0 | true | none |
| 2.2(c) route | general R, a² = 0 | ker q = Ann(a)·ε; at q(ε) = (0, a): k(a) = 0; ker f ∩ ker j = 0 (y ∈ Ann(a) ⇒ q(yε) = (0, ya) = 0) | both clauses follow; no hypothesis on G beyond a scheme | none |
| 2.2(c) examples | 𝔾_m/ℤ/4, a = 2; ℤ/8, a = 2 | tiny₂(0) = 1, tiny₂(1) = 3; equal ⇔ 2v = 2w; (ℤ/8)^× Klein, aR cyclic of order 4 | iff both ways; a² = 0 needed | none |
| 2.2(d)(i) | φ(pa) = 0, a = pb | a² = pab ⇒ φ(a)² = 0; p·tiny(v) = tiny(pv), φ(a)·p·v = 0 | true | none |
| 2.2(e)(iv) | ℤ[y]/(2y), 𝔾_a, d = 2 | 2φ(y) = 0: y, 0 both first-order parts of 0; R/2 = 𝔽₂[y], y ≠ 0 | regularity needed | none |
| 2.2(f) | natural d; 𝔾_m/ℤ[[t]], x = 1 + dt | e_δ(d²) = d² as δ(d) = 0; d/(1+dt) − d = −d²t/(1+dt) | d² divides | none |
| 3.3 | library signatures; Nakayama | `Coord.exists_of_ffree [Nontrivial k] (h : FFree k)`; `exists_of_aBasis (b : A.TanBasis (Fin U.n))`; split kernel N = pN ⇒ 0 | matches | none |
| 3.6 | K = 0; field | K = 0: module 0 = Kⁿ, both sides hold; field: free, rank n by residue field | true | none |
| 4.4(a) normalisation | 𝔾_m/ℤ₃, x = 4, m = 1, 2 | 4⁹ ≡ 28 = 1+9·3 (81) ⇒ v ≡ 3 (9); 4²⁷ ≡ 568 = 1+27·21 (729) ⇒ v ≡ 21 (27); 3-adic log 4 ≡ 3 (9), 21 (27) | agree | none |
| 4.4(a) wrong model 3v | same | 1 + 9·9 = 82 ≡ 1 ≢ 28 (81) | excluded | none |
| 4.4(f) p = 2 | 𝔾_m/ℤ₂, x = 3, −1 | 3^(2,4,8,16) mod 4,16,64,256 = 1, 1, 33, 65 ⇒ v ≡ 4 (16); log 3 = ½ log 9 ≡ 4 (16); (−1)^(2^(m+1)) = 1 ⇒ v = 0 | agree | none |
| 4.4(f) existence | route identity | e·v_i − e(ρw_i − λw_i) = e·p·d·L(u), e regular ⇒ d ∣ ρ(w_i) − v_i given d ∣ λ(w_i) | holds | none |
| 4.4(f) Lean vs library | `exists_log`, `unique`, `add`, `map` | hp.Prime, ArcLiftable, WTest, Faint p x; unique needs WTest; add, map none = Lean's hypotheses | same generality | none |
| 4.4(f) degenerate p | p = 0; p = 1 | p = 0: 0 ∣ v_i ⇒ v = 0; p = 1: test ring is 0 | unique | none |
| 4.4(g)(i) | D = p^(m+1), D² = 0 | tiny_φ(a)(Dφv) = tiny_(Dφ(a))(φv) = tiny_D(φ(a)φv) | true | none |
| 4.4 Comparison | n ≥ 2, odd p | n(m+2) − ord_p n − (2m+2) = (n−2)(m+2) + 2 − ord_p n: 2 at n = 2; ≥ 2n − 2 − ord_p n > 0 | estimate holds; e > e/(p−1) ⇔ p > 2 | none |
| 4.7(i) | p = 3, m = 1 in ℤ; p = 6, m = 4 | 2 ∤ 3; 2, 3, 4 ∣ 1296, 5 unit in the localisation; ord_q(l₁) ≤ log₂(m+1) ≤ m | true | none |
| 4.7(ii) controls | ℤ/4 at 2; ℚ | 1 + 2^(m+1)·2 = 1: v = 0, 2 both; ℚ: only T = 0 | both hypotheses needed | none |
| `IsWeaklyComplete`, `IsTestRing` | p = 0; p = 1; design of the supplier | p = 0: span{0⁰} = A, sum x₀; p = 1: only 0; ≤ n+1 factors, ℤ-combinations = supplier's definition | match | none |
| `IsArcLiftable` | 𝔾_m | ker q ⊆ pT ⊆ Jacobson radical, units lift | satisfiable | none |
| F1.19 route, composite p | p = 6; p = q^k; p = ab | Tau Ceti `faithfullyFlat_piAdicCompletion` needs noetherian `S†`; library proves flatness by a union argument; reductions to primes computed | circular as written | R01 |
| F1.19 Checks | ι a point; p = 0; p = 1 | R′ → R′† bijective; A† = A; all rings 0 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AbelianDualityAndLifting 1.1 | open pull request, §1.1 (a), (g) | yes: groups over a base, (a3) abelian schemes, tangent modules | |
| 1.1 | AbelianDualityAndLiftingPartII 1.1 | design on the board, §1.1(a)(i)–(v) | yes: weak completeness, test, dagger-finite, (iii) | package text not readable here |
| 1.1 | AbelianDualityAndLiftingPartII 1.2 | design, §1.2(b), (c) | yes | |
| 1.1 | CrystalsAndSyntomicWindows 1.2 | design, §1.2(d), (h)(i), (h)(ii), (i) | yes: testers, descent, lifting | |
| 1.1 | SchemeAndStackFoundations §0.8 | main | yes: *rational_point_component* | |
| 1.1 | SchemeAndStackFoundations Layer 4 (Jouanolou, added by CrystalsAndSyntomicWindows) | board's review of that package records the unit | yes, by its record | cited by title |
| 1.1 | AdicSpacesPartIV §F1.19 | added here | yes: (i), (ii), (iii) | R01, C01 |
| 1.1 | AdicSpacesPartIV Layer F1 (section added by AbelianDualityAndLiftingPartII) | design, Addition 5(a) | yes: `W/pⁿW = A/pⁿA`, extension | not on main (C02) |
| 1.5 | AbelianDualityAndLifting 1.1 | open pull request | yes | |
| 1.5 | AbelianDualityAndLiftingPartII 1.1 | design | yes: `K₀†` dagger-finite | |
| 1.5 | AdicSpacesPartIV Layer F1 (same section) | design, 5(a) | yes: unique extension | |
| 1.5 | CrystalsAndSyntomicWindows 1.2 | design | yes: testers | |
| 1.5 | SchemeAndStackFoundations §§0.8 and 0.9 | main | yes: *flat_proper_fibre_loci*, *finite_presentation_limits* | |
| 2.2 | AbelianDualityAndLifting 1.1 | open pull request, (g) | yes | |
| 2.2 | CrystalsAndSyntomicWindows 2.3 | design, (a), (g) | yes | |
| 2.2 | CrystalsAndSyntomicWindowsPartII 1.1 | package on the board, (c)–(e) | yes: `dlog_D = G(edge_D) − G(edge_0)`, any ring | |
| 2.2 | NeronModelsAndSemistableAbelianVarietiesPartII §1.1 | main | yes: finite-pinching square, unique map | |
| 2.2 | ReductiveGroupsPartII §RG2.0.3 | main | the name | N02 |
| 3.3 | AbelianDualityAndLiftingPartII 1.1, 1.2, 3.5 | design, §§1.1(b), (d), 1.2(c), 3.5(e) | yes | |
| 3.3 | AdicSpacesPartIV Layer F1 (same section) | design, 5(b), (c) | yes: p prime in 3.3(c) | |
| 3.3 | CrystalsAndSyntomicWindows 2.3 | design, (a), (e), (f), (g) | yes | |
| 3.6 | CrystalsAndSyntomicWindows 2.3; AbelianDualityAndLiftingPartII 1.2 | design | yes | |
| 4.4 | AbelianDualityAndLifting 1.1; AbelianDualityAndLiftingPartII 1.1 | as above | yes | |
| 4.4 | AdicSpacesPartIV Layer F1 (same section) | design, 5(a) | yes: `1 − pr` unit, p regular on `A†` | |
| 4.4 | CrystalsAndSyntomicWindows 1.2, 1.6, 2.3, 1.1 | design, §§1.2(i), 1.6, 2.3(g), 1.1(e), (f)(i) | yes | 1.1 for a Check |
| 4.4 | CrystalsAndSyntomicWindowsPartII 1.1 | package | yes | |
| 4.4 | HeightsRationalPointsAndObstructions §§1.15b and 1.16 | main | yes: charts on `(𝔪^r)^g`; denominators dividing n; r > e/(p−1) | |
| 4.7 | AbelianDualityAndLiftingPartII 1.1; AdicSpacesPartIV Layer F1 (same section) | design | yes | |
| F1.19 | §F1.5 (*weak-completion*, *weak-completion-presentation*) | main | yes for p prime: (b), (d) | R01 |

Downstream use: 4.4(f) existence (CrystalsAndSyntomicWindowsPartIV 2.2, at its open head), 7 clauses: p prime → Mathlib `Nat.Prime`; commutative group → `GrpObj`, `IsCommMonObj` on `Over (Spec K)`; tangent basis → `TangentBasis` (CrystalsAndSyntomicWindows §2.3(g)); arc-liftable → 4.4(d), `IsArcLiftable`; test ring → `IsTestRing`; trivial mod p → 2.2(c), `IsTrivialMod`; weak logarithm → 4.4(a), `TangentBasis.IsWeakLog`. A probe statement deriving the additivity of the chosen logarithm from `IsWeakLog.mul` and `IsWeakLog.unique` elaborates with no further hypothesis.
Downstream use: 1.1 (CrystalsAndSyntomicWindowsPartIV, FunctionFieldLeadingTermsPartIV), 6 clauses: K dagger-finite, R test ring → AbelianDualityAndLiftingPartII §1.1(a); A → AbelianDualityAndLifting §1.1(a); U, universality for a class → AbelianDualityAndLiftingPartII §§1.2(b), 1.2(c); route → 1.1(a)–(g), AdicSpacesPartIV §F1.19 (R01 for composite p).
Downstream use: 2.2(c), 5 clauses: tangent basis → `TangentBasis`; a² = 0 → hypothesis; trivial mod a → `IsTrivialMod`; tiny → 2.2(b), `TangentBasis.tiny`; gluing → 2.2(a), NeronModelsAndSemistableAbelianVarietiesPartII §1.1.

- Source locators checked against the text: OAI26lib WeakUniversality, WeakUniversalityProof (weakUniversality, gaga), Defs (WC, WTest, DagFinite), Unique (FunctionOn, split_unique, universal), H1Descend (h1_descend), Noetherian (noetherian, daggerRing_of_ft, flat_unit), TinyExact (six declarations), First (First, exists_first, change, unique_mod), HasLog (five), Interpolate (ArcLiftable, interpolate), Arc (Arc, exists_arc), Moment (three), CoordMake, ModelCoord (four), FFree; OAI26TCD Definition 13.10 (printed p. 68); Stacks 01Q3 (5). No locator is flagged unverified; 1.5, 3.6, 4.7 have none.
- Library declarations opened at the pins: the Tau Ceti weak completion (`weakCompletion`, `quotientPowEquiv`, `quotientAlgEquiv`, `algHom_ext`, `isNoetherianRing`, `faithfullyFlat_piAdicCompletion`, `algebraMap_mem_jacobson`), `AdicCompletion.faithfullyFlat_of_le_jacobson`, the four congruence-subgroup declarations, `TauCeti.IsTestRing`, `TauCeti.AlgebraicGeometry.AbelianScheme`, the two Čech declarations, the twisting-sheaf and Laurent Čech declarations. No universal vector extension and no weak completeness of arbitrary rings at the pins.
- Cross-roadmap citations resolved: the rows above.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 156 roadmaps, 1024 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 83e3e2c0d9d9`. `Suggested.lean` elaborates with six `sorry` warnings only; one tactic (`rfl`, `simp`, `trivial`, `infer_instance`, `simp_all`, `aesop`) closes none of the six theorems; the 18 elaborated signatures were compared with the README, binders as stated.
- Earlier review: no finding to repair; the head is unchanged, C01 and C02 above repeat its two small corrections, N01 and N03 its two format notes.
- Filed text: 4 sections compared (§§1–4 of board issue 45403, with its Notation, Owned elsewhere and Why it matters); departures: none. The addition filed at AdicSpacesPartIV §F1.8 is F1.19 at the end of Layer F1; the extension of `d/dX` in 4.4(c) is cited from CrystalsAndSyntomicWindows §1.6, where the filed route argued it through dual numbers, the statement unchanged. Beyond the filed text: 1.5, 3.6, 4.7, the Lean file, further Checks.
- Overlap check: read CrystalsAndSyntomicWindowsPartIV, AbelianDualityOnToriPartII, AbelianDualityAndLifting and NeronModelsAndHeights; nothing shared (CrystalsAndSyntomicWindowsPartIV cites §§1.1, 2.2(b), 2.2(c), 2.2(f), 3.3(c), 4.4 of this roadmap and owns shells and the crystal). The two lists of roadmaps on main are empty; a search of the open heads finds tiny points and the weak logarithm in these two pull requests only.

Source independence: 12 passages compared with 3 sources (OAI26lib docstrings and statements of WeakUniversality, Defs, Noetherian, Unique, TinyExact, First, HasLog, Arc, Interpolate, ModelCoord against the Summary, Conventions, 1.1, 1.5, 2.2(c), 2.2(e), 3.3, 4.4 and the route of F1.19; Stacks 01Q3 (5); OAI26TCD Definition 13.10), none shared beyond a six-word run the statement of 01Q3 (5) forces; largest share OAI26lib, all but two locator groups; contents compared with OAI26lib's folders (WeakCompletion serves Layer 1 and F1.19, CrystallineCohomology is divided over Layers 2–4, the order forced by the *Needs:* of 4.4): independent.

Research link: The layers are steps of the formal proof, in the OpenAI mathematics collection (2026), that the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш; the weak logarithm is compared with the formal logarithm of HeightsRationalPointsAndObstructions §1.16 (Katz; Mattuck). Rests on the README's Summary and OAI26lib as opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (github.com/openai/math, not refereed), where `WeakUniversality`, `exists_log`, `tiny_eq_iff` were opened. Field: arithmetic algebraic geometry. Author CBirkbeck matches no source author. Fit: Mathlib `GrpObj`, `DualNumber`; Tau Ceti weak completions, Čech cohomology, congruence subgroups.

## Not verifiable

- The package READMEs of AbelianDualityAndLiftingPartII and CrystalsAndSyntomicWindows: not readable here; their citations were resolved against the accepted designs on the board and the board's reviews of the packages.
- OAI26lib Assembly/BirchSwinnertonDyer.lean (`WeakUniversality.functionBSD`) and the ChartGAGA, ProjectiveComparison and TwistAcyclic files behind F1.19: not opened; the statuses resting on them were not checked against the files.

## Source issues

- none

## For the human reviewers

- none
