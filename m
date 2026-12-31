Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CFB606A31F
	for <wireless-regdb@archiver.kernel.org>; Thu, 31 Dec 2026 07:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XxMa2JdV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pr91+7ub
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1hk8vms16slJbSUM3R55E6wbIAn+Hss8tEFMPyNg4NI=; b=XxMa2JdV1c5AqGdbwYjSjNpGcv
	KNUgKB5yyaVhGXp3btNlMGJBDrzDvQajLdjhsjaqKx6B9RzZvU89wWsW/FhAUhVO9KLdEtw7OUG1l
	0auY/u6S2mXlzZaI73RmiISvfT5yV1UoRJbi+REHj34ZLlzrXBUYmyT/5CCwjm3oqdbTRQ/AxZXTf
	5VPwDjjwxLQJ3Rcv82bOvjn2bXFqiIpxmU+ntcVWBx28v/7PhUXJ7Ffr8N1ynegybD5/cf2LiMEb5
	moekNGh1sRlNN3Oc5krYcrOlsUHK2KdyPGPs3ss6YuiVNw0P+Llik+S+DiThPu6cIfvphEVQxR53c
	PrswH+4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAXR-00000006zcr-4BGY;
	Thu, 31 Dec 2026 07:25:30 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjAXP-00000006zcQ-0t8E
	for wireless-regdb@lists.infradead.org;
	Thu, 31 Dec 2026 07:25:28 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c5588e01920so1206114566b.0
        for <wireless-regdb@lists.infradead.org>; Wed, 30 Dec 2026 23:25:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798701925; cv=none;
        d=google.com; s=arc-20260327;
        b=WbwVKkwxMhjlQSAinmGVGjOpsGje8kWel6n0lQ5veVDXd18B/YSEwr6dfaCJZpXiNo
         yzW3bx6DmauLzoM+xic2NF8V4UvQEHMYBrjxjWTrSUBU2QoIOr2EcaNwMkntTi7h6KT6
         ebtk+2RcFqb7vI2vGOuKbYrn5FUymn4qT8vZdFaz8NubiCufJ3wYIRo3MyGH2r6Yhz2u
         MqM8vtKS8W2uDJElg6wTeu9ZjNMLrJLJpX77W04duB1WCfrWAKTqk3779rqhGCLsIVrB
         ypJ62na5QMzSKwGG13p2AEUswKYyyWUoRHCly+S6rOSdYIDdVt3696KXZq8FMCWSc8UC
         24PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1hk8vms16slJbSUM3R55E6wbIAn+Hss8tEFMPyNg4NI=;
        fh=zEjs4na2E33PaJWL9wE98zonyf1m3HmFc9Csn/R2X38=;
        b=JP0heic7VYjSbEvPQzC5wZj1BR08PjWvBqDVNFz2l3q2VXXHj5U7OQkjuOJ5hCXGIG
         zRwwiVSJy6uLGDy3D8VxDaV7FSeFkxfC4k5D84yklS6Vc/NgP57VfMt7d8Tzu576pGFM
         iW4C974sdU9+BjDvg+iu+YZ/iMPIfcJESftauQmIHY95jbxxiqMjE/tWqG9Jr3tvB259
         wOWA06aa9/XfuRZMpS4qZj+SF9XAhqWgfGbetRxHCkeRJad5kVeAFuAnRB95v60fQH5b
         J5TDHTjN/0NCyX2i25OcP7R/VpPyn2DQH8YQIwikcjUMnofIYzTmu8ordofTUIM0Joww
         ZhyA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798701925; x=1799306725; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hk8vms16slJbSUM3R55E6wbIAn+Hss8tEFMPyNg4NI=;
        b=Pr91+7ub5ZjHd7K5I1rZeFivUbp8hPKqpB1H8E3oS//Itq8Oi1quzVvsOtzKiUJbMd
         RklZIKNG8XcaR8b7te/b2oEA/F5Davfi24/iI2OZ9Lock1ExNvwqDYtDC0Z1ZCU6c4vR
         e93JxP7J1B9FMW4lhSnYAKBOVsUBA5eMjF82OS16+m3rlOLX9A4Uv9mnrPszlmo4oLLo
         VWlVI9szRVzqdpl63LCqYugMlUP2gbO4tfWVueHV1Pxh6QM/+kYjiGhTBA1dCm25vn4D
         rYZ0P/fCAQXtPaNweuQCdvhrECCbOl8M8GhLmsVsdWhXsGxbYrX7yv51LQJ2ew1JWdYf
         U53Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798701925; x=1799306725;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1hk8vms16slJbSUM3R55E6wbIAn+Hss8tEFMPyNg4NI=;
        b=X8rPKeMp9W2bSS6OY9j6uvKLdSkSaJXEr6ui2n8qMcalcuknG/DL1qXSdMxQRqPx5X
         R+f3SnsOLQxc1KqJ1rpPe3lhIydQNLib7IIGaS7UOWtv/q/NH46ouXX1HZ7pS1/d1XaS
         OJtSQDeI8nuFc3MVXiXCXp33zh0jlnXWVvpACubcka3bIgy0bM1c0KKE7CP4x/IG43YH
         UZAaJvpWqDBE3nFxzqJje1gBciXoyCSCQbS8vw8xurJlBcontV4ls4V2pXS4DTWpa7bV
         UO4kSmX5h5vovqW+9qExSML4wclOSlKGSupM/eyN+h9oLlL5sG2Q9VDBjdQ0Vd7o40G4
         sbnA==
