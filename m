Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E1E606A31F
	for <wireless-regdb@archiver.kernel.org>; Wed, 30 Dec 2026 07:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gH5W80ol;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSzQHhLM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qufnkuIf/wwVnvlp12/Crkzxhu/bxdOxNpDXmCP+Gkc=; b=gH5W80olIArTOg
	HqEay1rjYyWaBRX+iN04YPnHrerTJPyU6rajR1KY/kM1Dpa4MGUAu2+3ZUGDtrg6kqvNUdbhA6Us2
	sHGyr1E1dee0TeU959BU9CueWoLYWAZ7T6WZhiIaK2jvCOWwrcr8imXTZCpH47fngnq7zc8TDdwjo
	w9lIm6Sv2P3UgmNtqBVKtu80esg2zNtWlzeTb+046WA/b3FFWicbBRGI4v8FooH8Vh9g18CE7gTyu
	JEPXKhsFQiqo5mNbVLYHLdFNxMN6o1/m3fG3zSJzIk1KrbJegTk2E2udGeIQDdpGuHAYEU9wzlu88
	XvN6SIQj1prX50N1yyIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioLw-00000005APA-1Lhe;
	Wed, 30 Dec 2026 07:44:08 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioLt-00000005AOn-3dKk
	for wireless-regdb@lists.infradead.org;
	Wed, 30 Dec 2026 07:44:07 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c55e785b41fso1074859266b.2
        for <wireless-regdb@lists.infradead.org>; Tue, 29 Dec 2026 23:44:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798616643; cv=none;
        d=google.com; s=arc-20260327;
        b=U9kXCF06e4nHYs3zDiOv9FqT1/m7vxHyBBL/IhgyjBtFdmE2JyJ2jGSvsklSE1AbuN
         2FH/LsyJCbn0KWpQfFDtTQUxjdgIJbBNHyKt/ZKIDO3yQdDLS0wfbQa8265oh7oNkx9W
         i7F9JcGZJN971gowjRc2iLwG/6cEOOJa5XqCyaxKWlud7bmppx8+ZmSlMh8obSsOzUuf
         yRJn2dozqwVDZquk1qjyoADchTTIbxm2LPq9IKorYkZsMcR2F4awDl8YldJXz+LvpIZq
         +nFms20/tez2S8agfC/PJQklzD58N89FDscYTd0yYyrNAj3oLUbp5RReDBtiWuTQbOxs
         MbHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qufnkuIf/wwVnvlp12/Crkzxhu/bxdOxNpDXmCP+Gkc=;
        fh=NN6FLgyEomEJ9DYc1y/8GR7wH9Gg8hKux+ofcuijpWo=;
        b=ss2aqr5XIK7B0+mMkB+/ZjHneJDa82u/3GSWDW3fg44quPdlSnOsXQ8Ss7rzwq8v6+
         wz6Tmj4Dy9jWJGvc8qOX2q5UQAt7p5u6YV0ryFWNu8FbadE09IyPR/Bb1TaGIb9GtynW
         2JobpXpMIYVgA/wE3wXN+Q4fJtWiGhygElXJw+J6n3dLxmKR+8pkCgHPzOSEV9K/iicO
         5En/v6bIc6AfvhU63qb69aKvHV2cs8qJcyTBwB6Hmr0/8DIpO65vSgPWsnAk4SOTL/Rh
         G3ddp53sHQssQuXrZ6L02vg7PVHV5RGSGucWTkTGABT+3UEdl46vyC6iK7RUu6FhvDV3
         X9cQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798616643; x=1799221443; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qufnkuIf/wwVnvlp12/Crkzxhu/bxdOxNpDXmCP+Gkc=;
        b=SSzQHhLML1hL3r0q+4+Y4KVc/wIEsvjISiLIIjReWfFh/Jjf8dHPGFZAvleVfA0+WM
         Nk+ZXOOiqd+fgUTOUE6QsCGZ3ycGgRSor01yuInlU/llXWdCs+I5enYr/MzBXPBc4ta8
         sLacZo/OM07b6IhFehFMXo710OcMvqPcwDSQ7bURfu31fYjFqddeQGu4MSCBxaUUndjG
         9M+P3pAnK9AzZMBzsDq5ZpoTHORXNBdCWmGneAN9MJM3+ATKLuUTW+H+IdSwXaafSABr
         pnVnS9M2v6XIQFDwemr4m31cAjV5nZy7cq2IG1X1Ifg3m5bN4j4t1FJ/80s/nOOKnQfg
         N2FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798616643; x=1799221443;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qufnkuIf/wwVnvlp12/Crkzxhu/bxdOxNpDXmCP+Gkc=;
        b=AagyW+vwK3boby5+9ohEsJ+ZrT5wk42h9YWNcQwkzd569PqCVofxt6+B5GBYo51IOY
         7G7jvE5TtacNT6UtTy4f+H1OUpkXhc+owW7r2R3tIB3tqCMrKSaG6EWJP9IKhlWyOymI
         tcRTzRG3k83uIBwZQ2WsTiJjwwjgyJ8znR/ycTA72RF6UhMP0cUdMSyXg8EUDZimH/ZG
         tVa2XK4YO6t+GhXm+SLcL+Yc/WLNoOq3qH2PYsCerfIE8iTubLPgmh5tfRdfJmBdOiYE
         3QfPUo6ZgTBjmGqYe8Ho/kPafRuGv2HVtCaFtRu9Wv1JM+fxALA9JJS+dx8J95nZ0b8M
         zfLQ==
