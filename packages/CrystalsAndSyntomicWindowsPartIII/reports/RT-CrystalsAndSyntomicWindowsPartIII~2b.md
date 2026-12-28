<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48284#issuecomment-8146043320 -->
Red team round 2 pass b (claude) of 8d7c958

Verdict: accepted

**Source independence:** 5 passages compared with 3 sources (the Summary and the statement of 1.1 against the module docstring and the class of OAI26lib `WeakCompletion/WeakUniversality.lean`; the References entry and the route of the added unit against Stacks Tag 01Q3 (5); the manuscript contact of 4.4 against OAI26TCD Definition 13.10), none shared beyond formulas and standard names; largest share OAI26lib, all but three of the README's source locator groups; contents compared with OAI26lib's folder layout as the README's Locators and References give it (two folders, each divided over several layers and over other parts of the family): independent. Only one file of OAI26lib was readable in this round; the first round compared eleven docstrings in nine files.

**Research link:** The headline targets are steps of the formal proof, in the OpenAI mathematics collection (2026), that the leading-coefficient formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш; the weak logarithm is compared with the formal-group logarithm of HeightsRationalPointsAndObstructions §1.16 (Katz; Mattuck). Rests on the README's Summary and on OAI26lib as opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics and of personal mathematics are met for OAI26lib (github.com/openai/math, not refereed), where I opened the class `WeakUniversality` this round and `exists_log`, `tiny_eq_iff` in the first. Field: arithmetic geometry, mathematics. Fit: Mathlib `DualNumber`, `GrpObj`; Tau Ceti congruence subgroups and weak completions.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; two small corrections and one format note, none blocking. Every remark of the
first round is repaired at this head, and no repair introduced an error: the generalised 4.7(i), the
new Check of 1.5 at `ℤ_p[[t]]` and the re-pointed citations were each recomputed or opened. The second
full pass (all 1124 lines of the README, the 238 lines of `Suggested.lean`, the unit added to
AdicSpacesPartIV, the filed text) found the stated results true on every instance tried, every
supplier citation resolving to a section that states what is used, and every pinned declaration
present under the name given.

Source independence: 5 passages compared with 3 sources (the Summary and the statement of 1.1 against the module docstring and the class of OAI26lib `WeakCompletion/WeakUniversality.lean`; the References entry and the route of the added unit against Stacks Tag 01Q3 (5); the manuscript contact of 4.4 against OAI26TCD Definition 13.10), none shared beyond formulas and standard names; largest share OAI26lib, all but three of the README's source locator groups; contents compared with OAI26lib's folder layout as the README's Locators and References give it (two folders, each divided over several layers and over other parts of the family): independent. Only one file of OAI26lib was readable in this round; the first round compared eleven docstrings in nine files.

Research link: The headline targets are steps of the formal proof, in the OpenAI mathematics collection (2026), that the leading-coefficient formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш; the weak logarithm is compared with the formal-group logarithm of HeightsRationalPointsAndObstructions §1.16 (Katz; Mattuck). Rests on the README's Summary and on OAI26lib as opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics and of personal mathematics are met for OAI26lib (github.com/openai/math, not refereed), where I opened the class `WeakUniversality` this round and `exists_log`, `tiny_eq_iff` in the first. Field: arithmetic geometry, mathematics. Fit: Mathlib `DualNumber`, `GrpObj`; Tau Ceti congruence subgroups and weak completions.

## The first round's remarks, at this head

