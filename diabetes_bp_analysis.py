"""
Diabetes and Blood Pressure Analysis
Author: Farid
Date: December 2025

Purpose: Statistical analysis comparing blood pressure between diabetic 
and non-diabetic patients using Python (pandas, matplotlib)

Analysis demonstrates:
- Data manipulation and filtering
- Exploratory data analysis
- Statistical comparisons
- Data visualization
"""

import pandas as pd
import matplotlib.pyplot as plt

# ============================================================================
# DATA PREPARATION
# ============================================================================

def create_patient_dataset():
    """
    Create sample patient dataset with demographics and clinical measurements
    
    Returns:
        pd.DataFrame: Patient data with ID, Age, Blood Pressure, and Diabetes status
    """
    data = {
        'Patient_ID': [1, 2, 3, 4, 5, 6, 7, 8],
        'Age': [25, 34, 45, 23, 56, 36, 52, 41],
        'Blood_Pressure': [120, 130, 140, 110, 150, 125, 145, 135],
        'Has_Diabetes': ['No', 'No', 'Yes', 'No', 'Yes', 'No', 'Yes', 'No']
    }
    
    df = pd.DataFrame(data)
    return df

# ============================================================================
# EXPLORATORY ANALYSIS
# ============================================================================

def calculate_summary_statistics(df):
    """
    Calculate and display summary statistics for the dataset
    
    Args:
        df (pd.DataFrame): Patient dataset
    """
    print("="*60)
    print("SUMMARY STATISTICS")
    print("="*60)
    print(f"Total patients: {len(df)}")
    print(f"Average age: {df['Age'].mean():.1f} years")
    print(f"Average blood pressure: {df['Blood_Pressure'].mean():.1f} mmHg")
    print(f"Patients with diabetes: {(df['Has_Diabetes'] == 'Yes').sum()}")
    print(f"Patients without diabetes: {(df['Has_Diabetes'] == 'No').sum()}")
    print("="*60)

def filter_and_analyze(df):
    """
    Perform filtering operations to identify high-risk patients
    
    Args:
        df (pd.DataFrame): Patient dataset
    """
    print("\n" + "="*60)
    print("FILTERED ANALYSES")
    print("="*60)
    
    # Filter 1: Patients over 35 with high BP
    high_risk = df[(df['Age'] > 35) & (df['Blood_Pressure'] >= 140)]
    print(f"\nHigh-risk patients (Age > 35 AND BP >= 140): {len(high_risk)}")
    if len(high_risk) > 0:
        print(high_risk[['Patient_ID', 'Age', 'Blood_Pressure', 'Has_Diabetes']])
    
    # Filter 2: Young or non-diabetic patients
    lower_risk = df[(df['Age'] < 40) | (df['Has_Diabetes'] == 'No')]
    print(f"\nLower-risk patients (Age < 40 OR No Diabetes): {len(lower_risk)}")

# ============================================================================
# COMPARATIVE ANALYSIS BY DIABETES STATUS
# ============================================================================

def compare_by_diabetes_status(df):
    """
    Compare blood pressure between diabetic and non-diabetic groups
    
    Args:
        df (pd.DataFrame): Patient dataset
    """
    diabetic = df[df['Has_Diabetes'] == 'Yes']
    non_diabetic = df[df['Has_Diabetes'] == 'No']
    
    print("\n" + "="*60)
    print("DIABETES STATUS COMPARISON")
    print("="*60)
    print(f"\nDiabetic patients (n={len(diabetic)}):")
    print(f"  Mean BP: {diabetic['Blood_Pressure'].mean():.1f} mmHg")
    print(f"  Mean Age: {diabetic['Age'].mean():.1f} years")
    
    print(f"\nNon-diabetic patients (n={len(non_diabetic)}):")
    print(f"  Mean BP: {non_diabetic['Blood_Pressure'].mean():.1f} mmHg")
    print(f"  Mean Age: {non_diabetic['Age'].mean():.1f} years")
    
    bp_difference = diabetic['Blood_Pressure'].mean() - non_diabetic['Blood_Pressure'].mean()
    print(f"\nBlood pressure difference: {bp_difference:.1f} mmHg")
    print("="*60)

