# FIX-PKG-RepresentationTheoryOfGroupsAndAlgebrasDictionary~2

Repair of the package review `REV-PKG-RepresentationTheoryOfGroupsAndAlgebrasDictionary` (review of
dc1b38f): one finding (F01, P2), five small corrections (C01–C05) and two format notes (N01, N02).
The review names its finding both F01 and R01 (in its tables); they are the same finding. Files
changed: `packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/README.md`, `Suggested.lean`
(module docstring and one declaration docstring only) and `sources.toml`. `metadata.toml`,
`design/plan.json`, `additions.json` and `additions/completed-path-algebra.md` are unchanged.

## F01 (P2) — applied

Old: §6.5 defined convolution and strong actions on `D(H)` for `H` of ind-finite type and, for
`G((t))`, pointed to "Raskin's D-modules … (RY24, §1.3, cited)"; RY24 §1.3 defines none of it.
New: §6.5 states the objects with Beraldo's locators: `D^*` of pro- and ind-pro-schemes, `D^*(G((t)))`,
its convolution, strong actions, invariants; RY24 §1.3 is cited only for the convolution functor
`D(H/K) ⊗ C^K → C`.

Evidence and what was done.

- The finding is right. RY24 §1.3 (RY24 lines 79–99) is a notation paragraph: it refers to
  [Ras15] for D-modules on infinite-dimensional spaces and to [Ber17], [Ras20b] for group actions,
  says that "action" means strong action, and records the convolution functor `D(G/K) ⊗ C^K → C`.
  It defines neither `D(G((t)))`, nor its product, nor a strong action, nor the three-step
  geometric convolution.
- Ownership. `roadmaps grep` for strong actions, D-modules on loop groups, ind-pro/placid schemes,
  `G((t))`-categories, Beraldo and Raskin (main and the open heads) finds only the norm-continuous
  strong actions of SmoothBanachRepresentations (another notion). GeometricRepresentationCategories,
  the roadmap the filed scope gives local geometric Langlands to, works with 1-categorical actions of
  the abstract group `G(ℂ((t)))` through pseudofunctors (its R1 and Conventions 5–6) and has no
  D-modules; the object does not belong in its layers. Layer 6 of this roadmap, which fixes the sheaf
  theories on prestacks, is the natural home, so the object is stated here, as the review's first
  repair asks, in §6.5 itself (no new section id).
- Source. Beraldo, *Loop group actions on categories and Whittaker invariants* (arXiv:1310.5127v2,
  Adv. Math. 322 (2017)), fetched through the sources service (open repository, certified) and
  recorded as `Ber17`. Locators checked in the extraction: §1.1 and §2.2.1 (strong action of an
  affine algebraic group = comodule for `(D(G), m^!)` = module for `(D(G), ⋆)`; Ber17 lines
  104–121, 490–494); §§3.1.1–3.1.3 (pro-schemes along affine smooth surjections, `D^*` as the limit
  along `π_*` and the colimit along `π^*`; lines 752–802); §3.1.2 (Lurie's exchange of limits along
  right adjoints and colimits; lines 774–786); §§3.3.2–3.3.3 (D-modules on ind-schemes of
  ind-finite type as the colimit along `ι_*`; ind-pro-schemes along finitely presented closed
  embeddings; lines 1065–1084); Lemma 3.4.2 and Lemma 3.4.3 (`G((t))` is an ind-pro-scheme;
  `D^*(G((t))) ≃ colim_r D(G((t))/G_r)` along `π^*`; lines 1141–1191); Lemma 3.4.5 (monoidal
  structure by `m_*` and `⊠`; lines 1194–1200); §4.1, §§4.1.1–4.1.2 (strong action of an ind-pro-group
  as a `(D^*(G), m_*)`-module; trivial action on `Vect` through `p_*`; `C^G = Hom_{D^*(G)}(Vect, C)`;
  lines 1210–1236); Theorem 4.2.4 (invariants = coinvariants for a pro-group with a Levi
  decomposition; line 1313); §4.3.4 (`Hom_{D^*(H)}(D^*(H)_S, C) ≃ C^S`; lines 1339–1344). Beraldo,
  *Tempered D-modules …* (`Ber21`, already in the manifest): Remark 2.5.3 (`Vect^{L(O)} ≃ D(pt/L)`;
  trivial pro-unipotent actions have `C^H = C`) and §2.5.4 (`D(Y)^H ≃ D(Y/H)`, oblv = pullback;
  Ber21 lines 648–653).