| remark | state | witness at this head |
| --- | --- | --- |
| pass b, the finding (four facts on weak completions cited from a section that does not state them) | repaired | Conventions (line 65): "They are clause (a) of the section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1"; the same clause is cited in 1.1(c) (line 245), 1.5 step (3) (line 346), the first Check of 1.5 (line 364), 4.4(b)(i) (line 697), 4.4(c) (lines 713 and 717) and 4.7 (line 851); the *Needs:* lines of 1.1, 1.5, 4.4 and 4.7 and the Dependencies of Layers 1 and 4 name the section. I opened that unit at the head of the AbelianDualityAndLiftingPartII package: its clause (a) states `W/pⁿW ≅ A/pⁿA`, weak completeness of `W`, the unique extension, regularity of `p` on `W`, and `1 − pa` a unit with `p` in the Jacobson radical, for every `p ∈ ℕ`. |
| pass a, the scope bullet on good test rings | repaired | line 949: "the crystal of a universal vector extension, its data and its laws: CrystalsAndSyntomicWindowsPartIV, stated over the good test rings of the Conventions above". |
| pass b, the Check of 1.5 over `𝔽_p(t)` | repaired | lines 366–375: the Check now says 1.5 is the definition there, and adds `K = R = ℤ_p[[t]]`; recomputed below. |
| pass b, two packages taking the id F1.19 | repaired as far as this package can | no citation of this README reaches the other unit through an id; it is cited by its title throughout. The collision itself stands (N01). |
| pass b, 4.7(i) kept the prime | repaired | line 847: "if the natural number `p` lies in the Jacobson radical of `R`"; route and composite Check recomputed below. The repair's refusal to extend 4.4(b)(ii), 4.4(c) and existence in 4.4(f) to every `p` is sound: those routes rest on outlined steps the library has for primes. |
| pass a, `Hom.commGroup` without its namespace | repaired | docstring of `Points`: "Mathlib's `CategoryTheory.Hom.commGroup`"; the declaration is in `Mathlib/CategoryTheory/Monoidal/Cartesian/Grp.lean`. |
| pass b, ReductiveGroupsPartII §RG2.0.3 missing from the *Needs:* of 2.2 | repaired | line 564 and the Layer 2 Dependencies (line 577). |

## C01 — The contract for AdicSpacesPartIV says "for every `p`" of a list that ends with a clause stated for primes only

In the paragraph after the three clauses of §F1.19 (line 1097) the facts on dagger rings that the
unit's route argues "are, for every `p`, AbelianDualityAndLiftingPartII §1.1(a)(ii), (iii) and (v), and
the clauses (a) and (b) of the section on weak completeness relative to a subring above". Twenty lines
earlier the same contract says, correctly, that clause (b) of that section is "for `p` prime", and the
unit as written at the head of the AbelianDualityAndLiftingPartII package opens clause (b) with "For
`p` prime". A reader looking for Noetherianity of `B†` at a composite `p` is sent to a clause that does
not give it; what gives it for every `p` is §1.1(a)(iii) there, which the sentence also names.

The smallest change: "…are, for every `p`, AbelianDualityAndLiftingPartII §1.1(a)(iii) and (v) and
clause (a) of the section on weak completeness relative to a subring above, and for `p` prime its
clause (b)".

## C02 — The Check of 4.7 that separation is needed is written for every `p` but holds for `p ≥ 1`

4.7(ii) is stated for every natural number `p`, and its third Check (line 869) begins "in `ℚ`, `p` is a
unit". For `p = 0` that is not so: `0 = 0` in `ℚ`, the first alternative of (ii) holds, and the weak
logarithm over `ℚ` is unique (`0` divides `v` only for `v = 0`). The Check is right for `p ≥ 1`, where
`p` is regular in `ℚ`, `⋂ pⁿℚ = ℚ` and every family is a weak logarithm of every point. Write "in `ℚ`,
for `p ≥ 1`, `p` is a unit".

## N01 — Two packages add a section under the id F1.19 to AdicSpacesPartIV Layer F1

This package's Čech comparison and the unit *weak completeness relative to a subring* of the
AbelianDualityAndLiftingPartII package both carry F1.19 (main ends the layer at F1.18). The second to
merge renumbers its addition and its citations.

## Verified sound

Counts: 18 Lean declarations read and compared with their elaborated types (6 theorems, 12
definitions); 7 README sections (1.1, 1.5, 2.2, 3.3, 3.6, 4.4, 4.7) and the added unit read whole; 3
source locators opened (OAI26lib `WeakUniversality.lean`: the class has the one field with `DagFinite p
K`, `A : AGp (Sp K)`, `WTest p R`, rings in `Type`, as 1.1 says; Stacks Tag 01Q3, condition (5);
OAI26TCD §13.3.1, Definition 13.10, printed p. 68); 28 Checks recomputed (24 of the README, 4 of the
unit); 36 supplier citations resolved (table below); 24 pinned declarations found at the pins under the
names given.

Dependency check: `depcheck: 161 roadmaps, 1041 edges, 0 problem(s)`; no UPWARD or CYCLE line.
Section check: `sections: 0 finding(s) against 703fe0c9c547 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and
UNSECTIONED (a roadmap new to main) block)`.

