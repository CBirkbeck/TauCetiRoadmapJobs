Verdict: part-ii
Name: SimultaneousTranslatedFlagsPartII
Base: SimultaneousTranslatedFlags
Owner: none

# Simultaneous translated flags, Part II: frames of the rack with integral changes of frame, row and column scales, block triangular matrices on the columns, the Gram remainder and its rounding to weighted integer vectors, evaluation maps on the registry, and invertible Fourier multipliers

Filed as board issue #46360. The filed text (`packages/SimultaneousTranslatedFlagsPartII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the corrections and conventions C1–C11 and to the general targets G1–G2 below. The report
(`reports/TARGET-SimultaneousTranslatedFlagsPartII.md`) records the searches, the locator checks and
the clause-by-clause checks of the filed routes. The filed routes check out: no filed statement is
false as written.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | SimultaneousTranslatedFlags | target #46270, triaged `design` (brief on board main); design pending |
| II | this roadmap | target #46360 |
| III | SimultaneousTranslatedFlagsPartIII | target #46405, available; no triage file |
| IV | SimultaneousTranslatedFlagsPartIV | target #46449, available; no triage file |
| V | SimultaneousTranslatedFlagsPartV | target #46648, available; no triage file |
| VI | SimultaneousTranslatedFlagsPartVI | target #46808, available; no triage file |

**Why `part-ii`.** The filing calls itself Part II of SimultaneousTranslatedFlags, and it continues
Part I in Part I's direction:
- it uses Part I's internal norms (2.10), moderate elements and closeness (2.11), pointwise
  operations on internal arrays (2.12), tests and basic tests (1.5) and the shifted ζ-value (1.7);
- it starts where Part I stops: Part I ends with norms, heights and clearing on internal arrays
  (Layer 2, 2.10–2.14), and this part opens with the frames of the rack and the matrices built on
  them;
- Part I's brief lists this part as a consumer and asks for exactly this verdict ("each should be
  triaged `part-ii` on the part before it").

The later parts plan the rest of the six-part roadmap (stamps and clearing, branch matrices, the
conditions on translated flags, pairs of points, the score, and one family meeting all conditions).
This part states no flag and no clause of M1 Theorem 4.16.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the 182 open roadmap pull requests and with the pinned Mathlib
and Tau Ceti. The report has the detail.
- *No other filing restates any of the ten files* (RankCircuits/Freeze/Frames, Igneous/Rate,
  Marker/Plumb, Harp/{Frame, Stencil, Rod, Harp, Note, Play, Sample}). In the 260 open target and
  design issues they occur only in the "cited as support, not restated" lists of consumers: STF III
  and FSOG III name Igneous/Rate, FSOG I names Marker/Plumb, FSOG IV names Harp/Rod, FSOG VI names
  Harp/Harp, PRS II names Harp/Note, and PRS III names Harp/Play and Harp/Sample.
- *Fourteen open targets cite this part by filed id* (Consumers). None restates a clause of it.
- *Neighbours, not overlaps.* Each of the following owns the general object; this part applies it to
  the rack of an environment and writes out the comparisons of sizes.
  - GeometryOfPositiveForms §9(c) (design #47315) owns the lists of frames in every dimension. §2
    here is their transfer to the internal rack, with the sizes of the collection.
  - RestrictionToSynchronizedIntervalsPartII 2.6(a) (board package) owns block triangular matrices
    over any ring. §4 here transfers them to Marker and Bit over ℝ and bounds their norms.
  - EllipticCurveEnvironmentsPartVII 4.4(a)–(d) (triage brief) owns spectra, Fourier kernels, shift
    actions and the change of group. §8 here applies them to the registry with the product
    bicharacter.
  - FrobeniusShearsOnGrids (#46661) realizes marker changes of determinant ±1 by moves. It cites §§2
    and 4 here as suppliers and restates other files.
- *Libraries.*
  - Mathlib has the Gram inequality for a continuous linear map, `Matrix.posSemidef_opNorm_smul_gram_sub_gram`.
  - Tau Ceti has Gram factorisation, `Matrix.posSemidef_iff_eq_conjTranspose_mul_self` and
    `Matrix.conjTranspose_mul_self_eq_gram`.
  - Neither has the Gram remainder of 1.5(a) itself, and no roadmap states it.
  - The invertibility criterion for group matrices is stated only for the cyclic group over ℂ: Tau
    Ceti `TauCeti.isUnit_circulant_iff` and SamplingAndDiscreteFourierAnalysis §2.2 (main).
    ClassicalArithmeticCompletion §7.5 (main) factors the group determinant. G1 below is the
    general statement.

## Corrections and conventions (binding)

- **C1 — ids.** Fourteen consumers cite this part by filed §k(x), and between them they cite every
  filed section §§1–11 (Consumers). Number the sections `L.k`, with the filed number k as minor id,
  and keep every clause letter, the sub-clauses 1.4(c)(i)–(iv), and the numbered definitions (§2,
  Definitions (1)–(5)).
  - Layer 1 = 1.1–1.6. Filed §1, the setting and notation, is section 1.1: PRS II cites "§1".
  - Layer 2 = 2.7–2.10.
  - Filed §11 becomes the section "Relation to the manuscript" after Layer 2, as in Part I.
    STF IV cites "Part II §11" in prose, so say there that it is filed §11.
  - The Conventions carry the table "filed §k(x) ↦ L.k(x)" once. They also say that "§n(x)", in the
    family's numbering, is clause (x) of the section with minor id n.
  - New clauses take the next free letter of their section and are never inserted between filed
    clauses: G2 is 1.5(d) and G1 is 2.8(d).
  - Name the layers by their mathematics, not "Layer 1 (§§2–6)". For example: Layer 1, "Frames,
    scales, block triangular matrices, the Gram remainder and rounding"; Layer 2, "Evaluation maps
    on the registry and invertible Fourier multipliers".
  - The dependencies force the filed order (report): 1.4 needs 1.2–1.3; 1.5 needs 1.2 and 1.4; 1.6
    needs 1.3–1.5; 2.7 needs 1.6; 2.8 needs 2.7; 2.9 needs 2.7; 2.10 needs 2.7–2.9. 1.2 and 1.3 need
    only suppliers.
- **C2 — supplier ids.** The filed text cites its suppliers in the family's §k numbering. Translate
  each citation once, to the ids in the Suppliers table. Every cited id exists there with the
  content the filing uses (report). One citation is incomplete. Filed §1 takes ℝˢ, ℤˢ and ℕˢ from
  HyperfiniteLengthCategories §§5–7, but the standard internal type αˢ is that roadmap's 2.4 (its
  §4). Add HyperfiniteLengthCategories 2.4 to the needs of 1.1.
- **C3 — one symbol, one meaning.** The filing reuses letters inside this part and against its
  suppliers. The Conventions rename each clash once, mention the filed letter, and keep the letters
  that consumers cite in the sense used here.
  - *Clashes inside this part:*
    - m: the size m = Q_500^1000 and the homomorphism m : HGL → HMatrix (both appear in 1.2(f)'s
      route, "‖1‖ₕ = √m ≤ m"). Keep m for the size (RestrictionToSynchronizedIntervalsPartII 1.2)
      and write the homomorphism with the symbol Part I's design uses.
    - r: a rack (1.2) and a row (1.3(f)).
    - k: tiles (1.2) and the index of a job (1.1).
    - a: a real matrix (1.2), a row (2.7), an actor (2.8) and a note (2.9(b)).
    - c: the casts ℤ → ℝ, the lower block in 1.4(b), a column (1.3(b)), the argument of shade (2.8)
      and the constant of 1.5(a).
    - d: the marker count in 1.2 and d = ℓ^k from 1.1 on.
    - S: the size S = expJ(3) and the field K = S_k. Write the field K throughout.
    - β: the dyadic budget of 2.9, and ECE VII's β : B → K in 2.8's route.
    - e: the exponent of 2.9(a) and Euler's number in 1.2's route.

    The Lean's names may help here (tiltBudget, tiltEnd).
  - *Letters of the family.*
    - P = exp(m) is cited as P by FSOG I. Keep P, and say that points of G_d are not called P in
      this part (Part I writes P ∈ G_d).
    - J = Q_200 (RestrictionToSynchronizedIntervalsPartII 1.2), where Part I writes J for a job;
      this part writes j for a job, as filed.
    - δ, the size of a weighted integer vector (1.6), is not Part I's shifted ζ-value. Part I's
      brief renames that value Δ (its C3); write Δ for it, and dew(E) for its transfer.
  - *Words that clash with suppliers.* Keep the filed words, which consumers cite, with one
    Conventions sentence each:
    - *reserve*, the Gram factor of 1.5(c), is not the reserve divisor of EllipticCurveEnvironmentsPartVI
      1.1(b);
    - *Tone*, the type Tile × Registry, is not the key *tone* of EllipticCurveEnvironmentsPartVII
      4.4(e);
    - *tilt*, a note, is not the key *tilt* of EllipticCurveEnvironmentsPartVII 4.4(e);
    - *probe*, a note, is not a probe of HyperfiniteLengthCategories;
    - *sound* (1.6) is not the sound scan of RestrictionToSynchronizedIntervalsPartII 4.12;
    - *axis(i)*, a weighted integer vector, is not the type Axis;
    - *Close(a, k, k′, u)* is not closeness at a scale (Part I 2.11(c)). The Lean's FrameClose avoids
      this.
  - *Two further words.*
    - *Check*, the index type [len] of 2.9, collides with the README's **Checks** headings. Use
      another name for the type and say once that it is the Lean's Check.
    - *multiplier.* Part I's C4 keeps "multiplier" away from its factor, because EllipticCurveEnvironments
      2.5 has the multiplier of degree d and the lattice multiplier μ(l, x). Here write "Fourier
      multiplier" (never bare "multiplier") for play(u), with one sentence that it is neither of
      those.
- **C4 — the constants of the frames.** radius(d), bins(d) and length(d) are defined twice, with the
  same formulas: in GeometryOfPositiveForms §9(b), whose brief (C4) makes that roadmap their owner,
  and in RestrictionToSynchronizedIntervalsPartII 1.3(e), which also defines tileCount = ★length(m)
  and ϱ = frameRadius = ★radius(m). This part uses both: GeometryOfPositiveForms §9(c) at d = |Marker|,
  and the internal tileCount and ϱ. Write once that the two definitions are the same functions, so
  that L = tileCount and ★radius(m) = ϱ, as 1.2's filed route says. Redefine neither.
- **C5 — Part I's conventions apply.** Follow Part I's brief C1 for its ids (table below) and its C3
  renamings (Δ for the shifted ζ-value, h for Galois elements). Read the "given the class" statements
  of Part I through its C5. This part uses none of them: 2.10(d) takes Δ ≠ 0 from the third
  statement of Part I 1.7(e), which does not take the class. The filed text says so, and the design
  keeps that remark.
- **C6 — locators.**
  - The manuscript (key OAI26BSD) is cited by printed number and page: Definition 4.3 (p. 119),
    Theorem 4.16 (p. 125), Section 4.4.1 (p. 128) and Theorem 4.63 (p. 198). Printed pages equal
    page positions in this file.
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap.
    Cite OAI26lib by folder, file and declaration name in plain type, as Part I does: frame,
    framePerm, frameGood, frameU, framePrecision, frameClose, frameU_bounds, slotScale, colScale,
    boost, depthRate, rowRate, rowPrice, price, blockGL, wide, bitPlumb, plumb, gram_sub, brace,
    hedge, exists_reserve, reserve, Stencil, mesh, aim, physical, extra, Sound, rate_bounds, Rod,
    recall, strikeCord, peg, pitch, play, shade, hum, pluck, play_recall, Check, NoteTag, Note,
    offset, Ringing, Ringing.full, noteMat, full_note, and so on.
  - Several cited declarations are `private`: Freeze/Frames hasFrame, frame_spec, ShiftOk,
    exists_shift, shift_ok, ferr, fslack, ferr_bound and fslack_bound, and Harp/Play full_of_inv.
    Say so where they are cited, as SimultaneousVerticalRestriction's brief does.
- **C7 — Mathlib's Frobenius norm and the matrix order.** 1.5(a) uses `open scoped Matrix.Norms.Frobenius`
  and `open scoped MatrixOrder`, as the Lean's gram_sub does. The internal ‖·‖ₕ is Part I 2.10(c).
  State in the Conventions which norm each ‖·‖ is.
- **C8 — the finite module transform.** The filed 2.8 uses Tau Ceti `AddChar.fourierTransform`
  "with the normalisation in EllipticCurveEnvironmentsPartVII §4(b)". That brief's C5 commits 4.4(b)
  to state the identification #G·kern(u) = 𝔉_φ(u)∘λ for this part. Cite it there. If ECE VII's
  design drops it, state it here as a remark in 2.8 with that route (Risks).
- **C9 — boundaries in the Summary.** Say what this part does not state:
  - flags and every clause of M1 Theorem 4.16 (the later parts plan them);
  - the general lists of frames and their constants (GeometryOfPositiveForms §§8–9);
  - the named sizes, the rack, the deck, the registry, the actors, block triangular matrices and the
    station field (RestrictionToSynchronizedIntervalsPartII 1.1–1.4, 2.6, 2.7(d), 3.8(a));
  - the internal universe (HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII);
  - Part I's norms, closeness, arrays, tests and the shifted ζ-value;
  - bicharacters and grids (EllipticCurveEnvironments 1.1–1.2), the bow (EllipticCurveEnvironmentsPartVI
    3.3(a)), spectra, kernels, shift actions and the change of group (EllipticCurveEnvironmentsPartVII
    4.4(a)–(d));
  - permutation matrices pm (IndexBoundsOnSubquotientsPartII 4.13), clones and awaken_E
    (SimultaneousVerticalRestriction 1.3, 1.5), and Full (RestrictionSpacesOfStations §1.5(a));
  - the Gram inequality and Gram factorisation (Mathlib, Tau Ceti).
- **C10 — the comparison with the manuscript.** Filed §11 checks out against M1 (report).
  - Item (1) is clause (2) of Theorem 4.63, item (2) is clause (1) and item (3) is clause (3).
  - "m is local" is the manuscript's remark that m and H are local to Section 4.6.3.
  - Item (4) reads Section 4.4.1, and item (5) reads Definition 4.3.

  It stays a comparison in the author's words, with the locators of C6 and no status.
- **C11 — status words and Suggested.lean.**
  - Every filed section is "definitions; T1", as filed; the headlines are T1. G1 and G2 are argued
    here.
  - `Suggested.lean` states 1.5(a) as filed, G2 and G1. All three are statable at the pins with
    Mathlib, Tau Ceti and simple definitions: for G1, a bicharacter, kern and the matrix of a shift
    action.
  - The other headlines (1.2(e), (f), 1.5(c), 1.6(a), 2.8(c), 2.10(c), (f)) need the internal
    universe, the rack and environments. These are roadmap definitions far from simple, so the
    headlines stay in the README. Say so in "How to read the build".

## Scope

**What this part owns.** Two layers, in the filed order (C1).

1. *Layer 1, frames, scales, block triangular matrices, the Gram remainder and rounding* (1.1–1.6).
   - 1.1: the setting. The notation taken from each supplier (C2); the stage (an environment, the
     named sizes, the rack, the job, the registry, actors and strokes, field(E), M_actor(E),
     M_active(E) and awaken_E).
   - 1.2: the frames of a rack. Choices π_a, good_a, u_a with their guarantee; their transfers;
     P = exp(m); Close. Then (a)–(d) and the two headlines (e), (f).
   - 1.3: slot logarithms and scales, column scales, boost, the clock bound, depth rates, and the
     four rates.
   - 1.4: |Marker|ₕ, |Col|ₕ and |Bit|ₕ; block triangular matrices on Col and wide(a); their moderate
     and close forms (i)–(iv); bitPlumb; plumb(b).
   - 1.5: the Gram remainder (headline (a)); brace(b); the Gram factor reserve (headline (c)); G2
     as (d).
   - 1.6: weighted integer vectors, weights, rates, axis(i), mesh, aim, physical, extra, sized, zone
     and sound, with the rounding headline (a) and (b)–(d).
2. *Layer 2, evaluation maps on the registry and invertible Fourier multipliers* (2.7–2.10).
   - 2.7: evaluation maps ev_v, ins_a, strike, at the finite and the internal level; rod and peg;
     the two-level pointwise operations.
   - 2.8: pitch, the shift action go, play, shade, hum, pluck, at a finite rack and job; (a), (b),
     the headline (c); G1 as (d).
   - 2.9: the dyadic exponent, len, the index type of tilts, notes, probes, tilts and offsets.
   - 2.10: powers with exponents in ℕˢ on K_k and on lines; nowhere-zero lines; the transfers of
     2.8; the invertibility headline (c); tests, basic tests and dew(E); lines of notes; the
     headline (f).

**What it does not own** (C9). Everything that the filed "Owned elsewhere" paragraph lists, at the
ids of the Suppliers table.

**Additions to suppliers.** None. The filing asks none ("It adds no statement to another roadmap").
I checked every object the routes take from a supplier, and each is stated where the filed text
cites it (report). The two-level pointwise operations of 2.7 and the ℕˢ-powers of 2.10 are not in
any supplier: HyperfiniteLengthCategories 3.7(a), (d) has one level over αˢ, and Part I 2.12 has
K_k- and G_n-valued arrays without powers. So this part states them, as filed.

## Final targets

Notation is the filed text's after C3. E is an environment, j a job of E of index k with d = ℓ^k,
K = S_k with ι : K → ℂ, and the internal rack, sizes and types are those of RestrictionToSynchronizedIntervalsPartII
1.2–1.4 and 2.7(d). ‖·‖ₕ and |·|ₕ are Part I 2.10(c); "moderate" and "tiny" are HyperfiniteLengthCategoriesPartII
1.2(d).

1. **First frame estimate** (filed §2(e), item 1.2(e); headline). Let a ∈ HGL(Marker, ℝ) with
   |det m(a)| = 1, and let k ∈ good_a. Then Close(a, k, π_a(k), u_a(k)) and
   Close(a⁻¹, π_a(k), k, u_a(k)⁻¹) hold, where Close(a, k, k′, u) means ‖m(a·frame(k)) − m(frame(k′)·c(u))‖ₕ ≤ ‖a‖ₕ·P⁻¹
   and ‖c(u)‖ₕ ≤ ‖a‖ₕ·ϱ², with P = exp(m) and ϱ = frameRadius. Status: T1. Locator: OAI26lib
   Freeze/Frames (frameClose).
2. **Second frame estimate** (filed §2(f), item 1.2(f); headline). For a as in 1 and every tile k:
   ‖c(u_a(k))‖ₕ ≤ ‖a‖ₕ·ϱ² + m and ‖c(u_a(k)⁻¹)‖ₕ ≤ ‖a⁻¹‖ₕ·ϱ² + m. Status: T1. Locator: Freeze/Frames
   (frameU_bounds).
3. **The Gram remainder** (filed §5(a), item 1.5(a); headline).
   - Data: a finite type I with decidable equality, A ∈ GL_I(ℝ), a real I × I matrix B, and a real
     c ≥ 0 with c·‖B·A⁻¹‖² ≤ 1 (Frobenius norm).
   - Conclusion: there is a real I × I matrix R with ‖R‖ ≤ ‖A‖ and c·BᵀB + R·Rᵀ = AᵀA.

   Status: T1. Locator: Harp/Frame (gram_sub). Statable at the pins (Mathlib alone).
4. **The Gram factor of the extended frames** (filed §5(c), item 1.5(c); headline). Let hedge = Q_900⁻¹
   and brace(b) = wide(frame(b)). There is an internal family R : Tile →ᵢ HMatrix(Col, Col, ℝ) with
   ‖R(b)‖ₕ ≤ ‖brace(b)‖ₕ and hedge·1 + R(b)·R(b)ᵀ = m(brace(b))ᵀ·m(brace(b)) for every tile b.
   reserve is one such family, chosen once, and ‖reserve(b)‖ₕ is moderate at QS_700. Status: T1.
   Locator: Harp/Frame (exists_reserve, reserve, reserve_size, reserve_gram).
5. **Rounding** (filed §6(a), item 1.6(a); headline). Let w : Tile →ᵢ (Col →ᵢ ℝˢ), b a tile and i a
   column. Then |weight(mesh(w), b)_i − w(b)_i| ≤ S⁻¹, and |weight(mesh(w), b) − w(b)|ₕ is tiny at
   gS. In particular the rounding errors of physical(x) against aim(x, b), and of extra(i) against
   the i-th column of reserve(b), are tiny at gS. Status: T1. Locator: Harp/Stencil (mesh_vec,
   mesh_close, physical_close, extra_close).
6. **The matrix of a pulled-back function** (filed §8(c), item 2.8(c); headline). At a finite rack
   and a job, for v : Tile → Axis → ℤ, f : G_d → K and actors a, a′:
   play(pluck(ev_v, f))_(a,a′) = Σ_(y∈G_d) [a = actorShift(strike(v, y))(a′)]·kern_bow(f)(y),
   with kern_bow(f)(y) = (Σ_q bow(y, q)·f(q))/d². Status: T1. Locator: Harp/Harp (play_recall).
7. **Invertibility** (filed §10(c), item 2.10(c); headline). If the line u : Tone(E) →ᵢ K_E is
   nowhere zero, then play(u)·play(u⁻¹) = play(u⁻¹)·play(u) = 1, and play(u) is Full. Status: T1.
   Locator: Harp/Play (Ringing.full, with the private full_of_inv).
8. **The matrices of notes** (filed §10(f), item 2.10(f); headline). For every note a,
   noteMat(a) = awaken_E(play(line(a))) ∈ M_active(E) is Full. Status: T1. Locator: Harp/Sample
   (noteMat, full_note).
9. **G1 — Fourier multipliers of shift actions** (new clause 2.8(d); general form of 7).
   - Setting: G a finite abelian group, K a field of characteristic 0, χ a perfect bicharacter of G
     into K (EllipticCurveEnvironments 1.2), and a shift action (go, colour) of G on a finite set L
     of lanes with colours in B. mat_χ is the matrix of EllipticCurveEnvironmentsPartVII 4.4(c).
   - (i) If u : B × G → K is nowhere zero, then mat(u)·mat(u⁻¹) = mat(u⁻¹)·mat(u) = 1.
   - (ii) If the action is free (go(x)i = i only for x = 0) and mat(u) is invertible, then
     u(colour i, p) ≠ 0 for every lane i and every p ∈ G.
   - (iii) In particular, for f : G → K the group matrix (f(i − j))_(i,j∈G) is invertible if and
     only if Σ_z χ(p, z)·f(z) ≠ 0 for every p ∈ G.

   Filed 2.10(c) is the transfer of (i) for the actor action at u = a line. Tau Ceti
   `TauCeti.isUnit_circulant_iff` and SamplingAndDiscreteFourierAnalysis §2.2 are (iii) for G = ℤ/N
   and K = ℂ.

   Routes.
   - (i): mat is multiplicative on finite lanes with mat(1) = 1 (EllipticCurveEnvironmentsPartVII
     4.4(c)), and u·u⁻¹ = 1.
   - (ii): if u(c, p₀) = 0 for the colour c of a lane i, let e be the indicator of (c, p₀). Then
     u·e = 0, so mat(u)·mat(e) = 0. By the row formula and freeness, mat(e) has the entry
     kern(e(c, ·))(z) = χ(z, p₀)/#G ≠ 0 at (go(z)i, i). So mat(u) is a zero divisor.
   - (iii): the regular action, whose matrix is (kern(u)(i − j)), with Fourier inversion
     (EllipticCurveEnvironmentsPartVII 4.4(b)) between u and f = kern(u).
   - Freeness is needed in (ii). Take G = (ℤ/2)² with the perfect χ((a, b), (c, d)) = (−1)^(ad − bc)
     (EllipticCurveEnvironments 1.2, Checks), acting trivially on one lane. By orthogonality mat(u)
     is the 1 × 1 matrix (u(0)). So it is invertible for the indicator of 0, which has zeros. (ℤ/2
     alone has no perfect bicharacter.)
   - ClassicalArithmeticCompletion §7.5 gives (iii) another way, through the determinant.

   Statable at the pins and a Suggested.lean headline.
10. **G2 — the Gram remainder over ℝ and ℂ, under the operator norm** (new clause 1.5(d)).
    - Data: 𝕜 = ℝ or ℂ (Mathlib `RCLike`), I finite with decidable equality, A ∈ GL_I(𝕜),
      B ∈ Mat_I(𝕜), and c ≥ 0 with c·‖B·A⁻¹‖_op² ≤ 1. Here ‖·‖_op is the operator norm on
      Euclidean space (Mathlib's L2 operator norm on matrices).
    - Conclusion: some R ∈ Mat_I(𝕜) has ‖R‖_F ≤ ‖A‖_F and c·BᴴB + R·Rᴴ = AᴴA.
    - Relation to the filed clause: ‖T‖_op ≤ ‖T‖_F, so the filed hypothesis implies this one, and
      𝕜 = ℝ is filed 1.5(a). The filed route of 1.5(a) uses only ‖T‖_op ≤ ‖T‖_F.

    Route: the filed one, over `RCLike`.
    - Mathlib `Matrix.posSemidef_opNorm_smul_gram_sub_gram` applies to the columns of A and the
      operator B·A⁻¹.
    - Tau Ceti `Matrix.conjTranspose_mul_self_eq_gram` identifies the Gram matrices with AᴴA and
      BᴴB.
    - Factor M = AᴴA − c·BᴴB as R·Rᴴ by Mathlib `CStarAlgebra.nonneg_iff_eq_mul_star_self`, then
      take traces.

    Statable at the pins and a Suggested.lean headline.

## Suppliers

**Merge order.**
- Placed in ORDER.txt (board checkout and origin/main are identical, 664 lines):
  EllipticCurveEnvironments (93), HyperfiniteLengthCategoriesPartII (528), HyperfiniteLengthCategories
  (530), RestrictionSpacesOfStations (625) and RestrictionToSynchronizedIntervalsPartII (656).
  ClassicalArithmeticCompletion is on main (comparison only).
- Not placed yet: SimultaneousTranslatedFlags (Part I), GeometryOfPositiveForms, EllipticCurveEnvironmentsPartVI,
  EllipticCurveEnvironmentsPartVII, IndexBoundsOnSubquotientsPartII and SimultaneousVerticalRestriction.
- Place this roadmap after all of them, and before every consumer below.
- No supplier cites this roadmap as a supplier. The briefs of Part I, GeometryOfPositiveForms,
  ECE VI, ECE VII and SVR I list it as a consumer; IndexBoundsOnSubquotientsPartII,
  RestrictionToSynchronizedIntervalsPartII, HyperfiniteLengthCategories I–II and
  RestrictionSpacesOfStations do not mention it. So there is no cycle.

| Supplier | Where it is | Filed citation → id at the supplier |
| --- | --- | --- |
| SimultaneousTranslatedFlags (Part I) | target #46270, triage brief on board main; design pending | §5(a), (b), (f) → 1.5(a), (b), (f); §7(a), (e), (g) → 1.7(a), (e), (g); §10(a)–(c) → 2.10(a)–(c); §11(b)–(d) → 2.11(b)–(d); §12(a), (b) → 2.12(a), (b); §15 → its "Relation to the manuscript" (prose) |
| GeometryOfPositiveForms | triage brief; DESIGN #47315 blocked | §§8, 9(b), (c), (d) as filed (its C1 freezes the filed ids) |
| RestrictionToSynchronizedIntervalsPartII | board package (README and Suggested.lean on board main); ORDER 656; no content PR | §1(a), (b) → 1.1(a), (b); §2(a), (b), (d) → 1.2(a), (b), (d); §3(a)–(e) → 1.3(a)–(e); §4(a), (b), (d) → 1.4(a), (b), (d); §6(a) → 2.6(a); §7(d) → 2.7(d); §8(a) → 3.8(a) |
| HyperfiniteLengthCategories | accepted board design (#45021); ORDER 530; no PR | §4 → 2.4 (C2); §5(c)–(e) → 2.5(c)–(e); §6(c) → 3.6(c); §7(a), (d) → 3.7(a), (d); §12(a) → 4.12(a) |
| HyperfiniteLengthCategoriesPartII | accepted board design (#45038); ORDER 528; no PR | §§1–2 → 1.1, 1.2; §2(c), (d) → 1.2(c), (d); §14(a)–(c), (f) → 5.14(a)–(c), (f) |
| EllipticCurveEnvironments | open PR #9292; ORDER 93 | §1(b) → 1.1(b); §2 → 1.2 (bicharacters, B^I); §§12–13 → 4.12, 4.13(c) |
| EllipticCurveEnvironmentsPartVI | triage brief; DESIGN #47825 blocked | §1(b) → 1.1(b) (named only, to tell "reserve" apart); §3(a) → 3.3(a) (the perfect bow) |
| EllipticCurveEnvironmentsPartVII | triage brief; DESIGN #47832 blocked | §4(a)–(e) → 4.4(a)–(e); its C5 puts the finite module transform in 4.4(b) |
| IndexBoundsOnSubquotientsPartII | triage brief; DESIGN #45371 blocked | §13 → 4.13 (pm(f), entry 1 at (f(j), j)) |
| SimultaneousVerticalRestriction | triage brief on board main; design pending | §3(c)(v) → 1.3(c)(v) (a clone keeps Full); §5, Definition (1) → 1.5, Definition (1); §5(a) → 1.5(a) |
| RestrictionSpacesOfStations | open PR #9131; ORDER 625 | §5(a) → 1.5(a) (internal station fields, mat(I, I), scalar matrices, Full) |
| ClassicalArithmeticCompletion | main | §7.5 (comparison only, 2.10(c) and G1) |
| SamplingAndDiscreteFourierAnalysis | main | §2.2 (comparison only, G1) |

**Citation form.** Follow Part I's brief.
- Sign the names that have an open PR or are on main: `EllipticCurveEnvironments §4.13(c)`,
  `RestrictionSpacesOfStations §1.5(a)`, `ClassicalArithmeticCompletion §7.5`.
- Board-only suppliers take the board's bare form on the Needs lines and in the Dependencies
  together, while they have no PR. These are Part I, GeometryOfPositiveForms, RTSI II, HLC I and II,
  ECE VI and VII, IBOS II and SVR I.
- If the section check refuses a bare name of a supplier that is neither in ORDER.txt nor in a PR,
  take it off the Needs lines. List it signed in that layer's per-section Dependencies paragraph,
  with a Conventions sentence that says so.
- Re-check `open-pull-requests.md` each round, and sign a name once its PR opens.

**Library, cited and not restated** (each name found in the pinned sources).
- Mathlib:
  - matrices and the matrix order: `Matrix.fromBlocks_multiply`, `Matrix.invOf_fromBlocks_zero₂₁_eq`,
    `Matrix.gram`, `Matrix.posSemidef_opNorm_smul_gram_sub_gram`, `Matrix.posSemidef_iff_dotProduct_mulVec`,
    `Matrix.nonneg_iff_posSemidef`, `CStarAlgebra.nonneg_iff_eq_mul_star_self`;
  - floors and powers: `Int.floor_le`, `Int.fract_lt_one`, `exists_nat_pow_near`;
  - units and invertibility: `Pi.isUnit_iff`, `IsUnit.map`, `Matrix.mulVec_injective_iff_isUnit`;
  - for comparison, `Matrix.circulant`.
- Tau Ceti:
  - `Matrix.conjTranspose_mul_self_eq_gram`, `Matrix.posSemidef_iff_eq_conjTranspose_mul_self`
    (Analysis/Matrix/GramFactorization);
  - `AddChar.fourierTransform` (Analysis/Fourier/FiniteAbelian/ModuleDual);
  - for comparison, `TauCeti.isUnit_circulant_iff` (Analysis/Fourier/ZMod/Matrix),
    `TauCeti.Matrix.of_div_mulVec_monoidHom` and `TauCeti.Matrix.sum_mul_dvd_det_of_div`
    (LinearAlgebra/Matrix/GroupMatrix).

## Consumers

These board targets cite this part by filed id. All are open and come later than this roadmap, and
none of them restates a clause of it. Their designs should translate the ids by C1.
- **SimultaneousTranslatedFlagsPartIII** (#46405): §3(c), (e), (f).
- **SimultaneousTranslatedFlagsPartIV** (#46449): §11, in prose.
- **SimultaneousTranslatedFlagsPartV** (#46648): §10(d).
- **SimultaneousTranslatedFlagsPartVI** (#46808): §10(d).
- **FrobeniusShearsOnGrids** (#46661): §§2, 2(a), (d)–(f), 4(a)–(e), 4(c)(ii)–(iv).
- **FrobeniusShearsOnGridsPartIII** (#46995): §3(d).
- **FrobeniusShearsOnGridsPartIV** (#47125): §7.
- **FrobeniusShearsOnGridsPartV** (#47241): §§2(a), (e), 3(d), 4(a), (b), (c)(iii), (e).
- **FrobeniusShearsOnGridsPartVI** (#47367): §§3(c), (e), 7, 7(a), 8(a)–(c), 9, 10(b), (e).
- **SmoothedRampStatesPartII** (#46786): §3(a), (c)–(f).
- **SmoothedRampStatesPartIII** (#47025): §§3(a), (c), (e), (f), 4(a), (b). Its §11(c) notes that
  this part's 1.4(a) has the strict |Bit|ₕ < Q_501.
- **PresentationsOfRampStates** (#47431): §§2, 4(a), (b).
- **PresentationsOfRampStatesPartII** (#47506): §§1, 3(f), 5(c), 6, 6(c), 7, 7(b), 9(a), (b).
- **PresentationsOfRampStatesPartIII** (#47658): §§4(b), 8, 9(a), (b), 10(a), (d), (e).

The briefs of GeometryOfPositiveForms, EllipticCurveEnvironmentsPartVI, EllipticCurveEnvironmentsPartVII
and SimultaneousVerticalRestriction already list this part as their consumer. IndexBoundsOnSubquotientsPartII's
brief says that its §13 "has no filed consumer"; this part is one (2.10(b)), and its design should
list it.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1). Repository openai/math, commit
  25d68c0, file paper.pdf, Apache-2.0. Recorded in `sources.toml` as author-page, certified.
  Definition 4.3 (p. 119), Theorem 4.16 (p. 125), Section 4.4.1 (p. 128), Theorem 4.63 (p. 198).
  Comparison only.
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits, commit
  25d68c0, Apache-2.0. Recorded in `sources.toml` as author-page, certified, keyed by Harp/Play.lean.
  - The ten restated files: Freeze/Frames, Igneous/Rate, Marker/Plumb, Harp/Frame, Harp/Stencil,
    Harp/Rod, Harp/Harp, Harp/Note, Harp/Play, Harp/Sample. Each was read through the sources
    service.
  - None of them contains `sorry` or an axiom, and every filed locator points at the declaration or
    block it names (report).
  - Cited by path and declaration name, never by line.
- Mathlib and Tau Ceti, by declaration, at the pins (Suppliers).
- No book or paper is cited, and none is needed: every route is written out, and the general
  statements G1 and G2 are proved from the libraries and the suppliers. Nothing was missing, so no
  `needs-references.toml` was written.

## Risks

- **R1 — supplier readiness (a merge-order hold, not a design defect).** Six suppliers have no design
  and no ORDER line yet: Part I, GeometryOfPositiveForms, ECE VI, ECE VII, IBOS II and SVR I. This
  part can be designed against their briefs' frozen ids, but it cannot merge before them.
  GeometryOfPositiveForms §9(c) rests on two large unbuilt theorems (that brief's R1: Siegel's mean
  value theorem and the Borel–Harish-Chandra criterion). 1.2 takes it as a citation.
- **R2 — the internal universe.** Everything except 1.5(a), G2, G1 and the finite-level clauses of
  2.7–2.8 transfers through HyperfiniteLengthCategories I–II. That machinery is far above the
  libraries, so Suggested.lean carries only the three statable headlines (C11).
- **R3 — double definitions of the frame constants** (C4). If either GeometryOfPositiveForms or
  RestrictionToSynchronizedIntervalsPartII changes its formulas, then L = tileCount and
  ★radius(m) = ϱ must be re-proved. Today both definitions agree exactly.
- **R4 — notation.** The filing has more than a dozen letter and word clashes (C3). A design that
  leaves one unresolved will be sent back.
- **R5 — ECE VII's remark on the finite module transform** (C8). It is planned in that brief, not
  yet designed. If ECE VII's design does not keep it, 2.8 must state it.
- **R6 — sources.** Both sources are author-page and certified. The formal library is
  machine-written and unrefereed. That does not matter here, since every route is written out (T1)
  and the library is cited only as a locator.
