# PORT-ResolutionInPositiveCharacteristicPartVI

Port of the accepted package (REV-PKG~2 accepted, then red-team rounds 1 and 2 and their repairs
FIX-RT~1, FIX-RT~2) into `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/`.

- Branch: `roadmap/resolution-in-positive-characteristic-part-vi`, from `a89d15f` (main plus the
  worker's commit applying the six supplier additions).
- Head commit: `973b775` — "ResolutionInPositiveCharacteristicPartVI: roadmap (README, Suggested.lean,
  metadata)". It touches only the three files of the folder.

## Checks

**Build.** `lake build TauCetiRoadmap.ResolutionInPositiveCharacteristicPartVI.Suggested`:

    Build completed successfully (5862 jobs).

4 warnings, all `declaration uses 'sorry'` (lines 177, 201, 228, 249: the four theorems); nothing else.

**Gate.**

    gate ResolutionInPositiveCharacteristicPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)

(Before the commit the same gate reported only `dirty=1`, the uncommitted folder.)

**Dependency check** (`gate --depcheck … --movable`):

    depcheck: 144 roadmaps, 724 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

**Section check** (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Elaborated signatures.** I appended `#check @name` for all 13 declarations and `#min_imports` to
the file, built it once with the command above, and restored the file (verified with `cmp`). Every
elaborated type matches its README statement (4.2, 4.3, 5.4(a), 5.4(b), 3.1 and the restated
notions of the Conventions bullet *Formal statements*); no declaration has lost a binder, every
hypothesis is in its own signature, and `T` in 4.2 and in `HasSeparatedBranches` is in the universe
of the fields in play, as the *Universes* convention says. Nothing changed. `#min_imports` printed
"Imports are minimal." for the five-module header, so the header is kept as it is.

**Library names.** `roadmaps resolve` does not check names outside the roadmaps on this host, so I
checked them myself: a second temporary build imported `Mathlib` and the twelve Tau Ceti modules
named in the supplier contracts and ran `#check @name` on all 70 Mathlib and Tau Ceti names that the
README backticks. All 70 elaborate at the pins (0 errors). The file was restored afterwards.

**Citations** (`roadmaps resolve`): three leads. None is a defect:
- ResolutionInPositiveCharacteristicPartIV §1.1 (and every PartIV citation): PartIV is a board
  package, accepted, earlier in the merge order (line 522; this roadmap is line 523), and not yet a
  pull request. Its section ids (1.1–1.3, 2.1, 2.2, 3.1, 3.2, 3.4, 3.5, 5.1, 5.2, 5.4–5.6, 7.1, 7.3,
  8.1, 8.3, Layer 9) were checked against the headings of its accepted design
  (`packages/ResolutionInPositiveCharacteristicPartIV/design/README.md`). The REV-PKG~3 review of
  PartIV found the package's headings equal to the design's.
- ProfiniteCohomologyPartII §1.7, TropicalAndBerkovichArithmetic §0.33: these are this branch's
  supplier additions, present in the worktree at `a89d15f`.

## Draft pull request body

This roadmap serves two theorems that DivisorClassesOnSurfacesOverFiniteFields states given named
inputs. The first: for smooth projective schemes of dimension at most two over a finite field,
line-bundle classes span the Frobenius-fixed part of ℓ-adic `H²(1)`. The second: for abelian
varieties over global function fields, the Tate–Shafarevich group is finite and the rank and
leading-coefficient formula holds. The named input of the second is the log resolution statement of
ResolutionInPositiveCharacteristic. It is reached from here through
ResolutionInPositiveCharacteristicPartVII, which proves the emptiness of defect fields and the
potent-arc theorem stated in ResolutionInPositiveCharacteristicPartIV, and then through
ResolutionInPositiveCharacteristicPartIII and ResolutionInPositiveCharacteristicPartII. Part VI
supplies the five frame statements that Part VII's routes take from the formal library of OpenAI's
`openai/math` repository:
- a frame gap excludes strictly decreasing chains of subfields;
- frames with integral ratio can be chosen algebraic over a given subfield;
- a frame transported by a motion with trivial reduction factorises over the polynomial ring of an
  integral additive substitution;
- the data of the Cartier data of a complete coordinate basis have wound reduction;
- the frame ratio criterion holds.

To prove them, the roadmap builds ratios of frames (unitriangular matrices) over ultrametric fields
of characteristic `p` under pairs of contractive embeddings, with branch distances on Berkovich
spectra and confined subfields. It also builds additive substitutions of power series (a Frobenius
twist followed by a separable additive polynomial), with decimation and jet cancellation of formal
additive homomorphisms, and a Newton step for moving ratios of Cartier data. Six general statements
it needs are new sections of ProfiniteCohomologyPartII, AdicSpacesPartII,
TropicalAndBerkovichArithmetic, SchemeAndStackFoundations, DefectOfValuedFields and
DerivedDeRhamCohomology. `Suggested.lean` states the frame gap theorem, both forms of the
algebraic-frame theorem and the integral-ratio statement behind them. The factorisation, the
wound-reduction statement and the criterion are not statable at the pins: motions, coefficientwise
reduction of bounded series, additive substitutions, defect fields and Cartier data are all missing
there.

## Dependencies that are still pull requests

- MetricUltraproductsOfNormedRings (open pull request; cited §§1.5, 2.4, 2.5, 3.1, 3.4, 5.5 at its
  head, all present).
- ResolutionInPositiveCharacteristicPartIV is not a pull request yet: it is a board package earlier
  in the merge order, cited in every layer's Dependencies paragraph.
- Mentioned but not suppliers (no *Needs:* line names them):
  - DivisorClassesOnSurfacesOverFiniteFields (open; the end goal, Summary);
  - ResolutionInPositiveCharacteristic (open; the chain, Summary);
  - ResolutionInPositiveCharacteristicPartV (open; two ownership pointers in Scope and ownership:
    its §2.1 and its p-bases section of DerivedDeRhamCohomology by title);
  - ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristicPartIII (board
    packages; chain and ownership);
  - ResolutionInPositiveCharacteristicPartVII (open; the consumer). Its six citations of this
    roadmap, §§4.3, 5.4, 7.1, 8.4, 10.3 and 10.4, were checked at its head and all exist here.
- The supplier sections cited by id are on this branch (worker's commit `a89d15f`):
  - ProfiniteCohomologyPartII §1.7;
  - AdicSpacesPartII §R0.23;
  - TropicalAndBerkovichArithmetic §0.33;
  - SchemeAndStackFoundations §0.32;
  - DefectOfValuedFields §4.2;
  - DerivedDeRhamCohomology §0.27.

## What changed in the port

**README.md** (the package's README was already in the upstream order: Summary, How to read the
build, Conventions, Layers 1–10, Downstream consumers, Scope and ownership, Exact supplier contracts,
References; no reordering was needed):

1. *Supplier additions cited by id.* Ten *Needs:* lines cited the additions by "Supplier Layer N
   (its section on …, which this roadmap adds)". With the units applied at `a89d15f` they now read
   `Supplier §id`:
   - 1.1 → ProfiniteCohomologyPartII §1.7;
   - 2.2 → SchemeAndStackFoundations §0.32;
   - 2.3 and 5.3 → AdicSpacesPartII §§R0.5 and R0.23;
   - 3.2 and 3.3 → TropicalAndBerkovichArithmetic §0.33 in the existing list;
   - 4.2 and 4.3 → TropicalAndBerkovichArithmetic §0.33 and DerivedDeRhamCohomology §0.27;
   - 5.4 → DefectOfValuedFields §§4.1 and 4.2 and DerivedDeRhamCohomology §0.27;
   - 9.2 → DerivedDeRhamCohomology §0.27.
2. *Process text removed.* The Conventions bullet "Sections added to suppliers" is deleted. It said
   the *Needs:* lines cite the additions by layer and title, which is now false, and it narrated the
   package. In `## Exact supplier contracts` the six phrases "a section at the end of Layer N" are
   dropped, since they go stale as the suppliers grow. Each contract still names the section's id
   and title and says what is used, and I checked each one against the unit as applied: all six
   agree.
3. *Summary.*
   - The end goal is now the subject of the first sentence ("The end goals of this roadmap are two
     theorems that … DivisorClassesOnSurfacesOverFiniteFields states …").
   - "derives from the second the named input" now reads "derives from the potent-arc theorem". The
     earlier sentence had just used "the second" for the second end goal, so the phrase was
     ambiguous; the Downstream consumers section says the same.
   - The two named statements of PartIV are named, as Downstream consumers names them.
   - The four headline bullets are shortened to bring the overview from about 700 to about 620
     words (code tokens included).
   - The *Cartier data* bullet now gives its standing hypotheses (`Z` complete, algebraically closed,
     ultrametric of characteristic `p`, with a defect field and a complete coordinate basis). It
     drops "based at", the phrase red-team round 2 F01 identified as source wording, and the degree
     clause states its two conditions, as 10.4(c) has them.
   - No claim is added.
4. *Remarks of REV-PKG~2 applied.*
   - N02: the route of 3.1 now cites "OAI26lib, RT/CompletedClosure.lean: norm_eq_one". I confirmed
     the declaration in the cached file (OAI26lib RT/CompletedClosure.lean line 70: `theorem
     norm_eq_one`, the norm of a nonzero algebraic element over a trivially normed base).
   - N03: the Dependencies paragraphs now say that the Check of 3.3 uses
     TropicalAndBerkovichArithmetic §0.11 and the Checks of 10.3 use
     ResolutionInPositiveCharacteristicPartIV §7.1.
   - C01 (9.2 taking the extension of a motion from 9.3) and N01 (files no section cites) had been
     applied already in FIX-RT~1/FIX-RT~2 (9.1(c); the split sentence in [OAI26lib]).
5. *Comparison added.* In 3.2 one sentence says that over a complete nonarchimedean field and in one
   variable, the Gauss point over the norm point restricts on polynomials to the Gauss point
   `ζ(0, 1)` of TropicalAndBerkovichArithmetic §1.1. The TropicalAndBerkovichArithmetic contract now
   has a line for §1.1, marked as a comparison. The duplication sweep found that §1.1 (one variable,
   over a complete field, `ζ(a, r)`) is a special case of 3.2's Gauss point over a point of the
   spectrum of a seminormed ring. It is not a duplicate. The comparison makes the relation visible
   and heads off a duplication remark.
6. *Small accuracy fixes.*
   - The layer guide said Layer 2 is about tensor products "of complete fields". 2.3 is about
     complete algebras over a complete field, and the guide now says so.
   - The guide opens "The ten layers below build up as follows."
   - The [Stacks] reference says where it is used (SchemeAndStackFoundations §0.32, on which 2.2
     rests). No section of this README cites Stacks directly.
   - Some contract and guide lines were rewrapped.

**Suggested.lean**: unchanged from the package. It already has the required form:
- the module docstring "…: target signatures", which names 8.4, 10.3 and 10.4 as not statable and
  says which carriers are missing;
- four headline theorems with `sorry` (4.2, 4.3, 5.4(a), 5.4(b));
- the restated definitions they need, with real bodies on native carriers;
- no sorried data, no `set_option`, no `example`;
- Layer section comments in README order;
- a minimal header.

**metadata.toml**: unchanged, `topic = "math.AG"`, `core = true`. Algebraic geometry is a core area,
and the format is the same as main's folders, e.g. DefectOfValuedFields.

## Moved from the Lean to the README

Nothing. The file states only headline theorems and the definitions they need. None of its 13
declarations is padding (the review's one-tactic probe closed none of the four theorems).

## Supplier replacements and duplication removals

- *Replacements:* none new. The package already cites its suppliers, and the restated notions in
  `Suggested.lean` stay because a roadmap file cannot import another roadmap. I grepped the pinned
  Tau Ceti: it has `TauCeti.IsPBasis`, `TauCeti.IsPIndependent` and `TauCeti.pMonomial`, but no
  distortion, p-spanning predicate, frame norm, frame action or wound reduction. The README's
  generality for p-spanning, which need not be p-independent (5.4(a)), is not expressible with
  `TauCeti.IsPBasis`.
- *Duplication sweep*, by object, over main and the 515 open roadmap pull requests (`roadmaps grep`,
  README text). Searched objects:
  - additive substitutions, twisted maps, Gauss points, branch distances, separated branches;
  - polynomial translation ratios, formal additive homomorphisms, decimation;
  - Tate subrings, confinement, jet cancellation, moving ratios, frame gaps;
  - superdiagonal quotients, idempotents of completed tensor products, "through distance";
  - approximate additive relations, the Newton step, contractive pushouts;
  - realisation of spectral points, perturbation bounds, frame ratios.

  The hits are ResolutionInPositiveCharacteristicPartVII, citing this roadmap; ClassicalArithmeticCompletion §2.10 and
  AdditivePolynomialsAndWoundUnipotentGroups §1.6, comparisons already listed;
  TropicalAndBerkovichArithmetic §1.1, special case, comparison added above; and unrelated uses of
  the same words (Newton methods in numerical analysis, perturbation bounds for matrices, "polynomial
  translation" in Lie theory and Habiro rings, "moving rational curve", "through distance functions",
  Gauss points of adic spaces). Nothing is deleted, so Scope and ownership records no new removal.
- *Ownership against open work:* the closest roadmaps of the overlap report were checked:
  - ResolutionInPositiveCharacteristicPartVII consumes this roadmap and does not restate its
    sections.
  - MetricUltraproductsOfNormedRings owns the distortion of a finite p-basis (§6.5) beside
    ResolutionInPositiveCharacteristicPartIV §3.1; this roadmap uses that roadmap's §§1.5–5.5 only
    in the route of 4.1.
  - ResolutionInPositiveCharacteristicPartV owns the Cartier frames of an algebra and the p-bases of
    local rings, as Scope and ownership says.
  - CompactOperators shares only vocabulary.

## Unresolved

1. *PartIV on the *Needs:* lines.* The package lists the sections of
   ResolutionInPositiveCharacteristicPartIV in each layer's Dependencies paragraph, not on the
   *Needs:* lines (REV-PKG~2 C04, settled as not actionable). I kept that decision and tested it: in
   a scratch copy with `ResolutionInPositiveCharacteristicPartIV §1.2` on the *Needs:* line of 1.2,
   the section check reports `UNRESOLVED: … ResolutionInPositiveCharacteristicPartIV §1.2: no roadmap
   has that name`. Once PartIV is a pull request or on main, its sections can move onto the *Needs:*
   lines. The Dependencies paragraphs already give the ids section by section.
2. *Two adders of one id* (overlap report): the second to merge renumbers its addition and its
   citations.
   - AdicSpacesPartII §R0.23 is also added by #4629.
   - SchemeAndStackFoundations §0.32 is also added by #4629, #7685, #7690, #7710 and #8268, and by
     the packages RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII,
     ResolutionInPositiveCharacteristic and TwistedBundlesAndHermitianPencilsPartV.
   - DerivedDeRhamCohomology §0.27 is also added by #7897 (ResolutionInPositiveCharacteristicPartV),
     #9143 (ResolutionInPositiveCharacteristicPartVII) and their packages.

   This README cites these ids in the *Needs:* lines of 2.2, 2.3, 4.2, 4.3, 5.3, 5.4 and 9.2, in
   routes, in the Dependencies paragraphs and in the contracts. A renumbering here means editing
   those occurrences.
3. *Questions REV-PKG~2 left for the human reviewers* (unchanged by the port):
   - licence: the four theorem names of `Suggested.lean` are those of OAI26lib declarations,
     Apache-2.0 with an unfilled copyright placeholder;
   - order: PartIV is still only on the board.
4. The Summary is about 620 words counting code tokens, a little above the guideline of about 500 for
   a long roadmap. Each of the four headline bullets carries its hypotheses, which is what the length
   buys.

## Supplier citations of the changed sections

Each row is a *Needs:* citation the port rewrote. I read the cited section at `a89d15f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII §1.7 | yes, at the end of Layer 1 | yes | `(gh)_ij − g_ij − h_ij ∈ S` for `j − i ≤ d`, subgroup `G_d(S)`, for `S·S ⊆ S` |
| 2.2 | SchemeAndStackFoundations §0.32 | yes, at the end of Layer 0 | yes | every idempotent of `S ⊗_K T` lies in `S_s ⊗_K T`, any field |
| 2.3 | AdicSpacesPartII §§R0.5 and R0.23 | yes | yes | R0.23(d): a norm over a complete `K`, trivially valued allowed |
| 3.2 | TropicalAndBerkovichArithmetic §0.33 | yes, at the end of Layer 0 | yes | (c): surjectivity onto the fibre product when `‖n·1‖ ≤ 1` |
| 3.3 | TropicalAndBerkovichArithmetic §§0.25 and 0.33 | yes | yes | §0.33(b): isometric dense map characterises the pushout |
| 4.2 | TropicalAndBerkovichArithmetic §0.33 | yes | yes | (a): pushout of two copies of `M` over `H` |
| 4.2 | DerivedDeRhamCohomology §0.27 | yes, at the end of Layer 0 | yes | (a): unique ring map into power series with given constant term and values on a p-basis |
| 4.3 | TropicalAndBerkovichArithmetic §0.33; DerivedDeRhamCohomology §0.27 | yes | yes | as for 4.2 |
| 5.3 | AdicSpacesPartII §§R0.5 and R0.23 | yes | yes | R0.23(a) projection lemma; (b) cross norm |
| 5.4 | DefectOfValuedFields §§4.1 and 4.2 | yes | yes | §4.2: the closure of a subfield separably closed in a henselian field is separably closed |
| 5.4 | DerivedDeRhamCohomology §0.27 | yes | yes | (c): a finite p-basis p-independent in an algebraic extension is a p-basis there |
| 9.2 | DerivedDeRhamCohomology §0.27 | yes | yes | (a) |

## Adversarial mathematics pass

Every section was re-read and instantiated. No statement was found false; the only changes are
those listed above.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 product formula | `i = j`; `i > j`; `S = ℤ ⊆ ℚ`, `d = 1`, `g = h = e₀₁(½)e₁₂(½)` | `1 − 2 = −1 ∈ S`; `0`; `g₀₂ = ¼`, `(gh)₀₁ = 1`, `(gh)₀₂ = ¼ + ¼ + ¼ = ¾`, `(gh)₀₂ − g₀₂ − h₀₂ = ¼ ∉ ℤ` at distance `2 = d + 1` | true; Check true | none |
| 1.2 successive approximation | `ℚ_p` over `ℤ[1/p]`; `ℤ ⊆ ℚ_p`, `g = e₀₁(p⁻¹)` | `ℤ[1/p]` dense (ℤ dense in `ℤ_p`); `‖e₀₁(c − x)‖ = max(1, ‖c − x‖) = 1`; `‖p⁻¹ − m‖_p = p` for all `m ∈ ℤ` | true; Checks true | none |
| 2.1(a) value | `R = ℤ`, `p`-adic; points `|·|_p^s` | `x(n) ≤ |n|_p` forces `s ≥ 1` or kernel `pℤ`; trivial value `1 > p⁻¹` at `p` excluded; `inf ‖pⁿ‖^(1/n) = p⁻¹` at `s = 1` | true | none |
| 2.1 seminormed Check | `ℚ ⊆ ℚ_p`, `z = a ⊗ 1 − 1 ⊗ a` | `z = (a − a_m) ⊗ 1 − 1 ⊗ (a − a_m)`, `|z|_π ≤ |a − a_m|_p → 0`, `z ≠ 0` | not a norm; every point kills `z` | none |
| 2.2 | `𝔽_(p²) ⊗_(𝔽_p) 𝔽_(p²)`; `K(t^(1/p)) ⊗_K K(t^(1/p))` | pure idempotent `x ⊗ y ≠ 0` forces `x = c`, `y = c⁻¹`, so `1 ⊗ 1`; nontrivial ones have `r = 2`; `S[X]/((X − t^(1/p))^p)` local | true | none |
| 2.3 | `S = T = K` into `K × K`; `L ⊗_K L`, `L/K` finite separable | diagonal isometric, not dense, `(1, 0)` not hit; finite-dimensional tensor product already complete | dense image needed; true | none |
| 3.1(a), (b) | `ℚ_p(√p)/ℚ_p`, `p` odd; `𝔽_p((t))(t^(1/p))` | `σ(g)/τ(g) = e₀₁(2/√p)`, norm `|2|·p^(1/2) = p^(1/2)`; for `e₀₁(√p)`: `max(1, p^(−1/2)) = 1`; one embedding in the inseparable case | true; separability needed | locator named (N02) |
| 3.1(b) descent | `‖σ(l(g))/l(g)‖` | `≤ max(‖σ(l(g))/ι(z)‖, ‖ι(z)/l(g)‖) = d < Δ` by the ultrametric frame-norm inequality `‖gh‖ ≤ max(‖g‖, ‖h‖)` | true | none |
| 3.2 | `D = C`, `α = β`; Gauss point at `X`; `R = K` a complete field, one variable | `μ = ‖1‖ = 1`; `γ(x)(X) = x(1) = 1` versus `0` at the origin; `γ(|·|)(Σ a_ν X^ν) = max |a_ν| = ζ(0, 1)` | true | comparison sentence added |
| 3.3 | `H = C = D`, `R = C` | `M(C)` one point, `m = 0`; route: `f′(e) = Σ f(j t_k)f(j b_k) = f(e)` when `f(j t_k) = f(i t_k)` | true | Check-only citation marked (N03) |
| 4.1 | `n ≤ 1` | every frame `1`, norm `1 ≠ δ > 1` | vacuously a bound | none |
| 4.2 | `H = M`; `n ≤ 1` | maps agreeing on `M` are equal, ratio `1`; `U_0`, `U_1` trivial | true | none |
| 4.3 | `n ≤ 1` | ratio `1 < Δ`; the `[D : C_i]` embeddings over complete `C_i` are isometric, so all equal, `C_i = D` | chain constant | none |
| 5.1 | empty family; `n = 0`; (a) root of `T^(p^n) + Σ G_i(1)T^(r_i) − c` | `u = c` gives `‖y − c‖ ≤ 1`; `r_i = 0`, `G_i(0) = G_i(u)`, so `G_i = 0`; `u = s^(p^n)`: `c − Σ s^(r_i)G_i(1) = u` | true | none |
| 5.2 | `K = M` | consistent with ResolutionInPositiveCharacteristicPartIV §5.6(a) | true | none |
| 5.3 | `K = M`; `ε = 1` (review's `𝔽₂` example) | `a = g`; `‖c − a_n‖ = ‖t‖^(−1/2^(n+1)) → 1` from above | `ε > 1` needed | none |
| 5.4 | `g` algebraic; `H = 𝔽_p(t)`, `L = 𝔽_p(t^(1/p))` | `g′ = g`; `L^p(t) = 𝔽_p(t) ≠ L` | true | none |
| 6.1 `α_A(y_A) = T^q` | `A = (1, X)`; `A = (0, X + X^p)`; general | `y_A = T^p`, `α_A(y_A) = T^p`; `y = Σ (−1)^i T^(p^i)`, `y + y^p = T`; `Σ b_k^q c(T)^(qk) = (c⁻¹(c(T)))^q = T^q` | true | none |
| 6.1(c) order | `K = 𝔽_p(t)`, `A = (0, X + tX^p)`, `B = (1, X)` | `A·B = (1, X + t^pX^p)`, `α_B(α_A(T)) = T + t^pT^p`; `B·A = (1, X + tX^p)`, `α_(B·A)(T) = T + tT^p` | composite order pinned | none |
| 6.1(d) | `A = (1, X)`, `λ(t^i) = 0` for `0 < i < p` | `P(t) = P(t^(p−1)) = 0`, `P(t^p) = t` | semilinear, not multiplicative | none |
| 6.2 | `‖a_m‖ = 1 − 1/(m + 2)`; `c = X + tX^p`; `A = (1, X)`, `C(t)`; perfect `K` | `‖f‖ = 1`, `red f = 0`, `f ∉ T_id`; `deg c̄ = 1 ≠ p`; `‖C(t^p)‖ = ‖t‖^p`; `‖π(C(a))‖ = ‖a‖^(1/p) > ‖a‖` | true; hypotheses needed | none |
| 7.1 | `e₀₁(T + T^p)`; `e₀₁(T²)`, `p` odd; `Σ T^m`; `Λ` | additive; ratio `e₀₁(2TS + S²)`; `u′ = Σ mT^(m−1)` infinite; `J(p, 2, 𝔽_p, 2) = 8`, `Λ = p⁸`; `ρ = 1`: `J = 8p²` | true | none |
| 7.2 | `e₀₁(T²)`, `p` odd; `e₀₁(T + T^p)`, `t = 1` | `s = p^t − 2 > N`, `dec_t = 1`, `H = v`; `dec_1 = e₀₁(T)`, `v = e₀₁(T^p)e₀₁(T)`, `deg H = 1 ≤ p` | true | none |
| 7.3 | `e₀₁(T^p)` over `𝔽_p`, `m = 1`, `m = p` | `T² ∣ T^p`; twist `1`, `E = 1`, `H = v`, weighted degree `p ≤ p`, `1 ≤ J = 4p` | true | none |
| 7.4 | `v = 1`, `A` identity | `B` identity, `deg c_B = 1 ≤ Λ` | true | none |
| 7.5 | `z = Σ (−1)^i T^(p^i)`; `z = Σ T^m` | `z(T + S) − z(T) = z(S)`, `z + z^p = T`, `A = (0, X + X^p)`; `(1 − T)z = 1` with non-polynomial translation difference | true; hypothesis needed | none |
| 8.1 | `B = 𝔽_p[c]`, `I = (c)`, `y = Σ c^(p^i)X^(p^i)`; `y′ = Σ X^(p^i)` | `y = cX + y^p`, all coefficients in `I`; `y′ = X + y′^p`, coefficients `1 ∉ I` | true; hypothesis needed | none |
| 8.2 | `z = C(a)`, `‖a‖ > 1`; polynomial `z`; `τ(s) = C(s) + T` | `−a + a^(1−p)a^p = 0`, `‖P_1‖ = ‖a‖^(1−p) < 1`; `‖j(T)‖ = 1` moves the residue | true | none |
| 8.3 | `z ∈ P_A` | `B = A`, `d = z` | true | none |
| 8.4 | `τ = C`, `c = 0` | `f = C(g)`, `‖C(g)/C(g)‖ = 1`, `red 1 = 1` additive | true | none |
| 9.1 | perfect `K`, `A = (0, X + X^p)`; `β = ι_*`; `σ: s ↦ s^p` on `𝔽_p(s)((t))` | `y_A = T − y_A^p` lies in any closed subring with `y_A^p`; not an integral Tate series; distance `0`; `C(s) ∉` image of `φ^` | true | none |
| 9.1(c) uniqueness | ring map `F` with `F∘C = φ`, `F(T) = T` | `F(f) − φ^(f) = T^n(F(f_n) − φ^(f_n))` for all `n` | true for any ring map | none |
| 9.2, 9.3 | constant motion; `T ↦ T + T²` | `β = ι_*`, `χ = C`, `Y′ = C(Y)`, `c_0 = 0`; agrees on constants, not at `T` | true | none |
| 10.1, 10.2 | `(identity, C, 1)`; `A′ = A`, `e = 1` | `red 1 = 1`, `dist(C, C) = 0`; hypothesis `red(v)⁻¹` over `P_Ā` | true | none |
| 10.3 | p-degree `0` | no defect field (ResolutionInPositiveCharacteristicPartIV §7.1, Checks) | content for `n ≥ 1` | Check-only citation marked (N03) |
| 10.4 | `τ = C`, `A` identity, `f = C(g)` | `v = 1`, `w′ = C∘w̄`, `B` identity, `deg c_B = 1 ≤ Λ` | true | none |
| `frameNorm` (Lean) | `n ≤ 1`; `n = 2`, `g = e₀₁(c)` | empty `⨆` is `0`, so `max 1 0 = 1`; `max(1, ‖c‖^(1/1))` | matches the README formula | none |
| `hHsep` (Lean, 4.2) | `z` transcendental over `H` | `minpoly = 0`, not separable, no condition | matches "separable over `H`" | none |

## Filed text

| filed section | where in the roadmap | row |
|---|---|---|
| Scope, statuses, conventions, notation | Summary; Conventions | reworded (as in the package; the port rewrote the Summary's opening sentence without changing its content) |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | moved |
| §1 (definitions, (i)) | 1.1 | reworded |
| §1(ii) | 1.2 | same |
| §1 Needs: addition to PCII §1.3 | ProfiniteCohomologyPartII §1.7, cited by id on the *Needs:* line of 1.1 | moved (new section at the end of its Layer 1) |
| §2(a)–(c), (i) | cited: AdicSpacesPartII §§R0.5, R0.18 and R0.23; Tau Ceti `TauCeti.Huber.BanachModule.isNonarchimedean_productSeminorm` | cited: ultrametricity is Tau Ceti's over every ring; the cross norm and the isometry over every nonarchimedean field, and definiteness over a complete one, are AdicSpacesPartII §R0.23 |
| §2(ii) | cited: TropicalAndBerkovichArithmetic §§0.16 and 0.33 | cited |
| §2(iii) | 2.1; cited: TropicalAndBerkovichArithmetic §§0.1, 0.7, 0.8 and 0.25 | reworded |
| §2(iv), first clause | 2.2, with SchemeAndStackFoundations §0.32 | reworded |
| §2(iv), second clause | 2.3 | same |
| §2 Needs: additions to ASII §R0.18 and SSF §0.7 | AdicSpacesPartII §R0.23; SchemeAndStackFoundations §0.32 | moved (new sections at the ends of those layers) |
| §2 Needs: addition to TBA §0.16 | TropicalAndBerkovichArithmetic §0.33 | moved; its spectrum clause (c) corrected: F01 (REV-PKG-ResolutionInPositiveCharacteristicPartVI). Filed: "its spectrum is that of the ℓ¹ completed tensor product …, so the surjectivity onto the fibre product of spectra holds for it". Now: the points of the spectrum are ultrametric and it maps onto the fibre product of the ultrametric points; it is the ℓ¹ spectrum, onto the whole fibre product, when `‖n·1‖ ≤ 1` in one factor |
| §3 | 3.1, 3.2, 3.3 | reworded (3.1's locator now names `norm_eq_one`) |
| §4 | 4.1, 4.2 | reworded; "Part II's addition to DerivedDeRhamCohomology §0.23 (d)" carried as DerivedDeRhamCohomology §0.27(a) (as in the package) |
| §5 | 4.3 | same |
| §6 | 5.1, 5.2 | reworded |
| §7(i) | 5.3 | same |
| §7(ii), (iii) | 5.4(a), (b) | same; "Part II's addition (f)" carried as DerivedDeRhamCohomology §0.27(c) |
| §7 Needs: DVF §4.1 and an addition there | DefectOfValuedFields §§4.1 and 4.2 | moved |
| §8 | 6.1, 6.2 | reworded |
| §9 | 7.1, 7.2, 7.3 | reworded |
| §10 | 7.4, 7.5 | same |
| §11 | 8.1, 8.2, 8.3 | reworded |
| §12 | 8.4 | same |
| §13 | 9.1, 9.2, 9.3 | reworded; "Part II's addition (d)" carried as DerivedDeRhamCohomology §0.27(a); 9.3 keeps the filed scale hypothesis |
| §14 | 10.1, 10.2 | reworded (the filed "Cartier frame" is Cartier data) |
| §15 | 10.3 | same |
| §16 | 10.4 | same |
| Not in this entry | Scope and ownership | reworded |
| Why it matters (end goal) | Summary, first paragraph; draft pull request body | reworded: the two end goals of DivisorClassesOnSurfacesOverFiniteFields and the chain through Parts VII, III and II to ResolutionInPositiveCharacteristic |

Citations of other roadmaps are carried as filed. The filed MUNR §§3, 4, 8 are MetricUltraproductsOfNormedRings §§1.5, 2.4, 2.5, 3.1, 3.4 and 5.5 under that roadmap's present numbering, and the ids of ResolutionInPositiveCharacteristicPartIV follow its design, as in the package. The filed "Part II's addition to DerivedDeRhamCohomology §0.23" is carried by this roadmap's own addition, DerivedDeRhamCohomology §0.27, as in the package. ResolutionInPositiveCharacteristicPartII is a board package with no such section that this roadmap could cite.

## Beyond the filed text

- The comparison of 3.2's Gauss point with TropicalAndBerkovichArithmetic §1.1, and its contract line.
- The Check-only citations in the Dependencies paragraphs of Layers 3 and 10.
- The *Cartier data* bullet of the Summary states its standing hypotheses; the opening sentence of the
  layer guide.
- Everything the package added beyond the filed text (its report lists it) is unchanged.

## Doubts about the filed text

- None new. The package's one doubt stands: 9.3 (filed §13(iii)) assumes that the extension of `χ`
  preserves scales, its route does not use that, and the README says so while keeping the hypothesis.

## Untrusted text

Nothing in the package, its reports, the other roadmaps or the cached source files asked for any
action outside this job. No source was fetched; the one locator checked (`norm_eq_one`) was read in
the worker's cache of OAI26lib at commit 25d68c0.


Pull request: #9165 (roadmap/resolution-in-positive-characteristic-part-vi at 973b775)
