Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6251606A32D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 02:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bSXRLL5H;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=B03oepDH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FNat4Fze;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NZRLkt3C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=rBnZCHNv3N24ezpkDL8wh90ueUrcJgLJ11PpKPvGocM=; b=bSXRLL5HaXPF2og64MGILaAT7o
	wQrgiFr8my3UhwSKBfjntU56bLEl8KdpKNVMn+sehHRgxV3c5yLss/F/i5mZkEh34fsf9G8IND7d3
	Uh0tWSALt/QzFZ6fEwBGI0vhaDFCWknI9/f+ncTIED0IDCKc3ozutcpkt2vLoECu1lfM=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xalLJ-000000008Oe-2lA1;
	Tue, 08 Dec 2026 02:54:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <niuzhiguo84@gmail.com>) id 1xalLI-000000008OX-2KhL
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 02:54:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:Cc:To:
 Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=; b=B03oepDHVpis5sxNeHufVUXMIN
 e9J6+Xdmpz79xsPK6/Sa2nb0VAxC4KADcDX1UJvroR2ko5Wx5QNNTFKay/8l8LHjDixxmhBR0zjRf
 D4qw1LU2lfJA6hOJ9QZ1fvH3g47wLTm/1+LHUgicaz5+jiohI4aEbgHLosWCAZ3rHMMQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From
 :In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=; b=FNat4Fze1JIvfDClrE5ObkaEyG
 6YDVnBpsnc0BBxj0yVeK/zrvcWoJf3Y+wxjbKTnMr4kKjSJbP2WfAhRHgiDW0ddAEzel9ATT+pbEr
 Cq6iT1D3Qxjgk5af2tScBKGbKOE7nogD0A0WnGp1sfLNWRJNZnBEKG+Vck1cnuKNYofM=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xalLI-000000000CQ-0Ba4
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 02:54:12 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb995ade6cso3101795e9.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 18:54:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698445; cv=none;
 d=google.com; s=arc-20260327;
 b=E24UbcMKjQkkgAP3Phfet74w4rMZpC9Lv5J5mZqa0SphbMUS/lgXVyvqD4hOIU3p9q
 reggIG3H1wb/Z7Q7wWrovqMM+tP3Q0KiBaalzC0iuueUwlLiequB5jqOavF4c7P6Unpg
 YTuSSVzlAbunDGBe/pkKsJM9yHvK/3YRTeGWhhXbxNhpT1BC+DEW1LLOUzSfLDOjd0Xx
 jSfheL4WXr2hPJuWhWxtTzOWMxDqXmB8Sepss9UHap2eszFaUnGfQ5OwE44vDDLM5B40
 TtQoK9c+4kFpdt+eArlpqNu9MEgc5Gz5eugrRfWmmw3AzThsnyS8owPcESLCMsV6vRv4
 INeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=;
 fh=GRwRg1acV/ftUH73lBFlvrXnp+OcKLBjvo7eBMaHcLY=;
 b=WQqgsDaMcM4M/B0dD/cb7FNHNsu04amBahsoWYQfKv9Z+HHSkdSFb0f+mNPyhh1UZB
 TMyIDoqVRnWPP2tgPSOuIt7bMbhkSChWV1lVVNXgNMurNHTXbyEktql7BhqlBQJH9d0V
 rQMhUFgG4UEBVwUmmcR8EXr7MGgr6QGBxggsEG5IPjh/oCgMLjGnQakXNlO6ScLlFcUg
 hL3Dc1MtPEzuuGTlIWtfkXMcpwNMkzO+4uKoMlqUwlwk+0sfpa2ADSw5PDCrfUXZD+Az
 Rs65XOC0DCymIro4KeVG5g5gOEMkGOz3q9K8rzKqVgfKvLx+jrrEO2mYUN9Ud7m7247R
 baJw==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796698445; x=1797303245; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=;
 b=NZRLkt3CQwVx9lPxQ+jhfXD0aWbbcOqRBE3hXbGo6Q8KGLWwj73sb0pH/BZZGdL48F
 8cLpr8HC0wU/37Sn5u87CtEYTMG8LIlx6dfTA/Jm6VOATj6+YPMezVTctHk0mB9IZ1Yb
 YwrY6qhOGjl3uR1GGKxqL7OMK1mdYfaKaPR6VOEaMbRQJnnZw53b4vTWzOm4Xe1VchMQ
 Y13NqMOJCx3fSPduYVKRhf0/XD4+U0Gg3NGniS18uSjBYyXdzKhTpTxpF2NU6IRsPy1/
 owKXIm57SUtPr+Ck0fPrcpM3zyc8RmtcuJGUaiJnROjrMwGYWR6yimzv8H4MvWV9RSJo
 q+Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796698445; x=1797303245;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kvjjFTC/UaSBLDbQ0DhINOtbiLosTvKuoeGea3N+ilI=;
 b=TA/fOWSpzn9LJxxcvJpuCDXtTQQda0pVTLBykp47q/4z1cL22X2u/bVZK65F5lQBNz
 uZdj3IYFUq0cIDkD0VRNrKaj8cwSJiQ4uMfFXgR1OOVIo8ASqWBxz0J/xqYAPAUnD5iW
 +onDJmcn+2JqP42iBKNbIGXC7gvyjIpG8tJNS2jrPke/hKRystbFaEisZah/aHqKpNRh
 SMefsjoDDkI7s+HTAKdUvfJxiFe+7wVFXOd7RW1+hEP41cI960R40QeC22Y5aQ7W1fbA
 midR+FOrPkY3iqAaNeBAQYn+ib3MCG+HNdUZB51z0W6sdDxD749rwI2qMMZtouUskNya
 LE3w==
