Verdict: part-ii
Name: TensorizationAndEdgeCollisionsPartII
Base: TensorizationAndEdgeCollisions
Owner: none

# Tensorization and edge collisions, Part II: rare differences of readings, exponential moments of displacement laws, packets and priced rays, stars and clusters, and the edge collision in every tensor model

Filed as board issue #45476, the second of the two parts of TensorizationAndEdgeCollisions. Part I
is board issue #45475 (claimed, no brief yet). The design reads the whole filed text in
`packages/TensorizationAndEdgeCollisionsPartII/filed.md`. This brief records the verdict and binds
the design to the conventions C1–C10, the general statements G1–G2 and the notes N1–N4 below. The
report (`reports/TARGET-TensorizationAndEdgeCollisionsPartII.md`) records the searches and checks.

## Scope

**Why Part II.** The roadmap has two headlines. Part I constructs tensor models and proves
tensorization. This part proves the other headline: the edge collision, in every tensor model. It
uses Part I's block systems, their algebra and independence, and tensor models, and gives nothing
back to Part I. It starts where Part I stops, in the same direction.

**No merge.** Part I restates the collection's `Tensor/` folder. This part restates `Flags/Rare*`,
`Flags/MixRead` and `Edge/`. No statement is planned by both. Part I's §5 says that M2 Lemma 21.12
is compared with the Lean in this part's §1. Three other open targets cite this part as the owner
of what they use (see Consumers). Each is a consumer, not a second owner.

**What it owns.** Three layers, with ids under C1.

