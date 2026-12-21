Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB4E606A31A
	for <wireless-regdb@archiver.kernel.org>; Mon, 21 Dec 2026 09:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G1dg6HYz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XP0S95Rx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1JE34s2GJE6EuZHEZ2KaeI14Ss15NYssNhUuYZ5vwac=; b=G1dg6HYzsA/w5V
	NNgWn9BeD6tCRrt7iYkRlvNiWyZWF5w+3Pfo4ozoSs0JuKppaq9HzgQ2wH+/2jtKdwi0z2ScwrB/e
	PXNgzxb51gm9BJ5MOfH43lszF44FwKVr42S05DAh2W4y4PHKtEasdz1wTP/X4OL/LJwAXgDnijq8m
	i20iHzhWuoUNUIsRR/vMHibNwpDsPm8efUoeIfLzjM09K+dNDqUGMLEkdVHDIPdvLW05cCH1Fvx++
	lJ2LHAkF+MWk1fjJQCOeknLJODdIHP4XDnOkGrSyk0+J/dqODyYlRfApIcNFiNDiZP5d3kR2+5wWs
	t+prOKDSleesgLbGLqZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZvl-00000007ecL-0sRL;
	Mon, 21 Dec 2026 09:43:45 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZvf-00000007eaZ-3kqQ
	for wireless-regdb@lists.infradead.org;
	Mon, 21 Dec 2026 09:43:44 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so4087106a12.1
        for <wireless-regdb@lists.infradead.org>; Mon, 21 Dec 2026 01:43:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797846218; cv=none;
        d=google.com; s=arc-20260327;
        b=rm4k6xSREmJ4K4aW+fl/BAgDmiP8tsLPm43XUw9rvv66Q7MmoBBsrWgoYdxKlcJXUM
         s30WxMGu/FvXAjHAbFA6Au9Sf1CYVMFqe02JU0fEJVo9foQ71velsiHLJro7NgOuVjKL
         dDRSeQU/OqXMEVvTgUSEHlSCrqHWHxMP1/bqxyEpxMylVY+yB4W/g91Kml2OsjCMwKuq
         NmH5nZQn9tqUxO64actD3wtveRFscUOv3jJhX3DqWg0IjlEZ+sdJh3iz0YY8/xXREG98
         X42KDpIVcGaA2D8KibNebVylVd6HD7m1z+sahdSkFb5LAElyufcxB2GU6FAh22ZxIDXa
         iIQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1JE34s2GJE6EuZHEZ2KaeI14Ss15NYssNhUuYZ5vwac=;
        fh=WCpY8mdSoCZ/hvf5QfkmSRLirC1c8/+9oR3A2IA6MLE=;
        b=VfD18I+SHls5fB2cVBxPzGsbtPOjdLcRc7lmU6eQKWyIncsZa33z0npztZ/B+yLgKB
         QNahVABz7IcB9q9aCQ8JhMs2mKYy5Zj1yrTAy7s1slxfEiaNVKYSjlBTO56Onzl16ye5
         JUt9KvdbBlRZtKI7CG/1C3sxOwUl6C7HbT1ToDw5JhI8uMldDiwhFkQhCDAY9zr9ZB+J
         JWVoxMMT+dfATKfZD6NSzsKWrAn6eMljxe232yssCBkiBRhuRfX327tN6ju3a52D6zUx
         3CLS4HeykqpWyg1Rrs63fSpyfNnyXQUf/SFsX8642gXNYrw5DG0wjHqRtQpUlwRG2dCF
         N39g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846218; x=1798451018; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1JE34s2GJE6EuZHEZ2KaeI14Ss15NYssNhUuYZ5vwac=;
        b=XP0S95RxWgFpsxYdSU+ZwePaf2GluHcRQShSJdVYJ+rrYRxt+RJTpFHNHTq3Kp6HLV
         fmIUEJ1il+3Sb1ChbQQ0OHdb5F5QbFPHsJdcwQDIvQP25PUtWIW82lnxk+Nm33yOaU5/
         ZRGFlIwS8e0cS84EzfLDZA/2dq+ISXSojBsHb4fgGIR+gfSFDaaHqgJz5UC9UfU+rLvM
         w7YKS1W/M6CdCjVUJB29NyE+o5pF/W8EslwOoI2fNTnjHf87REGx7M8+xe+MxmYMsamg
         K+00wiNzwg5ZH+zYTHj3AtfN10SBajHRFsvj5PFW/z3OAYuSBywgXuXL4UrM694Rjkt1
         7u0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846218; x=1798451018;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1JE34s2GJE6EuZHEZ2KaeI14Ss15NYssNhUuYZ5vwac=;
        b=eegkNyfa/n8uwMnT+pR4Xus3Xu7VMDNnIeMpDWldkwiP+sG2u7T04QiSwJMvet+Tpz
         h+U/nPSVH5ZlXmnkNMbVnL0PEe7S1pfIfnL1Zaptxp8nmfSZajJ0w/66VQH381M9KoMR
         EqwVnqJHZF9D/kOpLBIEz6YWZvYREUdppzaDyZ1GEShIPQnMjBGhI2jnt62ieBbpPN1P
         20IhcD5UySaajETxLBEeVyK3cGUCfKHcjwRurDBcZ2sXql84VDb4waII3FYZQAkF1zv5
         sx72v8fMpDhJHtuNIexkyOsGlSGwV3yw9ZNtiwEnY7AREQgBdB5S8NLf0pVy5VeQYY50
         N4QQ==