X-Gm-Message-State: AB4q+uHhL4JBcr8hNb9hLFxWtdnZij2cY04xsIz3uq+K2SRi7FS93uX/
	thM8VOZS1/P+FkSM8R3MJyZhvU8pDNrzEKAspEbzrVxn6bzhQsfbVA5WAQ7ag3GcbGNYmzo2cIB
	dHdLozmYpbARthSftS0KVO5GK1Zc7gVUu/a+8
X-Gm-Gg: AZFdTZdt667EzUzrZQaGZyrxIWNHGceiKiL+NBjPf6XkmFin3egFa0D5TH+UcvXFjry
	hgc2BenPU4caaiV83ZXAzxlg8XdH76o3ebML3Lkod5N1JY9iy6lxJTyVsHvHBvvDHCn+11eV+LB
	aoBQpVafaiXbKpAl2OENfm4DH3nWojWnxs+2NXAWZliwgXC8FkY67IFmqpg26+kIALLE1kyyMKI
	pHZVjgaky9DnLgyjGd5E4/Bfw82K5Hv58OcujUg6qq6Lkzsh5eA10opyXSQPeMBaxfbg8Rfy1se
	XYKXG5FaNBDhYj+s9vTqEFyYd4rPrUQ7oVZYKet6nELVVV+k0hpmgLRcL1b+rvtiikBGxoHkbM9
	8gAvAQ9l5kAqUssz4uaH/t0X5mrCJ9lAGCBHfMWeqThxVUh6IC9jwrxxs
X-Received: by 2002:a05:6938:e051:20b0:c5a:7648:40c9 with SMTP id
 a640c23a62f3a-c5a764841f9mr327578766b.20.1798701925127; Wed, 30 Dec 2026
 23:25:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230061619.22539-1-wens@kernel.org>
In-Reply-To: <20261230061619.22539-1-wens@kernel.org>
From: Ping-Ke Shih <pkshih@gmail.com>
Date: Thu, 31 Dec 2026 15:25:12 +0800
X-Gm-Features: Aa3M54oUuLVLfPKdrkEacH_5JI3atNfxam_klAwM9CFXDzFX3Kx3tDTCOcK8UJs
Message-ID: <CAHrRpum7nQB1Y0_UcWf7pw7xBzQG=wh5J+MoTCJx8ySedmts4g@mail.gmail.com>
Subject: Re: [PATCH] wireless-regdb: Add AUTO-BW to 5150-5350 MHz for India (IN)
To: Chen-Yu Tsai <wens@kernel.org>
Cc: wireless-regdb@lists.infradead.org, Ping-Ke Shih <pkshih@realtek.com>, 
	linux-wireless@vger.kernel.org, 
	Aashish Sharma <aashish.sharma007.as@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_232527_256246_42DC1620 
X-CRM114-Status: UNSURE (   5.45  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Chen-Yu Tsai <wens@kernel.org> wrote:
>
> Add AUTO-BW to 5150-5350 MHz rules so that the two bands can be combined
> and used together for a 160 MHz wide channel.
>
> Reported-by: Aashish Sharma <aashish.sharma007.as@gmail.com>
> Closes: https://lore.kernel.org/wireless-regdb/CANTG8c2Zr-WD9EiwbpAoksE99TuMngKtkM5jqJDCLqLMCftRUg@mail.gmail.com/
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Ping-Ke Shih <pkshih@realtek.com>

