import streamlit as st
import pandas as pd

# -----------------------------
# PAGE TITLE
# -----------------------------
st.title("🌍 Global Seismic Trends Dashboard")

# -----------------------------
# LOAD DATA
# -----------------------------
df = pd.read_csv("earthquake_dashboard.csv")

# Convert time to datetime
df["time"] = pd.to_datetime(df["time"], errors="coerce")

# Create Year column
df["year"] = df["time"].dt.year

# Remove rows where year is missing
df = df.dropna(subset=["year"])

df["year"] = df["year"].astype(int)

# -----------------------------
# SIDEBAR FILTERS
# -----------------------------

# Year Filter
selected_year = st.sidebar.selectbox(
    "Select Year",
    sorted(df["year"].unique())
)

# Magnitude Filter
min_mag = st.sidebar.slider(
    "Minimum Magnitude",
    min_value=0.0,
    max_value=10.0,
    value=2.5,
    step=0.1
)

# -----------------------------
# APPLY FILTERS
# -----------------------------
filtered_df = df[
    (df["year"] == selected_year) &
    (df["mag"] >= min_mag)
]

# -----------------------------
# DASHBOARD
# -----------------------------
st.header("📊 Earthquake Summary")

st.metric(
    "Total Earthquakes",
    len(filtered_df)
)

# -----------------------------
# EARTHQUAKE DATA
# -----------------------------
st.subheader("🌎 Earthquake Data")

st.dataframe(
    filtered_df[
        ["place", "mag", "depth_km", "time"]
    ].head(20),
    use_container_width=True
)

# -----------------------------
# MAGNITUDE DISTRIBUTION CHART
# -----------------------------
st.subheader("📊 Magnitude Distribution")

mag_counts = (
    filtered_df["mag"]
    .round()
    .value_counts()
    .sort_index()
)

st.bar_chart(mag_counts)

# -----------------------------
# YEAR-WISE EARTHQUAKE TREND
# -----------------------------
st.subheader("📈 Year-wise Earthquake Trend")

year_counts = (
    df.groupby("year")
    .size()
    .reset_index(name="Total Earthquakes")
)

st.line_chart(
    year_counts,
    x="year",
    y="Total Earthquakes"
)

# -----------------------------
# TOP 10 STRONGEST EARTHQUAKES
# -----------------------------
st.subheader("💥 Top 10 Strongest Earthquakes")

top_10 = df.nlargest(10, "mag")[["place", "mag"]]

st.bar_chart(
    top_10.set_index("place")
)

# -----------------------------
# EARTHQUAKE WORLD MAP
# -----------------------------
st.subheader("🌍 Earthquake Locations")

map_data = filtered_df[
    ["latitude", "longitude"]
].dropna()

st.map(map_data)

col1, col2, col3 = st.columns(3)

with col1:
    st.metric(
        "🌍 Total Earthquakes",
        len(filtered_df)
    )

with col2:
    st.metric(
        "📈 Average Magnitude",
        round(filtered_df["mag"].mean(), 2)
    )

with col3:
    st.metric(
        "⬇️ Average Depth (km)",
        round(filtered_df["depth_km"].mean(), 2)
    )
