Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31332606A31A
	for <wireless-regdb@archiver.kernel.org>; Mon, 21 Dec 2026 09:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I1x0g6+o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fdomgss8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W/5pKLQxvlvngaDvXyhWmHXrOXFUQVu7Ix7/2IFCCKc=; b=I1x0g6+oPovq/XNKKEcLhrdFaP
	0YLxMctZ/W3MNTKNFEAzGbkv0zWw59nUEv+jQbaF+D6Q+XleSAzQfXyy468Qlu6qILZLY2paBVGQB
	AQz+XFpDmAIJVDuSfGNut5tXLuj2PF596a/+R0TjqH+TAmRJfpystrS/ZOrmDmaUzbSxqcH2cgKPc
	q4kvAXFg/1w4k8GeLKwnVpGJu/wg+zeuTp3RIWYBpYjJq6dGxJZGBTZ0OCMrlkD/yX78dNMvDG8JR
	Gk0zOu0iKrV9FDgpmNVyOfMS0uTUwvlu9E6QNG42J76i1S+nHKmsr/uE5daNOpYwwxSlgxC1IeJwL
	E5WLNPrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZiJ-00000007bgS-23uO;
	Mon, 21 Dec 2026 09:29:51 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZiI-00000007bgB-1BiD
	for wireless-regdb@lists.infradead.org;
	Mon, 21 Dec 2026 09:29:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B7BEC61B42
	for <wireless-regdb@lists.infradead.org>; Mon, 21 Dec 2026 09:29:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F1601F000E4
	for <wireless-regdb@lists.infradead.org>; Mon, 21 Dec 2026 09:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845389;
	bh=W/5pKLQxvlvngaDvXyhWmHXrOXFUQVu7Ix7/2IFCCKc=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Fdomgss8jB23lFAEwJ/51zBpTv9vKBSl695nfk4vDHBt04JRElEt37nSwrHJdH4A5
	 JPCgpLtzeaLm6ImQF68IfkuRdi67uKU/JyhhVjFz6k7VDz6dnbFzMFu9Is0tLl0EGO
	 ms5MQ9hmBuDHBZS+gfsSH371i0I3t+hrl57Pt0vmoLQfaTqVBMQYzMKrFwmGZF5s5q
	 43wSWZF6YhypHQxnbbDJtYlgNwqx/rQC//HZLfy5H2RX6uS0yEp7OgYXsRAGnrrN+q
	 ra8UCOJJPi3UbCuq4qRN3y1T7//T0b/JuOIZUthIxsIq8XWT1aWywcmYFNSHXxpJjF
	 W6EGjMHKOgyWA==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3bc6a51ef9cso27002341fa.3
        for <wireless-regdb@lists.infradead.org>; Mon, 21 Dec 2026 01:29:49 -0800 (PST)
X-Gm-Message-State: AB4q+uEmUxb7/cxeqO3Ass6Y8LFNSOA2Tf7LTp+3GTi+QH40MXTxXv7/
	M/wMHYvmw0O6WxPfHLcE9nRdXM3DSqjHwKz7cBsApkEl0Z5FfElb/7GUeKmmS6h1oK6udltgx0X
	yFILIMq4yCRNeGVUrbfFUC7O9i+aS0JE=
X-Received: by 2002:a2e:9a16:0:b0:3b4:9bfd:b702 with SMTP id
 38308e7fff4ca-3be727149b9mr14852981fa.7.1797845387785; Mon, 21 Dec 2026
 01:29:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214074916.1544409-1-wens@kernel.org>
In-Reply-To: <20261214074916.1544409-1-wens@kernel.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 21 Dec 2026 17:29:34 +0800
X-Gmail-Original-Message-ID: <CAGb2v65W9OQYpNoe+ZneiGS80ZDv897=svKWRmQ6p9NKLYCR8w@mail.gmail.com>
X-Gm-Features: Aa3M54ospKSQZjIOa5h_2W6TDJqiKPVyO_19gC0kzPZvEwcagjuDwUREWjevgNc
Message-ID: <CAGb2v65W9OQYpNoe+ZneiGS80ZDv897=svKWRmQ6p9NKLYCR8w@mail.gmail.com>
Subject: Re: [PATCH] wireless-regdb: Add ETSI as the DFS region for India (IN)
To: wireless-regdb@lists.infradead.org
Cc: Ankit Dange <ankitdange37@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 3:49=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wrot=
e:
>
> TEC MTCTE Essential Requirements & TEC 38020 (Wi-Fi Access Points) design=
ate
> ETSI EN-301-893 (Clause 4.2.6 DFS) as India's primary 5 GHz RLAN/DFS
> conformance standard.

This should say:

TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.26,
Annexure-G3 item G3.2) specify ETSI EN 301 893 (or FCC CFR 47 Part 15.407)
for 5 GHz RLAN/WLAN radio conformance.

> Set ETSI as the DFS region for India.

Set ETSI ... since it is the first option.

> Also update the links to the reference material.
>
> Reported-by: Ankit Dange <ankitdange37@gmail.com>
> Link: https://lore.kernel.org/wireless-regdb/cab32383bff0af2e4b31a86422d2=
0d71.ankitdange37@gmail.com/
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
> ---
>  db.txt | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
>
> diff --git a/db.txt b/db.txt
> index 1116f4b..bdadf46 100644
> --- a/db.txt
> +++ b/db.txt
> @@ -1035,9 +1035,13 @@ country IM: DFS-ETSI
>         (5945 - 6425 @ 320), (23), NO-OUTDOOR
>
>  # Source:
> -# https://dot.gov.in/spectrummanagement/delicensing-24-24835-ghz-band-gs=
r-45-e-5150-5350-ghz-gsr-46-e-and-5725-5875-ghz
> -# https://dot.gov.in/spectrummanagement/license-exemption-5-ghz-gsr-1048=
e-dated-22102018
> -country IN:
> +# WPC Compendium of Subordinate Legislations (2.4 GHz, 5 GHz)
> +# https://www.dot.gov.in/static/uploads/2025/07/84f33f09e137fa81930f44bc=
d5f2d238.pdf
> +# G.S.R. 47(E) (Lower 6 GHz, Jan 2026):

And will drop the trailing colon.

> +# https://www.dot.gov.in/static/uploads/2026/02/88f0ac8c74eb6f6907934d17=
d0015ab5.pdf
> +# TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.26,=
 Dec 2024)
> +# https://www.tec.gov.in/pdf/ERs/downloadDocument_Annexures_to_ER-Dec202=
4.pdf
> +country IN: DFS-ETSI
>         (2402 - 2482 @ 40), (30)
>         (5150 - 5250 @ 80), (30)
>         (5250 - 5350 @ 80), (24), DFS
> --
> 2.53.0
>

