Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB4E606A31A
	for <wireless-regdb@archiver.kernel.org>; Fri, 11 Dec 2026 04:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zI6Zl/EY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQd4TeG/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PSg6QE+HXw/SPNPa4xbcJ4uZIXPAjX5GiXLPP0asv8g=; b=zI6Zl/EYPL6x8bA/2V8oVJ+WND
	vVLQJnjw3uCJJuHLOrUpZIJ1zNZzlI9o397Pb8ZOIbyQHlZOcBXJDAr3W0cyMFeXp5/jqQH9nUkSN
	a2ITdmqrr4w/rJbSmVRIjQivR8ka6hcAun4Jkr8HyodzYzbrYqwh2bJRNNTeT0KXD0NDHZZb4LGSc
	+06wOiQM3cuOckV4kzKkKZGaBZPqO2BGVzPrMMo559v4a3yCKB0gecmWrVE6pME2L3YcsO5kHLTpl
	+cKKmIYY4wlildZHDHIyGGMqowL2/4JsZu+vJharM56/A+i3exaZnsXWujWDPUB51nwTaKQ09i3/3
	S3VfuwTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsX3-0000000HI3Y-1UFd;
	Fri, 11 Dec 2026 04:46:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsX2-0000000HI3J-0Z3v
	for wireless-regdb@lists.infradead.org;
	Fri, 11 Dec 2026 04:46:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3BF896010B
	for <wireless-regdb@lists.infradead.org>; Fri, 11 Dec 2026 04:46:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E79EA1F00A04
	for <wireless-regdb@lists.infradead.org>; Fri, 11 Dec 2026 04:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796964414;
	bh=PSg6QE+HXw/SPNPa4xbcJ4uZIXPAjX5GiXLPP0asv8g=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=WQd4TeG/zlmm9QFrU7eY1iiARv5fkards0wfovCnOzgB3ds5ehbwYTq0N9lHSzVfn
	 gxQbBEKE4J2dHh1ZwWACemhPffg89U1wFtW7bhqtLsKQnTh4rJgyRxzdLxQiUCUGuT
	 HPzOMJWY/PvBT6Mr66yveCLutNavIF1pjU6+v4BcBLnYfjxfjaG2hdSeM7dMnle0mG
	 z3Rumj5o7h+zvq3XBJlfVpLCnoyszfuLNz1xXPYyz60IzoRDuP76LfmJdQXojTsSUv
	 erNUjVfklaL22Dv3OBtD8ERT7qfsQINU0gz1tt3HxfCuImluAj+XPhdoyro2SMzXp2
	 wivemADv8WRbQ==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b03b687d6fso4601071fa.1
        for <wireless-regdb@lists.infradead.org>; Thu, 10 Dec 2026 20:46:54 -0800 (PST)
X-Gm-Message-State: AB4q+uFNdIECspokbh7Zd8hZIpYaZQ0xfTI8Q1RR416dAQIR7YLeDk6a
	o+s8knAzC7xNGtBDGzlRRpEIocXMOja3oqW1mIpagT5CXm/sSQZXatYAJXKaneqmmhi7TjVpw9R
	cqVJPRyqMXNLsQW0zuEW6wTq9buvtk8Q=
X-Received: by 2002:a05:6512:1243:b0:5bf:e643:cb75 with SMTP id
 2adb3069b0e04-5c50555ef8bmr281255e87.48.1796964413398; Thu, 10 Dec 2026
 20:46:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CACnMqVp-UtqhmLthv9zutVNwO+5Czp4vs3ZhNFjG+eO9TsxbxA@mail.gmail.com>
In-Reply-To: <CACnMqVp-UtqhmLthv9zutVNwO+5Czp4vs3ZhNFjG+eO9TsxbxA@mail.gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 11 Dec 2026 12:46:41 +0800
X-Gmail-Original-Message-ID: <CAGb2v67acx57Fw8EEYkqgsOe2DATwdpD_U3rEOrv=KmrMSo=HA@mail.gmail.com>
X-Gm-Features: Aa3M54rFUbPVwOSZDJI822zT29F7ohqZxJCoXVZG0VdLz2NIc3v9uVLPMkjUSvw
Message-ID: <CAGb2v67acx57Fw8EEYkqgsOe2DATwdpD_U3rEOrv=KmrMSo=HA@mail.gmail.com>
Subject: Re: wireless-regdb: GE (Georgia) is missing 5470-5725 and 5725-5875 MHz
To: Edward B <mellaidev@gmail.com>
Cc: wireless-regdb@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: wireless-regdb@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <wireless-regdb.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/wireless-regdb/>
List-Post: <mailto:wireless-regdb@lists.infradead.org>
List-Help: <mailto:wireless-regdb-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/wireless-regdb>,
 <mailto:wireless-regdb-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "wireless-regdb" <wireless-regdb-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 6:21=E2=80=AFAM Edward B <mellaidev@gmail.com> wrote=
:
>
> Hello,
>
> I noticed this while testing a Linux Wi-Fi device in Georgia.
>
> The GE (Georgia) entry in db.txt allows only 5150-5350 MHz on 5 GHz.
> The national frequency plan of the Georgian National Communications
> Commission (GNCC) also allows WAS/RLAN in the upper bands:
>
> https://comcom.ge/uploads/other/14/14075.pdf
> Annex 1, Table 3 (interface requirements for broadband data
> transmission systems, including WAS/RLAN):
>
> - 5150-5350 MHz: 200 mW averaged EIRP, indoor only
> - 5470-5725 MHz: 1 W averaged EIRP, DFS/TPC (EN 301 893)
> - 5725-5875 MHz: 2 W averaged EIRP, max spectral density
>   100 mW/MHz (EN 302 502, ECC/REC (06)04), no indoor-only note
>
> Because of this, Linux devices in Georgia that follow the AP's
> country code (GE) cannot see networks on channels 100-140 and
> 149-165, while such networks are legal there.
>
> Could you please review the GE entry against this document?
> I may have missed an earlier report about 5470-5725 MHz; this one
> also covers 5725-5875 MHz.

This has been updated in the repository. I just haven't tagged a new
release yet.


ChenYu