Policy: the pull request changes only `packages/CrystalsAndSyntomicWindowsPartIII/` (README,
Suggested.lean, additions, metadata, reports, sources). No `set_option`, `lemma`, `gap:` token, "must
provide" line, pull-request number, process narrative or machine path in the README, the unit or the
Lean file. The unit takes the next free id of Layer F1 on main (the layer ends at F1.18, followed by
its Examples), has the form of F1.18 (heading, bold title with a slug, *Needs:*, Checks), carries no
record line, and cites Stacks with the locator this README gives; the slugs it cites (*weak-completion*,
*weak-completion-presentation*, *dagger-analytification*, *weak-formal-scheme*, *dagger-algebra*) exist
in AdicSpacesPartIV on main. Jouanolou's device is cited by its title and layer, so the ids main has
taken in SchemeAndStackFoundations Layer 4 since (it now ends at 4.26) do not touch this README.
Ownership against the open roadmap pull requests: the overlap lists name no second owner and no pull
request that changes or drops a cited id; the four family suppliers are board packages, read at their
heads.

Headline theorems: weak universality (1.1, 1.5), named in the module docstring as not statable with
the carrier it lacks; points near zero (2.2(c)), stated; the weak logarithm (4.4(f)), stated in four
clauses. Padding probe: none of the six theorems follows in one tactic or one library lemma.

