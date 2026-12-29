Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132B5606A31F
	for <wireless-regdb@archiver.kernel.org>; Tue, 29 Dec 2026 20:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U/UpgpBc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=reFPiJhm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r7We0jd8q0A2f5+JBBcyeRzNpOIci0TywqU2hJ9lGvM=; b=U/UpgpBc5glIC8hveaG2pJ7SPr
	zxUEGMAozNH5+nhgHQUJz2SUC5TgE4XU4LwuHZLPtnD4bXdRCS5ZlFwMJZlo6Fydy9hcmNYH9vewE
	IfP0yDQ7pJL/Hb4R0fHCR/sCfpbtFsYyyun69FFjO7/SfxzC7NmOGGO7Bloj9AvFQySlZjOf77504
	yF35qoFlMdbveYtldSHyKz5lQRXAvOZVJ1l6P7x2c6vS2WJJHM7Of9NEpDBmkG7tm90BVNhuLoVsk
	VaBhCgJkRy9IA4Lp1Lx10QwuQeOur1scezLBcn8ah2DwERqdruqXGPC615zvU83EPHPw8YCID8fm4
	PJnJD2yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xie5A-00000004arX-3Dni;
	Tue, 29 Dec 2026 20:46:08 +0000
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xie55-00000004ar5-2jRh
	for wireless-regdb@lists.infradead.org;
	Tue, 29 Dec 2026 20:46:07 +0000
Received: by mail-yw1-x112e.google.com with SMTP id 00721157ae682-8b7d0db49c8so55797937b3.0
        for <wireless-regdb@lists.infradead.org>; Tue, 29 Dec 2026 12:46:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798577159; cv=none;
        d=google.com; s=arc-20260327;
        b=DvsREdtyfxQ67b9O4HtB3F2KKi5jc+RzSPKg1CqMShvJ0q5QLZKxqi29iPfVcuqGN6
         0ffRi4Q55a5JZ/TYt+gNdPf33NnjOleAwkyBldYkinqDPLiSMS3nzTOqKKBUA5qkV0tR
         GFehaNOERrNa/+os5mLG7QkPG+NCE94tZLY+et2av7cUXVsEo70t38Ey/MFH3vJEHUmN
         RLOh8XIOetk2JJ6HH1KPXOJO9CropSVVAFi7i3GArnMlwmC+d4PS1b9NOtzpFWUsXrkJ
         3NNzJ3MzdBfnfewkTdvrDHFciENsCO0CJ4VxvYBd8WnULSOSOinvBo8puS42xsZjNAn/
         uR0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=r7We0jd8q0A2f5+JBBcyeRzNpOIci0TywqU2hJ9lGvM=;
        fh=kKlaM+yE57PeXHMnEE3lD0I80WAceK9SfWRw55ou+wA=;
        b=RzHYEC8f0gh/JJLS5TVqC1BN1O1ZBoB19VHxMv/a1hdc5hKej9pE3ey7QCFsvN2ADL
         wKiCh/IEUdIt7bDZPnrv+tuXsbKyp/PhynhKKLmRvivCgjPOKop1sZYTghEVKfZ//HsW
         9GFUtBP8kLNRttj0ZXhB9/8CUAle2cG2HvLg0rqi9cEWrosfAajbGWKHt5LHyxVc9AQw
         fW+p5xsCQJjUSjS7gp2pcf3r3c4N3SZlAluw9nf28mC0wUieMxnu+h4pKApJAwbfTj7a
         FKJHkaM+bci77eyAkuJC3YGqB4dCgc56SPS0bw/+pErkXQ43VYLvB9QaTqNu3b3dsmGy
         d3FQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798577159; x=1799181959; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r7We0jd8q0A2f5+JBBcyeRzNpOIci0TywqU2hJ9lGvM=;
        b=reFPiJhmsnZfONRSL1LGJfEiK6XGbtJwMTzTWV/vuVmrphKaIVYQ2g/FKlE4Xqw46i
         mHMN/xtWH+q/6KfY29jFExry/CuMY7tVbXX4fAk9PF/Pmj2QyZ3LLvMggbPd+Zok/UEc
         FviNPuvC6OeTImIndzWMBwQsWEdJCktx6DzogWTjSxtk41CWHJ37yQaAWwN4/8oE1Srd
         gEkB3AFhc1yT+BM2snSgl65cgy8UeV2FTTpFVabNRhwcs+9yBYv6LIuPnXLmb2smTvHG
         xL4TuDPGIcoDcg1SyJZoSLVjDNccuYGx2o0lmfg3tUwOlY0NPrujtyURtjmO49B6dtwU
         h2Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798577159; x=1799181959;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r7We0jd8q0A2f5+JBBcyeRzNpOIci0TywqU2hJ9lGvM=;
        b=sBzttNhz7pC9OL3gTdMn6WIu6aRTk4yERD6on4HYQ/v3xNw3L4f9zHaIygrEXtEOtx
         C/d0NVqw5jbfnj/7/ERPP3z3QEGCnBiEiSmZp9sxW5j0CEEej0YlGs+VE9Gj5N9oTeXU
         KPkD5qhd51lQlz3n0NJQM/jSkFn3h4sNVbxh2MAyutvayMY+8We7fFyVbB1d/2+DLNtP
         A8HNqpogrN2C8t9MJ8SE4rsKq9xkiuHbiA8nzQHSjqplBxgSX8PMwCoEHEfG3ix0sWOU
         7dRs8xrCI6RPnVvEwUdl3g7RV/IJ8w65AadlnDlD/e4X8vIOp3RxN0coV5wz2b/1nNA3
         ds5Q==
