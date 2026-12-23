# FIX-PKG-RankTestsAndBlockApproximationPartII~2

Repair of the package after the review `REV-PKG-RankTestsAndBlockApproximationPartII`: one finding (F01), three small corrections (C01–C03) and one format note (N01). F01, C02, C03 and N01 are applied. C01 cannot be applied before the port, because the section check refuses the exact ids until then (see its section).

## F01 (P2) — applied

1.1, `packages/RankTestsAndBlockApproximationPartII/README.md`: "In particular, take X finite-dimensional and the f_i quotient maps: finitely many subspaces of X of one codimension n then have a common complement" → "Equivalently, taking the f_i to be quotient maps: if #I < #K, subspaces W_i (i ∈ I) of X of one finite codimension n have a common complement, whatever the dimension of X. Indeed f_i is bijective on U exactly when U is a complement of ker f_i." Added the reviewer's instance (two hyperplanes of K^(ℕ)) as a Check and to the layer's Examples. `exists_submodule_forall_bijective` has no finiteness hypothesis on X (checked with `#check`), so the Lean file is unchanged.

The reviewer is right. The filed §10(a) gives both forms for any K-space X, joined by "equivalently". Both directions hold for every X. (⇒) For W_i of codimension n, the quotient maps X → X/W_i are onto spaces of dimension n, and a subspace U on which each is bijective meets each W_i only in 0 and satisfies U + W_i = X. (⇐) For f_i onto Z_i with dim Z_i = n, ker f_i has codimension n, and a common complement U of the kernels is mapped injectively (U ∩ ker f_i = 0) and onto (f_i(U) = f_i(U + ker f_i) = Z_i). The README now states the second form at the filed generality and says "equivalently", as the filed text does, where it used to say "in particular".

Other occurrences searched: the Summary bullet "Common complements", the Conventions line on the library's case, the scope line, the supplier contract for `Submodule.exists_isCompl_isCompl_of_finrank_eq` and the module docstring of `Suggested.lean`. None restricts X, so none changed. 5.3 applies 1.1 to finite-dimensional strip spaces, which is a special case and needs no change.

## C01 (small correction) — not actionable in this package: the ids §7.11 and §2.5 resolve only once the port has applied the two units to the suppliers on main; written on the `*Needs:*` lines now, they make the section check fail

The correction is right in substance: 2.3, 2.4 and 2.5 use exactly DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5. The routes, the Dependencies paragraph of Layer 2, the Conventions and the supplier contracts already name those ids. The reviewer conditions the change on the port ("Once the units are applied at the port"). I tested it on a copy of the README, with the three `*Needs:*` lines written as `DeformationAndDerivedPatchingAlgebra §7.11` (2.3, 2.5) and `ZeroDimensionalIdeals §2.5` (2.4). The brief's section check then gives:

