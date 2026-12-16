import pandas as pd
import streamlit as st

st.title('Zippto Dashboard')
agg = pd.read_csv('agg.csv')
city = st.selectbox('City', ['All'] + sorted(agg.city.unique()))
f = agg if city == 'All' else agg[agg.city == city]
c1, c2, c3 = st.columns(3)
c1.metric('Orders', f'{int(f.orders.sum()):,}')
c2.metric('GMV', f'{f.gmv.sum():,.0f}')
c3.metric('AOV', f'{f.gmv.sum() / f.orders.sum():,.1f}')
st.bar_chart(f.groupby('week').orders.sum())
