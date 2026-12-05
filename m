Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F587606A31F
	for <wireless-regdb@archiver.kernel.org>; Sat,  5 Dec 2026 21:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lY6p3WPf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VL7hSKrK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=y86EEhbJDTAN8BbDIx60W1nE4TiQQffGXe4UrIzh6jk=; b=lY6p3WPfhLQNZn0gqxGSUeg8qJ
	BM5H2ups7XjMHb0ZUWDhR6F8F3eHpXQ5xNs2Pk0Y/Dk8v69+l7OVSESxSYuJHPsHRmj/igMfmQqrS
	0ehIpio44DAfEbyp5qBbC5azp4flxnyvr4s7n/J/9g42GxTDPV6hvSV/dlY8hPpBZHAiIfWJMroO7
	dmCqjFB3c3f/0Wr63kBa1ZkdWX2F0kz0L2PBmhs9JmTlQS04q306lnOUpx5rOpGLSq81/nz+2lefr
	3JThk1gPo7qQzu4+KRr/smqINXvRTrPcEktyEDi4vKOCzet+eZA+qxvi013hF6bVj87W82+a0qO1L
	poTdu+ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxZQ-00000002uKd-0Qry;
	Sat, 05 Dec 2026 21:45:28 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxZN-00000002uKA-3K7X
	for wireless-regdb@lists.infradead.org;
	Sat, 05 Dec 2026 21:45:27 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38699cf08dfso2995279eec.1
        for <wireless-regdb@lists.infradead.org>; Sat, 05 Dec 2026 13:45:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796507125; cv=none;
        d=google.com; s=arc-20260327;
        b=oE3pGosz4oyj+HS41+Iysq5au0iaob8LAac1Uvzt3jfVb8mJYX3YNIu051KXfo+0vI
         cytjyEiOrQCJ9fF5hRZbhF5LEHN3ffdKWYSfiDzw/DGZiNhWVVGeB32lkwdAFaa68rYP
         ed0Aq+dHJ0Lu7eOGxXIN2s1a6twZkko54Xm4olUjqPVzaga0FLmIGmJOPqGMocdLpEmK
         iM5ItyydF0THbWgJJ4H/aldaUdyBgJ+yqKy1TfmBR5HMCiPSBd/tYo1RjtNQPBa+4Rl5
         ZhTiIzJISNPEpo609+t2aglYEzEIzwbWGS1DZRk8h1wY3PxxFhVBeFmw2Ged16lyU3ZM
         g14w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=y86EEhbJDTAN8BbDIx60W1nE4TiQQffGXe4UrIzh6jk=;
        fh=YQcdSoS2gNAjSMDMKZXDavKcJlSMWh2KqatN77wl8b8=;
        b=IYc8p3QLF5GFe8Ykqt8Ry5b9rtTGk8v3yrm2Ikxx7XSbiM66ACqptySVyMMvkbDGIt
         5K98XXCgEVQy09xIOf+/4nMgIrn5z6vvMv0WfeaHlAw/+g4U3QUVLjJyo8xcg194Y1OM
         4Ab6HvaLGcFzbipx+inRcDTI7ns3D+VWuU9zdLlZ5MZLmUq2MUKIz2BppgHqpdjfyXjw
         qS7w1bTMqJjJ2ScnK/llxhG0kNS4uOMstQHWdJl0mTDPWoy+EDAJpLDoCoVUhC/rt4Nv
         xesErIPjRwq2JV4k0cn8a6Zy969jjpm5b4W4e4eKP6nGd2frukICI8iyNWdPmz3nCFRF
         28gg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796507125; x=1797111925; darn=lists.infradead.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=y86EEhbJDTAN8BbDIx60W1nE4TiQQffGXe4UrIzh6jk=;
        b=VL7hSKrKUdhI5nloxYjlutg0Ct3oqaxeqMmdoGKZY81EdJdyesjeLL/nX0rQYOQmfP
         6s5GfAitRA/DF/18DTzGJoMOYYUGv4BIiUshGVR1gslLkJZtmC9KFqNQU5o+6Axpkf20
         Uh+++C5Qg0tu8mNqXvQSOKHXdrQ/BWAP97Xh4ihH/5T+aIoKxOH62X1eO+C1Qq0Tkv/X
         LIZvOAfk1/oxCeHPfI6VIe28Mpi+ZAhX7TxfJrl34EbW+fPdpsj9Vk3TWF4uvH7387k+
         2cGX2MLxCQdhiSDFPE8ZL8HDs6ECDAzbww5894My73x1x6FGmheDCiKvGfc7BYNO5th4
         vypA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796507125; x=1797111925;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y86EEhbJDTAN8BbDIx60W1nE4TiQQffGXe4UrIzh6jk=;
        b=xWw8Kp+SVJVnGc2sx53mcmzeGdV20JaInm4Vs2zc13uZdUn4VUYaDb7rivVWVFlvlf
         N5a8VtHZFep8J3zPF6343250vrMXBtqzYlRYDA2oTUZVFefoTMBbMoqxFgk7Nj5yqxQb
         6jXhTnqQUPE1CDv8rIFfH4929YHj7RimnKeY5AUcLN2OLrUiNMs9FoGgGguwec7c/EaI
         fSoG15CwEerge7+ywiD81IxTnUYgqebSDxqUb+mId9vepyEmMbgBr+CybMRtl8ZPjD5b
         ZsVMP/mKnjpIIdIZDK33SPryUdDmh82LJflqO9J2TByQRTkm86592V7Wew1akcIYUfc/
         Yxrg==