- The statement of the action of `D(Gr_G)^{G[[t]]}` on `C^{G[[t]]}`. No source read states it
  (RY24, Ber17, Ber21, FR25, AG15, GLC1, and Raskin's *Homological methods in semi-infinite
  contexts*, arXiv:2002.01395, and *W-algebras and Whittaker categories*, arXiv:1611.04937, which I
  fetched to look and do not cite). It is therefore written as a target of §6.5 ("Prove that …")
  with a route through the cited statements: `C^K = Hom_{D^*(H)}(D^*(H) ⊗_{D^*(K)} Vect, C)`, Ber17
  Theorem 4.2.4 for `K = G[[t]] = G ⋉ G_1`, Ber21 §2.5.4 for `D^*(H)^K = D(H/K)`, and the action by
  composition of the `D^*(H)`-linear endofunctors, `End = (D(H/K))^K`.
- The geometric convolution sentence was corrected on the way (adversarial pass, row 9 below): the
  descent of `F ⊠ M` along `H × X → H ×^K X` needs `M` to be `K`-equivariant, not `F`; this is also
  the form of RY24's functor (`C^K` in the second factor). `K`-equivariance of `F` is what makes
  `F ⋆ M` land in `C^K`, which the target now says.
- One Check added (homotopy invariants versus "objects with trivial action": `Vect^{G_1} = Vect`,
  `Vect^{G[[t]]} = D(pt/G)`, forgetful functor not fully faithful for `𝔾_m`). The three old Checks
  (`𝔾_a`, `𝔾_m`, finite `H`) concern ind-finite type and are unchanged, as the review predicted.
- Pattern: the other places that rely on the object were read. §6.2's last Check
  (`Shv(pt)^{G[[t]]} = Shv(pt/G)`) agrees with the new Check; §7.1 cites §6.5 for convolution on
  `Gr ×̃ Gr` (ind-finite type) and AG15 §12.2.1 for the monoidal structure, and needs no change. Scope
  and ownership now lists "D-modules on group ind-pro-schemes such as the loop group, convolution, and
  strong group actions with their invariants" for Layer 6; `[Ber17]` added to the References and to
  `sources.toml`; the RY24 manifest locator narrowed to the convolution functor; Ber21's locator and
  `cited_for` extended (Remark 2.5.3, §2.5.4; `6.5`).

## C01 (small correction) — applied

Old: "A definition that forgot the trace and used the regular character would give `n` in both
cases." New: "… used the regular character divided by `dim A` (the trace that gives `|G|/dim E` on a
group algebra) would give `n` in both cases; for `τ` the regular character itself, `n · trace`, the
Schur element is `1/n`." Values recomputed in the adversarial table (row 11).

## C02 (small correction) — applied differently

Old: "QuiverRepresentations §0.2" (no folder) in the Layer 5 opening (twice), scope and contracts,
and "Layer 0 (its section on the completed path algebra)" on the *Needs:* lines. New: every prose
citation reads `RepresentationTheory/QuiverRepresentations §0.2` (also the `Suggested.lean`
docstring of `completedPathAlgebra` and the manifest's `cited_for`); the six *Needs:*/Dependencies
citations read "Layer 0 (its section on the completed path algebra, which this roadmap adds)".

Why differently: the review conditions its request on "once the unit 0.2 stands in the supplier",
which happens only at the port. The worker's section check (`sections.check_overlay`, worker
`sections.py` lines 475–513) writes only this README into a clone of content main and applies no
supplier addition, so `RepresentationTheory/QuiverRepresentations §0.2` on a *Needs:* line is
reported `UNRESOLVED` and blocks (tested on a scratch copy with the §5.1 *Needs:* line in the id
form: `UNRESOLVED: …/README.md:999: QuiverRepresentations §0.2: not in the README`,
`sections: 1 finding(s)`); the layer-and-title form names the one section and keeps the edge
(depcheck counts it). The id form on the *Needs:* lines is for the port, when §0.2 is on main. The
worker's addition check (`additions.cited_ids`) accepts the folder-prefixed form
`Family/Widgets §1.3`; `package_problems` returns 0 problems.

