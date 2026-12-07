Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3050D606A31C
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=O3cG+Ebl;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Gr9/OYtI;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fwZDCW24;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FexE2fhy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive
	:List-Unsubscribe:List-Id:Subject:Date:References:In-Reply-To:To:Message-ID:
	Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=QHMk0X6wXV/ObsSVJ4Lr0sCQin0LOtGQYHKCHw3qZJ4=; b=O3cG+Eblj4hNDpqBkrfpbQmr6N
	4zFjy1KyL5vXI5+jteErJaUuUcKpcQ+b9fyO2R11ui7MqmNeI14imVO0OIMZF2LUpIsuTJFLkf8Kr
	F2W4Cx+nWspF0ubAe654wURGJ2mPh1YGTHOU63eeAhicW3yQ5s58c/j+uIWksOWQ0vvE=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaemi-000000003Nw-1mT6;
	Mon, 07 Dec 2026 19:54:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xaemg-000000003Np-2szq
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 19:54:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:Content-Transfer-Encoding:Content-Type:
 References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:
 MIME-Version:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
 List-Archive; bh=IIQx3tgJeAljWbzZuUXc3u+xnXcNZzVms3bn1CuBdFg=; b=Gr9/OYtIFYCP
 1TckMbHTMOx+7GEmW1B15dhOn2m3ePXXPx1hNXmcGJSSwehVoaSMUpQmS6rlR2rxBekkx+uJNHxhp
 6ExSQe1ddFSH3oqLLZtE54XmmNpb/r8+PU58arvE/9ngIk0CcmmINMn2WXZbnAFrPj+gqjAxgKvoZ
 4LX+M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:
 Reply-To:Subject:From:Message-ID:Sender:MIME-Version:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IIQx3tgJeAljWbzZuUXc3u+xnXcNZzVms3bn1CuBdFg=; b=fwZDCW24O4LSPngzE5M5/nBkRS
 mrnU6l6+9aSfKFBE4v2rPI2fO4BBL2VUpdlCSHeGj39okKymDabRU7UATBkYBpU3xqTsEyMB7Szsi
 ox4hGVK/an1WE+1yCq7dX/jiPekiPVSOrhi+cN5jATE2UpHDmTMsjTVV3dNWVMbI2AW0=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaemf-000000007MF-0iAc
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 19:54:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D452D43A2E;
 Mon,  7 Dec 2026 19:53:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 435121F00936;
 Mon,  7 Dec 2026 19:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796673235;
 bh=IIQx3tgJeAljWbzZuUXc3u+xnXcNZzVms3bn1CuBdFg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FexE2fhyAfLw37bymd1+enoq7B2Rb6/e/qdiEGqyJZfBw9eNRXWeWm+/ETEV3Jilq
 cM6alfSYZzw/m54IvFDeYBBsg+51GLrQa+VS6Bb6ejiMsEuW8kRwXnTqSmAHlkASZH
 fUfgFwFPGoxnOp9uQarrX9QehXiJ1/ZpStP1xtK0+aZ8szd/mQkxR+Uew/WNKZkSQn
 TU3b+7SKM0MS7OBFPTdLfY5yZ7px//FwlsmLXXff9nBk0rkWVzcswt7RpNx4eXG4s7
 fQSRCa5LPqYHFkhYkdY+Q/YFAZ+PkbmfAlB81xWGjuQnU8fnMbHGT3jm0U+C6EdFKG
 qnfxzP5yBwSvQ==