X-Forwarded-Encrypted: i=1;
 AL+hErEgCeQi4eqZin34/qHlANaptMkEHQ2LdPZ1VDOqu3xWO1T3rmuxF2EO/jU5T0PSW4DMhJVndFO4u0JGLqC9VS9B@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEkj9F3oO6YVcWcvE9QpenL9o15Kb9vpO/RSaxl+CM8k5gYYaov
 f/1FSWgmNq0t6EoRjzt5Xgek5rxs4oTvEwkS9JhrQ7l9vIW3fO4AmMBcOlxjTtC/Sm/XBvZrB17
 kFPKJLQ6xD++xMwXAaPOl0AcwP5QHok0BDANs
X-Gm-Gg: AZFdTZdjObiHpcX5VBcnZOLKHAlIKlIWlLcpl7JT8J5AbOswGfBlmfGuwvwn7k4ZbIn
 CMzF9Le/rApMTBPsCFr6/mTLr/lB8NTdff+FcEkN3AqIvN8S1mWi45J4zOq/0XlOBV12NjBb2rW
 5/Xxo79/OCaZd1APMuTLM59ZQmFx8SyqOCflQXNKHMS9VxuVOaMxexWBfU9y30W/RZtFcAaOoTZ
 Zfm8jxfxjkfhyRmjFtiZO78RzhxWN3tai1ARLcCeiDvJSpQhdZENPvmyaWNMdyNoTZ99c7AYbNg
 36AGgTBzh1gJTq7hasQ2X2V8JeqVJIScALxc8VEHJZQqJ8FX2E7zP7YrQWNUcWvbhhD8jHZENmk
 LdC/Bc6slp8RgHH8yewKZJsc+5xIqkIE7PXe3oN0=
X-Received: by 2002:a05:6000:18a3:b0:4dd:a1ee:20a with SMTP id
 ffacd0b85a97d-4dda1ee026cmr2769291f8f.0.1796698445358; Mon, 07 Dec 2026
 18:54:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207111801.3397360-6-chao@kernel.org>
 <20261207111801.3397360-7-chao@kernel.org>
