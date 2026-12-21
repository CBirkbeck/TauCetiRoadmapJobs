# DESIGN-RankGapsOnThickCrosses

Design of the roadmap RankGapsOnThickCrosses (Part I) from the triaged target
`packages/RankGapsOnThickCrosses/target.md`.

Deliverables:
- `packages/RankGapsOnThickCrosses/design/README.md`;
- `packages/RankGapsOnThickCrosses/design/plan.json`;
- `packages/RankGapsOnThickCrosses/sources.toml` (one key added, locators extended).

Validator (`lanes.design.validate_plan` and `design_summary`): no problems. The summary reads
"design of RankGapsOnThickCrosses: 8 layers, 37 targets, 44 tests, 0 gaps". The worker's
`readme_targets` reads all 37 sections, `scan_target_ids` and `depgraph.sign_problems` return
nothing, and `board.file_problems` and `manifest_text_problems` return nothing for the three files.

## What the design covers

The overview states four headlines:
- the bridge from the cochain model to twisted modules on `μ_n`-gerbes, and the Brauer criterion
  for generic lines for every `g`;
- uniform regularity for an ample line bundle over a noetherian ring, with one constant for all
  iterates of a finite flat `Q` with `Q^*L ≅ L^q`;
- the rank-one threshold on Cohen–Macaulay proper schemes of dimension at least 2;
- regular alphabets: a board over a perfect field regularises at `n` with bound `n³ − c` for all
  large `n`.

| Layer | Sections | Content |
|---|---|---|
| 0 General inputs | 0.1–0.10 | Direct images along affine and finite locally free maps with the finite-flat dualising module (0.1); (EB) as theorems (0.2); étale Godement cochains over all geometric points (0.3); uniform regularity (0.4); negative vanishing (0.5); divisor sequences and χ along nilpotent ideals (0.6); the diagonal of a universally injective map (0.7); Frobenius (0.8); top cohomology and subframes (0.9); direct images of twisted modules (0.10). |
| 1 Boards | 1.1–1.4 | Flags (1.1), flags over a base, split flags, panels (1.2), tilts and boards (1.3), Frobenius tilts and existence of boards (1.4). |
| 2 Cochain model | 2.1–2.10 | Rings (2.1), twisted lines and Gerb(X) (2.2), twisted bundles (2.3), classes (2.4), direct images (2.5), bounds and readiness (2.6), the bridge (2.7), lifting of roots and levels (2.8), warps, looms, batches (2.9), change of point system (2.10). |
| 3 Bounds | 3.1–3.3 | Regularity applied to classes (3.1), trades and the radicial trade (3.2), motions and compression (3.3). |
| 4 Alphabets | 4.1–4.2 | The regularisation condition (4.1) and regular alphabets (4.2). |
| 5 Opposite charges | 5.1–5.2 | The rank-one threshold (5.1) and the barrier (5.2). |
| 6 Reservoir | 6.1–6.4 | Pools and reservoirs (6.1), split evaluation and the supply (6.2), shadows and the vacuum (6.3), correction of rows (6.4). |
| 7 Comparisons | 7.1–7.2 | Charged data and the ahead condition (7.1), slot and graph comparisons (7.2). |

**Filed letters and section numbers.** The filing and its consumers cite §k(x). The worker's target
reader recognises only `### k.n` headings, so a heading `### 2g` would leave Layers 1–7 invisible to
the review sample and to every progress count. The sections are therefore numbered k.1, k.2, … in
letter order. The Conventions say that §k(x) names the section whose number is the position of x
(so §2(g) is §2.7 and §6(b)(ii) is §6.2(ii)), and §k alone is Layer k. The content repository's
reader resolves the consumers' "§2(g)" to §2, as it would have with letter ids. The one new section
is 2.10, the change of point system, after the filed 2.1–2.9 (a)–(i). §4 was filed without letters
and is split into 4.1 (the definition) and 4.2 (the theorem).

## Decisions and departures from the triage

- **D3, Layer 0.** All ten general inputs are own sections. Each names its natural home and cites
  what that home or the pinned libraries contain. The table "Where the inputs of each section are
  stated" in the Conventions maps "§n Needs" citations to §§0.1–0.10. Before owning them, each was
  searched for at its home and on main and the open heads (Ownership, below).