X-Gm-Message-State: AB4q+uGJY0+LrQm8JacGKngeFQj5hWVupVAxFryAdVQPRSdXaDQt0A5j
	GkixeamfZhKqYOEurWlQfDeyHTvqbGSaGu00d98Vh0XNH6p9+gzc7KoNGE16xwCAJfjf3YPIDpX
	RadTw04KDdgm809YCkJ+FiiN/mSb6vyc=
X-Gm-Gg: AZFdTZdkLwUVqejwF2B2/Amkk47PZtSRUARv6R5tHxUvGjJCxeT1etg92Ld9bsu2Sg5
	ubLjgAPCwf6P4ASZSFlen8xyfsY6AXAjauJ8LzngRR5jQSbUDZvme7IqL9+sHgksMvdz83BeIM4
	p8eD3d25RHQbIek0CkI1/YFdufCN1fzkggz/8IQqFZ18GeDXmhSVwcCejsObgRtFLmMJ8JEK+bH
	F5BHpBNxJBlDs/lFuDEeJMMs5bx0G8HOT/oocs3xjlMnraOotMivAhQ2ITLbupZAn0iVrNxbFLP
	DOfxSeQiOlus16jz61vcQXF6gSvn0BKHOUP0L5FE7E9jxzS9wnBhMG8TY5IrGJDYdEpcM6Y8Mf/
	SVXqqZxZI8T9dNx0lGRIhM0XwB0xYssMfJim/aqTmjL51xUnaTeWVLoLFdcTm555jL4zA5OCooO
	HR5CDn0o4bjy2RUAke+t8ndQY5QerRtfnKM9SayNI3qYCKksHwqm5ixdqdDQQVvlgWwfTNFRczQ
	JqqW3zz24yg/GxXvWDszovetU8TQKaQkg==
X-Received: by 2002:a05:6402:1f49:b0:6bb:579a:c506 with SMTP id
 4fb4d7f45d1cf-6ce613e2e95mr3667781a12.2.1797846217828; Mon, 21 Dec 2026
 01:43:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214074916.1544409-1-wens@kernel.org> <CAGb2v65W9OQYpNoe+ZneiGS80ZDv897=svKWRmQ6p9NKLYCR8w@mail.gmail.com>
