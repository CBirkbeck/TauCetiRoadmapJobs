Verdict: part-ii
Name: GaussianFamiliesOfFlagsPartIII
Base: GaussianFamiliesOfFlags
Owner: none

# Gaussian families of flags, Part III: registers and gates on bit strings, Gaussian families with their gate action and dial, chambers, transfer, the uniform probability of bit events with balanced readings, and reading flags

Filed as board issue #46259. The filed text (`packages/GaussianFamiliesOfFlagsPartIII/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design to
the conventions C1–C8, the general statements G1–G5 and the notes N1–N3 below. The report
(`reports/TARGET-GaussianFamiliesOfFlagsPartIII.md`) records the searches.

## Scope

**Why `part-ii`.** The filing announces one roadmap, GaussianFamiliesOfFlags, in four groups (lattices,
maps, sums and scores; finite-step flags and grids; registers, Gaussian families and reading flags;
direct decompositions and the descent step) and is its third group. It continues the first group in the
same direction and cites only it: Part I §§1(b)(6), 2(a)(1), (3)–(5), 2(c)(1), (3), 2(f)(3), (5), (6),
2(g)(8), (11), 2(h), 3(c)(5), its notation (P), (D) and the head of its §2, and its addition A1 (to
CATZeroSpaces §2.1, for a comparison only). Part I (board issue #46258) is a claimed target with no
brief yet; its own §5 names exactly these items as what this part uses. The second and fourth groups
are announced and unfiled, and this part cites neither. So the base is GaussianFamiliesOfFlags, and
the name is kept: four board briefs already cite "GaussianFamiliesOfFlagsPartIII" by filed number
(SwitchActivationAndDetection I, IV, VI; PreparationAtComplexPlacesPartIII), and
QuantitativeEquipartition names it as a neighbour. Write Part I's contents as "Part I plans" until its
design exists.

**Not a merge, not a duplicate.** No open target or design on the board plans Gaussian families, their
dial, chambers, transfer or reading flags. TensorizationAndEdgeCollisions I and II,
PreparationAtComplexPlaces I–III and SwitchActivationAndDetection I–VI take them as named inputs from
"the roadmap of flags and Gaussian families", which is this one. QuantitativeEquipartition (#47070)
treats readings of finite bit strings, codes and entropy rates, and cites this part as a comparison
only. Nothing on main, in the open roadmap pull requests or in the pinned Mathlib and Tau Ceti plans a
cone-valued Gaussian family indexed by finitely supported vectors. WienerChaosAndMalliavinCalculus §1.1
(isonormal processes, on main) is the Hilbert-space analogue: compare, do not cite as owner.

**What other roadmaps already own (cite, never plan again).** The bit-string half of the filing overlaps
three open roadmap pull requests, all earlier in the merge order:

- ControlledPermutationNetworks (#8661, order 591), Layer 1: permutations acting within a set (its 1.1,
  with (B1) = the filed (out) and (B2) = the filed (agree), inverses and extensions), permutations of
  finite width (1.2: these are the gates), copies along injections and relabellings (1.3), descent to a
  finite set (1.4).
- EntropyProfilesAndGaussianModels (#7099, order 573), Layers 1–2 on the binary alphabet: extension by
  zero and restriction (1.1), coordinate partitions with π_I ⊔ π_J = π_(I∩J) and supports closed under
  intersection (1.2), renamings on I and the renaming group (2.1, 2.2; 2.2(b) identifies renamings on I
  with the permutations of Ω_I, 2.2(c) local finiteness), conjugacy of maps with supported kernels and
  equal fibre counts (2.3), renamings from permutations of coordinates and the extension of an
  injection on a finite set to a permutation (2.4).
- LogVolumesOfLabelledMatricesAndTheirModels (#7653, order 574), Layers 1–2: balanced maps with the fibre
  criterion (1.1), variables depending on finitely many coordinates and the action of renamings (1.2),
  uniform variables (2.1) and independence by counting (2.2), and their comparison with the product of
  the uniform laws, Mathlib's `MeasureTheory.Measure.infinitePi` (2.6).

A *balanced reading* of the filing (§5(c)) is, on local maps, exactly a *uniform variable* of
LogVolumes 2.1 on the binary alphabet (G3(d)), and a *gate on I* is a renaming on I of
EntropyProfilesAndGaussianModels 2.1 and a permutation acting within I of ControlledPermutationNetworks
1.1. The design keeps every filed statement under its filed id (consumers cite them) and writes its
route through these sections, marking a clause "cited from …" where it is a supplier's statement read
on the binary alphabet (C2). It plans here only what they lack: registers as coded coordinate
projections with put, relabel, rename, products and existence (§1(b)); gates of a register and least
supports (§1(c), (d)); the probability of all bit events as an invariant finitely additive probability
(§5(a), (b)); and everything from §2 on.

**What this roadmap owns.** Six layers, as filed, each named by its mathematics; the order is forced
(Layer 5 needs only Layer 1; Layer 6 needs all five):

- **Layer 1, registers and gates on bit strings** (filed §1): local maps and least sets of dependence,
  registers with their algebra, the gates of a register, least supports of gates and commutation on
  disjoint supports.
- **Layer 2, Gaussian families** (filed §2): gate actions on a rank lattice and the induced action on
  flags; the Gaussian family (gate action and dial with the five clauses (i)–(v)); the geometry of the
  dial (norms, pairings, additivity, nonnegative homogeneity, the apartment is a flat set); the four
  invariance clauses of M2 Definition 3.20 as consequences of (iv), (v); and the converse (filed §2(e),
  written here). G4 adds the metric form.
- **Layer 3, chambers** (filed §3): copies of gates along injections, gates moving the addresses,
  chambers with renaming and combination, chamber points, the tensor law as a hypothesis, rational
  samples, and the product rule at rate 1 (with G2).
- **Layer 4, transfer** (filed §4): along graded embeddings, restriction of a gate action to a complete
  invariant sublattice, and pull-back along an injection of the addresses.
- **Layer 5, the probability of bit events and balanced readings** (filed §5): prob as a limit of finite
  uniform frequencies along an ultrafilter, its rules, invariance and independence, and balanced
  readings (with G3).
- **Layer 6, reading flags** (filed §6): presentations of a reading by a gate and a finite set, the
  reading flag, its laws, sums, pairings and distances, and scaled readings (with G1, G5).

Filed §7 ("what applies this part") is not a section: it becomes the Downstream consumers paragraph.

**Boundaries.** Rank lattices, flags presentations, displacement laws, maximal flats and joint score
laws are ArithmeticSystemsOnShiftedLattices' (filed nowhere, C3); maps of rank lattices and induced maps
are Part I's; the cone geometry of ∔ is ContinuousRankLatticesAndFiltrationsPartII's; the base parameter
is EllipticCurveTorsorPoints 1.1's. The manuscript's classicality for countable families and its
Theorem 21.3(ii) embedding J_A × J_B → J_(A∪B) are not stated here (N3).

## Final targets

Ids: filed §N(x) is section N.m, m the position of the letter x (C1); clause numbers are kept. M2 is
OAI26TSF (Sources). Hypotheses as filed: X a flags presentation of rate ρ ≥ 0; m a Gaussian family on X
(data); the tensor law only where marked; ρ = 1 only in 3.7. V is the space of finitely supported
a : ℕ → ℝ, Q(a) = log 2·Σ_i a_i², 1_S the indicator of a finite S ⊆ ℕ.

**Headline (filed §6(c)(7), (9), (10) = 6.3(7), (9), (10)).** For balanced readings r : W → α and
s : W → β (W the bit strings ℕ → {0, 1}):

- (7) ‖m.read r‖² = ρ·log #α and displ(0, m.read r) = ρ·N(0, log #α);
- (9) if w ↦ (r w, s w) is balanced, its reading flag is m.read r ∔ m.read s, and
  ⟨m.read r, m.read s⟩ = 0;
- (10) if r x = r y implies s x = s y for all x, y, then ⟨m.read r, m.read s⟩ = ρ·log #β and
  dist(m.read r, m.read s)² = ρ·(log #α − log #β).

Compare M2 Lemma 3.22 (p. 50), whose first sentence is (7) with ρ = 1, and G1, which is its overlap
formula in full.

**Final targets as filed** (each a final target; consumers in brackets):

- 1.2(10), (11), (14): products of registers on disjoint bits, finite products, registers with bits off
  a finite set [SAD VI]; 1.2–1.3 [PAC I (C4)].
- 2.1–2.3: Gaussian families, the action, the dial, with 2.3(8) on chamber values [TEC I (T-a); SAD I,
  VI; PAC III].
- 2.4(0)–(4), 2.5: the invariance clauses and their converse (2.4(3), (4) and 2.5 written here, as filed).
- 3.3, 3.4 (chamber points, among them 3.4(2), (3), (7), (11)), 3.5(1) under the tensor law, 3.6(1)
  [TEC I (T-a); SAD I, IV; PAC III].
- 3.7(1)–(3): at ρ = 1, len(cut(u, s) ⊓ cut(v, t)) = len(cut(u, s))·len(cut(v, t)) for Ch(I, u),
  Ch(J, v), I ∩ J = ∅ [PAC III].
- 4.1(2)–(4), 4.2(2), 4.3(2), (3): transfer of Gaussian families and of the tensor law.
- 5.2(1)–(11) and 5.3(1)–(12), among them 5.2(4) invariance and 5.3(5) (two local maps with the same
  law that depend on I differ by a gate on I) [PAC II; SAD IV, VI; TEC II (G1)].
- 6.1(5), 6.2(1)–(3), 6.3(1)–(10), 6.4(1)–(5) [SAD IV, VI; TEC II (G2); PAC III].

**General statements written here (principle 3).** Each is a final target beside the filed ones, which
stay final targets as filed.

- **G1 (overlap of readings, M2 Lemma 3.22 in full; new clause 6.3(11)).** Let u : W → α, v : W → β and
  v′ : W → γ be maps such that x ↦ (u x, v x, v′ x) is balanced. Then the reading flags of the pairs
  (u, v) and (u, v′) satisfy ⟨m.read(u, v), m.read(u, v′)⟩ = ρ·log #α and
  dist(m.read(u, v), m.read(u, v′))² = ρ·(log #β + log #γ).
  - Route: the route of 6.3(9) for three registers. 5.3(4), (5) give registers q, q′, q″ on α, β, γ with
    pairwise disjoint bits A, B, C and one gate k with (u, v, v′)∘k = (q, q′, q″); then
    m.read(u, v) = k·dial(1_(A∪B)) and m.read(u, v′) = k·dial(1_(A∪C)) by 6.1(4) and 6.3(2); 2.2(3) and
    2.3(4) give the pairing ρ·log 2·#A = ρ·log #α, and 2.1(3)(ii) the squared distance ρ·Q(1_B − 1_C).
  - 6.3(9) (orthogonality) is the case of constant u, and 6.3(10) the case u = s, v = the complement t
    of 5.3(12), v′ constant, with 6.3(4).
  - Checks: for three fair bits u, v, v′ at distinct addresses, pairing ρ·log 2 and squared distance
    2ρ·log 2. *Joint balance is needed:* for u constant and v = v′ one fair bit the two flags are equal,
    with pairing ρ·log 2 and distance 0, against G1's values 0 and 2ρ·log 2; (u, v, v) is not balanced.
    M2 Example 3.23 (p. 51), at ρ = 1: for fair bits z, b at distinct addresses, G1 with u = z, v = b and
    v′ constant gives ⟨m.read(z, b), m.read z⟩ = log 2 and dist(m.read(z, b), m.read z)² = log 2, its
    second formula; with t = z + b mod 2, (z, t) is balanced and has the fibres of (z, b), so
    m.read(z, b) = m.read z ∔ m.read t (6.3(4), (9)) and ⟨m.read t, m.read(z, b)⟩ − ⟨m.read t, m.read z⟩
    = ‖m.read t‖² = log 2 (ContinuousRankLatticesAndFiltrationsPartII 4.2(a)), its first formula. G1 does
    not apply to (z, b, t), which is not balanced.
- **G2 (finite families at rate 1, the classical part of M2 Lemma 3.22; new clauses 3.7(4)–(6)).** Let
  ρ = 1. (4) For a_1, …, a_n ∈ V with pairwise disjoint supports and reals s_1, …, s_n,
  len(⊓_k cut(dial a_k, s_k)) = ∏_k len(cut(dial a_k, s_k)). (5) The same for chamber values of chambers
  on pairwise disjoint sets and for chamber points Ch(I_k, u_k) with pairwise disjoint I_k. (6) For any
  a_1, …, a_n ∈ V and a joint score law of a maximal flat containing the apartment, the scores of the
  dial a_k are jointly centred Gaussian with covariances ⟨dial a_k, dial a_l⟩.
  - Route: the filed route of 3.7(1), with Mathlib `isGaussian_of_map_eq_gaussianReal` for maps into
    ℝ^n and `ProbabilityTheory.HasGaussianLaw.iIndepFun_of_covariance_eq_zero` in place of the two-variable
    theorem; for (5) one gate for all n chambers, the product of their gates (3.4(4) by induction, gates
    on disjoint sets commuting by 1.4(2)). The lattice inputs (indicators of finite meets of cuts in the
    flat, seen(U ⊓ V) = seen U ∩ seen V) are ArithmeticSystemsOnShiftedLattices §12 in words (C3).
  - The filed 3.7(1)–(3) are the case n = 2.
- **G3 (bit events; new clauses 5.2(12), (13) and 5.3(13)).**
  - (a) For every predicate P that depends on a finite set, prob(P) = μ{P}, where μ is the product of the
    uniform laws on {0, 1} (Mathlib `MeasureTheory.Measure.infinitePi` of `ProbabilityTheory.uniformOn`;
    LogVolumesOfLabelledMatricesAndTheirModels 2.6 on the binary alphabet). Route: 5.2(10) and
    `MeasureTheory.Measure.infinitePi_map_restrict`.
  - (b) Every finitely additive probability on all subsets of W (AmenableGroups 2.2) that is invariant
    under the gates agrees with prob on every local predicate. Route: the gates on I act transitively on
    {0, 1}^I (1.2(6), 1.3(2)), so the 2^#I cylinders on I have equal mass.
  - (c) For every ultrafilter 𝔘 on the finite subsets of ℕ containing the tails, the sets F_I of strings
    vanishing off I are a Følner family for the gates and the counting measure along 𝔘, and prob (formed
    with 𝔘) is the real value of the invariant content of AmenableGroups 5.3 (Tau Ceti
    `IsFoelner.addContent`) at every predicate. The filing compares the two and asserts no identity
    (its §5(a), Comparison); this statement asserts it, since both are limits of d_I(P) along 𝔘. Then
    5.2(1)–(4) are instances of AmenableGroups 2.2 and `IsFoelner.addContent_smul`.
  - (d) A map r : W → α is balanced iff it is a uniform variable of
    LogVolumesOfLabelledMatricesAndTheirModels 2.1 on the binary alphabet (through the identification of
    C2). Route: (a) and LogVolumes 2.6(a).
  - Check: the predicate "w has infinitely many ones" is measurable, μ gives it 1, and d_I gives it 0
    for every I (u⁰ has finitely many ones), so prob gives it 0: (a) fails off local predicates, as it
    must, and prob is not the restriction of μ.
- **G4 (metric Gaussian families; new section 2.6 and clause 6.3(12)).** Let Y be a CAT(0) metric space
  with a cone structure (ContinuousRankLatticesAndFiltrationsPartII 4.1), the gates acting on Y by
  isometries that fix 0 and commute with the scaling, and dial : V → Y with (i), (ii) (constant ρ ≥ 0),
  (iv) and (v). Then 2.3(3)–(6), 2.4, 2.5, 6.1(4), 6.3(2)–(6), the norm in 6.3(7), and 6.3(9)–(11) hold
  verbatim, with ∔ the box sum of ContinuousRankLatticesAndFiltrationsPartII 4.2; the reading-flag
  clauses use (iv) only.
  - Route: the filed routes. They use (i), (ii), (iv), (v), isometry of the gates, 4.1(b), 4.2(a), (d),
    (f) there and nothing of lattices; the filing notes this for 2.3(3)–(6) in its §2(e). An isometry fixing
    0 and commuting with scaling maps midpoints to midpoints (CAT(0) geodesics are unique), hence
    commutes with ⊞.
  - A Gaussian family on a flags presentation is the case Y = X, the gates acting through A (C3 records
    that X is a CAT(0) metric space with a cone structure). This is the form `Suggested.lean` can state
    at the pins (R1).
- **G5 (scaled readings at every scale; new clause 6.4(6)).** 6.4(2)–(5) hold with κ replaced by any real
  c ≥ 0 and 1/h by c² (no parameter); the filed 6.4 is the case c = (log X(u))^(−1/2) of
  EllipticCurveTorsorPoints 1.1. Route: the filed ones, 6.4(1) being already stated for every c ≥ 0.

## Suppliers

**Conventions for the design.**

- **C1 (ids).** Layer k is filed §k. Filed §k(x) is section k.m with m the position of x: §1(a)–(d) →
  1.1–1.4; §2(a)–(e) → 2.1–2.5 (new 2.6, G4); §3(a)–(g) → 3.1–3.7; §4(a)–(c) → 4.1–4.3; §5(a)–(c) →
  5.1–5.3; §6(a)–(d) → 6.1–6.4. Clause numbers stay ((0)–(14)); §2(a)(3)(i)–(v) stay (i)–(v) of 2.1(3).
  Consumers cite filed numbers ("Part III §6(d)(3)", "§3(d)(2)"); the README gives the table once in
  Conventions. New clauses take the next free number (G1–G5 above).
- **C2 (bit strings and gates).** One identification, written once in Conventions: bit strings
  W = ℕ → {0, 1} are Bits(ℕ) of ControlledPermutationNetworks (bits in `ZMod 2`), the sample space Ω of
  the binary alphabet of EntropyProfilesAndGaussianModels 1.1 (`Fin 2`) and `ℕ → Bool` of OAI26lib, by
  the evident equivalences. The filed "ExistenceOfInitialSquares §1" (agree, based on with (out) and
  (agree), the group of gates) is cited as ControlledPermutationNetworks 1.1–1.2, as that roadmap's
  brief fixes (its C4: its own 1.1 only names the group); ExistenceOfInitialSquares stays in prose (a
  blocked board design, not in the merge order). The filed ControlledPermutationNetworks §1(b), (c), (d)
  are its 1.1, 1.2, 1.3. Where the filing's route reproves a supplier statement on the binary alphabet,
  cite it instead:

  | Filed item | Cite |
  | --- | --- |
  | §1(a)(1), first clause (dependence on I and J gives I ∩ J) | EntropyProfilesAndGaussianModels 1.2 (supports, read through kernels) |
  | §1(a)(4)–(5), finiteness and closure of local maps; r∘g = r for g on a disjoint set | LogVolumesOfLabelledMatricesAndTheirModels 1.2(a), (b) |
  | u⁰ (extension by zero), restriction | EntropyProfilesAndGaussianModels 1.1 (ext) |
  | §1(c)(2), (4) through raw(I) (gates on I ↔ permutations of {0, 1}^I) | ControlledPermutationNetworks 1.1; EntropyProfilesAndGaussianModels 2.2(b) |
  | §1(c)(5) (finitely many gates on a finite B) | EntropyProfilesAndGaussianModels 2.2(b), (c) |
  | §1(c)(6) (gates countable) | ControlledPermutationNetworks 1.2 (union over finite I) |
  | §3(a) copies e_*(g) | ControlledPermutationNetworks 1.3 at I = W = ℕ; on-sets by its 1.1 |
  | §3(b)(2) (g·h = p_*(h)·g) | ControlledPermutationNetworks 1.3 (conjugation identity) |
  | §3(b)(4), (5) (gates moving addresses; extension of two injections) | EntropyProfilesAndGaussianModels 2.4(a), (b) |
  | §5(c)(5) route (equal fibre counts give a gate) | EntropyProfilesAndGaussianModels 2.3 with 5.2(10) and 1.1(3) |
  | §5(c)(3), (4) second half, (6)–(9), (11), (12); §1(b)(14) | LogVolumesOfLabelledMatricesAndTheirModels 1.1(b)–(e), 1.3(d), 2.1(a)–(d), 2.2(a)–(c), through G3(d) |

  The filed statements keep their ids and their wording; only the routes move.
- **C3 (named inputs in words).** ArithmeticSystemsOnShiftedLattices (filed §§3, 5, 9, 12: flags
  presentations, cuts, len, the displacement law and its mean, maximal flats, joint score laws) exists
  nowhere: not on main, in no open pull request, in no board package, not in the merge order, in no
  board issue title (checked 2026-12-27). It stays a contract paragraph in words, never on a *Needs:*
  line, as TensorizationAndEdgeCollisions' brief does (its C3). That paragraph records that a flags
  presentation is a complete CAT(0) metric space with a cone structure in the sense of
  ContinuousRankLatticesAndFiltrationsPartII 4.1 (0, dilation by s ≥ 0), that its cone-flats are the flat
  sets of that roadmap's 4.4, and that "scaling of length" (len(s·x) = s·len x, len additive on ∔) is
  ArithmeticSystemsOnShiftedLattices'. "The roadmap of board systems" (the realization problem of filed
  §2(a)(4)) is likewise unfiled: prose only.
- **C4 (the filed (C)).** The filed (C), "the addition to ArithmeticSystemsOnShiftedLattices §3 after the
  Conventions of TensorizationAndEdgeCollisions Part I", is cited by statement from
  ContinuousRankLatticesAndFiltrationsPartII (#7002, order 572): 4.1(b) (⟨a·x, b·y⟩ = ab⟨x, y⟩, with the
  axiom d(a·x, a·y) = a·d(x, y)), 4.2(a) (‖x ⊞ y‖² and ⟨x, x ⊞ y⟩ = ‖x‖² + ⟨x, y⟩), 4.2(d) (dilation of
  sums), 4.2(f) (the criterion), 4.4 (flat sets). The criterion of 4.2(f) suffices for 2.3(5): there
  ‖z‖ = ‖x ∔ y‖ and ‖x ∔ y‖² = ⟨z, x⟩ + ⟨z, y⟩, so TensorizationAndEdgeCollisions' addition A1 (the
  general criterion) is not needed. In 6.3(10) the identity ⟨x ∔ y, x⟩ = ‖x‖² + ⟨x, y⟩ is 4.2(a) itself;
  the filed midpoint computation is not needed.
- **C5 (Part I, by filed number).** Part I has no brief. Cite its filed numbers as the filing does
  (Part I §2(h) for A(g)_*, §2(a)(1), (3)–(5), §2(c)(1), (3), §2(f)(3), (5), (6), §2(g)(8), (11),
  §1(b)(6), §3(c)(5), and the addition A1 for the comparison in 2.3 only) and revise when Part I's brief
  fixes its ids. Part I has no content PR and is not in the merge order: on *Needs:* lines name it by a
  pointer without ids, and cite its sections in the Dependencies paragraphs. Its flag class (F) is not
  used here: everything holds for every flags presentation.
- **C6 (choices; the gate refuses a definition that picks its datum by choice).**
  - The reading (filed §6(a)(2), OAI26lib `reading`, a `.choose` of a presenting pair): the route of
    6.3(2) shows, using (iv) only and no balance, that g·dial(1_S) is the same for every pair (g, S)
    presenting r. Define m.read(r) as that common value when r has a presenting pair and 0 otherwise; the
    chamber of r becomes the existence statement 6.1(5) ("some presenting pair (g, S) has (g, 1_S) on every
    set on which r depends"), and 6.3(8) is stated for every such pair.
  - prob (filed §5(a), OAI26lib `prob`, `limUnder` along `Ultrafilter.of`): take the ultrafilter 𝔘 as a
    parameter (any ultrafilter on the finite subsets of ℕ containing every tail); 5.2(1)–(9), (11) hold for
    every 𝔘, and 5.2(10) shows that prob does not depend on 𝔘 on local predicates. A Classification line
    records the library's choice.
  - Least supports (filed §1(a)(3), §1(d)(1)): define them as the intersection of all sets of dependence
    (all sets on which g is based) and prove that this set is finite and is one; the filed minimal-element
    route proves it.
- **C7 (one name per object).** One Notation table:
  - *register* here is a coded coordinate projection, not GlobalAndLocalRegisters' register (an active
    shape of a frame);
  - *gate* here is M2's (Definition 3.19) and a permutation of finite width of ControlledPermutationNetworks
    1.2, not that roadmap's NOT, CNOT and Toffoli gates (its 2.2);
  - *balanced reading* is a uniform variable of LogVolumes 2.1, not a balanced map of LogVolumes 1.1 (a
    balanced reading is a uniform variable; a balanced map is a map with equinumerous fibres);
  - *chamber* is a pair (gate, vector), not a chamber of a building (ReductiveGroups);
  - *flat*: the apartment is a flat set of ContinuousRankLatticesAndFiltrationsPartII 4.4; "maximal flat"
    and "cone-flat" are ArithmeticSystemsOnShiftedLattices' (C3); *meter* (OAI26lib) is not used: say
    Gaussian family.
- **C8 (statuses).** Keep the filed statuses (T1; definitions without status) and the filed "written here"
  marks (2.4(3), (4), 2.5). G1–G5 are written here, with complete routes.

**Supplier roadmaps and the sections used.**

- **GaussianFamiliesOfFlags** (Part I, board issue #46258, claimed target): the items of C5. Base.
- **ControlledPermutationNetworks** (open PR #8661, order 591): 1.1, 1.2, 1.3 (C2).
- **EntropyProfilesAndGaussianModels** (open PR #7099, order 573): 1.1, 1.2, 2.1–2.4 (C2).
- **LogVolumesOfLabelledMatricesAndTheirModels** (open PR #7653, order 574): 1.1, 1.2, 2.1, 2.2, 2.6 (C2,
  G3).
- **ContinuousRankLatticesAndFiltrationsPartII** (open PR #7002, order 572): 4.1, 4.2, 4.4 (C4, G4).
- **AmenableGroups** (main): 2.2 (finitely additive probabilities on all subsets), 5.3 (Følner content,
  Tau Ceti `IsFoelner.addContent`, `IsFoelner.tendsto_addContent`, `IsFoelner.addContent_univ`,
  `IsFoelner.addContent_smul`) (5.2, G3).
- **StandardDistributions** (main): 9.1, the finite uniform law (`ProbabilityTheory.uniformOn`) for frac.
- **AxiomaticCharacterizationsOfEntropy** (main): Conventions, the entropy of the uniform law, log #α,
  for the comparison with M2's H (Tau Ceti `TauCeti.countablePartitionEntropy_uniformOn_univ_id`).
- **CATZeroSpaces** (main): §2.1 through Part I's addition A1, for the comparison in 2.3 only.
- **EllipticCurveTorsorPoints** (accepted board package, order 641, no content PR): 1.1(a), (b), the base
  parameter u, X = X(u) and h = log X > 0, for 6.4 as filed. `Flags/ScaledRead.lean` imports
  `ShaFiniteness/Base.lean`, the file that 1.1 restates. The filing's "AbelianTorsorPointsPartV §1(a)"
  is the abelian parameter of another file (`ShaAV/SF/Base.lean`); cite it in prose only, unless the
  design finds that file used. Until EllipticCurveTorsorPoints has a content PR, keep it off *Needs:*
  lines and cite it in the Dependencies paragraphs (the section check refuses a supplier with no
  content PR on *Needs:* lines).
- **ArithmeticSystemsOnShiftedLattices**: in words only (C3).

**Mathlib and Tau Ceti** (checked at the pins): `DependsOn`, `dependsOn_iff_exists_comp`,
`DependsOn.mono` (`Logic/Function/DependsOn.lean`; no intersection lemma there: 1.1(1) cites
EntropyProfilesAndGaussianModels 1.2 for maps and plans the clause for gates here), `WellFounded.has_min`, `Nat.dvd_prime_pow`,
`ProbabilityTheory.uniformOn`, `Ultrafilter.of`, `IsFoelner.mean`, `Equiv.ofFiberEquiv`,
`Equiv.sigmaFiberEquiv`, `Equiv.Perm.exists_extending_pair`, `ProbabilityTheory.gaussianReal`,
`ProbabilityTheory.integral_id_gaussianReal`, `ProbabilityTheory.isGaussian_of_map_eq_gaussianReal`,
`ProbabilityTheory.HasGaussianLaw.indepFun_of_covariance_eq_zero` and, for G2,
`ProbabilityTheory.HasGaussianLaw.iIndepFun_of_covariance_eq_zero`; for G3
`MeasureTheory.Measure.infinitePi`, `MeasureTheory.Measure.infinitePi_map_restrict`. Tau Ceti:
`TauCeti.IsCATZeroSpace` (for G4). Neither library has registers, gates of finite width on bit strings,
a probability of all bit events, balanced readings or Gaussian families of flags.

**Additions.** None. The filing asks no supplier for a statement, and C4 shows that the filed (C) needs
no addition.

## Consumers

As filed (§7) and as the consumers' briefs cite it:

- TensorizationAndEdgeCollisions (design #45786): (T-a) takes 2.1–2.3, 3.1–3.6 (action, chamber
  supports, renaming, evaluation, chamber points, tensor law, rational samples).
- TensorizationAndEdgeCollisionsPartII (design #45804): (G1) 1.2, 1.3, Layer 5; (G2) Layers 2, 3, 6 (meters
  that split along blocks, mixes of reading flags and of scaled reading flags).
- PreparationAtComplexPlaces I (#45826): (C4) 1.2, 1.3(2); Part II (#45823): Layer 1, 5.2(4), 5.3; Part
  III (#46451): (F) Layers 2, 3, 5.3, 6.4, and 3.7 (its §5(a) needs rate 1).
- SwitchActivationAndDetection I (#46848): 2.1–2.2, 3.3–3.4; IV (#46845): 2.3, 3.4(2), (3), (7), (11),
  5.3(5), 6.4(3); VI (#46843): 1.2(10), (11), (14), 2.3(8), 5.3(2), (6), (8), (9), 6.2(1), 6.3, 6.4(1).
  Parts II and III take the family's flags as (T-a) in words.
- The roadmap of board systems (unfiled): the action and chamber values (2.1(4)).
- Through these, TateShafarevichFiniteness (finite Ш, given named inputs).

Neighbours, comparisons only: QuantitativeEquipartition (#47070, readings of finite bit strings);
WienerChaosAndMalliavinCalculus §1.1 (isonormal processes).

## Sources

- **OAI26TSF** (M2 of the filing): OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math at
  commit 25d68c0, `paper.pdf`; Apache-2.0, author-page, certified. Read and checked: Definitions 3.19,
  3.20 (p. 49), Definition 3.21 (pp. 49–50), Lemma 3.22 (p. 50), Example 3.23 (p. 51), Theorem 6.5
  (p. 108), the paragraph before Definition 21.1 and Definition 21.1 (p. 516), Theorem 21.3(ii) (p. 517).
  Printed pages equal page positions. The filing's line numbers of its PDF text are about 100 lower than
  the service's extraction (Definition 3.19 at its l.2316): cite by number and page only.
- **OAI26lib**: the formal library in the same repository, folder `lean/OAI/NumberTheory/ShaFiniteness/Flags`
  (Bits, Reg, GateTools, Meter, Action, Dial, Address, Rename, Ch, Chamber, Sample, DialIndep, MeterMap,
  MeterRename, Prob, Balanced, Reading, ScaledRead), with Flags/Gate.lean, ShaFiniteness/Base.lean and
  HeckeWeil/AR/{CallLaw, Cone, Flat, Scores}.lean located; author-page, certified, keyed by Meter.lean.
  Checked at commit 25d68c0: the filed Source lines of Meter, Reading, Bits, Prob, Balanced, DialIndep and
  ScaledRead are file lines (Meter at 38–50, Presents and reading at 55–64, Tensor at 77–81; the headline
  lemmas `size_read_sq` :98, `law_read` :103, `read_prod` :137, `pair_read_zero` :151, `pair_read` :161,
  `dist_read_sq` :172). Cite by file and declaration name.
- Both are recorded in `packages/GaussianFamiliesOfFlagsPartIII/sources.toml` (sources check: 0 problems).
  No text is missing; no request was written.

## Risks

- **R1 (ArithmeticSystemsOnShiftedLattices exists nowhere).** Flags presentations, the displacement law
  and its mean, maximal flats and joint score laws stay in words (C3). The law clauses (2.1(3)(iii),
  6.3(7) second half, 6.4) and 3.7 are not statable at the pins. `Suggested.lean` states Layers 1 and 5 on
  Mathlib alone (bit strings `ℕ → Bool`, `DependsOn`, `Equiv.Perm`, prob with the ultrafilter as a
  parameter) and the metric headline in the G4 form, restating ContinuousRankLatticesAndFiltrationsPartII
  4.1's cone structure with an identical body on Tau Ceti's `TauCeti.IsCATZeroSpace`.
- **R2 (base without a brief).** Part I is claimed concurrently and may renumber; C5 cites its filed
  numbers. Part I's addition A1 (to CATZeroSpaces §2.1) is used for a comparison only, so no route here
  depends on where Part I's brief puts it.
- **R3 (owners in open pull requests).** ControlledPermutationNetworks, EntropyProfilesAndGaussianModels,
  LogVolumesOfLabelledMatricesAndTheirModels and ContinuousRankLatticesAndFiltrationsPartII are open roadmap
  PRs, earlier in the merge order; their ids may move before they merge. ControlledPermutationNetworks 1.1–1.2
  and EntropyProfilesAndGaussianModels 2.1–2.2 already state the same group (permutations acting within a
  finite set = renamings): this roadmap cites the first for gates, as the family's briefs do
  (ExistenceOfInitialSquares C4, TensorizationAndEdgeCollisions C5), and the second only for the counting
  facts the first lacks (C2). The double ownership is theirs to settle (N2).
- **R4 (choices).** Three filed definitions pick data by choice (C6); the replacements are canonical, and
  the consumers' statements do not change.
- **R5 (unfiled parts and inputs).** GaussianFamiliesOfFlags' second and fourth groups and the board-systems
  roadmap are unfiled; nothing here needs them.

**Notes.**

- **N1.** When ArithmeticSystemsOnShiftedLattices, EllipticCurveTorsorPoints (content PR) or Part I's brief
  appear, a revision moves the C3/C5 citations to *Needs:* lines.
- **N2 (for the maintainers).** ControlledPermutationNetworks 1.1–1.2 and EntropyProfilesAndGaussianModels
  2.1–2.2 plan one group twice.
- **N3 (not stated here, as filed).** M2 Lemma 3.22's classicality for countable families and for one or two
  adjoined compatible flags, and Theorem 21.3(ii)'s isometric embedding J_A × J_B → J_(A∪B) (3.5 is the
  distance identity for chamber values only). G2 states the finite-family Gaussian part.