- **D4, the bridge.** Weight `a mod n` corresponds to charge `g^a`, with the sign of LIE08
  Definitions 2.2.1.6 and 3.1.1.1. The class of the gerbe `𝒢_g` is `[g]`. On `ℙ¹` with
  `g = curv S`, where `S` is an `n`-th root of the twisted line of `O(1)`, `𝒢_g` is the root gerbe
  of `O(1)` with its band inverted, of class `−1 mod n`. The Kummer boundary gives `[g] = −1 mod n`
  as well. Part (iii), the Brauer criterion, holds for every `g`, with no `n`. The route uses the
  Godement complex of `μ_n` (§0.3) and AlgebraicModuliForArithmeticGeometry §4.20, and nothing of
  TwistedBundlesAndHermitianPencils.
- **D5, departure: the canonical rings use all geometric points.** The triage asked for
  "canonical" cochain rings with a lemma for other choices of points. A ring built from one
  geometric point over each point needs a non-canonical choice of comparison of geometric points
  under pull-back, so it is not strictly functorial. The design takes the product over all
  geometric points with fields in the universe of `X`, which is strictly functorial and lies one
  universe up (Convention (i)). OAI26lib does the same (Gerbes/Rings.lean). The one-point model is
  §2.10, which proves the two models equivalent. No universe appears in the README.
- **D5, §6.2(i) needs algebraic closure.** Counterexample: `X = ℙ¹` over `𝔽_{p²}`, viewed over
  `k = 𝔽_p`, `M = O`, `Q` the absolute Frobenius. `H⁰(O) = 𝔽_{p²}` has the `k`-basis `(1, ω)`. The
  map `O² → F^n_*O`, `(a, b) ↦ a^{p^n} + b^{p^n}ω`, kills the nowhere-vanishing section
  `(ω^{p^n}, −1)` for every `n`, since `ω^{p^{2n}} = ω`. Part (ii) holds over any field, and (iii)
  is stated over an algebraically closed field.
- **D5, other points.** §1.4(i) holds at the generality of §0.8: any perfect `k` and any `X` smooth
  of pure relative dimension 2. The Frobenius is over `k` exactly when `k ⊆ 𝔽_{p^e}`. §7.2(i)–(iii)
  are stated on panels.
- **Question in the triage's Risks: does the push rule need more of `Q`?** No. With `ω_Q` from
  §0.1, `ω_{Q^n} ≅ ω_Q ⊗ Q^*ω_{Q^{n−1}}` and the coherent pull-back rule give
  `b(ω_{Q^n}) ≤ q·b(ω_{Q^{n−1}}) + D`, hence `b(ω_{Q^n}) ≤ q^n·E` for `q ≥ 2`. So `Q` finite flat
  with `Q^*L ≅ L^q` suffices.
- **§0.4 over a noetherian ring.** The route avoids Castelnuovo–Mumford regularity over rings. It
  uses a Koszul complex on sections of `L^d` with affine non-vanishing loci, the cohomological
  dimension bound, and resolutions by sums of `L^{−c}` with locally free kernels. §0.4(g) compares
  the two notions on `ℙ^N` over a field: CM `m`-regular gives `L`-regular at `m − 1`, and
  `L`-regular at `b` gives CM `(b + N)`-regular.
- **D7.** Nothing is taken from or given to DivisorClassesOnSurfacesOverFiniteFields. Scope and
  ownership mentions it only to say so.
