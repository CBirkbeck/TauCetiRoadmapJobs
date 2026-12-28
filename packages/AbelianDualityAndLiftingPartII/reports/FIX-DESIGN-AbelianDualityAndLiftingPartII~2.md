# FIX-DESIGN-AbelianDualityAndLiftingPartII~2: report

Repair of `packages/AbelianDualityAndLiftingPartII/design/README.md` and `design/plan.json` after the
review REV-DESIGN-AbelianDualityAndLiftingPartII (three findings, no small corrections, no format
notes). `sources.toml` is unchanged. The review's text calls its findings R01–R03 in places; they are
F01–F03 below.

## F01 (P1) — applied

Old → new: Conventions, scope and supplier contract cited AbelianDualityAndLifting "as the text filed
for it states". Now each citation is resolved against Part I's design: §1.1 (a), (b), (c), (d), (f),
§1.2 (b), §2.4 (existence), (pair), (swap), (polar), and (Rig) in its Conventions; Part I is stated as a
prerequisite placed before this roadmap.

The finding is right: when the design was written, Part I existed only as a triaged target, and the
README described its interface as already supplied ("each as the text filed for it states"; "the named
roadmaps, which state them"). Since then Part I's design has been submitted (board pull request 48149, head 2aa1c3b). I read its
`packages/AbelianDualityAndLifting/design/README.md` there and checked every use:

- *Carrier of a dual pair.* Part I §1.1 (b): a dual pair `(A, D, P)` over `S` is a pair of abelian
  schemes with a biadditive `P` such that every field fibre is a duality; "a dual pair of projective
  abelian schemes is a dual pair in the formal library's sense". Part I's Conventions define commutative
  groups over `S` as commutative group objects over `S`, separated and of finite type; §1.1 (a3) says
  good projective groups are exactly the projective abelian schemes of AbelianSchemesAndArithmeticModuli
  §A0.1. The Conventions bullet "Two kinds of objects" now says exactly this (dual pairs here are of
  projective abelian schemes), cites §1.1 (a) for the comparison and §1.1 (b), (c), (d) for pairings,
  rows and faithfulness.
- *The lower bound.* Part I §1.2 (b): `rdim_x(A) ≤ h¹(A, O_A)` for every abelian variety over a field
  and every point. The Named-classes bullet now states it with these quantifiers.
- *The four fields of the class of the dual.* Part I §2.4 lists sixteen labelled statements; (existence),
  (pair), (swap) and (polar) are among them with the meanings 2.4(c1), (c2) and 3.5(e) use: existence of
  `(D, P)`; duality makes `(A, D, P)` a dual pair (so `P` is biadditive); `D`, `A` in duality by `P^t`;
  `f : A → D` with `P(x, f y) = (x + y)^*L − x^*L − y^*L`.
- *Faithfulness and dimension.* §1.1 (f) of Part I states that duality by `P` is faithful and that a
  good group over a field has relative dimension `dim G` everywhere: the uses in 2.4(c1) and (d2).
- *(Rig).* Part I has it among the instance arguments of its Conventions (not in a section), with the
  same statement; the README now says so and cites no section for it.
- *The provenance of (R₀).* Part I's provenance section records that the closed terms of (Pic), hence
  of the class of §2.4, pass through (R₀); the README now points there.

Part I's own design review (REV-DESIGN-AbelianDualityAndLifting, needs_changes) raises three
findings: a plan test on zero groups, ownership of some §2.3/§2.4 clauses already in Tau Ceti and
AbelianSchemesAndArithmeticModuli, and the formal status of the last clause of §1.1 (e). None changes an
id or a clause this roadmap cites. Part I's design numbers its Addition 1 as a new
AbelianSchemesAndArithmeticModuli §A1.10, not a clause (5) of §A1.2. The sentence introducing this
roadmap's Addition 1, and the plan's `gaps` detail, now say that. The clause labels (6) and (7) are kept,
since consumers cite "Addition 1(7)".

Placement: the README's citations bullet and the supplier contract now state that Part I comes before
this roadmap in the merge order and is a prerequisite of §§1.1, 1.2, 2.4 and 3.5; the plan's supplier
entry says the same. The ownership paragraph's lead "which state them" became "each earlier in the merge
order". Inserting Part I into `ORDER.txt` and accepting its design are not edits of this package (see
the maintainer notes); the review asks for the prerequisite to be explicit, which it now is.

