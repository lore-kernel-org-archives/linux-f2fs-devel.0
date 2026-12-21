Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A30606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F3Sik5iw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=EGGPpZ+e;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=WQ1FGxPR;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONsmZLcf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Date:MIME-Version:References:In-Reply-To:To:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/qluOrhBUvEZSSBM721AxT3X3alT84y7QF/rwcsKEro=; b=F3Sik5iwxGE2H0
	h925QsM6ZhyqJF+KOpcSQ7FWBm6qG0szDsbDU2YBOxXZ8vyKVSM9PFl37A1fToOOfEMd0RoV0KSHf
	cU8tVROghKvnsKV4rSxg5HFd81YXsfSBd6cvSZbiTzGsfaA/+rwoZNDzExQsC0KB4tTWvb4wwOpwy
	ZPg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfkzh-000000008BW-1vPV;
	Mon, 21 Dec 2026 21:32:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xfkzf-000000008BO-2jFy
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 21:32:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OGroVjuyYut9HXaN3NwSe6MeHvNmNhopQVJpHTZIwKs=; b=EGGPpZ+e45j6ot91WheZ5MuLJ+
 Nb2X6kn878QYJ8eV5fMs4nSoV0g9XBFG/6nnPdr7dOsXcY0b0OQ4GC+mn54zKMkH1GNI/BlB9IXA6
 r9a4rbUqQyXcS7NC6Jl+mN2Mofkxa+Y8rfwGr6Nff0HAzpvacVEHo+3R8HE9ICIlhy30=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:MIME-Version:Content-Transfer-Encoding:Content-Type:References:
 In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OGroVjuyYut9HXaN3NwSe6MeHvNmNhopQVJpHTZIwKs=; b=WQ1FGxPR1y6ENyUB1jIL9VDNSo
 SoS8qoXfOzQempf8OUXL0ACqF7+88gZrefWaoiNEFIvaokhfuDnmpEvaXahdajRn/87nlcueTCk3B
 xFh5wmKxoqQDIsxlpqnYKBHl26en0njQxu/L1HngX4kEVi8tsq93EkNzTEY/l+Y9+UOs=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfkze-000000007Hu-3E3W
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 21:32:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0D13E60E5F;
 Mon, 21 Dec 2026 21:32:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3486E1F000D9;
 Mon, 21 Dec 2026 21:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797888744;
 bh=OGroVjuyYut9HXaN3NwSe6MeHvNmNhopQVJpHTZIwKs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ONsmZLcfTQHYBHNbAAtlKw5IUVkNacBDY4vkebgMHltBqRCrvjRfMvTu1FtnY3ulr
 6uIc8XOGhQPQx+2BmOUvvKcAQHbTF1DKyGAVPChAl1hiBZhVCNuaY42whl0pIyHN0W
 LGY1eRqComjG5HfgWQriuTUN4jTPC0/uiSjPHr9uqydDwfW8Tzf1GZT343fbrmTc/R
 CvBuJvAswe4DRATeAHtu+zQediVTNEtslhlbZIZyKTjU+fJhlwMvVlgRgUZPOlHCz2
 itssuXIOnmDvQDnyF+922JwZrtueKEt7bEQPRfhqDjphl3tfJZRFmDAAqigU2iMmxW
 4Syt9EZW2dQZg==
Message-ID: <sashiko-outbox-283348@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>,
 linux-xfs <linux-xfs@vger.kernel.org>
In-Reply-To: <20261221174645.47242-16-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-16-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 21:32:23 +0000
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfkze-000000007Hu-3E3W
Subject: Re: [f2fs-dev] [PATCH v23 15/27] xfs: don't report dio_mem_align
 and dio_offset_align for fsverity files
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: sashiko-bot--- via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org, Christian Brauner <brauner@kernel.org>,
 tytso@mit.edu, "Darrick J. Wong" <djwong@kernel.org>, david@fromorbit.com,
 dsterba@suse.cz, Andrey Albershteyn <aalbersh@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHhmczogeGZzX2lvY19k
