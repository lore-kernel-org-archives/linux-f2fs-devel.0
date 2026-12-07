Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBEE606A31C
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 20:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=hsNMJPYi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Rm39wIAI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=K0tQtigV;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtjEyyU7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive
	:List-Unsubscribe:List-Id:Subject:Date:References:In-Reply-To:To:Message-ID:
	Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=ooELMSKNZ/GzWXh4HiXIt8aaVyeZ0fOJcNgPQP5w1vk=; b=hsNMJPYilQZuv4c9KyC7TxrUC2
	oiHxf2R5oJKHXYe4iuM4GXTHGOBU3hTCmMY9x+G0L8xz9WVz2o/7LuAkO2kzAnfFQAH1wz51ES1O1
	p/dGCRN+ogiUturT0XDeDV6aUd/90rlcM+7SjRAOMwHG4QmIK7TudjXIeegLH6Mx61vA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xafMb-0000000011Y-0T0W;
	Mon, 07 Dec 2026 20:31:09 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xafMZ-0000000011S-2IyW
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 20:31:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:Content-Transfer-Encoding:Content-Type:
 References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:
 MIME-Version:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
 List-Archive; bh=RZwT04z+vV+KVW99dfylAH4X9f4OIr6DaPU9rrBqtTc=; b=Rm39wIAIrDRW
 OxCyMbwtjpwArFy+Evz9ijPAovDTOwRta+pLR9/HTe1JKo03gtAgm/WTMH3AfiUlt2UrULUgZFGAY
 vbWeXDrbkFPgCGietd8Bo6xvb7tz/MTHxe9fe8qMfmty4Qu1D9xWiGWcErqsLr0+F5nLVbnXKZVmC
 fz2iU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:
 Reply-To:Subject:From:Message-ID:Sender:MIME-Version:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=RZwT04z+vV+KVW99dfylAH4X9f4OIr6DaPU9rrBqtTc=; b=K0tQtigVITsuah43M77r80aX0v
 tc+wU09Dn/2Ke4BsOOhMPEvsX44JwD5ts8xNBD7x7BsMQaWgtRR0H0jKoAqHIyerIdiNlbB08V2K4
 8sLbnQQOI5JLVP122ucqTbIS3BKDlNg6IwvqwcmnsW59qNI+QNH9zRlzcDg5lPIde5Tg=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xafMX-000000004ou-3q9z
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 20:31:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 88676412DB;
 Mon,  7 Dec 2026 20:31:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1C3F1F00936;
 Mon,  7 Dec 2026 20:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796675460;
 bh=RZwT04z+vV+KVW99dfylAH4X9f4OIr6DaPU9rrBqtTc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NtjEyyU7EeiwVF2qfpz2I5U7/LXmjZlfewb6Ak3SF3H0wDxCXB2RJJgNq5qvK22HT
 VBLgwX4mn+YTcpXp8WrJlvELBpIOegG+OqdTsuzU4fqq7Oof81s/FRnxXY9eCEjCdf
 /CLxUJuMoS45IeXnkVwDDup2dykXEzkQTs77yhkClMrOnY14DwDl0Mo4QcK7oUL7FG
 JPMeJMf3r+QTZ7+bt8VJFbtzbjdoen3rFbkqjyQjr5VFvGscTL9RNVlSRRX+XGuL0q
 P+VsXF/EVvVVon96PTzgkiY/5cQRLLRlOzEopSdnK75XFrCUigDUCbS9v7S/tvJJL0
 jtVW1mICRA97g==