- **Layer 1, two tools.**
  - **1.1 Rare differences of readings** (filed §1):
    - mixers (a);
    - the bound 100·√rate(X)·log(#α)·ρ^(1/4) for families of balanced readings under a mixer,
      proved in five steps: marker packing, the payload and involution bounds, middle bits,
      amplification and reduction (b);
    - meters that split along blocks, with the mixer b.mix and the three laws for mixes of reading
      flags and of scaled reading flags (c).
  - **1.2 Exponential moments of displacement laws** (filed §2):
    - Bill and Moment, with their calculus for measures on ℝ (a);
    - thermal bounds x →(r, d) y and the tent form (b);
    - weakening, transitivity, monotonicity, the union over a finite family, order and the Gaussian
      case (c);
    - the second-order bound for small dilations (d);
    - rounding to a mesh and regular elements (e).
- **Layer 2, one packet and its copies.**
  - **2.3 Packets, the digit, cells and priced rays** (filed §3):
    - packets, tag readings and disjoint families (a);
    - the digit and the edge-collision class (b);
    - cells of one tag map (c);
    - box shifts (d);
    - the priced rays R and E_e (e).
  - **2.4 Stars, clusters and the collision of two rays** (filed §4):
    - systems of stars (a);
    - thermal bounds through the mean (b);
    - rays and probes (c);
    - clusters with a thermal budget (d);
    - the Witness bound exp(B/2 + P²) and the collision of two rays under the packing class, with
      the packing class written out as a definition (e).
- **Layer 3, the headline.**
  - **3.5 The edge collision** (filed §5): the class of 2.3(b) holds in both parameter forms, given
    the packing class. Its general form is G1.

**Not here.**

- **Part I.** Scales, fees, blends, terms, block systems with their algebra and independence,
  tensor models, the selection of a site, tests, grids and the tensorization theorem. These are cited
  at Part I's ids (C2). The filed "Sites and tensor models" paragraph recalls (B1)–(B3) and
  (P1)–(P10). They are Part I's §2(b)(iii)–(iv), §2(c)(iii) and §2(d)(3)–(10), so they are cited,
  never restated.
- **Flags.** Rank lattices and F(L); cuts, len, shifts, dilations, ∔, chords and the pairing; the
  quadruple and chord inequalities; calls and gaps; displacement laws; joint scores. All belong to
  ArithmeticSystemsOnShiftedLattices (filed §§1(c), 2–5, 9, 11, 12 there), which is filed nowhere
  yet (R1).
- **Bits and gates.** These are ExistenceOfInitialSquares 1.1, whose gates are
  ControlledPermutationNetworks 1.1–1.2 at W = ℕ (C2).
- **The named inputs.** (G1)–(G3), and sites and price laws. They stay in a "Taken" paragraph, as
  Part I keeps (T-a) and (T-b) (C4). Their routes are not written.
- **Parameters.** The elliptic form is EllipticCurveTorsorPoints 1.1. The abelian form, with its
  base and big parameter, is AbelianTorsorPointsPartV 1.1.
- **The proof of the packing class.** The collection closes it in its `Thermal/` folder, and M2
  states it as Theorem 4.4 (C5).
- **Two M2 statements.** M2 Theorem 22.2's first bound (2 + 11/P)·H·log r/(m·log 2) and M2
  Proposition 23.4 are not targets (N3).
- **The use of the class.** This belongs to the consumers.

### Conventions (binding on the design)

- **C1. Section ids.** The family's convention applies: the minor id is the filed § number.
  - Layer 1 is 1.1–1.2, Layer 2 is 2.3–2.4, Layer 3 is 3.5.
  - Filed sub-items keep their letters and numerals: 1.1(b), 1.2(c)(iv), 2.3(e)(vii), 2.4(e).
  - The five steps of filed §1(b) stay as the steps of 1.1(b)'s route, not as sections.
  - The consumers cite "TensorizationAndEdgeCollisionsPartII §1(a), (c)", "§3(a)–(b)", "§3(b)"
    and "§5". These are 1.1(a), (c), 2.3(a)–(b), 2.3(b) and 3.5.
  - If a check refuses these ids, the fallback is one heading per filed §, whose minor id is that
    §. A table then maps every filed §k(x) to its place.
- **C2. Suppliers at the ids their briefs fix.** The filed text cites filed numbers; cite each
  supplier as follows.
  - **Part I.** Cite it at its brief's ids. The family convention gives 1.2(a), 1.2(b)(iii)–(iv),
    1.2(c)(iii), 1.2(d), and its Conventions paragraphs (T-a) and (T-b). If Part I's brief chooses
    otherwise, follow it.
  - **ExistenceOfInitialSquares.** Cite 1.1 for "based on I" and for the group of gates. Its brief
    (C4 there) makes these ControlledPermutationNetworks 1.1–1.2 (open pull request #8661, merge
    order line 589). Cite that roadmap where the group itself is meant.
  - **EllipticCurveTorsorPoints 1.1 and AbelianTorsorPointsPartV 1.1.** Cite these for the
    parameters. In the abelian case, cite 1.1(a)–(c) there for dim, the big parameter, steps ≤ Y and
    Y ≤ t^(10^(−8)).
  - **ArithmeticSystemsOnShiftedLattices.** Cite it at its filed numbers until it is filed (R1).
- **C3. One flag class, one vocabulary.**
  - The filed text names the flag class "the class of EllipticCurveTorsorPointsPartV §20". That
    brief keeps the class in prose only, with no status (its C5). Part I states the same class as the
    flag theory of its (T-a).
  - Cite Part I's (T-a) for it. Mention EllipticCurveTorsorPointsPartV 5.20 in prose only.
  - Part I says "flag theory, Gaussian family, reading of a chamber, chamber point, mean φ". The
    filed text says "flag class, meter, value of a chamber, chamber, mean Φ". Use Part I's words, or
    give the dictionary once in Conventions.
  - Every statement about flags quantifies over every instance of the class, at universe 1 where the
    filed text says so. No section assumes the collection's instance.
- **C4. Named inputs.**
  - (G1) balanced readings, prob and registers; (G2) meters, dials, chambers, reading flags and
    scaled reading flags; (G3) simple and capped elements, levels and rounding, and blocks, mixes and
    fitting.
  - Sites and price laws come from the roadmap of board systems, in Part I's (T-b) form.
  - These stay in one "Taken" paragraph, in the filed form and in the design's own words, with no
    route. A section that takes one lists it on its Needs line by its label, as Part I does.
  - The design plans none of them, and states none of them as a section.
  - The labels (G1)–(G3), in parentheses, are the filing's named inputs. G1–G2 without parentheses
    are this brief's general statements. The design may relabel the named inputs (for instance
    (I1)–(I3)) to keep the two apart.