aW9pbmZvKCkgcmV0dXJucyBzdWNjZXNzIHdpdGggemVybyBkaW9hdHRyIG9uCiAgZnN2ZXJpdHkg
ZmlsZXMKLSBbTG93XSB4ZnM6IGxvY2tsZXNzIHZlcml0eSBmbGFnIGNoZWNrIG9yZGVyaW5nIHJh
Y2UgaW4KICB4ZnNfcmVwb3J0X2Rpb2FsaWduKCkKLSBbTG93XSB4ZnM6IGF0b21pYyB3cml0ZSBo
ZWxwZXJzIGRvIG5vdCBleGNsdWRlIGZzdmVyaXR5IGlub2RlcwotLQoKY29tbWl0IDA1YzA4NjA0
OTM4MDkxYjU2ZmNmODgzNzAyYWZhZTk2YmE2NGI2MjEKQXV0aG9yOiBBbmRyZXkgQWxiZXJzaHRl
eW4gdmlhIExpbnV4LWYyZnMtZGV2ZWwgPGxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9y
Z2UubmV0PgoKeGZzOiBkb24ndCByZXBvcnQgZGlvX21lbV9hbGlnbiBhbmQgZGlvX29mZnNldF9h
bGlnbiBmb3IgZnN2ZXJpdHkgZmlsZXMKClRoaXMgY29tbWl0IHVwZGF0ZXMgeGZzX3JlcG9ydF9k
aW9hbGlnbigpIHRvIHJldHVybiB6ZXJvIGFsaWdubWVudCB2YWx1ZXMgZm9yCmZzdmVyaXR5IGFu
ZCB2ZXJpdHktYnVpbGRpbmcgaW5vZGVzIHRvIGluZGljYXRlIHRoYXQgZGlyZWN0IEkvTyBpcyBu
b3QKc3VwcG9ydGVkLgoKPiBkaWZmIC0tZ2l0IGEvZnMveGZzL3hmc19pb3BzLmMgYi9mcy94ZnMv
eGZzX2lvcHMuYwo+IGluZGV4IDM2MmFmYTRjMzNkOTkuLjNkM2VkMzExYTE2ZmUgMTAwNjQ0Cj4g
LS0tIGEvZnMveGZzL3hmc19pb3BzLmMKPiArKysgYi9mcy94ZnMveGZzX2lvcHMuYwoKWyAuLi4g
XQoKPiBAQCAtNTc5LDYgKzU4MCwxOCBAQCB4ZnNfcmVwb3J0X2Rpb2FsaWduKAo+ICAJc3RydWN0
IGJsb2NrX2RldmljZQkqYmRldiA9IHRhcmdldC0+YnRfYmRldjsKPiAgCj4gIAlzdGF0LT5yZXN1
bHRfbWFzayB8PSBTVEFUWF9ESU9BTElHTiB8IFNUQVRYX0RJT19SRUFEX0FMSUdOOwo+ICsKPiAr
CS8qCj4gKwkgKiBUaGUgU1RBVFhfRElPQUxJR04gfCBTVEFUWF9ESU9fUkVBRF9BTElHTiBmbGFn
cyBhcmUgdXNlZCB0bwo+ICsJICogZXhwbGljaXRseSByZXBvcnQgaWYgRElPIGlzIHN1cHBvcnRl
ZCBvciBub3QuIFRoZXkgY2FuIG5vdCBpbmRpY2F0ZQo+ICsJICogdGhhdCBmYWxsYmFjayB0byB0
aGUgYnVmZmVyZWQgSU8gaXMgdXNlZCBmb3IgZnN2ZXJpdHkuCj4gKwkgKgo+ICsJICogUmV0dXJu
IHplcm8gYWxpZ25tZW50IHZhbHVlcyB3aGljaCBhbHNvIG1lYW4gdGhhdCBESU8gaXMgbm90Cj4g
KwkgKiBzdXBwb3J0ZWQgb24gdGhpcyBmaWxlLCBzZWUgc3RhdHgoMikuCj4gKwkgKi8KPiArCWlm
IChmc3Zlcml0eV9hY3RpdmUoVkZTX0koaXApKSB8fCBmc3Zlcml0eV9pc19idWlsZGluZyhWRlNf
SShpcCkpKQo+ICsJCXJldHVybjsKCltTZXZlcml0eTogTWVkaXVtXQpEb2VzIHJldHVybmluZyB6
ZXJvIGFsaWdubWVudCB2YWx1ZXMgaGVyZSBicmVhayBYRlNfSU9DX0RJT0lORk8gb24gZnN2ZXJp
dHkKZmlsZXM/Cgp4ZnNfaW9jX2Rpb2luZm8oKSBjYWxscyB2ZnNfZ2V0YXR0ciguLi4sIFNUQVRY
X0RJT0FMSUdOLCAwKSBhbmQgdXNlcyB0aGUKcmV0dXJuZWQgYWxpZ25tZW50cyB3aXRob3V0IGNo
ZWNraW5nIGZvciB6ZXJvOgoKZnMveGZzL3hmc19pb2N0bC5jOnhmc19pb2NfZGlvaW5mbygpIHsK
CS4uLgoJZGEuZF9tZW0gPSByb3VuZHVwKHN0LmRpb19tZW1fYWxpZ24sIHNpemVvZih2b2lkICop
KTsKCWRhLmRfbWluaW9zeiA9IHN0LmRpb19vZmZzZXRfYWxpZ247CglkYS5kX21heGlvc3ogPSBJ
TlRfTUFYICYgfihkYS5kX21pbmlvc3ogLSAxKTsKCS4uLgp9CgpXaGVuIGJvdGggZmllbGRzIGFy
ZSB6ZXJvLCBkX21lbSBhbmQgZF9taW5pb3N6IGJlY29tZSAwIGFuZAooZGEuZF9taW5pb3N6IC0g
MSkgdW5kZXJmbG93cyB0byB+MFUsIGxlYXZpbmcgZF9tYXhpb3N6IGF0IDAgYXMgd2VsbC4gIFRo
ZQppb2N0bCB0aGVuIHJldHVybnMgMCB3aXRoIGFuIGFsbC16ZXJvIHN0cnVjdCBkaW9hdHRyLCBj
YXVzaW5nIGNhbGxlcnMgdG8gZmFpbApwb3NpeF9tZW1hbGlnbigpIHdpdGggRUlOVkFMIG9yIGhp
dCBTSUdGUEUgd2hlbiBkaXZpZGluZyBieSBkX21pbmlvc3ouCgpTaG91bGQgeGZzX2lvY19kaW9p
bmZvKCkgcmV0dXJuIGFuIGVycm9yIHN1Y2ggYXMgLUVJTlZBTCBvciAtRU9QTk9UU1VQUCB3aGVu
CmRpb19tZW1fYWxpZ24gb3IgZGlvX29mZnNldF9hbGlnbiBpcyB6ZXJvPwoKW1NldmVyaXR5OiBM
b3ddCkNhbiBhIGNvbmN1cnJlbnQgc3RhdHgoKSBtaXNzIGJvdGggdmVyaXR5IGZsYWdzIGR1cmlu
ZyB0aGUgaGFuZG9mZiBhdCB0aGUgZW5kCm9mIEZTX0lPQ19FTkFCTEVfVkVSSVRZPwoKeGZzX3Zu
X2dldGF0dHIoKSBjYWxscyB4ZnNfcmVwb3J0X2Rpb2FsaWduKCkgd2l0aG91dCBpX3J3c2VtIG9y
IGlfbG9jaywgYW5kCmZzdmVyaXR5X2FjdGl2ZSgpIGhhcyBubyBtZW1vcnkgYmFycmllciB3aGVu
IElTX1ZFUklUWSgpIGlzIGZhbHNlLiAgSW4KZnMvdmVyaXR5L2VuYWJsZS5jOmVuYWJsZV92ZXJp
dHkoKSwgZW5kX2VuYWJsZV92ZXJpdHkoKSBzZXRzIFNfVkVSSVRZIGJlZm9yZQpJX1ZFUklUWV9C
VUlMRElORyBpcyBjbGVhcmVkLCBzbyBjaGVja2luZyB0aGUgZmxhZ3MgaW4gdGhlIHNhbWUgb3Jk
ZXIgYWxsb3dzOgoKQ1BVMCAoZW5hYmxlX3Zlcml0eSkgICAgICAgICAgICAgICBDUFUxICh4ZnNf
cmVwb3J0X2Rpb2FsaWduKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGZzdmVy
aXR5X2FjdGl2ZSgpIC0+IGZhbHNlIChTX1ZFUklUWT0wKQplbmRfZW5hYmxlX3Zlcml0eSgpCiAg
c2V0cyBTX1ZFUklUWQpzcGluX2xvY2soJmlub2RlLT5pX2xvY2spCmlub2RlX3N0YXRlX2NsZWFy
KElfVkVSSVRZX0JVSUxESU5HKQpzcGluX3VubG9jaygmaW5vZGUtPmlfbG9jaykKICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBmc3Zlcml0eV9pc19idWlsZGluZygpIC0+IGZhbHNl
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICA8LS0gcmVwb3J0cyBub24temVy
byBESU8gYWxpZ25tZW50cwoKQ1BVMSB0aGVuIHJlcG9ydHMgbm9uLXplcm8gRElPIGFsaWdubWVu
dHMgZm9yIGFuIGlub2RlIHRoYXQgdHJhbnNpdGlvbmVkCmRpcmVjdGx5IGZyb20gdmVyaXR5LWJ1
aWxkaW5nIHRvIHZlcml0eS1hY3RpdmUuICBDaGVja2luZwpmc3Zlcml0eV9pc19idWlsZGluZygp
LCB0aGVuIHNtcF9ybWIoKSwgdGhlbiBmc3Zlcml0eV9hY3RpdmUoKSBhdm9pZHMgdGhpcwp3aW5k
b3cuCgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHhmc19pbm9kZV9jYW5faHdfYXRvbWljX3dyaXRl
KCkgYW5kIHhmc19pbm9kZV9jYW5fc3dfYXRvbWljX3dyaXRlKCkgaW4KZnMveGZzL3hmc19pbm9k
ZS5oIGFsc28gZXhjbHVkZSBmc3Zlcml0eSBpbm9kZXM/CgpSaWdodCBhZnRlciB4ZnNfcmVwb3J0
X2Rpb2FsaWduKCksIHhmc192bl9nZXRhdHRyKCkgY2FsbHMKeGZzX3JlcG9ydF9hdG9taWNfd3Jp
dGUoKSwgYW5kIHhmc19maWxlX29wZW4oKSBzZXRzIEZNT0RFX0NBTl9BVE9NSUNfV1JJVEUKd2hl
biB4ZnNfZ2V0X2F0b21pY193cml0ZV9taW4oKSBpcyBub24temVyby4gIEJlY2F1c2UgYm90aCBh
dG9taWMtd3JpdGUKaGVscGVycyBvbmx5IGNoZWNrIElTX0RBWCgpLCBzdGF0eCgpIG9uIGFuIGZz
dmVyaXR5IGZpbGUgcmVwb3J0cyB6ZXJvIERJTwphbGlnbm1lbnRzIGFsb25nc2lkZSBTVEFUWF9B
VFRSX1dSSVRFX0FUT01JQyBhbmQgbm9uLXplcm8gYXRvbWljIHdyaXRlIGxpbWl0cy4KCmV4dDQg
YWxyZWFkeSBleGNsdWRlcyBmc3Zlcml0eSBpbm9kZXMgZnJvbSBhdG9taWMgd3JpdGUgcmVwb3J0
aW5nIHZpYQpleHQ0X2Rpb19hbGlnbm1lbnQoKSBhcyBvZiBjb21taXQgYTdmZDAxM2QzNjhhICgi
ZXh0NDogcmVqZWN0IGF0b21pYyB3cml0ZXMgb24KaW5vZGVzIHRoYXQgY2FuJ3QgZG8gZGlyZWN0
IEkvTyIpLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC8yMDI2MTIyMTE3NDY0NS40NzI0Mi0xLWFhbGJlcnNoQGtlcm5lbC5vcmc/cGFydD0x
NQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0CkxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9y
Z2UubmV0Cmh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4
LWYyZnMtZGV2ZWwK
