Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E4D606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=I7kFUJA3;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=G/SDZXwG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=E7ulJUqd;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qYVbyKjQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=wqi7rfE0dufsyKXGEs2dfqHwY2eCX27x2cZpNpyWgCY=; b=I7kFUJA3q1zMd7wHNOCGdY0C2B
	hEVSAZUYCJhzTYSn4do1qljhHBSlyMuWJpEFZjnLfupsl+LqR6PTR1WF8BFfIvpuXfEM3mD1tSSDr
	muBMiAIdOJ5c8x43pQQWSPJM5YrS7JUU/JymH1PT9qHbPAF3dp/8eNicRfcwSll9SIvk=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZBDS-000000001N4-2Xkt;
	Thu, 03 Dec 2026 18:07:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <daeho43@gmail.com>) id 1xZBDR-000000001Ms-27Iv
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 18:07:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=; b=G/SDZXwGdOBY3qCKCZ/t6VHcOx
 ezBe6bK/9g/5WkI0kNcyUx7Di+wZUaHkYhzUqZjDeEeIgs6LA9biMit8DG8wEp8yAr6lVwVzzHxRc
 CyN66K/mJy849M1vsIlvpn+hogk7qSYb/1hz9x0PTlo0Y1q23INJJZip2UXi/4xU+Gm0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=; b=E7ulJUqdmTbwcXbwF0blP1lQJv
 e5sEkdkccEq9P6rOiB9toDU+jqjuoqNpvAw+8YIiRa8SxNTb9jw8F8Wzdea6lTB0B3SE/45jx7Fww
 3csJdZaL1rZVp6Umcuas5UVFAiUHHLI+4z89nz2oAp4Ca2Pq84dWjjAaahJU9myFjsIA=;
Received: from mail-lj1-f181.google.com ([209.85.208.181])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZBDQ-000000000c4-3d04
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 18:07:33 +0000
Received: by mail-lj1-f181.google.com with SMTP id
 38308e7fff4ca-3aff2ab0808so742851fa.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu, 03 Dec 2026 10:07:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321246; cv=none;
 d=google.com; s=arc-20260327;
 b=gXR+wg/3ZSWB0x6S5BwZ7hMuODxOekBG9/3EYn5XfgJI00VuB13Dh3W/4+XzDPnGK+
 1Wdu09hF9wqh/ETrTAERnuOlsnqgrc5mSLY4FivZAR9eUgHd2yLnkM5E73lOG08xMnST
 jtAazuwjdhE7c0HnSj+HRUx+N7slIkGbBDR+Kb+PIUVHzFUy214e8BtXODwb+XbzXsVr
 LmNtVv44zP1W9U/ipOJt+dMKK262Z0g+dtmCdcSAyKhAxblmhGmelc1PcJ6xv2FD2KMb
 q/FfdvUOy8iSuRaHaXjQ8F0IkiDDA9941Z0U4gjkPHAyOQJpwaE1eWgNGdmrKVf8Cqpq
 4NMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=;
 fh=h0en7+Qt8+ixie4t886SUBSYPtB+vHWNhuln4Io8nIE=;
 b=RixfNsalIFizpsfgBf/v3rAy/3u8BU8SXG6pdr4lX5qwTgDB34B1POHqkW7JXvJOtz
 aOPW83gy6U5KBQmF4OdIDZIdKVsMH3wgf8rcIT50xW08toU0q7KSmhPVZIcj5M4hK2go
 sO4kA3RHbRiQWsTD4bxnPy1ugUDCU0e49wxE885ASMnFH8Rd4zH97HQZLtP/X9Ne8Los
 s0oJlAKRTAyZPhJR3ipIBOAUJ2MyLSm1SFOHMwzvi+YoNQVoK80OGq7OUdKMahxlcvid
 lzL+jce0VLNzcAkCMvin82UZJ1byZki+CrVJjncJ1ZScuaJn4kdotYacNy9cbsH7kEXd
 sowQ==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796321246; x=1796926046; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=;
 b=qYVbyKjQoKfZgopZqgc5R3TNKFeYEG3tye+SegH2p6BJ66cDXLrEz+jFcvQxGiU3KS
 0qgWAEuWu0EBbtuI6AKgV2dk9QUqGZ54jpNqtcfHjr3PyeZMHfgBl63GtRVhiR/qyXmM
 8EpNl08knV4ygwSxR24AzxUtCZBvgCLMJ2216pZAOnftz9x7smucR8ppY7nRuQhU66w1
 4U73JWsV/m3fkdeVbeL9b0+vHQ/lYEqu8D3J13HbE7eQE/kDHRtf7fxIEYH2aZ0e4EI1
 Xo2hmhRkUw0z+F4/JZH3LSYvHkY17r36uTN2cS/SO5pxuNA/NeHwyQf4HN4u8I+nDJTC
 KpHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796321246; x=1796926046;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=;
 b=gjO3l0dIGo+hUKmYAO/Elr0mHFuRMDbOU/SnWuMMUNxMcDAYXMmvQfdGCRqcRtgHTJ
 TbR/xQSatG91zloRYMq3Tm3rBli0UpL0c09EExOJJFy+4Vq2w229o57CGDlWTQZQOG5n
 f+Fu07+ANI+fGA1n7tlMAR1SgwQRQ+lyFgwKozml3w6JAhAgo3Ju+HoM5zZYizlRDNme
 gx2aJFSd+F4btD2vi35sR8n0dNM3qG0yfx9jD9N64YBo/b/4bCWtIVNTvMgT8tW5DpiY
 h28AuBcp1j1FdPORxLFuNTYDASvBOZ6ZY0Q1qgHsCZE7KoSLKX0mozouzwrUZ8+ogs5H
 HMjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHfN+OBIdiCxJQLUu/be+PBT+ZFQzx+yd2GUohITI+ZXZ3zr4S2e9ZiZudt8vONtXzVpaWypPWpAUl04JG3ZG0J@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/t4fB+JSTutjfUKW5Bbjda/EQqRm02CzvJWyqG5zPSichH6zEV
 G+lmIBqQSEfU3Uip1QcrMtesIb/HvxZ14uZiyNeAkAAiXmV7dKCCEdDTvedBHSI+pV3S41xU/1J
 xOU2Is9iaMPjfv315j2puWHUhOZlRF9E=
