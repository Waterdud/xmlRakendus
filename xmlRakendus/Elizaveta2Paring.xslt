<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl">

	<xsl:output method="html" indent="yes" encoding="utf-8"/>

	<xsl:template match="/">
		<strong>Näitame kõik nimed</strong>
		<ul>
			<xsl:for-each select="//inimene">
				<xsl:sort select="@saasta" order="descending"/>
				<li>
					<xsl:value-of select="nimi"/>
					,
					<xsl:value-of select="@saasta"/>
					:
					<i>
						<xsl:value-of select="concat(nimi, ', ', @saasta, '.')"/>
					</i>
					, vanus:
					<xsl:value-of select="2025 - number(@saasta)"/>
				</li>
			</xsl:for-each>
		</ul>

		<strong>Kõik andmed tabelina</strong>
		<table border="1" cellpadding="5" cellspacing="0">
			<tr>
				<th>Nimi</th>
				<th>Sünniaasta</th>
				<th>Vanus (2025)</th>
			</tr>
			<xsl:for-each select="//inimene">
				<tr>
					<td>
						<xsl:value-of select="nimi"/>
					</td>
					<td>
						<xsl:value-of select="@saasta"/>
					</td>
					<td>
						<xsl:value-of select="2025 - number(@saasta)"/>
					</td>
				</tr>
			</xsl:for-each>
		</table>

		<strong>Vanem ja lapsed</strong>
		<table border="1" cellpadding="5" cellspacing="0">
			<tr>
				<th>Vanem</th>
				<th>Laps</th>
				<th>Sünniaasta</th>
				<th>Vanus (2025)</th>
				<th>Mitmendal vanaema sünniaastal sündis</th>
			</tr>
			<xsl:for-each select="//lapsed/inimene">
				<tr>
					<td>
						<xsl:value-of select="../../nimi"/>
					</td>
					<td>
						<xsl:value-of select="nimi"/>
					</td>
					<td>
						<xsl:value-of select="@saasta"/>
					</td>
					<td>
						<xsl:value-of select="2025 - number(@saasta)"/>
					</td>
					<td>
						<xsl:value-of select="@saasta - ../../@saasta"/>
					</td>
				</tr>
			</xsl:for-each>
		</table>
		<strong>
			<ol>
				<li>
					Count() - kogus - üldkogus
					<xsl:value-of select ="count(//nimi)"/>
				</li>
				<li>
					Substring()-eraldab esimest tähte nimest
				<xsl:for-each select="//inimene">
					<xsl:value-of select="substring(nimi, 1, 3)"/>
				</xsl:for-each>
				</li>
				<li>
					Substring()-eraldab kolm viimast tähte nimest
					<xsl:for-each select="//inimene">
						<xsl:value-of select="substring(nimi, string-length(nimi) -2,3)"/>
					</xsl:for-each>
				</li>
				<li>
					Starts-with
				</li>
				<xsl:for-each select="//inimene[starts-with(nimi, 'A')]">
					<xsl:value-of select="nimi"/>, 
				</xsl:for-each>
			</ol>
		</strong>
	</xsl:template>

</xsl:stylesheet>
