# FIX-DESIGN-ResolutionInPositiveCharacteristic~6

This repairs the review REV-DESIGN-ResolutionInPositiveCharacteristic~5 of 0193604. The review has one finding, F01 (P2), which re-raises F01 of the last two rounds. It also has one small correction, C01, and no format notes. The review finds the mathematics sound: "no new mathematical rewrite is requested".

**Files changed:** none of `design/README.md`, `design/plan.json` or `sources.toml`. This report is the only new file.

## F01 (P2) — disputed

**What changed:** nothing. The finding asks for `additions.json` and eight `additions/<slug>.md` units at the design stage. A design repair cannot write those files. The finding itself says that, failing delivery, "a maintainer must resolve the staging conflict".

**Evidence.**

- **The files are not deliverables of this job.** The worker's own code settles this:
  - `board.allowed_paths` lets a design fix write only its report, `sources.toml`, `design/README.md` and `design/plan.json`.
  - The supplier-addition paths are added only when `board.writes_package` holds. That is true for a package job and for a package fix, and false for a design fix.
  - Any other file is refused as "not a deliverable of this job" (`board.file_problems`).
  - The brief for this round lists the same three files under "What you may edit", followed by "Nothing else".
- **The design stage prescribes the current form.** The design rule for planned additions says each one is a `gap:<slug>` prerequisite with a `gaps` entry, and calls this "planning, not a contract". The package stage then "writes each entry as a supplier addition".
  - This round's brief lists the eight entries in that form, under "The statements the design planned for suppliers".
  - At the package stage, the board's check of `design/plan.json` lets only its `gaps` list change. It refuses to drop a gap that targets still name. So the package stage expects these prerequisites to be present.
- **The other answers are closed.**
  - The worker refuses "not actionable in this package" for a finding that speaks of a supplier gap and names a roadmap on main (`additions.gap_left_unanswered`).
  - Stating the eight units in this roadmap would break the ownership the review itself asks to "retain". All four suppliers are active roadmaps on main, and every unit is general. The review's ownership section confirms this: "the eight general units retain the supplier owners listed in R01".
- **The delivery is ready and was checked again at current main.** Content main is 0cd4930. None of the four supplier folders has changed since ef656da, where round 5 ran its full simulation. In a scratch copy of the package:
  - each unit was taken unchanged from `gaps[].detail`, after "Unit, as the package writes it into the supplier:", and written to `additions/<slug>.md`, with one record per unit;
  - `additions.package_problems` returns `[]`;
  - `additions.apply_package` returns no problems;
  - `additions.supplier_addition` returns `[]` for each of the four suppliers, with `inserted True` and no renumbering (`ids {}`).

  The scratch copy was deleted afterwards. With the units applied, round 5's clone check gave 0 UNRESOLVED; the negative control gave back exactly the removed unit's lines.

| supplier | layer | unit id | slug |
|---|---|---|---|
| SchemeAndStackFoundations | Layer 0: schemes and morphisms | 0.32 | flat-monomorphisms-local-rings |
| SchemeAndStackFoundations | Layer 4: deformations, formal schemes, models and alterations | 4.26 | snc-monomial-stalks |
| LocalUniformization | Layer 0: valuations dominating Noetherian local domains | 0.5 | centres-of-local-subrings |
| LocalUniformization | Layer 2: local blow-ups along a valuation | 2.6 | blowup-points-of-submodules |
| IntegralClosureOfIdealsAndReductionsPartII | Layer 6: graded and relative closure, Rees algebras and monomial ideals | 6.8, 6.9 | multi-rees-grading, stable-large-powers |
| IntegralClosureOfIdealsAndReductionsPartII | Layer 10: Krull domains and formally equidimensional local rings | 10.4 | colons-localisation-factorial |
| StableReduction | Layer 2: coherent curve theory, duality, and positivity | 2.9 | h-projective-morphisms |

Nothing in this finding is a mathematical defect. The review's own table tests all eight units and ends each row with "deliver". The disagreement is about staging, and only a maintainer can settle it (below).

## C01 (small correction) — applied differently

No text changed. The correction is true: open pull request #4629 adds an unrelated "0.32 G-rings under strict henselization" to SchemeAndStackFoundations, and a §0.33 as well. This unit keeps §0.32, the next free id on main, which the worker's check requires (`ids {}` above). If #4629 merges first, the port renumbers this unit and its 5 citations itself: README lines 23, 685, 782, 805 and 886.

## Supplier citations

