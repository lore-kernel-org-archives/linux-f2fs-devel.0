Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219FE606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Y1TOd1nA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TuyfnxL6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GLL+irwd;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXoSh+Zm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=U/3GjToBJuXU9jTGs+j3Tlo9xIFnXuadBbmHA6DeiUw=; b=Y1TOd1nAvFNCG5Cyj+g3s9Z50B
	vcf7dTkPDRIfhRnHRsS+DEFNM6nttLHqWqTb2DeiaskJ+7l7T7sVWtnnPPDAxFMlZsE31dZBE4W2s
	GsbjhLThUK97rZ6iqFF/H80a47AY+sm4qzL8tDRbGUzEK51/ugk42ArRXf1W/jKsZziA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZBF5-000000000Xf-3aLv;
	Thu, 03 Dec 2026 18:09:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <daeho43@gmail.com>) id 1xZBF4-000000000XX-2yR8
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 18:09:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FLNdYJCodj6dKBPvR2gT0+2g4M99ak79FTaHdQ55WIE=; b=TuyfnxL6OwxFaXNhrMQMJIPlkW
 h3h1DmwG2tUn/ov1NriFQVZn+0kgkEllpMCriGb6sdbZO0EeEVUuOs0NS40fzuM9keWd06lLPNxAb
 E0+FDIHFeQDJfRISNXvwNZto4Y80IYlYrJ6vcYifEql02XF21k2ysezgUzfKQbD0aBHI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=FLNdYJCodj6dKBPvR2gT0+2g4M99ak79FTaHdQ55WIE=; b=GLL+irwdv4U1yKImn5d2SsJ6AT
 qPDQl/BpuAA9KQtFI+SMT70dFGnSwgctsC9+X1bhu+1glXsQsY8BUxG9C42WkYo+vP2He4o85UPaV
 LWoxL24f7NpxT5RHb6MfsEUYoyockj+1PNjySm+frEjpnWaPrUKESYrKzSgc8l9YWIZ0=;