X-Gm-Message-State: AB4q+uHNQpWs7mdT0qkf7D2yLwTWCDbSqhSE5U4LxnpfwiQ3sgPnz5u2
	4hwcvoXe655A1aFQ4bhy/Kk9D5TS1VubcLXmiZK3PYjUA9ln63XDEd+bgia7y6A69hKVwprTYg4
	+2GwoVEcSAuJYr6rAd8rsWhckn31iAbI=
X-Gm-Gg: AZFdTZfoS20RWw3WG+vX0EdWwurH95TU3G0PpCayraAEqG1fm770BQFe5DujmO3rogZ
	HR+IOUFq0+6pNSQniz9Ub0v3xc8KA0vSE2yMu+Tdq0ynoiaGgqpa1OVtYrQO60/KYZHLvPaMcPy
	3PE/++TFWOTGkdCFD7gp/KyzxkrWF7TNW3f57yz+t4H51mTZoWeVXPMxOoraIxE3mZP4F9Ar9Ae
	xpwle1apY5BNphhdxG5WRKDFx0F7IIz90eoypE77NSlTyn2L8PjZRlnV2eaYGO4Qp8K34XNA0NJ
	lT3gk2uSaxohNCXxF+JFsyjFI58JozjNsYoRgpwadQDuy7ox7Ka3cxw+u/BTxvk96IlR9Lt3swW
	9/HacwAiKBwSIR8+ExwsNJC1Px5ZiY1kf1gjuoCyImv4LKWhoFH9fgBGLv0Q8i2K4MLMmWEu/7y
	1l+aEHtvt3tgYxRw==
X-Received: by 2002:a05:690e:4106:b0:682:6509:af01 with SMTP id
 956f58d0204a3-6826509b92cmr1632400d50.53.1798577159221; Tue, 29 Dec 2026
 12:45:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Aashish Sharma <aashish.sharma007.as@gmail.com>
Date: Wed, 30 Dec 2026 02:15:46 +0530
X-Gm-Features: Aa3M54pQoSMjMI8R0s83sX2OzYRqg0DNzvXcnKFwREh37ggpZbAE8oCocRkObdc
Message-ID: <CANTG8c2Zr-WD9EiwbpAoksE99TuMngKtkM5jqJDCLqLMCftRUg@mail.gmail.com>
Subject: India (IN) 5 GHz DFS region and AUTO-BW: DFS-ETSI vs. DFS-FCC
To: wens@kernel.org
Cc: wireless-regdb@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_124603_722783_6FBD1410 
X-CRM114-Status: UNSURE (   7.28  )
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

Hello Chen-Yu and list,

I would like to communicate regarding the preferred regulatory
settings for India's
(IN) 5 GHz entry in wireless-regdb before proposing a db.txt update.

Currently, the country IN: entry does not declare a DFS region in its
header leaving the kernel in DFS-UNSET and preventing drivers from
running CAC on 5250-5350 MHz and
5470-5725 MHz, as reported in [1] and omits AUTO-BW on the adjacent
5150-5250 MHz and 5250-5350 MHz rules, preventing 160 MHz operation
across 5150-5350 MHz.

My goal is two changes on country IN:
1. Setting a DFS region on the header (DFS-ETSI vs. DFS-FCC below).
2. Adding AUTO-BW to the 5150-5250 MHz and 5250-5350 MHz rules so the
   kernel can combine them into a 160 MHz channel and apply the 24 dBm
and DFS constraints across the same.

Existing 2.4 GHz, 5470-5725 MHz, 5725-5875 MHz (5 GHz rules last
synced in commit e78c450), and 6 GHz rules (updated in commit 5db6ce7
following G.S.R. 47(E)) would remain unchanged.

Regulatory basis
----------------
India's 5 GHz RLAN de-licensing rules are governed by DoT WPC
notification G.S.R. 1048(E) dated 18 October 2018 [2] (consolidated
reference: NFAP 2025 [3]):

- 5150-5250 MHz: up to 30 dBm (1 W) AP / fixed PtP (up to 23 dBi
  directional gain, 17 dBm/MHz PSD); 250 mW client.
- 5250-5350 MHz: 24 dBm (250 mW) or 11 dBm + 10 log B, 6 dBi limit,
  11 dBm/MHz PSD; DFS and/or TPC (TPC exempt below 500 mW EIRP).
- 5470-5725 MHz: 24 dBm (250 mW) AP; DFS and/or TPC (TPC exempt below
  500 mW EIRP).
- 5725-5875 MHz: minimum 6 dB bandwidth at least 500 kHz, 30 dBm (1 W)
  conducted (antenna gain up to 6 dBi), 30 dBm/500 kHz PSD.
- Out-of-band emissions: -27 dBm/MHz in the lower three sub-bands.

The problem being G.S.R. 1048(E) defines DFS only functionally ("dynamically
detects signals from other systems... notably radar systems") and does
not name a specific radar pulse-pattern standard.

Under Telecom Engineering Centre (TEC) Essential Requirement
TEC59432610 (notified via S.O. 6180(E) on 9 November 2026, in force
12 November 2026), conformance testing is separated from DoT/WPC band
and power limits (annexures defined in TEC/SD/DD/TCP-222/02/June19):

- Operating frequency (Annex-G1) and EIRP (Annex-G2) defer separately
  to DoT WPC G.S.R. 1048(E) and the latest NFAP.
- Radio conformance (Annex-G3) accepts ETSI EN 301 893 and/or ETSI
  EN 302 502, OR FCC CFR 47 Part 15.407 / 15.249.

TEC-designated labs (CABs) are accordingly accredited under both DFS
frameworks side by side (for example, ETSI EN 301 893 V2.1.1 Clause
4.2.6.2 and ETSI EN 302 502 V2.1.1 Clause 4.2.6 / 5.4.6 alongside FCC
CFR 47 Part 15 Subpart E, 15.407 Clause (h)).

Question for discussion: DFS-ETSI vs. DFS-FCC
---------------------------------------------
Because G.S.R. 1048(E) does not mandate a specific radar waveform
standard and TEC59432610 accepts both ETSI and FCC conformance suites:

- Case for DFS-FCC: The power, bandwidth, and PSD text in
  G.S.R. 1048(E) closely mirrors FCC rules across all four 5 GHz
  sub-bands (including 30 dBm in 5150-5250 MHz, 24 dBm or
  11 dBm + 10 log B in 5250-5350 MHz, 24 dBm in 5470-5725 MHz, and
  FCC 15.247-style 500 kHz / 30 dBm / 30 dBm per 500 kHz wording in
  5725-5875 MHz, which is not open as a standard RLAN band in EU
  EN 301 893).
- Case for DFS-ETSI: ETSI EN 301 893 is explicitly accepted as a test
  method by TEC59432610 and designated Indian labs (with results
  checked against G.S.R. 1048(E) limits), rather than tying IN to FCC
  radar rules alone.

Which DFS region would be preferred for country IN: upstream, and
should the AUTO-BW addition for 5150-5350 MHz be grouped with the DFS
region change or handled separately?

Thanks and Regards,
Ashish Sharma

[1] https://lists.infradead.org/pipermail/wireless-regdb/2026-September/001955.html
[2] https://www.dot.gov.in/static/uploads/2025/07/84f33f09e137fa81930f44bcd5f2d238.pdf
[3] https://www.dot.gov.in/static/uploads/2026/02/b110cdc386d3a4e41c8483d7ffd7c410.pdf

