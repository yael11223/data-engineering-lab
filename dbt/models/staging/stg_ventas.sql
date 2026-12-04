WITH origen  AS (

    SELECT * 
    FROM {((source('raw','ventas'))}
)


estandarizado AS (

    SELECT 
    ventas_id,
    lineas_id,
    fecha,
    NULLF(cliente_id, '') AS cliente_id,
    products_id,
    sucursal_id,
    cantidad,
    precio_unitario,
    descuento_pct
    from origen
)