Same pattern elsewhere: the Conventions bullet now names the sections that use which carrier: 1.1, 1.2,
2.3, 2.4 and 3.5 use Part I's objects; 1.6 and 3.7–3.9 use the abelian schemes of
AbelianSchemesAndArithmeticModuli §A0.1. The old range "1.1–3.5" could be read as including 1.6. 1.6
reads the universal vector extension of 1.2(c) with `A` of the second kind. Its consequence 1.2(e) then
follows by Part I §1.1 (a3), since first-kind abelian schemes are second-kind ones.

## F02 (P2) — applied

Old → new: Addition 5(a) "…as in 1.1(a); then `1 − pa` is a unit for every `a ∈ A`" → "If `A` is
weakly complete over `C` at `p`, then `1 − pa` is a unit for every `a ∈ A`. For every `A` and `C`:
`W/pⁿW = A/pⁿA` …"; the route names the hypothesis.

The finding is right. For `A = C = ℤ`, `p = 3`, `a = 1`, `1 − pa = −2` is not a unit of `ℤ`, so the
unconditional clause is false. The filed text has the hypothesis: in its Addition 5(a), the unit clause
follows "A is weakly complete over C at p if …, and then". The formal source has it too:
OAI26lib, `MW/WeakCompletion.lean`, `WeaklyComplete.isUnit` takes `h : WeaklyComplete p S` (OAI26lib
extraction of that file, line 496). This README's 1.1(a)(i) already carried the hypothesis. The repair
restores the filed statement; the clauses on `W` stay quantified over every `A` and `C`, as filed.

Same pattern: `design/plan.json`'s `gaps` entry `addition-5-weak-completeness-relative` (its `detail`
read "1 − pa units") now carries the hypothesis. The other uses of "`p` in the Jacobson radical" are
all under a weak-completeness or henselian hypothesis: 1.1(a)(i) and (v), Addition 5(b) and (c),
Addition 6, 2.3(a) and 3.9. The Comparison's `TauCeti.Dagger.weakCompletion.isUnit_one_sub_algebraMap_mul`
is about the weak completion, which is weakly complete. No other occurrence.

## F03 (P2) — applied

Old → new: the Conventions exemption ("cited by section ids without a sign") is gone. Every
citation of Part I is signed: on Needs lines (1.1, 1.2, 2.4, 3.5) and in the Dependencies of Layers
1–3, `AbelianDualityAndLifting §1.1`, `§§1.1 and 1.2`, `§§1.1, 1.2 and 2.4`, `§§1.1 and 2.4`; in
prose, `§1.1 (b)`, `§2.4 (pair)` and the like.

The finding is right: the brief requires a sign for every section of another roadmap on Needs lines and
in Dependencies paragraphs. Part I's ids 1.1, 1.2 and 2.4 are also ids of this roadmap, so an unsigned
list after a singular opener could be read as local and dropped. The unsigned form also hid the edge
entirely: with no Part I folder, `gate --sections` reported 0 findings for the old README, which means
the citations went unread. The worker's `depgraph.sign_problems` confirms the loss on the old README:
six problems, at lines 331, 379, 546, 563, 651 and 790, each "1.2 [or 2.4] is also a section of this
roadmap: the reader drops it". It reports none on the repaired README. The 13 `roadmap:` prerequisites
in `plan.json` and its supplier entry now carry `§` too.

Result: in this checkout the section check reports the eight signed citations as UNRESOLVED ("no
roadmap has that name"). That is the parent dependency itself, which the check cannot resolve while Part
I is only a board design (Checks below). In a scratch clone of content main with Part I's design
README in its folder, the same README gives 0 findings. A bogus id `§2.97` there gives exactly one
UNRESOLVED, so the signed ids are read. The roadmap-level dependency check with Part I placed in a scratch
order places this roadmap after AbelianDualityAndLifting, so the edge is in the graph.

## Checks

Dependency check (the brief's command, after the edits):

```text
candidate: AbelianDualityAndLiftingPartII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1027 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The check ignores AbelianDualityAndLifting, which is in no merge order yet.
With a scratch copy of `ORDER.txt` that has AbelianDualityAndLifting after
DivisorClassesOnSurfacesOverFiniteFieldsPartII (where Part I's triage places it), run against a scratch
clone of content main (4da5bd1ed) that holds Part I's design README:

```text
candidate: AbelianDualityAndLiftingPartII is not in the merge order yet; checked as if placed after AbelianDualityAndLifting (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1028 edges, 0 problem(s)
```

Section check (the brief's command), before the edits:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 4da5bd1ed3b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

After the edits:

```text
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:222: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:341: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:341: AbelianDualityAndLifting §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:556: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:556: AbelianDualityAndLifting §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:556: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:661: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:661: AbelianDualityAndLifting §2.4: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 8 finding(s) against 4da5bd1ed3b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These eight lines are the eight signed citations of Part I on Needs lines, and nothing else. Part I is a
board design with no roadmap pull request, so the check has no text to read them against. No edit of
this README can clear them without hiding the dependency again (bare ids, moving them off the Needs
lines, or dressing the name as a source key would each silence the check; none was done). Proof that
the README is right, in a scratch clone of content main 4da5bd1ed with
DivisorClassesOnSurfacesOverFiniteFields and DivisorClassesOnSurfacesOverFiniteFieldsPartII at their
pull-request heads, Part I's design README in `TauCetiRoadmap/AbelianDualityAndLifting/`, and this
README, running the content repository's `check_sections.py --roadmap AbelianDualityAndLiftingPartII`:

```text
check_sections: TauCetiRoadmap/AbelianDualityAndLiftingPartII: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors. (107 s)
```

Negative control, 3.5's Needs changed to `AbelianDualityAndLifting §§1.1 and 2.97` in the clone:

```text
UNRESOLVED: TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md:661: AbelianDualityAndLifting §2.97: not in the README
check_sections: TauCetiRoadmap/AbelianDualityAndLiftingPartII: 0 CYCLE, 1 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 1 error. (106 s)
```

The clone was deleted afterwards.

Supplier citations of the changed sections (1.1, 1.2, 2.4 and 3.5 changed only in the sign of their
Part I citations; every other citation is as the review read it). Part I is read in its design at board
pull request 48149, head 2aa1c3b; DivisorClassesOnSurfacesOverFiniteFieldsPartII at #8589 (b7db0ce);
the rest on content main 4da5bd1ed. "Planned" marks a section this roadmap adds (a `gaps` entry).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | AbelianDualityAndLifting §1.1 | yes, Part I design | yes | groups over a base, (a) carriers used in 1.1(c) |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, #8589 head | yes | points, line classes, cohomology |
| 1.1 | AdicSpacesPartIV §F1.5 | yes, main | yes | weak completions over a complete DVR |
| 1.1 | AdicSpacesPartIV Layer F1 | yes, main | planned | Addition 5, `gaps` entry; unit clause corrected (F02) |
| 1.2 | AbelianDualityAndLifting §1.1 | yes, Part I design | yes | objects, abelian schemes of the first kind |
| 1.2 | AbelianDualityAndLifting §1.2 | yes, Part I design | yes | `h¹(A, O_A) = dim A` on fibres in the route of (e) |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, #8589 head | yes | cohomology of (BC) |
| 1.2 | JacobianChallenge §C.2 | yes, main | yes | perfect complex, Grauert, base change |
| 1.2 | SchemeAndStackFoundations §1.15 | yes, main | yes | torsors and torsor classes |
| 1.2 | SchemeAndStackFoundations §2.3 | yes, main | yes | first cohomology as torsor classes |
| 1.2 | SchemeAndStackFoundations §2.6 | yes, main | yes | vanishing on affines |
| 1.2 | SchemeAndStackFoundations §2.9 | yes, main | yes | big-site quasi-coherent sheaves, `𝔾_a` |
| 1.2 | SchemeAndStackFoundations §2.10 | yes, main | yes | topology comparison |
| 1.2 | SchemeAndStackFoundations Layer 1 | yes, main | planned | Addition 7, `gaps` entry |
| 1.2 | AbelianSchemesAndArithmeticModuli §A0.3 | yes, main | yes | (1) universal functions |
| 1.2 | AbelianSchemesAndArithmeticModuli §A1.3 | yes, main | yes | `ω_A` locally free of rank `g` |
| 1.2 | AbelianSchemesAndArithmeticModuli §A2.1 | yes, main | yes | (2) dual of the same dimension |
| 1.2 | AbelianSchemesAndArithmeticModuli §A4.2 | yes, main | yes | `E(A)`, Ext-universality, `Lie(A^∨) ≅ R¹π_*O_A` |
| 1.2 | AbelianSchemesAndArithmeticModuli §A4.4 | yes, main | yes | (1) local freeness and base change |
| 2.4 | AbelianDualityAndLifting §1.1 | yes, Part I design | yes | (f) faithfulness, `dim G` |
| 2.4 | AbelianDualityAndLifting §1.2 | yes, Part I design | yes | `h¹ = dim` in (a) step 2 and (d2) |
| 2.4 | AbelianDualityAndLifting §2.4 | yes, Part I design | yes | (existence), (pair), (swap), (polar) |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.3 | yes, main | yes | Mumford map, additivity of `φ` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.6 | yes, main | yes | `K(L)` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A4.4 | yes, main | yes | exterior structure, cup product onto |
| 2.4 | AbelianSchemesAndArithmeticModuli §A4.7 | yes, main | yes | named as a different statement |
| 2.4 | AbelianSchemesAndArithmeticModuli §A4.8 | yes, main | yes | named as a different statement |
| 2.4 | AbelianSchemesAndArithmeticModuli §A4.12 | yes, main | yes | named as a different statement |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A1 | yes, main | planned | Addition 1, `gaps` entry |
| 2.4 | SchemeAndStackFoundations Layer 4 | yes, main | planned | Additions 2 and 3, `gaps` entries |
| 2.4 | SchemeAndStackFoundations Layer 5 | yes, main | planned | Addition 4, `gaps` entry |
| 3.5 | AbelianDualityAndLifting §1.1 | yes, Part I design | yes | (b) dual pairs (of projective abelian schemes) |
| 3.5 | AbelianDualityAndLifting §2.4 | yes, Part I design | yes | (existence), (pair) in (Mod)(field) |
| 3.5 | JacobianChallenge §C.2 | yes, main | yes | acyclicity after base change |
| 3.5 | SchemeAndStackFoundations §0.14 | yes, main | yes | henselian pairs, permanence |
| 3.5 | SchemeAndStackFoundations §2.6 | yes, main | yes | `ample_serre_vanishing` |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes | `amplePowersAndFixedTwists` |
| 3.5 | AdicSpacesPartIV Layer F1 | yes, main | planned | Addition 5, `gaps` entry |
| 3.5 | PadicDifferentialEquationsAndRigidCohomology Layer RD.3 | yes, main | planned | Addition 6, `gaps` entry |

Other checks: `roadmaps resolve` was not re-run; the edit adds no new roadmap name or Lean name. No
`Suggested.lean` is a deliverable of this lane, so nothing was elaborated. `plan.json` parses, and the
worker's `design.validate_plan` result is given below.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Addition 5(a), unit clause (new form) | `A = C = ℤ`, `p = 3`, `a = 1`; `A = ℤ_3`; `ℤ_2`, `a = 2`; `p = 0`; `p = 1` | `ℤ`: hypothesis false (`−2` not a unit, as 1.1 Checks say); `ℤ_3`: `(−2)·(−1/2) = 1`, `−1/2 = Σ 3ⁿ`; `ℤ_2`: `1 − 4 = −3`, odd, a unit; `p = 0`: `1 − 0 = 1`; `p = 1`: only the zero ring, where `0 = 1` | true as restated | F02 |
| Addition 5(a), route identity | `p = 3`, `a = 1`, `n = 2` | `(1 − 3)(1 + 3) = −8 = 1 − 9 = 1 − pⁿaⁿ`; `(aⁿ)` has linear growth with `s = {a}` (`n` factors, coefficient `1 ∈ C`) | holds | route now names the hypothesis |
| Addition 5(a), `W/pⁿW = A/pⁿA` for every `A` | `A = ℤ`, `p = 3`; `p = 0`; `p = 1` | `W = ℤ_3`, `ℤ_3/3ⁿ = ℤ/3ⁿ`; at `0`: partial sums are `x₀`, `W = A`; at `1`: `A/A = 0 = W` | holds unconditionally, as filed | none |
| Conventions: first kind vs second kind | `Spec k`; elliptic `E`; a non-projective abelian scheme; `A × D` | both kinds contain `Spec k` and `E`; a non-projective one is second kind only; `A × D` of projective ones is projective (Segre), used in 3.5(c) | matches Part I §1.1 (a3) | wording |
| Dual pair carrier | `(E, E, P)` Poincaré; `(E, E, 0)` | Poincaré: biadditive, fibre a duality; `0`: biadditive, every row `0`, not faithful, not a dual pair (Part I §1.1 Check) | 3.5(c) and (Mod)(pair) need a true duality | none |
| Lower bound (Part I §1.2 (b)) | `Spec k`; `E`; `𝔾_a` | `0 ≤ 0`; `1 ≤ 1`; `𝔾_a`: `rdim = 1 > 0 = h¹`, excluded as not proper | the quantifiers stated are needed | Named classes bullet |
| 2.4(c1) with §2.4 (pair), (swap), §1.1 (f) | `z = (z₁, z₂)`, `x = (a, d)` | `P(a + z₁, d + z₂) − P(a, d) − (P(z₁, z₂)) = P(a, z₂) + P(z₁, d)` by biadditivity | uses only the cited clauses | signs only |
| 2.4(c2) with §2.4 (existence), (polar) | `E`, `p = 2`, `L = H = O(0)` | `L + 2H = O(3·0)`, `K = E[3]`, `E[3][2] = 0`; `L + H = O(2·0)`, `K = E[2] ≠ 0` | unchanged Check holds | signs only |
| (Rig) | `E` over `k`; `g = 0`; `𝔾_a` | `Γ(E, O) = k`; identity; `Γ(𝔾_a, O) = k[t] ≠ k` (not abelian) | statement as Part I's Conventions | wording |
| 1.6 read for second-kind abelian schemes | `K = 0`; `K = k × k` with `E` and `E²`; `ℤ_p` | `H¹ = 0` free; `k × k²` projective not free, ranks `1, 2`; `ℤ_p` PID, free | consistent; 1.2(e) follows by Part I §1.1 (a3) | Conventions sentence |
| 3.5(e)(field) dual pair | abelian variety `A` over a field | `D = A^∨` projective (JacobianChallenge §E.2, Part I Conventions), so `(A, D, P)` is of first kind | holds | signs only |
| Addition 1 introduction | Part I's `gaps` | Part I adds §A1.10 (isomorphism locus) at the end of Layer A1; ours is another section there, clauses (6), (7) | sentence now true | F01 |

## Ownership against open work

No new construction was introduced. The repair preserves Part I's ownership of groups over a base,
pairings, dual pairs, `h¹ = dim`, the class of the dual and (Rig): every one is cited, none restated.
Part I's design lists AbelianDualityAndLiftingPartII among its downstream consumers with exactly the
sections cited here (§§1.1 (a), (b), (f), 1.2, 2.4 (existence, pair, polar, swap) and the instance
arguments).

## Worker checks

Run locally with the worker's own functions on the edited files:

- `replies.parse_findings`: F01, F02 and F03 parsed, each with its verdict; `replies.coverage_problems`:
  none;
- `additions.citation_table_problems` (old README against new, this report): none;
- `design.validate_plan`: none; `design.design_summary`: "3 layers, 9 targets, 39 tests, 7 gaps (7 for
  suppliers)", unchanged;
- `board.file_problems` on the report, `design/README.md`, `design/plan.json` and `sources.toml`: none;
- `depgraph.sign_problems` (content main plus the two DivisorClasses pull-request suppliers and
  AbelianDualityAndLifting as known names): none, against six on the README before this repair.

## For the maintainer

- The eight UNRESOLVED lines of the section check are the dependency on AbelianDualityAndLifting
  (Part I). They clear when Part I's design is accepted and Part I becomes a roadmap pull request: the
  check reads open roadmap pull requests at their heads. They are a sequencing state, not a defect of
  this README: the scratch-clone proof above gives 0, and the negative control gives 1. Part I's design
  (board pull request 48149, head 2aa1c3b) has a needs_changes review whose three findings do not
  touch the cited ids or clauses. If its repair renumbers anything, the citations here must follow.
- The intake must insert AbelianDualityAndLifting before this roadmap; both go after
  DivisorClassesOnSurfacesOverFiniteFieldsPartII. The depcheck run with Part I in a scratch order
  places this roadmap after it.
- Two adders in one layer: Part I's design plans AbelianSchemesAndArithmeticModuli §A1.10 at the end
  of Layer A1; this roadmap's Addition 1 is another section at the end of that layer, with no expected
  id. The second to merge renumbers its addition and its citations.
- No id of this roadmap changed; consumers' citations (1.1(a)–(d), 1.2(b)–(e), 2.3(c), 3.5(d), (e),
  Addition 5(b), (c), Addition 1(7)) are unaffected.

## Beyond the filed text

- The Conventions say which sections use Part I's objects (1.1, 1.2, 2.3, 2.4, 3.5) and which use the
  abelian schemes of AbelianSchemesAndArithmeticModuli §A0.1 (1.6, 3.7–3.9), and how 1.6 reads 1.2(c).
- The Conventions and the supplier contract state Part I's placement before this roadmap.
- The supplier contract for Part I lists the clauses used, as Part I's design numbers them.

## Doubts about the filed text

None new. The filed note that "Part I's Addition 1 is its clause (5)" of AbelianSchemesAndArithmeticModuli
§A1.2 no longer matches Part I's design, which writes it as a section of its own (§A1.10). That note is
a citation of Part I and follows Part I's text (row below).

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Instance arguments ((Rig), "the class of the dual, Part I §4", "the lower bound, Part I §2(b)") | Conventions, Named classes | moved: follows Part I's text to its Conventions (Rig), §2.4 and §1.2 (b) |
| §1 ("Part I §1(a)" in (c); Needs "Part I §1") | 1.1(c), 1.1 Needs | moved: AbelianDualityAndLifting §1.1 (a), §1.1 |
| §2 (Needs "Part I §§1, 2"; route "Part I §2 on the fibres") | 1.2 Needs and (e) | moved: AbelianDualityAndLifting §§1.1 and 1.2 |
| §4 ("Part I §4 (pair)", "(swap)", "(existence)", "(polar)", "§1(f)", "§§1(f), 2"; Needs "Part I §§1, 2, 4") | 2.4(c1), (c2), (d2), 2.4 Needs | moved: AbelianDualityAndLifting §2.4 (…), §1.1 (f), §1.2 |
| §5 ("Part I §1(b)", "Part I §4 (existence), (pair)"; Needs "Part I §§1, 4") | 3.5(c), (e), 3.5 Needs | moved: AbelianDualityAndLifting §1.1 (b), §2.4 (existence), (pair) |
| Addition 1 ("Part I's Addition 1 is its clause (5)") | AbelianSchemesAndArithmeticModuli supplier entry | moved: Part I's Addition 1 is its own section at the end of Layer A1, as Part I's design places it; clauses (6), (7) kept |
| Addition 5 ((a), the unit clause after "weakly complete … and then") | AdicSpacesPartIV supplier entry, (a) | same: the design had dropped the hypothesis; F02 restores the filed wording's condition |
