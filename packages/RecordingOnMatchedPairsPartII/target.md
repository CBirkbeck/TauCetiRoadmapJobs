Verdict: part-ii
Name: RecordingOnMatchedPairsPartII
Base: RecordingOnMatchedPairs
Owner: none

The whole filed text is in `packages/RecordingOnMatchedPairsPartII/filed.md`. That text is the specification. This
brief gives the verdict and binds the design to the conventions C1–C10 below, the general targets G1–G2 and the
recorded risks. What was searched, and how, is in `reports/TARGET-RecordingOnMatchedPairsPartII.md`.

## Scope

The roadmap is "RecordingOnMatchedPairs, Part II: the shear cost of arrays of endomorphisms, matching and kernels at
small shear cost, and the proof of the theorem on compatible projectors of small fee".

**Why part-ii.** The base is RecordingOnMatchedPairs, Part I (board target #46392, claimed, no brief yet). Part I owns:
- packs, their arrays and amplification, links, doubling and table rings (its §1);
- gain, adequacy and the rank estimate for one triangular step (its §2);
- catalytic categories and simultaneous correction (its (2.1), §4);
- fees with their nine laws (F1)–(F9), light families, halves, and the statement of the theorem on compatible
  projectors of small fee (its §5, (5.1)–(5.5)).

Part I gives only an outline of the route to (5.5), "for orientation only". Its Status line puts the route in this
part's 6.8, and it says that the full statements of the steps, with their hypotheses, are here. This part starts
where Part I stops. It defines the shear cost s from the fee, proves its calculus, and proves (5.5) with explicit
constants. That is the same theory carried forward, in the same setting and notation, so the verdict is part-ii, not
design.

**Not a merge.** I compared the target by mathematical object with every open target and design on the board, reading
the issue bodies as data. None plans this theory.
- *RecordingOnMatchedPairs (#46392)* is the base, not a merge partner. It states (5.5) and outlines a proof. Its scope
  sentence lists this part separately ("the shear cost … and the proof of that theorem (Part II §6(6.8))").
- *ApproximateCommutationInRankedRings I–III* work in rings with a pseudo-rank function and supports (codes,
  commutators, readouts). Their briefs already record RecordingOnMatchedPairs I–II as "another setting".
- *ProjectionValuedMeasuresOnRankedRings I–II* hold projectors and event cuts on one object. They are suppliers of a
  comparison in (2.1).
- *FrobeniusShearsOnGrids* (block shears of real matrices) and TorsionGridTransferMatricesPartV share only the word
  "shear", as that brief also notes. AbelianTorsorPointsPartVI and EllipticCurveEnvironmentsPartVII share only the
  words "light families".

**Not a duplicate.** No roadmap on main, no open roadmap pull request, no board package and neither pinned library
has the objects of this part:
- the shear cost of a fee;
- light families, or masked signs of a projector;
- matching or kernel projectors at small cost;
- a dyadic descent of this kind.

The searches are listed in the report.

**What this part owns.** Six layers, one for each filed section, each named by its mathematics. The order is forced:
- Layer 1 uses only Part I and the suppliers;
- Layer 2 uses the shear laws of 1.1, 1.4(i) and 1.5(iii), (iv);
- Layer 3 uses 1.3, 1.5(i), (iii), (v), 1.6, 1.7 and 2.2;
- Layer 4 uses 1.4(iii), 1.5(iv), (vii) for the cost of a step, 3.3(iii) for the symmetry, and 2.5 for the correction;
- Layer 5 uses 1.4(iii), 1.5(v), (vii), 1.6, 1.8, 2.1, 2.2, 2.5, 4.9 and 4.10;
- Layer 6 uses 1.4(iii), 1.5(iii), (v), 1.6, 2.5, 3.3(ii), 3.6, 5.1 and 5.8.

The layers:
- **Layer 1, the shear cost and its calculus (filed §1, items 1.1–1.8).**
  - Units and shears in the table ring, and the extended fee D, which is d on live packs and 0 otherwise (1.1, 1.2).
  - The shear cost s(x) = D(σ(x)) on the doubled pack.
  - Subadditivity, invariance under rise and under left-local units, and isolation of block entries (1.3)–(1.5).
  - Three theorems: products, s(xy) ≤ 4s(x) + 8s(y) (1.6); involutions, D(x) ≤ 3s(x) (1.7); equal diagonal blocks,
    s(x) ≤ s([x y; 0 x]) (1.8).
- **Layer 2, arrays of small relative rank (filed §2, items 2.1–2.5).**
  - The entrywise test len x_ij ≤ δ·rk P_ij (2.1).
  - Entries of σ(x) − 1 and of the site indicators (2.2).
  - The parallelogram law for s (2.3).
  - The bound for one row (2.4).
  - The square-root bound s(x) ≤ √δ (2.5).
- **Layer 3, right-local elements and masked signs (filed §3, items 3.1–3.6).**
  - Signs of idempotents (3.1).
  - The control bound from (F9), with b ≥ 0 (3.2).
  - Costs of right-local idempotents and involutions (3.3).
  - D(1 − 2p) ≤ 6s(p) (3.4).
  - Masks (3.5).
  - The theorem on light families (3.6).
- **Layer 4, matching at small shear cost (filed §4, items 4.1–4.10).**
  - Constant right amplification (4.1).
  - The simultaneous triangular step β_P on packs (4.2).
  - Adequacy, full gain and balance on packs (4.3).
  - The rank step and correction on packs (4.4), (4.5).
  - The cost of a step (4.6).
  - Iteration (4.7).
  - Exact matching at stage n (4.8).
  - Threshold scales (4.9).
  - The theorem on matching at small shear cost (4.10).
- **Layer 5, projectors onto kernels by dyadic descent (filed §5, items 5.1–5.8).**
  - Images, kernels and projectors entry by entry (5.1)–(5.3).
  - Splitting off a support (5.4).
  - The block Φ of one dyadic step (5.5) and its cost (5.6).
  - The dyadic descent s(y) ≤ 202ⁿ·c + √(δ/2ⁿ) (5.7).
  - Projectable arrays, and the theorem that the kernel of an element of small cost is projectable at small cost
    (5.8).
- **Layer 6, intersections of crosses, approximation, and the proof of RecordingOnMatchedPairs 5.5 (filed §6, items
  6.1–6.8, with G1 = 6.9 and G2 = 6.10).**
  - Products of projectors onto intersections (6.1).
  - Descent of projectability along amplification (6.2).
  - Splitting after amplification (6.3).
  - A cross array as a kernel of cost at most 16b (6.4).
  - One more cross, with the threshold μ (6.5).
  - Simple arrays, with the threshold κ that Part I's outline names (6.6).
  - Approximable arrays (6.7).
  - The proof 6.8 of Part I's (5.5), with δ = (ε/1200)² and b = min(ε/1200, κ(m, ε/1200)).
  - The filed Checks and the comparison with M3 stay after 6.8.

Filed §7 ("Use") states nothing. It belongs in the README's paragraph on consumers, never on a *Needs:* line.

**Boundaries.** These are owned elsewhere and imported by name and item, never restated. The names are translated as
in C3.
- *RecordingOnMatchedPairs (Part I):*
  - packs, arrays, crosses, counts and approximation (1.1, 1.2);
  - links and amplification (1.3–1.7);
  - the doubling pack and table rings, with the block rules (1.8, 1.9);
  - gain, the step β, adequacy and the rank estimate (2.2, 2.4–2.6);
  - catalytic categories (2.1), the gain rules (4.1), splitting (4.5) and simultaneous correction (4.6);
  - fees, light families, halves and the statement 5.5 (5.1–5.5).
  Part I §3 is not used, because [Catalytic] is a hypothesis here.
- *AbelianCategoriesWithLength:* categories with cuts and the total operations (§1); images and preimages, mono and
  epi (§2(b), (d), (f)); the graph criterion and factorisation (§3(c), (d)); lengths, rank–nullity, inequalities and
  strictness (§4(a), (b)(i), (iii), (e), (f)).
- *TensorAbelianEnvelopes:* [Tensor], the classes and crosses (1.1, 1.8); FlatRects and PureRects from [abelian],
  [Biexact], [Rectangle] (3.9, 3.10); the kernel of u ⊗ v (3.15); rk 1 = 1, rk(X ⊗ Y) = rk X·rk Y and lengths of
  products (4.2).
- *TensorAbelianEnvelopesPartV:* the interchange (4.2).
- *TensorAbelianEnvelopesPartVI:* the rank distance of parallel arrows (2.2, 2.3).
- *TensorAbelianEnvelopesPartVIII:* biproduct diagrams, with (i₀, p₁) short exact (1.2); matrix and diagonal arrows
  (1.3); tensoring a diagram (1.4); doubling and boxes (1.5).
- *CoherentArithmeticCategoriesPartIV:* projectors (1.1, the Definitions of its filed §1).
- *AlgebraicKTheory* (on main): elementary matrices, with the transvection laws (1.1); Whitehead's lemma with the
  six-factor factorization (1.3).

## Conventions (binding on the design)

- **C1 (part-ii; ids frozen).**
  - Filed (k.n) is item k.n of Layer k. Clause numerals stay as filed: (1.4)(i)–(v), (1.5)(i)–(vii), (3.3)(i)–(iii),
    (5.5)(i)–(iii), (6.2)(i)–(ii), (6.3)(i)–(ii), (6.5)(i)–(iii).
  - Part I's Status line and its outline cite "Part II §6(6.8)", so 6.8 keeps its id.
  - New items take the next free number in their layer: G1 is 6.9, G2 is 6.10. No filed item is renumbered.
  - The filed Route paragraphs stay with the items they follow. The Checks and the comparison with M3 stay after 6.8.
- **C2 (layers from the mathematics; no upward edge).**
  - The dependencies listed under Scope are the only cross-layer uses. Item 4.9 (threshold scales) sits in Layer 4
    and is used by 4.10, 5.7 and 5.8, which is a downward use.
  - Inside Layer 1:
    - 1.3 uses 1.1, 1.2;
    - 1.4 uses 1.1 (live products) and 1.3;
    - 1.5 uses 1.1 (the sites clause), 1.3 and 1.4;
    - 1.6–1.8 use 1.4, 1.5.
  - 1.8 runs on P·B·B with the exchange w of the two middle summands. Its use of 1.4(v) is on P·B. No item of Layer 1
    uses a later layer.
  - No layer or heading is named after M3, its sections or a file of the library.
- **C3 (citing suppliers that are board targets).** Part I is a claimed target with no brief. AbelianCategoriesWithLength,
  TensorAbelianEnvelopes, its Parts V, VI and VIII, CoherentArithmeticCategoriesPartIV,
  ProjectionValuedMeasuresOnRankedRings I–II and PositivePrimitiveCategoriesOfDiagrams are triaged designs. None has
  a roadmap on main or a content pull request, and none is in the merge order.
  - Translate the filed names as follows:

    | filed | cite as |
    |---|---|
    | Part I §k(k.n) | RecordingOnMatchedPairs k.n |
    | AbelianCategoriesWithLength Part I §n(x) | AbelianCategoriesWithLength §n(x) (its ids are the filed § letters) |
    | TensorAbelianEnvelopes Part I §k(k.n) | TensorAbelianEnvelopes k.n |
    | TensorAbelianEnvelopes Part V §4(4.2) | TensorAbelianEnvelopesPartV 4.2 |
    | TensorAbelianEnvelopes Part VI §2(2.2)–(2.3) | TensorAbelianEnvelopesPartVI 2.2, 2.3 |
    | TensorAbelianEnvelopes Part VIII §1(1.2)–(1.5) | TensorAbelianEnvelopesPartVIII 1.2–1.5 |
    | CoherentArithmeticCategories Part IV §1 | CoherentArithmeticCategoriesPartIV 1.1 |
    | ProjectionValuedMeasuresOnRankedRings Part I §1(a) | ProjectionValuedMeasuresOnRankedRings 1.1(a) |
    | ProjectionValuedMeasuresOnRankedRings Part II §2(a) | ProjectionValuedMeasuresOnRankedRingsPartII §2(a) |
    | PositivePrimitiveCategoriesOfDiagrams §2(2.3) | PositivePrimitiveCategoriesOfDiagrams 2.3 |
    | AlgebraicKTheory §§1.1, 1.3 | AlgebraicKTheory 1.1, 1.3 (on main) |

  - Each row follows the id convention of that supplier's brief: frozen (k.n) for the TensorAbelianEnvelopes parts and
    PositivePrimitiveCategoriesOfDiagrams, § letters for AbelianCategoriesWithLength and
    ProjectionValuedMeasuresOnRankedRingsPartII, and filed §n → item L.n for CoherentArithmeticCategoriesPartIV and
    ProjectionValuedMeasuresOnRankedRings.
  - Part I has no brief yet, so cite it at its filed (k.n). If its triage or design renumbers, follow it and re-check
    every citation.
  - On *Needs:* lines and in Dependencies paragraphs, use the bare form that the section check accepts for
    board-only suppliers ("TensorAbelianEnvelopesPartVIII 1.3"). Never write a roadmap name followed by a comma and a
    locator word.
  - Several supplier briefs already list this part as a consumer of exactly these items (Consumers). Keep the
    citations to what they list, or report the difference.
- **C4 (blocks are 2×2 matrices; the pinned transvections).** The filing says that σ(x) "is" the pinned transvection,
  "read in blocks". The design must make this exact, as follows.
  - The block rules of RecordingOnMatchedPairs 1.9 say that [a b; c e] ↦ (the block in T(P·B)) is a ring homomorphism
    from Mathlib's `Matrix (Fin 2) (Fin 2)` over T(P) to T(P·B). It is bijective, because an endomorphism of a biproduct
    is determined by its four entries (TensorAbelianEnvelopesPartVIII 1.2, 1.3).
  - Under this map, σ(x) is the image of `TauCeti.transvectionUnit` at the indices 0 ≠ 1 with entry x, which is
    AlgebraicKTheory 1.1's e₁₂(x). τ is the image of the swap permutation matrix, and rise_B(x) is the image of the
    diagonal matrix with entries x, x.
  - So the shear laws of 1.1 are the images of `TauCeti.transvectionUnit_zero`, `TauCeti.transvectionUnit_add` and
    `TauCeti.transvectionUnit_inv`.
  - The cube in 1.7 is the image of the instance u = x of `TauCeti.fromBlocksGL_inv_eq_upperBlockGL_mul` (AlgebraicKTheory
    1.3). Here x² = 1, so x is a unit of T(P) with x⁻¹ = x, and the index type is a one-element type.
    - The pinned factorization has six factors.
    - Its first three, σ(x), [1 0; −x 1] and σ(x), multiply to [0 x; −x 0].
    - Its last three multiply to the constant rotation [0 −1; 1 0] = −J = J³.
    - I checked that (σ(x)J)³ = σ(x)·[1 0; −x 1]·σ(x)·J³ = [x 0; 0 x].
  - State it in this grouped form, and do not call the pinned statement a three-factor one.
  - Whether the bijection is stated as a separate clause of 1.1 or recalled from Part I 1.9 is the design's choice. If
    Part I's design states it, cite that.
- **C5 (halves and the centre).** `TauCeti.isIdempotentElem_halfOneAdd_neg` and its companions need an algebra over a
  commutative ring R with `Invertible (2 : R)`.
  - In 3.1 and 3.3(iii), take R to be the centre of the ring, `Subring.center`, using Mathlib's instance
    `Algebra (Subring.center R) R` (Mathlib/Algebra/Algebra/Basic.lean). The half h lies in the centre because it
    inverts the central element 2. The filing's route also says this ("over the centre").
  - The core statement of 3.1 rests on Mathlib's `isIdempotentElem_iff_mul_one_sub_self`. The Tau Ceti declarations
    are its comparison or citation, not a hidden hypothesis.
- **C6 (status words and locators).** T1 as filed.
  - "Proved in the collection's Lean development" is provenance only. Every route is written out.
  - Lean names of the collection appear unbackticked in parentheses after a file, for example "MRP/Shear.lean (s_mul)",
    so that the gate does not take them for pinned names.
  - Pinned Mathlib and Tau Ceti names are backticked and must exist at the pin. All those the filing names were found
    (Suppliers).
- **C7 (the acceptance test).** `Suggested.lean` states the headlines with `sorry`: 1.6, 1.7, 1.8, 2.5, 3.6, 4.10, 5.7,
  5.8, and 6.8 as the proposition of RecordingOnMatchedPairs 5.5. G1 (6.9) is recommended.
  - Neither library has categories with cuts, [Tensor], lengths, packs, table rings, doubling, fees or approximable
    arrays.
  - Restate, with identical bodies, the definitions of Part I's and the family's (AbelianCategoriesWithLength,
    TensorAbelianEnvelopes, TensorAbelianEnvelopesPartVIII) `Suggested.lean` files once they exist. Until then, use the
    minimal encodings fixed by AbelianCategoriesWithLength's brief (its C1). A fee is a structure carrying its nine laws
    as fields: a definition, not sorry'd data.
  - The body of 6.8 must be literally the proposition of Part I's 5.5, so that the two acceptance tests state the same
    theorem.
  - If the encodings grow too large, keep at least 1.6, 2.5, 5.7 and 6.8, and record the rest in Risks.
  - No `set_option`. Import the Mathlib modules used, not all of Mathlib.
- **C8 (consumers, and the filed "why").**
  - The filing names RankAndOrderOfVanishing "§§7, 9, 10(b)". At its open pull request that roadmap has Layers 1–6,
    and its short-model joint statement is 5.4. The filed § numbers are stale.
  - Name RankAndOrderOfVanishing, the later parts of RecordingOnMatchedPairs and the collection's assembly only in the
    README's paragraph on consumers. Name them without filed § numbers, and never in the Scope paragraph or on a
    *Needs:* line, because a consumer named there is read as a supplier edge.
- **C9 (comparisons stay in prose).**
  - Keep these in prose, never in a Dependencies paragraph or on a *Needs:* line:
    - the reading of 2.1 as the rank of ProjectionValuedMeasuresOnRankedRings 1.1(a) on End(P_ij)
      (ProjectionValuedMeasuresOnRankedRingsPartII §2(a));
    - the reference to PositivePrimitiveCategoriesOfDiagrams 2.3 in the comparison after 6.8;
    - every M3 locator.
  - M3 is cited by printed number: Definition 7.13 (p. 722), Theorem 7.16 and Proposition 7.17 (p. 723), the
    paragraphs of its proof (pp. 723–726), (7.6) and Definition 7.18 (p. 724), Theorem 5.65 (p. 536).
- **C10 (generality, as G1 and G2).** The filed statements are at the source's generality: every category with the
  bracketed classes, every finite I, and every fee with any real bound. Two general forms are added beside the filed
  6.8, which stays a final target as filed (Final targets, G1, G2). Their routes use only items of this part and of
  Part I.

## Final targets

Notation and hypotheses are those of RecordingOnMatchedPairs, Notation and conventions, and of filed §1:
- C is a small additive category with cuts with [Tensor] and a length;
- I is a finite set, and packs are on (I, I);
- T(P) is the table ring;
- σ(x) = [1 x; 0 1] ∈ T(P·B);
- d is a fee for (C, I) with bound b (RecordingOnMatchedPairs 5.2);
- D is d on live packs and 0 otherwise, and s(x) = D_(P·B)(σ(x)) (1.2).

"Same hypotheses" below means [Length], [Rectangle], [ProductLength], [ranked], I finite, a fee with any real bound,
and any pack P.

1. **1.6 Products** (filed §1(1.6); MRP/Shear.lean (s_mul)). Same hypotheses. For all x, y ∈ T(P): s(xy) ≤ 4s(x) +
   8s(y).
2. **1.7 Involutions** (filed §1(1.7); MRP/Shear.lean (d_invol)). Same hypotheses. If x ∈ T(P) and x² = 1, then D(x) ≤
   3s(x).
3. **1.8 Equal diagonal blocks** (filed §1(1.8); MRP/Shear.lean (s_tri)). Same hypotheses. For all x, y ∈ T(P): s(x) ≤
   s([x y; 0 x]).
4. **2.5 The square-root bound** (filed §2(2.5); MRP/SmallRank.lean). Same hypotheses, with I nonempty. If δ ≥ 0 and
   len x_ij ≤ δ·rk P_ij for all i, j, then s(x) ≤ √δ.
5. **3.6 Light families** (filed §3(3.6); MRP/RightCost.lean (light)). Assume [Length], [Rectangle], [ProductLength],
   [ranked], [Halves], I finite, and d a fee with bound b. Let P be live, p ∈ T(P) with p² = p, and ε real with
   48(s(p) + b) ≤ ε. Then (p_ij) is ε-light on P (RecordingOnMatchedPairs 5.3).
6. **4.10 Matching at small shear cost** (filed §4(4.10); MRP/Match.lean (Fee.match_cuts)).
   - Hypotheses: [Length], [Rectangle], [ProductLength], [ranked], [Halves], [PureRects], [abelian], [Catalytic]; I
     finite and nonempty; d a fee with bound b.
   - Let e > 0 with b ≤ cap_M(e). Here cap_M is the threshold of the matching scale v(n) = 2/(n + 2), c(n) = 4n of
     4.9.
   - Let P be live, and U, V bounded arrays with len U_ij = rk P_ij − len V_ij for all i, j.
   - Then there are a live pack Q and f ∈ T(P·Q) with gain(f_ij; U^Q_ij, V^Q_ij) = len U^Q_ij for all i, j, and s(f) ≤
     e.
7. **5.7 Dyadic descent** (filed §5(5.7); MRP/Kernel.lean (descent)). Same hypotheses, with I nonempty.
   - Let t, y, r ∈ T(P) with tyr = y, δ ≥ 0, y of relative rank at most δ, s(t) ≤ c and s(ty) ≤ c.
   - Then s(y) ≤ 202ⁿ·c + √(δ/2ⁿ) for every n ∈ ℕ. Nothing is asked of r.
   - Consequently, for e > 0, if tyr = y and s(t), s(ty) ≤ cap_D(e), then s(y) ≤ e. Here cap_D is the threshold of the dyadic
     scale v(n) = 2⁻ⁿ, c(n) = 202ⁿ.
8. **5.8 Kernels** (filed §5(5.8); MRP/Kernel.lean).
   - Hypotheses: those of 4.10, with I finite and nonempty, and with cap_K(e) = min(cap_M(k), k) for k = cap_D(e)/12.
   - If e > 0, b ≤ cap_K(e), P is live and x ∈ T(P) has s(x) ≤ cap_K(e), then ker x is projectable at cost e on P.
   - That is, there are a live Q and p ∈ T(P·Q) projecting onto (ker x)^Q with s(p) ≤ e.
9. **6.8 Compatible projectors of small fee** (filed §6(6.8); MRP/Projection.lean (projection); the statement is
   MRP/Fee.lean (Projection)). This is the proof of RecordingOnMatchedPairs 5.5 as Part I states it, with explicit
   parameters.
   - For ε > 0 take η = ε/1200 and δ = η². For m ∈ ℕ take b = min(η, κ(m, η)) > 0, with κ of 6.6.
   - Let C be [abelian] with [Tensor], [Rectangle], [Biexact], [Length], [ranked], [ProductLength], [Catalytic] and
     [Halves]. Let I be finite and nonempty, d a fee with bound b, P live, and U ≤ V arrays on P, both approximable at
     (m, δ).
   - Then there are a live Q and families p, q of arrows on P·Q such that, for all i, j:
     - p_ij projects onto U^Q_ij, and q_ij projects onto V^Q_ij;
     - p_ij∘q_ij = p_ij;
     - p and q are ε-light on P·Q.
   - If U = V the construction gives p = q (written here).
10. **G1 = 6.9 Compatible projectors along a chain** (written here; general form of 6.8).
    - Hypotheses on C, I and d as in 6.8.
    - For ε > 0 and k ≥ 1 take η = ε/(30·8ᵏ) and δ = η². For m ∈ ℕ take b = min(η, κ(m, η)).
    - Let U_1 ≤ U_2 ≤ ⋯ ≤ U_k be arrays on a live P, each approximable at (m, δ).
    - Then there are a live Q and families p_1, …, p_k on P·Q such that, for i ≤ j:
      - p_i projects onto U_i^Q;
      - p_i∘p_j = p_i = p_j∘p_i;
      - every p_i is ε-light on P·Q.
    - Route.
      - For i = 1, …, k apply 6.7 at η, on P·Q_1⋯Q_(i−1), to U_i amplified by Q_1⋯Q_(i−1). This array is approximable
        at (m, δ) by RecordingOnMatchedPairs 1.7. It gives a live Q_i and p⁰_i of cost at most 2η.
      - Put Q = Q_1⋯Q_k and lift every p⁰_i to P·Q by rise. The cost is unchanged by 1.4(iii), and the lift projects
        onto U_i^Q by 5.1 and RecordingOnMatchedPairs 1.5.
      - Put p_k = p⁰_k and p_i = p⁰_i·p_(i+1).
      - By 5.1, p_i projects onto U_i^Q, since p_(i+1) projects onto U_(i+1)^Q ≥ U_i^Q.
      - p_i·p_(i+1) = p_i, because p_(i+1) is idempotent. Induction gives p_i·p_j = p_i for i ≤ j, and p_j·p_i = p_i
        because im p_i ≤ im p_j.
    - Costs.
      - By 1.6, s(p_i) ≤ 8η + 8·s(p_(i+1)). Hence s(p_(k−j)) ≤ 2η·(11·8ʲ − 4)/7 ≤ 4·8^(k−1)·η.
      - For k = 2 this is 24η, as in 6.8.
      - So 48(s(p_i) + b) ≤ 48(4·8^(k−1) + 1)η ≤ 30·8ᵏ·η = ε, and 3.6 applies.
    - The constant 30·8ᵏ is a sufficient choice, and the design may sharpen it. 6.8 keeps its own constant 1200.
11. **G2 = 6.10 The empty index set** (written here).
    - 6.8 and 6.9 hold also for I = ∅.
    - There is then one pack, and it is live. Take Q the unit pack and all families empty.
    - Every masked family is the empty family. By (F9) with empty families, its fee is at most b ≤ η ≤ ε.
    - So the hypothesis "I nonempty" of RecordingOnMatchedPairs 5.5 is not needed for its conclusion. It is needed
      only by the route, through (F8) in 2.4 and 2.5.

The other filed items are owned and stated as filed:
- 1.1–1.5;
- 2.1–2.4;
- 3.1–3.5;
- 4.1–4.9;
- 5.1–5.6;
- 6.1–6.7.

I checked every identity and constant of the filed routes:
- the block products of 1.5(vii), 1.6, 1.7, 1.8, 3.3(i), 5.5(i)–(iii);
- the sums 2(12 + 1 + 56 + 12) = 162 ≤ 200 in 5.6 and 202ⁿ·(200 + 2) = 202ⁿ⁺¹ in 5.7;
- 4·2η + 8·2η = 24η, 48·25η = 1200η and 48·3η ≤ ε in 6.8;
- 64b + 8μ(e) ≤ 72μ(e) ≤ cap_K(e/12) in 6.5(i).

No error was found.

## Suppliers

All are earlier than this part in the merge order this brief asks for. None cites this part, so there is no cycle.

- **RecordingOnMatchedPairs (Part I; board target #46392, claimed, no brief).** It must come immediately before this
  part. Items used:
  - 1.1, 1.2, 1.5–1.9;
  - 2.1, 2.2, 2.4–2.6;
  - 4.1, 4.5, 4.6;
  - 5.1–5.5.
  These are checked against its filed text (board issue #46392): its 1.9 gives the block rules and left/right, its
  2.4 gives β, its 4.5 and 4.6 give splitting and correction over an index set K, its 5.2 lists (F1)–(F9), and its 5.5
  is the statement proved by 6.8.
- **AbelianCategoriesWithLength (design brief on the board).** Items used: §1(a)–(d); §2(b), (d), (f); §3(c), (d);
  §4(a), (b)(i), (iii), (e), (f).
  - Each was read in its filed text and matches its use. Examples: §4(e) gives len f ≤ rk(target f) and len(gf) ≤ len
    f; §4(f) gives "mono with full length, or epi with full length, is iso" under strictness; §3(d) gives inverses.
  - Its brief lists this part as a consumer of §§1–4.
- **TensorAbelianEnvelopes (design brief).** Items used: 1.1, 1.8, 3.9, 3.10, 3.15, 4.2. Its brief lists them for
  RecordingOnMatchedPairs I–II. Its (4.2) gives rk 1 = 1, rk(X ⊗ Y) = rk X·rk Y and len(f ⊗ g) = len f·len g.
- **TensorAbelianEnvelopesPartV (part-ii brief):** 4.2, the interchange. Its brief lists RecordingOnMatchedPairs II for
  4.2.
- **TensorAbelianEnvelopesPartVI (part-ii brief):** 2.2 and 2.3, the distance on arrows, with d(f, g) = len(im(f − g)).
  Its brief lists this part for exactly these.
- **TensorAbelianEnvelopesPartVIII (part-ii brief):** 1.2–1.5.
  - 1.2 makes (i₀, p₁) short exact, which is what 2.2 uses.
  - 1.3 gives matrix and diagonal arrows, including that a diagonal arrow of isomorphisms is iso.
  - 1.4 tensors a diagram, and 1.5 gives doubling and boxes.
  - Its brief lists this part for 1.2–1.4. 4.2 also uses 1.5.
- **CoherentArithmeticCategoriesPartIV (part-ii brief):** 1.1, the projectors of its filed §1 (Definitions). Its brief
  lists both parts as consumers of §1 only.
- **AlgebraicKTheory (on main, merge order 17):** 1.1 and 1.3. C4 explains how they are cited.
- **For comparison only (prose, C9).** These are named in prose, never in a Dependencies paragraph or on a *Needs:*
  line:
  - ProjectionValuedMeasuresOnRankedRings 1.1(a) and ProjectionValuedMeasuresOnRankedRingsPartII §2(a), whose briefs
    list this part as a consumer;
  - PositivePrimitiveCategoriesOfDiagrams 2.3.
- **Mathlib (pinned), all verified at the pin:**
  - `Pi.isUnit_iff` (Mathlib/Algebra/Group/Pi/Units.lean);
  - `CategoryTheory.isUnit_iff_isIso` (Mathlib/CategoryTheory/Endomorphism.lean; it applies only if the formal setting
    makes End(P_ij) Mathlib's `End`, see R3);
  - `isUnit_one`, `IsUnit.mul`, `isUnit_iff_exists` (Mathlib/Algebra/Group/Units/Defs.lean);
  - `IsIdempotentElem` (Mathlib/Algebra/Group/Idempotent.lean);
  - `IsIdempotentElem.one_sub`, `IsIdempotentElem.mul_one_sub_self`, `IsIdempotentElem.one_sub_mul_self` and
    `isIdempotentElem_iff_mul_one_sub_self` (Mathlib/Algebra/Ring/Idempotent.lean);
  - `LinearMap.IsIdempotentElem.mem_range_iff`, `.isCompl`, `.range_eq_ker_one_sub`, `.ker_eq_range_one_sub`
    (Mathlib/LinearAlgebra/Projection.lean);
  - `Finset.card_insert_of_notMem` (Mathlib/Data/Finset/Card.lean), `Fintype.card_pos` (Mathlib/Data/Fintype/Card.lean)
    and `Finset.induction_on` (Mathlib/Data/Finset/Insert.lean);
  - `Real.le_sqrt_of_sq_le`, `Real.sqrt_le_iff`, `Real.sqrt_sq` (Mathlib/Analysis/Real/Sqrt.lean);
  - `exists_nat_gt` (Mathlib/Algebra/Order/Archimedean/Defs.lean) and `pow_unbounded_of_one_lt`
    (Mathlib/Algebra/Order/Archimedean/Basic.lean);
  - the instance `Algebra (Subring.center R) R` (Mathlib/Algebra/Algebra/Basic.lean), for C5.
- **Tau Ceti (pinned), all verified at the pin:**
  - `TauCeti.halfOneAdd`, `TauCeti.isIdempotentElem_halfOneAdd_neg`, `TauCeti.halfOneAdd_add_halfOneAdd_neg` and
    `TauCeti.halfOneAdd_sub_halfOneAdd_neg` (TauCeti/RingTheory/Idempotents/SquareRootOne.lean; these need
    `[CommRing R] [Algebra R A] [Invertible (2 : R)]`, see C5);
  - `TauCeti.transvectionUnit`, `TauCeti.transvectionUnit_zero`, `TauCeti.transvectionUnit_add`,
    `TauCeti.transvectionUnit_inv` (TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Transvection.lean);
  - `TauCeti.fromBlocksGL_inv_eq_upperBlockGL_mul` (TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Elementary.lean;
    the six-factor form, C4).
- **No additions are asked of any supplier.** The filing asks none. The one bridge it needs, blocks as 2×2 matrices
  (C4), follows from RecordingOnMatchedPairs 1.9 and TensorAbelianEnvelopesPartVIII 1.2, 1.3. Neither pinned library
  has fees, shear costs, categories with cuts or packs: search terms are in the report.

## Consumers

- **RecordingOnMatchedPairs (Part I).** Its 5.5 is proved here (6.8). Its Status line and its outline of the route
  point to this part's items. Part I does not cite this part on a *Needs:* line, so there is no edge from Part I to
  this part. Its statement stays a named statement there, proved here.
- **The later parts of RecordingOnMatchedPairs.** Part I's scope names "records on matched pairs and their displays
  with exact laws; and the recording estimate with the selection of a record". They are not filed on the board.
  - Filed §7 and Part I §6 say that the recording estimate takes 5.5 as an explicit hypothesis, at the lowest universe.
  - The collection's assembly passes it the closed proof 6.8.
  - The estimate applies the theorem at an accuracy proportional to its own. It uses the amplifier and the two
    projectors for a nested pair of approximable arrays attached to a test.
  - G1 is the form a chain of tests would need.
- **Supplier briefs that list this part as a consumer** (by item):
  - AbelianCategoriesWithLength (§§1–4);
  - TensorAbelianEnvelopes (1.1, 1.6–1.8, 2.2, 2.6, 3.9, 3.10, 3.15, 4.1, 4.2, for I and II);
  - TensorAbelianEnvelopesPartV (4.2);
  - TensorAbelianEnvelopesPartVI (2.2, 2.3);
  - TensorAbelianEnvelopesPartVIII (1.2–1.4);
  - CoherentArithmeticCategoriesPartIV (§1);
  - ProjectionValuedMeasuresOnRankedRings (1.1(a));
  - ProjectionValuedMeasuresOnRankedRingsPartII (§2(a));
  - FunctorsOnRankUltraproducts (through Part I only).
- **End goal named by the filing.** RankAndOrderOfVanishing is an open pull request; its short-model joint statement
  is 5.4 at its head. It is reached through the recording estimate and the grid constructions of other roadmaps. It
  does not cite this part, and it is named only in the README's consumers paragraph (C8).

## Sources

The sources are recorded in `packages/RecordingOnMatchedPairsPartII/sources.toml`, which `sources check` reports
with 0 problems. Both are read legally from the authors' own repository, licence class author-page, Apache-2.0.
- **OAI26lib**: the collection's Lean development, openai/math at commit 25d68c0.
  - Restated files, under lean/OAI/NumberTheory/BSD/RADCOM/MRP: Shear.lean (§1), SmallRank.lean (§2), RightCost.lean
    (§3), Match.lean (§4), Kernel.lean (§5), Projection.lean (§6).
  - Consulted: Fee.lean (Projection, the statement of Part I 5.5) and Gain.lean (boostRate, the matching scale).
    Under lean/OAI/NumberTheory/BSD/RADCOM/Cat: Tensor/Cross.lean (ker_mul_pure) and Tensor/Reg.lean (FlatRects from
    Biexact).
  - Every filed line range of the Source lines lands on the declaration it names at that commit (report). Cite by file
    and declaration name.
- **OAI26RHE**: OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, preprint,
  December 19, 2026 edition (M3), in the same repository at the same commit. It is compared only, by printed number,
  and no statement rests on it. Printed pages equal page positions. The locators are those of C9, checked in the text.
- **Mathlib and Tau Ceti** are cited at their pins by declaration (Suppliers).
- **AlgebraicKTheory** cites Weibel, *The K-book*, Chapter III, for 1.1 and 1.3. This part cites AlgebraicKTheory, not
  the book.

No text is missing, so the job writes no `needs-references.toml`.

## Risks

- **R1 (every supplier but AlgebraicKTheory is board-only).** Part I is a claimed target without a brief. The other
  suppliers are triaged designs, with no roadmap on main, no content pull request and no place in the merge order.
  - The design cites them at their filed numbering in the bare form of C3. It must re-check every citation when their
    designs land, Part I's first.
  - If Part I's design renumbers or moves an item (for instance the block rules of 1.9, or the projector onto U along
    V of its Notation), the citations here move with it.
- **R2 (the acceptance test has no pinned base).** Neither library has categories with cuts, a strict symmetric tensor
  product on them, lengths, packs, table rings, doubling, fees or approximability.
  - `Suggested.lean` must restate minimal definitions, identical to those of Part I and the family once they exist
    (C7).
  - The encoding of a fee (a real function on all families of arrows of all packs, with laws only on automorphism
    arrays of live packs) and of the doubling pack is large. Elaboration can only be checked against minimal
    encodings until the base's acceptance test exists.
- **R3 (the formal setting is fixed elsewhere).** AbelianCategoriesWithLength's brief (its C1) fixes the encoding: total
  composition, and arrows not typed by their ends. Mathlib's `CategoryTheory.isUnit_iff_isIso` applies only if
  End(P_ij) is Mathlib's `End`. Otherwise the unit criterion of the Notation rests on `Pi.isUnit_iff` and
  AbelianCategoriesWithLength §§2(f), 3(d), as the filing also says.
- **R4 (machine-written, unrefereed source).** Statements and routes are restated from an unrefereed Lean development.
  The routes are written out (T1), and I checked their arithmetic (Final targets). The design must still check each
  identity, in particular the block computations in T(P·B·B) of 1.8 and the transport π of 1.4(iii).
- **R5 (universes and nonemptiness).** Part I states 5.5 as one proposition for each universe of I, and the
  collection's assembly uses the lowest. 6.8 proves it for every universe. (F8) divides by |I|, so 2.4, 2.5 and every
  item that uses them ask I nonempty. G2 shows that the conclusion of 5.5 holds for I = ∅ without that hypothesis.
- **R6 (G1 and G2 are written here).** They are not in the source. Their routes are given above and use only 6.7,
  5.1, 1.4(iii), 1.6, 3.6, (F9) and Part I's 1.5 and 1.7. If the design finds a gap in G1's induction, G1 becomes a
  Remark, and 6.8 stays as filed.
