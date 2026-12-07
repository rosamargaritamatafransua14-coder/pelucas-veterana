<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/catalogo">
    <div class="catalogo-generado">

      <!-- Resumen calculado con XSLT -->
      <p class="catalogo-resumen" role="status">
        Mostrando <strong><xsl:value-of select="count(pelucas/peluca)"/></strong> modelos
        · Desde
        <strong>RD$ <xsl:value-of select="format-number(pelucas/peluca[not(precio &gt; ../peluca/precio)][1]/precio, '#,##0')"/></strong>
      </p>

      <!-- Tarjetas (orden alfabético por nombre) -->
      <div class="grid-productos">
        <xsl:for-each select="pelucas/peluca">
          <xsl:sort select="nombre" data-type="text" order="ascending"/>
          <article class="tarjeta-producto" data-categoria="{@categoria}">
            <div class="producto-imagen">
              <img src="{imagen}" alt="Peluca {nombre}, color {color}" width="300" height="360" loading="lazy"/>
              <span class="etiqueta">
                <xsl:choose>
                  <xsl:when test="@categoria = 'Sintetica'">Sintética</xsl:when>
                  <xsl:when test="@categoria = 'Fantasia'">Fantasía</xsl:when>
                  <xsl:otherwise>Natural</xsl:otherwise>
                </xsl:choose>
              </span>
              <xsl:if test="stock &lt;= 3">
                <span class="etiqueta etiqueta-poco">¡Últimas unidades!</span>
              </xsl:if>
            </div>
            <div class="producto-info">
              <h3><xsl:value-of select="nombre"/></h3>
              <p class="producto-desc"><xsl:value-of select="descripcion"/></p>
              <ul class="producto-datos">
                <li><span>Material</span> <xsl:value-of select="material"/></li>
                <li><span>Largo</span> <xsl:value-of select="largo"/><xsl:text> </xsl:text><xsl:value-of select="largo/@unidad"/></li>
                <li><span>Color</span> <xsl:value-of select="color"/></li>
              </ul>
              <p class="producto-precio">
                RD$ <xsl:value-of select="format-number(precio, '#,##0.00')"/>
              </p>
              <a class="btn btn-secundario"
                 href="contact.html?producto={@id}">
                Consultar este modelo
              </a>
            </div>
          </article>
        </xsl:for-each>
      </div>

      <!-- Tabla comparativa accesible -->
      <section class="tabla-seccion" aria-labelledby="titulo-tabla">
        <h2 id="titulo-tabla">Tabla comparativa de precios y disponibilidad</h2>
        <div class="tabla-scroll" tabindex="0" role="region" aria-label="Tabla de modelos, desplazable horizontalmente">
          <table class="tabla-datos">
            <caption>Modelos disponibles, ordenados por precio (menor a mayor)</caption>
            <thead>
              <tr>
                <th scope="col">Código</th>
                <th scope="col">Modelo</th>
                <th scope="col">Categoría</th>
                <th scope="col">Largo</th>
                <th scope="col" class="num">Precio (RD$)</th>
                <th scope="col" class="num">Stock</th>
              </tr>
            </thead>
            <tbody>
              <xsl:for-each select="pelucas/peluca">
                <xsl:sort select="precio" data-type="number" order="ascending"/>
                <tr>
                  <th scope="row"><xsl:value-of select="@id"/></th>
                  <td><xsl:value-of select="nombre"/></td>
                  <td><xsl:value-of select="@categoria"/></td>
                  <td><xsl:value-of select="largo"/><xsl:text> </xsl:text><xsl:value-of select="largo/@unidad"/></td>
                  <td class="num"><xsl:value-of select="format-number(precio, '#,##0.00')"/></td>
                  <td class="num">
                    <xsl:value-of select="stock"/>
                  </td>
                </tr>
              </xsl:for-each>
            </tbody>
            <tfoot>
              <tr>
                <th scope="row" colspan="5">Total de unidades en inventario</th>
                <td class="num"><xsl:value-of select="sum(pelucas/peluca/stock)"/></td>
              </tr>
            </tfoot>
          </table>
        </div>
      </section>

    </div>
  </xsl:template>

</xsl:stylesheet>
