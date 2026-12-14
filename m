Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC16606A31D
	for <wireless-regdb@archiver.kernel.org>; Mon, 14 Dec 2026 06:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RBbz5VCt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hw6Hug5F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V/tMAzcJmu8K+XGyEXkOO4+y/1X+PPaiqo71LPs1JuQ=; b=RBbz5VCtap95HLLJg4bbpHZKVt
	vMgNMh/E5XcwYgFoleEgi9uwBdvmJf7i24aAMf7si/BYljMC2g1O6xts7vs4gKCFbaOmfWn7RInJo
	sewn+hmkjWd2SYeDAFqWeYNRouQgeNLx86fv6kGyDGMlSgiJSksg3mAiXzWTPmO0FQZBXV7GPZSyX
	Ky6sOOV+VZU7gA2RQyXZfNRAnJBDH9Er/ydXWHjp/uIli97f/wWYtkWx1YlLjXVUC6FFfH46Wa5/x
	TJxoW9Ryb15ijuDB/5dwRm/KoUpPxorVMJKle8fuP9oEwr4IPbOyyaf7ldau0qElytcz+Xp+ejYBY
	gCMHB3/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcztL-00000006Ng5-251O;
	Mon, 14 Dec 2026 06:50:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcztK-00000006Nff-0qep
	for wireless-regdb@lists.infradead.org;
	Mon, 14 Dec 2026 06:50:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7FB7044679
	for <wireless-regdb@lists.infradead.org>; Mon, 14 Dec 2026 06:50:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B5C1F01564
	for <wireless-regdb@lists.infradead.org>; Mon, 14 Dec 2026 06:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797231033;
	bh=V/tMAzcJmu8K+XGyEXkOO4+y/1X+PPaiqo71LPs1JuQ=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=Hw6Hug5FRDnJfqLH9fpeRtfW8PX4Ga8/efLFPPQzFsRfII/HIAwPQIUMn7CCFu2wf
	 /PADGOMVSJKCHVNhW+6c81ciAOVV4WtgMgPQd78FEZPBPjwVQoOlbrW/ZVnVPSvtT2
	 7vnOhyBU5EzC8l2ABBfvu6kWh1q3fpyJhK3Tn5tyKSaOA+UAgiHXP3WwFspCsiMvXZ
	 yuC/yPwk8voecrNR8afR4pZn/rnZubqi41zFovTsauAe9abJBFKz8yUD2G1SRydkdZ
	 LHBbv05hfDNnaM8ZhT6GkbEU0NWdJEzHqVJVnAgmrmMO4fGppjlLfkJfeoiuZeHSI0
	 GOs83D7KqaNtw==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ace304021eso24799691fa.2
        for <wireless-regdb@lists.infradead.org>; Sun, 13 Dec 2026 22:50:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGLzITRWIT0WSRaRf3SCrjEutKEz0GxtPYEEn4/xJ8bhFlTO+PV48jGq3wfreFDoacPq+YUqe3FGDBIaNAwUg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHshdRuG+Wo/ezCvd/qA4mL/gPWf+yfHtObOy4eTys5QMk/0lfZ
	ePy/VczoBDr1f1vRsAP8979aGszbn9eh2ExdG40aTaW9v8Yv+79NgJJqr/VRa+MUEAIPxY8SOAO
	7M5QTAazO2N9lxGAhJKgRlCUXH36qSyQ=
X-Received: by 2002:a05:651c:2114:b0:3b0:1749:a49b with SMTP id
 38308e7fff4ca-3b4597a2bcamr16257381fa.8.1797231031841; Sun, 13 Dec 2026
 22:50:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <6b360a27f945ce367d27ef477a3174bcebca9d7e.camel@hotmail.com>
In-Reply-To: <6b360a27f945ce367d27ef477a3174bcebca9d7e.camel@hotmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Mon, 14 Dec 2026 14:50:19 +0800
X-Gmail-Original-Message-ID: <CAGb2v66NkvwnR0HeAJUc=SWQ5EiEi3+SzDo72y1VVrhgtZLu1g@mail.gmail.com>
X-Gm-Features: Aa3M54pUKxyzocUNcb08ppjL6JQvz70kKtvIZDekEJcLQl2XoFfpEBYaaq14i4Q
Message-ID: <CAGb2v66NkvwnR0HeAJUc=SWQ5EiEi3+SzDo72y1VVrhgtZLu1g@mail.gmail.com>
Subject: Re: wireless-regdb: Update regulatory rules for Pakistan (PK) on 5GHz
To: Iconium 21 <iconium21@hotmail.com>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, 
	"wireless-regdb@lists.infradead.org" <wireless-regdb@lists.infradead.org>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, Nov 7, 2026 at 8:34=E2=80=AFPM Iconium 21 <iconium21@hotmail.com> w=
rote:
>
> It has come to my attention that wireless-regdb is using references
> from 2024 for Pakistan (PK), causing huge congestion at the 5GHz band.
> It has not been updated to the later 2025 framework for SRDs and other
> IoT devices. Please allow the following ranges for 5GHz WLAN band:
> 5.150=E2=80=905.350GHz (<=3D200mW)
> 5.470=E2=80=905.725GHz (<=3D200mW)
> 5.725=E2=80=905.875GHz (<=3D1000mW)

But the SRD framework doesn't say it supersedes the WLAN framework. It
just carried over the frequency and power limit tables from the 2022
version. And it has a lower power limit for 2.4 GHz compared to the
WLAN one.

Please ask the PTA for reconciliation of the two frameworks. Otherwise we
don't know which to follow.

And I also suggest asking which DFS region is required.


ChenYu

> Source:
> https://www.pta.gov.pk/assets/media/2025-12-18-Revised-IoT-and-SRD-Framew=
ork-18-Dec-2025.pdf
> As pta.gov.pk is often blocked for non-pakistani users, i'm also
> providing an attachment
>
>
> --
>  <iconium21@hotmail.com>

