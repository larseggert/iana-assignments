<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
  xmlns="http://www.w3.org/1999/xhtml"
  xmlns:iana="http://www.iana.org/assignments"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

  <xsl:import href="../_support/iana-registry.xsl" />
  <xsl:template name="iana:record_header">
       <tr>
        <th>Decimal</th>
        <th>Name</th>
        <th>Description</th>
        <th>Reference</th>
       </tr>
  </xsl:template>
  <xsl:template match="iana:record">
       <tr>
        <td><xsl:value-of select="iana:decimal"/></td>
        <td><xsl:value-of select="iana:name"/></td>
        <td><xsl:value-of select="iana:description"/></td>
        <td>
          <xsl:choose>
            <xsl:when test="iana:file"><xsl:apply-templates select="iana:file"/>; <xsl:apply-templates select="iana:xref"/></xsl:when>
            <xsl:otherwise><xsl:apply-templates select="iana:xref"/></xsl:otherwise>
          </xsl:choose>
         </td>
       </tr>
  </xsl:template>
</xsl:stylesheet>
