# PKG-RestrictionToSynchronizedIntervalsPartIII

This package writes out the accepted design as four files in `packages/RestrictionToSynchronizedIntervalsPartIII/`: `README.md`, `Suggested.lean`, `metadata.toml` and `additions.json`. The design is `design/README.md` with `design/plan.json`. REV-DESIGN accepted it with 0 findings, four small corrections (C01–C04) and two format notes (N01, N02); all six are applied below, C04 differently. `sources.toml` needs no change, and `design/plan.json` is unchanged: its one `gaps` entry is realised as section 0.20 of this roadmap.

Nothing in the design was dropped:
- all 19 sections: 0.20, 1.1–1.7, 2.8–2.11, 3.12–3.13, 4.14–4.15 and 5.16–5.18;
- every clause, route, status line and locator;
- all 50 Check bullets of the design (51 now, one added);
- the six Examples paragraphs;
- "What the manuscripts state", Downstream consumers, Scope and ownership, Exact supplier contracts and References.

The README keeps the required order: the Summary, How to read the build, Conventions, Layers 0–5, the comparison with the manuscripts, Downstream consumers, Scope and ownership, Exact supplier contracts, References. It has 784 lines; the design had 776.

**One development since the design.** RestrictionToSynchronizedIntervals, the family's Part I, now has an accepted design on the board and stands in the merge order at line 636, above this roadmap at line 648. Its §4.12(a) defines pocket scales for the whole family. Its Downstream consumers say that this roadmap uses 4.12(a). The design defined pocket scales itself in 1.7(d) only because Part I was then outside the merge order. The duplication rule now applies: 1.7(d) cites RestrictionToSynchronizedIntervals §4.12(a), and the filed citation "Part I §12(a)" is carried again (Filed text, below).

## Headline theorems