# ============================================================================
# VISUALIZATIONS
# ============================================================================

def create_age_bp_scatter(df):
    """
    Create scatter plot showing relationship between age and blood pressure
    
    Args:
        df (pd.DataFrame): Patient dataset
    """
    plt.figure(figsize=(10, 6))
    plt.scatter(df['Age'], df['Blood_Pressure'], s=100, alpha=0.6, color='steelblue')
    
    # Add patient ID labels
    for i in range(len(df)):
        plt.text(df['Age'].iloc[i], df['Blood_Pressure'].iloc[i],
                f"P{df['Patient_ID'].iloc[i]}", fontsize=9, ha='right')
    
    plt.xlabel('Age (years)', fontsize=12)
    plt.ylabel('Blood Pressure (mmHg)', fontsize=12)
    plt.title('Relationship Between Age and Blood Pressure', fontsize=14, fontweight='bold')
    plt.grid(True, alpha=0.3)
    plt.tight_layout()
    plt.savefig('age_bp_scatter.png', dpi=300, bbox_inches='tight')
    print("\n✓ Saved: age_bp_scatter.png")
    plt.close()

def create_diabetes_comparison_plot(df):
    """
    Create comparison plot showing blood pressure by diabetes status
    
    Args:
        df (pd.DataFrame): Patient dataset
    """
    diabetic = df[df['Has_Diabetes'] == 'Yes']
    non_diabetic = df[df['Has_Diabetes'] == 'No']
    
    plt.figure(figsize=(10, 6))
    
    # Plot diabetic patients
    plt.scatter(diabetic['Age'], diabetic['Blood_Pressure'],
               s=150, c='red', label='Has Diabetes', alpha=0.7, edgecolors='darkred')
    
    # Plot non-diabetic patients
    plt.scatter(non_diabetic['Age'], non_diabetic['Blood_Pressure'],
               s=150, c='green', label='No Diabetes', alpha=0.7, edgecolors='darkgreen')
    
    plt.xlabel('Age (years)', fontsize=12)
    plt.ylabel('Blood Pressure (mmHg)', fontsize=12)
    plt.title('Blood Pressure Comparison: Diabetic vs Non-Diabetic Patients', 
              fontsize=14, fontweight='bold')
    plt.legend(fontsize=11)
    plt.grid(True, alpha=0.3)
    plt.tight_layout()
    plt.savefig('diabetes_comparison.png', dpi=300, bbox_inches='tight')
    print("✓ Saved: diabetes_comparison.png")
    plt.close()

# ============================================================================
# MAIN EXECUTION
# ============================================================================

def main():
    """
    Execute complete analysis pipeline
    """
    print("\n" + "="*60)
    print("DIABETES AND BLOOD PRESSURE ANALYSIS")
    print("="*60)
    
    # Load data
    df = create_patient_dataset()
    print("\n✓ Dataset loaded successfully")
    print(df)
    
    # Perform analyses
    calculate_summary_statistics(df)
    filter_and_analyze(df)
    compare_by_diabetes_status(df)
    
    # Generate visualizations
    print("\n" + "="*60)
    print("GENERATING VISUALIZATIONS")
    print("="*60)
    create_age_bp_scatter(df)
    create_diabetes_comparison_plot(df)
    
    print("\n" + "="*60)
    print("ANALYSIS COMPLETE")
    print("="*60)
    print("\nKey Finding:")
    print("Diabetic patients show elevated blood pressure compared to")
    print("non-diabetic patients, suggesting a potential association")
    print("between diabetes status and cardiovascular health.")
    print("\nNote: Further statistical testing (t-test) performed in R analysis.")
    print("="*60 + "\n")

if __name__ == "__main__":
    main()
