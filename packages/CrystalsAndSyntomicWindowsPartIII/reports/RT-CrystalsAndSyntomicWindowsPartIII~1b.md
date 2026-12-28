<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48284#issuecomment-8143330835 -->
Red team round 1 pass b (claude) of ec12e3d

Verdict: needs_changes

**Source independence:** 14 passages compared with 3 sources (OAI26lib: eleven module and declaration docstrings in nine files; Stacks, Tag 01Q3; OAI26TCD §13.3.1), none shared beyond formulas and three-word phrases; largest share OAI26lib, all but two of the README's source locators; contents compared with OAI26lib (a Lean library, whose folders `WeakCompletion` and `CrystallineCohomology` also hold the material of the other parts of the family, so no layer maps onto a folder): independent.

**Research link:** The headline targets are steps of the formal proof, in the OpenAI mathematics collection (2026), that the leading-coefficient formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш; the weak logarithm is compared with the formal-group logarithm of HeightsRationalPointsAndObstructions §1.16 (Katz; Mattuck). Rests on the README's Summary and on OAI26lib as opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics and of personal mathematics are met for OAI26lib (github.com/openai/math, not refereed), where I opened the declarations `WeakUniversality`, `exists_log`, `tiny_eq_iff`. Field: arithmetic geometry, mathematics. Fit: Mathlib `DualNumber`, `GrpObj`; Tau Ceti congruence subgroups and weak completions.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Four facts on weak completions are cited from AbelianDualityAndLiftingPartII §1.1(a), which does not state them

   An implementer who opens the cited section to find that `1 − pr` is a unit of a weakly complete ring
   will not find it, and the *Needs:* lines of 1.5, 4.4 and 4.7 name no section that has it. The four
   facts are: the extension property of `A†` together with its weak completeness (Conventions, line 65;
   1.5 step (3), line 339); `A†/pⁿA† = A/pⁿA` (the first Check of 1.5, line 356); `1 − pr` a unit of a ring
   weakly complete at `p`, hence `p` in its Jacobson radical (4.4(b)(i), line 673; 4.7, line 824); and `p`
   a nonzerodivisor of `A†` when it is one of `A` (4.4(c), line 689). I read AbelianDualityAndLiftingPartII
   §1.1(a) at the head of its package: its clauses (i)–(v) state stability and examples of weak
   completeness, functoriality and `A → W` bijective for weakly complete `A`, Noetherianity and weak
   completeness of dagger-finite rings, dagger-finiteness of `R′†`, two further cases, and flatness of
   `R′ → R′†`. The words "extends", "unit" (outside a Check that uses it negatively) and "nonzerodivisor of
   `A†`" do not occur in its statements; it refers the notions to the section on weak completeness
   relative to a subring that it adds to AdicSpacesPartIV Layer F1, and all four facts are clause (a) of
   that section, which I read as written ("`W/pⁿW ≅ A/pⁿA`", "extends to exactly one ring homomorphism from
   `W`", "`p` is a nonzerodivisor of `W` if it is one of `A`", "`1 − pa` is a unit for every `a ∈ A`, so `p`
   lies in the Jacobson radical"). This README already knows the section: 3.3(c) cites its clauses (b) and
   (c), and the contract "From TauCetiRoadmap.AdicSpacesPartIV" summarises its clause (a). The filed text
   (board issue 45403, Notation and §4(b)) placed these facts in "AbelianDualityAndLiftingPartII §1(a)";
   that text now stands in the supplier's added section, so following it there is no departure.

   The smallest repair: at the five places above write "clause (a) of the section on weak completeness
   relative to a subring that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1" (beside
   or in place of "AbelianDualityAndLiftingPartII §1.1(a)"); add "AdicSpacesPartIV Layer F1 (its section
   on weak completeness relative to a subring, which AbelianDualityAndLiftingPartII adds)" to the *Needs:*
   lines of 1.5, 4.4 and 4.7 and to the Dependencies paragraphs of Layers 1 and 4, as 3.3 already has it;
   and in the contract "From TauCetiRoadmap.AbelianDualityAndLiftingPartII", first bullet, move "its
   extension property and `A†/pⁿA† = A/pⁿA`", "`1 − pr` a unit in a weakly complete ring" and "`p` a
   nonzerodivisor of `A†` when it is one of `A`" to the AdicSpacesPartIV contract, whose first paragraph
   then says "used in 1.5, 3.3(c), 4.4 and 4.7". The other uses of §1.1(a) hold as cited: test rings and
   dagger-finite rings (definitions), Noetherian and weakly complete dagger-finite rings and
   dagger-finiteness of `C†` (iii), `p`-adically complete rings as test rings (i).

