Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F9C606A31A
	for <wireless-regdb@archiver.kernel.org>; Mon, 21 Dec 2026 09:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ChZuV2bZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBoE2S6y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7dii3A563mEfZXxgOGOHiDOUQ7QJBcAyQ0Uqznr3v+c=; b=ChZuV2bZ2U5mbDpSNFki48NxTZ
	2pPfXEv4JW3WQ/nlchDvQZXq0Pi7uSgUQQiJSpZJaFUS9ZvCLgPRePC0qVx3FWWd/LXizaN+Rw0kF
	CRHY82qrV1s4M6sC/bPjSD+aq5aXla6X0LvevsNMNdKcthfcOK1SZWZ7Mj7RuvGoqFFgU5aQpklfo
	7/BjmcZ3pST83Apkx/n6yoTyY50wowpSnxepbtKxGI5IJQWs/ImK9nWrWtt4TEs2EqVEF0Sa0TT7S
	6JDywp3Y7YTszAVOnSZ2hnZ+KS3AOe6HS3kjYurHxXF0L9cRd1z+QBW040a0nIHqSWdZzkhyiCYfy
	jhGUk4dA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZxY-00000007etE-2Md1;
	Mon, 21 Dec 2026 09:45:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZxX-00000007et7-2ESW
	for wireless-regdb@lists.infradead.org;
	Mon, 21 Dec 2026 09:45:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD02261D0C
	for <wireless-regdb@lists.infradead.org>; Mon, 21 Dec 2026 09:45:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62D381F000D9
	for <wireless-regdb@lists.infradead.org>; Mon, 21 Dec 2026 09:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846334;
	bh=7dii3A563mEfZXxgOGOHiDOUQ7QJBcAyQ0Uqznr3v+c=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=FBoE2S6yl4gArcrqmKX53hvMjncm5UKk1b1OC2cN7a7aUP/RPQqqWECs27ehCr//F
	 /mjgFOzh6m/Vs36x7263ebeXigk/ahNg7Afb63QHk4ce+73mOZIlaXKebErIfag/qm
	 p/Gb6jUft5ffhxrJE487NQh0nddIjwq7LXCVKYewRHwXV6u5eMYn+hOeJui9gQfmwQ
	 pS8YtjP6GFxK5DQxa7E7PokCpo7HbOcJxi0ZqNPFv00Jn9yCDzbIKUBp4oYETrn5lt
	 cBtIaQWPfzaEm1c/PK/V7J/epIGtj4CNKFrzeUf6HEUSVlz1X8YE4MqZkttYZalOpe
	 YZi8lbRZWrAYw==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3bee35a6c17so12304341fa.0
        for <wireless-regdb@lists.infradead.org>; Mon, 21 Dec 2026 01:45:34 -0800 (PST)
X-Gm-Message-State: AB4q+uFZifjtdvTwnKVKav30iKJ5YkqQV/rt9oPW4rU9tmKZxWPBL3p9
	Phsan6z/BtV9nqmkyBk1rLPV/7fqmGcpGVPY65pQuhT7acBrcfOaB3DGtZWqCXk6iiF9x9Ht3eI
	vedeXq72a2TXPcdJfE7l2eQFawxZTWvc=
X-Received: by 2002:a05:651c:1a08:b0:3c0:d19e:a130 with SMTP id
 38308e7fff4ca-3c0d19ea4d0mr3660541fa.8.1797846332771; Mon, 21 Dec 2026
 01:45:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214074916.1544409-1-wens@kernel.org> <CAGb2v65W9OQYpNoe+ZneiGS80ZDv897=svKWRmQ6p9NKLYCR8w@mail.gmail.com>
 <CAJ+EMqpS0tenb-rbMgBkD7Jt-XvOP8z468frtZJiQ6_fPvYnuw@mail.gmail.com>
