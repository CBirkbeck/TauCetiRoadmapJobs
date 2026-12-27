Verdict: part-ii
Name: CoherentArithmeticCategoriesPartV
Base: CoherentArithmeticCategories
Owner: none

## Scope

The roadmap is **"CoherentArithmeticCategories, Part V: the free extension of a chart to subquotients,
the realization of systems of admissible and tight arrows by categories with chosen subobjects, frame
models and ports, and the envelope of a lawful monoidal chart in a strict coherent arithmetic
category"**. It is the last part of a five-part family:

- Part I, CoherentArithmeticCategories (board target #45712, triage submitted, no brief on the
  board's main yet): the definition, rank and degree, strictification.
- Part II, CoherentArithmeticCategoriesPartII (design #47258; brief at
  `packages/CoherentArithmeticCategoriesPartII/target.md`): the degree calculus.
- Parts III and IV (#45714, #45715, claimed, no brief yet): forms and lines; charts.

The filed text (`packages/CoherentArithmeticCategoriesPartV/filed.md`) is the specification. The
report (`reports/TARGET-CoherentArithmeticCategoriesPartV.md`) records the searches, the supplier
checks and the check of the filed mathematics. This brief follows the conventions of the Part II
brief wherever the two parts meet.

**Why `part-ii`.** The filing calls itself Part V of CoherentArithmeticCategories and continues it in
its own direction. Part IV defines charts over an additive category with cuts G. This part goes from
a chart back to a coherent arithmetic category of Part I (1.2), using Part I's strictification and
Part II's degree calculus. It restates nothing of Parts I, II and IV. The board's convention for the
later parts of a filed family is a Part II roadmap on the first part, as in the triage of Part II.
The name is the filed one.

**Not a duplicate.** Nothing on main, in the open roadmap pull requests, on the board or in the
pinned Mathlib and Tau Ceti constructs a category of bundles with a degree from degrees given on the
subobjects of the objects of frames. Nothing there states the free extension of such degrees to
subquotients, or realizes a system of admissible and tight arrows by an additive category with
chosen subobjects (report, "Searches"). The nearest objects are other objects. They are comparisons
only:

- UniversalAbelianTensorFactorizations (open PR #6766), §0.2: Freyd's free abelian hull of an
  additive category, for all additive functors. TensorAbelianEnvelopesPartIV's brief already compares
  it with the envelope this part imports.
- BicategoriesOfRelations, DoubleCategoriesOfRelations, LogicFibrations (open PRs #3574–#3576):
  regular categories in Mathlib's sense (`CategoryTheory.Regular`, with finite limits), relations and
  Frobenius reciprocity. The categories with covers of filed §2 are preadditive and have only weak
  pullbacks (P6).
- LocallyAnalyticDistributions §0.0 (main): left hearts of quasi-abelian categories.
  DeligneAbelianEnvelopesAndTensorIdeals (open PR #6828): Deligne's abelian envelopes.
- SlopesOfHermitianVectorBundles §§1.2, 1.5 (main, inside RiemannHypothesisForDirichletLFunctions):
  the Hermitian model, where the degrees of sub-bundles are given. The filing names it.
- Tau Ceti's `mod C` with the Freyd–Auslander criterion `TauCeti.hasWeakKernels_iff_isClosedUnderKernels`
  (TauCeti/CategoryTheory/FinitelyPresentedFunctor/WeakKernels.lean): the route of M3's proof of
  Proposition 5.32, through finitely presented functors and a Serre quotient. The filing takes
  another route, through sieves and simulation (N3).

**Not a merge.** No open target or design plans this theory.

- Parts I, II and IV are suppliers. Part III neither cites this part nor is cited by it. Parts I–IV
  name (4.8) only as the family's headline. Part I's prose points forward to (4.3)(c) (C4).
- TensorAbelianEnvelopesPartIV (#47209), TensorAbelianEnvelopesPartIII (#47197),
  AbelianCategoriesWithLengthPartIII (#46934) and SlopeLawsAndMaximisersPartII (#47117) are suppliers.
  Their briefs list this part as a consumer by the ids used here.
- TensorCompatibleDegreeExtensions (#46285, #46373) plans carpets: rank lattices with a degree and an
  action of the objects of a strict symmetric monoidal additive category. That is another object. Its
  scope announces a later part, not yet filed, on "slices, simulation and the realization of a ready
  carpet". In the collection's Lean that realization takes this part's envelope theorem as an input
  (Join/Part06.lean: `Join.Carpet.RealizationTheory` is applied to `Join.Envelope.Available`). So that
  part is a consumer, not a second owner (R5).
- PositivePrimitiveCategoriesOfDiagrams (#46074) shares a supplier (TensorAbelianEnvelopesPartIV), not
  an object.

**What this part owns.** Four layers, the filed §§1–4. Each is named by its mathematics:

- **Layer 1, the free chart on slices (filed §1).**
  - (1.1): free frames (b, s) and the free shell S^ρ, with sub, quot, move and products.
  - (1.2): the free chart c^fr.
  - (1.3): the free extension theorem (F1)–(F10).
  - (1.4): the steps of a staircase of rectangles.
  - (1.5): products of free frames.
  - New item 1.6 (G1).
- **Layer 2, systems of admissible and tight arrows, categories with covers, and their realization by
  categories with chosen subobjects (filed §2).**
  - (2.1): liveries (V1)–(V12).
  - (2.2): models.
  - (2.3): cover structures (P1)–(P6) and representations.
  - (2.4): sieves as a seed with weak pullbacks.
  - (2.5): the representation theorem.
  - (2.6): the model of a livery.
  - (2.7): wefts.
  - (2.8): the realization of a livery with a weft.
- **Layer 3, frame models of a full monoidal chart, additive degrees and ports (filed §3).**
  - (3.1): frame models (M1)–(M7).
  - (3.2): covers of a full chart, including base change.
  - (3.3): the livery of a chart.
  - (3.4): the existence of a frame model.
  - (3.5): seaworthy degrees (W1)–(W4) and ports (Po1)–(Po4).
  - (3.6): charges from additive functions.
  - (3.7): the port theorem.
  - (3.8): ports in a strict category.
- **Layer 4, realizations of a chart and the envelope theorem (filed §4).**
  - (4.1): realizations (R1)–(R7), onto and spanning.
  - (4.2): the envelope statement (A1), (A2).
  - (4.3): the calculus of a realization.
  - (4.4): a frame model gives a seaworthy degree.
  - (4.5): a port gives an onto realization.
  - (4.6): the full case.
  - (4.7): restriction from the free chart.
  - (4.8): the envelope of a chart, the headline of the roadmap and of the family.

The order is forced. Layer 3 needs Layer 2: (3.3) is a livery and (3.4) applies (2.8). Layer 4
needs Layers 1–3: (4.4)–(4.6) need (3.1), (3.4), (3.7); (4.7) needs (1.3)(F4)–(F6); (4.8) needs
(1.3). Layers 1 and 2 are independent of each other; keep the filed order. The filed Needs lines
contain no upward citation. The one forward reference, "(compare (3.7))" under (2.8), is prose (C4).

**Boundaries.** These are owned elsewhere and imported by name and section, never restated (forms
in C2):

- Part I: coherent structures and coherent arithmetic categories, bundles, saturated and rational
  cuts, integral and rational arrows, Metric, Strict ((1.1)–(1.10)); replacements and the
  strictification theorem with its clause (present) ((3.1), (3.3)).
- Part II: saturation (1.1), rational cuts and their degree (1.3), (1.4), integral maps (2.1),
  isometries and equality of bundles (2.2), pre_B and post_B (2.5), pole zero (3.4), forcing (5.2).
- Part IV: shells, shapes, charts, arrows, laws (L1)–(L10), full, closed, products and boxed charts
  (B1)–(B4), monoidal charts, slices OK at a frame, sliced frames, slice degrees (§2(a)–(k)); the
  calculus of rational, integral and tight arrows (§3(a)–(g)); slices (§4); stable stacks and
  products (§5), with the cell identity and "products of slices OK at A and at B are OK at A ⊠ B" of
  §5(f).
- AbelianCategoriesWithLength: categories with cuts, [subobjects], [quotients], [abelian], the
  lattice of cuts and its modularity (§1(a), (c), (d)); images, preimages, biproducts, graphs and
  factorisation (§§2, 3); charges from objects, lengths, ranked and complete lengths (§4(c), (d),
  (f), (g)).
- AbelianCategoriesWithLengthPartII: maps, PP, faithful, strictly additive, embeddings (§1, with
  §1(g)); exactness criteria (§5(d)(i), (iii)).
- AbelianCategoriesWithLengthPartIII: preadditive data, seeds, weak pullbacks (§1(a)–(c)); simulation
  and the category it gives (§3(c), (e)).
- TensorAbelianEnvelopes: Tensor, Biexact, Rectangle, FlatRects, PureRects, StrictZero, Tag
  ((1.1), (1.5)–(1.10)); first rules, existence of rectangles, PureRects meets ((2.2), (2.5), (2.7));
  RightExact, flat and pure rectangles ((3.3), (3.9), (3.10)); ProductLength, Sym, Rect, StrictMul
  ((4.1), (4.6), (4.7)).
- TensorAbelianEnvelopesPartII: lifting a tensor product along a faithful map ((2.2), (2.3)).
- TensorAbelianEnvelopesPartIII: slices, their pulls, ends, standard slices, arrows under arrows,
  flattening, charges and lengths of slices, sums, products, the exchange, associativity and shear
  ((1.1)–(1.5), (1.10), (2.1), (2.7), (2.10)–(2.14), (2.17), (3.5), (3.6), (3.8), (3.9), (4.5),
  (4.6)).
- TensorAbelianEnvelopesPartIV: spans and FlatImage ((1.1), (1.2)), the envelope theorem (1.6) with
  (E2), (E3), (E4), (E8). It is stated in its Layer 1 and proved in its Layers 2–5.
- SlopeLawsAndMaximisersPartII: degree laws and normalised closed degrees (§1(b)).

### Constraints for the design

- **C1, ids are frozen.** Filed (n.m) is item n.m of Layer n. The filed clause labels stay unchanged:
  (F1)–(F10), (V1)–(V12), (P1)–(P6), (M1)–(M7), (W1)–(W4), (Po1)–(Po4), (R1)–(R7), (A1), (A2), and
  the letters of (1.4), (1.5), (2.4), (3.2), (4.3)–(4.5).
  - No board target cites this part item by item yet. Part I's prose cites (4.3)(c), and the family
    cites (4.8). The future consumer of R5 will cite them, so do not renumber.
  - New items take the next free number in their layer: G1 = 1.6.
- **C2, citing suppliers.** Translate the filed forms as follows:

  | filed | write |
  |---|---|
  | Part I §n(n.m), and its clause (present) | CoherentArithmeticCategories §n(n.m); "3.3 (present)" |
  | Part II §n(n.m) | CoherentArithmeticCategoriesPartII n.m (its brief's C1) |
  | Part IV §n(x), §2(e)(L4) | CoherentArithmeticCategoriesPartIV §n(x), (L4); re-check against its brief (R1) |
  | AbelianCategoriesWithLength Part I §n(x) | AbelianCategoriesWithLength §n(x) |
  | AbelianCategoriesWithLength Part II §1(g), §5(d)(i), (iii) | AbelianCategoriesWithLengthPartII 1.1(g), 2.5(d)(i), (iii) (its C1, C2) |
  | AbelianCategoriesWithLength Part III §1(a)–(c), §3(c), (e) | AbelianCategoriesWithLengthPartIII 1.1(a)–(c), 3.3(c), (e) (its C1) |
  | TensorAbelianEnvelopes Part I §n(n.m) | TensorAbelianEnvelopes n.m |
  | TensorAbelianEnvelopes Part II §2(2.2), (2.3) | TensorAbelianEnvelopesPartII 2.2, 2.3 |
  | TensorAbelianEnvelopes Part III §n(n.m) | TensorAbelianEnvelopesPartIII n.m (its C1) |
  | TensorAbelianEnvelopes Part IV §1(1.1)–(1.6), (E2)… | TensorAbelianEnvelopesPartIV 1.1–1.6, 1.6(E2)… (its C2) |
  | SlopeLawsAndMaximisers Part II §1(b) | SlopeLawsAndMaximisersPartII 1.1(b) (its C2) |

  - Written literally, the filed "AbelianCategoriesWithLength Part II §…" would point into Part I.
    Never put a roadmap name before a comma and a locator word ("Part", "Theorem", "p.").
  - All ten suppliers are board-only. None is on main, in an open roadmap pull request or in the
    merge order. While that lasts, their citations on *Needs:* lines and in Dependencies paragraphs
    take the bare form the section check accepts, with the full name before each id. Prose keeps §.
  - Before each round, check the open pull requests. Re-check every id against the supplier's design
    once it exists.
- **C3, the envelope theorem is unconditional.**
  - The filing states (3.7), (4.6) and (4.8) under "assume the two theorems named in (3.7)"
    (TensorAbelianEnvelopesPartIV 1.6 and CoherentArithmeticCategories 3.3), and (4.7), (4.8) under
    "assume (1.3)". This is the Lean's packaging: the three are class arguments (`Sheet.AbelTheory`,
    `Coh.Strictifier`, `Chart.FreeTheory`), and Join/Part06.lean applies `Envelope.available` to
    their closed terms.
  - In the roadmap the two suppliers prove their theorems, and (1.3) is proved in Layer 1. So state
    (3.7), (4.6), (4.7) and (4.8) without these hypotheses, and put the three on the *Needs:* lines.
    Record the class-argument form in one remark under (4.8).
  - (4.8) then reads: "Available holds". Keep its "in particular" sentence.
  - If a supplier's design leaves its theorem unproved, fall back to the filed hypothesis form (R4).
- **C4, direction of supply and look-alikes.**
  - Keep these as prose, never on a *Needs:* line:
    - "(compare (3.7))" under (2.8);
    - Part I's forward pointer to (4.3)(c) (Part I's matter);
    - the Compare paragraphs (M3, Mathlib, SlopesOfHermitianVectorBundles).
  - (1.4)(c) contains Part IV §5(f)'s cell identity: put x₁ = x, y₁ = y and z = x₀·y. Say so in a
    remark under (1.4) and cite Part IV §5(f). Do not present the cell identity as new here.
  - (1.4)(a) is a lemma on degree laws on a modular lattice. Neither SlopeLawsAndMaximisersPartII nor
    Tau Ceti's TauCeti/Order/Lattice/Submodular.lean has it (searched), so it is written here.
  - M3's numbers (Definitions 5.7, 5.30, 5.31, 5.33, Proposition 5.32) do not collide with item ids
    of this roadmap (1.1–4.8). Still write "M3 Definition 5.30", never a bare "5.30".
- **C5, terminology and homonyms.** The README says each once.
  - **Sieve** (2.4) is not Mathlib's `CategoryTheory.Sieve`. The filing says so, and the design keeps
    that sentence.
  - **Cover** has four senses:
    - a cover of a cover structure (2.3);
    - M3 Definition 5.33, a tight epi between intervals ((3.2)(c), (3.3));
    - the field cover of Part I (1.1);
    - AbelianCategoriesWithLengthPartII's cover (U, a, b) of an arrow.
  - **Realization** (4.1) is not TensorAbelianEnvelopesPartIV's realization of the envelope (2.3),
    AbelianCategoriesWithLengthPartIII's exact realization, or the later realization of a carpet (R5).
  - **Frame** is Part IV's frame of a shell, not Mathlib's `Order.Frame`. **Chart** is not Mathlib's
    `ChartedSpace`. **Model** (2.2) is a model of a livery.
  - **Strict** has several senses: strict W (Part I (1.9)), strict shapes (Part IV §2(j)), StrictZero,
    StrictMul, strictly additive.
  - **Livery, weft, seaworthy, port** are the filing's coined names. Keep them, define each once, and
    let the layer headings say the mathematics (as in "What this part owns").
  - Lean names of the roadmap avoid the library's names: `Livery`, `Model`, `Pretopology`, `Sieve`,
    `Weft`, `FrameModel`, `Seaworthy`, `Port`, `Realization`, `Onto`, `Spans`, `Available`,
    `FreeTheory`, `free`, `embed`. They also avoid Mathlib's `Sieve`, `Regular`, `Preregular`.
- **C6, the formal setting is the suppliers'.**
  - G, its cuts and its classes are AbelianCategoriesWithLength's (its brief's C1: recommended, a
    Mathlib preadditive category with binary biproducts and a faithful additive functor to abelian
    groups). The tensor product is TensorAbelianEnvelopes (1.1). Slices are TensorAbelianEnvelopesPartIII's.
    Charts are Part IV's. Coherent structures and Strict are Part I's.
  - The filing's "universe Type 1" is the Lean's form. Use the universe form AbelianCategoriesWithLength
    adopts.
  - The filed equalities of objects (η(A + B) = η(A) ⊞ η(B), send(A ⊠ B) = send A ⊗ send B,
    j(X ⊗ Y) = j X ⊗ j Y) are literal, as in Parts I and IV. Do not re-encode them up to isomorphism
    (R3).
- **C7, the acceptance test.**
  - `Suggested.lean` states, with `sorry`, the four leading statements:
    - (1.3), all ten clauses, with (F8)–(F10) in the form of G1;
    - (2.8);
    - (3.7), unconditional by C3;
    - (4.8) as (A1) ∧ (A2), unconditional by C3.

    (2.6) is recommended as well.
  - Neither library has any of the needed definitions. Restate them with identical bodies:
    - the category with cuts and its classes;
    - the tensor and rectangle classes, Sym, StrictMul;
    - slices with pull, lo, hi, ⊞, ⊗ and the chosen flattening;
    - shells, charts, the laws, full, closed, boxed, monoidal, OK, sliced;
    - coherent structures, Strict, Metric, bundles, rational cuts and their degree;
    - this part's free frames, free chart, livery, weft, model, port, realization, onto and spans.

    Match the Suggested.lean files of the suppliers once they exist.
  - No sorry'd data. Chosen objects (the chosen flattening, chosen subobjects) are data of G, as in
    the suppliers.
  - Import only the Mathlib modules used. No `set_option`.
  - If the definitions make the file too large, keep (4.8) and (1.3) and state the rest in the README
    (R2).
- **C8, Source lines become file and declaration names.** The README cites the library by file and
  declaration, never by line. Verified at commit 25d68c0, each file with no sorry and no axiom:
  - C09/Chart/FreeDefs.lean (`free`, `FreeTheory`); FreeLaw.lean (`law`, `embed_same`);
    FreeFull.lean (`full`, `sliced`, `closed`); FreeBox.lean (`step`, `deg_mul`, `boxed`, `monoidal`,
    `freeTheory`);
  - C03/Envelope/Livery.lean (`Livery`, `Model`); Pretopology.lean (`Pretopology`, `Sieve`, `adj`,
    `meet`, `join`, `seed_weakPB`); Present.lean (`exists_rep`); Model.lean (`exists_model`);
    Weft.lean (`Weft`, `realize`);
  - C03/Envelope/Frame.lean (`FrameModel`, `exists_model`); Port.lean (`Seaworthy`, `Port`, `charge`,
    `Seaworthy.port`);
  - C03/Envelope/Signature.lean (`Realization`, `Onto`, `Spans`, `Available`); Realization.lean;
    Exists.lean (`realize_onto`, `restrict`, `available`);
  - Join/Part06.lean (`Join.Envelope.Available`); Cat/Abel/Spec.lean (`AbelTheory`);
    C03/Strict/Signature.lean (`Strictifier`).

  The filed Source ranges were spot-checked against these files (report).
- **C9, the comparisons.** Each comparison with M3 is one line and cites a number with its printed
  page (pages are the page positions):
  - Definition 5.7 "Product grid" (p. 490);
  - Definition 5.30 "Degrees on expressions" (p. 499);
  - Definition 5.31 "Rational intervals of expressions" (p. 500);
  - Proposition 5.32 "Abelian envelope" (p. 500, proof pp. 500–503);
  - Definition 5.33 "Cover" (p. 501, inside that proof).

  The Mathlib names of the Compare paragraphs all exist in the pinned Mathlib under these names:
  - `CategoryTheory.Sieve`, `CategoryTheory.Preregular`, `CategoryTheory.Regular`,
    `CategoryTheory.Regular.exists_inf_pullback_eq_exists_inf`;
  - `CategoryTheory.Abelian.hasPullbacks`, `CategoryTheory.Abelian.epi_pullback_of_epi_f`,
    `CategoryTheory.Abelian.epi_pullback_of_epi_g`,
    `CategoryTheory.Abelian.PullbackToBiproductIsKernel.isLimitPullbackToBiproduct`;
  - `CategoryTheory.Limits.isIso_kernel_map_of_isPullback`.

  Add `CategoryTheory.Limits.HasWeakPullbacks` as the comparison for (P6).

## Final targets

G is an additive category with cuts (AbelianCategoriesWithLength §1(a)), S a shell over G and c a
chart on S (Part IV §2). (N) is the nine conditions abelian, Tensor, Biexact, Rectangle,
StrictZero, Tag, a length, ranked and ProductLength, which are the conditions on G of Part I (1.2).
"Strict W" is Part I (1.9). All filed statements are proved in OAI26lib by closed terms. The statuses
are as filed (T1, T2, "T1 given").

1. **Free frames and the free chart** (filed (1.1), (1.2); FreeDefs.lean). Definitions.
   - A free frame is a pair (b, s) of a frame of S and a slice of G, with object Q_s and sum
     (b + b′, s ⊞ s′).
   - The valid free frames are the least class closed under sums that contains the (b, s) with s valid,
     H_s = η(b) and lo s, hi s regular for b.
   - X is regular for (b, s) iff (b, s) is valid, X ≤ M(Q_s) and pull_s X is regular for b. Then
     deg_(b,s)(X) = deg_b(pull_s X) − deg_b(lo s).
   - sub, quot and move are defined through the chosen flattening; ⟨b⟩ = (b, ⟨η b⟩); the product is
     (b ⊠ b′, s ⊗ t).
2. **The free extension theorem** (filed (1.3); FreeBox.lean `freeTheory`). Let G be abelian and c
   lawful.
   - (F1) (b, s) is valid iff s is OK at b.
   - (F2) c^fr is lawful.
   - (F3) c^fr is full for the free shapes.
   - (F4) ⟨b⟩ is sliced to every valid (b, s) along s.
   - (F5), (F6) b is valid iff ⟨b⟩ is valid, and c^fr at ⟨b⟩ has the regular cuts and degrees of c at b.
   - (F7) With a ranked length, c closed implies c^fr closed.
   - (F8)–(F10), for G moreover with Tensor, Biexact, Rectangle, a ranked length and ProductLength,
     and lawful charts boxed by ⊠: products of valid free frames are valid; the free charts are boxed
     by the product of free frames; and a chart monoidal for (⊠, I) has a free chart monoidal for the
     free product and ⟨I⟩.

   A leading statement. (F1), (F2), (F5), (F6), (F8) T1; (F3), (F4), (F7), (F9), (F10) T2.
3. **Steps of a staircase** (filed (1.4); FreeBox.lean `step`).
   - (a) For a degree law on a modular lattice and regular x, y, z with x ⊓ y ≤ z ≤ x and
     deg(x ⊓ y) + deg(x ⊔ y) = deg x + deg y: deg(z ⊔ y) = deg z + deg y − deg(x ⊓ y).
   - (b), (c) The one-cell step for boxed charts over G abelian with Tensor, Biexact, Rectangle and a
     length.

   T1. (c) contains Part IV §5(f)'s cell identity (C4).
4. **Products of free frames** (filed (1.5); FreeBox.lean `deg_mul`). For valid free frames A = (b, s),
   B = (b′, t) and boxed lawful charts:
   - (a) s ⊗ t is OK at b ⊠ b′.
   - (b) lo(s ⊗ t) = lo s·hi t + hi s·lo t, hi(s ⊗ t) = hi s·hi t, and the pull of X·Y.
   - (c)–(e) The strip identity, deg(X·Y) = deg_A(X)·len Y + len X·deg_B(Y), and (B3) for the free
     degrees.

   T1.
5. **Categories with covers and their sieves** (filed (2.3), (2.4); Pretopology.lean).
   - Covers satisfy (P1)–(P6). They are not asked to contain identities or to be closed under
     composition.
   - The sieves image(f) on X form a lattice, with f_* ⊣ f^*.
   - With these, T is a seed with weak pullbacks (AbelianCategoriesWithLengthPartIII §1(b), (c)).

   (a) T1; (e) T1 given (b)–(d); (b)–(d) T2.
6. **Representation of a category with covers** (filed (2.5); Present.lean `exists_rep`). Preadditive
   data with a cover structure has a representation in an additive category with cuts that has
   subobjects: a bijection on objects and on arrows, compatible with composition, sums and biproducts,
   carrying covers to epis. T2.
7. **The model of a livery** (filed (2.1), (2.2), (2.6); Model.lean `exists_model`). For every livery L
   over G (V1)–(V12) there are:
   - an additive category with cuts B with subobjects;
   - a total faithful map Q : B → G;
   - a model of L on Q: the arrows of B are exactly the admissible arrows, and epis are detected by
     tight epis.

   T2.
8. **Realization of a livery** (filed (2.7), (2.8); Weft.lean `realize`). Let G be abelian with
   StrictZero, Tensor and Biexact, and let L have a weft. Then there are:
   - B with subobjects, a tensor product, Biexact;
   - Q : B → G, PP, Sym, total, faithful, strictly additive and StrictMul;
   - a multiplicative model of L on Q.

   A leading statement. T2.
9. **Covers of a full chart and the frame model** (filed (3.1)–(3.4); Frame.lean). For c lawful and
   full:
   - (3.2): kernels and coimage factorisations are tight, and tight epis are stable under base change
     ((c) T1 given (a)).
   - (3.3): the words of valid frames form a livery with a weft.
   - (3.4): for G abelian with Tensor, a length, Rectangle, Biexact and StrictZero, and c monoidal and
     full for some shapes, there are B, Q with the conclusions of item 8 and a frame model (M1)–(M7).

   T2 except (3.2)(c), (d).
10. **Ports** (filed (3.5)–(3.8); Port.lean `Seaworthy.port`).
    - (3.6): an additive function on short exact sequences gives a charge.
    - (3.7), the port theorem: let G have (N), B have subobjects, a tensor product and Biexact,
      Q : B → G be total, PP, Sym and faithful, and δ seaworthy for Q (W1)–(W4). Then there are a
      coherent structure over G whose W is strict and a port of (B, Q, δ) in W (Po1)–(Po4). It is
      stated unconditionally (C3).
    - (3.8): ports into a strict W are strictly multiplicative and additive on objects.

    A leading statement. T2.
11. **Realizations** (filed (4.1), (4.3)–(4.5); Realization.lean, Exists.lean).
    - (4.3): a realization keeps d, regular cuts and degrees, rational arrows and poles. Over a strict
      W it keeps integral and tight arrows, isometries, pre and post. With G complete and c closed,
      an onto realization gives Metric.
    - (4.4): a frame model gives a seaworthy δ.
    - (4.5): a port gives an onto realization.

    (4.3)(a), (c), (4.4) T1; the rest T2.
12. **The full case** (filed (4.6); Exists.lean `realize_onto`). (A1): let G have (N), and let c be
    lawful, monoidal for (⊠, I) and full for some shapes. Then there are a coherent structure over G
    with W strict and an onto realization of (c, ⊠, I) in W. W has Metric if G is complete and c is
    closed. T1 given (3.4), (3.7), (4.5)(b); unconditional (C3).
13. **Restriction from the free chart** (filed (4.7); Exists.lean `restrict`). An onto realization of
    c^fr in a strict W gives a realization of c that spans. T1 given (F4), (4.3)(d).
14. **The envelope of a chart** (filed (4.2), (4.8); Exists.lean `available`, Join/Part06.lean).
    Available holds: (A1), and (A2) for c lawful and monoidal, without fullness, with "spans" in place
    of "onto". So a lawful monoidal chart over G with (N) has a realization in a strict W over G in
    which every bundle is a quotient of a bundle that is a saturated subobject of a realized frame.

    The headline of the roadmap and of the family. T1 given (4.6), (4.7), (F3), (F7), (F9), (F10).
    Unconditional (C3).

**General statement (principle 3), a final target beside the filed ones, which stay as filed.**

- **G1 (item 1.6), products of free frames over any length.**
  - The filing remarks under (1.5) that the ranked length and ProductLength, which (F8)–(F10) ask,
    are not used.
  - Statement: let G be abelian with Tensor, Biexact, Rectangle and a length, ranked or not, and
    without ProductLength. Let c, c′, e be lawful charts boxed by ⊠ (Part IV §2(h) asks only
    [length], [Tensor], [Rectangle]). Then:
    - (F8) the product of valid free frames is valid;
    - (F9) c^fr, c′^fr, e^fr are boxed by it;
    - (F10) a chart monoidal for (⊠, I) has a free chart monoidal for the free product and ⟨I⟩.
  - Route: as filed.
    - (F8) is (1.5)(a), from Part IV §5(f) and (F1).
    - (B1)–(B3) for the free charts are (1.5)(b), (d), (e).
    - (B4) and (F10) use lemmas (i), (ii) of the route of (F1) and Part IV §3(d). None of these uses
      ranked or ProductLength.
  - T1 for (F8) and (B1)–(B3); T2 for (B4) and (F10), as filed. Written here.
  - (4.8) keeps (N): the port (3.7) needs the ranked length (positivity) and ProductLength.

**Observations for the design (not binding).**

- **N1, the additive version.** M3 Proposition 5.32 also asserts an additive version, without tensor
  products and the unit. Its route here would use (2.6) for (2.8) and TensorAbelianEnvelopesPartIV
  1.6(E1) for (E2). But it needs a coherent structure without the tensor fields, which Part I does not
  define (the Part II brief's N1 makes the same point). Not in scope. If Part I's design introduces such
  a parent structure, the additive forms of (4.6) and (4.8) can be added as new items 4.9 and 4.10.
- **N2, M3's other clauses.** Proposition 5.32 also states:
  - density of rational cuts;
  - tensor compatibility from convolution;
  - functoriality of the envelope along exact rank-preserving functors.

  The filing's "Against M3" (7) records that Available has none of these, and the Lean proves none.
  They are other theorems, not a generalisation of (4.8). Keep the Compare line; do not add them.
- **N3, (2.5) against the finitely presented route.** By (P1) and (P6) with the zero arrow, T has weak
  kernels. So Tau Ceti's `TauCeti.hasWeakKernels_iff_isClosedUnderKernels` makes `mod T` abelian, which
  is the start of M3's route. The filed route (sieves, ACWL III's simulation) gives D with chosen
  subobjects directly, which the model (2.2) needs. Compare in one line; do not change the route.

## Suppliers

The filing asks no supplier for an addition. "Owned elsewhere" only cites. Every cited id was read
where it stands: in the supplier's filed text, its board issue or its brief (report, "Supplier
contracts"). None of the suppliers is on main, in an open roadmap pull request or in the merge order.

- **CoherentArithmeticCategories** (base; board target #45712, triage submitted, no brief on the
  board's main):
  - §1 (1.1)–(1.10): coherent structures; coherent arithmetic categories with G satisfying (N); rank;
    saturation; rational cuts; integral maps; transport (1.7); Metric (1.8); Strict (1.9); rational
    arrows and the pole (1.10);
  - §3 (3.1) replacements and (3.3) strictification with (present), proved in its §§4–6.
- **CoherentArithmeticCategoriesPartII** (design #47258): (1.1), (1.3), (1.4), (2.1), (2.2) (an isometry
  over an identity forces equality, under [S]), (2.5), (3.4), (5.2). Its brief lists this part as a
  consumer of exactly these.
- **CoherentArithmeticCategoriesPartIV** (board target #45715, claimed, no brief):
  - §2(a)–(k), (e)(L1)–(L10), (h)(B1)–(B4);
  - §3(a)–(g), including the shear clause of (f);
  - §4;
  - §5(f), with its cell identity and the last clause on products of OK slices.

  All letters exist in its filed text.
- **AbelianCategoriesWithLength** (design #46901): §1(a), (c), (d) (modularity of the lattice of
  cuts); §§2, 3; §4(c) charges from objects; §4(d), (f) ranked lengths, monos of equal rank; §4(g)
  completeness.
- **AbelianCategoriesWithLengthPartII** (design #46900): §1 maps and PP maps; §1(g) faithful,
  reflecting cuts, embeddings; §5(d)(i), (iii) exactness and uniqueness of the action.
- **AbelianCategoriesWithLengthPartIII** (design #46934): §1(a)–(c) preadditive data, seeds, weak
  pullbacks; §3(c) images under a simulation; §3(e) the category of a simulation. Its brief lists this
  part with exactly these.
- **TensorAbelianEnvelopes** (design #47178): (1.1), (1.5)–(1.10); (2.2), (2.5), (2.7); (3.3), (3.9),
  (3.10); (4.1), (4.6), (4.7). Each was read in its filed text.
- **TensorAbelianEnvelopesPartII** (design #47189): 2.2 (the tensor product lifted along a total
  faithful map with liftable data), 2.3 (the strict case). Its brief lists this part with 2.2, 2.3.
- **TensorAbelianEnvelopesPartIII** (design #47197):
  - 1.1–1.5, 1.10;
  - 2.1, 2.7, 2.10–2.14, 2.17;
  - 3.5, 3.6, 3.8, 3.9;
  - 4.5, 4.6.

  All exist in its filed text. Its consumer list omits 1.2–1.4, 2.11 and 3.5, which are on this
  filing's *Needs:* line only; they exist.
- **TensorAbelianEnvelopesPartIV** (design #47209): 1.1 spans; 1.2 FlatImage; 1.3–1.5; and 1.6 with
  (E2) tensor envelope, (E3) extension of maps, (E4) extension of symmetric monoidal structures, (E8)
  charges. Its brief (C2) lists this part with exactly these, and its C3 makes 1.6 a theorem proved in
  its Layers 2–5.
- **SlopeLawsAndMaximisersPartII** (design #47117): 1.1(b), degree laws and normalised closed degrees.
- **Tau Ceti** (pinned), comparison only: `TauCeti.hasWeakKernels_iff_isClosedUnderKernels` (N3).
  `TauCeti.IsSubmodular` was searched for (1.4)(a) and does not contain it.
- **Mathlib** (pinned), comparison only: the names of C9 and `CategoryTheory.Limits.HasWeakPullbacks`.
- **Main**, comparison only: SlopesOfHermitianVectorBundles §§1.2, 1.5.

## Consumers

- **Within the family:** none cites an item.
  - Part I's prose points to (4.3)(c) (Metric for a realized closed chart).
  - The scopes of Parts I–V name (4.8) as the family's headline.
- **TensorCompatibleDegreeExtensions, its announced later part** ("slices, simulation and the
  realization of a ready carpet"; not yet filed): the collection's `Join.Carpet.RealizationTheory`
  takes `Join.Envelope.Available`. Through it, `Join.C03.Casting.Theory` also depends on this part.
  Expect citations of (4.8), (4.1) and, for slices, of Layer 1 (R5).
- **End goal named by the filing:** RankAndOrderOfVanishing (open roadmap pull request #7620, merge
  order 61), through limits along ultrafilters of the categories built here. It cites nothing of this
  family and must not. Prose only, in the README's paragraph on use.

## Sources

Both sources are recorded in `packages/CoherentArithmeticCategoriesPartV/sources.toml`. Both are
legal (the authors' public repository, Apache-2.0, licence class author-page), certified, at commit
25d68c0. `sources check` reports no problem.

- **OAI26RHE** (M3 of the filing): OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and
  their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition. Machine-written
  and not peer reviewed. The locators of C9 are checked in its text; printed pages equal page
  positions. Compared only. No statement of this roadmap rests on it.
- **OAI26lib**: the formal library in openai/math, folder lean/, keyed by
  BSD/RADCOM/C03/Envelope/Exists.lean. The sixteen files of C8 were read at the same commit, with no
  sorry and no axiom.
- [HKRW] and [Gab] are named by the filing only as M3 prints them, and nothing is taken from them.
  The design need not cite them. If it does, reuse TensorAbelianEnvelopesPartIV's key HKRW23 (arXiv
  2105.11483v2, certified). Gabriel's paper is in Numdam (Bull. Soc. Math. France 90, 1962).
- No book or paper is needed, and there is no references request.

## Risks

- **R1, a board-only base and suppliers.**
  - Part I is in triage. Part IV is claimed with no brief, and its ids are filed letters (§2(e),
    §3(f), §5(f)). If Part IV's design turns letters into item numbers, every Part IV citation here
    must be re-pointed. Re-check at design time; the translation is mechanical.
  - The other eight suppliers are board designs. Placement in the merge order comes after all ten.
- **R2, the size of the acceptance test.** (4.8) needs a large body of definitions that no library
  has (C7): the category with cuts, the tensor and rectangle classes, slices, charts with ten laws and
  boxing, coherent structures, Strict and Metric. If the suppliers' encodings are not fixed when the
  design runs, the design fixes them as AbelianCategoriesWithLength's C1 recommends and says so.
- **R3, encoding of strictness.** The filed statements use equalities of objects (C6). A design that
  moves to statements up to isomorphism would change the theorems (3.8), (4.1)(R3)–(R5) and (4.8).
  Keep the encoding of Parts I and IV.
- **R4, the unconditional form.** C3 relies on two facts. TensorAbelianEnvelopesPartIV proves 1.6
  across its Layers 2–5, as its brief's C3 says. Part I proves 3.3 in its §§4–6, as its filing says.
  If either design leaves its theorem as a hypothesis, (3.7), (4.6) and (4.8) keep the filed
  hypothesis form until it is proved.
- **R5, a second owner later.** TensorCompatibleDegreeExtensions announces "slices, simulation and the
  realization of a ready carpet" for a part not yet filed. That part must import this part's Layers 1,
  2 and 4 and AbelianCategoriesWithLengthPartIII's simulation, not re-plan them. Its triage should be
  pointed here.
- **R6, section-check pitfalls.**
  - The filed "Part I/II/III/IV §" forms of two families (C2).
  - The forward prose "(compare (3.7))" (C4).
  - Bare M3 numbers (C4).
  - The coined words and homonyms (C5).
- **Sources.** These are machine-written and unrefereed. Every filed statement is a closed term of
  OAI26lib, and every route is written in the filing. The report spot-checks the mathematics: (1.4),
  (1.5)(c), (d), (F2)(L4), (2.4)(a), (3.2)(c), (4.4)(W1)–(W4), (4.7). No text is missing.
