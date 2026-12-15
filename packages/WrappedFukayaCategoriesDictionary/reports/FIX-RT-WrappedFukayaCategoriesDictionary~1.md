# FIX-RT-WrappedFukayaCategoriesDictionary~1

This round repairs the two red-team reviews of the package at head 84a1a5b:
- `RT-WrappedFukayaCategoriesDictionary~1a`: one finding (F01, P2), three small corrections
  (C01–C03) and one format note (N01);
- `RT-WrappedFukayaCategoriesDictionary~1b`: three findings (F01–F03, all P2), two small
  corrections (C01–C02) and two format notes (N01–N02).

I settled each item on the mathematics, against the cited sources and the supplier roadmaps on main.

Files changed:
- `packages/WrappedFukayaCategoriesDictionary/README.md`
- `packages/WrappedFukayaCategoriesDictionary/Suggested.lean` (module docstring only)
- `packages/WrappedFukayaCategoriesDictionary/additions/cat-valued-sheafification.md`
- `packages/WrappedFukayaCategoriesDictionary/sources.toml` (new source HTT; three locator or
  cited-for edits)

`metadata.toml`, `design/plan.json` (its `gaps` list), `additions.json` and
`additions/ainfinity-two-entry-functors.md` are unchanged. The id and title of E2.10 are unchanged.

## RT-WrappedFukayaCategoriesDictionary~1a/F01, RT-WrappedFukayaCategoriesDictionary~1b/F02 (P2) — applied differently