Message-ID: <sashiko-outbox-255023@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
In-Reply-To: <20261207171031.147822-12-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-12-aalbersh@kernel.org>
Date: Mon, 07 Dec 2026 20:30:59 +0000
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xafMX-000000004ou-3q9z
Subject: Re: [f2fs-dev] [PATCH v21 11/23] xfs: don't report dio_mem_align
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSB4ZnM6IHhmc19kaWZsYWdz
X3RvX2lmbGFncygpIHRyYW5zaWVudGx5IGNsZWFycyBTX1ZFUklUWQogIGxvY2tsZXNzbHkKLSBb
TWVkaXVtXSB4ZnM6IHN0YXR4KCkgc3RpbGwgcmVwb3J0cyBhdG9taWMgd3JpdGUgc3VwcG9ydCBv
biBmc3Zlcml0eQogIGZpbGVzCi0tCgpjb21taXQgNTQxYzk4ZGQzY2QzYzAwNTFhZDBkMTNkMDZi
YmIxNWZkN2YyODFkYwpBdXRob3I6IEFuZHJleSBBbGJlcnNodGV5biB2aWEgTGludXgtZjJmcy1k
ZXZlbCA8bGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQ+Cgp4ZnM6IGRvbid0
IHJlcG9ydCBkaW9fbWVtX2FsaWduIGFuZCBkaW9fb2Zmc2V0X2FsaWduIGZvciBmc3Zlcml0eSBm
aWxlcwoKVGhpcyBjb21taXQgdXBkYXRlcyB4ZnNfcmVwb3J0X2Rpb2FsaWduKCkgdG8gcmV0dXJu
IGVhcmx5IHdpdGggemVyb2VkIERJTwphbGlnbm1lbnQgZmllbGRzIHdoZW4gZnN2ZXJpdHlfYWN0
aXZlKCkgaXMgdHJ1ZSwgc2lnbmFsaW5nIHRoYXQgRGlyZWN0IEkvTwppcyBub3Qgc3VwcG9ydGVk
IG9uIGZzLXZlcml0eSBmaWxlcy4KCj4gZGlmZiAtLWdpdCBhL2ZzL3hmcy94ZnNfaW9wcy5jIGIv
ZnMveGZzL3hmc19pb3BzLmMKPiBpbmRleCBiYjljMWRhNmM4NTJmLi4yM2VjMDY1YzUwMDEyIDEw
MDY0NAo+IC0tLSBhL2ZzL3hmcy94ZnNfaW9wcy5jCj4gKysrIGIvZnMveGZzL3hmc19pb3BzLmMK
ClsgLi4uIF0KCj4gQEAgLTU3OSw2ICs1ODAsMTggQEAgeGZzX3JlcG9ydF9kaW9hbGlnbigKPiAg
CXN0cnVjdCBibG9ja19kZXZpY2UJKmJkZXYgPSB0YXJnZXQtPmJ0X2JkZXY7Cj4gIAo+ICAJc3Rh
dC0+cmVzdWx0X21hc2sgfD0gU1RBVFhfRElPQUxJR04gfCBTVEFUWF9ESU9fUkVBRF9BTElHTjsK
PiArCj4gKwkvKgo+ICsJICogVGhlIFNUQVRYX0RJT0FMSUdOIHwgU1RBVFhfRElPX1JFQURfQUxJ
R04gZmxhZ3MgYXJlIHVzZWQgdG8KPiArCSAqIGV4cGxpY2l0bHkgcmVwb3J0IGlmIERJTyBpcyBz
dXBwb3J0ZWQgb3Igbm90LiBUaGV5IGNhbiBub3QgaW5kaWNhdGUKPiArCSAqIHRoYXQgZmFsbGJh
Y2sgdG8gdGhlIGJ1ZmZlcmVkIElPIGlzIHVzZWQgZm9yIGZzdmVyaXR5Lgo+ICsJICoKPiArCSAq
IFJldHVybiB6ZXJvIGFsaWdubWVudCB2YWx1ZXMgd2hpY2ggYWxzbyBtZWFuIHRoYXQgRElPIGlz
IG5vdAo+ICsJICogc3VwcG9ydGVkIG9uIHRoaXMgZmlsZSwgc2VlIHN0YXR4KDIpLgo+ICsJICov
Cj4gKwlpZiAoZnN2ZXJpdHlfYWN0aXZlKFZGU19JKGlwKSkpCj4gKwkJcmV0dXJuOwo+ICsKPiAg
CXN0YXQtPmRpb19tZW1fYWxpZ24gPSBiZGV2X2RtYV9hbGlnbm1lbnQoYmRldikgKyAxOwoKW1Nl
dmVyaXR5OiBNZWRpdW1dClNob3VsZCBhdG9taWMgd3JpdGUgcmVwb3J0aW5nIGFsc28gZXhjbHVk
ZSBmcy12ZXJpdHkgZmlsZXM/Cgp4ZnNfdm5fZ2V0YXR0cigpIGNhbGxzIGJvdGggeGZzX3JlcG9y
dF9kaW9hbGlnbigpIGFuZAp4ZnNfcmVwb3J0X2F0b21pY193cml0ZSgpIGZvciByZWd1bGFyIGZp
bGVzLCBidXQKeGZzX2lub2RlX2Nhbl9od19hdG9taWNfd3JpdGUoKSBhbmQgeGZzX2lub2RlX2Nh
bl9zd19hdG9taWNfd3JpdGUoKSBvbmx5CmV4Y2x1ZGUgSVNfREFYKCkgaW5vZGVzLgoKQmVjYXVz
ZSBhdG9taWMgd3JpdGVzIHJlcXVpcmUgRGlyZWN0IEkvTywgc3RhdHgoKSB3aXRoIFNUQVRYX0RJ
T0FMSUdOIGFuZApTVEFUWF9XUklURV9BVE9NSUMgb24gYW4gZnMtdmVyaXR5IGZpbGUgcmVwb3J0
cyB6ZXJvIERJTyBhbGlnbm1lbnRzIGFsb25nc2lkZQpTVEFUWF9BVFRSX1dSSVRFX0FUT01JQyBh
bmQgbm9uLXplcm8gYXRvbWljIHdyaXRlIGxpbWl0cywgYW5kCnhmc19maWxlX29wZW4oKSBhbHNv
IHNldHMgRk1PREVfQ0FOX0FUT01JQ19XUklURS4gIENoZWNraW5nCmZzdmVyaXR5X2FjdGl2ZShW
RlNfSUMoaXApKSBpbiBib3RoIGF0b21pYyB3cml0ZSBoZWxwZXJzIHdvdWxkIGtlZXAgdGhlbQpj
b25zaXN0ZW50IHdpdGggRElPIHJlcG9ydGluZy4KCltTZXZlcml0eTogSGlnaF0KQ2FuIGZzdmVy
aXR5X2FjdGl2ZSgpIGhlcmUgcmFjZSB3aXRoIHhmc19kaWZsYWdzX3RvX2lmbGFncygpIHRyYW5z
aWVudGx5CmNsZWFyaW5nIFNfVkVSSVRZPwoKQ29tbWl0ICJ4ZnM6IGludHJvZHVjZSBmc3Zlcml0
eSBvbi1kaXNrIGNoYW5nZXMiIGFkZGVkIFNfVkVSSVRZIHRvIHRoZQpub24tYXRvbWljIHJlYWQt
bW9kaWZ5LXdyaXRlIGluIHhmc19kaWZsYWdzX3RvX2lmbGFncygpOgoKZnMveGZzL3hmc19pb3Bz
LmM6eGZzX2RpZmxhZ3NfdG9faWZsYWdzKCkgewoJLi4uCglpbm9kZS0+aV9mbGFncyAmPQoJCX4o
U19JTU1VVEFCTEUgfCBTX0FQUEVORCB8IFNfU1lOQyB8IFNfTk9BVElNRSB8IFNfVkVSSVRZKTsK
CWlub2RlLT5pX2ZsYWdzIHw9IGZsYWdzOwp9CgpBbiB1bnByaXZpbGVnZWQgZmlsZSBvd25lciBj
YW4gdG9nZ2xlIGEgcGVybWl0dGVkIGZsYWcgc3VjaCBhcyBGU19OT0RVTVBfRkwKdmlhIEZTX0lP
Q19TRVRGTEFHUyBvbiBhIGxpdmUgZnMtdmVyaXR5IGZpbGUsIHJlYWNoaW5nCnhmc19pb2N0bF9z
ZXRhdHRyX3hmbGFncygpIC0+IHhmc19kaWZsYWdzX3RvX2lmbGFncyhpcCwgZmFsc2UpIHdoaWxl
IGFub3RoZXIKQ1BVIHJlYWRzIGlub2RlLT5pX2ZsYWdzIHdpdGhvdXQgaV9yd3NlbSwgWEZTX01N
QVBMT0NLLCBvciBYRlNfSUxPQ0s6CgpDUFUwICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIENQVTEKeGZzX2lvY3RsX3NldGF0dHJfeGZsYWdzKCkKICB4ZnNfZGlmbGFnc190b19pZmxh
Z3MoaXAsIGZhbHNlKQogICAgaW5vZGUtPmlfZmxhZ3MgJj0gfiguLi58U19WRVJJVFkpCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgeGZzX3ZuX2dldGF0dHIoKQogICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgeGZzX3JlcG9ydF9kaW9hbGlnbigpCiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGZzdmVyaXR5X2FjdGl2ZSgp
ICA8LS0gZmFsc2UKICAgIGlub2RlLT5pX2ZsYWdzIHw9IGZsYWdzCgpJbiB0aGF0IHdpbmRvdywg
eGZzX3JlcG9ydF9kaW9hbGlnbigpIHJlcG9ydHMgbm9uLXplcm8gRElPIGFsaWdubWVudHMsCmNv
bmN1cnJlbnQgeGZzX2ZpbGVfcmVhZF9pdGVyKCkgY2FsbHMgY2FuIGJ5cGFzcyBidWZmZXJlZCBm
YWxsYmFjayBhbmQgaXNzdWUKdW52ZXJpZmllZCBPX0RJUkVDVCByZWFkcywgYW5kIHhmc19maWxl
X29wZW4oKSAtPiBmc3Zlcml0eV9maWxlX29wZW4oKSBjYW4KbWlzcyBJU19WRVJJVFkoKSBhbmQg
YWxsb3cgYSB3cml0ZSBvcGVuIG9uIGEgc2VhbGVkIGZzLXZlcml0eSBmaWxlLgoKZnN2ZXJpdHlf
YWN0aXZlKCkgYWxzbyByZWxpZXMgb24gaXRzIHNtcF9tYigpIHBhaXJpbmcgd2l0aCB0aGUgdHJ5
X2NtcHhjaGcKaW4gc2V0X21hc2tfYml0cygpIHZpYSBpbm9kZV9zZXRfZmxhZ3MoKS4gIFVwZGF0
aW5nIGlfZmxhZ3Mgd2l0aAppbm9kZV9zZXRfZmxhZ3MoKSBhbmQgbGVhdmluZyBTX1ZFUklUWSB1
bnRvdWNoZWQgb24gbGl2ZSBpbm9kZXMgd291bGQgY2xvc2UKdGhlIHJhY2UuCgotLSAKU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA3MTcx
MDMxLjE0NzgyMi0xLWFhbGJlcnNoQGtlcm5lbC5vcmc/cGFydD0xMQoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4LWYyZnMtZGV2ZWwgbWFpbGlu
ZyBsaXN0CkxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0Cmh0dHBzOi8vbGlz
dHMuc291cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4LWYyZnMtZGV2ZWwK