X-Gm-Message-State: AB4q+uGJ7s1HLQkYoLISs1/Vmp4/ytcNX3Z2oo8QzqGr4K0EeoKuLtly
	EUqJPrF+mMCJpfbYvj2VBSMT039d8ItK2WA513nO1mvYxY4X/VS3/6ZAGwiNqo0AUzDk70rCDhc
	YlVzEcb0GsBurK9NP/tiI3Wk73wyHlec=
X-Gm-Gg: AZFdTZfmhMlXm//E5IFYsqBFc0Dku/8Ld9HHjXhH5sTKXGj3/4jBBeRaEoBuUFnRsNn
	lEP/v0tqv3EogmE2PhGCrYPkwFIAnu2e84Nniw9NaRHQH4YIfnjFB+sbOLvUUcvnQFf5+zV0Tjw
	eZl+LJnGejEyy1atXq9CxQFCDbPlUsh3VytJIgPevj6caVbEYl9L2T1ZiqBI5TOX3eNYEI2C/7Y
	uUnCvnUyWTOzb7wZQBiJ4cHJ9RLcQ4A5Mhw9t52XcuGu2XsUujlmzb5fA3y7CDAQXjwUrygI6NE
	M9BOQIYjzgzo48FTJM1Z93dCUAmLl05vo7PlSYoxRv7+LW00tn84K7sNndqSLXno9WLHcLbUr88
	lNLYsM7yF4dS8i7ht1R8Sg+wAW/BwZaeiFYlcFqxFfpymbtkRTciF6fSLN08qFoyOtUO9LjWYGC
	TGvPzbXk0NZFJf/GawIoxaSAT1YiaQe5rzp2s9KeNcfpC9/KyglCDz7GPM18XCT8EjFgpomp3L6
	fOn0f5YY2M6p66xbUKJOMv2+qUNA9RtnZqOFg==
X-Received: by 2002:a17:906:99c4:b0:c31:8cfe:9a25 with SMTP id
 a640c23a62f3a-c59ea7be981mr1426523066b.9.1798616643084; Tue, 29 Dec 2026
 23:44:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214074916.1544409-1-wens@kernel.org> <179861085110.18832.232394260378114011.b4-ty@b4>
In-Reply-To: <179861085110.18832.232394260378114011.b4-ty@b4>
From: Ankit Dange <ankitdange37@gmail.com>
Date: Wed, 30 Dec 2026 13:13:26 +0530
X-Gm-Features: Aa3M54rKQLhb3AxwZq-SmtdPfLsVv6isEbhi08azU0mSvHdTx51R563o86vmcN4
Message-ID: <CAJ+EMqqMG0EqOTHdEpGih42igTakSXmE5P4jys7117c639mHxg@mail.gmail.com>
Subject: Re: [PATCH] wireless-regdb: Add ETSI as the DFS region for India (IN)
To: Chen-Yu Tsai <wens@kernel.org>
Cc: wireless-regdb@lists.infradead.org, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_234405_946353_EF53B575 
X-CRM114-Status: GOOD (  13.88  )
X-Spam-Score: -1.9 (-)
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chen-Yu,

Thanks for applying the change to master!

I have now integrated the updated regulatory database into our OpenWrt
build and tested it on our MediaTek MT7621 + MT7915E platform.

The validation was successful:

- Confirmed that `iw reg get` reports `country IN: DFS-ETSI`.
- Verified that the MT7915 driver receives the ETSI DFS region.
- Successfully completed DFS CAC on channel 52 (80 MHz).
- Triggered a simulated radar event using the MT76 debugfs
`radar_trigger` interface.
- Confirmed that hostapd reported `DFS-RADAR-DETECTED` and evacuated
the affected channel.
- Verified that all four 20 MHz subchannels (52, 56, 60 and 64)
transitioned to the `unavailable` state during the Non-Occupancy
Period.

This confirms that the regulatory mapping and the DFS event-handling
workflow are working as expected in our test setup.

Thanks again for your time and for helping get this change upstream.

Best regards,
Ankit

On Wed, Dec 30, 2026 at 11:37=E2=80=AFAM Chen-Yu Tsai <wens@kernel.org> wro=
te:
>
> On Mon, 14 Dec 2026 15:49:14 +0800, Chen-Yu Tsai wrote:
> > TEC MTCTE Essential Requirements & TEC 38020 (Wi-Fi Access Points) desi=
gnate
> > ETSI EN-301-893 (Clause 4.2.6 DFS) as India's primary 5 GHz RLAN/DFS
> > conformance standard.
> >
> > Set ETSI as the DFS region for India.
> >
> > Also update the links to the reference material.
> >
> > [...]
>
> Applied to master in wens/wireless-regdb.git, thanks!
>
> [1/1] wireless-regdb: Add ETSI as the DFS region for India (IN)
>       https://git.kernel.org/wens/wireless-regdb/c/407da9f0582f
>
> Best regards,
> --
> Chen-Yu Tsai <wens@kernel.org>
>

