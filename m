Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEA8606A31F
	for <wireless-regdb@archiver.kernel.org>; Thu, 31 Dec 2026 14:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UW15hcjn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qYV1hvyR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=O62iGgdE+hOPM6mPT1PgiRH4GjM3A/bA55lJUwR0U8c=; b=UW15hcjnEcgSX7zFtGsXse/WH/
	gDOOl7nOkVhFqQKJFqr/AIkNJhoOAG5/by1LHCh1bUl9DYmYh9vpoeERxKMwGHrNb/Bma0Scoemek
	96zk+blkWg4514las4j+MF3ZzLJ2L/FJBUzzPNSkHHFZxQurzfnr128MecTpwJXnHh2DVFnaZADGB
	FXVxn0e3Df8thr1onB3h67lJAcuA45rdKrFTbX87LYpyiEyba0qJoIjd/6g7fer4uAb/jnBZl9ilW
	SHR7LJosXG67JM7ZDt2PAUlhQvp3Z3SWNyAf02GTAVYeIi2v3Wu0z4sHFjbAJz+15R6nueB33VNSI
	lZhm0s1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHSz-00000000D49-0Mmc;
	Thu, 31 Dec 2026 14:49:21 +0000
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHSv-00000000D3p-3eHO
	for wireless-regdb@lists.infradead.org;
	Thu, 31 Dec 2026 14:49:19 +0000
Received: by mail-qk1-x731.google.com with SMTP id af79cd13be357-93a40a9a01aso1077028785a.0
        for <wireless-regdb@lists.infradead.org>; Thu, 31 Dec 2026 06:49:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798728556; cv=none;
        d=google.com; s=arc-20260327;
        b=VvkgiPkCbb1IyLr5NY0Bo5UnXathFlGU5xJjFkDbevd54MEqOzz1J49+fRcld/IdXr
         SyjUwxfmCkKvGJtA4JcI9yELr2eam0d7qS1hVoASaVSsamIYX8bdhAuq61jl8iB5eXHI
         pXTE7ROjtTQyl8UFYwB63ZTpu7cWKQWXt08kzy2MIS6Sem+fsvX95ULMhxzSBuKk7unP
         TNrvmrtVOIMTjG1DAhSFXoxxM16Ea668QMcMXB32gTGUxi6e4b+OnbgaPXDCi/cxaeNg
         P+s64jDXqIjS1xKDgF6GRgieNQclWtsaq4yfLYvV96Vt5OR8ZUCalZ25XA9AeCEL2wzR
         sIiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=O62iGgdE+hOPM6mPT1PgiRH4GjM3A/bA55lJUwR0U8c=;
        fh=wbJOvpektxUaAE9i5x6892RSsFsH2aPvEmf04YPyI+o=;
        b=ary6jbb1SdskchmYfJ7iNoJ9w4xMNP19iXzYb0HQgyonRzoB1AKMrsLQSsGUmF3WOi
         Q8ZHcRICyrj55rizRC9sefohMBsp01pjmrIDscaoN/gPD+hxl7bNpZ8tNiK5VVTawUc2
         UgiirQUEdqK0Gs2qn5CW+wz83RHZwf96xS69Um8Dpz9cwV6c+3W4GDkHurPOYBoai2M4
         caw0qJC0EgU9ss8Sq3n3Nmc3W0K25IMLG49rk9Pwbi1rjnvFF0xby/rFc3PriM153RBi
         vGrIgXEOp3PNIeUiPZwIdPsVhEKDIA3rf5kvJaxCn92gn6i1M9q6yGoY+zc01XIzeMei
         fsaw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728556; x=1799333356; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O62iGgdE+hOPM6mPT1PgiRH4GjM3A/bA55lJUwR0U8c=;
        b=qYV1hvyRl640Z8WSmE3kSfyp62hZV6i+GQwvIbFtFYhDrVwG4joNufa38g6uCYgInz
         bOSIAPMhP4AkBjYuyT/k5VAgFTRl25swx4dnuI4IQXIUr+wGV3xWNr220wxVc4672adX
         +rS7Io2h76Pb9bNhXrCCBka3cglLJYw7s5GfF3YfzKkQl4ayhVXdz22xbmeQh/uIXQ4L
         pY4YtSJJDYTV/wO6fIN8dgT7b8+ZiOgF8IJOriZTjsSvyhdH8yjwyBiWadWzyqKNiamT
         V2aioA6Aw9bg5TGLEwwOn2ZGrJNZq3VKNUU3aZYIS8akaO4j4B69Fw1nDsWQLdbKbrej
         WO6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728556; x=1799333356;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O62iGgdE+hOPM6mPT1PgiRH4GjM3A/bA55lJUwR0U8c=;
        b=LqqN9LmlkNfrOH1/qPQNI3EHnsOXnipNg/F6pLedLLM6/HqXC5eQLgiAyd7qthFtgp
         7wV4MjA0ZSLSzFi6T5olsTJ4VIhZkIOUK769vI3SuzBc/A6YXGJPYDaCwLkM42FbPIfi
         LkvOt6HDr36iFz3aODV+Pp8AcBpsufla0Yixhr+PO7KkEUkSSM4A2IyBVOcXmIF4HQt+
         iSz8073XxYLNFDZTiFxQYuDSUiwF17aRMnwXsosC7Rw9PqsMN6BYw//VC41T4Kua78X9
         8W0sZ4JluY9WO3oPgzseuUwKPcsBQqvGOIZ37tODJqVTl3Ez5YKU/ej502pKIggxH7al
         caqQ==
