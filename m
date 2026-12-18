Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F18606A32D
	for <wireless-regdb@archiver.kernel.org>; Fri, 18 Dec 2026 08:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zB/7o2PI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwUmRaQT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xVOPfCQsQp/1H3F4nAqtHa3A0rGaKcxmbnQ+ku1tOP0=; b=zB/7o2PI7lUWqy
	JYk+TQycroEsIztBQVbqHBJRUoX0M42lEpteHKYnkZyRfP+UUVhFm/63ZLY1g6ZwSqoCnd3D/RVM6
	wpabpylR/eeFPUNrGVDQg4pTHcERO4zfbl+GMJcfgYNTECgOvk7W0w++ZQlFEQRnPk7FWoqTQYDGb
	PBAPmYyrxyI7KOsiZdhRK5gtLyj/CuONkko+2p1xkIaBDhPjQbYRHwazyJzxDslBLzWjgcJHoQhyk
	p23szALGfnchO3m7xKK6RdNC4cD+/qvE3SrhpKVr0OtccJKQRSFeHt4K5cjn1WlXYDzgkRJ9kryO1
	aucGlfKZXn/il9Xc9vtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTSo-00000001dum-2F12;
	Fri, 18 Dec 2026 08:37:18 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTSn-00000001duG-0MZV
	for wireless-regdb@lists.infradead.org;
	Fri, 18 Dec 2026 08:37:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 335DB4079B;
	Fri, 18 Dec 2026 08:37:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEAAD1F000D9;
	Fri, 18 Dec 2026 08:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583036;
	bh=xVOPfCQsQp/1H3F4nAqtHa3A0rGaKcxmbnQ+ku1tOP0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HwUmRaQTJI7QEgYXwhV+/H+pR3M0g8ROt6/kzF2CQ2gk7JBmvvrRwlcIGm3sHV01X
	 Q/oj8c5S+anKu89xApUyisnjcCDsKgBtBcZYhZ7LCIn37PODEnKmGiDdGQe1495vRE
	 wFATjDYaFNQ1jpFawZ6wvZG8FeX1iYbOiMAZPhNe72lVGzSh+TdMeO8e0dxWrMYJlL
	 FgKwk0M9rjAkwFbl0EfgjBKdPw1QbxElclwO/FoLO7UQB5BYiZeJV2/0msgdILZaXF
	 l41WQINIjEpZz0VSnI7c0sk7rv0mqdRlDqD20pyjZ3IKntmfOAY0TmS8IOSIJ+fKQ5
	 TDGiQMn+vVDjw==
Received: from wens.tw (localhost [127.0.0.1])
	by wens.tw (Postfix) with ESMTP id 5487A5F974;
	Fri, 18 Dec 2026 16:37:13 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: linux-wireless@vger.kernel.org, Valeriy Kosikhin <vkosikhin@gmail.com>
Cc: wireless-regdb@lists.infradead.org
In-Reply-To: <20261214112321.81871-1-vkosikhin@gmail.com>
References: <20261214112321.81871-1-vkosikhin@gmail.com>
Subject: Re: [PATCH] wireless-regdb: Update sources for Russia (RU)
Message-Id: <179758303331.3281061.7269062687893799701.b4-ty@b4>
Date: Fri, 18 Dec 2026 16:37:13 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 14:23:20 +0300, Valeriy Kosikhin wrote:
> The source currently cited for Russia is not enough to establish the
> regulatory rules. Two additional documents must be taken into account.
> Also, the URL is not a primary source from a government-maintained
> website.
> 
> Provide up-to-date primary sources as original documents along with
> their subsequent amendments. See the linked lore thread for source
> analysis and discussion. Amendments irrelevant to 802.11 are omitted
> from the list.
> 
> [...]

Applied to master in wens/wireless-regdb.git, thanks!

[1/1] wireless-regdb: Update sources for Russia (RU)
      https://git.kernel.org/wens/wireless-regdb/c/da89bb8dac61

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


