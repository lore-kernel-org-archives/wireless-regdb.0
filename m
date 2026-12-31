Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7601606A689
	for <wireless-regdb@archiver.kernel.org>; Thu, 31 Dec 2026 11:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B4y5LSKv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lh/WjDC/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3A42IpuzyZMnDftqh10cQ+MT/i/rSY5MKXAiHUTdNMY=; b=B4y5LSKvyZGJqF
	hWJ1YJNjMRdR8c8cQaPoE5TI/qq8jDz2+4rPuUjz51IEwv9o7nDVCHuvSiIqiv0aUGgU2NkIx0KPK
	IqbQcNs/SfEseokyQa9AgBwzN0eCYUFndmSR8USNjdTmWzzXolhCQrR+qPH4dQH4of/pd/JFCJRG2
	1iVYyls/PONTGx90U1EngSLCCaPbShvdjckhUzPeR7mVnbff0MMMZ7MANgJKaZl+2ZcPqV7JIVHdp
	MYRQnOwZpw6kbTAVLj/lK05cbGwOTW6FFaqFrNbyAe8hvWu4higFMx1QZu9DOfAyMT+0/Z7JkHn/z
	t/eOyj0HlgD7khhXvmYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEWB-000000002y5-2BBt;
	Thu, 31 Dec 2026 11:40:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEW8-000000002xH-0sSD
	for wireless-regdb@lists.infradead.org;
	Thu, 31 Dec 2026 11:40:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 17F7D601B7;
	Thu, 31 Dec 2026 11:40:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8D3E1F000DB;
	Thu, 31 Dec 2026 11:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717222;
	bh=3A42IpuzyZMnDftqh10cQ+MT/i/rSY5MKXAiHUTdNMY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lh/WjDC/LfauBWYlZtpMFSXL1uhZq67UAd5ByJTzBLvOz4Z9v3OoNP+e1YETPradE
	 sY2xRi5Fg90AnvVljUTe1wFHfaEC7sLEFnbjMu1knkKsZXlZG25ylbmWKRCzXRiVAn
	 YG4mtGYRaZZI3sI0eVyQFoY5qAE/hkyJKniRt3onPKpu+juARAowUFO0iUPR5xyMd2
	 /QFyi+ihwr0+FJV/zmI58zAImvExNc2oXHa7uopFSqJ0LytSaFPagd2U12lbiNruwB
	 Vs6gaG2HxwwikWBce2XhfSbxqwe3JgHIdc/eZwMIAscGdSl5JRBr/6VnRsrBap1F+q
	 tnTZAXDwcU0zg==
Received: from wens.tw (localhost [127.0.0.1])
	by wens.tw (Postfix) with ESMTP id 051BC5FF99;
	Thu, 31 Dec 2026 19:40:20 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org, Chen-Yu Tsai <wens@kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, 
 Mohammad Alhomoud <moalhomo@gmail.com>
In-Reply-To: <20261229071909.3793879-1-wens@kernel.org>
References: <20261229071909.3793879-1-wens@kernel.org>
Subject: Re: [PATCH v2] wireless-regdb: Update regulatory info for Saudi
 Arabia (SA)
Message-Id: <179871722001.548996.14305950637176986931.b4-ty@b4>
Date: Thu, 31 Dec 2026 19:40:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 15:19:08 +0800, Chen-Yu Tsai wrote:
> Mohammad reported that the country SA entry was missing a rule for the
> 5725-5875 MHz band.
> 
> Besides the missing entry, the existing 2.4 GHz and 5 GHz entries are
> using old band ranges that line up with the channel boundaries, not the
> actual band boundaries commonly used in regulatory text. Also, some of
> the power limits are incorrect, and indoor restrictions are missing on
> the lower 5 GHz bands.
> 
> [...]

Applied to master in wens/wireless-regdb.git, thanks!

[1/1] wireless-regdb: Update regulatory info for Saudi Arabia (SA)
      https://git.kernel.org/wens/wireless-regdb/c/e195d59da2d7

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