X-Gm-Gg: AZFdTZfm0HMDNrs1XvMgXQinoD1N76RXQ7usez+HyyE15ctzV09PRUjWwCNP67h6yWA
 BszElVs+CLr5/leoh0pVEnERHhfRiYM4r+kTeuYWQ1TMyQuBHVn/8OX1uwzDDkgTv7BQddJ9bvr
 HSlEZ09SxqAxX3NTAnNtrj14xoQ00EI+iPH9QhV4/UmYJwnomNqGGZlzEROpufIzkWepdW2nJMX
 621a3icW+WEc+j54LPAUENFnkZoNRqKL048znyxg8HZRXtDnQHI5zrLHLPVs75iJtSiMFrIPPwC
 KPRgxgWysCmm332qS1UwFcaLE0vRNqzOVYVPwPfPJ6r2crjyxFAkT7U9DKvJGcG/7eGMmsSW5yr
 QjyD9QKJ7ck44cnUM9inUpWSVjoSIzXt9HA+Mj07XGdRYJ8uxg/kZkaerC+UoBrg6CkL/YSPvtf
 TpcAd8c6ye5KWN/LuC8XTooZw=
X-Received: by 2002:a2e:b8c3:0:b0:3ac:dc93:c82f with SMTP id
 38308e7fff4ca-3ae7f9d997emr138488541fa.11.1796321245971; Thu, 03 Dec 2026
 10:07:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201110842.1825797-7-chao@kernel.org>
 <20261201110842.1825797-10-chao@kernel.org>
