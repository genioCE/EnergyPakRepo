SELECT day, field, lease,
       sum(oil_bbl_est) AS oil_bbl_est,
       sum(gas_mcf_est) AS gas_mcf_est,
       sum(water_bbl_est) AS water_bbl_est
FROM iceberg.fct_energy.fct_production_daily
GROUP BY 1,2,3
ORDER BY day DESC, field, lease;