In-Reply-To: <CAGb2v65W9OQYpNoe+ZneiGS80ZDv897=svKWRmQ6p9NKLYCR8w@mail.gmail.com>
From: Ankit Dange <ankitdange37@gmail.com>
Date: Mon, 21 Dec 2026 15:13:00 +0530
X-Gm-Features: Aa3M54qCxD8DEcSCIfyI7h8MOyqTDOWF4xaFgDQTFwQRyPk1NmVjhJrx_jFGWlk
Message-ID: <CAJ+EMqrF_Wou0RA5m5KVsyTRXNadKgQ_rNuTAXEXA_BdoPkSfQ@mail.gmail.com>
Subject: Re: [PATCH] wireless-regdb: Add ETSI as the DFS region for India (IN)
To: wens@kernel.org
Cc: wireless-regdb@lists.infradead.org, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_014341_176603_69B126B3 
X-CRM114-Status: GOOD (  15.53  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chen-Yu,

Thank you for taking this forward and including my report in the patch.

I appreciate your help with the regulatory references and the DFS-ETSI
update for India.

I'm happy to help with testing on the MT7915 platform if needed.

Best regards,
Ankit

Thanks & Regards,
Ankit Dange


On Mon, Dec 21, 2026 at 2:59=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wrot=
e:
>
> On Mon, Dec 14, 2026 at 3:49=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wr=
ote:
> >
> > TEC MTCTE Essential Requirements & TEC 38020 (Wi-Fi Access Points) desi=
gnate
> > ETSI EN-301-893 (Clause 4.2.6 DFS) as India's primary 5 GHz RLAN/DFS
> > conformance standard.
>
> This should say:
>
> TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.26,
> Annexure-G3 item G3.2) specify ETSI EN 301 893 (or FCC CFR 47 Part 15.407=
)
> for 5 GHz RLAN/WLAN radio conformance.
>
> > Set ETSI as the DFS region for India.
>
> Set ETSI ... since it is the first option.
>
> > Also update the links to the reference material.
> >
> > Reported-by: Ankit Dange <ankitdange37@gmail.com>
> > Link: https://lore.kernel.org/wireless-regdb/cab32383bff0af2e4b31a86422=
d20d71.ankitdange37@gmail.com/
> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> > ---
> >  db.txt | 10 +++++++---
> >  1 file changed, 7 insertions(+), 3 deletions(-)
> >
> > diff --git a/db.txt b/db.txt
> > index 1116f4b..bdadf46 100644
> > --- a/db.txt
> > +++ b/db.txt
> > @@ -1035,9 +1035,13 @@ country IM: DFS-ETSI
> >         (5945 - 6425 @ 320), (23), NO-OUTDOOR
> >
> >  # Source:
> > -# https://dot.gov.in/spectrummanagement/delicensing-24-24835-ghz-band-=
gsr-45-e-5150-5350-ghz-gsr-46-e-and-5725-5875-ghz
> > -# https://dot.gov.in/spectrummanagement/license-exemption-5-ghz-gsr-10=
48e-dated-22102018
> > -country IN:
> > +# WPC Compendium of Subordinate Legislations (2.4 GHz, 5 GHz)
> > +# https://www.dot.gov.in/static/uploads/2025/07/84f33f09e137fa81930f44=
bcd5f2d238.pdf
> > +# G.S.R. 47(E) (Lower 6 GHz, Jan 2026):
>
> And will drop the trailing colon.
>
> > +# https://www.dot.gov.in/static/uploads/2026/02/88f0ac8c74eb6f6907934d=
17d0015ab5.pdf
> > +# TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.2=
6, Dec 2024)
> > +# https://www.tec.gov.in/pdf/ERs/downloadDocument_Annexures_to_ER-Dec2=
024.pdf
> > +country IN: DFS-ETSI
> >         (2402 - 2482 @ 40), (30)
> >         (5150 - 5250 @ 80), (30)
> >         (5250 - 5350 @ 80), (24), DFS
> > --
> > 2.53.0
> >

