# FIX-RT-MotivicHomotopyAndCobordismDictionary~2

Repair of red-team round 2 (passes a and b). The two findings are one claim; it is applied. Each
small correction and format note has its own section below.

## RT-MotivicHomotopyAndCobordismDictionary~2a/F01, RT-MotivicHomotopyAndCobordismDictionary~2b/F01 (P2) — applied

Old: 9.2 (ii) combined K-theory with an unowned "statement for triangular Witt groups of regular
schemes" by Karoubi's fundamental theorem (§6.10.2). New: 9.2 (v) states and owns W^m(X) ≅
W^m(X × 𝔸¹) for regular Noetherian separated X with 1/2 (Bal01 Theorem 3.4), with Balmer's route.
(ii) now runs Karoubi induction (Sch17 Lemma 6.4) from §5.2, (iv) and (v).

Verification of the claim:
- Sch17 line 4095–4096 (printed p. 82) takes the Witt-group input from "[Bal01b, Theorem 3.4]",
  i.e. Balmer, K-Theory 23 (2001). No section of the 9.2 needs line states it. I searched main, the
  open heads and the board packages by object (triangular or derived Witt groups of schemes, Witt
  groups of polynomial rings, homotopy invariance of Witt, L- or GW-groups). The only hits are
  GeometryOfNumbersAndQuadraticArithmetic §6.10.1 (negative groups of GW are triangular Witt
  groups, no 𝔸¹) and a Check in QuadraticFormInvariantsPartII (open pull request and board package,
  unramified Witt group of 𝔸¹_k). Neither pinned library has Witt groups of schemes.
- The route of (ii) also cited the wrong theorem. Schlichting's proof uses Lemma 6.4 (Karoubi
  induction), which rests on the Bott sequence (Theorem 6.1, GeometryOfNumbersAndQuadraticArithmetic
  §6.10.1) and Proposition 6.3. It does not use Theorem 6.2, Karoubi's fundamental theorem
  (§6.10.2). The route now names Lemma 6.4 and the Bott sequences of (iv).

Ownership: (v) is owned here. The scope section already says 9.2 "specialises [Grothendieck–Witt
spectra of dg categories] to schemes and owns the geometric theorems", and Witt groups of schemes are
the negative homotopy groups of 9.2's GW^[n]. No roadmap on main has the subject. The natural
neighbours do not cover schemes: GeometryOfNumbersAndQuadraticArithmetic Layer 6 and
HermitianKTheoryOfPoincareCategories work with exact, dg and Poincaré categories and rings, and
QuadraticFormInvariantsPartII is not on main and treats unramified Witt groups. So no supplier
addition is written, and plan.json `gaps` is unchanged.

The new item (v) (end of the 9.2 list, so (i)–(iv), which 10.3 cites, keep their labels):
- **Statement.** It is in Balmer's generality: X regular, Noetherian and separated with 1/2. It
  covers every m ∈ ℤ and also gives the translation π_i GW^[n](X) ≅ π_i GW^[n](X × 𝔸¹) for X in
  Sm_S and i < 0, through W^m(X) = π_i GW^[m+i](X) (§6.10.1; Sch17 Proposition 6.3, p. 58).
- **Route, affine case.** Split injectivity by the zero section. For m even, surjectivity is Kar75
  Corollary 3.10 (p. 139, rendered and read: Witt groups of ε-symmetric forms are homotopy invariant
  when 2 is invertible). For m odd it uses K₀(R) ↠ K₀(R[t]) (SchemeKTheoryOperations §5.2) and
  Bal01 Lemmas 3.2–3.3. Bal01 proves m ≡ 1, and m ≡ 3 is the variant with the opposite symmetry.
- **Route, globalisation.** Induction on the number of affine opens (separatedness), with Zariski
  Mayer–Vietoris (Bal01 Theorem 2.5). For X in Sm_S that sequence comes from (i). In general it
  comes from Bal01 Theorem 1.6 and Corollary 2.3, the same localization and excision.

