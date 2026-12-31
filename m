Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B461C606A68B
	for <wireless-regdb@archiver.kernel.org>; Thu, 31 Dec 2026 11:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=INnOJDIn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJ0Lpwzn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DNr9VerrbAtu7ELCQrpd2txRMqlEeK6hPNd2lTvAheY=; b=INnOJDInFOg15W
	BkkmQaxMSFWz55NZ90W1wCBJNyAJ7C5OqnN1IXclnmiM7rYhIebn9tX+l8T01JlQmJ916o1X35By/
	k6cdEwSZjaOwA/jqJRtY+NpMwq61tWqKa/gCyJtILe4Y3MNEgBhtJSigjsULUfB4sgq7qzD3KLsks
	fp1gJPbE2udu9sskvmY+ofYxUnJTJtt67VwRICurcoM1bypjS9o6BpLuYoRKe/s5dm8qm6bScds5R
	EyQ9Xfx9+JbcIwfoVsCN8wR2KILCMUXG6yD9KRtjLy2BSo02qUnpTVDILOSe5YVWUkt9Y3JIBMqBN
	LetHSrr4hkP+abVhsn0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEW8-000000002xV-49C3;
	Thu, 31 Dec 2026 11:40:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEW7-000000002xG-252P
	for wireless-regdb@lists.infradead.org;
	Thu, 31 Dec 2026 11:40:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D494140414;
	Thu, 31 Dec 2026 11:40:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7F51F000DA;
	Thu, 31 Dec 2026 11:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717222;
	bh=DNr9VerrbAtu7ELCQrpd2txRMqlEeK6hPNd2lTvAheY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=iJ0LpwzngvrgbfGkeq9i4jsqadZXujwxMJEKO/cQOVaKgWIoRybKsjdF/MDuRxVwP
	 MNzgf+cLosw5p1a/oI8DqEUlY2MYxXrplMcnL+bppT4p+lf6C6ncZ7Gfq5vmBATNfH
	 pEmNgoLy8T15o8uCWrNF1eYF0QPHYyA5CEATMBVSTgjX5xorJ59dftyj3a5LeaKh6W
	 wf9HCLZvH6JgZyfUJULbEHxgDZYbp2tCNVL2TRyvHNJFudWnKlTPhhQaUG0WRyiA/b
	 lQXnsvRlCZ9NBhbA5XFo/YZMj33vbn6UijL/i+HTOnfMYZ7OmAUdSSvkNV/HF/mU6P
	 ifFmDPC8HfKnw==
Received: from wens.tw (localhost [127.0.0.1])
	by wens.tw (Postfix) with ESMTP id E62865FA34;
	Thu, 31 Dec 2026 19:40:19 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org, Chen-Yu Tsai <wens@kernel.org>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, 
 Aashish Sharma <aashish.sharma007.as@gmail.com>
In-Reply-To: <20261230061619.22539-1-wens@kernel.org>
References: <20261230061619.22539-1-wens@kernel.org>
Subject: Re: [PATCH] wireless-regdb: Add AUTO-BW to 5150-5350 MHz for India
 (IN)
Message-Id: <179871721992.548996.7017684977287346483.b4-ty@b4>
Date: Thu, 31 Dec 2026 19:40:19 +0800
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

On Wed, 30 Dec 2026 14:16:18 +0800, Chen-Yu Tsai wrote:
> Add AUTO-BW to 5150-5350 MHz rules so that the two bands can be combined
> and used together for a 160 MHz wide channel.

Applied to master in wens/wireless-regdb.git, thanks!

[1/1] wireless-regdb: Add AUTO-BW to 5150-5350 MHz for India (IN)
      https://git.kernel.org/wens/wireless-regdb/c/7b24c573837e

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>


