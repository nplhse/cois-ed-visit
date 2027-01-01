# Plausibility table

Some reasons for a transport fit some triage diagrams better than others: a urological emergency fits the diagram for
urological problems. The plausibility table holds this knowledge. The matcher uses it as a small
[bonus](matching.md#plausibility-bonus) when the other features leave a pair unclear.

Why the table exists and how it was designed is explained in [ADR 003](decisions/003-learning-plausibility-table.md). How it
learns from reviewed links is in [Learning the plausibility table](plausibility-learning.md), tables and classes are in
[Plausibility for developers](development/plausibility.md).

## At a glance

- An entry combines the reason for the transport (PZC) with an MTS diagram and gives 0 to 3 points. There are no negative
  points.
- If there are fewer than 10 observations for the exact PZC, the entry of its **problem area** applies. A problem area is a
  group of related PZC codes, for example "Urologie". A PZC belongs to at most one area.
- One table applies to all hospitals. It is used in the form of a **snapshot**, a fixed version of the table.
- Without an active snapshot there is no bonus.

## First activation

The plugin brings a first table based on general medical knowledge: 24 problem areas with 114 PZC codes and 61 combinations
with 3 points each. It contains no real data. Catch-all codes, transfers, resuscitation, paediatrics, obstetrics and
gynaecology belong to no area, and unspecific diagrams such as "Unwohlsein bei Erwachsenen" have no points.

This table is a **draft** and has no effect. A person with clinical knowledge should check it before the first activation.

## Edit and activate

The tool "Plausibility table" needs the beta role for encounter data and the role for catalog reviewers. Administrators also
reach it from the back office.

- **Problem areas:** create, change and delete areas with their PZC codes and diagrams. Every change builds the draft again.
- **Snapshots:** compare a draft with the active snapshot, activate it, retire the active one or delete a draft.

| Status | Meaning |
|---|---|
| `draft` | Has no effect, can be changed by editing the areas, can be deleted |
| `active` | Used by the matcher. There is at most one |
| `retired` | Was active before. Stays stored, so that old links can be explained |

A new active snapshot changes no existing link and no decision. Open proposals and cases without a link use it from the next
run on. Past months need a [run by hand](matching-runs.md#when-the-matcher-runs).

The problem areas can be moved to another installation with a [curation package](curation-package.md). The snapshot is not
activated there automatically.

## What to consider in analyses

A link that exists because PZC and diagram fit together will always show that they fit. Analyses that compare the two
therefore [leave such links out or show them apart](statistics.md#comparing-pzc-and-mts).

## Privacy

The pages for problem areas and snapshots show points and their source, but no case counts. Results per hospital are only
visible to people who may review the matches of that hospital, and to administrators.