X-Gm-Message-State: AB4q+uERw3rxcj4MWFTSvBd9LIlaGGRAEvI93iQ8EhcDckOqBWVq3Ju8
	lG7FERsGKcHz8X4R03seEd7S4h06Ge9Vi/IpEA54vMG6kZAhMVMuvLatHIX1ebNXs/PbJC9LnUk
	GpFYwyon9QxW81XMZRg1oaTIFARXrLGaJA2zkYNJm/A==
X-Gm-Gg: AZFdTZcF6XDheiS6ph0TjLlKj7KoNcPhI2hFjf0B1YossWkPCJq3611C1FlyxscqZ/8
	lfaKi4YVyAmBva5stVxe7yJRDJ91icJVXglTBN7OqtcGpEAGBoo1IkTH9IyygJHIavsezkqG1YH
	izJ7r/qA6C4jJdjR5iHNlfOAUtXCDq2WL67zb6DKr5Q/SryiiOV0jCExoWAwDqerC1IdmlwgtEB
	RsbV6A4ChiQTBs42KOjh+Cv78MGNkSwF9zIIwDmlj7PSz3Unn0T7I5LpZzin3WOakK/uf0YBdUY
	kdkq9OKBPqm1GQ0z0z9BIlQviKkdOThZDJfZxtgc0rvdAdCo901MsqP7JvFz+ga9nxRcIeDEQcx
	b2aLgbf6TrOpJ4DRRN9m1tlwuAPsvOE5HWoT0vRGHfP6ouAN5rtVkLOfl96U=
X-Received: by 2002:a05:6214:3d8d:b0:926:5744:e60e with SMTP id
 6a1803df08f44-9265744eefamr343961456d6.27.1798728556342; Thu, 31 Dec 2026
 06:49:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mohammed Ismail <m.ismael@gmail.com>
Date: Thu, 31 Dec 2026 16:48:40 +0200
X-Gm-Features: Aa3M54rIe7sdTZ-zUr7FCzms431Quu9KtGBmyUD4BZm6eUEbqgBsYTj0WMrkNNk
Message-ID: <CAKOr0YSQ4_F7GEXLB5ApHkeY8oc91zmPePR9pPrFjaUS8P=Dag@mail.gmail.com>
Subject: wireless-regdb: Update source reference URLs for Egypt (EG)
To: Seth Forshee <sforshee@kernel.org>
Cc: wireless-regdb@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_064917_920195_BBE52499 
X-CRM114-Status: UNSURE (   6.41  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: wireless-regdb@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <wireless-regdb.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/wireless-regdb/>
List-Post: <mailto:wireless-regdb@lists.infradead.org>
List-Help: <mailto:wireless-regdb-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/wireless-regdb>,
 <mailto:wireless-regdb-request@lists.infradead.org?subject=subscribe>
Sender: "wireless-regdb" <wireless-regdb-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I would like to request a small update to the regulatory database source
references for Egypt (EG).

The NTRA (National Telecom Regulatory Authority of Egypt) has
moved/re-published its Short Range Devices regulatory guidelines, and the
previously referenced PDF URLs are no longer the current document locations.

The updated official NTRA documents are available at:

1. https://api-site.tra.gov.eg/uploads/v1/2026/10/5-Radio-Spectrum-Guidelines-for-Short-Range-Devices_EN-1.pdf
2. https://api-site.tra.gov.eg/uploads/v1/2026/10/5-Radio-Spectrum-Guidelines-for-Short-Range-Devices_EN-2.pdf

In particular, the updated documentation includes Table 4 - Mandatory
Requirements for Wideband Data Transmission Systems, covering the following
frequency bands:

- 2400-2483.5 MHz
- 5150-5350 MHz
- 5925-6425 MHz
- 57-66 GHz

It also specifies the applicable power limits and mitigation requirements,
including LBT, DAA, DFS and TPC.

I am requesting that the source references in the Egypt (EG) entry in db.txt
be updated to point to these new official NTRA documents.

This is a documentation/reference URL update only. I am not requesting any
changes to the existing regulatory rules or technical limits.

Thank you for maintaining wireless-regdb.

Best regards,
Mohamed Ismail