- **C5. The packing class is a hypothesis.**
  - 2.4(e) writes it out as a definition (a Prop), in the filed form, including the packing input.
    The Theorem of 2.4(e) and 3.5 take it as a hypothesis.
  - It is never an axiom, an instance or a sorry'd term.
  - In prose without a status, say where the collection closes it: `Thermal/Packing.lean`, theorem
    `packing`, over `Thermal/Purity/`. Its manuscript form is M2 Theorem 4.4 "Packing at finite
    scales" (p. 53).
  - The roadmap of the packing of flags, which would own it, is filed nowhere (R2). Say so in the
    Scope.
- **C6. TateShafarevichFiniteness ids.**
  - The filed "Used by" cites TateShafarevichFiniteness §4(b) and §6(iv). Neither is an id of that
    roadmap on main, whose sections end at 3.5. Its "Downstream consumers" paragraph describes the
    manuscript's last step in prose, with no section for it. Other filings of the family cite
    phantom ids of the same roadmap (§4(a), §5(b) in SmallSectionsOnAmbientAbelianVarietiesPartIV,
    AmbientAbelianVarietiesPartV and the AbelianTorsorPoints parts), and AbelianTorsorPointsPartV's
    brief (its C2) cites that roadmap at its README's ids or not at all.
  - The consumer is TateShafarevichFinitenessPartII (board issue #45545). Name it at its filed §§2–4
    (Consumers).
  - Do not cite TateShafarevichFiniteness on main by §4(b) or §6(iv).
- **C7. One statement for both parameter forms.**
  - Where the Lean has an elliptic file and an abelian namesake (2.3–3.5), give one statement at
    the generality of G1, then the two filed forms as corollaries. Give both locators ("SF | SAV") and
    the exact differences, as the filed text does.
  - The abelian file's systems of stars already take an arbitrary Γ, with log #Γ ≤ P as a
    hypothesis (`Edge/Stars.lean` `StarsV`, `Edge/Packing.lean` `StarsV.collision` under
    `ShaAV/SF`).
- **C8. Statuses as filed.** Keep the filed meanings of T1 and T2.
  - 1.1 is T2, with step (1) and the constants of step (5) written in full. 1.2 is T1.
  - 2.3 is T1. Its (e)(iii) rests on 1.1(b), and its registers and gates on (G1).
  - 2.4 is T1, and its Theorem is T1 given the packing class. 3.5 is T1 given 2.3–2.4 and the
    packing class.
  - The design rechecks every written inequality (R5).
- **C9. The manuscript by printed number and page.** Cite OAI26TSF only by printed number and page,
  never by the filing's "l." numbers: Lemma 21.12 (p. 525), Definition 22.1 (p. 527), Theorem 22.2
  with (22.1) and Lemma 22.3 (p. 528), Proposition 23.4 (p. 534), Theorem 4.4 (p. 53). These are
  comparisons only and never a step of a route. Cite the Lean (OAI26lib) by file, line and
  declaration name, as locators only.
- **C10. The acceptance test.**
  - No flag-level headline can be stated at the pins. Flags, meters, readings, sites and tensor
    models are board definitions, so 1.1(b), 2.3(b), 2.4(e), 3.5 and G1 cannot be stated there.
  - `Suggested.lean` states the forms that Mathlib alone can state, each a final target here:
    - G2(a)(i), the moment bound of a convolution;
    - G2(b), the tent identity;
    - G2(d), the local second-order bound;
    - the marker packing of 1.1(b), step (1), for any finite A, letter a and 2n ≤ #A;
    - the tag bijection of 2.3(a), for any additive commutative group Γ:
      ((x, z), b) ↦ (x, (Σ_i (x_i + b·e_i)·q_i + z, b)).
  - No `set_option`, no sorry'd data. Import only the Mathlib modules used.
  - The collection's declaration names (Bill, Moment, Bnd, Mixer, Splits, Packet, Stars, Cluster,
    EdgeCollision, …) are locators, not names for `Suggested.lean`.