In-Reply-To: <CAJ+EMqpS0tenb-rbMgBkD7Jt-XvOP8z468frtZJiQ6_fPvYnuw@mail.gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 21 Dec 2026 17:45:19 +0800
X-Gmail-Original-Message-ID: <CAGb2v65=06LXcPwf27CwbXH5c7cv73z4dUDFMp7GgHaFeUwbRQ@mail.gmail.com>
X-Gm-Features: Aa3M54rXAxC3bxEzfSTX8fh8gkuEUb43YdDH7hHeBP9dloKcqSIfD_LWjd3yhag
Message-ID: <CAGb2v65=06LXcPwf27CwbXH5c7cv73z4dUDFMp7GgHaFeUwbRQ@mail.gmail.com>
Subject: Re: [PATCH] wireless-regdb: Add ETSI as the DFS region for India (IN)
To: Ankit Dange <ankitdange37@gmail.com>
Cc: wireless-regdb@lists.infradead.org, Ping-Ke Shih <pkshih@realtek.com>, 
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

On Mon, Dec 21, 2026 at 5:39=E2=80=AFPM Ankit Dange <ankitdange37@gmail.com=
> wrote:
>
> Hi Chen-Yu,
>
> Thank you for taking this forward and for including my report in the patc=
h.
>
> I appreciate your help in clarifying the regulatory references and propos=
ing the DFS-ETSI update for India.
>
> I'm happy to help with testing and validation on the MT7915 platform if n=
eeded.

Yes, please give it a test. Honestly I'm not sure which one applies,
since India's regulations list both FCC and ETSI as references.


ChenYu

> Best regards,
> Ankit
>
>
>
> On Mon, Dec 21, 2026 at 2:59=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wr=
ote:
>>
>> On Mon, Dec 14, 2026 at 3:49=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> w=
rote:
>> >
>> > TEC MTCTE Essential Requirements & TEC 38020 (Wi-Fi Access Points) des=
ignate
>> > ETSI EN-301-893 (Clause 4.2.6 DFS) as India's primary 5 GHz RLAN/DFS
>> > conformance standard.
>>
>> This should say:
>>
>> TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.26,
>> Annexure-G3 item G3.2) specify ETSI EN 301 893 (or FCC CFR 47 Part 15.40=
7)
>> for 5 GHz RLAN/WLAN radio conformance.
>>
>> > Set ETSI as the DFS region for India.
>>
>> Set ETSI ... since it is the first option.
>>
>> > Also update the links to the reference material.
>> >
>> > Reported-by: Ankit Dange <ankitdange37@gmail.com>
>> > Link: https://lore.kernel.org/wireless-regdb/cab32383bff0af2e4b31a8642=
2d20d71.ankitdange37@gmail.com/
>> > Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
>> > ---
>> >  db.txt | 10 +++++++---
>> >  1 file changed, 7 insertions(+), 3 deletions(-)
>> >
>> > diff --git a/db.txt b/db.txt
>> > index 1116f4b..bdadf46 100644
>> > --- a/db.txt
>> > +++ b/db.txt
>> > @@ -1035,9 +1035,13 @@ country IM: DFS-ETSI
>> >         (5945 - 6425 @ 320), (23), NO-OUTDOOR
>> >
>> >  # Source:
>> > -# https://dot.gov.in/spectrummanagement/delicensing-24-24835-ghz-band=
-gsr-45-e-5150-5350-ghz-gsr-46-e-and-5725-5875-ghz
>> > -# https://dot.gov.in/spectrummanagement/license-exemption-5-ghz-gsr-1=
048e-dated-22102018
>> > -country IN:
>> > +# WPC Compendium of Subordinate Legislations (2.4 GHz, 5 GHz)
>> > +# https://www.dot.gov.in/static/uploads/2025/07/84f33f09e137fa81930f4=
4bcd5f2d238.pdf
>> > +# G.S.R. 47(E) (Lower 6 GHz, Jan 2026):
>>
>> And will drop the trailing colon.
>>
>> > +# https://www.dot.gov.in/static/uploads/2026/02/88f0ac8c74eb6f6907934=
d17d0015ab5.pdf
>> > +# TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.=
26, Dec 2024)
>> > +# https://www.tec.gov.in/pdf/ERs/downloadDocument_Annexures_to_ER-Dec=
2024.pdf
>> > +country IN: DFS-ETSI
>> >         (2402 - 2482 @ 40), (30)
>> >         (5150 - 5250 @ 80), (30)
>> >         (5250 - 5350 @ 80), (24), DFS
>> > --
>> > 2.53.0
>> >