Filed text: 6 sections compared (Scope with Owned elsewhere and Notation; §1 with the addition; §2; §3; §4; Why it matters and Known sources); departures: none. The rows `moved` of the earlier reports (the addition's place at the end of Layer F1, Jouanolou's device, the facts on dagger rings following their text to clause (a) of the supplier's added section, the extension of derivations cited to CrystalsAndSyntomicWindows §1.6) carry filed statements as citations of their owners; 4.7(i) for every `p` is an added target beside the filed §4(b)(i), which stays as 4.4(b)(i).

### Lean declarations

| declaration | context (every binder explicit; no `variable`) | README | values and result |
| --- | --- | --- | --- |
| `Points`, `Points.map` | `K`, `G : Over (Spec K)`, `R`, `T` `K`-algebras in `Type u` | Conventions | `map` is precomposition with `Spec φ`; over `R = 0` the set of points is a singleton |
| `dualMap`, `scaleEps`, `evalEps` | `DualNumber.lift` | 2.2(b) | `x + yε ↦ φx + φy·ε`; `x + ryε`; `x + ya`, needs `a * a = 0` |
| `TangentBasis` | `[GrpObj G]`, `I : Type u`, 7 fields | 2.2(b) | additive, injective, onto the kernel of `fstHom`, natural, linear; the zero map fails `jet_injective` for `R ≠ 0`, `I ≠ ∅`; a rescaling by a non-unit fails `exists_jet` |
| `TangentBasis.tiny`, `IsTrivialMod` | as above | 2.2(b), (c) | `a = 0`: `evalEps 0 = fstHom`, so `tiny_0 = 1`; `IsTrivialMod x 0 ↔ x = 1` (take `φ = id`) |
| `isTrivialMod_iff_exists_tiny`, `tiny_eq_tiny_iff` | `[IsCommMonObj G]`, `a * a = 0` | 2.2(c) | route recomputed (`ker q = Ann(a)ε`, `q(ε) = (0, a)`, `ker f ∩ ker j = 0`); `𝔾_m`, `ℤ/4`, `a = 2`: `1 + 2v = 1 + 2w ⇔ 2v = 2w` |
| `IsWeaklyComplete`, `IsTestRing` | `p : ℕ` | Conventions | `p = 0`: every ring (`n = 1` forces `a = 0`; `x 0` is a sum); `p = 1`: only `0`; agrees with the definition in AbelianDualityAndLiftingPartII §1.1(a) for `C` the image of `ℤ` |
| `IsArcLiftable` | `T`, `P` `K`-algebras, `T` weakly complete, kernel in `span {p}` | 4.4(d) | `𝔾_m`: a unit `u` of `P` lifts to `t` with `t·t′ = 1 + pk`, a unit |
| `TangentBasis.IsWeakLog` | `x ^ p ^ (m + 1)`, `(p : T) ^ (2 * m + 2) = 0` | 4.4(a) | `𝔾_m`, `ℤ_3`, `x = 4`: `m = 1` forces `v ≡ 3` mod 9 |
| `exists_isWeakLog` | `p.Prime`, `IsArcLiftable G p`, `IsTestRing p R`, `IsTrivialMod x p` | 4.4(f) | `𝔾_m`, `ℤ₂`, `x = 3`: `9 ≡ 1` mod 4, `81 ≡ 1` mod 16, `6561 ≡ 33 = 1 + 8·4` mod 64, so `v ≡ 4` mod 8, and `log 3 = log(−3) ≡ −4 − 8 ≡ 4` mod 8 |
| `IsWeakLog.unique` | `IsTestRing p R` | 4.4(f) | `p = 0`: `0 ∣ v` gives `v = 0`; `ℤ/4` at `2`: `v = 0` and `v = 2` both weak logarithms of `1`, so the hypothesis is needed |
| `IsWeakLog.mul`, `IsWeakLog.map` | no hypothesis on `R` | 4.4(f) | `(xy)^n = x^n y^n` by commutativity, `tiny` additive; `(x.map φ)^n.map ψ = (x^n).map (ψ∘φ)` |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | AbelianDualityAndLifting 1.1 | yes (package head) | yes: (a) groups over a base, (a3) abelian schemes | |
| 1.1 | AbelianDualityAndLiftingPartII 1.1 | yes (package head) | yes: (a) definitions; (iii) dagger-finite rings Noetherian and weakly complete, `R′†` dagger-finite, for every `p` | |
| 1.1 | AbelianDualityAndLiftingPartII 1.2 | yes | yes: (b), (c) cocycles, splittings, universality for a class, universal vector extensions | |
| 1.1 | CrystalsAndSyntomicWindows 1.2 | yes (package head) | yes: (d) testers and test rings for flat base maps; (h)(i), (ii); (i) | |
| 1.1 | SchemeAndStackFoundations §0.8 | yes (main) | yes: `rational_point_component` | |
| 1.1 | SchemeAndStackFoundations Layer 4 (Jouanolou's device) | as the unit the CrystalsAndSyntomicWindows package adds | yes | not on main yet |
| 1.1 | AdicSpacesPartIV Layer F1 (Čech cochains) | this package's unit | yes: (i), (ii) | |
| 1.1 | AdicSpacesPartIV Layer F1 (weak completeness relative to a subring) | as the unit AbelianDualityAndLiftingPartII adds | yes: clause (a), `W/pⁿW ≅ A/pⁿA` | |
| 1.5 | AbelianDualityAndLifting 1.1 | yes | yes | |
| 1.5 | AbelianDualityAndLiftingPartII 1.1 | yes | yes: (i) rings with `p = 0` and `p`-adically complete separated rings | Checks |
| 1.5 | AdicSpacesPartIV Layer F1 (weak completeness relative to a subring) | as above | yes: clause (a), unique extension; `B†/pB† = B/pB` | |
| 1.5 | CrystalsAndSyntomicWindows 1.2 | yes | yes: (d), stated for every `K` | |
| 1.5 | SchemeAndStackFoundations §§0.8 and 0.9 | yes (main) | yes: `flat_proper_fibre_loci`, `finite_presentation_limits` | |
| 2.2 | AbelianDualityAndLifting 1.1 | yes | yes: (g) tangent modules | |
| 2.2 | CrystalsAndSyntomicWindows 2.3 | yes | yes: (a), (g) tangent bases | |
| 2.2 | CrystalsAndSyntomicWindowsPartII 1.1 | yes (package head) | yes: (c) edges, (d) fixed points, (e) `dlog_D(x) = G(edge_D)(x) − G(edge_0)(x)` | for (f) |
| 2.2 | NeronModelsAndSemistableAbelianVarietiesPartII §1.1 | yes (main) | yes: `Spec(B×_C A′)` for `B → C` surjective, `A′ → C` finite; unique map from a Ferrand square | |
| 2.2 | ReductiveGroupsPartII §RG2.0.3 | yes (main) | yes: the name | name only |
| 3.3 | AbelianDualityAndLiftingPartII 1.1 | yes | yes: (b) reductions, (d) free flat modules, principal ideal domains | |
| 3.3 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | |
| 3.3 | AbelianDualityAndLiftingPartII 3.5 | yes | yes: (e), the fields listed (`p` prime, `R` weakly complete and dagger-finite, `p` regular, `π` a reduction, `k` a principal ideal domain, `B` with a universal vector extension) | |
| 3.3 | AdicSpacesPartIV Layer F1 (weak completeness relative to a subring) | as above | yes: clauses (b), (c) | `p` prime in 3.3(c) |
| 3.3 | CrystalsAndSyntomicWindows 2.3 | yes | yes: (a), (e), (f), (g) | |
| 3.6 | CrystalsAndSyntomicWindows 2.3 | yes | yes: (f) dimension `n` over a field; (g) a finite basis at the identity extends, `G` smooth | |
| 3.6 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | |
| 4.4 | AbelianDualityAndLifting 1.1 | yes | yes | |
| 4.4 | AbelianDualityAndLiftingPartII 1.1 | yes | yes: (i) for the Comparison | |
| 4.4 | AdicSpacesPartIV Layer F1 (weak completeness relative to a subring) | as above | yes: clause (a), `1 − pa` a unit; `p` regular on `W`; `W/pⁿW ≅ A/pⁿA` | |
| 4.4 | CrystalsAndSyntomicWindows 1.2 | yes | yes: (i), kernel in the radical of `pR`, total spaces of universal vector extensions included | |
| 4.4 | CrystalsAndSyntomicWindows 1.6 | yes | yes: derivations with `d(C) ⊂ C` extend uniquely, every `p` | |
| 4.4 | CrystalsAndSyntomicWindows 2.3 | yes | yes: (g), coordinates of `i(εv)` are `(0, v)` | |
| 4.4 | CrystalsAndSyntomicWindows 1.1 | yes | yes: (e) `W(R)` weakly complete, (f)(i) `p` regular | Check only |
| 4.4 | CrystalsAndSyntomicWindowsPartII 1.1 | yes | yes | through 2.2(f) |
| 4.4 | HeightsRationalPointsAndObstructions §§1.15b and 1.16 | yes (main) | yes: identity charts on `(𝔪^r)^g`; `r > e/(p − 1)`; denominators dividing `n`; the torsion Check at `p = 2` | Comparison only |
| 4.7 | AbelianDualityAndLiftingPartII 1.1 | yes | yes: separatedness, in the definition | |
| 4.7 | AdicSpacesPartIV Layer F1 (weak completeness relative to a subring) | as above | yes: clause (a), `p` in the Jacobson radical | |

### Adversarial pass

| statement | instances | values | result | change |
| --- | --- | --- | --- | --- |
| 4.7(i), every `p` in the Jacobson radical | `p = 0`, `m = 0, 1`; `p = 1`; `p = 6`, `m = 4`, `l ≤ 5`, `R = ℤ` localised away from 2 and 3; `R = ℤ` | `1 ∣ 1`, `l ∣ 0`; `1 ∈ J(R)` forces `R = 0`; `1296 = 4·324 = 3·432`, `5` a unit; in `ℤ`, `1296 = 5·259 + 1`; `ord_q(l₁) ≤ log₂(m + 1) ≤ m` since `2^m ≥ m + 1` | holds; hypothesis needed | none |
| 4.7(ii) and its Checks | `ℚ`, `p ≥ 1`; `ℚ`, `p = 0`; `ℤ/4` at 2 | every `v` a weak logarithm; unique (`v = 0`); `1 + 2^(m+1)·2 = 1` | holds | C02 |
| 1.5 Checks | `𝔽_p(t)`; `ℤ_p[[t]]`; `ℚ` | `p = 0` in every ring under `K`; complete, `p` regular, `𝔽_p[[t]]` uncountable, `p` a unit of `ℤ_p[[t]][1/p]`; `R = 0` | hold | none |
| 1.5 route | steps (2), (4), (5) | `J·K = K` gives `1 = Σ a_j f_j` and `K₀ = K_λ[a_j]`; base changes of a probe are probes and their base maps stay Taylor-good (fields over `K₁` are fields over `K₀`); maps from `B`, `B₀`, `B₁` to `T` correspond | holds | none |
| 1.1(a) | every probe | `P_k → A_k` open and onto with connected fibres, `A_k` connected, a rational point from the zero section: geometrically integral; `P ×_A Q` closed in `P ×_K Q` | holds | none |
| 1.1 Checks | `p = 0`; `A = Spec K` | every ring a test ring, dagger-finite = finite type over `ℤ`; cocycle, splitting and `g` all `0` | hold | none |
| 2.2(c) | route; `a = 0`; `ℤ/8`, `a = 2` | as in the Lean table; `(ℤ/8)^×` of type `ℤ/2 × ℤ/2`, `2ℤ/8` cyclic of order 4 | holds; `a² = 0` needed | none |
| 2.2(d) | `a = p·b`; induction | `a² = (pa)·b`; `φ(a)·p·v = φ(pa)·v = 0`; step `m → m + 1` uses `p ∣ p^(m+1)` | holds | none |
| 2.2(e)(iv) | `ℤ[y]/(2y)`, `𝔾_a`, `d = 2` | `2φ(y) = 0`, `y ≠ 0` in `𝔽₂[y]` | regularity needed | none |
| 2.2(f) | `𝔾_m`, `ℤ[[t]]`, `x = 1 + dt` | `d/(1 + dt) − d = −d²t/(1 + dt)` | holds | none |
| 3.6 | `K = 0`; a field; an infinite basis | both sides hold; free; base change to a residue field forces `n` elements | holds | none |
| 4.4(b)(ii) | `ℤ_p`, `z = X²` | `L(2X) = 2·p/2 = p`, `p·p = p² − 0` | holds | none |
| 4.4(c) | uniqueness of `L` on `S` | a difference `D` has `D(S) = D(pⁿS) ⊂ pⁿR` for every `n` | holds | none |
| 4.4(e) | route | `q(d) = (0, p²)`; `ker q = dS ∩ ker ρ ⊂ pS`; `λ(d) = 0` | holds | none |
| 4.4(f) existence | route; `p = 0` in `R` | `e·v_i − e(ρw_i − λw_i) = e·p·d·L(u)`, `e` regular, `d ∣ λ(w_i)`; `x = 0`, `v = 0` | holds | none |
| normalisation | `𝔾_m`, `ℤ_3`, `x = 4` | `4⁹ = 3236·81 + 28`; `4²⁷ ≡ 433³ ≡ 568 = 1 + 27·21` mod 729; `log 4 ≡ 12 − 9/2 ≡ 12 − 18 ≡ 21` mod 27; `3v` gives `1`, not `28` | holds | none |
| Comparison | `n = 2`; `n ≥ 3`; `p` odd | `(n − 2)(m + 2) + 2 − ord_p(n)`: `2`; `≥ 2n − 2 − ord_p(n) > 0`; `e > e/(p − 1)` | holds | none |
| the unit's Checks | `ι` a point; `ℙ¹_R`; `p = 0`; `p = 1` | `R′ = R′†`; kernel `R`, onto; `A† = A`; `A† = 0` | hold | none |
| library comparisons | `congruenceQuotientEquiv` at `aR ⊇ 0`; `congruenceCotangentHom` at `dR ⊇ d²R`; `pow_pow_mem_congruenceSubgroup_pow_succ` at `I = pR` | `I·I ≤ J` reads `a² = 0`; `d²R ≤ d²R`; `x^(p^n)` in level `p^(n+1)R` | as the README says | none |

## Not verifiable

- The outlined (T2) routes of 1.1(c), 1.1(d), 2.2(a), 3.3(a)–(c), 4.4(b)(ii) and of the added unit
  beyond their consistency with the cited sections: of OAI26lib only `WeakCompletion/WeakUniversality.lean`
  was readable in this round, so the declaration names of the other locators were not re-read (the first
  round found 92 of them in 21 files).
- In the added unit's route, Noetherianity of `B†` at a composite `p` is taken from the library's route
  (faithful flatness of the `p`-adic completion over `B†`); AbelianDualityAndLiftingPartII §1.1(a)(iii)
  states the fact for every `p` with the same account of its route. I could not read the library file
  that carries it. For `p` prime the route is complete.
- The Downstream consumers lines for CrystalsAndSyntomicWindowsPartV and FunctionFieldLeadingTermsPartIV,
  and what DivisorClassesOnSurfacesOverFiniteFields states: not read. The lines for
  CrystalsAndSyntomicWindowsPartIV and CrystalsAndSyntomicWindowsPartVI agree with those packages at
  their heads.
- No Lean was elaborated in this pass; the elaborated types of the 18 declarations were read.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` shares shape and binder names with OAI26lib (Apache-2.0): `TangentBasis.tiny_eq_tiny_iff` with `tiny_eq_iff` (`CrystallineCohomology/TinyExact.lean`), `IsArcLiftable` with `ArcLiftable`, `IsWeakLog` with `HasLog`.
- 1.5, 3.6, 4.7 and the Comparison of 4.4 are not in the collection; their only source is the route written in the README. I recomputed each.
- The merge order lists CrystalsAndSyntomicWindowsPartVI directly above this roadmap, and that package cites this roadmap's Conventions (good test rings) as a supplier.
- Not tested: of OAI26lib, the source with the largest share of the locators, one file was readable this round; wording and arrangement were compared against it in full only in the first round.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8d7c95870ccc1021926ba5fdc6ce0ae76ddea483", "job": "RT-CrystalsAndSyntomicWindowsPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
