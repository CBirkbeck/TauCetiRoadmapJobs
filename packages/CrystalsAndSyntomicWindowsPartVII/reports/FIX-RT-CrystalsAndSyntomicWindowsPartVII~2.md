# FIX-RT-CrystalsAndSyntomicWindowsPartVII~2

This round answers two red-team reviews of the head 0b65900:

- RT-CrystalsAndSyntomicWindowsPartVII~2a: verdict accepted. No finding; two small corrections (C01,
  C02) and one format note (N01).
- RT-CrystalsAndSyntomicWindowsPartVII~2b: verdict accepted. No finding; one small correction (C01)
  and two format notes (N01, N02).

Neither review raises a finding (F…). Each small correction and note has its own section below. Five
are applied; RT-CrystalsAndSyntomicWindowsPartVII~2b/C01 is applied differently, because the formal
library does carry the clause it is about, in a file the locator did not name. Each review's
"For the human reviewers" section lists no finding and changes nothing.

## RT-CrystalsAndSyntomicWindowsPartVII~2a/C01 (small correction) — applied

Old: the Scope paragraph on 1.10 named only TransferToTheTorus. New: it adds that
FunctionFieldLeadingTerms §1.27 states the same notion (clause (a)) and theorem (clause (b): unique
Cartesian arrows to the generic groups, duality of the generic triple), and that, that roadmap being
later in the merge order, the citation runs from it to 1.10.

Evidence. The correction is right, and the reason the round-1 repair gave for declining it no longer
holds.

- The board's main branch (origin/main 5b5a043) has `packages/FunctionFieldLeadingTerms/README.md`,
  with `### 1.27 Families over windows`.
- Clause (a) of §1.27 is the definition of 1.10: a dual pair `(A, D, P)` over `U` with `A`, `D`
  projective, by AbelianDualityAndLifting §1.1(a3) and (b); groups `A_η`, `D_η` over `Spec K`; Néron
  models `N`, `M` by NeronModelsAndHeights §2.2(a), with Cartesian arrows along `η`; and Cartesian
  arrows `A → N`, `D → M` along `j`.
- Clause (b) is the theorem of 1.10: unique Cartesian arrows `a_η`, `d_η` along `η_w`, and duality by
  `P_η`. It has the same formal-library locator (DualAbelianFamily.lean: Family, aη, dη, Pη, isDual).
- 1.10 says in addition that `A_η`, `D_η` are abelian varieties, hence smooth. That is part of what
  duality means here, so the two texts agree.
- ORDER.txt has CrystalsAndSyntomicWindowsPartVII at line 562 and FunctionFieldLeadingTerms at line
  564, so the later text is the one that cites.
- FunctionFieldLeadingTermsPartII's package (board pull request head 7a2844c) already says, in its
  Scope, that "CrystalsAndSyntomicWindowsPartVII §1.10 states the same notion".
- TransferToTheTorus is still a target with verdict `design`, with no design on the board. Its
  statement has not been moved under another name, so the sentence naming it stays as it is.

Pattern. The Status of 1.10 also says that the notion "belongs with" TransferToTheTorus. I left it
unchanged: Scope is the one place that says what another roadmap states, and the Status sentence
remains true.

## RT-CrystalsAndSyntomicWindowsPartVII~2a/C02 (small correction) — applied

Old: "FunctionFieldLeadingTermsPartII uses 1.1 (clauses (c)–(h)), 2.2 (…), 2.3 (clauses (a)–(d)) and
3.9 …". New: "uses 1.1 (clauses (a), (c)–(h)), 1.10, 2.2 (clauses (b), (c), (e), (f)), 2.3 (clauses
(a)–(e)) and 3.9 …; Lang's theorem on disks (2.3(e)) enters its soundness of the deep conditions."

Evidence. I read the contract "From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVII" of
FunctionFieldLeadingTermsPartII at the head (7a2844c) of its board pull request #48502. It lists:

- §1.1, clauses (a), (c)–(h);
- §1.10 ("families over a window, on which (g) and (h) are defined");
- §2.2, clauses (b), (c), (e), (f);
- §2.3, clauses (a)–(e);
- §3.9.

Its 4.18(a), "Soundness and bijectivity on the geometric groups", uses "Lang on disks, its clause
(e)". Its 4.14, "The index of a deep cell", and its contract for NeronModelsAndSemistableAbelianVarieties
cite §2.11 there, so the clause on §2.11 stays.