In-Reply-To: <20261207111801.3397360-7-chao@kernel.org>
From: Zhiguo Niu <niuzhiguo84@gmail.com>
Date: Tue, 8 Dec 2026 10:53:27 +0800
X-Gm-Features: Aa3M54qHVxpY6u78zCGASBYUoxQZBj72Li2WyD9BwxMUw4CE2AiaLVmR5A65Kxg
Message-ID: <CAHJ8P3+qi0X_sY1aQk=RPMo8dmUZUs1BKX1J4_ZyF2hKX1Pr2w@mail.gmail.com>
To: Chao Yu <chao@kernel.org>
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xalLI-000000000CQ-0Ba4
Subject: Re: [f2fs-dev] [PATCH 2/5] f2fs: fix to zero post-EOF data on disk
 in move_range
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q2hhbyBZdSB2aWEgTGludXgtZjJmcy1kZXZlbCA8bGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3Vy
Y2Vmb3JnZS5uZXQ+CuS6jjIwMjblubQxMuaciDfml6XlkajkuIAgMTk6MTjlhpnpgZPvvJoKPgo+
IEZyb206IENoYW8gWXUgPGNoYW9Aa2VybmVsLm9yZz4KPgo+IGYyZnNfbW92ZV9maWxlX3Jhbmdl
KCkgbWF5IGV4dGVuZCBkc3QncyBpX3NpemUsIGJ1dCBpdCBjYWxscwo+IGYyZnNfemVyb19wb3N0
X2VvZl9wYWdlKCkgdy8gd3JpdGViYWNrPWZhbHNlLCBzbyBwb3N0LUVPRiBkYXRhIGluIGRzdCdz
Cj4gbGFzdCBibG9jayBpcyB6ZXJvZWQgb25seSBpbiBwYWdlIGNhY2hlLiBJZiB0aGUgYmxvY2sg
aXNuJ3QgY2FjaGVkLCBlLmcuCj4gYWZ0ZXIgYSBwb3dlciBjdXQsIHN0YWxlIGRhdGEgb24gZGlz
ayBpcyBleHBvc2VkOgo+Cj4gMS4gd3JpdGUgNDA5NiBieXRlcyBvZiAweDVhIHRvIGRzdDsgZnN5
bmMKPiAyLiB0cnVuY2F0ZSBkc3QgdG8gNDA4MCAgICAgICAgLy8gWzQwODAsIDQwOTYpIHplcm9l
ZCBvbmx5IGluIHBhZ2UgY2FjaGUKPiAzLiBjaGVja3BvaW50OyBwb3dlciBjdXQgYmVmb3JlIGRh
dGEgd3JpdGViYWNrCj4gNC4gYWZ0ZXIgcmVjb3ZlcnksIEYyRlNfSU9DX01PVkVfUkFOR0UgZnJv
bSBzcmMgdG8gZHN0IFs0MDk2LCA4MTkyKQo+IDUuIFs0MDgwLCA0MDk2KSBvZiBkc3QgcmVhZHMg
MHg1YQo+Cj4gVGhlIHNhbWUgaGFwcGVucyB3aGVuIG1vdmluZyB0byBkc3QgWzAsIDgxOTIpIGZy
b20gYSBzcmMgdy8gYSBob2xlIGluCj4gWzAsIDQwOTYpOiB0aGUgaG9sZSBpcyBza2lwcGVkLCBz
byBkc3QncyBsYXN0IGJsb2NrIGlzIGtlcHQuCj4KPiBMZXQncyBjYWxsIGYyZnNfemVyb19wb3N0
X2VvZl9wYWdlKCkgdy8gd3JpdGViYWNrPXRydWUgdG8gemVybyBpdCBvbgo+IGRpc2suIGludmFs
aWRhdGVfbG9jayBpcyBoZWxkLCBzbyBuZWl0aGVyIHBhZ2UgZmF1bHQgbm9yIHJlYWRhaGVhZCBj
YW4KPiBicmluZyBzdGFsZSBkYXRhIGJhY2sgYmVmb3JlIGJsb2NrcyBhcmUgZXhjaGFuZ2VkLgo+
Cj4gU3RhbGUgcG9zdC1FT0YgZGF0YSBtYXkgYWxzbyBiZSBsZWZ0IG9uIGRpc2sgYnkgYW4gb2xk
IGtlcm5lbCwgc28gaXQKPiBuZWVkcyB0byBiZSB6ZXJvZWQgd2hlbiBleHRlbmRpbmcgaV9zaXpl
IGFueXdheS4KPgo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4gRml4ZXM6IDRkZDZmOTc3
ZmM3NyAoImYyZnM6IHN1cHBvcnQgYW4gaW9jdGwgdG8gbW92ZSBhIHJhbmdlIG9mIGRhdGEgYmxv
Y2tzIikKPiBTaWduZWQtb2ZmLWJ5OiBDaGFvIFl1IDxjaGFvQGtlcm5lbC5vcmc+CgpSZXZpZXdl
ZC1ieTogWmhpZ3VvIE5pdSA8emhpZ3VvLm5pdUB1bmlzb2MuY29tPgp0aGFua3MhCj4gLS0tCj4g
IGZzL2YyZnMvZmlsZS5jIHwgNyArKysrLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlv
bnMoKyksIDMgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvZnMvZjJmcy9maWxlLmMgYi9m
cy9mMmZzL2ZpbGUuYwo+IGluZGV4IGNmZDVmZmJmYzMyNC4uYjE1YjU1NmY0YTQwIDEwMDY0NAo+
IC0tLSBhL2ZzL2YyZnMvZmlsZS5jCj4gKysrIGIvZnMvZjJmcy9maWxlLmMKPiBAQCAtMzYxOCwx
MCArMzYxOCwxMSBAQCBzdGF0aWMgaW50IGYyZnNfbW92ZV9maWxlX3JhbmdlKHN0cnVjdCBmaWxl
ICpmaWxlX2luLCBsb2ZmX3QgcG9zX2luLAo+ICAgICAgICAgZmlsZW1hcF9pbnZhbGlkYXRlX2xv
Y2tfdHdvKHNyYy0+aV9tYXBwaW5nLCBkc3QtPmlfbWFwcGluZyk7Cj4KPiAgICAgICAgIC8qCj4g
LSAgICAgICAgKiBaZXJvIHRoZSBjYWNoZWQgZGF0YSBwYXN0IHRoZSBvbGQgRU9GIG9mIGRzdCwg
c3VjaCBhcyBtbWFwIHN0b3Jlcwo+IC0gICAgICAgICogcGFzdCBFT0YsIGJlZm9yZSB0aGUgbW92
ZSBleHRlbmRzIGRzdCBvdmVyIGl0Lgo+ICsgICAgICAgICogWmVybyBwb3N0LUVPRiBkYXRhIGlu
IGRzdCdzIGxhc3QgYmxvY2sgYW5kIHdyaXRlIGl0IGJhY2ssIHNvIHRoYXQKPiArICAgICAgICAq
IHN0YWxlIGRhdGEgb24gZGlzayB3b24ndCBiZSBleHBvc2VkIG9uY2UgZHN0IGlzIGV4dGVuZGVk
LCBldmVuIGlmCj4gKyAgICAgICAgKiBzcmMgaGFzIGEgaG9sZSB0aGVyZSBhbmQgZHN0J3MgYmxv
Y2sgaXMga2VwdC4KPiAgICAgICAgICAqLwo+IC0gICAgICAgcmV0ID0gZjJmc196ZXJvX3Bvc3Rf
ZW9mX3BhZ2UoZHN0LCBkc3RfZW5kLCBmYWxzZSwgZmFsc2UpOwo+ICsgICAgICAgcmV0ID0gZjJm
c196ZXJvX3Bvc3RfZW9mX3BhZ2UoZHN0LCBkc3RfZW5kLCBmYWxzZSwgdHJ1ZSk7Cj4gICAgICAg
ICBpZiAocmV0KQo+ICAgICAgICAgICAgICAgICBnb3RvIG91dF9pbnZhbDsKPgo+IC0tCj4gMi40
OS4wCj4KPgo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KPiBMaW51eC1mMmZzLWRldmVsIG1haWxpbmcgbGlzdAo+IExpbnV4LWYyZnMtZGV2ZWxAbGlz
dHMuc291cmNlZm9yZ2UubmV0Cj4gaHR0cHM6Ly9saXN0cy5zb3VyY2Vmb3JnZS5uZXQvbGlzdHMv
bGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkxpbnV4LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0CkxpbnV4LWYy
ZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0Cmh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2Uu
bmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwK
