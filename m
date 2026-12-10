Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C42606A325
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=moivHBMy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NpzGDQfK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PwzrsU4w;
	dkim=neutral header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TEV9CdWW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:Date:In-Reply-To:References:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1NqU9kvEIXQhQBqesFrBYdEHmKgkiPeixws5V41ZcFc=; b=moivHBMytMS+R+
	LVQcDgelZqMfCzkiZyvCy9A/JK2+sbfawUd0vYLUXQcJCij0b2O9LPVyJbaYF0C7nvtoasHqYO/yI
	9Xw1O2oGXja2gIzpVdr8cg18tx/gmiwqFJzdAD5uKe+3VFMDDcoJa6CiNmFrykvuBDAGoHb0zVuBH
	wnw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbixc-000000000bz-41Bw;
	Thu, 10 Dec 2026 18:33:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jprusakowski@google.com>) id 1xbixb-000000000bt-1Oyp
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 18:33:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=asDbPVRHTCI1He7qPb3vdbyLoxHksspMtCkR1DVhDA8=; b=NpzGDQfK4Eqd5NkdvEB4pFaKkr
 Y+pAxEwoSKbDxj4Ew8TTnzbpQDWYX6DK6OJGfU22mpHUluxT7tLK2PmCIIxinN76EWSvQRhFtd19r
 GX/Os2gNRZ1eOrqfWAXPj/JJdjCy/S2BbW9dzlhbgMc2exY17Yxs4abTAZW3kS5gRsgk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=asDbPVRHTCI1He7qPb3vdbyLoxHksspMtCkR1DVhDA8=; b=PwzrsU4w521+7d3UEghL1Pl3yx
 pBz3d2Dlt0iu2yC+7gKwwizBI0ZudgH8xZjSX0jgt0xQ55R6yvBjMXS0o4D0e3DB8epUVgLJgjxRG
 xVJ7uOokP/5Ny2UZ8ZQrl3VXHGPH0K12OXymI78OPcyNNKPZ6NKEF90pSwEjF+0cup18=;
Received: from mail-qt1-f180.google.com ([209.85.160.180])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbixZ-000000002BR-3LUY
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 18:33:43 +0000
Received: by mail-qt1-f180.google.com with SMTP id
 d75a77b69052e-55be673e029so19341cf.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 10:33:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796927616; cv=none;
 d=google.com; s=arc-20260327;
 b=TxSYgSxIhpaTGqX0JsTkGYC5iLl+oUOVuOh3TBJkWNf8lzla/1WELdXnZGGIuGNzB+
 uIx5kZ+3+nG63bWKN+IgQPpi15rYkEv1m4iv+WckWuF0HUNJ6tBIXz990i4US+ObLCop
 6KXfEIlWqR9s9VDU0sdvw9bXZmJKwmjc7/3UVgTQGui0GSibXHl0kJjo4qnKYWPZonIj
 k5nFbgPiNEeKNJD4jfD3JpdLxaVnFKGN+b4tMysJmWHHA8p/GhkRBqS8AebWDS2DXp27
 MSa1jAKjV4ar5iySOFIdR2uuuctbyLLGsB73Upx/KUy9ZK8zNQCcFn0dw2GUsYppUE88
 dYkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=asDbPVRHTCI1He7qPb3vdbyLoxHksspMtCkR1DVhDA8=;
 fh=PGKLIf7Iq6m/RZAiC6R2EzLXsVUBibw+L9x8exrFrdE=;
 b=YY7ubMJ0gXbMxzbqa/c/2cL+PkQ8EG7acLPhpf9+W781pGnRmguyfrGOAduxWuxF5u
 TcEL6PnEiZ6H0GQ+qj2Fu2bk2vRO7/c9e7EXTRYUD4C7SwW5Vo3zcrACHgiZmHR1iH3V
 bLA1FzR+KwjLrKO5of2ilclFLqV8CHo1SEiXNVBeE+Hh+Q/jT/TmnlgOhAIbtCldBLbA
 ow0u18TgAbflRl++UX7gdFS886dVxWxIFALsZHQOT4qlQ90Ep2JclTRfDJ0K/FBL/ONL
 lQa5V9eMWCZ/l/KXn+LewpnO0QClhuGeO6J7zR0Crf8yPXPZTTPRaffaLi48w3x5/YnL
 1Zzw==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796927616; x=1797532416;
 darn=lists.sourceforge.net; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=asDbPVRHTCI1He7qPb3vdbyLoxHksspMtCkR1DVhDA8=;
 b=TEV9CdWWPubfJ2abYus2Zm0xDyhg7IhkNL2/OsYbHTr8dSapAGG0qW2IhMgkbP/6cO
 nCwmNhyYynd6B1UaxaBUFoN3pEgOz+2soR9kFFmtljmWaaH9HNTGiIf8a2tIHU66aVYl
 /WLemQ4Htyj4JEqWlFDKIcxkp7QIDF520+hm0ZKeLnz1AdAfcVyfX6nsmIw1QcN5u4iE
 ULvXm6FTXu3P3rFGG9IkTe4dKZj7RuwGZZBjhUW6weXOHLmEq2COygdmZ34u1LsLE48V
 YZBMgOmkQuZe7XaWV1ZBjQ7OPu/H+HBkXRqo3Y5MiY/SHX2M8eVUt+RoQtW6CmynEqrG
 yarw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796927616; x=1797532416;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=asDbPVRHTCI1He7qPb3vdbyLoxHksspMtCkR1DVhDA8=;
 b=NjBuUndr60fvUDJztAN//JGLbfVF/hyda3K1bKzyqYcHtQ13aDEQSVC9JK+YGpLFid
 mlNkrDz5UlUCUBnc+dMIZdSNkdF0xU5HPX6H3RjfmVeIxwlSCo1Qj/7tYAhxN0E88NEq
 jaQZ4CmViNVZ3yO7OTO9gs+mceQ/4Ne0F0clwmuKobZTI4QzdyK6TgwqJp7oLd3utIF/
 iVyZ3KIyVy2vnKfUpIina832ixOMSWqvQuKuE01WWCMWmPDzjiZC8XyWA7q/9CcqR5xW
 CKBgB9trE+JEEtsuWUaDX5hhjubUbPczoC6M4gJvIx/ZaFZCvWvjb/cYu7WpuBkTnhTi
 vgaw==
