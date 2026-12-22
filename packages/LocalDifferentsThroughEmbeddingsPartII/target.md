Verdict: part-ii
Name: LocalDifferentsThroughEmbeddingsPartII
Base: LocalDifferentsThroughEmbeddings
Owner: none

# Local differents through embeddings, Part II: the laws of local differents and root discriminants

Filed as board issue #42587. The design reads the whole filed text in
`packages/LocalDifferentsThroughEmbeddingsPartII/filed.md`. This brief records the verdict and
binds the design to G1–G8 below. The most important:
- G1: seven filed targets cite this part by its filed numbers (laws 1–13 of §1(a), §1(b), §1(c),
  §2(a)–(l)). The filed numbers stay recoverable.
- G2: the filed sections cite each other: the routes of §1 use §2(b), (f), (g), and the Needs line
  of §2 names §1. The design breaks this cycle. The theorem that the class holds (filed §1(b))
  moves after the lemmas of filed §2.
- G3: the classical meaning of the local different, localDiff(K, e) = d_𝔭(K)·log p with
  idx(K, e) = e_𝔭, becomes a final target (2(b′)). Part I's §4 Remark says that this part states
  it. The filing leaves it as prose.
- G5: the addition (A2) is asked of RamificationOfCompleteDiscretelyValuedFields. Its clauses
  (i)–(iii) restate library facts in normalised relative form over a wider base. The new content
  is the subadditivity in (iv), (v), and (vi).

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | LocalDifferentsThroughEmbeddings | target #42586, claimed; no triage file yet |
| II | this roadmap | target #42587 |

**Why `part-ii`.** The filing describes a two-part roadmap. Part I covers number fields inside ℂ,
pads ℂ → ℂ_p, contacts and local differents, places, heights, divisors, worlds and the adelic sum.
Part II states the laws that local differents and root discriminants obey. It also states the
lemmas of their proof that other roadmaps cite. Part II uses Part I's objects (fixers, pads, padQ,
padAlg, ur, inertia, contact, localDiffAt, localDiff), and Part I's filing says that nothing in
Part I uses Part II. So this part continues Part I in the same direction of supply. The verdict is
not merge-into: Part I is already twelve sections, and the filer split the material where the
dependency splits it.

