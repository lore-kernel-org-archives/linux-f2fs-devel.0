Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AAD606A327
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 10 Dec 2026 03:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=YW9o6/DE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YD4Yx8Ca;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=jocHXzjn;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X68eUPuY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=TCV5zr2WPmtK5stgUYIDqQXquT91gzyh5a3L6xqvL04=; b=YW9o6/DEr9SGN3Axz228Nhhe56
	8z8q9afTkTbU0r2X0UAQlebTWGnsnvvidtiEJzNcp7C3JSp0mmIq0D9bKmZ7AM5B/NGdl35emjJ4K
	fEkhMVHo4gfSjWS81ZL0hANhhPW4mQZsDiq+g2lKlEv0bNZ0DzR6M1jNKOcxYVS71QU8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbUyy-0000000005m-0AGT;
	Thu, 10 Dec 2026 03:38:12 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <daeho43@gmail.com>) id 1xbUyv-0000000005G-0ZwH
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 03:38:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=; b=YD4Yx8CaXH6t2k/mGVJ06o4YdF
 KTrYZovSH4bsDup2Qo3PpEdMuWJNDK7n3SrHFbZwkMakFeyz1YCF/xi0ThJHiw5cJ22udN5Tk+dM0
 JzFdRetRGN4mYUbOTqCSYxo5ICHuz+dv2hYUjEUOrG5Ymq6AQmOiN+8+9Its0f1vk/WE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=; b=jocHXzjntgUKfYSaRF8O8JhGxk
 qqA9O0QNW6U7n7mEh3Y/dDi56XdEXzaONv99Qj5E3kBulfHV8YLKVk1bw1us+mZe3hhQF9Ek/QCtO
 Q6o6XlHp2YovJhFACIWgvzj79H+FkCnmGgLA0FCm4WIR7/7IRwWxy9t3XTp5SqILynpg=;
