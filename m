Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749B3606A31F
	for <wireless-regdb@archiver.kernel.org>; Thu, 31 Dec 2026 07:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FMlB3y6p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f7hivZtA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J18mb7aXI5rl03NSF1eQ4wB5qdhRi7b1AUXfBJwlH2M=; b=FMlB3y6pg05qsrFzm/l09+p4ic
	+clb1e/sZslRewpLzOizxx5KJmQEenBOp77hZVhEK3DCkRRm65qnh7XXNHDiI+Ks75lYJ0FVoM+dk
	PYpkJvCN3K3YO/nDSX1QcYu6alnaTXSn6Y7yeTGYF6vyDDsbzqcVUicj8E409LiZkWAJq1rxx5ldn
	AALTGSY1YRKWMeLcPESSUf5K2vv32D/bmHOGxMjmRqW1/a2Qynhm0PLG2d0Xicu7lsUrAvKD1l2Me
	RKoaNFOtVGJUhrklBzOzKqyJoQTmb7cwtyi1HrzkZqWJkxHgi9vFOBrY1myT0j4BhYoT81cE+pbUv
	p3h0Y3KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAWn-00000006zYR-3hXM;
	Thu, 31 Dec 2026 07:24:49 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAWl-00000006zY3-23ov
	for wireless-regdb@lists.infradead.org;
	Thu, 31 Dec 2026 07:24:48 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so5927410a12.2
        for <wireless-regdb@lists.infradead.org>; Wed, 30 Dec 2026 23:24:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798701885; cv=none;
        d=google.com; s=arc-20260327;
        b=XBq6drDMFWgJBN83VmGFfUUzUw7DrVj1B/z6xcamU5MlCJWeaAeoZICmSHTN7O/F9y
         M6OQXoBWEP9/I/krZoEclvgR3au9MpaK90u8s4AYYV/Zg+BpIzfzpIyKmEH6oHhEFDce
         tsEi3MZd4qEOxpge2U4qOI8zRdkwsGqDS/Ft5EezN7I492fOvW2xDC8yTHrMxqLJkPzK
         EDjuwxYW/mk80bXp1Ig/SR1113DLxTM3Y6l/BckT1OC5t/itAk5C9bKzIgUnKkPIrLKb
         PEvuttSF12p1QHTwfkNuDEeXtrZADch4giSCBaB8ex7w5YA45NuyKZRolAe6hlWfHAB9
         p1IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=J18mb7aXI5rl03NSF1eQ4wB5qdhRi7b1AUXfBJwlH2M=;
        fh=wBDEfDH76IdXeTlkpSagFKx6HzIgJTiysraYtyGADYE=;
        b=stryllZ0Qbu4Tc70Np8iAGrVhcFV2ajNvg7PUhlArYBsA6HtQt/dPkb6eInRCBjPx3
         kF7teEtB36cBX6rZoEhqSnvv1Uy05G/F/xibj/2T95GR6rUQR57BROlnH2WhjTdL7o/A
         EwHGw2VS11R1X7Z12iqOe0N1Mpjax6yrewERpN69szFiCiWgyzlBEXPzkaxo/tBP9XA1
         OpOxkSJ95dv8MVvPMyIBXtUGyNUv87wJp+/zqWop1BhEaF5D2I8JgghgdFoCpwo6o+cQ
         SxJ0rwgedQqUIoUKmeRFVf1ey4uyPZoNlCKEHOcEBRIrSatUJlSE4ve2PrKNtbFr8OU1
         wc/g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798701885; x=1799306685; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J18mb7aXI5rl03NSF1eQ4wB5qdhRi7b1AUXfBJwlH2M=;
        b=f7hivZtAcNTCl9b4XIO8K14udTE5lKU0yS68nLvOZs3x76ia6ptPZwiyw2hJZD9XDQ
         GFEPnia0tWAq/f8opQWRDYmWJMUTudS28qgLi7B8L8jV+hAZ2fYTJ4Bjvz40yL6Jd2KO
         K9aLftCotL2ghlb4Zs8lPZdaswWury6p3OIXWX7BfCcJzPjJik12NtvPgCn3j0lUHHYX
         jqr6Dl+m+1X4XAlalKyMLCX5fzKZ9nSJa0k59vPo24CkBdb2WEftjJyM9gXUTtQNkzMB
         coVm+yqmxGGW/E0DQNytPKXdgWneCE/kI9o/unk4X/vrCtJF56fxJXbN4386hFEXnf/H
         q4Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798701885; x=1799306685;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J18mb7aXI5rl03NSF1eQ4wB5qdhRi7b1AUXfBJwlH2M=;
        b=WDH/pLKjo2uuYEgEPiOXS9tkXFAJguof0EDkHSPZBlIiacEgKgRWEa5ZPvOgbye2Wy
         3UFFyj4nsaGVq6SIaZrILA0R7M+ZovbA6vwPya+LdUp0Pvm4uNf+oXTt1DS7JLGu8DB6
         Wre22kZsVJNZDDxWeKFe7JAAGVTv32PvMSs61Gl6nnv7uXyJK3wTrCW+IuSEACWTWbpm
         01ybG7pTR/YqR23TI2rgfJZYETvghBgenkuqJzRZbl6Tc4PCcfPk2MY1QUn4iCjVhv0I
         FTwVJ2w9Z/JvINci/tN02TvrXXkk8eT4BjeVBMvue8ROZ5WVWdSlbpnDl/S1TGiarfdX
         /Xgw==
