Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839B8606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=guEDyaPg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=nA+ss6Qr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KfY3wuml;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+QdxE8l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:Date:MIME-Version:References:In-Reply-To:To:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rm6lvmty3xcYpwYD/1bzWjsuYT2B0TcMeAe/rlN5Tlw=; b=guEDyaPg/aeZgQ
	eI4atkb9/0Q9qhcv9hWOw11HXAKEJKovyJ/ddxXxt3DA/I3lvvbF7vH3E16etEnLC7oaD1nFs2wIr
	/54l3PzTo9r9iapkSqTrvr66MP/wKVe8B4LNTUtyXhjpmMvsopVYzOTKnr7hhzbZbVr3mG8jj0/c1
	BpQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfmaO-000000002Jc-3fWm;
	Mon, 21 Dec 2026 23:14:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xfmaN-000000002JU-0U80
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 23:14:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OMT+SPpQ89wYh9O75YodW00HLgGnUJYdsXUNwG/o1r8=; b=nA+ss6QrTcRbElAqmstqucx6ag
 Zhy8GuiFIATEE/jJ7uAD/+/I+OSIbgDjxFMe9TEwmc05S8VBVdxwagtTvv4RWgCfe1uVnzrdVSG0o
 vzYYbK5fruopa6VDZDIqVwdbbwER/qR+qwxiOAxY4g865GyMcTRreaVlBQBFhUfu+ML8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:MIME-Version:Content-Transfer-Encoding:Content-Type:References:
 In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=OMT+SPpQ89wYh9O75YodW00HLgGnUJYdsXUNwG/o1r8=; b=KfY3wumlBZKJHwz3AuZreaPUNw
 Hhw/BbfNAVjQIosFCX2FAnGGb9piVHOZrHgyI51clLff/MDrRO/MPNPzYVIOpxQBnNg0nZ9sv+vK6
 Z20Ub5ZQjEj2Apn0LL4eAvK8Clpb33fgFwF6+DGPuHdAmAL6sjW1kE6SwR/6GM/xwb2c=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xfmaL-000000000i9-2k8P
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 23:14:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4A5104413F;
 Mon, 21 Dec 2026 23:14:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A37251F000D9;
 Mon, 21 Dec 2026 23:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797894864;
 bh=OMT+SPpQ89wYh9O75YodW00HLgGnUJYdsXUNwG/o1r8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=j+QdxE8lhFydlgh7eJuOsVfeAonZuU7uOCgH95qKhcTgFkz7Wvaco4wW3IxVnGlVV
 eacpEiInvy9m9h8Eu0uS3Vzrgw4Bb8rV0FpRN91/f9al2VqlVfvEsTUHu7nsidouSW
 gQcRtUd5T6X5nXsiejbMPgZpcH+ET6XYfa6AB69lfIERkWcu54T0U/gQyJr2CgT9zQ
 nPcwOWIk3Or8Z/ZIaWNXWW6wS7dudO1L623ceKAVNyKTh5RC+vp/C4MOHszB68ESkf
 Qs36jki9imh2EdkwjgbTTfGJ+VIUYeETE2AUSTXl7maTqwxWV1QX8bB7rAiVGg58LU
 Vvxr6s271yDCw==
Message-ID: <sashiko-outbox-283465@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>,
 linux-xfs <linux-xfs@vger.kernel.org>
