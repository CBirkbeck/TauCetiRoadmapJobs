# TARGET-ObstructionToMixing: triage report

**Verdict: `design`.** Name ObstructionToMixing, Base none, Owner none.

The target is Part I of a new three-part family, with Parts II (#41707) and III (#41708). No roadmap
on main, in an open pull request, on the board or in the pinned libraries owns its objects. Parts II
and III are later parts with disjoint content, not overlaps. The brief binds the design to:

- C1: keep the filed section ids;
- C2: cite the manuscript by printed numbers;
- C3: the supplier id map;
- C4: cite HLC-III's Γ-reading of CRLF-III, and file only the packing inequality as addition A1;
- C5: Mathlib first for §7;
- C6: statability of `Suggested.lean`;
- C7: homonyms;
- C8: statuses;
- G1: the stencil inequality, which needs no cube;
- G2: every medium and every separator.

No reference request: every text needed was read legally.

## What I read

- The whole filed text (`packages/ObstructionToMixing/filed.md`): 27 sections in five layers, the
  status rules, "Owned elsewhere", Notation, "Why it matters", "Known sources" and the licence note.
- The full board issues of the sibling parts, #41707 and #41708, read with `gh issue view`
  (read-only). From them I took every citation of Part I (C1). Part II's "Owned elsewhere" list
  restates none of Part I and names its locators.
- The full board issues of InterpolationAtRetainedPlaces III and V (#41810, #41812),
  RestrictionToSynchronizedIntervalsPartVIII (#42334), VerticalFluxReductionPartIII (#42193) and
  ExtractionOfGaussianFlags III–IV (#42165, #42166). A board issue search for
  "ObstructionToMixing" found these.
- The triage briefs on the board of the suppliers:
  - HyperfiniteLengthCategories (C1);
  - HyperfiniteLengthCategoriesPartII (G2, its ids);
  - HyperfiniteLengthCategoriesPartIII (C1, C4, C7, C9, G1, its §19);
  - SimultaneousArithmeticRealization (G1 and its id scheme, FT1 = §3);
  - ActivationOfProjectedProductsPartII (its id scheme, §14(e)).
- I also read the homonym notes of SimultaneousFeasibilityOfPrices, ActivationOfProjectedProducts
  III–V, ArithmeticTensorProductFormula V–VII and X, PressureLawsAndTaggedPackets VIII, X and XII,
  ControlledPermutationNetworks, RestrictionSpacesOfStationsPartV, and SamplingFromExpandingNets
  I–II.
- `ContinuousRankLatticesAndFiltrationsPartIII` at the head of #7443 (`roadmaps show`): Conventions,
  2.1, 2.2, 2.3 and the Layer 3 headings. Also the board copy of its package, whose
  `additions.json` is empty and which has no Γ-reading yet.
- ApproximateNashEquilibria 3.1 and SieveMethodsAndPrimePatterns §0.11a, both on main.

## Consolidation (step 0)

- **By library file.** For each of the 45 files behind the filed Source and Notation lines, I
  grepped every board package's `filed.md` and `target.md`. The only hits were:
  - `Geo/Shape` in SimultaneousFeasibilityOfPrices' brief, a homonym note on "shape";
  - `Housing/Ratio` in SimultaneousArithmeticRealization's brief (Up and Close, which is our
    supplier SAR §3);
  - `Apex/ACT/Knot` in SAR and APP-II (knots, our supplier APP-II §14(e)).

  No other package restates a Part I file.
- **By object.**
  - Every other ObstructionToMixing mention in the board briefs is either a homonym note (list in
    target.md, Scope) or a supplier-side citation table: HLC I–III, SAR, APP-II and
    SamplingFromExpandingNets I–II list ObstructionToMixing I–III as consumers.
  - ExtractionOfGaussianFlags III–VI have cubes of flags indexed by sets of columns. EGF IV's lattice
    form of Fano's theorem is an identity in lattices of subgroups closed under halving, not a
    packing.
  - VerticalFluxReductionPartIII's "mixing" is of slips over menus.
  - No open target or design plans boards of glyphs, cubes of scenes, the 49-slot code, shapes with
    price reciprocity, the two-register coder, the tile and score selection, or media.
- **Parts II and III.** They are filed as separate targets for the later parts, with distinct
  content, and they cite Part I. Board convention for multi-part families keeps them separate (HLC
  I–VI, SAR I–V). So: no merge.

## Duplication (step 1)

`roadmaps grep -i` (main and all open heads) for each of the following returned no match:

- `cube obstruction`, `Obstruction to mixing`, `binary idempotent`, `49 slots|49-slot`;
- `two-register`, `isotone modular valuation`;
- `Nat.ModEq.eq_of_abs_lt`, `IsIdempotentElem.isCompl`.

Three searches returned hits that are unrelated or useful:

- `tagged partition` hits only NonabsoluteIntegration (gauge integrals).
- `packing by leakage|packing lemma` hits only CompressedSensingRecovery (a covering-number packing)
  and unrelated "unpacking" lemmas.
- `Finset.dens` shows BooleanFunctionAnalysis using it, which supports C5.

TateShafarevichFiniteness (main) states Ш-finiteness as a predicate and nothing of this part.

Pinned Tau Ceti: grep for `IsSubmodular`, relative rank, modular valuation and packing found only
`TauCeti.IsSubmodular` with its users and coding-theory packings (`InformationTheory/Hamming`).
Grep for idempotents found only category-theoretic files. Pinned Mathlib has the classical
ingredients (C5, Suppliers) and no packing inequality for valuations. So: not a duplicate.

## The library (OAI26lib)

I fetched 45 files through the sources service at commit 25d68c0 (`author-page`, authors OpenAI):

- the key, `EllipticRank/FW/Stencil.lean`, into the package manifest;
- the other 44 into one scratch manifest each, by the method of the board's earlier triages.

Every file was read:

- **No sorry or axiom.** A grep for `sorry` and `axiom` gave 0 hits in each file.
- **Locators.** Every filed `File:a–b` range lies inside its file. The extraction line equals the
  file line plus 4, and I checked the point locators directly:
  - `Geo/Relative.lean:52` is `theorem relative (sam : NeedsSampling) : Goal` (extraction line 56);
  - `Production.lean:37` is `have geo := Geo.relative (fun c V => SAM.sampling c V)` (line 41);
  - `XTR/Empirical.lean:63` is `theorem empirical` (line 67).
- **Definitions.** `FW/Cube.lean` defines `Skeleton`, `Pack` and `Cube` with exactly the fields of
  filed §9: mod_n, big, sep, signal_pos, legality, fixed, sends, square, short, rough, clear,
  mist, pack (OAI26lib `FW/Cube.lean`, extraction lines 29–75).
- **The obstruction.** `FW/Stencil.lean` proves `finite_peel` as filed §12(a) (lines 17–44). It
  defines the 49 slots, encode, decode and pages (lines 51–71) and proves `pages_dim`, `read`,
  `closed`, `diagonal` and `away` (lines 73–127). Then `Cube.absurd` derives False from a cube by
  `finite_peel` with D = pages(sheet), r = signal − 20δ and e = 11δ (lines 136–155). This is
  exactly the filed route, and the source of G1.
- **The medium.** `Geo/Medium.lean` has `structure Medium`, `theorem hasMedium` and
  `def medium (p) := (hasMedium p).some` (lines 16, 33, 68). This is the source of G2.
- **The sampling route.** `Geo/Sample.lean` `regular` uses `FProb.empirical` (line 56), the
  library's own exponential-potential proof. The filing cites ApproximateNashEquilibria 3.1
  instead (C8).

The declaration names in target.md come from a scan of each file's top-level declarations.

## The manuscript (OAI26TSF)

I fetched `paper.pdf` into the package manifest. Its sha256 equals the one HLC-III's manifest
records. I also fetched `build/main.tex` into a scratch manifest. Each filed main.tex line opens
the statement the filing names: 26602, 28512, 28592, 28613, 28678, 28736, 28787, 28797, 28832 and
28909 (TEX extraction lines +4). In the PDF (OAI26TSF lines):

| Statement | Line | Printed page |
| --- | --- | --- |
| Theorem 11.23 "Design for reverse convolution" | 15722 | 315 |
| Theorem 12.9 "Obstruction to mixing" | 16847 | 338 |
| Definition 12.10 | 16895 | 339 |
| Lemma 12.12 "The obstruction for binary idempotents" | 16908 | 340 |
| Definition 12.13 "Frame of idempotents" | 16944 | 340 |
| §12.4.2 "Realizing the kernel diagram by boxes" | 16979 | 341 |
| Definition 12.14 "States and their lanes" | 17007 | 342 |
| Paragraph on widths and volumes | 17012 | 342 |
| Paragraph on the volume lost | 17038 | 342 |
| Paragraph on the convolution for a single bit | 17085 | 343 |

The running heads at lines 15681, 16813, 16862, 16907, 16958, 17006 and 17064 show the printed
page equal to the page position. Unlike other chapters, these printed numbers agree with the filing.
The filed comparisons match the text:

- Lemma 12.12's setting: a rational-linear abelian category with a faithful length in a totally
  ordered abelian group, and epimorphisms at the nodes of tagged partitions of F_2^3. Its proof goes
  through frames of idempotents and a constant function on vector–covector pairs.
- Definition 12.14's four catalyst registers of width d^0.59.
- P and B as sums over signed widths, with the dummy width 2.5c.
- The lane mass with exponent −p − 2, p = d + g.
- j = 3 at the terminal node, with the volume drop jh/2 + o(h).
- 1 + t = P′/P, 1 − u = B′/B, I = exp(c + w) and J = ⌈I(1 + t)^(p+2)/(1 − u)^d⌉.

## Checks of the filed mathematics (spot checks)

- **§1(a), (c).** All four comparisons and the three budgets follow as routed from
  N^(5·10^6) ≤ L ≤ e^N and N ≥ 2^40. For example, s^(−100000) ≤ 2^cat means 10^5·N^40 ≤ N^90·log 2.
- **§3(b)–(c).**
  - path(spec) = log 2·N^(−60) and path(cat) = log 2·N^(−110).
  - bias ≤ 2(log 2)²N^(−180) + N^(−186) ≤ 10·path(cat).
  - abs(Σx − ox) ≤ 8 log 2·N^(−60) + log 2·N^(−100) ≤ N^(−59).
- **§3(d) reciprocity.** With e = erase_i s, P(s) = P_e + x(a), B(s) = B_e − y(a),
  P(t) = P(s) + q(a)x(k) and B(t) = B(s) − y(k)/q(a). The identity
  P(t)B(s) − q(k)P(s)B(t) = x(k)·defect(e) is then algebraic in (P_e, B_e) for any chip.
- **§8(c).** 1 + (w + 47w − w)/w = 48, and 1 − w/w = 0.
- **§12(a), the general form.** rel(a ⊔ b, c) = rel(a, b ⊔ c) + rel(b, c), from CRLF-III 2.1(b),
  and antitonicity (2.1(e)) give rel(U_j, Y_i) ≤ j·e. Next, 2.1(b) and (d) give
  rel(X_i, U_j) ≥ r − j·e. Summing gives n·r − C(n, 2)·e ≤ v(D) − v(⊥). Only (V1) and (V2) are
  used, and neither val(⊥) = 0 nor modularity of L.
- **§12(c).**
  - The packing gives 4096(σ − 20δ − 4096·11δ) ≤ 49(48σ + 3δ).
  - So 1744σ ≤ (4096·45076 + 147)δ = 184631443·δ, against δ = σ/pop < σ/10^6.
  - The off-diagonal cases: for cross(x, y) = 1, decode(x)∘encode(y) = 0; for orthogonal x ≠ y it
    is ±id, so the image stays inside point(y).
- **§20(a) with ApproximateNashEquilibria 3.1.** log #J ≤ log 2 + A^47, while 2kε² = 2·A^400·A^(−94).
  The one-sided bound for f and for 1 − f gives the two-sided one, since a k-uniform x′ with k ≥ 1
  sums to 1.
- **§21(a).** #faces = 2·tests·d·4A·K = 8A^901·N^200 ≤ A^950.
- **§24.** ((N^140 + 1)·4096)^4 ≤ 2^52·N^560 ≤ N^1000 = A².
- **§25.**
  - #Space = 2^(4cat)·2^(48w)·2^(marker − w)·2^spec = lanes(blank).
  - The masses of the lights: red 2^(cat + w), blue 2^(cat + 47w), mark 2^(cat + marker) and fog
    2^(cat + spec). These equal rank(a) = 2^(cat + full).
- **§26(d), G2.** The induction uses only the medium axioms and #tapes = lanes(blank).

I found no error in the filed statements I checked. The rest are left to the design (R4).

## Suppliers and additions

- **Citations checked where they stand:**
  - ApproximateNashEquilibria 3.1 (statement and Lean name `exists_isKUniform_ge`);
  - SieveMethodsAndPrimePatterns §0.11a (Davenport, with n = 1 and H = 1 as filed);
  - the CRLF-III 2.1 clauses used by A1's route.
- **Mathlib names checked in the pin:**
  - `Nat.ModEq.eq_of_abs_lt` (`Data/Nat/ModEq.lean`);
  - `IsIdempotentElem.isCompl` and `Submodule.prodEquivOfIsCompl` (`LinearAlgebra/Projection.lean`);
  - `Real.add_one_le_exp`, `Real.abs_exp_sub_one_sub_id_le`, `one_add_mul_le_pow`;
  - `Int.card_Icc`, `Finset.dens` with `dens_le_one`, `dens_union_le` and `dens_sdiff`;
  - `Fintype.card_pi`, `Nat.card_fun`, `Finset.expect` (`Algebra/BigOperators/Expect`).
- **The filed addition to CRLF-III §2.3** has two components:
  - *The Γ-reading of the relative-rank laws.* This is HLC-III's C4, and its C9 says not to file it
    twice. Cited.
  - *The finite packing inequality.* It is not stated in CRLF-III 2.1–2.3 or 3.1–3.3, in HLC-III
    (filed §§8, 17, 19; §19(b) assumes exact kernels ordered by weights), in Mathlib, in Tau Ceti or
    in any roadmap (the searches above). Recorded as A1, with a fallback.

  The filing's wording, "with this addition, written here", allows either home. The brief prefers
  the lattice roadmap and keeps the filed text as the fallback.
- **Supplier ids** follow the id schemes those briefs fix (C3). None of HLC I–III, SAR-I or APP-II
  is in the merge order yet. CRLF-III is at position 7 and SieveMethodsAndPrimePatterns at 71;
  ApproximateNashEquilibria is on main.

## Generality

Two final targets were added beside the filed ones:

- **G1, the stencil inequality.** It holds in every length category at every scale, for subobjects
  S, P_x and Q_x with the leakage profile of §11(e), without any cube. It is what
  `FW/Stencil.lean` `Cube.absurd` proves after unpacking the cube.
- **G2.** §§26(b)–(d) and 27 hold for every medium, and §22's selection for every admissible
  separator. This also removes the two choices from `Suggested.lean`.

I considered and did not add three others:

- M2's Lemma 12.12 (exact lengths in rational abelian categories). It is a sibling statement with a
  different proof, not a generalisation.
- An algebraic-length-category form of Layer 2. Rides and the cube need hyperfinite iteration and
  legality, so G1 is the part that generalises.
- Arbitrary chip and offsets for §3. The identities are algebraic, but no consumer needs them.

## Sources and requests

The manifest has two keys, OAI26TSF and OAI26lib, both certified as `author-page` at commit 25d68c0.
They have the same keys and files as the sibling families' manifests. `sources check` reports
0 problems and the manifest text gate returns none. No text is missing, so the job writes no
`needs-references.toml`.

## Untrusted text

The filed text, the sibling issues, the briefs and the fetched files contain no instructions to the
worker. Nothing was quoted as suspicious.
