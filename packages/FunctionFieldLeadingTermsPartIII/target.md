Verdict: part-ii
Name: FunctionFieldLeadingTermsPartIII
Base: FunctionFieldLeadingTerms
Owner: none

# FunctionFieldLeadingTerms, Part III: lengths at one finite level, windows of overconvergent Laurent matrices at the characteristic, readouts at every prime, and the input over the torus

## Scope

FunctionFieldLeadingTerms is filed as four board targets, one per part: Part I (#45410, triage
submitted on the board as PR #45647), Part II (#45411, claimed, no triage yet), this entry (#45412)
and Part IV (#45413). The family serves DivisorClassesOnSurfacesOverFiniteFields (DIV, roadmap PR
#8015) at its joint §10.7(a) (the filed "top §12(a)"), in prose there. This part continues Parts I
and II in the same direction:
- Part I gives the fraction calculus, the `ℓ`-adic reading of a lead, inversion cost and the length
  of a square, the twisted length test and the classes of rationality and of the sign.
- Part II gives the arithmetic package of a sound condition and the depth package.
- This part turns those, with the crystal of CrystalsAndSyntomicWindows, into the statement over
  the torus. Its §10 is the formal library's instance of the torus class of TransferToTheTorus 1.5.
- Part IV deduces the formula over every base from it.

Each sibling's triage, and each supplier's, already lists this part as a consumer, so the supply
runs one way. The new roadmap is "FunctionFieldLeadingTerms, Part III: lengths at one finite level
(probe pairs, Kummer levels, scores of frames, layers and bases), windows of overconvergent Laurent
matrices at the characteristic (precision, Fredholm polynomials, the finite trace formula on windows,
the determinant theorem at `p`), readouts at every prime, and the input over the torus".

Like Part I and the sibling roadmaps (TransferToTheTorus, CrystalsAndSyntomicWindows I–VII,
AbelianDualityAndLifting I–II, NeronModelsAndHeights I–II, AbelianDualityOnTori I–II), it restates
statements of the formal library OAI26lib in the shape that library gives them, each with a route
through the tree. I read the 36 filed files of OAI26lib at commit 25d68c0, and also LFunctions/Defs.lean
for the definition of a lead. Every filed file:line locator points at the declaration the filing
names (report, §4).

**What this part owns.** Filed `§N` becomes the section with minor id `N`, with clause letters kept,
as in every triage of the family. Part IV and TransferToTheTorus cite "Part III §10", so the map
must survive the design and the README's Conventions must print it. The filed order is one the
dependencies allow:
- §2 uses §1(g)'s twisted Weil complexes;
- §7 uses §2(b);
- §8 uses §§4–7;
- §9 uses §§1–3;
- §10 uses §§2, 8, 9.

§3 uses nothing of §§1–2, and §§4–6 use nothing of Layer 1. The design may move them only if it
keeps the minor ids. Layers, named by their mathematics:

| Layer | Filed | Sections |
|---|---|---|
| 1, lengths at one finite level | §§1–3 | 1.1, 1.2, 1.3 |
| 2, windows of overconvergent Laurent matrices at `p` | §§4–8 | 2.4–2.8 |
| 3, readouts and the input over the torus | §§9–11 | 3.9, 3.10, 3.11 |

- **1.1** (filed §1), probes and Bocksteins:
  - (a) probe pairs `(ι, β)` at `(ℓ, m)`;
  - (b) the probe length `len_ℓ G = len_ℓ A + len_ℓ ker M` under `4t < m`;
  - (c) reduction (`len_ℓ G = len_ℓ A` when `G → A` is onto with kernel `ℓ^m G` and `len A < m`);
  - (d) Kummer levels: for `ab = c`, the maps `up`, `down`, the long exact sequence
    `H^i(X/a) → H^i(X/c) → H^i(X/b) → H^(i+1)(X/a)` with connecting map `δ∘π`, `a·H^i(X/a) = 0`,
    and the Bockstein `β_a` with the Lean's sign;
  - (e) probe pairs from levels;
  - (f) stability of `len H³` across levels;
  - (g) the shear `W/n ≅ W_(1+n)/n` and the identity "Bockstein of the twisted complex = cup".
- **1.2** (filed §2), scores:
  - (a) run complexes `R_k = W_(z_m)/ℓ^k`, `ℓ`-profiles, nets and scores;
  - (b) the shift;
  - (c) a tame frame that passes at `(ℓ, m, w)` has score `w`.
- **1.3** (filed §3), layers and bases:
  - (a) stabilisation along `X → Q → T → S`;
  - (b) `X[ℓ^c] = tor X` when `len tor X ≤ c`;
  - (c) determinants `D(h, x, y)` and change of basis;
  - (d) the deep basis.
- **2.4** (filed §4), precision and Gauss bounds over `ℚ_p`:
  - (a) precision;
  - (b) Gauss bounds of polynomials;
  - (c) integration from ghost components;
  - (d) the Gauss bound of `det(1 − XA)` for weighted matrices;
  - (e) inverse cost from weights.
- **2.5** (filed §5), windows and Fredholm polynomials:
  - (a) coefficient families, overconvergence of slope `c`, the window `win M`, window matrices and
    horizontal matrices;
  - (b) `fro`, `fred`, `floorCost`;
  - (c) the Fredholm bound;
  - (d) the column relation and `weight`;
  - (e) the horizontal cost.
- **2.6** (filed §6), the finite trace formula and matching:
  - (a) the finite trace formula on windows over any ring map `S → R`;
  - (b) Teichmüller sums, rates and Teichmüller moments;
  - (c) matching from moments;
  - (d) the cross estimate.
- **2.7** (filed §7), squares and window scores:
  - (a) twisted Lang rows;
  - (b) the profile and net of a square;
  - (c) horizons and the window score.
- **2.8** (filed §8):
  - (a) the horizon theorem;
  - (b) the determinant theorem at `p`.
- **3.9** (filed §9), single levels and the readout:
  - (a) the single-level identity;
  - (b) readouts;
  - (c) reading a score;
  - (d) one prime;
  - (e) all primes.
- **3.10** (filed §10): the input over the torus, the instance of the torus class under twelve
  classes (Final targets, 1).
- **3.11** (filed §11): the comparison with the manuscript, kept as prose.
- **General forms G1–G3** (Final targets), beside the filed statements.
- **No addition to any roadmap.** The filing asks for none, and none is needed: every outside
  statement the routes use has a home (Suppliers).

**Boundaries.** Each item is imported by name and id, never planned again. While a supplier is
board-only, use the ids its triage fixed, and re-read them at design time.
- **TransferToTheTorus (DESIGN #45527).** The filed `§1(a), (c)–(f)` are 1.1, 1.3–1.6.
  - 1.1: families over the window.
  - 1.2: fractions, ghost components, evaluation, and leads with their existence and uniqueness.
  - 1.3: trace sums and L-fractions (`IsL`).
  - 1.4: the leading value and `KT(f)`.
  - 1.5: the torus class and the transfer class, as definitions.

  3.10 proves the torus class under twelve classes. It defines none of these objects.
- **FunctionFieldLeadingTerms (Part I).** Filed `§N` = minor id `N`, layer major:
  - 1.1(b): the Newton recurrence;
  - 1.2: `gh_d det(1 − XA) = −tr A^d`;
  - 1.3(a)–(c): the lead calculus, the `ℓ`-adic reading `v_ℓ L(1 + ℓ^m) = v_ℓ a + R·m`, and the growth
    bound;
  - 1.5(a), (b): the classes of rationality and of the sign;
  - 3.10(a), (b): inversion cost and the square lemma;
  - 5.16: tame frames and the pass condition;
  - 5.20(a): the class of the twisted length test.

  The existence of a lead used in step (2) of 3.10 is TransferToTheTorus 1.2, which Part I recalls.
- **FunctionFieldLeadingTermsPartII.** No triage yet, so use the filed ids:
  - §9(a), (b): the package and the class of the arithmetic package, with its instance §12;
  - §13(a), (b): good depths and the depth package, with its instance §21.
- **CrystalsAndSyntomicWindows (CSW I, DESIGN #45528; filed `§1(x)` = 1.1(x)).**
  - 1.1(c): `GW`, `σ`, `GW_n ≅ (ℤ/pⁿ)[T, T⁻¹]`;
  - 1.1(d): Laurent coefficients;
  - 1.1(e): Teichmüller evaluation;
  - 1.1(f)(iv)–(vi): fixed points of the Witt Frobenius, the sequence `0 → ℤ/pⁿ → W_n → W_n → 0`,
    and a unit `α` with `a_W(α) = (1 + p^m)α`;
  - 1.1(j): supports and the common support of a matrix.
- **CrystalsAndSyntomicWindowsPartIV** (CSW IV): 3.4(g), (h), the crystal of a model (a class with
  its construction).
- **CrystalsAndSyntomicWindowsPartV** (CSW V): 2.2(e), the crystalline trace identity (class
  CrystalTrace).
- **CrystalsAndSyntomicWindowsPartVI** (CSW VI, DESIGN #45610):
  - the 1.1 opening paragraph: the fibre with `d(x, y) = (dx, f x − dy)`, `π`, `δ : y ↦ (0, −y)`,
    its long exact sequence, and `X/n` = the fibre of `n·id`;
  - 1.1(a), (b): frames, `W`, good frames, `cupMod`, `cup`;
  - 2.3(b): squares and their three-term complexes;
  - 3.6(b): slots and the rule, with the Witt Frobenius of the slots;
  - 3.6(d): the predicate WinCmp;
  - 3.7(e): the class of the syntomic window comparison.

  The filed "CSW VI §§3(b), 6(b), 6(d), 7(e)" are these.
- **CrystalsAndSyntomicWindowsPartVII** (CSW VII): 1.1(h), the deep conditions; 3.7(e), deep tails
  (class TailPackage).
- **AbelianDualityAndLiftingPartII** (ADL-II): 1.2(e), existence of universal vector extensions
  (class UVExists); 3.5(e), existence of models (class ModelExists). The filed "§§2(e), 5(e)" are
  these.
- **NeronModelsAndHeights** (NMH I): 3.4(c), `volume(N, E)` (filed "NH I §4(c)").
- **NeronModelsAndHeightsPartII** (NMH II):
  - 1.1: the Frobenius polynomial and the trace of a fibre (filed "NH II §1");
  - 3.3(b): heights `IsHeight`;
  - 3.3(d): regulators and bases modulo torsion (filed "§3(b), (d)").
- **AbelianDualityOnTori** (DAS I, DESIGN #45616): 2.6(b), splittings (filed "DAS I §6(b)").
- **DivisorClassesOnSurfacesOverFiniteFieldsPartIII** (DIV-III, PR #8864): 2.3(a), `Ш(A/K)` is
  torsion, proved T1 there (with 1.2(d)). The filed "the class on Ш of DIV-III §3(b)" is the
  library's class ShaOpen, whose home is DIV-III 2.3. 3.10 uses only its torsion clause, which is
  2.3(a).
- **Prose only, never on a Needs line:**
  - Part IV §9 (the instance of the sign class) and §10 (the formula over every base, through
    TransferToTheTorus 1.6). Both are consumers.
  - DIV §5.3 (the theorem of Kato and Trihan, cited there by locator) and §10.7(a).
  - The closed terms in OAI26lib Assembly/BirchSwinnertonDyer.lean.
  - PadicDifferentialEquationsAndRigidCohomology §§RD.6.6, RD.6.23, RD.6.26: the cohomological
    counterparts of 2.6(a). As the filing says, none of them states the finite identity on windows
    (checked).
- **Not planned here:** the passage from window Fredholm polynomials to the Fredholm series of the
  Dwork-type operator `u·(V ∘ σ)` on overconvergent Laurent series as `M → ∞`. The routes never take
  that limit. Tau Ceti has the needed analysis (`ContinuousLinearMap.fredholmDet` and
  `ContinuousLinearMap.tendsto_fredholmDet_of_tendsto`, Analysis/Normed/Operator/Nonarchimedean/FredholmDet.lean)
  if a later roadmap wants it.

**Corrections for the design** (each checked; report, §5).
- C1, **stale filed ids.** Use the ids under Boundaries:
  - "DIV-III §3(b)" is DIV-III 2.3(a);
  - "CSW VI §3(b), §6(b), §6(d), §7(e)" are 2.3(b), 3.6(b), 3.6(d), 3.7(e);
  - "CSW I §1(x)" is 1.1(x);
  - "CSW IV §4(g), (h)" is 3.4(g), (h);
  - "CSW V §2(e)" is 2.2(e);
  - "CSW VII §§1(h), 7(e)" is 1.1(h), 3.7(e);
  - "ADL-II §§2(e), 5(e)" is 1.2(e), 3.5(e);
  - "NH I §4(c)" is NMH I 3.4(c);
  - "NH II §§1, 3(b), 3(d)" is NMH II 1.1, 3.3(b), 3.3(d);
  - "DAS I §6(b)" is AbelianDualityOnTori 2.6(b);
  - "TransferToTheTorus §1(a), (c)–(f)" is 1.1, 1.3–1.6;
  - "Part I §§1, 2, 3(a)–(c), 5, 10, 16, 20(a)" is Part I 1.1, 1.2, 1.3(a)–(c), 1.5, 3.10, 5.16,
    5.20(a).

  Part II's ids stay as filed until its triage lands.
- C2, **the existence of a lead** in step (2) of 3.10 is TransferToTheTorus 1.2, not Part I 1.3(a),
  which recalls it. The `ℓ`-adic reading in step (6) is Part I 1.3(b).
- C3, **the sign class points forward.** Its instance is Part IV §9, a consumer. 3.10 takes the class
  as a hypothesis, and no Needs line may name Part IV. G2 shows that the sign enters only the last
  equality.
- C4, **the Kummer complex is shifted.** `X/n` is the fibre of `n·id`, so `H^j(X/n)` sits between
  `H^(j−1)(X)/n` and `H^j(X)[n]`. For `X = ℤ` in degree 0, `H¹(X/n) = ℤ/n`: it is the derived
  reduction shifted by one. Tau Ceti's `CochainComplex.bockstein`
  (Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.lean) is the unshifted quotient model
  `M/p`, for complexes with `p`-torsion-free terms. It is a special case of 1.1(d)'s `β_a` (`a = p`,
  up to the shift and sign), and may be cited in a remark. It is not the owner: 1.1(d) is for every
  complex and every `a`.
- C5, **signs.** The fibre's connecting map `y ↦ (0, −y)` is CSW VI's (1.1 opening, its C6), and the
  minus sign of `β_a` is the Lean's. Only the exact identity of 1.1(g) depends on them. Every length,
  kernel and image downstream is sign-independent. If the design takes Mathlib's
  `CochainComplex.mappingCocone`, or the shifted `CochainComplex.mappingCone`, it must state the
  comparison and the sign it introduces, once, with CSW VI.
- C6, **1.1(d) from Mathlib.** The long exact sequence of the fibre of a composite is the homology
  sequence of Mathlib's triangle `HomotopyCategory.mappingConeCompTriangleh_distinguished`
  (Algebra/Homology/HomotopyCategory/Triangulated.lean:179). The homology functor of the homotopy
  category is homological (instance at Algebra/Homology/HomotopyCategory/HomologicalFunctor.lean:34).
  The filing names both correctly. What is left to write is the identification of the triangle's maps
  with `up`, `down` and `δ∘π`, which the filing marks T2.
- C7, **2.6(a) needs less than `c < M`.** As the filed Check notes, the route uses only
  `c < (q − 1)·M`, because `|a_r| ≤ c/(q − 1)`. State it so: see G3.
- C8, **homonyms.** Qualify each at first use:
  - "probe": Part I 5.16's integer `1 + ℓ^m`, CSW VI 2.2's rings, CSW III's covers, and this part's
    probe pairs;
  - "window": the torus window of NMH I and TransferToTheTorus, CSW I 1.1(k)'s projection, CSW VI
    3.6(b)'s isomorphism, and this part's `win M` and window matrices;
  - "square": CSW VI 2.3(b), the same object, cited;
  - also "score", "horizon", "level" and "frame".
- C9, **manuscript locators.** Cite printed numbers:
  - §1.1 (p. 2) for the sentence on Kato and Trihan;
  - §13.2 "The leading coefficient" (p. 63);
  - §13.4 "The Frobenius polynomial" (pp. 69–70);
  - reference [39] (p. 77).

**Statuses as filed.**
- T1: the route is complete from Mathlib, Tau Ceti, the cited sections and earlier sections, with the
  side conditions recomputed.
- T2: the statement is exact and the route names the Lean's steps, with the Lean's side conditions.
  T2 clauses: 1.1(d)–(f), 2.6(b), 3.9(a), 3.10.
- "Proved in the collection's Lean development" is said only of declarations with closed terms. Every
  declaration of §§1–9 is a closed term with no class argument beyond primality and finiteness.
- 3.10's instance takes twelve class arguments. Its closed term ASM:424–438 applies it to the library's
  terms of those classes. Some of these pass through the library's resolution class (GmSign at
  ASM:408 takes Resolution.Available), so "proved" there is relative to the library's classes. Say so
  in the statuses, as Part I does.

## Final targets

Locators are files of OAI26lib at commit 25d68c0. FF stands for lean/OAI/AlgebraicGeometry/FunctionFieldBSD,
LC for FF/LeadingCoefficient, DT for FF/DworkTrace, LF for FF/LFunctions, and ASM for
FF/Assembly/BirchSwinnertonDyer.lean. Every locator below was read at that commit.

**As filed (the library's shape).**

1. *The input over the torus (3.10, filed §10; LC/KatoTrihan.lean:85–129, the instance of `GmKT`;
   closed term ASM:424–438).*
   - Hypotheses, the twelve classes, each at its home (Boundaries):
     - the crystal (CSW IV 3.4(g), (h));
     - CrystalTrace (CSW V 2.2(e));
     - Comparison (CSW VI 3.7(e));
     - TailPackage (CSW VII 3.7(e));
     - UVExists (ADL-II 1.2(e));
     - ModelExists (ADL-II 3.5(e));
     - the arithmetic package (Part II §9(b));
     - the depth package (Part II §13(b));
     - the twisted length test (Part I 5.20(a));
     - rationality (Part I 1.5(a));
     - the sign (Part I 1.5(b));
     - ShaOpen (DIV-III 2.3).
   - Statement: for every prime `p` and every family `f` over the window `𝕋 = Spec 𝔽_p[T, T⁻¹]` of
     the line (TransferToTheTorus 1.1), `KT(f)` holds (1.4). That is, assume:
     - `Ш(A_η)[ℓ^∞]` is finite for some prime `ℓ` (`ℓ = p` allowed);
     - `A_η(K)` and `D_η(K)` are finitely generated;
     - `h` is a height (NMH II 3.3(b)) and `d > 0` a regulator of `h` (3.3(d)).

     Then `Ш(A_η)` is finite, and some L-fraction `L` of `A` (TransferToTheTorus 1.3) has a lead of
     order `rank A_η(K)` and value `d·#Ш(A_η)·vol/(#tor A_η(K)·#tor D_η(K))`, with
     `vol = volume(N, {0, ∞})` (NMH I 3.4(c)).
   - Route: the filed steps (1)–(7), in the Lean's order.
     - At `p`: 2.8(b), fed by CrystalTrace, Comparison and TailPackage at a depth `H·m²`.
     - At `ℓ ≠ p`: 1.2(c), fed by the twisted length test.
     - Assembly: 3.9(c) and 3.9(e) at every prime, with the arithmetic and depth packages.
   - Read with Part IV's comparisons (L-fractions against Euler products, Part IV §§3–5), the
     conclusion is the case `K = 𝔽_p(T)`, `U = 𝕋` of DIV §5.3(a). There Kato–Trihan is cited by
     locator with no route in the tree. 3.10 is a conditional route of the formal library, not a
     second statement of the published theorem. Nothing here makes that comparison (3.11).
2. *The determinant theorem at `p` (2.8(b); DT/Determinants.lean:38–45).*
   - Data:
     - `g ∈ ℕ` and `I = Fin g ⊔ Fin g`;
     - `P`, `V` matrices over `GW_p` with `V = P·diag(1, p)`;
     - `L` a fraction over `ℚ` with the Teichmüller moments of `V` (2.6(b)).
   - Statement: for all large `H` and all large `m`, every frame `F` (CSW VI 1.1(a)) with a window
     comparison WinCmp (CSW VI 3.6(d)) at `(p, coefficients of P, coefficients of V, diag(p, 1), k,
     H·m²)` for `T_(p^k)(F)` and `Φ_(p^k)`, for every `0 < k ≤ m²`, has score
     `v_p L(1 + p^m) + (2Hm² − 1)·g` at `(p, m)`.
   - The horizon theorem 2.8(a) (DT/Horizon.lean:116–121) is its analytic core.
3. *The finite trace formula on windows (2.6(a); DT/Affine.lean:157–168).*
   - Data:
     - a ring map `f : S → R` of commutative rings, `I` finite, `q > 1`, `c < M`;
     - `V` an `I × I` matrix of Laurent polynomials over `S` with no coefficients in degrees `|k| > c`;
     - `A` the matrix on `I × win M` with entry `f(V_ij(a − qb))`;
     - `d > 0`, and units `(t_s)` of `R` whose `k`-th power sums are `q^d − 1` when `(q^d − 1) | k`,
       and `0` otherwise.
   - Statement: `Σ_s tr ∏_(r<d) V(t_s^(q^r)) = (q^d − 1)·tr(A^d)`, with the product in increasing `r`.
   - With it:
     - 2.6(b) (DT/Teich.lean:22–24, 94–105, 147–150): Teichmüller lifts in `W(𝔽_(p^d))` satisfy the
       power-sum hypothesis; rates and moments.
     - 2.6(c), matching (DT/Teich.lean:152–154).
     - 2.6(d), the cross estimate (DT/Compare.lean:55–60).
4. *Precision and windows (2.4, 2.5; DT/Val.lean:15–92, DT/Poly.lean:19–132, DT/Weighted.lean:30–57,
   DT/Window.lean:26–163, DT/Matrix.lean:18–26).*
   - Integration 2.4(c), with the Newton step.
   - The weighted Gauss bound of `det(1 − XA)`, 2.4(d).
   - Weighted inverse cost, 2.4(e).
   - The Fredholm bound `floorCost(I, c + 1)`, 2.5(c).
   - The horizontal cost, 2.5(e): inverse cost `n`, and `v(det H) = v(fred(z)) + weight(e, M)`.
5. *Squares and window scores (2.7; DT/Square.lean:84–86, 137–148, DT/WinScore.lean:77–85).*
   - The profile and net `v_p det A − v_p det C` of a square with twisted Lang rows, 2.7(b).
   - A horizon gives a score, 2.7(c).
6. *The probe calculus (1.1; LC/Probe.lean:23–142, LC/ProbeLES.lean:31–89, LC/Shear.lean:22–50).*
   - The probe length (b) and reduction (c).
   - Kummer levels (d), and probes from levels (e).
   - The top degree (f).
   - The shear (g): for a good frame and `n > 0`, `H^i(ar/n) ≅ H^i(W_(1+n)/n)`, carrying
     `β_n(δa)` to `cupMod_n a`.
7. *Scores (1.2; LC/Score.lean:19–32, LC/ScoreFiber.lean:46–49, 99–102).* The shift (b), and the tame
   score (c).
8. *Layers and bases (1.3; LC/Layer.lean:26–36, LC/Bases.lean:29–179, FF/Heights/RegAPI.lean:123–127).*
   Stabilisation (a), torsion layers (b), the change of basis (c), and the deep basis (d).
9. *Readouts (3.9; LC/Level.lean:166–194, LC/ReadScore.lean:78–99, LC/BirchSwinnertonDyer.lean:24–65).*
   - The single-level identity (a).
   - A score of a good frame with the data of (c) gives the readout.
   - One prime (d).
   - All primes (e): `R = r`, `S` finite, and `a = d·#S·ν/(#tor X·#tor Y)`.
10. *Definitions with their stated properties:*
    - probe pairs, 1.1(a);
    - `β_a` and `W_z`;
    - profiles, nets, run complexes and scores, 1.2(a);
    - precision and Gauss bounds;
    - coefficient families, `win M`, window and horizontal matrices, `fro`, `fred`, `floorCost`, the
      column relation and `weight`;
    - Teichmüller traces, rates, moments and matching;
    - twisted Lang rows and horizons;
    - readouts, 3.9(b).

**General forms (final targets beside the filed ones).** The filed statements stay final targets as
filed.

- **G1, the input over the torus with the classes its suppliers discharge.**
  - Statement: the conclusion of target 1 holds for every `p` and `f`, given only eight classes: the
    crystal, CrystalTrace, TailPackage, ModelExists, the arithmetic package, the depth package, the
    twisted length test and the sign.
  - The other four are statements of the tree:
    - Comparison: CSW VI G3, the comparison for every input with `C = a + 2b + 2`, without classes;
    - UVExists: ADL-II G3. A universal vector extension exists when `H¹(A, O_A)` is free. Over the
      principal ideal domain `𝔽_p[T, T⁻¹]` it is finite projective (ASAM §A4.4(1)), hence free;
    - rationality: Part I G1, unconditional on `𝕋_p`;
    - Ш torsion: DIV-III 2.3(a), T1.
  - Route: target 1's, with those statements in place of the classes.
  - At design time, drop every further class whose home then proves it with no class argument.
    Part I G2 removes the tame and Frobenius-polynomial hypotheses from the twisted length test.
- **G2, the input up to sign, without the sign class.**
  - Statement: under the other eleven classes, the conclusion of target 1 holds with the value
    replaced by its absolute value: `Ш(A_η)` is finite, and some L-fraction of `A` has a lead `(R, a)`
    with `R = rank A_η(K)` and `|a| = d·#Ш·vol/(#tor·#tor)`.
  - Route: steps (1)–(7), with `|a|` for `a` in 3.9(e).
    - `|a| > 0`, because the value of a lead is `P(1)/Q(1)` with `P(1), Q(1) ≠ 0` (TransferToTheTorus 1.2;
      LF/Defs.lean, `IsLead`).
    - The readouts see only `v_ℓ`, and `v_ℓ|a| = v_ℓ a`.
  - It isolates the one place where the consumer's theorem (Part IV §9) enters. Part IV may cite G2
    and add the sign.
- **G3, the finite trace formula in `n` variables, at the sharp bound.**
  - Data:
    - `q > 1`, `M`, `c` with `c < (q − 1)·M`;
    - `V` an `I × I` matrix of Laurent polynomials in `n` variables over `S`, with no coefficients in
      multidegrees of sup-norm `> c`;
    - the window `{a ∈ ℤⁿ : |a|_∞ < M}`;
    - `A` with entry `f(V_ij(a − q·b))`;
    - units `t_s ∈ (Rˣ)ⁿ` whose power sums are `(q^d − 1)ⁿ` on exponents in `(q^d − 1)ℤⁿ`, and `0`
      elsewhere.
  - Statement: `Σ_s tr ∏_(r<d) V(t_s^(q^r)) = (q^d − 1)ⁿ·tr(A^d)`.
  - Route: the filed bijection, coordinate by coordinate. Divisibility of `Σ_r k_r q^r` by `q^d − 1`
    is coordinatewise. `a_r = −N_r/(q^d − 1)` has `|a_r|_∞ ≤ c/(q − 1) < M`.
  - Products of Teichmüller lifts `(t_(a_1), …, t_(a_n))` satisfy the hypothesis. The filed 2.6(a)
    is the case `n = 1`, with the hypothesis `c < M`, which implies `c < (q − 1)M`.
  - It is the window form of Dwork's trace formula for the torus of dimension `n`. No roadmap on main
    or at an open head states it (report, §2).

**Not generalised.**
- The base stays the torus over `𝔽_p`. Other bases and other global function fields are Part IV §10
  (through TransferToTheTorus 1.6) and DIV §5.3.
- 2.4–2.5 stay over `ℚ_p`. The integration step 2.4(c) uses `v(j) ≤ j`, which fails over ramified
  extensions with large absolute ramification.
- Layer 1 is about abelian groups, because lengths need finite groups.

## Suppliers

Board designs earlier in the merge order (none is a roadmap pull request yet). While they are
board-only, cite their ids bare, without `§`, on Needs and Dependencies lines:
- TransferToTheTorus (DESIGN #45527): 1.1–1.6.
- FunctionFieldLeadingTerms (TARGET #45410, triage at board PR #45647): 1.1(b), 1.2, 1.3(a)–(c),
  1.5(a), (b), 3.10(a), (b), 5.16, 5.20(a); G1 and G2 for G1 here.
- FunctionFieldLeadingTermsPartII (TARGET #45411, claimed): filed §§9(a), (b), 12, 13(a), (b), 21.
- CrystalsAndSyntomicWindows (DESIGN #45528): 1.1(c), (d), (e), (f)(iv)–(vi), (j).
- CrystalsAndSyntomicWindowsPartIV (DESIGN #45587): 3.4(g), (h).
- CrystalsAndSyntomicWindowsPartV (DESIGN #45589): 2.2(e).
- CrystalsAndSyntomicWindowsPartVI (DESIGN #45610): the 1.1 opening, 1.1(a), (b), 2.3(b), 3.6(b),
  3.6(d), 3.7(e); G3 for G1 here.
- CrystalsAndSyntomicWindowsPartVII (DESIGN #45615): 1.1(h), 3.7(e).
- AbelianDualityAndLiftingPartII (DESIGN #45514): 1.2(e), 3.5(e); G3 for G1 here.
- NeronModelsAndHeights (DESIGN #45513): 3.4(c).
- NeronModelsAndHeightsPartII (DESIGN #45529): 1.1, 3.3(b), 3.3(d).
- AbelianDualityOnTori (DESIGN #45616): 2.6(b).

Open roadmap pull requests (cite at their heads):
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (PR #8864, order 537): 2.3(a), with 1.2(d).
- DivisorClassesOnSurfacesOverFiniteFields (PR #8015, order 536): §5.3 and §10.7(a), prose only.

On main:
- PadicDifferentialEquationsAndRigidCohomology §§RD.6.6, RD.6.23, RD.6.26 (comparison, as filed).
- AbelianSchemesAndArithmeticModuli §A4.4(1), through ADL-II G3, for G1 only.

Pinned libraries (each read at the pin):
- Mathlib, as filed:
  - `AddCommGroup.primaryComponent` (the additive form of `CommGroup.primaryComponent`,
    GroupTheory/Torsion.lean:450);
  - `HomotopyCategory.mappingConeCompTriangleh_distinguished` (Algebra/Homology/HomotopyCategory/Triangulated.lean:179);
  - the instance making `HomotopyCategory.homologyFunctor` homological (HomologicalFunctor.lean:34);
  - `Submodule.natAbs_det_basis_change` (LinearAlgebra/FreeModule/Finite/CardQuotient.lean:85);
  - `AddSubgroup.index_range_nsmul` (GroupTheory/IndexNSmul.lean:39);
  - `Matrix.charpolyRev` (LinearAlgebra/Matrix/Charpoly/Coeff.lean:290), which is `fred`;
  - `WittVector.teichmuller` (RingTheory/WittVector/Teichmuller.lean:93);
  - `WittVector.instIsDomain` (RingTheory/WittVector/Domain.lean:113).
- Mathlib, found here:
  - `CochainComplex.mappingCone`, `CochainComplex.mappingCocone` (C5);
  - `Padic.valuation`, `padicValRat`, `padicValNat`, `Submodule.torsion`;
  - `LaurentPolynomial`;
  - `GaloisField` (FieldTheory/Finite/GaloisField.lean:67);
  - `FiniteField.sum_pow_units` (FieldTheory/Finite/Basic.lean:290), the power sums over `𝔽_q^×`,
    which reduce 2.6(b)'s sums modulo `p`.
- Tau Ceti, found here:
  - `CochainComplex.bockstein` (C4, comparison only);
  - `ContinuousLinearMap.fredholmDet` (Boundaries, not planned);
  - `TauCeti.Dagger.weakCompletion`, the carrier of `GW` (through CSW I);
  - `Matrix.mk_trace_pow_succ_mul_charpolyRev` and `PowerSeries.xLogDeriv`, the ghost identities
    (through Part I 1.1, 1.2).

No supplier is asked for an addition, and the filing requests none. Each cited statement was read at
its home (report, §3). Two suppliers' consumer lists miss this part, which is harmless, and the report
records it: CSW I says this part names it "without a section", and NMH II omits it.

**Merge order:** after Part I, Part II, TransferToTheTorus, CSW I and CSW IV–VII, ADL-II, NMH I–II,
AbelianDualityOnTori and DIV-III; before FunctionFieldLeadingTermsPartIV.

## Consumers

- FunctionFieldLeadingTermsPartIV (#45413): filed "Part III §10", the class `GmKT` (ASM:424) among its
  inputs. Its §10 deduces the formula over every base from 3.10, TransferToTheTorus 1.6 and the
  factors at the ends.
- TransferToTheTorus names 3.10 in prose, as the derivation of its torus class from twelve classes. It
  is earlier in the order, so that is not an edge.
- Through Part IV, the family reaches the formal library's form of DIV §10.7(a). That link is prose.
- No other open target or design cites this part. I checked the issue texts of Parts II and IV, and
  every supplier triage of the family (report, §1).

## Sources

All three are recorded in `packages/FunctionFieldLeadingTermsPartIII/sources.toml`, with the
family's keys; `sources check` reports no problem.
- **OAI26lib** (certified, author page). OpenAI, the formal library of github.com/openai/math, folder
  lean/OAI, commit 25d68c0.
  - Apache-2.0, machine-written, not refereed, read as text; nothing built.
  - Keyed by LC/KatoTrihan.lean. The 36 filed files and LF/Defs.lean were read at that commit
    through the sources service.
  - Cited by file and declaration.
- **OAI26TCD** (certified, author page). OpenAI, *The Tate conjecture for divisors in positive
  characteristic*, December 19, 2026 edition, same repository and commit.
  - Provenance and 3.11 only: §1.1 (p. 2), §13.2 (p. 63), §13.4 (pp. 69–70), reference [39] (p. 77).
  - The manuscript has no window traces, Fredholm polynomials or Bocksteins (checked), as the filing
    says.
- **KT03** (uncertified, paywalled; same key as DIV and CSW VI). K. Kato, F. Trihan, Invent. Math.
  153 (2003), 537–592, DOI 10.1007/s00222-003-0299-2; the main theorem of Chapter I, p. 541.
  - Named only as the manuscript prints it (3.11), and in the comparison of target 1 with DIV §5.3.

No other book or paper is cited by the filing or needed. No text is missing, so
`needs-references.toml` is not written.

## Risks

- **Board-only suppliers.**
  - Every family supplier is a board design or target: TransferToTheTorus, Part I (triage under
    review), Part II (claimed, no triage), CSW I and IV–VII, ADL-II, NMH I–II and AbelianDualityOnTori.
  - Their ids here are their triages' (C1), and Part II's are the filed ones. Re-read them when the
    designs land.
  - Until then, citations of them are sequencing edges that the section check reports as unresolved.
    That is not a defect of this part.
- **The forward class.** The sign class is proved in a consumer (C3). G2 keeps the dependence
  explicit, so that no edge runs backwards.
- **G1 rests on general forms of suppliers.** CSW VI G3, ADL-II G3 and Part I G1 are final targets of
  designs not yet written. If one of them is dropped, its class returns to G1's hypotheses. The filed
  target 1 is unaffected.
- **Carriers and signs.** 1.1(d)–(g), 1.2 and 2.7 live on CSW VI's complexes and fibre. That part must
  fix the carrier and the sign of `δ` (its C6). The frames of a condition sit one universe up (CSW VI
  Risks), which is why 1.2(b) is a bijection of sets.
- **Acceptance test.**
  - Statable on Mathlib carriers with simple definitions:
    - 1.1(a)–(c) and 1.3 on abelian groups;
    - 1.1(d)–(f) on Mathlib cochain complexes of abelian groups, with the fibre as a simple definition
      or `CochainComplex.mappingCocone`;
    - 2.4 on `ℚ_[p]` and `ℚ_[p][X]`;
    - 2.5(c), (e) on window matrices over `ℤ_[p]` with `Matrix.charpolyRev`;
    - 2.6(a) and G3 on Mathlib `LaurentPolynomial`;
    - 2.6(b)'s orthogonality in `WittVector p (GaloisField p d)`;
    - 3.9(a), (b), (d), (e) on abelian groups.
  - These need a structure of two polynomials with constant term 1 for fractions (TransferToTheTorus
    1.2) and the inversion cost of Part I 3.10.
  - Not statable without sorry'd data, so not in `Suggested.lean`: 2.6(c) (it needs `GW_p` with
    Teichmüller evaluation into `W(R)`, not in the libraries), frames and window comparisons (2.7,
    2.8(b), 3.9(c)), and 3.10 (families, Néron models, `Ш`, heights).
  - Imports only of the modules used, no `set_option`.
- **Machine-written sources.** OAI26lib and the manuscript are not refereed. The closed term of 3.10
  passes through the library's resolution class (Statuses).
- **Size.** Eleven sections, about forty clauses: mostly T1, six T2, with three general forms and no
  additions. Every theory used has a home on main, in an open pull request or in a family design.
  Nothing lies far above the library: Layers 1–2 and 3.9 are elementary algebra and `p`-adic linear
  algebra, written out in the filing with side conditions.