```
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:190: DeformationAndDerivedPatchingAlgebra §7.11: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:223: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:242: DeformationAndDerivedPatchingAlgebra §7.11: mentioned in the README, never defined
sections: 3 finding(s) against 046efcaeeb3d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

An `UNRESOLVED:` line blocks the README, and the check has no option to read this package's `additions/`. So the layer form stays until the units are on main. The port applies the units before it starts, and from then on the three lines can name §7.11 and §2.5. The package report recorded the same test against a simulated clone with the units applied: 0 findings with the exact ids.

## Small corrections and format notes applied

- **C02**: confirmed on a scratch copy of `Suggested.lean`. With `exact .near (.pi ha) (E.pi h) le_rfl` as the proof of `Extractor.approx_pi` and `exact E.approx_pi (fun _ => hA) (fun _ => ha)` as the proof of `Extractor.approx_copies`, the file elaborates with no error. Changes:
  - Both declarations are deleted from `Suggested.lean`.
  - The module docstring now lists 6.5(a) (`Extractor.near_of_siteInjective`) and the second claim of 6.5(c) (`Extractor.approx_of_copies`). It says that 6.5(b) follows in one step from the definitions and that the first claim of 6.5(c) is 6.5(b) for a constant family.
  - README 6.5(b) loses its `Lean:` mention. 6.5(c) now reads "Lean: `Extractor.approx_of_copies` states the second claim."
  - The Conventions line "Formal statements" says the same as the docstring.
  - The statements of 6.5(b) and (c) stay in the README unchanged.
  - No other roadmap cites either name: `roadmaps grep 'approx_pi|approx_copies'` finds no match on main or in any open roadmap pull request.
- **C03**: route of 2.4, "is the reflected monomial x^(e−1−a)" → "is the monomial x^(e−1−a)". The unit for ZeroDimensionalIdeals §2.5 writes `x^(e − 1 − a)` and calls it "the opposite monomial", never "reflected". "Reflected" still appears once outside the README and the units: in the `needs` text of the `gaps` entry of `design/plan.json`. That is the accepted plan's description of the gap, not an attribution of a term to the supplier, so it is left as it is.
- **N01**: `additions/monomial-ideals-of-truncated-polynomial-rings.md` is rewrapped at 100 characters, as ZeroDimensionalIdeals' Layer 2 is written:
  - continuation lines of list items are indented by two spaces, and no code span is broken;
  - the sequence of words is unchanged (whitespace-normalised diff empty);
  - no continuation line opens with a list marker, `#`, `>`, `|`, `=` or a numbered-item marker.
  
  The unit for DeformationAndDerivedPatchingAlgebra §7.11 is left unwrapped, because that supplier's Layer 7 is written in unwrapped paragraphs (lines up to 2227 characters).

## Checks

- **Elaboration**: `lake env lean packages/RankTestsAndBlockApproximationPartII/Suggested.lean` from the content checkout gives 11 warnings, all `declaration uses sorry` (lines 55, 142, 153, 164, 467, 473, 479, 485, 495, 505, 513), and no error. The two deleted declarations account for the drop from 13 to 11. No `TauCeti.*` import, so nothing to build.
- **Signatures**: I put `#check @name` for every named declaration of the file (54 names; the anonymous instances cannot be named) at the end of one scratch copy and elaborated it once. I compared the eleven theorems with their README statements:
  - `exists_submodule_forall_bijective`: K a field, X any K-module with no finiteness, `Fintype I`, every `Z i` finite-dimensional of `finrank` n, every `f i` surjective, `card I < ENat.card K`. This agrees with 1.1 as now worded.
  - `Corner.Size.synth_bijective`, `stair_spec`, `tail_spec`: the laws, the size and `0 < m * B`.
  - `Code.Size.good_of_layered`, `Code.ShortExact.good` (with `D.Laws q`), `Code.Good.pi`, `Code.Iter.good`.
  - `exists_extractor`: `2d ≤ ENat.card k`.
  - `Extractor.near_of_siteInjective`, and `Extractor.approx_of_copies` with `[Nonempty I]`.

  No binder is lost and nothing changed besides the two deletions.
