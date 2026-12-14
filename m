Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EB2606A33B
	for <wireless-regdb@archiver.kernel.org>; Mon, 14 Dec 2026 11:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4aVsnu8R;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyEMz24n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fFHrhmHIH8mIxt53N6GZGN0zC/7DZLtv+k0asFd8XME=; b=4aVsnu8RbRjgojDd3eqH6UH3lA
	btJk7pWHSIXTLD6nofsguAzfXVhSZxZurcniJjeXyFhnuAXs7nNlajcGX/9f3QQTJn2g+I+t+4zz/
	zMGrXTUNKlMtL6ihjToT2Hztdl/mvD0YUWBXpU+4nlrHu/Xr+zq3yznU/0lLHM34gbuta8Y7N9BKl
	AAY6j3JycNdOWllZs9SiYijyxC4ufSwUYHAmlTmfrEDgZd2FpxQqhB+37nKM3RWlkWlhc3vN4Otf8
	nOmFp4zur6GjtIBDlHuWTxcmJyg2a9zHCKqnH0Hk/k6d1cVNOibDvIsmPqhmItEvEyocRuVGdBhyQ
	IwolJt3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd49k-00000007KyM-33Jp;
	Mon, 14 Dec 2026 11:23:48 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd49f-00000007Kxa-3K3R
	for wireless-regdb@lists.infradead.org;
	Mon, 14 Dec 2026 11:23:47 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so7498685e9.3
        for <wireless-regdb@lists.infradead.org>; Mon, 14 Dec 2026 03:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247422; x=1797852222; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fFHrhmHIH8mIxt53N6GZGN0zC/7DZLtv+k0asFd8XME=;
        b=KyEMz24nyFzbNs1e1BDgT3U17yc8ZMA6r9oIzvOz3qWBXg8WU/OvpsX7LiuvizKAUo
         ZAb/7WsdSAqfvinK/bX6m4JoOeWgapxgovgteyQfk3QscieZu/BJrbHgK/0jtKkFFwu2
         zZhkmZXgQwiaW/IDiVxq5pWIYoopvqqcKaGsThng2zc2N0TrI46uG3Xy68FvihBT5suM
         dSas8HoccGIYFiZX5g5AWEWXqGRJorY6SwKDI4Hl41IhcteiotbduUkuQSMXJ8E6PKfJ
         D/D77UebSMLRkFo3oulqFbT3ezONZuZbVcYa7ZLwTc0wns2Rs4iX9Mi1kyWG/vanB+4I
         sw1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247422; x=1797852222;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fFHrhmHIH8mIxt53N6GZGN0zC/7DZLtv+k0asFd8XME=;
        b=zVNq301+ZwgnqDQswCsff9TaaXPYuQOdKuPQ8efjoD6upUzrISUrzgCcdmrnbD6WHN
         yhn5DFXCFQCr/BFeiophQRca6s5Ba/uITzZK7GwBVy+GGwxNdURKa6ktzmhufZK9DNWq
         DYjIKS7828Qiu5TVq6JEGKmepiOYEE4ITV8Rf22daQVzPzZGDHRJF60J3tmOTcaMTaRG
         +ugQycMqFApLWV09ReGat7X3G8ZNINDmbz+wprrs0P0tM7aj7A5zyMgpVKoHw+wKBcFx
         B8+qhgJu5jLvBexwn53s+hlrQjgL+7NFV+2s2wNCsIIvP+IW5LNQh4KKzHcagoeeh2n7
         jTHQ==
X-Gm-Message-State: APuU4Z+5iWTYKxJBmKp8t4xIQ/dGPo8tHjvVhMgw6ZKRwJ5yTh9qhHn0
	veJXdnxc1JRGeQtdBfmGhM86wlerEHjVz/AGeRJiXRgzTuyYMDxuIQPi
X-Gm-Gg: AZFdTZfCOiFyQ/XrDs4IhX2YkVXt5qYMvTK+M5GipSbycLQKcB5d+a7sUgT9NVe79Qg
	mrk4xPb3NmKgQLK/BGpRoXL+YPcyu//ueUQ07PQ9ou55Acaf5MBv2X/EOvMGqUd9qD1SYuDakXs
	W6P/dAFXA4GMuhk2LmuVa8RKSgpSz2jOizze0n7fRdyJdOzvULlJ6kuXLPxmwW0CBuXZbKYL6Qf
	iMg6dc3eJBhqUPgF0NtBC0cHpJAGy5R5ZKXoMEGPLpS2VzV0AH5Qf5UKfhkDozZ1wTuJpR7V0x+
	NcqE5GEEzTLfTxVnYqZKFiHNWdIFQS60LFwL6WuBt3Nr4wOW0FlIi4csNUVoKieBHkKAPTfG8xN
	qjL0NSRp+6qhJWZr6ZsxVPW31xRs/CR/Qn91xmTEjH+zk5oDXnFG/B+vXSHL6lwrL9ZgqL7OXWK
	U/InuoRJNWGYuq15VFMc866DnixOAvUlH4LEBjBSgB0NDL1TDTV3x1kXr5doRwveMLh+qTVw9TT
	rmy7U0/kD7BsQl8+dwi0C4R4VBhVQRf01dqqYyJUxQE084/e3NpNLhx83KGKvtPPHGls5JDnjDE
	0rVWDRATuUq6KMxQ6pILU9NqYw==
