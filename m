Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FD0606A31A
	for <wireless-regdb@archiver.kernel.org>; Sun, 27 Dec 2026 17:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EMlxPlzH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iNUzmN6d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XyLIcwL3cUYKPdDtRUIIFvi79cj/qH0VEuvIdF+iP2g=; b=EMlxPlzH3/teAeLwl624nYHT9m
	hnyRCFN3PrPKX3UI6qNG/1h1UMyiLUxR3jr7iZqfeSSXDBn/LHjTkZ4vkgSOuqbdKxKdrIHsOciO4
	dMaw9IEFi8dNaRdm1bghX3W7hIFheWAFCO68BNdiYGHaUtEBQ34Pccs98pioSoP7qr5RWl9hr9es2
	Icypl3SY/jAmBwQ5ZZIBNbsLRHajd6L5XscQlwwGvjOzm0gEMgy4ABHK4RZleSsKqak3Myi79w63b
	ylsX9geYsvjPm7uerIAGBvvu5s0VsjLsTM8qamzW+EXgsAywPBzDXeWgFdc/ZJ1ip9izNiNVWtouF
	dE08zB9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsEM-000000018cW-452L;
	Sun, 27 Dec 2026 17:40:26 +0000
Received: from mail-oi1-x231.google.com ([2607:f8b0:4864:20::231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsEJ-000000018bh-11Aj
	for wireless-regdb@lists.infradead.org;
	Sun, 27 Dec 2026 17:40:24 +0000
Received: by mail-oi1-x231.google.com with SMTP id 5614622812f47-588b90147f1so2594403b6e.1
        for <wireless-regdb@lists.infradead.org>; Sun, 27 Dec 2026 09:40:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798393222; cv=none;
        d=google.com; s=arc-20260327;
        b=GJrl09MaL46HK7eSBuxJzyNEhfG9AxWbcRBXvuGo+l31T3GPIprzaCF96ejiik1Ivg
         32mqWZFOpA5dx4UfBw1WHvcl/TdkA5sLl1DX2VWFXmAXLPFD1kv9YT2DQY324XA9mlj7
         ruED6ujnZICBfJAnQ/9wV8JLpdbzeHGlX4Frb15qXpmQwfkOH/LK5PNizouogmNY9axT
         CskaFwvBQ5A5AMGiOjAgeMk75aYTvZqLlaXxT7B1C87rkF9CaEHCGrdrI9MD1tCKyQaY
         p3HiF9lELvxYwUMg4cFSGe1qqECLnqcR/oh+A4Q/80VIQwv7+t9Hb2v55IDR+r/hmXWP
         77YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XyLIcwL3cUYKPdDtRUIIFvi79cj/qH0VEuvIdF+iP2g=;
        fh=4p7mEyxdwHaF5SMr2Ez7jiVp9DHN60LzYqyKxiz3LN0=;
        b=BY6KoSWO66wXgZv1Cz9wDGFdKFvLHNllcX3ygJfWsc5zDvMs/0P8nsH9VFbA5BZBIL
         6pPDDEPxZL6Vqy95MLaTciR6qInciqkf6vjHkiKf59RUwMv1VP/8HFvTQafCnkf1CFVL
         oR/A48PArDCYnWhxyTH2o8NygNelJ/Bu/AMRS/N+hDKwurF+xB9i2iK5fenX0yYtuiJ8
         wlmV55+RKRu0yBWiznDP+0ocwBEmJ5O8LNDgbAktIj3lLB6oaaH6VPfz5sVoGSB/AvZl
         zX4WzOfzrTtESa6REPu+N8nIzZHZbK0Eym4Kna0e0w9o16I52kXfPmu5kfUZpIu1ynl9
         6fcg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798393222; x=1798998022; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyLIcwL3cUYKPdDtRUIIFvi79cj/qH0VEuvIdF+iP2g=;
        b=iNUzmN6dDGV3HhiQmskQ6s3C8dqYMAZEYlRcAqsBis+ZavKlUp2zNHYfvG/iiC9XTj
         8El/d+b1M91TpxpOFTKFygx9tMuOihXPj6Cd7P7uBsT090OvryrocMUVHSLXlfGQ+9zv
         a0NFcCurawBITJQId83IUAUaNMYDIT0MiqhI9GnoBC713m7kzBoN/DtG/rkeCZ2avcTu
         71oz/3svlZrI904eZa/XXuCrWX7a6P8r6vrlrEgBSGXrg3MfKfhCDi1Mnzs6b5BfIjzo
         ffeFk4l+iKKMTmEMY0vfcpRWWTeI4acl0fk/0iEoqiqal/EcR2lMdvfUWgnNL75NpgNn
         NQjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798393222; x=1798998022;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XyLIcwL3cUYKPdDtRUIIFvi79cj/qH0VEuvIdF+iP2g=;
        b=e88tuFqzy8OQMql+6QPW3rERekjygu9qc5aiC0Izq25zQsdlXuILoZl58o7/xHgjID
         FVqoalr4DEqlOKh5wFUQipD0cUKHC72jrX0Aqo34AqsZGCKfC6nXR4RHBtixXLloklbZ
         Z8vfVPHmp/J3ZopOxj/7VWKGO/U4ar4cAmo+ezJA05nTDwWrmCK0U2cRkUS9vSrvJPH9
         ZNlZh24H7OPeAfcOWpm6BEIQ+rDaiN0E6e+dTsTVRUChkGlyB/0WQTog1+AVXzSFKanh
         kRFsvBBMj2a7bNXF2zrauEiH4UmE5ifMokqeg2PQDBpVavcMSPjGXUMBF3l82uSHPpJ4
         dFeQ==
X-Gm-Message-State: AB4q+uGGzqBtUNKvsgLAkvAcrTkPX6GUQ03trxECe5UCI5z5YWUBQpuN
	69KVHBQcFs+logfDxzPb9E8oyCqnlU+/hQwJwUsb9rIZFpuOb+O6eaVSmbmxMPSOTew30Evp0Cg
	c273FozbreF1gURFwjzG+qLC4HmriUoBEryZzdd+sfdQu
X-Gm-Gg: AZFdTZdNpz7l8RdllkjxyLHCzSobzau41pHTkw7FsUW6RZHSP43TshJpp1Wep7+Ig6i
	hk5PNFvHW2cp2Wcvx7GsWNCqt8pXXg7bJLPZUAKCyG7YsjNwYKs2uxXPkAxf7x2KepO4X55U7/R
	aBaAcigid/Tg60S+G28SOT2zM5KB1hOCd0zOyRtvRzC+yl1t8aelb658DnFfFKXe+64k9ThBgIe
	M6h/LMgtsao3eb4uMaK10RPASqI1s+Vh6aE/glIM7n10JJvn6hHHaeoVgwrfXSxBtvMhR3d1mS6
	Bmb9JeioXk231fMhxxIC84HAAYumBLqC6rjixJaLgNEy/ULXDdTpe6I0VeoEXvUoq4Xto3/F7pT
	V+B9FuCbeWK7Eztr/mxno2gpqcmUECWIWk3bjXd5G/abiYILqDOyBXp+bqPRNYNKIJM6KjwFtfa
	vzjN5rW+pkCqXRbFJk
X-Received: by 2002:a05:6808:1388:b0:586:9fd8:da63 with SMTP id
 5614622812f47-589a4e832eamr13959435b6e.50.1798393221847; Sun, 27 Dec 2026
 09:40:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mohammad Alhomoud <moalhomo@gmail.com>
Date: Sun, 27 Dec 2026 20:40:10 +0300
X-Gm-Features: Aa3M54qQ9a0H3JD4-Q22YXPV13rPsP7kC_D_nmroxidmKqX2BcnWbmgWXKE7Cy4
Message-ID: <CAEAEWWvOXxk=Bu0=F233pDiOQh-Yg7upu4d8NrcfyY2DWPKf=g@mail.gmail.com>
Subject: wireless-regdb: SA is missing 5725-5875 MHz
To: wireless-regdb@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_094023_503162_18D8F3E9 
X-CRM114-Status: UNSURE (   4.40  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,LOCALPART_IN_SUBJECT,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

The country SA entry in wireless-regdb has no rule for
5725-5875 MHz, so channel 149 (5745 MHz) is disabled on my
system. My router's 5 GHz network uses this channel, so I
cannot connect to it from Linux.

Adapter: Realtek RTL8852CE (10ec:c852), driver rtw89_8852ce
System:  CachyOS, kernel 7.4.0-6-cachyos

Output of: iw phy | grep -E "MHz \[149\]"
  * 5745.0 MHz [149] (disabled)

The CST WLAN Regulations (decision 474/1443), Table 1, allow
5725-5875 MHz, indoor and outdoor, at up to 25 mW EIRP:
https://qanoniah.com/en/File/jw5DbJMQVKLza8bovdkYq14Wy-WLAN+regulations+

(This is a copy on a Saudi legal database, not CST's own site.)

Suggested addition to country SA:
  (5725 - 5875 @ 80), (25 mW)

Could you please update the entry?

Sincerely,
Luchnik