## RT-CrystalsAndSyntomicWindowsPartVII~2a/N01 (format note) — applied

Old: `CrystalsAndSyntomicWindows 1.1`, `… 1.2`, `… 2.3` written without a sign, and the Conventions
exempted CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII. New:
`CrystalsAndSyntomicWindows §1.1`, `§1.2`, `§2.3` everywhere. The Conventions now exempt only
AbelianDualityAndLiftingPartII.

Evidence. The note's condition ("once both are open") now holds for one of the two roadmaps.

- CrystalsAndSyntomicWindows is now an open roadmap pull request: #9840 at fb184d9, listed in this
  job's open pull requests and by `roadmaps list`.
- At that head, §1.1 has clauses (a)–(l) under the same letters as the accepted board text, with (a)
  returning elements and `ℓ`, (c) `GW`, (f)(ii) `x ↦ x − φ^d(x)` onto `k` and `W_n`, (h) `G_c`, `L_f`,
  `σ`, `δ_v`, `ι_v`, (i) `L_c` and the returning elements modulo `pⁿ`, (j) the order bound and supports,
  (k) the tail of order `j`, and (l) `D` and `E`.
- At that head, §1.2(a) is finite projective algebras and §2.3(g) is tangent bases ("Coordinates").
- AbelianDualityAndLiftingPartII is still not on main or in an open pull request
  (`roadmaps resolve`: "no roadmap AbelianDualityAndLiftingPartII on main or in an open pull
  request"). So its ids keep the plain form, as the note itself conditions.

Where the signs were added: the needs lines of 1.1, 2.3, 2.8, 3.4, 3.5, 3.6 and 3.7, and the
Dependencies of Layers 1, 2 and 3. In all, 17 lines changed, by `CrystalsAndSyntomicWindows N.M` →
`CrystalsAndSyntomicWindows §N.M`. The section check now reads #9840 and resolves every one of these
ids (output below).

## RT-CrystalsAndSyntomicWindowsPartVII~2b/C01 (small correction) — applied differently

Old: the locator of 1.1(g) named only SelmerFiltrations/Defs.lean. New: it adds "for the finite
projective tangent module and its base change, LieAlgebras/BC.lean: vb_lieBundle, isBC_tanMap, and its
two instances giving the tangent modules of a smooth group, at every point, the structure of a finite
and of a projective module". The same locator was added to 2.2(e).

Why applied differently. The review is right that Defs.lean has no declaration for the clause. It is
wrong that the formal library has none. I did not add the clause to the list of what is "written
here"; I named the library's declarations instead, which makes the Conventions sentence true as it
stands. The declarations are in OAI26lib, LieAlgebras/BC.lean (file lines 17–36), namespace
`OAI.NumberTheory.Transcendence.AGp`, under `[Smooth G.alg.π]` for `G : AGp S` over any scheme `S`:

- `vb_lieBundle`: the Lie bundle is a vector bundle, `G.vb_invBundle.fdual`, the dual of the
  invariant differentials. This is the route the README gives.
- `instance : Module.Finite R (G.Tan s)` and `instance : Module.Projective R (G.Tan s)`, for every
  `R`-point `s`.
- `isBC_tanMap (φ : R →+* R') (h : s.map φ = s') : IsBC φ (G.tanMap φ h)`.

The Néron model's group `f.N.G` is smooth there. SelmerFiltrations/Chart.lean applies
`f.N.G.isBC_tanMap` (file line 97), and SelmerFiltrations/Grid.lean uses the instances
(`Module.finitePresentation_of_projective`, file line 90). So at `φ = invU` these declarations give
exactly the clause of 1.1(g).

Pattern. 2.2(e) states the same fact for every smooth `G`: "`Tan_s G` is finite projective and
`Tan_s G → Tan_(s′) G` is a base change". Its locator named only CutPush.lean and Grid.lean, and now
names BC.lean too. Following the new locator:

- the `sources.toml` locator of OAI26lib gains "LieAlgebras/BC (…; for 1.1(g), 2.2(e))" (937
  characters, under the limit of 1000);
- the References entry of OAI26lib gains the folder LieAlgebras.

## RT-CrystalsAndSyntomicWindowsPartVII~2b/N01 (format note) — applied

Old: the last Check of the added §2.11 showed only that the route of (iii) needs `i ≤ j`. New: it
adds that at `j = 1`, `i = 2` both sides are isomorphic for odd `p`, while for `p = 2` the quotient
`G_1/G_3 ≅ (ℤ/8)^×` has exponent 2 and the other side is `ℤ/4`.

Evidence, computed:

- `(ℤ/8)^× = {1, 3, 5, 7}`, and `3² = 9`, `5² = 25`, `7² = 49` are all `≡ 1` mod 8. So the group is
  `ℤ/2 × ℤ/2`, while `2ℤ_2/8ℤ_2` is cyclic of order 4.
- For `p` odd, `log` identifies `1 + pℤ_p` with `pℤ_p`, carrying `1 + p³ℤ_p` to `p³ℤ_p`. So both
  `G_1/G_3` and `pℤ_p/p³ℤ_p` are `ℤ/p²`.
- The ideal form of (iii) agrees: `𝔦 = (2)`, `𝔧 = (8)` violate `𝔦² ⊆ 𝔧`.

## RT-CrystalsAndSyntomicWindowsPartVII~2b/N02 (format note) — applied

Old: "an `σ`-semilinear map" (2.2(e)). New: "a `σ`-semilinear map". A search of the README, the unit
and `Suggested.lean` for "an" before `σ`, `φ`, `δ`, `ι`, `ε`, `ω`, `α` or `λ` found no other
instance.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Scope: FunctionFieldLeadingTerms §1.27 states 1.10 | the two texts, clause by clause; zero family | FFLT §1.27(a): dual pair with `A`, `D` projective, `A_η`, `D_η`, `N`, `M`, Cartesian arrows along `η` and `j` = 1.10 bullets 1–4; FFLT (b): unique `a_η`, `d_η` along `η_w`, duality by `P_η` = theorem of 1.10; zero family `A = D = U`, `N = B` in both Checks | same notion and theorem | sentence added |
| Scope: order of the two roadmaps | ORDER.txt | lines 562 and 564 | this roadmap earlier | none |
| Consumer entry, FFLT Part II | contract at 7a2844c; its 4.18 route | §1.1(a), (c)–(h); §1.10; §2.2(b), (c), (e), (f); §2.3(a)–(e); §3.9; 4.18(a) uses "Lang on disks, its clause (e)" | entry now equals the contract | entry changed |
| Signed CSW ids | §1.1, §1.2, §2.3 at #9840 fb184d9 | clauses (a)–(l) of §1.1, (a) of §1.2, (g) of §2.3 present with the content used; the section check resolves all of them (0 findings) | citations hold | 17 lines signed |
| 1.1(g) clause with the BC.lean locator | `G_N` smooth; `φ = invU : O(R) → K(R)`; zero family | `isBC_tanMap (invU R) rfl`: `K(R) ⊗ Tan_s G_N ≅ Tan_(s_K) G_N`; instances give finite and projective `Tan_s G_N`; zero family: `Tan = 0`, finite projective, base change `0 ≅ 0` | library proves the clause | locator added |
| 2.2(e), `G` smooth, base change along every `R → R′` | `𝔾_a` over `Spec ℤ`, `s = 0`, `R → R/w` | `Tan_s 𝔾_a = R`, base change `R/w ⊗ R = R/w`; `t` dies iff `t ∈ wR`, as (e) says | same hypotheses (`Smooth`) as BC.lean | locator added |
| §2.11 Check, `p = 2`, `j = 1`, `i = 2` | `𝔾_m` over `ℤ_2` | `(ℤ/8)^×` exponent 2 against `ℤ/4` | statement fails, so `i ≤ j` is needed | sentence added |
| §2.11 Check, `p` odd, `j = 1`, `i = 2` | `𝔾_m` over `ℤ_3` | `(1 + 3ℤ_3)/(1 + 27ℤ_3) ≅ ℤ/9 ≅ 3ℤ_3/27ℤ_3`; `(1 + 3a)(1 + 3b) − 1 ≡ 3(a + b) + 9ab` mod 27 | isomorphic, map of the route not additive | sentence added |
| 2.2(e) article | — | "a sigma" | grammar | fixed |

## Checks

Elaboration of `Suggested.lean`, from the content checkout (the file is unchanged this round):

```text
Suggested.lean:92:8: warning: declaration uses `sorry`
exit=0
```

`#check @` of the four declarations (`pointOver`, `transport`, `congruenceLevel`, `level_lang`) in
one scratch file elaborated with exit 0. The types are the ones of the worker's signatures file and
of README 2.8(a). Every binder is carried: `Fact p.Prime`, `Finite K`, `CharP K p`, `IsAlgClosed k`,
`Nat.card K = p ^ e`, `0 < d`, `e ∣ d`, `hτ`, `GrpObj`, `IsCommMonObj`, `Smooth`, `IsSeparated`,
`QuasiCompact` and `1 ≤ j`. Nothing changed.

Dependency check:

```text
depcheck: 164 roadmaps, 1098 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); AbelianDualityAndLifting (#9810 at 0da11d3); CrystalsAndSyntomicWindows (#9840 at fb184d9); NeronModelsAndHeights (#9780 at 2acd001); CrystalsAndSyntomicWindowsPartVI (#9837 at 9fd16aa); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d)
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

AbelianDualityAndLifting moved from 71c17c1 to 0da11d3 since the reviews. The diff changes one line,
in §1.1(e), the kernel clause, which this roadmap does not cite. Its §1.1(a), (a3), (b) and (g) are
unchanged.

Other checks:

- `roadmaps resolve` reports one lead, unchanged from the worker's run: line 75,
  "AbelianDualityAndLiftingPartII §1.1", in the Conventions. That roadmap is an accepted board design,
  not yet open, as N01 above says.
- The worker's `additions.package_problems` on the package: `[]`.
- The gate scanners on the README and the unit (process residue, LaTeX, pull-request numbers, private
  paths, TeX residue, layer and target ids, long fences): no hit.
- `manifest_text_problems` on `sources.toml`: `[]`.

## Supplier citations of the changed lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystalsAndSyntomicWindows §1.1 | yes (open head fb184d9) | yes | (a) returning series `ℓ` |
| 1.1 | CrystalsAndSyntomicWindows §2.3 | yes (open head) | yes | (g) tangent bases ("Coordinates") |
| 2.3 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (a); (f)(ii) `x ↦ x − φ^d(x)` onto `k` and `W_n` |
| 2.8 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (f)(ii) for `k = k̄` |
| 3.4 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (c) `GW`; (h) `G_c`, `L_f`, operators; (j) order bound in the form used; (l) `D` |
| 3.4 | CrystalsAndSyntomicWindows §1.2 | yes | yes | (a) finite projective algebras over weakly complete rings |
| 3.5 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (f), (h), (j) |
| 3.6 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (h) |
| 3.7 | CrystalsAndSyntomicWindows §1.1 | yes | yes | (i) returning elements modulo `pⁿ`; (k) tail of order `j` |

## Maintainer notes

- No name that other roadmaps cite changed. No section, layer or Lean name was added, removed or
  renumbered.
- FunctionFieldLeadingTerms §1.27 states the notion and theorem of 1.10 a second time. Its next
  revision should cite 1.10 (it is later in the merge order), as FunctionFieldLeadingTermsPartII
  already does.
- When AbelianDualityAndLiftingPartII opens as a roadmap pull request, sign its ids (§1.1, §1.2,
  §3.5) and drop the remaining exception of the Conventions.

## Beyond the filed text

- The Scope sentence naming FunctionFieldLeadingTerms §1.27.
- The updated consumer entry of FunctionFieldLeadingTermsPartII.
- The BC.lean locators in 1.1(g) and 2.2(e), with the matching `sources.toml` and References
  entries.
- The `p = 2` sentence in the last Check of the added §2.11.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §1(g) (ends of a family) | 1.1(g) | corrected: RT-CrystalsAndSyntomicWindowsPartVII~1b/F01 (the family, as in round 1); this round only adds a library locator to the finite-projectivity clause, which is beyond the filed text |
| §2(e) (a base-change lemma) | 2.2(e) | same; the locator gains LieAlgebras/BC.lean and "an" → "a" |
| §1, §3, §4, §5, §6, §7 Needs (Part I ids) | needs lines of 1.1, 2.3, 2.8, 3.4, 3.5, 3.6, 3.7 and the Dependencies | reworded: section signs on the CrystalsAndSyntomicWindows ids, now that it is an open pull request |
| "Owned elsewhere" (TransferToTheTorus, families) | Scope paragraph on 1.10 | same; a sentence naming FunctionFieldLeadingTerms §1.27 is added |

## Doubts about the filed text

None.