Received: from mail-lf1-f44.google.com ([209.85.167.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbUyn-00000000799-1epk
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 03:38:01 +0000
Received: by mail-lf1-f44.google.com with SMTP id
 2adb3069b0e04-5c3959a7dd4so1034631e87.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 09 Dec 2026 19:38:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796873874; cv=none;
 d=google.com; s=arc-20260327;
 b=PefkYCA2nCPr9WbqG53TTVVuYsdeFm8DRrTLaV+ivFzi5hBEzG3wLBRmunUEqohq1a
 GcsdcyOzm5yu4X1TpToQoi4l+uZfqCJ3KiRZTF+AXK1+NWlwXfhcOWg3WOI1A9uAbjWk
 JJZYQdy1EVkpOXlfhYv3gAuuu8PVbKy1wpQgSi49OW9enrlKf/FqifA7t0mqk4HSFGFt
 bTmjzOamRSt12fUzkg4Uom0jxQFTve/u5piciRwU9QIBLtp02E/8oKP3rfY3cWX8Xocv
 CHK9VQZw+bsCd872mwe29TlQr8xNGPZ7wkhFMVJ4jxsmMSC8MzrbwjFIyMPHOro7JRfQ
 qRWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=;
 fh=Jrr5bRIDA0Tr7a6OOvkFM4olGrQKniSV/BH5Gk6lbHI=;
 b=pIgiI31X/0ooyxcd3pHFVWFR4gI9YRemz6jBxkUWMwmwV6noxmNsZoThYt3iyEzy3r
 jdMfNSJhCMW7EMEG8AX8mJXeVHsrE4eR+zqQd7sL4CifiiAyEYP2EyDbohdq7YiYQDSw
 rQykOKt8RIThkseKcZNWzGaQY7wCLxP3PHFxzybjqw7iWSuZeH6n8QN3HQ+Xnx/dtrOL
 4TJ3Q2sXO80Jfxwvae7mCOI3slzVRK0i+aKkk88sSCetJMJQjsgQ6dDHNPKBcClCaCPy
 XQzvnu14M8oJbOLBiFCMHSVtl0htSeOfEaYlYToYYyFOvTLBVjcCtZteCb3tREDQITba
 JrKA==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796873874; x=1797478674; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=;
 b=X68eUPuYnBgUnBx4/UNAgAvk8jcSNLx+N7qduTius90ncvGUA2Kq5jJWBvFyn6dB1s
 r4opqPFhkfioC6qFoUsNm/FTb545tT4NAIKXw+dGsyMqen03EJtL2L1LZxPdoUJnNQTM
 t1rFCf0yPs1FjqxyYv1iDpTvcX4q4mvOBGHzuz9ViqABDvh4jKFNr0X/qbYGjcz/uIzM
 x3TIyZLZ7kjr3BjEd6lyQYXr54mKgnaG0rHODcEuImHI5pWTbsJ1RMtAtBqu8cALRb5Q
 QhtqznUzlmFgTdYaaLreWTgS5fYVcWo88Bt6kvrttz4inUxFL2pvIJad4oa+MSrWSdqN
 YHxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796873874; x=1797478674;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=;
 b=JR8dOCx00glhI4DVcBbM+w2xcnOS2qK9/Fm/hBUlceGD3JS7+n++V7nE5DNKhRzei/
 1CisL9R2yXorTH7RypoB5bw0gTI7uKvc+nAEPATBXyJgtwFYGLwntIZstjZiT/J5UHnE
 EONqSd6BHBCsiFRX8N4qF9LUtNNOVYDuH2Ee134zo0nCHBJGH02M/kFfBj+ZtTn2mH2k
 9BASd6qsuhaNAWc/s+ayR7MjUdZLKG8KCOFDvuSumMHt8DK0OCeDSPE9iz4BidlZmQIx
 /BAIjGhBjlq7PV1SAcWNqC20MhPnSjsurRAoK4DNJd+4xN3T8JRcjlSiANhuQ5juFS/j
 MRkA==
X-Forwarded-Encrypted: i=1;
 AL+hErHgQ2bQrC9S5FQaki5d1CrxedUgCYDFut2ofEE59sifE9dSxc+oYb6l/XlLIZcmrmPPzHtrga0ty1Iih2H0TAAE@lists.sourceforge.net
X-Gm-Message-State: AB4q+uH5ly3HtNam1ph92jeunHKh/MvBOv1JytfngQAX3XzKvc0MNXGd
 Kp7X+aAMrMHXvpFiaCodu7tsz+XaqrPXbcMBoyEyNYXe4RTtbH1uNw65ZI3aREyMA3RNAzcxKxB
 1/apghaOpP17KkVlXIDAEqQlZiWdODt0=
X-Gm-Gg: AZFdTZcM+Kxg/E7ksWIa8HKf4UpecUbrqXs1F60RQPU29smV1YAyqpuE4WKKrjbFo3A
 cO7XQg9Iei6AIIN5ogFjQu8Cvt7ZMNDr7RERl3uxqWpj2sTCgn61iL31ItDOuuh5abk7fqE+Gqz
 bdWNip1r5ohhAFbBCdDdedr7VZIdsPuay66dubuINmtFQ6TeMuuLs6TH4gxSXfJhNumgGiI2oXy
 +EKivBzZdBvLe6t20wqviO/gmTJgPLm8Ljj0PJsXhxGeXyHW5cCqj7nE28njyE1cFH7ISz49nY2
 C388Jo9hhxfHODollaEDbYWERj55SgQBfYMIoOiH9SBoK7Zab3LBTTSzLYWTNaGjI6h7cceHTOh
 avx1bMTHd3IoooX8zmyZckcjpYOkRESlHHHIYPBj3+gOvCulXHEEKqEqs+jTEh673K++yhCVZDd
 cuhbxYesYfbyBD4VYnNMDMNXD96w==
X-Received: by 2002:a05:6512:3d91:b0:5c1:5e33:6994 with SMTP id
 2adb3069b0e04-5c3b4c26dd4mr1069995e87.12.1796873874194; Wed, 09 Dec 2026
 19:37:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208085814.1779213-7-chao@kernel.org>
 <20261208085814.1779213-12-chao@kernel.org>
 <CACOAw_wqQnrHiHomi7xEu+BHpj31XFqP3MdjAipfdh0aAGTONQ@mail.gmail.com>
 <b93b0742-f9c0-405e-9f41-c675174d475e@kernel.org>
In-Reply-To: <b93b0742-f9c0-405e-9f41-c675174d475e@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Wed, 9 Dec 2026 19:37:41 -0800
X-Gm-Features: Aa3M54oP5m1REWsUm0_GSz4gRHVoyNkg8PMOk-cNgmD6vKNA2K-oSKy0F1NaY-Q
Message-ID: <CACOAw_wZbJX-Q=eY0DhnWckBTMXyi4Q7yaAGhPVE5E6WnqvVRg@mail.gmail.com>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xbUyn-00000000799-1epk
Subject: Re: [f2fs-dev] [PATCH v2 6/6] f2fs: atomic: fix to disallow
 shrinking atomic file via truncate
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgOSwgMjAyNiBhdCA2OjQ24oCvUE0gQ2hhbyBZdSA8Y2hhb0BrZXJuZWwub3Jn
PiB3cm90ZToKPgo+IE9uIDEyLzEwLzI2IDAwOjU1LCBEYWVobyBKZW9uZyB3cm90ZToKPiA+IE9u
IFR1ZSwgRGVjIDgsIDIwMjYgYXQgMTI6NTnigK9BTSBDaGFvIFl1IHZpYSBMaW51eC1mMmZzLWRl
dmVsCj4gPiA8bGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQ+IHdyb3RlOgo+
ID4+Cj4gPj4gRnJvbTogQ2hhbyBZdSA8Y2hhb0BrZXJuZWwub3JnPgo+ID4+Cj4gPj4gSW4gZjJm
c19zZXRhdHRyKCksIHRydW5jYXRpbmcgYW4gYXRvbWljIGZpbGUgdG8gYSBzbWFsbGVyIG9yIHRo
ZSBzYW1lIHNpemUKPiA+PiBjYWxscyBmMmZzX3RydW5jYXRlKCkgb24gdGhlIG9yaWdpbmFsIGlu
b2RlLCB3aGljaCBjYW4ndCBiZSByb2xsZWQgYmFjayBieQo+ID4+IGFib3J0aW5nIHRoZSBhdG9t
aWMgd3JpdGU6Cj4gPj4KPiA+PiAxLiBJdCB6ZXJvZXMgYW5kIGRpcnRpZXMgdGhlIHBhcnRpYWwg
bGFzdCBibG9jayB2aWEgdGhlIG9yaWdpbmFsIGlub2RlLAo+ID4+ICAgIHdoaWxlIHRoZSBmb2xp
byBtYXkgaG9sZCB1bmNvbW1pdHRlZCBkYXRhIGFuZCBoYXZlIGxvc3QgaXRzIGF0b21pYyBmbGFn
Cj4gPj4gICAgYWZ0ZXIgaXQgd2FzIHdyaXR0ZW4gYmFjayB0byB0aGUgQ09XIGlub2RlLCBhbmQg
aXQgZnJlZXMgY29tbWl0dGVkCj4gPj4gICAgYmxvY2tzIGJleW9uZCB0aGUgbmV3IHNpemU6Cj4g
Pj4KPiA+PiAgICB3cml0ZSAxMDAwMCBieXRlcyBvZiAweDQxLCBmc3luYyAgICAgICBjb21taXR0
ZWQgZGF0YQo+ID4+ICAgIGlvY3RsKEYyRlNfSU9DX1NUQVJUX0FUT01JQ19XUklURSkKPiA+PiAg
ICBwd3JpdGUoOTA0IGJ5dGVzIG9mIDB4NTUsIDQwOTYpICAgICAgICB1bmNvbW1pdHRlZCBkYXRh
Cj4gPj4gICAgc3luY19maWxlX3JhbmdlKDAsIDE2Mzg0LCBXQUlUX0JFRk9SRSB8IFdSSVRFIHwg
V0FJVF9BRlRFUikKPiA+PiAgICBmdHJ1bmNhdGUoNTAwMCkKPiA+PiAgICBzeW5jX2ZpbGVfcmFu
Z2UoMCwgMTYzODQsIFdBSVRfQkVGT1JFIHwgV1JJVEUgfCBXQUlUX0FGVEVSKQo+ID4+ICAgIGlv
Y3RsKEYyRlNfSU9DX0FCT1JUX0FUT01JQ19XUklURSkKPiA+Pgo+ID4+ICAgIEFmdGVyIHRoZSBh
Ym9ydCwgdGhlIG9yaWdpbmFsIGZpbGUgaGFzIDkwNCBieXRlcyBvZiBhYm9ydGVkIDB4NTUsIGFu
ZAo+ID4+ICAgIG9uZSA0S0IgYmxvY2sgb2YgemVyb2VzLCB3LyA0S0Igb3IgMTZLQiBibG9ja3Mu
Cj4gPj4KPiA+PiAyLiBJbiBhdG9taWMgcmVwbGFjZSBtb2RlLCBpX3NpemUgb25seSBjb3ZlcnMg
dGhlIG5ldyBkYXRhLCBzbyBldmVuCj4gPj4gICAgdHJ1bmNhdGluZyB0byB0aGUgY3VycmVudCBp
X3NpemUgZnJlZXMgY29tbWl0dGVkIGRhdGE6Cj4gPj4KPiA+PiAgICB3cml0ZSA1MTJLQiwgZnN5
bmMgICAgICAgICAgICAgICAgICAgICBjb21taXR0ZWQgYmxvY2tzIDAuLjEyNwo+ID4+ICAgIGlv
Y3RsKEYyRlNfSU9DX1NUQVJUX0FUT01JQ19SRVBMQUNFKSAgIGlfc2l6ZSA9IDAKPiA+PiAgICBw
d3JpdGUoMCwgMTAwMDAwKSAgICAgICAgICAgICAgICAgICAgICB3cml0dGVuIHRvIENPVyBpbm9k
ZQo+ID4+ICAgIGZ0cnVuY2F0ZSgxMDAwMDApICAgICAgICAgICAgICAgICAgICAgIGZyZWVzIGNv
bW1pdHRlZCBibG9ja3MgMjUuLjEyNwo+ID4+ICAgIGlvY3RsKEYyRlNfSU9DX0FCT1JUX0FUT01J
Q19XUklURSkKPiA+Pgo+ID4+ICAgIEFmdGVyIHRoZSBhYm9ydCwgMTAzIG9mIDEyOCBibG9ja3Mg
b2YgdGhlIG9yaWdpbmFsIGZpbGUgYXJlIHplcm9lcywKPiA+PiAgICB3LyA0S0IgYmxvY2tzLgo+
ID4+Cj4gPj4gU1FMaXRlLCB0aGUgbWFqb3IgdXNlciBvZiBhdG9taWMgd3JpdGUsIG5ldmVyIHNo
cmlua3MgdGhlIGRhdGFiYXNlIGZpbGUKPiA+PiBpbiBhbiBhdG9taWMgd3JpdGUsIGl0IG9ubHkg
c2hyaW5rcyBpdCBhZnRlciBjb21taXQuIFNvIGxldCdzIHJldHVybgo+ID4+IC1FT1BOT1RTVVBQ
IGZvciBzaHJpbmtpbmcgYW4gYXRvbWljIGZpbGUsIGFzIGNvbW1pdCAwNmRmZTRhN2ViNjkgKCJm
MmZzOgo+ID4+IGRpc2FsbG93IG1tYXAgd3JpdGUgYW5kIGRhdGEtbW9kaWZ5aW5nIGZhbGxvY2F0
ZSBvbiBhdG9taWMgZmlsZXMiKSBkb2VzCj4gPj4gZm9yIEZBTExPQ19GTF9QVU5DSF9IT0xFIGFu
ZCBGQUxMT0NfRkxfQ09MTEFQU0VfUkFOR0UsIGFuZCBza2lwCj4gPj4gZjJmc190cnVuY2F0ZSgp
IHdoZW4gdHJ1bmNhdGluZyBpdCB0byBpdHMgY3VycmVudCBzaXplLiBFeHRlbmRpbmcgYW4KPiA+
PiBhdG9taWMgZmlsZSBpcyBzdGlsbCBhbGxvd2VkLiBUaGVuIGZ0cnVuY2F0ZSgpIHJldHVybnMg
LUVPUE5PVFNVUFAgaW4gMS4sCj4gPj4gYW5kIHRoZSBvcmlnaW5hbCBkYXRhIGlzIGludGFjdCBp
biBib3RoIGNhc2VzLgo+ID4+Cj4gPj4gRml4ZXM6IDNkYjFkZTBlNTgyYyAoImYyZnM6IGNoYW5n
ZSB0aGUgY3VycmVudCBhdG9taWMgd3JpdGUgd2F5IikKPiA+PiBGaXhlczogNDFlOGY4NWE3NWZj
ICgiZjJmczogaW50cm9kdWNlIEYyRlNfSU9DX1NUQVJUX0FUT01JQ19SRVBMQUNFIikKPiA+PiBD
Yzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+ID4+IFJldmlld2VkLWJ5OiBEYWVobyBKZW9uZyA8
ZGFlaG9qZW9uZ0Bnb29nbGUuY29tPgo+ID4+IFNpZ25lZC1vZmYtYnk6IENoYW8gWXUgPGNoYW9A
a2VybmVsLm9yZz4KPiA+PiAtLS0KPiA+PiB2MjoKPiA+PiAtIGFkZCBSVkIgdGFnIG9mIERhZWhv
Lgo+ID4+ICBmcy9mMmZzL2ZpbGUuYyB8IDE1ICsrKysrKysrKysrKysrLQo+ID4+ICAxIGZpbGUg
Y2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+ID4+Cj4gPj4gZGlmZiAt
LWdpdCBhL2ZzL2YyZnMvZmlsZS5jIGIvZnMvZjJmcy9maWxlLmMKPiA+PiBpbmRleCA1YWQ3NzJh
NDFmOWIuLmZjZjMyNmUzZDE5YiAxMDA2NDQKPiA+PiAtLS0gYS9mcy9mMmZzL2ZpbGUuYwo+ID4+
ICsrKyBiL2ZzL2YyZnMvZmlsZS5jCj4gPj4gQEAgLTEyNzksNiArMTI3OSwxNCBAQCBpbnQgZjJm
c19zZXRhdHRyKGNvbnN0IHN0cnVjdCBtbnRfaWRtYXAgKmlkbWFwLCBzdHJ1Y3QgZGVudHJ5ICpk
ZW50cnksCj4gPj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBGMkZTX0JMS19UT19C
WVRFUyhzYmksIENBUF9CTEtTX1BFUl9TRUMoc2JpKSkpKQo+ID4+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgcmV0dXJuIC1FSU5WQUw7Cj4gPj4gICAgICAgICAgICAgICAgIH0KPiA+
PiArCj4gPj4gKyAgICAgICAgICAgICAgIC8qCj4gPj4gKyAgICAgICAgICAgICAgICAqIFNocmlu
a2luZyBhbiBhdG9taWMgZmlsZSB3b3VsZCBjaGFuZ2UgdGhlIG9yaWdpbmFsIGlub2RlLAo+ID4+
ICsgICAgICAgICAgICAgICAgKiB3aGljaCBjYW4ndCBiZSByb2xsZWQgYmFjayBieSBhYm9ydCwg
YXMgZm9yIGZhbGxvY2F0ZSgpLgo+ID4+ICsgICAgICAgICAgICAgICAgKi8KPiA+PiArICAgICAg
ICAgICAgICAgaWYgKGYyZnNfaXNfYXRvbWljX2ZpbGUoaW5vZGUpICYmCj4gPj4gKyAgICAgICAg
ICAgICAgICAgICBhdHRyLT5pYV9zaXplIDwgaV9zaXplX3JlYWQoaW5vZGUpKQo+ID4+ICsgICAg
ICAgICAgICAgICAgICAgICAgIHJldHVybiAtRU9QTk9UU1VQUDsKPiA+PiAgICAgICAgIH0KPiA+
Pgo+ID4+ICAgICAgICAgaWYgKGlzX3F1b3RhX21vZGlmaWNhdGlvbihpZG1hcCwgaW5vZGUsIGF0
dHIpKSB7Cj4gPj4gQEAgLTEzMzgsNyArMTM0NiwxMiBAQCBpbnQgZjJmc19zZXRhdHRyKGNvbnN0
IHN0cnVjdCBtbnRfaWRtYXAgKmlkbWFwLCBzdHJ1Y3QgZGVudHJ5ICpkZW50cnksCj4gPj4gICAg
ICAgICAgICAgICAgIH0KPiA+PiAgICAgICAgICAgICAgICAgdHJ1bmNhdGVfc2V0c2l6ZShpbm9k
ZSwgYXR0ci0+aWFfc2l6ZSk7Cj4gPj4KPiA+PiAtICAgICAgICAgICAgICAgaWYgKGF0dHItPmlh
X3NpemUgPD0gb2xkX3NpemUpCj4gPj4gKyAgICAgICAgICAgICAgIC8qCj4gPj4gKyAgICAgICAg
ICAgICAgICAqIE5vdGhpbmcgdG8gdHJ1bmNhdGUgZm9yIGFuIGF0b21pYyBmaWxlIHcvIHRoZSBz
YW1lIHNpemUsIGFuZAo+ID4+ICsgICAgICAgICAgICAgICAgKiBmMmZzX3RydW5jYXRlKCkgd291
bGQgY2hhbmdlIHRoZSBvcmlnaW5hbCBpbm9kZS4KPiA+PiArICAgICAgICAgICAgICAgICovCj4g
Pj4gKyAgICAgICAgICAgICAgIGlmIChhdHRyLT5pYV9zaXplIDwgb2xkX3NpemUgfHwKPiA+PiAr
ICAgICAgICAgICAgICAgICAgIChhdHRyLT5pYV9zaXplID09IG9sZF9zaXplICYmICFmMmZzX2lz
X2F0b21pY19maWxlKGlub2RlKSkpCj4gPj4gICAgICAgICAgICAgICAgICAgICAgICAgZXJyID0g
ZjJmc190cnVuY2F0ZShpbm9kZSk7Cj4gPj4gICAgICAgICAgICAgICAgIC8qCj4gPj4gICAgICAg
ICAgICAgICAgICAqIGRvIG5vdCB0cmltIGFsbCBibG9ja3MgYWZ0ZXIgaV9zaXplIGlmIHRhcmdl
dCBzaXplIGlzCj4gPj4gLS0KPiA+PiAyLjQ5LjAKPiA+Pgo+ID4+Cj4gPgo+ID4gSGkgQ2hhbywK
PiA+Cj4gPiBkZXYtdGVzdCBoYXMgImYyZnM6IGRpc2FsbG93IHNpemUtY2hhbmdpbmcgdHJ1bmNh
dGlvbiBvbiBhdG9taWMgZmlsZXMiCj4gPiAoYWI5NWQ0OWM4MTg4KSBub3csIHdoaWNoIHJlamVj
dHMgYW55IEFUVFJfU0laRSBvbiBhbiBhdG9taWMgZmlsZSBpbgo+ID4gZjJmc19zZXRhdHRyKCk6
Cj4gPgo+ID4gSXQgY29tZXMgYmVmb3JlIHRoaXMgY2hlY2ssIHNvIG9uIGRldi10ZXN0IG5laXRo
ZXIgaHVuayBvZiB0aGlzIHBhdGNoCj4gPiBjYW4gYmUgcmVhY2hlZCwgYW5kIGV4dGVuZGluZyBp
cyByZWplY3RlZCBhcyB3ZWxsLgo+ID4KPiA+IFlvdSBtZW50aW9uZWQgdGhhdCBTUUxpdGUgZXh0
ZW5kcyB0aGUgZmlsZSB2aWEgdHJ1bmNhdGUgZHVyaW5nIHRoZQo+ID4gY29tbWl0IHBoYXNlLiBJ
ZiBzbywgYWI5NWQ0OWM4MTg4IGJyZWFrcyBpdCBhbmQgc2hvdWxkIGJlIHJlcGxhY2VkIGJ5Cj4g
PiB0aGlzIHBhdGNoLiBJZiBub3QsIHRoaXMgcGF0Y2ggaXMgbm90IG5lZWRlZC4gV2hpY2ggb25l
IHNob3VsZCB3ZSBrZWVwPwo+Cj4gSGkgRGFlaG8sCj4KPiBUaGFua3MgZm9yIHlvdXIgcmVtaW5k
ZXIuCj4KPiBJIGZlZWwgd2UnZCBiZXR0ZXIga2VlcCB0aGlzIG9uZSBpbnN0ZWFkIG9mIGFiOTVk
NDljODE4OCBpbiBkZXYtdGVzdCwgaG93Cj4gZG8geW91IHRoaW5rPwo+Cj4gVGhhbmtzLAoKQXMg
eW91IGNvbmZpcm1lZCBTUUxpdGUgdXNlcyB0aGUgZXh0ZW5zaW9uIHBhdGgsIEkgYWdyZWUgd2l0
aCB5b3UuCgpUaGFua3MsCgo+Cj4gPgo+ID4gVGhhbmtzLAo+ID4KPiA+Pgo+ID4+IF9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gPj4gTGludXgtZjJmcy1k
ZXZlbCBtYWlsaW5nIGxpc3QKPiA+PiBMaW51eC1mMmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdl
Lm5ldAo+ID4+IGh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZvL2xp
bnV4LWYyZnMtZGV2ZWwKPgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkxpbnV4LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0CkxpbnV4LWYyZnMtZGV2ZWxA
bGlzdHMuc291cmNlZm9yZ2UubmV0Cmh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2UubmV0L2xpc3Rz
L2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwK
