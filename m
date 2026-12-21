Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EEC606A330
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=AD+isW2S;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=lnpfW+IM;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DYZqFOsk;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQiY4USo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Date:MIME-Version:References:In-Reply-To:To:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Smntx8Yr/zLRi6Aa6bKqWAvhGNHh+G+iaGe1fVV26LU=; b=AD+isW2SZFfWml
	MCYhwz+7a7Hy6/i/Zs8iMpjbLkUYJOnRlzLTxD4XDlYr1rfJmbd8KwjWTx4nvAiVh0fIjNyHWFa2N
	rkIRWqHmVRxzlYY5EgTDcCcloqqNEGdA88pAEC93I9n8K+L5mDYLh9CZft/68M+3Y62GwjvbIibX2
	RNo=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfmN7-000000000kU-3WBy;
	Mon, 21 Dec 2026 23:00:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xfmN6-000000000kH-2sK6
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 23:00:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NhNajigDPRQm3h/CiCEqQqZMxc5MHQllRjkF+HNG8X4=; b=lnpfW+IMOVRwEmuj+qeGKYf1Nr
 0g0vg70Vx3VXcO5fzBlPcU+PipOKKMoGJ5h+r9BCCAsFWx8ailYrbxmV+ihz+81uSHh9Mzi0HgEzZ
 Q7sL8g3VxaEma1P8Boc5tjqczRUa/0kvGx/s5Ymo0Lv7SDjIVW9lKcOxFnbswY2Obb9k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:MIME-Version:Content-Transfer-Encoding:Content-Type:References:
 In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NhNajigDPRQm3h/CiCEqQqZMxc5MHQllRjkF+HNG8X4=; b=DYZqFOskWBKbyYry1w9nat1tcO
 6IcwhokEThYarJskxiy6hBvcNsAOsdMJv/Td54unLeepxwf4GJ/drezKftn+stOpIXyXNl/Zg8aEt
 3syDDImGQDrJZ1A43IhEYqBBrBv0GkNitpUgB/5r9d6lREdni26tC0BYKdlKerRMbPoA=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfmN3-000000000S1-3Rpb
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 23:00:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7A45240064;
 Mon, 21 Dec 2026 23:00:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32C81F000DA;
 Mon, 21 Dec 2026 23:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797894040;
 bh=NhNajigDPRQm3h/CiCEqQqZMxc5MHQllRjkF+HNG8X4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RQiY4USo7IoGZVnYvvDIME4N/0H/p+EUXwg5PNgHLwOXbJSUET1FlK+7cKUG9cP3R
 2S+jVann9oEAFqzu0uxAD+W8Tbxr6MVg+bdcmAyaredbMNtAT0gF40qzGDT9ufAKS6
 dE5ejkFZHSkXtqeKIA54cCd8K10GyWnQr4iKPqQFANUk6XU1qzBWcat47IWXdSh+cL
 61pHibU0eBv2il+kfeW10Ba1sjO0qIsDPJZvJv4bu+FO2UPpL7JsjyYPAK9j9F9K9n
 2Q2cx18CwJbj4CZxHyP+e3jxLf81TCaYdvjddFrOkmNdWgQTXmbRWNnUDZw/IrkhCk
 tkzVRdIt+2dSQ==
Message-ID: <sashiko-outbox-283462@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>,
 linux-xfs <linux-xfs@vger.kernel.org>