| Headline | README | Lean | Status at the pins |
| --- | --- | --- | --- |
| The pencil inequality in a length category: if Y is torsion-free, I is a nonempty G-small type, t : I → Z_G is injective and p_i = A + t_i·B is a legal family of maps X → Y, then (#I − 1)·rank A ≤ Σ_i rank p_i and (#I − 1)·rank B ≤ Σ_i rank p_i. | 1.4(c) | — | Not statable. It lacks length categories at a scale with their objects, maps, ranks and hyperfinite products (HyperfiniteLengthCategoriesPartIII); internal types, legality, residue sums and #I (HyperfiniteLengthCategories, Part II); and Z_G with its action (VerticalFluxReduction). |
| The pencil inequality in a strict calculus: for matrices A, B and scalars c_i whose differences act injectively on the points, (N − 1)·rel(BS, X) ≤ Σ_i rel(P_iS, X), and the same for A. | 0.20(a) | — | Not statable. It lacks strict submodule calculi with points and relative values (DimensionModulesAndDefinableSubspaces). |
| The pencil inequality for linear maps: for a field K, a finite-dimensional V, any V′, linear A, B : V → V′ and pairwise distinct c_1, …, c_N, (N − 1)·rank B ≤ Σ_i rank(A + c_iB) and (N − 1)·rank A ≤ Σ_i rank(A + c_iB). | 0.20(b) | `pencil_rank_sum_direction`, `pencil_rank_sum_offset` | **Stated.** |
| Vanishing of readings: a runner into a torsion-free object that obeys the rules of reading at a depth k ready at G reads every hyperletter at depth k as 0. | 2.11 | — | Not statable. It lacks the carriers of 1.4(c), hyperletters, testable types, runners and scores. |
| Stability under every grid matrix: on a torsion-free object with a legal action of the internal integer I × I matrices, a subobject stored by the 8(depth(I) + 1) paddles and every hyperinteger scalar is stored by every such matrix, when depth(I) is ready at G. | 4.15(e)–(f) | — | Not statable. It lacks the carriers of 2.11, internally finite index types with internal integer matrices, the integer grid of a station (RestrictionSpacesOfStationsPartIII), and quotient objects with induced maps. |
| Exact length and the dial theorem: for a marquee of plain plates under the section page and a full cut U of V(1), dim reach(U, x) = res(x)·dim U at every width x, and reaches splice along x + y ≈ w; U is full when the notch maps and the paddle maps pass the cue at U and the dial holds. | 5.18(b), (d) | — | Not statable. It lacks plates, V(x), widths, Pass, the section page and restrict (RestrictionSpacesOfStations and its Parts II and III), the canopy and the integer tables (InterpolationAtRetainedPlacesPartII and Part III), and marquees. |

**What the file contains.** `Suggested.lean` states the one statable headline, 0.20(b), as two theorems with `sorry`. It needs no definition. Its module docstring names the five headlines that are not statable and what each lacks.

**What it leaves out.** Two results are statable at the pins but are not headlines, so the docstring names them and they stay targets of the README:
- the layout identities of 4.14(e) over a semiring, which use Mathlib's `PEquiv.toMatrix`;
- the urn inequality of 1.6(b) over an ordered field.

Both are classified elementary in the README. Stating 4.14(e) would take six definitions: the layout structure, low/high, run, end, flip and in. This is a change from the design's "Formal statements" bullet, which planned 4.14(e) for the Lean file. The brief allows definitions only where they make a headline statable, so the bullet now says what the file does.

**Pinned libraries searched.**
- Mathlib has no rank-sum bound for a pencil.
- Tau Ceti's `TauCeti/LinearAlgebra/Matrix/Rank/Pencil.lean` has `Matrix.rank_add_smul_le_of_infinite` and `LinearMap.finrank_range_add_smul_le_of_infinite` (lines 59 and 85): a bound rank(A + tB) ≤ p at infinitely many t holds at every t. That is another statement. It gives no bound on the sum of the ranks at N parameters in terms of rank A or rank B. It is cited as a comparison in 0.20 and under `### From Tau Ceti`.

## What was corrected or added relative to the design

- **C01 (0.20, Check "Equality").** Now "In the field calculus of K, at arity N, …". The Examples line of Layer 0 now reads "The field calculus of K, with pencils A + c_iB of N × N matrices; …".
- **C02 (Conventions, Junk values).** The design said den(b, n, d) is "positive only for n ≥ 4 and b + 20d > 0". It now says: "den(b, n, d) of 2.11 is computed in R_G, vanishes at n = 2 and n = 3, and is used only for b, n ≥ 100, where it is positive". I checked the claim that res sends non-moderate elements to 0, which REV-DESIGN could not verify: HyperfiniteLengthCategoriesPartII §2.6(b) says res sends "every other x to 0".
- **C03 (What the manuscripts state, item 1).** Now uses the review's wording: "assumes a second additive cut, inside the original one, that bounds the logarithms of the lane counts, contains log G, log b and log H, and is such that the square of each of its elements lies in the original cut. On that second cut it states …".
- **C04 (Scope and ownership, pocket scales): applied differently.** The review proposed "defined here, once for the family: RestrictionToSynchronizedIntervals … is not in the merge order". That is no longer true: Part I's accepted design is in the merge order and defines pocket scales at §4.12(a). The changes:
  - 1.7(d) now cites RestrictionToSynchronizedIntervals §4.12(a);
  - the paragraph says that pocket scales are Part I's;
  - the leaves-to list and a new `### From TauCetiRoadmap.RestrictionToSynchronizedIntervals` name §4.12(a);
  - the "Words with two meanings" row points there.
  The two definitions say the same thing, word for word in substance: 1 ≺_v(G) log H, so log H exceeds every standard power of v(G).
- **N01.**
  - *Needs:* of 2.9, 2.10 and 2.11 now list 1.3 (torsion-free Y);
  - *Needs:* of 5.17 lists RestrictionSpacesOfStationsPartII §2.7 (vx);
  - the Dependencies paragraphs of Layers 2 and 5 are changed to match.
- **N02 (4.15, Check "Counting paddles").** The menu has 24 entries. 8 have e = depth and 16 have e < depth (the 8 bit flips and their transposes). The review's suggested text, "the four matrices M_end(s) and their transposes", is itself imprecise. M_end(false) is the diagonal projector onto the indices of side false, because find(code i) = i for i of side false, so it is its own transpose. The 8 entries with e = depth are therefore 3 distinct matrices. The Check now says so.
- **Summary.**
  - The headline bullet on the pencil inequality adds its vector-space form, with the hypotheses of 0.20(b).
  - The neighbours paragraph is cut to four groups, one clause each, plus the next part (RestrictionToSynchronizedIntervalsPartIV), and points to the supplier contracts. The design listed every supplier.
- **0.20(b) in the generality of the Lean statement.**
  - V′ is any vector space, not necessarily finite-dimensional. The route gains one sentence: every A + c_iB maps into range A + range B, which is finite-dimensional, so V′ can be replaced by it.
  - N ≥ 1 is dropped. For N = 0 both sides are 0 in truncated ℕ-subtraction, and the inequality also holds with N − 1 = −1.
  - The finite-dimensionality of V is kept. It is needed: see the adversarial table.
- **0.20: a Check and a comparison added.**
  - New Check "*Distinct scalars are needed in (b)*".
  - The comparison with Tau Ceti's pencil file.
- **Formal statements (Conventions).** Rewritten to match the Lean file, as above.
- **Bare citations of the board-only suppliers** (section "Section check"). HyperfiniteLengthCategories, its Parts II and III, VerticalFluxReduction and RestrictionToSynchronizedIntervals are written `Name id`, with the name before every id and no sign, on the *Needs:* lines and in the Dependencies paragraphs. This covers 19 lines. The Conventions bullet "The family's suppliers" gained:
  - the row RestrictionToSynchronizedIntervals | §12 | §4.12;
  - the pocket-class example;
  - one sentence that states the form.
- **Wording.**
  - The DimensionModulesAndDefinableSubspaces contract said "the package adds no section to that roadmap", which is process narrative. It now says "0.20 is stated in this roadmap, as a section of its own, and belongs in §4.6 as clause (g)".
  - The Downstream bullet "Through 0.20, every later use of pencils in a strict calculus" now names DimensionModulesAndDefinableSubspaces §4.6.
  - The negation "and no other section of this roadmap" is gone from the Dependencies paragraph of 0.20.
  - The route of 1.7(a) said "a gap that is not tiny"; it now says "a difference that is not tiny".
  - A Conventions witness wrote `X^{1,2}`, which the gate counted as TeX; it now reads "X^I with I = {1, 2}".
- **Mathlib contract.** It adds `Module.finrank` and `LinearMap.range`, used by the Lean statements of 0.20(b).

## What the README could not support

- **Five suppliers exist only as accepted board designs**, not in the content repository or an open content pull request: HyperfiniteLengthCategories (ORDER 529), HyperfiniteLengthCategoriesPartII (527), HyperfiniteLengthCategoriesPartIII (530), VerticalFluxReduction (627) and RestrictionToSynchronizedIntervals (636). All stand above this roadmap (648). The content section check refuses a signed citation of them ("no roadmap has that name"), so they are cited in the bare form on the statements of dependency. RestrictionSpacesOfStationsPartII, InterpolationAtRetainedPlacesPartIII and others did the same. Prose keeps the sign. When one of them opens a content pull request, its citations can take the sign again.
- **The filed status** "proved in the collection's Lean development" is carried as filed for every theorem of 1.1–5.18. The library was read at commit 25d68c0 by the design and the review, and nobody built it.

## Notions moved down from later roadmaps

None. The design moved pocket scales down into 1.7(d). That move is undone: Part I now stands earlier in the merge order and defines them (above). Every supplier on a *Needs:* line is above line 648 of `ORDER.txt`. The later parts (IV, V, VI, VIII) are named only as consumers.

## Duplication sweep

**Removals:**
- **The definition of a pocket scale in 1.7(d).** RestrictionToSynchronizedIntervals §4.12(a) states it (board design, ORDER 636). It is now cited in 1.7(d), in Scope and ownership and in the supplier contracts. The statement of 1.7(d), testability of I →ᵢ J at a pocket scale, stays: Part I's §4.12 does not state it.

**Nothing else was removed.** The searches:
- **Pinned libraries.**
  - The Mathlib names are cited, not restated, and were checked at the pin: `PEquiv` (Mathlib/Basic/PEquiv.lean:52); `PEquiv.toMatrix`, `PEquiv.toMatrix_mul_apply` and `PEquiv.mul_toMatrix_apply` under `NonAssocSemiring`, and `PEquiv.toMatrix_symm` (Mathlib/Data/Matrix/PEquiv.lean:57, 66, 73, 84); `Nat.pow_log_le_self` and `Nat.lt_pow_succ_log_self` (Mathlib/Data/Nat/Log.lean:170, 195); `Finset.sum_range_succ` and `Finset.sum_range_succ'` (additive forms of Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean:566, 571); `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:173); `Module.IsTorsionFree` (Mathlib/Algebra/Module/Torsion/Free.lean:48).
  - Neither pinned library has a rank-sum inequality for pencils. A grep for "pencil" in Mathlib finds nothing. In Tau Ceti it finds Tate's-algorithm files and Pencil.lean (another statement, above).
- **Open pull requests and main.** `roadmaps grep -i --readme-only` over main and the 548 open heads:
  - "pocket scale", "paddle", "marquee", "urn inequality" and "turnstile|fork-ready": no match;
  - "rank…pencil": only Lefschetz pencils (ReductiveGroups in #2450, #6682, #7831 and #9332), K3 and genus-one pencils, Hermitian pencils of forms (TwistedBundlesAndHermitianPencils II–V) and Prony's matrix pencil (FastAndNonequispacedFourierTransforms §7.2). These are other objects.
- **Board packages** (board main 0485d832d). A grep for "pocket scale" finds only Part I's design and this roadmap's design. "rank sum" and "(N − 1)·rank" appear only in unrelated texts: AutomorphicSpectralTheoryPartII, QuiverRepresentationsPartII, RankZeroOneBSDPartII and SymplecticReidemeisterTorsionModSquares.

## Ownership against open work

The objects were checked against all 548 open heads (`roadmaps grep`), main and the board's packages (above). This roadmap owns:
- the leakage and rank pencil inequalities;
- torsion-free objects;
- split capacity, compression and the recovery bounds;
- the urn inequality and improvement walks;
- letters, runners, scores and the vanishing of readings;
- forks, turnstile towers, layouts and paddles;
- marquees, cursors, reaches, full cuts, cues, notches and the dial theorem.

No other roadmap or package states any of them.

0.20 belongs in DimensionModulesAndDefinableSubspaces §4.6 as clause (g). That roadmap is open pull request #7645 (0d7b62c), not on main, so 0.20 is this roadmap's own section, and it says where it belongs. `roadmaps overlaps` found no open pull request that changes this roadmap and no dropped id. The two declarations of `Suggested.lean` are in this roadmap's namespace and collide with no name a roadmap or the pins declare.

## Supplier additions

| slug | id | layer | belongs with | why here |
| --- | --- | --- | --- | --- |
| pencils-in-strict-calculi | 0.20, "Pencils in a strict calculus" | Layer 0: The pencil inequality in a strict calculus | DimensionModulesAndDefinableSubspaces §4.6, clause (g), after VerticalFluxReduction §0.15's clause (f) | DimensionModulesAndDefinableSubspaces is open content pull request #7645 (0d7b62c), not on main |

- **Step 1** (is it stated already?): no. DM §4.6 at that head has clauses (a)–(e) only. VerticalFluxReduction §0.15 places clause (f) there.
- **`additions.json`.** One record, with `supplier` = RestrictionToSynchronizedIntervalsPartIII and no unit file under `additions/`.
- **No stray gaps.** The README names no `gap:` token and no "must provide" line; the gate's `gaps` counter is 0.

## Elaboration

`lake env lean <absolute path of packages/RestrictionToSynchronizedIntervalsPartIII/Suggested.lean>` was run from the content checkout (2f154c490, pins as in `lake-manifest.json`):
- exit 0 in 8.6 s;
- exactly **2 `sorry` warnings**, at lines 63 and 73 (`pencil_rank_sum_direction`, `pencil_rank_sum_offset`), and no other message.

The header was set as the brief says:
- first line `module`, then one import, `Mathlib.LinearAlgebra.FiniteDimensional.Defs`. That is what `#min_imports` printed when the file was elaborated with `import Mathlib`;
- the `#min_imports` line was then removed and the file re-elaborated with the new header, with the same result;
- no Tau Ceti module is needed, no `set_option`, no sorry'd data.

**Binder check.** A scratch copy with `#check @pencil_rank_sum_direction` and `#check @pencil_rank_sum_offset` was elaborated once. Both print the binders `[Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V] [AddCommGroup V'] [Module K V'] (A B : V →ₗ[K] V') {N : ℕ} (c : Fin N → K)` and the hypothesis `Function.Injective c`. The conclusions are `(N - 1) * finrank K ↥B.range ≤ ∑ i, finrank K ↥(A + c i • B).range` and the same with `A.range`. These are exactly the hypotheses of README 0.20(b): a field, finite-dimensional V, any V′, pairwise distinct scalars. Nothing changed for this check: every binder is in the declarations' own signatures, and there is no `variable` block.

## Adversarial pass

One row for each statement written or changed in this package. The design report and REV-DESIGN hold computed tables for every other statement, and none of those statements changed.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.20(b), both halves (Lean and README) | 80 000 random pairs A, B of sizes ≤ 4 × 4 over 𝔽₂, 𝔽₃, 𝔽₅, 𝔽₇, N ≤ p distinct c_i (own rank routine) | 0 violations; 4 148 equalities with N > 1 | holds, sharp | none |
| 0.20(b), V′ infinite-dimensional | V = K², V′ = K[x], A(e₁) = 1, A(e₂) = x, B(e₁) = x, B(e₂) = 0, c = (0, 1, 2) | rank B = 1, rank A = 2, ranks of A, A + B, A + 2B = 2, 2, 2: 2·1 = 2 ≤ 6 and 2·2 = 4 ≤ 6 | holds; route via range A + range B | V′ any |
| 0.20(b), FiniteDimensional V needed in Lean | V = K[x] (char ≠ 2), A = id, B = projection onto constants, c = (0, 1) | `finrank` of the infinite-dimensional ranges of A and A + B is 0 (junk); left side 1·1 = 1, right side 0 + 0 | false without it, so kept | none |
| 0.20(b), N = 0 and N = 1 | truncated ℕ-subtraction; integers | N = 0: 0 ≤ 0 (Lean), −rank B ≤ 0 (README); N = 1: 0 ≤ rank(A + c₁B) | holds | N ≥ 1 dropped |
| 0.20 Check, distinct scalars (new) | V = V′ = K, A = 0, B = id, c = (0, 0) and (0, 1) | 1 > 0 + 0; 1 ≤ 0 + 1 | distinctness needed | Check added |
| 0.20 Check "Equality" (C01) | field calculus of K at arity N; N = 4 over 𝔽₇, c = (0, 1, 2, 3) | (N − 1)·N = 12, Σ ranks = 4·3 = 12 | equality as printed | label |
| 0.20 Tau Ceti comparison | Pencil.lean lines 56–60, 81–87 | hypothesis: the set of t with rank(A + tB) ≤ p is infinite; conclusion: rank(A + tB) ≤ p for every t | other statement; does not give 0.20(b) | sentence |
| 1.7(d) with Part I's definition | RestrictionToSynchronizedIntervals §4.12(a); log H = exp(v(G)); v(G) = √(log H); log H G-moderate, m = ⌈(log H)²⌉ | same condition 1 ≺_v(G) log H; pocket; not pocket (v(G)³ > log H); 2^m ≥ H^(log 2·log H) > H^c for every standard c | definitions agree; the Check still separates | definition → citation |
| den, junk values (C02) | den(100, n, 0) in R_G for n = 0, 1, 2, 3, 4, 100 | 600, 200, 0, 0, 200, 98·97·100 = 950 600 | old remark false at n = 0, 1; new remark true | wording |
| 4.15 Check, counting paddles (N02) | \|coords\| = 5: depth = ⌊log₂ 5⌋ = 2; M_end(false) = diag(1, 1, 1, 1, 0); M_end(true) has one 1 at (i₅, find(code i₅)), i₅ ≠ find(code i₅) | 3·8 = 24 entries; 8 with e = 2, giving 3 distinct matrices; 2·4·2 = 16 with e < 2 | review's "four matrices" imprecise | wording |
| N01, *Needs:* of 2.9–2.11 and 5.17 | statements: Y torsion-free (2.9, 2.10(b), 2.11); link uses vx (5.17(b)) | clone edges 2.9 → 1.3, 2.10 → 1.3, 2.11 → 1.3, 5.17 → RestrictionSpacesOfStationsPartII §2.7 present | complete lines | added |
| Manuscripts item 1 (C03) | OAI26TSF Theorem 17.15 (OAI26TSF line 23332, p. 467) | three hypotheses (a smaller cut for logs of lane counts; containing log G, log b, log H; squares in the original cut) against the item's three clauses; longest shared run now four words | same content, own words | wording |
| Summary, vector-space clause | 0.20(b) | hypotheses: finite-dimensional V, pairwise distinct scalars; both conclusions | as 0.20(b) | added |
| Conventions, bare-form sentence; the 19 rewritten lines | content clone 2f154c490 with the five board designs and seven open-PR READMEs committed; signed and bare texts; a bogus id | stated edges: signed 139 = bare 139, empty `diff`; 65 to the five board-only suppliers (10 + 19 + 32 + 3 + 1), 40 internal; HyperfiniteLengthCategoriesPartIII 3.13 on the line of 3.13 read as the supplier's 3.13, no self-edge 3.13 → 3.13; `HyperfiniteLengthCategoriesPartIII 3.97` gives exactly one `UNRESOLVED … §3.97: not in the README` | sentence true; no edge lost or gained | form only |
| `Suggested.lean` docstring | the six headlines above | hypothesis lists as in the Headline table; carriers named per supplier | agrees with README | none |

## Dependency check

On the final README, with the command of the brief:

    depcheck: 169 roadmaps, 962 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. The roadmap stands at line 648 of `ORDER.txt`. Its last suppliers are InterpolationAtRetainedPlacesPartIII (647) and RestrictionToSynchronizedIntervals (636).

## Section check

On the final README, with the command of the brief:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 0d7b62c); ExtractionOfGaussianFlags (#9330 at 33b19a5); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); InterpolationAtRetainedPlacesPartIII (#9349 at b7018da)
    sections: 0 finding(s) against 2f154c490e8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The design's signed form gave 64 `UNRESOLVED: … no roadmap has that name` lines, for the four board-only suppliers of the design. The bare form removes them.

**Clone test.** A shared clone of content main 2f154c490 got:
- the five board designs (board main 0485d832d);
- the seven open-PR READMEs from `roadmaps show`, first line dropped;
- this roadmap's three files;

all committed, each folder with a minimal `metadata.toml`.

Results of `.github/scripts/check_sections.py --roadmap RestrictionToSynchronizedIntervalsPartIII`:
- bare text: `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`;
- signed text: the same line;
- bogus id `HyperfiniteLengthCategoriesPartIII 3.97` on the line of 3.13: exactly 1 UNRESOLVED (`…README.md:464: HyperfiniteLengthCategoriesPartIII §3.97: not in the README`).

`gen_goals.Closure(...).stated_edges` gives 139 edges in both forms, and their `diff` is empty (adversarial table).

## Other checks

- **Full gate** on a scratch clone of content main 2f154c490 holding only this roadmap's three files (`gate --base 2f154c490… <clone> RestrictionToSynchronizedIntervalsPartIII`). Every counter is 0 and the gate says `OK`:
  - set_option, blob, latex, tex, prnum;
  - sorry-data, sorry-examples, residue, private-paths;
  - imports, no-imports, lean-lines, statement-hygiene, forbidden, dropped;
  - readme-ids-missing, empty-sections, round-labels, long-fences, layer-ids, target-ids;
  - depcheck, gaps, metadata, stray-files, dirty, outside-folder, source-material;
  - section-needs, section-check.

  The first run counted tex=1, for `X^{1,2}`; that witness was reworded and the gate rerun.
- **`signs --own RestrictionToSynchronizedIntervalsPartIII`:** 0 problems.
- **`roadmaps resolve`** (main 2f154c4, 548 open heads):
  - the only citations found nowhere are the five board-only suppliers, at Conventions lines 49–51 (prose, signed);
  - no Lean name is found nowhere;
  - the tool could not check Mathlib or Tau Ceti names on this host, so I grepped the pinned packages myself (Duplication sweep).
- **`sources check`:** 0 problems.
- **`metadata.toml`:** `topic = "math.NT"` and `core = true`, as for the family's other packages (number theory: linear algebra for arithmetic).

## Citations checked

One row per citation of another roadmap on the *Needs:* lines of the sections. Every section's *Needs:* line changed: by the bare form, by N01, or by 1.7(d)'s new citation. Board-only suppliers were read in their board main designs (0485d832d); open-PR suppliers at the heads named.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.20 | DimensionModulesAndDefinableSubspaces §1.1 | open PR #7645 at 0d7b62c | yes | (P0)–(P6), (P1) hom a submodule containing 1 |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.1 | open PR #7645 at 0d7b62c | yes | strictness |
| 0.20 | DimensionModulesAndDefinableSubspaces §2.4 | open PR #7645 at 0d7b62c | yes | points; (c) a subspace with no nonzero point is ⊥ |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.1 | open PR #7645 at 0d7b62c | yes | lattice of subspaces |
| 0.20 | DimensionModulesAndDefinableSubspaces §3.4 | open PR #7645 at 0d7b62c | yes | least subspace, images tA, kernels, (c) tS + Q = tS ⊔ Q |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.1 | open PR #7645 at 0d7b62c | yes | rel, (a) modularity, (b) rules of relative rank |
| 0.20 | DimensionModulesAndDefinableSubspaces §4.6 | open PR #7645 at 0d7b62c | yes | (b) rank–nullity relative to ⊥, needing only the least subspace |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | board design (ORDER 527) | yes | residue sums, linear and monotone |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.13 | board design (ORDER 527) | yes | (d) telescoping over internal predicates, exact form for F = G |
| 1.1 | HyperfiniteLengthCategoriesPartIII §2.8 | board design (ORDER 530) | yes | leakage of zones, (b) splitting and triangle inequalities |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.14 | board design (ORDER 530) | yes | subobjects as objects, quotients, (b) comparison of leakage |
| 1.1 | HyperfiniteLengthCategoriesPartIII §4.15 | board design (ORDER 530) | yes | hyperfinite products, meets as greatest lower bounds, block, single |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | board design (ORDER 527) | yes | residue sums, linear and monotone |
| 1.2 | HyperfiniteLengthCategoriesPartIII §2.8 | board design (ORDER 530) | yes | leakage of zones, (b) splitting and triangle inequalities |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.12 | board design (ORDER 530) | yes | maps, images, kernels, (c) rank–nullity |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.13 | board design (ORDER 530) | yes | (a) injective endomorphisms bijective; (c) endomorphism ring |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.14 | board design (ORDER 530) | yes | subobjects as objects, quotients, (b) comparison of leakage |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.9 | board design (ORDER 530) | yes | subobjects, dim, (c) equality from ≤ and equal dimension |
| 1.2 | HyperfiniteLengthCategoriesPartIII §4.15 | board design (ORDER 530) | yes | hyperfinite products, meets as greatest lower bounds, block, single |
| 1.2 | HyperfiniteLengthCategoriesPartIII §4.17 | board design (ORDER 530) | yes | weights, dim of products (c)–(d), (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.13 | board design (ORDER 530) | yes | (a) injective endomorphisms bijective; (c) endomorphism ring |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.14 | board design (ORDER 530) | yes | subobjects as objects, quotients, (b) comparison of leakage |
| 1.3 | HyperfiniteLengthCategoriesPartIII §4.15 | board design (ORDER 530) | yes | hyperfinite products, meets as greatest lower bounds, block, single |
| 1.3 | VerticalFluxReduction §1.1 | board design (ORDER 627) | yes | Z_G, scalar(X, a) a ring map natural in X; (b) constancy |
| 1.4 | ExtractionOfGaussianFlags §1.1 | open PR #9330 at 33b19a5 | yes | X^I, f^I, matrices of maps, entry = eval∘f∘single, target index first |
| 1.4 | HyperfiniteLengthCategoriesPartII §4.12 | board design (ORDER 527) | yes | residue sums, linear and monotone |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.12 | board design (ORDER 530) | yes | maps, images, kernels, (c) rank–nullity |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.9 | board design (ORDER 530) | yes | subobjects, dim, (c) equality from ≤ and equal dimension |
| 1.4 | HyperfiniteLengthCategoriesPartIII §4.15 | board design (ORDER 530) | yes | hyperfinite products, meets as greatest lower bounds, block, single |
| 1.4 | HyperfiniteLengthCategoriesPartIII §4.16 | board design (ORDER 530) | yes | codiagonal, copi, hyperfinite sums and joins |
| 1.4 | HyperfiniteLengthCategoriesPartIII §4.17 | board design (ORDER 530) | yes | weights, dim of products (c)–(d), (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.5 | ExtractionOfGaussianFlags §1.1 | open PR #9330 at 33b19a5 | yes | X^I, f^I, matrices of maps, entry = eval∘f∘single, target index first |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.12 | board design (ORDER 530) | yes | maps, images, kernels, (c) rank–nullity |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.14 | board design (ORDER 530) | yes | subobjects as objects, quotients, (b) comparison of leakage |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.15 | board design (ORDER 530) | yes | hyperfinite products, meets as greatest lower bounds, block, single |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.16 | board design (ORDER 530) | yes | codiagonal, copi, hyperfinite sums and joins |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.17 | board design (ORDER 530) | yes | weights, dim of products (c)–(d), (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 1.6 | HyperfiniteLengthCategories §2.5 | board design (ORDER 529) | yes | transfer and the quotation |
| 1.6 | HyperfiniteLengthCategories §3.8 | board design (ORDER 529) | yes | horizon, testable index types, probes |
| 1.6 | HyperfiniteLengthCategoriesPartII §2.7 | board design (ORDER 527) | yes | legal residue families, lifts (b), small types (d) |
| 1.6 | HyperfiniteLengthCategoriesPartII §3.8 | board design (ORDER 527) | yes | maxima (e) and legal maximisers (f) |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | board design (ORDER 527) | yes | residue sums, linear and monotone |
| 1.7 | HyperfiniteLengthCategories §2.5 | board design (ORDER 529) | yes | transfer and the quotation |
| 1.7 | HyperfiniteLengthCategories §3.6 | board design (ORDER 529) | yes | internal maps, predicates, finiteness |
| 1.7 | HyperfiniteLengthCategories §3.7 | board design (ORDER 529) | yes | hyper arithmetic, internal arrays |
| 1.7 | HyperfiniteLengthCategories §3.8 | board design (ORDER 529) | yes | horizon, testable index types, probes |
| 1.7 | HyperfiniteLengthCategoriesPartII §1.1 | board design (ORDER 527) | yes | ≼_g, ≺_g, ≤ₐ_g, =ₐ_g |
| 1.7 | HyperfiniteLengthCategoriesPartII §1.2 | board design (ORDER 527) | yes | scales, H, moderate/tiny; (e) testable iff |I|ₕ ≼_H 1 |
| 1.7 | HyperfiniteLengthCategoriesPartII §2.6 | board design (ORDER 527) | yes | R_G, val, res (res 0 off the moderate elements) |
| 1.7 | HyperfiniteLengthCategoriesPartII §2.7 | board design (ORDER 527) | yes | legal residue families, lifts (b), small types (d) |
| 1.7 | HyperfiniteLengthCategoriesPartII §3.8 | board design (ORDER 527) | yes | maxima (e) and legal maximisers (f) |
| 1.7 | HyperfiniteLengthCategoriesPartII §4.12 | board design (ORDER 527) | yes | residue sums, linear and monotone |
| 1.7 | RestrictionToSynchronizedIntervals §4.12 | board design (ORDER 636) | yes | (a) pocket scale: 1 ≺_v(G) log H |
| 2.8 | ExtractionOfGaussianFlags §1.1 | open PR #9330 at 33b19a5 | yes | X^I, f^I, matrices of maps, entry = eval∘f∘single, target index first |
| 2.8 | HyperfiniteLengthCategories §2.4 | board design (ORDER 529) | yes | internal types (hyperletters as internal versions) |
| 2.8 | HyperfiniteLengthCategories §2.5 | board design (ORDER 529) | yes | transfer and the quotation |
| 2.8 | HyperfiniteLengthCategoriesPartIII §5.18 | board design (ORDER 530) | yes | (a) rank f = 0 iff f = 0 |
| 2.10 | HyperfiniteLengthCategoriesPartII §3.8 | board design (ORDER 527) | yes | maxima (e) and legal maximisers (f) |
| 2.10 | HyperfiniteLengthCategoriesPartII §4.12 | board design (ORDER 527) | yes | residue sums, linear and monotone |
| 2.11 | HyperfiniteLengthCategoriesPartII §1.2 | board design (ORDER 527) | yes | scales, H, moderate/tiny; (e) testable iff |I|ₕ ≼_H 1 |
| 2.11 | HyperfiniteLengthCategoriesPartII §2.7 | board design (ORDER 527) | yes | legal residue families, lifts (b), small types (d) |
| 2.11 | HyperfiniteLengthCategoriesPartIII §5.18 | board design (ORDER 530) | yes | (a) rank f = 0 iff f = 0 |
| 3.12 | HyperfiniteLengthCategoriesPartII §3.8 | board design (ORDER 527) | yes | maxima (e) and legal maximisers (f) |
| 3.12 | HyperfiniteLengthCategoriesPartII §4.12 | board design (ORDER 527) | yes | residue sums, linear and monotone |
| 3.12 | HyperfiniteLengthCategoriesPartIII §3.9 | board design (ORDER 530) | yes | subobjects, dim, (c) equality from ≤ and equal dimension |
| 3.13 | HyperfiniteLengthCategories §2.5 | board design (ORDER 529) | yes | transfer and the quotation |
| 3.13 | HyperfiniteLengthCategoriesPartIII §3.13 | board design (ORDER 530) | yes | (a) injective endomorphisms bijective; (c) endomorphism ring |
| 3.13 | VerticalFluxReduction §1.1 | board design (ORDER 627) | yes | Z_G, scalar(X, a) a ring map natural in X; (b) constancy |
| 4.14 | RestrictionSpacesOfStations §1.3 | open PR #9131 at cbeab32 | yes | u-guarded matrices; 0/1 matrices with one 1 per row 0-guarded |
| 4.15 | HyperfiniteLengthCategories §2.5 | board design (ORDER 529) | yes | transfer and the quotation |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.14 | board design (ORDER 530) | yes | subobjects as objects, quotients, (b) comparison of leakage |
| 4.15 | RestrictionSpacesOfStations §1.3 | open PR #9131 at cbeab32 | yes | u-guarded matrices; 0/1 matrices with one 1 per row 0-guarded |
| 4.15 | RestrictionSpacesOfStations §1.7 | open PR #9131 at cbeab32 | yes | station parameters, G ≤ sharp, n; (c) lanes of any size, 1/n ≺ 1 |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | open PR #9230 at c369113 | yes | coords = L × arch(k) |
| 4.15 | RestrictionSpacesOfStationsPartIII §2.7 | open PR #9112 at cd41dea | yes | integer grid, gloss, scoping, grid motors with strut, grid actions |
| 5.16 | HyperfiniteLengthCategoriesPartIII §3.12 | board design (ORDER 530) | yes | maps, images, kernels, (c) rank–nullity |
| 5.16 | HyperfiniteLengthCategoriesPartIII §3.13 | board design (ORDER 530) | yes | (a) injective endomorphisms bijective; (c) endomorphism ring |
| 5.16 | HyperfiniteLengthCategoriesPartIII §4.16 | board design (ORDER 530) | yes | codiagonal, copi, hyperfinite sums and joins |
| 5.16 | HyperfiniteLengthCategoriesPartIII §4.17 | board design (ORDER 530) | yes | weights, dim of products (c)–(d), (e) D(W, ⋀U) ≤ Σ D(W, U_i) |
| 5.16 | InterpolationAtRetainedPlacesPartII §1.9 | open PR #9347 at a2333eb | yes | logUnit, base, slide, Canopy(g, W) |
| 5.16 | InterpolationAtRetainedPlacesPartIII §1.1 | open PR #9349 at b7018da | yes | (b) table(natMat d) = d·1; (c) strut(table A) = track(A) for OK A, slide(d) = track(natMat d) |
| 5.16 | RestrictionSpacesOfStations §3.13 | open PR #9131 at cbeab32 | yes | whole objects, byMap |
| 5.16 | RestrictionSpacesOfStations §5.19 | open PR #9131 at cbeab32 | yes | (a) heights as weights |
| 5.16 | RestrictionSpacesOfStationsPartII §1.4 | open PR #9230 at c369113 | yes | track, sheets, V(x), height, unit |
| 5.16 | RestrictionSpacesOfStationsPartII §2.7 | open PR #9230 at c369113 | yes | plates (plain or not), vx(x, y, A) |
| 5.16 | RestrictionSpacesOfStationsPartII §3.8 | open PR #9230 at c369113 | yes | SectionPage, clauses (2), (6), (9) |
| 5.16 | RestrictionSpacesOfStationsPartIII §2.7 | open PR #9112 at cd41dea | yes | integer grid, gloss, scoping, grid motors with strut, grid actions |
| 5.16 | VerticalFluxReduction §2.3 | board design (ORDER 627) | yes | spellings by descending arrows |
| 5.17 | InterpolationAtRetainedPlacesPartIII §1.1 | open PR #9349 at b7018da | yes | (b) table(natMat d) = d·1; (c) strut(table A) = track(A) for OK A, slide(d) = track(natMat d) |
| 5.17 | RestrictionSpacesOfStations §1.7 | open PR #9131 at cbeab32 | yes | station parameters, G ≤ sharp, n; (c) lanes of any size, 1/n ≺ 1 |
| 5.17 | RestrictionSpacesOfStationsPartII §1.1 | open PR #9230 at c369113 | yes | widths, roomy, loft |
| 5.17 | RestrictionSpacesOfStationsPartII §1.2 | open PR #9230 at c369113 | yes | mat, natMat, logSize, Pass, ≲; (c) OK bounds |
| 5.17 | RestrictionSpacesOfStationsPartII §2.7 | open PR #9230 at c369113 | yes | plates (plain or not), vx(x, y, A) |
| 5.17 | RestrictionSpacesOfStationsPartII §3.8 | open PR #9230 at c369113 | yes | SectionPage, clauses (2), (6), (9) |
| 5.18 | InterpolationAtRetainedPlacesPartII §1.9 | open PR #9347 at a2333eb | yes | logUnit, base, slide, Canopy(g, W) |
| 5.18 | RestrictionSpacesOfStationsPartII §1.1 | open PR #9230 at c369113 | yes | widths, roomy, loft |
| 5.18 | RestrictionSpacesOfStationsPartII §3.8 | open PR #9230 at c369113 | yes | SectionPage, clauses (2), (6), (9) |
| 5.18 | RestrictionSpacesOfStationsPartIII §1.3 | open PR #9112 at cd41dea | yes | (c) Pass(x, y, 1) gives vx(x, y, 1) injective |
| 5.18 | RestrictionSpacesOfStationsPartIII §2.10 | open PR #9112 at cd41dea | yes | restrict(U, x), the hull of U in V(x) |

All 99 citations name a section that exists at the copy read, and that section states what is used. The 47 supplier sections were matched to their headings mechanically. The clauses the routes use were read in full: HyperfiniteLengthCategoriesPartII §§1.2(e), 2.6(b) and 4.13(d); HyperfiniteLengthCategoriesPartIII §§4.17(e) and 5.18(a); VerticalFluxReduction §1.1(b); RestrictionSpacesOfStationsPartII §§2.7 and 3.8(2), (6), (9); RestrictionSpacesOfStationsPartIII §2.10; InterpolationAtRetainedPlacesPartIII §1.1(b)–(c) at its new head b7018da (the design read e6724e6); DimensionModulesAndDefinableSubspaces §4.6, which has clauses (a)–(e) and the sentence that (b) and (d) need only the least subspace; RestrictionToSynchronizedIntervals §4.12(a).

## Sources

- **No new source.** No `needs-references.toml`. `sources.toml` is unchanged; its `cited_for` ids all exist in the README.
- **Locators.** The README's manuscript locators are those REV-DESIGN verified: OAI26TSF §17 (p. 455), Lemma 17.11 (p. 463), Theorem 17.15 (p. 467) and its proof (pp. 468–469), Definition 17.16 and Theorem 17.17 (p. 472); OAI26BSD Definition 3.62 (p. 85). I re-read Theorem 17.15 (OAI26TSF line 23332) for C03.
- **References.** They hold only the collection: two manuscripts and the formal library.
- **New with the collection.** As far as this roadmap is concerned, these are new with it:
  - the pencil inequality for leakage and rank in a length category;
  - its strict-calculus form 0.20(a), written from the filing;
  - its vector-space form 0.20(b), which this roadmap adds and for which I found no earlier source;
  - split capacity, compression and recovery from a pencil;
  - runners, scores and the vanishing of readings;
  - forks and the tower descent, the paddle theorem;
  - marquees, the exact length of full cuts and the dial theorem.
- **Classical facts.** The README cites none to the collection. The elementary statements have complete routes, the rank calculus rests on HyperfiniteLengthCategoriesPartIII, and partial permutation matrices and torsion-free modules are cited to Mathlib by name.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope, Statuses, Owned elsewhere, Conventions paragraphs | Summary, How to read the build, Conventions (numbering, suppliers' ids, notation, statuses), Scope and ownership | reworded; the end goal of "Why it matters" opens the Summary |
| §1 meets; insertion bound | 1.1 | same |
| §2 pencils, leakage form (a)–(e), and the addition to DimensionModulesAndDefinableSubspaces §4.6 (g) | 1.2 (a)–(e); the addition as 0.20 | same; the addition moved to 0.20, a section of this roadmap that says it belongs in DimensionModulesAndDefinableSubspaces §4.6 as clause (g), that roadmap being an open pull request; 0.20(b) added beside it |
| §3 torsion-free objects | 1.3 | same |
| §4 ranks, capacity, pencil inequality, compression | 1.4 | same |
| §5 recovery bounds | 1.5 (a)–(b) | same; 1.5(c) added beside it |
| §6 sums, urn, walks | 1.6 | same |
| §7 mean values, slopes, telescoping, cardinal bounds | 1.7 | same. In (d), the filed citation "Part I §12(a): the pocket class" is `cited: RestrictionToSynchronizedIntervals §4.12(a)`: the board placed Part I's text under the name RestrictionToSynchronizedIntervals, with the family's §12 as its section 4.12. The design had stated the definition here (moved down); it is now cited as filed. The cited definition, 1 ≺_v(G) log H, is the filed one. |
| §8 letters, readings, scores | 2.8 | reworded: lettered (a)–(c) |
| §9 one compression step | 2.9 | same |
| §10 totals over shapes | 2.10 | same |
| §11 vanishing of readings | 2.11 | reworded: the constants base and width are written b_k and w_k (homonyms) |
| §12 forks | 3.12 | same |
| §13 ℤˢ-module structures and towers | 3.13 | same |
| §14 layouts | 4.14 (a)–(d) | same; 4.14(e) added beside it |
| §15 paddles; the theorem | 4.15 (a)–(e) | reworded: lettered (a)–(e); 4.15(f) added beside it |
| §16 marquees and digits | 5.16 | same |
| §17 cursors, concatenation, torsion-freeness | 5.17 | reworded: lettered (a)–(d) |
| §18 reach, exact length, cues, dial theorem | 5.18 | same |
| §19 the manuscripts | What the manuscripts state, items 1–5 | moved; reworded, with printed pages in place of build/main.tex lines (item 1 reworded again, C03) |

The filed statuses (T1; proved in the collection's Lean development, with the files and declarations named) are carried as filed. The filed end goal (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) opens the Summary in the roadmap's own words.

## Beyond the filed text

- 0.20(b), the pencil inequality for linear maps of vector spaces: the one headline stated in `Suggested.lean`. It has a Check on distinct scalars and a comparison with Tau Ceti's `TauCeti/LinearAlgebra/Matrix/Rank/Pencil.lean`.
- The general clauses 1.5(c), 4.14(e) and 4.15(f). Each stands beside the filed statement, which is said to follow from it.
- The Conventions: the numbering table, the table of the suppliers' ids (now with Part I's row), the bare-form sentence, the homonym table, the witnesses, the junk values, the statuses and the formal statements.
- Every Check, and the comparisons in 0.20 and 1.3.
- Downstream consumers, Scope and ownership, Exact supplier contracts.

## Doubts about the filed text

None about the mathematics. The design report and REV-DESIGN compared every statement of §§1–18 with the declaration its Source line names, and I changed none of them. Two observations, not doubts, carried from the design:
- §16's table clause asks strut(table A) = track(A) for every A ∈ mat. The routes here use it only for OK A.
- §17's torsion-freeness of V(x) is stated for a marquee, as the library proves it (5.17(d)).

## Suspicious text

None found in the filed text, the design, the reviews, the supplier READMEs or the source extractions read.

## Notes for the maintainer

- **Signs.** When HyperfiniteLengthCategories (and its Parts II and III), VerticalFluxReduction or RestrictionToSynchronizedIntervals opens a content pull request, its citations on the *Needs:* lines and in the Dependencies paragraphs can take the section sign again.
- **A slip of mine.** Early in this job I ran one `git fetch` in the read-only content checkout. It updated that checkout's remote-tracking refs only: HEAD (2f154c490), the work tree and `lake-manifest.json` are unchanged. Every check above reads 2f154c490.
- **Scratch clones.** The two scratch clones of content are kept in the job's scratch directory, outside the board and the content checkout.
