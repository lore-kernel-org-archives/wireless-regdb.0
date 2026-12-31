Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BBA606A31F
	for <wireless-regdb@archiver.kernel.org>; Thu, 31 Dec 2026 11:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qmYTmxmu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQKTo67I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4DZpuQwOw85QbOThydyQ8xOpcxsXLkLD454N8W3pCto=; b=qmYTmxmuIUBE/7aA8Cd02KmyVX
	yXOfyDeJfp3Lor3zyRWyhIDTKIext5bibHwoF38GWegozDIoxPLZ8riDkzjzKiJ4SGl8Gxa1dY8W5
	vUa8UkuzZj5CFzw7zZODV/S7XLV/GgleumRypNCi6BlBiKGmmwndqPuZgfK/TSb1uoy/EAg7g7fNA
	Iu8cmkOROJDs3iGBEaBZwHPPDWWeP7sBdRs0qXRZ2lt3PVLrqNPwUpFTaJsjzYobV27G/lTJqU2NO
	lmWYFn+j+ut93VT8KW8m+nq0E86ES9vMtJFLbofZDXmuAOOW/k5Q/M1HoqXdt6MBJbXzoojDYLxfM
	c0AZltwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEVV-000000002tI-3n6M;
	Thu, 31 Dec 2026 11:39:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEVU-000000002tB-2UUI
	for wireless-regdb@lists.infradead.org;
	Thu, 31 Dec 2026 11:39:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A9331601F0
	for <wireless-regdb@lists.infradead.org>; Thu, 31 Dec 2026 11:39:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6294F1F000DE
	for <wireless-regdb@lists.infradead.org>; Thu, 31 Dec 2026 11:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717183;
	bh=4DZpuQwOw85QbOThydyQ8xOpcxsXLkLD454N8W3pCto=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=FQKTo67IQaP81fwo09kgx3d91Ry8ZcnRU7psaacTxh5XBfKbUdOQp0lAoEolwXbVe
	 YpL8ZKvMsLeAXKwuyN4byyChQJUVLvFp2CEcB2IzNOMX1sPqQSkr18df8u+vAthdQs
	 gPCc9J0cN3UXtmGmVGgVA1mQdkwi4zc9pPtFFUOXaAwzgt3f7cRetYh6r+X25vMcBw
	 P6GTCO9yfqozJM6zc0FCUSrGQF844Mn/VMFJ+PgnXPI8p2mNFYtevi/rZeanZPNcAC
	 mwQwZDcQ4HD1zE5XjOowZFXWD/YAd++AAMgBKd4EL2FBcdPJ1bb65FAkWfWwrCffol
	 yEe5+eVtA9nBA==
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7dd8bc634c0so2065144137.3
        for <wireless-regdb@lists.infradead.org>; Thu, 31 Dec 2026 03:39:43 -0800 (PST)
X-Gm-Message-State: AB4q+uEFBWXP1woErIlJ9RcekFpgGSyYbRZtzUDd11gJcSJHAp9nwFx7
	KuQ5f8rtf7a5DE+bVlJR4MBWEXSRtE+LWI+9EJvq7NBiaw7+HKY21BmI+b9CdrvclaQszgoFgwf
	bk81cx99zmrey+x2AmfrZ6HIM67nM+QQ=
X-Received: by 2002:a05:6102:3f55:b0:7db:d7c:d5d5 with SMTP id
 ada2fe7eead31-7ddbfcad0c1mr7263930137.0.1798717182610; Thu, 31 Dec 2026
 03:39:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229071909.3793879-1-wens@kernel.org> <CAHrRpun5HB4MJ+BE5gP3B00Jj9khPwpcx=9tkH-+2rmDBc14Ug@mail.gmail.com>
In-Reply-To: <CAHrRpun5HB4MJ+BE5gP3B00Jj9khPwpcx=9tkH-+2rmDBc14Ug@mail.gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 31 Dec 2026 19:39:30 +0800
X-Gmail-Original-Message-ID: <CAGb2v652MFedpSavUOcFfQEVsWSKCp5d9dPj=DiG_EZWNJGToQ@mail.gmail.com>
X-Gm-Features: Aa3M54qEI8DflDzYogcjbtxaLDNVvcjwWn5D1IigdCFMp3JCj6NQi6eeojf3I2M
Message-ID: <CAGb2v652MFedpSavUOcFfQEVsWSKCp5d9dPj=DiG_EZWNJGToQ@mail.gmail.com>
Subject: Re: [PATCH v2] wireless-regdb: Update regulatory info for Saudi
 Arabia (SA)
To: Ping-Ke Shih <pkshih@gmail.com>
Cc: wireless-regdb@lists.infradead.org, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org, Mohammad Alhomoud <moalhomo@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: wireless-regdb@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <wireless-regdb.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/wireless-regdb/>
List-Post: <mailto:wireless-regdb@lists.infradead.org>
List-Help: <mailto:wireless-regdb-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/wireless-regdb>,
 <mailto:wireless-regdb-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "wireless-regdb" <wireless-regdb-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 3:24=E2=80=AFPM Ping-Ke Shih <pkshih@gmail.com> wro=
te:
>
> Chen-Yu Tsai <wens@kernel.org> wrote:
> >
> > Mohammad reported that the country SA entry was missing a rule for the
> > 5725-5875 MHz band.
> >
> > Besides the missing entry, the existing 2.4 GHz and 5 GHz entries are
> > using old band ranges that line up with the channel boundaries, not the
> > actual band boundaries commonly used in regulatory text. Also, some of
> > the power limits are incorrect, and indoor restrictions are missing on
> > the lower 5 GHz bands.
> >
> > Update the rules to follow the regulatory text and references:
> > - Band boundary frequencies and power limits use numbers from the text
> > - 5150-5250 MHz bumped to 200 mW
> > - 5150-5250, 5250-5350 MHz bands gained NO-OUTDOOR flag
> > - 6 GHz band reduced by PSD to 200 mW then further reduced by 3 dB
> >   for lack of TPC
> > - Missing 5.8 GHz and 60 GHz bands added
> > - wmmrule=3DETSI added (per EN 301 893 in RI117)
> >
> > Also update the URL to match the updated domain name, and add the URL
> > for RI117, which gives the technical restrictions and applicable ETSI
> > standards.
> >
> > Reported-by: Mohammad Alhomoud <moalhomo@gmail.com>
> > Closes: https://lore.kernel.org/wireless-regdb/CAEAEWWvOXxk=3DBu0=3DF23=
3pDiOQh-Yg7upu4d8NrcfyY2DWPKf=3Dg@mail.gmail.com/
> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
>
> Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>
>
> > +       # Client max is 250 mW, capped at 200 mW by 10 mW/MHz PSD at 20=
 MHz;
> > +       # RI117 also mandates TPC, so 3 dB less without TPC
> > +       (5925 - 7125 @ 320), (100 mW), NO-OUTDOOR
>
> Not sure if you intentionally keep this unit in mW? Other rules with 3
> dB reduction are
> in unit of dBm. (Not really matter)

Fixed when applying.


ChenYu