- **Dependency check** (after the edits): `depcheck: 91 roadmaps, 374 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check** (after the edits): `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)` and `sections: 0 finding(s) against 046efcaeeb3d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Gate failures listed in the brief**: none listed.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 (route sentence changed) | ZeroDimensionalIdeals §2.5 | unit `additions/monomial-ideals-of-truncated-polynomial-rings.md`, id 2.5, the next free id after §2.4 on main | yes: the monomial `x^(e − 1 − a)`, the membership test and the dimension of `F ⧸ 𝔞F` on free modules of finite rank | `*Needs:*` line keeps "ZeroDimensionalIdeals Layer 2" (C01) |
| 6.5 (Lean mentions changed) | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes, at the head of its open pull request (`### 1.2 Nearness`, `### 1.3 Approximability over a repertoire`) | yes: symmetry of nearness; the product, near and copies rules | unchanged `*Needs:*` |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1, complement form, X of any dimension | K infinite, X = K^(ℕ), W_1 = {x_0 = 0}, W_2 = {x_1 = 0}, U = K(e_0 + e_1) | f_1(a(e_0+e_1)) = a in X/W_1 ≅ K (x ↦ x_0), and the same for f_2 (x ↦ x_1); a(e_0+e_1) ∈ W_i iff a = 0; U + W_i = X since codim 1 | holds | Check added |
| 1.1, equivalence (⇐) | f_i onto Z_i, dim n; U a common complement of the ker f_i | f_i(U) = f_i(U + ker f_i) = Z_i; U ∩ ker f_i = 0 | holds both ways | "equivalently", as filed |
| 1.1, degenerate | n = 0; I = ∅; 𝔽₂² with three lines; codimensions 1 and 2 in K³ | n = 0: W_i = X, U = 0; I = ∅: U = 0; three lines: #I = 3 > 2 = #K, no complement (hypothesis fails); codims 1 ≠ 2: complements of dimensions 1 and 2 differ, so none is common (excluded by "one finite codimension") | holds | none |
| 1.1, finite codimension needed | X = K^(ℕ), W = 0 (infinite codimension) | Z = X is not finite-dimensional; the statement does not apply | holds | none |
| 2.4 route, "the monomial x^(e−1−a)" | e = (2,2), a = (1,1); a = (0,0); e = (2,3), a = (1,0) | x^0 t^0 = 1 (matches the Check of 2.3); x t = x^(2−1−0) t^(2−1−0); x^0 t^2 = opposite of (1,0) in A_(2,3) | equals the opposite monomial of 2.1 | wording only |
| 6.5(b) in one step | the file's `Approx.pi`, `Approx.near` and the field `Extractor.pi` | `Approx.pi ha : Approx C (Tuple.pi (E.out ∘ A)) e`; `E.pi h` gives (1/N)-nearness to `E.out (Code.pi A)`; `near` with e + 1/N ≤ e + 1/N | elaborates | deleted from Lean |
| 6.5(c), first claim | `Code.copies A I = Code.pi fun _ => A`; I = ∅ | 6.5(b) for the constant family; I = ∅: the zero tuple is approximable with every error | elaborates; README Check on nonempty I in the second claim unchanged | deleted from Lean |
| §2.5 unit, rewrapped | whole file | word sequence identical; longest line 100; 0 continuation lines opening with a Markdown marker | unchanged text | form only |

## Beyond the filed text

- 1.1: a Check (two hyperplanes of K^(ℕ)) and an entry in Layer 1's Examples. Both instantiate the filed form for infinite-dimensional X.
- The docstring of `Suggested.lean` and the Conventions now say why 6.5(b) and the first claim of 6.5(c) are not declared.

## Doubts about the filed text

None.

## Maintainer notes

- Names other roadmaps cite: none changed. `Extractor.approx_pi` and `Extractor.approx_copies` leave `Suggested.lean`. No roadmap on main or in an open pull request names them.
- C01 has to be applied at the port: once the two units stand in DeformationAndDerivedPatchingAlgebra and ZeroDimensionalIdeals on main, the `*Needs:*` lines of 2.3 and 2.5 can read `DeformationAndDerivedPatchingAlgebra §7.11` and the line of 2.4 `ZeroDimensionalIdeals §2.5`.
- Ownership against open pull requests was checked in earlier rounds and not changed here. This round adds no construction.
- No source was fetched and `sources.toml` is unchanged.

## Filed text

| filed § | where | how |
|---|---|---|
| §10(a) | 1.1 | moved. The second form ("equivalently, … one finite codimension … common complement") is now carried for X of any dimension, as filed, where the README had narrowed it to finite-dimensional X (F01) |
| §6(c) | 6.5 | reworded, statements unchanged. Only the Lean mentions of (b) and the first claim of (c) are removed (C02) |
| §2(d) | 2.4(a) | reworded, as before. One word of the route changed (C03) |
| §2 Needs additions | ZeroDimensionalIdeals §2.5 (unit) | as before. The unit is rewrapped, with no word changed (N01) |
