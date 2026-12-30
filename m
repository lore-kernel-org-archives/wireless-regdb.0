Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B9C606A31F
	for <wireless-regdb@archiver.kernel.org>; Wed, 30 Dec 2026 06:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T3Zc0eUC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmdsXXxw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EdEBt/Fxrv1vYiwHEz4QH3cy6t48pmg7xGN8OEcIOJM=; b=T3Zc0eUCv4dFdu
	fpUifTnKieRugXLnJZs+MeCd/gc5QWf9YoAHWwndh19XBSPbRZKcBaUvgzZQIOZdbDsqwIwsMUTZt
	RSHDV3p45mThxijLt/QgG2V6wxxhkGzLcVS8eoBbWtqQFRgbFSWhtzIxMQIu9zKtajuNvaTyTWBqE
	sXBaNlXJKfFgQudzbeQ29MVWs/JSgrS71JZaSOz9tiOiPluVJ/60JBMd/drNRzOGRzdUmG1a8CuGc
	K0p2gSaNvv8PwwjEs51N9wqikLIWFnEJV330okKFEub4rDtUVur6GXGr6/o2OdKQpN1wX5XYUsf9g
	JdN/Rj2Ol6n9yodZTEzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1ximqV-0000000560p-3vgE;
	Wed, 30 Dec 2026 06:07:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1ximqV-0000000560j-1hYa
	for wireless-regdb@lists.infradead.org;
	Wed, 30 Dec 2026 06:07:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 462FE600F4;
	Wed, 30 Dec 2026 06:07:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D84A11F000D9;
	Wed, 30 Dec 2026 06:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798610854;
	bh=EdEBt/Fxrv1vYiwHEz4QH3cy6t48pmg7xGN8OEcIOJM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=nmdsXXxwQRuN+2Pu/ODB29OxLrxJ9L+j9QXIHwhS85uxAczIWY8PqhIe1ep6SmnKy
	 kB9wU3ixdqiiUdad0NiMnsagO2vMi7YILkg/LrxlVaGMQhE71i5CVeyT8hYDWtTmiu
	 Y/DaHEvs4gxE8Po93483muod1JJEgEQn3P8xlsdd+wG4Ii27dx5YuEawlxgC8lI2Ll
	 l7Pbh/Oxlf6KBUSSpSTlCrUBGk+OdFRdqne6i631+pp0ypPoTpzUXr1b78uAlYLGPn
	 22p7qx77tcBrNo0vKAvzXre/5RXdJaamdurP2rN9UO+0lLwjb0B/16Pjh+uf46Ncwy
	 F8+dsmCqQbmDA==
Received: from wens.tw (localhost [127.0.0.1])
	by wens.tw (Postfix) with ESMTP id 201F05FBF5;
	Wed, 30 Dec 2026 14:07:31 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org, Chen-Yu Tsai <wens@kernel.org>
Cc: Ankit Dange <ankitdange37@gmail.com>, Ping-Ke Shih <pkshih@realtek.com>, 
 linux-wireless@vger.kernel.org
In-Reply-To: <20261214074916.1544409-1-wens@kernel.org>
References: <20261214074916.1544409-1-wens@kernel.org>
Subject: Re: [PATCH] wireless-regdb: Add ETSI as the DFS region for India
 (IN)
Message-Id: <179861085110.18832.232394260378114011.b4-ty@b4>
Date: Wed, 30 Dec 2026 14:07:31 +0800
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 15:49:14 +0800, Chen-Yu Tsai wrote:
> TEC MTCTE Essential Requirements & TEC 38020 (Wi-Fi Access Points) designate
> ETSI EN-301-893 (Clause 4.2.6 DFS) as India's primary 5 GHz RLAN/DFS
> conformance standard.
> 
> Set ETSI as the DFS region for India.
> 
> Also update the links to the reference material.
> 
> [...]

Applied to master in wens/wireless-regdb.git, thanks!

[1/1] wireless-regdb: Add ETSI as the DFS region for India (IN)
      https://git.kernel.org/wens/wireless-regdb/c/407da9f0582f

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


