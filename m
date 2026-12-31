Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4658606A683
	for <wireless-regdb@archiver.kernel.org>; Thu, 31 Dec 2026 15:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0gJr/NGI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhBnF8y1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:To:From:Date:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ubpOT8gRZQeTS4JAJsB+rKIctj5R82qfb0NEdDW4ThE=; b=0gJr/NGIBdzaa2COjDdpkXqgBg
	Sz2Zk7dpjhJkudaN+CjcPcBhW2CzNoxCwNNuP2xKaQ3PTEf7FPPBFqaSQwdYwu1xZVFdNNN0vdfw4
	NWNCVQ6q0lu+gyTZR/qKcCdzeXCF5UdGQOrzDJb7xqjDvQYHOgv4dB1qsjxUeOMh0CxB2Ki/ifYey
	RiS88z9wuanLeToJqoK5rSSaKrNe177zshjMSjP/11wnEIaOkXmBVwC0L0ImXO0meP/QL5YN9v+cb
	QimNk14ulmzaenKz8erTDMPfHpIy03oN+lliYXIrdGAXahvQoDjjQd8Vbzw0Y9Jemwewe6nHEfsW4
	RunDm5cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHsP-00000000FA3-1DW9;
	Thu, 31 Dec 2026 15:15:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHsO-00000000F9P-0A6y
	for wireless-regdb@lists.infradead.org;
	Thu, 31 Dec 2026 15:15:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1F1C160CB3
	for <wireless-regdb@lists.infradead.org>; Thu, 31 Dec 2026 15:15:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1E221F000C4;
	Thu, 31 Dec 2026 15:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798730134;
	bh=ubpOT8gRZQeTS4JAJsB+rKIctj5R82qfb0NEdDW4ThE=;
	h=Date:From:To:Subject;
	b=AhBnF8y1dbu4WqeSHP7jhIbQmU60RLaEz9DwQ62rtzIP8Zzx7CcsK4G+i63CVljg6
	 Bqsp4K4FiqbgKDrBUsHQkSpaSfRxR0kJYAQv9qTgie8hD5f1boJ0ucUQSsaSV7nvkA
	 SMYBHaExrzWGft/oFSDFsaiUqB+0yaf10R3Eo/8oRyZaISgGLRnsoxbnHIYh4CeQVF
	 BK/nH4rZ0Kai9x9nvumUg3WVa1H0AWRk0sxqKTRu2uPXAefCYOe7f29teZbh3c1Bi8
	 eFbBOGgUs76Or8KM+/+o1ZtzskQ+pRE2kwWBALv2AgBWuBG/Qk3WWZgG3cKWxqD+I1
	 s9qUMH+PzJ/GA==
Received: by wens.tw (Postfix, from userid 1000)
	id 9CD1E5FF99; Thu, 31 Dec 2026 23:15:32 +0800 (CST)
Date: Thu, 31 Dec 2026 23:15:32 +0800
From: Chen-Yu Tsai <wens@kernel.org>
To: wireless-regdb@lists.infradead.org, linux-wireless@vger.kernel.org
Subject: [ANN] wireless-regdb: master-2026-12-31
Message-ID: <azZxlAODSQKDaVKI@wens.tw>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A new release of wireless-regdb (master-2026-12-31) is available at:

https://www.kernel.org/pub/software/network/wireless-regdb/wireless-regdb-2026.12.31.tar.xz

The short log of changes since the master-2026-09-03 release is below.

--

Ahmet Duran (1):
      wireless-regdb: Update regulatory reference link for Türkiye (TR)

Chen-Yu Tsai (4):
      wireless-regdb: Add ETSI as the DFS region for India (IN)
      wireless-regdb: Add AUTO-BW to 5150-5350 MHz for India (IN)
      wireless-regdb: Update regulatory info for Saudi Arabia (SA)
      wireless-regdb: update regulatory database based on preceding changes

Mohammed Abdullah Ali Al-Obaidi (1):
      wireless-regdb: add regulatory rules for Iraq (IQ)

Valeriy Kosikhin (1):
      wireless-regdb: Update sources for Russia (RU)

Valery Belousov (7):
      wireless-regdb: Update regulatory info for Belarus (BY)
      wireless-regdb: Update regulatory info for Kazakhstan (KZ)
      wireless-regdb: Allow channel 144 for Kazakhstan (KZ)
      wireless-regdb: Update 60 GHz rule for Ukraine (UA)
      wireless-regdb: Update regulatory info for Georgia (GE)
      wireless-regdb: Allow outdoor use of 2.4 GHz for Ukraine (UA)
      wireless-regdb: Allow 5725-5875 MHz short range devices for Georgia (GE)

Vitalii Zagorovskii (1):
      wireless-regdb: Apply the FR rules to French Polynesia (PF) and Wallis and Futuna (WF)