**Summary.** One finding (P2), three small corrections and one format note. The mathematics I could
compute holds: every route marked T1 or "written here" (2.2(c)–(f), 4.4(b)(i), 4.4(e)–(g), 4.7, 1.5, 3.6
and the Comparison of 4.4) was recomputed step by step, and every numerical Check was recomputed. The
six theorems of `Suggested.lean` are true as typed by the README's own routes, and none is padding.
The finding is a supplier citation: four facts on weak completions are cited from a section that does
not state them.

Source independence: 14 passages compared with 3 sources (OAI26lib: eleven module and declaration
docstrings in nine files; Stacks, Tag 01Q3; OAI26TCD §13.3.1), none shared beyond formulas and three-word
phrases; largest share OAI26lib, all but two of the README's source locators; contents compared with
OAI26lib (a Lean library, whose folders `WeakCompletion` and `CrystallineCohomology` also hold the
material of the other parts of the family, so no layer maps onto a folder): independent.

Research link: The headline targets are steps of the formal proof, in the OpenAI mathematics collection
(2026), that the leading-coefficient formula for abelian varieties over global function fields follows
from finiteness of one primary part of Ш; the weak logarithm is compared with the formal-group
logarithm of HeightsRationalPointsAndObstructions §1.16 (Katz; Mattuck). Rests on the README's Summary
and on OAI26lib as opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central
notions are carried by one of two formal Lean developments"): the tests of published mathematics and of
personal mathematics are met for OAI26lib (github.com/openai/math, not refereed), where I opened the
declarations `WeakUniversality`, `exists_log`, `tiny_eq_iff`. Field: arithmetic geometry, mathematics.
Fit: Mathlib `DualNumber`, `GrpObj`; Tau Ceti congruence subgroups and weak completions.

## C01 — The Check and the Example of 1.5 over `𝔽_p(t)` do not exercise 1.5

The first Check of 1.5 (line 355) and the second Example of Layer 1 (line 368) offer an abelian variety
over `K = 𝔽_p(t)` as the case where "1.1 does not apply, and 1.5 does". Both sentences are true, but
over a base in which `p = 0` every ring under `K` has `p = 0`, hence is a test ring at `p`
(AbelianDualityAndLiftingPartII §1.1(a)(i)); the class of test rings under `R` is then the class of all
rings under `R`, and 1.5 is word for word the definition of a universal vector extension. A reader
takes away that 1.5 has content in equal characteristic, where it has none.

An instance where 1.5 says something and 1.1 does not apply: `K = R = ℤ_p[[t]]`, `s = id`. It is
`p`-adically complete with `p` a nonzerodivisor, so a test ring at `p`; it is not dagger-finite at `p`,
because `K/pK = 𝔽_p[[t]]` is uncountable and a ring dagger-finite at `p` modulo `p` is a quotient of a
finitely generated `𝔽_p`-algebra (the argument the Check already gives). Adding it, and saying of
`𝔽_p(t)` that there the statement is the definition, would make the Check a test.

## C02 — Two packages give the id F1.19 to different sections of AdicSpacesPartIV Layer F1

