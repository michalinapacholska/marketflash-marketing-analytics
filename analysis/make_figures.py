"""Reproduce the audited campaign charts from the aggregate output."""
from pathlib import Path
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
ROOT=Path(__file__).resolve().parents[1]
df=pd.read_csv(ROOT/"results/channel_objective_kpis.csv")
plt.rcParams.update({"font.family":"DejaVu Sans","font.size":11,"text.color":"#182932","axes.labelcolor":"#182932","xtick.color":"#445b61","ytick.color":"#445b61","axes.spines.top":False,"axes.spines.right":False})
fig,ax=plt.subplots(1,2,figsize=(12,5.3),facecolor="white",gridspec_kw={"width_ratios":[1.2,1]})
channels=sorted(df.channel.unique())
for i,(obj,col) in enumerate([("Sales","#1d6b66"),("Sign Up","#88a7be")]):
    d=df[df.objective.eq(obj)].set_index("channel").loc[channels]
    y=np.arange(len(channels))+(i-.5)*.33
    b=ax[0].barh(y,d.cost_per_reported_conversion,height=.29,color=col,label=obj)
    for t,v in zip(b,d.cost_per_reported_conversion):
        ax[0].text(v+1,t.get_y()+t.get_height()/2,f"${v:.2f}",va="center",fontsize=9)
ax[0].set_yticks(range(len(channels)),channels)
ax[0].invert_yaxis()
ax[0].set_xlim(0,74)
ax[0].set_xlabel("Cost per reported conversion ($)")
ax[0].set_title("Cost efficiency by objective",loc="left",fontweight="bold")
ax[0].legend(loc="lower right",frameon=False,bbox_to_anchor=(1,-.28),ncol=2)
d=df[df.objective.eq("Sales")].sort_values("roas")
b=ax[1].barh(d.channel,d.roas,color="#1d6b66",height=.55)
for t,v in zip(b,d.roas):
    ax[1].text(v+.04,t.get_y()+t.get_height()/2,f"{v:.2f}×",va="center",fontweight="bold",fontsize=10)
ax[1].set_xlim(0,2.7)
ax[1].set_xlabel("Reported sales revenue / campaign expense")
ax[1].set_title("Revenue return (sales campaigns only)",loc="left",fontweight="bold",fontsize=11)
for a in ax:
    a.set_axisbelow(True);a.grid(axis="x",alpha=.22)
    a.spines[['left','bottom']].set_visible(False);a.tick_params(length=0)
fig.suptitle("Campaign performance across five channels",x=.06,y=.97,ha="left",fontsize=21,fontweight="bold")
fig.text(.06,.89,"1,000 campaign records  •  separate objectives  •  descriptive, non-causal results",color="#445b61",fontsize=11)
fig.subplots_adjust(left=.11,right=.97,top=.75,bottom=.22,wspace=.50)
fig.savefig(ROOT/"visualizations/channel_performance.png",dpi=180,bbox_inches="tight",pad_inches=.23)
plt.close(fig)

quality=pd.read_json(ROOT/"results/data_quality.json",typ="series")
fig,ax=plt.subplots(figsize=(11,3.8),facecolor="white")
n=int(quality["campaign_rows"])
ys=[0,1]
parts=[(int(quality["valid_ctr_campaigns"]),int(quality["observed_views_below_clicks"]),int(quality["missing_views"])),(int(quality["valid_conversion_ratio_campaigns"]),int(quality["reported_conversions_above_clicks"]),0)]
colors=["#1d6b66","#dd905d","#bdc9cb"]
for y,vals in zip(ys,parts):
    offset=0
    for v,c in zip(vals,colors):
        if v:
            ax.barh(y,v,left=offset,color=c,height=.44)
            if v>=65:ax.text(offset+v/2,y,f"{v:,}",ha="center",va="center",fontweight="bold",color="white" if c==colors[0] else "#182932")
            else:ax.annotate(f"{v}",xy=(offset+v/2,y+.22),xytext=(offset+v/2,y+.48),ha="center",arrowprops={"arrowstyle":"-","color":"#566c70"})
        offset+=v
ax.set_yticks(ys,["Click-to-view ratio","Conversion-to-click ratio"])
ax.invert_yaxis();ax.set_xlim(0,n);ax.set_ylim(1.6,-.65)
ax.set_xticks([0,250,500,750,1000]);ax.set_xlabel("Campaign records")
ax.spines[['left','bottom']].set_visible(False);ax.tick_params(length=0)
from matplotlib.patches import Patch
ax.legend(handles=[Patch(color=c,label=t) for c,t in zip(colors,["Valid matched rows","Numerator exceeds denominator","Missing views"])],loc="upper center",bbox_to_anchor=(.5,-.35),frameon=False,ncol=3,fontsize=9)
fig.suptitle("Data quality limits funnel interpretation",x=.06,y=.97,ha="left",fontsize=21,fontweight="bold")
fig.text(.06,.86,"No imputation of missing views; ratios calculated on matched, valid records.",color="#445b61")
fig.subplots_adjust(left=.23,right=.96,top=.73,bottom=.27)
fig.savefig(ROOT/"visualizations/funnel_data_quality.png",dpi=180,bbox_inches="tight",pad_inches=.23)
plt.close(fig)