X-Gm-Message-State: AB4q+uH/BOYkjSDfrIVFGrmlRMxzmIhlxPuPz07y+MGoT9W0It/Rm00c
	CkFzSUUmVVpOWH5T9SrFEciaHvLptDjnYfa74J4AJb4YKoAUREhLav8S2WyiswhjHHrPwa67RJ9
	bhsX2RzKW8SQq1yn7CuUr2WLZ8bIrxZk=
X-Gm-Gg: AZFdTZd1YI4TzbkUzKqbX8E8SvfzT+VPajKwHM67nusWBVk5ytHNIZ0rhVb/w7Tx+Eb
	59KF3CEL0xQ26cP75KHmG0MHSh2r/UmDf7Z2g0W2G5VGqcoINU/8pIUuYDzti3vuX/CvBK0dKxZ
	Yyg+ytCRihSwfCUOiLTEgo5OsMwyZqU7/bIKlr2QOZZQ9cSOZ3jJKzAb1Zmowpr7/XoE8yhssRf
	x9iWV3B7gTsCTK8cLFrrnisyHkqoBeAxX0zX2S+QeOMtLaxspHjb6eBrqzj6CkkOa7mwAkk3699
	aRZyTK7Emk90OH46AzXq/S/RM1Numgo96d2BKOQTpgQ/aLlJNT1N1/TxA3Ql+0F6ARqgHpZXqdM
	PNC3tvgQPpya3lRxMuDMcw7vi/1NzXB1nqgmYvOKuT/+l7+Obx5MyWFidXBzgpvXwZfuidKHSyy
	k88nc=
X-Received: by 2002:a05:6402:1d4d:b0:6d3:c664:4b0b with SMTP id
 4fb4d7f45d1cf-6d3c6644da8mr14381990a12.42.1798701884986; Wed, 30 Dec 2026
 23:24:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229071909.3793879-1-wens@kernel.org>
In-Reply-To: <20261229071909.3793879-1-wens@kernel.org>
From: Ping-Ke Shih <pkshih@gmail.com>
Date: Thu, 31 Dec 2026 15:24:32 +0800
X-Gm-Features: Aa3M54rU05ZO0aJUnSzs1r4z_IKHGe_LVkSxtKefFdTsa4wladupMa_wreqaSO4
Message-ID: <CAHrRpun5HB4MJ+BE5gP3B00Jj9khPwpcx=9tkH-+2rmDBc14Ug@mail.gmail.com>
Subject: Re: [PATCH v2] wireless-regdb: Update regulatory info for Saudi
 Arabia (SA)
To: Chen-Yu Tsai <wens@kernel.org>
Cc: wireless-regdb@lists.infradead.org, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org, Mohammad Alhomoud <moalhomo@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_232447_547306_6B45B54A 
X-CRM114-Status: GOOD (  12.75  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Chen-Yu Tsai <wens@kernel.org> wrote:
>
> Mohammad reported that the country SA entry was missing a rule for the
> 5725-5875 MHz band.
>
> Besides the missing entry, the existing 2.4 GHz and 5 GHz entries are
> using old band ranges that line up with the channel boundaries, not the
> actual band boundaries commonly used in regulatory text. Also, some of
> the power limits are incorrect, and indoor restrictions are missing on
> the lower 5 GHz bands.
>
> Update the rules to follow the regulatory text and references:
> - Band boundary frequencies and power limits use numbers from the text
> - 5150-5250 MHz bumped to 200 mW
> - 5150-5250, 5250-5350 MHz bands gained NO-OUTDOOR flag
> - 6 GHz band reduced by PSD to 200 mW then further reduced by 3 dB
>   for lack of TPC
> - Missing 5.8 GHz and 60 GHz bands added
> - wmmrule=ETSI added (per EN 301 893 in RI117)
>
> Also update the URL to match the updated domain name, and add the URL
> for RI117, which gives the technical restrictions and applicable ETSI
> standards.
>
> Reported-by: Mohammad Alhomoud <moalhomo@gmail.com>
> Closes: https://lore.kernel.org/wireless-regdb/CAEAEWWvOXxk=Bu0=F233pDiOQh-Yg7upu4d8NrcfyY2DWPKf=g@mail.gmail.com/
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>

> +       # Client max is 250 mW, capped at 200 mW by 10 mW/MHz PSD at 20 MHz;
> +       # RI117 also mandates TPC, so 3 dB less without TPC
> +       (5925 - 7125 @ 320), (100 mW), NO-OUTDOOR

Not sure if you intentionally keep this unit in mW? Other rules with 3
dB reduction are
in unit of dBm. (Not really matter)

Ping-Ke

