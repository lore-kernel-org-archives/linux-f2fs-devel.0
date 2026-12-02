Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A5F606A32F
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cWcxxsxo;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jgzTzKL/;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GyHIPbtD;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cTRl8ROK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Cc:Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive
	:List-Unsubscribe:List-Id:Subject:Date:References:In-Reply-To:To:Message-ID:
	Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=hUEKVvDrcwZMSK5LDnVBKpt8o/c4dHMgrrVDhBtmSlk=; b=cWcxxsxo17iUs/7ctSiomUgMhM
	wkZFqtVYIs3WrXMhs4GJjdzRO2iL4Dk4ktHbSIJx8lZtEwJfpoegPXPPiibJi+oCjAvIEFYePYH9z
	bhrBuFIFfSqFQyMBO/dDWJlMjG3meZKAgfkjfaxRrtUbUjzoBBGIO3vdBzZpNZPSbnPo=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYnxi-000000001yv-1C8d;
	Wed, 02 Dec 2026 17:17:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashiko-bot@kernel.org>) id 1xYnxg-000000001yn-2rH2
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:17:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Date:Content-Transfer-Encoding:Content-Type:
 References:In-Reply-To:Cc:To:Reply-To:Subject:From:Message-ID:Sender:
 MIME-Version:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
 List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
 List-Archive; bh=u/NEUQIlje9t9/erjhE+l1l31Qx6tit+Sdd4Lpmfji0=; b=jgzTzKL/svfT
 RruSgEHtegelVAhUFYnO0qh0yCh7JVAZwHg+0hcu6jdnPPRJgcAXKvuJz9g/me3/5+Z3bgcbprwwD
 947uSRaKmY+FXsm52C4OsaTbFCtM5R+usVSf2l8QDyQWDrPCqaQHzYw7Nyl8dZqNuBTFH8RlQdhuZ
 pjgmc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Date:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:
 Reply-To:Subject:From:Message-ID:Sender:MIME-Version:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=u/NEUQIlje9t9/erjhE+l1l31Qx6tit+Sdd4Lpmfji0=; b=GyHIPbtDQPGNw7nMqjg1l85ekM
 VOXABDm2DFd/QbZZYmFJsNsrdJ9C/r8TcDUVL7WSVVjiCoTMmmBiMcuTJAtPletdQ/lcUvtw1nmdJ
 iGKO0l4wBe9lB+O5GaFV/gsXSRNveOnCSlbTFwyiRJ2x7mkCwVuR5fPZB6d4Vg3tuC2c=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xYnxd-0000000056X-49vU
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 17:17:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9333A4498E;
 Wed,  2 Dec 2026 17:17:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25541F000C1;
 Wed,  2 Dec 2026 17:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796231856;
 bh=u/NEUQIlje9t9/erjhE+l1l31Qx6tit+Sdd4Lpmfji0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cTRl8ROKQ3aakLzEFFzpPnrFXKFMnKkB6EnzOKkxNrJ0LNN0XgGCCyCLaXpQLa3Zl
 sm815CaAq/Kq/mx468EQ+L2zLHcHgH/tgPLEfU8tO3tefH4/2AvPCytaPuvjoxMPQ5
 CUifpGeAMCM2GxGNxhMkegVunryrFl1zowpbp0iogCEnEY965S7KYxf2r0ddczt1FR
 5CrZuKmD11XwANWiqQHVw3MuILil851Pr5yiErENve+1XbEJNYf9GaxDfVvwQLXGuc
 jdDm0gbN0nYzeQ3p2d9g7SxrBmyVKYrbsJer3fCEsfTTWxiT9kA5FwBH3Vl94SzGPB
 WYuS+qRVVCQAA==
Message-ID: <sashiko-outbox-246316@kernel.org>
To: "Andrey Albershteyn via Linux-f2fs-devel"
 <linux-f2fs-devel@lists.sourceforge.net>,
 linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