In-Reply-To: <20261221174645.47242-25-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-25-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 23:14:23 +0000
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xfmaL-000000000i9-2k8P
Subject: Re: [f2fs-dev] [PATCH v23 24/27] xfs: scrub fsverity metadata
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
NCBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHhmczogeGNoa19mc3Zl
cml0eV9hY3RpdmF0ZSgpIHNraXBzIGNoZWNrcyB3aGVuIGZzdmVyaXR5X2luZm8KICBpcyBjYWNo
ZWQKLSBbTG93XSB4ZnM6IHhjaGtfZnN2ZXJpdHkoKSBzd2FsbG93cyBub24tY29ycnVwdGlvbiB4
ZnNfaXJlYWRfZXh0ZW50cygpCiAgZXJyb3JzCi0gW0xvd10geGZzOiB1bmxvY2tlZCBpX2RpZmxh
Z3MyIHJlYWRzIGluIGZzdmVyaXR5IHNjcnViIHJhY2Ugd2l0aCBJTE9DSwogIHdyaXRlcnMKLSBb
TG93XSB4ZnM6IGNvbW1pdCBtZXNzYWdlIGNvbnRyYWRpY3RzIGZzdmVyaXR5IHNjcnViIGVycm9y
IGFuZAogIGJhZC1mb3JrIGhhbmRsaW5nCi0tCgpjb21taXQgMWQ0NTBhZmJiMWU1ZGVkMzkzYzNh
MmVkMTMzZGQxZGYyNjdmN2VmMwpBdXRob3I6IEFuZHJleSBBbGJlcnNodGV5biB2aWEgTGludXgt
ZjJmcy1kZXZlbCA8bGludXgtZjJmcy1kZXZlbEBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQ+Cgp4ZnM6
IHNjcnViIGZzdmVyaXR5IG1ldGFkYXRhCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBYRlNfU0NSVUJf
VFlQRV9GU1ZFUklUWSBvbmxpbmUgc2NydWJiZXIsIGlub2RlIGhlYWx0aApmbGFncywgYW5kIHNj
cnViIHN0YXRzL3RyYWNlIGVudHJpZXMgdG8gY2hlY2sgZnN2ZXJpdHkgbWV0YWRhdGEgb24gcmVn
dWxhcgp1c2VyIGlub2Rlcy4KCj4gV2UgY2FuIG5vdCBhbHdheXMgY2hlY2sgdGhlIGRlc2NyaXB0
b3IsIGlmIGRhdGEgZm9yayBpcyBkYW1hZ2VkLCB3ZSBtYXJrCj4gaW5vZGUgYXMgZnN2ZXJpdHkt
dW5jaGVja2VkLiBUaGUgb3RoZXIgY2FzZSBpcyBpZiBrZXJuZWwgZG9uJ3QgaGF2ZQo+IGZzdmVy
aXR5IGNvbXBpbGVkLiBBbHNvLCBydW50aW1lIGVycm9ycyByZXR1cm5lZCBieSBjb3JlIGZzdmVy
aXR5IGFyZQo+IGFsc28gbGVhZCB0byB1bmNoZWNrZWQgc3RhdGUgKHNpZ25hdHVyZSBwb2xpY3ks
IG1pc3Npbmcga2V5IGV0Yy4pLiBUaGUKPiBmc3Zlcml0eS11bmNoZWNrZWQgc2NydWJiaW5nIHN0
YXRlIGp1c3QgcHJpbnRzIHdhcm5pbmcgdG8gdGhlIHVzZXIuCgpbU2V2ZXJpdHk6IExvd10KRG9l
cyB0aGlzIHBhcmFncmFwaCBhY2N1cmF0ZWx5IGRlc2NyaWJlIGhvdyB4Y2hrX2ZzdmVyaXR5X2Fj
dGl2YXRlKCkgYW5kCnhjaGtfZnN2ZXJpdHkoKSBoYW5kbGUgZGFtYWdlZCBkYXRhIGZvcmtzIGFu
ZCBydW50aW1lIGVycm9ycz8KCkEgZGFtYWdlZCBkYXRhIGZvcmsgc2V0cyBYQ0hLX1ZFUklUWV9C
QURfRk9SSyByYXRoZXIgdGhhbgpYQ0hLX1ZFUklUWV9VTkNIRUNLRUQsIHdoaWNoIHJlcG9ydHMg
WEZTX1NDUlVCX09GTEFHX1hGQUlMIGFuZApYRlNfU0NSVUJfT0ZMQUdfSU5DT01QTEVURSB3aXRo
b3V0IGEgd2FybmluZy4gIE5laXRoZXIgc3RhdGUgbWFya3MgYQpoZWFsdGggZmxhZyBvbiB0aGUg
aW5vZGUgYmVjYXVzZSBYRlNfU0NSVUJfT0ZMQUdfSU5DT01QTEVURSBza2lwcwp4Y2hrX3VwZGF0
ZV9oZWFsdGgoKS4gIEluIGFkZGl0aW9uLCBydW50aW1lIGVycm9ycyBzdWNoIGFzIC1FTk9NRU0g
b3IKLUVJTyBoaXQgdGhlIGRlZmF1bHQgYnJhbmNoIGFuZCBhYm9ydCB0aGUgc2NydWIgZGlyZWN0
bHkgcmF0aGVyIHRoYW4KZW50ZXJpbmcgWENIS19WRVJJVFlfVU5DSEVDS0VELCB3aGljaCBvbmx5
IGNvdmVycyBlbnVtZXJhdGVkIGNhcGFiaWxpdHksCnNpZ25hdHVyZSBwb2xpY3ksIGFuZCBrZXly
aW5nIGVycm9ycy4KCj4gZGlmZiAtLWdpdCBhL2ZzL3hmcy9zY3J1Yi9mc3Zlcml0eS5jIGIvZnMv
eGZzL3NjcnViL2ZzdmVyaXR5LmMKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAw
MDAwMDAwMDAuLjcwMDBlYTQ2MTliNmYKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvZnMveGZzL3Nj
cnViL2ZzdmVyaXR5LmMKPiBAQCAtMCwwICsxLDIzMiBAQAoKWyAuLi4gXQoKPiArc3RhdGljIGlu
dAo+ICt4Y2hrX2ZzdmVyaXR5X2FjdGl2YXRlKAo+ICsJc3RydWN0IHhmc19zY3J1Ygkqc2MpCj4g
K3sKPiArCXN0cnVjdCB4Y2hrX2ZzdmVyaXR5CSpmc3YgPSBzYy0+YnVmOwo+ICsJc3RydWN0IGlu
b2RlCQkqaW5vZGUgPSBWRlNfSShzYy0+aXApOwo+ICsJaW50CQkJZXJyb3I7Cj4gKwo+ICsJZnN2
LT5zdGF0ZSA9IFhDSEtfVkVSSVRZX09LOwo+ICsKPiArCS8qCj4gKwkgKiBVc2UgdGhlIG9uZGlz
ayBmbGFnIGluc3RlYWQgb2YgSVNfVkVSSVRZKCkgYmVjYXVzZSByZXBhaXIgY2xlYXJzIHRoZQo+
ICsJICogb25kaXNrIGZsYWcgYnV0IGxlYXZlcyBTX1ZFUklUWSBzZXQgdW50aWwgdGhlIGlub2Rl
IGlzIGV2aWN0ZWQuCj4gKwkgKi8KPiArCWlmICghKHNjLT5pcC0+aV9kaWZsYWdzMiAmIFhGU19E
SUZMQUcyX1ZFUklUWSkpCj4gKwkJcmV0dXJuIDA7CgpbU2V2ZXJpdHk6IExvd10KQ2FuIHRoaXMg
dW5sb2NrZWQgcmVhZCBvZiBzYy0+aXAtPmlfZGlmbGFnczIgcmFjZSB3aXRoIGNvbmN1cnJlbnQg
d3JpdGVycwpob2xkaW5nIG9ubHkgWEZTX0lMT0NLX0VYQ0w/CgpDUFUwICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBDUFUxCnhjaGtfc2V0dXBfZnN2ZXJpdHkoKSAgICAgICAgICAgICAg
IHhmc192bl91cGRhdGVfdGltZSgpCiAgeGNoa19pbG9jayguLi4sIFhGU19JT0xPQ0tfRVhDTCkg
ICAgeGZzX2lsb2NrKC4uLiwgWEZTX0lMT0NLX0VYQ0wpCiAgeGNoa19mc3Zlcml0eV9hY3RpdmF0
ZSgpICAgICAgICAgICAgeGZzX3RyYW5zX2xvZ19pbm9kZSgpCiAgICBzYy0+aXAtPmlfZGlmbGFn
czIgJiAuLi4gICAgICAgICAgICBpcC0+aV9kaWZsYWdzMiB8PSBYRlNfRElGTEFHMl9CSUdUSU1F
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIDwtLSBkYXRhIHJhY2UK
CnhjaGtfZnN2ZXJpdHlfYWN0aXZhdGUoKSBob2xkcyBYRlNfSU9MT0NLX0VYQ0wgd2l0aG91dCBY
RlNfSUxPQ0ssIHdoaWxlCnhmc190cmFuc19sb2dfaW5vZGUoKSBhbmQgeGZzX2lleHRfY291bnRf
ZXh0ZW5kKCkgbW9kaWZ5IGlwLT5pX2RpZmxhZ3MyCnVuZGVyIFhGU19JTE9DS19FWENMIHdpdGhv
dXQgWEZTX0lPTE9DSy4gIHhjaGtfc2V0dXBfZnN2ZXJpdHkoKSBhbHNvCnJlYWRzIHNjLT5pcC0+
aV9kaWZsYWdzMiB3aXRob3V0IGFueSBpbm9kZSBsb2NrIHdoZW4gY2FsbGluZwp4ZnNfaXNfaW50
ZXJuYWxfaW5vZGUoKSBvbiBtZXRhZGlyIGZpbGVzeXN0ZW1zLCBjcmVhdGluZyBhIEtDU0FOIGRh
dGEKcmFjZSBvbiB0aGUgNjQtYml0IGZpZWxkLgoKWyAuLi4gXQoKPiArCWVycm9yID0gZnN2ZXJp
dHlfZW5zdXJlX3Zlcml0eV9pbmZvKGlub2RlKTsKPiArCXN3aXRjaCAoZXJyb3IpIHsKPiArCWNh
c2UgMDoKPiArCQkvKiBmc3Zlcml0eSBpcyBhY3RpdmUgKi8KPiArCQlyZXR1cm4gMDsKCltTZXZl
cml0eTogTWVkaXVtXQpDYW4geGNoa19mc3Zlcml0eV9hY3RpdmF0ZSgpIHNpbGVudGx5IHNraXAg
b24tZGlzayBkZXNjcmlwdG9yIHZhbGlkYXRpb24KYW5kIGRhdGEtZm9yayBzaWNrbmVzcyBjaGVj
a3Mgd2hlbiBmc3Zlcml0eV9pbmZvIGlzIGFscmVhZHkgY2FjaGVkPwoKZnMvdmVyaXR5L29wZW4u
Yzpmc3Zlcml0eV9lbnN1cmVfdmVyaXR5X2luZm8oKSB7CiAgICAuLi4KCWlmICh2aSkKCQlyZXR1
cm4gMDsKICAgIC4uLgp9CgpCZWNhdXNlIGZzdmVyaXR5X2NsZWFudXBfaW5vZGUoKSBvbmx5IHJ1
bnMgZHVyaW5nIFZGUyBpbm9kZSBldmljdGlvbiBpbgpjbGVhcl9pbm9kZSgpLCBhbnkgdmVyaXR5
IGlub2RlIHRoYXQgd2FzIHJlY2VudGx5IGVuYWJsZWQsIG9wZW5lZCwgb3IKcHJldmlvdXNseSBz
Y3J1YmJlZCBzdGlsbCBoYXMgYSBjYWNoZWQgZnN2ZXJpdHlfaW5mby4gIEZvciB0aG9zZSBpbm9k
ZXMsCmZzdmVyaXR5X2Vuc3VyZV92ZXJpdHlfaW5mbygpIHJldHVybnMgMCB3aXRob3V0IHJlYWRp
bmcgdGhlIG9uLWRpc2sKZGVzY3JpcHRvciwgYW5kIHhjaGtfZnN2ZXJpdHlfYWN0aXZhdGUoKSBu
ZXZlciBjaGVja3MgWEZTX1NJQ0tfSU5PX0JNQlRECm9yIFhGU19TSUNLX0lOT19CTUJURF9aQVBQ
RUQgb24gdGhlIHN1Y2Nlc3MgcGF0aC4KCkFzIGEgcmVzdWx0LCBvbmxpbmUgc2NydWIgcmVwb3J0
cyBYQ0hLX1ZFUklUWV9PSyBhbmQgbWFya3MKWEZTX1NJQ0tfSU5PX0ZTVkVSSVRZIGhlYWx0aHkg
ZXZlbiBpZiB0aGUgb24tZGlzayBkZXNjcmlwdG9yIGlzIGNvcnJ1cHQKb3IgdGhlIGRhdGEgZm9y
ayBpcyBzaWNrLiAgRXZlbiB3aXRob3V0IGEgY2FjaGVkIGZzdmVyaXR5X2luZm8sIGFuIGlub2Rl
CndpdGggWEZTX1NJQ0tfSU5PX0JNQlREIHNldCBlbHNld2hlcmUgaW4gdGhlIGRhdGEgZm9yayBz
dGlsbCByZXR1cm5zClhDSEtfVkVSSVRZX09LIGlmIHRoZSB0YWlsIGRlc2NyaXB0b3IgcmVhZHMg
Y2xlYW5seS4gIENoZWNraW5nIGRhdGEtZm9yawpzaWNrbmVzcyB1cCBmcm9udCBhbmQgcmUtcmVh
ZGluZyB0aGUgb24tZGlzayBkZXNjcmlwdG9yIHJlZ2FyZGxlc3Mgb2YKY2FjaGVkIGZzdmVyaXR5
X2luZm8gd291bGQgYXZvaWQgc3RhbGUgcmVzdWx0cy4KClsgLi4uIF0KCj4gKwlpZiAoIShzYy0+
aXAtPmlfZGlmbGFnczIgJiBYRlNfRElGTEFHMl9WRVJJVFkpKSB7Cj4gKwkJaWYgKHhjaGtfZmls
ZV9sb29rc196YXBwZWQoc2MsIFhGU19TSUNLX0lOT19GU1ZFUklUWV9aQVBQRUQpKSB7Cj4gKwkJ
CWlmICh4ZnNfaW5vZGVfaGFzX3NpY2tuZXNzKHNjLT5pcCwgWEZTX1NJQ0tfSU5PX0JNQlREIHwK
PiArCQkJCQkJICAgWEZTX1NJQ0tfSU5PX0JNQlREX1pBUFBFRCkgfHwKPiArCQkJICAgIHhmc19p
cmVhZF9leHRlbnRzKHNjLT50cCwgc2MtPmlwLCBYRlNfREFUQV9GT1JLKSkgewo+ICsJCQkJLyoK
PiArCQkJCSAqIFdlIGNhbm5vdCBmaW5kIHRoZSBvcnBoYW5lZCBtZXRhZGF0YSB1bnRpbAo+ICsJ
CQkJICogdGhlIGRhdGEgZm9yayBpcyByZXBhaXJlZC4KPiArCQkJCSAqLwo+ICsJCQkJc2MtPnNt
LT5zbV9mbGFncyB8PSBYRlNfU0NSVUJfT0ZMQUdfWEZBSUw7Cj4gKwkJCQl4Y2hrX3NldF9pbmNv
bXBsZXRlKHNjKTsKPiArCQkJCXJldHVybiAwOwo+ICsJCQl9CgpbU2V2ZXJpdHk6IExvd10KU2hv
dWxkIG5vbi1jb3JydXB0aW9uIGVycm9ycyBmcm9tIHhmc19pcmVhZF9leHRlbnRzKCkgYmUgcmV0
dXJuZWQgdG8KdXNlcnNwYWNlIGluc3RlYWQgb2YgYmVpbmcgY29udmVydGVkIGludG8gWEZTX1ND
UlVCX09GTEFHX1hGQUlMPwoKeGZzX2lyZWFkX2V4dGVudHMoKSBjYW4gZmFpbCB3aXRoIHJ1bnRp
bWUgZXJyb3JzIHN1Y2ggYXMgLUVOT01FTSB3aGVuCmxvYWRpbmcgYm1idCBibG9ja3MsIG5vdCBq
dXN0IGNvcnJ1cHRpb24gZXJyb3JzLiAgVHJlYXRpbmcgYW55IG5vbi16ZXJvCnJldHVybiBhcyBh
IGJvb2xlYW4gc3dhbGxvd3MgdGhvc2UgZmFpbHVyZXMgYW5kIHJlcG9ydHMgYSBzdWNjZXNzZnVs
CmlvY3RsIHJldHVybmluZyAwIHdpdGggWEZTX1NDUlVCX09GTEFHX1hGQUlMIGFuZApYRlNfU0NS
VUJfT0ZMQUdfSU5DT01QTEVURSwgdW5saWtlIHhjaGtfZnN2ZXJpdHlfYWN0aXZhdGUoKSBhbmQK
eGNoa19mYmxvY2tfeHJlZl9wcm9jZXNzX2Vycm9yKCkgd2hpY2ggcHJvcGFnYXRlIHJ1bnRpbWUg
ZXJyb3JzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC8yMDI2MTIyMTE3NDY0NS40NzI0Mi0xLWFhbGJlcnNoQGtlcm5lbC5vcmc/cGFydD0y
NAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4
LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0CkxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291cmNlZm9y
Z2UubmV0Cmh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZvL2xpbnV4
LWYyZnMtZGV2ZWwK