In-Reply-To: <20261201110842.1825797-10-chao@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Thu, 3 Dec 2026 10:07:12 -0800
X-Gm-Features: Aa3M54rzVQC1854jKi7S9Y96mWW2oXyf9ClauU3oB2oDoNl55_yEz3YG-ev6-0g
Message-ID: <CACOAw_zPhEtLM7B2zdWK=5gEE--qZUjm_uT1bnx1zjQvjwB0ow@mail.gmail.com>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 1.1 (+)
X-Headers-End: 1xZBDQ-000000000c4-3d04
Subject: Re: [f2fs-dev] [PATCH 4/6] f2fs: atomic: fix to keep committed data
 of atomic file in f2fs_write_failed()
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMSwgMjAyNiBhdCAzOjEw4oCvQU0gQ2hhbyBZdSB2aWEgTGludXgtZjJmcy1k
ZXZlbAo8bGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQ+IHdyb3RlOgo+Cj4g
RnJvbTogQ2hhbyBZdSA8Y2hhb0BrZXJuZWwub3JnPgo+Cj4gV2l0aCBGMkZTX0lPQ19TVEFSVF9B
VE9NSUNfUkVQTEFDRSwgaV9zaXplIG9mIHRoZSBvcmlnaW5hbCBpbm9kZSBpcyBzZXQKPiB0byB6
ZXJvLCBhbmQgdGhlIG9sZCBpX3NpemUgaXMgc2F2ZWQgaW4gZmktPm9yaWdpbmFsX2lfc2l6ZS4g
SWYgYSBsYXRlcgo+IHdyaXRlIHBhc3QgaV9zaXplIGZhaWxzIGluIGYyZnNfd3JpdGVfYmVnaW4o
KSwgZjJmc193cml0ZV9mYWlsZWQoKSB3aWxsCj4gdHJ1bmNhdGUgYmxvY2tzIG9mIHRoZSBvcmln
aW5hbCBpbm9kZSBiZXlvbmQgaV9zaXplLCBpLmUuIGNvbW1pdHRlZCBkYXRhOgo+Cj4gZjJmc19p
b2Nfc3RhcnRfYXRvbWljX3dyaXRlKHRydW5jYXRlPXRydWUpCj4gIG9yaWdpbmFsX2lfc2l6ZSA9
IDUxMktCLCBpX3NpemUgPSAwCj4gcHdyaXRlKDAsIDEwMDAwMCkKPiAgaV9zaXplID0gMTAwMDAw
LCBibG9ja3MgYXJlIHJlc2VydmVkIGluIENPVyBpbm9kZQo+IHB3cml0ZSgzMDAwMDAsIDQwOTYp
Cj4gIGYyZnNfd3JpdGVfYmVnaW4KPiAgIGYyZnNfZmlsZW1hcF9nZXRfZm9saW8gICAgICAgICAg
ICAgICAgLUVOT01FTQo+ICAgZjJmc193cml0ZV9mYWlsZWQoaW5vZGUsIDMwNDA5NikKPiAgICBm
MmZzX3RydW5jYXRlX2Jsb2Nrcyhpbm9kZSwgMTAwMDAwKSAgZnJlZXMgY29tbWl0dGVkIGJsb2Nr
cyAyNS4uMTI3Cj4gZjJmc19pb2NfYWJvcnRfYXRvbWljX3dyaXRlCj4gIGlfc2l6ZSA9IG9yaWdp
bmFsX2lfc2l6ZSAoNTEyS0IpCj4KPiBUaGVuLCBhYm9ydGluZyB0aGUgYXRvbWljIHdyaXRlLCBv
ciBhIGNyYXNoIGJlZm9yZSBjb21taXQsIGxlYXZlcyBob2xlcwo+IGluIHRoZSBvcmlnaW5hbCBm
aWxlLCBvciBsb3NlcyB0aGUgd2hvbGUgZmlsZSBpZiB0aGUgZmFpbGluZyB3cml0ZSBjb21lcwo+
IGZpcnN0LCB3aGlsZSBmc2NrLmYyZnMgcmVwb3J0cyBub3RoaW5nLgo+Cj4gUmVwcm9kdWNlciAo
NEtCIGJsb2Nrcyk6Cj4gICB3cml0ZSA1MTJLQiB0byBhIGZpbGUsIGZzeW5jCj4gICBpb2N0bChm
ZCwgRjJGU19JT0NfU1RBUlRfQVRPTUlDX1JFUExBQ0UpCj4gICBwd3JpdGUoZmQsIGJ1ZiwgMTAw
MDAwLCAwKQo+ICAgcHdyaXRlKGZkLCBidWYsIDQwOTYsIDMwMDAwMCkgIC0+IC1FTk9NRU0gdy8g
RkFVTFRfUEFHRV9HRVQgaW5qZWN0ZWQKPiAgIGlvY3RsKGZkLCBGMkZTX0lPQ19BQk9SVF9BVE9N
SUNfV1JJVEUpCj4KPiBCZWZvcmU6IDEwMyBvZiAxMjggYmxvY2tzIGFyZSB6ZXJvZWQsIGFuZCBm
cmVlZCBvbiBkaXNrCj4gQWZ0ZXI6ICBvcmlnaW5hbCBkYXRhIGlzIGludGFjdAo+Cj4gRml4IGl0
IGJ5IG5ldmVyIHRydW5jYXRpbmcgYW4gYXRvbWljIGZpbGUgYmVsb3cgb3JpZ2luYWxfaV9zaXpl
IGluCj4gZjJmc193cml0ZV9mYWlsZWQoKSwgc28gdGhhdCBvbmx5IGJsb2NrcyBwcmVhbGxvY2F0
ZWQgdy8KPiBGQUxMT0NfRkxfS0VFUF9TSVpFIGJleW9uZCBpdCBhcmUgZnJlZWQsIGFzIGZvciBh
IHJlZ3VsYXIgZmlsZS4KPgo+IEFsc28gcm91bmQgaXQgdXAgdG8gdGhlIGJsb2NrIHNpemUsIG90
aGVyd2lzZSB0cnVuY2F0ZV9wYXJ0aWFsX2RhdGFfYmxvY2soKQo+IHplcm9lcyBhbmQgZGlydGll
cyB0aGUgcGFydGlhbCBibG9jayB2aWEgdGhlIG9yaWdpbmFsIGlub2RlLCB3aGlsZSB0aGUKPiBm
b2xpbyBtYXkgaG9sZCB1bmNvbW1pdHRlZCBkYXRhIGFuZCBoYXZlIGxvc3QgaXRzIGF0b21pYyBm
bGFnIGFmdGVyIGl0Cj4gd2FzIHdyaXR0ZW4gYmFjayB0byB0aGUgQ09XIGlub2RlLCB0aGVuIHRo
ZSB1bmNvbW1pdHRlZCBkYXRhIHdvdWxkIGJlCj4gd3JpdHRlbiB0byB0aGUgb3JpZ2luYWwgaW5v
ZGUuCj4KPiBGb3Igbm9uLXJlcGxhY2UgYXRvbWljIHdyaXRlLCBpX3NpemUgbmV2ZXIgZ29lcyBi
ZWxvdyBvcmlnaW5hbF9pX3NpemUsCj4gc28gb25seSB0aGUgcm91bmQgdXAgYXBwbGllcy4gUmVn
dWxhciBmaWxlcyBhcmUgbm90IGFmZmVjdGVkLgo+Cj4gRml4ZXM6IDQxZThmODVhNzVmYyAoImYy
ZnM6IGludHJvZHVjZSBGMkZTX0lPQ19TVEFSVF9BVE9NSUNfUkVQTEFDRSIpCj4gQ2M6IHN0YWJs
ZUB2Z2VyLmtlcm5lbC5vcmcKPiBDYzogRGFlaG8gSmVvbmcgPGRhZWhvamVvbmdAZ29vZ2xlLmNv
bT4KPiBTaWduZWQtb2ZmLWJ5OiBDaGFvIFl1IDxjaGFvQGtlcm5lbC5vcmc+Cj4gLS0tCj4gIGZz
L2YyZnMvZGF0YS5jIHwgMTEgKysrKysrKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDExIGluc2Vy
dGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9mcy9mMmZzL2RhdGEuYyBiL2ZzL2YyZnMvZGF0YS5j
Cj4gaW5kZXggYWVjZWRkM2E0Mjk4Li41ZjZhZDM4YzBkZTEgMTAwNjQ0Cj4gLS0tIGEvZnMvZjJm
cy9kYXRhLmMKPiArKysgYi9mcy9mMmZzL2RhdGEuYwo+IEBAIC01MTY4LDYgKzUxNjgsMTcgQEAg
dm9pZCBmMmZzX3dyaXRlX2ZhaWxlZChzdHJ1Y3QgaW5vZGUgKmlub2RlLCBsb2ZmX3QgdG8pCj4g
ICAgICAgICAgICAgICAgIGZpbGVtYXBfaW52YWxpZGF0ZV9sb2NrKGlub2RlLT5pX21hcHBpbmcp
Owo+Cj4gICAgICAgICAgICAgICAgIHRydW5jYXRlX3BhZ2VjYWNoZShpbm9kZSwgaV9zaXplKTsK
PiArICAgICAgICAgICAgICAgLyoKPiArICAgICAgICAgICAgICAgICogVGhlIG9yaWdpbmFsIGlu
b2RlIG9mIGFuIGF0b21pYyBmaWxlIGhvbGRzIGNvbW1pdHRlZCBkYXRhCj4gKyAgICAgICAgICAg
ICAgICAqIGJlbG93IG9yaWdpbmFsX2lfc2l6ZSwgZG9uJ3QgdHJ1bmNhdGUgaXQsIGFzIGlfc2l6
ZSBjYW4gYmUKPiArICAgICAgICAgICAgICAgICogc21hbGxlciBpbiBhdG9taWMgcmVwbGFjZSBt
b2RlLiBSb3VuZCBpdCB1cCBhcyB3ZWxsLCBzbyB0aGUKPiArICAgICAgICAgICAgICAgICogcGFy
dGlhbCBibG9jaywgd2hpY2ggbWF5IGhvbGQgdW5jb21taXR0ZWQgZGF0YSwgd29uJ3QgYmUKPiAr
ICAgICAgICAgICAgICAgICogZGlydGllZCB2aWEgdGhlIG9yaWdpbmFsIGlub2RlLgo+ICsgICAg
ICAgICAgICAgICAgKi8KPiArICAgICAgICAgICAgICAgaWYgKGYyZnNfaXNfYXRvbWljX2ZpbGUo
aW5vZGUpKQo+ICsgICAgICAgICAgICAgICAgICAgICAgIGlfc2l6ZSA9IHJvdW5kX3VwKG1heF90
KGxvZmZfdCwgaV9zaXplLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBGMkZTX0koaW5vZGUpLT5vcmlnaW5hbF9pX3NpemUpLAo+ICsgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBGMkZTX0JMS1NJWkUoRjJGU19JX1NCKGlub2RlKSkpOwo+ICAg
ICAgICAgICAgICAgICBmMmZzX3RydW5jYXRlX2Jsb2Nrcyhpbm9kZSwgaV9zaXplLCB0cnVlKTsK
PgoKSGkgQ2hhbywKClRoZSBhbmFseXNpcyBsb29rcyByaWdodCB0byBtZSwgYW5kIHRoZSBjaGFu
Z2UgY292ZXJzIGJvdGggY2FzZXMuCgpPbmUgdGhvdWdodC4gLT53cml0ZV9iZWdpbigpIG9mIGFu
IGF0b21pYyB3cml0ZSByZXNlcnZlcyBibG9ja3Mgb25seSBpbiB0aGUKQ09XIGlub2RlIChwcmVw
YXJlX2F0b21pY193cml0ZV9iZWdpbigpIC0+IF9fcmVzZXJ2ZV9kYXRhX2Jsb2NrKGNvd19pbm9k
ZSkpLAphbmQgdy8gNS82IGYyZnNfcHJlYWxsb2NhdGVfYmxvY2tzKCkgZG9lc24ndCB0b3VjaCB0
aGUgb3JpZ2luYWwgaW5vZGUKZWl0aGVyLiBTbyBhIGZhaWxlZCBhdG9taWMgd3JpdGUgbGVhdmVz
IG5vdGhpbmcgZm9yIGYyZnNfdHJ1bmNhdGVfYmxvY2tzKCkKdG8gZnJlZSBpbiB0aGUgb3JpZ2lu
YWwgaW5vZGUuIFRoZSBvbmx5IHRoaW5nIGl0IGNhbiBzdGlsbCBkbyB0aGVyZSBpcyB0bwpmcmVl
IHRoZSBibG9ja3MgcHJlYWxsb2NhdGVkIHcvIEZBTExPQ19GTF9LRUVQX1NJWkUsIGFuZCB0aGF0
IGlzIGEgY2hhbmdlCnRvIHRoZSBvcmlnaW5hbCBpbm9kZSB3aGljaCBhYm9ydCBjYW4ndCByb2xs
IGJhY2ssIGxpa2UgdGhlIG9uZXMgNS82IGFuZAo2LzYgcmVtb3ZlLgoKSG93IGFib3V0IHNraXBw
aW5nIGYyZnNfdHJ1bmNhdGVfYmxvY2tzKCkgZm9yIGFuIGF0b21pYyBmaWxlIGluc3RlYWQ/CgpU
aGVuIGl0IG5lZWRzIG5laXRoZXIgb3JpZ2luYWxfaV9zaXplIG5vciB0aGUgcm91bmQgdXAsIGFz
CnRydW5jYXRlX3BhcnRpYWxfZGF0YV9ibG9jaygpIGlzIG5vdCBjYWxsZWQgYXQgYWxsLiBJdCB3
b3VsZCBiZSBiZXR0ZXIKdG8gcHV0IDUvNgpiZWZvcmUgdGhpcyBvbmUgaW4gdGhhdCBjYXNlLgoK
VGhhbmtzLAoKPiAgICAgICAgICAgICAgICAgZmlsZW1hcF9pbnZhbGlkYXRlX3VubG9jayhpbm9k
ZS0+aV9tYXBwaW5nKTsKPiAtLQo+IDIuNDkuMAo+Cj4KPgo+IF9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gTGludXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxp
c3QKPiBMaW51eC1mMmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldAo+IGh0dHBzOi8vbGlz
dHMuc291cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eC1mMmZzLWRl
dmVsIG1haWxpbmcgbGlzdApMaW51eC1mMmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldApo
dHRwczovL2xpc3RzLnNvdXJjZWZvcmdlLm5ldC9saXN0cy9saXN0aW5mby9saW51eC1mMmZzLWRl
dmVsCg==