Other changes for this finding:
- Two new Checks of 9.2: W^2(k[t]) = 0 = W^2(k), and the failure for 𝔾_m (second residue of ⟨t⟩).
- Scope "Owned here" gains the Witt statement.
- The §6.10 contract adds the identification of negative GW groups with triangular Witt groups.
- References gain [Bal01] and [Kar75], and the [Sch17] entry adds Proposition 6.3, Lemma 6.4 and
  Proposition 9.3.

Sources:
- Bal01 was read from its author's page (`paul-balmer.github.io`, recorded `author-page`). It is the
  preprint of 29 October 2000, cited by theorem number only. Its numbering matches the published
  paper: Sch17 cites Theorem 3.4 for this same statement.
- Kar75 was read on Numdam.

## RT-MotivicHomotopyAndCobordismDictionary~2a/C01 (small correction) — applied

Old: 9.2 (i) cited Sch17 Theorems 9.6–9.7 without saying they concern the Karoubi form, and applied
§6.8a's Verdier localization to a restriction. New: Sch17 Proposition 9.3 (2) (p. 78) identifies
the Karoubi form with GW^[n] on regular schemes. K₀(X) = G₀(X) ↠ G₀(U) makes restriction a Verdier
quotient (Bal01, proof of Theorem 1.6). Excision now cites SchemeKTheoryOperations §3.4.

