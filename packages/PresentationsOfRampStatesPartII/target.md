Verdict: part-ii
Name: PresentationsOfRampStatesPartII
Base: PresentationsOfRampStates
Owner: none

# Presentations of ramp states, Part II: sums and integrals of losses on an arena object, losses carried by a set of automorphisms and the mutuality inequality, the envelope read at a coarser precision, emission of the powers of the prime, note scores, the charges of a row, instruments and the clock certificate

Filed as board issue #47506. The filed text (`packages/PresentationsOfRampStatesPartII/filed.md`) is
the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C10 and the general targets G1–G3 below. The report
(`reports/TARGET-PresentationsOfRampStatesPartII.md`) records the searches, the locator checks and
the clause-by-clause checks of the filed routes. The filed routes check out: no filed statement is
false as written.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | PresentationsOfRampStates | target #47431, claimed; no triage file yet |
| II | this roadmap | target #47506 |
| III | PresentationsOfRampStatesPartIII | target #47658, available; no triage file |

The family scope names five matters. Part I holds the first and Parts II–III the second. The
construction of the smoothing input and the presentation itself (the third to fifth matters) are
not filed yet.

**Why `part-ii`.** The filing calls itself Part II of PresentationsOfRampStates, and it continues
that roadmap in the same direction.
- Part I ends with the move realizing a small transvection. This part opens the second matter of the
  family scope: losses and the scores that feed them.