## C03 (small correction) — applied

`Suggested.lean` module docstring, under "Not statable at the pins", gains one bullet: the clause
`corank f = dim_k 𝔪/𝔪²` of README §5.12 needs the Jacobian algebra of §5.3; neither library extends
`TauCeti.PathAlgebra.cyclicDerivative` continuously to `TauCeti.gradedCompletion`, which has no
topology of its own (Mathlib's coefficientwise topology on `PowerSeries` is a scoped instance only,
`Mathlib/RingTheory/PowerSeries/PiTopology.lean` line 76), and the closure of a two-sided ideal and
the cotangent space of the noncommutative quotient would need a long encoding. Checked at the pin:
`TauCeti/RingTheory/GradedAlgebra/Completion.lean` declares `gradedCompletion`,
`mem_gradedCompletion_iff`, `gradedComponentSeries`, `toGradedCompletion` and nothing topological.

## C04 (small correction) — applied

§6.2 *Needs:* "EnhancedDerivedSheaves E3.1 (limits of categories)" → "EnhancedDerivedSheaves E3.1
(Kan extensions); EnhancedDerivedSheaves E5:presentability.2 (limits of presentable categories)";
the Layer 6 Dependencies paragraph names both for §6.2. Headings on main: `### E3.1 Kan extensions
and finality` (line 1091), `### E5:presentability.2 Presentable categories, their limits and spectra`
(line 1646). Pattern: the supplier contract misdescribed E3.1 the same way ("limits and Kan
extensions of ∞-categories"); it now reads "Kan extensions and finality", and the
E5:presentability.1–3 entry adds "their limits".

## C05 (small correction) — applied

First Check of §6.5: `δ_e ⋆ F ≅ F ≅ F ⋆ δ_e` → `δ_1 ⋆ F ≅ F ≅ F ⋆ δ_1`, the unit the definition
names; `e` is the coefficient field of Layer 6. No other `δ_e` occurs in the README.

## N01 (format note) — applied

Fourteen paragraphs with lines over 105 characters rewrapped to 100 columns by a script that keeps
code spans whole and checks that the text, whitespace aside, is unchanged: the Layer guide of the
Summary, the Layer 5 opening (two paragraphs), §§5.4, 5.7 (route paragraph, two *Needs:* lines),
Layer 5 Dependencies, §7.3 *Needs:*, §§7.7, 7.8, Layer 7 Dependencies, the scope list item on path
algebras and the QuiverRepresentations contract. Two code spans that were already split across lines
(§2.1, `|SL₂(q)| = |PGL₂(q)| = q(q² − 1)`; §7.2, `(Eis_!, CT_*)`) were joined. Headings and the
indented display formula of §2.3 are untouched. The count of lines opening with a list or heading
marker is the same before and after (445).

## N02 (format note) — applied

Third Check of §1.6 kept as filed, with an added clause: "This Check tests little: on `A₁`, `S₃` and
`B₂` linking without the `⊗ sgn` clause gives the same partition (for `B₂`, `{1}`, `{sgn}` and
`{ρ, ε′, ε″}`), which is also stable under `⊗ sgn`." Computed in row 12 below.

## Adversarial pass on the new and changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1. §6.5 strong action, `H` of finite type | `H = 1`; `H` finite constant | `D(pt) = Vect_e`, every category a module; `D(H) = Vect_e^{⊕H}`, a module = an `H`-action | holds; agrees with the finite-group Check | none |
| 2. `D^*(Z)` of a pro-scheme | constant system `Z_r = Z`; `𝔸^∞ = lim 𝔸^n` | limit = `D(Z)`; `π^*` fully faithful along the projections, colimit of the `D(𝔸^n)` | holds | stated with Ber17 §§3.1.1–3.1.3 |
| 3. ind-finite type: colim along `ι_*` = limit along `ι^!` | `Gr_{𝔾_m}` (reduced: `ℤ`) | colim of `⊕_{abs(n)≤N} Vect_e` = `∏_ℤ Vect_e` = limit along restrictions (coproducts are products in presentable categories) | holds; `δ_m ⋆ δ_n = δ_{m+n}` Check unchanged | none |
| 4. `D^*(G((t))) = colim_r D(G((t))/G_r)` | `G = 1`; `G = 𝔾_a` | `G((t)) = pt`, `Vect_e`; `k((t))/t^r k[[t]]` an ind-finite-dimensional affine space for each `r` | holds | none |
| 5. convolution `m_*` on `D^*(H)` monoidal | `H` of ind-finite type | same category (row 3), same `m_*` | reduces to the first paragraph | none |
| 6. invariants `C^K = Hom_{D^*(K)}(Vect, C)` | `K = 1`; `K = G_1`, trivial action on `Vect`; `K = G[[t]]`, `G = 𝔾_m` | `C`; `Vect` (Ber21 Remark 2.5.3); `D(pt/𝔾_m)`, `End` of the constant sheaf `e[c]` while its pullback to the point has `End = e` | homotopy invariants differ from strict ones; wrong model excluded by the new Check | Check added |
| 7. convolution functor `D(H/K) ⊗ C^K → C` | `K = H`; `K = 1` | `D(pt) ⊗ C^H → C` is `oblv`; `D(H) ⊗ C → C` is the action | holds | cited to RY24 §1.3 only |
| 8. `D(Y)^K = D(Y/K)` | `K = G[[t]]`, `Y = pt` | `D(pt/G)`, the §6.2 Check | consistent with §6.2 | none |
| 9. geometric convolution needs `M` equivariant | `H = K = 𝔾_m`, `X = 𝔸¹` by scaling, `F = k`, `M = δ_1` | quotient map `(h, x) ↦ hx`; `k ⊠ δ_1` lives on `𝔾_m × {1}`, which is no preimage `{(h, x) : hx ∈ S}` | does not descend; the filed wording (equivariance on `F`) fails here | hypothesis moved to `M`; `F` equivariant only for landing in `C^K` |
| 10. action of `D(H/K)^K` on `C^K` (target) | `K = 1`; `K = H` finite type connected; `G = 𝔾_m`, `K = 𝔾_m[[t]]` | `D(H)` on `C`; `D(pt/H)` on `C^H`; `⊕_ℤ D(pt/𝔾_m)` with `δ_m ⋆ δ_n = δ_{m+n}` | consistent with §7.1 Checks; route inputs all cited | stated as a target with route |
| 11. C01, §1.1 Check | `M_n(K)` with `trace`, `trace/n`, `n·trace`; `K[G]` | dual bases `E_ji`, `n E_ji`, `n⁻¹ E_ji`; Schur elements `1`, `n`, `1/n` (= `c⁻¹ s` with `c = n`); regular/`abs(G)` = `δ_{g,1}` gives `abs(G)/dim E` | the corrected sentence holds | applied |
| 12. N02 clause | `A₁`, `S₃`, `B₂` without the `⊗ sgn` clause | `A₁`: `{1}`, `{sgn}`; `S₃`: `j(sgn_{⟨s⟩}) = ρ`, three singletons; `B₂`: `j(1_J) = 1`, `j(sgn_{⟨s⟩}) = ρ + ε′`, `j(sgn_{⟨t⟩}) = ρ + ε″`, `a(sgn) = 4 > 1`: `{1}`, `{sgn}`, `{ρ, ε′, ε″}` | same partitions as with the clause | clause added |
| 13. C03 docstring | pinned `Completion.lean`; Mathlib `PiTopology.lean` | no topology/closure declared in Tau Ceti; Mathlib topology is `scoped instance` (line 76) | sentence accurate | first draft said Mathlib has none; corrected before submission |
| 14. C04 headings | content main | E3.1 "Kan extensions and finality"; E5:presentability.2 "… their limits and spectra" | as the review says | applied |

## Checks

- **Elaboration.** `lake env lean packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/Suggested.lean`
  from the content checkout: exit 0, four warnings "declaration uses `sorry`" (lines 79, 182, 201,
  222), nothing else (about 4 s; the `TauCeti.*` oleans were present, no build needed).
- **`#check @` of all 12 declarations** in one scratch file (the Lean text minus its last `end`, the
  twelve `#check @` lines, `end`): every type elaborates and equals the worker's `signatures.md`, up
  to names printed shorter under the file's `open TauCeti PowerSeries` (`coeff` for
  `PowerSeries.coeff`, `pathAlgebra` for `TauCeti.pathAlgebra`, `A⟦X⟧` for `PowerSeries A`); the only
  change to the file is in docstrings (`git diff` shows no line of code changed), so no binder moved.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 118 roadmaps, 542 edges, 0 problem(s)`.
  No UPWARD, CYCLE or `moved:` line.
- **Section check** (`gate --sections`): `sections: citations of roadmaps not on main read against the
  head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610);
  QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)` and `sections: 0 finding(s) against
  f70084ad14e6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Full gate on a scratch copy** of README, `Suggested.lean`, `metadata.toml`: every count 0
  (`latex=0 tex=0 residue=0 readme-ids-missing=0 statement-hygiene=0 imports=0 depcheck=0 metadata=0 …`)
  except `git=1` ("not a git repository"), an artefact of the scratch copy.