Proposition 9.3 is checked at Sch17 lines 3942–3950 (printed p. 78). Its hypothesis K_i(X) = 0 for
i < 0 holds for regular Noetherian X (SchemeKTheoryOperations §5.2). The categorical excision of
supported perfect complexes is SchemeKTheoryOperations §3.4 on main ("Excision and affine support
models"); §4.2, cited before, is the K-theory statement built on it. §3.4 was added to the needs
line, the Dependencies and the contracts.

## RT-MotivicHomotopyAndCobordismDictionary~2a/C02 (small correction) — applied

Old (5.1): "Fas25 (Introduction) uses these sheaves for 𝔸^d ∖ 0." New: the same sentence, plus "its
§2 writes π_(i,j)^(A¹) for the sheaf of U ↦ [S^i ∧ 𝔾_m^∧j ∧ U₊, Y], which is π_(i+j,j)^(A¹) here".
Checked at Fas25 lines 164–166 (§2, Preliminaries). The Fas25 locator and `cited_for` in
`sources.toml` are extended.

## RT-MotivicHomotopyAndCobordismDictionary~2b/C01 (small correction) — applied

Old: Rob15 Corollary 5.9 was cited for the stable comparison in the 6.4 Check, the 10.1 Check and
"Not stated". New: in all three places, "Rob15 Theorem 4.29 (p. 95), applied to SH(S) in the
paragraph after Definition 5.10 (p. 101)". Corollary 5.9, the pointed unstable comparison, now
stands in the 3.2 Check. References and `sources.toml` are updated.

Checked at Rob15 lines 4372–4384 (Theorem 4.29, printed p. 95), 4642–4647 (Corollary 5.9) and
4661–4664 (the paragraph after Definition 5.10, both p. 101).

## RT-MotivicHomotopyAndCobordismDictionary~2b/N02 (format note) — applied

Old: 2.1 (iv) named `TauCeti.heightIdeal_hazewinkelIntegralFormalGroup` (stated for 0 < n) for
I(∞). New: `TauCeti.iSup_heightIdeal_hazewinkelIntegralFormalGroup`, which states ⨆ n, I_n = (p) ⊔
span(range v) (`TauCeti/RingTheory/FormalGroup/Hazewinkel/HeightIdeal.lean`, line 126, namespace
`TauCeti`). It is added to the 2.1 needs line and the Tau Ceti contract; the finite lemma stays
there.

## RT-MotivicHomotopyAndCobordismDictionary~2a/N01, RT-MotivicHomotopyAndCobordismDictionary~2b/N01 (format note) — not actionable in this package: the collision is settled at merge, by renumbering

The ids §E0.9, §E5:presentability.7 and §E5:presentability.8 are the next free ids of their layers
in EnhancedDerivedSheaves on main. The PresentableNCategories package uses the same ids for
different sections. Whichever of the two merges second renumbers its addition and its citations at
its port. No edit of this package decides which one that is.

## Checks run

- **Elaboration.** `lake env lean packages/MotivicHomotopyAndCobordismDictionary/Suggested.lean`
  from the content checkout gives one warning, `61:8: declaration uses 'sorry'`, and exit 0. No
  `TauCeti.*` object file was missing. `Suggested.lean` is unchanged this round: the new statement
  (v) is a route input, not a headline, and neither library has Witt groups of schemes.
- **`#check @`.** A scratch copy with
  `#check @TauCetiRoadmap.MotivicHomotopyAndCobordismDictionary.heightIdeal_eq_span_arakiCoeff`
  elaborates to `∀ {R} [CommRing R] {p} (hp : Nat.Prime p) (F : FormalGroup R) [F.IsComm] (n : ℕ),
  F.heightIdeal p n = Ideal.span (F.arakiCoeff hp '' Set.Iio n)`. This equals 2.1 (i); nothing
  changed.
- **Dependency check:**

      depcheck: 36 roadmaps, 141 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line. The new citations are of SchemeKTheoryOperations §3.4 and
  sections already cited; both suppliers are on main.
- **Scratch package gate** (README, `Suggested.lean` and `metadata.toml` in a scratch repository):
  every counter is 0, `OK`.
- **Citation resolver.** It lists only `MotivesAndAlgebraicCycles §4.21` (line 1491). That is this
  package's own supplier addition (`additions/big-DM-enhancement.md`), so the hit is expected.
- **Sources.** My first fetch of Bal01 by citation found no legal copy and wrote a
  `needs-references.toml` in scratch. The fetch from the author's page then succeeded, so I deleted
  that file: no text is missing.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.2 (i) | GeometryOfNumbersAndQuadraticArithmetic §6.8a | yes (main) | yes | `stableGWVerdierLocalization` for Poincaré–Verdier sequences; it says a Karoubi quotient needs its own K₀ comparison, which the new K₀ sentence supplies |
| 9.2 (i), (v) | SchemeKTheoryOperations §3.4 | yes (main) | yes | supported perfect objects are equivalent along maps that are isomorphisms infinitely near the support |
| 9.2 (i) | SchemeKTheoryOperations §4.2 | yes (main) | yes | elementary Nisnevich squares; supported 𝕂 sends them to homotopy pullbacks |
| 9.2 (ii), (v) | SchemeKTheoryOperations §5.2 | yes (main) | yes | NK_n(X) = 0 for regular Noetherian X, hence K(X) ≃ K(X × 𝔸¹) and K₀(R) ≅ K₀(R[t]) |
| 9.2 (ii), (iv) | GeometryOfNumbersAndQuadraticArithmetic §6.10.1 | yes (main) | yes | the triangle GW^[r] → K → GW^[r+1] for 2 invertible, Sch17 Theorem 6.1 |
| 9.2 (v) | GeometryOfNumbersAndQuadraticArithmetic §6.10.1 | yes (main) | yes, with Sch17 Proposition 6.3 for the indices | "GW is Schlichting's dg spectrum, whose negative groups are triangular Witt groups" |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.2 (v) | X = ∅ | W^m(∅) = 0 = W^m(∅ × 𝔸¹) | holds | — |
| 9.2 (v) | X = Spec 𝔽₃, m = 0 | W(𝔽₃) = ℤ/4; W(𝔽₃[t]) = ℤ/4 (Kar75 Corollary 3.10) | holds | — |
| 9.2 (v) | X = Spec k, m = 2 | skew-symmetric Witt group; alternating forms over k and over the PID k[t] have symplectic bases: 0 = 0 | holds | new Check |
| 9.2 (v) | X = Spec k, m = 1 | W^1(k) = 0; W^1(k[t]) is the cokernel of W(k(t)) → ⊕_p W(k[t]/p), which is 0 by Milnor's split exact sequence | holds | — |
| 9.2 (v) | 𝔾_m in place of 𝔸¹ | ∂_t⟨t⟩ = ⟨1⟩, of rank 1, so nonzero in W(k); ∂_t⟨a⟩ = 0 for a ∈ k^× | 𝔾_m-invariance fails, so 𝔸¹ is essential | new Check |
| 9.2 (v) | 1/2 dropped | Kar75 Theorem 3.6: W(F[x]) ≅ ℤ/2 ⊕ F ⊕ F ⊕ ⋯ for F perfect of characteristic 2 | the hypothesis is needed | none: W^m is defined only with 1/2 |
| 9.2 (v), indices | (m, i) = (0, −1), (1, −2) | Sch17 Proposition 6.3: GW^[n]_i = W^(n−i); n = −1 gives W^0 and W^1 | matches W^m = π_i GW^[m+i] | — |
| 9.2 (v), Mayer–Vietoris | five-lemma window at W^m(X) | take i = −2, so the neighbouring degrees −1 and −3 are negative too | every term is a Witt group | "part in negative degrees" |
| 9.2 (v), induction | X = U₁ ∪ ⋯ ∪ U_r affine | U = U₁ ∪ ⋯ ∪ U_(r−1), V = U_r; U ∩ V = ⋃ (U_i ∩ U_r), r − 1 affines by separatedness | the induction closes | — |
| 9.2 (ii) | Karoubi induction, step i = −1 → 0 | GW^[n+1]_0 onto from K₀ iso, GW^[n]_(−1) iso, K_(−1) = 0; iso once GW^[n]_0 is onto | holds | — |
| 9.2 (ii) | X = Spec k | K₀ = ℤ on both sides, W(k[t]) = W(k), so GW(k[t]) = GW(k) | holds | — |
| 9.2 (i), K₀ onto | 𝔾_m ⊂ 𝔸¹; 𝔸¹ ⊂ ℙ¹; vertex removed from the cone xy = z² | ℤ → ℤ onto; ℤ² → ℤ onto; for the cone K₀(X) = ℤ, while det of a ruling on U is the class of order 2 in Cl = ℤ/2 and is not hit | regularity is needed, and X in Sm_S has it | — |
| 9.2 (i), Karoubi form | Sch17 Proposition 9.3 (2) | needs K_i(X) = 0 for i < 0, true for regular Noetherian X | holds on every corner of a square in Sm_S | — |
| 5.1, Fasel's indices | π_(0,1), π_(1,1) of Fas25 | S⁰ ∧ 𝔾_m = S^(1,1); S¹ ∧ 𝔾_m = S^(2,1) | π_(i+j,j) here | — |
| 6.4, 10.1, Rob15 | Theorem 4.29 hypotheses | (P¹, ∞) symmetric, by the paragraph after Definition 5.10 | the theorem applies to SH(S) | — |
| 2.1 (iv) | v = t | ⨆ I_n = (p) ⊔ (t₁, t₂, …); the I_n increase (`FormalGroup.heightIdeal_mono`), so the iSup is the union I(∞) | holds | — |

## For the maintainer

- New owned statement: MotivicHomotopyAndCobordismDictionary 9.2 (v), homotopy invariance of
  triangular Witt groups of regular Noetherian separated schemes with 1/2. Other roadmaps that need
  it can cite it.
- No Lean name, layer id, section id or item label changed. The new item is appended as (v).
- New sources: Bal01 (author's page) and Kar75 (Numdam).
- Ownership against open pull requests was checked with `roadmaps grep`, which reads every open
  roadmap pull request at its head (the 38 listed ones among them), and in the board packages. No
  owner was found.
- The reviews' question on the orientations of DI13 Example 2.12 (pass a, "Questions for the
  author") and the human-reviewer sections need no change and were left alone.
