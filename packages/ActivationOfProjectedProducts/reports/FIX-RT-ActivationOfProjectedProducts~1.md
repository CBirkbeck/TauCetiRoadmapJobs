# FIX-RT-ActivationOfProjectedProducts~1

Repair of red-team round 1 (passes a and b). Pass a raised no finding (C01, N01, N02); pass b raised one finding (F01, P2) with C01, C02, N01, N02. Every item was checked against OAI26lib at commit 25d68c0 and against the supplier and consumer heads; all were applied, one format note with other wording than proposed (section below). Only `packages/ActivationOfProjectedProducts/README.md` changed; `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-ActivationOfProjectedProducts~1b/F01 (P2) — applied

Verified. PressureLawsAndTaggedPackets §1.6 defines a read as a depth with either an exact map or a probe label with a map, and writes the triple (d, l, g) for probes only. So "X can read (d, ℓ, f)" in 2.3(d) can be read as probe reads only. On that reading the class holds no exact read of a non-constant map, and the following fail: the second Check of 2.3, the closure law "(a + b)∗T is stitched from a∗T and b∗solid(T)" for exact T, the route of 3.6(ii), and with it 3.7(b), 3.8(a) and 4.10(b). The library's generator, the constructor `give` of `Stitch` (OAI26lib LX/Stitch.lean at commit 25d68c0), takes a `band`, which is either the exact kind or a probe label. `Stitch.tap` in the same file is the exact case.

Changes:
- 2.3(d): "contains {(d + e, ℓ, f)} whenever X can read (d, ℓ, f) …" → "contains the one-read test {(d + e, ℓ, f)} whenever X can read (d, ℓ, f) and exact(e, f) ≤ Y, the read (d, ℓ, f) being of either kind (ℓ a probe label, or ℓ the exact kind, when the read is exact(d, f) and the one-read test is exact(d + e, f))".
- Pattern: the Conventions bullet on tests now fixes the notation once: a read (d, ℓ, f) has depth d, map f and kind ℓ (a probe label or the exact kind), and exact(d, f) is the read of the exact kind. The other generic uses of the triple now read correctly: the route of 2.3(d), the route of 3.7(b), and "probe read (d, ℓ, g)" in the definition of solid. In the route of 3.6(ii), ℓ stood for the linear depth of a prolog read, which clashes with the new notation. It is renamed λ, and the route now names the exact-kind generator it uses.

## RT-ActivationOfProjectedProducts~1a/N01, RT-ActivationOfProjectedProducts~1b/N02 (format note) — applied differently

Both notes object to "the target statement of this roadmap", a text the reader does not have; that is right. Pass a's wording ("Other roadmaps of the family cite the sections by their minor ids, §1–§14") would be false. At their heads the consumers cite this roadmap by layered ids: SimultaneousFeasibilityOfPricesPartIII and PartIV cite `ActivationOfProjectedProducts §2.3(d)`, and ActivationOfProjectedProductsPartV cites `ActivationOfProjectedProducts §§1.1 …`. `roadmaps grep 'ActivationOfProjectedProducts §§?[0-9]+([^.0-9]|$)'` finds no citation by a bare minor id. The §1–§14 numbering is the family's own: the filed texts of Parts II, IV and V cite "Part I §2(a)", "§9(c)" and "§12(c)". New: "The family's numbering gives the sections of this roadmap the numbers §1–§14; other roadmaps cite them by the ids used here. The minor id of each section is its number in that numbering …", and "In the family's numbering, "§n" …". This is close to pass b's wording.

## Small corrections and format notes applied (no dispute)

- **~1a/C01** (stitching has a second owner at an open head): verified. SimultaneousFeasibilityOfPrices §1.21 at its head states the same definition and claims it at any type in its scope paragraph. This roadmap comes first in the merge order, so it owns stitching. New last bullet under Boundaries: stitched tests and their closure laws are owned here at the generality of tests on any type (2.3(d)), so that the roadmaps later in the family that stitch tests on other types can cite 2.3(d) and state only what they add. It makes no claim about what the other roadmaps currently do.
- **~1b/C01** (a, b are both the mixture shifts and the starts in 2.3(a)): verified. In OAI26lib LX/Mix.lean, `Mix.shift` takes reals a, b for each triple, and `Q_mix` quantifies the starts separately. 2.3(a) now uses starts g, h ("families of reals on the desks of c, unrelated to the shifts") and says that each triple has its own R, a and b. The route of 2.3(a) changes to match: "the rigs at the starts g, h and (1 − s)g + sh form a blend". The routes of (b) and (d), which apply (a) at the starts x·b, y·b and a/p, wb, are unchanged and still correct.
- **~1b/C02** (the Locators line of 4.9 names no declaration for (d)): verified at commit 25d68c0 (LX/Enlarge.lean). The line now names Extends, Knows.persist, May.persist, Extends.of_prolog, extends_start, extends_left and extends_right for (a). For (d) it names bill_union, Limit.enlarge, Valid.enlarge, Valid.enlarge_q, good_iff, Good.enlarge, Good.enlarge_p, Valid.spectate and Good.spectate. Their hypotheses (disjoint roots; τ supported; X, Y based) match (d) clause by clause.
- **~1b/N01** (5.12's Needs omits configurations and flavours): the route of 5.12(c) uses good configurations and flavours. Both the Needs line and the Dependencies paragraph of 5.12 now add PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3. The Dependencies paragraph also says that clause (c) is the one that needs them. At the head, §1.2 defines Good (every size ≥ 0) and §1.3 the flavours cold, fin(v) and arch(σ). No cycle (depcheck below).
- **~1a/N02** (5.13(c) leaves the left sides implicit): "with p = … and a valid T gives q = …" → "with p_(τ+{root y})(C + exact(t, sym_y)) = p_τ(C) + t·rate(d), and a T valid at v for τ gives q_(τ+{root y})(v, T + exact(t, sym_y)) = q_τ(v, T) + t·rate(d)". This is checked against LX/Deploy.lean: `add_p` takes a foot C (Good) and root ∉ roots(τ); `add_q` takes `τ.Valid v T`.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.3(d) generator, exact kind | X = exact(2, f), Y = exact(3, f), cold, starts 0, ent_c(f) = log 2 | generator exact(5, f); left Q(cold, 0, exact(5, f)) = 5 log 2 = 3.465736; right 2 log 2 + 3 log 2 = 3.465736 | equality, as the second Check of 2.3 says | the generator now covers this case |
| 2.3(d) generator, probe kind | X = {(1, ℓ, g)}, Y = exact(2, g) | X can read (1, ℓ, g); exact(2, g) ≤ Y; generator (3, ℓ, g), a probe read | holds | none |
| 2.3(d) generator, X = 0 | Can(0, r) | only constant maps are determined by no exact read; the generators are constant reads | the class stays small, as it should | none |
| 2.3(d) closure (a + b)∗T | T = exact(1, g), a = 2, b = 3; T = {(1, ℓ, g)}, a = 2, b = −1 | 2∗T can read exact(2, g), exact(3, g) = 3∗solid(T), generator exact(5, g) = 5∗T; probe: (2, ℓ, g) and exact(−1, g) give (1, ℓ, g) = 1∗T | holds; the exact case needs the exact-kind generator | none |
| 2.3(d) route | mixture parameter 1/w, p = 1 − 1/w, w = 4 | (3/4)(d/(3/4)) + (1/4)(4e) = d + e; starts (3/4)(a/(3/4)) + (1/4)(4b) = a + b | holds for reads of either kind (the second read is determined because exact(we, f) ≤ w∗Y) | none |
| 2.3(a) with starts g, h | s = 0; s = 1; s = 1/2, R = exact(0, f), shifts a = 0, b = 2, at cold, starts 0, ent = log 2 | s = 0: T = X, so Q(v, g, X) ≤ Q(v, g, X); s = 1 likewise; s = 1/2: Q(cold, 0, exact(1, f)) = 0.693147 ≤ (0 + 2 log 2)/2 = 0.693147 | holds, with equality on the linear piece | letters of the starts |
| 2.3(b) through (a) | starts x·b, y·b | (1 − s)x·b + s·y·b = ((1 − s)x + sy)·b | holds | none |
| 3.6(ii) route | κ = (1, 2, 3, …), y = (3, 4, 5, …), root read at −w, residual at z, frozen read κ(j)·d | −w(κ + y) = −w(κ) − w(y); z(κ + y) = z(κ) + z(y); (κ(j) + y(j))·d = κ(j)·d + y(j)·d: every depth is linear, so each read exact(λ(κ) + λ(y), g) comes from exact(λ(κ), g) ≤ prolog(κ) and exact(λ(y), g) ≤ prolog(y) | holds | ℓ → λ |
| 4.9(d) locators | the nine declarations | each exists in LX/Enlarge.lean with the hypotheses of (d) (disjoint roots, supported τ, based tests) | holds | locators added |
| 5.12 Needs | depcheck, section check | 0 problems; 0 findings | no cycle | Needs and Dependencies extended |
| 5.13(c) | τ = start(∅), C = 0 (a foot by good_nil), t = 2, rate(d) = log 2 | p_(start{root y})(exact(2, sym_y)) = 2 log 2 = 1.386294 = 0 + 2·rate(d), the same as the first clause of (c) | holds | left sides written |
| Numbering bullet | consumer heads, family filed texts | consumers: 2.3(d), 1.1, 3.6, …; filed texts of Parts II, IV, V: "Part I §2(a)", "§9(c)", "§12(c)" | both sentences true | reworded |
| Boundaries sentence on stitching | 2.3(d) "Let Ω be any type"; merge order | this roadmap is earlier than SimultaneousFeasibilityOfPrices | true; no claim about other roadmaps' current text | added |

## Checks

- **Elaboration.** `lake env lean packages/ActivationOfProjectedProducts/Suggested.lean`, run from the content checkout, exits 0 with no output. The file is unchanged and declares nothing, so the `#check @name` comparison has nothing to compare. None of the changes touches a headline or a carrier named in its docstring.
- **Dependency check.** `depcheck: 134 roadmaps, 646 edges, 0 problem(s)`: no UPWARD, CYCLE or `moved:` line.
- **Section check.** `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)` and `sections: 0 finding(s) against e436703aeaa7`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.12 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, open head | yes | configurations, Good (every size ≥ 0) |
| 5.12 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, open head | yes | the flavours cold, fin(v), arch(σ) |
| 2.3 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | a read has either an exact map or a probe label with a map; Can; ≤ (unchanged citation, read for F01) |

