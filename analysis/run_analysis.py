"""Analyze the authorized original workbook; write aggregate results only."""
import argparse,json,sqlite3
from pathlib import Path
import pandas as pd
ROOT=Path(__file__).resolve().parents[1]
COLS={"Campaign Number":"campaign_id","Start Date":"start_date","End Date":"end_date","Channel":"channel","CampaignType":"objective","Views":"views","Engagement":"engagement","Clicks":"clicks","Conversions":"conversions","Expense":"expense","Total Sales":"total_sales"}
def load(path):
    if path.suffix.lower() not in (".xlsx",".xlsm"):
        raise ValueError("Use the original, un-imputed Excel marketing workbook.")
    d=pd.read_excel(path,usecols=lambda c: str(c).strip() in COLS)
    d.columns=d.columns.str.strip()
    d=d.rename(columns=COLS)
    assert set(d.columns)==set(COLS.values()),"Missing expected source columns"
    assert d.campaign_id.notna().all() and d.campaign_id.is_unique, "Campaign IDs must be unique"
    for c in ["views","engagement","clicks","conversions","expense","total_sales"]:
        raw=d[c]
        d[c]=pd.to_numeric(raw,errors="coerce")
        assert (raw.isna()|d[c].notna()).all(),f"Invalid numeric value: {c}"
        assert d[c].dropna().ge(0).all(), f"Negative value: {c}"
    assert d[["engagement","clicks","conversions","expense","channel","objective"]].notna().all().all()
    assert set(d.objective)=={"Sales","Sign Up"}
    assert d.loc[d.objective.eq("Sales"),"total_sales"].notna().all()
    assert d.loc[d.objective.eq("Sign Up"),"total_sales"].isna().all()
    for c in ["start_date","end_date"]:
        parsed=pd.to_datetime(d[c],format="mixed",errors="raise")
        assert parsed.notna().all()
        d[c]=parsed.dt.strftime("%Y-%m-%d")
    assert d.end_date.ge(d.start_date).all()
    assert d.views.isna().any(), "This project expects original missing view measurements; do not use the imputed export."
    return d

def run(path,out):
    d=load(path)
    out.mkdir(parents=True,exist_ok=True)
    with sqlite3.connect(":memory:") as con:
        d.to_sql("campaign_data",con,index=False)
        con.executescript((ROOT/"sql/04_campaign_kpis.sql").read_text())
        k=pd.read_sql_query("SELECT * FROM campaign_by_channel_objective ORDER BY objective, channel",con)
        q=pd.read_sql_query("SELECT objective, COUNT(*) AS campaigns, SUM(expense) AS spend, SUM(conversions) AS reported_conversions, SUM(total_sales) AS sales_revenue, CASE WHEN objective='Sales' THEN SUM(total_sales)/NULLIF(SUM(expense),0) END AS roas, 1.0*SUM(expense)/NULLIF(SUM(conversions),0) AS cost_per_reported_conversion FROM campaign_quality GROUP BY objective ORDER BY objective",con)
        monthly=pd.read_sql_query("SELECT substr(start_date,1,7) AS start_month, objective, COUNT(*) AS campaigns, SUM(expense) AS spend, SUM(conversions) AS reported_conversions, SUM(total_sales) AS sales_revenue FROM campaign_quality GROUP BY start_month, objective ORDER BY start_month, objective",con)
    assert k.campaigns.sum()==q.campaigns.sum()==monthly.campaigns.sum()==len(d)
    assert abs(k.spend.sum()-d.expense.sum())<.01
    assert k.observed_ctr.dropna().between(0,1).all()
    assert k.matched_conversion_to_click_ratio.dropna().between(0,1).all()
    k.to_csv(out/"channel_objective_kpis.csv",index=False,float_format="%.6f")
    q.to_csv(out/"objective_summary.csv",index=False,float_format="%.6f")
    monthly.to_csv(out/"monthly_campaign_start_summary.csv",index=False,float_format="%.6f")
    info={"campaign_rows":len(d),"unique_campaigns":d.campaign_id.nunique(),"channels":d.channel.nunique(),
      "start_date_min":d.start_date.min(),"end_date_max":d.end_date.max(),
      "missing_views":int(d.views.isna().sum()),"observed_views":int(d.views.notna().sum()),
      "observed_views_below_clicks":int((d.views<d.clicks).sum()),
      "observed_views_below_engagement_events":int((d.views<d.engagement).sum()),
      "reported_conversions_above_clicks":int((d.conversions>d.clicks).sum()),
      "valid_ctr_campaigns":int(k.valid_ctr_campaigns.sum()),
      "valid_conversion_ratio_campaigns":int(k.valid_conversion_ratio_campaigns.sum()),
      "missing_sales":int(d.total_sales.isna().sum()),"missing_sales_all_signup":bool(d.loc[d.total_sales.isna(),"objective"].eq("Sign Up").all()),
      "spend_total":round(float(d.expense.sum()),2),"reported_conversions":int(d.conversions.sum()),
      "sales_revenue_total":round(float(d.total_sales.sum()),2)}
    (out/"data_quality.json").write_text(json.dumps(info,indent=2)+"\n")
    print(q.to_string(index=False))
    print(json.dumps(info,indent=2))
    return k,q
if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--input",required=True,type=Path)
    p.add_argument("--out",type=Path,default=ROOT/"results")
    a=p.parse_args()
    run(a.input,a.out)
