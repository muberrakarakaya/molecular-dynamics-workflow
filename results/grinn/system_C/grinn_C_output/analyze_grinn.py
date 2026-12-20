import pandas as pd

df = pd.read_csv('average_interaction_energies.csv')

print("=" * 60)
print("TOP 15 STRONGEST INTERACTIONS (most negative Avg_Total_Energy)")
print("=" * 60)
top = df.nsmallest(15, 'Avg_Total_Energy')[['Residue_1','Residue_2','Avg_Total_Energy','Avg_Elec_Energy','Avg_VdW_Energy']]
print(top.to_string(index=False))

print()
print("=" * 60)
print("TOP 10 HUB RESIDUES (sum of all interaction energies per residue)")
print("=" * 60)
# Sum energies for each residue (appears as Residue_1 or Residue_2)
energy_sum = {}
for _, row in df.iterrows():
    r1, r2, e = row['Residue_1'], row['Residue_2'], row['Avg_Total_Energy']
    energy_sum[r1] = energy_sum.get(r1, 0) + e
    energy_sum[r2] = energy_sum.get(r2, 0) + e

s = pd.Series(energy_sum).sort_values()
print(s.head(10).to_string())

print()
print("=" * 60)
print("I56 (mutation site in system_B) interactions")
print("=" * 60)
i56 = df[(df['Residue_1'].str.contains('56_A')) | (df['Residue_2'].str.contains('56_A'))]
print(i56.nsmallest(5, 'Avg_Total_Energy')[['Residue_1','Residue_2','Avg_Total_Energy']].to_string(index=False))

print()
print("=" * 60)
print("D64 (mutation site in system_C) interactions")
print("=" * 60)
d64 = df[(df['Residue_1'].str.contains('64_A')) | (df['Residue_2'].str.contains('64_A'))]
print(d64.nsmallest(5, 'Avg_Total_Energy')[['Residue_1','Residue_2','Avg_Total_Energy']].to_string(index=False))