- **D8.** The name is kept, and the README explains "cross" (Convention (iv) and "Relation to the
  manuscript").
- **SchemeAndStackFoundations §5.9.** The triage listed §5.9 (surfaces). No section uses it: the
  divisor sequences of §0.6 hold on any scheme, and the Euler characteristics need only the
  finiteness of SchemeAndStackFoundations §2.6. It is not cited.
- **(EB).** In OAI26lib it is a class assumed on schemes (EtIntegralBC and StrictIntegral). Here it
  is §0.2. The README says so in Scope and ownership.

## Notions moved down from later roadmaps

- §0.8(b): the Frobenius preimage of a thickening, `F^{−1}(V(x^m)) = V(x^{mp^e})`. The filing of
  TwistedBundlesAndHermitianPencilsPartV planned this clause in its §1(a)(i). That part should cite
  §0.8; the Downstream consumers section says so.
- Everything else in Layer 0 was written in the filing as "additions" to other roadmaps' sections.
  None of those roadmaps states it.

## Proposed Part IIs

None beyond RankGapsOnThickCrossesPartII, which already exists as a target and consumes §§1.2–1.4,
2.1, 2.3, 2.8–2.9, 4.1–4.2, 5.1–5.2, 6.2–6.4, 7.1–7.2 and Convention (iii).

## Gaps

None. Every Layer 0 fact is an own section with a locator: Stacks tags, Nit05, LIE08 or OAI26lib
files. `gaps` in plan.json is empty.

## Ownership against open pull requests

`roadmaps grep` (README text, main and every open roadmap head):
- "Godement … (étale or geometric point)": no match;
- "(L or ample)-regular at": no match;
- "Hom(f_*O_X, …)", the finite-flat dualising module: no match;
- "twisted line or bundle … (cochain or charge)": no match;
- "universally injective … (diagonal or nilpotent)": only CommRingFactorizationSystems, about
  codiagonals of ring maps. That roadmap is on the never-cite list and owns nothing here.

A search of the board's package folders found no design that states the cochain model, `Gerb(X)` or
étale Godement cochains. AutomorphicBundlesPartII uses "cochain model" for group cohomology only.
The four suppliers are on content main at a47988c, and the section check resolves every citation
there. `roadmaps overlaps` lists open pull requests that change the suppliers: #2450, #4629,
#5447, #6898 and #7182 for SchemeAndStackFoundations, and #3027 for the other three. These are
leads only. None is a design of the objects owned here, and the citations here are to main.

No passage of any fetched page, filed text, roadmap or library file asked for an action. Nothing
was treated as an instruction.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 direct images, ω_f | A = k[s,t]/(s,t)²; A = k[t]/(t²); t ↦ t^p on 𝔸¹ | Hom_k(A, k) needs 2 generators over A (duals of s, t), so ω_f ≇ O; Gorenstein k[t]/(t²) gives ω_f ≅ O; rank p, f_*O(a) of rank p | "dual of direct image = direct image of dual" fails | ω_f stated; duality with ω_f |
| 0.2 (EB) | Spec ℂ → Spec ℝ; Spec k ⊔ Spec k → Spec k | stalk ℤ² (two lifts), not ℤ (one point); counit not iso without universal injectivity | holds as stated | geometric lifts, not points, in the stalk formula |
| 0.3 étale Godement | equaliser on Γ(G(O)); point system missing a closed point x | equaliser = Γ(X, O); η not injective on i_{x*}ℤ | needs P′ meeting every point | hypothesis kept |
| 0.4 uniform regularity | O(−1) on ℙ¹; Frobenius in char 2 on O(1) | regular at 0, not −1 (H¹(O(−2)) = k); CM regularity 1 = 0 + N; F_*O(1) ≅ O ⊕ O regular at −1 = d when O(1) regular at −2 = 2·(−1) | holds; the identification "L-regular at b iff b-regular" fails by N | comparison (g) added with Nit05 |
| 0.4(e) iterates | recursion b_n ≤ q·b_{n−1} + D | b_n ≤ q^{n−1}·(b_1 + D/(q − 1)), so (b_n + C)/q^n is bounded | no extra hypothesis on Q | Risks question answered |
| 0.5 negative vanishing | ℙ², M = O | O^∨ regular at −2; H⁰, H¹ of O(n) vanish for n ≤ −1 (C ≥ 3); H²(O(n)) ≠ 0 for n ≤ −3 | i < e needed | — |
| 0.6 divisor sequences | double line on ℙ² | χ(O_{2D}) = χ(O_D) + χ(O_D(−1)) = 1 + 0 = 1, as 0 → O(−2) → O → O_{2D} gives 1 − 0 = 1; sign error gives 1 + 2 = 3 | holds | sign Check |
| 0.7 diagonal | t ↦ t^p; Spec k ⊔ Spec k → Spec k | diagonal ideal (u − t), nilpotency order p; diagonal open-closed, not surjective | needs universal injectivity | — |
| 0.8 Frobenius | 𝔸¹, ℙ², smooth curve and surface | F^{−1}V(t) = V(t^p); fibre k[t]/(t^p) of dim p; rank p^{2e} on surfaces, p^e on curves | holds; "rank r²" only on surfaces | Check |
| 0.9 subframes | O(−2) → O on ℙ¹ | h¹: 1 ≥ 0; χ: −1 ≤ 1; reverse inequality 1 ≤ 0 false | holds | — |
| 0.10 twisted direct images | Bμ_n × X, degree d cover | weight i kept, rank d·r | weight not multiplied by degree | — |
| 1.1 flags | (x, y, w) on ℙ²; (x, y, y) | common zero (0 : 0 : 1) for (x, y, y) | holds | — |
| 1.2 panels | ℙ² with O(a) | rank of [y : w] on D = a²; a = 1 gives 1 < 2 (no panel); conics give 4 | holds | Check corrected from "coordinate d-th power" (non-reduced fibres) to conics, d = 4 |
| 1.3 tilts | identity; char 3 with squares; uniqueness of φ | identity scale 1, not contractive; (y + w)² − y² − w² = 2yw ≠ 0; φ unique on integral X | z^r automatic only for r a power of p | API states both |
| 1.4 Frobenius tilts | k = 𝔽_{p²}, e = 1; ℙ² over 𝔽̄_p | F over k iff F_k^e = id iff k ⊆ 𝔽_{p^e}: false for 𝔽_{p²}, e = 1 | over k needs k ⊆ 𝔽_{p^e} | clause added |
| 2.1 rings, cofaces | cosimplicial identities | δ²δ¹ = δ¹δ¹, δ²δ⁰ = δ⁰δ¹, δ¹δ⁰ = δ⁰δ⁰; naming d₀ = δ⁰ breaks the second | holds with d₀ = δ¹ | naming fixed |
| 2.2 Gerb(X) | frame change e ↦ ue | L_M changes by ∂u; Gerb(X) = 2-cocycles, curvatures = coboundaries | holds | — |
| 2.3 twisted bundles | transpose vs inverse transpose; L_M | transpose reverses factor order; V(L_M) = M, inverse ratio gives M^∨; vec(BXA⁻¹) = (A^{−T} ⊗ B)vec X | dual = inverse transpose | — |
| 2.4 classes | empty scheme | C⁰ = 0, all matrices isomorphic; index size keeps rank #I | needs the index size | kept in the definition |
| 2.5 direct images | identity; Spec k ⊔ Spec k → Spec k | f_*A = A; block sum of rank 2·#I | holds | — |
| 2.6 bounds | O(−1) on ℙ¹; twist of bound b by L^t | ready at t iff t ≥ −1; bound 0, not −1; M(t) regular at b − t, dual at b + t, so bound b + abs(t) | "shifts bounds by t" false | API corrected to b + abs(t); Check value corrected from 1 to 0 |
| 2.7 bridge | n = 3, a = 1; root gerbe of O(1) on ℙ¹ | ζ acts by ζ (weight 1), not ζ² (weight 2); class −1 mod n from both the gerbe and the Kummer boundary | holds | sign Checks |
| 2.8 lifting, levels | D → D₂, n = 2, char ≠ 2; N = 1 | (1 + ε/2)² = 1 + ε; only level (1, 1, 1) | holds | — |
| 2.9 looms | full warp, q = 2 | a = (2, −1, −1): 2·2 − 2 = 2 ≠ 0; a = (1, −1, −1): 0, loom charge g^{2−1−1} = 1; without c^{a(j)}: (Q^*g)·g^{−2} | factor c^{a(j)} needed | Check |
| 2.10 point systems | X = Spec k, P′ = {Spec k^sep} | C⁰ = k^sep; charge-g bundles classified by Br(k) on both sides | holds | new section (D5) |
| 3.1 rules on classes | α empty | unit class has the bound of O_X, not 0 | needs α nonempty | hypothesis kept |
| 3.2 radicial trade | f = id; Frobenius of 𝔸¹ over a point | cost 0, bonus 1; P = Spec k[t]/(t^p), bonus rank p, χ multiplied by p | holds | — |
| 3.3 motions | #J = 2; iterate costs | rank × r⁴; excess e ↦ x + ⌈e/r⌉ maps [0, 2x + 2] into itself for r ≥ 2 | accumulated cost at most 2x + 2, not below 2x | route corrected for integer bounds |
| 3.3(iv) | levels transported by f | f^*Q^*g′ = f^*(g′^q·curv(c′)⁻¹) = g^q·curv(c)⁻¹ = Q^*g | no commutation with Q needed | stated |
| 4.1 regularisation | calmness of G_z on D_{hp^e} | weight ⇒ calm (2.8(i)) ⇒ E_z exist | holds | Check |
| 4.2 regular alphabets | q = 2, x = 3, c = 0 | 1 + 12n² ≤ n³: n = 12 gives 1729 > 1728; n = 13 gives 2029 ≤ 2197 | quantifier order is the content | Check replaced by this computation |
| 5.1 threshold | 2 × 2 rank-one matrix; e = 1 | ((a, b), (c, d)), ad = bc, a unit = (1, c/a)·(a, b); on a curve H¹(O(−dD)) grows with d | needs e ≥ 2 | Check |
| 5.2 barrier | g = 1, A = A′ = O_X | both have sections on every D_n | needs "without generic line" | Check rewritten |
| 6.1 reservoirs | O(1) on ℙ¹ | O² → O(1) not injective on fibres; Hom(O(1), O) = H⁰(O(−1)) = 0, so k² → k maps not induced | definitions discriminate | Check rewritten |
| 6.2 split evaluation | ℙ¹ over 𝔽_{p²} viewed over 𝔽_p | (ω^{p^n}, −1) killed for every n | (i) needs k algebraically closed | hypothesis kept; (ii) any field |
| 6.3 vacuum | V and V^{⊕2} | nh⁰, nχ unchanged | normalised counts needed | — |
| 6.4 correction | ℙ¹ over 𝔽₂, three rational points marked | X, Y, X + Y each vanish at one point | needs k infinite | hypothesis kept |
| 7.1 ahead | pair warp, s = (0, i) | sign(0) + sign(i) = 1 − 1 = 0 | balanced, as intended | Check |
| 7.2 comparisons | A = H^t; A = H^{t−1}; Frobenius push | (iii) equality for H^t; difference n·δ for H^{t−1} (ready since y, w generate H on D); push of H^t has rank p² | holds; (iii) sharp | Checks rewritten |

Context, generality and vacuity.
- Generality matches between README and plan. Layer 0 holds over arbitrary schemes, noetherian
  bases or proper schemes over a field, as each section states. §§1.4(ii) and 6.2(iii) need `k`
  algebraic over a finite field or algebraically closed; §6.4 needs `k` infinite; §5.1 needs
  dimension at least 2.
- No statement quantifies over data unrelated to its construction, and no hypothesis contains its
  conclusion. §5.2 and §6.2 were checked against their trivial cases (`g = 1`; `O(1)` on `ℙ¹`), and
  both conclusions fail there exactly as the hypotheses predict.

## Sources

- OAI26TCD, OAI26lib, StacksEtale and LIE08 were already in the manifest. Their locators now name
  every item the README cites, and their cited-for lists name the sections.
- Added: Nit05 (N. Nitsure, arXiv math/0504590v1, certified, open repository). Lemma 2.1 is on
  p. 10, and the README cites "Lemma 2.1 (p. 10)" for §0.4(g).
- OAI26lib modules were read through the sources service into scratch manifests, one per module.
  The package manifest keeps the one key. The README's Locator lines name only modules that were
  read, and each named declaration was checked against the module text. Gerbes/ClassPushBound.lean
  and UniformRankGap/EvalLift.lean, which the filing cites, were not fetched and are not cited.
- StacksEtale tags were checked in the chapter text: 04FM (Lemma), 03PU (Theorem), 040S (Remarks),
  04HX (Lemma), 03QU (Lemma), 03QC (Proposition), 03QP (Proposition), 0959 and 0EYP (Lemmas),
  04C2 (Lemma), 04FZ (Proposition), 04DZ (Theorem), 03SI (Proposition). The chapter has no Godement
  construction, so §0.3's route combines these tags with SchemeAndStackFoundations §2.5.
- Lazarsfeld, *Positivity I*, §1.8, suggested in the triage for §0.4, was not used: Nit05 and the
  route suffice.
- No source could not be read, and no `needs-references.toml` was written.

## Dependency checks

Direction check (`gate --candidate … --only RankGapsOnThickCrosses --order … --content …`), exit 0:

```
candidate: RankGapsOnThickCrosses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 55 roadmaps, 189 edges, 0 problem(s)
```

Section check (`gate --sections … --name RankGapsOnThickCrosses --content …`), exit 0:

```
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Reader check: the content repository's reader (`gen_umbrella`, `Tree.refs`) was run on a scratch
tree holding this README and the four suppliers.
- Every own edge it reads points from a section to an earlier one, and the edges equal the Needs
  lines.
- It reads no unresolved citation.
- The prose citations it reads in Layer 0 are the natural homes named there. The only one beyond
  the Needs lines is §0.5's mention of AlgebraicModuliForArithmeticGeometry §1.5.