- **Worker checks run locally**: `depgraph.sign_problems` 0; `additions.package_problems` 0.
- **`sources check`** on the manifest: `0 problem(s)`.
- **`roadmaps resolve`** (main 02a719e, 490 open heads): one lead, `QuiverRepresentations §0.2`, the
  package's own addition (`additions/completed-path-algebra.md`, id `0.2`, still free on main and at
  the open heads); no Lean name found nowhere.

## For the maintainer

- New source `Ber17` (Beraldo 2017, arXiv:1310.5127v2, certified). Raskin's arXiv:1611.04937 and
  arXiv:2002.01395 were fetched into scratch manifests only, read, and not cited; they are not in
  `sources.toml`.
- The review's "Questions for the author" (§6.1 Betti context provider; a locator for the product of
  families in §1.6) are not findings and were not acted on. Lus84 §4.2 is uncertified and was not
  read, so no locator was added to the §1.6 product bullet.
- No name other roadmaps cite changed. The §6.5 heading, id and the section's other statements stay.
- At the port, once §0.2 stands in RepresentationTheory/QuiverRepresentations, the six *Needs:* and
  Dependencies citations "Layer 0 (its section on the completed path algebra, which this roadmap
  adds)" can become `RepresentationTheory/QuiverRepresentations §0.2` (C02).
- Ownership against the open pull requests was checked with `roadmaps grep` (all open heads and main)
  for the objects of F01; no owner exists.

## Filed text

| filed section | where | status |
|---|---|---|
| Convolution of D-modules | §6.5 | corrected: F01. Filed: "for K ⊂ H and an H-space X, a K-equivariant object on H/K convolves with an object on X by external product, descent to H ×^K X and pushforward"; now an object `F` on `H/K` convolves with a `K`-equivariant `M` on `X` (the descent needs it), and `F ⋆ M` is `K`-equivariant when `F` is. The filed "group ind-scheme H of ind-finite type (an algebraic group, a loop group G((t)))" is carried with the loop group treated through `D^*` (it is not of ind-finite type, a plain slip of the filed text). Check 1: `δ_e` → `δ_1` (C05, notation slip). Checks 2–3 same (Check 3 locator §1.7, as before). |
| Lusztig family of Weyl-group representations | §1.6 | Check 3 kept as filed, with a clause saying what it tests (N02). |
| Corank of a potential | §5.12 | README unchanged; the `Suggested.lean` docstring now names the `𝔪/𝔪²` clause as not statable (C03). |

## Beyond the filed text

- §6.5: the definitions of pro-schemes, ind-pro-schemes, `D^*`, `D^*(G((t)))`, the convolution on
  `D^*(H)`, strong actions of group ind-pro-schemes and invariants (Ber17, Ber21); the target that
  `D(H/K)^K` is monoidal and acts on `C^K`, with its route; the Check on invariants.
- §6.2 *Needs:* and Layer 6 Dependencies: EnhancedDerivedSheaves E5:presentability.2 (C04).