The package of AbelianDualityAndLiftingPartII adds *weak completeness relative to a subring* to
AdicSpacesPartIV Layer F1 under the id F1.19 (its `additions.json` at its head, and "AdicSpacesPartIV
§F1.19" throughout its README), and this package adds the Čech comparison under the same id. The second
to merge renumbers its addition and its citations. Until then a reader who follows this README's
citation of AbelianDualityAndLiftingPartII §1.1(a) meets "those of AdicSpacesPartIV §F1.19" there,
meaning the other section.

## C03 — 4.7(i) is announced as the statement under weaker hypotheses but keeps a hypothesis it does not need

4.7(i) (line 819) asks that `p` be prime. The divisibility holds for every natural number `p` in the
Jacobson radical of `R`: write `l = l₁·l₂` with every prime factor of `l₁` dividing `p` and `l₂` prime
to `p`. Then `a·p + b·l₂ = 1` makes `l₂` a unit of `R`, and `l₁` divides `pᵐ` already in `ℤ`, since for a
prime `q` dividing `l₁` one has `ord_q(l₁) ≤ log₂(m + 1) ≤ m ≤ m·ord_q(p)`. Instances: `p = 6`, `m = 3`,
`l = 4`: `4 | 216`; `p = 4`, `m = 2`, `l = 3`: a unit; `p = 0`: `l | 0`; `p = 1`: `R = 0`. With it 4.4(b)(ii),
4.4(c) and the existence clause of 4.4(f) go through for every `p`, their routes using the prime nowhere
else. The statements as written are true and are the formal library's; if 4.7 is meant as the general
form, it would state (i) for every natural number `p`, and say that 4.4(b), 4.4(c) and existence in
4.4(f) follow for every `p`.

## N01 — The *Needs:* line of 2.2 omits ReductiveGroupsPartII §RG2.0.3

2.2(c) (line 444) and the supplier contracts cite ReductiveGroupsPartII §RG2.0.3 for the name
*congruence subgroup*, and the filed text (board issue 45403, §2, Needs) lists it; the *Needs:* line of
2.2 (line 538) and the Dependencies of Layer 2 do not. Add it, marked as used for the name only.

## Questions for the author

- The module docstring of `Suggested.lean` says weak universality (1.1, 1.5) is not statable because
  universal vector extensions in cocycle form and the projective abelian schemes are absent at the
  pins. The pinned Tau Ceti has `TauCeti.AlgebraicGeometry.AbelianScheme`
  (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`), and the file already encodes tangent bases by
  a structure on `Points`. Would vector extensions, normalised cocycles and splittings over a class of
  rings be a few definitions of the same kind, or a long encoding? I did not write the encoding, so I
  cannot say which; the docstring's reason would be firmer if it said why the first is not the case.
- In the route of AdicSpacesPartIV §F1.19, for `p` not prime, Noetherianity of `B†` is derived from the
  faithful flatness of the `p`-adic completion of `B` over `B†`, which is usually proved from
  Noetherianity. The files of OAI26lib that carry this step (`WeakCompletion/Noetherian.lean`) were not
  among those I opened. For `p` a prime power the weak completions at `p` and at its prime agree
  (regroup `Σ q^n x_n` in blocks of `k` terms), so only `p` with two prime factors is in question.

## Verified sound

Counts: 18 Lean declarations read and compared with their elaborated types; 7 README sections (1.1,
1.5, 2.2, 3.3, 3.6, 4.4, 4.7) and the added unit read whole; 21 files of OAI26lib opened and 92
declaration names of the README's locators found in them, with `WeakUniversality` (the class, one
field), `weakUniversality` (an instance with no class argument), `exists_log`, `unique`, `add`, `map`,
`interpolate`, `ArcLiftable`, `exists_arc`, `tiny_eq_iff`, `exists_tiny` read as statements; Stacks Tag
01Q3 condition (5) and OAI26TCD §13.3.1, Definition 13.10, printed p. 68, read; 26 Checks recomputed;
31 supplier citations checked (table below); 22 pinned declarations grepped at the pins, all present
under the namespaces the README gives.

Dependency check: `depcheck: 178 roadmaps, 1062 edges, 0 problem(s)`; no UPWARD or CYCLE line.
Section check: `sections: 0 finding(s) against c59372da15fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and
UNSECTIONED (a roadmap new to main) block)`.

The pull request changes only `packages/CrystalsAndSyntomicWindowsPartIII/` (README, Suggested.lean,
additions, metadata, reports, sources). No `set_option`, `lemma`, pull-request number, process
narrative or machine path in the README, the unit or the Lean file. The unit F1.19 takes the next free
id of Layer F1 on main (the layer ends at F1.18; main mentions no F1.19), has the form of F1.18 (heading,
bold title with a slug, *Needs:*, Checks), no record line, and cites Stacks with the locator this
README gives. Ownership against the open roadmap pull requests was searched by object (weak logarithm,
tiny point, weakly complete): no second owner.

Headline theorems: weak universality (1.1, 1.5), named in the module docstring as not statable; points
near zero (2.2(c)), stated; the weak logarithm (4.4(f)), stated. Padding probe: none of the six
theorems follows in one tactic (`IsWeakLog.mul` needs commutativity, the homomorphism property of
`Points.map` and additivity of `tiny`; `IsWeakLog.map` needs functoriality and naturality of `tiny`;
both are clauses of the filed headline).

### Lean declarations

| declaration | context (all binders explicit; no `variable`) | README | result |
| --- | --- | --- | --- |
| `Points`, `Points.map` | `K`, `G : Over (Spec K)`, `R`, `T` `K`-algebras in `Type u` | Conventions | agree; `map` is precomposition with `Spec φ` |
| `dualMap`, `scaleEps`, `evalEps` | `K`-algebra maps by `DualNumber.lift` | 2.2(b) | `x + yε ↦ φx + φy·ε`; `x + ryε`; `x + ya` with `a·a = 0` |
| `TangentBasis` | `[GrpObj G]`, `I : Type u`; 7 fields | 2.2(b) | fields = additive, injective, onto kernel of `fstHom`, natural, linear; zero map excluded by `jet_injective` with `exists_jet`, rescaling by a non-unit by `exists_jet` |
| `TangentBasis.tiny`, `IsTrivialMod` | as above | 2.2(b), (c) | agree; `T` ranges over `Type u`, which holds `R/aR` |
| `isTrivialMod_iff_exists_tiny`, `tiny_eq_tiny_iff` | `[IsCommMonObj G]`, `a * a = 0` | 2.2(c) | true by the route (recomputed below) |
| `IsWeaklyComplete`, `IsTestRing` | `p : ℕ` | Conventions | at `p = 0`: every ring (`n = 1` gives `a = 0`; `a = x 0` is a sum); at `p = 1`: only `0`; empty product allowed, same class as adjoining `1` to `s` |
| `IsArcLiftable` | `T`, `P` `K`-algebras | 4.4(d) | agrees; kernel in `span {p}` |
| `TangentBasis.IsWeakLog` | `x ^ p ^ (m + 1)`, `(p : T) ^ (2 * m + 2) = 0` | 4.4(a) | agrees |
| `exists_isWeakLog` | `p.Prime`, `IsArcLiftable G p`, `IsTestRing p R`, `IsTrivialMod x p` | 4.4(f) | true by the route |
| `IsWeakLog.unique`, `.mul`, `.map` | `unique` has `IsTestRing p R`; the others no hypothesis on `R` | 4.4(f) | true; `ℤ/4` shows the test-ring hypothesis is needed in `unique` |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | AbelianDualityAndLifting 1.1 | yes (package head) | yes: (a) groups, (a3) abelian schemes | |
| 1.1 | AbelianDualityAndLiftingPartII 1.1 | yes | yes for dagger-finite rings, `C†` (iii) | |
| 1.1 | AbelianDualityAndLiftingPartII 1.2 | yes | yes: (b), (c) cocycles, splittings, universality | |
| 1.1 | CrystalsAndSyntomicWindows 1.2 | yes | yes: (d) testers, (h)(i), (ii), (i) | |
| 1.1 | SchemeAndStackFoundations §0.8 | yes (main) | yes: `rational_point_component` | |
| 1.1 | SchemeAndStackFoundations Layer 4 (Jouanolou's device) | as the unit the CrystalsAndSyntomicWindows package adds (id 4.26 there) | yes | not on main yet |
| 1.1 | AdicSpacesPartIV Layer F1 (Čech cochains) | this package's unit | yes: (i), (ii) | |
| 1.5 | AbelianDualityAndLifting 1.1 | yes | yes | |
| 1.5 | AbelianDualityAndLiftingPartII 1.1 | yes | no for the extension of `s₀` and `B†/pB†` | R01 |
| 1.5 | CrystalsAndSyntomicWindows 1.2 | yes | yes: (d) for every `K` | |
| 1.5 | SchemeAndStackFoundations §§0.8 and 0.9 | yes | yes: `flat_proper_fibre_loci`, `finite_presentation_limits` | |
| 2.2 | AbelianDualityAndLifting 1.1 | yes | yes: (g) tangent modules | |
| 2.2 | CrystalsAndSyntomicWindows 2.3 | yes | yes: (a), (g) tangent bases | |
| 2.2 | CrystalsAndSyntomicWindowsPartII 1.1 | yes | yes: (c)–(e), `dlog_D = G(edge_D) − G(edge_0)` | |
| 2.2 | NeronModelsAndSemistableAbelianVarietiesPartII §1.1 | yes (main) | yes: `Spec(B ×_C A′)`, unique map from a Ferrand square | |
| 3.3 | AbelianDualityAndLiftingPartII 1.1 | yes | yes: (b), (d) | |
| 3.3 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | |
| 3.3 | AbelianDualityAndLiftingPartII 3.5 | yes | yes: (e), fields as listed | |
| 3.3 | AdicSpacesPartIV Layer F1 (relative weak completeness) | as the unit AbelianDualityAndLiftingPartII adds | yes: (b), (c) | |
| 3.3 | CrystalsAndSyntomicWindows 2.3 | yes | yes: (a), (e), (f), (g) | |
| 3.6 | CrystalsAndSyntomicWindows 2.3 | yes | yes: (g) extends a finite basis, `G` smooth | |
| 3.6 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | |
| 4.4 | AbelianDualityAndLiftingPartII 1.1 | yes | no for `1 − pr`, regularity of `p` on `A†` | R01 |
| 4.4 | AbelianDualityAndLifting 1.1 | yes | yes: groups and tangent modules | |
| 4.4 | CrystalsAndSyntomicWindows 1.2 | yes | yes: (i), kernel in the radical of `pR`, total spaces included | |
| 4.4 | CrystalsAndSyntomicWindows 1.6 | yes | yes: derivations with `d(C) ⊂ C` extend uniquely, every `p` | |
| 4.4 | CrystalsAndSyntomicWindows 2.3 | yes | yes: (g), coordinates of `i(εv)` are `(0, v)` | |
| 4.4 | CrystalsAndSyntomicWindows 1.1 | yes | yes: (e) `W(R)` weakly complete, (f)(i) `p` regular | Check only |
| 4.4 | CrystalsAndSyntomicWindowsPartII 1.1 | yes | yes | |
| 4.4 | HeightsRationalPointsAndObstructions §§1.15b and 1.16 | yes (main) | yes: charts on `(𝔪^r)^g`; `r > e/(p − 1)`; denominators dividing `n`; the Check at `p = 2` | |
| 4.7 | AbelianDualityAndLiftingPartII 1.1 | yes | no for the Jacobson radical | R01 |

### Adversarial pass

| statement | instances | values | result | change |
| --- | --- | --- | --- | --- |
| 2.2(c), second and third clauses | route recomputed; `𝔾_a`; `𝔾_m` over `ℤ/4`, `a = 2`; `a = 0`; `ℤ/8`, `a = 2` | `ker q = Ann(a)ε`; at `q(ε) = (0, a)`: `k(a) = 0`; `ker f ∩ ker j = 0`; `tiny_2(v) = 1 + 2v`, equal iff `2v = 2w`; `(ℤ/8)^×` is `ℤ/2 × ℤ/2`, `2ℤ/8` cyclic of order 4 | holds; `a² = 0` needed | none |
| 2.2(d)(i)–(iii) | `a = p·b` | `a² = pa·b`, so `φ(a)² = 0`; `p·tiny_φ(a)(v) = tiny_φ(a)(pv)`, `φ(a)pv = 0` | holds | none |
| 2.2(e)(iii), (iv) | `d = 1`; `ℤ[y]/(2y)`, `𝔾_a`, `d = 2` | `d = 1`: zero ring; `2·φ(y) = 0` while `2 ∤ y` in `𝔽₂[y]` | holds; regularity needed | none |
| 2.2(f) | route; `𝔾_m`, `ℤ[[t]]`, `x = 1 + dt` | `e_δ(d²) = d²`; `tiny_d(ε·u) = tiny_(dε)(u) = tiny_ε(d·u) = jet(d·u)`; `d/(1 + dt) − d = −d²t/(1 + dt)` | holds | none |
| 4.4(b)(i), 4.7(i) | `p = 2`: `m = 1, 2, 3`; `p = 3`, `m = 2`; `ℤ`, `p = 3`, `m = 1`; `p = 6`, `m = 3` | `2 ∣ 2`; `3` a unit; `4 ∣ 8`; `3 ∣ 9`; `2 ∤ 3` in `ℤ`; `4 ∣ 216` | holds; prime not needed | C03 |
| 4.4(b)(ii) | `ℤ_p`, `z = X²` | `L(2X) = p`, `p·p = p² − 0` | holds | none |
| 4.4(e) | route | `q(d) = (0, p²)`; `ker q ⊂ dS ⊂ pS`; `λ(d) = 0` | holds | none |
| 4.4(f) existence | route | `e·v_i − e(ρw_i − λw_i) = e·p·d·L(u)`, `e` regular, `d ∣ λ(w_i)` | holds | none |
| 4.4(f) uniqueness, 4.7(ii) | `p = 0`; `p = 1`; `ℤ/4` at `2`; `ℚ` | `0 ∣ v` gives `v = 0`; `R = 0`; `v = 0, 2` both weak logarithms of `1`; every `v` over `ℚ` | holds; hypotheses needed | none |
| 4.4(g)(i)–(iii) | route | `tiny_φ(a)(Dφv) = tiny_(Dφ(a))(φv) = tiny_D(φ(a)φv)`; `tiny_a(0, v) = i(av)` | holds | none |
| normalisation | `𝔾_m`, `ℤ_3`, `x = 4`, `m = 1, 2` | `4⁹ ≡ 28` mod 81; `4²⁷ ≡ 568 = 1 + 27·21` mod 729; `log 4 ≡ 12 − 9/2 ≡ 21` mod 27 | holds; `3v` excluded | none |
| torsion Check | `−1 ∈ 𝔾_m(ℤ₂)` | `(−1)^(2^(m+1)) = 1 = tiny(0)` | holds | none |
| Comparison | `n = 2`; `n ≥ 3`; several variables | `(n − 2)(m + 2) + 2 − ord_p(n)`: `2`; `≥ 2n − 2 − ord_p(n) > 0`; denominators `β_j ≤ n` give the same bound | holds for `p` odd | none |
| 1.5 | `p = 0`; `K = ℚ`; `K = 𝔽_p(t)`; `K = ℤ_p[[t]]` | all rings; `R = 0`; all rings under `K` are test rings; non-trivial | holds | C01 |
| 1.5 steps (2), (5) | `J·K = K`; pushouts | `1 = Σ a_j f_j`, `K₀ = K_λ[a_j]`; maps from `B`, `B₀`, `B₁` to `T` correspond | holds | none |
| 3.6 | `K = 0`; a field; infinite basis | both sides hold; free; base change to a residue field forces `n` elements | holds | none |
| 1.1 Checks | `p = 0`; `A = Spec K` | definition; all data `0` | hold | none |
| F1.19 Checks | `ι` a point; `ℙ¹_R`; `p = 0`; `p = 1` | `R′ = R′†`; kernel `R`, onto; `A† = A`; `A† = 0` | hold | none |

Filed text: 6 sections compared (Scope with Owned elsewhere and Notation; §1 with the addition; §2; §3;
§4; Why it matters and Known sources); departures: none. The earlier reports' rows `moved` (Jouanolou's
device, the addition's place at the end of Layer F1) and the citation of CrystalsAndSyntomicWindows
§1.6 in 4.4(c) carry filed statements as citations of their owners.

## Not verifiable

- The T2 routes of 1.1(c) and 1.1(d) beyond their consistency with the cited sections: the files
  `WeakCompletion/Discrepancy.lean`, `H1.lean`, `Relation.lean`, `Split.lean`, `Noetherian.lean` and
  the support modules under `NumberTheory/Transcendence` were not opened, nor the `Milnor*` files of
  2.2(a), `TanOver.lean`, `Model.lean`, `FFree.lean` and the files listed for §F1.19 other than
  `ChartGAGA.lean`. Their declaration names are unchecked.
- `WeakUniversality.functionBSD` in `Assembly/BirchSwinnertonDyer.lean` (the closed term): not opened.
- The Downstream consumers lines for CrystalsAndSyntomicWindowsPartV and
  FunctionFieldLeadingTermsPartIV, and the Summary's sentence on what
  DivisorClassesOnSurfacesOverFiniteFields states: those texts were not read. The lines for
  CrystalsAndSyntomicWindowsPartIV and CrystalsAndSyntomicWindowsPartVI agree with their packages.
- No Lean was elaborated in this pass: the elaborated types of the 18 declarations were read, not
  recomputed.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` shares shape and binder names with OAI26lib (Apache-2.0):
  `TangentBasis.tiny_eq_tiny_iff` with `tiny_eq_iff` (`CrystallineCohomology/TinyExact.lean`),
  `IsArcLiftable` with `ArcLiftable` (`Interpolate.lean`), `IsWeakLog` with `HasLog` (`HasLog.lean`).
- 1.5, 3.6, 4.7 and the Comparison of 4.4 are not in the collection; their only source is the route
  written in the README (it says so of the Comparison). I recomputed each.
- The merge order lists CrystalsAndSyntomicWindowsPartVI above this roadmap, and that package cites
  this roadmap's Conventions (good test rings) as a supplier.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ec12e3dc6fc6a88ad1b4ac6736ed846b50f33d8b", "job": "RT-CrystalsAndSyntomicWindowsPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