X-Gm-Message-State: AB4q+uF9qcY6o5QfOVpTzM8f9QUx4IBmKJJsJVv523joB3mXggy9LIBa
	KdDhNwVEYBPJizQ2BkzduD1Jc29/1bzgTO1sMWesBAyveEg8oLIGZY7+N/nKvLFVHnazSsdccsD
	Emeaili7oWUwikpmwbs6pBpedVJ93nVyQxfp7/Ac=
X-Gm-Gg: AZFdTZfxyEM7gAO1KSfGiXNwgrK2fTkvSkkPOLlFs0EiOr5x0XOJj5HftGfD8qWPdgN
	CWWFZv4NG8UCBfuObs8UIfC1fXgL9TJv807NEJoKyarRkoRyf9x2rx/blhgiApXE8xfY3nipPqa
	b6cM8awPH0laFpQi/z4wpT8cbihTa7Xop2Msb8qxutIFQGnDkBVdNQfVWDNjQ2c+afZRjNgTQU+
	rxayBkRlz41Xtq3yCtReFRm31Yi04MGvoOxzED0/HLIJIBCigPOipohZtO5xtkmK8h+tUuSye7Y
	SvsBa3TFTQ/6+c30rkAhiegLA7Ks2GTZ/GXBn6cC87YnQxLT/lD1G88qqs1W2QqocgKZvEoO7eQ
	sMr7A7KSstk/si5dnsR/R9tMQvQa7nkORlhKX
X-Received: by 2002:a05:7300:cf81:b0:361:167c:2364 with SMTP id
 5a478bee46e88-387520ee216mr6350053eec.8.1796507124733; Sat, 05 Dec 2026
 13:45:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Edward B <mellaidev@gmail.com>
Date: Sun, 6 Dec 2026 01:45:13 +0400
X-Gm-Features: Aa3M54p9puUESfUMRLb6tLeqxsE65niap8vdJRCNuaHMTr4Zfl-08QQ5IX8Dycs
Message-ID: <CACnMqVpL5LqKQ6pJAnFjo9wOX3NyzW1kN27oqGUMOGG3W9WoFA@mail.gmail.com>
Subject: wireless-regdb: GE (Georgia) is missing 5470-5725 and 5725-5875 MHz
To: wireless-regdb@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_134525_834545_2AD3B35D 
X-CRM114-Status: UNSURE (   4.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,LOCALPART_IN_SUBJECT,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I noticed this while testing a Linux Wi-Fi device in Georgia.

The GE (Georgia) entry in db.txt allows only 5150-5350 MHz on 5 GHz.
The national frequency plan of the Georgian National Communications
Commission (GNCC) also allows WAS/RLAN in the upper bands:

https://comcom.ge/uploads/other/14/14075.pdf
Annex 1, Table 3 (interface requirements for broadband data
transmission systems, including WAS/RLAN):

- 5150-5350 MHz: 200 mW averaged EIRP, indoor only
- 5470-5725 MHz: 1 W averaged EIRP, DFS/TPC (EN 301 893)
- 5725-5875 MHz: 2 W averaged EIRP, max spectral density
  100 mW/MHz (EN 302 502, ECC/REC (06)04), no indoor-only note

Because of this, Linux devices in Georgia that follow the AP's
country code (GE) cannot see networks on channels 100-140 and
149-165, while such networks are legal there.

Could you please review the GE entry against this document?
I may have missed an earlier report about 5470-5725 MHz; this one
also covers 5725-5875 MHz.

Thank you,
E.