Received: from mail-pf1-f174.google.com ([209.85.210.174])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZBF2-000000000fh-2hPk
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 18:09:14 +0000
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8c4cc85a315so91747b3a.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 10:09:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321347; cv=none;
 d=google.com; s=arc-20260327;
 b=hXWyjxhJax1cQIfg0gYoJ2xZ0aUwm2A+qeM+kkrNGUbT68ssf9/mPvflS7AUe3IGHu
 OWn2sj86zlE5ODEmefDmnObuMPYeZ5zyiD4sSCuQ6IZObGdmXzE9wZKz5GhAO6m5UkD8
 6K5bN8w3g2MCsDDOFnMqgM0Fw3Onp63SJ3xhNhFNCY7WrfxxznX3i0SY9x6uN2noiI/j
 kEtpRlflVI6qqDez0qT5PwsshtdsXKg7I14FLFpdhQdmz+sj3foHkgLaqLpXw4kVVvYJ
 w4hOpAlj5/QnJAuzlAfG9QVHcyVr7aQa1ZRBoIzwCQu5NxjXyc7BiCqKyY0HezbnGFVw
 +CZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=FLNdYJCodj6dKBPvR2gT0+2g4M99ak79FTaHdQ55WIE=;
 fh=qR4piYTrGmQqVygQBlLx0lrTyLac9AEcbLuIMoZbnNY=;
 b=ZcgI275VvSgF2OMvz7NgDugKyG2ifJVKanWmpjd9C4OMo1F3Y07lDRGRUg70zTQjBF
 QdwNzz4UKxaFv/OMndaY8r/FWcdyaWMG3Cnvx5fLjL7i3bE66Ni23oFFQTtYWB0XRMoU
 VQsSxJkjtNMNiEcCeZKwpD5IpMH50eSRTL1WSuWtkxgOtHAVM//HMGgBFitl4uBcodN1
 pgFSHzs3zq8zy4YTYG9LcKvgKYrBhsQBx9hZ8q6nMNwuu1XOgZrK3kCx3d6fOyz+1HHJ
 6NCIFP4axZSVIWhDWjrwY83WRqsFisLH1aLJ7/T/GmX9831BJuq/ME9MJEwJhM2nAj7p
 Jscg==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796321347; x=1796926147; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FLNdYJCodj6dKBPvR2gT0+2g4M99ak79FTaHdQ55WIE=;
 b=RXoSh+ZmArW61lqWYTy4JR5rftL3zhqNg2gKX7c4ZZd1QtRKe+ySrPKk1j/W+zE0GK
 4TcsOoubawwBORHS2mFf7mg5LwD4RJbYsizewLo2i5ca7DAN2N5t3pBX3uYu2ifpFltF
 EZ8X+haRy5Ho7aet6y3NrnZ/OFsjOXfn/j5y8R7McivFt5ZW1v6+D81JI/JTGIcoBGSj
 Ab3XMhR7U3Q+/AmJxC4JJuRAsSnyL6NF4hAJOkZEbf/61A0DGvxB7wy48e+Qd/Peerpc
 CDuVu8Qy4w43Y/tlT12yDFH1EFj5rsCxUOLJXoGWz1/dR2A5BSPVKYwJK1Yu9tpqDFTZ
 Ub2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796321347; x=1796926147;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FLNdYJCodj6dKBPvR2gT0+2g4M99ak79FTaHdQ55WIE=;
 b=qye2LceS6QXaqSLcti7rNzJGua7xcGN6AC6HC5q4RBOzBH0ZsFaNNdICGkTL5lG0Sz
 R8x+2TiPNzq3SB/jFhkrc+UDwnBrExaFFdCQJvNMBsOPnjow9ttJRvkx1id1/NcptMYg
 vMFqmQaj6RVR0nhNVFVlmoJ8EWwhip45Pc2vnzntzAoW0B+Gf+VhUxu4sdoEqxYs+VU/
 cWpJQlHjkifUNrDoqv+YydM5Uq+d8D355cuZMWal9HewiNeIrOJ1hdexuqMHFUWFmKl8
 ZO1d7OYuQz6fCqG97RjXiwSLLFl5pLVk+xwxywY2pJcbHwQNS7eERv1QQ/4AfAH0MHZV
 TUfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFWAytS6Z2v1P8qUI7cevB3rWLpOQ8+CPrwXLTtpNq8lByN+HpoD7VoR2DAz6bUSKPhHLe33SRZRBxm3p+BSUh3@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9bk3H92jNsF9NEnbMkzwyW/Y8gWmE5qaBginEEkj58IW6bOv39
 Q9vx8cjQQLlrvy3AsMJFoGz1E3sYrYnQfYdcGrmfdl8KEDL6L8u4e7VD7xVdaOyf9z+eDhAMUhU
 QkkB0RtbxTGgaJiUz6ogOeXbQ1T56DZs=
X-Gm-Gg: AZFdTZeDmGHQjJck7LVloEsAX55VAvF2Viqo9ZY6faixVGlweFnPQ+UpLLY3fLZLABM
 Wxgx83v9uS2zks+ChULuqEGih5pAKXUwlAGC99FsRQbGdcrWc2Ow6elWzjFE9FY+RqciT7qoEfz
 EKJNxnIGhywXw940MNATfXw2b2/LtiauMvoF4599NkGoXXzD9mG5CVzE3BrjYPTEI69bxtZtJsy
 FIXorq5WcizLp8rJLIZ8rdFFbfPH8vENFlwDJ5wqeK86M2Z1fvzQBgPiUCsx0wKHnzKbp94QwVH
 dLBb3XEHu9pizz65Gg8dK9rzT1Yi9DOZgnDjWp2a94iqL3ZWW79glaJosFlrYY+EXX0p5bRIID5
 L90G8zYLlJwpigWIL2h9rdVbSUCKJxFwZe+gk6r+oBwvkyvVAVQKWP//KTJQtGqLUFec5gmu/Ti
 /jvmGF1QbGywEM+Y0ntrSfE4Q=
X-Received: by 2002:a05:6a20:2448:b0:3dd:a197:ede6 with SMTP id
 adf61e73a8af0-4014dd64312mr54106597637.53.1796321346858; Thu, 03 Dec 2026
 10:09:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201110842.1825797-7-chao@kernel.org>
 <20261201110842.1825797-12-chao@kernel.org>
