Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE616606A683
	for <wireless-regdb@archiver.kernel.org>; Thu, 31 Dec 2026 13:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WwrKr2FT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E9Ql824/O6veuXRBHC/8jUNdTcA+2UikhWHfIYSAq20=; b=WwrKr2FTe1x+bZZJcrsOCALw6G
	7szNR+i+LHttYh6hJhXEHogSlBdD7zu5dypRD1hxufzcwdI4An2Cg60KF7+F0bzOjtK7A+pOCu6XQ
	TUxUmBu16sVT83QYYtwgghkv4OISapGJdoMDcAMGjZtANIkPWmB22S5gm4bbWOuUKtLff1BQ91V4I
	pNMv7jaViw9QPOiASz0lJY5YVKtSJr/+gz0/qSC7f/0rCbTnNISFg8g3tGoXo3XdNHzvo/Xr5RTQM
	FLUfftSHzVOCOkbNr4wdobcqlTS1kUjBoEQAcWEICAGCQK9+LMvzyVmQ3KcAbf+ElSGorSgdobYRi
	eARzpKVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjG1Y-000000007r1-2zho;
	Thu, 31 Dec 2026 13:16:56 +0000
Received: from mirror2.csie.ntu.edu.tw ([140.112.30.76] helo=wens.tw)
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjG1X-000000007qi-036N
	for wireless-regdb@lists.infradead.org;
	Thu, 31 Dec 2026 13:16:56 +0000
Received: by wens.tw (Postfix, from userid 1000)
	id 373B05FF99; Thu, 31 Dec 2026 21:16:45 +0800 (CST)
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org
Cc: Chen-Yu Tsai <wens@kernel.org>,
	linux-wireless@vger.kernel.org
Subject: [PATCH] wireless-regdb: Add support for sha256sum
Date: Thu, 31 Dec 2026 21:16:43 +0800
Message-ID: <20261231131644.579607-1-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_051655_235864_3937ED14 
X-CRM114-Status: UNSURE (   8.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.6 (/)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It is recommended to migrate away from SHA-1 to SHA-2 or SHA-3.

Add support for sha256sum now so we have a migration path for users.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 Makefile | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/Makefile b/Makefile
index 42ca1e7..f49a5e1 100644
--- a/Makefile
+++ b/Makefile
@@ -7,6 +7,7 @@ FIRMWARE_PATH ?= /lib/firmware
 MANDIR ?= $(PREFIX)/share/man/
 
 SHA1SUM ?= /usr/bin/sha1sum
+SHA256SUM ?= /usr/bin/sha256sum
 LSB_RELEASE ?= /usr/bin/lsb_release
 WHOAMI ?= /usr/bin/whoami
 
@@ -36,14 +37,14 @@ REGDB_PUBCERT ?= $(REGDB_AUTHOR).x509.pem
 
 REGDB_UPSTREAM_PUBKEY ?= wens.key.pub.pem
 
-REGDB_CHANGED = $(shell $(SHA1SUM) -c --status sha1sum.txt >/dev/null 2>&1; \
+REGDB_CHANGED = $(shell $(SHA256SUM) -c --status sha256sum.txt >/dev/null 2>&1; \
         if [ $$? -ne 0 ]; then \
                 echo maintainer-clean $(REGDB_PUBKEY) $(REGDB_PUBCERT); \
         fi)
 
 .PHONY: all clean mrproper install maintainer-clean install-distro-key
 
-all: $(REGDB_CHANGED) regulatory.bin sha1sum.txt regulatory.db.p7s
+all: $(REGDB_CHANGED) regulatory.bin sha1sum.txt sha256sum.txt regulatory.db.p7s
 
 clean:
 	@rm -f *.pyc *.gz
@@ -73,7 +74,10 @@ regulatory.db.p7s: regulatory.db $(REGDB_PRIVKEY) $(REGDB_PUBCERT)
 		-outform DER -out $@
 
 sha1sum.txt: db.txt
-	sha1sum $< > $@
+	$(SHA1SUM) $< > $@
+
+sha256sum.txt: db.txt
+	$(SHA256SUM) $< > $@
 
 $(REGDB_PUBKEY): $(REGDB_PRIVKEY)
 	@echo "Generating public key for $(REGDB_AUTHOR)..."
-- 
2.53.0