No section changed this round. Below is the state at main 0cd4930. "Planned" means three things: the unit is in `gaps[].detail`, it applies to main without problems (above), and it resolves once applied.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 2.3, 3.4, 8.1, 8.2, 10.5 | SchemeAndStackFoundations §4.26 | planned | yes | monomial ideals, SNC(D, M), stalk criterion |
| 10.2 | SchemeAndStackFoundations §0.32 | planned | yes | local rings of flat monomorphisms; C01 |
| 7.1, 7.2, 7.3, 8.1 | LocalUniformization §0.5 | planned | yes | centres; uniqueness on separated X |
| 3.4, 6.5, 6.6, 7.3, 8.1 | LocalUniformization §2.6 | planned | yes | blow-up points and charts |
| 6.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 | planned | yes | grading; polynomial form over a local R |
| 6.6 | IntegralClosureOfIdealsAndReductionsPartII §6.9 | planned | yes | stable colons; normal-chart criterion |
| 6.2 | IntegralClosureOfIdealsAndReductionsPartII §10.4 | planned | yes | localisation; factorial principality |
| 9.2, 10.2, 10.3, 10.4, 10.5 | StableReduction §2.9 | planned | yes | H-projectivity, graph argument |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | main | yes | integral closure of an ideal |
| 2.1, 8.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main | yes | localisation of integral closure |
| unit §4.26 | SchemeAndStackFoundations §4.17 | main | yes | strict normal crossings divisors |
| unit §0.5 | LocalUniformization §0.1 | main | yes | domination |
| unit §2.6 | LocalUniformization §2.1 | main | yes | local blow-ups |
| unit §6.8 | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main | yes | multi-Rees algebras of ideals |
| unit §6.9 | IntegralClosureOfIdealsAndReductions §1.1 | main | yes | integral dependence on an ideal |
| unit §2.9 | StableReduction §2.5 | main | yes | relative Proj, projective morphisms |

## Adversarial pass

This round adds and changes no statement. Since F01 is about the units, the rows below recompute them on instances that neither the review nor round 5 used.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| SSF §0.32 | generic point `Spec k(x) → 𝔸¹_k`; closed point `Spec k → 𝔸¹_k` at 0 | First: flat (a localisation) and a monomorphism; the local map at the generic point is `k(x) → k(x)`, the identity. Second: a monomorphism that is not flat (x kills k but is a nonzerodivisor of `k[x]_(x)`); the local map `k[x]_(x) → k` has kernel (x). | The flat case holds; the non-flat monomorphism fails the conclusion, so flatness is needed. | none |
| LU §0.5 (a) | X = 𝔸¹_k; T = `k[x]_(x)`, T = k(x), T = `k[x⁻¹]_(x⁻¹)` | `m_T ∩ k[x]` is (x), then 0: the origin, then the generic point. For the third, `x = (x⁻¹)⁻¹ ∉ T`, so `k[x] ⊄ T`. A centre would force `x ∈ O ⊆ T`, so there is none. | Hypothesis and conclusion agree in every case. | none |
| LU §2.6 (d), (b) | A = k[x, y], M = (x, y); M = A | The chart `A[M/x] = k[x, y/x]` has 2 generators, and its local ring at `(x, y/x)` is essentially of finite type. For M = A the chart is A, and the blow-up points are the `A_𝔭`, each with `A_𝔭·A` principal. | Unit-ideal case: the blow-up is X. | none |
| ICII §6.8 (a) | A = k[x]; `M₁ = (x)`, `M₂ = A + A·x⁻¹`; J = ∅ | `x t₁ · x⁻¹ t₂ = t₁t₂`. The degree-(1,1) part is `M₁M₂·t₁t₂ = (x, 1)·t₁t₂ = A·t₁t₂`. For J = ∅ the ring is A, all in degree 0. | The grading formula holds; so does the empty case. | none |
| ICII §6.9 (a), (b) | A = k[x, y]; 𝔦 = (x, y); 𝔦 = (x², y²); d = 0, m = 0 | For (x, y), the lowest form of f has degree ≥ d when `x f, y f ∈ 𝔦^(d+1)`, so N = 0. The charts `k[x, y/x]` and `k[x/y, y]` are normal, and every `𝔦^d` is integrally closed. For (x², y²), `y/x ∉ k[x, y, y²/x²]`, although it is integral over it. In line with that, `xy ∉ 𝔦` while `(xy)² ∈ 𝔦²`. At d = 0, `(𝔦^m : 𝔦^m) = A = 𝔦⁰`; at m = 0, `(𝔦^d : A) = 𝔦^d`. | Junk indices are harmless; the normal-chart hypothesis is needed. | none |
| ICII §10.4 (a), (b) | A = k[x], `M = A + A·(x−1)⁻¹`; S = {xⁿ} and S = {(x−1)ⁿ}; M = A | `(A : M) = (x−1)A`. With S = {xⁿ}, both sides are `(x−1)k[x, x⁻¹]`. With S = {(x−1)ⁿ}, both sides are `S⁻¹A`, because x−1 is a unit there. For M = A: d = 1 and the product is A. | Localisation and factoriality hold on both multiplicative sets. | none |
| StableReduction §2.9 (c), (e) | `ℙ¹_k`, `𝔸¹_k` over k; `(f, pr) : ℙ¹_S → S × ℙ¹_ℤ`; I = ∅ | `ℙ¹_k` is H-projective and projective over k. `𝔸¹_k` is neither, since it is not proper. `(f, pr)` is the identity of `ℙ¹_S`, a closed immersion. `Proj ℤ = ∅`, so I = ∅ forces X = ∅, and ∅ is H-projective. | Both directions of (c) hold; (e) holds in the empty case. | none |
| SSF §4.26 (a), (b) | R = `k[x, y]_(x, y)`, `𝔟𝔠 = (x²)`; D = ∅ | 𝔟 is invertible in a local domain, hence principal, and its generator divides x², so `𝔟 = (x^f)` with f ∈ {0, 1, 2}. For D = ∅, r = 0: the empty product 1 generates `I(∅)(V) = Γ(V)`, and each J ∈ M has J(V) = (1). | The factor clause holds; SNC(∅, M) holds exactly when every member of M is the unit ideal sheaf. | none |

## Checks

**Dependency check** on the README:

    candidate: ResolutionInPositiveCharacteristic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 63 roadmaps, 226 edges, 0 problem(s)

There is no UPWARD line and no CYCLE line.

**Section check** on the README gives 24 UNRESOLVED lines and nothing else: no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The 24 lines match the review's list line for line, at the same README lines, and end:

    UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:758: StableReduction §2.9: not in the README
    sections: 24 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Each line is a Needs citation of one of the eight planned ids. The brief's rule for writing an addition prescribes those ids: "Cite it from this roadmap as `<Supplier> §<id>`". The check writes only this README into its clone of main and applies no units. The units apply without problems (F01), and once applied they resolve every line. The review counts these lines as part of F01, not as separate defects.

**Citations and overlaps.**
- `roadmaps resolve` lists 4 citations found nowhere: SchemeAndStackFoundations §4.26, LocalUniformization §§0.5 and 2.6, and StableReduction §2.9. All four are planned ids of F01.
- `roadmaps overlaps` lists one id under "only an open revision defines": SchemeAndStackFoundations §0.32, from #4629. That is C01. It is a number collision, so as a supply edge it is a false positive. A heading grep of the open heads finds §0.32 and §0.33 only in #4629. It finds none of the other planned ids in any open revision of the four suppliers.
- No open pull request changes this roadmap, and none drops an id it cites.

**Ownership.** No construction was added. Ownership against open work is as the review records it.

**No Lean.** This is a design, with no `Suggested.lean`. No elaboration or `#check` file was run.

## For the maintainer

- **Decision needed: the fourth review in a row raises this point.** The design rule and the design review's gap rule contradict each other:
  - the design rule makes a planned supplier statement a `gap:` entry that the package stage writes out;
  - the review rule raises every such entry as a blocking P2;
  - the design repair lane can neither write `additions/` nor mark the finding not actionable.

  So every round ends "disputed", and the board never parks the roadmap: it parks only on not actionable re-raises, and `max_rounds` is 30. The review asks for this decision too. Two ways out:
  - let a design fix write `additions.json` and `additions/` (`board.writes_package` and `ArtefactFixLane.editable`);
  - or tell design reviews that a fully written unit in `gaps[].detail` is the form a design takes.

  Under the second option this design is ready for the package stage. Until one of them is chosen, close or park this repair loop by hand.
- **For the package stage.** The eight units copy unchanged from `gaps[].detail` into `additions/<slug>.md`, with the records of the F01 table. No supplier's `Suggested.lean` needs a declaration. The package's section check may still report the 24 Needs lines, because it applies no additions. In that case, the Needs lines can name "<Supplier> Layer N (its section on …)" until the port, with the ids kept in the prose.
- **§0.32 collision.** See C01. Do not name #4629 in a merge-order paragraph: this roadmap neither cites it nor depends on it.
- **Names changed:** none. No section of this roadmap changed its id or its subject.
- The review text holds no instruction addressed to this lane beyond its findings, and nothing suspicious.
