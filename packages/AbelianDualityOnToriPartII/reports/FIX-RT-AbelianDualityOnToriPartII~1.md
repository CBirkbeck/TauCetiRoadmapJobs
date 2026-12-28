# FIX-RT-AbelianDualityOnToriPartII~1: repair of red-team round 1 (passes a and b)

## Findings

Neither review raises a finding: RT-AbelianDualityOnToriPartII~1a lists none (verdict accepted, three small
corrections C01–C03 and three format notes N01–N03), and RT-AbelianDualityOnToriPartII~1b lists none
("## Findings: None", verdict accepted, two small corrections C01–C02, four format notes N01–N04 and one
question for the author). So this report has no finding section. The corrections and notes are settled
below: each one I did not apply has a section of its own.

## Small corrections and format notes applied

- **RT-AbelianDualityOnToriPartII~1a/C01** (3.8 rests on 2.6). True. Route (a) of 3.8 uses 2.6(a) ("equal to
  `p·a` on `𝔾_m`") and 2.6(b)(4), (6). The needs line of 3.8 was "§§1.2, 2.4, 2.5 and 3.7" and is now
  "§§1.2, 2.4, 2.5, 2.6 and 3.7". The Layer 3 Dependencies sentence "3.8 uses 1.2, 2.4, 2.5, 3.7, …" now has
  2.6 in it. No cycle: 2.6 needs only §§1.1 and 2.4.
- **RT-AbelianDualityOnToriPartII~1b/C01** (why `π` is the same map at both ends). True. For a unit
  `p`-basis `t`, `π(Σ_(i<p) c_i^p t^i) = c_0` (CrystalsAndSyntomicWindowsPartII 1.2(a), and 1.1(b) here).
  `c_i^p t^i` has only exponents `≡ i mod p` for `t = T` and `≡ −i mod p` for `t = T⁻¹`. So with either basis,
  `c_0^p` is the part of `b` whose exponents are divisible by `p`, over every perfect coefficient field.
  The sentence after 0.11(d) used to say "since the coefficients lie in `𝔽_p`, where the `p`-th root is
  the identity". It now says "for either basis `(πb)^p` is the part of `b` whose exponents are divisible by
  `p`; over `𝔽_p`, where the `p`-th root is the identity, this gives `(πb)[j] = b[pj]`".
  No other place in the README, the Lean file or the unit gives that reason (grep for "root is the
  identity", "same map", "constant-root"). The formula `(πb)[j] = b[pj]^(1/p)` over `k` in 1.3 agrees with
  the corrected sentence.
- **RT-AbelianDualityOnToriPartII~1a/C03** (the filed Addition's two pointers). True. The filed Addition
  names EtaleCohomologyFoundations §F.2.5 and AutomorphicLFunctionsAndLocalFactors §AL.0.6.1, and neither
  name appeared anywhere in the package. I read both sections on main (`0be56735d`):
  - §F.2.5 defines `RΓ_c(X, K) = RΓ(Spec k, Ra_!K)` with the lower shriek of §0.8, which takes étale
    `Λ`-module sheaves with torsion cohomology for any `Λ`. So the `𝔽_p`-sheaf `O` on `U_p` is in its
    domain.
  - §AL.0.6.1 defines the residue characters `ψ_v(a) = ψ₀(Tr res_v(aω))` on the completion-valued
    adeles of `𝔽_q(X)` and their global product formula.

  I put the pointers in 0.13, as a paragraph after its route and outside the needs line, and not in the unit.
  0.13 is where this roadmap reads the unit on the torus. A unit that names later roadmaps in
  SchemeAndStackFoundations would also add prose citations to a base roadmap. The paragraph says:
  - the group of (a) is formed with the completions;
  - §F.2.5's group here is `H¹(ℙ¹, j_!O) = (O^h_0 × O^h_∞)/𝔽_p ≅ (K^h_0 × K^h_∞)/ι(G_p)`, a proper subgroup
    (computed in the pass below);
  - the pairing of (b) is not the adelic residue character of §AL.0.6.1.
- **RT-AbelianDualityOnToriPartII~1a/N02, RT-AbelianDualityOnToriPartII~1b/N01** (the needs line of 3.10
  holds a remark). Applied. The line read "nothing beyond the libraries: this section compares, and no
  statement or route depends on it" and now reads "nothing beyond the libraries.". The Status line above it
  already says "Comparison only; no statement of this roadmap is derived from these texts".
- **RT-AbelianDualityOnToriPartII~1b/N02** (supplier clauses used only by Checks). True; I read both
  clauses:
  - AbelianDualityOnTori §3.11(a) ends "Moreover `n·cup_n(x) = 0`" (Part I's package README on the board,
    commit `25d1ab59e`).
  - AbelianDualityAndLifting §3.5(a) gives `V_c ∘ F_c = [pⁿ]_G` for smooth `G` (its design on the board,
    commit `8ba366e96`).

  In the Layer 3 Dependencies, 3.8 now ends with "and AbelianDualityAndLifting §3.5(a) (for a Check only)".
  For 3.9, "AbelianDualityOnTori §3.11(a) (for a Check only)" comes after its list of AbelianDualityOnTori
  ids. The needs lines name these roadmaps without ids, as before, so they need no change.
- **RT-AbelianDualityOnToriPartII~1b/N03** (the year of Suzuki's article). Applied. In `sources.toml`,
  `Suz20` had `year = 2018` and now has `year = 2020`. That is the year of Nagoya Math. J. 240, which the
  entry's `venue` and the README's reference give.
- **RT-AbelianDualityOnToriPartII~1a/C02, RT-AbelianDualityOnToriPartII~1b/C02** (other open texts add a
  §3.9 to SchemeAndStackFoundations). This is a remark and needs no edit. Layer 3 on main ends at §3.8, so
  3.9 is the id the rules for additions give, and `additions.json` keeps it. Whichever addition merges
  second renumbers its unit and its citations. The worker does that at the port.

## RT-AbelianDualityOnToriPartII~1a/N01 (note) — not applied: its condition does not hold

The note asks for ids on the needs lines "when those roadmaps have folders in the roadmap repository". They
do not. `roadmaps list` (index of 2026-12-28) has no content pull request for AbelianDualityOnTori,
CrystalsAndSyntomicWindows, its Parts II and VI, AbelianDualityAndLifting, its Part II, or
NeronModelsAndHeights. `scratch/citations.md` reports each one "found nowhere" on main or at an open head.
While they are board-only, a signed id on a needs line makes the section check report the name as an
unknown roadmap (UNRESOLVED). The README's Conventions ("The family's suppliers") give the form used now:
roadmap names on the needs lines and signed ids in each layer's Dependencies. The note itself says those
ids are complete and correct.

## RT-AbelianDualityOnToriPartII~1a/N03 (note) — not actionable in this package: a board addition is the unit alone

The note asks for an entry for Tate 1968 in SchemeAndStackFoundations' References, and for a consumer line
there. On the board, `additions/<slug>.md` holds only the unit, and the worker refuses any other line in the
supplier's folder. List lines are added when the unit is written into `TauCetiRoadmap/SchemeAndStackFoundations/`
at the port, as the note says. The unit already cites Tate with the locators this README gives (Section 3,
Theorem 3 and its Corollary, p. 155; Section 4, Theorem 5 and its Corollary, pp. 158–159).

## RT-AbelianDualityOnToriPartII~1b/N04 (note) — disputed

The note offers stating the grid lemma 3.7(a) in `Suggested.lean`, and leaves the choice to the author.
3.7(a) is a lemma about two connecting maps in a grid of short exact sequences of cochain complexes. It is
not one of the headline theorems: the Summary's four headlines are 0.11, 1.2(d)–(e), 3.12(a) with 3.8, and
3.9 with 3.12(b). The acceptance test states headline theorems only, and the brief excludes API lemmas and
intermediate statements from it. So the file stays as it is, and 3.7(a) stays a README target with its sign
Check.

## The question of RT-AbelianDualityOnToriPartII~1b ("is `Y` smooth a standing hypothesis?")

The answer: `Y` is smooth wherever its Verschiebung enters. AbelianDualityAndLifting §3.5(a) constructs
`V_c` only when `G` is smooth, and the Setting already said "`X` being smooth" before `V = c.versch` for `X`.
In the formal library, `Cart.versch` is a total definition. In Duality.lean, `c.versch` elaborates in
`watch_both` with no smoothness instance in scope (OAI26lib line 115). The identity `Cart.fr_comp_versch`
(`V ∘ F = p`) is applied only after `dual.left.smooth` and `dual.right.smooth` (lines 132–135).

The Setting of Layers 2 and 3 used to read "with `F : Y → Y′` and `V : Y′ → Y`". It now reads "with
`F : Y → Y′` and, for `Y` smooth, `V : Y′ → Y`; the statements that use `V` on `Y` or its tangent map `J`
(2.4(b), and `cLaw` wherever it occurs) take `Y` smooth, as it is in every dual pair". This narrows nothing
that a statement uses without the Verschiebung of `Y`. The V-watch of 3.8(d) (route: 2.4(a), the kernel of
`u`, `loomV` with `pcLaw`) uses neither `J` nor `V_Y`, and so stays as stated. Every consumer of 2.4(b), 2.5
and 3.8(a)–(c) (3.9, 3.12) has `(Y, X, [B^t])` or `(X, Y, [B])` a dual pair of abelian schemes.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.11: `π` is the same for the bases `T` and `T⁻¹` | `𝔽_4 = 𝔽_2(β)`, `b = βT²`; `𝔽_p`, `b = T^p + T`; `𝔽_2`, `b = T⁻¹` | `βT² = (β²T)²·T⁰` for both bases, so `π b = β²T`, and `(πb)² = β⁴T² = βT²`, the even part. `T^p + T`: with `T` the term `T = 1^p·T¹` is dropped; with `T⁻¹`, `T = T^p·(T⁻¹)^(p−1)` is dropped too; `π b = T`, `(πb)[1] = b[p] = 1`. `T⁻¹` has an odd exponent, so `π T⁻¹ = 0` (as the Check *A residue* uses) | the corrected reason holds over every perfect field; the old one does not | sentence corrected |
| 3.8 needs 2.6 | order of sections | 2.6 needs §§1.1 and 2.4; 3.8 is later; the section check gives 0 findings | no cycle | needs line, Dependencies |
| 3.8 Check *Composites* through AbelianDualityAndLifting §3.5(a) | `𝔾_a` over `𝔽_p`; an elliptic curve | `[p] = 0` on `𝔾_a`, `F` an epimorphism, so `V = 0` and `V ∘ F = 0 = p`; `deg(V ∘ F) = p·p = deg [p]` | the clause states what the Check uses (`n = 1`, smooth `G`) | Dependencies |
| 3.9 Check *Calibration* through AbelianDualityOnTori §3.11(a) | `u = (T, 1)`, `n = 2` | `ord_0 T + ord_∞ 1 = 1`, so `tr(cup_2(endPair(T, 1))) = 1/2`, and `2·cup_2(…) = 0` by 3.11(a): an element of order exactly `2` with value `1/2`, which is what richness at `n = 2` asks | consistent | Dependencies |
| 0.13: `H¹(ℙ¹, j_!O) = (O^h_0 × O^h_∞)/𝔽_p` | the sequence `0 → j_!O → O → i_*i^*O → 0` on `ℙ¹_ét`, `i : {0, ∞} → ℙ¹` | `H⁰(j_!O) = 0` (a function on the integral `U_p` with closed support in `ℙ¹` is `0`); `Γ(ℙ¹, O) = 𝔽_p`; `H⁰(i^*O)` is the Galois invariants of `O^sh` at each point, which is `O^h`; `H^q(i^*O) = 0` for `q ≥ 1`, since `O^sh = colim O^h ⊗ 𝔽_(p^n)` is a colimit of induced modules for `ℤ/n`; `H¹(ℙ¹, O) = 0` | `0 → 𝔽_p → O^h_0 × O^h_∞ → H¹(j_!O) → 0` | paragraph added |
| 0.13: `(O^h_0 × O^h_∞)/𝔽_p ≅ (K^h_0 × K^h_∞)/ι(G_p)` | kernel and cokernel of the natural map | kernel: the `z ∈ G_p` regular at `0` and at `∞`, which is `𝔽_p`; onto: subtract `ι(w_0 + w_∞)`, where `w_0 ∈ T⁻¹𝔽_p[T⁻¹]` is the principal part at `0` (regular at `∞`) and `w_∞ ∈ T𝔽_p[T]` the one at `∞` (regular at `0`) | isomorphism | paragraph added |
| 0.13: a proper subgroup of `(L_p × L_p)/ι(G_p)` | countability | injective, since `(K^h × K^h) ∩ ι(G_p) = ι(G_p)`; `K^h_v` is algebraic over `𝔽_p(T)`, hence countable; the target is `≅ 𝔽_p^ℤ` by 0.11(a), uncountable | proper | paragraph added |
| 0.13: §F.2.5 applies to `O` | §0.8's domain | étale `Λ`-modules with torsion cohomology, any `Λ`; `O_(U_p)` is an `𝔽_p`-module sheaf; `U_p → Spec 𝔽_p` is separated of finite type, with compactification `ℙ¹`, so `RΓ_c = RΓ(ℙ¹, j_!O)` by lowerShriekIso | in domain | none |
| 0.13: not the residue character of §AL.0.6.1 | `ω = z·dT/T` | §AL.0.6.1's `ψ_v` are characters of the full adeles for one fixed `ω`, with `∏ψ_v = 1` on `K`; (b) is an `𝔽_p`-bilinear pairing of the two-end quotient with `G_p`, with `ω` varying with `z` | different objects | paragraph added |
| Setting: `V : Y′ → Y` for `Y` smooth | `Y = 𝔾_a`; an abelian scheme; a non-smooth `Y` (e.g. `α_p`) | `𝔾_a` smooth: `V = 0`; abelian scheme: `V` exists (AbelianDualityAndLifting §3.5(a)); `α_p` is not smooth, and §3.5(a) gives no `V`. 3.8(d)'s route uses no `J` or `V_Y` | the clause excludes only uses that §3.5(a) does not provide | sentence |
| 3.10 needs line | the section check | no NO-NEEDS line; 0 findings | holds | needs line |
| `Suz20` year | the venue string, the README reference | Nagoya Math. J. 240 (2020) in both; doi `10.1017/nmj.2018.46` kept | consistent | `year = 2020` |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 (sentence after (d)) | CrystalsAndSyntomicWindowsPartII §1.2(a) | board design, heading line 220 | yes | `π x = c_0` for `x = Σ_(i<p) c_i^p t^i`; citation unchanged |
| 0.13 (new paragraph, prose) | EtaleCohomologyFoundations §F.2.5 | main `0be56735d`, line 983 | yes | `RΓ_c = RΓ(Spec k, Ra_!)`, computed through a compactification; compared only, not a need |
| 0.13 (new paragraph, prose) | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | main, line 423 | yes | adelic residue characters and the product formula; compared only, not a need |
| 0.13 (new paragraph, prose) | SchemeAndStackFoundations §3.9 (the unit of this package) | `additions/completed-compact-cohomology-residue-duality.md` | yes | its third Check: with henselisations the quotient is a proper subgroup |
| 3.8 (Dependencies) | AbelianDualityAndLifting §3.5(a) | board design (`8ba366e96`), §3.5 clause (a) | yes | `V_c ∘ F_c = [pⁿ]_G` for smooth `G`; Check only |
| 3.9 (Dependencies) | AbelianDualityOnTori §3.11(a) | Part I package (`25d1ab59e`), §3.11 clause (a) | yes | "Moreover `n·cup_n(x) = 0`"; Check only |
| Setting of Layers 2 and 3 | AbelianDualityAndLifting §3.5(a) | board design, §3.5 clause (a) | yes | the Verschiebung exists for smooth `G`; citation was there already for `X` |

## Checks

- `Suggested.lean`: unchanged. `lake env lean packages/AbelianDualityOnToriPartII/Suggested.lean`, run from
  the content checkout, exits 0 with six warnings "declaration uses `sorry`" (lines 76, 82, 88, 95, 114, 121)
  and nothing else. Its imports have built object files. The file is unchanged, so its ten elaborated types
  are those of `scratch/signatures.md`; no binder was lost, and no `#check` pass was needed again.
- Dependency check:

      depcheck: 170 roadmaps, 1055 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
      sections: 0 finding(s) against 0be56735d809 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `design/plan.json`, `additions.json`, the unit and `metadata.toml`: unchanged. No `gaps` entry turned out
  to be stated already.
- Ownership: no construction was added. The 0.13 paragraph only compares with two sections of roadmaps on
  main.

## For the maintainer

- No name that another roadmap cites changed. No section id changed. No Lean declaration changed.
- The SchemeAndStackFoundations §3.9 id is shared with three open pull requests and three other board
  packages. Whichever merges second renumbers its addition and its citations (here: 0.13, the paragraph after
  1.2(e), the Conventions, the Dependencies of Layer 0, the contracts and the References).
- The "For the human reviewers" sections (licence classes, the scope of the filed site convention,
  board-only suppliers) changed nothing.

## Beyond the filed text

- 0.13: the computation of the étale compact-support group of the torus as `(O^h_0 × O^h_∞)/𝔽_p ≅
  (K^h_0 × K^h_∞)/ι(G_p)`. The filed Addition asserts the henselian description without a derivation.
- Setting of Layers 2 and 3: the clause that the uses of `V` on `Y` and of `J` take `Y` smooth.
- 0.11: the corrected reason why `π` agrees at the two ends (0.11 is itself an addition of the package).

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §2, the Addition (its sentence on §AL.0.6.1 and §F.2.5) | 0.13, new paragraph after the route; the unit's closing sentence keeps the two contrasts as mathematics | moved: the two filed pointers, missing from the package, are carried as filed, by name and section (RT-AbelianDualityOnToriPartII~1a/C03) |
| Setting of §§4–8 ("`d : Y′ → Y` likewise") | Setting of Layers 2 and 3 | reworded: the Verschiebung of `Y` is named for `Y` smooth, as for `X`, the form AbelianDualityAndLifting §3.5(a) gives it |
| §8 (needs) | 3.8, needs line and Dependencies | same statement; §2.6 and a Check-only clause added to the needs |
| §9 (Checks' supplier) | 3.9, Dependencies | same statement; a Check-only clause added |
| §10 (needs) | 3.10, needs line | same statement; the remark left the needs line (the Status line keeps it) |
