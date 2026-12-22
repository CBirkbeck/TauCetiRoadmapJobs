Verdict: part-ii
Name: EllipticCurveTorsorPointsPartV
Base: EllipticCurveTorsorPoints
Owner: none

# Elliptic curve torsor points, Part V: one Galois field for all requests, and the reduction of finite Tate–Shafarevich groups over ℚ to seeds

Filed as board issue #42647. The filed text (`packages/EllipticCurveTorsorPointsPartV/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design
to the conventions C1–C9 and the general statements G1–G5 below. The report
(`reports/TARGET-EllipticCurveTorsorPointsPartV.md`) records the searches, the checks of the filed
statements against the formal library and the manuscript, and the census of citations.

The most important items:
- **Part II roadmap on EllipticCurveTorsorPoints**, the last of its five parts. Part I (#42643) is
  triaged `design` (board branch of TARGET-EllipticCurveTorsorPoints); its conventions C1–C8 bind
  this part where they name it. No roadmap on main, at an open head or on the board plans arenas,
  switches, prepared offsets, seed outputs, the one Galois field of the collection's Spec folder or
  the reduction to seeds. No merge.
- **(H2) stays a hypothesis (C5).** The collection closes it under seven classes, and the only
  known route passes through PressureLawsAndTaggedPackets 5.4, where a shadow gives the Riemann
  hypothesis. No section, final target or Suggested statement of this part is unconditional in
  (H2).
- **G1.** The simultaneous uniformiser (filed §8(e)) is the Chinese remainder theorem in 𝒪_K, so
  it needs no class of place data. Then §§8(e), 9, 15 and 20 are T1 without that instance. In any
  case LocalDifferentsThroughEmbeddings 3.8(g) (its G1) proves the class.
- **G4–G5.** The filed route of the headline works one curve at a time. The headline is therefore
  stated per curve (new 5.20(c)). Through Part I 4.16(g) it then lands on Tau Ceti's
  `WeierstrassCurve.sha` (new 5.20(d)), still given (H2).
- **Two filed citations are corrected (C3).** ExistenceOfInitialSquares exists nowhere. The idx = e_𝔭
  step of §8(e) belongs to LocalDifferentsThroughEmbeddingsPartII 2(b′), not to its §2(b).

## Scope

This is Part V of the five-part family EllipticCurveTorsorPoints. Each part is its own board target:

| Part | Roadmap | Board issue | Subject (filed) |
| --- | --- | --- | --- |
| I | EllipticCurveTorsorPoints | #42643 | parameters; heights; twists, their fields, division fields, the approximation property (definition); classes, Ш inside classes of twists, bounded periods |
| II | EllipticCurveTorsorPointsPartII | #42644 | approximation and rounding in number fields, scaling, root discriminants from spanning families, covariant sections, Siegel's lemma with congruences |
| III | EllipticCurveTorsorPointsPartIII | #42645 | sections of theta bundles as functions on points, the total height of their zeros, small spanning sections |
| IV | EllipticCurveTorsorPointsPartIV | #42646 | the approximation property holds (two prescribed reductions) |
| V | this roadmap | #42647 | one Galois field for all requests; the reduction of finite Ш over ℚ to seeds |

It restates, exactly as the source collection's Lean has them, the step from Part IV's theorem to
the finiteness of Ш_loc(W/ℚ) for every elliptic curve W over ℚ, given one further hypothesis
(H2). It owns:

- **Layer 1, arenas, switches and prepared offsets** (filed §§1–3). These are the scales of terms;
  arenas over a Galois number field (a good prime p, i, θ, an exceptional set, E[D], a point of
  order 15, an action on Γ constant along inertia); the gauge, hot primes, pole avoidance,
  following and lightness; switches, hitting and shifting; vertical places; realisation; prepared
  offsets and SeedOutput(E, u).
- **Layer 2, starter, requests, timing and encodings** (filed §§4–7). These are the starter field
  and suitable sets, jobs and requests with the cube of multiples, the timing of the period, and
  binary encodings and keys.
- **Layer 3, one field for all requests** (filed §§8–15). This layer has the unit trinomial and
  the simultaneous uniformiser, calm extensions and the unit θ, the batch and its budget, fresh
  primes, the reduction subgroup near(e) with avoidance, the torsion pole, lifts and the action on
  offsets, and the headline of the layer, Wide(E, S, u) for all large u (§15(d)).
- **Layer 4, terms, tables, the catalog and events** (filed §§16–19). This layer has payment,
  lightness and interpolation of terms, tables and stamps, the catalog of requests with
  Supplied(E, S, u), and events.
- **Layer 5, the headline** (filed §20). Realisation gives SeedOutput (a), and the reduction to
  seeds (b), with G4–G5. Filed §21 is a closing subsection on what the manuscript states.

Boundaries:
- **Not here: anything of Parts I–IV.** The parameter u, its constants and scales, edges, tags,
  horiz (Part I §1); heights, twists, centres, fields of definition, division fields, Input, Fine,
  Often, Approx, classes, periods, Ш_loc and (LE) (Part I); approximation at finitely many places
  (Part II §1); transport between pads (Part III §11(e)); monotonicity of Often and the theorem
  that Approx holds (Part IV §§8(a), 21). The filed Notation repeats Part I's constants as a
  reminder. The README cites Part I 1.1 for them and restates none.
- **Not here: the supply of (H2).** The collection's `Assembly.impossible` and its seven class
  arguments, located by file and declaration only, are not stated (C5).
- **Not here: the supplier objects.** Subfields of ℂ, pads, localDiff, inertia, places and the
  class of place data belong to LocalDifferentsThroughEmbeddings I–II. Unram, diffLog, e_p, ρ_p and
  the uniformisers of Galois fields belong to PressureLawsAndTaggedPacketsPartIII 3.6. Theta models,
  worlds, ρ_w, δ_w and good primes belong to EllipticCurveEnvironments I–III.
- **Not here: abelian varieties.** The manuscript's §2.9 is written for a geometrically simple,
  principally polarised abelian variety over a number field. This part is its form for E over ℚ
  in the collection's Lean. No general form is planned here (Risks).

**Consolidation.** I compared every open target and design on the board by object (report). No
merge:
- *EllipticCurveTorsorPoints I–IV* (#42643–#42646) are this family's earlier parts and its
  suppliers. None of them cites Part V. Part IV says that Part V composes its theorem with the
  reduction to seeds.
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (#42741) enlarges a number field by roots of
  unity of prime-power order to get many residues at finitely many primes (its §7). It also has
  integral polynomials at a pad and approximate continuations. These are different fields and
  statements from Layer 3 here (the unit trinomial, the torsion pole, the batch). The two share
  LocalDifferentsThroughEmbeddingsPartII §2(k) as a supplier only.
- *AmbientAbelianVarieties I–IV*, *ArcsAndDiscsOnAmbientAbelianVarieties I–III* and
  *SmallSectionsOnAmbientAbelianVarieties I–II* restate other folders of the collection (SAV,
  abelian varieties). None restates ShaFiniteness/Spec, Jets/Arena, Switches or Assembly (searched
  by file path in every board filing and by name in every roadmap).
- *SimultaneousFeasibilityOfPrices* (#42751) lists "the catalogue of EllipticCurveTorsorPointsPartV
  §18" as a homonym only. *InterpolationAtRetainedPlacesPartV* (#43137) and
  *ObstructionToMixingPartIII* (#43029) locate files of ShaFiniteness/Initial as users of their
  goals and restate none of this part.
- *LocalDifferentsThroughEmbeddings I–II*, *EllipticCurveEnvironments I–III* and
  *PressureLawsAndTaggedPacketsPartIII* are suppliers. Their triages list this part as a consumer.

### Conventions (binding on the design)

- **C1, section ids.** Keep the filed number as the minor id:
  - Layer 1: 1.1–1.3; Layer 2: 2.4–2.7; Layer 3: 3.8–3.15; Layer 4: 4.16–4.19; Layer 5: 5.20.
  - If a check refuses ids that are not contiguous, use 1.1–1.3, 2.1–2.4, 3.1–3.8, 4.1–4.4 and
    5.1, and give a table.
  - Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the
    section whose minor id is n.
  - New clauses take the next free letter: G3 is 1.3(e); G1 is 3.8(f); G2 is 3.8(g); G4 is
    5.20(c); G5 is 5.20(d).
  - Filed §21 is a closing subsection, "Relation to the manuscript", not a `### k.n` target.
  - The names (arena, switch, hit, shift, realise, prepared, SeedOutput, starter, suitable, job,
    request, scale, timing, encoding, calm, opens, batch, fee, near, red, pole, source field,
    centered, ready, Wide, term, table, stamp, catalog, Supplied, success, flash) stay as filed.
- **C2, citations of the sources.**
  - The manuscript M2 is OAI26TSF. Cite it by printed number and page, checked against the PDF
    (report):
    - the setting of its §2 (a geometrically simple abelian variety with a principal
      polarisation), p. 16;
    - §2.9 "A common field for all differences of multiples" and Lemma 2.18, p. 37 (the lemma ends
      on p. 38);
    - Definition 2.19, p. 38; Definitions 2.20–2.22, p. 39; Definition 2.23, p. 40;
    - Proposition 2.24 "One field for all switches", p. 40;
    - §30 "Proof of finiteness and applications", p. 599.
    The filing's "l.716–717", "l.1758" to "l.1859" and "l.1790–1800" are lines of the build
    text. Never cite them.
  - The formal library is OAI26lib. Cite it by file path and declaration name, never by line. The
    filed "File.lean:a–b" ranges become names (report, where every name was read):
    - Jets/Arena.lean: `Param.cap`, `Param.lvl`, `Param.allowance`, `Arena`, `Arena.h`,
      `Arena.Hot`, `Arena.Avoid`, `Arena.Follows`, `Arena.Light`, `Switch`, `Hit`, `CanShift`;
    - Op/VPlace.lean: `VPlace`, `VPlace.weight`, `VPlace.weight_pos`, `VPlace.sum_weight_mul`,
      `VPlace.sum_weight`;
    - Switches.lean: `Switch.Realizes`, `Realizes.mono`, `Arena.target`, `Arena.Prepared`,
      `SeedOutput`;
    - the Spec folder:
      - Starter (`starter`, `Suitable`, `exists_suitable`);
      - Cube (`Job`, `Requests`, `scale`, `scale_bounds`);
      - Timing (`Timing`, `Timing.input`, `pick_prime`, `timing`);
      - Encoding (`Encoding`, `encoding`) and Keys (`keys`);
      - Trinomial (`Root`, `Root.map`, `exists_root`, `Root.arch`, `Root.unit`, `Root.unique`);
      - Uniform (`rad_eq`, `simultaneous`);
      - Theta (`Calm`, `Opens`, `Calm.rad_eq`, `Calm.opens`, `Calm.unram`, `Calm.cost`, `theta`);
      - Closure (`batch`, `batch_bound`, `batch_unram`);
      - Fresh (`fee`, `fresh`);
      - Reduction (`near`, `red`, `red_eq`, `red_order`, `red_bound`) and Avoid (`avoid_pair`);
      - Pole (`pole`);
      - Lifts (`above`, `lift_inertia`, `lifts_vertical`) and Action (`action`, `action_eq`);
      - Stage (`Source`, `mark`, `Centered`, `Ready`, `Pole`, `Wide`, `wide`);
      - Term (`Term`, `Proper`, `Over`), Light (`Term.Over.pay`, `light`) and Follow
        (`follows_open`, `follows`);
      - Table (`Table`, `Pole.table`, `Stamp`, `Stamp.transfer`, `Table.shift`);
      - Catalog (`Catalog`, `Catalog.Rated`, `Supplied`, `supplied`), Terms (`terms`,
        `allArgs`, `finite_allArgs`) and Heights (`proper`);
      - Events (`both`, `every`, `branches`, `event`) and Stamps (`Success`, `Flash`,
        `Rated.success`, `Rated.flash`);
      - Main (the private `realize` and `reduceToSeed`).
    - Located only: Assembly/Top.lean `Assembly.impossible`; ShaFiniteness.lean `main`;
      Statement.lean `MainStatement`; the files of the seven classes (C5).
  - The manuscript is a comparison only (the closing subsection), never a route input.
- **C3, citations of the suppliers.** Each filed citation was opened at its owner (report).
  Write them with the owner's ids:
  - **EllipticCurveTorsorPoints (Part I).** Its C1 keeps filed numbers as minor ids, so the
    filed sections map as follows: §1 → 1.1, §2 → 2.2, §3(e) → 2.3(e), §4 → 2.4, §6 → 3.6,
    §7(c)–(d) → 3.7(c)–(d), §9 → 3.9, §10(c) → 3.10(c), §11(b) → 3.11(b), §13 → 3.13,
    §14(b), (d), (e) → 4.14(b), (d), (e), §16 → 4.16, §17(c)–(d) → 4.17(c)–(d). G4–G5 also use
    4.15(b) and its new 4.16(f)–(g).
  - **EllipticCurveTorsorPoints Parts II–IV** are untriaged. Cite their filed numbers (II §1(a),
    (c); III §11(e); IV §8(a), §21). Map them when their briefs land, which are expected to keep
    filed numbers as minor ids, as Part I does.
  - **LocalDifferentsThroughEmbeddings.** Its C1 gives filed §1 → 1.1, §2 → 1.2, §3 → 2.3,
    §4 → 2.4 and §8 → 3.8. "Inertial at v" is 3.8(b) statement 2; the cofiniteness of Unram and
    R_K = Σ diffLog are 3.8(c). The instance of the class of place data is 3.8(g) (its G1).
  - **LocalDifferentsThroughEmbeddingsPartII.** Its G1 gives 1.1 ← filed §1(a) and (c),
    1.2 ← filed §2 and 1.3 ← filed §1(b), with laws 1–13 and clause letters kept.
    - Correction: the route of §8(e) cites "idx(K, e) = e_𝔭 (§2(b))". The filed §2(b) has this
      only as a "classical reading, not a statement". It is that brief's new final target 2(b′)(i)
      (its G3). Cite 2(b′).
    - Part V also uses §2(i) (representatives, in §16(d)). That brief's census omits it. The
      report says so.
  - **PressureLawsAndTaggedPackets (Part I), open pull request #7656.** Its README has layer ids:
    - "Notation and conventions" is its Conventions (the Fields bullet for R_K; the Embeddings
      bullet for Arch K and the finite places);
    - "§§14, 16 (the lemma on zeros of zeta functions)" are its 5.4 (a shadow places the zeros on
      the line) and 5.8 (destruction). Cite these in prose only, for the status of (H2) (C5).
  - **PressureLawsAndTaggedPacketsPartIII.** Filed §6 is 3.6 (Unram, diffLog, e_p, ρ_p), and
    §6(d) is 3.6(d). Its G8 states (d) for every number field, which G1 extends to a finite set
    of primes.
  - **EllipticCurveEnvironments I–III** (minor id = filed number in each): ECE §1 → 1.1,
    ECE §11 → 4.11 (good primes 4.11(b), metrized theta models 4.11(c)), ECE II §7 → 2.7,
    ECE II §14(c) → 4.14(c), ECE III §1(e) → 1.1(e).
  - **ExistenceOfInitialSquares: no such roadmap.** It is on neither main nor an open head nor the
    board (searched by name and by "initial squares"). Never cite it. The paragraph on (H2) says
    instead that the instance of the initial-model class lies at OAI26lib Initial/Launch.lean
    (located only), and that no roadmap restates its supply.
  - Mathlib, as filed: `Nat.exists_prime_lt_and_le_two_mul_eventually`,
    `Nat.forall_exists_prime_gt_and_modEq`, `Matrix.card_GL_field`, `Nat.exists_infinite_primes`
    (all present at the pin). G1–G3 add `IsDedekindDomain.exists_forall_sub_mem_ideal`,
    `Ideal.sum_ramification_inertia_eq_finrank`, `NormedField`, `IsUltrametricDist`.
- **C4, direction of supply.**
  - Suppliers come earlier in the merge order: EllipticCurveTorsorPoints I–IV,
    LocalDifferentsThroughEmbeddings I–II, EllipticCurveEnvironments I–III,
    PressureLawsAndTaggedPackets I (#7656), PressureLawsAndTaggedPacketsPartIII, Mathlib, Tau Ceti,
    and TateShafarevichFiniteness on main (for G5's comparison). None cites this part.
  - Part IV §21 goes on the Needs lines of 4.18 and 5.20. It discharges (H1) and Approx.
  - Prose only, never on a Needs line: PressureLawsAndTaggedPackets 5.4 and 5.8, the seven classes,
    and the manuscript.
- **C5, (H2) is never discharged.** As in SimultaneousArithmeticRealization I's triage (its
  "no unconditional P(1/2)") and PressureLawsAndTaggedPackets 5.3:
  - 5.20(b), (c) and (d) take (H2), or its per-curve form, as a hypothesis. Lean writes it as a
    `def … : Prop` named in the statement, never as an axiom, an instance or a sorry'd term.
  - The collection proves (H2) as `Assembly.impossible` under seven class arguments: the tape,
    flag, initial-model, operations (with price), tensorization, edge-collision and access classes.
    `main` (ShaFiniteness.lean) supplies them and composes everything. The only known route passes
    through PressureLawsAndTaggedPackets 5.4, where a shadow gives Z(ℚ), the Riemann hypothesis (its
    3.5), and 5.8. So no statement here composes (H2) away.
  - The Scope says that the family's headline is conditional, and why.
  - The three classes the filing describes in words (flag, initial-model, edge-collision) stay in
    the paragraph on (H2), in prose without a status. The other four are located only.
- **C6, choices.** The Lean's `above` (Lifts.lean) is a lift of σ chosen by `.choose`.
  - Arenas, the action of 3.14(b), Centered, Wide, stamps and events depend on it. State 3.14(b),
    3.15(b)–(d) and 4.17–4.19 for every family of lifts g_σ ∈ AutC with g_σ|_K = σ, as Part I's
    G3 does for its choices. The Lean's choice is one instance.
  - `mark` is canonical (E[D] = G_D ≅ (ℤ/D)² by the torus coordinates), so no choice enters
    there.
  - VPlace's representatives (`VPlace.rep`) enter no statement.
- **C7, names.** The Conventions record each homonym once:
  - "arena" also names the arenas of ActivationOfProjectedProductsPartIV (with their banks, §1(d)
    there);
  - "switch" also names the switches of ObstructionToMixingPartII §17;
  - "seed" also names the seed points of EllipticCurveEnvironments and the seed gates of
    PressureLawsAndTaggedPackets 2.9;
  - "job" also names the jobs (`Job`) of EllipticCurveEnvironments 4.13(c);
  - "request" also names the rebate of a request of PressureLawsAndTaggedPackets 1.7;
  - "batch" also names the batches of PressureLawsAndTaggedPackets 1.10;
  - "pole" also names the pole of ξ_K in PressureLawsAndTaggedPackets 3.2;
  - "catalog" is a homonym for SimultaneousFeasibilityOfPrices;
  - "realise" collides with the realization theorem of SimultaneousArithmeticRealization;
  - the coarse term ∗ is the Lean's `fekete` term; keep "coarse term";
  - the letters A, B, D, d, W, P, L, X, r, t are Part I 1.1's constants (keep its face). L is
    also a field and P also a point, and the README keeps them distinct as Part I does.
- **C8, statuses.**
  - These are as filed, with these changes:
    - 3.8(e), 3.9(b), 3.15(d) and 5.20 lose "given the instance of the class of place data" (G1;
      LocalDifferentsThroughEmbeddings 3.8(g) in any case);
    - 4.18(b) is T1, with Approx cited as the theorem of Part IV §21. The filed implication from
      Approx stays as its clause;
    - 5.20(b) is T1 given (H2), and also given (H1) as filed;
    - G1–G5 are T1.
  - The class of laws of local differents is LocalDifferentsThroughEmbeddingsPartII 1.3's
    theorem. No statement carries it.
- **C9, the acceptance test.**
  - `Suggested.lean` states with `sorry`:
    - 2.5 for every d and every e : Fin d → ℤ with |e_i| ≤ 1 and e ≠ 0;
    - 2.7(a) (an encoding exists);
    - G1 (3.8(f)) on Mathlib's `NumberField` and the primes of `𝓞 K`;
    - G2 (3.8(g)) on a `NormedField`, with `IsUltrametricDist` for (ii);
    - G3 (1.3(e)) with VPlace defined from ring maps K →+* `PadicComplex p`;
    - the headline 5.20(c)–(d).
  - The headline needs metrized theta models, twists, arenas, switches and SeedOutput. Use the
    carriers that Part I's `Suggested.lean` uses (its C8) for theta models and twists. Arena,
    Switch, Realizes, Prepared and SeedOutput become plain structures and defs with their laws
    as fields. There is no sorry'd data and no `set_option`.
  - (H2) is a `def … : Prop` (C5). Approx is Part I's `def`, cited, not assumed.
  - Statement hygiene rejects `.choose` and `.some` in definitions (C6).

### General statements beside the filed ones (binding)

- **G1. The simultaneous uniformiser needs no class** (new 3.8(f); 3.8(e) unconditional).
  - Statement (3.8(f)). Let K be a number field and S a finite set of primes. Some w ∈ 𝒪_K lies
    in 𝔭 ∖ 𝔭² for every prime 𝔭 of 𝒪_K above a prime of S. Equivalently: |v(w)| ≤ 1 for every
    ring map v : K → ℂ_q at every prime q, and |v(w)| = p^(−1/e_𝔭) for every v : K → ℂ_p with
    p ∈ S, where 𝔭 is the centre of v (LocalDifferentsThroughEmbeddings 3.9(a) and 3.5(d)).
  - Route. Choose π_𝔭 ∈ 𝔭 ∖ 𝔭² (𝔭 ≠ 𝔭² in a Dedekind domain). Mathlib
    `IsDedekindDomain.exists_forall_sub_mem_ideal`, with exponent 2 at the finitely many 𝔭 above
    S, gives w ≡ π_𝔭 mod 𝔭², so v_𝔭(w) = 1. This is the route of
    PressureLawsAndTaggedPacketsPartIII 3.6(d) (its G8), run over all of S at once.
  - Consequence for the filed (e). For K Galois every e_𝔭 above p equals e_p, so |e(w)| = ρ_p =
    padRadius(K, p) at every pad over p ∈ S. The bound |g(w)| ≤ C holds with C the largest
    |σ(w)| over the [K : ℚ] embeddings σ, since g(w) depends only on g|_K (LocalDifferentsThroughEmbeddings
    1.2(b)). rad(K, e) = padRadius(K, p) follows from LocalDifferentsThroughEmbeddingsPartII
    2(b′)(i). So (e) is T1 with no class argument, and the statuses of 3.9(b), 3.15(d) and 5.20
    follow (C8).
  - The Lean's route (`simultaneous`, through Part II §1(c), which uses the instance) is recorded
    as the locator. The filed (e) stays as filed.
- **G2. The trinomial over any valued field** (new 3.8(g)).
  - Statement. Let F be a normed field, n ≥ 2 and w ∈ F.
    - (i) If R ≥ 1 and |w| + 1 ≤ R^(n−1), every root of X^n − wX − 1 has |x| ≤ R.
    - (ii) If the norm is ultrametric and |w| ≤ 1, every root has |x| = 1. If moreover |w| < 1
      and |n·1_F| = 1, two roots x, y with |x − y| < 1 are equal.
  - The filed (c) is the case F = ℂ, R = e. The filed (d) is F = ℂ_p, where p ∤ n means
    |n| = 1. The filed routes use only the triangle or ultrametric inequality and |n| = 1, so they
    prove (i) and (ii) as written. T1.
  - Check: in ℚ₂ with w = 0, n = 2, the roots 1 and −1 are distinct with |1 − (−1)| = 1/2 < 1, so
    |n| = 1 cannot be dropped. The filed (c)–(d) stay as filed.
- **G3. Vertical places are the primes above p** (new 1.3(e)).
  - Statement. Let K be a number field and p a prime. v ↦ 𝔭_v (the centre,
    LocalDifferentsThroughEmbeddings 3.9(a)) induces a bijection from VPlace(K, p) onto the primes
    of 𝒪_K above p. The weight of the class of 𝔭 is e_𝔭·f_𝔭/[K : ℚ].
  - Route. Injectivity is LocalDifferentsThroughEmbeddings 3.9(b). Surjectivity: every prime above
    p is a centre, because K_𝔭 embeds over ℚ_p into ℂ_p, as in the route of
    PressureLawsAndTaggedPacketsPartIII 3.6(c). There are n_𝔭 = e_𝔭·f_𝔭 embeddings inducing 𝔭
    (GlobalFields 0.4 with the addition (A1) that LocalDifferentsThroughEmbeddings requests; its 3.6
    if that addition falls back there).
  - With it the laws of (a) read Σ_(𝔭 | p) e_𝔭 f_𝔭 = [K : ℚ] (Mathlib
    `Ideal.sum_ramification_inertia_eq_finrank`), and the mean formula is a sum over fibres. T1.
  - The filed (a) stays, as the Lean's form. The filed text calls the file "not stated by any
    text of this family", and G3 ties it to the library's primes.
- **G4. The reduction for one curve** (new 5.20(c)).
  - Statement. Let E be a metrized theta model, and suppose SeedOutput(E, u) fails for all large
    u. Then:
    - there is N such that for every m ≥ N no twist of E of period m is killed by m;
    - hence E has finitely many classes of twists;
    - hence Ш_loc(W/ℚ) is finite for every elliptic Weierstrass curve W over ℚ with a frame on E.
  - Route. The filed route of (b) works for each E separately: S suitable for E (2.4), Supplied
    for E (4.18(b), with Approx the theorem of Part IV §21), Wide for E (3.15(d)), the hypothesis
    for this E, timing (2.6(c)) and realisation (5.20(a)). For the consequences:
    - a class x of a twist of E has period m ≥ 1 (Part I 4.14(b));
    - if m ≥ N, Part I 4.14(d) gives a twist in x killed by m, of period m, which is excluded;
    - so N!·x = 0 for every such x, and Part I 4.17(c) gives finiteness;
    - then Part I 4.16(f) (its G5(f)) gives Ш_loc(W/ℚ).
  - The filed (b) is the conjunction over all E. T1.
  - Fallback: if Part I's design does not state 4.16(f), (c) ends at "E has finitely many classes
    of twists", and (LE) stays (b).
- **G5. Landing on the library's Ш** (new 5.20(d)).
  - Statement. Assume (H2). Then (LE) holds, and for every elliptic Weierstrass curve W over ℚ,
    Tau Ceti's `WeierstrassCurve.sha` of W over ℚ is finite.
  - Route. (H1) is Part IV §21, and (b) gives (LE). Part I 4.16(g) (its G5(g), through
    TateShafarevichFiniteness 3.1 and the located Comparator.lean argument) gives the finiteness
    of Tau Ceti's Ш. T1 given (H2).
  - This is the object of TateShafarevichFiniteness 3.1(b) at K = ℚ, which that roadmap gets from
    the period bound; here the hypothesis is (H2). The statement never appears without (H2) (C5).

## Final targets

Each target keeps its filed number and status, with the changes of C8. Locators are into OAI26lib
by file and declaration (C2). The full statements are in `filed.md`.

**Layer 1: arenas, switches, prepared offsets.**
- **1.1(a)–(c)**: scales of terms (cap, the index set with the coarse term, levels, allowances);
  arenas; gauge, hot primes, pole avoidance, following, lightness. Definitions. (Jets/Arena.lean.)
- **1.2**: switches, hitting and shifting. Definitions. (Jets/Arena.lean.)
- **1.3(a)–(d)**: vertical places with their laws (T1); realisation and its passage to coarser
  tags (T1); offsets, targets, prepared offsets; SeedOutput(E, u). (Op/VPlace.lean;
  Switches.lean.) **1.3(e)** (G3). T1.

**Layer 2: starter, requests, timing, encodings.**
- **2.4**: the starter field, suitable sets, and existence of a suitable set. T1. (Spec/Starter.lean.)
- **2.5**: jobs and requests; scale ≠ 0 and |scale| < 2^d. T1. (Spec/Cube.lean.)
- **2.6(a)–(c)**: timing, which gives Input for every request, and its existence for all large m.
  T1. (Spec/Timing.lean.)
- **2.7(a)–(b)**: encodings exist; keys. T1. (Spec/Encoding.lean, Spec/Keys.lean.)

**Layer 3: one field for all requests.**
- **3.8(a)–(e)**: roots of the unit trinomial; the simultaneous uniformiser. T1 ((e) by G1).
  (Spec/Trinomial.lean, Spec/Uniform.lean.) **3.8(f)** (G1), **3.8(g)** (G2). T1.
- **3.9(a)–(b)**: calm extensions, and the unit θ that opens. T1. (Spec/Theta.lean.)
- **3.10(a)–(b)**: the batch: diffLog ≤ 2r, and unramified when the inputs are. T1.
  (Spec/Closure.lean.)
- **3.11**: fresh primes l ∉ T with diffLog(ℚ(E[l^k]), q) ≤ fee(S, q). T1. (Spec/Fresh.lean.)
- **3.12(a)–(d)**: near(e), red_e, orders of reductions, avoidance by two fresh torsion points. T1.
  (Spec/Reduction.lean, Spec/Avoid.lean.)
- **3.13**: the torsion pole. T1. (Spec/Pole.lean.)
- **3.14(a)–(b)**: lifts in inertia; the action on Γ, constant along inertia at good primes. T1,
  for every family of lifts (C6). (Spec/Lifts.lean, Spec/Action.lean.)
- **3.15(a)–(d)** (headline of the layer, (d)): source fields, centered arenas, ready fields,
  poles, Wide, and Wide(E, S, u) for all large u when S is suitable. T1. (Spec/Stage.lean.)

**Layer 4: terms, tables, the catalog, events.**
- **4.16(a)–(d)**: terms; payment; lightness; interpolation. T1. (Spec/Term.lean, Spec/Light.lean,
  Spec/Follow.lean.)
- **4.17(a)–(c)**: tables, stamps and their transport, shifting. T1. (Spec/Table.lean.)
- **4.18(a)–(d)**: the catalog and Supplied; Supplied for all large u, from Approx (Part IV §21);
  the terms of a job; properness. T1. (Spec/Catalog.lean, Spec/Terms.lean, Spec/Heights.lean.)
- **4.19(a)–(e)**: events. T1. (Spec/Events.lean, Spec/Stamps.lean.)

**Layer 5: the headline.**
- **5.20(a)**: realisation gives SeedOutput(E, u). T1. (Spec/Main.lean, the private `realize`.)
- **5.20(b)** (headline): (H1) and (H2) give (LE). T1 given (H2), and given (H1) as filed.
  (Spec/Main.lean `reduceToSeed`.)
- **5.20(c)** (G4): the per-curve form. T1.
- **5.20(d)** (G5): (H2) gives (LE) and the finiteness of Tau Ceti's Ш(W/ℚ). T1 given (H2).

Headlines: 3.15(d) (filed, of the layer) and 5.20(b) (filed), with G4 and G5.

## Suppliers

On the board or at open heads, earlier in the merge order (each cited section opened):
- **EllipticCurveTorsorPoints** (#42643, triaged design): 1.1; 2.2; 2.3(e); 2.4(a)–(b); 3.6(a)–(b);
  3.7(c)–(d); 3.9(b); 3.10(c); 3.11(b); 3.13(a)–(d); 4.14(b), (d), (e); 4.15(b); 4.16 with
  (LE) and the new (f)–(g); 4.17(c)–(d).
- **EllipticCurveTorsorPointsPartII** (#42644): §1(a) (representative pads), §1(c) (approximation
  at finitely many places; the Lean's route of 3.8(e) only, after G1).
- **EllipticCurveTorsorPointsPartIII** (#42645): §11(e) (transport of green and ρ between pads with
  one absolute value).
- **EllipticCurveTorsorPointsPartIV** (#42646): §8(a) (Often is monotone in the field), §21 (the
  approximation property holds).
- **LocalDifferentsThroughEmbeddings** (#42586; DESIGN #43302): Notation (Amb, AutC, alg, "g fixes K",
  pads, padQ, padAlg); 1.1; 1.2(b); 2.3; 2.4(a)–(b) (localDiff, ur, inertia); 3.5(d); 3.6 and its
  addition (A1) to GlobalFields 0.4 (G3); 3.8(b) statement 2 and 3.8(c); 3.8(g) (its G1); 3.9(a)–(b) (G1, G3).
- **LocalDifferentsThroughEmbeddingsPartII** (#42587; DESIGN #43317): 1.1 (laws 2, 3, 4, 8, 9, 10 and the
  consequences (c)); 1.3 (the class holds); 1.2(a), (b), (f), (h), (i), (k); 2(b′)(i) (its G3).
- **PressureLawsAndTaggedPackets** (open pull request #7656): Conventions (R_K, Arch K, finite
  places); 5.4 and 5.8 in prose for (H2) (C5).
- **PressureLawsAndTaggedPacketsPartIII** (DESIGN #42514): 3.6 (Unram, diffLog, e_p, ρ_p), 3.6(c)
  route (G3), 3.6(d) with its G8 (G1).
- **EllipticCurveEnvironments** (DESIGN #43078): 1.1 (T², G_n), 4.11 ((b) good primes, (c)
  metrized theta models, δ_w).
- **EllipticCurveEnvironmentsPartII** (#42588): 2.7 (ρ_w and good
  primes), 4.14(c) (δ_w = ρ_w at good primes).
- **EllipticCurveEnvironmentsPartIII** (#42589; DESIGN #43328): 1.1(e) (|n|_w = 1 gives ρ_w = 1 on G_n ∖ 0).

On main:
- **TateShafarevichFiniteness** 3.1: through Part I 4.16(g), for G5, and as a comparison.
- **GlobalFields** 0.4, with the addition (A1) that LocalDifferentsThroughEmbeddings requests: the
  number of embeddings inducing a prime (G3).

Mathlib (pinned): `Nat.exists_prime_lt_and_le_two_mul_eventually`,
`Nat.forall_exists_prime_gt_and_modEq`, `Matrix.card_GL_field`, `Nat.exists_infinite_primes`,
`IsDedekindDomain.exists_forall_sub_mem_ideal` (G1), `Ideal.sum_ramification_inertia_eq_finrank` (G3),
`NormedField`, `IsUltrametricDist` (G2), `NumberField`, `IsGalois`, `addOrderOf`, `ZMod`,
`Polynomial`, `IsAlgClosed`, `PadicComplex`.

Tau Ceti (pinned): `WeierstrassCurve.sha` (G5, through Part I).

Additions requested: none. The filing requests none, and G1–G5 need none: each is argued from the
suppliers above.

## Consumers

No open target, design or roadmap cites this part (searched by name in every board filing and
brief, and in every roadmap on main and at the open heads). It is the last part of its family.
- SimultaneousFeasibilityOfPrices I's brief names "the catalogue of EllipticCurveTorsorPointsPartV
  §18" as a homonym, not a citation.
- A future roadmap that states the supply of (H2) (the collection's seven classes, C5) will cite
  1.1–1.3 for SeedOutput and 5.20(c) for the per-curve hypothesis.
- TateShafarevichFiniteness (main) names the manuscript's Proposition 2.24 among the objects
  outside it (its Downstream consumers). This part is that proposition's Lean form for E over ℚ.
  That roadmap is earlier and does not cite this part; G5 lands on its 3.1.

## Sources

- **OAI26TSF** (M2): OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Read from the authors' repository openai/math at commit 25d68c0, `paper.pdf`. It is
    Apache-2.0, licence class author-page, certified in `sources.toml`. It has the same key and
    file as the family's other manifests.
  - Locators, checked (C2): p. 16 (setting of §2); §2.9 and Lemma 2.18, p. 37; Definitions
    2.19–2.23, pp. 38–40; Proposition 2.24, p. 40; §30, p. 599. Printed page numbers equal page
    positions (running heads checked).
  - Used for the closing subsection only.
- **OAI26lib**: the formal library of the same repository, `lean/OAI/NumberTheory`, commit 25d68c0.
  - It is Apache-2.0, author-page, certified, and keyed by ShaFiniteness/Spec/Main.lean.
  - I read thirty-one files of ShaFiniteness through the sources service: the key,
    ShaFiniteness.lean, Assembly/Top.lean, Jets/Arena.lean, Switches.lean, Op/VPlace.lean and the
    25 other files of Spec that the filing restates.
  - The declarations of C2 are where the filing says.
  - Cited by path and declaration (C2).
- No book or paper is cited, as filed. Classical inputs come from supplier roadmaps that carry
  their own sources, and from Mathlib. No text was missing, and I wrote no references request.

## Risks

- **Ordering.** Every supplier but TateShafarevichFiniteness is unmerged:
  - EllipticCurveTorsorPoints I–IV (Parts II–IV not yet triaged);
  - LocalDifferentsThroughEmbeddings I–II;
  - EllipticCurveEnvironments I–III;
  - PressureLawsAndTaggedPackets I (#7656) and PressureLawsAndTaggedPacketsPartIII.
  This part comes last in its family.
- **Ids of Parts II–IV.** They are cited by filed number until their briefs land (C3). A
  renumbering there must be followed here.
- **Part I's brief-level clauses.** G4 and G5 use Part I 4.16(f)–(g) (its G5). If its design drops
  them, G4 falls back (stated there) and G5 must argue (g) here, from TateShafarevichFiniteness 3.1
  and the located Comparator.lean argument.
- **The headline is conditional for good.** (H2) is not proved in the tree, and the collection's
  proof routes through the Riemann hypothesis (C5). The family delivers implications, never
  finiteness of Ш outright.
- **Size of the acceptance test.** The headline needs the structures of Layer 1 on Part I's
  carriers (C9). If Part I's `Suggested.lean` keeps metrized theta models as structures with laws
  as fields, Arena and Switch are long but plain. The design must not shorten them with sorry'd
  data.
- **No general form.** The manuscript states §2.9 for abelian varieties over number fields. No
  roadmap on the board restates the collection's abelian form of the one field (searched). That
  gap is outside this target, and a later abelian roadmap would cite this part as its elliptic case.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. Every filed
  route is written from Mathlib, Tau Ceti and the cited roadmaps, so the risk is confined to the
  faithfulness of the restatement. The inequalities I recomputed (report) hold.