**No merge, not a duplicate.** I compared the target, object by object, with every open target and
design on the board, with main and the open roadmap pull requests, and with the pinned Mathlib and
Tau Ceti. The report has the detail.
- *LocalDifferentsThroughEmbeddings* (#42586) defines localDiff and its pieces (§4) and states the
  class of place data (§8). It states no law of local differents. Two of its remarks point forward
  to this part: §4 Remark ("Part II states this") and §8 Remark (field 7 follows from the sharp
  extension bound). This part is its continuation, not a second owner.
- *RestrictionSpacesOfStationsPartIII* (design #42932) owns 2(d′): diffLog ≥ 0, its vanishing, and
  R_K = Σ_p diffLog(K, p). Those statements are per prime. This part's §2(f)–(g) are per
  embedding: the mean formula and the sum formula −log‖disc K‖_p = Σ_v localDiffAt(v). These are
  different statements, and this part uses the per-prime sum only through Part I §8(c).
- *PressureLawsAndTaggedPacketsPartIII* (design #42514) owns Unram, diffLog and §6(e)/(e′):
  diffLog(K, p) ≥ (log p)/2 for Galois K with p | disc K, and
  v_p(disc K) ≥ Σ_𝔭 f_𝔭(e_𝔭 − 1). Filed §2(b) here is the bound localDiff(K, e) ≥ (log p)/2,
  embedding by embedding and for every number field. With law 9 it gives that §6(e). This part is
  a consumer of that design: it uses its conventions.
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (#42741) §2 derives corollaries from this part:
  transport, a uniform bound, and "small differents give an unramified field". It cites
  §§1(a)–(c), 2(b)–(d), 2(i)–(l). It is a consumer.
- *Libraries and the tree.* Neither library nor any roadmap has pads, contacts, the inertia orbit
  of an embedding, or the class. What they have is the local theory: the normalised different over
  nonarchimedean local fields, Hilbert's formula, the subgroup formula, the different bounds, and
  root discriminants. They cover clauses (i)–(iii) of (A2) and parts of (iv), (vi) (Suppliers).
  Laws 13 and the last clause of §1(c) are in Tau Ceti in standard form (Suppliers). Law 11
  (subadditivity of log root discriminants under composita) is not. The tree uses it once without
  a statement: in a route of RiemannHypothesisForDirichletLFunctions/ThetaChainsOnDefiniteUnitaryGroups.

## Scope

**What this part owns.** One layer as filed, "the laws of local differents", with the comparison:

1. *The class of laws* (filed §1). For number fields K, L ⊆ ℂ, a prime p, a pad e at p and an
   automorphism g of ℂ, the class Pads is the conjunction of laws 1–13:
   - the uniformiser (law 1) and inertia acting trivially on residues (law 2);
   - localDiff ≥ 0, monotone along the inertia criterion, zero exactly when inertia fixes K
     (laws 3–5);
   - subadditive under composita (law 6), with the extension bound log p + log d (law 7);
   - transport under g (law 8);
   - the Galois value diffLog (law 9) and the unramified criterion (law 10);
   - the root-discriminant laws 11–13.
   - The class holds: the Lean proves it by a closed term (filed §1(b)).
   - The consequences (filed §1(c)) follow from the laws as written.
2. *Lemmas of the route used elsewhere* (filed §2). For K ⊆ ℂ a number field and e a pad at p:
   - stab(K, e), Orbit(K, e), emb, idx and rad;
   - uniformisers and clusters (a), the contact formula with its lower bounds (b);
   - fibres (c), the relative contact formula (d), the sharp extension bound (e);
   - averages (f), the sum formula for the discriminant (g), the last break (h);
   - representatives, distinct conjugates, integral interpolation, and costs at every uniformiser
     of K·ur e ((i)–(l)).
3. *Comparison with the manuscript* (filed §3), one line per difference.

**Boundaries.**
- *Part I* owns:
  - the objects Amb, AutC, fixer, Pad, padQ, padAlg, contact, localDiffAt, localDiff, ur, inertia;
  - isometric transport (§3(e)) and the centre of an embedding (§9(a));
  - the averages over extensions (§11(c));
  - the class of place data (§8), with its field 7, which 2(e′) below proves.
- *PressureLawsAndTaggedPackets* (Part I) owns n_K and R_K = log|disc K|/n_K. This is
  Real.log of Mathlib's `NumberField.rootDiscr`.
- *PressureLawsAndTaggedPacketsPartIII* owns Unram(K, p) ⟺ p ∤ disc K and
  diffLog(K, p) = −log‖disc K‖_p/n_K.
- *The local theory* stays in the tree and the libraries:
  - normalised differents over a complete discretely valued base go into
    RamificationOfCompleteDiscretelyValuedFields through the addition (A2);
  - this part uses them for the completions of number fields and restates none of them.
- *No upper numbering.* The manuscript bounds the last upper break; the Lean has no upper
  numbering. The comparison says so (filed §3). This part does not state it.

## Corrections and generality (binding on the design)

**G1. Filed ids stay recoverable.** Seven filed targets cite this part item by item (Consumers):
- §1 and §1(a), with laws 1–13 by number;
- §1(b) ("closed by a term") and §1(c);
- §2(a), (b), (c)–(d), (f), (h), (i), (j), (k), (l).

The tree's READMEs use `layer.section` ids.
- Recommended: 1.1 ← filed §1(a) and (c); 1.2 ← filed §2; 1.3 ← filed §1(b) (G2); 2.1 ← filed §3.
- Conventions carries a table from every filed id to its README id.
- Keep the clause letters (a)–(l), the law numbers 1–13 and the collection's names: Pads, Pad,
  stab, Orbit, emb, idx, rad, rel, cost, rep, contact.

**G2. Break the cycle between filed §1 and §2.** As filed:
- the T1 routes of laws 9–12 use §2(f), (g);
- the routes of laws 4–7 read localDiff through §2(b);
- the Needs line of §2 names "§1" for (A2) and for "law 4 of §1(a)".

The statuses require a route to use earlier sections only. So:
- 1.1 states the class (a definition, no route) and the consequences of filed §1(c). These are T1
  from the class as written, as filed.
- 1.2 (filed §2) needs no law of the class:
  - it cites (A2) through its supplier (Suppliers), not "§1";
  - it states in its own route the one fact taken from the route of law 4: g ↦ e∘g∘e⁻¹ maps
    inertia e onto the inertia group of ℚ_p, through PadicPeriodRings §§0.5, 1.1;
  - it orders its clauses so that 2(b′) (G3) precedes (c)–(h).
- 1.3 states the theorem that the class holds (filed §1(b)) with the classical routes of laws
  1–13 (T1, through 1.2 and (A2)), and the Lean's term as locator: (OAI26lib:
  ShaFiniteness/Pad/Global.lean, `pads`).
- No Needs line of 1.1 or 1.2 names 1.3.

**G3. The classical local different: new final target 2(b′).** Let K ⊆ ℂ be a number field and e
a pad at p. Let 𝔭 be the centre of e|_K (Part I §9(a)), K_𝔭 the completion, and e_𝔭, f_𝔭 its
ramification index and residue degree. Then:
- (i) idx(K, e) = e_𝔭, and
  localDiff(K, e) = (v_𝔭(𝔇_K)/e_𝔭)·log p = `TauCeti.localRootDiscrExp` ℚ_p K_𝔭 · log p;
- (ii) diffLog(K, p) = Σ_(𝔭 | p) (e_𝔭 f_𝔭/[K : ℚ])·(v_𝔭(𝔇_K)/e_𝔭)·log p. This is the
  expression of the manuscript's Definition 2.7 (OAI26TSF, p. 20).

Further requirements:
- Part I's §4 Remark says Part II states (i). The filing argues it only in a route ("Classical
  reading … not a statement of the Lean").
- It is the statement that ties the collection's embedding-based localDiff to the library's
  normalised different. A general library needs it, and the routes of laws 4–7 and (h) use it.
- *Status:* T1, written here; not in the collection's Lean.
- *Route:* the filed classical reading of §2's Route, through:
  - (A1) (Part I §6) and (A2)(i)–(iii);
  - Tau Ceti `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers`
    and `IsDedekindDomain.HeightOneSpectrum.differentExponent_adicCompletion_eq_multiplicity_differentIdeal`;
  - `TauCeti.localRootDiscrExp_eq_differentExponent_div_ramificationIndex`;
  - Mathlib `NumberField.absNorm_differentIdeal`.
- *Check:* K = ℚ(√2), p = 2 gives 3/2·log 2; K = ℚ(√−1) gives log 2. These are SmallRamificationAndAbelianVarietyBaseCases
  §1.1's values δ(ℚ₂(√2)) = 3/2 and δ(ℚ₂(i)) = 1, and Part I §4's Check.

**G4. Field 7 of the class of place data: new final target 2(e′).** For K ⊆ ℂ a number field
Galois over ℚ and every prime p: diffLog(K, p) ≤ log p − log‖[K : ℚ]‖_p.
- Route (T1):
  - apply 2(e) with ℚ ⊆ K, where stab(ℚ, e) = inertia e and r = idx(K, e);
  - localDiff(ℚ, e) = 0 (filed §1(c));
  - for K Galois, fixer K is normal, so idx(K, e) is the order of the image of inertia e in
    AutC/fixer K ≅ Gal(K/ℚ) (Part I §2(b)–(c)), and divides [K : ℚ];
  - so −log‖r‖_p ≤ −log‖[K : ℚ]‖_p, and law 9 turns localDiff into diffLog.
- Part I's §8 Remark says field 7 "follows from the sharp extension bound of Part II". Part I is
  upstream and may only point here in prose.
- The Lean proves the field by a trace-dual argument instead (OAI26lib:
  RankCircuits/Place/Wild.lean, `diff_bound`): comparison only.
- A second classical route is Completed/NumberFieldArithmetic §6.4: v_P(𝔇) ≤ e − 1 + v_P(e), with
  e_p | [K : ℚ].
- If a roadmap earlier in the merge order states the same inequality first, the design cites it
  instead of proving it again.

**G5. The addition (A2): where it goes and what is new.**
- *Placement.* The filing asks RamificationOfCompleteDiscretelyValuedFields "§3a.1 with the
  addition (A2)".
  - §3a.1 is about one finite Galois L/K with group G and separable residue extension where
    stated.
  - (A2) is about the finite subextensions of a fixed separable closure over a perfect residue
    field. That is the setting of that roadmap's Layer 4a.
  - Its §4a.3 already proves that d/e is unchanged by completed maximal unramified base change.
  - Recommended: a new section of Layer 4a after §4a.3, titled by its mathematics (normalised
    differents of finite separable extensions).
  - Until a package writes it, this README cites it in layer form: "RamificationOfCompleteDiscretelyValuedFields
    Layer 4a (the addition (A2), its section on normalised differents)", never by an id it does not
    have.
  - The addition is written into the supplier by a package lane, not by this design.
- *What is already stated* (cite, do not restate; Suppliers has the declarations):
  - over nonarchimedean local fields, Tau Ceti has, for every finite separable F′/F of local
    fields:
    - the tower law and nonnegativity (i)–(ii);
    - vanishing exactly for unramified extensions, and invariance under an unramified top step (ii);
    - both bounds e − 1 ≤ δ ≤ e − 1 + v(e), and the tame value 1 − 1/e (iii);
  - the subgroup formula of (iv): globally, Completed/NumberFieldArithmetic §6.5 with its Tau
    Ceti theorem; locally, inside the proof of PadicExtensionFamilies §2.3;
  - (vi) for one subgroup: Tau Ceti's displacement formula, which holds for an arbitrary finite
    subgroup H with C the H-invariants.
- *What the addition adds:*
  - the relative normalised form d(F′/F) = v_F′(𝔇_(F′/F))/e_F′ over a complete discretely valued
    base with perfect residue field, for (i)–(iii);
  - d(F) ≥ 1/2 for every ramified F (iii);
  - the subadditivity d(F₁F₂) ≤ d(F₁) + d(F₂) (iv);
  - the last-break comparison (v);
  - the nested-subgroup identity (vi). It is two applications of Tau Ceti's formula and a coset
    regrouping.
- (A2) is checked in the report clause by clause. I found no mathematical error.
- The cases this part uses are K = ℚ_p and finite unramified extensions of ℚ_p: local fields.
  If the package lane finds the wider base too costly, see Risk R3.

**G6. Locators.**
- The manuscript is cited by printed number and page, never by line of its text:
  - Definition 2.3 (p. 18);
  - Definition 2.7 (p. 20);
  - the paragraph after Definition 2.7, which states the bounds (pp. 20–21): the relative bound
    1 + v_q(e) on p. 20, and subadditivity with the twice-the-largest bound on pp. 20–21.
- The filed "l.815", "l.929", "l.939–970", "l.945", "l.963–970" are lines of the LaTeX and are
  replaced by these.
- The Lean is cited as the family cites it, by key, path and declaration name, without line
  numbers, for example (OAI26lib: ShaFiniteness/Pad/Relative.lean, `sum_cost_fiber`,
  `localDiff_tower`).
- The filed Source lines give declaration names for most clauses. The design keeps them.

**G7. Statuses.**
- Keep the filed status words:
  - the class and §2(a)–(l) are proved in the collection's Lean development;
  - the routes written here are T1 through (A1), (A2) and the earlier sections (after G2);
  - the Lean's own route (filed Remark, no completions) is T2;
  - 2(b′) and 2(e′) are T1, written here, and not in the collection's Lean.
- The README must not upgrade the T2 remark.
- Laws 13 and "R_L ≤ R_K for L ⊆ K" (filed §1(c)) have standard forms in Tau Ceti. Their routes
  cite those forms (Suppliers). The Lean's derivation of the second from law 12 stays a remark.

**G8. Checks kept.** The filed Checks of §1 and §2 are correct (report).
- K = ℚ(√2) ⊆ L = ℚ(ζ_8) at 2: 3/2·log 2 and 2·log 2, against the bounds 3.5·log 2 and
  2.75·log 2.
- ℚ ⊆ ℚ(√−1) at 2: log 2 ≤ 2·log 2.
- Add a Check at an odd prime with tame ramification. For example ℚ(√3) at 3: idx = 2, each
  nontrivial cost (log 3)/2, so the minimum of 2(b) is attained.

## Final targets

All for number fields K, L ∈ Amb (subfields of ℂ), a prime p, a pad e : ℂ → ℂ_p at p and
g ∈ AutC. The notation is Part I's.

1. **The class of laws and its theorem** (filed §1(a)–(b); 1.1 and 1.3 under G1–G2).
   - Pads is the conjunction of laws 1–13 exactly as filed (OAI26lib:
     ShaFiniteness/Pad/API.lean, class `Pads`).
   - Pads holds (OAI26lib: ShaFiniteness/Pad/Global.lean, `pads`).
   - Statuses: definition; theorem proved in the collection's Lean, T1 by the routes of 1.3.
2. **Consequences** (filed §1(c)) as filed (OAI26lib: ShaFiniteness/Pad/API.lean, namespace
   `Pads`: `localDiff_mono`, `localDiff_local`, `unram_iff_inertia`, `unram_le`, `unram_mono`,
   `unram_sup`, `unram_map`, `localDiff_bot`, `localDiff_bound`, `rdLog_mono_of_localDiff`,
   `rdLog_mono`). T1 from 1.1.
3. **The contact formula** (filed §2(b), headline as filed):
   - localDiff(K, e) = Σ_(a ∈ Orbit(K, e)) cost(a);
   - cost(a) ≥ (log p)/idx(K, e) for a ≠ 1;
   - localDiff(K, e) = 0 iff Orbit(K, e) is trivial, and ≥ (log p)/2 otherwise.
   - (OAI26lib: ShaFiniteness/Pad/Contact.lean, `diff_eq`, `cost_lb`, `diff_lb`.)
4. **2(b′), the classical local different** (G3). New. T1.
5. **The sharp extension bound** (filed §2(e), headline). If stab(L, e) ≤ stab(K, e) and
   r = rel(L, K, e), then localDiff(L, e) ≤ localDiff(K, e) + log p − log‖r‖_p. With the fibre
   identity and the derivative bound as filed. (OAI26lib: ShaFiniteness/Pad/Extension.lean,
   `extension_rel`.)
6. **2(e′), field 7 of the class of place data** (G4). New. T1.
7. **The sum formula for the discriminant** (filed §2(g), headline).
   - −log‖disc K‖_p = Σ_(v : K → ℂ_p) localDiffAt(v);
   - hence diffLog(K, p) is the mean of localDiffAt over the [K : ℚ] embeddings;
   - and p ∤ disc K iff every localDiffAt(v) = 0.
   - (OAI26lib: ShaFiniteness/Pad/Discr.lean, `discr_sum`.)
8. **The last break** (filed §2(h)). If localDiff(L, e) ≠ 0, some g ∈ inertia e does not fix L,
   and localDiff(L, e) ≤ 2·localDiff(K′, e) for every number field K′ ⊆ L not fixed by g.
   (OAI26lib: ShaFiniteness/Pad/Join.lean, `last_break`.)
9. **The remaining lemmas cited by consumers** (filed §2(a), (c), (d), (f), (i)–(l)) as filed.
   Their declarations:
   - OAI26lib: ShaFiniteness/Pad/Orbit.lean, `rep` with `rep_mk`, `rep_one`, `rep_smul`,
     `rep_norm`;
   - Radius.lean, `Uniform`, `exists_uniform`, `cluster_iff`;
   - Expansion.lean, `Uniform.expand`;
   - Relative.lean, `sum_cost_fiber`, `localDiff_tower`;
   - Global.lean, `diffLog_avg_up`, `diffLog_sup`, `diffLog_le`.
10. **Comparison with the manuscript** (filed §3), with the locators of G6. Two differences:
    - the relative bound: M2's 1 + v_q(e) against law 7 and 2(e);
    - the last upper break: M2 bounds it, the Lean has no upper numbering.

The headlines of the filing are items 1, 5 and 7. The general forms added beside them are items
4 and 6.

## Suppliers

In the merge order before this roadmap (all on main unless marked):

- **LocalDifferentsThroughEmbeddings** (Part I, base; target #42586, claimed). It supplies:
  - §§1–2: Amb, AutC, fixer, invariants, Galois correspondence for subfields of ℂ;
  - §3: pads, padQ, padAlg, transport, §3(e) isometry;
  - §4: contact, localDiffAt, localDiff, ur, inertia, and the §4 Remark;
  - §6 with the addition (A1) to GlobalFields §0.4: the n_w embeddings above a place;
  - §8(c): diffLog ≥ 0 and R_K = Σ_p diffLog;
  - §9(a): the centre of an embedding, for 2(b′);
  - §11(c): averages over extensions, for §2(f).
  - Cite Part I by the ids its design adopts (Risk R1).
- **PressureLawsAndTaggedPackets** (Part I; open PR #7656): Conventions, n_K and
  R_K = log|d_K|/n_K.
- **PressureLawsAndTaggedPacketsPartIII** (design #42514): Notation and §6: Unram, diffLog, and
  integral weak approximation (in the T2 remark only). Its triage maps filed §6 to 3.6. Cite
  whichever id its README has.
- **RamificationOfCompleteDiscretelyValuedFields**:
  - §3a.1: lower groups, H_i = H ∩ G_i, `TauCeti.IsLocalRing.lowerIndex`, monogenicity, and
    Hilbert's formula;
  - §4a.3: d/e invariant under completed maximal unramified base change;
  - the addition (A2) (G5), cited in layer form until written.
- **PadicPeriodRings** §0.5 (inertia acts trivially on residues) and §1.1 (Galois automorphisms
  extend isometrically to ℂ_p): laws 2, 4 and G2.
- **GlobalFields** §0.4 with the addition (A1) requested by Part I §6: the classical reading
  in 2(b′) and §2(g).
- **SmallRamificationAndAbelianVarietyBaseCases** §1.1 (`localRootDiscrExp` over ℚ_p): 2(b′).
- **Completed/NumberFieldArithmetic** §6.4 (e − 1 ≤ v_P(𝔇) ≤ e − 1 + v_P(e)) and §6.5 (the
  subgroup formula): 2(e′) and the comparison in G5.
- **PadicExtensionFamilies** §2.3 (the subgroup formula inside a proof) and **ExplicitNumberFields**
  §0.7 (Serre's bound for relative discriminants): comparison only.
- **Mathlib.**
  - `IntermediateField`, `NumberField.ringOfIntegers`, `NumberField.discr`;
  - `NumberField.rootDiscr` (R_K = log rootDiscr K), `IsGalois`;
  - `PadicComplex`, `PadicAlgCl`;
  - `NumberField.absNorm_differentIdeal` (§2(g), 2(b′));
  - `differentIdeal_eq_differentIdeal_mul_differentIdeal` (the ideal form behind (A2)(i));
  - `conductor_mul_differentIdeal`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`,
    `NumberField.discr_eq_discr_of_algEquiv`.
- **Tau Ceti** (each found in the pinned tree):
  - The normalised different:
    - `TauCeti.localRootDiscrExp` and `TauCeti.localRootDiscrExp_eq_differentExponent_div_ramificationIndex`;
    - `TauCeti.localRootDiscrExp_nonneg`, `TauCeti.localRootDiscrExp_eq_zero_iff`;
    - `TauCeti.localRootDiscrExp_eq_one_sub_inv_iff`, `TauCeti.localRootDiscrExp_lt_one_iff`;
    - `TauCeti.localRootDiscrExp_tower`, `TauCeti.localRootDiscrExp_le_of_tower`,
      `TauCeti.localRootDiscrExp_eq_of_tower_iff`.
    - File: NumberTheory/LocalField/Discriminant/Normalized.lean.
  - The different exponent:
    - `TauCeti.differentExponent_tower`, `TauCeti.differentExponent_eq_zero_iff`;
    - `TauCeti.ramificationIndex_sub_one_le_differentExponent`;
    - `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`,
      `TauCeti.differentExponent_bounds_of_wild`;
    - `TauCeti.differentExponent_eq_finsum_lowerRamificationGroup`.
  - Subgroups and displacements:
    - `IsDedekindDomain.HeightOneSpectrum.ramificationIdx_mul_multiplicity_differentIdeal_fixedField`;
    - `TauCeti.IsLocalRing.addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top` (any finite H).
  - Completions:
    - `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers`;
    - `IsDedekindDomain.HeightOneSpectrum.differentExponent_adicCompletion_eq_multiplicity_differentIdeal`.
  - The maximal unramified extension:
    - `TauCeti.maximalUnramifiedExtension_eq_adjoin`;
    - `TauCeti.mem_maximalUnramifiedExtension_of_pow_eq_one`;
    - `IntermediateField.le_maximalUnramifiedExtension_iff`.
  - Root discriminants:
    - `RingEquiv.rootDiscr_eq`: law 13 in standard form;
    - `TauCeti.NumberField.rootDiscr_le_of_extension`: rd(F) ≤ rd(K) along any F → K, the last
      clause of filed §1(c) in standard form;
    - `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr`: the coprime case of law 11
      with equality, a comparison only.

**The addition (A2), clause by clause** (searched by object in Mathlib, Tau Ceti and the tree;
report):

| Clause | Already stated | Recorded as addition |
| --- | --- | --- |
| (i) towers | local fields: `differentExponent_tower`, `localRootDiscrExp_tower`; ideal form: Mathlib `differentIdeal_eq_differentIdeal_mul_differentIdeal` | relative normalised form over a perfect-residue complete base |
| (ii) d ≥ 0, = 0 iff unramified, d(FE) = d(F) | local fields: `localRootDiscrExp_nonneg`, `localRootDiscrExp_eq_zero_iff`, `differentExponent_eq_zero_iff`, `localRootDiscrExp_eq_of_tower_iff`; over ℚ_p SRAVBC §1.1 | the same over the wider base, relative form |
| (iii) two-sided bound, d ≥ 1 − 1/r, d ≥ 1/2 | local fields: `ramificationIndex_sub_one_le_differentExponent`, `differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`, `localRootDiscrExp_eq_one_sub_inv_iff`; NFA §6.4 globally | normalised form over the wider base; "d ≥ 1/2 for every ramified F" |
| (iv) subgroup formula; subadditivity | formula: NFA §6.5 and its Tau Ceti theorem (global), PEF §2.3 proof (local) | the formula over the wider base; subadditivity (nowhere) |
| (v) last break | nowhere | whole clause |
| (vi) two nested subgroups | one subgroup: `TauCeti.IsLocalRing.addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top` | the nested identity (two applications and a coset regrouping) |

## Consumers

Filed targets that cite this part (each id exists in the filed text):
- **EllipticCurveTorsorPoints** (#42643): §1, §1(a), §1(c).
- **EllipticCurveTorsorPointsPartII** (#42644) and **PartIII** (#42645): §1 (the class and its
  closed term).
- **EllipticCurveTorsorPointsPartIV** (#42646): §1(a) laws 1, 3, 4, 6, 7, 8, 10, 11, 12, 13
  (it calls them "items"); §1(b); §1(c).
- **EllipticCurveTorsorPointsPartV** (#42647): §§1–2; §1(a) laws 2, 3, 4, 8, 9, 10; §1(b); §1(c);
  §2(a), (b), (f), (h), (k).
- **AmbientAbelianVarietiesPartIII** (#42679): §1(a) law 2; §1(b).
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (#42741): §§1–2; §1(a) laws 2, 4, 5, 7, 9,
  10, 12; §1(b); §1(c); §2(b), (c)–(d), (i), (j), (k), (l).
- **LocalDifferentsThroughEmbeddings** (Part I): prose pointers only. Its §4 Remark points to 2(b′)
  and its §8 Remark to 2(e′). Part I is upstream: its design must not put this part on a Needs
  line.
- On main, RiemannHypothesisForDirichletLFunctions/ThetaChainsOnDefiniteUnitaryGroups uses "log
  root discriminants are subadditive under composita" inside a route without a statement. Law 11
  states it. This is a note for a later revision there, not a Needs edge here.

## Sources

Recorded in `packages/LocalDifferentsThroughEmbeddingsPartII/sources.toml`. All are readable
legally or settled.
- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: the authors' repository openai/math at commit 25d68c0, file paper.pdf. Class
    author-page, certified, the same key and file as the rest of the family.
  - Locators: Definition 2.3 (p. 18); Definition 2.7 and the paragraph after it (pp. 20–21).
    Printed pages equal page positions.
  - For: §3 (2.1) and 2(b′)(ii).
- **OAI26lib.** The formal library in the same repository, commit 25d68c0. Class author-page,
  certified, consulted as text, not built.
  - Keyed by ShaFiniteness/Pad/Global.lean.
  - Also read through the service: ShaFiniteness/Pad/{API, Orbit, Radius, North, Expansion,
    Contact, Columns, Det, Discr, Fiber, Relative, Extension, Join}.lean and
    RankCircuits/Place/Wild.lean.
  - Cited by path and declaration name (G6).
- **Serre1979.** J.-P. Serre, *Local Fields*, GTM 67 (DOI 10.1007/978-1-4757-5673-9). Paywalled,
  recorded `uncertified`, the key the board already uses.
  - Locators, as the tree cites them: Ch. I §6, Proposition 18 (Eisenstein generators); Ch. III
    §6, Proposition 13 (the different bounds); Ch. IV §1, Propositions 2 and 4 (lower groups of a
    subgroup, Hilbert's formula).
  - For: the classical routes of 1.3 and 2(b′). The routes themselves cite the library
    declarations above.

No text is missing; `needs-references.toml` is not needed.

## Risks

- **R1. The base is not designed yet.** Part I (#42586) is claimed, with no triage file.
  - Part II cites Part I by its filed ids: §§1–4, §6 with (A1), §8(c), §9(a), §11(c).
  - If Part I's design renumbers to `layer.section` ids, this design follows Part I's table.
  - If Part I's triage changes (A1) or the definition of localDiff, the routes of 2(b′) and §2(g)
    change with it.
- **R2. Suppliers still in review.**
  - PressureLawsAndTaggedPackets (PR #7656) and PressureLawsAndTaggedPacketsPartIII (design
    #42514) own R_K, Unram and diffLog.
  - The merge order must place them, and Part I, before this roadmap.
- **R3. The addition (A2).**
  - It is written into a roadmap on main by a package lane. Until then it is cited in layer form
    (G5).
  - The wider base (perfect residue field, relative extensions) costs more than the local-field
    case this part uses. Clauses (iv)–(vi) are new to every library.
  - If the package lane cannot write the wider base, the fallback is (A2) for nonarchimedean
    local fields over Tau Ceti's API. Laws 4–7 and (h) need no more. That narrowing needs a
    human decision, since a general library is the default.
- **R4. The acceptance file.** `Suggested.lean` must restate, as simple definitions against
  pinned Mathlib:
  - Part I's objects: Amb as `IntermediateField ℚ ℂ`, AutC as `ℂ ≃+* ℂ`, Pad p as
    `ℂ ≃+* PadicComplex p`, padQ, ur, inertia, contact, localDiffAt, localDiff;
  - PLTP's rdLog, diffLog and Unram;
  - stab, Orbit, idx, rad.
  - None as sorry'd data. The finite sums over ring maps K → ℂ_p need a `Fintype` or `finsum`
    convention, as Part I's §4(a) fixes it.
  - The class Pads is a `Prop` structure. Its theorem and items 3–8 are the headlines. The
    file is sizeable but needs nothing above the library.
- **R5. The cycle** (G2). If the design keeps the filed order, a reviewer will find §1 ↔ §2.
- **R6. Machine-written sources.**
  - The collection's Lean and manuscript are machine-written and unrefereed.
  - The triage read the files at commit 25d68c0. It confirmed the class (13 fields, as filed), the
    closed term and the declarations of the headline clauses (report). It did not build them.
  - The README keeps "proved in the collection's Lean development" and adds no status the
    reading does not support.
- **R7. Homonyms.** These are defined at first use and kept apart:
  - Pads (the class) and Pad (an isomorphism ℂ → ℂ_p);
  - cost (a contact on the orbit) and Part I's adelic cost and bill;
  - rad (p^(−1/idx)), not a radical;
  - Orbit (a coset space of inertia), not `MulAction.orbit`;
  - contact (a valuation of a difference), not contact geometry;
  - "different": the collection's localDiff against the library's `differentIdeal`,
    `differentExponent` and `localRootDiscrExp`.