In-Reply-To: <20261201110842.1825797-12-chao@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Thu, 3 Dec 2026 10:08:50 -0800
X-Gm-Features: Aa3M54rxGWXPnAQdtLcGgUxhV3At95NnN3h0mAMZd1Hfd1FUvNxEJ_5erKBSQMU
Message-ID: <CACOAw_w2SJMeKaf6B+=7OEYjfzPpF2rBiyX0HZwN726j5mFbyA@mail.gmail.com>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xZBF2-000000000fh-2hPk
Subject: Re: [f2fs-dev] [PATCH 6/6] f2fs: atomic: fix to disallow shrinking
 atomic file via truncate
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: jaegeuk@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 Daeho Jeong <daehojeong@google.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCAzOjA54oCvQU0gQ2hhbyBZdSB2aWEgTGludXgtZjJmcy1k
ZXZlbAo8bGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQ+IHdyb3RlOgo+Cj4g
RnJvbTogQ2hhbyBZdSA8Y2hhb0BrZXJuZWwub3JnPgo+Cj4gSW4gZjJmc19zZXRhdHRyKCksIHRy
dW5jYXRpbmcgYW4gYXRvbWljIGZpbGUgdG8gYSBzbWFsbGVyIG9yIHRoZSBzYW1lIHNpemUKPiBj
YWxscyBmMmZzX3RydW5jYXRlKCkgb24gdGhlIG9yaWdpbmFsIGlub2RlLCB3aGljaCBjYW4ndCBi
ZSByb2xsZWQgYmFjayBieQo+IGFib3J0aW5nIHRoZSBhdG9taWMgd3JpdGU6Cj4KPiAxLiBJdCB6
ZXJvZXMgYW5kIGRpcnRpZXMgdGhlIHBhcnRpYWwgbGFzdCBibG9jayB2aWEgdGhlIG9yaWdpbmFs
IGlub2RlLAo+ICAgIHdoaWxlIHRoZSBmb2xpbyBtYXkgaG9sZCB1bmNvbW1pdHRlZCBkYXRhIGFu
ZCBoYXZlIGxvc3QgaXRzIGF0b21pYyBmbGFnCj4gICAgYWZ0ZXIgaXQgd2FzIHdyaXR0ZW4gYmFj
ayB0byB0aGUgQ09XIGlub2RlLCBhbmQgaXQgZnJlZXMgY29tbWl0dGVkCj4gICAgYmxvY2tzIGJl
eW9uZCB0aGUgbmV3IHNpemU6Cj4KPiAgICB3cml0ZSAxMDAwMCBieXRlcyBvZiAweDQxLCBmc3lu
YyAgICAgICBjb21taXR0ZWQgZGF0YQo+ICAgIGlvY3RsKEYyRlNfSU9DX1NUQVJUX0FUT01JQ19X
UklURSkKPiAgICBwd3JpdGUoOTA0IGJ5dGVzIG9mIDB4NTUsIDQwOTYpICAgICAgICB1bmNvbW1p
dHRlZCBkYXRhCj4gICAgc3luY19maWxlX3JhbmdlKDAsIDE2Mzg0LCBXQUlUX0JFRk9SRSB8IFdS
SVRFIHwgV0FJVF9BRlRFUikKPiAgICBmdHJ1bmNhdGUoNTAwMCkKPiAgICBzeW5jX2ZpbGVfcmFu
Z2UoMCwgMTYzODQsIFdBSVRfQkVGT1JFIHwgV1JJVEUgfCBXQUlUX0FGVEVSKQo+ICAgIGlvY3Rs
KEYyRlNfSU9DX0FCT1JUX0FUT01JQ19XUklURSkKPgo+ICAgIEFmdGVyIHRoZSBhYm9ydCwgdGhl
IG9yaWdpbmFsIGZpbGUgaGFzIDkwNCBieXRlcyBvZiBhYm9ydGVkIDB4NTUsIGFuZAo+ICAgIG9u
ZSA0S0IgYmxvY2sgb2YgemVyb2VzLCB3LyA0S0Igb3IgMTZLQiBibG9ja3MuCj4KPiAyLiBJbiBh
dG9taWMgcmVwbGFjZSBtb2RlLCBpX3NpemUgb25seSBjb3ZlcnMgdGhlIG5ldyBkYXRhLCBzbyBl
dmVuCj4gICAgdHJ1bmNhdGluZyB0byB0aGUgY3VycmVudCBpX3NpemUgZnJlZXMgY29tbWl0dGVk
IGRhdGE6Cj4KPiAgICB3cml0ZSA1MTJLQiwgZnN5bmMgICAgICAgICAgICAgICAgICAgICBjb21t
aXR0ZWQgYmxvY2tzIDAuLjEyNwo+ICAgIGlvY3RsKEYyRlNfSU9DX1NUQVJUX0FUT01JQ19SRVBM
QUNFKSAgIGlfc2l6ZSA9IDAKPiAgICBwd3JpdGUoMCwgMTAwMDAwKSAgICAgICAgICAgICAgICAg
ICAgICB3cml0dGVuIHRvIENPVyBpbm9kZQo+ICAgIGZ0cnVuY2F0ZSgxMDAwMDApICAgICAgICAg
ICAgICAgICAgICAgIGZyZWVzIGNvbW1pdHRlZCBibG9ja3MgMjUuLjEyNwo+ICAgIGlvY3RsKEYy
RlNfSU9DX0FCT1JUX0FUT01JQ19XUklURSkKPgo+ICAgIEFmdGVyIHRoZSBhYm9ydCwgMTAzIG9m
IDEyOCBibG9ja3Mgb2YgdGhlIG9yaWdpbmFsIGZpbGUgYXJlIHplcm9lcywKPiAgICB3LyA0S0Ig
YmxvY2tzLgo+Cj4gU1FMaXRlLCB0aGUgbWFqb3IgdXNlciBvZiBhdG9taWMgd3JpdGUsIG5ldmVy
IHNocmlua3MgdGhlIGRhdGFiYXNlIGZpbGUKPiBpbiBhbiBhdG9taWMgd3JpdGUsIGl0IG9ubHkg
c2hyaW5rcyBpdCBhZnRlciBjb21taXQuIFNvIGxldCdzIHJldHVybgo+IC1FT1BOT1RTVVBQIGZv
ciBzaHJpbmtpbmcgYW4gYXRvbWljIGZpbGUsIGFzIGNvbW1pdCAwNmRmZTRhN2ViNjkgKCJmMmZz
Ogo+IGRpc2FsbG93IG1tYXAgd3JpdGUgYW5kIGRhdGEtbW9kaWZ5aW5nIGZhbGxvY2F0ZSBvbiBh
dG9taWMgZmlsZXMiKSBkb2VzCj4gZm9yIEZBTExPQ19GTF9QVU5DSF9IT0xFIGFuZCBGQUxMT0Nf
RkxfQ09MTEFQU0VfUkFOR0UsIGFuZCBza2lwCj4gZjJmc190cnVuY2F0ZSgpIHdoZW4gdHJ1bmNh
dGluZyBpdCB0byBpdHMgY3VycmVudCBzaXplLiBFeHRlbmRpbmcgYW4KPiBhdG9taWMgZmlsZSBp
cyBzdGlsbCBhbGxvd2VkLiBUaGVuIGZ0cnVuY2F0ZSgpIHJldHVybnMgLUVPUE5PVFNVUFAgaW4g
MS4sCj4gYW5kIHRoZSBvcmlnaW5hbCBkYXRhIGlzIGludGFjdCBpbiBib3RoIGNhc2VzLgo+Cj4g
Rml4ZXM6IDNkYjFkZTBlNTgyYyAoImYyZnM6IGNoYW5nZSB0aGUgY3VycmVudCBhdG9taWMgd3Jp
dGUgd2F5IikKPiBGaXhlczogNDFlOGY4NWE3NWZjICgiZjJmczogaW50cm9kdWNlIEYyRlNfSU9D
X1NUQVJUX0FUT01JQ19SRVBMQUNFIikKPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+IENj
OiBEYWVobyBKZW9uZyA8ZGFlaG9qZW9uZ0Bnb29nbGUuY29tPgo+IFNpZ25lZC1vZmYtYnk6IENo
YW8gWXUgPGNoYW9Aa2VybmVsLm9yZz4KPiAtLS0KPiAgZnMvZjJmcy9maWxlLmMgfCAxNSArKysr
KysrKysrKysrKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDE0IGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkKPgoKSGkgQ2hhbywKClNocmlua2luZyBpcyByZWplY3RlZCB3LyB0aGlzIHBhdGNoLCBi
dXQgZXh0ZW5kaW5nIGhhcyB0aGUgc2FtZSBwcm9ibGVtIGFzCjEuOiBmMmZzX3NldGF0dHIoKSBj
YWxscyBmMmZzX3plcm9fcG9zdF9lb2ZfcGFnZSgpIHcvIHdyaXRlYmFjaywgc28KZmlsbF96ZXJv
KCkgZGlydGllcyB0aGUgRU9GIGJsb2NrIHZpYSB0aGUgb3JpZ2luYWwgaW5vZGUgdy9vIHRoZSBh
dG9taWMKZmxhZywgYW5kIGRvX3plcm9fcG9zdF9lb2ZfcGFnZSgpIHdyaXRlcyBpdCBiYWNrLiBJ
ZiB0aGUgZm9saW8gaG9sZHMKdW5jb21taXR0ZWQgZGF0YSBhbmQgaGFzIGxvc3QgaXRzIGF0b21p
YyBmbGFnLCB0aGUgZGF0YSBpcyB3cml0dGVuIHRvIHRoZQpvcmlnaW5hbCBpbm9kZToKCiAgd3Jp
dGUgMTAwMDAgYnl0ZXMgb2YgMHg0MSwgZnN5bmMgICAgICAgY29tbWl0dGVkIGRhdGEKICBpb2N0
bChGMkZTX0lPQ19TVEFSVF9BVE9NSUNfV1JJVEUpCiAgcHdyaXRlKDkwNCBieXRlcyBvZiAweDU1
LCA4MTkyKSAgICAgICAgdW5jb21taXR0ZWQgZGF0YQogIHN5bmNfZmlsZV9yYW5nZSgwLCAxNjM4
NCwgV0FJVF9CRUZPUkUgfCBXUklURSB8IFdBSVRfQUZURVIpCiAgZnRydW5jYXRlKDIwMDAwKQog
IGlvY3RsKEYyRlNfSU9DX0FCT1JUX0FUT01JQ19XUklURSkKCkFmdGVyIHRoZSBhYm9ydCwgdGhl
IG9yaWdpbmFsIGZpbGUgaGFzIDkwNCBieXRlcyBvZiBhYm9ydGVkIDB4NTUgYXQgODE5MiwKYW5k
IHN0aWxsIGhhcyB0aGVtIGFmdGVyIGEgcmVtb3VudC4gVGhpcyBpcyBvbiBkZXYtdGVzdCB3LyB0
aGlzIHNlcmllcwphcHBsaWVkLCB3LyA0S0IgYmxvY2tzLCBhbmQgaXQgaXMgdGhlIHNhbWUgdy9v
IHRoZSBzZXJpZXMuIFcvbyB0aGUKc3luY19maWxlX3JhbmdlKCkgb3IgdGhlIGZ0cnVuY2F0ZSgp
LCB0aGUgZGF0YSBpcyBpbnRhY3QuCgpTbyBob3cgYWJvdXQgcmVqZWN0aW5nIGFueSBzaXplIGNo
YW5nZSBvZiBhbiBhdG9taWMgZmlsZSBoZXJlLCBhcyBpbiBbMV0/ClNRTGl0ZSBkb2Vzbid0IHNl
ZW0gdG8gbmVlZCB0byBleHRlbmQgaXQgdmlhIHRydW5jYXRlIGVpdGhlciwgYXMgaXQgZXh0ZW5k
cwp0aGUgZGF0YWJhc2UgZmlsZSBieSB3cml0aW5nIHRoZSBsYXN0IHBhZ2UuCgpbMV0gaHR0cHM6
Ly9wYXRjaHdvcmsua2VybmVsLm9yZy9wcm9qZWN0L2YyZnMvcGF0Y2gvdGVuY2VudF8xM0Y4NEFF
REVCQ0MxNzBCRTEyMUFEQTJENDRFQTY5Q0VBMDdAcXEuY29tLwoKVGhhbmtzLAoKCj4gZGlmZiAt
LWdpdCBhL2ZzL2YyZnMvZmlsZS5jIGIvZnMvZjJmcy9maWxlLmMKPiBpbmRleCA1YWQ3NzJhNDFm
OWIuLmZjZjMyNmUzZDE5YiAxMDA2NDQKPiAtLS0gYS9mcy9mMmZzL2ZpbGUuYwo+ICsrKyBiL2Zz
L2YyZnMvZmlsZS5jCj4gQEAgLTEyNzksNiArMTI3OSwxNCBAQCBpbnQgZjJmc19zZXRhdHRyKGNv
bnN0IHN0cnVjdCBtbnRfaWRtYXAgKmlkbWFwLCBzdHJ1Y3QgZGVudHJ5ICpkZW50cnksCj4gICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBGMkZTX0JMS19UT19CWVRFUyhzYmksIENBUF9C
TEtTX1BFUl9TRUMoc2JpKSkpKQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcmV0
dXJuIC1FSU5WQUw7Cj4gICAgICAgICAgICAgICAgIH0KPiArCj4gKyAgICAgICAgICAgICAgIC8q
Cj4gKyAgICAgICAgICAgICAgICAqIFNocmlua2luZyBhbiBhdG9taWMgZmlsZSB3b3VsZCBjaGFu
Z2UgdGhlIG9yaWdpbmFsIGlub2RlLAo+ICsgICAgICAgICAgICAgICAgKiB3aGljaCBjYW4ndCBi
ZSByb2xsZWQgYmFjayBieSBhYm9ydCwgYXMgZm9yIGZhbGxvY2F0ZSgpLgo+ICsgICAgICAgICAg
ICAgICAgKi8KPiArICAgICAgICAgICAgICAgaWYgKGYyZnNfaXNfYXRvbWljX2ZpbGUoaW5vZGUp
ICYmCj4gKyAgICAgICAgICAgICAgICAgICBhdHRyLT5pYV9zaXplIDwgaV9zaXplX3JlYWQoaW5v
ZGUpKQo+ICsgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiAtRU9QTk9UU1VQUDsKPiAgICAg
ICAgIH0KPgo+ICAgICAgICAgaWYgKGlzX3F1b3RhX21vZGlmaWNhdGlvbihpZG1hcCwgaW5vZGUs
IGF0dHIpKSB7Cj4gQEAgLTEzMzgsNyArMTM0NiwxMiBAQCBpbnQgZjJmc19zZXRhdHRyKGNvbnN0
IHN0cnVjdCBtbnRfaWRtYXAgKmlkbWFwLCBzdHJ1Y3QgZGVudHJ5ICpkZW50cnksCj4gICAgICAg
ICAgICAgICAgIH0KPiAgICAgICAgICAgICAgICAgdHJ1bmNhdGVfc2V0c2l6ZShpbm9kZSwgYXR0
ci0+aWFfc2l6ZSk7Cj4KPiAtICAgICAgICAgICAgICAgaWYgKGF0dHItPmlhX3NpemUgPD0gb2xk
X3NpemUpCj4gKyAgICAgICAgICAgICAgIC8qCj4gKyAgICAgICAgICAgICAgICAqIE5vdGhpbmcg
dG8gdHJ1bmNhdGUgZm9yIGFuIGF0b21pYyBmaWxlIHcvIHRoZSBzYW1lIHNpemUsIGFuZAo+ICsg
ICAgICAgICAgICAgICAgKiBmMmZzX3RydW5jYXRlKCkgd291bGQgY2hhbmdlIHRoZSBvcmlnaW5h
bCBpbm9kZS4KPiArICAgICAgICAgICAgICAgICovCj4gKyAgICAgICAgICAgICAgIGlmIChhdHRy
LT5pYV9zaXplIDwgb2xkX3NpemUgfHwKPiArICAgICAgICAgICAgICAgICAgIChhdHRyLT5pYV9z
aXplID09IG9sZF9zaXplICYmICFmMmZzX2lzX2F0b21pY19maWxlKGlub2RlKSkpCj4gICAgICAg
ICAgICAgICAgICAgICAgICAgZXJyID0gZjJmc190cnVuY2F0ZShpbm9kZSk7Cj4gICAgICAgICAg
ICAgICAgIC8qCj4gICAgICAgICAgICAgICAgICAqIGRvIG5vdCB0cmltIGFsbCBibG9ja3MgYWZ0
ZXIgaV9zaXplIGlmIHRhcmdldCBzaXplIGlzCj4gLS0KPiAyLjQ5LjAKPgo+Cj4KPiBfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IExpbnV4LWYyZnMtZGV2
ZWwgbWFpbGluZyBsaXN0Cj4gTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQK
PiBodHRwczovL2xpc3RzLnNvdXJjZWZvcmdlLm5ldC9saXN0cy9saXN0aW5mby9saW51eC1mMmZz
LWRldmVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
TGludXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKTGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3Vy
Y2Vmb3JnZS5uZXQKaHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMvbGlzdGluZm8v
bGludXgtZjJmcy1kZXZlbAo=