## Final targets

Each target is stated as filed. The filed text holds the full statement, and the Lean locator is
under SF = `lean/OAI/NumberTheory/ShaFiniteness`, SAV = `lean/OAI/NumberTheory/ShaAV/SF` of
OAI26lib.

1. **1.1(b) Rare differences.**
   - Hypotheses: m is a tensorial meter on X; mix is a mixer for m (1.1(a)) with ι nonempty; α is a
     finite set and ρ is a real number; r_i, s_i (i ∈ ι) are balanced readings into α with
     prob(r_i ≠ s_i) ≤ ρ for every i.
   - Conclusion: dist(mix((m.read r_i)_i), mix((m.read s_i)_i)) ≤ 100·√rate(X)·log(#α)·√√ρ, with
     √t = 0 for t < 0. In particular, the same bound holds for one pair r, s. No condition is put
     on ρ.
   - Lean: SF `Flags/Rare.lean:137–154` (`Rare.Mixer.dist_le`) and `:158–166`
     (`Meter.Tensor.dist_read_le`).
   - Comparison: M2 Lemma 21.12 (p. 525), for one pair of bits, O(ρ^(1/4)) with an absolute
     constant.
2. **1.1(c) Meters that split along blocks.**
   - If m splits along blocks b, then b.mix commutes with gates, keeps displacement laws and
     distances under blockwise gates, and is a mixer for m.
   - For ι nonempty and ϱ = rate(F(L)), three laws follow:
     - the rare-differences bound for mixes;
     - dist² = ϱ·(log #α − log #β) when s_i is a function of r_i;
     - displ(0, b.mix((m.read r_i)_i)) = ϱ·N(0, log #α).
   - The same three hold for the scaled reading flags f_u, as filed.
   - Lean: SF `Flags/MixRead.lean:23–186` (`Meter.Splits` :63–65, mixer :101–103).
3. **1.2(b)–(e) Thermal bounds.**
   - The tent form (b): for r > 0 and real a, x →(r, d) y if and only if σ ↦ e^σ·call(x, y, rσ + a)
     is Lebesgue integrable with integral ≤ r·e^((d − a)/r).
   - The calculus (c)(i)–(vi). In (iv), the union over a finite nonempty ι costs r·log #ι.
   - The second-order bound (d): if rate(X) = 1, x →(r, d) y, y →(r′, d′) x, len x = len y and
     dist(x, y) ≤ s with s > 0, then w·x →(s, s·w²) w·y for all small w ≥ 0.
   - Rounding to a mesh (e): mesh_p, regular elements, dist(x, mesh_p x) ≤ δ, and the two-way cost
     δ·w² for small w ≥ 0.
   - Lean: SF `Edge/Bound.lean` (`Bnd` :45–47, `Bnd.tent_iff` :67–79); `Edge/Tiny.lean:66–79`
     (`Bnd.eventually`); `Edge/Round.lean:83–126` (`Regular`, `Regular.cost_mesh`).
   - Stated at the Lean's generality (G2).
4. **2.3(b) The digit and the edge-collision class** (a definition, consumed by three roadmaps).
   - The digit: digit_T(q, p, e) = ⟨Z_e, m_s.read(p.full)⟩ − ⟨Z_e, m_s.read(p.m)⟩, where
     Z_e = Φ((m_s.read(tag_p(q_v, e)))_v).
   - The class has two fields. (i) The digit does not depend on the packet. (ii) Every packet has an
     edge e with |digit| ≤ P^(−4).
   - Each field is quantified over every instance of the flag class at universe 1, every V, w, site,
     tensor model, parameter u and family q.
   - Lean: SF | SAV `Edge/Interface.lean:13–26 | 15–30` (`EdgeCollision`, `EdgeCollisionV`).
   - Comparison: M2 Definition 22.1 (p. 527).
5. **2.4(e) The collision of two rays.**
   - Hypotheses: the packing class at universe 1; a system of stars D with ι and Γ finite and
     nonempty, log #Γ ≤ P and P^95 ≤ log #ι ≤ P^105.
   - Conclusion: some i ≠ j in ι have dist(ray(i), ray(j)) ≤ 2/P^6.
   - With it comes the Witness: a cluster of budget B ≤ P^2000 has a capped J above every Y(i), with
     ∫ e^t d displ(Y(∗), J) ≤ exp(B/2 + P²).
   - Lean: SF | SAV `Edge/Packing.lean:58–104 | 65–112` (`Stars.collision`, `StarsV.collision`), and
     the Witness at :41–44 | 44–48.
   - The packing class: SF `Thermal/Interface.lean:24–54`.
6. **3.5 The edge collision (the headline).**
   - Given the packing class, the class of 2.3(b) holds in the elliptic form and in the abelian form.
   - Lean: SF `Edge/Collision.lean:74–76` (`edgeCollision`) and SAV `Edge/Collision.lean:79–81`
     (`edgeCollisionV`). In the collection both are closed terms, because `Thermal.packing` is
     installed at SF :67 and SAV :71.
   - Comparison: M2 Theorem 22.2 (22.1) (p. 528), at one choice of scales (N3).
   - G1 is its general form.

### General statements beside the filed ones (principle 3)

- **G1. The edge collision at general scales (binding; a final target beside 3.5).**
  - The filed field (ii) is M2's (22.1) at one choice of scales:
    - m = d = P^100, W = P^60001 and Γ = Γ(u) = (ℤ/D)² or (ℤ/D)^(2n);
    - r the r of the parameter.
  - M2 Theorem 22.2 states it for a range of scales. The route of 2.3–2.4 proves that range with the
    same constants.
  - Statement:
    - **Data.** An elliptic parameter p with its P; a finite abelian group Γ with #Γ a power of 2
      and log #Γ ≤ √P; an integer m with P^95 ≤ m·log 2 ≤ P^105; powers of two r, W with
      2 ≤ r ≤ P and W ≥ P^30000. Put Box = {0, …, W − 1}^m, h = log r, and let a tag map be q ∈ Γ^m,
      that is, a homomorphism ℤ^m → Γ.
    - **Field (ii).** Assume the packing class. Then in every tensor model, for every family
      (q_v)_v and every packet p on (Box × Γ) × {0, …, r − 1}, some e ∈ {−1, 0, 1}^m ∖ {0} has
      |digit_T(q, p, e)| ≤ P^(−4).
    - **Field (i).** It needs no P and no packing class. For every finite abelian Γ with #Γ a power
      of 2, all m and all powers of two r, W, the digit does not depend on the packet.
  - **Why the route covers it.** The route needs only five inequalities, and each holds in this
    range:
    - V = (log #Γ + h)/h ≤ P, because √P/log 2 + 1 ≤ P (2.3(c)(iv));
    - ρ = m·r/W ≤ 2·P^(−29894) (2.3(d)(iv));
    - h^(−1/2)·100·log #Γ·ρ^(1/4) ≤ P^(−7000), which is below both P^(−2000)/2 and P^(−6)/2
      (2.3(e)(iii), (iv), (vii));
    - 3h ≤ P², because h ≤ log P (2.3(e)(vii));
    - log #Γ ≤ P and P^95 ≤ log #Vertex ≤ P^105 (2.4(e)).
  - **The two filed forms are corollaries.**
    - Elliptic: log #Γ = 200·B·h ≤ √P = 2^(50t).
    - Abelian: log #Γ = steps·h ≤ t² ≤ √P, where P is that of the big parameter.
    - In both: m·log 2 = P^100·log 2 ∈ [P^95, P^105], r = 2^t ≤ P and W = P^60001.
  - The design writes 3.5 as G1 plus these two specialisations (C7). It rechecks the five
    inequalities above and may widen the range (for instance log #Γ ≤ (P − 1)·h) if it writes the
    changed inequalities out.
  - The range is that of M2 Theorem 22.2: the same conditions on Γ, r and W, and m·log 2 from P^95
    instead of m ≥ P^99. P is restricted to the P of elliptic parameters, because the packing class
    is quantified over them.
- **G2. 1.2 at the generality the Lean and the mathematics support (binding).**
  - (a) The moment calculus holds for measures on ℝ.
    - (i) For s-finite μ, ν: Moment(μ, t, a) and Moment(ν, t, b) give Moment(μ ∗ ν, t, a + b).
      Integrability follows from Tonelli. The integral is `TauCeti.mgf_id_conv`.
    - (ii) The Gaussian, with equality (`ProbabilityTheory.mgf_fun_id_gaussianReal`,
      `ProbabilityTheory.integrable_exp_mul_gaussianReal`).
    - (iii) The image under x ↦ s·x.
  - (b) The tent identity holds for every finite measure μ on ℝ. With C_μ(s) = ∫⁻ max(u − s, 0) dμ(u),
    for r > 0 and real a: ∫⁻ e^σ·C_μ(rσ + a) dσ = r·e^(−a/r)·∫⁻ e^(u/r) dμ(u) in [0, ∞]. The filed
    tent form for x →(r, d) y is this identity at μ = displ(x, y). State the identity, and derive the
    flag form from it.
  - (c) The thermal calculus is stated for every shifted Hadamard lattice with its displacement laws
    (ArithmeticSystemsOnShiftedLattices §§3(a), 5). That is what the Lean has (`[WBT X]` in
    `Edge/Bound.lean`), and it is wider than the filed conventions.
  - (d) The second-order bound is stated in two forms:
    - **The Lemma, for measures.** Let μ be a probability measure on ℝ with
      0 ∈ interior(integrableExpSet id μ), ∫ x dμ = 0 and ∫ x² dμ < 2c. Then
      mgf id μ t ≤ exp(c·t²) for all t near 0. It uses `ProbabilityTheory.analyticAt_mgf`,
      `ProbabilityTheory.iteratedDeriv_mgf_zero` and `isLocalMax_of_deriv_deriv_neg`.
    - **The Theorem, for spaces.** It holds for every space with flags and displacement laws.
  - (e) Rounding is stated from regular elements on, under the flag class, as the Lean has it.
  - Searches found none of (a)(i)'s integrability, (b) or (d)'s Lemma stated in Mathlib, Tau Ceti or
    any roadmap (report). They are this part's own statements.

### Notes

- **N1. SlopeLawsAndMaximisers Part I** (target #45560) owns the call functions of finite measures
  on ℝ. G2(b) is a fact about them, and it is on this part's route, so the design states it here.
  If that roadmap's brief or design puts the identity among its call-function facts and comes
  earlier in the merge order, cite it instead. This is coordination, not a merge: no other statement
  is shared.
- **N2. Comparisons, in prose only, never on Needs lines:**
  - ChernoffBoundsForBoundedSums §1.1, the product rule for independent sums;
  - MathematicalStatisticsAsymptotic §3.3, whose route has E exp(λ·max_j Y_j) ≤ Σ_j E exp(λ·Y_j);
  - LargeDeviations §4.1, the nearest home for G2(d)'s Lemma, which it does not state.
- **N3. Not targets.**
  - M2 Theorem 22.2's first bound (2 + 11/P)·H·log r/(m·log 2) needs the sharper radius
    (2 + 10/P)·H/(m·log 2) of M2's packing theorem. The Lean's packing class does not give it, and
    the collection has no declaration for that bound.
  - M2 Proposition 23.4 and Lemma 22.3 are named in prose. Lemma 22.3's rank identity has the shape
    of a clause of Part I's block systems.
- **N4. The rank side.** The collection's files on ranks import `Edge/Bound`, `Edge/Tiny` and
  `Edge/Round` (filed). No board design, open pull request or roadmap on main cites them or restates
  them (report). If one does later, it cites 1.2.

## Suppliers

| Supplier | What | Where it stands |
| --- | --- | --- |
| TensorizationAndEdgeCollisions (Part I) | (T-a) flag theory; (T-b) sites and price laws; 1.2(a) block systems, (b)(iii)–(iv), (c)(iii), 1.2(d) tensor models (C2) | board target #45475, claimed, no brief |
| ArithmeticSystemsOnShiftedLattices | §§1(c), 2–5, 9, 11, 12: pointed Hadamard and shifted lattices, calls and gaps, displacement laws, flags presentations, cut calculus, joint scores | filed nowhere (R1) |
| ExistenceOfInitialSquares | 1.1: bit strings, gates, "based on I" | board design #45324 (available) |
| ControlledPermutationNetworks | 1.1–1.2 at W = ℕ: the group of gates (via ExistenceOfInitialSquares' C4) | open pull request #8661; merge order line 589 |
| EllipticCurveTorsorPoints | 1.1: the elliptic parameter and its scales r, X, h, P, d, W, D, Γ(u) | board design #43338 (blocked) |
| AbelianTorsorPointsPartV | 1.1(a)–(c): the abelian parameter, base and big parameters, dim, steps, Y | board design #45465 (blocked) |
| Named inputs (C4) | (G1)–(G3) from the roadmap of flags and Gaussian families; sites and price laws from the roadmap of board systems | filed nowhere (R1) |
| The packing class (C5) | Prop hypothesis of 2.4(e) and 3.5, written out here; the roadmap of the packing of flags would own its proof | filed nowhere (R2) |
| Mathlib | `ProbabilityTheory.mgf`, `integrableExpSet`, `Measure.conv`, `mgf_fun_id_gaussianReal` (Probability/Distributions/Gaussian/Real.lean:499), `integrable_exp_mul_gaussianReal` (:514), `analyticAt_mgf` (Probability/Moments/MGFAnalytic.lean:110), `iteratedDeriv_mgf_zero` (:92), `isLocalMax_of_deriv_deriv_neg` (Analysis/Calculus/DerivativeTest.lean:410) | pinned |
| Tau Ceti | `TauCeti.mgf_id_conv` (Probability/Moments/Basic.lean:146) | pinned |

- **Additions asked of suppliers: none.**
  - The filing asks no supplier for an addition.
  - The statements on this part's route that no library or roadmap holds are G2(a)(i)'s
    integrability, G2(b) and G2(d)'s Lemma. They are stated here as this part's own (G2, N1, N2).
- **Order.** This part merges after Part I, ArithmeticSystemsOnShiftedLattices,
  ExistenceOfInitialSquares, ControlledPermutationNetworks, EllipticCurveTorsorPoints and
  AbelianTorsorPointsPartV. None of them cites this part. No edge points backwards: the consumers
  below all come later.

## Consumers

- **TateShafarevichFinitenessPartII** (board target #45545).
  - Its "Taken" (T-c) takes the digit and both classes of 2.3(b).
  - Its filed §2 (elliptic) assumes EdgeCollision, and §3 (abelian) assumes EdgeCollisionV.
  - Its instance list (§4) takes EdgeCollisionV from 3.5.
  - Its (K) and (KV) set the edge of the class against the lower bounds 1/(10^50·P) and
    1/(Y^20·P).
- **SwitchActivationAndDetectionPartVI** (board target #45544) takes the packets and families of
  2.3(a), and the digit and both fields of the class of 2.3(b) (its §2(c), §3(c)–(d)).
- **PreparationAtComplexPlacesPartIII** (board target #45487) takes the mixer of 1.1(a), meters
  that split, and the law and rare-differences bound for mixes of scaled readings of 1.1(c).
- **EllipticCurveTorsorPointsPartV** (board design #43348) names the elliptic class among the seven
  class arguments of the collection's `Assembly.impossible`, in prose only (its C5). It has no Needs
  edge to this part.
- TateShafarevichFiniteness on main has no section that uses the class (C6).

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition (openai/math, commit 25d68c0;
  Apache-2.0; not refereed).
  - Read at the authors' repository, licence class author-page, certified.
  - Printed pages equal page positions (running heads read).
  - Lemma 21.12 p. 525; Definition 22.1 p. 527; Theorem 22.2, (22.1) and Lemma 22.3 p. 528;
    Proposition 23.4 p. 534; Theorem 4.4 p. 53.
  - Comparisons only (C9).
- **OAI26lib.** The collection's Lean library (openai/math, folder `lean/OAI/NumberTheory`, commit
  25d68c0), keyed by `ShaFiniteness/Edge/Collision.lean`.
  - 31 files were read through the sources service: the 28 files of `Flags/` and `Edge/` (SF and
    SAV) restated here, plus `Thermal/Interface.lean` (the packing class, written out in 2.4(e)),
    `Thermal/Packing.lean` and `HeckeWeil/AR/Call.lean`.
  - None contains sorry or an axiom.
  - Every filed line locator checked lands on its declaration (report).
  - Text only; nothing built.
- No book or paper is needed beyond these. The Mathlib and Tau Ceti declarations are cited by name.
- Nothing is requested in `needs-references.toml`.

## Risks

- **R1. Unfiled foundations.**
  - None of these is filed on the board, on main or in an open pull request (searched):
    ArithmeticSystemsOnShiftedLattices, the roadmap of flags and Gaussian families, and the roadmap
    of board systems.
  - Part I is claimed with no brief. ExistenceOfInitialSquares, EllipticCurveTorsorPoints and
    AbelianTorsorPointsPartV are board designs, two of them blocked.
  - The design can be written now, against filed numbers (C2) and the "Taken" paragraph (C4).
  - Its section check will report the unfiled and board-only suppliers as UNRESOLVED until they
    exist. That is sequencing, not a defect to clear by restating them here.
  - This part merges after all of them.
- **R2. The headline is conditional.**
  - 3.5 and G1 hold given the packing class, which this part writes out but does not prove.
  - The collection proves it (`Thermal/Packing.lean`, over `Thermal/Purity/`; M2 Theorem 4.4).
    No roadmap is filed for it.
  - The Scope and the status of 3.5 must say this plainly (C5).
- **R3. Statability.** Nothing at flag level can be stated at the pins, so `Suggested.lean` holds the
  Mathlib-level targets of C10 only. The design must not introduce sorry'd structures for flags,
  meters or sites to state 3.5.
- **R4. Supplier ids may move.** Part I, ExistenceOfInitialSquares, EllipticCurveTorsorPoints and
  AbelianTorsorPointsPartV may renumber when their briefs and READMEs land, and the Needs lines
  follow them. The consumers cite this part by filed §, which C1 keeps.
- **R5. Machine-written source.** The manuscript and the Lean are unrefereed.
  - The filed T1 routes write their inequalities out. The triage rechecked some of them (report):
    - step (5) of 1.1(b);
    - the clip bound of 1.2(e);
    - the Witness cost of 2.4(e);
    - the five inequalities of G1.
  - The design rechecks the rest before it marks a route T1.