Message-ID: <sashiko-outbox-254944@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
In-Reply-To: <20261207171031.147822-10-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-10-aalbersh@kernel.org>
Date: Mon, 07 Dec 2026 19:53:54 +0000
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaemf-000000007MF-0iAc
Subject: Re: [f2fs-dev] [PATCH v21 09/23] xfs: don't allow to enable DAX on
 fs-verity sealed inode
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHhmczogbm9uLWF0b21pYyBT
X1ZFUklUWSBjbGVhciBhbmQgbWlzc2luZyBiYXJyaWVyIGluCiAgeGZzX2RpZmxhZ3NfdG9faWZs
YWdzKCkKLS0KCmNvbW1pdCA1MzVlYjY5N2ZkY2JjYTkwMmYzYTgyZmU4MjczYTY4MDRjYjgyYTA2
CkF1dGhvcjogQW5kcmV5IEFsYmVyc2h0ZXluIHZpYSBMaW51eC1mMmZzLWRldmVsIDxsaW51eC1m
MmZzLWRldmVsQGxpc3RzLnNvdXJjZWZvcmdlLm5ldD4KCnhmczogZG9uJ3QgYWxsb3cgdG8gZW5h
YmxlIERBWCBvbiBmcy12ZXJpdHkgc2VhbGVkIGlub2RlCgpUaGlzIHBhdGNoIHByZXZlbnRzIGVu
YWJsaW5nIERBWCBvbiBpbm9kZXMgd2l0aCBYRlNfRElGTEFHMl9WRVJJVFkgc2V0IGluCnhmc19p
bm9kZV9zaG91bGRfZW5hYmxlX2RheCgpLgoKPiBkaWZmIC0tZ2l0IGEvZnMveGZzL3hmc19pb3Bz
LmMgYi9mcy94ZnMveGZzX2lvcHMuYwo+IGluZGV4IDhjMmMwNmNhZGY3MDMuLmJiOWMxZGE2Yzg1
MmYgMTAwNjQ0Cj4gLS0tIGEvZnMveGZzL3hmc19pb3BzLmMKPiArKysgYi9mcy94ZnMveGZzX2lv
cHMuYwo+IEBAIC0xMzkxLDYgKzEzOTEsOCBAQCB4ZnNfaW5vZGVfc2hvdWxkX2VuYWJsZV9kYXgo
Cj4gIAkJcmV0dXJuIGZhbHNlOwo+ICAJaWYgKCF4ZnNfaW5vZGVfc3VwcG9ydHNfZGF4KGlwKSkK
PiAgCQlyZXR1cm4gZmFsc2U7Cj4gKwlpZiAoaXAtPmlfZGlmbGFnczIgJiBYRlNfRElGTEFHMl9W
RVJJVFkpCj4gKwkJcmV0dXJuIGZhbHNlOwo+ICAJaWYgKHhmc19oYXNfZGF4X2Fsd2F5cyhpcC0+
aV9tb3VudCkpCj4gIAkJcmV0dXJuIHRydWU7Cj4gIAlpZiAoaXAtPmlfZGlmbGFnczIgJiBYRlNf
RElGTEFHMl9EQVgpCgpbU2V2ZXJpdHk6IEhpZ2hdCkNhbiB4ZnNfZGlmbGFnc190b19pZmxhZ3Mo
KSB0cmFuc2llbnRseSBjbGVhciBTX1ZFUklUWSBvbiBhIGxpdmUgZnMtdmVyaXR5Cmlub2RlPyAg
SW4gY29tbWl0ICJ4ZnM6IGludHJvZHVjZSBmc3Zlcml0eSBvbi1kaXNrIGNoYW5nZXMiLAp4ZnNf
ZGlmbGFnc190b19pZmxhZ3MoKSBjbGVhcnMgU19WRVJJVFkgYmVmb3JlIHNldHRpbmcgaXQgYmFj
ayBpbiB0d28Kbm9uLWF0b21pYyBzdGVwczoKCmZzL3hmcy94ZnNfaW9wcy5jOnhmc19kaWZsYWdz
X3RvX2lmbGFncygpIHsKCS4uLgoJaW5vZGUtPmlfZmxhZ3MgJj0KCQl+KFNfSU1NVVRBQkxFIHwg
U19BUFBFTkQgfCBTX1NZTkMgfCBTX05PQVRJTUUgfCBTX1ZFUklUWSk7Cglpbm9kZS0+aV9mbGFn
cyB8PSBmbGFnczsKfQoKQW4gdW5wcml2aWxlZ2VkIGZpbGUgb3duZXIgdG9nZ2xpbmcgYSBwZXJt
aXR0ZWQgZmxhZyBzdWNoIGFzCkZTX1hGTEFHX05PQVRJTUUgdmlhIEZTX0lPQ19GU1NFVFhBVFRS
IHJlYWNoZXMgeGZzX2RpZmxhZ3NfdG9faWZsYWdzKCkgb24gYQpsaXZlIHZlcml0eSBpbm9kZSB3
aGlsZSBjb25jdXJyZW50IG9wZW4oT19SRFdSKSByZWFkcyBJU19WRVJJVFkoaW5vZGUpCndpdGhv
dXQgaG9sZGluZyBpbm9kZV9sb2NrLCBYRlNfTU1BUExPQ0ssIG9yIFhGU19JTE9DSzoKCkNQVTAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIENQVTEKeGZzX2lvY3RsX3NldGF0dHJfeGZs
YWdzKCkKICB4ZnNfZGlmbGFnc190b19pZmxhZ3MoKQogICAgaV9mbGFncyAmPSB+KC4uLnxTX1ZF
UklUWSkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgb3BlbihPX1JEV1IpCiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgeGZzX2ZpbGVfb3BlbigpCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBmc3Zlcml0eV9maWxlX29wZW4oKQog
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBJU19WRVJJVFkoKSA9PSBm
YWxzZQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIDwtLSBieXBh
c3NlcyB3cml0ZSBjaGVjawogICAgaV9mbGFncyB8PSBmbGFncwoKSWYgb3BlbihPX1JEV1IpIGhp
dHMgdGhhdCB3aW5kb3csIGl0IG9idGFpbnMgYSB3cml0YWJsZSBmaWxlIGRlc2NyaXB0b3Igb24g
YQpzZWFsZWQgZnMtdmVyaXR5IGZpbGUgYW5kIHN1YnNlcXVlbnQgd3JpdGVzIGNhbiBtb2RpZnkg
b3IgY29ycnVwdCBpdC4KClNlcGFyYXRlbHksIHBsYWluICY9IGFuZCB8PSB1cGRhdGVzIG9taXQg
dGhlIHRyeV9jbXB4Y2hnIG9yZGVyaW5nIHRoYXQKZnN2ZXJpdHlfYWN0aXZlKCkgcGFpcnMgaXRz
IHNtcF9tYigpIGFnYWluc3QuICBVc2luZyBpbm9kZV9zZXRfZmxhZ3MoKSBhbmQKbm90IG1hc2tp
bmcgb3V0IFNfVkVSSVRZIHdvdWxkIGF2b2lkIGJvdGggdGhlIHRyYW5zaWVudCBjbGVhciBhbmQg
dGhlCm1pc3NpbmcgYmFycmllci4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDcxNzEwMzEuMTQ3ODIyLTEtYWFsYmVyc2hAa2Vy
bmVsLm9yZz9wYXJ0PTkKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpMaW51eC1mMmZzLWRldmVsIG1haWxpbmcgbGlzdApMaW51eC1mMmZzLWRldmVsQGxp
c3RzLnNvdXJjZWZvcmdlLm5ldApodHRwczovL2xpc3RzLnNvdXJjZWZvcmdlLm5ldC9saXN0cy9s
aXN0aW5mby9saW51eC1mMmZzLWRldmVsCg==