E2.10 no longer claims that sheaves of spaces on a manifold are hypercomplete, and
*catInftySheaf_stalkwise* is dropped. It now provides presentability of `Cat∞` and of
`Fun(Cᵒᵖ, Cat∞)` (HTT A.3.7.6 on GeneralizedCohomology §G2.11's model; HTT 5.5.3.6), the stalk ⊣
skyscraper adjunction, and a route for the unit on stalks. The README contract and the §10.1 Check
follow, and HTT is added.

### Evidence

- **Both findings hold.**
  - NS20 Remark 6.1 (NS20 lines 1144–1146) says only that `Cat` embeds in simplicial spaces, so
    that a morphism of sheaves is an isomorphism when it is one on stalks. It does not mention
    hypercompleteness.
  - EDS §E2.7 on main defines the hypercomplete subcategory and says nothing about manifolds.
  - EDS §E0.8 defines presentability and compact objects, and proves presentability only for
    space-valued presheaves. Neither it nor §E0.5 says that `Cat∞` is presentable or that `Δⁿ` is
    compact in it. So the old route's "once `Fun(Cᵒᵖ, Cat∞)` is presentable" and "`Δⁿ` is compact
    (E0.8)" had no supplier.
  - The unit on stalks had no argument (this is also a/C03).
- **Why the stalk criterion was dropped rather than made conditional** (a/F01's repair, b/F02 (b)).
  - The conditional criterion still needs `core Fun(Δ¹, −)` to commute with filtered colimits in
    `Cat∞`, that is, `Δ¹` to be `ω`-compact there.
  - No section on main states this. HTT has no numbered statement of it: Proposition 5.4.1.2 is for
    uncountable `κ` only.
  - It also needs that a stalkwise equivalence of sheaves of spaces is ∞-connective, which no
    section on main states.
  - No target of this roadmap uses the criterion. §10.1 defines `μsh` by sheafification alone, and
    §10.3 takes stalks of `μsh`, which needs only the stalk functor and the unit on stalks. The
    contract now says so in its last sentence.
- **Why not the levelwise complete-Segal construction** (b/F02 (a)). It needs the comparison of
  `Cat∞` with complete Segal spaces, and that the levelwise sheafification of a complete Segal
  presheaf is the `Cat∞`-sheafification. I found neither on main.
- **The route now in E2.10.**
  1. *Presentability.* GeneralizedCohomology §G2.11 gives the marked categorical model, a
     combinatorial simplicial model category whose fibrant-cofibrant coherent nerve is `Cat∞`.
     HTT Proposition A.3.7.6 (HTT line 42342, printed p. 911), (2) ⇒ (1), makes it presentable.
     HTT Proposition 5.5.3.6 (HTT line 21995, printed p. 467) gives `Fun(K, C)`.
  2. *Detection.* A functor is an equivalence when it is one on `core` and on `core Fun(Δ¹, −)`.
     The second map lies over the product of the first with itself, its fibre over `(a, b)` is the
     mapping space, and E0.2's criterion applies.
  3. *Sheafification.* With `D ∈ {Δ[0], Δ[1]}`, the sheaves are the objects local for a small set
     of maps `S ⊗ D → h_U ⊗ D`. Then *accessibleLocalization* (§E3.2) gives sheafification.
  4. *Stalks and skyscrapers.* The stalk is restriction followed by a colimit, so it is left
     adjoint to the constant diagram followed by pointwise right Kan extension (§§E0.4, E3.1). Its
     value is `D` on `U ∋ x` (the comma category has the initial object `U`) and `Δ[0]` otherwise
     (the comma category is empty).
  5. *Skyscrapers are sheaves.* The covering opens containing `x` form a nonempty poset with binary
     meets, which is weakly contractible.
  6. *The unit on stalks.* The equivalences
     `Map(F^sh_x, D) ≃ Map(F^sh, x_*D) ≃ Map(F, x_*D) ≃ Map(F_x, D)` use *localization_mapEquiv*
     (§E3.2) and then Yoneda (§E0.5). This settles a/C03.
- **NS20 citation** (b/F02 (c)). In the README it now supports only the sentence it states: stalks
  in `Pr^L` do not detect equivalences, which is why NS20 sheafify in `Cat∞` (§10.1, last Check).
  The `sources.toml` cited-for line of NS20 says the same.
- **No cycle.** EnhancedDerivedSheaves on main already cites GeneralizedCohomology §G2.11, and
  GeneralizedCohomology names EnhancedDerivedSheaves only under Downstream consumers.

## RT-WrappedFukayaCategoriesDictionary~1b/F01 (P2) — applied

The §3.3 Prove bullet changed. "For one hypersurface, the condition is that of §3.1 up to the sign
of `I₁`" → "up to a locally constant sign": `dI₁(C)` has constant sign on each component of `∂X`,
and `εI₁|_(∂X)` is `α`-defining, so `∂X` is sectorial exactly when `X` is a sector (GPS24a
Example 12.5). There is a new `T*[0, 1]` Check. The same pattern in the §3.1 Check is fixed.

### Evidence

- **The counterexample holds.** On `T*[0, 1]` with `ω = dp ∧ dq` and `I₁ = p`:
  - at `q = 0`, the inward normal is `∂_q`, `ω(∂_q, −∂_p) = 1`, so `C = −∂_p` and `dp(C) = −1`;
  - at `q = 1`, the inward normal is `−∂_q`, `ω(−∂_q, ∂_p) = 1`, so `C = +∂_p` and `dp(C) = +1`.

  So neither `p` nor `−p` is a defining function on all of `∂X`. With `ε = −1` near `q = 0` and
  `ε = +1` near `q = 1`, `εp` is the lift of the outward field, and it is a `1`-defining function.
- **The new statement holds in general.**
  - `dI₁|_C` does not vanish on `∂X`, and `C` is oriented continuously, by the inward normal.
  - So the sign of `dI₁(C)` is locally constant, hence constant on each component.
  - `Z(εI₁) = αεI₁` holds where `ε` is locally constant, and `d(εI₁)(C) > 0`.
- **Sources.** GPS24a Definition 12.2 (GPS24a line 4598) and Example 12.5 (GPS24a line 4617). The
  GPS24a locator in `sources.toml` now lists Example 12.5.
- **Pattern.** The §3.1 second Check ended with "fixes `I` only up to sign". It now says "up to a
  sign on each component of `∂Q`", and records that the lift of `∂_q` is `p`, which is a defining
  function near `q = 1` and not near `q = 0`. GPS20 Example 2.7 (GPS20 lines 470–472) says only
  "transverse", which is where the global-sign reading came from. No other sentence of the README
  says "up to sign" of a defining function.

## RT-WrappedFukayaCategoriesDictionary~1b/F03 (P2) — applied

§3.1: the open-sector definition is rewritten in the roadmap's own order. It says first what
sectors fill out, then the data, then the condition with named `A` and `K`. §6.6: the handle
description now opens with the characterisation of `D_p`, then fixes `ℓ`, states transversality and
a nondegenerate local minimum, and says that neither `ℓ` nor the handle matters.

### Evidence

- I compared each new passage with its source window by its longest shared run of words:
  - §3.1 against GPS20 lines 470–490 (Remark 2.8 is at GPS20 lines 475–482): longest shared run
    4 words, "an exact symplectic manifold";
  - §6.6 against GPS24a lines 2560–2590 (§5.3 after Figure 9 is at GPS24a lines 2570–2579): the
    longest shared run is the handle-index phrase around the formulas `(ℓ, ℓ)` and
    `(ℓ + 1, ℓ + 1)`. There is no run of prose words.
- **The mathematics is unchanged.**
  - An index-`0` critical point of a Morse function is a nondegenerate local minimum.
  - "Agrees, off some compact set, with the conical set swept out by a compact `K ⊆ ∂∞X`" is the
    source's "outside a compact set, the cone over a compact subset".
  - The examples sentence is unchanged.

## RT-WrappedFukayaCategoriesDictionary~1a/N01 (format note) — disputed

The note asks for **Checks** before `*Needs:*` in both additions. The brief asks for a unit in the
form of the last unit of the supplier's layer, and both last units put `*Needs:*` first:
- EnhancedDerivedSheaves E2.9, the last unit of Layer E2 (README on main, from line 2627): Provide,
  then `*Needs:*` at line 2633, then **Checks.** at line 2635;
- DGAInfinity §2.4, the last unit of Layer 2: `*Needs:*` at line 697, then **Checks** at line 699.

In DGAInfinity Layer 2 every unit puts `*Needs:*` first: §2.1 (lines 580 and 583) and §2.2
(lines 618 and 620); §2.3 has no Checks. So the note is mistaken for the A∞ addition. In
EnhancedDerivedSheaves Layer E2, §§E2.1–E2.8 put **Checks** first, but E2.9, the last unit, does
not. Both additions follow the last unit, so I left the order unchanged. The port can choose
either order for E2.10.

## Small corrections and format notes applied

- **a/C01.** `TauCeti.isLiouvilleCompletion_closedBall` → `TauCeti.SymplecticForm.isLiouvilleCompletion_closedBall`
  in the §1.1 Check, the §1.1 *Needs* line and the Tau Ceti contract. The contract now says it holds
  for a symplectic form on a real vector space and a positive radius.
- **a/C02.** Downstream consumers: "roadmaps that consume it" → "research roadmaps that would
  consume it; no roadmap of the repository states them". Each "consumes" → "would consume". In
  Scope: "would own them", and "one of the research roadmaps named under Downstream consumers".
  `roadmaps grep 'WrappedFukayaCategoriesDictionary' --readme-only` finds no match on main or at any
  open head.
- **a/C03.** Covered by the F02 repair (step 6 of the route).
- **b/C01.** The `Suggested.lean` docstring for "mostly Lagrangian" now gives the actual reason.
  - The predicate quantifies over an auxiliary manifold with a smooth map, and over a Lagrangian
    submanifold of an open complement.
  - The pins do not give a subset its induced manifold structure. Mathlib has `IsSmoothEmbedding`
    and `IsImmersion` only. Tau Ceti's `SmoothEmbedding` is an embedding of a separate manifold.
    `IsMAnalyticSubmanifold` and `IsAnalyticSubmanifold` are subset predicates with no induced
    structure.
  - So the predicate would be a long ad hoc existential encoding.
- **b/C02.** §2.1: "The first statement below holds for every metric; the second and third use
  that" → "The first three statements below hold for every metric; the last two use that". This
  matches the five Prove bullets, of which only the last two use hyperbolicity.
- **b/N01.** The §5.4 locator now adds "and after Definition 3.5" and "Lemma A.1, which displays
  the extension". The CKNS locator in `sources.toml` reads "§3 before and after Definition 3.5".
- **b/N02.** §1.3 *Needs* adds "§3.1 only for the sectors named in the first sentence". §3.3
  *Needs* adds "§6.8 only for the remark on the wrapped category of a sector with corners".

## Checks run

- **Elaboration.** `lake env lean` on `packages/WrappedFukayaCategoriesDictionary/Suggested.lean`,
  from the content checkout, gives five warnings, all `declaration uses sorry`, at lines 122, 134,
  151, 197 and 210. There are no errors and no other messages. Disk had 27 GB free.
- **`#check @name`** for each of the 9 declarations, in a scratch copy of the file, elaborated
  once: `liouvilleSkeleton`, `IsWeinstein`, `IsWeinstein.skeleton_eq`,
  `IsWeinstein.exists_isotropic_immersion`, `IsWeinstein.isClosed_subcritical`, `inertiaForm`,
  `inertiaIndex`, `inertiaIndex_eq_signature_lerayForm`, `inertiaIndex_modEq`.
  - Every elaborated type is unchanged from `signatures.md` and agrees with its README statement.
  - `IsWeinstein` has no `FiniteDimensional` binder, which its fields do not use.
  - The three Weinstein theorems carry `[FiniteDimensional ℝ E]`, `[T2Space M]` and
    `[I.Boundaryless]`. The last two also carry `IsContinuousRiemannianBundle`.
  - No declaration changed this round; only the module docstring did.
- **Dependency check** (the command of the brief), output:

      depcheck: 33 roadmaps, 132 edges, 0 problem(s)

  It shows no UPWARD, CYCLE or `moved:` line, and no new edge.
- **Full gate on a scratch copy** of README, Suggested.lean and metadata.toml, run after the last
  edit:

      gate WrappedFukayaCategoriesDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

  The only failure is `git` ("not a git repository"). It comes from the scratch copy, which is not
  a checkout. Every content check is 0.
- **Supplier additions check** (`additions.package_problems` of the worker package): 0 problems.
  The id E2.10 is still free: `roadmaps grep '### E2\.10'` has no match on main or at any open head.
- **`sources.toml`** parses, with 17 sources. HTT was fetched with `sources fetch` from the author
  page, recorded as certified. I added its authors, title, year, venue, locator, version note and
  cited-for line by hand.
- **Line lengths.** No added line of the README or `Suggested.lean` exceeds 100 characters. One
  rewrapped line of the §10.1 Check did, and I fixed it. The lines over 100 elsewhere were there
  before this round.

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.3, one hypersurface, locally constant sign | `T*[0, 1]`, `ω = dp ∧ dq`, `I₁ = p` | `q = 0`: `C = −∂_p`, `dI₁(C) = −1`, `ε = −1`; `q = 1`: `C = +∂_p`, `dI₁(C) = +1`, `ε = +1`; `εp` is the lift of the outward field, `Z(εp) = εp` | holds; the old "up to the sign of `I₁`" fails | restated, new Check |
| same, with `I₁ = −p` | `T*[0, 1]` | `ε = +1` at `q = 0`, `−1` at `q = 1`; `εI₁` equals the previous `εp` | same defining function, as it should be | none |
| same, connected boundary | `ℂ_(Re≥0)`, `λ = ½(x dy − y dx)`, `I₁ = y` | inward normal `∂_x`, `(dx ∧ dy)(∂_x, ∂_y) = 1`, `C = +∂_y`, `dI₁(C) = 1`, `Z y = ½ y`, `ε = +1` | a global sign suffices here | none |
| §3.1 Check, "up to a sign on each component" | lift of `∂_q` on `T*[0, 1]` | `p`: defining near `q = 1`, not near `q = 0` | holds | reworded |
| E2.10, sheafification and stalks | one-point space | stalk = value; only the cover-free open `∅` changes, to `Δ[0]` | holds | none |
| E2.10, sheaf on `∅` | empty sieve | limit over the empty diagram is `Δ[0]`; for stable values the zero category, terminal in `Cat∞` | holds; the skyscraper must use `Δ[0]`, not `∅` | Check kept |
| E2.10, unit on stalks but not on sections | discrete `{a, b}`, values `A, B, E` | `F^sh({a, b}) = A × B`; both stalks at `a` are `A`; `E = Δ[0]`, `A = B = Δ[1]`: `Δ[0] → Δ[1] × Δ[1]` not an equivalence | holds | new Check |
| E2.10, stalk ⊣ skyscraper | Sierpiński space `{o, c}` | stalk at `c` = `F({o, c})`, at `o` = `F({o})`; `c_*D` = `D, Δ[0], Δ[0]` on `{o, c}, {o}, ∅`; no nontrivial covers, so all are sheaves | holds | none |
| E2.10, skyscraper is a sheaf | `X = ℝ`, `U = (0, 2)`, `S` generated by `(0, 1)` and `(½, 2)`, `x = ¾` | opens of `S` containing `x`: nonempty, closed under `∩`; limit of the constant `D` is `D` | holds | none |
| E2.10, detection by `core` and `core Fun(Δ¹, −)` | discrete `{0, 1}` → `Δ[1]` | cores: 2 points each; arrows up to equivalence: 2 against 3 | `core` alone fails, the pair detects | Check kept |
| E2.10, presentability | `Cat∞` from the marked model | HTT A.3.7.6 (2) ⇒ (1); `Fun(Cᵒᵖ, Cat∞)` by HTT 5.5.3.6 with `K = Cᵒᵖ` | holds | new statement |
| §10.1 Check, `Pr^L` stalks | `M = ℝ`, `U ↦ Sh(U)` → `U ↦ Sh(U^δ)` | stalks: skyscrapers at `x` on both sides; global sections `Sh(ℝ) → ∏ Sh(pt)` not an equivalence: `Hom(k_ℝ, k_ℝ) = k` against `∏_(x∈ℝ) Hom(k, k) = k^ℝ` | holds; the direction is pullback, as NS20's misprint reverses | reworded |
| §6.6 linking disk, handle model | `n = 1`: `Y` of dimension `1`, `Λ` a point | only `ℓ = 0`; `S_p` is two points of `Y` on either side of `p`; `D_p` is an arc in the surface `ℝ × Y`, a properly embedded `ℝ¹` with those ends; an index-`0` restriction to a line is a nondegenerate minimum | consistent with "neither `ℓ` nor the handle matters" | reworded |
| §3.1 open sectors | `T*ℝ` exhausted by `T*[−R, R]` | a conical set over a compact `K ⊆ S*ℝ` outside a compact set lies in some `T*[−R, R]` | holds | reworded |
| a/C01 name | `TauCeti/Geometry/Symplectic/Liouville/Ball.lean` | `namespace SymplecticForm`; hypotheses: real vector space, radius `> 0` | full name correct | renamed |
| b/C02, §2.1 | the five Prove bullets | bullets 1–3 use no continuity; 4–5 use hyperbolic zeros | "first three", "last two" | reworded |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| E2.10 (addition) | EnhancedDerivedSheaves §E0.2 | yes (main) | yes | equivalence criterion used for the `core Fun(Δ¹, −)` detection |
| E2.10 | EnhancedDerivedSheaves §§E0.3, E0.4, E0.5 | yes | yes | functor ∞-categories, limits/colimits and weak contractibility, `Cat∞` with core mapping spaces and Yoneda |
| E2.10 | EnhancedDerivedSheaves §E0.8 | yes | yes, definitions only | presentability of `Cat∞` now comes from HTT, not from §E0.8 |
| E2.10 | EnhancedDerivedSheaves §§E3.1, E3.2 | yes | yes | Kan extensions; *accessibleLocalization* and *localization_mapEquiv* |
| E2.10 | EnhancedDerivedSheaves §E2.7 | yes | yes | companion statement for sheaves of spaces; no hypercompleteness used |
| E2.10 | GeneralizedCohomology §G2.11 | yes (main) | yes | the marked categorical model and colimits of `Cat∞` |
| §10.1 | EnhancedDerivedSheaves E2.10 (this addition), GeneralizedCohomology §2.11 | addition; main | yes | sheafification and stalks only |
| §3.3 | §3.1 (own) | yes | yes | defining functions, orientation of `C` |
| §1.3, §3.3 *Needs* | §3.1, §6.8 (own) | yes | yes | forward references, now listed |
| §1.1, contracts | Tau Ceti `TauCeti.SymplecticForm.isLiouvilleCompletion_closedBall` | yes | yes | full name |

## Ownership

- **`Cat∞`-valued sheafification and the presentability of `Cat∞`.** Both are owned by
  EnhancedDerivedSheaves through the addition E2.10.
  - `roadmaps grep 'presentable' --readme-only` finds no section that states `Cat∞` presentable that I could identify,
    on main or at any open head. This covers the open revision of EnhancedDerivedSheaves and the
    ∞-category roadmaps of #2270.
  - BordismFormalGroups, which supplies `Cat∞` to §E0.5, mentions presentability only for model
    categories.
- **No new edge.** HTT is a source, not a roadmap. EnhancedDerivedSheaves already cites HTT, and
  the version read (author PDF of 9 April 2017) is the one it cites.
- No name that another roadmap cites changed. No roadmap cites this README.

## Maintainer notes

- **E2.10 names.**
  - Removed: *catInftySheaf_stalkwise*.
  - Added: *catInfty_isPresentable*, *catInftySkyscraper* and *catInftySheafification_stalk*.
  - Kept: *catInftySheaves* and *catInftySheafification*.

  No roadmap cites any of them, and the README contract matches the new Provide line.
- **Sources.** HTT is added to `sources.toml` and to References, with locators Propositions
  5.5.3.6 (printed p. 467) and A.3.7.6 (printed p. 911). Printed pages are PDF pages minus 18.
- **Review questions** (not findings).
  - *a, presentability of `Cat∞`.* E2.10 now states it, by HTT A.3.7.6 on GeneralizedCohomology
    §G2.11's model. No section on main or at an open head stated it before.
  - *b, complexification in GeneralizedCohomology.* Its §5.4 text uses `c` on periodic `KO → KU`
    (in `c(a) = 2u²`, `c(b) = u⁴` and `kspComplexForget`), but defines no map `c`. So §5.4 here
    still builds `c : ko → ku`, as FIX-PKG~3 settled. No change.
  - *b, §7.1 support of the cylindrizing isotopy.* I did not investigate it this round. The
    sentence dates from FIX-DESIGN~4. Its GPS24a locators (§7.2, §8.3) should be checked against
    GPS24a §7 (from GPS24a line 2950) at the next review.
- **Source issues** listed by the reviews (NS20 §6 and Remark 6.1 direction misprints, Sei00
  Example 2.7, Eli18 (L1), HS26 §2.3, CKNS Corollary 5.11 and Remark 3.6) affect no statement here.
  The §10.1 Check already uses the corrected direction of the NS20 pullback.