## For the maintainer

- SimultaneousFeasibilityOfPrices §1.21 (open, later in the merge order) states stitching again and claims it at any type. The concern of ~1b's human section applies to SimultaneousFeasibilityOfPricesPartII §0.21 too, which refers to that §1.21 by its 0.N ids. Those roadmaps would cite ActivationOfProjectedProducts §2.3(d) and keep only what they add. This package cannot edit them.
- No section id, clause label or backticked name changed, so no citation elsewhere breaks. 2.3(a) now writes its starts g, h. 2.3(d) now covers reads of both kinds, which is the reading every consumer of 2.3(d) already relies on.
- Ownership against open pull requests: checked by object for stitching (C01) at the heads listed in the brief. No other object was added.

## Beyond the filed text

The Conventions sentence fixing the read notation (d, ℓ, f), and the Boundaries sentence on owning stitching at any type. The declaration names on the 4.9 Locators line, and PressureLawsAndTaggedPacketsPartII §§1.2–1.3 on the Needs line of 5.12.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Notation, statuses (in "Statement or topic") | Conventions | reworded: the numbering bullet says "the family's numbering" for §1–§14; the tests bullet fixes the notation (d, ℓ, f) for reads of either kind |
| §3 | 2.3 | reworded after ~1b/F01 and ~1b/C01, no departure. Filed (d): "the least class containing {(d + e, ℓ, f)} whenever X can read (d, ℓ, f) and exact(e, f) ≤ Y". Now: "… contains the one-read test {(d + e, ℓ, f)} whenever X can read (d, ℓ, f) and exact(e, f) ≤ Y, the read (d, ℓ, f) being of either kind (ℓ a probe label, or ℓ the exact kind …)". The filed route of §3(d) and of §7(b), and the filed (a + b)∗T law, already use the generator at reads of both kinds. Filed (a): "starts a, b: Q_c(v, (1 − s)a + sb, T) ≤ …". Now: "starts g, h …: Q(v, (1 − s)g + sh, T) ≤ …", the same statement with the letters of the starts changed |
| §6 | 3.6 | same; the route of (ii) uses λ for the linear depth and names the exact-kind generator |
| §9 | 4.9 | same; Locators line names the declarations of (a) and (d) |
| §12 | 5.12 | same; Needs line and Dependencies add PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3 |
| §13 | 5.13 | reworded: (c) writes the left sides p_(τ+{root y})(C + exact(t, sym_y)) and q_(τ+{root y})(v, T + exact(t, sym_y)) that the filed "p = …" and "q = …" leave implicit; same statement |
