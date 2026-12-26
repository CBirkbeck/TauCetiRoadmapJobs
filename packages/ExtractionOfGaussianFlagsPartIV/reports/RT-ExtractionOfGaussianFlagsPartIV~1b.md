<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46627#issuecomment-8097119753 -->
Red team round 1 pass b (claude) of c5d8d67

Verdict: accepted

**Source independence:** 8 passages compared with 2 sources (seven comparison paragraphs with OAI26TSF, the route of 6.20 with OAI26lib Fields.lean), none shared beyond six consecutive words of a formula-bound phrase; largest share OAI26lib, 22 of 30 locator lines; contents compared with OAI26lib: the twenty sections 1.1–6.20 correspond to its files or groups of files in the order of the proof's imports, an order the *Needs:* lines force and the filed text fixes; the layers and Layer 0 are the roadmap's own; 26 of its 34 named files were not read.

**Research link:** Layers 1–6 prove the first half of the extraction theorem for Gaussian flags, OAI26TSF Theorem 13.5 (OpenAI, 2026), which that collection's formal proofs of statements on zeros and ranks of elliptic curves and on Tate–Shafarevich groups use; rests on the README's Summary and on OAI26TSF §13.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics and importance tests: 5.19(b) and 6.20 are in the OpenAI collection's Lean development (Reef/Produce.lean, Fields.lean, read), unrefereed. Field: mathematics. No cited author is the pull request's author. 0.21, 0.22 and the Fano unit generalise cases the development proves; Layer 0 sits directly on Mathlib.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Three small corrections and three format notes, none blocking. Every
statement of Layer 0, the unit added to ProjectiveConfigurationTheorems, and every Check of the
README was recomputed by hand; the values are in the tables under `## Verified sound`.

## C01 — The *Needs:* line of 4.11 cites the added section by its layer and a description, where the route, the Dependencies and the supplier contracts cite ProjectiveConfigurationTheorems §1.4

