Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4CB606A684
	for <wireless-regdb@archiver.kernel.org>; Wed, 30 Dec 2026 06:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DnS6VKeG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=R3KUCOLhuZar3lc6QSOqczupNl/ba5NKQFVhnDQj3e0=; b=DnS6VKeG3VoDHKpwJFw5lkvt+P
	s58BVs7T9NcuKtjqcBP2jU7FNJOXw8u6HeryhcM8FVp/OaW0JX4lYSHaRaJzMg0puhW1rZ+NB/PAS
	PQJzWppHc3VwKk7t0w4nr8BUCXly0J76Iw3mHAe+DlYAdLlQX47azxFK0ekkora5AhdQsRJIK2Zfm
	9qFEez6WN/9e18ABBTvxMYNmQziiC9FvhSE5bPAez3Lgpqe36sl3FFPMjec6AEzVmuIHwkBzhRZpy
	4WvunRENTWhlfUqTz+I6rRjsBrVW84H8xeVCIetlvSKfnSPaBqfxyMKKUpCQQkreEkXjP0jDuV0OH
	Ngv6jJDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1ximz8-000000056JO-3KJr;
	Wed, 30 Dec 2026 06:16:30 +0000
Received: from mirror2.csie.ntu.edu.tw ([140.112.30.76] helo=wens.tw)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1ximz5-000000056J5-3w7m
	for wireless-regdb@lists.infradead.org;
	Wed, 30 Dec 2026 06:16:29 +0000
Received: by wens.tw (Postfix, from userid 1000)
	id CF0CC5FCB3; Wed, 30 Dec 2026 14:16:20 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Aashish Sharma <aashish.sharma007.as@gmail.com>
Subject: [PATCH] wireless-regdb: Add AUTO-BW to 5150-5350 MHz for India (IN)
Date: Wed, 30 Dec 2026 14:16:18 +0800
Message-ID: <20261230061619.22539-1-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_221628_181796_4C0E44CD 
X-CRM114-Status: UNSURE (   7.43  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add AUTO-BW to 5150-5350 MHz rules so that the two bands can be combined
and used together for a 160 MHz wide channel.

Reported-by: Aashish Sharma <aashish.sharma007.as@gmail.com>
Closes: https://lore.kernel.org/wireless-regdb/CANTG8c2Zr-WD9EiwbpAoksE99TuMngKtkM5jqJDCLqLMCftRUg@mail.gmail.com/
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 db.txt | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/db.txt b/db.txt
index 4ea0d91..69f8fc8 100644
--- a/db.txt
+++ b/db.txt
@@ -1043,8 +1043,8 @@ country IM: DFS-ETSI
 # https://www.tec.gov.in/pdf/ERs/downloadDocument_Annexures_to_ER-Dec2024.pdf
 country IN: DFS-ETSI
 	(2402 - 2482 @ 40), (30)
-	(5150 - 5250 @ 80), (30)
-	(5250 - 5350 @ 80), (24), DFS
+	(5150 - 5250 @ 80), (30), AUTO-BW
+	(5250 - 5350 @ 80), (24), DFS, AUTO-BW
 	(5470 - 5725 @ 160), (24), DFS
 	(5725 - 5875 @ 80), (30)
 	(5925 - 6425 @ 320), (24), NO-OUTDOOR
-- 
2.53.0


