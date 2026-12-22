Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CABC606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=M+VONQfo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Xdk9TtxZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=RTP5zDHw;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgQA7tOW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Date:MIME-Version:References:In-Reply-To:To:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VitWbQNVQ3kgB4ZYUoIFDvg8q4a8BIVICE6Nc/b4TWM=; b=M+VONQfoKORPDC
	0IcjbOj2QyHZmlzXtgFzsOf9rWJpXi2E2MMkPlGdXgJoYDfLUlzUITWnoq0VSVX9r4kwosXdJdEp/
	01LV5ZAQqNU1SDviYnCsDPpZMOnZdUbiaOeqEijaKy9RpuYDzDLEyo+1D3O5s8bt/kjda0371qLNM
	+NM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfnJa-000000002nI-13hS;
	Tue, 22 Dec 2026 00:01:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xfnJY-000000002nC-2W0X
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 00:01:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=W0KIYJzP7PAWdQ+E7HGl0MLeYwCe0W45oLji0A6X9fo=; b=Xdk9TtxZQRWIp8gTmiusSSn5hw
 krgwqYMvqYjTPntJVLUDmT3f1IDepsRt9weKh6QIjRH5QQAox+zPCMyKZJk6K8PoyoCer3Yq8khPt
 jK1dUyJyvTQdyG9lSNzRc7g6ZiOBROQAKo45oXj7UGbqC16DirhpUiJ/yrtDEaSNSEqg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:MIME-Version:Content-Transfer-Encoding:Content-Type:References:
 In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=W0KIYJzP7PAWdQ+E7HGl0MLeYwCe0W45oLji0A6X9fo=; b=RTP5zDHwEhp0WZFe3Fl9DBh4Lz
 pBHTRT1P2OxoCTYTNudA0sNTI7aCi4MWnxNsc7mIRcCCydpSa+YmQh0SPQuZsfx0OYwm6DSdMTpRQ
 Bt43vfQr4BMYYevz76YeRrzI+SsYZezOG3m1Q8L8rmYRu4iJcUU5F7Z3TNx6MiYdCYLM=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfnJW-000000001Px-3eTG
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 00:01:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7E2DD41484;
 Tue, 22 Dec 2026 00:01:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C2C51F000D9;
 Tue, 22 Dec 2026 00:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797897665;
 bh=W0KIYJzP7PAWdQ+E7HGl0MLeYwCe0W45oLji0A6X9fo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LgQA7tOWM6jBcztXoOO54fLR+F8P8qoIYj5kXX9jy9f7D0GJPla0CQjurBVLOl5qI
 8QrJ+Udvq7nx3V/ZTSVtx/hUYGv3iREORpXfG7nBPDUlI7mSeRbx0S/XuMZAfD2xGA
 Tp7RePk0U9k4KBqZ/usrHAIzgqWOMLRNL9670vzvn7gL7FHwwMCr/WP/29704cRATy
 UJ82KPnD50TKoa5IXcCjHV3XlTB/EetgrVSxqQb7zp7yrlTaO/f2sZgwB8HApmuCtP
 ggqOhOZoYeKSm9wz25YpLIfLqrknoI3c6B3ZOTKP4i9NFCE6ZQ4P+VL9yPMX4+gSxu
 JP7rFO4Sxan+A==
Message-ID: <sashiko-outbox-283502@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>,
 linux-xfs <linux-xfs@vger.kernel.org>
In-Reply-To: <20261221174645.47242-28-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-28-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 00:01:03 +0000
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xfnJW-000000001Px-3eTG
Subject: Re: [f2fs-dev] [PATCH v23 27/27] xfs: enable ro-compat fs-verity
 flag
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
Cc: sashiko-bot@kernel.org, tytso@mit.edu,
 Andrey Albershteyn <aalbersh@kernel.org>,
 Christian Brauner <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIHhmczogVE9DVE9VIHJhY2Ug