In 4.11 (the *Needs:* line, line 441) the supplier is named as "ProjectiveConfigurationTheorems
Layer 1 (its section on the lattice form of Fano's theorem)". That is the form a plan uses before
the unit has an id. The unit now carries the id 1.4 (`additions/lattice-form-of-fano.md`, first
line; `additions.json`), the route of 4.11(b), the Dependencies of Layer 4 and the supplier
contracts all write §1.4, and a reader of the *Needs:* line alone is sent to a whole layer for one
section. Write `ProjectiveConfigurationTheorems §1.4` there.

## C02 — Four *Needs:* lines omit a section whose definitions the statement uses, each reached only through another listed section

A reader who builds from the *Needs:* lines meets an undefined word in four places; no cycle or
forward reference arises, since each missing section is earlier.

- 5.15(a) (line 546) defines the two sides by `hit = topHit` and `hit = bottomHit` and its route
  uses strip; these are defined in 4.12(c) and 4.12(b). Neither the *Needs:* line of 5.15
  (line 556) nor "5.15 uses …" in the Dependencies of Layer 5 lists 4.12.
- 4.14(b) and (c) (lines 511–512) assume Two(V), defined in 4.11; the *Needs:* line (line 521)
  lists 2.2, 4.12 and 4.13 only.
- 5.19(a) (line 635) uses the pier ψ, its duo and braid, defined in 4.13(c); the *Needs:* line
  (line 642) reaches 4.13 only through 4.14.
- 2.7(b) (line 320) assumes Gossip(V) and that V has no port (ExtractionOfGaussianFlagsPartII
  §4.15, ExtractionOfGaussianFlags §2.5); its *Needs:* line and "2.7 uses …" reach them only
  through 2.4.

The same holds for the unit added to ProjectiveConfigurationTheorems: its third Check uses 1.3,
and its *Needs:* line lists Mathlib only. Add the section to each line (for the added unit:
"1.3, for the Checks only"), and to the matching sentence of the Dependencies.

## C03 — The example of Layer 5, a located cube of constant flags, exists only on a type U of locPrice-moderate size, and the text does not say so

The example (line 654) reads as if constant flags give located cubes on every U. On an object of
dimension 1 with X(S, x) = const_(c(S)): the quadrilateral gap of four constants x, y, z, w is
(x − y + z − w)², so flatness on the rectangle ({i}, {i, j}, {j}, ∅) gives c({i, j}) = c({i}) +
c({j}) up to a locTier-tiny error, and the permutation clause gives c({i}) = c({j}) up to such an
error; so c(S) is λ·|S|ₕ up to a locTier-tiny error, with λ² not locPrice-tiny by the signal
clause. The growth clause of ExtractionOfGaussianFlags §2.7(a) then asks λ⁴·|S|ₕ⁴ ≼_v(locPrice)
(|S|ₕ + 1)³, which fails as soon as |S|ₕ is not locPrice-moderate, while Produces takes U with
|U|ₕ locTier-moderate. For |U|ₕ locPrice-moderate the example is right: with c(S) = |S|ₕ the
growth clause holds, and the tails max(|S|ₕ − Q_(i+2), 0)² vanish for i ≥ 100. Add "on a type U of
locPrice-moderate size, with c(S) = λ·|S|ₕ" to the example.

## N01 — Two sentences describe the change rather than the mathematics

The Summary (line 12) says ProjectiveConfigurationTheorems "receives" the lattice form of Fano's
theorem, and the module docstring of `Suggested.lean` (lines 35–36) speaks of the section "that
this roadmap adds to that roadmap". Once the unit is in the supplier both are out of date;
"states" and "the section ProjectiveConfigurationTheorems §1.4" say the same without the history.

## N02 — The leakage of subobjects is cited at the section that defines it for zones

Standing data (line 34) cites HyperfiniteLengthCategoriesPartIII §2.7 for lk(U, W) of subobjects
U, W of V; that section defines the leakage of zones of a wire, and §3.9(c) there defines it for
subobjects (and says it equals that of the zones). Cite §3.9(c), or both.

## N03 — The docstring of `exists_valuationQuotient` and the README name different clauses of the real case

The docstring (lines 66–67) says the case Λ = ℝ, N = ⊥ is ContinuousRankLatticesAndFiltrationsPartIII
§3.3(a)–(b); section 0.21 of the README (line 89) says §3.3(a)–(c) without the clauses on the
metric and on completeness. The declaration includes the strict increase, which is in (c) there;
use the README's wording in both.

## Verified sound

Counts: 4 declarations of `Suggested.lean` and 1 of `additions/lattice-form-of-fano.lean` read;
22 sections of the README (0.21, 0.22, 1.1, 2.2–2.7, 3.8–3.10, 4.11–4.14, 5.15–5.19, 6.20) and
the added unit 1.4 read whole; 9 of 9 locators of OAI26TSF verified, and the declaration lists of
8 of the 34 files of OAI26lib that the README names; 42 Checks, 3 witnesses of the Conventions and
3 Checks of the added unit recomputed; 60 cited sections of 11 roadmaps opened.

### Declarations and their context

No declaration lies in a `section` with `variable`s; every binder is in the declaration's own
signature. The signatures were compared with the README as written; this pass ran no Lean.

| declaration | context and binders | README | compared | result |
| --- | --- | --- | --- | --- |
| `exists_valuationQuotient` | `{L : Type u} {Λ : Type v} [Lattice L] [AddCommGroup Λ] [LinearOrder Λ] [IsOrderedAddMonoid Λ]`, `val`, `hV1`, `hV2 : Monotone val`, `N : AddSubgroup Λ`, `hN : (N : Set Λ).OrdConnected`; conclusion `∃ (Q : Type u) (_ : Lattice Q) (q : LatticeHom L Q)`, surjective, `q a ≤ q b ↔ rel ∈ N`, `q a = q b ↔ val (a ⊔ b) − val (a ⊓ b) ∈ N`, strictness in Λ, `IsModularLattice Q` | 0.21(ii), (iii) | L any lattice (not assumed modular, bounded or nonempty), N = ⊥ allowed, as in the README | true as typed (proof below); same generality |
| `Trio` | `abbrev Trio : Type := Bool × Bool × Bool` | 0.22 | — | a definition the headline needs |
| `IsFormBasis` | injectivity of `p ↦ (x p, y p, z p)` | 0.22 "basis" | equals the library's `basis` (pairs p, q with equal values are equal) | same notion |
| `stop_of_fano` | `{K : Type u} {L : Type v} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Lattice L] [IsModularLattice L] [OrderBot L]`, `hfano` on all quadruples, `Φ`, `hanti`, `hxor`, `hind` | 0.22 | `2 * s + 1 / 20 ≤ t`, `1 / 10 ≤ s`, conclusion at `fun p => xor (xor p.1 p.2.1) p.2.2` and `8 / 10` | true as typed (route recomputed below); same generality |
| `fano_le_of_halving` (added unit) | `{M : Type*} [AddCommGroup M]`, `𝓛 : Set (AddSubgroup M)`, closure under `⊓`, `⊔`, halving `2 • x ∈ S → x ∈ S`, four members | unit 1.4 | both inclusions, in one conjunction | true as typed (route recomputed below) |

One-tactic probe: neither theorem follows from one library lemma (0.21 needs the congruence
argument and the modular law of the quotient; 0.22 needs twelve applications of its hypotheses and
the Fano inequality); the two definitions are used by `stop_of_fano`. No padding found. Headlines:
5.19(b) and 6.20 are not statable at the pins and the module docstring says so, with the missing
carriers; 0.21 and 0.22 are stated; the lattice form of Fano's theorem is stated in the added
unit's file. `theorem` throughout, no `set_option`, no sorry'd data.

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.21(i), transitivity | any lattice with (V1), (V2) | rel(a, c) ≤ rel(a ⊓ b, c) + rel(a, b), and rel(x, c) = val(x ⊔ (b ⊓ c)) − val(b ⊓ c) ≤ rel(b, c) for x ≤ b | holds without modularity | none |
| 0.21(i), ⊔ and ⊓ | (h) of the supplier at (a, a′, b, b′) | rel(a ⊓ b, a′ ⊓ b′) + rel(a ⊔ b, a′ ⊔ b′) ≤ rel(a, a′) + rel(b, b′), both left terms ≥ 0 | holds | none |
| 0.21(ii), equality of classes | — | rel(a, b) + rel(b, a) = val(a ⊔ b) − val(a ⊓ b) by (V1) | holds | none |
| 0.21(iii), strictness in Λ | q(a) < q(b) | rel(a, b) ∈ N, rel(b, a) ∉ N, so rel(b, a) exceeds every element of N; val(b) − val(a) = rel(b, a) − rel(a, b) > 0 and ∉ N | holds | none |
| 0.21, Check 1 | Λ = ℝ × ℝ lexicographic, N = 0 × ℝ, chain with val (0,0), (0,1), (1,0) | rel(a, 0) = (0, 1) ∈ N; rel(b, a) = (1, −1) ∉ N; classes {0, a}, {b}; v̄ = 0, 1 | as stated | none |
| 0.21, Check 2 | Λ = ℤ, N = 2ℤ, chain with val 0, 1, 2, 3 | rel(c, a) = 2 ∈ N, rel(a, b) = 0, rel(c, b) = 1 ∉ N | not transitive, as stated | none |
| 0.21, Check 3 | lines of K², N = 0 | rel(ℓ₁, ℓ₂) = 1; ℓ₁ ⊓ ℓ₁ = ℓ₁, ℓ₁ ⊓ ℓ₂ = 0 | as stated | none |
| 0.21, empty L; N = ⊥; constant val | — | Q empty; q a = q b iff val(a ⊔ b) = val(a ⊓ b); Q a point | statement holds in each | none |
| 0.22, thresholds | l = 1/10, μ = 3/10, h = 8/10 | 2μ + 1/20 = 13/20 ≤ 16/20; 2l + 1/20 = 5/20 ≤ 6/20 | hold | none |
| 0.22, the seven bases | (e₁, e₂₃, e₂), (e₂, e₁₃, e₃), (e₃, e₁₂, e₁); (e₂, e₃, e₁) and rotations; (e₂₃, e₁₃, e₁₂₃); (e₁₂₃, e₂₃, e₁₃) | each triple linearly independent over 𝔽₂; e₁ ⊕ e₂₃ = e₁₂₃, e₂₃ ⊕ e₁₃ = e₁₂; determinant of (0,1,1), (1,0,1), (1,1,1) is 1 | all bases, sums as stated | none |
| 0.22, the three uses of the first step | A = Φ(e₁, l), D′ = Φ(e₂₃, μ), S = Φ(e₂, l) ⊔ Φ(e₃, l), and rotations | X ≤ A ⊔ D′, D′ ≤ S, A ⊓ S ≤ ⊥ by (ind) for (e₁, e₂, e₃) | (X ⊔ A) ⊓ S ≤ D′ | none |
| 0.22, Check 1 | 𝔽₂-subspaces of 𝔽₂^Trio, Φ(w, t) = 𝔽₂·w | (xor), (ind) hold; Φ(e₁₂₃, 8/10) ≠ 0 | conclusion fails, so Fano is needed | none |
| 0.22, Check 2 | (e₁₂, e₁₃, e₂₃) | sum 0, four values; 8! = 40320 bijections | as stated | none |
| 0.22, Check 3 | ℚ^256, lines for t < 1/4 | 2s + 1/20 ≥ 1/4; 2⁸ = 256 forms | hypotheses hold with Φ ≠ ⊥, conclusion holds | none |
| unit 1.4, first inclusion | x = a + b + d ∈ X | (x − a) + (x − b) + (x − d) = 2x, each term in its meet | holds after halving | none |
| unit 1.4, second inclusion | x = a + v = b + w = d + z | y = 2x − a − b − d = w + z − a = v + z − b = v + w − d ∈ A ∩ B ∩ D | holds after halving | none |
| unit 1.4, examples of families | 2 a unit; odd order n | x = 2⁻¹(2x); x = ((n + 1)/2)·2x | closed under halving | none |
| unit 1.4 and 4.11, Check 1 | coordinate lines, line of (1, 1, 1), in 𝔽₂³ and ℤ³ | meets spanned by (0,1,1), (1,0,1), (1,1,0); their sum is the vectors of even coordinate sum; (1,1,0) + (1,0,1) − (0,1,1) = (2,0,0) | (1,1,1) outside, 2·(1,1,1) inside | none |
| unit 1.4 and 4.11, Check 2 | coordinate planes and x₁ + x₂ + x₃ = 0 | over 𝔽₂ the three sums are x₂ = x₃, x₁ = x₃, x₁ = x₂, meeting in the line of (1,1,1), and 1+1+1 ≠ 0; over ℚ they meet in 0 | as stated | none |
| unit 1.4 and 4.11, Check 3 | four points, no three collinear, 2 ≠ 0 | the three meets are the diagonal points; not collinear by the supplier's 1.3; span is V | as stated | none |
| Conventions, witness of excess | u = 1 at one atom | r = 1/2: 1/4; r = −1/2: 9/4; r = 0: 1 | decreasing in r | none |
| Conventions, witness of mark | const_(1/2), dim 1 | cuts at 1, −1: ⊥, ⊤; cut at 1/4: ⊤ | mark(X, 1) ≤ ⊥, mark(X, 1/4) not | none |
| 1.1(a), 4·bend ≤ quadGap(X, Z, Y, W) | general | 0 ≤ (S/2 − d(X,Y)²/2 − 2·bend)/2 − d(Z,W)²/4, S the four sides | holds | none |
| 1.1, Checks | three lines in a plane | bend = 1/2; d(mid, Z)² + 1 = 3/2 = (2 + 2)/2 − 2/4; quadGap = 6 ≥ 2; n = 0: one slice (⊥, ⊤) | as stated | none |
| 2.2(c), the two atom identities | u, r arbitrary | (u − r)₊² + (r − u)₊² = (u − r)², likewise with u + r; sum 2(u² + r²); u² ≤ 2·ex + 2r² for r of either sign | hold | none |
| 2.2(d) | — | 2^60·β^1500·Slack_700000001·β² ≤ β^1504 ≤ Slack_695000000 | holds by (S2) | none |
| 2.3 | n = 4 with exponent 2; exponents 9, 10 | 10⁶ > 16; 4⁹ = 262144 < 10⁶ ≤ 4¹⁰ = 1048576; flex(0) = 0 for n < 4 | as stated | none |
| 2.4(c), the constant | — | share({i}, 1) ≥ 1/8; echo({i}, 1) ≥ r·dim V/(4·10⁶); c₀ = 8·16·10¹² = 1.28·10¹⁴; √c₀ ≈ 1.13·10⁷ | as stated | none |
| 2.4(c), n ≥ 1 | n = 0 | \|S\|ₕ + 1 ≤ c₀·2²⁰⁰/Q_0² < 1 | impossible | none |
| 2.5(b), the quotient of shares | n ≤ 4⌊n/4⌋ + 3; n = 3; n = 5 | (nQ_0 + 1)/(mQ_0 + 1) ≤ 4 + 3Q_0; 3Q_0 + 1; ≤ 5 | as stated | none |
| 2.5(b), tails | n′ = n·Q_(i+1), n ≥ 1 | (n + 1/Q_0)/(nQ_(i+1) + 1/Q_0) ≤ 2/Q_(i+1) | 4(k + 1)³/Q_(i+1)², QS_i-tiny | none |
| 2.6, 2.7 Checks | A = K = on = {1}, B = {1, 2} | write(read x) loses the bit at 2; extent·\|A\|ₕ ≤ β³; (extent + 1)·\|f\|ₕ ≤ 2β³ | as stated | none |
| 3.8, Ridge | (water, 509999960), (water, 509999990), (wave, 509999930) | Q_509999962 water-moderate; Q_509999992 not; Q_509999932 wave-moderate | holds, fails, holds | none |
| 3.9, Checks | n = 0; k = 2 | dim Nest = res(k)·dim V; excess doubles | as stated | none |
| 3.10, Loud | — | ex_Y(1) = 2(D_Y + dim W) − ex_Y(−1) ≥ prints·(ex_X(1) − 2B) | holds | none |
| 4.12(b), each mark inequality | atoms of a joint frame | x ≥ t, y < s gives x − y > strip; x + y ≥ t ≥ 2s gives x ≥ s or y ≥ s; x ≥ t, x + y < s gives y < −strip | hold | none |
| 4.12, Checks | constants on dim 1 | Lk(⊤, ⊥) = 1; X = Y = const_(3/8), s = 1/2: cuts ⊥ against ⊤ at 3/4 | as stated | none |
| 4.13, Check 2 | (e₁₂, e₁₃, e₂₃) | 4^\|R\| patterns against 8^\|R\| | no such permutation | none |
| 4.14, thresholds | s = 1/10, t = 1/4 | 2(s + strip) + 2·strip ≤ t − 5·strip iff 2s + 9·strip ≤ t; 0.209 ≤ 0.25; 0.1 − 0.004 = 0.096 ≥ 0.001 | hold | none |
| 4.14(b), the atom bound | y = 0, r = 2, x = 3/2 and 1/2 | 1/4 ≤ 8; 0 | holds | none |
| 4.14(c) | negation of Silent | one of ({fst}, {snd}), ({snd}, {fst}), ({thd}, duo) is not quiet | i ∉ s ⊆ duo | none |
| 5.15(a) | n = 1 | posts ⊤, y_l, ⊥; slice 0 = (y_l, ⊤), slice 1 = (⊥, y_l); (strip − grain)² ≈ 9.98·10⁻⁷ ≥ 10⁻⁸; 0.000098² ≈ 9.6·10⁻⁹ ≥ 10⁻¹⁰ | as stated | none |
| 5.17(a) | η = m/res v(ledgerD) | 1/val η ledgerD-moderate, η/m beach- and pebble-tiny | sampling applies | none |
| 5.18, signal and tails | — | not pebble-tiny implies not locPrice-tiny; grain² is wave-tiny and not water-tiny | as stated | none |
| 5.19(b) | the chain of hypotheses | A small at locTier, \|f\|ₕ ≤ \|l\|ₕ + 1, braid ∈ f, \|s\|ₕ ≤ 2, block(a) ∩ duo = ∅ | each step's hypotheses are met | none |
| 6.20 | — | equipment gives G < H, Fields asks G ≤ H | holds | none |
| Layer 5, the example | constants on dim 1 | see C03 | exists only for locPrice-moderate \|U\|ₕ | C03 |

### Supplier citations

Dependency check, whole output:

    depcheck: 157 roadmaps, 821 edges, 0 problem(s)

Section check, whole output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); SamplingFromExpandingNets (#9158 at 095dbb5)
    sections: 0 finding(s) against 13589ba3c5ac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

HyperfiniteLengthCategories and its Parts II, III, IV and VI, and ExtractionOfGaussianFlags and
its Parts II and III, are earlier in the merge order and are neither on main nor open pull
requests; I read them in the designs the board holds (`packages/<Name>/design/README.md`).
ContinuousRankLatticesAndFiltrationsPartIII and SamplingFromExpandingNets were read at the heads
of their open pull requests, ProjectiveConfigurationTheorems on main. The *Needs:* lines name the
family's roadmaps and point to the Dependencies of the layer for the sections; the rows below take
the sections from there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.21 | ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 3.1 and 3.2 | yes | yes: 2.1(b)–(d), (h) are the five relative-rank laws used; 3.1(a) and 3.2 give modularity | real values there, read in Λ by the next row |
| 0.21 | HyperfiniteLengthCategoriesPartIII §0.21 | yes (design) | yes: reads §§2.1, 3.1(a)–(b), 3.2 in a linearly ordered abelian group, and says it does not cover 3.3 | — |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes (design) | yes: residue averages | — |
| 1.1 | HyperfiniteLengthCategoriesPartIV §§1.4, 2.5, 2.6, 2.7, 3.9 and 3.10 | yes (design) | yes: clamp in 1.4(d), levelwise comparison 2.5(f), linearity of lifts 2.6(b), d₁ in 2.7, joint frame 3.9, moment and pair 3.10(c)–(d) | — |
| 1.1 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.13, 4.14, 4.15 and 4.16 | yes (design) | yes: 3.10(b); CN and the last clause of 4.13(b); 4.14(c)–(d); 4.15(b)–(d); 4.16(a), (c) | — |
| 2.2 | HyperfiniteLengthCategories §§3.6, 3.8 and 4.9 | yes (design) | yes (titles and openings read) | — |
| 2.2 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 4.12 and 5.14 | yes (design) | yes: ≼_g in 1.1(a), moderate and tiny in 1.2(d), 5.14(b)–(d) for (S1)–(S3) | — |
| 2.2 | HyperfiniteLengthCategoriesPartIV §§1.2 and 3.9 | yes (design) | yes | — |
| 2.2 | HyperfiniteLengthCategoriesPartVI §§2.5, 2.7, 3.10 and 4.13 | yes (design) | yes: 2.5(d) at 0, triangle inequality in 2.7(a), excess, Rect and tapes in 4.13(d)–(e) | — |
| 2.2 | ExtractionOfGaussianFlagsPartIII §§1.1 and 2.9 | yes (design) | yes: \|Row\|ₕ = 2^60·cols^15 in 1.1(b); masks in 2.9 | — |
| 2.2 | ExtractionOfGaussianFlags §2.7 | yes (design) | yes: rowCap in Produces, 2.7(b) | — |
| 2.3 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §5.14 | yes (design) | yes: Qbits_i = 2^(idx^(i+1)), Slackbits_i = ⌊Qbits_K/idx^i⌋ | — |
| 2.4 | HyperfiniteLengthCategoriesPartII §§1.1, 3.8, 4.12 and 5.14 | yes (design) | yes: maxima of legal families on testable types, 3.8(e) | — |
| 2.4 | ExtractionOfGaussianFlagsPartIII §§1.1, 2.11 and 2.17 | yes (design) | yes: 2.17(c) has the hypotheses ledgerD ≤ G, Gossip, no port and gives a raw cube on a stack; signal, growth, gate, renaming and rectangle clauses as used | — |
| 2.4 | ExtractionOfGaussianFlagsPartII §4.15; ExtractionOfGaussianFlags §§2.4 and 2.5 | yes (design) | yes: Gossip 4.15(c); stacks 2.4; no port 2.5(c) with dim O = 1 | — |
| 2.5 | HyperfiniteLengthCategoriesPartII §1.1; HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §§2.7, 3.10 and 4.13 | yes (design) | yes: scaling of tail in 2.7(a), of d in 4.13(a) | — |
| 2.5 | ExtractionOfGaussianFlagsPartIII §§1.4, 2.15 and 2.17 | yes (design) | yes: 2.15(a) moves blocks fixing the complement | — |
| 2.6 | SamplingFromExpandingNets §1.2 | yes | yes: 1.2(a), balanced maps and averages along them | — |
| 2.6 | HyperfiniteLengthCategories §§2.5 and 3.6; HyperfiniteLengthCategoriesPartII §4.12; HyperfiniteLengthCategoriesPartVI §4.13; ExtractionOfGaussianFlagsPartIII §2.17 | yes (design) | yes: pure and focused permutations | — |
| 2.7 | ExtractionOfGaussianFlagsPartIII §§1.1, 1.8, 2.11 and 2.17; ExtractionOfGaussianFlags §2.4 | yes (design) | yes: files 1.8, the deck 2.11 | see C02 |
| 3.8 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6 and 5.14; HyperfiniteLengthCategoriesPartIV §§2.7 and 3.11; HyperfiniteLengthCategoriesPartVI §4.13 | yes (design) | yes: 3.11(c) bounds d₁(X, 0) by res(c)·dim V for a box c | — |
| 3.9 | HyperfiniteLengthCategoriesPartIII §4.17; HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §§4.11, 4.13, 4.15 and 4.16; ExtractionOfGaussianFlags §2.4 | yes (design) | yes: 4.17(d); additivity over products 4.11 and 4.13(c)–(d); 2.4(b) for products of sectors over small types | — |
| 4.11 | ProjectiveConfigurationTheorems Layer 1 (the added section 1.4) | 1.3 on main; 1.4 is the unit this package adds, the next free id of that layer | yes | C01 |
| 4.11 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13, 3.14 and 4.15; ExtractionOfGaussianFlags §2.4 | yes (design) | yes: 3.9(b), subobjects as subgroups of the elements at ⊤ with ⊓ = ∩ and ⊔ = +; 3.13(a); 3.14(a) | — |
| 4.12 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6 and 4.12; HyperfiniteLengthCategoriesPartIII §§2.8, 3.9 and 3.14; HyperfiniteLengthCategoriesPartIV §§1.2, 1.4 and 3.9 | yes (design) | yes: 3.9(c) gives (V1) and monotonicity of dim; 2.8(a)–(b) and 3.14(b) the leakage laws | — |
| 4.13 | HyperfiniteLengthCategories §§2.5 and 3.7; HyperfiniteLengthCategoriesPartVI §4.13 | yes (design) | yes: 3.7 says ℝˢ is a linearly ordered field | — |
| 4.14 | HyperfiniteLengthCategoriesPartIV §1.4; HyperfiniteLengthCategoriesPartVI §4.13 | yes (design) | yes: d(mid, mid)² ≤ quadGap/4 in 4.13(c) | see C02 |
| 5.15 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartIV §3.9; HyperfiniteLengthCategoriesPartVI §§4.13, 4.14, 4.15 and 4.16 | yes (design) | yes: posts and slices of bins in 4.16, with slice i = (U(i + 1), U(i)) | see C02 |
| 5.17 | ExtractionOfGaussianFlagsPartIII §§1.1 and 2.16; HyperfiniteLengthCategoriesPartIII §4.17; HyperfiniteLengthCategoriesPartVI §§4.11, 4.13 and 4.14; ExtractionOfGaussianFlags §2.4 | yes (design) | yes: 2.16(a) with its hypotheses on log\|I\|ₕ, val f and 1/val η, and K small at g and at G | — |
| 5.18 | ExtractionOfGaussianFlagsPartIII §2.10; ExtractionOfGaussianFlags §2.7 | yes (design) | yes: the inequality for \|D(x, y) − D(z, w)\|; LocStep and the eight clauses of a located cube in 2.7(a) | — |
| 5.19 | HyperfiniteLengthCategories §2.5; ExtractionOfGaussianFlags §§2.5 and 2.7; ExtractionOfGaussianFlagsPartII §4.15 | yes (design) | yes: Produces in 2.7(b), for U with \|U\|ₕ locTier-moderate, which is "small at locTier" by HyperfiniteLengthCategoriesPartII §2.7(d) | see C02 |
| 6.20 | ExtractionOfGaussianFlags §§2.4, 2.5 and 2.7 | yes (design) | yes: Fields in 2.7(f) is ledgerD ≤ G, G ≤ H, Produces, Writes, Carries | — |
| 6.20 | ExtractionOfGaussianFlagsPartII §§3.11, 4.15 and 5.26 | yes (design) | yes: Writes 3.11(b), Gossip on stacks of an equipped object 4.15(d), Carries 5.26(c) | — |

The layer tables of the Conventions (which layer of each supplier holds which of the family's
short references) agree with the headings of all ten suppliers. No citation is upward, and none
is of a section that does not exist.

### The added unit and the pins

- `additions/lattice-form-of-fano.md`: ProjectiveConfigurationTheorems is on main; its Layer 1
  ends with `### 1.3`, and no line of its README mentions 1.4, so 1.4 is the id the layer takes.
  The unit has the form of 1.3 (heading, statement, Checks, *Needs:*, *Route.*), no source line
  and no record line; its statement follows from its route (recomputed above). Its declaration is
  a whole declaration under its full name, for the end of a file that imports Mathlib. Nothing on
  main, at the open heads or in the pinned libraries states the lattice inequality (searched for
  "lattice form of Fano", "Fano inequality", "halving").
- 0.21 is stated here, with the sentence saying that it belongs in
  ContinuousRankLatticesAndFiltrationsPartIII Layer 3 after §3.3: that roadmap is still a pull
  request, and its §3.3 at its head is the real case with N = 0 (separation quotient), as the
  README says.
- Pinned Tau Ceti: `TauCeti.ConvexSubgroup` (a subgroup with order-connected carrier),
  `TauCeti.ConvexSubgroup.quotientLinearOrder`, `TauCeti.ConvexSubgroup.quotientIsOrderedMonoid`,
  all in `TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`. Pinned Mathlib:
  `IsModularLattice.sup_inf_le_assoc_of_le` and the instance on the order dual
  (`Mathlib/Order/ModularLattice.lean`), `Prod.instLattice` (`Mathlib/Order/Lattice.lean`),
  `Equiv.Perm.extendDomain` (`Mathlib/Logic/Equiv/Basic.lean`), `Antisymmetrization` and
  `toAntisymmetrization`, `AddSubgroup.mem_sup`. The pin has no instance of `IsModularLattice` on
  a product, as the contract says.
- Ownership: `exists_valuationQuotient`, `stop_of_fano`, `IsFormBasis`, `Trio` and
  `fano_le_of_halving` are declared in no `Suggested.lean` on main or at an open head.
- Consumers named in the README: the designs of ExtractionOfGaussianFlags, of its Parts II and
  III and of VerticalFluxReduction name this roadmap for what the README says (VerticalFluxReduction
  in a comparison, not as a need).

### Sources

OAI26TSF: Theorem 13.5 (p. 350), §13.2 with its five steps (p. 352), §13.2.5 (p. 361), the four
paragraph titles on pp. 361, 362, 364 and 365, Definition 13.11 (p. 361, weak exponent in (2, 3))
and Definition 13.13 (p. 365) are where the README puts them; the printed page numbers equal the
page positions (running heads of pp. 350, 352, 361, 365 read). The seven comparisons say what the
text says: the maximised quotient of a weak norm by a power of the number of columns (OAI26TSF
line 18035), division of scores by a and of masses by m (line 18042), ⌈e₂⌉ equally spaced points
(p. 363), a threshold in (0.3, 0.7) and the Serre quotient (pp. 364–365), the thresholds in
[c/3, 2c/3] (line 18206).

OAI26lib, at the commit the manifest records: Fields.lean (`Equipped.fields`, whose term is the
route of 6.20), Reef/Trio.lean (`Trio`, `Form`, `basis`, `slice`, `stop`, with the bases and
thresholds of the route of 0.22), Reef/Two.lean (the eight names of 4.11; `Fano` is the inequality
of 0.22), Reef/Produce.lean (`augment`, `produces`, whose term is the route of 5.19(b)),
Reef/Shoal.lean, Reef/Surf.lean (the structure `Surf` has the clauses of 2.2(a), with the same
constants), Grade/Pay.lean (the fourteen names of 1.1) and Reef/Side.lean (the seven names of
5.15). Every name the README lists for these files is declared there.

Filed text: 27 sections compared (Scope, Statuses, Owned elsewhere, Sizes, §§1–20, the two additions, the end goal); departures: none

The statuses are carried (T1 on every section; "proved in the collection's Lean development"),
the two additions are carried as filed (one as the unit for ProjectiveConfigurationTheorems, one
as 0.21 because its supplier is still a pull request), the filed §13(b) stays as 4.13(b) beside
its general form 0.22, and the citations follow the filed ones to the ids those texts carry now.

Source independence: 8 passages compared with 2 sources (seven comparison paragraphs with OAI26TSF, the route of 6.20 with OAI26lib Fields.lean), none shared beyond six consecutive words of a formula-bound phrase; largest share OAI26lib, 22 of 30 locator lines; contents compared with OAI26lib: the twenty sections 1.1–6.20 correspond to its files or groups of files in the order of the proof's imports, an order the *Needs:* lines force and the filed text fixes; the layers and Layer 0 are the roadmap's own; 26 of its 34 named files were not read.

Research link: Layers 1–6 prove the first half of the extraction theorem for Gaussian flags, OAI26TSF Theorem 13.5 (OpenAI, 2026), which that collection's formal proofs of statements on zeros and ranks of elliptic curves and on Tate–Shafarevich groups use; rests on the README's Summary and on OAI26TSF §13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics and importance tests: 5.19(b) and 6.20 are in the OpenAI collection's Lean development (Reef/Produce.lean, Fields.lean, read), unrefereed. Field: mathematics. No cited author is the pull request's author. 0.21, 0.22 and the Fano unit generalise cases the development proves; Layer 0 sits directly on Mathlib.

## Not verifiable

- The 26 files of OAI26lib that the README names and I did not open (Reef/Ex, Drop, Ramp, Contest,
  Winner, Zoom, Wake, Route, Grid, Drag, Bundle, Brake, Float, Center, Mark, Overlap, Beam, Span,
  Chime, Splice, Roll, Pivot, Cool, Dock, Reset, Locate): their declaration lists and the
  sentences "the library …" of the comparisons at 2.4, 2.7, 3.10, 4.14, 5.16 and 5.18 were not
  checked against the text. The statements themselves were checked as mathematics.
- That every numbered statement of 1.1–6.20 "has a declaration with a closed term at its locator":
  confirmed for 6.20, 5.19(b), 4.13(a)–(b), 4.11, 1.1 and the definitions of 2.2; nothing was
  built, and the other files were not opened.
- The suppliers of the family exist as designs on the board, not yet as packages or pull requests;
  their section ids and clause letters were checked as they stand now and may move before they
  reach the roadmap repository.
- The uses named for ExtractionOfGaussianFlagsPartV, ExtractionOfGaussianFlagsPartVI,
  VerticalFluxReductionPartII, VerticalFluxReductionPartIII and
  RestrictionToSynchronizedIntervalsPartVIII in "Downstream consumers": those roadmaps have no
  text on the board yet beyond their filed targets (the filed targets of Parts V and VI do cite
  this part's §§1, 12 and 20).
- This pass ran no Lean: that the two files elaborate was not re-checked here.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` line 81, `abbrev Trio : Type := Bool × Bool × Bool`, has the name and body of `Trio` in openai/math, lean/OAI/NumberTheory/EllipticRank/XTR/Reef/Trio.lean (Apache-2.0 per `sources.toml`); `stop_of_fano` generalises `stop` there, with other binder names.
- **Licence.** Both sources are files of the repository openai/math, recorded in `sources.toml` under the class "author-page"; the manifest's note gives Apache-2.0 for the repository and "machine-written, not refereed".
- **Not tested.** OAI26lib has the largest share of the locators (22 of 30 lines); 8 of its 34 named files were read, so wording and arrangement were compared with those 8 and with its file list only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5d8d67ff3134d7737bee26f5033736e50ffd68a", "job": "RT-ExtractionOfGaussianFlagsPartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