In-Reply-To: <20261202165653.767961-24-aalbersh@kernel.org>
References: <20261202165653.767961-1-aalbersh@kernel.org>
 <20261202165653.767961-24-aalbersh@kernel.org>
Date: Wed, 02 Dec 2026 17:17:35 +0000
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYnxd-0000000056X-49vU
Subject: Re: [f2fs-dev] [PATCH v20 23/23] xfs: enable ro-compat fs-verity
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
Cc: sashiko-bot@kernel.org, Christian Brauner <brauner@kernel.org>,
 tytso@mit.edu, "Darrick J. Wong" <djwong@kernel.org>, david@fromorbit.com,
 dsterba@suse.cz, Andrey Albershteyn <aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSB4ZnM6IFhGU19TQl9GRUFU
X1JPX0NPTVBBVF9WRVJJVFkgZW5hYmxlZCB3aGVuIENPTkZJR19GU19WRVJJVFkKICBpcyB1bnNl
dAotIFtNZWRpdW1dIHhmczogbWlzc2luZyBYRlNfU0lDS19JTk9fRlNWRVJJVFkgY2xlYXJpbmcg
aW4geGNoa19pbm9kZSgpCiAgYW5kIHJlcGFpcgotLQoKY29tbWl0IDVlY2Y0OTNkZjYxYmViMDVi
OTI0MmZjM2M1MWFlY2JiYzQ5ZDUyZDYKQXV0aG9yOiBBbmRyZXkgQWxiZXJzaHRleW4gPGFhbGJl
cnNoQGtlcm5lbC5vcmc+Cgp4ZnM6IGVuYWJsZSByby1jb21wYXQgZnMtdmVyaXR5IGZsYWcKClRo
aXMgY29tbWl0IGFkZHMgWEZTX1NCX0ZFQVRfUk9fQ09NUEFUX1ZFUklUWSB0byBYRlNfU0JfRkVB
VF9ST19DT01QQVRfQUxMCnNvIHRoYXQgZmlsZXN5c3RlbXMgd2l0aCB0aGUgZnMtdmVyaXR5IHJv
LWNvbXBhdCBmZWF0dXJlIGZsYWcgY2FuIGJlCm1vdW50ZWQgcmVhZC13cml0ZS4KCj4gZGlmZiAt
LWdpdCBhL2ZzL3hmcy9saWJ4ZnMveGZzX2Zvcm1hdC5oIGIvZnMveGZzL2xpYnhmcy94ZnNfZm9y
bWF0LmgKPiBpbmRleCAyY2IzNzViZGJkNzZiLi4xNmQ2ZTg5MzFkZjA2IDEwMDY0NAo+IC0tLSBh
L2ZzL3hmcy9saWJ4ZnMveGZzX2Zvcm1hdC5oCj4gKysrIGIvZnMveGZzL2xpYnhmcy94ZnNfZm9y
bWF0LmgKPiBAQCAtMzc4LDggKzM3OCw5IEBAIHhmc19zYl9oYXNfY29tcGF0X2ZlYXR1cmUoCj4g
ICNkZWZpbmUgWEZTX1NCX0ZFQVRfUk9fQ09NUEFUX0FMTCBcCj4gIAkJKFhGU19TQl9GRUFUX1JP
X0NPTVBBVF9GSU5PQlQgfCBcCj4gIAkJIFhGU19TQl9GRUFUX1JPX0NPTVBBVF9STUFQQlQgfCBc
Cj4gLQkJIFhGU19TQl9GRUFUX1JPX0NPTVBBVF9SRUZMSU5LfCBcCj4gLQkJIFhGU19TQl9GRUFU
X1JPX0NPTVBBVF9JTk9CVENOVCkKPiArCQkgWEZTX1NCX0ZFQVRfUk9fQ09NUEFUX1JFRkxJTksg
fCBcCj4gKwkJIFhGU19TQl9GRUFUX1JPX0NPTVBBVF9JTk9CVENOVCB8IFwKPiArCQkgWEZTX1NC
X0ZFQVRfUk9fQ09NUEFUX1ZFUklUWSkKPiAgI2RlZmluZSBYRlNfU0JfRkVBVF9ST19DT01QQVRf
VU5LTk9XTgl+WEZTX1NCX0ZFQVRfUk9fQ09NUEFUX0FMTAo+ICBzdGF0aWMgaW5saW5lIGJvb2wK
PiAgeGZzX3NiX2hhc19yb19jb21wYXRfZmVhdHVyZSgKCltTZXZlcml0eTogSGlnaF0KQXMgcmVw
b3J0ZWQgYnkgQ2hyaXN0b3BoIEhlbGx3aWcgb24gdjE4IFsxXSwgc2hvdWxkClhGU19TQl9GRUFU
X1JPX0NPTVBBVF9WRVJJVFkgYmUgZXhjbHVkZWQgZnJvbSBYRlNfU0JfRkVBVF9ST19DT01QQVRf
QUxMIHdoZW4KQ09ORklHX0ZTX1ZFUklUWSBpcyBkaXNhYmxlZD8KCkFsbG93aW5nIHJlYWQtd3Jp
dGUgbW91bnRzIG9uIGEgIUNPTkZJR19GU19WRVJJVFkga2VybmVsIGxldHMgb25saW5lIHNjcnVi
CmFuZCByZXBhaXIgcnVuIHdpdGggZnN2ZXJpdHlfYWN0aXZlKCkgc3R1YmJlZCBvdXQgdG8gZmFs
c2UsIGFuZAp4cmVwX2Rpbm9kZV9mbGFncygpIHNraXBzIGNsZWFyaW5nIFhGU19ESUZMQUcyX1ZF
UklUWSBvbiByZWFsdGltZSBvciB6b25lZAppbm9kZXMgYmVjYXVzZSBvZiBpdHMgSVNfRU5BQkxF
RChDT05GSUdfRlNfVkVSSVRZKSBndWFyZDoKCmZzL3hmcy9zY3J1Yi9pbm9kZV9yZXBhaXIuYzp4
cmVwX2Rpbm9kZV9mbGFncygpIHsKCS4uLgoJaWYgKElTX0VOQUJMRUQoQ09ORklHX0ZTX1ZFUklU
WSkgJiYKCSAgICAoZmxhZ3MgJiBYRlNfRElGTEFHX1JFQUxUSU1FKSAmJiAoZmxhZ3MyICYgWEZT
X0RJRkxBRzJfVkVSSVRZKSAmJgoJICAgICh4ZnNfaGFzX3pvbmVkKG1wKSB8fCBtcC0+bV9zYi5z
Yl9yZXh0c2l6ZSA+IDEpKSB7CgkJZmxhZ3MyICY9IH5YRlNfRElGTEFHMl9WRVJJVFk7CgkJaWYg
KHhmc19oYXNfdmVyaXR5KG1wKSAmJiBTX0lTUkVHKG1vZGUpKQoJCQlyaS0+emFwX3Zlcml0eSA9
IHRydWU7Cgl9CgkuLi4KfQoKQmVjYXVzZSB4ZnNfZGlub2RlX3ZlcmlmeSgpIHJlamVjdHMgdGhh
dCBmbGFnIGNvbWJpbmF0aW9uIHdoZW5ldmVyCnhmc19oYXNfdmVyaXR5KG1wKSBpcyB0cnVlLCB4
cmVwX2Rpbm9kZV9jb3JlKCkgbG9ncyBhbmQgY29tbWl0cyBhbiBpbm9kZQpidWZmZXIgdGhhdCB0
cmlwcyB0aGUgd3JpdGUgdmVyaWZpZXIgYW5kIHNodXRzIGRvd24gdGhlIGZpbGVzeXN0ZW0uCgpb
U2V2ZXJpdHk6IE1lZGl1bV0KTm93IHRoYXQgWEZTX1NCX0ZFQVRfUk9fQ09NUEFUX1ZFUklUWSBm
aWxlc3lzdGVtcyBjYW4gYmUgbW91bnRlZCByZWFkLXdyaXRlCmFuZCByZXBhaXJlZCBvbmxpbmUs
IGRvZXMgaW5vZGUgc2NydWIgb3IgcmVwYWlyIGV2ZXIgY2xlYXIKWEZTX1NJQ0tfSU5PX0ZTVkVS
SVRZPwoKV2hlbiB4ZnNfZnN2ZXJpdHlfZ2V0X2Rlc2NyaXB0b3IoKSBmYWlscyAoaW5jbHVkaW5n
IGR1cmluZwp4Y2hrX3ByZXBhcmVfaXNjcnViKCkgLT4geGNoa19pbm9kZV9zZXR1cF92ZXJpdHko
KSksIGl0IHNldHMKWEZTX1NJQ0tfSU5PX0ZTVkVSSVRZIG9uIGlwLT5pX3NpY2suICBIb3dldmVy
LAp0eXBlX3RvX2hlYWx0aF9mbGFnW1hGU19TQ1JVQl9UWVBFX0lOT0RFXSBvbmx5IG1hcHMgdG8g
WEZTX1NJQ0tfSU5PX0NPUkUsCmFuZCBuZWl0aGVyIHhjaGtfaW5vZGUoKSBub3IgeHJlcF9pbm9k
ZV96YXBfdmVyaXR5KCkgYWRkcwpYRlNfU0lDS19JTk9fRlNWRVJJVFkgdG8gc2MtPmhlYWx0aHlf
bWFzayB2aWEgeGNoa19tYXJrX2hlYWx0aHlfaWZfY2xlYW4oKS4KCkFmdGVyIHhyZXBfaW5vZGVf
emFwX3Zlcml0eSgpIHJlcGFpcnMgYSBicm9rZW4gdmVyaXR5IGlub2RlLCB0aGUgcG9zdC1yZXBh
aXIKeGNoa191cGRhdGVfaGVhbHRoKCkgcGFzcyBjbGVhcnMgWEZTX1NJQ0tfSU5PX0NPUkUgYW5k
IFhGU19TSUNLX0lOT19GT1JHRVQKd2hpbGUgbGVhdmluZyBYRlNfU0lDS19JTk9fRlNWRVJJVFkg
c2V0LiAgV2hlbiB0aGUgcmVwYWlyZWQgaW5vZGUgaXMgbGF0ZXIKZXZpY3RlZCwgeGZzX2luYWN0
aXZlX2hlYWx0aCgpIHNlZXMgWEZTX1NJQ0tfSU5PX0ZTVkVSSVRZIHdpdGhvdXQKWEZTX1NJQ0tf
SU5PX0ZPUkdFVCBhbmQgbWFya3MgdGhlIHBhcmVudCBBRyBzaWNrIHdpdGggWEZTX1NJQ0tfQUdf
SU5PREVTLgoKWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvYXVtczhFZ1E4ZUlvRExfd0Bp
bmZyYWRlYWQub3JnCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRl
di8jL3BhdGNoc2V0LzIwMjYxMjAyMTY1NjUzLjc2Nzk2MS0xLWFhbGJlcnNoQGtlcm5lbC5vcmc/
cGFydD0yMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkxpbnV4LWYyZnMtZGV2ZWwgbWFpbGluZyBsaXN0CkxpbnV4LWYyZnMtZGV2ZWxAbGlzdHMuc291
cmNlZm9yZ2UubmV0Cmh0dHBzOi8vbGlzdHMuc291cmNlZm9yZ2UubmV0L2xpc3RzL2xpc3RpbmZv
L2xpbnV4LWYyZnMtZGV2ZWwK