aW4geGZzX3ZtX3JlYWRfZm9saW8oKSBjYXVzZXMgc2xhYiBPT0Igd3JpdGUKICB3aXRoIGZzLXZl
cml0eQotLQoKY29tbWl0IGM2NzQwMGMzMTA4MDUyYmMzMTgxMzA4OTAxM2QxNjdjZjFjYzE1MDYK
QXV0aG9yOiBBbmRyZXkgQWxiZXJzaHRleW4gdmlhIExpbnV4LWYyZnMtZGV2ZWwgPGxpbnV4LWYy
ZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9yZ2UubmV0PgoKeGZzOiBlbmFibGUgcm8tY29tcGF0IGZz
LXZlcml0eSBmbGFnCgpUaGlzIGNvbW1pdCBhZGRzIFhGU19TQl9GRUFUX1JPX0NPTVBBVF9WRVJJ
VFkgKGd1YXJkZWQgYnkgQ09ORklHX0ZTX1ZFUklUWSkKdG8gWEZTX1NCX0ZFQVRfUk9fQ09NUEFU
X0FMTCwgZW5hYmxpbmcgcmVhZC13cml0ZSBtb3VudHMgb2YgZnMtdmVyaXR5IFhGUwpmaWxlc3lz
dGVtcyBhbmQgYWN0aXZhdGluZyBmcy12ZXJpdHkgc3VwcG9ydC4KCj4gZGlmZiAtLWdpdCBhL2Zz
L3hmcy9saWJ4ZnMveGZzX2Zvcm1hdC5oIGIvZnMveGZzL2xpYnhmcy94ZnNfZm9ybWF0LmgKPiBp
bmRleCAxZTAxN2Y0ZTMyOGM0Li5hOTRlMjBjMmE3OTA1IDEwMDY0NAo+IC0tLSBhL2ZzL3hmcy9s
aWJ4ZnMveGZzX2Zvcm1hdC5oCj4gKysrIGIvZnMveGZzL2xpYnhmcy94ZnNfZm9ybWF0LmgKPiBA
QCAtMzc1LDExICszNzUsMjMgQEAgeGZzX3NiX2hhc19jb21wYXRfZmVhdHVyZSgKPiAgI2RlZmlu
ZSBYRlNfU0JfRkVBVF9ST19DT01QQVRfUkVGTElOSyAgKDEgPDwgMikJCS8qIHJlZmxpbmtlZCBm
aWxlcyAqLwo+ICAjZGVmaW5lIFhGU19TQl9GRUFUX1JPX0NPTVBBVF9JTk9CVENOVCAoMSA8PCAz
KQkJLyogaW5vYnQgYmxvY2sgY291bnRzICovCj4gICNkZWZpbmUgWEZTX1NCX0ZFQVRfUk9fQ09N
UEFUX1ZFUklUWSAgICgxIDw8IDQpCQkvKiBmcy12ZXJpdHkgKi8KPiArCj4gKy8qCj4gKyAqIEtl
cm5lbHMgYnVpbHQgd2l0aG91dCBmcy12ZXJpdHkgc3VwcG9ydCBkb24ndCBrbm93IGhvdyB0byB3
b3JrIHdpdGgKPiArICogZnMtdmVyaXR5IGlub2Rlcywgc28gZG9uJ3QgY2xhaW0gdGhlIGZlYXR1
cmUgaXMgc3VwcG9ydGVkLgo+ICsgKi8KPiArI2lmZGVmIENPTkZJR19GU19WRVJJVFkKPiArIyBk
ZWZpbmUgWEZTX1NCX0ZFQVRfUk9fQ09NUEFUX1ZFUklUWV9LTk9XTglYRlNfU0JfRkVBVF9ST19D
T01QQVRfVkVSSVRZCj4gKyNlbHNlCj4gKyMgZGVmaW5lIFhGU19TQl9GRUFUX1JPX0NPTVBBVF9W
RVJJVFlfS05PV04JMAo+ICsjZW5kaWYKPiArCj4gICNkZWZpbmUgWEZTX1NCX0ZFQVRfUk9fQ09N
UEFUX0FMTCBcCj4gIAkJKFhGU19TQl9GRUFUX1JPX0NPTVBBVF9GSU5PQlQgfCBcCj4gIAkJIFhG
U19TQl9GRUFUX1JPX0NPTVBBVF9STUFQQlQgfCBcCj4gLQkJIFhGU19TQl9GRUFUX1JPX0NPTVBB
VF9SRUZMSU5LfCBcCj4gLQkJIFhGU19TQl9GRUFUX1JPX0NPTVBBVF9JTk9CVENOVCkKPiArCQkg
WEZTX1NCX0ZFQVRfUk9fQ09NUEFUX1JFRkxJTksgfCBcCj4gKwkJIFhGU19TQl9GRUFUX1JPX0NP
TVBBVF9JTk9CVENOVCB8IFwKPiArCQkgWEZTX1NCX0ZFQVRfUk9fQ09NUEFUX1ZFUklUWV9LTk9X
TikKCltTZXZlcml0eTogSGlnaF0KQ2FuIGVuYWJsaW5nIGZzLXZlcml0eSBoZXJlIGV4cG9zZSBh
IHJhY2UgaW4geGZzX3ZtX3JlYWRfZm9saW8oKSB0aGF0CmNhdXNlcyBhbiBvdXQtb2YtYm91bmRz
IHNsYWIgd3JpdGUgb24gaW50ZWdyaXR5LWNhcGFibGUgYmxvY2sgZGV2aWNlcz8KCnhmc19mc3Zl
cml0eV9lbmRfZW5hYmxlKCkgb25seSBob2xkcyBYRlNfSU9MT0NLX0VYQ0wgYW5kIFhGU19NTUFQ
TE9DS19FWENMCihtYXBwaW5nLT5pbnZhbGlkYXRlX2xvY2spIHdoaWxlIHNldHRpbmcgU19WRVJJ
VFkuICBDYWxsZXJzIHN1Y2ggYXMKdXByb2JlcyAoX19jb3B5X2luc24oKSAtPiByZWFkX21hcHBp
bmdfcGFnZSgpKSBpbnZva2UgeGZzX3ZtX3JlYWRfZm9saW8oKQp3aXRob3V0IGVpdGhlciBsb2Nr
LCBzbyBhIHJlYWQgY2FuIHN0cmFkZGxlIFNfVkVSSVRZIGFjdGl2YXRpb246CgpDUFUwIChGU19J
T0NfRU5BQkxFX1ZFUklUWSkgICAgIENQVTEgKHVwcm9iZV9tbWFwKQplbmFibGVfdmVyaXR5KCkK
ICBmc3Zlcml0eV9zZXRfaW5mbyh2aSkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBf
X2NvcHlfaW5zbigpIC0+IHJlYWRfbWFwcGluZ19wYWdlKCkKICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHhmc192bV9yZWFkX2ZvbGlvKCkKICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgeGZzX2dldF9pb21hcF9yZWFkX29wcygpCiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgLyogIVNfVkVSSVRZIC0+IHhmc19pb21hcF9yZWFkX29wcyAqLwog
IHhmc19mc3Zlcml0eV9lbmRfZW5hYmxlKCkKICAgIHhmc19pbG9jayhNTUFQTE9DS19FWENMKQog
ICAgaW5vZGVfc2V0X2ZsYWdzKFNfVkVSSVRZKQogICAgeGZzX2l1bmxvY2soTU1BUExPQ0tfRVhD
TCkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgaW9tYXBfcmVhZF9mb2xpbygp
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgY3R4LT52aSA9IGZzdmVyaXR5
X2dldF9pbmZvKC4uLikKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAvKiBi
aW8gZnJvbSBpb21hcF9pb2VuZF9iaW9zZXQgKi8KICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICB4ZnNfYmlvX3N1Ym1pdF9yZWFkKCkKICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHhmc19pb2VuZF9zdWJtaXRfcmVhZCgpCiAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIElOSVRfV09SSygmZnN2X2lvZW5kLT53b3JrLCAuLi4p
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgPC0tIHNsYWIgb3V0
LW9mLWJvdW5kcyB3cml0ZQoKV2hlbiBiZGV2X2hhc19pbnRlZ3JpdHlfY3N1bSgpIGlzIHRydWUs
IHhmc19nZXRfaW9tYXBfcmVhZF9vcHMoKSByZXR1cm5zCnhmc19pb21hcF9yZWFkX29wcywgd2hp
Y2ggYWxsb2NhdGVzIGJpb3MgZnJvbSBpb21hcF9pb2VuZF9iaW9zZXQgKHdpdGhvdXQKdGhlIGxl
YWRpbmcgc3RydWN0IHdvcmtfc3RydWN0IG9mIHN0cnVjdCB4ZnNfZnN2ZXJpdHlfaW9lbmQpIHdo
aWxlIHNoYXJpbmcKeGZzX2Jpb19zdWJtaXRfcmVhZCgpLgoKQmVjYXVzZSB4ZnNfaW9lbmRfc3Vi
bWl0X3JlYWQoKSBvbmx5IGNoZWNrcyB2aSBhbmQgb2Zmc2V0LAp4ZnNfZnN2ZXJpdHlfaW9lbmRf
ZnJvbV9pb2VuZCgpIGJhY2tzIHVwIHNpemVvZihzdHJ1Y3Qgd29ya19zdHJ1Y3QpIGJ5dGVzCmJl
Zm9yZSB0aGUgc2xhYiBvYmplY3QuICBJTklUX1dPUksoKSB0aGVuIHdyaXRlcyBvdXQgb2YgYm91
bmRzIGludG8KYWRqYWNlbnQgc2xhYiBtZW1vcnksIGFuZCB4ZnNfZW5kX2lvX3JlYWQoKSBlbnF1
ZXVlcyB0aGF0IHdvcmtfc3RydWN0LgoKT24gZGV2aWNlcyB3aXRob3V0IGludGVncml0eSBjaGVj
a3N1bXMsIHRoZSBzYW1lIHJhY2Ugc2VsZWN0cwppb21hcF9iaW9fcmVhZF9vcHMsIGNhdXNpbmcg
aW9tYXBfcmVhZF9mb2xpbygpIHRvIGNhbGwgZnN2ZXJpdHlfcmVhZGFoZWFkKCkKd2l0aG91dCBt
YXBwaW5nLT5pbnZhbGlkYXRlX2xvY2sgYW5kIGluc2VydCBhbiB1bnZlcmlmaWVkIGZvbGlvIGlu
dG8gYW4KU19WRVJJVFkgaW5vZGUncyBwYWdlIGNhY2hlLgoKS2VlcGluZyBjdHgub3BzIHNlbGVj
dGlvbiBjb25zaXN0ZW50IHdpdGggY3R4LnZpIChvciBjaGVja2luZyB0aGF0IHRoZSBiaW8KY2Ft
ZSBmcm9tIHhmc19mc3Zlcml0eV9iaW9zZXQgaW4geGZzX2lvZW5kX3N1Ym1pdF9yZWFkKCkpIHdv
dWxkIHByZXZlbnQgdGhlCm91dC1vZi1ib3VuZHMgd3JpdGUuCgotLSAKU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjIxMTc0NjQ1LjQ3MjQy
LTEtYWFsYmVyc2hAa2VybmVsLm9yZz9wYXJ0PTI3CgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KTGludXgtZjJmcy1kZXZlbCBtYWlsaW5nIGxpc3QKTGlu
dXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQKaHR0cHM6Ly9saXN0cy5zb3VyY2Vm
b3JnZS5uZXQvbGlzdHMvbGlzdGluZm8vbGludXgtZjJmcy1kZXZlbAo=
