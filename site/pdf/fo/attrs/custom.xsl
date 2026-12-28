<?xml version="1.0" encoding="UTF-8"?>
<!-- PDF styles that replace the DITA-OT defaults. -->
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:fo="http://www.w3.org/1999/XSL/Format">

  <xsl:variable name="accent" select="'#1b6355'"/>

  <!-- Body text in the same sans-serif font as the headings, aligned with them. -->
  <xsl:attribute-set name="__fo__root">
    <xsl:attribute name="font-family">sans-serif</xsl:attribute>
  </xsl:attribute-set>
  <xsl:variable name="side-col-width">0pt</xsl:variable>

  <xsl:attribute-set name="topic.title">
    <xsl:attribute name="color" select="$accent"/>
    <xsl:attribute name="border-after-width">1pt</xsl:attribute>
    <xsl:attribute name="border-after-color" select="$accent"/>
  </xsl:attribute-set>
  <xsl:attribute-set name="topic.topic.title">
    <xsl:attribute name="color" select="$accent"/>
    <xsl:attribute name="border-after-width">0.5pt</xsl:attribute>
    <xsl:attribute name="border-after-color" select="$accent"/>
  </xsl:attribute-set>

  <!-- Keep each step on one page with its screenshot. -->
  <xsl:attribute-set name="steps.step">
    <xsl:attribute name="keep-together.within-page">always</xsl:attribute>
  </xsl:attribute-set>
</xsl:stylesheet>