In-Reply-To: <20261221174645.47242-23-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-23-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 23:00:39 +0000
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xfmN3-000000000S1-3Rpb
Subject: Re: [f2fs-dev] [PATCH v23 22/27] xfs: add fs-verity ioctls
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0geGZzOiBtaXNtYXRjaGVk
IGJpb3NldCBpbiB4ZnNfaW9lbmRfc3VibWl0X3JlYWQoKSBvbiBTX1ZFUklUWQogIHJhY2UKLS0K
CmNvbW1pdCBhNWViMjA3ZWQ0YTQ0NDA4NmM0YmEyOWQ5NzI4MmRhMjU0NDBhZDI1CkF1dGhvcjog
QW5kcmV5IEFsYmVyc2h0ZXluIHZpYSBMaW51eC1mMmZzLWRldmVsIDxsaW51eC1mMmZzLWRldmVs
QGxpc3RzLnNvdXJjZWZvcmdlLm5ldD4KCnhmczogYWRkIGZzLXZlcml0eSBpb2N0bHMKClRoaXMg
Y29tbWl0IHdpcmVzIHVwIEZTX0lPQ19FTkFCTEVfVkVSSVRZLCBGU19JT0NfTUVBU1VSRV9WRVJJ
VFksIGFuZApGU19JT0NfUkVBRF9WRVJJVFlfTUVUQURBVEEgaW4geGZzX2ZpbGVfaW9jdGwoKSwg
Z2F0aW5nIHRoZW0gb24KeGZzX2hhc192ZXJpdHkoKS4KCj4gZGlmZiAtLWdpdCBhL2ZzL3hmcy94
ZnNfaW9jdGwuYyBiL2ZzL3hmcy94ZnNfaW9jdGwuYwo+IGluZGV4IGZiZWMyMzNhNzZlYzkuLjVj
ZDllN2Q2ZTc4Y2YgMTAwNjQ0Cj4gLS0tIGEvZnMveGZzL3hmc19pb2N0bC5jCj4gKysrIGIvZnMv
eGZzL3hmc19pb2N0bC5jCj4gQEAgLTE2MjksNiArMTYyOSwxOSBAQCB4ZnNfZmlsZV9pb2N0bCgK
PiAgCWNhc2UgWEZTX0lPQ19WRVJJRllfTUVESUE6Cj4gIAkJcmV0dXJuIHhmc19pb2NfdmVyaWZ5
X21lZGlhKGZpbHAsIGFyZyk7Cj4gIAo+ICsJY2FzZSBGU19JT0NfRU5BQkxFX1ZFUklUWToKPiAr
CQlpZiAoIXhmc19oYXNfdmVyaXR5KG1wKSkKPiArCQkJcmV0dXJuIC1FT1BOT1RTVVBQOwo+ICsJ
CXJldHVybiBmc3Zlcml0eV9pb2N0bF9lbmFibGUoZmlscCwgYXJnKTsKCltTZXZlcml0eTogTWVk
aXVtXQpDYW4gZW5hYmxpbmcgZnMtdmVyaXR5IHZpYSBGU19JT0NfRU5BQkxFX1ZFUklUWSByYWNl
IHdpdGgKeGZzX3ZtX3JlYWRfZm9saW8oKSBhbmQgY2F1c2UgeGZzX2lvZW5kX3N1Ym1pdF9yZWFk
KCkgdG8gd3JpdGUgb3V0IG9mIGJvdW5kcwpiZWZvcmUgYW4gaW9tYXBfaW9lbmRfYmlvc2V0IGFs
bG9jYXRpb24/Cgp4ZnNfZnN2ZXJpdHlfZW5kX2VuYWJsZSgpIGhvbGRzIFhGU19NTUFQTE9DS19F
WENMIGFyb3VuZCBzZXR0aW5nIFNfVkVSSVRZLApidXQgcmVhZF9mb2xpbyBjYWxsZXJzIHN1Y2gg
YXMgdXByb2JlX21tYXAoKSAtPiBfX2NvcHlfaW5zbigpIC0+CnJlYWRfbWFwcGluZ19wYWdlKCkg
ZW50ZXIgeGZzX3ZtX3JlYWRfZm9saW8oKSB3aXRob3V0IGhvbGRpbmcKbWFwcGluZy0+aW52YWxp
ZGF0ZV9sb2NrIG9yIGlub2RlLT5pX3J3c2VtOgoKQ1BVMCAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIENQVTEKZW5hYmxlX3Zlcml0eSgpICAgICAgICAgICAgICAgICAgIHVwcm9iZV9tbWFw
KCkgLT4gX19jb3B5X2luc24oKQogIGZzdmVyaXR5X3NldF9pbmZvKHZpKSAgICAgICAgICAgICBy
ZWFkX21hcHBpbmdfcGFnZSgpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
eGZzX3ZtX3JlYWRfZm9saW8oKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgeGZzX2dldF9pb21hcF9yZWFkX29wcygpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIC8qICFTX1ZFUklUWTogeGZzX2lvbWFwX3JlYWRfb3BzICovCiAgeGZzX2Zz
dmVyaXR5X2VuZF9lbmFibGUoKQogICAgeGZzX2lsb2NrKFhGU19NTUFQTE9DS19FWENMKQogICAg
aW5vZGVfc2V0X2ZsYWdzKC4uLiwgU19WRVJJVFkpCiAgICB4ZnNfaXVubG9jayhYRlNfTU1BUExP
Q0tfRVhDTCkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGlvbWFwX3Jl
YWRfZm9saW8oKQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBjdHgt
PnZpID0gZnN2ZXJpdHlfZ2V0X2luZm8oLi4uKQogICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBpb21hcF9yZWFkX2FsbG9jX2JpbygpCiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgLyogZnJvbSBpb21hcF9pb2VuZF9iaW9zZXQgKi8KICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgeGZzX2Jpb19zdWJtaXRfcmVh
ZCgpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgeGZzX2lvZW5k
X3N1Ym1pdF9yZWFkKC4uLiwgdmkpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICBJTklUX1dPUksoJmZzdl9pb2VuZC0+d29yaywgLi4uKQogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICA8LS0gc2xhYiBvdXQtb2YtYm91bmRz
IHdyaXRlCgpPbiBhIGJsb2NrIGRldmljZSB3aXRoIGludGVncml0eSBjaGVja3N1bXMgKGJkZXZf
aGFzX2ludGVncml0eV9jc3VtKCkpLAp4ZnNfZ2V0X2lvbWFwX3JlYWRfb3BzKCkgcmV0dXJucyB4
ZnNfaW9tYXBfcmVhZF9vcHMgYmVmb3JlIFNfVkVSSVRZIGlzIHNldC4KVGhhdCBvcHMgdGFibGUg
YWxsb2NhdGVzIGJpb3MgZnJvbSBpb21hcF9pb2VuZF9iaW9zZXQgKHdoaWNoIGhhcyBubyBwcmVj
ZWRpbmcKc3RydWN0IHdvcmtfc3RydWN0KSwgeWV0IHNoYXJlcyB4ZnNfYmlvX3N1Ym1pdF9yZWFk
KCkuCgpXaGVuIGlvbWFwX3JlYWRfZm9saW8oKSByZS1zYW1wbGVzIGZzdmVyaXR5X2dldF9pbmZv
KCkgYW5kIGdldHMgYSBub24tTlVMTAp2aSwgeGZzX2lvZW5kX3N1Ym1pdF9yZWFkKCkgY2FzdHMg
aW9lbmQgdG8gc3RydWN0IHhmc19mc3Zlcml0eV9pb2VuZCB2aWEKY29udGFpbmVyX29mKCkuICBJ
TklUX1dPUksoKSB0aGVuIHVuZGVyZmxvd3MgdGhlIHNsYWIgb2JqZWN0IGJ5CnNpemVvZihzdHJ1
Y3Qgd29ya19zdHJ1Y3QpIGJ5dGVzLCBjb3JydXB0aW5nIGFkamFjZW50IHNsYWIgbWVtb3J5LgoK
R2l2aW5nIHhmc19pb21hcF9yZWFkX29wcyBhIHN1Ym1pdCBjYWxsYmFjayB0aGF0IHBhc3NlcyBO
VUxMIGZvciB2aSwgb3IKc2FtcGxpbmcgZnN2ZXJpdHlfZ2V0X2luZm8oKSBvbmNlIHNvIGN0eC0+
b3BzIGFuZCBjdHgtPnZpIGNhbm5vdCBkaXNhZ3JlZSwKd291bGQgcHJldmVudCB0aGlzIG1pc21h
dGNoLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRj
aHNldC8yMDI2MTIyMTE3NDY0NS40NzI0Mi0xLWFhbGJlcnNoQGtlcm5lbC5vcmc/cGFydD0yMgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LWYy
ZnMtZGV2ZWwgbWFpbGluZyBsaXN0CkxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2Uu
bmV0Cmh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYy
ZnMtZGV2ZWwK