X-Received: by 2002:a05:600c:3b2a:b0:4bd:84dc:6b3c with SMTP id 5b1f17b1804b1-4bd84dc6bd7mr30729445e9.27.1797247421340;
        Mon, 14 Dec 2026 03:23:41 -0800 (PST)
Received: from home-lpt-1 ([89.169.10.167])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm271004055e9.1.2026.12.14.03.23.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 03:23:40 -0800 (PST)
From: Valeriy Kosikhin <vkosikhin@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: wireless-regdb@lists.infradead.org,
	Valeriy Kosikhin <vkosikhin@gmail.com>
Subject: [PATCH] wireless-regdb: Update sources for Russia (RU)
Date: Mon, 14 Dec 2026 14:23:20 +0300
Message-ID: <20261214112321.81871-1-vkosikhin@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032343_854944_B3D869E1 
X-CRM114-Status: UNSURE (   9.15  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The source currently cited for Russia is not enough to establish the
regulatory rules. Two additional documents must be taken into account.
Also, the URL is not a primary source from a government-maintained
website.

Provide up-to-date primary sources as original documents along with
their subsequent amendments. See the linked lore thread for source
analysis and discussion. Amendments irrelevant to 802.11 are omitted
from the list.

The actual rules are already up to date with Russian law. So, this is a
comment-only change.

Link: https://lore.kernel.org/wireless-regdb/260417060000.ru-analysis@gmail.com/
Signed-off-by: Valeriy Kosikhin <vkosikhin@gmail.com>
---
 db.txt | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/db.txt b/db.txt
index 1116f4b..90037d1 100644
--- a/db.txt
+++ b/db.txt
@@ -1850,13 +1850,37 @@ country RS: DFS-ETSI
 	# 60 GHz band channels 1-4, ref: Etsi En 302 567
 	(57000 - 66000 @ 2160), (40)
 
-# Source: https://docs.cntd.ru/document/1300597464?section=text
+# Source:
+# SCRF decision 07-20-03-001 of 07.05.2007, "On the allocation of radio
+# frequency bands for short-range devices", annex 2 as set out in the annex to
+# SCRF decision 21-58-05 of 16.06.2021 (2.4, 5 and 57-66 GHz) and amended by
+# SCRF decisions 22-65-05 of 23.12.2022 (6 GHz) and 23-68-03 of 27.09.2023 (LBT)
+# https://digital.gov.ru/uploaded/files/prilozhenie-k-resheniyu-gkrch-ot-16-iyunya-2021-g--21-58-05.pdf
+# https://adm.digital.gov.ru/app/uploads/files/protokol-22-65-gkrch-23-12-22-dlya-sajta.pdf
+# https://digital.gov.ru/documents/protokol-gkrch-ot-27-09-2023-%E2%84%96-23-68-data-publikaczii-27-09-2023-2
+#
+# Ministry of communications and mass media order 124 of 14.09.2010
+# "On the approval of the rules for the use of radio access equipment. Part I"
+# (up to 802.11n) as amended by MinComm order 129 of 22.04.2015
+# (802.11ac, 802.11ad) and MinDigital order 321 of 06.07.2020 (802.11ax)
+# https://digital.gov.ru/uploaded/files/pr124-10_1.pdf
+# http://publication.pravo.gov.ru/document/0001201505180039
+# http://publication.pravo.gov.ru/document/0001202008070002
+#
+# Government decree 1800 of 20.10.2021 "On the procedure for the registration of
+# radio-electronic equipment and high-frequency devices", annex clause 14
+# as amended by government decree 897 of 01.07.2024
+# (transmitters up to 200 mW in the 5/6 GHz range are exempt from registration)
+# http://publication.pravo.gov.ru/document/0001202110220034
+# http://publication.pravo.gov.ru/document/0001202407010020
 country RU:
 	(2400 - 2483.5 @ 40), (100mW)
+	# Band allocation and registration exemptions both permit 200 mW, but
+	# MinComm order 124 limits 802.11n to 100 mW here, so that applies
 	(5150 - 5350 @ 160), (100 mW), NO-OUTDOOR
 	(5650 - 5850 @ 160), (200 mW), NO-OUTDOOR
 	(5925 - 6425 @ 320), (200 mW), NO-OUTDOOR
-	# 60 GHz band channels 1-4, ref: Changes to NLA 124_Order №129_22042015.pdf
+	# 60 GHz band channels 1-4
 	(57000 - 66000 @ 2160), (40), NO-OUTDOOR
 
 country RW: DFS-FCC
-- 
2.54.0 (Apple Git-157)