- Part III (#47658) cites this part by filed id and builds on it (Consumers).
- This part uses nothing of Part I, and Part I cites nothing of this part. So there is no cycle, and
  no *Needs:* line here names Part I (C10). Precedent: InterpolationByReferenceFlagsPartII also uses
  nothing of its Part I and was triaged `part-ii` on it.

**No merge, not a duplicate.** I compared the target object by object with the open targets and
designs on the board, with main, with the open roadmap pull requests and with the pinned Mathlib
and Tau Ceti. The report has the detail.
- *No other filing restates any of the ten files* (RankCircuits/Spectral/Fee/{Sum, Mute, Mix,
  Shell} and Harp/{Octave, Score, Charge, Instrument, Range, Clock}). Among the open targets'
  bodies, only Part III names Harp/Range and Harp/Clock, and it names them as support cited
  through this part. No board package's filed text or brief names any of the ten files.
- *Neighbours, not overlaps.* Each of the following owns the general object; this part builds on it.
  - RestrictionToSynchronizedIntervals owns losses with their finite sums and the losses owe(i, a)
    (2.4), stable updates (2.5(c)) and the proximal point (2.6(c)). Its 2.6 Comparison says
    explicitly that it does not restate M1's mutuality inequality. That inequality is filed §2(f) here.
  - InterpolationByReferenceFlagsPartII 1.1 owns light measures. MinimalCostLifts 2.2 owns envelopes
    and their value. MinimalCostLiftsPartII 1.3–1.4 owns tracking, fitting, refinement and drop. None
    of them reads an envelope at a coarser precision (filed §4).
  - SimultaneousTranslatedFlagsPartII owns weighted integer vectors, rates, rods and pegs, and notes
    (1.6, 2.7, 2.9). None of its parts defines scores on notes, charges or instruments. Its brief
    lists this part as a consumer of filed §§1, 3(f), 5(c), 6, 6(c), 7, 7(b), 9(a), (b).
- *Searches with no owner found* (roadmaps grep over main and every open head, board packages,
  libraries): mutuality, "carried by" a set of automorphisms, centralizer with loss or prox, note
  score, alphabet of notes, emission and bandwidth floor, instruments, Moreau–Yosida values
  read under a drop, sums and integrals of families of losses, light measures. "Emission" occurs
  only in NoPatchRuleByDiagonalization §1.4, where it is an unrelated notion.

## Corrections and conventions (binding)

- **C1 — ids.** Part III cites this part by filed id: §§3(a), 6–9, 6(5), 6(b), 7 Definition (9),
  7(b), 8(a), 8 Definitions (1)–(3), 9(a), 9(d), §11, §11(6) and §11(7). Keep the family scheme
  "item L.k = filed §k". Keep every clause letter and every numbered definition: §5 (1)–(6), §6
  (1)–(5), §7 (1)–(11), §8 (1)–(4) and §9 (1)–(2).
  - Layer 0, *general forms over an ordered field*, is 0.12–0.14, holding G2, G1 and G3. The numbers
    follow the last filed section, as RestrictionToSynchronizedIntervals numbers its Layer 0
    0.19–0.23 and MinimalCostLifts plans 0.8.
  - Layer 1, *sums, integrals and descents of losses on an arena object; the mutuality inequality*,
    is 1.1–1.4 (filed §§1–4).
  - Layer 2, *emission of the powers of the prime, note scores, charges of a row and instruments*,
    is 2.5–2.10 (filed §§5–10).
  - Filed §11 becomes the closing section "Relation to the manuscript", with its items (1)–(10) kept.
    Say there that it is filed §11, since Part III cites "Part II §11(6)" and "§11(7)".
  - The Conventions carry the table "filed §k(x) ↦ L.k(x)" once. New clauses take the next free
    letter of their section.
  - The dependencies force the filed order. 1.2 needs 1.1 (the sum clause of (b)); 1.3 needs 1.1
    and 1.2; 1.4 needs only suppliers. 2.6 needs 2.5(d); 2.7 needs 2.5 and 2.6; 2.8 needs 1.1, 1.3
    and 2.5–2.7; 2.9 needs 2.5–2.7; 2.10 needs 2.7 and 2.8. Layer 2 needs Layer 1 through 2.8.
- **C2 — supplier ids.** The filing cites its suppliers by the family's short references. Translate
  each citation once, by the Suppliers table. I checked that every cited id exists there with the
  content the filing uses (report). One citation is incomplete: the standard internal type αˢ, from
  which the Notation takes ℝˢ, ℕˢ and ℤˢ, is HyperfiniteLengthCategories 2.4, while the filing cites
  §§5–7. Add 2.4 to the Notation's needs, as the SimultaneousTranslatedFlagsPartII brief does (its C2).
- **C3 — the citation form.**
  - RestrictionToSynchronizedIntervals (#9486) and EllipticCurveEnvironments (#9292) are content pull
    requests, so cite them signed.
  - At triage time every other supplier is on the board only: HyperfiniteLengthCategories I–VI and
    RestrictionToSynchronizedIntervalsPartII as designs or packages, and MinimalCostLifts I–II,
    InterpolationByReferenceFlagsPartII and SimultaneousTranslatedFlags I–II as triage briefs.
  - Before writing *Needs:* lines and Dependencies, rerun `roadmaps list`. Use, for each supplier
    that is still board-only, a form the section check accepts, and use one form for the whole
    README.
- **C4 — one symbol, one meaning.** The filing reuses letters inside this part and against its
  suppliers. Rename each clash once in the Conventions and mention the filed letter. Keep the letters
  Part III cites: D for instruments, with D[G, b] and D°; s and s′ for note scores; t for the time
  in j(r, t); pen(r), ign(r, t), proxy(r, t), flash and st; and c∗s and c·s. The filed §§6(c), 8(a)
  and 9(a) write a second note score t, which clashes with the time t; write it s′, as Part III
  does. The proposed new letters are suggestions; that each symbol has one meaning is binding.
  - *Pin.* The filing names the three points of Pin a, b, c. Follow RestrictionToSynchronizedIntervals
    (Renamings), which writes Pin = {1, 2, 3}, so that a stays a threshold, b a bandwidth and c a
    coefficient.
  - *E.* E is the environment, and also the envelope E = (P, rent) of §4; E_w is the mean. Keep E
    for the environment and E_w for the mean, and write the envelope 𝓔.
  - *D.* D is an instrument (§8) and also the envelope's value (§4, MinimalCostLifts 2.2). Keep D for
    instruments. Write the envelope's value by the symbol MinimalCostLifts' design gives it: that
    brief has to rename one of its own two D's (the leakage of HyperfiniteLengthCategoriesPartIII and
    the envelope's value). Name D↓ after the envelope, for example 𝓔↓.
  - *Sets of automorphisms.* S and T are subsets of Aut(V). T(q, b) is the total of §5. S = expJ(3)
    bounds "sized" (SimultaneousTranslatedFlagsPartII 1.6), which §7(c) uses. Write the subsets
    𝒮, 𝒯 or similar.
  - *s.* s is a note score (§§6, 8, 9), a weighted integer vector s = (z, δ) (§7), the second time
    of §10 and the scalar of §§1(b), 2(b). Keep s for note scores only. The weighted integer vector
    is written σ below.
  - *δ.* δ is the Dirac measure δ_i (InterpolationByReferenceFlagsPartII) and δ(n), and also the
    size of a weighted integer vector. Keep δ for Dirac measures.
  - *κ.* κ is a signature at G (§4) and a marker (§7(10)).
  - *J.* J is the size Q_200 (RestrictionToSynchronizedIntervalsPartII 1.2) and also an internal
    index type (§§1–3, 6, 8, 9). Write the index types I and I′.
  - *j.* j is the charge j(r, t), which Part III cites, and the automorphism of §2(d). Rename the
    automorphism.
  - *P, Q.* P is the stable update of §2(e), the projection of the envelope, and a property of notes
    in §9, where Q is the other property. Q_i is the named sequence. Write the stable update U, as
    RestrictionToSynchronizedIntervals 0.22 does, and the note properties as sets of notes.
  - *Other letters.*
    - u is a map Tone(E) →ᵢ G_master (§§7–9) and an element of Aut(carrier V) (§4).
    - h is a scale (§4) and the Boolean of probe(g, h) (SimultaneousTranslatedFlagsPartII 2.9).
    - g is a scale and the first component of a note (g, τ) (§9(1)).
    - r is a row and the radius r(X) in §4's route.
    - N(b) is the normalising factor, and N = log Q_100 in Part I.
    - m is the size Q_500^1000 and also the weight m(V) of an object. Say so once.
  - *Words.*
    - "rate" has three meanings: the tariff relation (RestrictionToSynchronizedIntervals 2.5(a)),
      rate(s; r, t) (SimultaneousTranslatedFlagsPartII 1.6) and rate_q(i) here. Name the last the
      octave rate (the Lean's octaveRate).
    - "pitch", the second clause of §10, is not the pitch of SimultaneousTranslatedFlagsPartII 2.8.
      Rename the clause.
    - The index type Check of notes takes the name SimultaneousTranslatedFlagsPartII's design gives
      it (that brief's C3).
    - bank(r, t) is neither the type Bank of RestrictionToSynchronizedIntervalsPartII 1.5 nor the
      banks of InterpolationByReferenceFlagsPartII Layer 3.
    - "note score", never bare "score": the flags of HyperfiniteLengthCategoriesPartIV and Part I
      have scores.
    - "carried by 𝒮" is not "carries the law of" (HyperfiniteLengthCategories 4.9).
    - cap(b) is neither clockCap nor the cap mesh (HyperfiniteLengthCategoriesPartII 3.9).
    - "probe" and "tilt" take SimultaneousTranslatedFlagsPartII's sentences (its C3).
- **C5 — no chosen representatives.** The Lean defines D↓(x) through the private `chip`, which
  takes a representative X₀ by choice. Define 𝓔↓(x) by its property instead, as MinimalCostLiftsPartII's
  brief requires for its drop (its C4).
  - 𝓔↓(x) is the element of R_g that the envelope's value at X tracks for every X fitting g with
    drop X = x.
  - Existence of such X is MinimalCostLiftsPartII 1.4(c). The value tracks some element by
    1.4(a)'s route, and that element is unique by 1.3(a) (b = res_g(val a)).
  - So the filed corollary of uniqueness in §4(a) becomes part of the definition.
  - §1's sum Σf is defined for every family: the residue sum on legal families, the zero loss
    otherwise. This is a case split on a proposition, not a choice. Say so in a sentence.
- **C6 — locators.**
  - Cite OAI26lib by folder, file and declaration name in plain type: Spectral/Fee/Sum (rsum,
    rsum_apply, legal_rsum, rsum_zero, rsum_add, rsum_smul, rsum_spike), Spectral/Fee/Mute (Mute,
    mute_owe, mute_zero, Mute.mono, add, smul, rsum, pin, silent, stable, prox, cross), and so on.
  - The filed `file:line` locators all point at the declarations they name (report), but lines do
    not belong in the roadmap.
  - Spectral/Fee/Shell's fits, chip, tracks_chip', tracks_chip, legal_chip and penalty_chip are
    `private`. Say so where they are cited.
  - Spectral/Fee/Shell and Harp/Clock carry the header "Changed for OAI.NumberTheory.EllipticRank":
    length categories there take a signature, which is why 1.4 takes κ
    (HyperfiniteLengthCategoriesPartIII 1.2(c), 2.4).
  - Cite M1 (`OAI26BSD`) by printed number and printed page. Printed pages equal page positions:
    Definition 3.58 (p. 74), Definition 3.59 (pp. 74–75; the mutuality inequality is on p. 75),
    Definition 4.21 (p. 131), Theorem 4.25 (p. 132), Definitions 4.67 and 4.68 (p. 205),
    Definition 4.70 (p. 206), Definition 4.73 and Theorem 4.74 (p. 207), Definition 5.15 and
    Proposition 5.16 (p. 318).
- **C7 — statuses.** Keep the filed status words. Explain T1 and T2 as RestrictionToSynchronizedIntervals'
  Conventions do.
  - T2 marks the legality and penalty clauses of 1.1(a), 1.3(a) and 1.4(b), the legality in 2.6(b)
    and 2.7(b), and the legality in Definitions (1)–(3) of 2.8. Everything else numbered in §§1–9
    is T1.
  - 2.10 is a definition, a hypothesis of later statements. Its Check is a deduction.
  - The closing section carries no status.
  - G1–G3 are T1, with the routes argued under Final targets.
- **C8 — Suggested.lean.** Every filed headline lives in an arena at a scale or needs an environment,
  the rack and notes. These are roadmap definitions far above the pinned libraries, so those
  headlines stay in the README; say so in "How to read the build".
  - `Suggested.lean` states G3 (all clauses) and the lattice form of G2, with `sorry`, against Mathlib
    and Tau Ceti `TauCeti.IsSubmodular`. Use `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`,
    the ordered-field classes at the pin.
  - G1 needs the pair-law cone of HyperfiniteLengthCategoriesPartVI 0.17, which neither pinned
    library has. State it in Lean only if the design restates that structure in its own namespace,
    as RestrictionToSynchronizedIntervals' `Suggested.lean` does. Otherwise keep G1 in the README.
- **C9 — boundaries in the Summary.** Say what this part does not state:
  - the internal universe, scales, residue fields, small types, measures, residue sums and integrals
    (HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII);
  - length categories, charts, penalties, petit families, wealth, arenas and views
    (HyperfiniteLengthCategoriesPartIII–VI);
  - losses, weights, stable updates, box stock and the proximal point (RestrictionToSynchronizedIntervals);
  - the named sizes, the rack and the job of an environment (RestrictionToSynchronizedIntervalsPartII),
    and environments themselves (EllipticCurveEnvironments);
  - light measures (InterpolationByReferenceFlagsPartII);
  - envelopes (MinimalCostLifts), and drops and refinement (MinimalCostLiftsPartII);
  - internal norms, rates, weighted integer vectors, evaluation maps and notes
    (SimultaneousTranslatedFlags, SimultaneousTranslatedFlagsPartII);
  - reachability with a cap and programs of proximal steps (Part III), and the construction of the
    presentation (not filed).
- **C10 — Part I.** No *Needs:* line names Part I. The Summary states the family's parts, as above,
  and says that Part III cites both earlier parts. The merge order puts Part I before this part,
  because it is the base, and this part before Part III.

## Scope

**What this part owns.** Three layers and a closing section (C1).

1. *Layer 0, general forms over an ordered field* (0.12–0.14).
   - 0.12 = G2: monotone linear combinations of cone losses.
   - 0.13 = G1: losses carried by a set of automorphisms of a pair-law cone, and the mutuality
     inequality for finitely many weighted inputs.
   - 0.14 = G3: the emission of a geometric ladder and the bounds on its total.
2. *Layer 1, sums, integrals and descents of losses on an arena object; the mutuality inequality*
   (1.1–1.4).
   - 1.1: the sum of a family of losses over a type small at G.
   - 1.2: losses carried by a set 𝒮 ⊆ Aut(V), with the headline (f).
   - 1.3: integrals of a legal family of losses against light measures.
   - 1.4: the envelope read at a coarser precision (definition by property, C5), with the
     headlines (a)–(c).
3. *Layer 2, emission, note scores, charges of a row and instruments* (2.5–2.10).
   - 2.5: powers of ℓ, the octave rate, the bandwidth floor and cap, emission, literal rates, the
     exponent type and the total, with bounds (e), (f) and the residue (g).
   - 2.6: sparse and audible bandwidths, note scores, their measures and operations, and smallness
     of Col and Check.
   - 2.7: the charges of a row (Definitions (1)–(11); headline).
   - 2.8: instruments and the losses they assign to note scores, with the headline (d).
   - 2.9: the notes a note score uses, with the headline (d).
   - 2.10: the clock certificate (definition; headline).
4. *Relation to the manuscript* (filed §11): items (1)–(10), in the author's words, with the locators
   of C6 and no status.

**What it does not own.** Everything the filed "Owned elsewhere" paragraph lists, at the ids of the
Suppliers table (C9).

**Additions to suppliers.** None. The filing asks for none, and none is needed. I checked every
object the routes take from a supplier, and each is stated where the filing cites it (report).
- The general forms G1–G3 are new statements. They stay in this part's Layer 0 rather than as
  additions to RestrictionToSynchronizedIntervals Layer 0:
  - that roadmap is a content pull request (#9486);
  - its 2.6 Comparison leaves the mutuality inequality to others;
  - the family places such general forms in the consumer's own Layer 0 (MinimalCostLifts 0.8, the
    Layer 0 of RestrictionToSynchronizedIntervals itself).

## Final targets

Notation is the filed text's after C4. G is a scale, A an arena at G with an object V (HyperfiniteLengthCategoriesPartVI
1.1), and losses, weights w on Pin, E_w, stable updates and prox are those of RestrictionToSynchronizedIntervals
2.3–2.6. E is an environment with prime ℓ, k = J^8 and master = ℓ^k (RestrictionToSynchronizedIntervalsPartII
1.3(c)). The filed headlines come first, then the general forms.

1. **The mutuality inequality for arena losses** (filed §2(f), item 1.2(f); headline).
   - *Definition.* For 𝒮 ⊆ Aut(V), a loss L is *carried by 𝒮* if, for every weight w,
     X : Pin → Pt(V) and Y ∈ Pt(V), the inequalities owe(iY, Y, a) ≤ E_w(p ↦ owe(iX_p, X_p, a)) for
     all i ∈ 𝒮 and a ∈ R_G give L(Y) ≤ E_w(p ↦ L(X_p)).
   - *Statement.* Let A have box stock (RestrictionToSynchronizedIntervals 2.6(a)), let L be carried
     by 𝒮, and let M be a loss with M(iZ) = M(Z) for all i ∈ 𝒮 and Z. Then
     L(prox_M(w, X)) ≤ E_w(p ↦ L(X_p)) for every w and X.
   - The same holds if M is carried by 𝒯 and every element of 𝒮 commutes with every element of 𝒯.
   - The supporting clauses (a)–(e) of 1.2 are as filed: owe(i, a) carried; zero; enlarging 𝒮; sums,
     scalings and §1 sums; one point; invariance under the centralizer; stable updates.
   - Status: T1. Locator: OAI26lib Spectral/Fee/Mute (Mute, Mute.prox, Mute.cross; the others for
     (a)–(e)). Mathlib `Commute`, `Subgroup.centralizer` and `Subgroup.mem_centralizer_iff`. M1
     Definition 3.59 (p. 75) is the comparison.
2. **The envelope read at a coarser precision** (filed §4(a)–(c), item 1.4; headlines).
   - *Setting.* Let g ≤ h ≤ G be scales, κ a signature at G (HyperfiniteLengthCategoriesPartIII 1.2(c))
     and C a length category at G with signature κ (2.4 there), with no class assumed. Let V be a view
     of C at g (HyperfiniteLengthCategoriesPartVI 3.9), with refine(V) and drop
     (MinimalCostLiftsPartII 1.4). Let 𝓔 be an envelope on refine(V), with value D_𝓔
     (MinimalCostLifts 2.2(a)).
   - (a) For every x ∈ Pt(V) there are X ∈ Pt(refine V) fitting g with drop X = x. There is exactly
     one 𝓔↓(x) ∈ R_g that D_𝓔(X) tracks for every such X (MinimalCostLiftsPartII 1.3(a)). This
     defines 𝓔↓ (C5).
   - (b) 𝓔↓ is a loss on V, and D_𝓔(X) tracks 𝓔↓(drop X) for every X fitting g.
   - (c) If a ∈ Aut(carrier V) and D_𝓔(act(a)X) = D_𝓔(X) for every X ∈ Pt(refine V), then
     𝓔↓(act(a)x) = 𝓔↓(x) for every x ∈ Pt(V).
   - Status: (a), (c) and (b) T1, except the legality and penalty clauses of (b), which are T2.
     Locator: Spectral/Fee/Shell (Envelope.shell, tracks_shell, invariant_shell; private fits, chip,
     tracks_chip', tracks_chip, legal_chip, penalty_chip).
3. **The charges of a row** (filed §7, Definitions (4)–(11) with (a) and (c); item 2.7; headline).
   Let r be a row, t ∈ ℝˢ, σ a weighted integer vector (SimultaneousTranslatedFlagsPartII 1.6),
   x : Col →ᵢ ℝˢ and y a marker. The definitions are as filed:
   - st(r, t, σ) = ch(rod(r, σ), max(rate(σ; r, t), master⁻²));
   - bank(r, t) = Σ_(i∈Col) st(r, t, axis(i));
   - j(r, t) = m⁻¹·(hedge·bank(r, t) + Σ_(i∈Col) st(r, t, extra(i)));
   - ax(r, t, x) = st(r, t, physical(x));
   - pen(r) = Q_1100·Σ_(i∈Col) Σ_(l∈Check) δ(tilt(peg(r, i), l));
   - ign(r, t) = j(r, t) + pen(r);
   - flash(r, t, y) = ax(r, t, single_(mc(y))(1)) + hedge·j(r, t) + pen(r);
   - proxy(r, t) = Q_900·bank(r, t) + pen(r).

   Here ch(u, q) = N∗Σ_(i∈Pw(E)) part_i(u, q), with N(b) = (4·T(q, b))⁻¹, for master⁻² ≤ q.
   - (a) If master⁻² ≤ q and b is audible at G, then (4·T(q, b))⁻¹ is moderate at G.
   - (b) The note scores (1)–(11) are defined and legal in their arguments.
   - (c) If |t| ≤ clockCap and σ is sized, then st(r, t, σ) = ch(rod(r, σ), rate(σ; r, t)).
   - Status: (a), (c) T1; (b) T1 except legality, which is T2. Locator: Harp/Charge (volume_mod,
     dual, partChord, chord, stem, stem_eq, bank, j, axial, pen, ign, flash, proxy).
4. **The charges use only notes of their row** (filed §9(d), item 2.9(d); headline). For every row r,
   t ∈ ℝˢ, weighted integer vector σ, x : Col →ᵢ ℝˢ and marker y, each of st(r, t, σ), ax(r, t, x),
   pen(r), bank(r, t), j(r, t), ign(r, t), proxy(r, t) and flash(r, t, y) uses only notes of r.
   - This means that for every b ∈ ℝˢ the support of its measure at b consists of notes whose first
     component is ev_(r,v) for some v : Tile →ᵢ (Col →ᵢ ℤˢ) (SimultaneousTranslatedFlagsPartII 2.7).
   - Nothing is assumed of t, σ or x.
   - Status: T1. Locator: Harp/Range (uses_stem, uses_axial, uses_pen, uses_bank, uses_j, uses_ign,
     uses_proxy, uses_flash).
5. **The dense loss of an emitted pair at a literal rate** (filed §8(d), item 2.8(d); headline). Let
   A be an arena at topS, V an object, D an instrument for E on V (2.8, Definition (1)),
   u : Tone(E) →ᵢ G_master, and q ∈ ℝˢ with master⁻² ≤ q and Q_1240000⁻¹ < q·ℓ². Then
   D°(ch(u, q)) = res_topS((4q)⁻¹)•D°(pair(u)). Status: T1. Locator: Harp/Instrument (dense_chord,
   with band_chord and Loss.rsum_spike).
6. **The clock certificate** (filed §10, item 2.10; headline, a definition). Let A be an arena at topS,
   V an object, D an instrument, r a row, t ∈ ℝˢ and Y ∈ Pt(V). D is *timed* at (r, t, Y) if two
   clauses hold.
   - (heat) For every t′ with |t′| ≤ clockCap and exp(t − t′) moderate at gS:
     val D°(j(r, t′))(Y) =ₐ_(v(gS)) exp(t − t′)·val D°(j(r, t))(Y).
   - (the second clause; rename it, C4) The same comparison for ax(r, ·, x), for every
     x : Col →ᵢ ℝˢ with |x|ₕ moderate at gS (SimultaneousTranslatedFlags 2.10(c)).
   - The clock multiplier is res_topS(exp(−t)). The Check (both clauses at t′ = t when |t| ≤ clockCap)
     is a deduction. Locator: Harp/Clock (cold, Instrument.Timed).
7. **G2 — monotone linear combinations of cone losses** (new section 0.12; general form of 1.1(a)–(b),
   1.3(a)–(c) and the sum clause of 1.2(b)).
   - *Setting.* Let K be a linearly ordered field with a square-root map and P a pair-law cone over K
     (HyperfiniteLengthCategoriesPartVI 0.17). Let I be a type, s ⊆ I, ℱ a K-submodule of the
     functions I → K, and Φ : ℱ → K a K-linear map that is monotone on s: Φ(F) ≤ Φ(F′) whenever
     F ≤ F′ on s. Let (f_i) be a family of maps P → K with i ↦ f_i(X) ∈ ℱ for every X, and with f_i
     a cone loss (RestrictionToSynchronizedIntervals 0.20) for every i ∈ s.
   - (i) X ↦ Φ(i ↦ f_i(X)) is a cone loss.
   - (ii) If every f_i with i ∈ s is carried by 𝒮 (G1), so is X ↦ Φ(i ↦ f_i(X)).
   - (iii) *Lattice form, for `Suggested.lean`.* For a lattice L, a monotone K-linear Φ on all of
     I → K and maps f_i : L → K each submodular (Tau Ceti `TauCeti.IsSubmodular`),
     x ↦ Φ(i ↦ f_i(x)) is submodular. At Φ = Σ_(i∈t) for a finite t this is the finite-sum closure,
     which Tau Ceti states only for two summands (`TauCeti.IsSubmodular.add`).
   - *Route (T1).* Linearity turns the sum of the values at X ⊓ Y and X ⊔ Y into Φ of the sum of
     the families, and monotonicity on s compares it with Φ(F(X) + F(Y)). Convexity follows the same
     way from (1 − t)F(X) + tF(Y) ∈ ℱ. Shift invariance holds termwise, and 0 ≤ Φ(F) since Φ(0) = 0.
     For (ii), Φ(F(Y)) ≤ Φ(Σ_p w_p F(X_p)) = Σ_p w_p Φ(F(X_p)).
   - *Instances.* Filed 1.1 is Φ = the residue sum over a small type on legal families, with s = I
     (HyperfiniteLengthCategoriesPartII 4.12(b)). Filed 1.3 is Φ = μ, monotone on the support s of
     μ (4.11(e) there). RestrictionToSynchronizedIntervals 0.20(b) is Φ = Σ_(i∈t). The legality and
     penalty clauses of 1.1 and 1.3 are arena statements and stay there.
8. **G1 — losses carried by automorphisms of a pair-law cone, and mutuality for finitely many inputs**
   (new section 0.13; general form of 1.2).
   - *Setting.* K and P are as in G2. Aut(P) is the group of bijective embeddings P → P
     (RestrictionToSynchronizedIntervals 0.19(b)). ι is a finite type, with weights w on ι and E_w as
     in 0.21 there. Let 𝒮, 𝒯 ⊆ Aut(P).
   - *Definition.* A map L : P → K is *carried by 𝒮 over ι* if, for all w, X : ι → P and Y ∈ P,
     owe(iY, Y, a) ≤ E_w(p ↦ owe(iX_p, X_p, a)) for all i ∈ 𝒮 and a ∈ K gives
     L(Y) ≤ E_w(p ↦ L(X_p)).
   - (a)–(e): filed 1.2(a)–(e) with ι for Pin and K for R_G. The one-point clause (c) uses weights
     concentrated at one index (ι nonempty). (e) holds for every stable update U for w
     (RestrictionToSynchronizedIntervals 0.22) with i(U X) = U(i∘X) for i ∈ 𝒮.
   - (f) *Mutuality.* Let L be carried by 𝒮, and let rate be a tariff on P (0.21(b) there) invariant
     under 𝒮: rate(iZ, e) holds exactly when rate(Z, e) holds, for i ∈ 𝒮. Suppose every X : ι → P
     has a best point U(X) for (rate, w) (0.21(c) there). Then L(U(X)) ≤ E_w(p ↦ L(X_p)) for
     every X.
   - In particular, if M is a cone loss carried by 𝒯 and every element of 𝒮 commutes with every
     element of 𝒯, then the tariff of M is 𝒮-invariant by (d), and the conclusion holds for best
     points of M.
   - *Route (T1).*
     - (a) owe(i, a) is a cone loss (0.20(b) there). The hypothesis at the threshold min(a, 0) is
       the conclusion.
     - (d) An embedding preserves owe (0.19(b) there), so owe(i(jX), jX, a) = owe(iX, X, a) when
       ij = ji. Then apply (c) both ways.
     - (e) The owe law of stable updates (0.22(a) there) at the constant thresholds, with
       Σ_p w_p = 1.
     - (f) U is a stable update (0.22(a) there). For i ∈ 𝒮, (iU(X), c) is best for i∘X, because i
       preserves d, hence fid, and rate. So iU(X) = U(i∘X) by (unique) (0.21(c) there), and (e)
       applies.
   - Filed 1.2(f) is the instance K = R_G, P = Pt(V), ι = Pin, rate = the tariff of the loss M and
     U = prox_M(w, ·), with existence from box stock (RestrictionToSynchronizedIntervals 2.6(c)).
   - This is the shape of M1 Definition 3.59 (p. 75): a probability law on a finite list of inputs,
     with the comparison condition of 1.2 in place of commuting shifts of word costs.
9. **G3 — the emission of a geometric ladder** (new section 0.14; general form of 2.5(b), (c), (e),
   (f)).
   - *Setting.* Let K be a linearly ordered field, ℓ ∈ K with 1 ≤ ℓ, k ∈ ℕ and q, c ∈ K. Index i ≤ k
     is *emitted* if i = 0 or q·ℓ^(2i) ≤ c. T = Σ_(i≤k, i emitted) q·ℓ^(2i).
   - (i) Emission is monotone in c. If 0 ≤ q, it is closed downwards: j emitted and i ≤ j give i
     emitted. The filing assumes 0 < q.
   - (ii) If 0 ≤ q, then q ≤ T, and q·ℓ^(2i) ≤ T for every emitted i.
   - (iii) T ≤ (k + 1)·max(q, max(c, 0)).
   - (iv) If 0 ≤ q and c < q·ℓ², only 0 is emitted and T = q.
   - (v) *Lower bound.* If 0 ≤ q, c ≤ 1 and 1 ≤ q·ℓ^(2k), then c ≤ T·ℓ².
   - *Route (T1).* (i)–(iv) term by term. (v): if T·ℓ² < c, induction on i ≤ k shows every i is
     emitted, as q·ℓ^(2(i+1)) ≤ T·ℓ² < c by (ii). Then 1 ≤ q·ℓ^(2k) ≤ T ≤ T·ℓ², so
     c ≤ 1 ≤ T·ℓ², a contradiction.
   - *Instances.* Filed 2.5(b), (c), (e), (f) are the transfer (HyperfiniteLengthCategories 2.5) of
     (i)–(v) over ℝ at ℓ = radix(E), k = J^8 and c = cap(b) = min(max(b, γ), 1). Note
     cap(b) ≤ max(b, γ) and γ > 0, master⁻² ≤ q is 1 ≤ q·ℓ^(2k), and a literal rate at b = 0 is
     (iv) with c = min(γ, 1). The filed internal-induction routes may be kept; the transfer is a
     second T1 route.
   - *Lean form.*

     ```lean
     theorem emitted_total_lower {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
         (ℓ q c : K) (k : ℕ) (hℓ : 1 ≤ ℓ) (hq : 0 ≤ q) (hc : c ≤ 1)
         (hk : 1 ≤ q * ℓ ^ (2 * k)) :
         c ≤ (∑ i ∈ Finset.range (k + 1),
               if i = 0 ∨ q * ℓ ^ (2 * i) ≤ c then q * ℓ ^ (2 * i) else 0) * ℓ ^ 2 := sorry
     ```

## Suppliers

All are earlier in the merge order, or must be placed earlier when they are added. Ids per C2.

| Supplier (filed short form) | State (2026-12-27) | Ids used here |
| --- | --- | --- |
| HyperfiniteLengthCategories (HLC I) | board design; ORDER 530 | §§5–7, 9(c), (d), 10(b), 11(b) → 2.5, 3.6, 3.7, 4.9(c), (d), 4.10(b), 4.11(b); plus 2.4 (C2) |
| HyperfiniteLengthCategoriesPartII | board design; ORDER 528 | §§1(a), 2(b), (d), 6(a), (b), 7(b), (d), 10(b), 11(a), (c), (e), 12(a), (b), 14(b), (c) → 1.1(a), 1.2(b), (d), 2.6(a), (b), 2.7(b), (d), 4.10(b), 4.11(a), (c), (e), 4.12(a), (b), 5.14(b), (c) |
| HyperfiniteLengthCategoriesPartIII | board design; ORDER 531 | §§2(c), 4 → 1.2(c) (signatures), 2.4 (length categories at a scale) |
| HyperfiniteLengthCategoriesPartIV | board design; ORDER 532 | §12 → 4.12 (charts; fitting flags) |
| HyperfiniteLengthCategoriesPartV | board design; ORDER 533 | §§5(c), 8(b), (c), 11(a), (b), (e), (f), 12(a), 14(a) → 2.5(c), 2.8(b), (c), 3.11(a), (b), (e), (f), 3.12(a), 3.14(a) |
| HyperfiniteLengthCategoriesPartVI | board design; ORDER 534 | §§1, 2(b), 7(f), 9(a) → 1.1, 1.2(b), 2.7(f), 3.9(a); G1–G2 use 0.17–0.20 |
| RestrictionToSynchronizedIntervals (RSI I) | content PR #9486; ORDER 644 | §§2(b), (c), 3(a), (b), 4(a), (c), 5(c), 6(a), (c), 10(c) → 1.2(b), (c), 2.3(a), (b), 2.4(a), (c), 2.5(c), 2.6(a), (c), 3.10(c); G1–G2 use 0.19(b), 0.20, 0.21(b), (c), 0.22(a) |
| RestrictionToSynchronizedIntervalsPartII (RSI II) | board package; ORDER 656 | §§1(b), 2, 3(a)–(e) → 1.1(b) (single_i), 1.2 (J, m, clockCap, gS, topS), 1.3(a)–(e) (rack, Col, Marker, mc, |Col|ₕ < Q_501, job, masterN, radix, Tile) |
| InterpolationByReferenceFlagsPartII (RFL II) | triage brief; design blocked; not in ORDER | §§1(a), (b)(1)–(5), (c), 2 → 1.1(a), 1.1(b)(1)–(5), 1.1(c), 1.2 (light measures) |
| MinimalCostLifts (MCL I) | triage brief; design available; not in ORDER | §2(a)–(c) → 2.2(a)–(c) (envelopes, D a loss, movement and radius) |
| MinimalCostLiftsPartII (MCL II) | triage brief; design available; not in ORDER | §§2(d), 3(a)–(c), 4(a)–(d) → 1.2(d) (act), 1.3(a)–(c) (tracking, fitting, drops), 1.4(a)–(d) (refine, drop) |
| SimultaneousTranslatedFlags (STF I) | triage brief; design blocked; not in ORDER | §10(c) → 2.10(c) (|x|ₕ) |
| SimultaneousTranslatedFlagsPartII (STF II) | triage brief; design blocked; not in ORDER | §§1, 3, 5(c), 6, 6(c), 7, 7(b), 9(a), (b) → 1.1 (Tone), 1.3 (clock bound, rates), 1.5(c) (hedge), 1.6, 1.6(c) (weighted integer vectors, sized, master⁻² ≤ rate), 2.7, 2.7(b) (ev, rod, peg), 2.9(a), (b) (Check, notes, probe, tilt) |
| EllipticCurveEnvironments | content PR #9292; ORDER 93 | §§12–13 → 4.12–4.13 (environments, the prime, the job) |
| Mathlib | pinned | `Commute` (Algebra/Group/Semigroup.lean), `Subgroup.centralizer`, `Subgroup.mem_centralizer_iff` (GroupTheory/Subgroup/Centralizer.lean); `Finset.sum` and the ordered-field classes for G3 |
| Tau Ceti | pinned | `TauCeti.IsSubmodular` (Order/Lattice/Submodular.lean), with `TauCeti.IsSubmodular.add` for comparison in G2 |

**Library searches.**
- Tau Ceti has `TauCeti.IsSubmodular` with `isSubmodular_const`, `isSubmodular_finsetSum` (sums of
  fixed weights over a finset, a different statement), `IsSubmodular.add` and
  `IsSubmodular.comp_latticeHom`. It has no closure of submodular functions under finite sums,
  scalings or monotone linear functionals, so G2(iii) is new. Mathlib has no submodular functions
  on lattices.
- Neither library has scales, arenas, losses, note scores or environments. No roadmap states the
  geometric-emission bounds of G3; "emission" in NoPatchRuleByDiagonalization §1.4 is another notion.
- Mathlib's `Commute` and `Subgroup.centralizer` are the objects of 1.2(d), (f), used through
  `Subgroup.mem_centralizer_iff`.

**Merge order.** After HyperfiniteLengthCategories I–VI, RestrictionToSynchronizedIntervals,
RestrictionToSynchronizedIntervalsPartII and EllipticCurveEnvironments, and after InterpolationByReferenceFlagsPartII,
MinimalCostLifts, MinimalCostLiftsPartII, SimultaneousTranslatedFlags and SimultaneousTranslatedFlagsPartII,
which are not yet in ORDER.txt. After Part I (the base, C10) and before Part III.

## Consumers

- **PresentationsOfRampStatesPartIII** (#47658). It cites, by filed id:
  - §3(a): the integral is legal in measure and family;
  - §§6–9, in particular §6(5), §6(b), §7 Definition (9), §7(b), §8(a), §8 Definitions (1)–(3),
    §9(a) and §9(d);
  - §11, §11(6) and §11(7).

  It uses note scores with c·s, the charges j, pen, ign, proxy and flash, D[G, b] and its laws, and
  the notes a note score uses. It names Harp/Range and Harp/Clock as support restated here. Keep
  these ids (C1).
- **The later matters of PresentationsOfRampStates** (not filed): the smoothing input from a record of
  cuts, and the presentation with its equivariance and invariance. These are the natural consumers
  of the mutuality inequality (1.2(f)), of the envelope read at a coarser precision (1.4) and of the
  clock certificate (2.10). None of them cites this part yet.
- Through the family: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, the end goals the filing
  names, which are reached through the family's later parts.
- No other open target or design cites this part. A search of the open board issues for
  "PresentationsOfRampStatesPartII" finds only this target and Part III.

## Sources

- **OAI26BSD** (M1): OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition, at commit 25d68c0 of the authors'
  repository openai/math. Apache-2.0, licence class `author-page`, certified in `sources.toml`.
  - Comparison only: Definitions 3.58, 3.59, 4.21, 4.67, 4.68, 4.70, 4.73, 5.15, Theorems 4.25 and
    4.74, and Proposition 5.16, at the pages of C6.
  - The eleven printed numbers and the substance of §11's items agree with the manuscript (report).
- **OAI26lib**: the formal library in the same repository, lean/OAI/NumberTheory/RankCircuits.
  Apache-2.0, `author-page`, certified, keyed by Spectral/Fee/Mute.
  - The other nine restated files were read at the same commit through the sources service.
  - None contains `sorry`, `admit`, `native_decide` or an axiom.
  - Consulted as text; nothing was built.
- **Mathlib and Tau Ceti** at the pins of `lake-manifest.json`: the declarations of the Suppliers table.
- No text is missing; `needs-references.toml` is not written.

## Risks

- *Most suppliers are not designed yet.* MinimalCostLifts I–II, InterpolationByReferenceFlagsPartII
  and SimultaneousTranslatedFlags I–II exist only as triage briefs, and their ids above come from
  those briefs' C1. Recheck each id against the supplier's design or pull request before writing
  Needs lines (C2, C3).
  - In particular, the symbol MinimalCostLifts' design gives the envelope's value fixes a letter here
    (C4).
  - The name SimultaneousTranslatedFlagsPartII's design gives Check fixes another.
- *Board-only suppliers and the section check.* Signing an id of a supplier with no content pull
  request makes the section check fail. Use the accepted form per supplier (C3) and rerun
  `roadmaps list` before submission.
- *Foundations far above the libraries.* The internal universe, scales, arenas, length categories,
  envelopes and environments are roadmap definitions. Every filed headline is therefore statable
  only in the README, and `Suggested.lean` carries G3 and the lattice form of G2 (C8).
  - If the design wants G1 in Lean, it must restate the pair-law cone, as RestrictionToSynchronizedIntervals
    does. That is a large restatement, and it is optional.
- *The T2 clauses.* Legality and penalties of 1.1, 1.3, 1.4(b), 2.6(b), 2.7(b) and 2.8 follow the
  collection's tactics. Their routes name the Lean's steps, and the side conditions those tactics
  close are not written out. A reviewer may ask for more. The filing's status paragraph states this
  limitation, and the design keeps it.
- *Choice in a definition.* The Lean's `chip` (1.4) chooses a representative. The design must define
  𝓔↓ by its property (C5), or the gate will refuse the definition.
- *Machine-written sources.* M1 and OAI26lib are unrefereed. M1 is a comparison only, never a route
  input. Every route here is checked against the cited supplier sections, not against M1.
- *Part I not yet triaged.* Part I is claimed and has no brief. If its triage changes the family's
  numbering or the base, recheck C1 and C10. Part III's ids of this part are the filed ones and
  must not move.