X-Forwarded-Encrypted: i=1;
 AL+hErGK/+hI1lOJ9GfFb+bxnu9VWCrAqQsOlFpfhrlGPYMksQKPe040i+Zp05UUrmXRx2Zz0nl9A6YjxAggfOqZVhCH@lists.sourceforge.net
X-Gm-Message-State: APuU4Z92X5y94+pUNBoktnEBksWWDLmMhLwC8ORfF/fr1t24JqcGXD9L
 jBapApOP2DIFLV4K9VKmoNrELYdIbbEtqnRrO5kWRjynMh6LwW2ULVhqSn/YY2ZXjXEpWAkFz2W
 uv1Qdi4MpJP/1mMxTxj4bBnYXBGD0j0hkI4Wkdkwe
X-Gm-Gg: AZFdTZc2tUR1cPeY/L2Su4yK/N1cBloW1vMH0LOrAOHgGefpj2flUdMvgF7uvnDAVHN
 j8BgH0d+82EvxJUuLYGnfZjLXlNsgvhvFhRK+hU4rV2kQZ8TE/URPClilchPykuU8bguhkFjOCz
 av4Bb2+7Cnbs0fM1lQZgfdT5pT5BJY9XCm4G68HoclhPgT0FwVJ2wrFeqiHqMGBSMimg/EZ9Eyl
 Su+LxoxoD52oHWNatTPkKdsAwBvQ5VALuBGEyECS5YB3iFqa6qoRexbO9tkZSkXWCM9Q31n2bad
 M/vkl02RyNXbfbn4x6nxenBlCH+rX7lwafPdTo7iFFAGINQFnOwGV3xV1XPWkXrqrCsYjaxSZze
 ekAdD9gfh8G5nmh7mCg9MLeC/PYQkUwZ+SIK4yikazFoiFJECw/hUqI8c3Y/bORQSCNQ6m8OlJv
 xZmchGJUy/CWWCx0Jj
X-Received: by 2002:a05:622a:5591:b0:535:bb33:6351 with SMTP id
 d75a77b69052e-55e9a04a49cmr587201cf.1.1796927615057; Thu, 10 Dec 2026
 10:33:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261019130241.3751829-1-jprusakowski@google.com>
 <axre2EPuMfozL7SL@google.com>
In-Reply-To: <axre2EPuMfozL7SL@google.com>
Date: Thu, 10 Dec 2026 19:33:24 +0100
X-Gm-Features: Aa3M54ogn1htEM15iPPbL7Ry1tUzlzB6LyMOy4igYpimvdH9xInmBYOmQdL5CgA
Message-ID: <CAHwWnciNDve54MmcBYJs2iH_43kW+0_uGLwXDOmqEJw896z_Zw@mail.gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>
X-Spam-Score: -7.7 (-------)
X-Headers-End: 1xbixZ-000000002BR-3LUY
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix stale extent cache in inode page
 after truncation
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Jan Prusakowski via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Jan Prusakowski <jprusakowski@google.com>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgNjoxOOKAr1BNIEphZWdldWsgS2ltIDxqYWVnZXVrQGtl
cm5lbC5vcmc+IHdyb3RlOgo+IFN0aWxsIGEgcHJvYmxlbT8KSW4gcmVndWxhciB0ZXN0aW5nIG9u
IHRoZSBkZXYgYnJhbmNoIEkgbGFzdCBzYXcgaXQgZmFpbCBvbiAxc3QKU2VwdGVtYmVyLiBTbyBw
cm9iYWJseSBub3QgOi0pCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KTGludXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBs
aXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMv
bGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAo=
