Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A690606A31D
	for <wireless-regdb@archiver.kernel.org>; Mon, 14 Dec 2026 07:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M4O7kAbO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ONOtTa0fMCSFykSQUUlDwQvQ/fnnvxSP/QgDTo7kS1I=; b=M4O7kAbORKPliVnkLhUMHOIGAg
	HJ6cwat1G6sEYwz5fnMPRHtV16H7nQF9xDqBuGFC/TlkCvIw7aT8/Dn60UcbR5fCXAKZubPX9G+mP
	LtC+N/ytL/z9Nx/8OivbT8VPMhHQZa8PM4dIb6RRSUsdB1W5znMUSicZZr4jPFP7StdiubT1KFtQw
	hFR0ICIIl3KayHQS9HrdEGACMEmnKHUqfU9+3dvsiZLT5hZ15GM/rOVPlVeZAxpWVfeIIgeqLulHE
	2wguDc7TSPG+hmYU9CFad2BgOeybQJUp4aAKgAMLdwi8UG7EgYX5axzDVzk5IdXJIRl6sVokZVtn5
	gEUD7dNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0oR-00000006Z9J-3Yxm;
	Mon, 14 Dec 2026 07:49:35 +0000
Received: from mirror2.csie.ntu.edu.tw ([140.112.30.76] helo=wens.tw)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0oL-00000006Z4n-0bAW
	for wireless-regdb@lists.infradead.org;
	Mon, 14 Dec 2026 07:49:33 +0000
Received: by wens.tw (Postfix, from userid 1000)
	id 4F7385FC27; Mon, 14 Dec 2026 15:49:22 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Ankit Dange <ankitdange37@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org
Subject: [PATCH] wireless-regdb: Add ETSI as the DFS region for India (IN)
Date: Mon, 14 Dec 2026 15:49:14 +0800
Message-ID: <20261214074916.1544409-1-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234929_358943_761E4443 
X-CRM114-Status: UNSURE (   5.83  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.5 (/)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TEC MTCTE Essential Requirements & TEC 38020 (Wi-Fi Access Points) designate
ETSI EN-301-893 (Clause 4.2.6 DFS) as India's primary 5 GHz RLAN/DFS
conformance standard.

Set ETSI as the DFS region for India.

Also update the links to the reference material.

Reported-by: Ankit Dange <ankitdange37@gmail.com>
Link: https://lore.kernel.org/wireless-regdb/cab32383bff0af2e4b31a86422d20d71.ankitdange37@gmail.com/
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 db.txt | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/db.txt b/db.txt
index 1116f4b..bdadf46 100644
--- a/db.txt
+++ b/db.txt
@@ -1035,9 +1035,13 @@ country IM: DFS-ETSI
 	(5945 - 6425 @ 320), (23), NO-OUTDOOR
 
 # Source:
-# https://dot.gov.in/spectrummanagement/delicensing-24-24835-ghz-band-gsr-45-e-5150-5350-ghz-gsr-46-e-and-5725-5875-ghz
-# https://dot.gov.in/spectrummanagement/license-exemption-5-ghz-gsr-1048e-dated-22102018
-country IN:
+# WPC Compendium of Subordinate Legislations (2.4 GHz, 5 GHz)
+# https://www.dot.gov.in/static/uploads/2025/07/84f33f09e137fa81930f44bcd5f2d238.pdf
+# G.S.R. 47(E) (Lower 6 GHz, Jan 2026):
+# https://www.dot.gov.in/static/uploads/2026/02/88f0ac8c74eb6f6907934d17d0015ab5.pdf
+# TEC MTCTE Annexures to Essential Requirements (TEC/TC/DD/TCP-222/2.26, Dec 2024)
+# https://www.tec.gov.in/pdf/ERs/downloadDocument_Annexures_to_ER-Dec2024.pdf
+country IN: DFS-ETSI
 	(2402 - 2482 @ 40), (30)
 	(5150 - 5250 @ 80), (30)
 	(5250 - 5350 @ 80), (24), DFS
-- 
2.53.0


